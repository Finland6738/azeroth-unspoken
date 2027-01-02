"""The layers of the code, the largest files and functions, and the pieces written more than once (CODE-1, docs/roadmap-code.md).

What it looks at, in the folders of the addon (the language packs are data and are not here):

  layers     who names whom through NS.<member>. A folder may use the ones below it; what goes up is an exception:
                 Core -> Engine, Systems, Integration, UI         Engine -> Systems, Integration, UI
                 Systems, Integration -> UI                       Data -> anything but the calls that register something
             The number is how many times a file names a member of the folder above.
  refresh    a system that calls a window to redraw it (NS.<window>:Refresh). The window should listen instead.
  replaced   a function of a module's table written in two files: the second takes the place of the first.
  asked      "is this part there?": a file that tests a function of its own module that another file adds to it.
  files      files of Core, Engine and Systems above FILE_LINES lines; the number is their lines.
  functions  functions of the same folders above FUNCTION_LINES lines; the lines are the compiler's (Tests/lua_functions.py).
  copies     the small helpers written again in each file (a local name for a common one is not a copy), and the two meanings of
             `Now`: the date, the clock of the session.
  gate       copies of "may the private narrator show a notice now?".

Today's exceptions are in Tests/layer_exceptions.json with their number. The numbers only go down: more than written there
fails, a new one fails, and fewer fails too, asking to write the lower number in the same pull request. `--lower` writes it
(and never raises one). To raise a number the file is changed by hand, and the pull request says why.

Before the real check the script breaks the code in memory, one way for each rule, and wants to see the rule fail.

Usage: python -I -X utf8 Tests/check_layers.py [addon folder] [--lower] [--list]     (exit code 1 if something is wrong)
"""
import glob
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import lua_functions  # noqa: E402

FOLDERS = ("Core", "Engine", "Systems", "Integration", "UI", "Data")
ABOVE = {"Core": ("Engine", "Systems", "Integration", "UI"), "Engine": ("Systems", "Integration", "UI"),
         "Systems": ("UI",), "Integration": ("UI",), "UI": (), "Data": FOLDERS}
REGISTERS = re.compile(r"^(Register|Add|Set)[A-Z]")       # what a data file is for
SIZED = ("Core", "Engine", "Systems")
FILE_LINES, FUNCTION_LINES = 900, 150
HELPERS = ("IsNumber", "EMPTY", "Clamp")
RULES = ("layers", "refresh", "replaced", "asked", "files", "functions", "copies", "gate")
EXCEPTIONS = os.path.join(HERE, "layer_exceptions.json")


def read_addon(addon):
    """{ "Systems/World.lua": text } of every Lua file of the folders."""
    out = {}
    for folder in FOLDERS:
        for path in sorted(glob.glob(os.path.join(addon, folder, "**", "*.lua"), recursive=True)):
            with open(path, encoding="utf-8") as f:
                out[os.path.relpath(path, addon).replace("\\", "/")] = f.read()
    return out


