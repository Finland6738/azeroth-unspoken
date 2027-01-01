"""Checks of the release packages (tools/package_release.py; ADR 0061, docs/specs/romance.md point 12.3; run by
run_tests.py).

1. In a throwaway git repository (a tree, no commit): the base folder, a regional folder, a language folder and an 18+
   folder (`## X-AzerothUnspoken-Romance: 18`). The main zip, the one CurseForge receives, holds the first three and
   never the 18+ folder; a second zip holds the 18+ folder alone.
2. In this repository: the 18+ pack's .toc is the one of point 12.1 (LoadOnDemand, the Romance field, the dependency),
   and at HEAD (when git tracks the folder) the split puts it out of the main package.
3. The packager never names CurseForge as a place for the second zip.
4. The licence texts (#391): both zips carry LICENSE, LICENSE-CONTENT.md and LICENSING.md in their main folder, as
   they are at the commit, and the build stops when one is missing. Checked in the throwaway repository and on the zips
   of this repository at HEAD.
5. The folders of earlier versions (ADR 0063): the packager's list is the addon's, none is in the repository, and the
   installer removes them from the AddOns folder.
6. One folder per language (ADR 0063): the language folders are those of tools/languages.py, every one has the same
   Texts/ tree, every one but English has its interface under Interface/ (the same files as the core's Data/enUS, plus
   Bindings.lua) and the core lists no interface of another language, its .toc lists every .lua of the folder and
   nothing else, a file of the old layout left on disk by an update is not listed (so it never loads: also the old
   AzerothUnspoken/Data/<lang>/*.lua of the interface), and the regional texts read at login with the largest regional
   rules folder stay under 75% of Packs.KEEP_KB.

7. The third-party libraries (tools/fetch_libs.py, ADR 0069): the files under AzerothUnspoken/Libs/ are the pinned
   bytes and nothing else is there, git tracks exactly them and converts nothing, the .toc lists their .lua before the
   addon's own files, the main zip of HEAD and a local install (into a temporary AddOns folder) hold the same bytes,
   and azeroth-lib's Comm is nowhere. The check itself reports a changed and an unknown file.

8. The kit (ADR 0071): .pkgmeta names azeroth-kit alone, at a tag, in a folder outside the addon folders that git
   ignores and tracks nothing of; kit.toml lists the folders of the main package (so not the 18+ pack), their .toc files
   and the languages; no .toc and no .xml loads the kit; no zip of HEAD and no local install holds it or kit.toml. The same
   result with the fetched copy and without it: whether the copy is the right one is the job of `tools/kit.py check`.
   ROUND 2 (docs/roadmap-kit.md, steps KIT-1 and KIT-4) is the one that changes this section. Each rule is also tried on a bad example.

Usage: python -I -X utf8 Tests/check_package.py. Exits with 1 if something fails.
"""
import contextlib
import hashlib
import io
import os
import re
import shutil
import subprocess
import sys
import tempfile
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, os.path.join(ROOT, "tools"))
import fetch_libs  # noqa: E402
import install_addon  # noqa: E402
import kit  # noqa: E402  (the copy of azeroth-kit, never edited here)
import languages as tool_languages  # noqa: E402
import package_release  # noqa: E402

ADULT = "AzerothUnspoken_Romance18"
FAILURES = []


def check(cond, msg):
    print(("  ok  " if cond else "  ERROR  ") + msg)
    if not cond:
        FAILURES.append(msg)
    return cond


def write(root, rel, text):
    path = os.path.join(root, rel)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8", newline="") as f:
        f.write(text)


def tops(path):
    """The top-level folders of a zip."""
    with zipfile.ZipFile(path) as z:
        return sorted({n.split("/")[0] for n in z.namelist() if "/" in n})


