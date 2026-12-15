"""The peoples of WoW Forever (SKY-1, ADR 0066): every list of races of the repository follows the one table,
tools/archive/peoples.json. The list of eight races was Classic's, and lines, names and packs were written with it: this
check fails when one of the lists misses a people, or when the need model gives a people other classes.

Usage: python -I -X utf8 Tests/check_peoples.py   (exit code 1 if a check fails)

When Blizzard changes a race or a class: change the table, run this check, follow what it says is missing.

Since PLACES-1 (ADR 0067) it also keeps the list of places whole: the one table of the places is Data/Places.lua, and a
zone or an instance that misses its number, its continent, its pack, its landmarks or its entry in the need model fails
here. When Blizzard adds a place: write it in Data/Places.lua, run this check, follow what it says is missing.
"""
import glob
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, os.path.join(ROOT, "tools", "archive"))
import need  # noqa: E402
import packfiles  # noqa: E402

FAILURES = []
CLASSES = set(packfiles.CLASS_FILES)
PEOPLES = packfiles.peoples()
TOKENS = {p["token"] for p in PEOPLES}


def check(cond, msg):
    print(("  ok  " if cond else "  FAILED  ") + msg)
    if not cond:
        FAILURES.append(msg)


def read(*rel):
    with open(os.path.join(ROOT, *rel), encoding="utf-8") as f:
        return f.read()


def block(src, start, where):
    """The text between the braces of the table that starts at `start`."""
    i = src.find(start)
    if i < 0:
        check(False, "%s: %r not found (moved? then this check must follow it)" % (where, start))
        return ""
    i = j = src.index("{", i)
    depth = 0
    while True:
        depth += {"{": 1, "}": -1}.get(src[j], 0)
        if depth == 0:
            return src[i + 1:j]
        j += 1


def covers(found, where):
    missing = sorted(TOKENS - set(found))
    check(not missing, "%s knows every people%s" % (where, "" if not missing else ": missing " + ", ".join(missing)))


def table():
    print("THE TABLE (tools/archive/peoples.json)")
    names = [p["name"] for p in PEOPLES]
    check(len(set(names)) == len(names) and all(p["faction"] in ("Alliance", "Horde") for p in PEOPLES),
          "%d peoples, one entry per faction: %s" % (len(names), ", ".join(names)))
    check(all(set(p["classes"]) <= CLASSES and set(p.get("new", [])) <= set(p["classes"]) for p in PEOPLES),
          "their classes are classes of the game")
    pairs = {(p["token"], p["faction"]) for p in PEOPLES}
    check(len(pairs) == len(PEOPLES), "a token stands once per faction")


def model():
    print("\nTHE NEED MODEL (tools/archive/need_model.json)")
    m = need.load_model()
    races = m["races"]
    check(set(races) == {p["name"] for p in PEOPLES}, "the model counts the same peoples: " + ", ".join(sorted(races)))
    places = need.world()
    for p in PEOPLES:
        r = races.get(p["name"]) or {}
        same = r.get("token") == p["token"] and r.get("faction") == p["faction"] and r.get("start") == p["start"]
        check(same and set(r.get("classes") or []) == set(p["classes"]),
              "%s: token, faction, start zone and classes as in the table" % p["name"])
        check(p["start"] in places, "%s is a place of Data/Places.lua" % p["start"])


def folders():
    print("\nTHE LANGUAGE FOLDERS")
    covers(packfiles.RACE_FILES, "packfiles.RACE_FILES")
    for lang in ("enUS", "itIT"):
        folder = "AzerothUnspoken_" + lang
        toc = read(folder, folder + ".toc").replace("\\", "/")
        have = [t for t in TOKENS if os.path.isfile(os.path.join(ROOT, folder, "Texts", "Races", t + ".lua"))]
        covers(have, folder + "/Texts/Races/")
        covers(re.findall(r"^Texts/Races/([A-Za-z]+)\.lua", toc, re.M), folder + ".toc")


