# 0067. The places of Forever: one table, contested ground, and Dalaran by its name

- Status: Accepted (step PLACES-1, part of issue #571; offline tests only, nothing seen in the game client). Amends the places of [ADR 0048](0048-column-store-and-regional-packs-by-area.md) and the routes of [ADR 0050](0050-need-model-near-duplicates-and-content-waves.md); follows the method of [ADR 0066](0066-the-skyborne-one-token-two-orders-and-one-table-of-peoples.md).
- Date: 2026-12-15 (order of the work confirmed by the owner on 2026-12-14)

## Context

The addon was written for Classic's places. WoW Forever adds three zones besides Zephras Isle, a Dalaran one can walk into, nine dungeons, two raids and a battleground, and it changes who holds two old zones. In the new places a player heard only generic, class and race lines; some older lines, such as those about Dalaran's closed dome, had become false.

What we know, and how well. **Client** = the tables of build 1.60.1.71427 (`UiMap`, `AreaTable`, `Map`, `MapDifficulty`, `TaxiNodes`, `LFGDungeons`, `BattlemasterList`, on wago.tools). **Wiki** = warcraft.wiki.gg. Where they disagree the client's table wins. None of it was checked in game by us, so no entry has `verified = true`.

| Place | Number | Levels | Whose | Sources |
|---|---|---|---|---|
| Riverglades, Eastern Kingdoms | uiMapID 2548 | 33-54 in the group finder, 35-45 on its own page | contested | client (name, number, no faction); wiki (levels) |
| Shen'dralas, Kalimdor | uiMapID 2652 | 35-45 | contested | client; wiki (levels) |
| Mount Hyjal, Kalimdor | uiMapID 2482 | 55-60 in the group finder, 60 on its own page | contested | client; wiki (levels) |
| Dalaran, Alterac Mountains | none (area 279) | visit | hostile to both at first; the Alliance is let in after some quests | client (a subzone of Alterac in `AreaTable`, a map `Dalaran City` without a uiMapID); wiki (access) |
| Skywatcher Plateau, Mulgore | none (area 17045) | - | in a Horde zone | client; wiki (Horde quests start there) |
| The Hall of Thanes, under Ironforge | map 3065 | 13-20 | party | client (13); wiki, 13-18 on its own page |
| Ruins of Lordaeron, above the Undercity | map 2999 | 15-22 | party | client (15); wiki |
| Excavation Site: Wetlands | map 2998 | 26-33 | party | client; wiki, 26-32 on its own page |
| City of Dalaran, by the sewers | map 2959 | 28-35 | party | client (28); wiki, 28-34 on its own page |
| The Drowned City, off Stranglethorn Vale | map 2970 | 35-42 | party | client; wiki |
| Krol'dok Stronghold, Riverglades | map 3039 | 40-47 | party | client (40); wiki, 40-45 on its own page |
| Alcaz Prison, Dustwallow Marsh | map 2994 | 48-55 | party | client (48); wiki |
| Blackmaw Hold, Azshara | map 2974 | 55-60 | party | client (55); wiki |
| The Shaper's Terrace, Un'Goro Crater | map 3001 | 58-60 | party | client (60); wiki, 55-60 in its infobox |
| The Barrow Deeps, Mount Hyjal | map 3052 | 60, 10 players | raid | client; wiki |
| Hyjal Summit, Mount Hyjal | map 2981 | 60, 20 players | raid | client (60); wiki |
| Darkspear Islands | map 2997, uiMapID 2524 | 30-60 | battleground | client |
| Redridge Mountains, Duskwood | uiMapID 1433, 1431 | 13-30, 18-34 | **contested** | client: no faction, in `AreaTable` and in the group finder; they had the Alliance in our data |

## Decision

1. **One table of places: `Data/Places.lua`.** No second file. `Tests/check_peoples.py` reads it and fails when a zone or an instance misses its number, its continent, the pack of its area, a landmark, its entry in the need model, or its row in the guide for writers. The old places were already whole, except Deadwind Pass, which now has a small pack and a share of the model.
2. **The client's table says who holds a zone.** Redridge and Duskwood lose their `faction`. Every other zone agreed. The effects: the fallback of `place.territory` is `contested` there when the client does not say; the need model counts their lines in a pool for each faction, as for any contested zone; eight lines of the two packs that only an Alliance character could say ask for `faction = "Alliance"`.
3. **Dalaran is a zone of our data without a map number**, in the area of the Alterac Mountains. The client's tables give it as a subzone of Alterac and also as a map of its own, and no source we can cite says which name the player reads. `zone = "Dalaran"` is true in both cases, because a zone condition also reads the subzone. Its lines are in Alterac's pack. The old landmark `alterac.dalaran` stays, with the tag `city` instead of `ruin`. It has **no mood**: the lines of the cities speak of a crowd that welcomes you, those of the ruins of a place nobody came back to.
4. **Skywatcher Plateau is a landmark of Mulgore.** The client gives it as a subzone with no map.
5. **The names of the instances are those of the client's `Map` table**: "The Hall of Thanes", "The Shaper's Terrace", "The Barrow Deeps", while the group finder and some guides write them without the article. The number finds them in any case.
6. **Five dungeons share their name with the ground outside their door** (Ruins of Lordaeron, Excavation Site: Wetlands, Krol'dok Stronghold, Blackmaw Hold, The Shaper's Terrace), and the dungeon City of Dalaran has a subzone called Dalaran. A line of the inside asks for `place = { instanceType = "party" }`, a line of the city for `place = { instanceType = "none" }`.
7. **A mood only where it is surely true**: Riverglades plains, Shen'dralas ruin, Mount Hyjal mountain, Ruins of Lordaeron ruin, the Hall of Thanes, Alcaz Prison and the Barrow Deeps deep, Darkspear Islands coast. The others have none.
8. **The need model goes through every place**, and its assumptions are in its `_places` note. The old places keep their proportions in what is left. The new pools are empty, so they have a soft need, and the soft need comes before every other target: the new places are the first row of [WAVES.md](../content/WAVES.md) by the model's own rule. Nothing was changed in the order.
9. **The lines already written were audited**, as in SKY-1: a condition when that was enough, a rewrite when a word was wrong for everyone.

## Consequences

- Each new zone speaks on arrival with a small first voice (33 intentions in all). The dungeons, raids and the battleground have none of their own until the waves.
- The random need of the new places, beyond soft and strict, stays where the order of kinds puts it, after the classes and the races. The waves that want the new places to be full take those units by name.
- No saved data changes. A memory of a place is kept by map number or by name; a visit to Dalaran stays under the map of the Alterac Mountains, as before.
- The Italian names of these places are the English ones: the client's tables have no other for `itIT` in this build.

## Alternatives considered

- **Dalaran only as a subzone.** Simplest, but if the client gives it as a zone, the lines of Alterac's snow would speak in its streets and its own would be silent.
- **A new field for the level range.** Nothing in the game reads it: the levels are in this table and in the need model.
- **A higher place in the order of the waves for the new places.** Not needed, and the model would no longer say what it measures.