def fake_repository(tmp):
    """A git repository with four addon folders and a tree of them (returned): no commit, so no author is needed."""
    subprocess.run(["git", "init", "-q", tmp], check=True)
    subprocess.run(["git", "-C", tmp, "config", "core.autocrlf", "false"], check=True)
    write(tmp, "AzerothUnspoken/AzerothUnspoken.toc", "## Interface: 16001\n## Version: 9.9.9\n\nCore.lua\n")
    write(tmp, "AzerothUnspoken/Core.lua", "-- base\n")
    write(tmp, "AzerothUnspoken_Kalimdor/AzerothUnspoken_Kalimdor.toc",
          "## Interface: 16001\n## LoadOnDemand: 1\n## X-AzerothUnspoken-Region: kalimdor\n\nA.lua\n")
    write(tmp, "AzerothUnspoken_Kalimdor/A.lua", "-- region\n")
    write(tmp, "AzerothUnspoken_enUS/AzerothUnspoken_enUS.toc",
          "## Interface: 16001\n## LoadOnDemand: 1\n## X-AzerothUnspoken-Language: enUS\n\nT.lua\n")
    write(tmp, "AzerothUnspoken_enUS/T.lua", "-- texts\n")
    write(tmp, f"{ADULT}/{ADULT}.toc", "## Interface: 16001\n## Dependencies: AzerothUnspoken\n## LoadOnDemand: 1\n"
          "## X-AzerothUnspoken-Romance: 18\n\nRegistry.lua\n")
    write(tmp, f"{ADULT}/Registry.lua", "-- 18+\n")
    write(tmp, "README.md", "not an addon folder\n")
    for name in package_release.LICENCES:
        write(tmp, name, f"the text of {name}\n")
    subprocess.run(["git", "-C", tmp, "add", "-A"], check=True)
    return subprocess.run(["git", "-C", tmp, "write-tree"], check=True, capture_output=True, text=True).stdout.strip()


def toc(folder):
    """The metadata and the files (forward slashes) of the .toc of a folder of the repository."""
    meta, files = {}, []
    for line in open(os.path.join(ROOT, folder, folder + ".toc"), encoding="utf-8").read().splitlines():
        m = re.match(r"##\s*([^:]+):\s*(.*)$", line.strip())
        if m:
            meta[m.group(1).strip()] = m.group(2).strip()
        elif line.strip() and not line.startswith("#"):
            files.append(line.strip().replace("\\", "/"))
    return meta, files


def lua_files(folder):
    out = []
    for base, _, names in os.walk(os.path.join(ROOT, folder)):
        out += [os.path.relpath(os.path.join(base, n), os.path.join(ROOT, folder)).replace(os.sep, "/")
                for n in names if n.endswith(".lua")]
    return sorted(out)


# the root files a language folder had before ADR 0063: an update extracted over the old folder leaves them on disk
OLD_ROOT_FILES = ["Combat.lua", "Spells.lua", "Life.lua", "Exploration.lua", "Social.lua", "Classes.lua", "Soul.lua",
                  "Emotions.lua", "Memory.lua", "Relations.lua", "Context.lua", "World.lua", "Situations.lua",
                  "Monologues.lua", "Dialogues.lua", "Romance.lua", "Arcs.lua"]


HEAD_ZIPS = []


def head_zips():
    """The zips of this repository at HEAD, built once for the sections that look inside them (main() deletes them)."""
    if not HEAD_ZIPS:
        HEAD_ZIPS.append(tempfile.mkdtemp(prefix="au_head_"))
        HEAD_ZIPS.append(package_release.build(ROOT, "HEAD", HEAD_ZIPS[0]))
    return HEAD_ZIPS[1]


def check_licences(root, ref, out, label):
    """Each zip of `out` holds every licence text of `ref` in its main folder."""
    for path, folders, where in out:
        folder = "AzerothUnspoken" if where == "curseforge" else folders[0]
        with zipfile.ZipFile(path) as z:
            names = set(z.namelist())
            for name in package_release.LICENCES:
                inside = f"{folder}/{name}"
                want = subprocess.run(["git", "-C", root, "show", f"{ref}:{name}"], check=True, capture_output=True).stdout
                check(inside in names and z.read(inside) == want, f"{label}: {os.path.basename(path)} holds {inside}")
            check(z.testzip() is None, f"{label}: {os.path.basename(path)} reads back whole")


def check_licences_missing(tmp):
    """A tree without one of the licence texts builds nothing."""
    subprocess.run(["git", "-C", tmp, "rm", "-q", "--cached", "LICENSE"], check=True)
    tree = subprocess.run(["git", "-C", tmp, "write-tree"], check=True, capture_output=True, text=True).stdout.strip()
    out_dir = os.path.join(tmp, "build_missing")
    try:
        package_release.build(tmp, tree, out_dir)
        check(False, "without LICENSE the build stops")
    except SystemExit as e:
        check("LICENSE" in str(e) and not os.path.exists(out_dir), f"without LICENSE the build stops: {e}")