def data():
    print("\nTHE DATA OF THE ADDON")
    key = r"\b([A-Z][A-Za-z]+)\s*="
    covers(re.findall(key, block(read("AzerothUnspoken", "Data", "enUS", "Interface.lua"), "raceNames =", "enUS")),
           "raceNames in English")
    covers(re.findall(key, block(read("AzerothUnspoken_itIT", "Interface", "Interface.lua"), "raceNames =", "itIT")),
           "raceNames in Italian")
    rel = read("AzerothUnspoken", "Data", "Relationships.lua")
    nick = block(rel, "nicknames = {", "Data/Relationships.lua")
    covers(re.findall(key, block(nick, "races = {", "nicknames")), "the nicknames by race")
    arcs = block(read("AzerothUnspoken", "Data", "Arcs.lua"), "local STARTER_ZONE", "Data/Arcs.lua")
    covers(re.findall(r'race = "(\w+)"', arcs), "the start zones of the arcs")
    zones = dict(re.findall(r'race = "(\w+)".*?zone = "([^"]+)"', arcs))
    check(all(zones.get(p["token"]) == p["start"] for p in PEOPLES), "and each start zone is the table's")
    voc = read("AzerothUnspoken", "Data", "Vocabulary.lua")
    for name in ("cry", "faith_of"):
        body = block(voc, name + " = {", "Data/Vocabulary.lua")
        races = [x for v in re.findall(r"race = (\{[^}]*\}|\"\w+\")", body) for x in re.findall(r'"(\w+)"', v)]
        covers(races, "the vocabulary {%s}" % name)


def docs_and_tests():
    print("\nTHE GUIDES AND THE TESTS")
    fmt = read("AzerothUnspoken", "PACK_FORMAT.md")
    row = next((l for l in fmt.split("\n") if l.startswith("| `race` |")), "")
    covers(re.findall(r"`([A-Z]\w+)`", row), "the row `race` of PACK_FORMAT.md")
    guide = read("CONTRIBUTING.md")
    i = guide.find("### Peoples and classes")
    guide = guide[i:guide.find("\n### ", i + 5)] if i >= 0 else ""
    covers([t for t in TOKENS if "`%s`" % t in guide], "the guide for writers (CONTRIBUTING.md, Peoples and classes)")
    for p in PEOPLES:
        line = next((l for l in guide.split("\n") if l.startswith("|") and "`%s`" % p["token"] in l and p["faction"] in l), "")
        check(all(c.title() in line for c in p["classes"]) and
              not any(c.title() in line for c in CLASSES - set(p["classes"])),
              "the guide gives %s the classes of the table" % p["name"])
    living = block(read("Tests", "TestRomanceSameSex.lua"), "local LIVING", "TestRomanceSameSex.lua")
    covers(re.findall(key_token, living) + ["Scourge"], "the living peoples of TestRomanceSameSex.lua")
    covers([x for x in re.findall(r'"(\w+)"', block(read("Tests", "TestFavours.lua"), "for _, r in ipairs(", "TestFavours.lua"))],
           "the races of TestFavours.lua")
    low = {t.lower(): t for t in TOKENS}
    covers([low.get(x, x) for x in re.findall(r'"(\w+)"', block(read("Tests", "TestPacks.lua"), "local RACES", "TestPacks.lua"))],
           "the races of TestPacks.lua")


key_token = r"\b([A-Z][A-Za-z]+)\s*="

# zones the client gives no uiMapID of their own
NO_MAP = {"Dalaran"}
REGIONS = {"eastern": "EasternKingdoms", "kalimdor": "Kalimdor"}


def none_missing(missing, msg):
    missing = sorted(missing)
    check(not missing, msg + ("" if not missing else ": missing " + ", ".join(missing)))


def unique(pool, field, msg):
    by = {}
    for name, e in pool.items():
        if e.get(field) is not None:
            by.setdefault(e[field], []).append(name)
    none_missing([" = ".join(sorted(v)) for v in by.values() if len(v) > 1], msg)


def model_places(m):
    """Every place a character of the need model can be in."""
    out = set(m["endgame"]["world"][1])
    for r in m["races"].values():
        out |= {r["start"], r["capital"]} | set(r["next"])
    for f in m["factions"].values():
        out |= set(f["capitals"]) | {f["hub"]}
        for route in list(f["routes"].values()) + [f["dungeons"]]:
            for shares in route.values():
                out |= set(shares)
    for shares in list(m["dungeons"].values()) + [m["endgame"][k][1] for k in ("dungeons", "raids", "battlegrounds")]:
        out |= set(shares)
    return out


def regional_packs():
    """{area: the zones its packs name} of the two regional folders, and {area: region}."""
    zones, region = {}, {}
    for reg, folder in REGIONS.items():
        for path in glob.glob(os.path.join(ROOT, "AzerothUnspoken_" + folder, "*.lua")):
            src = read(path)
            m = re.search(r'RegisterRegionalPack\("([a-z_]+)"', src)
            if m:
                region[m.group(1)] = reg
                zones.setdefault(m.group(1), set()).update(re.findall(r'\bzone = "([^"]+)"', src))
    return zones, region


