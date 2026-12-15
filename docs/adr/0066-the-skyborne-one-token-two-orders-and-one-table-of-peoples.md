# 0066. The Skyborne: one token, two orders, and one table of peoples

- Status: Accepted (step SKY-1, issue #572; offline tests only, nothing seen in the game client). Amends the places of [ADR 0048](0048-column-store-and-regional-packs-by-area.md) (a zone may name the folder of its packs) and the characters of [ADR 0050](0050-need-model-near-duplicates-and-content-waves.md).
- Date: 2026-12-14 (asked by the owner the same day)

## Context

The addon was written for Classic's eight races and their classes. WoW Forever has a ninth people, the **Skyborne**, who may stand with either faction, and six combinations Classic never had: Human Hunter, Dwarf Shaman, Gnome Priest, Orc Mage, Undead Paladin, Troll Warlock. The lists of races were spread over some fifteen files, and 46,328 intentions were written believing that only the Alliance has paladins and only the Horde has shamans.

What we know, and how well:

| Fact | Source | Checked in game by us |
|---|---|---|
| race IDs 95 (Alliance, "High Order Skyborne") and 96 (Horde, "Windshaper Skyborne"), one file token `Skyborne` | client table `ChrRaces`, build 1.60.1.71427 (wago.tools); warcraft.wiki.gg; in-game checks of two other developers | no |
| the classes of each people | Blizzard's table (news 24304075), client table `CharBaseInfo` | no |
| Zephras Isle: uiMapID 2521, parent map Azeroth (947), not Kalimdor nor the Eastern Kingdoms; instance map 2991; area 16593; levels 1-12; a sanctuary | client tables `UiMap`, `UiMapAssignment`, `AreaTable`; warcraft.wiki.gg | no |
| Valanaar is a subzone, with no map of its own | client table `AreaTable` | no |
| no flight master on the isle: one leaves by skycutter, for Alterac or for Mulgore | client table `TaxiNodes`; guides | no |

## Decision

1. **One token, and the faction for the two orders.** A rule writes `race = "Skyborne"`, and `faction` when only the High Order or only the Windshapers may say it. No token of our own for an order. `Compat.RaceToken` gives `Skyborne` also from the race ID (95, 96) and from the client's name, in case the token turns out to be another; every reading of `UnitRace` goes through it. The names shown stay ours: "Skyborne" in English, "elfo Skyborne" / "elfa Skyborne" in Italian (owner decision: the name is invariable).
2. **Zephras Isle is a continent of its own for the lines, and a guest of the Kalimdor folder.** `ctx.place.continent` is `zephras`, so no line about Kalimdor is said there and no NPC of the isle sends you to a zone across the sea. A place may have a new field, `region`: the region whose folder holds its packs, when it is not the continent. The isle has `region = "kalimdor"` and the area `zephrasisle`; its rules are in `AzerothUnspoken_Kalimdor/Zephras.lua`, its texts in `Texts/Regions/Kalimdor/Zephras.lua` of each language.
3. **No mood for the isle.** The lines of the moods speak of plains to the horizon, of mountains among mountains, of the sea. None is true of an island in the sky. The generic lines and the isle's own speak there.
4. **The need model counts the Skyborne as two characters**, `HighOrderSkyborne` and `WindshaperSkyborne`, with one token: their classes and their road differ. Both start on Zephras Isle. Valanaar is a subzone, so their capital is the city their road leads to: Stormwind and Orgrimmar. The isle belongs to neither faction, so its lines count in a pool for each, as for a contested zone.
5. **One table of peoples**, [`tools/archive/peoples.json`](../../tools/archive/peoples.json): token, faction, start zone, classes, and which combinations are new. The archive reads the race files from it. `Tests/check_peoples.py`, in both suites, compares with it the need model, the language folders, the names, the nicknames, the vocabulary, the start zones of the arcs, the guides and the lists in the tests, and fails when one misses a people or a class. The table is not loaded by the game: the addon needs no list of races to work.
6. **The lines already written were audited**: a condition when that was enough, a rewrite when a word was wrong for everyone. A line with only `class` must be true of every people of that class (CONTRIBUTING, *Peoples and classes*).
7. **When Blizzard changes a race or a class**: change the table, run `Tests/check_peoples.py`, follow what it names, run `cli need --write`, and read again the lines of the class that gained a people. A people the addon does not know still works: no line of its own, the client's name, the generic lines.

## Consequences

- The next wave is the Skyborne by itself: they are the first row of [WAVES.md](../content/WAVES.md), with the only large soft and strict need.
- No saved data changes. A memory of a place is kept by map number or by name, as for any zone.
- Three names of the vocabulary and the first lines are written; the voice of the people is wave W38.
- A Skyborne visiting the isle has the Kalimdor folder loaded, an Alliance one too, who then goes to the other continent: some sources in memory until `/reload`, as for any traveller.
- **Not done: the culture of origin `skyborne`** ([ADR 0044](0044-songbook-recall-and-reading-frames-and-the-culture-of-origin.md)). A culture needs a verse of its own in the optional pack, and a verse is approved only after the owner's three review steps. Until then a Skyborne chooses no culture, or another people's. **Done in wave W38** (2026-12-15): the owner read both texts of the verse and approved them; `skyborne` is the tenth culture, with `versi.culture.skyborne.01`. As for the pieces of N9, the three steps of its editorial record (metre, lore, originality) are still to be marked by the owner.

## Alternatives considered

- **Two tokens of our own**, one for each order. Every shared line would name both, and the client gives only one.
- **A third regional folder for one zone.** One more addon in the list of every player, for about two hundred texts; it can be split out later without touching a line, because the key of a pack is its area.
- **The isle as part of Kalimdor.** Simplest, but `place.continent` and the favours of the NPCs would be wrong there.
- **A table of races inside the addon.** The game would load data that only the tests read.