def check_retired():
    print("5) folders of earlier versions")
    src = open(os.path.join(ROOT, "AzerothUnspoken", "Core", "Packs.lua"), encoding="utf-8").read()
    block = re.search(r"Packs\.RETIRED = \{(.*?)\n\}", src, re.S)
    lua_list = ["AzerothUnspoken" + s for s in re.findall(r'ADDON \.\. "([^"]+)"', block.group(1) if block else "")]
    check(lua_list == list(package_release.RETIRED), f"the packager's list is the addon's ({len(lua_list)} folders)")
    for name in package_release.RETIRED:
        check(not os.path.exists(os.path.join(ROOT, name)), f"{name} is not in the repository")
    tmp = tempfile.mkdtemp(prefix="au_retired_")
    try:
        for name in (package_release.RETIRED[0], "AzerothUnspoken_Kalimdor", "SomeoneElse"):
            write(tmp, name + "/x.lua", "-- x\n")
        with contextlib.redirect_stdout(io.StringIO()) as out:
            found = install_addon.remove_retired(tmp, check_only=True)
        check(found == [package_release.RETIRED[0]] and os.path.isdir(os.path.join(tmp, found[0])),
              "--check reports a retired folder and keeps it")
        with contextlib.redirect_stdout(io.StringIO()) as out:
            install_addon.remove_retired(tmp)
        check(sorted(os.listdir(tmp)) == ["AzerothUnspoken_Kalimdor", "SomeoneElse"],
              f"the installer removes the retired folder only: {sorted(os.listdir(tmp))}")
        check(package_release.RETIRED[0] in out.getvalue() and "removed" in out.getvalue(), "and says so")
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


