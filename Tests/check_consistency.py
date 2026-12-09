"""Consistency of what the repository says about itself (#484, M-14; #399, B-40).

* Versions: the `## Version` of every .toc, the latest release of the CHANGELOG, the sentence "the latest is ..." of its
  introduction, the READMEs and the footer of the wiki all name the same release.
* Numbers: the intentions, the variants per language and the voices the READMEs quote are the validator's own numbers.
* SavedVariables of releases: every Tests/fixtures/saved-<version>.lua, written by that release itself
  (Tests/make_saved_fixture.py), loads into today's addon without an error, reaches today's versions of the saved data
  and loads a second time without changing them (ADR 0006).

Usage: python -I -X utf8 Tests/check_consistency.py [addon folder]
"""
import glob
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import harness  # noqa: E402  (reads sys.argv[1] as the addon folder)
from harness import ROOT, ADDON, load_addon  # noqa: E402

FAILURES = []


def check(cond, msg):
    print(("  ok  " if cond else "  FAIL  ") + msg)
    if not cond:
        FAILURES.append(msg)
    return cond


def read(rel):
    with open(os.path.join(ROOT, rel), encoding="utf-8") as f:
        return f.read()


# ---------------------------------------------------------------------------------------------------------------------
print("\nVERSIONS")
versions = {}
for toc in sorted(glob.glob(os.path.join(ROOT, "AzerothUnspoken*", "AzerothUnspoken*.toc"))):
    m = re.search(r"^## Version:\s*(\S+)", open(toc, encoding="utf-8").read(), re.M)
    if m:
        versions[os.path.basename(toc)] = m.group(1)
current = versions.get("AzerothUnspoken.toc")
check(current is not None, f"the core .toc has a version ({current})")
check(len(set(versions.values())) == 1, f"every .toc names the same version ({sorted(set(versions.values()))})")

changelog = read("CHANGELOG.md")
released = re.findall(r"^## \[(\d+\.\d+\.\d+)\]", changelog, re.M)
check(bool(released) and released[0] == current, f"the latest release of the CHANGELOG is the .toc's ({released[:1]} / {current})")
m = re.search(r"the latest is `(\d+\.\d+\.\d+)`", changelog)
check(m is not None and m.group(1) == current, f"the CHANGELOG introduction says the latest is {current} ({m and m.group(1)})")
check("## [Unreleased]" in changelog, "the CHANGELOG has its Unreleased section")
for rel, pattern in (("README.md", r"version (\d+\.\d+\.\d+) in the `\.toc`"), ("README.it.md", r"versione (\d+\.\d+\.\d+) nel `\.toc`")):
    m = re.search(pattern, read(rel))
    check(m is not None and m.group(1) == current, f"{rel} says the .toc version is {current} ({m and m.group(1)})")
for rel, pattern in (("README.md", r"The latest release is \*\*(\d+\.\d+\.\d+)\*\*"), ("README.it.md", r"L'ultima release è la \*\*(\d+\.\d+\.\d+)\*\*")):
    m = re.search(pattern, read(rel))
    check(m is not None and m.group(1) == current, f"{rel} names the latest release {current} ({m and m.group(1)})")
m = re.match(r"Azeroth Unspoken (\d+\.\d+\.\d+)", read("docs/wiki/_Footer.md"))
check(m is not None and m.group(1) == current, f"the wiki footer names {current} ({m and m.group(1)})")

# ---------------------------------------------------------------------------------------------------------------------
print("\nNUMBERS (the validator's, quoted by the READMEs)")
lua, ns = load_addon(with_example=False)
val = lua.eval("function() return AzerothUnspoken.Validator:Run() end")()
intentions = val.stats.phrases
variants = max(v for v in val.stats.byLang.values())
speakers = {k: v for k, v in val.stats.speakers.items()}
print(f"  validator: {intentions} intentions, {variants} variants per language, voices {speakers}")


def num(text):
    return int(text.replace(",", "").replace(".", ""))


