"""Plays the same sessions on two versions of the addon and says whether they behave the same (CODE-1, docs/roadmap-code.md).

Usage: python -I -X utf8 Tests/compare_versions.py OLD NEW [--only NAME,...] [--seeds 3] [--long] [--keep DIR]
       python -I -X utf8 Tests/compare_versions.py --coverage NEW [--conditions]     (what the sessions never enter, never ask)
       python -I -X utf8 Tests/compare_versions.py --list

OLD and NEW are a git ref (main, v0.3.9, a commit: taken with `git archive` into a temporary folder, removed at the end)
or a folder that holds the folders of the addon ("." is this working copy). Exit code 0: the same; 1: a difference; 2: a
session could not be played. The record of a git ref is kept for the next comparisons with it (--fresh plays it again).

What is compared, move by move and in order: the lines picked (rule, variant, voice, frame, words), said, proposed and
noticed by the private narrator; what is printed and sent; the decisions of the Director; the words and icons on the open windows;
the errors; the folders loaded; every field of the two saved files that changed; the number of random draws. The sessions
are in Tests/compare_sessions.lua, the simulated client and what makes it repeatable in Tests/compare_client.lua: both
versions use the ones of this working copy, with its Tests/harness.py and Tests/MockWoWAPI.lua, so a change of the tests
is never read as a change of the addon.
"""
import argparse
import concurrent.futures
import difflib
import glob
import hashlib
import io
import json
import os
import shutil
import subprocess
import sys
import tarfile
import tempfile
import time

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(HERE)
if HERE not in sys.path:
    sys.path.insert(0, HERE)
_ARGV, sys.argv = sys.argv, sys.argv[:1]     # harness.py reads the addon's folder from the command line
import lupa                                  # noqa: E402
import harness                               # noqa: E402
import lua_functions                         # noqa: E402
sys.argv = _ARGV

SESSIONS = os.path.join(HERE, "compare_sessions.lua")
CLIENT = os.path.join(HERE, "compare_client.lua")
RECORDS = os.path.join(tempfile.gettempdir(), "au-compare-records")
COVERED = ("Systems/Relationships.lua", "Systems/Hostility.lua", "Systems/Companion.lua", "Systems/Romance.lua",
           "Systems/Nemesis.lua", "Systems/StoryArcs.lua", "Systems/LivingMemory.lua", "Systems/Personality.lua",
           "Systems/Emotion.lua", "Engine/Validator.lua", "Engine/RuleEngine.lua")


# ---------------------------------------------------------------------------------------------------------------------
# The two versions
# ---------------------------------------------------------------------------------------------------------------------
def version_folder(what, temp, name):
    """The folder of a version: itself, or a git ref extracted (only what the game loads: .lua and .toc)."""
    if os.path.isdir(os.path.join(what, harness.ADDON_NAME)):
        return os.path.abspath(what)
    data = subprocess.run(["git", "-C", REPO, "archive", "--format=tar", what, "--",
                           ":(glob)AzerothUnspoken*/**/*.lua", ":(glob)AzerothUnspoken*/*.toc"], capture_output=True)
    if data.returncode:
        sys.exit(f"{what}: neither a folder with {harness.ADDON_NAME}/ nor a git ref\n{data.stderr.decode(errors='replace')}")
    out = os.path.join(temp, name)
    with tarfile.open(fileobj=io.BytesIO(data.stdout)) as tar:
        tar.extractall(out, filter="data")
    return out


def use(root):
    """Points the harness to a version: the one place that knows how the harness names its folders."""
    harness.ROOT = root
    harness.ADDON = os.path.join(root, harness.ADDON_NAME)
    harness.EXAMPLE = os.path.join(root, harness.ADDON_NAME + "_Example")
    harness.VERSI = os.path.join(root, harness.ADDON_NAME + "_Versi")
    harness.PACKS = harness.pack_folders()


def read(path):
    with open(path, encoding="utf-8") as f:
        return f.read()


def sessions():
    """{ name: { stages, player, saved, ... } } of the sessions file, read without the addon."""
    lua = harness.lua51.LuaRuntime(unpack_returned_tuples=True)
    lua.execute("C = {}")
    table = lua.execute(read(SESSIONS))
    return {k: {"stages": len(list(v.stages.values())), "long": bool(v.long), "about": v.about} for k, v in table.items()}