def check_languages():
    print("6) one folder per language")
    folders = [d for d in sorted(os.listdir(ROOT)) if d.startswith("AzerothUnspoken_")
               and os.path.isfile(os.path.join(ROOT, d, d + ".toc"))]
    languages = [d for d in folders if "X-AzerothUnspoken-Language" in toc(d)[0]
                 and "X-AzerothUnspoken-Region" not in toc(d)[0]]
    listed = sorted(tool_languages.folder(code) for code, _, _ in tool_languages.LANGUAGES)
    check(languages == listed, f"the language folders are those of tools/languages.py: {languages}")
    names = {code: word for code, _, word in tool_languages.LANGUAGES}
    trees, interfaces = {}, {}
    for d in languages:
        meta, files = toc(d)
        lang = d[len("AzerothUnspoken_"):]
        word = names.get(lang, lang)
        check(meta.get("X-AzerothUnspoken-Language") == lang, f"{d}: X-AzerothUnspoken-Language is {lang}")
        check(meta.get("Title") == "Azeroth Unspoken: " + word, f"{d}: title {meta.get('Title')!r}")
        check(bool(meta.get("X-AzerothUnspoken-Language-Name")), f"{d}: the language's name in its .toc")
        check("remove" in meta.get("Notes", "") and meta.get("LoadOnDemand") == "1", f"{d}: notes and LoadOnDemand")
        check(sorted(files) == lua_files(d) and len(files) == len(set(files)),
              f"{d}: the .toc lists every .lua of the folder, once ({len(files)})")
        check(not [f for f in OLD_ROOT_FILES if f in files],
              f"{d}: no file of the old layout is listed, so one left on disk by an update never loads")
        trees[d] = [f for f in files if f.startswith("Texts/")]
        interfaces[d] = [f for f in files if f.startswith("Interface/")]
        check(files == [f for f in files if f == "Codec.lua"] + interfaces[d] + trees[d],
              f"{d}: the .toc lists Codec.lua, then Interface/, then Texts/")
    first = trees.get(languages[0], []) if languages else []
    for d, files in trees.items():
        check(files == first, f"{d}: the same Texts/ tree and file names, in the same order, as {languages[0]}")
    # LANG-3: the interface and grammar of every language but English are in its folder; English stays in the core
    core_dir = tool_languages.interface_dir(ROOT, tool_languages.CORE)
    core_ui = sorted(n for n in os.listdir(core_dir) if tool_languages.is_interface_file(n))
    core_toc = toc("AzerothUnspoken")[1]
    for d in languages:
        lang = d[len("AzerothUnspoken_"):]
        if lang == tool_languages.CORE:
            check(not interfaces[d], f"{d}: no Interface/, the English interface is the core's ({', '.join(core_ui)})")
            continue
        want = sorted("Interface/" + n for n in core_ui + list(tool_languages.INTERFACE_EXTRA))
        check(sorted(interfaces[d]) == want, f"{d}: Interface/ holds the core's interface files and Bindings.lua "
              f"({len(interfaces[d])} of {len(want)})")
        check(not [f for f in core_toc if f.startswith(f"Data/{lang}/")],
              f"the core's .toc lists no file of Data/{lang}: one left on disk by an update never loads")
        check(not os.path.isdir(os.path.join(ROOT, "AzerothUnspoken", "Data", lang)),
              f"AzerothUnspoken/Data/{lang} is gone from the repository")
    check(sorted(f for f in core_toc if f.startswith("Data/" + tool_languages.CORE + "/"))
          == sorted("Data/%s/%s" % (tool_languages.CORE, n) for n in core_ui),
          "the core's .toc lists the English interface files, all of them")
    kinds = {f.split("/")[1] for f in first if f.startswith("Texts/")}
    check(kinds == {"General", "Classes", "Races", "Continents", "Dungeons", "Regions"}, f"the contexts: {sorted(kinds)}")
    # ADR 0063 section 4.3: every area's source is read at login, and Packs:Trim bounds them with the rules' sources
    src = open(os.path.join(ROOT, "AzerothUnspoken", "Core", "Packs.lua"), encoding="utf-8").read()
    keep = int(re.search(r"^Packs\.KEEP_KB = (\d+)", src, re.M).group(1)) * 1024
    size = lambda d, files: sum(os.path.getsize(os.path.join(ROOT, d, f)) for f in files)   # noqa: E731
    rules = {d: size(d, toc(d)[1]) for d in folders if "X-AzerothUnspoken-Region" in toc(d)[0]}
    largest = max(rules.values())
    for d, files in trees.items():
        regional = size(d, [f for f in files if f.split("/")[:2] in
                            (["Texts", "Regions"], ["Texts", "Continents"], ["Texts", "Dungeons"])])
        check(0 < regional and regional + largest < 0.75 * keep,
              f"{d}: regional texts {regional / 1048576:.1f} MB + largest rules folder {largest / 1048576:.1f} MB under "
              f"75% of KEEP_KB ({0.75 * keep / 1048576:.0f} MB; above it, measure with /au prof before growing: ADR 0063)")


def git_out(*args):
    return subprocess.run(["git", "-C", ROOT, *args], check=True, capture_output=True).stdout.decode("utf-8")


def installed_files():
    """{path under AzerothUnspoken/Libs: bytes} after the installer ran into a temporary AddOns folder."""
    tmp = tempfile.mkdtemp(prefix="au_install_")
    before = os.environ.get("AU_ADDONS_DIR")
    os.environ["AU_ADDONS_DIR"] = tmp      # never the real AddOns folder: the variable wins over tools/local.ini
    try:
        with contextlib.redirect_stdout(io.StringIO()):
            code = install_addon.main([])
        check(code == 0, "the installer copies and compares every folder (temporary AddOns folder)")
        base = os.path.join(tmp, *fetch_libs.LIBS.split("/"))
        return {os.path.relpath(os.path.join(d, n), tmp).replace(os.sep, "/"): fetch_libs.read(os.path.join(d, n))
                for d, _, names in os.walk(base) for n in names}
    finally:
        if before is None:
            del os.environ["AU_ADDONS_DIR"]
        else:
            os.environ["AU_ADDONS_DIR"] = before
        shutil.rmtree(tmp, ignore_errors=True)