class Facts:
    """What one file says, read once: the proof measures the same files many times."""

    def __init__(self, text):
        self.text = text
        w = [x for _, x, _ in lua_functions.tokens(text)]
        n = len(w)
        w += [""] * 8                                       # so that looking ahead needs no check
        self.lines = text.count("\n") + (not text.endswith("\n"))
        self.named, self.makes, self.names, self.writes, self.tests = [], set(), {}, [], []
        self.copies, self.gate, self._functions = [], 0, None
        for i in range(n):
            x = w[i]
            if x == "NS" and w[i - 1] not in (".", ":") and w[i + 1] in (".", ":", "["):
                member = w[i + 2]                           # NS.member, NS:member, NS["member"]
                self.named.append((member, w[i + 3:i + 5] == [":", "Refresh"]))
                if w[i - 1] == "function" or (w[i + 1] == "." and w[i + 3] == "=" and w[i + 4] != "="):
                    self.makes.add(member)
                    if w[i + 3] == "=" and w[i + 4][:1].isalpha():
                        self.names[w[i + 4]] = member       # NS.Relationships = R
                if member == "Narrator" and w[i + 3:i + 5] == [".", "Notice"] and w[i + 5] != "(":
                    self.gate += 1                          # each copy of the gate asks whether a notice can be shown
            elif x == "local":
                self._local(w, i)
            elif x == "function" and w[i + 2] in (".", ":") and w[i + 4] == "(":
                self.writes.append((w[i + 1], w[i + 3]))
            elif w[i + 1] == "." and w[i - 1] not in (".", ":"):
                if w[i + 3:i + 5] == ["=", "function"]:
                    self.writes.append((x, w[i + 2]))
                elif w[i + 3] in ("and", "then"):
                    self.tests.append((x, w[i + 2]))

    def _local(self, w, i):
        """A helper written again, or the names the file gives to other modules: local Compat, R = NS.Compat, NS.Relationships"""
        name = w[i + 2] if w[i + 1] == "function" else w[i + 1]
        again = w[i + 1] == "function" or (w[i + 2] == "=" and w[i + 3] in ("function", "{"))
        if not again:
            pass                                            # a local name for a common helper is not a copy
        elif name in HELPERS:
            self.copies.append(name)
        elif name == "Now":
            body = w[i:w.index("end", i) if "end" in w[i:] else None]
            self.copies.append("Now (the clock of the session)" if "GetTime" in body else "Now (the date)")
        left, j = [w[i + 1]], i + 2
        while w[j] == ",":
            left.append(w[j + 1])
            j += 2
        if w[j] != "=":
            return
        j += 1
        for name in left:
            if w[j:j + 2] != ["NS", "."] or w[j + 3] in (".", ":", "(", "[", "and", "or"):
                return
            self.names[name] = w[j + 2]
            if w[j + 3] != ",":
                return
            j += 4

    @property
    def functions(self):
        if self._functions is None:
            self._functions = lua_functions.functions_of(self.text)
        return self._functions


_facts = {}


def facts_of(text):
    if text not in _facts:
        _facts[text] = Facts(text)
    return _facts[text]


def folder_of(path):
    return path.split("/", 1)[0]


def measure(files):
    """{ rule: { where: number } } of a set of files."""
    found = {rule: {} for rule in RULES}

    def add(rule, where, n=1):
        found[rule][where] = found[rule].get(where, 0) + n

    facts = {path: facts_of(text) for path, text in files.items()}
    owner = {}                                              # member of NS -> the file that makes it
    for path, f in facts.items():
        for member in f.makes:
            owner.setdefault(member, path)
    written = {}                                            # (module, function) -> the files that write it
    for path, f in facts.items():
        here = folder_of(path)
        for member, refresh in f.named:
            home = owner.get(member)
            if not home or home == path:
                continue
            there = folder_of(home)
            if there in ABOVE[here] and here != there and not (here == "Data" and REGISTERS.match(member)):
                add("layers", f"{path} -> {there}")
            if refresh and here != "UI" and there == "UI":
                add("refresh", path)
        for name, function in f.writes:
            if name in f.names:
                written.setdefault((f.names[name], function), []).append(path)
    for (module, function), paths in written.items():
        if len(set(paths)) > 1:
            add("replaced", f"{module}.{function}", len(set(paths)) - 1)
    for path, f in facts.items():
        own = {m for m in f.names.values() if owner.get(m) == path}
        for name, function in f.tests:
            for module in own if name == "self" else {f.names.get(name)} & own:
                by = written.get((module, function), [])
                if by and path not in by:
                    add("asked", path)
        if folder_of(path) not in SIZED:
            continue
        if f.lines > FILE_LINES:
            add("files", path, f.lines)
        for g in f.functions:
            if g.lines > FUNCTION_LINES:
                add("functions", f"{path} {g.name}", g.lines)
        for name in f.copies:
            add("copies", name)
        if f.gate:
            add("gate", path, f.gate)
    return found


def problems(found, allowed):
    """What is above and below the written numbers: two lists of (rule, where, now, written)."""
    up, down = [], []
    for rule in RULES:
        now, was = found[rule], allowed.get(rule, {})
        for where in sorted(set(now) | set(was)):
            n, m = now.get(where, 0), was.get(where, 0)
            if n != m:
                (up if n > m else down).append((rule, where, n, m))
    return up, down