# ---------------------------------------------------------------------------------------------------------------------
# One session, played in a process of its own pool
# ---------------------------------------------------------------------------------------------------------------------
HOOK = """
function(prefix)
    local seen = {}
    debug.sethook(function()
        local i = debug.getinfo(2, "S")
        if i.what ~= "C" then
            local s = seen[i.source]
            if not s then s = {} seen[i.source] = s end
            s[i.linedefined] = true
        end
    end, "c")
    return function()
        debug.sethook()
        local out = {}
        for source, lines in next, seen do for line in next, lines do out[#out + 1] = source .. "\\n" .. line end end
        return table.concat(out, "\\n")
    end
end
"""


# CONDITION[file](number, value) in the files written by count_conditions(): what each condition has been, 1 false, 2 true
ASKED = """
function(files)
    local was = {}
    CONDITION = {}
    for f = 1, files do
        local seen = {}
        was[f] = seen
        CONDITION[f] = function(n, value)
            local s = seen[n] or 0
            if value then if s < 2 then seen[n] = s + 2 end elseif s % 2 == 0 then seen[n] = s + 1 end
            return value
        end
    end
    return function()
        local out = {}
        for f = 1, files do for n, s in next, was[f] do out[#out + 1] = "?" .. f .. " " .. n .. "\\n" .. s end end
        return table.concat(out, "\\n")
    end
end
"""


def count_conditions(root, temp):
    """A copy of a version whose COVERED files say what every condition has been: (folder, {file: conditions})."""
    out, asked = os.path.join(temp, "asked"), {}
    for path in glob.glob(os.path.join(root, harness.ADDON_NAME + "*", "**", "*"), recursive=True):
        if path.endswith((".lua", ".toc")):
            to = os.path.join(out, os.path.relpath(path, root))
            os.makedirs(os.path.dirname(to), exist_ok=True)
            shutil.copyfile(path, to)
    for i, rel in enumerate(COVERED, 1):
        path = os.path.join(out, harness.ADDON_NAME, rel)
        if os.path.isfile(path):
            with open(path, encoding="utf-8", newline="") as f:
                text, asked[rel] = lua_functions.conditions(f.read(), f"CONDITION[{i}]")
            with open(path, "w", encoding="utf-8", newline="") as f:
                f.write(text)
    return out, asked


def play(root, name, seed, cache, coverage=False):
    """The record of one session: (lines, entered functions and conditions asked, seconds of processor)."""
    started = time.process_time()
    use(root)
    lines, entered = [], set()
    saved_global, characters = None, {}
    probe = harness.lua51.LuaRuntime(unpack_returned_tuples=True)
    probe.execute("C = {}")
    spec = probe.execute(read(SESSIONS))[name]
    def text(saved):                             # written in the session, or made by a function of it
        return saved() if harness.lua51.lua_type(saved) == "function" else saved
    saved_char = text(spec.character)
    if spec.saved:
        body = [l for l in read(os.path.join(HERE, "fixtures", spec.saved)).split("\n") if l and not l.startswith("--")]
        saved_global, saved_char = body[0], body[1]
    saved_global = text(spec.account) or saved_global
    epoch = spec.epoch or 1700000000
    for number, stage in spec.stages.items():
        login = None if harness.lua51.lua_type(stage) == "function" else stage
        other = login and login.character
        # a session with more than one character keeps the file of each; a name seen for the first time is a new character
        if other:
            saved_char = characters.get(other)
        done = []

        def before(lua):
            # the client of the session: who plays it, the seed, and then what makes it repeatable
            lua.execute(read(CLIENT))
            lua.globals().VERSION_ROOT = root.replace("\\", "/")
            own = lua.execute(read(SESSIONS))[name]
            lua.globals().CONTROL(lua.table(seed=seed * 1000 + number, player=own.player, cache=cache, worker=str(os.getpid())))
            if login:
                if login.player:
                    lua.globals().CHARACTER(own.stages[number].player)
                if login.language:
                    lua.globals().LANGUAGE(login.language)
            if own.client:
                own.client()
            if coverage:
                done.append(lua.eval(HOOK)())
                done.append(lua.eval(ASKED)(len(COVERED)))

        lines.append(f"==== login {number}" + (f" as {other}" if other else "") + (f" in {login.language}" if login and login.language else ""))
        lua, ns = harness.load_addon(saved_global, saved_char, with_example=False, epoch=epoch, packs="lazy", before=before)
        g = lua.globals()
        g.INSTALL(ns)
        g.REC.Line("== login")
        g.REC.Drain()
        session = lua.execute(read(SESSIONS))[name]
        lua.eval("""function(stage, NS)
            local ok, err = pcall(type(stage) == "function" and stage or stage.run, NS)
            if not ok then REC.Line("SESSION BROKEN " .. tostring(err)) end
        end""")(session.stages[number], ns)
        g.REC.Drain()
        lines.extend(g.REC.lines.values())
        odd = [f"{k} ({v})" for k, v in g.ODD_KEYS.items()]
        if odd:
            lines.append("#odd " + ", ".join(sorted(odd)))
        if done:
            for end in done:
                parts = end().split("\n")
                entered.update(zip(parts[::2], map(int, parts[1::2])))
        saved_global = g.SERIALIZE(g.AzerothUnspokenDB)
        saved_char = g.SERIALIZE(g.AzerothUnspokenCharacterDB)
        characters[other] = saved_char
        epoch = g.FAKE_EPOCH
        lines.append("saved-files " + hashlib.sha256((saved_global + saved_char).encode()).hexdigest()[:16])
    return lines, entered, time.process_time() - started