def check_libraries_can_fail():
    """A changed byte, a missing file and a file nobody listed are each reported (on a copy)."""
    tmp = tempfile.mkdtemp(prefix="au_libs_")
    try:
        shutil.copytree(os.path.join(ROOT, *fetch_libs.LIBS.split("/")), os.path.join(tmp, *fetch_libs.LIBS.split("/")))
        first = sorted(fetch_libs.wanted())[0]
        path = os.path.join(tmp, *first.split("/"))
        data = fetch_libs.read(path)
        with open(path, "wb") as f:
            f.write(data.replace(b"\n", b"\r\n"))
        check(any("not the pinned bytes" in p for p in fetch_libs.problems(tmp)), "self-test: changed line endings are reported")
        check(fetch_libs.key(path) not in fetch_libs.pinned(tmp), "self-test: and the changed file is no longer skipped")
        os.remove(path)
        check(any("missing" in p for p in fetch_libs.problems(tmp)), "self-test: a missing file is reported")
        write(tmp, fetch_libs.LIBS + "/Mine.lua", "-- ours\n")
        check(any("unknown" in p for p in fetch_libs.problems(tmp)), "self-test: an unlisted file is reported")
        with contextlib.redirect_stdout(io.StringIO()):
            code = fetch_libs.fetch(tmp, opener=lambda url: b"something else")
        check(code == 1 and not os.path.exists(path), "self-test: a download with another SHA-256 writes nothing")
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


def check_libraries():
    print("7) the third-party libraries")
    table = fetch_libs.wanted()
    found = fetch_libs.problems(ROOT)
    check(not found, f"{fetch_libs.LIBS}: {len(table)} file(s), the pinned bytes and nothing else"
          + ("" if not found else ": " + "; ".join(found)))
    tracked = [f for f in git_out("ls-files", "-z", "--", fetch_libs.LIBS).split("\0") if f]
    check(tracked == sorted(table), f"git tracks exactly them: {tracked}")
    attrs = git_out("check-attr", "text", "--", *sorted(table)).splitlines()
    check(len(attrs) == len(table) and all(line.endswith(": text: unset") for line in attrs),
          "git converts no byte of them (.gitattributes: -text)")
    check(not any("AzerothLib-Comm" in f for f in list(table) + fetch_libs.present(ROOT)),
          "azeroth-lib's Comm is not there (ADR 0002)")
    prefix = "AzerothUnspoken/"
    files = toc("AzerothUnspoken")[1]
    listed = [prefix + f for f in files if f.startswith("Libs/")]
    lua = [f for f in table if f.endswith(".lua")]
    check(sorted(listed) == sorted(lua) and files[:len(listed)] == [f[len(prefix):] for f in listed],
          f"the .toc lists every library .lua, first: {listed}")
    check(listed[:1] == [fetch_libs.LIBS + "/LibStub/LibStub.lua"], "LibStub is the first of them")

    with zipfile.ZipFile(head_zips()[0][0]) as z:
        inside = sorted(n for n in z.namelist() if n.startswith(fetch_libs.LIBS + "/") and not n.endswith("/"))
        check(inside == sorted(table), f"the main zip of HEAD holds them and no other file of Libs/ ({len(inside)})")
        check(all(n in inside and hashlib.sha256(z.read(n)).hexdigest() == sha for n, (_, sha) in table.items()),
              "with the pinned bytes")
        check(not any("AzerothLib-Comm" in n for n in z.namelist()), "and no Comm anywhere in the zip")

    copied = installed_files()
    check(sorted(copied) == sorted(table)
          and all(n in copied and hashlib.sha256(copied[n]).hexdigest() == sha for n, (_, sha) in table.items()),
          f"a local install holds them with the pinned bytes ({len(copied)})")
    check_libraries_can_fail()


KIT_DIR = "vendor/AzerothKit"
KIT_ONLY = {"kit.toml", ".pkgmeta", "kit.py", "kit.xml"}      # by name, lower case: never in a zip, wherever they are


def kit_in(names):
    """The paths (of a zip, or of an installed tree) that belong to the kit or to its tools."""
    return [n for n in names if "azerothkit" in n.lower() or n.lower().rsplit("/", 1)[-1] in KIT_ONLY]


def kit_loaded(text):
    """The lines of a .toc or an .xml that name the kit, or a file outside the folder of the addon."""
    lines = [line.strip() for line in text.splitlines() if not re.match(r"\s*#", line)]
    return [line for line in lines if re.search(r"(?i)azerothkit|\bkit\.xml|vendor[\\/]|\.\.[\\/]", line)]