# one small change for each rule, done in memory: (rule, file, text added at its end or a replacement)
PROOF = (
    ("layers", "Engine/Pacing.lua", "\nlocal _ = NS.World\n", "the engine names a system"),
    ("layers", "Core/Keywords.lua", "\nlocal _ = NS.JournalFrame\n", "the core names a window"),
    ("layers", "Data/Themes.lua", "\nNS.Engine:Pick()\n", "a data file calls the engine"),
    ("refresh", "Systems/Nemesis.lua", "\nlocal function Again() NS.JournalFrame:Refresh() end\n", "a system redraws a window"),
    ("replaced", "Systems/Companion.lua", "\nlocal Rel = NS.Relationships\nfunction Rel:Sanitize() end\n", "a part replaces a function"),
    ("asked", "Systems/Relationships.lua", ("function R:OnInit(", "function R:Ask() if self.FoeNotice then return 1 end end\nfunction R:OnInit("),
     "the main file asks for a part"),
    ("files", "Systems/Relationships.lua", "\n-- one more line\n", "the largest file grows"),
    ("files", "Engine/Traits.lua", "\n" * 900, "a new large file"),
    ("functions", "Engine/Validator.lua", ("function Validator:Run(opts)\n", "function Validator:Run(opts)\n\n"), "the longest function grows"),
    ("functions", "Engine/Traits.lua", "\nlocal function Long()\n" + "\n" * 150 + "end\n", "a new long function"),
    ("copies", "Systems/Bard.lua", "\nlocal function Clamp(v) return v end\n", "one more copy of a helper"),
    ("copies", "Systems/Bard.lua", "\nlocal function Now() return time() end\n", "one more Now"),
    ("gate", "Systems/World.lua", "\nlocal function Free() return NS.Narrator and NS.Narrator.Notice and not NS.paused end\n", "one more gate"),
)


def prove(files, found):
    """Every rule fails when the code breaks it: the list of the changes not seen."""
    missed = []
    for rule, path, change, what in PROOF:
        text = files[path]
        changed = text + change if isinstance(change, str) else text.replace(change[0], change[1], 1)
        up, _ = problems(measure({**files, path: changed}), found)
        if changed == text or not any(p[0] == rule for p in up):
            missed.append(f"{rule}: {what} ({path})")
    # and fewer than written is seen too
    fewer = {**found, "gate": {k: v + 1 for k, v in found["gate"].items()}}
    if found["gate"] and not problems(found, fewer)[1]:
        missed.append("a number that went down")
    return missed


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    addon = args[0] if args else os.path.join(os.path.dirname(HERE), "AzerothUnspoken")
    files = read_addon(addon)
    found = measure(files)
    with open(EXCEPTIONS, encoding="utf-8") as f:
        allowed = json.load(f)
    if "--list" in sys.argv:
        for rule in RULES:
            print(f"{rule} ({sum(found[rule].values())})")
            for where, n in sorted(found[rule].items(), key=lambda x: (-x[1], x[0])):
                print(f"  {n:5}  {where}")
    missed = prove(files, found)
    for m in missed:
        print(f"  FAIL  the rule does not see its change: {m}")
    print(f"  {'ok  ' if not missed else 'FAIL'}  {len(PROOF) + 1} changes made on purpose, {len(missed)} not seen")
    up, down = problems(found, allowed)
    if "--lower" in sys.argv and down:
        for rule, where, n, _ in down:
            if n:
                allowed[rule][where] = n
            else:
                del allowed[rule][where]
        with open(EXCEPTIONS, "w", encoding="utf-8", newline="\n") as f:
            json.dump(allowed, f, indent="\t", ensure_ascii=False, sort_keys=True)
            f.write("\n")
        print(f"  {len(down)} numbers lowered in Tests/layer_exceptions.json")
        down = []
    for rule, where, n, m in up:
        print(f"  FAIL  {rule}: {where}: {n}, at most {m}" + ("" if m else " (a new exception)"))
    for rule, where, n, m in down:
        print(f"  FAIL  {rule}: {where}: now {n}, written {m}: lower the number (Tests/check_layers.py --lower)")
    for rule in RULES:
        print(f"  {'FAIL' if any(p[0] == rule for p in up + down) else 'ok  '}  {rule}: {len(found[rule])} exceptions, {sum(found[rule].values())} in all")
    return 1 if missed or up or down else 0


if __name__ == "__main__":
    sys.exit(main())