def _task(args):
    try:
        return play(*args)
    except Exception as e:                       # the addon does not load, or the session's file is wrong
        return [f"NOT PLAYED {type(e).__name__}: {e}"], set(), 0.0


def run(tasks, jobs):
    """Every task in `jobs` processes, the results in the order of the tasks."""
    if jobs <= 1:
        return [_task(t) for t in tasks]
    with concurrent.futures.ProcessPoolExecutor(jobs) as pool:
        return list(pool.map(_task, tasks))


def remembered(what, name, seed):
    """Where the record of a session of a commit is kept, for the next comparisons with the same commit: the name changes with
    the commit, with every file of the tool and with the interpreter, so a record is never read for something else. None for a
    folder, whose files may change."""
    if os.path.isdir(os.path.join(what, harness.ADDON_NAME)):
        return None
    commit = subprocess.run(["git", "-C", REPO, "rev-parse", what + "^{commit}"], capture_output=True, text=True).stdout.strip()
    h = hashlib.sha256(f"{commit} {name} {seed} {lupa.__version__}".encode())
    for path in [__file__, SESSIONS, CLIENT, os.path.join(HERE, "harness.py"), os.path.join(HERE, "MockWoWAPI.lua")] + sorted(
            glob.glob(os.path.join(HERE, "fixtures", "*.lua"))):
        h.update(read(path).encode())
    return os.path.join(RECORDS, h.hexdigest()[:24] + ".txt")


def last_times(new=None):
    """The seconds of processor of each session the last time it was played; with `new`, writes them."""
    path = os.path.join(RECORDS, "seconds.json")
    if new is not None:
        os.makedirs(RECORDS, exist_ok=True)
        with open(path + f".{os.getpid()}", "w", encoding="utf-8") as f:
            json.dump(new, f)
        os.replace(path + f".{os.getpid()}", path)
        return new
    try:
        with open(path, encoding="utf-8") as f:
            return {k: float(v) for k, v in json.load(f).items()}
    except (OSError, ValueError, AttributeError, TypeError):
        return {}


def forget_old_records(days=14):
    """The records nobody used for a while."""
    for path in glob.glob(os.path.join(RECORDS, "*.txt")):
        if time.time() - os.path.getmtime(path) > days * 86400:
            os.remove(path)


# ---------------------------------------------------------------------------------------------------------------------
# What is said
# ---------------------------------------------------------------------------------------------------------------------
def compare(name, seed, old, new, most):
    """Prints the first differences of a session; returns how many lines differ."""
    a, b = [l for l in old if not l.startswith("#odd")], [l for l in new if not l.startswith("#odd")]
    if a == b:
        return 0
    first = next((i for i, (x, y) in enumerate(zip(a, b)) if x != y), min(len(a), len(b)))
    move = next((l for l in reversed(b[:first + 1]) if l.startswith("==")), "== (start)")
    stage = next((l for l in reversed(b[:first + 1]) if l.startswith("====")), "")
    print(f"\n{name}, seed {seed}: DIFFERENT, first after the move \"{move[3:] if not move.startswith('====') else move[5:]}\" ({stage[5:]})")
    window_a, window_b = a[first:first + 400], b[first:first + 400]
    shown = 0
    for line in difflib.ndiff(window_a, window_b):
        if line[:1] in "-+" and line[:2] != "? ":
            print(("  old " if line[0] == "-" else "  new ") + line[2:][:400])
            shown += 1
            if shown >= most:
                print("  ...")
                break
    return sum(1 for x, y in zip(a, b) if x != y) + abs(len(a) - len(b))