def places():
    print("\nTHE PLACES (AzerothUnspoken/Data/Places.lua)")
    data = need._call_table(ROOT, os.path.join("AzerothUnspoken", "Data", "Places.lua"), "RegisterPlaces")
    zones, instances, subzones = data["zones"], data["instances"], data["subzones"]
    names = set(zones) | set(instances)
    check(len(zones) >= 51 and len(instances) >= 41, "%d zones and %d instances" % (len(zones), len(instances)))
    none_missing([z for z, e in zones.items() if not e.get("map") and z not in NO_MAP], "every zone has its map number")
    none_missing([z for z, e in instances.items() if not e.get("id") or e.get("kind") not in need.KINDS],
                 "every instance has its number and its kind")
    unique(dict(zones, **instances), "map", "no two places share a map number")
    unique(instances, "id", "no two instances share a number")
    none_missing([z for z, e in dict(zones, **instances).items() if not e.get("tags")], "every place has tags")
    none_missing([z for z, e in zones.items() if (e.get("region") or e.get("continent")) not in REGIONS],
                 "every zone has a continent, or the region of its packs")

    packs, region = regional_packs()
    none_missing([z for z, e in zones.items() if z not in packs.get(need.key(e.get("area") or z), ())],
                 "the pack of its area speaks of every zone")
    none_missing([z for z, e in zones.items() if region.get(need.key(e.get("area") or z)) not in
                  (None, e.get("region") or e.get("continent"))], "and it is in the folder of its continent")

    src = read("AzerothUnspoken", "Data", "Landmarks.lua")
    marks = re.findall(r'\{ id = "([^"]+)", zone = "([^"]+)", subzone = "([^"]+)"', src)
    ids = [m[0] for m in marks]
    check(len(marks) == len(re.findall(r"^\t\{ id = ", src, re.M)) and len(set(ids)) == len(ids),
          "%d landmarks, each with its own ID, its zone and its subzone" % len(marks))
    none_missing({m[1] for m in marks} - set(zones), "every landmark stands in a zone of the table")
    open_zones = {z for z, e in zones.items() if not e.get("capital")}
    # Dalaran is a landmark itself, when the client gives it as a subzone of the Alterac Mountains
    none_missing(open_zones - {m[1] for m in marks} - {m[2] for m in marks},
                 "every zone outside the capitals has a landmark")
    used = {x for path in glob.glob(os.path.join(ROOT, "AzerothUnspoken*", "**", "*.lua"), recursive=True)
            for x in re.findall(r'\blandmark = "([a-z_]+\.[a-z_]+)"', read(path))}
    none_missing(used - set(ids), "every landmark a line asks for exists")

    m = need.load_model()
    none_missing(names - model_places(m), "the need model goes through every place")
    none_missing(model_places(m) - names, "and through no other")
    jp = m["journey_places"]
    flights = set(jp["none"]) | set(jp["elsewhere"]) | set(jp["elsewhere"].values()) | {z for v in jp["none_for"].values() for z in v}
    none_missing(flights - set(zones), "the zones without flights are places of the table")
    moods = need._call_table(ROOT, os.path.join("AzerothUnspoken", "Data", "Vocabulary.lua"), "RegisterZoneMoods")
    none_missing(set(moods) - names, "every mood belongs to a place of the table")

    guide = read("CONTRIBUTING.md")
    i = guide.find("### The new places of Forever")
    guide = guide[i:guide.find("\n### ", i + 5)] if i >= 0 else ""
    new = {z for z, e in zones.items() if (e.get("map") or 9999) > 1500 and z != "Zephras Isle"} | \
          {z for z, e in instances.items() if e.get("id", 0) > 2000}
    none_missing([z for z in new if "`%s`" % z not in guide], "the guide for writers tells of every place Classic did not have")
    none_missing([s for s, e in subzones.items() if not e.get("tags")], "every subzone of the table has tags")

if __name__ == "__main__":
    table()
    model()
    folders()
    data()
    docs_and_tests()
    places()
    print("\n" + ("PEOPLES AND PLACES: ALL CHECKS PASSED" if not FAILURES else "PEOPLES AND PLACES: %d CHECKS FAILED" % len(FAILURES)))
    sys.exit(1 if FAILURES else 0)