def pkgmeta_problems(text):
    """What is wrong in .pkgmeta: it must say where the kit is fetched, and nothing about a package."""
    keys = re.findall(r"^([^\s#][^:]*):", text, re.M)
    out = [] if keys == ["externals"] else [f"only `externals` may be there: {keys}"]
    try:
        externals = kit.parse_externals(text)
    except kit.KitError as e:
        return out + [str(e)]
    if [(e.target, e.is_kit, e.path) for e in externals] != [(KIT_DIR, True, None)]:
        out.append(f"only the kit, in {KIT_DIR}: {[e.target for e in externals]}")
    return out + [f"{e.tag} is not a version of the kit" for e in externals if not kit.KIT_TAG.match(e.tag)]


def check_kit():
    print("8) the kit")
    pkgmeta = open(os.path.join(ROOT, ".pkgmeta"), encoding="utf-8").read()
    found = pkgmeta_problems(pkgmeta)
    check(not found, ".pkgmeta: the kit alone, at a tag" + "".join("; " + p for p in found))
    try:
        settings = kit.read_settings(ROOT)
    except kit.KitError as e:
        check(False, str(e))
        return
    folders = install_addon.addon_folders()
    adult = [d for d in folders
             if package_release.is_adult(open(os.path.join(ROOT, d, d + ".toc"), encoding="utf-8").read())]
    want = [d for d in folders if d not in adult]
    check(settings.folders == want and ADULT in adult, f"kit.toml: the folders of the main package, without the 18+ pack ({len(want)})")
    check(settings.toc == [f"{d}/{d}.toc" for d in want], "kit.toml: their .toc files")
    check(settings.languages == [code for code, _, _ in tool_languages.LANGUAGES], f"kit.toml: the languages {settings.languages}")
    check(KIT_DIR.split("/")[0] not in folders, f"{KIT_DIR} is outside every addon folder")
    ignored = ("vendor/AzerothKit/Kit.xml", "tools/.cache/x", "tools/local.ini")
    out = subprocess.run(["git", "-C", ROOT, "check-ignore", "--no-index", *ignored], capture_output=True, text=True).stdout
    check(out.split() == list(ignored), f"git ignores the kit, the cache and local.ini: {out.split()}")
    check(not git_out("ls-files", "--", "vendor"), "git tracks nothing of the kit")
    bad = []
    for path in git_out("ls-files", "-z", "--", *folders).split("\0"):
        if path.lower().endswith((".toc", ".xml")):
            bad += [f"{path}: {line}" for line in kit_loaded(open(os.path.join(ROOT, path), encoding="utf-8").read())]
    check(not bad, "no .toc and no .xml loads the kit" + "".join("; " + b for b in bad))
    for path, _, _ in head_zips():
        with zipfile.ZipFile(path) as z:
            bad = kit_in(z.namelist())
        check(not bad, f"{os.path.basename(path)} holds nothing of the kit {bad[:3] or ''}")
    bad = kit_in(rel for d in folders for base, _, names in os.walk(os.path.join(ROOT, d))
                 for rel in (os.path.relpath(os.path.join(base, n), ROOT).replace(os.sep, "/") for n in names))
    check(not bad, f"nothing of the kit in the folders the installer copies {bad[:3] or ''}")
    # the rules themselves
    for name in ("AzerothUnspoken/Libs/AzerothKit/UI/Theme.lua", "AzerothUnspoken/kit.toml", "AzerothUnspoken/UI/Kit.xml"):
        check(kit_in([name]) == [name], f"self-test: {name} in a zip is reported")
    for line in ("Libs\\AzerothKit\\Kit.xml", "..\\vendor\\AzerothKit\\Kit.xml", '<Include file="Kit.xml"/>'):
        check(kit_loaded(line) == [line], f"self-test: {line} is reported")
    check(not kit_loaded("# AzerothKit, later\nUI\\Theme.lua\n") and not kit_in(["AzerothUnspoken/UI/Theme.lua"]),
          "self-test: a comment and a file of ours are not")
    for changed, what in ((pkgmeta + "package-as: AzerothUnspoken\n", "a package name"),
                          (re.sub(r"tag: \S+", "tag: main", pkgmeta), "a branch for a tag"),
                          (pkgmeta.replace(KIT_DIR, "AzerothUnspoken/Libs/AzerothKit"), "another folder")):
        check(pkgmeta_problems(changed), f"self-test: .pkgmeta with {what} is reported")