def report_coverage(root, entered, show):
    use(root)
    total = total_in = 0
    print(f"\n{'functions entered':>18}  file")
    for rel in COVERED:
        path = os.path.join(harness.ADDON, rel)
        if not os.path.isfile(path):
            continue
        lines = {line for src, line in entered if src == "@" + rel.replace("/", "\\")}
        fs = lua_functions.functions(path)
        missed = [f for f in fs if f.first not in lines]
        total += len(fs)
        total_in += len(fs) - len(missed)
        print(f"{len(fs) - len(missed):>9} of {len(fs):<5}  {rel}")
        if show:
            for f in missed:
                print(f"{'':>20}never: {f.name} ({f.first}-{f.last})")
    print(f"{total_in:>9} of {total:<5}  in all")


def report_conditions(asked, entered, show):
    """How many conditions of each file were both true and false in the sessions; with `show`, the others one by one."""
    was = {}
    for src, value in entered:
        if src.startswith("?"):
            f, n = map(int, src[1:].split())
            was[COVERED[f - 1], n] = was.get((COVERED[f - 1], n), 0) | value
    total = total_both = 0
    print(f"\n{'true and false':>18}  {'never asked':>11}  file")
    for rel, found in asked.items():
        states = [was.get((rel, n), 0) for n in range(len(found))]
        both, never = states.count(3), states.count(0)
        total, total_both = total + len(found), total_both + both
        print(f"{both:>9} of {len(found):<5}  {never:>11}  {rel}")
        if show:
            for (line, text), s in zip(found, states):
                if s != 3:
                    print(f"{'':>20}{rel}:{line}  {('never asked', 'never true ', 'never false')[s]}  {text[:160]}")
    print(f"{total_both:>9} of {total:<5}  in all")