en, it = read("README.md"), read("README.it.md")
m = re.search(r"\*\*([\d,]+) intentions\*\*", en)
check(m is not None and num(m.group(1)) == intentions, f"README.md: intentions {m and m.group(1)} = {intentions}")
m = re.search(r"\*\*([\d,]+) variants per language\*\*", en)
check(m is not None and num(m.group(1)) == variants, f"README.md: variants {m and m.group(1)} = {variants}")
m = re.search(r"\*character\* ([\d,]+), \*inner voice\* ([\d,]+), \*narrator\* ([\d,]+), \*NPC\* ([\d,]+)", en)
got = tuple(num(x) for x in m.groups()) if m else None
want = (speakers.get("character"), speakers.get("inner"), speakers.get("narrator"), speakers.get("npc"))
check(got == want, f"README.md: voices {got} = {want}")
m = re.search(r"\*\*([\d.]+) intenzioni\*\*", it)
check(m is not None and num(m.group(1)) == intentions, f"README.it.md: intentions {m and m.group(1)} = {intentions}")
m = re.search(r"\*\*([\d.]+) varianti per lingua\*\*", it)
check(m is not None and num(m.group(1)) == variants, f"README.it.md: variants {m and m.group(1)} = {variants}")
m = re.search(r"oggi ([\d.]+)\)", it)
check(m is not None and num(m.group(1)) == intentions, f"README.it.md: the target paragraph says {m and m.group(1)} today")
m = re.search(r"\(([\d,]+) today\)", en)
check(m is not None and num(m.group(1)) == intentions, f"README.md: the target paragraph says {m and m.group(1)} today")

# ---------------------------------------------------------------------------------------------------------------------
print("\nSAVEDVARIABLES OF RELEASES")


def get(rt, expr):
    return rt.eval("function() return " + expr + " end")()


# the fixtures were written in a session that started at the mock's epoch: load them a day later, as a player would
LATER = 1700000000 + 86400
fixtures = sorted(glob.glob(os.path.join(HERE, "fixtures", "saved-*.lua")))
check(len(fixtures) >= 1, f"fixtures of real releases exist ({len(fixtures)})")
now_schema = get(lua, "AzerothUnspoken.Config.SCHEMA_VERSION")
now = {"relationships": get(lua, "AzerothUnspoken.Relationships.VERSION"), "memories": get(lua, "AzerothUnspoken.LivingMemory.VERSION"),
       "arcs": get(lua, "AzerothUnspoken.StoryArcs.VERSION"), "personality": get(lua, "AzerothUnspoken.Personality.VERSION")}
for path in fixtures:
    name = os.path.basename(path)[len("saved-"):-len(".lua")]
    body = [l for l in open(path, encoding="utf-8").read().split("\n") if l and not l.startswith("--")]
    glob_text, char_text = body[0], body[1]
    rt, nsr = load_addon(glob_text, char_text, with_example=False, zone="Durotar", epoch=LATER)
    errors = [str(e.message if hasattr(e, "message") else e) for e in nsr.Diagnostics.errors.values()]
    errors = [e for e in errors if "client locale" not in e]
    check(not errors, f"release {name}: loads without an error ({errors[:1]})")
    check(get(rt, "AzerothUnspokenDB.schemaVersion") == now_schema and get(rt, "AzerothUnspokenCharacterDB.schemaVersion") == now_schema,
          f"release {name}: schemaVersion is today's ({now_schema})")
    for module, field in (("relationships", "relationships"), ("memories", "memories"), ("arcs", "arcs")):
        v = get(rt, f"AzerothUnspokenCharacterDB.{field} and AzerothUnspokenCharacterDB.{field}.version")
        check(v is None or v == now[module], f"release {name}: {module}.version is today's ({v} / {now[module]})")
    check(get(rt, "AzerothUnspokenCharacterDB.relationships.npcs[1234] ~= nil"), f"release {name}: the NPC met is still there")
    check(get(rt, "AzerothUnspokenCharacterDB.relationships.players['Aldric-Stormrage'].user.note") == "He saved my life",
          f"release {name}: what the player wrote about a person is kept")
    # a second load of what the first one saved changes nothing in the shape
    again_g = rt.eval("function() return SERIALIZE(AzerothUnspokenDB) end")()
    again_c = rt.eval("function() return SERIALIZE(AzerothUnspokenCharacterDB) end")()
    rt2, ns2 = load_addon(again_g, again_c, with_example=False, zone="Durotar", epoch=LATER)
    same = (get(rt2, "AzerothUnspokenCharacterDB.relationships.version") == get(rt, "AzerothUnspokenCharacterDB.relationships.version")
            and get(rt2, "AzerothUnspokenDB.schemaVersion") == now_schema)
    check(same, f"release {name}: a second load keeps the same versions")
    errors2 = [e for e in (str(x.message if hasattr(x, "message") else x) for x in ns2.Diagnostics.errors.values()) if "client locale" not in e]
    check(not errors2, f"release {name}: the second load raises nothing")

print("\n" + ("CONSISTENCY: OK" if not FAILURES else f"CONSISTENCY: {len(FAILURES)} FAILED"))
sys.exit(1 if FAILURES else 0)