def main():
    print("1) the split, in a throwaway repository")
    tmp = tempfile.mkdtemp(prefix="au_package_")
    try:
        tree = fake_repository(tmp)
        main_, adult = package_release.addon_folders(tmp, tree)
        check(main_ == ["AzerothUnspoken", "AzerothUnspoken_Kalimdor", "AzerothUnspoken_enUS"],
              f"the main package's folders: {main_}")
        check(adult == [ADULT], f"the 18+ folders: {adult}")
        out = package_release.build(tmp, tree, os.path.join(tmp, "build"))
        check(len(out) == 2, f"two zips ({len(out)})")
        first, second = out[0], out[-1]
        check(os.path.basename(first[0]) == "AzerothUnspoken-9.9.9.zip" and first[2] == "curseforge",
              f"the main zip: {os.path.basename(first[0])}, for CurseForge")
        check(ADULT not in tops(first[0]), "the main zip has no X-AzerothUnspoken-Romance folder")
        check(tops(first[0]) == main_, f"the main zip holds the other folders: {tops(first[0])}")
        with zipfile.ZipFile(first[0]) as z:
            check(not any("Romance" in n for n in z.namelist()), "not one file of the 18+ pack in the main zip")
        check(os.path.basename(second[0]) == f"{ADULT}-9.9.9.zip" and second[2] == "github",
              f"the second zip: {os.path.basename(second[0])}, for the GitHub release only")
        check(tops(second[0]) == [ADULT], f"the second zip holds the 18+ folder alone: {tops(second[0])}")
        check(package_release.is_adult("## Interface: 16001\n## X-AzerothUnspoken-Romance: 18\n"), "the field is read")
        check(not package_release.is_adult("## X-AzerothUnspoken-Region: kalimdor\n"), "a regional .toc is not 18+")
        check(not package_release.is_adult("## Notes: mentions X-AzerothUnspoken-Romance in passing\n"),
              "only the field itself counts, not a mention in another line")
        check_licences(tmp, tree, out, "throwaway repository")
        check_licences_missing(tmp)
    finally:
        shutil.rmtree(tmp, ignore_errors=True)

    print("2) this repository")
    toc_path = os.path.join(ROOT, ADULT, ADULT + ".toc")
    if check(os.path.isfile(toc_path), f"{ADULT}/{ADULT}.toc exists"):
        toc = open(toc_path, encoding="utf-8").read()
        check(package_release.is_adult(toc), "its .toc marks it as the 18+ pack")
        for line in ("## Interface: 16001", "## Title: Azeroth Unspoken - Romance 18+", "## Dependencies: AzerothUnspoken",
                     "## LoadOnDemand: 1", "## X-AzerothUnspoken-Romance: 18"):
            check(line in toc.splitlines(), f"its .toc has '{line}' (spec 12.1)")
    tracked = subprocess.run(["git", "-C", ROOT, "ls-tree", "--name-only", "HEAD", f"{ADULT}/{ADULT}.toc"],
                             capture_output=True, text=True).stdout.strip()
    if tracked:
        main_, adult = package_release.addon_folders(ROOT, "HEAD")
        check(ADULT not in main_ and ADULT in adult, "at HEAD the 18+ pack is out of the main package")
        check("AzerothUnspoken" in main_ and len(main_) > 5, f"at HEAD the main package keeps the others ({len(main_)})")
    else:
        print("  (the 18+ folder is not committed yet: the split at HEAD is checked once it is)")

    print("3) where the second zip goes")
    src = open(os.path.join(ROOT, "tools", "package_release.py"), encoding="utf-8").read()
    check("never uploaded to CurseForge" in src and "GitHub release ONLY" in src,
          "the packager says the 18+ zip goes to the GitHub release only")

    print("4) the licence texts in the zips of this repository")
    check(set(package_release.LICENCES) == {"LICENSE", "LICENSE-CONTENT.md", "LICENSING.md"}, "the three licence texts")
    try:
        check(len(head_zips()) >= 2, f"the main zip and the 18+ zip ({len(head_zips())})")
        check_licences(ROOT, "HEAD", head_zips(), "HEAD")
        check_retired()
        check_languages()
        check_libraries()
        check_kit()
    finally:
        shutil.rmtree(HEAD_ZIPS[0], ignore_errors=True)

    print(f"\nPackage check: {len(FAILURES)} failure(s).")
    return 1 if FAILURES else 0


if __name__ == "__main__":
    sys.exit(main())