def main(argv):
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("versions", nargs="*", help="OLD NEW: a git ref or a folder; one of them with --coverage")
    ap.add_argument("--seeds", type=int, default=1, help="play every session with this many seeds (the longer mode)")
    ap.add_argument("--long", action="store_true", help="also the sessions kept for the longer mode")
    ap.add_argument("--only", help="only these sessions, separated by commas")
    ap.add_argument("--jobs", type=int, default=max(1, (os.cpu_count() or 2) // 2), help="processes (default: half of the cores)")
    ap.add_argument("--most", type=int, default=12, help="differences shown for a session")
    ap.add_argument("--keep", help="write the records of both versions in this folder")
    ap.add_argument("--coverage", action="store_true", help="play one version and list the functions never entered, and how many conditions were both true and false")
    ap.add_argument("--conditions", action="store_true", help="with --coverage: also the conditions that were always the same, one by one")
    ap.add_argument("--fresh", action="store_true",
                    help="play the git refs again, without the records an earlier run kept in the temporary folder of the computer")
    ap.add_argument("--times", action="store_true", help="the seconds of processor of each session")
    ap.add_argument("--list", action="store_true", help="the sessions and what each one touches")
    ap.add_argument("--no-cache", action="store_true", help="compile every file again at every load")
    a = ap.parse_args(argv)
    specs = sessions()
    if a.list:
        for name, s in sorted(specs.items()):
            print(f"{name:14} {s['stages']} stage(s)  {s['about']}{'  (--long)' if s['long'] else ''}")
        return 0
    names = [n.strip() for n in a.only.split(",")] if a.only else sorted(n for n, s in specs.items() if a.long or not s["long"])
    unknown = [n for n in names if n not in specs]
    if unknown:
        ap.error("no session called " + ", ".join(unknown))
    a.coverage = a.coverage or a.conditions
    if len(a.versions) != (1 if a.coverage else 2):
        ap.error("one version with --coverage, two without")

    started = time.perf_counter()
    temp = tempfile.mkdtemp(prefix="au-compare-")
    try:
        roots = [version_folder(v, temp, f"v{i}") for i, v in enumerate(a.versions)]
        if a.coverage:
            source = roots[0]
            roots[0], asked = count_conditions(source, temp)
        caches = []
        for i in range(len(roots)):
            caches.append(None if a.no_cache else os.path.join(temp, f"cache{i}").replace("\\", "/"))
            if caches[i]:
                os.makedirs(caches[i])
        # the longest sessions first, so that the processes end together: by the seconds of the last time, or by their logins
        took = last_times()
        order = sorted(names, key=lambda n: -took.get(n, 4.0 * specs[n]["stages"]))
        tasks = [(r, n, s, c, a.coverage) for s in range(1, a.seeds + 1) for n in order for r, c in zip(roots, caches)]
        names_of = dict(zip(roots, a.versions))
        kept = {t: remembered(names_of[t[0]], t[1], t[2]) if not (a.fresh or a.coverage) else None for t in tasks}
        results = {t[:4]: (read(p).split("\n"), set(), 0.0) for t, p in kept.items() if p and os.path.isfile(p)}
        for path in (p for t, p in kept.items() if t[:4] in results):
            os.utime(path)                       # used today
        forget_old_records()
        if results:
            print(f"  {len(results)} records of an earlier run used (--fresh plays them again)")
        tasks = [t for t in tasks if t[:4] not in results]
        for t, result in zip(tasks, run(tasks, a.jobs)):
            results[t[:4]] = result
            took[t[1]] = round(result[2], 1)
            if kept[t] and not any(l.startswith(("NOT PLAYED", "SESSION BROKEN")) for l in result[0]):
                os.makedirs(RECORDS, exist_ok=True)
                with open(kept[t], "w", encoding="utf-8", newline="\n") as f:
                    f.write("\n".join(result[0]))
        if tasks and not a.coverage:
            last_times(took)
        if a.keep:
            os.makedirs(a.keep, exist_ok=True)
            for (root, n, s, c), (lines, _, _) in results.items():
                side = "only" if len(roots) == 1 else ("old", "new")[caches.index(c)] if c else ("old", "new")[roots.index(root)]
                with open(os.path.join(a.keep, f"{n}-{s}-{side}.txt"), "w", encoding="utf-8", newline="\n") as f:
                    f.write("\n".join(lines) + "\n")
        if a.times:
            for (root, n, s, c), (_, _, seconds) in sorted(results.items(), key=lambda r: -r[1][2]):
                print(f"{seconds:6.1f} s  {n}, seed {s}, {os.path.basename(root)}")
        broken = sorted({f"{n}: {l}" for (_, n, _, _), (lines, _, _) in results.items() for l in lines
                         if l.startswith(("NOT PLAYED", "SESSION BROKEN"))})
        for l in broken:
            print("  " + l)
        odd = sorted({l[5:] for lines, _, _ in results.values() for l in lines if l.startswith("#odd")})
        if odd:
            print("  note: a loop went through keys that have no order (tables or functions): " + "; ".join(odd))
        moves = sum(l.startswith("== ") for lines, _, _ in results.values() for l in lines) // len(roots)
        if a.coverage:
            entered = set().union(*(e for _, e, _ in results.values()))
            report_coverage(source, entered, True)
            report_conditions(asked, entered, a.conditions)
            print(f"{len(names)} sessions, {moves} moves, {time.perf_counter() - started:.0f} s")
            return 2 if broken else 0
        different = 0
        for s in range(1, a.seeds + 1):
            for n in names:
                old, new = (results[(r, n, s, c)][0] for r, c in zip(roots, caches))
                if compare(n, s, old, new, a.most):
                    different += 1
        said = sum(len(lines) for lines, _, _ in results.values()) // 2
        print(f"\n{'THE SAME' if not different else f'DIFFERENT in {different} of {len(names) * a.seeds} sessions'}: {a.versions[0]} and {a.versions[1]}, "
              f"{len(names)} sessions, {a.seeds} seed(s), {moves} moves, {said} lines compared, {time.perf_counter() - started:.0f} s")
        return 2 if broken else 1 if different else 0
    finally:
        shutil.rmtree(temp, ignore_errors=True)


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
