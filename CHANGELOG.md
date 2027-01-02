# Changelog

All notable changes to this project are recorded here.

The format follows [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/) and the project intends to follow [semantic versioning](https://semver.org/) from version 1.0 onwards. Until then, 0.x versions may change in ways that are not backward compatible. The v2 data schema of the phrase packs (step S3) is now stable and described in [PACK_FORMAT.md](AzerothUnspoken/PACK_FORMAT.md), but it may still change before 1.0: any changes will be announced here.

Releases are on the [Releases page](https://github.com/Finland6738/azeroth-unspoken/releases). Each one has a zip with only the addon folders, built by `tools/package_release.py`. The first is `0.1.0` and the latest is `0.3.9`, all development previews.

## [Unreleased]

### Changed

- **The windows listen to what changes** (step CODE-4 of the refactor; nothing changes for the player): a system that changes the journal, the relationships or the soul now only says so, and the window that shows it draws itself again, at the same moment as before. Until now each system called the windows by name. It is one small new file, `Core/Changes.lua`, so an update needs the game closed and opened again, not only `/reload`. An error in a window no longer stops the system that changed the data: it is in `/au debug`. Not tried in the game.
- **Every private notice is now silent during a film or a cinematic and during a fight** (step CODE-3 of the refactor, decided by the owner). Three of them still spoke there: the title of a lament, the title of the song of a fallen nemesis, and the word that a letter has come. Nothing is lost: the lament and the song are in your songbook (`/au songbook`), the letter is a page of your journal (`/au journal`). The silent notice does not come later. A grief or a nemesis's fall in the middle of a fight still waits for its end, and then the notice comes as before. All the other notices do what they did. In the code, one file (`Systems/Notices.lua`) now asks what seven places asked each for itself; it is a new file, so an update needs the game closed and opened again, not only `/reload`. Not tried in the game.
- **The kit is now taken at `v1.2.0`** (repository only, nothing changes in the addon or in the download): the game still does not load it. What is new in it are the colours of a unit's level, and the addon draws no level with a colour.
- **The kit is now taken at `v1.1.0`** (repository only, nothing changes in the addon or in the download): the game still does not load it. The plan says [what the new version changes for it](docs/roadmap-kit.md#what-v110-changes-for-this-plan).
- **The small helpers of the code come from one file** (step CODE-2 of the refactor; nothing changes for the player): `Core/Util.lua` holds the helpers that up to eleven files copied each for itself (a finite number, a value between two limits, the date, the clock of the session, a cut at a byte count, the empty table to read from), and each file keeps a local name for the ones it uses. The two meanings of `Now`, the date and the clock of the session, now have two names. It is a new file, so an update needs the game closed and opened again, not only `/reload`. Compared with `main` on 25 sessions and 3,076 moves: the same.
- **The safety net of the code refactor** (step CODE-1; repository only, nothing changes in the addon): `Tests/compare_versions.py` plays the same sessions on two versions of the addon and shows the first differences in what is said, printed, shown on the windows and saved, and counts the functions and the conditions its sessions try; `Tests/check_layers.py` counts who uses whom among the folders, the largest files and functions and the copied helpers, and its numbers may only go down. `TestNemesis`, which always failed, and `TestWorld`, which failed now and then, are repaired: they looked for a name in a line picked at random, and some good lines leave it out.
- **A plan for the refactor of the inner code** (documents only, nothing changes in the addon): [docs/roadmap-code.md](docs/roadmap-code.md) says what is good already, what is wrong, with the measures, and nine steps that change nothing for the player.
- **The roadmap says what is left for azeroth-lib** (documents only, nothing changes in the addon): nothing has to be done, and the interface kit is the next refactor.
- **azeroth-lib is now taken at `v1.0.0`**, before `v0.6.0` (repository only, nothing changes in the addon): *Jobs* and *Store* are the same files, byte for byte, in all the versions between. Every release of the library goes into the addons that embed it.
- **Players are named with name and surname** (step U4). On WoW Forever the list, the suggestions, the questions, the notices, the exports and the commands say `Anna Bell`; the saved data says `Anna-Bell-Forever`, the same from a unit, from chat and from what you type. The commands accept `Anna Bell`, `Anna-Bell` or `Anna` when only one person fits. Your own character is now known by its surname too: `/au name` *last* and *both* use it, so with *both* (the default) the narrator and the emotes proposed outside `/emote` begin with the name and the surname ([ADR 0070](docs/adr/0070-names-of-players-shown-as-anna-bell-saved-as-anna-bell-forever.md)). Not tried in the game.
- **The people already in your list are converted** at the next login of each character, and in the account's shared list. A person who was there twice (once from the group, once from chat) becomes one: both notes stay, one after the other, the meetings are added, and where both had a choice the one from the group counts. Two people whose game codes differ are left as they are. A copy of each record as it was stays in the saved data as long as the person is in the list ([Privacy and Data](docs/wiki/Privacy-and-Data.md)). Release 0.3.9 still reads everything, but shows `Anna-Bell-Forever` and does not recognise that person when you meet them. Not tried in the game.
- **The saved data is now loaded by azeroth-lib** (step U3 of the port): *Store* replaces the addon's own migration in `Core/Config.lua`. The files keep their names, their shape and schema 7, and 0.3.9 still reads them. Two things change. When the update of old data fails, nothing is saved in that session and the file stays as it was; a notice in the chat and in the settings says so (before, half-changed data was saved). A value of the wrong type, replaced by the default as before, is also kept in a new key `setAside` (at most ten in each file), which older releases ignore ([ADR 0069](docs/adr/0069-the-port-to-azeroth-lib-takes-jobs-and-store-only.md)). Not tried in the game.
- **The work spread over frames now comes from azeroth-lib** (step U2 of the port): *Jobs* replaces the addon's own scheduler in `Core/Packs.lua`, for the change of area and for the background encoding of the areas not built. The lines, their order and the saved data are the same. One thing changes: the 4 ms of a frame are now shared with the other addons that use *Jobs*, so the lines of a new area may arrive a little later when another one works at the same moment ([ADR 0069](docs/adr/0069-the-port-to-azeroth-lib-takes-jobs-and-store-only.md)). Not tried in the game.
- **The port to azeroth-lib begins** (step U1; repository only, nothing changes for the player): LibStub is embedded in `AzerothUnspoken/Libs/`, committed byte for byte and pinned by SHA-256 in `tools/fetch_libs.py`; the checks of our own code leave it out, and the package check verifies it. Of `azeroth-lib` only *Jobs* and *Store* will be taken ([ADR 0069](docs/adr/0069-the-port-to-azeroth-lib-takes-jobs-and-store-only.md)). Not tried in the game.
- **The test suites are the owner's choice** (repository only, nothing changes in the addon): sessions run the tests of what they change and ask once about a whole suite, without waiting: no answer means no ([ADR 0022](docs/adr/0022-automatic-rules-ci-docs-check-and-wiki-sync.md)).
- **A clearer logo in the game**: the scroll and its green wisp are drawn again for small sizes, with a plain background and less empty margin. You see it on the Speak button, in the list of addons and in the title bars. Not tried in the game.
- **The tests no longer run on GitHub** (repository only, nothing changes in the addon): the workflow `CI` is removed, so no push and no pull request starts the test suites. They run on the developer's machine before a merge ([ADR 0022](docs/adr/0022-automatic-rules-ci-docs-check-and-wiki-sync.md), amendment). The docs rule, the content report, the sign-off notice and the wiki sync stay.
- **Decision: shared code comes from azeroth-lib and a kit** (documents only, nothing changes in the addon): [ADR 0068](docs/adr/0068-shared-code-comes-from-azeroth-lib-and-the-kit.md) amends ADR 0058 and 0064, which ruled out a shared library.
- **The kit enters, and the game does not load it yet** (repository only, nothing changes in the addon or in the download): `azeroth-kit`, the common interface and tools of the owner's addons, is named in `.pkgmeta` at `v1.0.0`, fetched into `vendor/` by `tools/kit.py` and never committed. `tools/kit.py check` is one more check before a pull request, and `Tests/check_package.py` fails if the kit would be loaded or shipped ([ADR 0071](docs/adr/0071-the-kit-enters-fetched-beside-the-addon-not-loaded-not-shipped.md)). The refactor that will use it is written in [docs/roadmap-kit.md](docs/roadmap-kit.md), planned and not started.

### Fixed

- **A note no longer takes the place of a namesake's.** With only Anna Stone in the list, `/au relationships note Anna Bell hello` wrote "Bell hello" as Anna Stone's note and the old one was lost; the same for `tags` and `label`. Now, when only the first name fits and something would be replaced, or when the name is that of someone you have just met, the command says who is meant and asks you to repeat it within 30 seconds. With name and surname nothing changes. Not tried in the game.
- **The guides name the saved files as they are on disk**: `AzerothUnspoken.lua`, one in the account's folder and one in each character's (documents only).

## [0.3.9] - 2026-12-15

A development preview on top of 0.3.8. It teaches the addon **the places WoW Forever adds** and gives most of them a voice
(PLACES-1 and wave W39). The new zones **Riverglades**, **Shen'dralas** and **Mount Hyjal**, **Dalaran**, **Skywatcher
Plateau** in Mulgore, twelve new dungeons, raids and the **Darkspear Islands** battleground are known by name, number and
landmarks. **Deadwind Pass**, which had no line before, now has some. The **Riverglades, Shen'dralas, Dalaran, Deadwind
Pass** and the seven dungeons up to level 55 have their full voice; **Mount Hyjal, Blackmaw Hold, The Shaper's Terrace, The
Barrow Deeps, Hyjal Summit and the Darkspear Islands** have only the essential lines for now (the rest comes in wave W40).
**Redridge Mountains and Duskwood are contested ground**, as the client's tables say, and 22 older lines the new places made
false are corrected (Dalaran is no longer shut under its dome). The addon goes from 48,281 to **49,457 intentions** and from
115,269 to **117,993 texts per language**. Nothing of this has been tried in the game client yet: the checks are in
[`docs/G1_checklist.md`](docs/G1_checklist.md) (PL1, W39).

### Upgrading from 0.3.8

1. The folders are the same eight as in 0.3.8, but **twelve files were added** (none removed or renamed; against the tag
   `v0.3.8` everything else is a changed file): `Riverglades.lua` and `DeadwindPass.lua` in `AzerothUnspoken_EasternKingdoms`,
   `Shendralas.lua` and `MountHyjal.lua` in `AzerothUnspoken_Kalimdor`, and their texts, in English and in Italian, in
   `AzerothUnspoken_enUS` and `AzerothUnspoken_itIT`. They are listed in the `.toc` files, which the game reads only at start:
   **close the game completely before you copy** (a `/reload` is not enough), then start it again. Copy the new folders into
   `Interface\AddOns` over the old ones, or delete every `AzerothUnspoken*` folder first: both work. Those who use the
   optional 18+ pack install its 0.3.9 zip too.
2. Those who skip 0.3.8 and come from **0.3.5 to 0.3.7** do the same: see the 0.3.7 and 0.3.8 notes below.
3. Those who come from **0.3.4 or earlier** must still delete every `AzerothUnspoken*` folder first: see the
   [0.3.5 notes](https://github.com/Finland6738/azeroth-unspoken/releases/tag/v0.3.5).

- **Saved data is kept:** settings, journal and relationships are in the game's `WTF` folder, and their format has not
  changed since 0.3.8 (`Tests/fixtures/saved-0.3.8.lua`, written by 0.3.8 itself, loads in this version).

### Content wave W39: the new places of Forever (part of issue #571)

The thirty-ninth content wave, the first for the places of PLACES-1 (ADR 0067). Its pools were taken by name: the soft and strict need of every new place and the random need of Riverglades, Shen'dralas, Dalaran, Deadwind Pass and seven dungeons. **1,143 intentions, 2,658 texts per language**, fifteen parallel writer subagents
(authors `ai-w39-<unit>`, Opus at medium effort), through the archive (drafts, `cli dups --state draft` with no exact or near duplicate, submit, sample, approve, export; round trip empty). The addon goes from 48,314 to **49,457 intentions** and from 115,335 to **117,993 texts per language**. [Review sheet](docs/content/reviews/W39.md).

- **Added: the Riverglades** (437 intentions, 1,017 texts): the river and the farms, the person who crosses them, fights, quests, people met, flights, arrivals at the six known places. 951 texts hold for both factions, 33 only for the Alliance, 33 only for the Horde.
- **Added: Shen'dralas** (291 intentions, 693 texts): the ruins and those who built them, the pylons, the person among them. 657 texts for both factions, 18 for each alone. What a stranger says of elven ruins is never said by a night elf or a Skyborne.
- **Added: Dalaran** (68 intentions, 151 texts): 96 texts for anybody the guards barely tolerate, 55 for the Alliance, which is let in sooner. **Deadwind Pass** (26 intentions, 65 texts).
- **Added: seven dungeons at their full need**: Krol'dok Stronghold 74 texts, Alcaz Prison 74, The Hall of Thanes, Ruins of Lordaeron, Excavation Site: Wetlands, City of Dalaran and The Drowned City 21 each.
- **Added: a first voice for the high-level places**: Mount Hyjal 173 texts, Hyjal Summit 66, The Barrow Deeps 49, Blackmaw Hold 49, The Shaper's Terrace 49, Darkspear Islands 45 (all of 80 bytes or less, as a battleground wants). Their random need is for the next wave.
- **Added: small gaps** (24 intentions, 48 texts): arrivals of eight peoples, a shaman's and a Skyborne's thought, mountains, plains, ruins, coasts, deep places, night and rain.
- **No line claims more than is known.** Nobody of us has seen these places in the game: the facts come only from the guide in CONTRIBUTING (*The new places of Forever*), and everything else is about the person. No weather, no hour, nobody alone in a dungeon, no boss named.
- **Changed: the guide for writers** has more facts for the Riverglades and Shen'dralas, read on warcraft.wiki.gg (told, not sure), who is at home where, and the length of the lines of Darkspear Islands.
- **Gap after W39:** soft **0** (was 485), strict **0** (was 539), random **167,007** (was 170,579). **58 waves** left. The new places still want 3,596 texts of random need: Mount Hyjal 1,527, Hyjal Summit 527, Blackmaw Hold, The Shaper's Terrace and The Barrow Deeps 397 each, Darkspear Islands 351.
- **Measured** (`main` -> W39). M2 pick 33.7 -> 36.3 kinstr (gate 54.6). The same session in the Riverglades: a human paladin 35.1 -> 39.5, an orc warrior 31.3 -> 39.5 (p95 56.1 -> 63.8 and 53.3 -> 61.5). `bench_pool` 1x 34.2 / 4x 35.7 / 16x 37.2 (1.09 times; gate 1.25).
  `bench_scale`: memory 85.2 -> 87.1 MB, pick 25.0 -> 25.0 kinstr, bytes per rule 1,334 -> 1,311 at 10k and 1,164 -> 1,168 at 50k. Twenty simulated hours at level 40 through the Riverglades, Shen'dralas, Dalaran, Deadwind Pass and a capital, seeds 1-5 (a wrapper outside the repository): first exact repetition 8.6 -> 8.2 h
  (Alliance) and 6.9 -> 12.2 h (Horde), repeated share 2.16% -> 1.22% and 1.86% -> 0.66%. Among the lines of the new places: 290 -> 2,476 spoken in the ten runs, repeats 22.1% -> 0.7%, first one at 9.3 -> 15.2 h.
- **Tests:** counts: base intentions 49457, lines loaded 49464, `base_classes` 16059; README totals.
- Saved data is unchanged.

### PLACES-1: Forever's new zones, dungeons, raids and battleground (part of issue #571, ADR 0067)

The addon was written for Classic's places. This step teaches it those WoW Forever adds, as data, and corrects the older lines they make false. The full voice of these places comes with the next content waves. Saved data is unchanged. Nothing was checked in the game client
(checklist: [`docs/G1_checklist.md`](docs/G1_checklist.md), PL1).

- **Added: the zones Riverglades** (map 2548), **Shen'dralas** (2652) **and Mount Hyjal** (2482), contested, with their landmarks and a pack each; **Dalaran**, whether the client calls it a zone or a subzone of the Alterac Mountains; **Skywatcher Plateau** in Mulgore.
- **Added: the instances** The Hall of Thanes, Ruins of Lordaeron, Excavation Site: Wetlands, City of Dalaran, The Drowned City, Krol'dok Stronghold, Alcaz Prison, Blackmaw Hold, The Shaper's Terrace, The Barrow Deeps, Hyjal Summit and Darkspear Islands, by name and by number.
- **Added: a small first voice** (33 intentions, 66 texts per language, author `ai-places1`): the Riverglades, Shen'dralas and Mount Hyjal 8 each, Dalaran 5, Deadwind Pass 3 (it had no line of its own), Skywatcher Plateau 1. [Review sheet](docs/content/reviews/PLACES-1.md). Totals: **48,314 intentions, 115,335 texts
  per language**.
- **Changed: Redridge Mountains and Duskwood are contested**, as in the client's tables (they were the Alliance's). Eight of their lines now ask for an Alliance character. NPCs who ask you to visit a place can name the three new zones.
- **Changed: Marshal's Refuge** (Un'Goro Crater) is neutral ground, like the other towns of both factions: the line about a place where everyone is welcome can be said there.
- **Fixed: older lines the new places make false.** 48,281 intentions scanned, about 970 read, 22 changed: 12 rewritten in both languages (Dalaran's dome has opened; Darkwhisper Gorge is the road to Hyjal; the Highborne of Dire Maul are not the last), 14 given a condition (4 had both).
- **Changed: the need model** goes through every new place. Gaps per language: soft 485, strict 539, random 170,579; 60 waves. The first row of [WAVES.md](docs/content/WAVES.md) holds the new places.
- **Added: a check of the places** in `Tests/check_peoples.py`: it fails when a zone or an instance misses its number, its pack, its landmarks, its need or its row in the guide for writers (CONTRIBUTING, *The new places of Forever*).

## [0.3.8] - 2026-12-15

A development preview on top of 0.3.7. It gives **the Skyborne**, the ninth people of WoW Forever, their full voice
(wave W38, SKY-2): their own thoughts, fights, flights, quests, places and people met, for the **High Order** and the
**Windshapers**, with lines of their own for each order, and what innkeepers, merchants, guards, trainers and flight masters
say to them. **Zephras Isle** has its own lines for both factions and for visitors of every people. The Skyborne are the
tenth **culture of origin** in the Soul, with a verse of their own (a parting said when the ashes are given to the wind).
Small gaps of the gnomes, orcs, Forsaken and humans are filled, and seven older Skyborne lines are corrected. The addon goes
from 47,586 to **48,281 intentions** and from 113,514 to **115,269 texts per language**. Nothing of this has been tried in
the game client yet: the checks are in [`docs/G1_checklist.md`](docs/G1_checklist.md) (SKY1, W38).

### Upgrading from 0.3.7

1. The folders are the same eight as in 0.3.7, and **no file was added, removed or renamed**: against the tag `v0.3.7` the
   only differences are changed files. A full restart of the client is therefore not needed, but closing the game before you
   copy the files is the safe way, and the one to prefer. Copy the new folders into `Interface\AddOns` over the old ones, or
   delete every `AzerothUnspoken*` folder first: both work. Those who use the optional 18+ pack install its 0.3.8 zip too.
2. Those who skip 0.3.7 and come from **0.3.5 or 0.3.6** must close the game completely first, because 0.3.7 added files
   (`Zephras.lua`, `Races/Skyborne.lua` and the island's texts): see the 0.3.7 notes below.
3. Those who come from **0.3.4 or earlier** must still delete every `AzerothUnspoken*` folder first: see the
   [0.3.5 notes](https://github.com/Finland6738/azeroth-unspoken/releases/tag/v0.3.5).

- **Saved data is kept:** settings, journal and relationships are in the game's `WTF` folder, and their format has not
  changed since 0.3.7 (`Tests/fixtures/saved-0.3.7.lua`, written by 0.3.7 itself, loads in this version).
- **The Skyborne culture:** choose it on the Soul page or with `/au soul culture skyborne`. The choice works with the main
  addon alone; its verse is in the optional `AzerothUnspoken_Versi` folder (in the main zip), which must be installed and
  ticked to be heard.

### Content wave W38: the Skyborne and Zephras Isle (issue #572, SKY-2)

The thirty-eighth content wave of [docs/content/WAVES.md](docs/content/WAVES.md), soft, strict and random need of its first row. **695 intentions, 1,755 texts per language**, fourteen parallel writer subagents (authors `ai-w38-<unit>`, Opus at medium
effort), through the archive (drafts, `cli dups --state draft` with no exact or near duplicate, submit, sample, approve, export; round trip empty). The addon goes from 47,586 to **48,281 intentions** and from 113,514 to **115,269 texts per language**.
[Review sheet](docs/content/reviews/W38.md).

- **Added: the voice of the Skyborne** (303 intentions, 762 texts, `race = "Skyborne"`, said anywhere): thoughts (household, craft, people left behind; living among people born on the ground), fights, heals and preparations, flights, quests, places, people met and known,
  greetings, and what innkeepers, merchants, guards, trainers and flight masters say to them. 622 texts hold for both orders, 70 only for the **High Order** (notes, committees, examinations, the number nobody says about the pylons) and 70 only for the **Windshapers** (waiting without an answer,
  rites, the spirits that went quiet).
- **Added: Zephras Isle** (367 intentions, 932 texts, `zone = "Zephras Isle"`): 794 texts count for both factions, 69 more for each order. Most hold for any visitor; those about home ask for a Skyborne, those of a stranger ask for anybody else. Valanaar, the three villages, the two pylon watchtowers and
  the Ruins of Ban'aethal have their lines of arrival.
- **Added: small gaps of other peoples** (25 intentions, 61 texts): gnomes who heal others (there are gnome priests now), and a few of the Forsaken, humans, orcs and clear weather.
- **Added: the culture of origin `skyborne`**, the tenth, with its verse (`versi.culture.skyborne.01`, a parting said when the ashes are given to the wind). The owner read both texts and approved them on 2026-12-15. Choose it in the Soul, or with `/au soul culture skyborne`.
- **No line claims more than is known.** The facts about the people come only from ADR 0066 and CONTRIBUTING; anything else is about the person, or is said by a voice ("my aunt used to say"). No weather, no hour, no sea, no flight master on the isle; peoples are never counted. Wind, sky and falling, the cliche of
  this people, are in one line in twenty-five.
- **Fixed: seven lines of SKY-1.** Six that say "down here" or "at home" could be said by a Skyborne who was still on the isle: they now ask not to be there. The greeting to Valanaar was written for `subzone_enter`, an event that a known place never fires: it is a `landmark` line now.
- **Gap after W38:** soft **0** (was 241), strict **0** (was 992), random **173,451** (was 175,996). **60 waves** left; the next row is the shaman.
- **Measured** (`main` -> W38). M2 pick 32.5 -> 34.0 kinstr (gate 54.6). The same session on the isle with a Skyborne: a mage of the High Order 34.9 -> 31.6, a Windshaper shaman 38.0 -> 43.0 (p95 55.6 -> 66.1). `bench_pool` 1x 35.0 / 4x 35.8 / 16x 37.7 (1.08 times; gate 1.25).
  `bench_scale`: memory 84.2 -> 85.1 MB, pick 25.0 -> 25.0 kinstr, bytes per rule 1,342 -> 1,331 at 10k and 1,165 -> 1,174 at 50k. Twenty simulated hours on the isle and in the city of each order, seeds 1-5 (a wrapper outside the repository): first exact repetition 10.0 -> 11.1 h (High Order) and 8.0 -> 13.4 h
  (Windshapers), repeated share 0.84% -> 1.10% and 1.56% -> 0.81%. Among the lines of the people and of the isle: 103 -> 2,615 spoken in the ten runs, repeats 24.3% -> 1.4%, first one at 10.3 -> 13.1 h.
- **Tests:** counts: base intentions 48281, lines loaded 48288, `base_combat` 2117, `base_context` 793, `base_dialogues` 446, `base_life` 133, 44 pieces of verse, 10 cultures; README totals.
- Saved data is unchanged.

## [0.3.7] - 2026-12-15

A development preview on top of 0.3.6, with two things. **The Skyborne** (SKY-1, ADR 0066): the ninth people of WoW
Forever is known on both sides, Zephras Isle is a place, the addon follows Forever's race and class table, and older lines
were corrected so that they hold for every people. Their full voice comes with the next wave. **Content wave W37, the
mage**, with lines for orc mages. The speak button and the addon list show the addon's logo. The addon goes from 46,328 to **47,586 intentions** and from 110,438 to **113,514 texts
per language**. Nothing of this has been tried in the game client yet: the checks are in
[`docs/G1_checklist.md`](docs/G1_checklist.md) (SKY1, LOGO).

### Upgrading from 0.3.6

1. Close the game completely: this version has new files (`Zephras.lua`, `Races/Skyborne.lua` and the island's texts),
   and a `/reload` is not enough to be sure the client finds them.
2. Copy the new folders into `Interface\AddOns` over the old ones, or delete every `AzerothUnspoken*` folder first: both
   work. The folders are the same eight as in 0.3.6, and no file was removed or renamed. Those who use the optional 18+
   pack install its 0.3.7 zip too.
3. Those who come from **0.3.4 or earlier** must still delete every `AzerothUnspoken*` folder first: see the
   [0.3.5 notes](https://github.com/Finland6738/azeroth-unspoken/releases/tag/v0.3.5).

- **Saved data is kept:** settings, journal and relationships are in the game's `WTF` folder, and their format has not
  changed.

### The addon's logo inside the speak button

- **Changed: the speak button shows the addon's logo**, the round painting of the open scroll, in place of the `ink_pen` glyph: full colour, never tinted, inside a thin band of the disc. The state is in the ring and the glow as before:
  the outline ring when quiet, the accent ring on hover, the accent ring and the glow while a proposal waits; paused, the `warn` ring, a grey logo (desaturated, not tinted), the button a little dimmer and the *Paused* badge.
  The small `ink_pen` glyphs that name the button in the settings and the guide stay.
- **Changed: the addon list shows the logo** (`## IconTexture` of `AzerothUnspoken.toc`) instead of the game's book icon.
- Not tried in the game client: the look of the button at each UI scale and the icon in the addon list are in `docs/G1_checklist.md`.
- Saved data is unchanged.

### SKY-1: the Skyborne race and Forever's race and class combinations (issue #572, ADR 0066)

The addon was written for Classic's eight races. WoW Forever has a ninth people, the Skyborne, on both sides, and six combinations Classic never had: human hunters, dwarf shamans, gnome priests, orc mages, Forsaken paladins, troll
warlocks. The addon now knows them. Nothing of this has been checked in the game client: the facts come from the announcement, warcraft.wiki.gg and the client's tables, and the checks are in `docs/G1_checklist.md` (SKY1).

- **Added: the Skyborne**, race token `Skyborne`, with the faction to tell the High Order (Alliance) from the Windshapers (Horde): names in both languages (in Italian *elfo Skyborne*, *elfa Skyborne*), nicknames, battle cries, faith, temperament of
  the NPCs, start zone of the story arcs, refusals of the same-sex flirts, `Texts/Races/Skyborne.lua` in each language folder. The token is also read from the race IDs 95 and 96 and from the client's name (`Compat.RaceToken`).
- **Added: Zephras Isle** (map 2521), with Valanaar and six more landmarks. It is on neither continent: `place.continent` is `zephras` there, and its pack (`kalimdor_zephras`) is in the Kalimdor folder by the new field `region` of a place.
  Donaal Downbreeze, the innkeeper of Valanaar, and Ayessa Dawnsinger are known by ID.
- **Changed: 125 written lines**, after a scan of all 47,535 intentions, wave W37 included, and the reading of about 4,900. 80 got a condition or a narrower one: what a Forsaken paladin cannot say (a heartbeat, warm blood, sleep, the Light as a painless warmth), what
  only a paladin of the Alliance or a shaman of the Horde can, what a people who speak Darnassian cannot. 46 were rewritten in both languages, mostly lists that closed the Alliance or the Horde at four peoples.
- **Added: 51 intentions, 102 texts per language**: a first voice of the Skyborne (11 of the race, 4 refusals), 6 of Zephras Isle, and 30 of the Forsaken paladin, whose pools had fallen a little under the strict need.
  [Sheet](docs/content/reviews/SKY-1.md). The full voice is content wave W38. From 47,535 to **47,586 intentions** and from 113,412 to **113,514 texts per language**, on top of wave W37.
- **Changed: the need model** counts the two orders as two characters and the six combinations. The strict need goes from 29,498 to 30,533 texts, the random one from 276,109 to 285,832; the gaps are 241 (soft), 992 (strict) and 175,996 (random, 61 waves),
  and the Skyborne are the first row of `docs/content/WAVES.md` by themselves.
- **Added: one table of peoples**, `tools/archive/peoples.json`, and `Tests/check_peoples.py`, in both suites: it fails when a list of races misses a people or the need model gives one other classes. CONTRIBUTING has a guide for writers, *Peoples and classes*.
- **Not done:** the culture of origin of the Skyborne, which needs a verse reviewed by the owner.
- Saved data is unchanged.

### Content wave W37: the mage (issue #138)

The thirty-seventh content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need: the **class Mage** (2,974 texts), condition `class`: `muse` 1,867 and `battle` 1,107. **1,207 intentions, 2,974 texts per
language**, fifteen parallel writer subagents (authors `ai-w37-<unit>`, Opus at medium effort), written to the exact need of both pools, through the archive (drafts, `cli dups --state draft` with no exact or near
duplicate, submit, sample, approve, export; round trip empty). Ids `cls.mage.<event>.w37.<family>.NNN`, families new to the mage. The addon goes from 46,328 to **47,535 intentions** and from 110,438 to **113,412 texts
per language**. [Review sheet](docs/content/reviews/W37.md).

- **Added: the mage's calm voice** (`muse`, 761 intentions) in ten angles: how a mage thinks (measuring, proving, being wrong); teaching, colleagues and other people's errors; small useful magic for others; heat, cold
  and force in ordinary matter; the pull of the craft and the restraint it asks; distance and arriving (teleports, portals, slow falls, maps, walking); how people look at a mage and the other way round; the body, the
  clothes and the hands; history and lore; the rest of a life.
- **Added: the mage's first words of a fight** (`battle`, 446 intentions) in five: the plan of the first seconds, words said to the foe, the mind at the start, power gathering as a physical thing, and things going wrong.
- **No line claims more than the event.** A thought may be asked for anywhere and at any moment, so none says where one is, at what hour or with whom. A battle line does not know the foe, how many there are, how far
  they stand, who began or which spell was cast. No line says that the character is a fire, frost or arcane mage, which weapon is carried or what is in the bag; no talent and no later spell is assumed.
- **Who hears them.** 2,695 of the texts ask nothing but the class; 195 ask a level, the trainer level of the spell they name (conjured water 4 to portals 40) or 30 for a veteran; 56 a race, 8 a faction, and 20 leave out
  the Forsaken, who have no heartbeat or sleep. A mage loads 2,926 to 2,934 of the 2,974, whatever the race (human, gnome, troll, Forsaken, orc). The need model counts every line.
- **Orc and Skyborne mages.** In WoW Forever both can be mages, so every line that asks only the class or the faction was read again for them: three texts about the Horde and the Alliance were rewritten, and eight texts now
  belong to an orc mage, among a people wary of magic. No line asks for the race Skyborne, which the archive does not have yet, and the need model and the race tables are as before.
- **More sober than W36:** at least one intention in four has no joke (more than half in the units on the pull of the craft and on power gathering), and animal comparisons are nearly absent.
- **Short lines.** Every `battle` rule has a variant of at most 80 bytes in both languages; 410 of its 1,107 English texts are 40 bytes or less.
- **Where they went:** all 1,207 in the `base_classes` source of `Texts/Classes/Mage.lua` in both languages. Loaded offline as the client does, a warlock gets none.
- **Left out:** `npcd_flightmaster_open` of **Darnassus** (13) and **Undercity** (13): the pools cannot fire (the need model still asks for both).
- **Gap after W37:** soft and strict 0; random gap **166,371** (was 169,345). **58 waves** left. The next row is the shaman (2,974); the mage's last 3,720 texts (`class, castOnSelf`) are in rows W06 and W07.
- **Measured.** M2 pick 35.3 kinstr, as on `main` (its two characters are a warrior and a paladin; the same session with mages: 33.4 -> 38.3). `bench_pool` 1x 35.9 / 4x 36.9 / 16x 34.7 (0.97 times; gate 1.25).
  `bench_scale`, main -> W37: memory 83.4 -> 84.1 MB, pick 25.0 -> 25.0 kinstr, B/rule at 10k 1,338 -> 1,338 and at 50k 1,170 -> 1,183. Twenty simulated hours with mage characters, seeds 1-5 (a wrapper outside the
  repository adds potions, bandages, Arcane Intellect and quests, which the bench does not play for them), first exact repetition and repeated share: orc 8.0 -> 11.7 h (1.1% -> 1.0%), troll 9.1 -> 11.2 h (1.4% -> 1.2%),
  Forsaken 10.4 -> 11.3 h (1.3% -> 0.8%), human 10.5 -> 12.2 h (1.8% -> 1.2%), gnome 11.6 -> 11.0 h (1.2% -> 1.3%); all five 9.9 -> 11.5 h, 1.4% -> 1.1%. Among the mage's own lines: 1,573 -> 2,723 spoken in the 25 runs
  (1,863 of them new), repeats 17 (1.08%) -> 9 (0.33%). What repeats first is still mostly the `muse` of the starting zones.
- **Tests:** counts: base intentions 47535, lines loaded 47542, `base_classes` 16028; README totals.

## [0.3.6] - 2026-12-14

A development preview on top of 0.3.5, with two things. **A new interface** (milestone M7, UI-AC1 to UI-AC5, ADR 0064),
in the style of the sister addon Azeroth Accord: the journal, Relationships, the soul, the settings and Info are pages of
one window with a bar of icons; three themes (Nebula, Aurora and the new Accord), colour vision modes, three text
sizes, a choice of how the narrator box marks the voice, popups redrawn to match, and an emote wheel that can also be
used with "press, then choose". It closes most of the interface findings of the review of 2026-12-06. **Content wave
W36, the hunter**, takes the addon from 45,161 to **46,328 intentions** and from 107,464 to **110,438 texts per
language**. Nothing of this has been played through in the game client yet: the checks are in
[`docs/G1_checklist.md`](docs/G1_checklist.md) and issues #566 and #530.

### Upgrading from 0.3.5

1. Close the game completely: this version has new files, pictures among them, which the client finds only when it starts.
2. Copy the new folders into `Interface\AddOns` over the old ones, or delete every `AzerothUnspoken*` folder first: both work.
   The folders are the same eight as in 0.3.5. Those who use the optional 18+ pack install its 0.3.6 zip too.
3. Those who come from **0.3.4 or earlier** must still delete every `AzerothUnspoken*` folder first: see *Upgrading from
   0.3.4* under 0.3.5 below.

- **Saved data is kept:** settings, journal and relationships are in the game's `WTF` folder, and their format version has
  not changed. The theme, the scale, the narrator box and the speak button stay as you set them.
- The main window opens where you had left the journal (or else Relationships, or the soul window), at its own new size.
- A narrator or NPC dialogue text size of 10 or 11 becomes 12, now the smallest.
- The new choices start as things were: the emote wheel is still held, the voice mark is the bar, text size is Normal.
- Copying over leaves one unused picture on disk, `AzerothUnspoken\Media\icons.tga`. It does no harm.

### Content wave W36: the hunter (issue #138)

The thirty-sixth content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need: the **class Hunter** (2,974 texts), condition `class`: `victory` 1,037, `quest_complete` 602, `lowhp` 452, `buff` 415,
`pet_call` 340 and `heal` 128. **1,167 intentions, 2,974 texts per language**, fifteen parallel writer subagents (authors `ai-w36-<unit>`, Opus at medium effort), written to the exact need of every pool, through the
archive (drafts, `cli dups --state draft` with no exact or near duplicate, submit, sample, approve, export; round trip empty). Ids `cls.hunter.<event>.w36.<family>.NNN`, families new to the hunter. The addon goes
from 45,161 to **46,328 intentions** and from 107,464 to **110,438 texts per language**. [Review sheet](docs/content/reviews/W36.md).

- **Added: the hunter** (`base_classes`, 1,167 intentions): victories in five angles (the place read by a professional; the fight reviewed as work; whoever fell; the first minute in the body and the kit; what it leaves
  in the head), quests turned in in three (the job as a job; handing it in among people; why one took it and what comes next), low health in two (the body; the wits), the aspects in two (the change of posture, no aspect
  named; the Monkey, the Hawk, the Cheetah, the Beast, the Pack and the Wild one by one), the beast's arrival in two (the moment it is there; the two of them) and looking after oneself (potion, bandage, healthstone).
- **No line claims more than the event.** A victory does not say who struck the last blow, how many foes there were or that the fight was won alone; a quest turned in does not say what it was, who took it back or what it
  paid; a bandage has only just begun. No line says which ranged weapon is carried, and outside `pet_call` no bare line has a beast at the side. In `pet_call` the beast's kind is never told: it may be an owl, a spider or a turtle.
- **Who hears them.** 2,394 of the texts ask nothing but the class or, in `pet_call`, the beast; 207 ask a named aspect with its trainer level, 95 how the hurt is treated, 109 the bond or the mood of the beast, 57 a beast that
  is out, 66 a race, 40 the type of the fallen foe, 6 a level. A hunter loads about 2,920 of the 2,974, whatever the race (orc, troll, tauren, dwarf, night elf). The need model counts every line.
- **Short lines.** Every rule of `lowhp`, `buff` and `heal` has a variant of at most 80 bytes in both languages (`victory` and `pet_call` 90); 466 of those three pools' and `pet_call`'s 1,335 English texts are 40 bytes or less.
- **Where they went:** all 1,167 in the `base_classes` source of `Texts/Classes/Hunter.lua` in both languages. Loaded offline as the client does, a mage gets none.
- **Left out:** `npcd_flightmaster_open` of **Darnassus** (13) and **Undercity** (13): the pools cannot fire (the need model still asks for both).
- **Gap after W36:** soft and strict 0; random gap **169,345** (was 172,319). **59 waves** left. The next row is the mage (2,974); the hunter's last 1,339 texts moved to row W14.
- **Measured.** M2 pick 35.3 kinstr, as on `main` (its two characters are a warrior and a paladin; the same session with hunters: 38.2 -> 34.8). `bench_pool` 1x 35.9 / 4x 36.9 / 16x 34.7 (0.97 times; gate 1.25).
  `bench_scale`, main -> W36: memory 82.8 -> 83.4 MB, pick 25.0 -> 25.0 kinstr, B/rule at 10k 1,322 -> 1,338 and at 50k 1,179 -> 1,170. Twenty simulated hours with hunter characters, seeds 1-5 (a wrapper outside the
  repository adds potions, bandages, aspects, quests and the beast, which the bench does not play for a hunter), first exact repetition and repeated share: orc 10.5 -> 9.4 h (1.0% -> 1.3%), troll 11.0 -> 9.5 h (0.9% -> 1.2%),
  tauren 9.9 -> 11.2 h (1.2% -> 0.8%), dwarf 13.0 -> 10.5 h (1.0% -> 1.4%), night elf 11.7 -> 10.9 h (1.2% -> 1.2%); all five 11.2 -> 10.3 h, 1.1% -> 1.2%. Among the hunter's own lines: 2,746 -> 3,427 spoken in the 25 runs
  (1,144 of them new), repeats 12 (0.44%) -> 6 (0.18%). What repeats first is still mostly the `muse` of the starting zones.
- **Tests:** counts: base intentions 46328, lines loaded 46335, `base_classes` 14821, lines of the companion module 476; README totals. `TestCompanion` no longer expects the first call line to name the pet: not every line does.

### UI-AC5: the pictures and texts of the new interface (issue #532, ADR 0064)

The last step of milestone M7: everything that shows or describes the addon shows the new interface. Nothing of it has been tried in the game client ([#566](https://github.com/Finland6738/azeroth-unspoken/issues/566)).

- **Changed: every picture is drawn by the addon's own code.** `tools/make_mockups.py` draws each window, page, popup and state into `docs/specs/mockups/`, the main ones in the three themes and both
  languages; the wiki, the READMEs and the manual show these. The hand-drawn set (`docs/design/mockups/`, with its HTML pages, PNGs and generators) is removed.
- **Changed: the gallery and the GIFs.** `tools/build_assets.py` now builds `assets/` from those pictures: the gallery (`assets/README.md` links them instead of holding 111 copies), the fourteen
  CurseForge images, the interface tour and the narrator animation.
- **Added:** a design-system sheet for each theme (colours, type, buttons, fields, chips, cards, a dialog, icons) and
  [a page that puts Unspoken beside Azeroth Accord](docs/specs/accord-comparison.md).
- **Fixed: Italian words that did not agree** (#505): a switch and a state now read *ON* / *OFF*, a count of one has its own text ("1 visita", "1 frase", "1 pezzo"), and other counts are worded so
  that they need no agreement. The key bindings are named by one path everywhere, *Options > Keybindings > AddOns > Azeroth Unspoken*. English has the same forms for a count of one.
- **Fixed: the checks of packs, stories, dialogues, conditions and the register speak English** (#506), as `/au validate` does for the rest.
- **Changed: docs.** The wiki, the READMEs and the UI specification describe the interface as it is; "Privacy and chat" no longer speaks of a Social module that does not exist.

### UI-AC4: the popups in the Accord style (issue #532, ADR 0064)

The fourth step of milestone M7: what lives outside the main window has the same controls, shapes and themes as the rest, and its open bugs are fixed.

- **Changed: the narrator box.** The channel of a proposal is a menu: every channel you can use is one click away (the key still goes to the next one). *Another*, *Edit* and *To chat*
  are outlined buttons, *Send* is the one filled one. The length counter is under the editor.
- **Added: everything in the box follows its text size**: the name of the voice, the icons, the buttons, the editor, the history (#503). In the NPC dialogue the answers and the buttons
  follow its own, and so does the romance window.
- **Fixed: buttons and words over each other** in the narrator's bar and editor, in Italian or with a large text: what does not fit takes another row (#468).
- **Fixed: a waiting proposal covered the game's menu, its confirmation boxes and the map**, and took their clicks (#375). Now it is under them.
- **Changed: consents are asked by the addon's own dialog**, over the window you are in: the warning, a line that says why *Turn on* waits, and *Cancel*. They still take
  two steps and stay off until you confirm. **Fixed:** Esc cancels the question and the guide stays open (#452); the two seconds of one question could enable the button of another (#448).
- **Added: the last page of the setup guide** presents every key and every part of the addon, the Bard included, with the key you bound (#489).
- **Changed: the NPC dialogue**: the answers start at the left, take the lines they need (#495) and show the key bound to them. **Added:** *Position locked*, and *Reset window
  positions* now includes it (#454). An old switch that nothing could change is gone.
- **Changed: the romance window** has the shape of a dialog. **Fixed:** hidden with the interface (Alt+Z) it came back without working buttons (#450).
- **Added: the emote wheel with one press**: *Settings > Emote wheel > How it works > Press, then choose*. The wheel stays open and you click an emote or press its number. Holding the
  key is still the default. The right stick of a controller points too (#504).
- **Changed: the emote wheel shows the choice as a slice.** The whole slice under the mouse is coloured, from the centre to the edge, not a square behind its icon. The emote you
  choose keeps a round mark behind its icon: for a moment before the wheel goes, and the next time you open it.
- **Fixed: the emote wheel** near an edge kept itself on the screen but not the name under it; opened while the camera turns, it could not be pointed at (#469). Long names fit, or are whole
  under the wheel.
- Saved data keeps its version. New: `ui.wheel.mode`. `output.npcDialogues` is no longer read. Phrases, ids and the pack format are untouched.
- For those who work on the addon: `W.WideButton`, `W.FlowEnd`, `:SetTextSize`, a Dialog that can ask to be read first; `W.FlatButton` and `W.FitButton` are gone. `Tests/TestPopups.lua`
  lays out every popup in both languages, at three scales and the smallest and largest text. The mockups of these pieces are drawn from the addon's own frames.
- **Not tried in the game client:** the checks are in `docs/G1_checklist.en.md`, section UI-AC4.

### UI-AC3: one main window (issue #532, ADR 0064)

The third step of milestone M7: the journal, Relationships, the soul, the settings and Info are pages of **one window**, like Azeroth Accord's.

- **Added: the main window.** A bar of icons on the left chooses the part of the addon, the tabs at the top its pages. It remembers the page,
  the place and the size for each character, and it can be resized from its corner. The old windows are gone: every command, button and
  key that opened one opens the right page; the window takes the place you had given the journal.
- **Added: a person beside the list.** In Relationships a click on a name opens the person at the right of the list, not in its place.
- **Added: settings grouped by what they are about**, in eight pages: General, Appearance, Narrator, Chat, NPCs, Emote wheel, Modules, Privacy.
  Romance is with the NPCs, and the Attraction axis it needs is its first row (#492).
- **Added: a control for what only a command could do, or nothing at all** (#494): how many stories at once, the offer of the NPC dialogue,
  silence out of character, emotes between asterisks, a click that opens the editor, the chance of each moment, the spells to leave out, the
  packs of lines, the limits of the chat, how many lines pass before one comes back, the length of the history.
- **Added: the size of the text** of the window (Settings > Appearance): Normal, Large, Largest. No text of the addon is smaller than 12 points
  any more, the narrator's and the NPC dialogue's included (#503).
- **Added: a menu on the Speak button.** A right click opens it: Journal, Relationships, Soul, Settings, Pause. Dragging with the right button still
  moves the button (#488). **Shift + click** pauses and resumes the narrator, and so does the new button in the title bar of the window (#490).
- **Added: three key bindings**, with no key until you choose one: Relationships, Soul, Settings. `/au settings` and `/au relations` are new short forms.
- **Fixed: the narrator and the window no longer cover each other.** The box goes to the free side of the window; when there is none, the window makes
  room for it at its bottom while a line is on screen (#377).
- **Fixed: a window larger than the screen.** At every scale the window, its title bar included, is whole on the screen, also after a change of
  resolution; the same holds for the setup guide (#383).
- **Fixed:** `/au options` and `/au about` did nothing on a client without its own Settings (#365); `/au journal` did not open with the memory off
  (#460); the journal showed at most 200 relationships (#466: that tab is gone, the list has everyone); "click again" stayed on the emote wheel's
  buttons after the time had passed (#464).
- **Changed: one name for one thing** (#496): *Language*, *Style*, *Soul*, *NPC dialogue*, *Time between lines* (*Pause* is only the narrator's).
- **Changed: plain words** (#497): *Facts* for the journal's flags, "never removed to make room", "Tell namesakes apart", "length 12 of 255".
- **Changed:** the game's own Options > AddOns page has the same pages in one column and a button that opens the window. It is made when you open
  it, and the settings no longer take memory at login.
- Saved data keeps its version. New: the window's place and size, its last page, `ui.textSize`, `ui.railLabels`. The places of the old windows are
  read once and dropped. Phrases, ids and the pack format are untouched.
- For those who work on the addon: `UI/MainWindow.lua`, `UI/Shell.lua`, `UI/Widgets/Form.lua`, and `Tests/TestMainWindow.lua`.
- **Not tried in the game client:** the checks are in `docs/G1_checklist.en.md`, section UI-AC3.

### UI-AC2: Azeroth Accord's widgets and the Material Symbols icons (issue #532, ADR 0064)

The second step of milestone M7: every window of the addon is built with the same controls as Azeroth Accord. The windows are still the
same ones; the single main window is the next step.

- **Changed: a menu for every choice.** The language, the chat mode, the channel, the pauses, the reading speed, the combat behaviour, the
  labels and feelings of a person, how you see them, the archetype, the inner voice and the culture of origin, the wheel's preset and
  emotes: one click opens the list, one click chooses. Nothing has to be clicked through any more (#491). *Previous emote* is gone.
- **Changed: every on and off is a switch** with its word, in Relationships, in the soul window, in the guide and for the consents,
  which still ask first and stay off until you confirm (#493).
- **Added: scroll bars** on every list, menu, long page and on the narrator's long texts and history; they can be dragged (#498).
- **Changed: tables keep their place and their order.** A list no longer jumps to the top when something changes or when you come back
  from a person, and the column you sort by is remembered for each character (#371). There is room before the date, and a text that
  does not fit is whole when you point at it.
- **Changed: new icons** everywhere, from Google's Material Symbols (Apache 2.0), in one sheet; what each one means is in
  `docs/specs/ui-icons.md`. The active tab has its icon filled.
- **Changed: buttons, rows, tabs and fields answer to the mouse**; the short notices stay as long as their text needs, wait under the mouse
  and can be closed; every empty section of the journal says what it will hold; when a person cannot be added, the reason is written
  under the field (#507).
- **Added: the keyboard.** In a question Enter presses the highlighted answer (Cancel, when something would be lost) and Tab changes it;
  Tab goes round the fields of a person; a field shows its help while you type in it; a long answer to an NPC is written whole, on
  as many lines as it needs, instead of being cut (#502).
- **Fixed: a reason you could not read.** Why an action is not available was only in the tooltip of a button that cannot be pointed
  at: it is now written on the page (#458).
- **Fixed: animations** no longer leave a switch on the wrong side, a window half transparent or a panel out of place when they are
  interrupted: the final state is set first (#381).
- **Fixed:** the second line of an NPC could run under the answers the first time the dialogue opened.
- The journal and Relationships are 860 by 640 and the soul window is wider, so Italian words fit. Saved data keeps its version: the
  only new thing it holds is the order of the tables.
- For those who work on the addon: `tools/make_icons.py` (the atlas), `tools/ui_render.py` (draws the addon's own frames outside the
  game; the mockups of `docs/specs/mockups` are made with it). `icons.tga` and `voices.tga` are gone.
- **Not tried in the game client:** the checks are in `docs/G1_checklist.en.md`, section UI-AC2.

### UI-AC1: the Accord theme, colour vision and the mark of the voice (issue #532, ADR 0064)

The first step of milestone M7: the colours and rules of Azeroth Accord. No window has moved or changed its contents yet.

- **Added: the Accord theme** (Settings > Appearance > Theme), dark teal and gold, beside Nebula and Aurora. The three themes have
  Azeroth Accord's values; the voices in Accord are Nebula's.
- **Added: colour vision** (Settings > Appearance): *Red-green* (deuteranopia, protanopia) and *Blue-yellow* (tritanopia) change the
  colours of success, warning and error, in every theme, and put a shape before the words: a check, a triangle, a cross. *Normal*
  changes nothing.
- **Added: the mark of the voice** (Settings > Narrator > Voice mark): the bar as before, a small square beside the name, a large
  square beside the text, or a band as tall as the box, in the colour of the voice.
- **Added: an icon for every voice** in the narrator box (book, eye, person, two balloons, note, heart), so that a voice is never told
  by its colour alone (#500).
- **Fixed: the narrator's buttons, *Discard*, the channel chip and the icons** were hard to read when the box is very transparent;
  each now takes a colour that reads over any background (#499).
- **Fixed: disabled buttons, borders and sliders** were too faint (#501). Switches, chips, sliders and the field you type in are now
  teal when in use, as in Azeroth Accord.
- **Fixed: the *Paused* badge and the paused speak button** could not be seen over snow or a bright sky (#385).
- **Fixed: a change of font** now reaches the narrator's label and history at once; thin lines stay one pixel at any scale; titles in
  capitals keep their accents, as in *ATTIVITÀ* (#470).
- **Fixed:** the text typed in the proposal editor no longer runs under a long byte counter.
- Both choices are saved per account and apply at once, without `/reload`. Saved data keeps its version.
- **Not tried in the game client:** the checks are in `docs/G1_checklist.en.md`, section UI-AC1.

## [0.3.5] - 2026-12-14

A development preview on top of 0.3.4. **The install changed:** see *Upgrading from 0.3.4* below. Each language is now
one folder. Thirteen content waves (W23 to W35: the small pools of the capitals, and the class lines of the warrior,
rogue, priest, hunter and warlock) take the addon from 28,543 to **45,161 intentions** and from 68,589 to **107,464
texts per language**. The review of 2026-12-06 is answered in part by steps FX-1 to FX-9, privacy first: a romance line
can never reach chat, events and quests close together are no longer lost, memory and places are more accurate, Pause
freezes the narrator instead of dropping the line, deleting commands ask twice, and both zips carry the licences. Active
romance gains same-sex flirts that the NPC always declines. Nothing of this has been played through in the game client
yet: the checks are in [`docs/G1_checklist.md`](docs/G1_checklist.md) and issue #530.

### Upgrading from 0.3.4

1. Close the game, or stay on the character selection screen.
2. Delete **every** folder whose name starts with `AzerothUnspoken` from `Interface\AddOns`.
3. Unzip the new download there. Those who use the optional 18+ pack install its 0.3.5 zip again.

- **Saved data is kept:** settings, journal and relationships are in the game's `WTF` folder, not in the addon folders.
- If you copy over the old folders instead, four folders of 0.3.4 stay on disk: `AzerothUnspoken_Kalimdor_enUS`,
  `AzerothUnspoken_Kalimdor_itIT`, `AzerothUnspoken_EasternKingdoms_enUS` and
  `AzerothUnspoken_EasternKingdoms_itIT`. They are never loaded; the addon says so once, and you can delete them.
- Languages are folders now: a language whose folder is not ticked in the AddOns list is not offered.

### Content wave W35: the warlock (issue #138)

The thirty-fifth content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need: the **class Warlock** (2,974
texts), condition `class`: `muse` 1,864 and `battle` 1,110. **1,233 intentions, 2,974 texts per language**, fifteen parallel
writer subagents (authors `ai-w35-<unit>`, Opus at medium effort), written to the exact need of both pools, through the archive
(drafts, `cli dups --state draft` with no exact or near duplicate, submit, sample, approve, export; round trip empty). Ids
`cls.warlock.<event>.w35.<family>.NNN`, families new to the warlock. The addon goes from 43,928 to **45,161 intentions** and
from 104,490 to **107,464 texts per language**. [Review sheet](docs/content/reviews/W35.md). It is the last wave before 0.3.5.

- **Added: the warlock** (`base_classes`, 1,233 intentions): `muse` in ten angles (study and books; promises, wording and debts
  among ordinary people; hiding the craft; other people and the other callings; demons as a people with manners; will and
  conscience; the craft as a workshop trade; body, clothes and hands; history and lore; the rest of a life) and `battle` in five
  (the plan of the first seconds; words to the foe; the mind at the start; power being called up; the foe coming close and what
  goes wrong).
- **Short lines.** Every `battle` rule has a variant of at most 80 bytes in both languages (ADR 0056); 389 of the 1,110 English
  `battle` texts are 40 bytes or less.
- **No line claims more than the event.** `muse` speaks only when the player asks for a thought, so nothing says what has just
  happened or what is near. `battle` speaks 0.3 seconds after a fight begins: not known are the foe, how many, how far, what was
  cast. **No line has a demon out, a spell already on the foe, a shard in the bag or a weapon kind**; a line that names a kind of
  demon or an ability carries its trainer level (52 intentions).
- **Who hears them.** 2,788 texts ask nothing but the class; 119 a level, 50 a race (orc, Forsaken, human, gnome), 11 a faction,
  and 6 about appetite, warmth or a sneeze exclude the Forsaken. At level 60 an orc has 2,933 of the 2,974, a human and a gnome
  2,930 each, a Forsaken 2,925. The need model counts every line for all of them.
- **Where they went:** all 1,233 in the `base_classes` source of `Texts/Classes/Warlock.lua` in both languages. Loaded offline as
  the client does, a mage gets none.
- **Left out:** `npcd_flightmaster_open` of **Darnassus** (13) and **Undercity** (13): the pools cannot fire (the need model still
  asks for both).
- **Gap after W35:** soft and strict 0; random gap **172,319** (was 175,293). **60 waves** left. The next row is the hunter (2,974);
  the warlock's last 3,953 texts moved to rows W08 and W09.
- **Measured.** M2 pick 35.3 kinstr (p95 59.3; reference 36.4, fails at 54.6). `bench_pool` 1x 35.9 / 4x 36.9 / 16x 34.7 (0.97 times; gate 1.25). `bench_scale`, main -> W35: memory 83.4 -> 84.1 MB;
  B/rule 8k 974 -> 948, 12k 1,239 -> 1,222, 20k 1,245 -> 1,237, 50k 1,179 -> 1,179, but 10k 926 -> 1,322: a step of the memory that
  `main` has between 8,000 and 12,000 synthetic rules now falls before 10,000. Pick 25.0 -> 25.0 kinstr. Twenty simulated hours
  with warlock characters, seeds 1-5 (the bench heals only for a paladin: here 20% of the fights have a healthstone or a potion),
  first exact repetition and repeated share: orc 10.2 -> 11.9 h (1.3% -> 1.3%), Forsaken 12.1 -> 10.1 h (1.2% -> 1.3%), human 9.8 ->
  11.0 h (1.3% -> 1.5%), gnome 9.9 -> 10.6 h (1.0% -> 1.3%); all four 10.5 -> 10.9 h, 1.2% -> 1.3%, within the noise of the seeds. Among
  the warlock's own lines: 1,003 -> 1,862 spoken in the 20 runs (1,339 of them new), repeats 2 (0.2%) -> 0. What repeats first is
  still the `muse` of the starting zones (18 of 20 runs).
- **Tests:** counts: base intentions 45161, lines loaded 45168, `base_classes` 13654; README totals.

### Fix: low-health lines only in combat, crafts are not heals or preparations

- **Fixed:** `lowhp` spoke outside a fight, after a fall or with a poison that outlasted it, at a foe that was not there.
  It now speaks only in combat; a fight that starts with health already under 30% speaks at its first health change. As
  a result, `wounded_arrival` and `hard_won_level` count only low health met in a fight.
- **Fixed:** brewing a healing potion counted as a heal and making a poison as a weapon preparation, because a spell is
  read by its name. A profession craft (`isTradeskill` of `UnitCastingInfo`, read at `UNIT_SPELLCAST_START` and matched
  by cast id) now fires neither `heal` nor `buff`; drinking the potion and applying the poison still do. Where the
  client does not give the sign, nothing changes. Not tried in the client (G1 checklist, FX12).

### Content wave W34: the rogue, second row (issue #138)

The thirty-fourth content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need: the **class Rogue** (2,974
texts), condition `class`. The need model asked for `victory` 1,033, `quest_complete` 601, `lowhp` 451, `heal` 339, `attack` 271,
`threat` 149, `buff` 115 and `quest_progress` 15. **1,188 intentions, 2,974 texts per language**, fifteen parallel writer
subagents (authors `ai-w34-<unit>`, Opus at medium effort), written to the exact need of each pool, through the archive (drafts,
`cli dups --state draft` with no exact or near duplicate, submit, sample, approve, export; round trip empty). Ids
`cls.rogue.<event>.w34.<family>.NNN`, families new to the rogue. The addon goes from 42,740 to **43,928 intentions** and from
101,516 to **104,490 texts per language**. [Review sheet](docs/content/reviews/W34.md).

- **Added: the rogue** (`base_classes`, 1,188 intentions): `victory` in five angles (the version that will be told; the scene and
  the leaving of it; the fight reviewed as a piece of work; the fallen foe; the first minute in the body and the kit),
  `quest_complete` in three (the job as a contract; the moment of handing in; why one took it and what comes next), `lowhp` in two
  (the body at the edge, the mind at the edge), `heal` in two (the potion, the bandage), `attack`, `threat`, and one for `buff` and
  `quest_progress`.
- **Short lines.** Every rule of the fight events, `heal`, `threat` and `buff` included, has a variant of at most 80 bytes in both
  languages (ADR 0056), and 812 of the 2,974 English texts are 40 bytes or less.
- **No line claims more than the event.** A rogue heals by no magic: its `heal` fires on a healing potion, a healthstone or a bandage
  on itself, so a line names the potion or the bandage only with its condition (`spell`, `spellKind`), and a bandage line never
  says the winding is done. `lowhp` may fire with no fight going on (a fall, a fire), so a line with a foe writes `combat`.
  `attack` fires on any move made in a fight, so a bare line never says that it hit; 36 rules name one of thirteen moves, with its
  trainer level. `quest_complete` fires on the turn-in: no line says who or what took it, what the work was, what was paid or that
  anybody was grateful. No bare line names a weapon kind, two weapons, poison or a blow from hiding.
- **Who hears them.** 2,287 texts ask nothing but the class (and the event's own field); 45 (21 rules) ask for a race, six or seven
  texts for each of the seven races that can be a rogue; 41 about breath, heartbeat, hunger or sleep exclude the Forsaken. So a
  rogue of any living race has 2,935 or 2,936 of the 2,974 texts and a Forsaken 2,895. The need model counts every line for all of them.
- **Where they went:** all 1,188 in the `base_classes` source of `Texts/Classes/Rogue.lua`, race lines included, in both
  languages. Loaded offline as the client does, a priest gets none.
- **Left out:** `npcd_flightmaster_open` of **Darnassus** (13) and **Undercity** (13): the pools cannot fire (the need model still
  asks for both).
- **Gap after W34:** soft and strict 0; random gap **175,293** (was 178,267). **61 waves** left. The next row is the warlock (2,974);
  the rogue's last 367 texts moved to row W16.
- **Measured.** M2 pick 35.3 thousand Lua instructions (p95 59.2; reference 36.4, gate 54.6). `bench_pool` 1x 35.9 / 4x 36.9 / 16x 34.7 (0.97 times; gate 1.25). `bench_scale`, main -> W34: memory 82.7 -> 83.4 MB,
  B/rule 10k 938 -> 926, 50k 1,183 -> 1,179; pick 25.0 -> 25.0 kinstr. Twenty simulated hours with rogue characters, seeds 1-5
  (the bench heals only for a paladin: here 20% of the fights have a healing potion, 25% are followed by a bandage and 10% by a
  weapon preparation), first exact repetition and repeated share: orc 11.7 -> 13.5 h (1.1% -> 0.7%), Forsaken 9.7 -> 11.2 h (1.3%
  -> 1.0%), human 9.7 -> 10.1 h (1.4% -> 1.5%), night elf 11.0 -> 11.9 h (1.5% -> 1.1%), gnome 10.5 -> 12.7 h (1.4% -> 1.2%); all
  five 10.5 -> 11.9 h, 1.3% -> 1.1%. Among the rogue's own lines: 2,170 -> 2,765 spoken in the 25 runs (956 of them new), repeats 3
  (0.14%) -> 2 (0.07%), none of a new line. What repeats first is still the `muse` of the starting zones (22 -> 21 of 25 runs).
- **Tests:** counts: base intentions 43928, lines loaded 43935, `base_classes` 12421; README totals.

### Content wave W33: the priest (issue #138)

The thirty-third content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need: the **class Priest** (2,974
texts), conditions `class` and `castOnSelf`. The need model asked for `heal` on oneself 1,154, `heal` on someone else 1,124
and `victory` 696. **1,330 intentions, 2,974 texts per language**, thirteen parallel writer subagents (authors
`ai-w33-<unit>`, Opus at medium effort), written to the exact need of each pool, through the archive (drafts, `cli dups
--state draft` with no exact or near duplicate, submit, sample, approve, export; round trip empty). Ids
`cls.priest.<event>.w33.<family>.NNN`, families new to the priest. The addon goes from 41,410 to **42,740 intentions** and
from 98,542 to **101,516 texts per language**. [Review sheet](docs/content/reviews/W33.md).

- **Added: the priest** (`base_classes`, 1,330 intentions): `heal` on oneself in five angles (the body being mended, felt from
  inside; the priest as its own worst patient; reckoning what a mend costs and buys; the words of asking for oneself; nerve and
  stubbornness), `heal` on someone else in five (instructions to the healed; teasing and mock bills; the healer's eye and
  timing; what giving does to the giver; wishes and promises) and `victory` in three (the first minute after; a word for the
  fallen foe; the healer who has won a fight).
- **Short lines.** Every rule of the wave, heals included, has a variant of at most 80 bytes in both languages (ADR 0056), and
  851 of the 2,974 English texts are 40 bytes or less: a heal fires often and in the middle of a fight.
- **No line claims more than the event.** A heal line says neither which spell it was nor that the hurt is all gone, and one on
  oneself never says that nobody else was healed (Prayer of Healing has no target, so it counts as a cast on oneself); one on
  someone else gives the healed no gender, body or name, since it may be somebody's wolf. A victory line knows only that a foe died.
  Every heal on oneself excludes the potion and the healthstone, which fire the same event.
- **Faith only with its race.** A bare line names no deity; 86 intentions (185 texts) ask for a race: the Light for humans,
  dwarves and Forsaken, Elune for night elves, the loa for trolls, and the pain of holy healing for the Forsaken. Lines about
  breath, heartbeat, hunger or sleep exclude the Forsaken (65 texts). So a human priest hears 2,817 of the 2,974 texts, a troll 2,836, a
  Forsaken 2,799: the need model counts every line of the class for all of them.
- **Where they went:** all 1,330 in the `base_classes` source of `Texts/Classes/Priest.lua`, race lines included (a rule that
  asks a class goes to the class file), in both languages. Loaded offline as the client does, a hunter gets none.
- **Left out:** `npcd_flightmaster_open` of **Darnassus** (13) and **Undercity** (13): the pools cannot fire (the need model
  still asks for both).
- **Gap after W33:** soft and strict 0; random gap **178,267** (was 181,241). **62 waves** left. The next row is the rogue (2,974);
  the priest's last 2,950 texts moved to row W11 and hold no more heals.
- **Measured.** M2 pick 35.3 thousand Lua instructions (p95 59.2; reference 36.4, gate 54.6). `bench_pool` 1x 35.9 / 4x 36.9 /
  16x 34.7 (0.97 times; gate 1.25). `bench_scale`, main -> W33: memory 82.1 -> 82.7 MB, B/rule 10k 948 -> 938, 50k 1,193 ->
  1,183; pick 25.0 -> 25.0 kinstr. Twenty simulated hours with priest characters, seeds 1-5 (the bench healed only for a
  paladin: here 70% of the fights have a heal, half on oneself and half on a friend, and 40% are followed by one on oneself),
  first exact repetition and repeated share: human 9.8 -> 11.1 h (1.4% -> 1.2%), dwarf 10.5 -> 9.4 h (1.2% both), night elf
  11.2 -> 12.2 h (1.4% both), troll 10.5 -> 11.7 h (1.1% -> 1.0%), Forsaken 10.7 -> 10.6 h (1.1% -> 1.2%); all five 10.5 ->
  11.0 h, 1.2% both: unchanged within the noise of the seeds. Among the priest's heal lines alone: 349 -> 971 spoken in the 25
  runs, repeats 2 (0.57%) -> 1 (0.10%), the first one at 17.2 -> 19.9 h. What repeats first is still the `muse` of the starting
  zones (24 of 25 runs). `bench_trial`'s own characters are unchanged (seeds 1-3: orc warrior 12.5 h / 1.4%, troll mage
  9.1 h / 1.4%, human paladin 8.8 h / 1.9%, the same on main).
- **Tests:** counts: base intentions 42740, lines loaded 42747, `base_classes` 11233; README totals.

### Content wave W32: the hunter (issue #138)

The thirty-second content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need: the **class Hunter**
(2,974 texts), condition `class`. The need model asked for `muse` 1,864 and `battle` 1,110. **1,337 intentions, 2,974
texts per language**, thirteen parallel writer subagents (authors `ai-w32-<unit>`, Opus at medium effort), written to the
exact need of each pool, through the archive (drafts, `cli dups --state draft` with no exact or near duplicate, submit,
sample, approve, export; round trip empty). Ids `cls.hunter.<event>.w32.<family>.NNN`, families new to the hunter. The
addon goes from 40,073 to **41,410 intentions** and from 95,568 to **98,542 texts per language**.
[Review sheet](docs/content/reviews/W32.md).

- **Added: the hunter** (`base_classes`, 1,337 intentions): `muse` 1,864 in nine angles (provisions and the pack; hides,
  clothes and boots; the senses and the body; reading country; the ethic of the trade; people seen by a hunter; animals as
  fellow creatures; waiting and solitude; tools, knots and practice) and `battle` 1,110 in four (the plan of the first
  seconds; words said to the foe; the mind at the start; the foe coming close and what goes wrong). Every `battle` rule has
  a short variant (ADR 0056).
- **One condition only.** Every line writes `class` and nothing else, so every hunter hears all of them; only 40 intentions
  add `levelMin`, for an ability at its trainer level or a claim of years. No line names a bow, a gun or a crossbow, a pet at
  the side, a people, a home, an hour or the weather.
- **First wave on the folders of ADR 0063:** `cli export` wrote every text inside the `base_classes` source of
  `Texts/Classes/Hunter.lua`, in both languages. Loaded offline as the client does, a hunter gets the 1,337 lines with
  their 2,974 texts in the chosen language, and a warrior and a priest get none.
- **Left out:** `npcd_flightmaster_open` of **Darnassus** (13) and **Undercity** (13): neither city has a flight master
  inside its zone, so the pools cannot fire (the need model still asks for both).
- **Gap after W32:** soft and strict 0; random gap **181,241** (was 184,215). **63 waves** left. The next row is the priest
  (2,974, its `heal` and `victory`); the hunter's last 4,313 texts moved to rows W06-W07.
- **Measured.** M2 pick 35.3 thousand Lua instructions (p95 59.3; reference 36.4, gate 54.6). `bench_pool` 1x 35.9 / 4x 36.9 /
  16x 34.7 (0.97 times; gate 1.25). `bench_scale`, main -> W32: memory 81.3 -> 82.1 MB, B/rule 10k 918 -> 948, 50k 1,191 ->
  1,193; pick 25.0 -> 25.0 kinstr. Twenty simulated hours with hunter characters, seeds 1-5, first exact repetition and
  repeated share: orc 9.9 -> 11.0 h (1.1% -> 1.3%), troll 10.6 -> 11.6 h (1.1% -> 0.9%), tauren 12.0 -> 10.9 h (1.2% -> 0.8%),
  dwarf 12.1 -> 11.1 h (1.3% -> 1.6%), night elf 11.9 -> 10.4 h (1.2% -> 1.4%); all five 11.3 -> 11.0 h, 1.2% both: unchanged
  within the noise of the seeds. The hunter's own lines go from 6% to 18% of what is said (793 -> 2,236 of about 12,500) with
  one repeat among them; what repeats first is the `muse` of the starting zones (Durotar, Elwynn Forest). `bench_trial`'s own
  characters are unchanged (orc warrior 14.9 h / 1.0%, troll mage 9.3 h / 1.6%, human paladin 11.9 h / 1.6%).
- **Tests:** counts: base intentions 41410, lines loaded 41417, `base_classes` 9903; README totals.

### Fixed: keyboard in combat (#379, for 0.3.5)

Finding B-30 of the review of 2026-12-06. Nothing of it has been tried in the game client, not even whether the client
blocks the call in combat: the check is in [`docs/G1_checklist.md`](docs/G1_checklist.md), section FX11.

- **Fixed (#379):** the confirmation dialogs and the first-run guide no longer call `SetPropagateKeyboardInput` in
  combat, where the client may protect it and raise a blocked-action error on every key press. Keys never stay
  swallowed in a fight. A dialog or a guide first built in combat takes the keyboard only when the fight ends.
  `EnableKeyboard`, which may be protected too, is called only when its value changes: in a fight, a dialog or a guide
  at rest makes neither call.
- **Changed:** when a fight starts, an open confirmation is cancelled, as **Cancel** does. The first-run guide stays
  open on its step. During a fight **Esc** cannot be kept from the game: the game's own Esc closes the dialog together
  with the window under it, or closes the guide as Skip does. Outside combat nothing changes.

### Fixed: first-run guide (#367, for 0.3.5)

Finding B-24 of the review of 2026-12-06. Nothing of it has been tried in the game client: the check is in
[`docs/G1_checklist.md`](docs/G1_checklist.md), section FX10.

- **Fixed (#367):** **Enter** opens the chat while the first-run guide is open. Enter was a shortcut for Next and did not
  reach the game, so seven or eight presses closed the guide and marked it as done without it having been read. The
  shortcut is gone, for Enter and for the Enter of the numeric keypad: the **Next** button advances. Esc still ends the
  guide, as Skip does.

### Fixed: emote wheel (#373, for 0.3.5)

Finding B-27 of the review of 2026-12-06. Nothing of it has been tried in the game client: the check is in
[`docs/G1_checklist.md`](docs/G1_checklist.md), section FX9.

- **Fixed (#373):** the emote wheel selects **nothing until the cursor has moved** beyond the dead zone from where it was
  when the wheel opened. Near a screen edge the wheel is kept on the screen, so its centre is away from the cursor: a slice
  could light without a movement, and a quick tap of the key sent a public emote. Now a tap there cancels. After the
  movement, the lit slice is the one under the cursor on the wheel as drawn. In the middle of the screen nothing changes.
  If the game does not say where the cursor is when the wheel opens, nothing is chosen until it has been seen and has moved.

### Fixed: arcs, sharing and commands (step FX-8, for 0.3.5)

Findings of the review of 2026-12-06 (#524), step FX-8 of the [plan to 1.0](ROADMAP.md). Nothing of it has been tried in
the game client: the checks are in [`docs/G1_checklist.md`](docs/G1_checklist.md), section FX8.

For players:

- **Fixed (#387):** *The Place of the Fall* can close at the **maximum level**, where no level comes: a change of zone an
  hour after the reflection closes it too. The story text says so.
- **Fixed (#428):** the nemesis stories **waiting for a free place** are capped at ten (the oldest go first), and when a
  save has too many stories the cut at login keeps the ones under way first, then the waiting ones, then the closed ones,
  instead of cutting in alphabetical order.
- **Fixed (#415):** `/au relationships share all` and `/au relationships scope <name> shared` never take the account's
  shared list over **300 people**. The people left stay with the character, and the message says how many.
- **Fixed (#417):** when a short name fits several people (players of different realms, or two NPCs with one name) the
  relationship commands list them and ask for the full `Name-Realm` instead of picking one at random.
- **Fixed (#456):** the Italian error of `/au talk role` lists the words the command takes (`innkeeper`, `merchant`, ...).
- **Fixed (#462):** `/au intensity`, `/au cooldown` and `/au chance` answer an error to a value that is not a number, and
  `/au chance` does not save an event the addon does not know. `/au info` now suggests `/au about`.
- **Fixed (#477):** the offer of an NPC dialogue and an open dialogue **always expire**: a renewed offer, or a timer that
  fires an instant early, no longer leaves the button on screen.

For authors and developers:

- **Added:** `StoryArcs.MAX_WAITING` (10), `StoryArcs:TrimInstances(id, keep)` also trims the waiting stories;
  `Relationships:ShareAll` returns a third number (the people it could not share); `SetScope` can answer `limit`;
  `NPCAlive.EXPIRY_SLACK`. New texts `rel_ambiguous`, `rel_scope_limit`, `chance_unknown_event`, `values_number_0_100`,
  `values_number_0_3600` (both languages); `rel_share_all_done` has one more number.
- **Saved data:** no change of shape. A nemesis story that waits now stamps `t.LOCKED` (a field that already existed in
  the shape; the history skips it). No module version and no `Config.SCHEMA_VERSION` changed.
- **Tests:** `TestArcs`, `TestNemesis`, `TestProximityShared`, `TestRelations`, `TestNPCAlive`, `TestCommands`.
- **Docs:** wiki *Story Arcs*, *Commands*, *Relationships*; G1 checklist FX8.

### Fixed: engine, director and events (step FX-7, for 0.3.5)

Findings of the review of 2026-12-06 (#524), step FX-7 of the [plan to 1.0](ROADMAP.md). Nothing of it has been tried in
the game client: the checks are in [`docs/G1_checklist.md`](docs/G1_checklist.md), section FX7.

For players:

- **Fixed (#472):** the **victory** line comes only after a kill: yours or your pet's, or your target dead and not claimed
  by someone else. Fleeing, an enemy that resets or Feign Death no longer count as a victory.
- **Fixed (#401):** after dying, running back as a ghost and **entering an instance**, the line for coming back to life is
  no longer lost.
- **Fixed (#409):** a flight whose landing the game reports unclearly now ends, and the next flight starts normally.
- **Fixed (#403):** when the game tells neither the hour nor day and night, the narrator no longer assumes it is day.
- **Fixed (#395):** a spell cast on someone whose identity the game hides can no longer raise an error and lose the
  following events.
- **Fixed (#393):** while the addon is paused, switched off or silent, the moments it receives (every spell in combat)
  no longer cost the work of reading the whole situation.

For authors and developers:

- **Fixed (#357, #436):** a **frame** or a **vocabulary** entry with a bad `weight` or `cooldown` (a string, NaN,
  infinity) is reported by the validator (`badWeight`, `badCooldown`) and gets the default, instead of breaking every pick
  of its event. Rules refuse NaN and infinity too, and the pick ignores a non-finite weight from a weight hook.
- **Fixed (#475):** an error inside a pack's `func` condition is listed in `/au debug` (`conditions`), counted once.
- **Fixed (#442):** vocabulary entries enter the anti-repetition memory only when their line comes out.
- **Fixed (#438):** two different conditions can no longer share one interned table (the key gives each string its
  length).
- **Fixed (#440):** an error on one candidate of a moment no longer leaves the others without an outcome: it is logged as
  `error` (also to its `onResult`) and in the diagnostics.
- **Fixed (#419):** the reset of the proximity unit table keeps the unit written just after it.
- **Changed (#393):** `NarrativeDirector:PreGate(event)` holds the checks that need no context; `Director:Resolve` runs it
  before `NS:BuildContext`. `Engine:DecayMemory` looks up only the ids in its memory instead of scanning every rule.
- **Added:** `Engine.Finite`, `Engine.FuncFailed`, `Engine.pendingVocab` with `Engine.ClearVocabUses` and
  `Engine.CommitVocabUses`, `Triggers:NoteKill`, `Triggers:NoteDeath`, `Triggers.TargetKilled`, `World.FLIGHT_MAX` (1800 s).
  `World:TimeOfDay` returns nil when nothing is known.
- **Saved data:** no change. No module version and no `Config.SCHEMA_VERSION` changed.
- **Tests:** `TestSchema`, `TestDirector`, `TestEventBus`, `TestWorld`, `TestProximityShared`.
- **Docs:** `PACK_FORMAT.md`; wiki *Settings*, *The Narrator*; ARCHITECTURE; G1 checklist FX7.

### Fixed: relationships, NPCs and companion (step FX-6, for 0.3.5)

Findings of the review of 2026-12-06 (#524) and #540, step FX-6 of the [plan to 1.0](ROADMAP.md). Nothing of it has been
tried in the game client: the checks are in [`docs/G1_checklist.md`](docs/G1_checklist.md), section FX6.

For players:

- **Fixed (#347):** when the list of NPCs is full, an NPC whose **traits or role you chose** is never removed, as the wiki
  says.
- **Fixed (#349):** a nemesis or an NPC killed by someone else is no longer credited "by your hand" after you changed
  target, or while you lay dead: an unclaimed death counts as yours only when the unit is still your target and you are
  alive.
- **Fixed (#351):** your character no longer mourns an NPC it has just killed.
- **Fixed (#355):** an NPC keeps its most specific role: an innkeeper you buy from stays an innkeeper, never "a merchant".
- **Fixed (#421):** a computer clock set far ahead can no longer wipe every bond's familiarity: one step of fading applies
  at most a month.
- **Fixed (#487):** the daily limits of the bonds start again at your **local** midnight, not at midnight UTC.
- **Fixed (#422):** players of your own realm get their realm in their key even when the client did not know it yet in the
  first moments of the login.
- **Fixed (#426):** a **renamed** pet keeps its bond; a new animal of another kind with an old pet's name starts its own;
  the hours with your pet count without fighting too (at logout and reload); a pet's number is never reused, so an old
  journal page never names a new pet.
- **Fixed (#432):** an NPC dialogue with nothing to say no longer changes the relationship.
- **Added (#540):** the **Italian client's** names of about seventy towns, city districts and landmarks the lines name, so
  their lines speak on an Italian client too (zones already did).

For authors and developers:

- **Changed (#482):** `R:CompactNPCs(counted)` uses a session count; `R:NewNpc`, `R:IndexTown`, `R:NpcsOfTown` keep a
  count and a town index (never saved); `R:Esteem` reads only the town's NPCs; `R.COMPACT_SLACK` (50); `R.KeptNPC`.
- **Changed (#481):** `UNIT_COMBAT` is registered for `player` and `target` only (`Compat:RegisterEvent` accepts a list of
  two units) and publishes nothing once a fight is engaged and past its opening window.
- **Added:** `R.Day` (the local day), `decay.maxStepDays` (30) in `Data/Relationships.lua`, `I.ROLE_RANK` and
  `I.StrongerRole`, `C.Fought`, `C.Species`, `C:Renamed`, `R.NextPetId`, `R.ForgetOwnRealm`, the sources
  `UNIT_NAME_UPDATE` (pet) and `PLAYER_LEAVING_WORLD` (`WORLD_LEAVE`), `NS.PLACE_NAMES.itIT`.
- **Saved data:** `relationships.version` 12 → **13** (ADR 0006): a pet may keep `species` (the creature id of its kind,
  never the GUID) and the pets have a counter of ids, `petNext`; both start absent and `R:Sanitize` starts the counter
  past the ids kept. An older addon reads version 13 read-only. `Config.SCHEMA_VERSION` stays 7.
- **Tests:** `TestRelations`, `TestCompanion`, `TestHostility`, `TestNemesis`, `TestNPCAlive`, `TestLocale`; the version
  asserts of the other relationship tests.
- **Docs:** wiki *Relationships*, *Interlocutor and Place*, *Languages*; ARCHITECTURE; G1 checklist FX6.

### Fixed: narrator, Bard and documents (step FX-5, for 0.3.5)

Findings of the review of 2026-12-06 (#524) and the owner's report of 2026-12-08, step FX-5 of the
[plan to 1.0](ROADMAP.md). Nothing of it has been tried in the game client: the checks are in
[`docs/G1_checklist.md`](docs/G1_checklist.md), section FX5.

For players:

- **Fixed (#536):** the narrator's **pause freezes** instead of throwing away. The line on screen stays, its time and the
  verses of a song stop, a waiting proposal stops counting down, the lines held behind it wait, and **nothing is sent to
  chat** while paused. **Resume continues the same line** with the time it had left. After a pause of more than ten
  minutes Resume clears the frozen line instead ([ADR 0065](docs/adr/0065-pause-freezes-the-narrator-and-resume-continues-the-same-line.md)).
  The pause button shows Resume while paused, and its tooltip says so. Same for the Bard's box.
- **Fixed (#341):** a Bard share in chat **stops at once** when you pause the narrator or switch off the addon, public chat
  or sharing, with a word in chat; before, the verses kept going and the Stop button disappeared with the box.
- **Fixed (#473):** the Bard sends at an even pace through the minute (with the default limits one verse every 12 s)
  instead of six verses in 20 s and 40 s of silence; a line of your own still fits in the minute. A piece of more than 30
  messages is not shared line by line.
- **Fixed (#336):** with *Animations* off, or a very large text size, a long text opens at its beginning instead of
  scrolled to the end.
- **Fixed (#337):** a flirt answer cut by its button shows its whole text in the tooltip, before the explanation.
- **Fixed (#478):** a default channel that is not there (guild without a guild, party outside a group) no longer makes
  every proposal fail: the line is proposed on the automatic channel.
- **Fixed (#430):** the text you wrote in a proposal that was held back at the start of a fight and cannot come back
  (another proposal waits, the mode went private, held too long) is said in the chat frame, never dropped in silence.
- **Fixed (#434):** **To chat** cuts the line to the channel's limit minus its prefix, so the line in the chat box is at
  most 255 bytes.
- **Fixed (#399):** the numbers and versions in the documents match the code: the READMEs' intentions, variants and voices
  (40,073 intentions, 95,568 variants per language), the latest release in this file (0.3.4), key bindings (16) and
  answers (5), the nine sections of the settings panel, the media size, the languages page, the consents (5), what the
  privacy page lists as saved (window positions, the first meeting), the short forms of commands, the journal's delete
  dialog, the wiki footer, ARCHITECTURE's versions of the saved data, ADR 0030 (30 s) and the 18+ locks of the romance
  spec and ADR 0061.

For authors and developers:

- **Added (#536):** `Director.PAUSE_STALE` (600), `Director.pausedAt`, `Gateway:SyncWait`, `Gateway.hovered`,
  `Narrator:NotePause`, `Gateway:SayKept`, `Gateway:DiscardKeeping`; `Gateway:Send` refuses `paused`; `Narrator:Clear` is no
  longer called by `Director:SetPaused`.
- **Added (#341, #473):** `Bard.MAX_MESSAGES` (30), the refusals `paused` and `long` of `Bard:CanShare`, `Bard:Gap` as the
  largest of 4 s, `chat.floodSeconds` and 60 / (`chat.maxPerMinute` - 1); `Bard:Tick` stops for pause, the addon, public
  chat and sharing off.
- **Changed (#478, #434, #430):** `Gateway:ResolveChannel` falls back to automatic; `CopyToChat` and `ReleaseCombat` as above.
- **Added (#397):** `Tests/run_fast.py` (the code and the documents, no content counts and no benchmarks), the CI job
  `Fast checks`, and the documentation checks in front of `Wiki sync`: a broken link does not go online. The owner decides
  when `Fast checks` becomes a required check. `Tests/harness.py` now holds the shared loader and the list of Lua tests.
- **Added (#484):** `Tests/check_consistency.py` (versions, the numbers the READMEs quote, SavedVariables of releases),
  `Tests/fixtures/saved-0.2.1.lua`, `saved-0.3.0.lua` and `saved-0.3.4.lua` made by those releases themselves
  (`Tests/make_saved_fixture.py`), `Tests/TestClientLocale.lua` and a mock client whose language a test can set
  (`CLIENT_LOCALE`).
- **Changed (#486):** the log of the steps already done moved out of `ROADMAP.md` into
  [`docs/roadmap-history.md`](docs/roadmap-history.md); the roadmap keeps the plan, the decisions and the rules.
- **Saved data:** no change. The pause is a session value and nothing about it is saved; `Config.SCHEMA_VERSION` stays 7
  and no module version moves (ADR 0006).
- **Tests:** pause in the middle of a line, of a song and of a proposal, with nothing reaching the Gateway, in
  `TestNarrator` and `TestChatGateway`; the Bard in `TestBard`; `TestLiterary`, `TestRomanceFrame`; the new files above.
- **Docs:** ADR 0065; wiki *The Narrator*, *Literary Forms*, *Chat Gateway*, *Commands*, *Settings*, *Privacy and Data*,
  *Troubleshooting*, *Installation and Updating*, *Languages*, *NPC Dialogues*, *Relationships*, *FAQ*, *Glossary*; READMEs,
  CONTRIBUTING (the fast suite, the checks), ARCHITECTURE.

### Fixed: commands, saved data and the zip (step FX-4, for 0.3.5)

Findings of the review of 2026-12-06 (#524), step FX-4 of the [plan to 1.0](ROADMAP.md). Nothing of it has been tried in
the game client: the checks are in [`docs/G1_checklist.md`](docs/G1_checklist.md), section FX4.

For players:

- **Fixed (#391):** both downloads now carry the licence texts (`LICENSE`, `LICENSE-CONTENT.md`, `LICENSING.md`): in the
  `AzerothUnspoken` folder, and in the 18+ pack's own folder.
- **Fixed (#389):** after going back to an older version of the addon, one chat line at login and a paragraph in the
  settings panel now say which saved data is read but not changed: what you change there is lost at logout or `/reload`.
- **Fixed (#359):** `/au journal reset` and `/au relationships reset` with a word they do not know erase nothing and say
  which words they take; before, a typo erased everything.
- **Changed (#369):** every command that deletes now asks the same way: type it again within 30 seconds. New for
  `journal delete` and `forget`, `songbook reset`, `soul neutral`, `relationships remove`, `forget` and `guid clear`,
  `wheel reset` and `delete`; `journal reset` and `relationships reset` had 15 seconds.
- **Fixed (#361):** in the journal, **Keep** never releases a memory any more: the button of a memory you keep says
  **Release**, and asks first when releasing it would make the full journal remove other memories.
- **Fixed (#363):** open windows follow a command at once (`/au off`, `/au mode`, `/au pause`, `/au soul`...); before,
  the settings panel could show a switch the wrong way round.
- **Removed (#471):** the *Social RP* preset and the *Social* and *Audio* modules, which did nothing yet. A character
  who had picked *Social RP* keeps the same modules under "Custom": run `/au wizard` and choose *Complete* to get the
  world, NPC dialogues and stories back.
- **Fixed (#474):** an error while the addon starts is now said in the chat instead of leaving it silent.

For authors and developers:

- **Changed (`tools/package_release.py`, #391):** `LICENCES` are added to both zips from the commit; the build stops if
  one is missing. `Tests/check_package.py` builds the zips of `HEAD` and checks them.
- **Added (#389):** `Config.newerSections`, `Config:ReadOnlyParts`, `ReadOnlyNotice` and `NoticeReadOnly`, on
  `WORLD_ENTER`.
- **Added (#369):** `Consent:Repeated(action)`, `Consent:Disarm()`, `Consent.REPEAT_SECONDS` (30); it replaces the
  modules' own `pendingReset` and `Romance.config.breakup.confirmSeconds`.
- **Changed (#361):** `LM:SetPermanent(id)` without a second value keeps (pins) unless the memory is already pinned;
  `LM:CompactionOnRelease()`.
- **Changed (#363):** the setters behind the commands send `Config:Changed` (the Chat Gateway's mode, romance,
  relationship and Total RP 3 consents, stories, pause).
- **Changed (#474):** `NS:StartStep` guards the first three steps of `NS:Initialize`; without settings the rest does not
  start.
- **Fixed (#446):** the default of `arcs` says version 2, as the module does.
- **Removed (#471, #485):** `Config.MODULE_LIVE`, the preset `social`, `modules.social`, `modules.audio`,
  `output.publicChatPreview`, `privacy.*`, the character's `history`.
- **Saved data:** no version changes. `Config.Retire` removes the retired keys at load and turns the preset `social`
  into `custom` (ADR 0006 §9); `Config.SCHEMA_VERSION` stays 7.
- **Tests:** a test per issue in `TestCommands`, `TestConfig`, `TestMemory` and `check_package.py`; the new Lua tests
  fail on the code before this step.
- **Docs:** ADR 0006 amended; wiki *Commands*, *Memory and Journal*, *First-run guide*, *Settings*, *Privacy and Data*,
  *Relationships*, *Troubleshooting*; READMEs, CONTRIBUTING (*Making a release*), ARCHITECTURE; the mockups of the guide
  and the settings panel redrawn.

### Fixed: memory and places (step FX-3, for 0.3.5)

The memory and place findings of the review of 2026-12-06 (#524), step FX-3 of the [plan to 1.0](ROADMAP.md). Nothing
of it has been tried in the game client: the checks are in [`docs/G1_checklist.md`](docs/G1_checklist.md), section FX3.

For players:

- **Fixed (#333):** zones flown over on a flight path are no longer saved as first visits and say no zone line. The
  zone you land in is entered when the flight ends. A zone you only cross, leaving it within 30 seconds without dying
  or fleeing, is not a visit either: its first visit (or its return) is taken back.
- **Fixed (#334):** a place is no longer split in two when the game gives no map number for a moment (a loading
  screen): the place you already know is reused, with no false first visit. A place split this way before is merged
  back when you log in.
- **Fixed (#407):** logging in where you logged out continues that visit, even the next day: no extra visit and no
  return memory.
- **Fixed (#476):** a permanent memory recorded by the addon (a vow, a title, a story) is no longer made ordinary in
  silence when 200 are permanent: the oldest one the addon recorded goes back to ordinary instead (it is not deleted),
  and `/au debug` reports it. The memories you pinned yourself never lose their mark.
- **Fixed (#335):** on a game client that is not English, the zone lines of the regions speak: zones are recognised by
  their map number. Auto attacks (Attack, Auto Shot, Shoot, Throw) never count as a cast, and creature types are read by
  their number, whatever the client's language. Subzone and landmark lines need the subzone names of that client,
  which are not written yet; `/au debug` says so on such a client.
- **Fixed (#405):** *Crossroads* and *The Crossroads* are the same subzone: a leading "The" no longer keeps a place
  tag, a landmark or a line from matching.
- **Fixed (#258):** on an Italian client, *Scudo Divino*, *Scudo di Fulmini*, *Scudo di Mana* and the warrior's shield
  skills are no longer taken for a buff; only *Parola del Potere: Scudo* is.

For authors and developers:

- **Changed (`Systems/LivingMemory.lua`, #333):** `LM.PASS_MIN` (30 s): `LeaveZone` takes back what the entry wrote
  (`LM:TakeBack`) when the stay was shorter and did not end in death or flight. On a taxi (`Compat:OnTaxi()`) the
  `ZONE_ENTER` handler only leaves the current zone (`LM.flying`); `CONTROL_GAINED` then `LM:Land()` enters the zone
  of arrival (or the next tick of the memory, if control came back before `UnitOnTaxi` said so).
  `Systems/Triggers.lua` offers no zone line on a taxi or for a zone already left, and offers one on landing.
- **Changed (#334):** `LM:EnterZone` without a uiMapID reuses a place saved under its uiMapID with that name
  (`LM:FindPlace`); `LM:Sanitize` merges a name-keyed place into the uiMapID place of the same name.
- **Changed (#407):** `EnterZone(zone, { login = true })` (from `WORLD_ENTER` with `isLogin`) continues the visit when
  the place is `LM:LastPlaceKey()`, the place with the latest end of visit.
- **Changed (#411):** `LM:Data()` returns a read-only view for data of a newer `memories.version` and writes nothing
  to it (ADR 0006).
- **Added (#476):** `LM:MakeRoomForPermanent()` and the entry field `pin` (set by `LM:SetPermanent`). Saved data:
  `memories.version` 3; migration 3 marks as `pin` every permanent memory whose source is not `addon`.
- **Added (#335):** `ctx.zoneName` and `ctx.subzoneName` (and the same in `ctx.place`), the English names of the place:
  the zone by uiMapID (`Place:EnglishNames`), both by `NS:RegisterPlaceNames({ locale, zones, subzones })`, a table of
  the client's names (only the client's locale is used; the Italian table in `Data/Places.lua` is empty until the
  names are read in game). The `zone` and `subzone` conditions, the selection index (`Engine.INDEX_DIMENSIONS`) and
  `World:LandmarkAt` also compare them. `Triggers.SKIP_IDS` skips auto attacks by spellID; the creature type follows
  the second value of `UnitCreatureType` (`NS.CREATURE_BY_ID`). `Place:LocaleNote()` writes the client's limits once
  to `/au debug`.
- **Changed (#405):** `NS.PlaceName(name)`, lower case without a leading "the", is how place names are compared by the
  rules (`Engine.MatchPlace`), the index keys, the subzones of `Data/Places.lua` (`Place:SubzoneEntry`) and the
  landmarks. `Data/Places.lua` now says *The Crossroads*. The data has five more pairs that differ only by the article
  (*Temple of the Moon*, *Apothecarium*, *Cenarion Enclave*, *Temple Gardens*, *Cleft of Shadow*); the rules that list
  both forms keep working.
- **Changed (#258):** the Italian `buff` keyword is `parola del potere: scudo`, not `scudo`.
- **Saved data:** `memories.version` 2 → 3 (`pin`, migration 3); `Config.SCHEMA_VERSION` stays 7.
- **Tests:** new `Tests/TestLocale.lua` runs under an Italian client (`GetLocale` "itIT"); `TestMemory` has a test per
  memory issue. Every new test fails on the code before this step.
- **Docs:** ADR 0006, 0017, 0019 and 0028 amended; wiki *Memory and Journal*, *Languages* and *Interlocutor and Place*;
  README; G1 checklist section FX3.

### Fixed: events, quests and promises (step FX-2, for 0.3.5)

The event and quest findings of the review of 2026-12-06 (#524), step FX-2 of the [plan to 1.0](ROADMAP.md). Nothing
of it has been tried in the game client: the checks are in [`docs/G1_checklist.md`](docs/G1_checklist.md), section FX2.

For players:

- **Fixed (#331):** quests handed in to the same NPC one after another, or accepted one after another, all count. Before,
  only the first quest within 4 seconds counted: three turn-ins gave the NPC one quest, and the second quest accepted
  was never a promise.
- **Fixed (#332):** a quest is a promise only to the NPC whose dialogue showed it. Before, an NPC whose quest you
  declined could be credited, up to 15 minutes later, with a quest you took from an object or from your group, and
  abandoning it then cost that NPC's trust (or an oath).
- **Fixed (#339):** events close together are no longer lost. Two fights within a second have two starts and two ends;
  dropping a target and taking it again at once, or tabbing to another one, is seen; after three zone changes within 3
  seconds the current zone is the right one.
- **Fixed (#343):** a merchant with gossip (an innkeeper, a vendor who talks first) counts your purchases, sales and
  repairs: the gossip closing as the shop opens no longer ends the visit, and the *Buy from me* favor can be done.
- **Fixed (#345):** closing the flight map, the trainer or the bank, or binding your hearthstone, ends the interaction
  with that NPC. Before, for 5 minutes every line could speak of the bond with the flight master or the trainer.
- **Fixed (#413):** buying, selling and repairing still warm a merchant to you, but no longer count as encounters:
  selling 30 grey items is one visit, not 30.

For authors and developers:

- **Changed (`Core/EventBus.lua`, #339):** a duplicate is the same type and key (its identity) within the window of its
  first publication; a duplicate no longer moves the window. New `EventBus.dedupState[type] = stream`: the types of one
  stream describe one state, and only a repeat of the current state is a duplicate. The core streams are `combat`
  (`COMBAT_START`, `COMBAT_END`), `life` (`PLAYER_DEATH`, `PLAYER_REVIVE`), `zone`, `target` and `health`.
  `TARGET_CHANGED` has a key, the target's GUID, kept only in memory, never in the context.
- **Changed (#444):** `EventBus:AddSource` refuses a second source for an event that already has one, with a
  diagnostic (`source:<EVENT>`), and returns `false`; the same definition again is a no-op, and a source removed with
  `RemoveSource` can be added again.
- **Changed (#331):** a quest dialogue (`NPC_INTERACT` of kind `quest_detail` or `quest_turnin`) carries the quest id
  (`GetQuestID`, the number only) and is keyed on it; without it, it is never a duplicate. `NPC_INTERACT_END` is never
  dropped as a duplicate.
- **Added (#332):** `R.QuestCredit(who, questID, now)` and `R.QUEST_CLOSE_SECONDS` (5): a quest is credited to the NPC
  of the last quest dialogue only within `QUEST_SECONDS`, within 5 seconds of the dialogue closing, and only if the
  dialogue did not show another quest. A quest dialogue with no readable NPC (an object) clears the giver.
  `Systems/Interlocutor.lua` asks the same.
- **Added (#343, #345):** `R.CLOSES` (the window each interaction opens). `NPC_INTERACT_END` carries `continuing`
  (`GOSSIP_CLOSED`'s `interactionIsContinuing`) and ends only the window it names. New sources: `TAXIMAP_CLOSED`,
  `TRAINER_CLOSED`, `HEARTHSTONE_BOUND` (Relationships) and `BANKFRAME_CLOSED` (Interlocutor).
- **Changed (#413):** `R:OnMerchantAction` records the merchant without counting an encounter.
- **Saved data:** no change. `relationships.version` stays 12 and `Config.SCHEMA_VERSION` 7.
- **Tests:** the test clock can fire NPC events back to back (`Talk(id, name, event, gap)` in `TestPromises.lua` and
  `TestRelations.lua`, #483), with tests "FX-2 …" in `TestPromises.lua`, `TestRelations.lua` and `TestEventBus.lua`; the
  mock client has `GetQuestID` (`P.questShown`) and the four close events.
- **Docs:** ADR 0014, 0018 and 0038 amended; `docs/ARCHITECTURE.md`; wiki *Relationships* and *Interlocutor and
  Place*.

### Fixed: privacy and romance (step FX-1, for 0.3.5)

The high-priority romance and privacy findings of the review of 2026-12-06 (#524), step FX-1 of the
[plan to 1.0](ROADMAP.md). Nothing of it has been tried in the game client: the checks are in
[`docs/G1_checklist.md`](docs/G1_checklist.md), section FX1.

For players:

- **Fixed (privacy, #330):** a romance line can never reach chat, whatever voice a phrase pack gives it. Before, a
  pack (an 18+ one too) that wrote a romance thought in the narrator's voice could have it proposed for chat, or sent
  by itself in automatic mode. The addon's own lines were never affected.
- **Fixed (#329):** children excluded from romance no longer gain attraction by the slow path of the attraction axis,
  never make the vow and are never the beloved. If an older version let it happen, it is cleared when you log in.
- **Fixed (#479):** the exclusion is wider. Besides a list of children by number (still not verified in the client) and
  the addon's register, any NPC whose name has a word such as *Orphan*, *Child*, *Boy*, *Girl* or *Lil* (in Italian
  *Orfano*, *Bambina*...) is left out. A role you give an NPC by hand with `/au talk role` opens the dialogue, never the
  romantic answers.
- **Fixed (#329):** with *Active romance* on, the vow never happens by itself when another condition is closed (a rest
  after a refusal, the level): it waits for the declaration and the popup.
- **Fixed (#353):** a generic NPC can be a man and a woman with the same record. A refusal from the one of your own sex
  no longer puts a 20-hour rest on your romance with the other, nor offers later-stage or Intimate answers.
- **Fixed (#424):** a refused or cold romantic answer no longer shows the NPC at *Interest*.
- **Fixed (#480):** a date that goes coldly can be asked again only after about 20 hours, like a refused one: the answer
  can no longer be re-rolled at once until a welcome.

For authors and developers:

- **Changed:** `Gateway:PrivateReason(rec, ctx)` returns `"romance"` for a line whose event is in `Romance.EVENTS`, whose
  rule lists such an event, asks a `romance*` condition or comes from an 18+ pack, or that was picked in a romance
  context; `Reroll` drops a private pending line. ADR 0003 and the spec (point 16) say so.
- **Changed:** the validator gives each romance event one voice (`Romance.EVENT_VOICE`, error `romanceVoice`): `npc`
  for the replies, the jealous opening and the same-sex refusals, `narrator` for `romance_scene`, `inner` for
  `romance_inner`.
- **Added:** `romance.exclude.names` (words of a name) and `moment.dateColdHours` in `Data/Romance.lua`;
  `Romance:Excluded(npcID, name)`, `Romance:ExcludedName`, `Romance:RoleFromGame`, `R:RomanceExcluded`.
- **Changed (saved data):** `relationships.version` 11 → 12. The stage `none` is kept while a wait runs, and a
  same-sex unit has its own wait (`sst`, `ssc`). The migration puts an `interest` below its attraction threshold back
  to `none` and moves the waits of a `samesex` record; an older addon reads version 12 read-only. `Config.SCHEMA_VERSION`
  stays 7, as for every change inside the relationships (ADR 0006).
- **Tests:** `Tests/TestRomance.lua` ("FX-1 …", among them a sweep of every romance rule through every path to chat)
  and `Tests/TestRomanceSameSex.lua` ("FX-1 #353"); the pins of `relationships.version` move to 12 (13 for "future"
  data).
- **Docs:** ADR 0003, 0006, 0037, 0061, 0062 amended; spec `romance.md`/`romance.it.md` point 26; wiki
  *Relationships*, *NPC Dialogues*, *Chat Gateway*.

### Languages: one folder per language (for 0.3.5, ADR 0063, #525)

Each language is now **one folder**, shown in the AddOns list as *Azeroth Unspoken: English* and *Azeroth Unspoken:
Italian*. It holds everything of that language: its lines and, for every language but English, its interface and key
binding names. Unticking it removes the language. Changing language takes effect at once, without `/reload`. No line
and no phrase id changed, and your settings, journal and relationships are not touched.

**Upgrading from 0.3.x:** delete every `AzerothUnspoken*` folder from `Interface\AddOns`, then extract the new zip. If
you copy over the old folders instead, `AzerothUnspoken_Kalimdor_enUS`, `AzerothUnspoken_Kalimdor_itIT`,
`AzerothUnspoken_EasternKingdoms_enUS` and `AzerothUnspoken_EasternKingdoms_itIT` stay on disk, as do the old
`AzerothUnspoken\Data\itIT` files. They do no harm: they are never loaded, the addon names the old folders once, and you
can delete them.

For players:

- **Changed:** the wizard, the settings and `/au language` offer only the languages whose folder is installed and
  ticked. If the folder of your language is unticked, the addon uses the first one ticked (English first), says so
  once and keeps your choice: tick the folder again and your language comes back.
- **Changed:** a change of language loads the new folder at once (after the fight, in combat): interface and lines
  switch together, and the area you are in is prepared again. Choosing *Italiano* in the first step of the wizard makes
  the next step Italian. The previous language stays in memory until a reload, offered by **Reload now** in the
  settings and at the end of the wizard, never without a click; its regional lines come back only after a reload.
- **Changed:** key binding names follow the language chosen in the addon, not the game client's.
- **Changed:** the regional lines of your language are read at login with the language, and still prepared only in the
  area you are in. Only the lines of your own class and race are built, and the lines of places not visited yet are
  packed in the background, outside combat, so they take less memory.
- **Removed:** the four folders of regional lines. The two continent folders, which hold the rules, keep their names.
- **Added:** a notice when a folder of an earlier version is on disk (once per version, in the chat and in the
  settings), and "update every folder together" when a language folder was not updated with the addon. `/au packs` and
  `/au prof` show what is built and how long the language folders and a change of language took.

For pack authors and developers:

- Inside a language folder the texts are split by context (`Texts/General/`, `Classes/`, `Races/`, `Continents/`,
  `Dungeons/`, `Regions/<Continent>/`), the same tree in every language; class and race files are
  `NS:RegisterContextTexts` sources. The validator reports `contextNotBuilt` and `contextNotOwn`. The external pack
  format keeps working.
- Adding a language is a folder and one line in `tools/languages.py` ([Add a language](docs/ADD_A_LANGUAGE.md)); the
  core names no language but English.
- `tools/install_addon.py` removes the folders of earlier versions; `Tests/check_package.py` compares the language
  trees and bounds the regional sources read at login; `Tests/bench_lang_folder.py` has the measures. Rules, texts and
  seeded picks are identical to before.
- **Fixed:** areas not visited are never released to save memory; a language loaded after login keeps no texts of
  other classes and races waiting.
- **Docs:** wiki, mockups and READMEs describe the new folders; a mockup of the AddOns list was added.

Measured offline in lupa, **not in the game client** (Italian, an orc warrior, today's content): memory 21.7 MB at
login and 26.7 MB at the highest point of a journey; a change of language takes 0.31 s of CPU in one frame and keeps
4.6 MB more until `/reload`. The figures at other scales are in ADR 0063. What only the client can check is listed in
the `in-game` issue #530.

### Same-sex flirts, always declined (ADR 0062)

By the owner's decisions of 2026-12-02, [ADR 0062](docs/adr/0062-same-sex-flirts-an-npc-always-declines-in-its-own-words.md)
amends ADR 0037 and ADR 0061: with **Active romance** on, a humanoid NPC of the character's own sex is now offered the
first romantic answer too, and **always declines** it, in words of its own. Romance itself stays with the opposite sex
only: no attraction, no stage, no beloved, no vow ever comes of it, and nothing changes with other players.

- **Added: the refusal.** `R:SameSexFlirtEligible` (a humanoid of the same sex, both sexes read by the client) is a
  second eligibility, asked only by the flirt answers and their reply (`Romance:Gate(npcID, { sameSex = true })`);
  `Romance:AnswerSameSex` always refuses, with no score and no change of attraction, and keeps the stage `samesex` and
  the attempts `ss` per NPC. The usual quiet follows (20 hours). From the **third** attempt the answer is firmer
  (`npcd_romance_samesex_insist`) and the relationship loses a little trust (row `romance_insist`, trust −2), never
  below Acquaintance unless the data says so (`romance.samesex = { insist = 3, floor = "acquaintance" }`).
- **Added: the lines.** 94 intentions, **230 texts per language**, in pack `base_romance` (`rom.samesex.*`, events
  `npcd_romance_samesex` and `npcd_romance_samesex_insist`), written by three Opus writer subagents at medium effort
  and run through the archive (drafts, `cli dups` with no exact or near duplicate, submit, sample, approve, export;
  round trip empty; [review sheet](docs/content/reviews/ROMANCE-SAMESEX.md)): a woman not drawn to women, a man not
  drawn to men, in Azeroth's words and never a modern label; by level (brief from a stranger, courteous from an
  acquaintance, warm from a friend, tender from a close friend), by temperament and by trade; a wish for children and
  the people's duty for each living Classic people, only when the NPC's race is known and never for the Forsaken, who
  give reasons of their own; and the firmer lines.
- **Changed:** `relationships.version` 10 → **11** (an older addon keeps these data read-only, ADR 0006); the tooltip
  of *Active romance* says that an NPC of the character's own sex always declines; `/au romance why` says so too.
- **Tests:** `Tests/TestRomanceSameSex.lua` (the gate, always refused, no attraction, the third attempt and its floor,
  the saved data, players, the pools, children only with a living people, never for the Forsaken, no modern label, in
  play). The addon goes from 40,022 to **40,116 intentions**.
- **Not tried in the game client:** whether `UnitSex` gives the sex of a same-sex NPC in a dialogue (from the gossip
  window and from the target), whether `UnitRace` gives an NPC's race (it decides the lines about children), how the
  firmer lines and the lost trust read in play: `docs/G1_checklist.md`, section SS.

### Content wave W31: the warrior again (issue #138)

The thirty-first content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need: the warrior's second
row, the **class Warrior** (2,974 texts), condition `class`. The warrior's `muse` is full since W28, so the need model
asked for the other events: `victory` 1,031, `quest_complete` 601, `battle` 460, `lowhp` 450, `heal` 340 and `buff`
92. **1,317 intentions, 2,974 texts per language**, fourteen parallel writer subagents (authors `ai-w31-<unit>`, Opus
at medium effort), trimmed to each pool's need (5 third variants), through the archive (drafts, `cli dups --state
draft` with no exact or near duplicate, submit, sample, approve, export; round trip empty). Ids
`cls.warrior.<event>.w31.<family>.NNN`, families new to the warrior. The addon goes from 38,705 to **40,022
intentions** and from 92,417 to **95,391 texts per language**. [Review sheet](docs/content/reviews/W31.md).

- **Added: the warrior** (`base_classes`, 1,317 intentions): `victory` 1,031 in four angles (the foe the fight was
  against, by creature type, elite, strength and a win paid in blood with `hpBelow` 0.3; the body and the gear right
  after; what a won fight means; the others, rivals and casters, mostly with `group`); `quest_complete` 601 in three
  (the reward and the coin; the work handed in; each people's warrior way of closing a task with a `race` condition,
  about 25 texts per race), every line with `questJustCompleted`; `battle` 460 in two (the cry and the line among
  casters, stances with their trainer levels; nerve, the old body with `levelMin` 30, the grip); `lowhp` 450 in two
  (the body near the edge and the rage at its peak; the mind near the edge, calls to the group, elites); `heal` 340:
  the healing potion (`spell` potion, 169) and the bandage on oneself (`spellKind` bandage, 171; silk, mageweave and
  runecloth with their First Aid levels); `buff` 92: Battle Shout out of combat, the only buff a warrior casts. Every
  `victory`, `battle` and `lowhp` rule has a short variant (ADR 0056). No talent assumed, no weapon claimed, body words
  a Forsaken lacks carry `not = { race = "Scourge" }`.
- **Left out:** `npcd_flightmaster_open` of **Darnassus** (13) and **Undercity** (13): neither city has a flight master
  inside its zone, so the pools cannot fire (the need model still asks for both).
- **Gap after W31:** soft and strict 0; random gap **184,215** (was 187,189). **64 waves** left. The next row is the
  hunter (2,974); the warrior's last 914 texts moved to rows W19-W20.
- **Measured.** M2 pick 35.0 thousand Lua instructions (p95 59.0; reference 36.4, gate 54.6). `bench_pool` 1x 35.6 /
  16x 34.5 (0.97 times; gate 1.25). `bench_scale`: memory W30 79.7 -> W31 80.8 MB (W30's 79.7 reproduces exactly on
  main, so its step over W29 was real), B/rule 10k 989 -> 944, 50k 1,199 -> 1,186; pick 25.4 -> 24.8 kinstr.
  `bench_trial --long 20` seeds 1-5: the orc warrior's first exact repetition goes **12.3 -> 14.9 h** (repeated 1.2% ->
  1.0%), and its first repeats are Durotar `muse`, `sit.closecall` and `memory_return` lines, not warrior lines; troll
  mage 9.3 h / 1.6% and human paladin 11.9 h / 1.6% unchanged.
- **Tests:** counts: base intentions 39979, lines loaded 39986, `base_classes` 8566; README totals. `TestRelations`
  draws the friend's heal line 2,000 times (was 120): the mock orc warrior's archive grew and 120 draws of seed 11 no
  longer reached it (no W31 line is among the picks: every warrior heal line needs a potion or a bandage).

### Content wave W30: the priest (issue #138)

The thirtieth content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need: the first priest row, the
**class Priest** (2,974 texts), condition `class`. **1,327 intentions, 2,974 texts per language**, thirteen parallel
writer subagents (authors `ai-w30-<unit>`, Opus at medium effort), trimmed to each pool's need (5 third variants
dropped, and one variant that assumed every priest trained in a temple), through the archive (drafts, `cli dups
--state draft` with no exact or near duplicate, submit, sample, approve, export; round trip empty). Ids
`cls.priest.<event>.w30.<family>.NNN`. The addon goes from 37,378 to **38,705 intentions** and from 89,443 to **92,417
texts per language**. [Review sheet](docs/content/reviews/W30.md).

- **Added: the priest** (`base_classes`, 1,327 intentions): `muse` 1,865 in nine angles (prayer and doubt, healing and
  its cost, the holy and the shadow and the discipline between them, the sick and the dying, sermons and counsel, robes
  and the everyday life of the calling, wit and pride, and each race's faith with a `race` condition: the Holy Light of
  humans and dwarves, Elune of the night elves, about 69 texts each; the loa of the trolls and the shadow and the
  burning Light of the Forsaken, about 104 each) and `battle` 1,109 in four (the first word of the fight, the healer at
  the start of a fight alone or in a group, the foe by creature type, strength, elite and name, nerve and mercy), every
  battle rule with a short variant (ADR 0056). A bare priest line names no deity ("what answers when I pray"): the
  Light needs `race` Human, Dwarf or Scourge, Elune NightElf, the loa Troll; no real-world faith, scripture or liturgy.
  Lines that name or describe a spell carry its Classic trainer level as `levelMin` (Shadow Word: Pain 4, Power Word:
  Shield 6, Mind Blast and Resurrection 10, Psychic Scream 14, Holy Fire and Shackle Undead 20, Mind Control 30, and the
  racial priest spells with their race); no talent is assumed; no `castOnSelf` line (that layer comes in the next
  priest rows); body words a Forsaken lacks carry `not = { race = "Scourge" }`.
- **Left out:** `npcd_flightmaster_open` of **Darnassus** (13) and **Undercity** (13): neither city has a flight master
  inside its zone, so the pools cannot fire (the need model still asks for both).
- **Gap after W30:** soft and strict 0; random gap **187,189** (was 190,163). **65 waves** left. The next row is the
  warrior again (2,974), then the hunter; the priest's last 5,924 texts (with the `castOnSelf` layer) come back in rows
  W04-W06.
- **Measured.** M2 pick 35.5 thousand Lua instructions (p95 60.0; reference 36.4, gate 54.6). `bench_pool` 1x 34.2 /
  16x 36.0 (1.05 times; gate 1.25). `bench_scale`: memory W29 76.8 -> W30 79.7 MB, B/rule 10k 1,172 -> 989, 50k
  1,247 -> 1,199; pick 25.4 -> 25.4 kinstr. `bench_trial --long 20` seeds 1-5: no trial character is a priest, and the
  numbers are unchanged: orc warrior 12.3 h / 1.2%, troll mage 9.3 h / 1.6%, human paladin 11.9 h / 1.6%.
- **Tests:** counts: base intentions 38662, lines loaded 38669, `base_classes` 7249; README totals.

### Content wave W29: the rogue (issue #138)

The twenty-ninth content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need: the first rogue row,
the **class Rogue** (2,974 texts), condition `class`. **1,347 intentions, 2,974 texts per language**, thirteen parallel
writer subagents (authors `ai-w29-<unit>`, Opus at medium effort), trimmed to each pool's need (12 third variants
dropped), through the archive (drafts, `cli dups --state draft` with no exact or near duplicate, submit, sample,
approve, export; round trip empty). Ids `cls.rogue.<event>.w29.<family>.NNN`. The addon goes from 36,031 to **37,378
intentions** and from 86,469 to **89,443 texts per language**. [Review sheet](docs/content/reviews/W29.md).

- **Added: the rogue** (`base_classes`, 1,347 intentions): `muse` 1,861 in nine angles (stealth and stillness,
  poisons and blade care, locks and pockets, the trade's codes and debts, the mind and its masks, the body of the
  trade, wit and pride, and each race's rogue tradition with a `race` condition: about 69 texts each for the orc,
  the troll and the Forsaken, about 52 each for the human, the dwarf, the gnome and the night elf) and `battle` 1,113
  in four (the opener and the angle, footwork and tricks, the foe by creature type, strength, elite and name, nerve
  and the rogue in a group), every battle rule with a short variant (ADR 0056). Lines that name or describe an
  ability carry its Classic trainer level as `levelMin` (poisons 20, lockpicking 16, pick pocket 4, two weapons 10,
  Vanish 22...); no talent and no single weapon is assumed; no bare battle line claims the rogue opened from hiding;
  body words a Forsaken lacks carry `not = { race = "Scourge" }`.
- **Left out:** `npcd_flightmaster_open` of **Darnassus** (13) and **Undercity** (13): neither city has a flight master
  inside its zone, so the pools cannot fire (the need model still asks for both).
- **Gap after W29:** soft and strict 0; random gap **190,163** (was 193,137). **66 waves** left. The next row is the
  priest; the rogue's last 3,341 texts come back in rows W07-W08.
- **Measured.** M2 pick 35.5 thousand Lua instructions (p95 60.0; reference 36.4, gate 54.6). `bench_pool` 1x 34.2 /
  16x 36.0 (1.05 times; gate 1.25). `bench_scale`: memory W28 76.0 -> W29 76.8 MB, B/rule 10k 1,175 -> 1,172, 50k
  1,250 -> 1,247; pick 25.4 -> 25.4 kinstr. `bench_trial --long 20` seeds 1-5: no trial character is a rogue, and the
  numbers are unchanged: orc warrior 12.3 h / 1.2%, troll mage 9.3 h / 1.6%, human paladin 11.9 h / 1.6%.
- **Tests:** counts: base intentions 37335, lines loaded 37342, `base_classes` 5922; README totals.

### Content wave W28: the last small pools of Orgrimmar and Undercity, and the warrior (issue #138)

The twenty-eighth content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need: the last small pools of
the **capital Orgrimmar** (164 texts) and **Undercity** (224 of 237), then the first class row, the **warrior** (2,586
texts), conditions `zone` and `class`. **1,315 intentions, 2,974 texts per language**, fourteen parallel writer
subagents (authors `ai-w28-<unit>`, Opus at medium effort), trimmed to each pool's need (7 third variants dropped),
through the archive (drafts, `cli dups --state draft` with no exact or near duplicate, submit, sample, approve, export;
round trip empty). Ids `org.|und.<event>.w28.<family>.NNN` and `cls.warrior.<event>.w28.<family>.NNN`. The addon goes
from 34,716 to **36,031 intentions** and from 83,495 to **86,469 texts per language**.
[Review sheet](docs/content/reviews/W28.md).

- **Added: Orgrimmar**: the dialogue of guards, innkeepers, merchants, the wind rider master and trainers over 14 nodes
  (164).
- **Added: Undercity**: guard, innkeeper, merchant and trainer dialogue (123), dusk (20), dawn (8), jest, pray and
  toast (20 each), reputation (13). **Left out:** `npcd_flightmaster_open` (13): the bat handler stands in Tirisfal
  Glades, outside the Undercity zone, so the pool cannot fire (as Darnassus' in W27; the need model still asks for
  both).
- **Added: the warrior** (`base_classes`, 1,145 intentions): `muse` 1,859 in nine angles (stances and weapons, rage
  and fatigue, armor and shields, the trainer and drills, scars and mending, honor and fear, the road and the front,
  and each race's warrior tradition with a `race` condition, about 52 texts per race) and `battle` 727 in three
  (the opening, holding the ground, the foe by creature type, strength and elite), every battle rule with a short
  variant (ADR 0056). Lines that name or describe an ability carry its Classic trainer level as `levelMin` (plate 40,
  two weapons 20, Berserker Stance 30...); no talent and no single weapon is assumed; body words a Forsaken lacks
  carry `not = { race = "Scourge" }`.
- **Gap after W28:** soft and strict 0; random gap **193,137** (was 196,111). **67 waves** left. The next row is the
  rogue; the warrior's last 3,888 texts (mostly `battle`) come back in rows W06-W07.
- **Measured.** M2 pick 35.5 thousand Lua instructions (p95 60.0; reference 36.4, gate 54.6). `bench_pool` 1x 34.2 / 16x 36.0 (1.05 times; gate 1.25).
  `bench_scale`: memory W27 75.0 -> W28 76.0 MB, B/rule 10k 1,172 -> 1,175, 50k 1,254 -> 1,250; pick 25.5 -> 25.4
  kinstr. `bench_trial --long 20` seeds 1-5: orc warrior first exact repetition **9.4 h -> 12.3 h**, repeated 1.2%
  (unchanged); troll 9.3 h / 1.6% and human 11.9 h / 1.6% identical.
- **Tests:** counts: base intentions 35988, lines loaded 35995, `base_classes` 4575; README totals. TestRelations draws 4,000 battle and victory picks (was 600) to find the companion lines in the mock warrior's grown battle pool.

### Content wave W27: the small pools of the capitals Thunder Bluff, Stormwind City and Darnassus (issue #138)

The twenty-seventh content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need: the small pools of the
**capital Thunder Bluff** (1,256 texts), **Stormwind City** (911) and **Darnassus** (686 of 699), condition `zone`.
**1,071 intentions, 2,853 texts per language**, fourteen parallel writer subagents (authors `ai-w27-<unit>`, Opus at
medium effort), trimmed to each pool's need (2 third variants dropped), through the archive (drafts, `cli dups --state
draft` with no exact or near duplicate, submit, sample, approve, export; round trip empty). Ids
`thb.|sw.|dar.<event>.w27.<family>.NNN`. The addon goes from 33,645 to **34,716 intentions** and from 80,642 to
**83,495 texts per language**. [Review sheet](docs/content/reviews/W27.md).

- **Added: Thunder Bluff**: its rises (`subzone_enter` 289), rest (175), weather (164) with dawn and dusk (20 each),
  the commands said there (219), NPC meetings (64), returns (52), hearthstone (26), reputation (13), NPC dialogue (214).
- **Added: Stormwind City**: farewell, thanks, jest, pray, toast, greet (244), returns (76), hearthstone (43),
  reputation (21), dawn and dusk (61), and the dialogue of guards, innkeepers, merchants, the gryphon master and
  trainers over 24 nodes (466).
- **Added: Darnassus**: weather (58), dawn and dusk (20 each), the commands (220), NPC meetings (76), returns (52),
  hearthstone (26), reputation (13), NPC dialogue (201). **Left out:** `npcd_flightmaster_open` (13): Darnassus has no
  flight master, the pool cannot fire (the need model still asks for it).
- City rules as in W16-W26; no `indoors = true` anywhere.
- **Gap after W27:** soft and strict 0; random gap **196,111** (was 198,964). **68 waves** left.
- **Measured.** `bench_pool` 1x 35.5 / 16x 35.9 (1.01 times; gate 1.25). `bench_scale` (twice each, identical):
  memory main 72.6 -> W27 75.0 MB, B/rule 10k 1,222 -> 1,172, 50k 1,258 -> 1,254. `bench_trial --long 20` seeds 1-5:
  orc 9.4 h / 1.2% and troll 9.3 h / 1.6% identical; human 11.4 h / 1.5% -> 11.9 h / 1.6% (Stormwind lines reached).
- **Tests:** counts: base intentions 34673, lines loaded 34680; README totals.

### Content wave W26: the small pools of the capitals Ironforge and Undercity (issue #138)

The twenty-sixth content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need. Its pools were the first
row of the table: the small pools of the **capital Ironforge** (1,266 texts over 27 events) and of the **capital
Undercity** (1,734 over 14 events), all with the `zone` condition. **1,197 intentions, 3,000 texts per language**
(6,000 in both), written by fifteen parallel writer subagents (authors `ai-w26-<unit>`, Opus at medium effort), each
on its own events, angle and id families, trimmed to each pool's need (no text over it: 34 third variants dropped),
and passed through the archive (drafts, `cli dups --state draft` with no exact and no near duplicate and no over-used
opening or closing, submit, owner sample, approve, export; the round trip is an empty diff). No literary piece and no
`tier` field; the invented sayings and customs are attributed to a voice. The addon goes from 32,448 to **33,645
intentions** and from 77,642 to **80,642 texts per language**. Ids are `ifo.<event>.w26.<family>.NNN` in
`eastern_ironforge` and `und.<event>.w26.<family>.NNN` in `eastern_undercity`. [Review sheet](docs/content/reviews/W26.md).

- **Added: Undercity** (705 intentions): quest turn-ins (`quest_complete`, 484 texts: the hand-over itself by kind of
  giver, and what comes after it), NPC meetings (`npc_meet`, 293: guard, innkeeper, merchant, trainer, questgiver,
  banker; the bat handler stands outside the city), its quarters (`subzone_enter`, 289: Trade, Magic, Rogues', War and
  Royal Quarter, The Apothecarium), rest (175), the weather of Tirisfal felt below (`weather_change`, 165: rain,
  storm, fog, clear, only as signs and word), dawn (12), `greet` 67, `farewell` 53, `thanks` 40, returns
  (`memory_return`, 52), the hearthstone (26) and the opening words of a guard, the innkeeper and a merchant (26 each).
- **Added: Ironforge** (492 intentions): its districts (`subzone_enter`, 289: The Great Forge, The Commons, The
  Military Ward, The Mystic Ward, Tinker Town, Hall of Explorers, The High Seat, The Forlorn Cavern), rest (176), the
  weather of Dun Morogh as it reaches the mountain (`weather_change`, 166: snow, storm, fog, clear), dawn and dusk (20
  each), the commands said there (`greet` 67, `farewell` 53, `thanks` 40, `jest`, `pray`, `toast` 20 each), NPC
  meetings (70, ten per role), returns (52), the hearthstone (26), reputation (13) and the dialogue of its guards,
  innkeeper, merchants, gryphon master and trainers (`npcd_*`, 214 over twelve nodes).
- **A zone line holds for the whole city and nothing more**, as in W16-W25: no "our people", home ground, the king or
  the queen as the speaker's own without a `race` or `faction` of the city's side (at most 1 line in 8 per writer),
  no claim that the character is new, no district named as "here" without its client `subzone` (only the
  `subzone_enter` lines write one), no fight against the citizens, no mount kind as the character's own without the
  side, and the Forsaken body rule everywhere (in Undercity also no own rot, sleep or hunger without
  `race = "Scourge"`). Both cities are roofed: no line sees the sky; Undercity lines write no `time` or `indoors` and
  `weather` only on its own event; Ironforge lines write no `indoors` (the client flag is uncertain there) and `time`
  or `weather` only as signs from the gate. A rest line never says how the character came in. Client names stay
  English in Italian.
- **The gap after W26** (per language): soft and strict need met (gap **0**); random need 276,109, gap **198,964**
  (was 201,964, exactly 3,000 less). **69 waves** left. The next row of WAVES.md is now the small pools of the capital
  **Thunder Bluff** (1,256), Stormwind City (911) and Darnassus (699).
- **Measured.** `run_tests` M2: pick 35.9 → **35.8** thousand Lua instructions (p95 61.5 → **61.5**) (reference 36.4, fails at 54.6); `bench_pool` (C0j): a pick on pools grown 16 times costs **35.9** against **35.5** on today's (**1.01** times; gate 1.25). `bench_scale`: memory 65.0 → 72.6 MB, pick 25.5 → 25.5 thousand instructions (p95 54.1); bytes per synthetic rule 1,710 → 1,222 at 10,000 rules, 1,267 → 1,258 at 50,000 (run-to-run noise on a shared machine). `bench_trial --long 20`, seeds 1-5, first exact repetition (mean) and repeated share, main → W26: orc **9.4** h and **1.2%**, troll **9.3** h and **1.6%**, human **11.4** h and **1.5%**, identical seed by seed (no route of the trial reaches Ironforge or Undercity).
- **Tests:** counts: base intentions 33602, lines loaded 33609; README totals. No test needed a change of logic.

### Content wave W25: the capital Undercity, its thoughts and quest turn-ins, and the flights of Teldrassil and Tirisfal Glades (issue #138)

The twenty-fifth content wave of [docs/content/WAVES.md](docs/content/WAVES.md), strict and random need. Its pools were
the first row of the table after the journey fix of the need model: the `journey` pools of **Teldrassil** and
**Tirisfal Glades** (640 texts each: 35 strict + 605 random) and the **capital Undercity** (1,720), all with the
`zone` condition. **1,260 intentions, 3,000 texts per language** (6,000 in both), written by fourteen parallel writer
subagents (authors `ai-w25-<unit>`, Opus at medium effort), each on its own angle and its own id families, trimmed to
each pool's need (no text over it: 14 third variants dropped), and passed through the archive (drafts, `cli dups
--state draft` with no exact and no near duplicate and no over-used opening or closing, submit, owner sample, approve,
export; the round trip is an empty diff). No literary piece and no `tier` field; the invented sayings and customs are
attributed to a voice. The addon goes from 31,188 to **32,448 intentions** and from 74,642 to **77,642 texts per
language**. Ids are `und.<event>.w25.<family>.NNN` in `eastern_undercity`, `tel.journey.w25.<family>.NNN` in
`kalimdor_teldrassil` and `tir.journey.w25.<family>.NNN` in `eastern_tirisfal`.

- **Added: Undercity thoughts** (`muse`, 672 intentions, 1,589 texts) in seven angles: how the city is built (rings,
  vaults, crypts, sluices, masonry), the Royal Apothecary Society seen from outside (its rumors told only as whispers),
  the Forsaken as people, history (Terenas, the prince, the plague, the Banshee Queen, the Scarlet Crusade, the pact
  with the Horde) as memory or as voices, the work and trade of the quarters, the character's own errands and small
  moments, and sound, light and stillness (the priests of the Forgotten Shadow quoted, never preached).
- **Added: Undercity quest turn-ins** (`quest_complete`, 55 intentions, 131 texts): the hand-over by dead hands, what
  comes after it, and what the character says aloud. No line names the quest, the giver or the reward, or says where
  the work was done or how the character came down to the city.
- **Added: the flights of Teldrassil** (`journey`, 266 intentions, 640 texts: 320 at take-off, 320 at landing), at the
  hippogryph roost of Rut'theran Village, and **of Tirisfal Glades** (267 intentions, 640 texts: 320 and 320), at the
  bat handler on the ruins of the old capital above Undercity: the places where `World:CheckFlightStart` and
  `CheckFlightEnd` fire for those zones (ADR 0050 amendment). No line claims the character is inside Darnassus or
  Undercity, a take-off line never says where the flight goes, a landing line never says where it came from, and only
  `journeyMin = 300` lines (14) speak of a long flight. The hippogryph and the bat are the rider's mount there without
  a `faction`: only one side flies from each.
- **A zone line holds for the whole place and nothing more**, as in W16-W24: no "our people", home ground or the queen
  as the speaker's own without a `race` or `faction` (`race = "Scourge"` or a guest's own race, `faction = "Horde"`,
  `not = {race = "Scourge"}` for a living guest's view, `race = "NightElf"` on Teldrassil; at most 1 line in 8 per
  writer, 72 lines in all), no claim that the character is new, no quarter named as "here" without its client
  `subzone` (Trade, Magic, Rogues', War and Royal Quarter, The Apothecarium; 50 lines), no fight against the citizens,
  and **the Forsaken body rule** for Undercity and Tirisfal: the hearer may be dead or alive, so no breath, heartbeat,
  sweat, warm blood or own hunger, and no own rot or stitches without `race = "Scourge"`. Undercity lines have no sky,
  hour or weather and no `time`, `weather` or `indoors` (the city is underground; the client flag is uncertain); the
  flights write `time` or `weather` when they name them (41 lines). Place names stay English in Italian ("i Reietti",
  "la Dama Oscura" as the archive writes them).
- **The gap after W25** (per language): soft and strict need met (gap **0**, the strict 70 of the journey fix
  written); random need 276,109, gap **201,964** (was 204,964, exactly 3,000 less). **70 waves** left. The next row
  of WAVES.md is now the capitals **Ironforge** (1,266: its small pools) and **Undercity** (1,734).
- **Measured.** `run_tests` M2: pick 35.9 → **35.9** thousand Lua instructions (p95 61.5 → **61.5**) (reference 36.4, fails at 54.6); `bench_pool` (C0j): a pick on pools grown 16 times costs **35.9** against **35.5** on today's (**1.01** times; gate 1.25). `bench_scale`: memory 62.8 → 65.0 MB, pick 25.5 → 25.5 thousand instructions (p95 54.1); bytes per synthetic rule 1,679 → 1,710 at 10,000 rules, 1,244 → 1,267 at 50,000. `bench_trial --long 20`, seeds 1-5, first exact repetition (mean) and repeated share, main → W25: orc **9.4** h and **1.2%**, troll **9.3** h and **1.6%**, human **11.4** h and **1.5%**, identical seed by seed (no route of the trial reaches Undercity, Teldrassil or Tirisfal Glades).
- **Tests:** counts: base intentions 32405, lines loaded 32412; README totals. No test needed a change of logic.

### Need model: `journey` place lines only where a flight starts or ends (ADR 0050, amendment)

Found by W23 (PR #317): the engine offers `journey` only when a flight starts or ends (`World:CheckFlightStart` and
`CheckFlightEnd`), with the zone of that moment, but `cli need` gave a `journey` place pool to every capital and zone.

- **Fixed**: `need_model.json` has a `journey_places` field. Darnassus (the hippogryph lands at Rut'theran Village, in
  Teldrassil) and Undercity (the bat handler stands above it, in Tirisfal Glades) credit their journeys to that zone;
  Elwynn Forest, Dun Morogh, Durotar, Mulgore, Alterac Mountains and Deadwind Pass have no flight master, and Badlands,
  Swamp of Sorrows and Thousand Needles (Alliance) and Blasted Lands and Western Plaguelands (Horde) none of that faction:
  no `journey` place pool there, the firings stay in the generic and situation pools. Classic-era facts, not yet
  checked in the Forever client.
- **Changed**: the need after W24. Darnassus and Undercity lose their `journey` need (642 random texts each, gap 574
  and 572); Teldrassil and Tirisfal Glades go from 34 to 675 each (70 strict each). Strict need 29,536 → 29,498, random
  276,398 → 276,109, pools 2,011 → 1,998; gap 0 → 70 to the strict need and 204,961 → 204,964 to the random one per
  language. In [WAVES.md](docs/content/WAVES.md) Undercity goes from 4,263 to 3,691 texts and Darnassus from 1,273 to
  699; W01 now begins with the journeys of Teldrassil and Tirisfal Glades (640 each); still 71 waves. "How to run a
  wave" says where `journey` lines can speak.
- **Added**: NEED.md and `need.json` list the lines that can never speak: the `journey` lines of Darnassus (29
  intentions, 68 texts per language), Undercity (31, 70), Elwynn Forest, Dun Morogh, Durotar, Mulgore and Alterac
  Mountains. They are kept (retiring them is the owner's call). `Tests/check_archive.py` checks the rule.

### Project rules: merges no longer wait for CI `Tests` until 1.0

- **Changed**: the CI job `Tests` is no longer a required check on `main` until release 1.0 (owner's decision; ADR 0022, amendment). The full suite still runs locally before every PR and on CI for every PR and push to `main`; a red run on `main` is fixed before the next merge, and `Tests` becomes required again before 1.0. `Docs rule` stays required. This saves about 30 minutes per content wave. CONTRIBUTING, ROADMAP, the PR template and the CI workflow comment say so.

### Content wave W24: the capital Thunder Bluff, its thoughts, its quest turn-ins, its flights and its NPCs (issue #138)

The twenty-fourth content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need only. Its pools were the
first row of the table after W23, all with the `zone` condition: the **capital Thunder Bluff**, 3,000 texts per
language. **1,298 intentions, 3,000 texts per language** (6,000 in both), written by fourteen parallel writer subagents
(authors `ai-w24-<unit>`, Opus at medium effort), each on its own angle of the city and its own id families, trimmed to
each pool's need (no text over it: 12 third variants dropped), and passed through the archive (drafts, `cli dups
--state draft` with no exact and no near duplicate and no over-used opening or closing, submit, owner sample, approve,
export; the round trip is an empty diff). No literary piece and no `tier` field; the invented sayings and customs are
attributed to a voice. The addon goes from 29,890 to **31,188 intentions** and from 71,642 to **74,642 texts per
language**. All ids are `thb.<event>.w24.<family>.NNN` in `kalimdor_thunderbluff`.

- **Added: Thunder Bluff thoughts** (`muse`, 681 intentions, 1,588 texts) in seven angles: how the city stands on its
  mesas (rock, poles, lashings, bridges, lifts), the work of its crafts, the tauren at their days, the spiritual life
  seen from outside, history and the Horde (as memory or as voices), height and distance over Mulgore, and the
  character's own errands and small moments.
- **Added: Thunder Bluff quest turn-ins** (`quest_complete`, 279 intentions, 615 texts): the hand-over, what comes
  after it, and what the character says aloud. No line names the quest, the giver or the reward, or says where the
  work was done or how the character came up to the city.
- **Added: Thunder Bluff flights** (`journey`, 249 intentions, 571 texts: 285 at take-off, 286 at landing). Unlike
  Darnassus and Undercity, the wind rider roost stands on the city's own main rise, so both stages fire with `zone =
  "Thunder Bluff"` (`World:CheckFlightStart` offers `journey` while on the taxi at the roost, `CheckFlightEnd` on
  landing there), as the approved W02/W05 lines already assumed. A take-off line never says where the flight goes, a
  landing line never says where it came from; only `journeyMin = 300` lines speak of a long flight.
- **Added: Thunder Bluff NPC meetings** (`npc_meet`, 89 intentions, 226 texts): the Bluffwatcher on guard 46, the
  innkeeper 34, the merchant 38, the trainer 34, the questgiver 28, the banker 24 and the wind rider master 22. No
  line gives the NPC's gender.
- **A zone line holds for the whole city and nothing more**, as in W16-W23: no "our people", home ground or the Earth
  Mother as the speaker's own without a `race` or `faction` (`race = "Tauren"`, a guest's own race, `faction =
  "Horde"`, or `not = {race = "Tauren"}` for a guest's view; at most 1 line in 8 per writer, 80 lines in all), no
  claim that the character is new, no hour, sun or moon in the sky or falling weather without `time` or `weather` (64
  lines), no rise named as "here" without its client `subzone` (Elder Rise, Spirit Rise, Hunter Rise, The Pools of
  Vision; 37 lines), no kodo or wind rider as the character's own mount outside the flights, no fight against the
  citizens, no `indoors = true`, and nothing a Forsaken's body cannot do. Place names stay English in Italian ("la
  Madre Terra" and "i Reietti" as the archive writes them).
- **The gap after W24** (per language): soft and strict need met (gap **0**); random need 276,398, gap **204,961**
  (was 207,961, exactly 3,000 less). **71 waves** left. The next row of WAVES.md is now **Undercity** (3,000); Thunder
  Bluff keeps 1,256 in a later row.
- **Measured.** `run_tests` M2: pick 35.9 → **35.9** thousand Lua instructions (p95 61.5 → **61.5**) (reference 36.4, fails at 54.6); `bench_pool` (C0j): a pick on pools grown 16 times costs **35.9** against **35.5** on today's (**1.01** times; gate 1.25). `bench_scale`: memory 60.6 → 62.8 MB, pick 25.5 → 25.5 thousand instructions (p95 54.1); bytes per synthetic rule 1,710 → 1,679 at 10,000 rules, 1,246 → 1,244 at 50,000. `bench_trial --long 20`, seeds 1-5, first exact repetition (mean) and repeated share, main → W24: orc **9.4** h and **1.2%**, troll **9.3** h and **1.6%**, human **11.4** h and **1.5%**, identical seed by seed (no route of the trial reaches Thunder Bluff).
- **Tests:** counts: base intentions 31145, lines loaded 31152; README totals. No test needed a change of logic.
- **Owner sample:** [docs/content/reviews/W24.md](docs/content/reviews/W24.md) (`cli sample --state review --share
  0.02`).

### Content wave W23: the capital Darnassus, its thoughts, its quest turn-ins, its NPCs, its terraces, its rest and its weather (issue #138)

The twenty-third content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need only. Its pools were the
first row of the table after W22, all with the `zone` condition: the **capital Darnassus**, 3,000 texts per language.
**1,304 intentions, 3,000 texts per language** (6,000 in both), written by fifteen parallel writer subagents (authors
`ai-w23-<unit>`), each on its own angle of the city and its own id families, trimmed to each pool's need (no text over
it: 10 third variants and one intention dropped), and passed through the archive (drafts, `cli dups --state draft`
with no exact and no near duplicate and no over-used opening or closing, submit, owner sample, approve, export; the
round trip is an empty diff). No literary piece and no `tier` field; the invented sayings and customs are attributed to
a voice. The addon goes from 28,586 to **29,890 intentions** and from 68,642 to **71,642 texts per language**. All ids
are `dar.<event>.w23.<family>.NNN` in `kalimdor_darnassus`.

- **Added: Darnassus thoughts** (`muse`, 695 intentions, 1,590 texts) in seven angles: the tree itself, the water, the
  kaldorei at their days, being a guest among them, history and grief (always as memory or as voices), the living
  things of the city, and the character's own errands and small moments.
- **Added: Darnassus quest turn-ins** (`quest_complete`, 279 intentions, 618 texts): the hand-over, what comes after
  it, and what the character says aloud. No line names the quest, the giver or the reward, or says where the work was
  done.
- **Added: Darnassus NPC meetings** (`npc_meet`, 95 intentions, 218 texts): the Sentinel on guard, the innkeeper, the
  merchant, the trainer, the questgiver and the banker (the city has no flight master).
- **Added: Darnassus terraces** (`subzone_enter`, 114 intentions, 290 texts): the Cenarion Enclave, the Temple of the
  Moon, The Temple Gardens, Craftsmen's Terrace, Tradesmen's Terrace and Warrior's Terrace, each with its client
  subzone name (both spellings where the client has two). No line says from which side the character came; Tyrande
  and Staghelm never see the character, and no `indoors` on the Temple.
- **Added: Darnassus rest and weather** (`rest_enter`, 83 intentions, 176 texts; `weather_change`, 38 intentions, 108
  texts: clear 40, rain 36, fog 16, storm 16, as the need model weighs them, each line about its own weather).
- **Not written: the Darnassus flights.** The row listed `journey` 574 texts, but a Darnassus `journey` line cannot
  fire: Darnassus has no flight master, the hippogryph lands at Rut'theran Village (zone Teldrassil), and the `journey`
  event is resolved at once on landing. The wave wrote the next Darnassus pools in their place (`subzone_enter`,
  `rest_enter`, `weather_change`), so the gap still falls by 3,000; see "Engine finding" in the PR.
- **A zone line holds for the whole city and nothing more**, as in W16-W22: no "our people", home ground or Elune as
  the speaker's own without a `race` or `faction` (`race = "NightElf"`, a guest's own race, `faction`, or `not =
  {race = "NightElf"}` for a non-elf's view; at most 1 line in 8, 90 lines in all, 13 of them a Horde intruder's
  unease), no claim that the character is new, no hour, moon in the sky or falling weather without `time` or
  `weather`, no terrace named as "here" without its `subzone`, no hippogryph or nightsaber as the character's own
  mount, no fight against the citizens, and nothing a Forsaken's body cannot do. `indoors = true` only on 4 rest lines
  plainly inside the inn. Place names stay English in Italian.
- **The gap after W23** (per language): soft and strict need met (gap **0**); random need 276,398, gap **207,961**
  (was 210,961, exactly 3,000 less). **72 waves** left. The next row of WAVES.md is now **Thunder Bluff** (3,000);
  Darnassus keeps 1,273 (its `journey` 574 among them) in a later row.
- **Measured.** `run_tests` M2: pick 35.8 → **35.9** thousand Lua instructions (p95 61.5 → **61.5**) (reference 36.4, fails at 54.6); `bench_pool` (C0j): a pick on pools grown 16 times costs **35.9** against **35.5** on today's (**1.01** times; gate 1.25). `bench_scale`: memory 58.4 → 60.6 MB, pick 25.5 → 25.5 thousand instructions (p95 54.1); bytes per synthetic rule 1,702 → 1,710 at 10,000 rules, 1,235 → 1,246 at 50,000. `bench_trial --long 20`, seeds 1-5, first exact repetition (mean) and repeated share, main → W23: orc **9.4** h and **1.2%**, troll **9.3** h and **1.6%**, human **11.4** h and **1.5%**, identical seed by seed (no route of the trial reaches Darnassus).
- **Tests:** counts: base intentions 29847, lines loaded 29854; README totals. No test needed a change of logic.
- **Owner sample:** [docs/content/reviews/W23.md](docs/content/reviews/W23.md) (`cli sample --state review --share
  0.02`).

## [0.3.4] - 2026-11-25

A small development preview on top of 0.3.3 that completes active romance (ADR 0061) with its last step: the optional **18+ pack** `AzerothUnspoken_Romance18`, a few mature, never graphic samples of the tone *Explicit* in Italian and English. It is a second download, `AzerothUnspoken_Romance18-0.3.4.zip`, on the GitHub release only, never on CurseForge, and it loads only with the two-step 18+ consent on and the tone *Explicit*. Settings > Romance gains a short note on where the pack comes from, with no link. Nothing of the pack has been tried in the game client yet.

### Settings: where the 18+ pack comes from

- **Added**: under the *18+ pack* row of Settings > Romance, a short note in both languages: "An optional 18+ romance pack exists for adults; it is not distributed here. See the project's GitHub page for details." It is plain text with no link; Ko-fi stays the only link in the addon. The same sentence goes in the CurseForge description.

### Active romance, step R4: the optional 18+ pack (ADR 0061)

- **Added**: `AzerothUnspoken_Romance18`, the optional pack of the tone *Explicit*: a few samples, mature and never
  graphic (nine lines: the NPC's replies, among them a kind *not tonight* and a clear *no*, the vow's scenes, two
  thoughts; three flirt answers), in Italian and English. It is **not on CurseForge** and not in the main zip: it is a
  second zip, `AzerothUnspoken_Romance18-<version>.zip`, on the GitHub release only. It loads only with the two-step 18+
  consent on and the tone *Explicit*, at once or when you enter the world; turning the consent off removes its lines and
  answers at once. How to write your own: `AzerothUnspoken_Romance18/README.md`.
- **Changed**: `tools/package_release.py` leaves every folder whose `.toc` has `X-AzerothUnspoken-Romance` out of the
  main zip and zips it alone. The validator refuses tier 3 outside an 18+ pack, and anything but tier-3 romance lines
  inside one (error `romance18`).
- **Not verified in the game client**: see section RD of the [G1 checklist](docs/G1_checklist.en.md).

## [0.3.3] - 2026-11-25

A small development preview on top of 0.3.2: it adds **active romance** with NPCs (ADR 0061), on top of the passive romance of ADR 0037. Flirt answers appear in the NPC dialogue window, and the NPC welcomes them, stays cold or refuses by an affinity table (race, class, soul, temperament, relationship, situation), never at the cost of the relationship. A romance window holds the declaration, the dates and the vow; there is one beloved, jealousy after the vow and a break-up the player chooses. Two tone tiers ship, Courteous (default) and Intimate with a fade to black, with 133 romance lines (387 texts per language). The 18+ consent exists in Settings but stays off, and no 18+ pack is part of this release. The saved relationships move to version 10. Nothing of the romance has been tried in the game client yet.

### Active romance, step R3: the lines (ADR 0061)

- **Added**: the romance lines of tiers 1 (Courteous) and 2 (Intimate), in Italian and English, pack `base_romance`:
  **45 flirt answers** (a look, a compliment, a small gift found on the road, a walk, an invitation, some by the NPC's
  trade, a few intimate ones, the moments); the NPC's **replies** (welcome, cold, a gentle refusal) by temperament and
  trade; the beloved's **jealous openings**; the **scenes** of the romance window for the declaration, each kind of date
  and the vow; private **thoughts** after a flirt. 133 lines, 387 texts per language. Children are never part of a
  romance (`romance.exclude`).
- **Changed**: the romance window colours the NPC's quoted words in the NPC's voice; the NPC's name and sex reach every
  romance line (`{other}`, `{og:}`); a pack turned off offers no flirt answers either.
- **Not verified in the game client**: see section RC of the [G1 checklist](docs/G1_checklist.en.md).

### Active romance, step R2: the interface (ADR 0061)

- **Added**: flirt answers in the NPC dialogue window, after the usual ones (numbered 4 and 5, with new keys *NPC answer 4*
  and *5*): a heart, the new voice colour `voice-romance` (coral in Nebula, brick red in Aurora) on the border and the
  words, and a tooltip that says the NPC may welcome it, stay cold or refuse. The **romance window**
  (`AzerothUnspokenRomance`): the declaration, a date (its options with their tone) and the vow, opened only by a moment's
  answer or `/au romance` with the NPC targeted; Esc, the close box, a fight or a loading screen mean *Not now*, at no
  cost; an Intimate scene fades to black (at once with Animations off). **Settings > Romance** after Privacy: Active
  romance, the tone, the two-step 18+ consent and the state of the optional 18+ pack. The Relationships detail shows the
  stage and, for the beloved, **End the romance** (a Dialog first). **`/au romance`** (in the Character group of
  `/au help`): the stage with the target and its moment, `on|off`, `tone`, `adult on|off`, `end` (twice), `why`.
- **Changed**: 33 theme tokens (six voices); the mockups of romance are built pages now, with README assets.
- **Not verified in the game client**: see section RB of the [G1 checklist](docs/G1_checklist.en.md). The romance lines
  (flirts, replies, scenes) come with step R3: until then no flirt answer appears and the window uses a few plain lines
  of its own.

### Active romance, step R1: the engine (ADR 0061)

- **Added**: `Systems/Romance.lua` and `Data/Romance.lua`, the engine of active romance with NPCs. The gates (the
  attraction axis, the new setting *Active romance*, the soul, the fixed rule of a humanoid of the opposite sex, an
  exclusion list, Acquaintance or above, no grudge, a calm moment); flirt answers registered as `flirts` with
  `RegisterDialogues` (the one validated exception to neutral answers); the affinity score (race, class, soul,
  temperament, relationship, situation, mood, momentum, a random part) and its outcomes: welcome, cold, or a refusal that
  costs one point of attraction and some quiet, never the relationship; the stages up to the vow, the moments of the
  coming popup (declaration, dates, vow), one beloved, jealousy after the vow, the player's break-up; the tone tiers and
  the two-step 18+ consent (`romance_adult`, kept in the account, off). New conditions `romanceStage`, `romanceTier`,
  `romanceOutcome`, `romanceMoment`, `romancePhase`, `romanceDate`, `romanceKind`, `romanceJealous`, `romanceNight`,
  `romanceBeloved`, `romanceOther`; the validator asks every romance line for `romanceTier` and never the character's
  voice. A dialogue opened from the target now reads the NPC's sex and creature type there.
- **Changed**: the saved relationships are **version 10** (`romance` per NPC, `beloved`): a vow already made becomes the
  stage *vowed*, the NPC with the highest attraction the beloved. An older addon reads them without changing them.
- **Nothing shows in game yet**: no flirt and no moment is offered until the interface of step R2 can draw them, and the
  vow of ADR 0037 keeps happening by itself (its NPC now becomes the beloved). Not verified in the game client: see
  section RA of the [G1 checklist](docs/G1_checklist.en.md).

### Active romance, step R0: the design (ADR 0061)

- **Added (docs only)**: [ADR 0061](docs/adr/0061-active-romance-flirt-answers-an-affinity-table-one-beloved-and-three-tone-tiers.md)
  and the spec [docs/specs/romance.md](docs/specs/romance.md) (Italian: `romance.it.md`) for a romance the player does
  with NPCs, extending the passive romance of ADR 0037: flirt answers in the ambient dialogue (the one validated
  exception to neutral answers), an affinity table in data (race, class, soul, temperament, relationship, situation)
  that makes the NPC welcome, stay cold or refuse without harm, stages up to the existing vow, one beloved, jealousy
  after the vow and a break-up the player chooses, a romance popup for the declaration, the dates and the vow, and three
  tone tiers: Courteous (default), Intimate with a fade to black, and Explicit only behind a two-step 18+ consent, off by
  default, in a separate pack that never ships in the CurseForge zip. Seven proposed mockups in
  `docs/design/mockups/romance-*` (marked PROPOSED) and an "Active romance" section in the ROADMAP. Nothing changes in
  the addon yet; the engine, interface, content and pack come in steps R1-R4.

## [0.3.2] - 2026-11-25

A small development preview on top of 0.3.1: it adds the **Bard** (ADR 0060), the songs, verses and tales the character remembers shown in the narrator box with a colour, label and note icon of their own, and shared in `/say` or `/emote` one verse at a time, only on the player's click; it leaves **Ko-fi** as the only link inside the addon; and it brings two content waves, **W21** (Orgrimmar) and **W22** (Stormwind City), which take the addon from 62,255 to **68,255 texts per language** (28,453 intentions). Nothing of the Bard or of the one-link Info section has been tried in the game client yet.

### The Bard (ADR 0060)

- **Added**: the **Bard** (*Bardo* in Italian). The songs, rhymes, hymns, laments, verses and tales the character
  remembers (a literary piece of genre verse, song or tale, not in an NPC's voice) appear in the narrator box with the
  Bard's look: the label "Bard", a note icon, and a colour of its own, the new token `voice-bard` (Nebula `#FF8FB8`,
  Aurora `#9C1F5E`). The reveal one verse at a time, the scroll past twelve lines, the history and *Animations: off* work
  as before. Inscriptions and formulas stay in the inner voice, an NPC's song in the NPC voice.
- **Added**: **Share** on the Bard's box and on the songbook's open piece. Only on the player's click (or `/au bard
  sing`), never by itself in any chat mode: the attribution becomes an emote on `/emote` (*sings an old song:*), then one
  verse per message on `/say` or `/emote`, at least 4 seconds apart, through the Chat Gateway's byte limit, flood limits
  and lockdown. On `/say` in the open world each verse needs a click (*Next verse 2/4*); **Stop** ends a share; a fight,
  Total RP 3's out-of-character status or two minutes without a click stop it too. This relaxes owner decision D16 for an
  explicit share only: the Gateway still never proposes or sends a literary line.
- **Added**: a `share` icon on the Share button, from Google's Material Symbols (Outlined, weight 400, Apache-2.0,
  `docs/third-party.md`): its path is filled into a cell of `Media/icons.tga` by `tools/make_media.py` (49 icons).
- **Added**: settings in General: **Bard** (on), **Share button** (on), **Share on** (/say or /emote), saved as
  `bard = { enabled, share, channel }`; the commands `/au bard [on|off | share on|off | channel say|emote | sing | next
  | stop]`; a help group **Bard** (`/au help bard`) with `/au literary` and `/au songbook`.
- **Docs**: ADR 0060; the wiki (Literary Forms, The Narrator, Settings, Commands, Chat Gateway), the README in English
  and Italian, the UI spec's voice tokens, mockups of the Bard's box in both themes and both languages
  (`docs/design/mockups/png/narrator-bard*.png`, `docs/specs/mockups/au-bard-*.webp`).
- **Tests**: `Tests/TestBard.lua` (which pieces, the look, the tokens, the share: never automatic, the pacing, the
  limits, the refusals; settings, commands, the songbook row, the locale keys); the voice contrast tests include the Bard.
- **Not tried in the game client**: the Bard's colour and icon on real scenes, the share's messages (that `/emote` and
  `/say` in an instance go from the timer, the server's own throttle, how other players and Total RP 3 see them), the
  new Settings rows and the songbook's Share row.

### Ko-fi is the only link in the addon

- **Changed**: by the owner's rule of 2026-11-24, the addon carries one link only, **Ko-fi**. Settings > Info and
  `/au about chat` no longer show the GitHub repository, its issues page or the NEBULA community's site; the NEBULA
  thanks and logo stay. The NEBULA site link is also gone from the READMEs, the wiki's About page and the CurseForge
  credits. The GitHub links stay in the documentation. Mockups of the Info section redrawn. Not verified in the game
  client: the Info section with one box.

### Content wave W21: the capital Orgrimmar, its flights, its NPCs, its districts, its rest, its weather, its commands and its dialogues (issue #138)

The twenty-first content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need only. Its pools were the
first row of the table after W20, all with the `zone` condition: the **small pools of the capital Orgrimmar** (its
`muse` and `quest_complete` pools were already full after W17-W18), 3,000 texts per language in 27 events. **1,227
intentions, 3,000 texts per language** (6,000 in both), written by fifteen parallel writer subagents (authors
`ai-w21-<unit>`), each on its own angle of the city and its own id families, trimmed to each pool's need (no text over
it: 19 third variants dropped), and passed through the archive (drafts, `cli dups --state draft` with no exact and no
near duplicate and no over-used opening or closing, submit, owner sample, approve, export; the round trip is an empty
diff). No literary piece and no `tier` field; the invented sayings and customs are attributed to a voice. The addon
goes from 26,012 to **27,239 intentions** and from 62,255 to **65,255 texts per language**. All ids are
`org.<event>.w21.<family>.NNN` in `kalimdor_orgrimmar`.

- **Added: Orgrimmar flights** (`journey`, 322 intentions, 677 texts) in four angles: the climb from the tower in the
  Valley of Strength with the city seen from above, leaving the canyon behind (`journey = "start"`, in flight); the
  approach and the spiral down, and the first steps on the ground (`journey = "arrival"`). No line names where the
  flight goes or comes from.
- **Added: Orgrimmar NPC meetings** (`npc_meet`, 186 intentions, 474 texts): the guard, the innkeeper, the merchant,
  the trainer, the questgiver, the flight master and the banker. A trainer's subject and a questgiver's task are never
  named.
- **Added: Orgrimmar districts** (`subzone_enter`, 185 intentions, 446 texts): the Valley of Strength, the Drag, the
  Valley of Spirits, the Valley of Wisdom, the Valley of Honor, the Cleft of Shadow, Grommash Hold and the Hall of
  Legends, each with its client subzone name. No line says from which side the character came; no line claims Thrall
  watches the character or that the character holds a rank.
- **Added: Orgrimmar rest and weather** (`rest_enter`, 107 intentions, 283 texts; `weather_change`, 106 intentions,
  268 texts: clear, rain, sand and storm, 67 each, each line about its own weather and what the city does about it).
- **Added: what is said aloud in Orgrimmar** (`greet` 107, `farewell` 86, `thanks` 64, `jest` 31, `pray` 31, `toast`
  30 texts; 137 intentions), and **coming back, leaving and the light** (`memory_return` 76, `travel` 43,
  `reputation_change` 21, `dawn` 31, `dusk` 30 texts; 76 intentions).
- **Added: the NPCs' own words** (`npcd_*`, 108 intentions, 302 texts): the grunts' greetings, goodbyes and directions,
  the wind rider master, the trainers, the innkeepers and the merchants, with their small news of the city.
- **A zone line holds for the whole city and nothing more**, as in W16-W20: no "our people" or home ground without a
  Horde `race` or `faction` (at most 1 line in 8; a few lines give the view of an Alliance visitor under `faction =
  "Alliance"`), no claim that the character is new, no hour or falling weather without `time` or `weather`, no district
  named as "here" without its `subzone`, no wind rider as the character's own mount without `faction`, no fight
  against the citizens, and nothing a Forsaken's body cannot do. `indoors = true` only on a few lines plainly inside
  the inn. District names stay English in Italian.
- **The gap after W21** (per language): soft and strict need met (gap **0**); random need 276,398, gap **213,961**
  (was 216,961, exactly 3,000 less). **74 waves** left. The next row of WAVES.md is now **Stormwind City** (3,000).
- **Measured.** `run_tests` M2: pick 35.9 → **35.8** thousand Lua instructions (p95 61.5 → **61.5**; reference 36.4, fails at 54.6); `bench_pool` (C0j): a pick on pools grown 16 times costs **35.9** against **35.5** on today's (**1.01** times; gate 1.25; in `run_tests` 33.6 against 35.4). `bench_scale`: memory 49.1 → 53.2 MB, pick 25.5 → 25.5 thousand instructions (p95 54.1); bytes per synthetic rule 1,826 → 1,894 at 10,000 rules, 1,269 → 1,265 at 50,000. `bench_trial --long 20`, seeds 1-5, first exact repetition (mean) and repeated share, main → W21: orc (Durotar, Orgrimmar) 10.9 → **9.4** h and 1.3% → **1.2%**, troll 12.0 → **9.3** h and 1.3% → **1.6%**, human (Elwynn, Stormwind) **10.5** h and **1.4%**, identical seed by seed. On every orc and troll seed traced the first repeats are Durotar `muse` lines; no W21 line repeats and every Orgrimmar line spoken is distinct: the new lines shift the random stream onto Durotar's smaller pool (a birthday effect), not a change of the engine.
- **Tests:** counts: base intentions 27196, lines loaded 27203; README totals. One measurement moved: the scale projection's memory per rule (`run_tests` 9a) measured 2,000 to 6,000 synthetic rules over the archive, and with 27,239 rules that span now crosses the Lua table doubling at 32,768 entries (2,524 B against the 2,500 B check; the memory jumps 5 MB between 5,000 and 6,000 synthetic rules), as its comment foresaw. The span is now 2,000 to 10,000 rules, which spreads a doubling over 8,000 (1,756 B). No other test needed a change of logic.
- **Owner sample:** [docs/content/reviews/W21.md](docs/content/reviews/W21.md) (`cli sample --state review --share
  0.02`: 25 intentions).

### Content wave W22: the capital Stormwind City, its flights, its quest turn-ins, its NPCs, its districts, its rest, its weather and its greetings (issue #138)

The twenty-second content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need only. Its pools were the
first row of the table after W21, all with the `zone` condition: the **small pools of the capital Stormwind City** (its
`muse` pool was already full after W19), 3,000 texts per language in 7 events. **1,214 intentions, 3,000 texts per
language** (6,000 in both), written by fifteen parallel writer subagents (authors `ai-w22-<unit>`), each on its own
angle of the city and its own id families, trimmed to each pool's need (no text over it: 19 third variants dropped),
and passed through the archive (drafts, `cli dups --state draft` with no exact and no near duplicate and no over-used
opening or closing, submit, owner sample, approve, export; the round trip is an empty diff). No literary piece and no
`tier` field; the invented sayings and customs are attributed to a voice. The addon goes from 27,239 to **28,453
intentions** and from 65,255 to **68,255 texts per language**. All ids are `sw.<event>.w22.<family>.NNN` in
`eastern_stormwind`.

- **Added: Stormwind City flights** (`journey`, 415 intentions, 923 texts) in six angles: the climb off the gryphon
  roost, the whole city seen from the air, leaving it behind over Elwynn (`journey = "start"`, in flight); the approach
  over the forest, the descent to the roost, and the first steps on the ground (`journey = "arrival"`). No line names
  where the flight goes or comes from.
- **Added: Stormwind City quest turn-ins** (`quest_complete`, 216 intentions, 513 texts): the hand-over itself (the
  giver's manner, the pay, the seal and the ledger) and what comes after it in the streets. No line names the quest, the
  giver or the reward, or says where the work was done.
- **Added: Stormwind City NPC meetings** (`npc_meet`, 171 intentions, 472 texts): the guard, the innkeeper, the
  merchant, the trainer, the questgiver, the gryphon master and the banker.
- **Added: Stormwind City districts** (`subzone_enter`, 165 intentions, 437 texts): the Trade District, Cathedral
  Square, Old Town, the Dwarven District, the Mage Quarter, The Park, The Canals, Stormwind Keep and the Valley of
  Heroes, each with its client subzone name. No line says from which side the character came; no line claims the
  king, the regent or Lady Prestor sees the character, and no `indoors` on the Keep.
- **Added: Stormwind City rest, weather and greetings** (`rest_enter`, 120 intentions, 283 texts; `weather_change`, 91
  intentions, 267 texts: clear, rain, fog 67 each and storm 66, each line about its own weather; `greet`, 36
  intentions, 105 texts).
- **A zone line holds for the whole city and nothing more**, as in W16-W21: no "our people" or home ground without an
  Alliance `race` or `faction` (at most 1 line in 8; a few lines give the view of a Horde intruder under `faction =
  "Horde"`), no claim that the character is new, no hour or falling weather without `time` or `weather`, no district
  named as "here" without its `subzone`, no gryphon as the character's own mount without `faction`, no fight against
  the citizens, no harbor (Classic has none), and nothing a Forsaken's body cannot do. `indoors = true` only on a few
  lines plainly inside an inn. District names stay English in Italian.
- **The gap after W22** (per language): soft and strict need met (gap **0**); random need 276,398, gap **210,961**
  (was 213,961, exactly 3,000 less). **73 waves** left. The next row of WAVES.md is now **Darnassus** (3,000).
- **Measured.** `run_tests` M2: pick 35.8 → **35.8** thousand Lua instructions (p95 61.5 → **61.5**) (reference 36.4, fails at 54.6); `bench_pool` (C0j): a pick on pools grown 16 times costs **35.9** against **35.5** on today's (**1.01** times; gate 1.25). `bench_scale`: memory 53.2 → 57.4 MB, pick 25.5 → 25.5 thousand instructions (p95 54.1); bytes per synthetic rule 1,894 → 1,702 at 10,000 rules, 1,265 → 1,232 at 50,000. `bench_trial --long 20`, seeds 1-5, first exact repetition (mean) and repeated share, main → W22: human (Elwynn, Stormwind) 10.5 → **11.4** h and 1.4% → **1.5%**; orc **9.4** h and **1.2%**, troll **9.3** h and **1.6%**, identical seed by seed (their routes never reach Stormwind). On the human seeds traced (1, 3) the first repeats are Elwynn `muse` lines (`elw.muse.w17.realm.010` on both); no W22 line repeats and every Stormwind line spoken in 20 hours is distinct (41-48 per run).
- **Tests:** counts: base intentions 28410, lines loaded 28417; README totals. No test needed a change of logic.
- **Owner sample:** [docs/content/reviews/W22.md](docs/content/reviews/W22.md) (`cli sample --state review --share
  0.02`).

## [0.3.1] - 2026-11-24

A small development preview on top of 0.3.0: it adds the **radial emote wheel** (ADR 0059), a round wheel of the game's emotes that opens while a key is held and plays the one the mouse points at when the key is released, with presets, its own Settings section and commands, and the regression tests of the two layout fixes of 0.3.0. The key ships unbound. The lines are the same as in 0.3.0. Nothing of the wheel has been tried in the game client yet.

### The emote wheel (ADR 0059)

- **Added**: a **radial emote wheel**. Hold its key and a round, semi-transparent wheel of the game's emotes opens at the
  cursor; the slice in the direction of the mouse lights up (with a tick) and is named under the wheel; releasing the key
  plays it (with a confirm sound), releasing in the centre cancels. 8 slices by default (Wave, Dance, Bow, Cheer, Laugh,
  Train, Moo, Salute), 4 to 12, any emote the game lists in any slice. It opens with a 0.15 s scale-in and fades out in
  0.1 s (at once with *Animations* off), follows the Nebula and Aurora themes, the neon setting and the window scale.
- **Added**: the key binding *Emote wheel (hold, release to choose)* (`AZEROTHUNSPOKEN_WHEEL`, run on press and release).
  It ships **unbound**: bind any key in the game's Key Bindings, or give it the middle mouse button with two clicks in the
  settings or `/au wheel bind` (never in combat; `/au wheel unbind` gives the button back). The addon never takes a key by
  itself.
- **Added**: Settings > **Emote wheel** (after Appearance): the key, slices, emote names, cancel zone, hold delay (0 by
  default: it opens on press), sounds, and the emote of each slice: stepped through the game's list, or typed by name or
  command (`dance`, `/lol`) and Enter. Saved in the account (`ui.wheel`).
- **Added**: **presets** of the wheel: whole wheels with their own emote in every slice (up to 10; the default one always
  exists). Settings: *Preset* (a click shows the next), *New preset* (a name and Enter: a copy of the one shown),
  *Delete this preset* (two clicks); `/au wheel presets`, `save`, `use`, `next`, `delete`; the key *Emote wheel: next
  preset* (`AZEROTHUNSPOKEN_WHEEL_NEXT`), which also works while the wheel is held. The wheel names the preset shown above
  itself when there is more than one. Saved as `ui.wheel.sets` and `ui.wheel.active`.
- **Added**: `/au wheel` (its key and slices; `set <slice> <emote>`, `reset`, `bind`, `unbind`) and `/au emotes` (every emote
  the game lists, with its command), in a new group of `/au help`, *Emotes*.
- **Added**: the emote list is read from the client's own strings (`EMOTE<n>_TOKEN` and its commands), with a built-in list
  as the fallback; an emote is played with `C_ChatInfo.PerformEmote`, else `DoEmote`. The wheel closes without playing
  anything on Esc, combat, a loading screen, a cinematic, a hidden interface, after 15 seconds, or when the client says
  the key is no longer held (a lost release).
- **Added**: four icons in the icon sheet (hand, note, smile, train) and two textures (`disc_256`, `ring_256`); emote names
  in English and Italian; `Motion.PopIn` and `Motion.Stop` in `UI/Motion.lua`.
- **Docs**: ADR 0059, the wiki page *Emote Wheel*, the Settings, Commands, Interface Tour and Home pages, both READMEs, the
  UI spec, the in-game checklist (section EW), mockups of the wheel in both themes (`docs/design/mockups`, `assets/`,
  `docs/specs/mockups`). Tests: `Tests/TestEmoteWheel.lua` (geometry, settings, emote list, binding, the wheel, watchdog,
  closings, motion, sounds, themes, Settings, commands) and the binding check in `run_tests.py`.
- **Not verified in the game client**: how 1.60.1 passes the key state to the binding and whether the release reaches it
  over a frame; which emote strings the client defines and whether `PerformEmote` and `DoEmote` play them; the sound kits;
  the cursor scale at interface scales other than 1; whether `IsKeyDown` and `IsMouseButtonDown` answer while the key is
  held; the look of the wheel and the timing of its animations.

- **Added**: two layout tests in `Tests/TestLayout.lua` for the fixes of #296 and #297 shipped in 0.3.0: the Journal's date column holds the
  16-character mono stamp (and the text column keeps its room in every tab), and the traits title of a person's detail is one line, with the
  trait buttons below it, in English and Italian. `W.Adopt` still finds nothing in either window. Not verified in the game client: the real
  font widths.

## [0.3.0] - 2026-11-24

The third development preview, and the first in the new look. The UI-ECO migration (UI-0 to UI-8, issue #284, ADR 0058) moves every window to the look of the NEBULA ecosystem shared with Finland Dragon Credit Points: two themes (Nebula, dark, the default, and Aurora, light), new textures, icons and fonts (Outfit, JetBrains Mono, Orbitron, under the OFL), a new window shell with the addon's own logo, gentle motion, and an Info section in the Settings with the credits (Finland, made for the NEBULA community, with its logo). Every mockup is redrawn from the code. Two layout bugs the new mockups showed are fixed. The lines are the same as in 0.2.1. Nothing of the new look has been tried in the game client yet.

### Two layout fixes found by the new mockups (issues #296, #297)

- **Fixed:** the date column of the Journal was 104 units wide, narrower than its 16-character stamp in JetBrains Mono,
  so the time was cut in every row (#296). It is now 132 units wide (`WHEN_W` in `UI/JournalFrame.lua`).
- **Fixed:** in a person's detail in the Relationships window, the title over the traits wrapped to two lines and its
  second line lay under the first trait button (#297). The title is now short ("How you see them" / "Come lo vedi"),
  and its explanation (the traits shape the lines; "unknown" leaves it to the addon) moved into the tooltip of the trait
  buttons, in both languages.
- The journal and relationships mockups (`docs/design/mockups/`) and their images in `assets/` are redrawn.
- **Not verified in the client:** the real width of the fonts in the game may differ slightly from the mockups.

### UI-ECO step UI-8: mockups, assets and the final status of the style (issue #284)

- **Added**: `tools/mockup_lib.py`, the building blocks of every mockup (adapted from the sister addon's): the 31 tokens of `UI/Theme.lua` in Nebula and
  Aurora, the fonts the addon ships, the widgets of `UI/Widgets.lua` as HTML and CSS (title bar, the six button kinds, badges, chips, tabs, segmented
  controls, switches, sliders, thin bars, edit boxes, sections, cards, tables, dialogs, toasts, the addon's tooltip) and `L(lang, key)`, which reads the
  locale files with the addon's own registration call: a mockup cannot show a text the addon does not have.
- **Added**: `tools/make_mockups.py` and `docs/specs/mockups/`: the design system and every window (narrator, journal, relationships, character soul,
  first-run guide, Settings > Info, NPC dialogue) in Nebula and Aurora, English and Italian, with an index that puts them side by side with the sister
  addon's pictures.
- **Changed**: `docs/design/mockups/tools/components.py` rewritten on the library: every window is drawn as the code lays it out now (the 52-unit title
  bar, the Orbitron title in capitals, the sections, the voice colours, the Settings page in seven sections with the Info section and the NEBULA logo, dark
  art on Nebula and light on Aurora). The old drawing referred to removed locale keys and could no longer run. The pages, their index, the PNGs of
  `assets/` (101, three more than before: the Appearance and Info sections and the whole page in Aurora; 14 for CurseForge; the Credits section of the CurseForge text is kept), the README GIF,
  `narrator-demo.gif` and the wiki's Interface Tour (which now shows the Info section and the Aurora theme) are regenerated. `mockups.css` is written by
  the library; the UI review's proposals keep their old look in `review.css` as history.
- **Added**: `Tests/check_mockups.py` (the mockup tokens equal `Theme.lua`'s, all 31 names in both themes; the stylesheet is current; every scene builds and
  has its images) and `Tests/check_theme_colors.py` (no colour written in `UI/` outside `Theme.lua`; a justified exception carries `-- colour-ok: <reason>`;
  five lines are annotated: the chat frame's own colours of `/s`, `/e` and the history print, the white hover layer of a button, and the two reference
  worlds of the narrator's contrast). Both run in `Tests/run_tests.py`.
- **Changed**: `docs/specs/ui-style.md` and `.it.md` are final: every step of UI-ECO is merged.
- **Not verified in the game client**: the mockups are drawn from the code and the spec, not screenshots: the real fonts, 9-slice shapes, glows and
  translucency may differ.

### UI-ECO step UI-7: credits and the NEBULA logo (issue #284)

- **Added**: the **Info** section, last on the Settings page: who made the addon (Finland), thanks to the NEBULA community, the mixed licence (code
  GPL-3.0-or-later, phrases and narrative data all rights reserved, example pack MIT, documentation CC BY 4.0), the fan-made notice (not affiliated with or
  endorsed by Blizzard Entertainment) and four read-only boxes with the links: the GitHub repository, its issues, the NEBULA site and Ko-fi (click, then Ctrl+C;
  the game cannot open a web page). Ko-fi is only there and in the documents, never a prompt.
- **Added**: the **NEBULA community logo** on that page, a dark variant for Nebula and a light one for Aurora, full colour and never tinted, swapped with the theme
  without `/reload`; the word NEBULA stands in if the client cannot load the file. Sources `assets/nebula/nebula-logo-dark.png` and `-light.png`;
  `tools/make_media.py` makes `Media/nebula_dark_256.tga` and `Media/nebula_light_256.tga`, listed in `UI/Assets.lua`. The logo is used with its owner's
  permission and is not covered by the code licence (`docs/third-party.md`).
- **Added**: `/au about` opens the settings and scrolls to Info; `/au about chat` prints the credits and the links to the chat. Both are in `/au help` (group `start`)
  and in the commands of the README and the wiki. `SettingsFrame.LINKS`, `LogoKey`, `ApplyLogo`, `OpenInfo` and `PrintCredits` are the API.
- **Added** (texts): `opt_section_info`, `info_made_by`, `info_nebula`, `info_licence`, `info_fanmade`, `info_copy_hint`, `info_chat_title`, `opt_link_repo`,
  `opt_link_issues`, `opt_link_site`, `opt_link_kofi`, `help_about` (English and Italian).
- **Docs**: Credits sections in `README.md`, `README.it.md` and the CurseForge text with the logo as `<picture>` (dark art for a dark page, light art for a light one);
  wiki pages `About` and `About-it` (the wiki's sync script now also publishes the images of `<img>` and `<picture>` tags); `docs/third-party.md`; the README's
  sentence about Ko-fi says where it appears; the public name in the credits is Finland (the toc `Author` line stays as it was); ROADMAP rows UI-1 to UI-5 link their pull requests.
- **Tests**: `Tests/TestWindows.lua` (the Info section in both languages: the texts, the four boxes read-only and selected on focus, the logo of each theme and the
  fallback word, `W.Adopt` finds nothing, Ko-fi only in its link, `/au about` and `/au about chat`), `Tests/TestLayout.lua` (the texts of Info one under the other, the boxes
  inside the section) and `Tests/TestNarrator.lua` (seven sections).
- **Not tried in the game client**: the logo and the loading of its TGA, the copy boxes and Ctrl+C, the scroll to Info, the swap of the logo with the theme, the
  height of the Info texts with the real fonts.

### UI-ECO step UI-6: the first-run guide, the character soul window and the Settings page (issue #284)

- **Changed**: the **first-run guide** shows its step as a row of numbered segments under the title bar (the chosen step is the raised, bright one, the chip in the
  title bar says "step n of N" in words, a click on a number goes to that page; the page the guide skips has no segment); the language is a list with a dot on the
  chosen row; the other answers and the consents stay single-choice cards. The guide is 20 units taller (520 by 500). Every word and every consent dialog is as before.
- **Changed**: the **character soul window** is two cards, *Archetype and traits* and *Topics to avoid*. A trait is a slider with its - and + and its value in the
  mono font in the accent colour; a small badge says in words where a value comes from (chosen, Total RP 3, game, neutral); a thin bar counts how many traits you
  chose. **Neutral profile** no longer turns into "Click again": it asks in a dialog (the red button carries the action's name, Cancel, **Esc** cancels the
  question and leaves the window open) and a short message at the top of the window says it is done.
- **Changed**: the **Settings page** is a card for each of General, Appearance, Chat, Narrator, Modules and Privacy. An on/off setting is a **switch** with *on* or *off*
  written next to it; a choice among a few short words (theme, fonts, style depth, literary forms, how long a proposal waits) is a row of **segments**; a number is a
  **slider** with - and + and its value in the mono font (the mouse wheel scrolls the page, it does not move these sliders); the choices that are too many or too
  long for a segment (language, chat mode, channel, pause, reading speed, combat, the character's name) and the two consents keep their button with the value in words.
  The width of the content is 640 units (it was 600). Every setting, command and validation is as before.
- **Added**: `W.Section` (a quiet card with a title and a rule), `W.Segmented:SetItemText`, `:SetItemShown` and `:Layout`, and a text on every `W.ChoiceList` row.
- **Removed**: `W.Confirm` (no window asks with a second click any more), `W.TEXT_FONT`, `W.TITLE_FONT`, and the locale keys `soul_reset_confirm`,
  `soul_reset_confirm_tip` and `wiz_language_card`. `W.Adopt` stays in the window shell as a safety net: after this step it finds nothing in any window or in the Settings page.
- **Added** (texts): `soul_reset_dlg`, `soul_reset_dlg_text`, `soul_toast_reset`, `soul_section_traits`, `soul_progress` (English and Italian).
- **Tests**: `Tests/TestWindows.lua` proves `W.Adopt` finds nothing in the guide (every page, both languages, with and without Total RP 3), in the soul window (with its
  question open) and in the Settings page; `Tests/TestLayout.lua` has the contrast pairs of the cards and controls in both themes and the fit of the Settings controls in
  English and Italian; `Tests/TestWidgets.lua`, `TestWizardConsent.lua`, `TestSoul.lua`, `TestNarrator.lua` and `TestLiterary.lua` follow the new controls.
- **Not tried in the game client**: the look, the fonts, the numbered step indicator and the language list, the sliders and switches inside the client's Settings canvas
  and its own scroll bar, the soul window's height on a small screen, the dialog and its Esc, the toast.

### UI-ECO step UI-5: the Journal and the Relationships window (issue #284)

The contents of the two windows take the NEBULA look (step UI-5 of [ADR 0058](docs/adr/0058-nebula-ecosystem-look-and-credits.md)): the first real use of
the Tabs, Segmented, DataTable, Dialog and Toast widgets of UI-3. Spec: [docs/specs/ui-style.md](docs/specs/ui-style.md).

- **Changed**: the **journal** has one row of tabs with a 2-unit bar that slides under the chosen one (at once with Animations off), and its rows are a
  **sortable table** (the text, the date in the monospaced font, the row's buttons) that scrolls: **no more pages**. Each tab keeps the order you chose
  while the window is open; the stories and an open song are read in their own order. The window is 760 by 540 units.
- **Changed**: the **Relationships window** has the same tabs (the People tab carries the number of suggestions), a three-part selector for All, NPCs and
  Players, and sortable tables for the list (dates and counts in mono, newest first at the start) and for the people met, with no pages. It is 680 units
  tall in every view (it was 660), because the tabs are taller.
- **Changed**: what cannot be undone (deleting a memory, forgetting a place or a song, clearing a flag, Forget everything, Forget observations, Remove
  person) **asks in a dialog** over the window instead of turning the button into OK: the question, "This cannot be undone.", the action's own word as the red
  button and Cancel. Esc, Cancel or closing the window cancels it and changes nothing; Esc closes only the dialog. A **toast** says the result (memory deleted,
  place forgotten, person removed, observations forgotten, relationships forgotten, the person added, the export ready to copy).
- **Changed**: every text of the two windows is a theme font with a colour token (no game font objects), so `W.Adopt` finds nothing in them; the words
  coloured inside a line are drawn again when the theme changes. The export window's copy box sits on a raised field.
- **Added**: `W.Tabs` slides its bar and takes a tab added later (`:AddTab`); `W.DataTable` can clear its sort, stop sorting and hide its header
  (`:ClearSort`, `:SetSortable`, `:SetHeaderShown`); the `W.Dialog` takes the keyboard while it is up so that Esc cancels the question only.
- **Removed**: the locale keys of the two-click confirmations and of the pages (`mem_page`, `mem_prev`, `mem_next`, `mem_confirm_btn`, `mem_confirm_tip`,
  `mem_reset_confirm_btn`, `rel_page`, `rel_forget_confirm`, `rel_delete_confirm`, `rel_reset_confirm_btn`).
- **Not tried in the game client**: the look, the fonts, the ScrollBox and the FauxScrollFrame, the slide of the bar, the dialog and its Esc, the toast,
  sorting. Tests: `Tests/TestWidgets.lua`, `TestMemory.lua`, `TestRelations.lua`, `TestWindows.lua`, `TestKeyboard.lua`, `TestLayout.lua` (the contrast of the
  new pairs in both themes).

### UI-ECO step UI-4: the narrator, the speak button, the Chat Gateway proposal and the NPC dialogue (issue #284)

The last frames that were not on the NEBULA look take it (step UI-4 of [ADR 0058](docs/adr/0058-nebula-ecosystem-look-and-credits.md)). Spec:
[docs/specs/ui-style.md](docs/specs/ui-style.md) (section 2.3 has the voice colours).

- **Added**: four colour tokens, one per voice, in both themes (`voice-narrator`, `voice-inner`, `voice-character`, `voice-npc`; `Theme.VOICE_TOKENS`):
  the addon's only addition to the sister addon's 27 tokens. They differ in lightness as well as in hue (Character and NPC at least 1.8:1, for
  a protanope) and keep 4.5:1 on the narrator's surface in Nebula and in Aurora (`Tests/TestLayout.lua`).
- **Changed**: the **narrator box** is a rounded Panel in the `bg` token (the opacity setting is the fill's alpha; the ring, the shadow and the text keep
  theirs), with the accent bar, the label and the text in the voice's token, ghost icon buttons, a Chip for the channel, FlatButtons in the
  proposal bar, a ThinBar for the time and a short entrance fade from `NS.Motion`. It follows a change of theme at once, label and history included.
  The least background opacity is now worked out from the tokens (`Narrator:Floor()`): 0.55, or what the theme's text needs to keep 4.5:1 over the
  brightest and the darkest world (**0.6 in Nebula**). Over a translucent box a voice colour is used for the text only where it keeps 4.5:1, and the
  text is `text-1` where not.
- **Added**: the proposal **editor** is a themed EditBox with a **byte counter** (the bytes the line will take in chat over the channel's limit;
  in `err` and with "(cut)" over it). Enter, Esc and the Gateway are unchanged.
- **Changed**: **Animations** is now the one switch of the narrator too: `ui.narrator.reduceMotion` is neither written nor read any more (the migration
  of `Config:Load` that turned it into `ui.animations = false` stays). The narrator had no fade of its own since #186; the box now fades in over
  120 ms and, with Animations off, appears at once with no time line and with the verses all at once.
- **Changed**: the **speak button** is a disc in a ring with the icon sheet's quill (not the game's book icon), an accent ring, lit icon and glow
  while a proposal waits, the addon's own tooltip instead of `GameTooltip`, and a "Paused" Badge. The **NPC dialogue** is a Panel with the NPC's
  accent bar, the "addon ambient dialogue" Badge always in its header, the title in `voice-npc` and FlatButtons for the answers; it still
  has no Esc (ADR 0020). The first page of the first-run guide shows the narrator's real look.
- **Removed**: `W.LegacyFlatButton`, `W.Button` (the game's button template), `W.Background`, `W.SetBackgroundAlpha` and `W.SetFontSize`.

### UI-ECO step UI-3: the widgets, the new window shell and the Appearance settings (issue #284)

The windows take the NEBULA look for the first time (step UI-3 of [ADR 0058](docs/adr/0058-nebula-ecosystem-look-and-credits.md)): every
window of the addon is drawn on the new shell and its buttons, cards and sliders on the theme, with no per-window rewrite (the contents are
rebuilt in UI-4 to UI-6). Spec: [docs/specs/ui-style.md](docs/specs/ui-style.md).

- **Changed**: `AzerothUnspoken/UI/Widgets.lua` is rebuilt on `NS.Theme` and `NS.Motion`. `W.Window` keeps its name and options and draws
  the FDCP shell: the 12-unit window shape with ring and shadow, a **52-unit title bar** with the addon's round logo (`Media/logo_64.tga`), the
  window's name in **Orbitron capitals**, a mono subtitle (the addon's name and version), a status chip (`:SetStatus`), the close box; Esc,
  the window scale and the redraw on a settings change as before. The bar rises 16 units above the frame, so the contents keep their place.
- **Added**: the window's place is **saved per character** (`AzerothUnspokenCharacterDB.windows`) when it is dragged by its frame or its title
  bar, and restored the next time it opens; Settings > Appearance > **Reset window positions** forgets them.
- **Changed**: `W.FlatButton(parent, text, width, height, onClick, kind)` draws the FDCP kinds **primary** (accent gradient and glow),
  **secondary** (the default, boxed), **ghost**, **neon** and AU's **danger** (the `err` token, filled only while it waits for its
  confirmation) and **text**; hover 8 %, pressed 12 % and the 0.97 press. `W.Card`, `W.Slider`, `W.EditBox`, `W.FitButton`, `W.Confirm` and
  `W.Tooltip` keep their names; the selection is still a ring and a bar or a filled marker, never a colour only.
- **Added**: `AzerothUnspoken/UI/Widgets/Controls.lua` (TitleBar, Badge, Chip, Tabs with the sliding indicator, Segmented, Dialog, Toast,
  EditBox, ChoiceList, Select without `UIDropDownMenu`, Switch, Slider), `UI/Widgets/DataTable.lua` (sortable header outside the list, mono
  numbers in `accent-text`, the client's **ScrollBox with a DataProvider**, then a **FauxScrollFrame**, then a pool of rows) and
  `UI/Widgets/ThinBar.lua`. The tooltip is the addon's own (inverted); `GameTooltip` is kept for items only.
- **Removed**: the flat bronze palette `W.PALETTE` and the brand violet `W.BRAND` (#187). The narrator box keeps its own colours until UI-4
  (`W.LegacyFlatButton`); the wizard's narrator sample keeps its dark surface.
- **Added**: Settings > **Appearance**: Theme (Nebula, Aurora), Neon effects, Animations, Fonts (addon, game), all live without `/reload`.
  The settings page has a surface of the theme inside the client's frame.
- **Changed**: the narrator's **Reduce motion** row is folded into **Animations**: one switch for every motion of the addon, which also
  keeps `ui.narrator.reduceMotion` in step for the narrator box (until UI-4).
- **Changed**: until UI-5 and UI-6 rebuild them, the texts of the journal, relationships, character soul, wizard and settings take the
  theme's colours by their font (`W.Adopt`), and the coloured words inside a line follow the theme (`W.Hex`), so Aurora stays readable.
- **Added**: locale keys of the Appearance section in English and Italian. `Core/Compat.lua` makes the ScrollBox and the FauxScrollFrame inside
  `pcall`; `Tests/check_api.py` lists the FrameXML mixins and templates with a reason; `Tests/check_locale.py` also reads `UI/Widgets/*.lua`.
- **Added**: `Tests/TestWidgets.lua` (kinds, the shell, positions, the theme switch recolouring every widget, the adopted texts, the tooltip,
  Esc on the Dialog, the Toast, the controls, Animations off, the three DataTable backends) and a contrast test of every widget in both themes
  in `Tests/TestLayout.lua`. The window tests read the new shell.
- **Not verified in the game**: the look, the fonts, the 9-slice shapes, the glows, the animations, the ScrollBox and the FauxScrollFrame,
  the position saving (the tests run on the mock client).

### UI-ECO step UI-2: the theme and motion foundations, and the "no text written in code" check (issue #284)

The windows do not change yet: the look is added to the addon folder and tested before any window uses it (step UI-2 of
[ADR 0058](docs/adr/0058-nebula-ecosystem-look-and-credits.md); the windows move to it in UI-3 to UI-6).

- **Added**: `AzerothUnspoken/UI/Theme.lua` (in the toc after `UI\Assets.lua`), adapted from Finland Dragon Credit Points: the 27
  colour tokens of **Nebula** (dark, the default) and **Aurora** (light), with the same names and values as FDCP's; a weak-key
  registry of tinted regions (`Theme.Tint`, `Fill`, `Text`, `TextRGB`, `ClassText`, `Call`, `Gradient`) that `Theme.Apply(id)` recolours
  **without `/reload`**, telling the listeners; `Theme.Px()`; the 9-slice `Theme.Panel` (fill, ring, shadow, 1 px highlight);
  `Theme.Glow` (blend ADD in the dark theme only, hidden with neon off); 14 font objects from `Assets.fonts` that **fall back to the
  game's fonts** when a file does not load or the player chose them; class colours read from the client (`C_ClassColor`, then
  `RAID_CLASS_COLORS`), used for a name only where they keep 4.5:1; WCAG contrast helpers. No text under 12 units.
- **Added**: `AzerothUnspoken/UI/Motion.lua`: `AnimationGroup` only (Alpha, Scale, Translation, Rotation), 120, 200 and 320 ms,
  OUT curve; with animations off every call finishes at once and no group is played.
- **Added**: four personal settings, kept in the account under `ui`: `theme` (`nebula` or `aurora`), `neon` (glows and shadows),
  `animations` and `fontSource` (`addon` or `game`), with rules in `Core/Config.lua`. Their Settings rows come in UI-3.
- **Changed**: a player who had turned the narrator's fades off (`ui.narrator.reduceMotion`) starts with `ui.animations` off, once, and
  that older setting still stops the animations.
- **Added**: `Core/Compat.lua` guards the new client calls: `Compat:ClassColor`, `PhysicalScreenHeight`, `CreateFont`, `GameFontPath`,
  `FontLoads` (the load test of a font file, on a hidden FontString, because the dump gives a font object's `SetFont` no result). The
  three APIs are in `Tests/check_api.py`'s dump check; `RAID_CLASS_COLORS`, `UNIT_NAME_FONT` and the prefix of the addon's font names are
  listed there with a reason.
- **Added**: `Tests/TestTheme.lua` (the theme switch recolours without a reload, both themes keep the contrast rules of the UI review:
  text 4.5:1, controls 3:1, the font fallback paths, neon and animations off, class colours, the settings and the migration) and
  `Tests/check_locale.py`, run by the suite: **no visible text is written in `UI/*.lua`**, every literal `NS:L` key exists, and the
  English and Italian `ui` tables have the same keys and placeholders. `Tests/MockWoWAPI.lua` records colours, blend modes, fonts and
  animation groups.
- **Changed**: three strings of `UI/Commands.lua` that hold no text to translate (the syntax of `/au help`, a developer diagnostic)
  now say so with `-- nolocale: the reason`. No existing violation needed a new locale key.
- **Not verified in the game**: `SetFont` with the bundled fonts and the fallback, the 9-slice shapes, the ADD glows, the gradients
  and the animations (the tests run on the mock client).

### UI-ECO step UI-1: the media foundations (issue #284)

Nothing changes on screen: the pictures and fonts of the new look are added to the addon folder and listed, before any
widget uses them (step UI-1 of [ADR 0058](docs/adr/0058-nebula-ecosystem-look-and-credits.md)).

- **Added**: `tools/make_media.py` (adapted from Finland Dragon Credit Points) and `AzerothUnspoken/Media/`: the white
  shapes the theme will tint (`rr_fill_8/12/18`, `rr_ring_8/12/18`, `pill`, `circle`, `shadow`, `glow_s`, `glow_l`,
  `blob_radial`), `icons.tga` with 44 drawn icons (FDCP's 40, plus heart, quill, chat and scroll), and `logo_256.tga` /
  `logo_64.tga`, the addon's own logo (`assets/logo-source.webp`) cut round and in full colour. 905 KB of textures.
- **Added**: `AzerothUnspoken/Media/Fonts/` with Outfit (Regular, Medium, SemiBold), JetBrains Mono (Regular, Medium) and
  Orbitron Bold (whole and unmodified), each family with its SIL OFL text (285 KB), and `tools/make_fonts.py`, which
  rebuilds them. The whole `Media/` folder is 1.2 MB, 330 KB in the zip.
- **Added**: `AzerothUnspoken/UI/Assets.lua` (in the toc before `UI\Widgets.lua`): the one table of textures and fonts,
  with `Assets.AllPaths()`, `Assets.IconCoords(name)` and a game-font fallback for each font. Nothing uses it yet.
- **Added**: `Tests/check_media.py` (run by `Tests/run_tests.py`): every file of `Media/` is listed in `Assets.lua` and every
  listed path exists, every font family has its OFL text, the TGA files are uncompressed 32-bit with the size the table says,
  the icon names equal those of the tool, the files are binary for git and travel in the release package and the installer.
  `Tests/TestAssets.lua` loads the table in the mock client.
- **Added**: [docs/third-party.md](docs/third-party.md): where each font and picture comes from and under which licence,
  linked from the README and from LICENSING.md. `.gitattributes` marks `*.ttf` and `*.webp` binary.
- **Not verified**: that the client loads the TGA files and the fonts, and the glyphs, since the tests do not run the game.

### The addon's logo in the README and the wiki

- **Added:** `assets/logo-source.webp`, the addon's logo (an open scroll with a green wisp rising from it). The README (EN
  and IT) shows it at the top right, and the wiki's Home page under the title, as Finland Dragon Credit Points does.
- **Changed:** `Tests/check_docs.py` no longer asks a wiki image named `logo*` to say "illustrative mockup" in its
  alternative text: a logo is not a mockup of the interface.

### UI-ECO step UI-0: the look and credits of the NEBULA ecosystem, decided and specified (issue #284)

The addon will take the interface look and the credits of Finland Dragon Credit Points (FDCP), the sister addon of the
NEBULA community: the same tokens, fonts, components and animations, with the Nebula theme (dark, default) and Aurora
(light). This step is **documents only**: no addon code or data changes and nothing on screen changes. The look arrives
in the steps UI-1 to UI-8, one pull request each.

- **Added**: [ADR 0058](docs/adr/0058-nebula-ecosystem-look-and-credits.md), the decision, with the six choices the owner
  approved on 2026-11-23 (separate windows on a 52-point title bar, the guild logo used by permission, only Nebula and
  Aurora, the wiki in English with an Italian About page, Ko-fi only on the Info page and in the documents, credits with
  the public name Finland) and the accessibility rules of the UI review that every step must keep. It replaces the flat
  bronze look of #187.
- **Added**: [docs/specs/ui-style.md](docs/specs/ui-style.md) and its Italian twin
  [docs/specs/ui-style.it.md](docs/specs/ui-style.it.md): FDCP's spec is the source, and these files list only the
  differences (separate windows, the list of windows and the components each uses, no third theme, no text under 12
  units, file names and saved variables, the Info page in the Settings canvas, the narrator's voices) and a status table
  per step.
- **Changed**: ROADMAP has a "UI-ECO" section with the steps UI-0 to UI-8, and its credits rule now says the public name
  Finland instead of Finland6738.
- **Decision 2 revised later the same day**: the title bar shows the addon's own logo (`assets/logo-source.webp`, #286), not
  FDCP's guild logo (ADR 0058, the spec, ROADMAP UI-1).
- **Decision 7 added later the same day**: the Settings > Info page will show the NEBULA community logo, a dark variant for
  Nebula and a light one for Aurora (ADR 0058, the spec, ROADMAP UI-7). The image files arrived in UI-7.

## [0.2.1] - 2026-11-18

A small update to 0.2.0: a setting chooses how the addon names your character before an emote, first name, last name or both (`/au name`), and the CI Tests job may run for 75 minutes. The lines are the same as in 0.2.0.

### CI: 75 minutes for the Tests job

- **Changed:** the `Tests` job of `.github/workflows/ci.yml` may now run for 75 minutes instead of 40. After W20 the
  whole suite took 31 minutes on the release PR (#280), and it grows with every content wave; the next ten waves would
  reach the old limit. ADR 0022 records it.

### Character's name: first name, last name or both (issue #281)

A player asked on CurseForge for the addon to use both names. A new setting chooses how the addon names your own
character before an emote (the narrator box, an emote proposed for a channel other than `/e`, the `/au test` preview):
the first name, the last name, or both.

- **Added**: the setting `names.player` (`first`, `last`, `both`; default `both`), the **Character's name** row in the
  Privacy section of the settings panel (EN and IT), and `/au name first|last|both` (with no value it shows the choice
  and the name it gives).
- **Added**: `TotalRP3:GetLastName()` reads the last name of your own Total RP 3 profile, with the same guards as the
  first name (the module on, a protected call, a secret value unreadable, an empty field ignored). Without the method
  the capability `integration:totalRP3` says *GetLastName missing: first name only*.
- **Changed**: on WoW Forever a character's name may be one or two strings ("Arthas Menethil"): the first word is the
  first name, the rest the surname. With the default `both` a WoW name is written whole, as before.
- **Changed, for Total RP 3 users**: with *Name from Total RP 3* on, the character is now named by the profile's first
  name **and last name** (before: the first name only). `/au name first` brings back the first name only.
- A profile with no last name, or a WoW name of one word, gives the first name with every choice; a profile with no
  first name falls back to the WoW name. Saved files without the setting get `both`; an unknown saved value goes back
  to `both`.
- Not changeable: on the real `/e` channel the game itself writes your WoW name before the emote.
- Tests: `Tests/TestNames.lua` (the split of WoW names, Total RP 3 with first and last name, first name only, none and
  a broken `GetLastName`, the three choices, saved values, the narrator and the chat with a two-word name, the
  settings row and `/au name`).

## [0.2.0] - 2026-11-18

The second development preview. Content waves W10 to W20 take the lines from about 30,000 to about 62,000 per language (12,450 → **26,012 intentions**, 29,980 → **62,255 texts** per language): the factions, moods, hours, weather and endgame places, the raids and battlegrounds, the generic pools of every frequent event, the starting zones, and the capitals Orgrimmar, Stormwind City and Ironforge. C0j keeps the cost of a pick flat as the pools grow (ADR 0057), the Tests job may run for 40 minutes, and `assets/` holds a mockup for every case of the interface. It has still not been played through in game: the G1 checklist is the owner's to run.

### Content wave W20: the capital Ironforge, its thoughts, its quest turn-ins, its flights and its NPC meetings (issue #138)

The twentieth content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need only. Its pools were the
first row of the table after W19, all with the `zone` condition: the capital **Ironforge**, its `muse` (1,590), its
`quest_complete` (617), its `journey` (571) and its `npc_meet` (222), 3,000 texts per language in all. **1,319
intentions, 3,002 texts per language** (6,004 in both), written by fifteen parallel writer subagents (authors
`ai-w20-<unit>`), each on its own angle of the city and its own id families, trimmed to each pool's need (no text over
it), and passed through the archive (drafts, `cli dups --state draft` with no exact and no near duplicate and no
over-used opening or closing, submit, owner sample, approve, export; the round trip is an empty diff). No literary
piece and no `tier` field; the invented sayings and customs are attributed to a voice. The addon goes from 24,693 to
**26,012 intentions** and from 59,253 to **62,255 texts per language**.

- **Added: Ironforge thoughts** (`ifo.muse.w20.<family>.NNN`, 716 intentions, 1,590 texts, `eastern_ironforge`), nine
  angles: the Great Forge; the Commons (the Vault, the auction house, the mail, the crowd); the Military Ward and the
  Ironforge Guard; the Mystic Ward and the Forlorn Cavern; Tinker Town and the gnomes in exile; the Hall of Explorers
  and the Explorers' League; the High Seat and the clans' past, told by voices; daily life under the mountain (most of
  the wave's `time`/`weather` lines, always as word or signs from the gate); its people, the Stonefire Tavern and ale.
- **Added: Ironforge quest turn-ins** (`ifo.quest_complete.w20.<family>.NNN`, 261 intentions, 617 texts): the moment
  and the manner of thanks and pay; the halls after it and where the feet go next; what the work is worth in a city
  that keeps accounts and grudges. No line names the quest, the giver or the reward, or says where the work was done.
- **Added: Ironforge flights** (`ifo.journey.w20.<family>.NNN`, 258 intentions, 571 texts): the gryphon's climb from
  the Great Forge, through the halls and out of the gate (`journey = "start"`, in flight), and the way in and down to
  the roost (`journey = "arrival"`). No line names where the flight goes or comes from.
- **Added: Ironforge NPC meetings** (`ifo.npc_meet.w20.<family>.NNN`, 84 intentions, 224 texts): the guard, the
  innkeeper, the merchant, the trainer, the questgiver, the banker and the gryphon master, 32 texts each.
- **A zone line holds for the whole city and nothing more**, as in W16-W19: no "our people" or home ground without
  `race = "Dwarf"`/`"Gnome"` or `faction = "Alliance"` (at most 1 line in 8; a few lines give the view of a Horde
  intruder under `faction = "Horde"`), no claim that the character is new, no hour or falling weather without `time`
  or `weather`, no district named as "here" without its `subzone` (at most 1 thought in 5), no gryphon as the
  character's own mount without `faction`, no fight against the citizens, and nothing a Forsaken's body cannot do.
  **The whole zone is under the mountain**: no line outside a flight sees the sky, and no line writes `indoors` (the
  client's indoors flag is unreliable in Ironforge, where mounts are allowed). Muradin is not named. District names stay
  English in Italian.
- **The gap after W20** (per language): soft and strict need met (gap **0**); random need 276,398, gap **216,961**
  (was 219,963, exactly 3,002 less). **75 waves** left. Ironforge's `muse`, `quest_complete` and `journey` pools are
  now full; the rest of Ironforge (1,266: its smaller events and 70 more NPC meetings) comes back in rows W07-W08. The
  next row of WAVES.md is now **Orgrimmar** (3,000).
- **Measured.** `run_tests` M2: pick 35.8 → **35.9** thousand Lua instructions (p95 61.5 → **61.5**; reference 36.4,
  fails at 54.6); `bench_pool` (C0j): a pick on pools grown 16 times costs **33.5** against **35.4** on today's (**0.95**
  times; gate 1.25). `bench_scale`: memory 46.7 → 49.1 MB, pick 25.5 → 25.5 thousand instructions (p95 54.1); bytes
  per synthetic rule 1,812 → 1,826 at 10,000 rules, 1,255 → 1,269 at 50,000. `bench_trial --long 20`, seeds 1-5,
  first exact repetition (mean) and repeated share: orc (Durotar) **10.9** h and **1.3%**, troll **12.0** h and
  **1.3%**, human (Elwynn) **10.5** h and **1.4%**, all identical seed by seed to W19: the trial's routes (Durotar,
  Orgrimmar, Elwynn, Stormwind) never reach Ironforge.
- **Tests:** counts: base intentions 25969, lines loaded 25976; README totals. No test needed a change of logic.
- **Owner sample:** [docs/content/reviews/W20.md](docs/content/reviews/W20.md) (`cli sample --state review --share
  0.02`: 26 intentions).

### Content wave W19: the capital Stormwind City, its thoughts and its quest turn-ins (issue #138)

The nineteenth content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need only. Its pools were the
first row of the table after W18, all with the `zone` condition: the capital **Stormwind City**, its `muse` (2,558)
and its `quest_complete` (442), 3,000 texts per language in all. **1,330 intentions, 3,151 texts per language** (6,302
in both), written by fourteen parallel writer subagents (authors `ai-w19-<unit>`), each on its own angle of the city
and its own id families, and passed through the archive (drafts, `cli dups --state draft` with no exact and no near
duplicate and no over-used opening or closing, submit, owner sample, approve, export; the round trip is an empty diff).
No literary piece and no `tier` field; the invented sayings and customs are attributed to a voice. The addon goes from
23,363 to **24,693 intentions** and from 56,102 to **59,253 texts per language**.

- **Added: Stormwind City thoughts** (`sw.muse.w19.<family>.NNN`, 1,142 intentions, 2,674 texts,
  `eastern_stormwind`), twelve angles: the Trade District and the trades; Cathedral Square and the Cathedral of Light;
  Old Town; the Dwarven District and the Deeprun Tram; the Mage Quarter; the Canals and the Park; Stormwind Keep and
  the court of the boy king and his regent; the Valley of Heroes, the gate and the walls; the City Watch and the
  Stockade; the city's history and rebuilding, told by voices; daily life and the city's hours and skies; its people.
- **Added: Stormwind City quest turn-ins** (`sw.quest_complete.w19.<family>.NNN`, 188 intentions, 477 texts): the
  moment of the turn-in, the thanks and the pay; the streets after it and what the work means for a city with an empty
  throne. No line names the quest, the giver or the reward, or says where the work was done.
- **A zone line holds for the whole city and nothing more**, as in W16-W18: no "our people" or home ground without
  `faction = "Alliance"` or a `race` (at most 1 line in 8; a few lines give the view of a Horde intruder under
  `faction = "Horde"`), no claim that the character is new, no hour or falling weather without `time` or `weather`
  (the daily-life writer wrote most of them), no district named as "here" without its `subzone` (at most 1 thought in
  5), a line that looks at the sky writes `indoors = false`, no gryphon as the character's own mount, no fight against
  the citizens, no harbor (Classic Stormwind has none), and nothing a Forsaken's body cannot do. Lady Prestor appears
  only as rumor and unease. District names stay English in Italian.
- **The gap after W19** (per language): soft and strict need met (gap **0**); random need 276,398, gap **219,963**
  (was 222,998). **76 waves** left. Stormwind's `muse` pool is now full (116 texts over its need, which do not count
  against the gap) and its `quest_complete` pool takes 477 of its 990 missing texts. The next row of WAVES.md is now
  **Ironforge**; the rest of Stormwind's random need (1,568 texts: its smaller events and the other half of its quest
  turn-ins) comes back in row W03.
- **Measured.** `run_tests` M2: pick 35.8 → **35.8** thousand Lua instructions (p95 61.5 → 61.5; reference 36.4,
  fails at 54.6); `bench_pool` (C0j): a pick on pools grown 16 times costs **35.8** against **35.5** on today's (1.01
  times; gate 1.25). `bench_scale`: memory 44.1 → 46.7 MB, pick 25.5 → 25.5 thousand instructions (p95 54.1); bytes per
  synthetic rule 1,758 → 1,812 at 10,000 rules, 1,232 → 1,255 at 50,000. `bench_trial --long 20`, seeds 1-5, first
  exact repetition (mean) and repeated share: orc (Durotar) **10.9** h and **1.3%**, troll **12.0** h and **1.3%**,
  both identical seed by seed to W18 (no Stormwind line reaches them); human (Elwynn) 10.2 → **10.5** h, 1.7% →
  **1.4%**. On human seed 3 the first repeat is a W19 thought (`sw.muse.w19.vigil.007`, at 1.4 h and 7.8 h); on seed 2
  it is a W17 Elwynn thought.
- **Tests:** counts: base intentions 24650, lines loaded 24657; README totals. No test needed a change of logic.
- **Owner sample:** [docs/content/reviews/W19.md](docs/content/reviews/W19.md) (`cli sample --state review --share
  0.02`: 27 intentions).

### Content wave W18: the capital Orgrimmar, its thoughts, its quest turn-ins and its flights (issue #138)

The eighteenth content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need only. Its pools were the
first row of the table after W17, all with the `zone` condition: the capital **Orgrimmar**, its `muse` (1,769), its
`quest_complete` (993) and its `journey` (238), 3,000 texts per language in all. **1,320 intentions, 3,127 texts per
language** (6,254 in both), written by thirteen parallel writer subagents (authors `ai-w18-<unit>`), each on its own
angle of the city and its own id families, and passed through the archive (drafts, `cli dups --state draft` with no
exact and no near duplicate and no over-used opening or closing, submit, owner sample, approve, export; the round trip
is an empty diff). No literary piece and no `tier` field; the invented sayings and customs are attributed to a voice.
The addon goes from 22,043 to **23,363 intentions** and from 52,975 to **56,102 texts per language**.

- **Added: Orgrimmar thoughts** (`org.muse.w18.<family>.NNN`, 801 intentions, 1,854 texts, `kalimdor_orgrimmar`),
  eight angles: the crafts and workshops; the races who live in or pass through the city; its history and founding,
  told by voices; order and law (the Kor'kron, patrols, quarrels, the peace between races, strangers watched); the
  Valley of Spirits and the Cleft of Shadow; the Valley of Wisdom, Grommash Hold and the Valley of Honor; daily life
  and the canyon's hours and skies; the gates, the roads, the zeppelin towers and the travelers.
- **Added: Orgrimmar quest turn-ins** (`org.quest_complete.w18.<family>.NNN`, 406 intentions, 1,026 texts): the
  moment of the turn-in and how the city says thanks; the streets around it and where the feet go next; what the work
  means; the humor and weariness of a war capital. No line names the quest, the giver or the reward, or says where the
  work was done.
- **Added: Orgrimmar flights** (`org.journey.w18.<family>.NNN`, 113 intentions, 247 texts): 57 take-offs from the wind
  rider tower (the city from the air) and 56 landings. A bare line names no mount kind; the wind rider is named only
  under `faction = "Horde"`.
- **A zone line holds for the whole city and nothing more**, as in W16 and W17: no "our people" or home ground
  without `faction = "Horde"` or `race = "Orc"` (at most 1 line in 8), no claim that the character is new, no hour or
  falling weather without `time` or `weather` (the daily-life writer wrote most of them), no district named as "here"
  without its `subzone` (at most 1 thought in 5), a line that looks at the canyon writes `indoors = false`, no fight
  against the citizens, and nothing a Forsaken's body cannot do. District names stay English in Italian.
- **The gap after W18** (per language): soft and strict need met (gap **0**); random need 276,398, gap **222,998**
  (was 226,007). **77 waves** left. The next row of WAVES.md is now Stormwind City; the rest of Orgrimmar's random need
  (3,164 texts) comes back in rows W04 and W05.
- **Measured.** `run_tests` M2: pick 34.4 → **35.8** thousand Lua instructions (p95 62.0 → 61.5; reference 36.4,
  fails at 54.6); `bench_pool` (C0j): a pick on pools grown 16 times costs **35.8** against **35.5** on today's (1.01
  times; gate 1.25). `bench_scale`: memory 41.8 → 44.1 MB, pick 25.5 → 25.5 thousand instructions (p95 54.1); bytes per
  synthetic rule 1,290 → 1,758 at 10,000 rules (the same on a second run), 1,223 → 1,232 at 50,000. `bench_trial --long 20`, seeds 1-5, first exact repetition (mean) and
  repeated share: orc (Durotar) 8.3 → **10.9** h, 1.6% → **1.3%**; troll 10.5 → **12.0** h, 1.6% → **1.3%**; human
  (Elwynn) 10.2 → **10.2** h, 1.7% → **1.7%**. On the traced seeds (2, 4, 5) the first repeats are W16 Durotar
  thoughts, W17 Elwynn thoughts and generic close-call and memory lines; one W18 thought repeats, later (orc seed 2,
  9.6 h).
- **Tests:** counts: base intentions 23320, lines loaded 23327; README totals. No test needed a change of logic.
- **Owner sample:** [docs/content/reviews/W18.md](docs/content/reviews/W18.md) (`cli sample --state review --share
  0.02`: 26 intentions).

### Content wave W17: the starting zones Teldrassil, Tirisfal Glades and Elwynn Forest, and the capital Orgrimmar (issue #138)

The seventeenth content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need only. Its pools were the
first row of the table after W16, all with the `zone` condition: the starting zones **Teldrassil** (800), **Tirisfal
Glades** (800) and **Elwynn Forest** (662), and the thoughts of the capital **Orgrimmar** (`muse`, 738): 3,000 texts
per language in all. **1,271 intentions, 3,101 texts per language** (6,202 in both), written by twelve parallel writer
subagents (authors `ai-w17-<unit>`): three for each starting zone (its thoughts, its fights, its roads) and three for
Orgrimmar (the Valley of Strength and the Drag; the other districts; the walls, people and history of the city), and
passed through the archive (drafts, `cli dups --state draft` with no exact and no near duplicate and no over-used
opening or closing, submit, owner sample, approve, export; the round trip is an empty diff). No literary piece and no
`tier` field; the invented sayings are attributed to a voice. The addon goes from 20,772 to **22,043 intentions** and
from 49,874 to **52,975 texts per language**.

- **Added: Teldrassil** (`tel.<event>.w17.<family>.NNN`, 341 intentions, 820 texts, `kalimdor_teldrassil`): 105
  `muse` (273 texts), 6 `weather_change`, 50 `battle`, 45 `victory`, 19 `lowhp`, 10 `attack`, 39 `quest_complete`,
  22 `npc_meet`, 13 `subzone_enter`, 14 `journey` (Rut'theran's hippogryphs named only under `faction = "Alliance"`),
  8 `landmark` (Shadowglen and Dolanaar), 10 `quest_progress`.
- **Added: Tirisfal Glades** (`tir.<event>.w17.<family>.NNN`, 333 intentions, 825 texts, `eastern_tirisfal`): 114
  `muse` (275 texts), 6 `weather_change`, 44 `battle`, 40 `victory`, 18 `lowhp`, 11 `attack`, 37 `quest_complete`, 17
  `npc_meet`, 16 `subzone_enter`, 12 `journey`, 9 `landmark` (Deathknell and Brill), 9 `quest_progress`. Forsaken
  land: a bare line claims neither a living body nor a dead one; the undead body is said only under `race =
  "Scourge"`.
- **Added: Elwynn Forest** (`elw.<event>.w17.<family>.NNN`, 271 intentions, 675 texts, `eastern_elwynn`): 93 `muse`
  (242 texts), 3 `weather_change`, 41 `battle`, 33 `victory`, 17 `lowhp`, 11 `attack`, 35 `quest_complete`, 15
  `npc_meet`, 14 `journey`, 9 `quest_progress`.
- **Added: Orgrimmar** (`org.muse.w17.<family>.NNN`, 326 intentions, 781 texts, `kalimdor_orgrimmar`): the city's
  thoughts, its districts (the Valley of Strength, the Drag, the Valleys of Spirits, Wisdom and Honor, the Cleft of
  Shadow, Grommash Hold), its trade, its people and its history; a line that stands in a district writes its `subzone`
  (at most 1 in 5), a line that looks up at the canyon writes `indoors = false`.
- **A zone line holds for the whole zone and nothing more**, as in W16: no "our people" or home ground without a
  `race` or `faction` of the zone's own side (at most 1 line in 8), no claim that the character is new to the road, no
  hour or falling weather without `time` or `weather`, no village or district named as "here" without its `subzone`
  or `landmark`, no mount kind without the side, and nothing a Forsaken's body cannot do. Subzone lines avoid the
  landmark subzones. The zones' own names stay English in Italian.
- **Short lines in a fight.** Every rule of `battle`, `attack`, `lowhp` and `victory` has a variant of 80 bytes or
  less in both languages (ADR 0056).
- **The gap after W17** (per language): soft and strict need met (gap **0**); random need 276,398, gap **226,007**
  (was 229,050). **78 waves** left (the next is the first row of WAVES.md: the capital Orgrimmar).
- **Measured.** `run_tests` M2: pick 36.6 → **34.4** thousand Lua instructions (p95 59.3 → 62.0; reference 36.4,
  fails at 54.6); `bench_pool` (C0j): a pick on pools grown 16 times costs **36.2** against **35.2** on today's (1.03
  times; gate 1.25). `bench_scale`: memory 39.3 → 41.8 MB, pick 25.5 → 25.5 thousand instructions (p95 54.1).
  `bench_trial --long 20`, seeds 1-5, first exact repetition and repeated share: human (Elwynn) 8.1 → **10.2** h, 3.7%
  → **1.7%** (the early repeats of #270, old `elw.muse.*` lines, are gone); orc 10.0 → 8.3 h, 1.5% → 1.6%; troll 11.5
  → 10.5 h, 1.2% → 1.6% (their first repeats are W16 Durotar thoughts and generic lines, not W17 lines: the larger
  Orgrimmar pool shifts the random stream).
- **Tests:** counts: base intentions 22000, lines loaded 22007; README totals. No test needed a change of logic.
- **Owner sample:** [docs/content/reviews/W17.md](docs/content/reviews/W17.md) (`cli sample --state review --share
  0.02`: 25 intentions).

### Content wave W16: the last small generic pools and the first zone pools, Dun Morogh, Durotar and Mulgore (issue #138)

The sixteenth content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need only. Its pools were the
first row of the table after W15 and C0j: the last small generic pools (`pet_call` 146, `pet_dismiss` 59, `pet_mood`
40, `dawn` 32, `dusk` 31, `jest` 25, `reputation_change` 21, `nemesis_meet` 20, `npcd_guard_*` 11, `pet_grief` 10,
`arc_resolve` 7, `npcd_innkeeper_*` 6, `npc_grief` 5, `pray` 4, `npcd_flightmaster_bye` 2, `toast` 1: 420 texts per
language) and the first zone pools of the random need, the starting zones **Dun Morogh** (800), **Durotar** (659) and
**Mulgore** (800): 2,679 texts per language in all. **1,223 intentions, 2,961 texts per language** (5,922 in both),
written by twelve parallel writer subagents (authors `ai-w16-<unit>`): three for the generic pools and three for each
zone (its thoughts, its fights, its roads), so that the lines do not converge on the same images, openings and
closings, and passed through the archive (drafts, `cli dups --state draft` with no exact and no near duplicate and no
over-used opening or closing, submit, owner sample, approve, export; the round trip is an empty diff). No literary
piece and no `tier` field; the few invented sayings are attributed to a voice. The addon goes from 19,549 to **20,772
intentions** and from 46,913 to **49,874 texts per language**.

- **Added: 114 lines of the companion pet** (`pet_<event>.w16.<family>.NNN`, 278 texts, `base_relations`, all in
  the inner voice as ADR 0046 requires): 64 `pet_call` (158 texts; every variant names `{pet}`), 27 `pet_dismiss`
  (64), 18 `pet_mood` (44, a hunter's beast only) and 5 `pet_grief` (12, `topic:death`). Every line writes `petKind`
  (a hunter's beast or a warlock's demon) and names no species, no body part only some beasts have and no kind of
  demon; `petStage` and `petMood` narrow some.
- **Added: the hours and the small words.** 30 `dawn` and `dusk` lines (69 texts, `base_world`): a line that sees the
  light writes `indoors = false` and names no sun, stars or clear sky, the others speak of the hour itself, true
  underground; 12 `jest` (27 texts), 2 `pray` (5 texts, `topic:religion`, no named faith) and 1 `toast` (2 texts) in
  `base_social`; 10 `reputation_change` (23 texts, 4 going down), never naming the faction.
- **Added: arcs, griefs and NPCs.** 10 `nemesis_meet` (23 texts, every variant names the nemesis) and 3 `arc_resolve`
  beats (8 texts: a familiar face remembered, the fallen and onward, the capitals' crossroads) in `base_arcs`; 2
  `npc_grief` (6 texts); 10 NPC dialogue lines of a guard (directions and goodbyes), an innkeeper and a flight master
  (24 texts, `base_dialogues`), true of any NPC of that role anywhere.
- **Added: Dun Morogh** (`dmo.<event>.w16.<family>.NNN`, 386 intentions, 872 texts, `eastern_dunmorogh`): 134 `muse`
  (287 texts), 7 `weather_change`, 56 `battle`, 44 `victory`, 20 `lowhp`, 12 `attack`, 41 `quest_complete`, 19
  `npc_meet`, 19 `subzone_enter`, 14 `journey`, 10 `landmark` (Coldridge Valley and Kharanos), 10 `quest_progress`.
- **Added: Durotar** (`dur.<event>.w16.<family>.NNN`, 287 intentions, 733 texts, `kalimdor_durotar`): 97 `muse`
  (267 texts), 4 `weather_change`, 41 `battle`, 36 `victory`, 19 `lowhp`, 13 `attack`, 40 `quest_complete`, 15
  `npc_meet`, 12 `journey`, 10 `quest_progress`.
- **Added: Mulgore** (`mul.<event>.w16.<family>.NNN`, 356 intentions, 891 texts, `kalimdor_mulgore`): 102 `muse` (306
  texts), 8 `weather_change`, 59 `battle`, 48 `victory`, 20 `lowhp`, 12 `attack`, 40 `quest_complete`, 20 `npc_meet`,
  14 `subzone_enter`, 14 `journey`, 9 `landmark` (Camp Narache and Bloodhoof Village), 10 `quest_progress`.
- **A zone line holds for the whole zone and nothing more.** It writes `zone` and is heard by anyone who stands there:
  a Horde rogue in Dun Morogh, an Alliance hunter in Durotar, a Forsaken in Mulgore, a level-60 passing through. So no
  "our people" or home ground without a `race` or `faction` of the zone's own side (at most 1 line in 8), no claim that
  the character is new to the road, no hour or falling weather without `time` or `weather`, no village named as "here"
  without its `subzone` or `landmark`, and nothing a Forsaken's body cannot do. The zones' own names stay English in
  Italian.
- **Flights.** Classic has no flight master in Dun Morogh, Durotar or Mulgore (they are in Ironforge, Orgrimmar and
  Thunder Bluff), but the need model asks for their `journey` pools: the 40 lines are written as the zones' existing
  ones (taking off over the zone, landing in it) and will rarely be heard.
- **Short lines in a fight.** Every rule of `battle`, `attack`, `lowhp` and `victory` has a variant of 80 bytes or
  less in both languages (ADR 0056).
- **The gap after W16** (per language): soft and strict need met (gap **0**); random need 276,398, gap **229,050**
  (was 231,729). **79 waves** left (the next is the first row of WAVES.md: the starting zones Teldrassil, Tirisfal
  Glades and Elwynn Forest and the capital Orgrimmar).
- **Measured.** `run_tests` M2: pick 36.4 → **36.6** thousand Lua instructions (p95 56.0 → 59.3; reference 36.4,
  fails at 54.6); `bench_pool` (C0j): a pick on pools grown 16 times costs **32.0** against **35.2** on today's (gate
  1.25 times). `bench_scale` (every line loaded): memory 37.5 → 39.3 MB, bytes per synthetic rule at 10,000 rules 1,315 →
  1,266, at 50,000 rules 1,219 → 1,222, pick 24.0 → 25.5 thousand Lua instructions (p95 48.8 → 54.1).
  `bench_trial --long 20` over seeds 1-5 (main → W16): first exact repetition orc 7.4 → **10.0** h, troll 7.4 →
  **11.5** h, human 8.1 → 8.1 h (Elwynn is untouched); repeated share orc 3.7% → **1.5%**, troll 3.9% → **1.2%**, human
  3.7% → 3.7%. The first repetitions in Durotar are now its own new thoughts of the speak key (as #270: one seed's orc
  repeats a new narrator line at 5.7 h), on a pool four times larger.
- **Tests:** counts: base intentions 20729, lines loaded 20736, `base_arcs` 131 in `TestArcs` (148 in the archive),
  `base_dialogues` 425, the companion's inner lines 342 (`TestCompanion`). No test needed a change of logic.
- **Owner sample:** [docs/content/reviews/W16.md](docs/content/reviews/W16.md) (`cli sample --state review --share
  0.02`: 24 intentions).

### C0j: a pick that does not grow with its pools (issue #138, ADR 0057)

The M2 gate of ADR 0052 (the Lua instructions of a pick in the simulated session, failing at 64.1 thousand) climbed
with the generic waves: 47.8 after W10, 56.8 after W15 (p95 88.3), with about 80 waves left. A profile showed why:
every rule a bounded pick kept was weighed (46% of a pick), more tiers of more events filled up as the pools grew, and
the first pick of an event split its groups by tier, a walk of the whole pool. A new bench that grows the pools in place
showed the next waves: on `main` the M2 pick went from 55.2 to 134.2 thousand instructions (p95 104 to 451) with the
pools of `muse`, `battle`, `victory`, `lowhp`, `heal` and `attack` grown 16 times. See
[ADR 0057](docs/adr/0057-a-pick-that-does-not-grow-with-its-pools.md).

- **Changed: a weight is computed only where the pick reads it** (`Engine.Lazy`, `Engine:PickOwn`). `Engine.TierPool`
  counts the fresh candidates of a tier only up to `TIER_MIN` (the levels read the counts only through "more than 0"
  and "at least `TIER_MIN`", so the same level is drawn), `Engine.SharePool` stops at the first fresh preferred one,
  and `WeightedPick` weighs the level drawn, testing the window first. A weight reads nothing the pick changes and draws
  no random number, so **the picks are the same**: `Tests/trace_picks.py` prints the same 3,000 picks as `main`, and
  the M2 session the same interventions and metrics.
- **Changed: a large group keeps its tiers as it loads** (`Engine.SPLIT_EAGER` = 64, `Engine/PhraseRegistry.lua`). A
  group of the index of at least 64 rules is split by tier when its rules are registered or an area is merged
  (`EndStaging`), and `HidePack` cuts the split in place instead of throwing it away; the splits of a pool share
  (`Engine.SplitShare`, ADR 0056) are kept with it, extended and cut the same way. No pick splits a large group: the
  first pick of an event after login or after a change of area costs what the next ones cost.
- **Added: `Tests/bench_pool.py`** and `SYNTH_POOL_SOURCE` (`Tests/SyntheticArchive.lua`): the generic and situation
  pools of the large events of the M2 session cloned to 4 and 16 times their rules, with their conditions, voices and
  tiers, and the session played on them with every pick counted. **`run_tests.py` now fails** when a pick on the pools
  grown 16 times costs more than 1.25 times its mean on today's pools, or 1.5 times its p95
  (`pool_flat_ratio`, `pool_p95_ratio` in `Tests/perf_baseline.json`); `m2_pick_kinstr` is reset on purpose from 42.7
  to 36.4 (the fail line moves from 64.1 to 54.6).
- **Added: tests** (`TestSelection`): TierPool on lazy weights draws the same level and pick as on weights computed at
  once, after at most `TIER_MIN` weights per tier; the first pick of an event of 8,005 lines costs what the next ones
  cost, also after a pack in its groups is dropped, and the splits (and a share's) keep every rule of the group and none
  of the dropped pack.
- **Measured** (thousands of Lua instructions per pick, mean / p95, `main` → C0j, same content): M2 session 56.8 / 88.3
  → **36.4 / 56.0** (CPU 0.90 → 0.69 ms); pools grown 1x / 4x / 16x: 55.2 / 68.1 / 134.2 → **34.6 / 33.8 / 33.1**
  (p95 58.8 / 59.5 / 60.1); `bench_scale --sizes 0` 31.6 / 65.0 → 24.0 / 48.8 (max 3.3 → 0.9 ms); at 50,000 synthetic
  rules 38.1 / 75.6 → 28.4 / 58.5 (max 22.7 → 1.4 ms); by area at 270,000 texts per language 41.3 / 94.2 → 27.8 / 56.3.
  Memory: +0.2 MB with today's lines (37.3 → 37.5 MB), +0.5-0.7 MB at 270,000 texts per language by area (43.0 → 43.7
  MB at most). **Untested in the client** (G1 item 25).
- **Not done:** the composite pick (#100) still checks every line written for a composite situation of its event (13
  today); a common helper for the tests that list the line ids a pick may return (each judges a different property:
  the NPC's role, the pet's mood, the feeling).

### Content wave W15: the generic attacks, griefs, recognitions, skies, rests, blessings and the other small pools (issue #138)

The fifteenth content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need only. Its pools were the
first row of the table after W14: nineteen small generic pools of 2,569 texts per language in all, from `attack`
(267), `ally_death` (237), `relation_player` (209), `weather_change` (189) and `buff` (339: 213 on oneself, 126 on
someone else, ADR 0055) down to the merchant's dialogue (18). **1,196 intentions, 2,854 texts per language** (5,708
in both), written by twelve parallel writer subagents (authors `ai-w15-<unit>`), each with a group of events so that
the lines do not converge on the same images, openings and closings, and passed through the archive (drafts,
`cli dups --state draft` with no exact and no near duplicate and no over-used opening or closing, submit, owner sample,
approve, export; the round trip is an empty diff). No literary piece, no invented saying and no `tier` field. The
addon goes from 18,353 to **19,549 intentions** and from 44,059 to **46,913 texts per language**.

- **Added: combat lines.** 126 `attack` (`attack.w15.<cry|wit|focus|grim>.NNN`, 295 texts, `base_spells`): the
  moment of acting, with no means (no blade, arrow, bolt, element, spell), no range and no kind of foe; 68 `threat`
  (`threat.w15.<cold|loud|wry>.NNN`, 170 texts, `base_combat`), said aloud by the manual command. Never the everyday
  register.
- **Added: 105 griefs for an ally** (`ally_death.w15.<mourn|steel|vow|small>.NNN`, 260 texts, `base_relations`,
  `grief = "ally"`), all in the inner voice as ADR 0046 requires and tagged `topic:death`: no claim of how the ally
  died, how well they were known or where; Italian never genders them.
- **Added: 96 recognitions of a listed player** (`relation_player.w15.<bond|edge|time|tie>.NNN`, 228 texts,
  `base_relations`), each on one selector of the existing lines (`relation`, `feeling`, `relDaysSince`, `relMetHere`,
  `relShared`, `isKnown`) and claiming nothing beyond it; all in the inner voice, so a recognition stays private;
  the two lines of a beloved carry `topic:romance`.
- **Added: the world.** 87 `weather_change` (207 texts, `indoors = false`) that never name the new weather or the old;
  15 `travel` (36 texts: 8 hearthstone lines, 7 true of any travel spell); 52 `rest_enter` (127 texts: an inn, an
  outdoor resting place, or both); 47 `levelup` (115 texts, true at any level from 2 to 60); 58 `landmark` (144 texts,
  never the kind of place); 62 `quest_progress` (150 texts, half one step further, half ready to turn in).
- **Added: 156 generic buff lines** (`buff.w15.<family>.NNN`, 379 texts, `base_spells`) in the two halves of ADR
  0055: **98 on oneself** (`castOnSelf = true`: readiness, never the means or the class) and **58 on someone else**
  (`castOnSelf = false`, never who they are; the 37 that speak to them write `hasTarget` and `friendly`); and **59
  resurrections** of a companion (`rezother.w15.<call|vigil>.NNN`, 141 texts; Revive Pet and the soulstone excluded as
  W06 did, the 26 that speak to the one raised write `hasTarget`).
- **Added: 77 ends of a boss fight** (`encounter_end.w15.<won|lost|after>.NNN`, 180 texts, `base_context`): 38 after
  a win, 39 after a wipe; the 21 that speak of the group write `group = { "party", "raid" }`; never what the boss was
  or what the place looks like.
- **Added: people.** 83 story-arc beats (`arc_open.w15.<arc>.NNN` 53, `arc_step.w15.<arc>.NNN` 30, 199 texts,
  `base_arcs`) over the five arcs, every choice of every step (every variant of a familiar face names the NPC); 58 `other_action` (123 texts, `base_context`: a duel,
  an invitation, a trade, an emote, a quest just accepted); 12 merchant dialogue lines (`npcd.merchant.<wares|news|bye|
  thanks>.w15.NNN`, 25 texts, `base_dialogues`); 24 `thanks` and 11 `farewell` (75 texts, `base_social`).
- **Short lines in a fight.** Every rule of `attack`, `threat`, `buff`, `rezother`, `ally_death` and
  `encounter_end` has a variant of 80 bytes or less in both languages (ADR 0056).
- **Generic means true for everyone.** No place, sky, hour, weather, season, race, class, faction, level or invented
  past, and nothing a Forsaken's body cannot do. Italian agreement uses whole-word forms.
- **The gap after W15** (per language): soft and strict need met (gap **0**); random need 276,398, gap **231,729**
  (was 234,298). **80 waves** left (the next is the first row of WAVES.md: the generic `pet_call`, `pet_dismiss` and
  the other small generic pools).
- **Measured.** `run_tests` M2: pick 53.9 → **56.8** thousand Lua instructions (p95 85.5 → 88.3; reference 42.7, fails
  at 64.1). `bench_scale` (every line loaded): memory 36.6 → 37.3 MB, bytes per synthetic rule at 10,000 rules
  1,274 → 1,298, at 50,000 rules 1,178 → 1,199, pick 30.5 → 31.6 thousand Lua instructions (p95 64.7 → 65.0).
  `bench_trial --long 20` over seeds 1-5 (main → W15): first exact repetition orc 7.3 → 7.4 h, troll 7.7 → 7.4 h,
  human 7.5 → 8.1 h; repeated share orc 3.6% → 3.7%, troll 3.3% → 3.9%, human 3.6% → 3.7%. No W15 line repeats in the
  20-hour runs looked at (seed 4, all three characters): the first repetitions are the zones' own speak-key lines
  (`dur.muse.*`, `elw.muse.*`, as #270), which this wave does not touch.
- **Tests:** counts: base intentions 19506, lines loaded 19513, `base_combat` 2064, `base_context` 764, `base_life`
  131, `base_arcs` 128 in `TestArcs` (135 in the archive), `base_dialogues` 415, the companion's inner lines 226
  (`TestCompanion`). Made robust to pick order, with no floor loosened: `TestPlayers` judges a generic recognition
  line of a wave by the rule it already used for the race lines (its feeling, a relation that goes with it, an
  acquaintance, or none), and searches 1,000 picks (was 200) and 400 (was 150) in a pool that grew; `TestOtherPlace`
  accepts a W14 meeting line that fits every role for an innkeeper; `TestCompanion` accepts the hunter's own unhappy
  pet lines of W06.
- **Owner sample:** [docs/content/reviews/W15.md](docs/content/reviews/W15.md) (`cli sample --state review --share
  0.02`: 24 intentions).

### Content wave W14: the generic flights, wounds, heals and NPC meetings (issue #138)

The fourteenth content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need only. Its pools were the
first row of the table after W13: the generic `journey` (a flight taking off or landing, 511 texts per language),
`lowhp` (health just under 30%, 466), `heal` (1,285: 713 on oneself, 572 on someone else, ADR 0055) and `npc_meet`
(an NPC of a known role, 410). **1,138 intentions, 2,830 texts per language** (5,660 in both), written by twelve
parallel writer subagents (authors `ai-w14-<unit>`), one per theme so that the lines do not converge on the same
images, openings and closings, and passed through the archive (drafts, `cli dups --state draft` with no exact and no
near duplicate and no over-used opening or closing, submit, owner sample, approve, export; the round trip is an empty
diff). No literary piece, no invented saying and no `tier` field. The addon goes from 17,215 to **18,353 intentions**
and from 41,229 to **44,059 texts per language**.

- **Added: 210 generic flight lines** (`journey.w14.<up|down>.NNN`, 549 texts per language, `base_world`): the
  take-off and the first minutes aloft (`journey = "start", onFlight = true`), the landing and the first steps after
  (`journey = "arrival", onFlight = false`; 16 about a long flight with `journeyMin = 120`). None names the kind of
  mount (gryphon, wyvern, hippogryph or bat), the land below, the sky, the weather or the destination.
- **Added: 203 generic low-health lines** (`lowhp.w14.<grit|fade>.NNN`, 513 texts per language, `base_combat`):
  defiance and black humor, and the world narrowing, fear held down and quick thinking. None names a kind of foe, a
  weapon or a wound, or claims the outcome; 12 calls to companions write `group`. Never the everyday register.
- **Added: 548 generic heal lines** (`heal.w14.<family>.NNN`, 1,342 texts per language, `base_spells`), in the two
  halves of ADR 0055. **298 on oneself** (`castOnSelf = true`; the mending felt, the wit of patching oneself up, the
  resolve to go on) never name the means, so a bandage, a potion, a healthstone and a healing spell hear them alike,
  nor say how close the call was. **250 on someone else** (`castOnSelf = false`; tender words, gruff words, the
  healer's own thoughts) never say who the one healed is and never gender them in Italian; the 129 that speak to them
  or name `{target}` write `hasTarget` and `friendly`, and all of them exclude the bandage, the potion, the healthstone
  and Health Funnel as W06's did. No line names the spell or the class.
- **Added: 177 generic NPC meeting lines** (`npc_meet.w14.<shop|guide>.NNN`, 426 texts per language,
  `base_context`): the merchant, the banker, the innkeeper, the trainer, the quest giver and the flight master, 77 in
  the NPC's own voice. 168 write the role (`other.role`) and 9 fit every role. None asks the NPC's temperament, speech
  or goals, so the voice lines of ADR 0056 keep their share; none names a race, a faction or a place.
- **Short lines in a fight.** Every lowhp and heal rule has a variant of 80 bytes or less in both languages (ADR
  0056); 948 of the 1,026 lowhp variants and 2,217 of the 2,684 heal variants are short.
- **Generic means true for everyone.** No place, sky, hour, weather, season, race, class, faction, level or invented
  past, and nothing a Forsaken's body cannot do. Italian agreement uses whole-word forms.
- **The gap after W14** (per language): soft and strict need met (gap **0**); random need 276,398, gap **234,298**
  (was 236,970). **81 waves** left (the next is the first row of WAVES.md: the generic attack, ally_death,
  relation_player, weather_change, buff and other small generic pools).
- **Measured.** `run_tests` M2: pick 51.5 → **53.9** thousand Lua instructions (p95 89.7 → 85.5; reference 42.7, fails
  at 64.1). `bench_scale` (every line loaded): memory 35.7 → 36.6 MB, bytes per synthetic rule at 10,000 rules
  1,090 → 1,274, at 50,000 rules 1,181 → 1,178, pick 31.6 → 30.5 thousand Lua instructions (p95 65.8 → 64.7).
  `bench_trial --long 20` over seeds 1-5 (main → W14): first exact repetition orc 7.8 → 7.3 h, troll 7.5 → 7.7 h,
  human 9.4 → 7.5 h; repeated share orc 3.3% → 3.6%, troll 3.5% → 3.3%, human 2.9% → 3.6%. No W14 line repeats in the
  20-hour runs looked at (seed 5, all three characters): the first repetitions are the zones' own speak-key lines
  (`dur.muse.*`, `elw.muse.*`, as #270), which this wave does not touch.
- **Tests:** counts: base intentions 18310, lines loaded 18317, `base_combat` 1996, `base_context` 629.
- **Owner sample:** [docs/content/reviews/W14.md](docs/content/reviews/W14.md) (`cli sample --state review --share
  0.02`: 23 intentions).

### Content wave W13: the generic victories, quest turn-ins and subzone arrivals (issue #138)

The thirteenth content wave of [docs/content/WAVES.md](docs/content/WAVES.md), random need only. Its pools were the
first row of the table after W12: the generic `victory` (the end of a fight, 1,066 texts per language),
`quest_complete` (a quest just turned in, 903) and `subzone_enter` (a new subzone, 551). **1,122 intentions, 2,758
texts per language** (5,516 in both), written by twelve parallel writer subagents (authors `ai-w13-<unit>`), one per
theme so that the lines do not converge on the same images, openings and closings, and passed through the archive
(drafts, `cli dups --state draft` with no exact and no near duplicate and no over-used opening or closing, submit,
owner sample, approve, export; the round trip is an empty diff). No literary piece and no `tier` field. The addon goes
from 16,093 to **17,215 intentions** and from 38,471 to **41,229 texts per language**.

- **Added: 467 generic victory lines** (`victory.w13.<family>.NNN`, 1,177 texts per language, `base_combat`): the
  generic pool had 60 intentions. Five families: the stillness after a fight, wit, the weight of it (mortality and
  mercy), pride, and the tally (taking stock, tending scrapes, what next). None names a kind of foe, describes the
  body (the foe may have fled), says how hard the fight was, or names a weapon or a school of fighting. Every rule has
  a short variant (80 bytes or less, ADR 0056); 1,091 of the 1,177 variants are short. Nine in ten have no
  condition; the rest use `hpBelow` (a close call), `group` (a "we") or `elite`.
- **Added: 417 generic quest turn-in lines** (`quest_complete.w13.<family>.NNN`, 1,002 texts per language,
  `base_world`, `questJustCompleted = true` as the existing ones): the humor of the errand, its worth, the moment after
  and what comes next, and second thoughts. None names the quest giver, the reward or the task.
- **Added: 238 generic subzone arrival lines** (`subzone_enter.w13.<family>.NNN`, 579 texts per language,
  `base_world`, no condition): names and maps, arriving watchful, and the crossing itself. None names a place or its
  look, says who is there, or claims a first visit or a return. 220 of the 579 texts use `{subzone}`; the Italian
  never puts a preposition or an article before it.
- **Generic means true for everyone.** No place, sky, hour, weather, season, race, class, faction, level or invented
  past, and nothing a Forsaken's body cannot do. Italian agreement uses whole-word forms. Five invented sayings, each
  attributed to a voice and marked `invented_lore`.
- **The gap after W13** (per language): soft and strict need met (gap **0**); random need 276,398, gap **236,970**
  (was 239,490). **82 waves** left (the next is the first row of WAVES.md: the generic journey, lowhp, heal and
  npc_meet lines).
- **Measured.** `run_tests` M2: pick 55.1 → **51.5** thousand Lua instructions (p95 91.7 → 89.7; reference 42.7, fails
  at 64.1). `bench_scale` (every line loaded): memory 31.5 → 35.7 MB (the loaded rules pass 16,384 and the Lua tables
  double, as W11 foresaw), bytes per synthetic rule at 10,000 rules 1,233 → 1,090, at 50,000 rules 1,214 → 1,181,
  pick 30.7 → 31.6 thousand Lua instructions (p95 60.3 → 65.8). `bench_trial --long 20` over seeds 1-5 (main → W13):
  first exact repetition orc 7.7 → 7.8 h, troll 7.1 → 7.5 h, human 9.0 → 9.4 h; repeated share orc 3.9% → 3.3%, troll
  3.4% → 3.5%, human 3.4% → 2.9%. No W13 line repeats in the 20-hour runs looked at (seeds 1 and 4, all three
  characters).
- **Tests:** counts: base intentions 17172, lines loaded 17179, `base_combat` 1793. `TestDynamism` looks for a
  speak-key monologue for up to 20,000 picks instead of 3,000: with the generic muse pool of W12 one comes about once
  in 2,600 picks, so 3,000 failed about one run in five under any random stream (it failed on Linux CI here). The
  assertion is unchanged: a monologue still has to come.
- **Owner sample:** [docs/content/reviews/W13.md](docs/content/reviews/W13.md) (`cli sample --state review --share
  0.02`: 22 intentions).

### CI: more time for the Tests job

- **Changed:** the `Tests` job of `.github/workflows/ci.yml` may now run for 40 minutes instead of 20. The whole suite
  grows with every content wave: after W11 it took 12 minutes on a fast runner, and in W12 (#268) a slow runner needed
  19-20 minutes, so one run was cancelled during its cleanup after the suite had passed. ADR 0022 records the limit.

### Content wave W12: the generic thoughts and the first moment of a fight (issue #138)

The twelfth content wave of [docs/content/WAVES.md](docs/content/WAVES.md), the first of the random need only. Its
pools were the first row of the table after W11: the generic `muse` (the speak key, 1,466 texts per language) and the
generic `battle` (the start of a fight, 1,231). **1,263 intentions, 2,840 texts per language** (5,680 in both),
written by twelve parallel writer subagents (authors `ai-w12-<unit>`), one per theme so that the lines do not converge
on the same images, and passed through the archive (drafts, `cli dups --state draft` with no exact and no near
duplicate and no over-used opening or closing, submit, owner sample, approve, export; the round trip is an empty
diff). No literary piece and no `tier` field. The addon goes from 14,830 to **16,093 intentions** and from 35,631 to
**38,471 texts per language**.

- **Added: 702 generic thoughts of the speak key** (`muse.w12.<family>.NNN`, 1,551 texts per language;
  `base_monologues` for the inner voice and the character, `base_exploration` for the narrator), in seven families new
  to the pool: coin and value, food and drink, doubt and conscience, the small humor of the trade, rest and waiting,
  the work of the hands and the kit, and the sayings of Azeroth's peoples and trades (every saying is attributed to a
  voice and marked `invented_lore`).
- **Added: 561 generic battle lines** (`battle.w12.<family>.NNN`, 1,289 texts per language, `base_combat`): the generic
  battle pool had 67 intentions. Five families: cries and challenges, wit, grit, measure (reading the foe, footing,
  timing) and dread (fear and mortality at the edge of a fight). Every rule has a short variant (80 bytes or less,
  ADR 0056); almost every variant is short. None names a kind of foe, an outcome, a weapon or a school of fighting.
- **Generic means true for everyone.** No place, sky, hour, weather, season, race, class, faction, level or invented
  past, and nothing a Forsaken's body cannot do (no breath, heartbeat, sweat or blush). Nine in ten lines have no
  condition at all; the rest are calm narrator gestures (`combat = false`, `mounted = false`) or, in battle, the
  non-layer conditions the existing lines use (`hasTarget`, `elite`, `targetStronger`, `targetWeaker`, `group`).
  Italian agreement uses whole-word forms (`{g:contento|contenta}`).
- **The gap after W12** (per language): soft need 8,947, gap **0**; strict need 29,536, gap **0**; random need
  276,398, gap **239,490** (was 242,187). **83 waves** left (the next is the first row of WAVES.md: the generic
  victory, quest_complete and subzone_enter lines).
- **Measured.** `run_tests` M2: pick 53.9 → 55.1 thousand Lua instructions (p95 81.9 → 91.7; reference 42.7, fails at
  64.1). `bench_scale` (every line loaded): memory 30.8 → 31.5 MB, pick 30.7 → 30.7 thousand Lua instructions (p95
  57.8 → 60.3). `bench_trial --long 20` over seeds 1-5 (main → W12): first exact repetition orc 9.0 → 7.7 h, troll
  8.5 → 7.1 h, human 8.5 → 9.0 h; repeated share orc 3.5% → 3.9%, troll 3.9% → 3.4%, human 3.2% → 3.4%. In both
  the first repetitions of the orc and the troll are Durotar's own speak-key lines (`dur.muse.*`), which this wave
  does not touch; no W12 line repeats in their 20 hours.
- **Tests:** counts: base intentions 16050, lines loaded 16057, `base_combat` 1326.
- **Owner sample:** [docs/content/reviews/W12.md](docs/content/reviews/W12.md) (`cli sample --state review --share
  0.02`: 25 intentions).

### Content wave W11: the raids, the battlegrounds, the last endgame pools and the speak key (issue #138)

The eleventh content wave of [docs/content/WAVES.md](docs/content/WAVES.md). Its pools were the first row of the table
after W10: the last strict pools (the endgame zones Silithus for the Horde, Un'Goro Crater, Western Plaguelands and
Felwood, the raids and the battlegrounds, 684 texts per language), then the random need of the generic `muse` (2,316).
**1,287 intentions, 3,080 texts per language** (6,160 in both), written by twelve parallel writer subagents (authors
`ai-w11-<unit>`) and passed through the archive (drafts, `cli dups --state draft` with no exact and no near duplicate,
submit, owner sample, approve, export; the round trip is an empty diff). No literary piece and no `tier` field. The
addon goes from 13,543 to **14,830 intentions** and from 32,551 to **35,631 texts per language**.

- **Added: the last endgame pools.** Silithus (Horde) and Un'Goro Crater for both sides (55 intentions), Western
  Plaguelands and Felwood for both sides (78), in the regional pack of their area (`sil.h.*`, `ung.a.*`, `wpl.h.*`,
  `fel.a.*`... `.w11.NNN`). `subzone_enter` lines name only subzones that are not landmarks.
- **Added: the raids and the battlegrounds.** Molten Core, Blackwing Lair and Onyxia's Lair (63 intentions); Zul'Gurub,
  the Temple and the Ruins of Ahn'Qiraj and Naxxramas (43); Arathi Basin, Warsong Gulch and Alterac Valley (73), in
  `eastern_dungeons` and `kalimdor_dungeons`. No line takes a side; lines that speak of the others write
  `group = "raid"`. No boss dialogue is quoted; Onyxia's mortal guise at court and the Zandalar's and the Cenarion
  Circle's tales stay rumors told by a voice. Every combat rule has a short variant (80 bytes or less, ADR 0056).
- **Added: 975 generic thoughts of the speak key** (`muse.w11.<family>.NNN`, `base_monologues` for the inner voice and
  the character, `base_exploration` for the narrator), in seven families (the road, the body and the trade, memory and
  home, the world's history, other people, wonder, and the spoken remarks and gestures). They hold for every character
  anywhere at any level: no place, no sky, no race, class, faction or invented past, and nothing a Forsaken's body
  cannot do. Four in five have no condition at all.
- **The gap after W11** (per language): soft need 8,947, gap **0**; strict need 29,536, gap **0** (was 684): **the
  strict need is met**; random need 276,398, gap **242,187** (was 245,267). **84 waves** left (the next is the first
  row of WAVES.md: the generic thoughts and battle lines).
- **Measured.** `bench_scale` (every line loaded): memory 28.6 → 30.8 MB, pick 30.7 → 30.7 thousand Lua instructions
  (p95 58.6 → 57.8). `bench_trial --long 20` over three seeds: first exact repetition orc 7.3 → 8.5 h, troll 6.9 →
  8.4 h, human 8.9 → 8.8 h; repeated share down for all three. `run_tests` M2: pick 53.9 thousand Lua instructions.
- **Changed: the memory-per-rule projection of `run_tests` is amortized.** It measured the memory of 2,000 synthetic
  rules over the archive, and that memory also held a Lua table doubling whenever the archive plus those rules crossed
  a power of two (16,384 entries): main gave 2,351 B, W11 2,931 B, from the doubling alone. The check keeps its
  2,500 B floor but now measures the cost per rule between 2,000 and 6,000 synthetic rules, a span that spreads a
  doubling over 4,000 rules (main 1,601 B, W11 1,015 B). It must stay a span: the next doubling comes near 32,768
  entries.
- **Tests:** `Tests/run_tests.py` passes (TUTTI I CONTROLLI SUPERATI). Counts: base intentions 14787, lines loaded
  14794; the combat, context, life and dialogue packs are unchanged. The coverage check of `check_archive.py` asked
  for a threshold no cell reaches with `k = 1000`, but the generic `muse` cell now has 1,178 intentions: it uses `k = 10 ** 9`.
- **Owner sample:** [docs/content/reviews/W11.md](docs/content/reviews/W11.md) (`cli sample --state review --share
  0.02`: 26 intentions).

### Content wave W10: the factions, the moods, the hours, the weather and the endgame places (issue #138)

The tenth content wave of [docs/content/WAVES.md](docs/content/WAVES.md). Its pools were the first row of the table
after W09: the strict need of the factions, the zone moods, the times of day, the weather, the creature types, level 60
and the contested, dungeon and endgame zones still short (2,504 texts per language). **1,093 intentions, 2,571 texts
per language** (5,142 in both), written by twelve parallel writer subagents (authors `ai-w10-<unit>`) and passed through
the archive (drafts, `cli dups --state draft` with no exact and no near duplicate, submit, owner sample, approve,
export; the round trip is an empty diff). No literary piece and no `tier` field. The addon goes from 12,450 to
**13,543 intentions** and from 29,980 to **32,551 texts per language**.

- **Added: the layers between the place and the character.** The Alliance and the Horde (`faction.<faction>.<event>.w10.NNN`,
  112 and 109 intentions: thoughts, meetings, relations, greetings and prayers that hold for every people of the side,
  anywhere, and what innkeepers, merchants, guards, flight masters and trainers say to a member of it); the twelve zone
  moods (77, `mood.<mood>.*`); the four times of day (68, `time.<time>.*`); the six kinds of weather (61,
  `weather.<weather>.*`, with no time claim: a clear sky may be noon or midnight); the eight creature types fought (87,
  `ctype.<type>.*`); level 60 (68, `band.b60.*`). They go to the base pack of their event family; the two returns are
  `mem.ret.weather.clear.w10.*`.
- **Added: places.** The Horde and Alliance pools of Stranglethorn Vale and Dustwallow Marsh and the Alliance pools of
  Azshara and Searing Gorge (126 intentions); Uldaman, Blackrock Spire and Blackrock Depths (79) and Stratholme,
  Scholomance and Dire Maul (89), with won and wiped encounters; the endgame zones Burning Steppes and Eastern
  Plaguelands for both factions (117), Winterspring for both and the Alliance side of Silithus (100). They go to the
  regional pack of their area.
- **Every combat rule has a short variant** (80 bytes or less), so it keeps its share in battlegrounds, arenas and boss
  fights (ADR 0056). No boss dialogue is quoted; the culling of Stratholme, Balnazzar behind the Grand Crusader and the
  black dragons at Stormwind's court stay rumors told by a voice.
- **The gap after W10** (per language): soft need 8,947, gap **0**; strict need 29,536, gap **684** (was 3,188);
  random need 276,398, gap **245,267** (was 247,838). **85 waves** left (the next is the first row of WAVES.md: the
  last strict pools of the endgame zones, then the raids and the battlegrounds).
- **Measured.** `bench_scale` (every line loaded): memory 27.4 → 28.6 MB, pick 30.4 → 30.7 thousand Lua instructions
  (p95 58.2 → 58.6). `run_tests` M2: pick 47.8 thousand Lua instructions (reference 42.7; W09 reported 50.8).
- **Tests:** `Tests/run_tests.py` passes (TUTTI I CONTROLLI SUPERATI). Counts: base intentions 13500, lines loaded
  13507, `base_combat` 765, `base_context` 452, `base_life` 84, `base_dialogues` 403. `TestNPCAlive` compares the gruff
  and the jovial innkeeper's voices without the lines said to the character's faction, as it already did for the lines
  said to the character's race: any NPC of the role may say them.
- **Owner sample:** [docs/content/reviews/W10.md](docs/content/reviews/W10.md) (`cli sample --state review --share
  0.02`: 22 intentions).

### Interface mockups for every case

- **Added:** the `assets/` folder: one illustrative mockup PNG for every case of the interface (98 images), with an index, [assets/README.md](assets/README.md), that shows a thumbnail and a one-line caption for each. Beyond the windows of the wiki mockups, it draws the narrator box in each prose depth, the narrator, character and NPC voices and every first-run step in Italian, each of the five settings sections, and the chat output of `/au place`, `/au who`, `/au packs`, `/au stats` with `/au validate`, and the setting commands (captured from the addon itself). They are mockups built from the addon code, not in-game screenshots, on original backgrounds.
- **Added:** `tools/build_assets.py` regenerates the folder after a change to the interface, with the toolkit of `docs/design/mockups/tools/` and a headless Chromium browser.
- **Docs:** the README (EN and IT) and the wiki page *Interface Tour* link the folder.
- **Added:** `assets/curseforge/`: fourteen of the mockups, without the "CURRENT" badge, in the order of a short tour for the CurseForge gallery. Its README has the title and the description to paste for each image, in English and Italian (each description at most 256 characters, the limit of CurseForge; the build stops on a longer one), and a line for the project description saying the images are mockups.

### Release tooling

- **Added:** `tools/package_release.py` builds `build/AzerothUnspoken-<version>.zip` from a tag or commit. The zip holds every addon folder (`AzerothUnspoken` and each `AzerothUnspoken_*` folder with its own `.toc`) and only the files git tracks. The version comes from the `.toc`.
- **Docs:** the README (EN and IT) and the wiki page *Installation and Updating* now point to the Releases page.

## [0.1.0] - 2026-11-08

The first tagged release: a development preview of the whole addon, with about 30,000 lines per language after content wave W09. It has not been played through in game yet: the G1 checklist is still the owner's to run. Everything below was built during development, step by step.

### Content wave W09: the troll, the Forsaken, the orc and the gnome (issue #138)

The ninth content wave of [docs/content/WAVES.md](docs/content/WAVES.md). Its pools were the first row of the table
after W08: the strict need of the troll, the undead (Forsaken), the orc and the gnome (2,633 texts per language).
**1,121 intentions, 2,728 texts per language** (5,456 in both), written by eleven parallel writer subagents (authors
`ai-w09-<unit>`) and passed through the archive (drafts, `cli dups --state draft` with no exact and no near duplicate,
submit, owner sample, approve, export; the round trip is an empty diff). No literary piece and no `tier` field. The
addon goes from 11,329 to **12,450 intentions** and from 27,252 to **29,980 texts per language**.

- **Added: four races**, every event of the race's strict need (`race.<race>.<event>.w09.NNN`; the returns are
  `mem.ret.<race>.w09.001`): the troll 277 intentions, 699 texts per language; the Forsaken 302 and 704; the orc 286
  and 681; the gnome 256 and 644. The lines go to the base pack of their event family as in W08 (`base_exploration`,
  `base_world`, `base_combat`, `base_spells`, `base_context`, `base_relations`, `base_social`, `base_life`,
  `base_memory`, and `base_dialogues` for what an innkeeper, merchant, guard, flight master or trainer says to a
  character of that race). Every race line writes `race` at the top level (ADR 0053) and holds for every class of the
  race in Classic, both sexes, any level and any place; no family or past is invented for the character, and the
  sayings of a people go to a voice (39 intentions are `invented_lore` with an `attribution`).
- **The Forsaken body.** A Forsaken line never breathes, sweats or has a heartbeat: the lines speak of cold flesh,
  stitches, a loose jaw, a will that is its own, and say "no breath to hold" where a living race would catch its
  breath. Every Forsaken was alive once in Lordaeron; no line gives the character a particular past life.
- **The two halves of a heal and a buff** (ADR 0055). Every troll, Forsaken and gnome heal and buff line writes
  `castOnSelf`; lines on oneself name no spell except the few that write the gesture (bandage, potion, healthstone).
  Lines to someone else hold for every healer of the race: a Forsaken's and an orc's write `not` the warlock's Health
  Funnel, and a few of them speak of the demon itself with `spell = "health funnel"`; a gnome has no healer, so its
  only lines to someone else are the warlock's funnel into its demon. The orc's `buff` pool is not split: its lines
  write no `castOnSelf` and hold both for a buff on oneself and on a friend.
- **The gap after W09** (per language): soft need 8,947, gap **0**; strict need 29,536, gap **3,188** (was 5,821);
  random need 276,398, gap **247,838** (was 250,566). **86 waves** left (the next is the first row of WAVES.md: the
  strict need of the factions, the moods and the other layers).
- **Measured.** `bench_scale` (every line loaded): memory 26.5 → 27.3 MB, pick 29.3 → 30.0 thousand Lua instructions
  (p95 55.1 → 57.6). `bench_trial --long 20` over seeds 1, 2 and 3: the human paladin unchanged; the orc warrior
  (its race pools now speak more) repeats 5.8 → 5.2%, 5.0 → 5.8%, 5.4 → 4.1% (first exact repetition 7.17 → 5.52 h,
  6.33 → 7.35 h, 8.26 → 8.51 h); the troll mage 4.3 → 6.5%, 6.4 → 6.1%, 5.0 → 5.1% (first repetition 7.26 → 7.92 h,
  9.09 → 7.93 h, 9.43 → 9.18 h): single runs, the noise of the draws moves both ways. `run_tests` M2: pick 50.8
  thousand Lua instructions (reference 42.7; W08 reported 52.4).
- **Tests:** `Tests/run_tests.py` passes (TUTTI I CONTROLLI SUPERATI). Counts: base intentions 12407, lines loaded
  12414, `base_combat` 668, `base_context` 395, `base_life` 82, `base_dialogues` 361. The test character is an orc
  warrior, so its new race lines now compete in five tests that listed the expected lines by id; each now also
  accepts a line of the character's race whose conditions fit (a recognition line for a known player or NPC, a line of
  the same feeling or relation, an orc line to an innkeeper), and the voices of the gruff and the jovial innkeeper are
  compared without the lines said to the character's race, which any NPC of the role may say. The boss victory check
  of `TestOtherPlace` accepts any line written for a won encounter (pick order). A Forsaken line that named Northrend
  (outside the era of Forever) now names the Lich King, and five orc battle variants were shortened so that
  battleground fights keep speaking short lines.
- **Owner sample:** [docs/content/reviews/W09.md](docs/content/reviews/W09.md) (`cli sample --state review --share
  0.02`: 22 intentions).

### Validator: a word inside a proper name is not a weather or time claim (W08 engine finding)

- **Fixed:** the weather and time-of-day warnings (#92, #162) matched a word inside a proper name. "Night" matched in
  "night elf" and "elfo della notte", "thunder" in "Thunder Bluff", and "dawn" in "Argent Dawn". A night elf or tauren
  line in an event that describes the surroundings got a warning as if it claimed the night or a storm, and the W08
  writers worked around it ("kaldorei", "the bluff").
  - `Validator.PROPER_NAMES` lists these names per language. The client names stay English in Italian lines too.
  - `Validator.MaskNames` blanks them out before `WeatherWord` and `TimeWord` read the text.
  - A real word next to a name is still found: "Thunder rolls over Thunder Bluff".
- **Fixed:** the American spelling test of the content read "grey" inside "Greymane", so a line naming the Greymane
  Wall failed. The name is now skipped.
- **Tests:** `TestValidator` covers the names in English and Italian, and a real time or weather word next to one.

### C0i: pool shares, the NPC's voice and the short lines in battle (issue #138, W09 engine finding)

Content wave W09 (#261) made two statistical tests fail on Linux. Both shares were falling as the archive grows, so the
engine now holds them as shares. Details in [ADR 0056](docs/adr/0056-pool-shares-the-npc-voice-and-short-lines-in-battle.md).

- **Added: pool shares** (`Engine:SetPoolShare`). A system says that some candidates keep a share of the picks in a
  context.
  - Before the tiers, `Engine.SharePool` keeps only those candidates with that probability, when there is one of them
    outside the anti-repetition window and another candidate.
  - The narrowed pool has a window of its own size, so three lines among forty can still reach their share.
  - The bounded pick (ADR 0052) samples the preferred rules of each tier apart (`Engine.SplitShare`, kept per group
    like the tiers), so a few of them beside thousands of others are always seen.
- **Fixed: the NPC's voice.** A gruff innkeeper spoke as herself in 43% of her openings on `main` and 37% with W09's
  orc lines; with sixty more innkeeper lines, 9%.
  - In a dialogue the lines whose `other` asks the NPC's `npcID`, `name`, `temperament`, `morality`, `goals` or `speech`
    now keep `NPCAlive.VOICE_SHARE` (0.6) of the picks.
  - The lines of the role, of the character's race, class and faction and of the zone share the rest.
  - Gryshka: 0.67 on `main`, 0.66 with W09, never the same line twice in a row.
- **Fixed: short lines in battle.** In a battleground, an arena or a boss fight a rule with a short and a long variant
  was weighed as short and could then say the long one: 14% of the picks in Arathi Basin.
  - The lines with a variant of at most 80 bytes now keep `Place.SHORT_SHARE` (0.85) of the picks there.
  - Such a line says a short variant (`Engine:SetVariantPreference`).
  - The short share is 0.99 on `main` and with W09 (it was 0.83 and 0.81).
  - A rule with no texts of its own (a monologue, stanzas) no longer counts as short.
- **Tests:** `TestOtherPlace` and `TestNPCAlive` keep their floors (45 of 60, 0.4).
  - New tests add three hundred long battle lines and sixty innkeeper lines of the role and of the orc race. The shares
    hold, a mixed rule says only its short variant in a battleground, and no voice line comes twice in a row.
  - Checked on W09's content under 12 random seeds: every run passes.
- **Tools:** `Tests/bench_scale.py --battle` makes every pick of the projection in a battleground, where the share of
  the short lines works.
- **Cost:** in a battleground the two parts of a tier share the sample's budget by their share
  (`Engine.SAMPLE_PART_MIN`). A pick there costs 47.2 thousand Lua instructions at 270,000 texts by area (45.5 on
  `main`), 42.4 at 50,000 entries (41.1). The open world costs +1.6%. Memory after the picks is +0.3 MB.

### Content wave W08: the dwarf, the tauren, the night elf and the human (issue #138)

The eighth content wave of [docs/content/WAVES.md](docs/content/WAVES.md). Its pools were the first row of the table
after W07: the strict need of the rogue, the priest and the mage leftovers and of the dwarf, the tauren, the night elf
and the human (2,926 texts per language). **1,259 intentions, 3,039 texts per language** (6,078 in both), written by
twelve parallel writer subagents (authors `ai-w08-<unit>`) and passed through the archive (drafts, `cli dups --state
draft` with no exact and no near duplicate, submit, owner sample, approve, export; the round trip is an empty diff). No
literary piece and no `tier` field. The addon goes from 10,070 to **11,329 intentions** and from 24,213 to **27,252
texts per language**.

- **Added: four races**, every event of the race's strict need (`race.<race>.<event>.w08.NNN`): the dwarf 291
  intentions, 701 texts per language; the tauren 281 and 688; the night elf 288 and 699; the human 305 and 709. The
  lines go to the base pack of their event family: muse, subzone and landmark in `base_exploration`; quests, flights,
  rest and reputation in `base_world`; the fight in `base_combat`; heal, buff, attack, resurrection of a companion and
  the hearthstone in `base_spells`; NPC meetings and other players' actions in `base_context`; relations in
  `base_relations`; the manual commands in `base_social`; level-up in `base_life`; a return in `base_memory`; and
  what an innkeeper, merchant, guard, flight master or trainer says to a character of that race in `base_dialogues`
  (speaker `npc`, any NPC of the role, anywhere). Every race line writes `race` at the top level (ADR 0053) and holds
  for every class of the race in Classic, both sexes, any level and any place: no named weapon kind or spell in a
  fight line (a tauren or night elf druid may be in bear form), no family or past invented for the character, sayings
  of a people attributed to a voice (49 intentions are `invented_lore` with an `attribution`).
- **The two halves of a heal and a buff** (ADR 0055): every race heal and buff line writes `castOnSelf`. Lines on
  oneself name no spell, no Light and no prayer (a race heals itself with potions, bandages and healthstones as well),
  except the few that write the gesture (`spellKind = "bandage"`, `spell = "potion"` or `"healthstone"`). Lines to
  the one healed name only what every healer of the race shares: the Light for a dwarf and a human, Elune or plain
  care for a night elf, the Earth Mother for a tauren. Every human line to someone else writes `not` the warlock's
  Health Funnel, which goes to its demon.
- **Added: the rogue, priest and mage leftovers**, in `base_classes` (`cls.<class>.<event>.w08.NNN`): the rogue 42
  intentions, 114 texts per language (low health, abilities, threats, quests, social commands); the priest 14 and 35
  (heal and buff on oneself); the mage 38 and 93 (potions, bandages and healthstones, Arcane Intellect on oneself,
  abilities, threats, quests, social commands).
- **The gap after W08** (per language): soft need 8,947, gap **0**; strict need 29,536, gap **5,821** (was 8,747);
  random need 276,398, gap **250,566** (was 253,605). **87 waves** left (the next is the first row of WAVES.md: the
  strict need of the troll, the undead, the orc and the gnome).
- **Measured.** `bench_scale --sizes 0` (every line loaded): memory 25.4 → 26.4 MB, pick 29.3 → 29.3 thousand Lua
  instructions (p95 55.1 → 55.1). `bench_trial --long 20` over seeds 1, 2 and 3: the orc warrior unchanged; the human
  paladin repeats less (repeats 6.0 → 4.7%, 6.8 → 6.3%, 4.0 → 3.8%; first exact repetition 6.34 → 8.34 h, 7.00 →
  7.34 h, 9.85 → 5.90 h, the noise of single runs); the troll mage (its mage pools) 6.5 → 4.3%, 4.2 → 6.4%, 6.7 →
  5.0% (first repetition 7.26 → 7.26 h, 11.84 → 9.09 h, 7.59 → 9.43 h). `run_tests` M2: pick 52.4 thousand Lua
  instructions (reference 42.7; W07 reported 50.2), CPU 0.67 ms.
- **Tests:** `Tests/run_tests.py` passes (TUTTI I CONTROLLI SUPERATI); counts only: base intentions 11286, lines loaded
  11293, `base_classes` 3430, `base_combat` 483, `base_context` 279, `base_life` 75, `base_dialogues` 277 in the archive.
  The four race return lines are named `mem.ret.<race>.w08.001`, as the memory test asks of every `memory_return` line.
- **Docs:** the owner's review sheet of the wave, [docs/content/reviews/W08.md](docs/content/reviews/W08.md) (25
  intentions, 2%); NEED.md, need.json and the WAVES.md table regenerated; the codec dictionaries rebuilt; ROADMAP,
  README counts, wiki Phrase Packs.
- **Known limits:** the validator's warning words match inside two proper names: "night" in "night elf" / "elfo della
  notte" (a time word) and "thunder" in "Thunder Bluff" (a weather word). In the events that describe the
  surroundings, a line not bound to a place that names them is warned, so the writers said "kaldorei", "my people"
  and "the bluff" there instead. The Italian names of some `spell` conditions of the rogue's and the mage's abilities
  are the writer's best guess; on the English client of WoW Forever only the English name matters.

### Content wave W07: the shaman, the paladin and the druid, and a heal on oneself or on someone else (issue #138)

The seventh content wave of [docs/content/WAVES.md](docs/content/WAVES.md). Its pools were the first row of the table
after C0h ([ADR 0055](docs/adr/0055-a-cast-on-oneself-and-a-cast-on-someone-else.md)): the soft need of the healers'
and the races' heal and buff pools on oneself, the strict need of the generic `heal:self` and `buff:self` pools, and
the strict need of the shaman, the paladin and the druid: **1,121 intentions, 2,651 texts per language** (5,302 in
both), written by eleven parallel writer subagents (authors `ai-w07-<unit>`) and passed through the archive (drafts,
`cli dups --state draft` with no exact and no near duplicate, submit, owner sample, approve, export; the round trip is
an empty diff). No literary piece and no `tier` field. The addon goes from 8,949 to **10,070 intentions** and from
21,562 to **24,213 texts per language**.

- **Added: three classes**, in `base_classes` (`cls.<class>.<event>.w07.NNN`): the shaman 338 intentions, 814 texts per
  language (muse, quests, the fight, Healing Wave, Chain Heal and the Healing Stream Totem, Water Breathing, Ancestral
  Spirit); the paladin 399 and 936 (muse, quests, the fight, Holy Light, Flash of Light and Lay on Hands, the
  Blessings, Redemption); the druid 356 and 837 (muse, quests, the fight in every shape, Healing Touch, Rejuvenation,
  Regrowth and Tranquility, Mark of the Wild and Thorns, Rebirth). Every class line writes `class` at the top level
  ([ADR 0053](docs/adr/0053-lines-of-the-character-only.md)) and holds for every race the class can be in Classic: a
  shaman line may name the Horde but no race, a paladin line the Light and the Alliance but no race, a druid line
  neither faction nor race (no Elune, no Earth Mother); a druid's fight line holds in caster, bear and cat form; a line
  that names an ability or a totem element writes the level it is learned at (`levelMin`).
- **The two halves of a heal and a buff** (ADR 0055). Every heal and buff line of the wave writes `castOnSelf`: the
  lines to the one healed or blessed write `castOnSelf = false` (with `hasTarget` and `friendly` when they address
  them), the lines about one's own wound or one's own preparation `castOnSelf = true`; a self line that names the Light,
  the water, the spirits, nature or a spell also writes `not` a potion or a healthstone, and the few lines about a
  potion or a healthstone write that `spell`. No line of the wave counts in both halves.
- **Added: the generic and race lines on oneself**, in `base_spells`: 19 generic intentions (`heal.w07.NNN` 34 texts,
  `buff.w07.NNN` 12) and 9 race intentions (dwarf, tauren, night elf, troll and human, `race.<race>.heal|buff.w07.NNN`,
  18 texts), all `castOnSelf = true` and neutral about the gesture.
- **The gap after W07** (per language): soft need 8,947, gap **0** (was 25); strict need 29,536, gap **8,747** (was
  11,311); random need 276,398, gap **253,605** (was 256,256). **88 waves** left (the next is the first row of
  WAVES.md: the strict need of the rogue, the priest and the mage, and of the dwarf, tauren, night elf and human).
- **Measured.** `bench_scale --sizes 0` (every line loaded): memory 24.5 → 25.4 MB, pick 29.5 → 29.3 thousand Lua
  instructions (p95 54.7 → 55.1). `bench_trial --long 20`: the orc warrior and the troll mage unchanged; the human
  paladin, whose class pools now speak more, repeats less: over seeds 1, 2 and 3 its first exact repetition comes at
  6.34, 7.00 and 9.85 h (was 6.84, 6.59 and 4.82) and 6.0, 6.8 and 4.0% of its interventions are repeats (was 8.2, 9.7
  and 8.8). `run_tests` M2: pick 50.2 thousand Lua instructions (reference 42.7), CPU 0.65 ms.
- **Tests:** `Tests/run_tests.py` passes (TUTTI I CONTROLLI SUPERATI); counts only: base intentions 10027, lines loaded
  10034, `base_classes` 3336.
- **Docs:** the owner's review sheet of the wave, [docs/content/reviews/W07.md](docs/content/reviews/W07.md) (22
  intentions, 2%); NEED.md, need.json and the WAVES.md table regenerated; the codec dictionaries rebuilt; ROADMAP,
  README counts, wiki Phrase Packs.
- **Known limits:** the Italian names in some `spell` conditions (the paladin's and the shaman's spells, the druid's
  Moonfire, Starfire and Hurricane) are the writers' best guess; on the English client of WoW Forever only the English
  name matters. The paladin's Divine Shield is "Scudo Divino" on an Italian client, and "scudo" is on the Italian list
  of buff words: there it would fire `buff`, and the paladin's buff lines speak of blessings. What `UNIT_SPELLCAST_SENT`
  gives as the target of a warlock's Health Funnel is untested: if it is empty, the warlock's funnel counts as a cast
  on oneself and could pick a generic `heal:self` line (G1 checklist, section C0h).

### C0h: a cast on oneself and a cast on someone else (issue #138, ADR 0055)

Found by content wave W06 (PR #255): the heal lines that speak to the one being healed relied on a friend being
targeted (`hasTarget`, `friendly`), so a healing potion or a healthstone drunk with a friend targeted could say "Hold
still, {target}..." to the friend, and so could a heal the character cast on itself. Nothing told a cast on oneself from
a cast on someone else.

- **Added: the condition `castOnSelf`** (`true` / `false`). `Triggers.CastOnSelf` reads the target
  `UNIT_SPELLCAST_SENT` gave for the cast, as `NS.SELF_CASTS` already did for the bandage: no target (a potion, a
  healthstone) or the character's own name is a cast on oneself, any other name a cast on someone else. Every cast event
  carries it; the rule engine reads it as a special condition, and an unknown value (any other event) matches neither
  `true` nor `false`. `/au cast` sends the test cast to a friendly target if there is one. The validator knows it.
- **Changed: 78 lines get `castOnSelf = false`, no text changed.** The 48 `heal` and 20 `buff` lines that write
  `hasTarget` and `friendly` (among them the eleven W06 listed: `heal.05`, `heal.w04.001`, `rel.heal.unknown`, the
  dwarf, gnome, human and night elf `heal.001`, `cls.priest.heal.001`, the paladin's, druid's and shaman's `heal.003`),
  and the 10 relation heal lines (`rel.heal.*`), which speak to the target.
- **Changed: the need splits heal and buff by self and other** (`need_model.json`: `cast_on_self`, the share of each
  class's casts on itself, every one a hypothesis; `tools/archive/need.py`). A pool of `heal` or `buff` has a half on
  oneself (`heal:self`) and a half on someone else (`heal:other`); a line with `castOnSelf` counts in its half, one
  without it in both, shared by their firings. A pool never cast on someone else (a warrior's heal, a hunter's aspects)
  keeps the plain event. `cli need --wave` prints the condition of each half, and WAVES.md shows `castOnSelf` among the
  conditions of a wave.
- **The need** (per language): soft gap 0 → **25**, strict gap 11,191 → **11,311**, random gap 255,815 → **256,256**;
  **89 waves** as before. The lines to someone else no longer count for the casts on oneself. The first row of WAVES.md
  is still the next wave: the shaman, the paladin and the druid, their heal pools now in two halves.
- **Tests:** a potion or a healthstone with a friend targeted (priest, paladin, warrior, mage) and a heal or buff cast on
  oneself with a friend targeted never match or pick a line with `castOnSelf = false`; a heal or buff cast on the friend
  still matches them and says one; `/au cast` with and without a friendly target; the split of the need model (the
  shares, the halves, a line counted in both halves).
- **Docs:** ADR 0055, ARCHITECTURE.md, PACK_FORMAT.md (`castOnSelf`), the writing rules of WAVES.md, G1 checklist
  section C0h, wiki Settings, NEED.md, need.json and the WAVES.md table regenerated, ROADMAP.

### Content wave W06: the priest, the hunter, the warlock and the mage, and the heal lines of every gesture (issue #138)

The sixth content wave of [docs/content/WAVES.md](docs/content/WAVES.md). Its pools were the first row of the table
after C0g ([ADR 0054](docs/adr/0054-event-rates-per-class-and-the-gestures-a-class-makes-for-itself.md)): the soft need
of the healers' and the races' heal pools, the strict need of the generic `heal`, `buff` and `rezother` pools, and the
strict need of the priest, the hunter, the warlock and the mage (the mage up to the 3,000 texts of the wave):
**1,226 intentions, 3,058 texts per language** (6,116 in both), written by twelve parallel writer subagents (authors
`ai-w06-<unit>`) and passed through the archive (drafts, `cli dups --state draft` with no exact and no near duplicate,
submit, owner sample, approve, export; the round trip is an empty diff). No literary piece and no `tier` field. The
addon goes from 7,723 to **8,949 intentions** and from 18,504 to **21,562 texts per language**.

- **Added: four classes**, in `base_classes` (`cls.<class>.<event>.w06.NNN`): the priest 359 intentions, 923 texts per
  language (heal, buff, resurrection, muse, quests, the fight); the hunter 285 and 711 (muse, quests, the fight, the
  aspects, bandages and potions, Revive Pet, the companion's call, dismissal, mood, bond and loss); the warlock 278 and
  676 (muse, quests, the fight, Health Funnel, healthstones, the soulstone, the demon's call, dismissal and loss); the
  mage 220 and 563 (muse, quests, Arcane Intellect, Amplify and Dampen Magic, the fight). Every class line writes
  `class` at the top level ([ADR 0053](docs/adr/0053-lines-of-the-character-only.md)) and holds for every race the class
  can be in Classic: a priest line that names the Light writes `not = { race = "NightElf" }`, a line about a body that
  breathes or bleeds warm writes `not = { race = "Scourge" }`, a line about the companion writes `petKind`, and a line
  that names an ability writes the level it is learned at (`levelMin`).
- **Added: the healers' soft need and the heal lines of every gesture.** The paladin, the shaman and the druid get 26
  intentions (53 texts) of heal, buff and resurrection; the seven races with a soft gap 12 intentions (26 texts) of
  heal, in `base_spells` (`race.<race>.heal.w06.NNN`); the generic pools 46 intentions (`heal.w06.NNN` 96 texts,
  `buff.w06.NNN` 6, `rezother.w06.NNN` 4). Since ADR 0054 a heal fires on a healer's spell on anyone, on a potion or a
  healthstone, on a bandage on oneself and on a warlock's Health Funnel, so every line fits all of them or narrows
  itself: a line about one's own wound writes the gesture (`spell = { "potion", "pozione" }`, `spell = "healthstone"`,
  `spellKind = "bandage"`, `spell = "health funnel"`); a line to the one being healed writes `hasTarget`, `friendly`
  and `not` the self-only gestures; a healer's line that names a prayer or a spell writes `not` a potion or a
  healthstone; a generic resurrection line writes `not` Revive Pet and the soulstone; the rest are neutral.
- **Fixed at integration** (the combined check of every writer's files, and the sample read of each writer): one
  Italian warlock line that said "visits I never made" for "guests I never invited".
- **The gap after W06** (per language): soft need 8,950, gap **0** (was 96); strict need 29,482, gap **11,191** (was
  14,195); random need 275,957, gap **255,815** (was 258,873). **89 waves** left (the next is the first row of
  WAVES.md: the strict need of the shaman, the paladin, the druid and the rogue).
- **Measured.** `bench_scale --sizes 0` (every line loaded): memory 22.1 -> 24.4 MB, pick 29.1 -> 29.5 thousand Lua
  instructions (p95 53.3 -> 54.7); in the client only the character's own class lines are kept (ADR 0053).
  `bench_trial --long 20` (seed 1): the troll mage's first exact repetition 6.50 -> 7.26 h (repeated 6.4 -> 6.5%, with
  498 -> 522 interventions), the human paladin's 6.18 -> 6.84 h (7.9 -> 8.2%, 567 -> 583 interventions: its heals now
  speak more often), the orc warrior's unchanged.
- **Tests:** the counts of the base intentions, of the phrases of the validator, of the lines loaded, of `base_classes`
  and of the companion's lines (63 -> 121).
- **Docs:** the owner's review sheet of the wave, [docs/content/reviews/W06.md](docs/content/reviews/W06.md) (25
  intentions, 2%); NEED.md, need.json and the WAVES.md table regenerated; the codec dictionaries rebuilt; ROADMAP,
  README counts, wiki Phrase Packs.
- **Known limits:** the Italian names in some `spell` conditions (aspects, Amplify and Dampen Magic, Shadow
  Protection, Holy Fire, the warlock's spells) are the writers' best guess; on the English client of WoW Forever only
  the English name matters. A heal line to the one being healed (`hasTarget`, `friendly`) can still speak when a healer
  heals itself while a friend is targeted: no condition tells a cast on oneself from a cast on another.

### C0g: event rates per class, and the gestures a class makes for itself (issue #138, ADR 0054)

Found by content wave W05 (PR #253): the need model gave every class the event rates of a three-character mix, but
`heal`, `buff` and `rezother` fire only on the character's own casts of the spells `Data/Vocabulary.lua` classifies, so
the warrior and the rogue could hardly be heard on the `buff` and `heal` lines W05 wrote for them, and the warrior, the
rogue and the mage had `rezother` pools they can never fire.

- **Added: three spell kinds** in `Data/Vocabulary.lua` (English and Italian names): `bandage` (First Aid), `weapon`
  (the five poisons by their full name, sharpening stones, weightstones) and `aspect` (a hunter's aspects).
- **Added: `NS.SELF_CASTS`** in `Systems/Triggers.lua` (`Triggers:SelfCastEvent`): a bandage on oneself fires `heal`
  for a warrior, rogue, hunter or mage (on someone else it stays silent). Out of combat, Battle Shout fires `buff` for
  the warrior, a poison or a stone fires it for the rogue, and an aspect for the hunter. When a gesture does not apply,
  nothing changes: Battle Shout in combat keeps its shout attack lines.
- **Changed:** the element of a bandage or a weapon preparation is `physical`, not the class's: a paladin's bandage
  never picks a line of the Light.
- **Changed: 71 lines get a condition, no text changed.** 26 `heal` lines get `["not"] = { spellKind = "bandage" }`:
  those that speak to someone else, of light or of a spell. 20 generic and race `buff` lines get the condition on the
  new gestures: those about a gift to someone else or a sign in the air. 6 warrior and 19 rogue `buff` lines that read
  as a buff received from someone else get it on Battle Shout or on a weapon preparation. Those 25 lines wait for a
  trigger on buffs cast by others (a follow-up).
- **Changed: the need model is per class** (`need_model.json`: `class_rates`; `tools/archive/need.py`): the factor of
  each class on `heal`, `buff` and `rezother`; 0 = the class cannot fire the event, so it has no pool. A class pool
  fires at its factor, and every other pool at the largest factor of the race's classes. The healers heal at 3 times
  the old mix rate (the measured paladin); the warrior and rogue at 0.5. No warrior, rogue or mage raises the dead.
- **Fixed:** the last wave of the plan joined the one before it even past the maximum of 3,000 texts.
- **The need** (per language): strict 28,938 → **29,482**, gap 13,476 → **14,195**; soft 8,893 → 8,950, gap 0 →
  **96** (the healers' heal pools); random 270,686 → **275,957**, gap 253,580 → **258,873**; waves 88 → **90**. The
  total grows because the old mix gave a healer a third of the heals it fires. Strict need per event: `heal` 1,000 →
  1,707, `buff` 667 → 506, `rezother` 167 → 165. The class waves: Hunter, Warlock and Mage need less, Priest, Paladin,
  Druid and Shaman more (ADR 0054 has the table).
- **Tests:** the new kinds and their Italian names (`Cure Poison` is no weapon preparation), the events every class
  fires on each gesture, in and out of combat, on itself and on someone else; that a conditioned line is never picked
  on a bandage or on Battle Shout, and still is on a buff spell; the class factors of the model, the priest's heal
  pool at six times the warrior's, no `rezother` pool for the warrior, rogue and mage, no `buff` need for a warrior
  that cannot buff, the generic heal pool at the healers' rate.
- **Docs:** ADR 0054, ARCHITECTURE.md, PACK_FORMAT.md (`spellKind`), G1 checklist section C0g, wiki The Narrator and
  Settings, NEED.md, need.json and the WAVES.md table regenerated, ROADMAP.

### Content wave W05: Ironforge, Darnassus, Thunder Bluff and Undercity, the warrior and the rogue (issue #138)

The fifth content wave of [docs/content/WAVES.md](docs/content/WAVES.md) (its pools were the first row of the table
after W04: the strict need of [ADR 0050](docs/adr/0050-need-model-near-duplicates-and-content-waves.md) for the four
capitals with the fewest lines, two texts of Stormwind City, and the first two classes, with the tiers mixed by share
of [ADR 0051](docs/adr/0051-tiers-mixed-by-share.md)): **1,335 intentions, 3,102 texts per language** (6,204 in both),
written by twelve parallel writer subagents (authors `ai-w05-<unit>`) and passed through the archive (drafts,
`cli dups --state draft` with no exact and no near duplicate, submit, owner sample, approve, export; the round trip is
an empty diff). No literary piece and no `tier` field. The addon goes from 6,388 to **7,723 intentions** and from
15,402 to **18,504 texts per language**.

- **Added: four capitals**, in their W01 packs, every event of the city (muse, quests, flights, rest, weather, the
  districts, greetings, prayers and toasts, reputation, the hours, and the first city lines of the NPC dialogues:
  `npcd_innkeeper_*`, `npcd_merchant_*`, `npcd_guard_*`, `npcd_trainer_*`, `npcd_flightmaster_*`): Ironforge
  (`eastern_ironforge`, `ifo.<event>.w05.NNN`, 188 intentions, 436 texts per language), Undercity (`eastern_undercity`,
  `und.`, 195 and 441), Darnassus (`kalimdor_darnassus`, `dar.`, 177 and 431) and Thunder Bluff
  (`kalimdor_thunderbluff`, `thb.`, 190 and 448); and two intentions of Stormwind City (`jest`, `pray`). A capital line
  never assumes a race (a gnome in Ironforge, a tauren in Undercity are as common as the city's own people): the few
  lines of "home" write `race`, the few of a visitor `not = { race }`.
- **Added: the warrior and the rogue**, in `base_classes` (`cls.warrior.<event>.w05.NNN`, `cls.rogue.<event>.w05.NNN`):
  the warrior 319 intentions, 743 texts per language (muse, battle, victory, attack, threat, heal, buff, low health,
  quests, a companion brought back, level, greetings, prayer, reputation); the rogue 264 intentions, 599 texts (muse,
  battle, victory, heal, buff, quests). Every class line writes `class` at the top level, as
  [ADR 0053](docs/adr/0053-lines-of-the-character-only.md) expects (only the character's own class is kept in
  memory); a line that names an ability learned after level 10 writes `levelMin`, no line names a talent, and a foe
  kind is named only with `ctype`.
- **Fixed at integration** (the combined check of every writer's files, and the sample read of each writer): two near
  pairs across writers (a rogue victory and a warrior quest line, a rogue and a warrior heal line), rewritten; the
  Italian "Forsaken" of the Thunder Bluff lines is "Reietti", as in the rest of the archive; sixteen class lines whose
  text claims a body that breathes, sweats or has a racing heart now carry `not = { race = "Scourge" }`.
- **The gap after W05** (per language): soft need 8,893, gap 0; strict need 28,938, gap **13,476** (was 16,478);
  random need 270,686, gap **253,580** (was 256,682). **88 waves** left (the next is the first row of WAVES.md: the
  strict need of the next classes).
- **Measured.** `Tests/bench_scale.py --sizes 0` (every line loaded): memory 19.5 → 22.1 MB, pick 24.9 → 29.0
  thousand Lua instructions (p95 43.8 → 53.3); the client keeps only the lines of the character's class (ADR 0053),
  so a character of another class does not carry the 583 new class lines. `Tests/bench_trial.py --long 20` (seed 1;
  the wave adds lines to the orc warrior's class): first exact repetition orc warrior 5.92 → 7.17 h, repeated share
  7.7 → 5.8%; troll mage and human paladin unchanged (6.50 h, 6.4%; 6.18 h, 8.1%). `run_tests` M2 pick 47.8 thousand
  instructions (reference 42.7), CPU time 0.68 ms.
- **Tests:** the counts of the base intentions, of the phrases of the validator, of the lines loaded and of
  `base_classes`; the relationship test of the narrator in battle beside a friend draws 600 picks instead of 120 (the
  mock character is a warrior, whose own battle and victory pools are much larger now), checked over four seeds.
- **Docs:** the owner's review sheet of the wave, [docs/content/reviews/W05.md](docs/content/reviews/W05.md) (27
  intentions, 2%); NEED.md, need.json and the WAVES.md table regenerated; the codec dictionaries rebuilt; ROADMAP,
  README counts, wiki Phrase Packs.
- **Known limits:** subzone names are those of the English Classic client, not yet confirmed in Forever (#36); some
  lines name districts with both spellings (`"Temple of the Moon"`, `"The Temple of the Moon"`). The hippogryph master
  of Darnassus and the bat handler of Undercity stand outside the city's zone (Rut'theran Village in Teldrassil, the
  ruins in Tirisfal Glades), so the journey lines of these two cities are arrivals on foot after a flight, and their
  `npcd_flightmaster_open` lines can hardly fire.
- **Model finding (not fixed in the wave).** The need model gives every class pool the event rates measured over a
  mix of all classes (`need.json` `rates`: `buff` 0.22 and `heal` 0.44 firings per hour in the open), but `heal` and
  `buff` fire only on the character's own cast of a spell the vocabulary classifies (`Systems/Triggers.lua`,
  `Data/Vocabulary.lua` `kind.heal`/`kind.buff`), and `buff` only out of combat. A warrior or a rogue casts no spell of
  the `buff` list (Battle Shout is a `shout`, poisons match nothing), and its `heal` fires only on a healing potion or a
  healthstone (a bandage is "First Aid"). So the 60 + 60 texts the model asks for the `buff` pools of the warrior and
  the rogue (W05 wrote 55 and 51) can hardly be heard, and their `heal` pools (90 each) fire far less often than the
  model assumes. Worth a per-class rate in the model (or zero for the events a class cannot fire) before the random
  need asks for ten times as many.

### C0f: only the lines of the character's class and race in memory (issue #138, ADR 0053)

C0e left memory as the limit at the random need: about 59 MB at login and 75 MB after visiting every area, in one
language, at 270,000 texts per language, about 80% of the resident lines being class and race lines. The addon now
keeps only those of the character. See [ADR 0053](docs/adr/0053-lines-of-the-character-only.md).

- **Changed: a line of another class or race is never registered.** A rule whose conditions ask, at their top level, a
  `class` or a `race` of the player (a value or a list of values) that leaves out the character's is not registered,
  in any pack (built-in, regional, external), and its texts are dropped when they come (`Engine:NotOwn`,
  `Engine.skipped`, `Engine:AddEntry`, `Engine:AddTexts`). The class and race are read from `UnitClass("player")`
  and `UnitRace("player")` at the first rule (`Engine:ReadOwn`); if the client does not give them, every line is
  kept, as before. The lines about another unit's class or race (`other = { class, race }`, `targetClass`,
  `targetRace`) and those with a class or race inside `not` or `any` stay. Another character is another session (a
  login reloads the interface) and loads its own lines. No new folder or pack: the condition decides, so the waves,
  the archive and external packs change nothing (PACK_FORMAT.md says what it means for a pack).
- **Added:** `/au packs` prints the class and race whose lines are loaded and how many rules and texts of other classes
  and races were left out (`Engine.ownStats`). `Packs:Settle` (on `WORLD_ENTER`) lets go the ids of the base lines left
  out once their texts can no longer come.
- **Memory** (`Tests/bench_scale.py --areas --texts 0,100000,270000 --own both`, one language, folders by area, the
  resident lines with the class and race pools of the need model, a Warrior Orc): at 270,000 texts per language 59.5 →
  23.2 MB at login, 61.2 → 24.8 MB with the first area, 74.6 → **38.4 MB** at most after every area (target about
  40 MB: met); at 100,000, 26.6 → 15.0, 27.5 → 16.1 and 33.5 → 21.2 MB; today 9.9 → 9.3 MB at login (874 rules left
  out). With today's continent folders at 270,000: 35.2 MB with the first area, 44.8 MB at most (ADR 0049 §4 splits
  the folders by area at that size). Picks and changes of area cost the same.
- **Picks unchanged:** `Tests/trace_picks.py --character X` and `--character X --own` print the same 3,000 picks for a
  Warrior Orc (with `--exact` too), a Mage Human and a Priest Scourge.
- **Tests:** `run_tests.py` loads nine characters that cover every class and race as the client does and compares their
  lines with the whole database (no line of another class or race, every line they can say with all its texts, the
  lines about other units kept, the validator unchanged, less memory); a warrior orc has no mage or human line and
  greets a dwarf with the dwarf's line; a relog to a mage human and back loads the right lines each time. Development
  installs keep every line: `Tests/MockWoWAPI.lua` sets `AZEROTHUNSPOKEN_ALL_LINES`; `load_addon(own=(class, race))`,
  `bench_scale.py --own` and `trace_picks.py --character --own` load one character.
- Docs: ADR 0053 (and an update of ADR 0052 §4), ARCHITECTURE.md, PACK_FORMAT.md, G1 checklist section C0f, wiki
  (Installation and Updating, Commands, FAQ).

### C0e: a bounded pick, whatever the number of lines (issue #138, ADR 0052)

Content wave W04 (PR #250) found the cost of a pick growing with the content: every candidate of an event was checked
and weighed, and the waves keep adding lines to the same events. A pick now costs about the same with today's lines
and with the 270,000 texts per language of the random need. See
[ADR 0052](docs/adr/0052-a-bounded-pick.md).

- **Changed: a large event is read tier by tier, and a large tier is sampled.** An event (one form) whose open groups
  of the index hold more than 64 candidates, with a tier of more than 24, is read from the groups split by specificity
  tier (`Engine.Split`, made when a pick first reads a group and extended as rules are appended): a small tier is
  checked whole; a large one is sampled, rules drawn at random without repetition and checked one at a time until 16
  hold or 48 were checked (a line in the anti-repetition window is passed over before its check). The kept rules are
  weighed, mixed by tier (place 50, situation 35, generic 15) and picked exactly as every candidate was before; the
  window keeps its size from the rules that hold, estimated. When the sample keeps nothing, every candidate is checked
  as before, so no line that could speak goes silent. Smaller events pick exactly as before:
  `Tests/trace_picks.py --exact` (`Engine.SAMPLE = false`) and `--r1` print the same 3,000 picks as `main`; the
  default trace differs by design (2,821 of 3,000, the random sequence diverges after the first sampled pick) with the
  same levels (generic 46.2% / 46.0% on `main`, situation 45.6 / 45.9, place 8.1 / 8.1).
- **Changed: the composite pick** (#100, asked first whenever the context has a situation) reads the situational lines
  of the split groups (`Engine:SituationalCandidates`) instead of merging every candidate of the event: the same lines,
  in the same order.
- **Changed: the cost of a pick is gated in Lua instructions.** The simulated M2 session of `run_tests.py`
  (`Tests/bench_m2.py`) counts the instructions of one pick in five and fails above 150% of
  `m2_pick_kinstr` in `Tests/perf_baseline.json`, on any machine. Its time is now the CPU time of the thread (not
  `os.clock`, the wall clock on Windows), as the median over the six runs; above 2 ms it is measured again before the
  check fails. The baselines were reset on purpose and `perf_baseline.json` records why (`history`).
- **Added: `Tests/bench_scale.py --areas --texts 100000,270000`**, the projection by area in texts per language
  (2.42 texts per synthetic entry; `--resident-share` 0.6 of them resident, as the need model plans), and the memory
  after the picks in both modes. `Tests/trace_picks.py --exact`.
- **Measured** (same machine and data, `main` → this change; thousands of Lua instructions per pick, mean / p95):
  - `bench_scale --sizes 0` (today's 15,402 texts per language): 34.4 / 167.0 → 24.9 / 43.7;
  - every line resident, one language (`--sizes 41285,111469`, about 100,000 and 270,000 texts): 48.6 / 273.3 →
    23.3 / 43.8 and 74.6 / 449.4 → 24.3 / 43.4; memory 46.2 → 46.4 MB and 88.8 → 89.2 MB after the picks;
  - by area (`--areas --texts`, 60% resident, the rest over 40 areas): 100,000 texts 81.9 / 340.5 → 37.6 / 81.8
    (1.41 → 0.58 ms, p95 5.05 → 1.18), 270,000 texts 131.8 / 560.7 → 45.1 / 77.0 (2.03 → 0.95 ms, p95 8.15 → 1.96);
    the mean rises 20% from 100,000 to 270,000 while events and tiers cross the sampling thresholds, the p95 does not;
    a change of area is unchanged (64 and 153 ms, spread over frames of about 3.7 ms);
  - the M2 session: 84.1 / 193.8 → 42.7 / 70.6, CPU time 1.24 → 0.71 ms; the suite's projection 34.1 / 174.1 → 24.0 /
    47.2.
- **Memory is the limit at the random need, not the pick.** With every area loaded only while the character is in it,
  270,000 texts per language take about 59 MB at login, 71 MB with an area and at most 74 MB after every area, in one
  language (100,000 texts: 27, 32 and 33 MB), most of it the resident lines (generic, situation, class, race). The class
  and race pools are about 79% of the resident texts in the need model; ADR 0052 proposes, without doing it here, to
  load only the character's class and race lines (packs by class and race, like the area packs): about 40 MB in all at
  270,000 texts per language.
- **Tests:** `Tests/TestSelection.lua`: a pick of an event with 4,005 lines costs about what one of 405 costs (and
  far less than checking every line), the shares of the levels hold within 3 points over 3,000 picks (single picks and
  a session), a session reaches most of 1,000 generic lines, five subzone lines beside thousands are still preferred,
  the window holds 30 lines, a line that holds is found when the sample misses it, rules of a new pack join the tiers
  and those of a dropped one leave them, a tier changed through a view is read, and the composite candidates are those
  of `Engine:Candidates`. Three tests that passed by the luck of the dice (the random numbers of the Lua runtimes of
  the suite are one sequence of the process, so a change anywhere moves them) no longer depend on it: `/au battlecry`
  in a fight may give a thought shown at once instead of a proposal (TestChatGateway, about 30% of the seeds on `main`
  too); a `muse` monologue comes about once in 300 picks, so the search waits 3,000 picks instead of 400; the
  monologue that must win a `rez` pick is taken out of the window of the event and the tiers are one level there, as a
  lone landmark line still gives the generic level about one draw in seven (TestDynamism).
- **Docs:** [ADR 0052](docs/adr/0052-a-bounded-pick.md), [ARCHITECTURE.md](docs/ARCHITECTURE.md) (the selection),
  the in-game checklist (C0e), ROADMAP (C0), the FAQ of the wiki (the cost of a pick).

### Content wave W04: the endgame zones, the raids and battlegrounds, and the end of the soft need (issue #138)

The fourth content wave of [docs/content/WAVES.md](docs/content/WAVES.md) (its pools were the first row of the table
after W03: the rest of the soft need of [ADR 0050](docs/adr/0050-need-model-near-duplicates-and-content-waves.md),
then the strict need of the generic lines and of Orgrimmar and Stormwind City, with the tiers mixed by share of
[ADR 0051](docs/adr/0051-tiers-mixed-by-share.md)): **1,223 intentions, 3,033 texts per language** (6,066 in both),
written by twelve parallel writer subagents (authors `ai-w04-<unit>`) and passed through the archive (drafts,
`cli dups --state draft` with no exact and no near duplicate, submit, owner sample, approve, export; the round trip is
an empty diff). No literary piece and no `tier` field. The addon goes from 5,165 to **6,388 intentions** and from
12,369 to **15,402 texts per language**.

- **Added: five regional packs, one per area**, every zone contested, so every line writes `zone` and `faction`:
  `eastern_westernplaguelands` (`wpl.`), `kalimdor_felwood` (`fel.`), `kalimdor_ungorocrater` (`ung.`),
  `kalimdor_silithus` (`sil.`) and `kalimdor_winterspring` (`wsp.`), Alliance and Horde pools: **377 intentions,
  900 texts per language**; and the Horde pool of the Eastern Plaguelands in its W03 pack (`epl.h.`, 37 intentions, 90
  texts). Every zone of Kalimdor now has an area pack of its own.
- **Added: the first lines of the raids and battlegrounds**, 51 intentions and 122 texts per language: Molten Core,
  Blackwing Lair, Zul'Gurub and Naxxramas, Arathi Basin and Alterac Valley in `eastern_dungeons`; Onyxia's Lair, the
  Ruins of Ahn'Qiraj, Ahn'Qiraj and Warsong Gulch in `kalimdor_dungeons` (`zone = "<instance>"`, no faction: a
  battleground line never assumes the character's side, a raid line never says "we").
- **Added: Orgrimmar and Stormwind City**, 445 intentions and 1,145 texts per language in their packs: the muse of
  the cities, quests, flights, rest, weather, greetings, reputation, and the first city lines of the NPC dialogues
  (`npcd_innkeeper_*`, `npcd_merchant_*`, `npcd_guard_*`, `npcd_trainer_*`, `npcd_flightmaster_*`).
- **Added: generic lines**, 313 intentions and 776 texts per language with no layer condition (true for any
  character, anywhere): 383 texts of `muse` in `base_monologues` and `base_exploration`, quests, subzones, flights,
  weather changes and landmarks in `base_world`, fights in `base_combat`, `base_spells`, `base_relations` and
  `base_context`.
- **Added: 17 landmarks** in `Data/Landmarks.lua` for these zones (Chillwind Camp, the Bulwark, Andorhal, Caer
  Darrow, Talonbranch Glade, Bloodvenom Post, the Emerald Sanctuary, Jaedenar, Marshal's Refuge, Fire Plume Ridge, the
  Lakkari Tar Pits, Cenarion Hold, the Scarab Wall, Southwind Village, Everlook, Starfall Village, Lake Kel'Theril).
- **Fixed at integration** (the combined check of every writer's files, and the sample read of each writer): one near
  pair across writers (the merchants' farewells of the two capitals); the Italian name of Stormwind and Ironforge kept
  in English ("Roccavento", "Forgiardente") in the Stormwind lines, as the brief asks and the other writers did; a
  Horde line of the Eastern Plaguelands that said the Horde had no farms in Lordaeron (untrue for the Forsaken); one
  Italian variant that added a "somewhere" the English did not say; the generic `pet_dismiss` line written with no
  condition now carries `combat = false` (every line of `base_relations` declares one).
- **The gap after W04** (per language): soft need 8,893, gap **0** (was 1,110): the soft need is met; strict need
  28,938, gap **16,478** (was 19,480); random need 270,686, gap **256,682** (was 259,715). **89 waves** left (the next
  is the first row of WAVES.md: the strict need of the other capitals and of the first classes).
- **Measured.** `Tests/bench_scale.py --sizes 0`: memory 17.1 → 19.5 MB, pick 24.1 → 34.4 thousand Lua instructions
  (p95 62.1 → 167.0). `Tests/bench_trial.py --long 20` (seed 1; the wave adds lines to Orgrimmar and
  Stormwind City): first exact repetition orc warrior 4.42 → 8.60 h, troll mage 5.88 → 7.86 h, human paladin 5.76 →
  6.59 h; repeated share 11.3 → 7.9%, 9.3 → 7.6%, 14.2 → 10.1%. The wall-clock pick of the simulated sessions is
  slower (see the engine finding): the M2 check of `run_tests` (mean pick under 2 ms) passed at 1.75 ms in one run and
  failed at 2.47 ms in another on a busy machine, where main itself measures 2.1-2.5 ms.
- **Tests:** the counts (the combat, context and companion lines too); the C0b test of the sources visits all
  thirty-nine areas with lines (98 sources); the frames test still travels to Silithus, which now has a pack of its
  own, so it first lets the drop of that area run over its frames before it looks at the half-built Durotar; the need
  report test accepts a first wave of the strict need once the soft need is met, and expects the lines of Molten Core.
- **Docs:** the owner's review sheet of the wave, [docs/content/reviews/W04.md](docs/content/reviews/W04.md) (24
  intentions, 2%); NEED.md, need.json and the WAVES.md table regenerated; the codec dictionaries rebuilt; ROADMAP,
  README counts, wiki Phrase Packs.
- **Known limits:** subzone, landmark and target names are those of the English Classic client, not yet confirmed in
  Forever (#36). The raid and battleground lines are in the dungeon packs of their continent: inside an instance the
  continent is read from the map's parents, not verified in the client, and if it reads as none the packs built before
  entering stay. A battleground is often joined from the other continent (Warsong Gulch from the Eastern Kingdoms),
  and then its lines are silent until the continent is read. The Horde has no flight master in the Western
  Plaguelands in Classic: its journey lines are arrivals by road.
- **Engine finding (not fixed in the wave).** The pick cost of the scale bench grew by 43% on average and 2.7 times at
  p95 with this wave, much more than W03 (no change with 1,081 intentions): the new lines are generic (the `muse` pool
  went from 65 to 448 texts) and in Orgrimmar, whose pack is built with Durotar, the area the bench plays, so the
  generic level of every pick and the rules of the built area hold many more candidates. The pick seems to grow with the size of the pools of the event it scores; with the
  waves left (most of them generic, capital and class pools of hundreds or thousands of texts) it should be measured
  against the R1 targets before the pools grow much further.

### Content wave W03: fifteen contested zones, the other side of Stranglethorn, and the first lines of the dungeons (issue #138)

The third content wave of [docs/content/WAVES.md](docs/content/WAVES.md) (its pools were the first row of the table
after W02, the soft need of [ADR 0050](docs/adr/0050-need-model-near-duplicates-and-content-waves.md) with the tiers
mixed by share of [ADR 0051](docs/adr/0051-tiers-mixed-by-share.md)): **1,081 intentions, 2,545 texts per language**
(5,090 in both), written by twelve parallel writer subagents (authors `ai-w03-<unit>`) and passed through the archive
(drafts, `cli dups --state draft` with no exact and no near duplicate, submit, owner sample, approve, export; the round
trip is an empty diff). No literary piece and no `tier` field. The addon goes from 4,084 to **5,165 intentions** and
from 9,824 to **12,369 texts per language**.

- **Added: fifteen regional packs, one per area**, every zone contested, so every line writes `zone` and `faction`:
  `kalimdor_desolace` (`des.`), `kalimdor_dustwallowmarsh` (`dwm.`), `kalimdor_moonglade` (`mgl.`, Alliance),
  `kalimdor_azshara` (`azs.`), `kalimdor_tanaris` (`tan.`), `kalimdor_feralas` (`fer.`), `eastern_arathi` (`ara.`),
  `eastern_alterac` (`alt.`), `eastern_badlands` (`bad.`), `eastern_searinggorge` (`sgg.`), `eastern_hinterlands`
  (`hin.`), `eastern_swampofsorrows` (`sos.`), `eastern_blastedlands` (`bla.`), `eastern_burningsteppes` (`bst.`),
  `eastern_easternplaguelands` (`epl.`, Alliance): **902 intentions, 2,147 texts per language** (ids
  `<prefix>.<a|h>.<event>.NN`), and the Alliance pool of Stranglethorn Vale in its W02 pack (`stv.a.`, 43 intentions,
  99 texts).
- **Added: the first lines of the five-player dungeons**, 136 intentions and 299 texts per language for all nineteen
  (Ragefire Chasm to Scholomance), with `zone = "<instance>"` and no faction. They go to one pack per continent,
  `kalimdor_dungeons` and `eastern_dungeons`, built with the continent: an instance has no area of its own
  (ADR 0048), so the continent's packs are the ones kept while the character is inside.
- **Added: 33 landmarks** in `Data/Landmarks.lua` for these zones (Nijel's Point, Shadowprey Village, the Kodo
  Graveyard, Theramore Isle, Brackenwall Village, Nighthaven, Talrendis Point, Valormok, the Ruins of Eldarath,
  Gadgetzan, Steamwheedle Port, Feathermoon Stronghold, Camp Mojache, Refuge Pointe, Hammerfall, Stromgarde Keep,
  Strahnbrad, Dalaran, Kargath, Angor Fortress, Thorium Point, the Cauldron, Aerie Peak, Revantusk Village,
  Jintha'Alor, Stonard, the Pool of Tears, Nethergarde Keep, the Dark Portal, Morgan's Vigil, Flame Crest, Light's Hope
  Chapel, Tyr's Hand).
- **Fixed at integration** (the combined check of every writer's files, and the sample read of each writer): one exact
  and six near pairs across writers, a new over-used Italian opening ("Ancora in piedi" again: six variants reworded),
  two battle lines with `ctype = "dragonkin"` (the engine reduces the client's "Dragonkin" to `dragon`, so they could
  never fire), Alliance cries "For the Wildhammer!" that assumed a Wildhammer character, the Italian name of the
  Explorers' League kept in English as the brief asks, and one Italian tense.
- **The gap after W03** (per language): soft need 8,893, gap **1,110** (was 3,643); strict need 28,938, gap **19,480**
  (was 22,021); random need 270,686, gap **259,715** (was 262,260). **90 waves** left (the next is the first row of
  WAVES.md: the endgame zones, the raids and the rest of the soft need).
- **Measured.** `Tests/bench_scale.py --sizes 0`: memory 14.1 → 17.1 MB, pick 24.2 → 24.1 thousand Lua
  instructions. `bench_trial` is not rerun: the wave adds no line to the areas of the trial slice.
- **Tests:** the counts; the C0b test of the sources visits all thirty-four areas with lines and reads the two
  dungeon files (88 sources).
- **Docs:** the owner's review sheet of the wave, [docs/content/reviews/W03.md](docs/content/reviews/W03.md) (22
  intentions, 2%); NEED.md, need.json and the WAVES.md table regenerated; the codec dictionaries rebuilt; ROADMAP,
  README counts, wiki Phrase Packs.
- **Known limits:** subzone, landmark and target names are those of the English Classic client, not yet confirmed in
  Forever (#36). Inside an instance the continent is read from the map's parents, not verified in the client: if the
  region reads as none, the packs built before entering stay (the dungeon lines of that continent included). The need
  model asks for journey lines in pools whose side has no flight master in Classic (Alterac Mountains, the Alliance in
  the Badlands and the Swamp of Sorrows, the Horde in the Blasted Lands): those lines are arrivals by road.

### Content wave W02: thirteen zones, the level bands, and the rest of the soft need of the homes and layers (issue #138)

The second content wave of [docs/content/WAVES.md](docs/content/WAVES.md), on the soft need of
[ADR 0050](docs/adr/0050-need-model-near-duplicates-and-content-waves.md) with the tiers mixed by share of
[ADR 0051](docs/adr/0051-tiers-mixed-by-share.md): **1,110 intentions, 2,666 texts per language** (5,332 in both),
written by twelve parallel writer subagents (authors `ai-w02-<unit>`) and passed through the archive (drafts,
`cli dups --state draft` with no exact and no near duplicate, submit, owner sample, approve, export; the round trip is an
empty diff). No literary piece and no `tier` field. The addon goes from 2,974 to **4,084 intentions** and from 7,158 to
**9,824 texts per language**.

- **Added: thirteen regional packs, one per area** (each zone is an area of its own): `kalimdor_barrens` (`bar.`),
  `kalimdor_darkshore` (`dks.`), `kalimdor_ashenvale` (`ash.`), `kalimdor_stonetalon` (`stm.`),
  `kalimdor_thousandneedles` (`tng.`), `eastern_lochmodan` (`lmd.`), `eastern_westfall` (`wsf.`), `eastern_redridge`
  (`rdg.`), `eastern_duskwood` (`dsk.`), `eastern_silverpine` (`slp.`), `eastern_wetlands` (`wet.`), `eastern_hillsbrad`
  (`hil.`), `eastern_stranglethorn` (`stv.`): **757 intentions, 1,831 texts per language** (the speak key, fights,
  wounds, quests, subzones, landmarks, flights, NPCs met, weather). A contested zone has a pool per faction (its lines
  write `faction`): Ashenvale, Stonetalon Mountains and Thousand Needles both sides, Hillsbrad Foothills both sides, the
  Wetlands the Alliance and Stranglethorn Vale the Horde (their other side is in the next wave). A line of a zone that
  belongs to one side writes that `faction` when it speaks as one of its people.
- **Added: 21 landmarks** in `Data/Landmarks.lua` for these zones (Camp Taurajo, Auberdine, Astranaar, Splintertree Post,
  Sun Rock Retreat, Stonetalon Peak, Freewind Post, Mirage Raceway, Thelsamar, Stonewrought Dam, Moonbrook, Stonewatch,
  the Sepulcher, Pyrewood Village, Menethil Harbor, Dun Modr, Southshore, Tarren Mill, Grom'gol Base Camp, Booty Bay,
  Nesingwary's Expedition; the Crossroads, Ratchet, Sentinel Hill, Lakeshire, Darkshire and Raven Hill Cemetery were
  there).
- **Added: the level bands** (118 intentions, 303 texts per language, in the base packs of their events): from the green
  beginner of levels 1-10 to the veteran at 60, with no level number, zone, class or race in the text.
- **Added: the rest of the soft need of the homes and layers**: the starting zones and capitals (101 intentions, 245
  texts, ids `<prefix>.<event>.w02.NN`), the classes (20 intentions, 40 texts: heals, blessings, pets), the races (48, 104:
  NPCs met, subzones, landmarks, flights, players), the factions (6, 14), the moods (36, 77) and time, weather, creature
  type and generic lines (24, 52).
- **Editorial rules added in this wave** (the brief of the writers): a text that says in the present that the sun, the
  moon or the stars are out writes `time` (or says it differently); an Italian text keeps the client's English names
  (the Syndicate, the Night Watch, Dark Iron, as Defias); no invented family or past for the character. Fixed at
  integration: six cross-writer near pairs (the writers checked their own files only), a new over-used Italian opening
  ("Ancora in piedi"), lines that claimed more than their conditions (a gnoll that is always a poacher, a quest that is
  always against the elves, a Night Watch helper with no faction), and a second variant for the 27 intentions written
  with one.
- **The gap after W02** (per language): soft need 8,893, gap **3,643** (was 6,205); strict need 28,938, gap **22,021**
  (was 24,667); random need 270,686, gap **262,260** (was 265,351). **91 waves** left (the next is the first row of
  WAVES.md: Stranglethorn for the Alliance, Desolace, Dustwallow Marsh, Arathi, Badlands, Alterac, Tanaris...).
- **Measured.** `Tests/bench_scale.py --sizes 0`: memory 11.8 → 14.1 MB, pick 22.3 → 24.2 thousand Lua instructions
  (bigger pools; the suite's projection 24.7 thousand against the 20.2 reference, no warning). `Tests/bench_trial.py
  --long 20`, over seeds 1-4, main → W02: the share of repeated lines falls for all three characters (orc warrior 12.2 →
  11.9%, troll mage 12.7 → 11.1%, human paladin 14.3 → 13.7%); the first exact repetition comes later for the human
  paladin (3.60 → 5.33 h on average) and a little sooner on average for the orc warrior (5.15 → 4.84 h) and the troll
  mage (5.41 → 5.23 h), within the spread of the seeds (3.5-7.0 h): W02 added only a few lines to Durotar and Orgrimmar.
- **Tests:** the counts; the C0b test of the sources visits all nineteen areas with lines (54 sources); the test of a
  change of area spread over frames goes through Silithus (The Barrens has an area of its own now); `/au packs` may list
  other released areas between Durotar and Kalimdor. Two tests that the order of the picks on Linux made fail in CI are
  made robust (no change to the engine): the share of the "says" and "murmurs" frames in TestSelection was about 9-10%
  in its mix of events since R3a (7.7-10.4% by seed, on `main` too), so it now pools five seeds and keeps a margin
  (under 12%; the R3 target of 10% stays on M2, 6.3%); the speak-key flow of `run_tests.py` waits for a `/say`
  proposal, since an emote kept back by the Gateway's spacing can also wait as one.
- **Docs:** the owner's review sheet of the wave, [docs/content/reviews/W02.md](docs/content/reviews/W02.md) (22
  intentions, 2%); NEED.md, need.json and the WAVES.md table regenerated; the codec dictionaries rebuilt; ROADMAP,
  README counts, wiki Phrase Packs.
- **Known limits:** subzone, landmark and target names are those of the English Classic client, not yet confirmed in
  Forever (#36). The need model puts a `landmark` line with a tag and no zone into no pool, so the generic `landmark`
  pool counts only the untagged line. The Thousand Needles Alliance pool asks for flights, and the Alliance has no flight
  master there in Classic: its journey lines are arrivals.

### The tiers mixed by share, and data files under Lua's limit of constants (issue #138)

Two engine fixes found by content wave W01 (PR #246); owner decision of 2026-11-04 for the first;
[ADR 0051](docs/adr/0051-tiers-mixed-by-share.md).

- **Changed: every level of specificity keeps a share of the picks** (`Engine.TierPool`, `Engine.TIER_SHARES`). The pick
  kept only the most specific tier with three lines not used recently: once the waves filled the class, race and zone
  pools of an event beyond the anti-repetition window (30 picks), its generic lines, monologues included, were never
  reached again (an orc warrior in Durotar after W01). Now the tiers form three levels, **place** (zone, subzone,
  landmark) 50, **situation** (class, race, faction, mood, time, weather, level band...) 35, **generic** 15; the pick
  draws one level by share, renormalised over the levels that have a line not used recently, then weighs its lines as
  before (weights, anti-repetition window and variants unchanged). Inside the place level the most specific tier still
  wins while it has three fresh lines; a level with fewer competes in the level below; the generic level stands with
  one. Specific lines stay preferred and no level with usable lines goes silent. An event with lines in one level only
  picks as before, with no extra random number.
- **Picks change by design.** `Tests/trace_picks.py`: 2,787 of 3,000 seeded picks differ from `main` (generic
  38.2% → 50.5%, situation 58.5% → 47.3%, place 3.3% → 2.2%: the trace's events and places have few place lines yet).
  New options: `--levels` prints that split, `--one-level` (`TIER_SHARES = { [0] = 1 }`) gives back the pick of ADR 0029
  and prints **the same 3,000 picks as `main`**; `--r1` is still identical to `main`. The `tier = 1` the trial slice and W01
  wrote on the zone lines of fights, people and manual events is no longer needed (WAVES.md, step 4); those lines keep it.
- **Changed: the need model plans with the same shares** (`tools/archive/need.py`, `need_model.json` `tier_shares`,
  checked against the engine). Each level the event plans answers its share, renormalised; the weights of `layers` split
  the situation share; a layer that does not hold in a slot (no mood, no weather inside) leaves its share to its level.
  Need per language after W01: strict **28,938** (30,347), soft **8,893** (7,341), random **270,686** (284,731); gap
  6,205 / 24,667 / 265,351; **92 waves** left (96). Place pools grow (8,455 → 11,563 strict), class (10,649 → 7,805) and
  generic pools (2,058 → 1,513) shrink. NEED.md, need.json and the WAVES.md table regenerated.
- **Fixed: "constant table overflow".** Lua 5.1 keeps at most 262,143 constants in one function, and a data file is one.
  - The synthetic archive (`Tests/SyntheticArchive.lua`) writes its entries in blocks of 5,000, each a function of its
    own: `Tests/bench_scale.py --sizes 50000` runs again.
  - The exporter (`tools/archive/store.py`) writes at most 20,000 entries in a texts file (about 70,000 constants);
    past it the new entries of the pack and language go to `<name>_2.lua`, added to the `.toc` after the last file.
    What is registered does not change and the archive reads it back. A file over 200,000 constants is refused before
    anything is written. Today's largest file has 1,668 constants.
- **Measured.**
  - `Tests/bench_scale.py --sizes 0,10000,50000 --langs enUS` (one synthetic archive for both, `--archive-dir`): 50,000
    entries compile and load again: **42.4 MB** (642 B per entry; ADR 0048 measured 38.9 MB and 641 B before W01 grew
    the base from 9.9 to 11.8 MB), a pick **77.4 thousand instructions** (p95 139.1) against 76.7 (137.4) with the old
    tiers on the same archive: +0.9%; 10,000 entries 18.9 MB, 37.4 thousand. Both languages at 50,000: 60.6 MB.
  - `--areas` (300,000 entries in one language, 30,000 resident, 40 areas of 6,750; it ran before this change too):
    folders by area **37.6 MB** with the first area, at most **71.2 MB** after every area, 66.3 MB at the end (sources
    kept 31.7 MB); a change of area about 184 frames of **3.54 ms** on average (p95 4.07, max 7.71 ms; 11.2 ms mean,
    15.9 max in the frames that load a folder); picks in the last area 70.2 thousand instructions (p95 118.4). ADR 0049
    measured 36.2 / 69.0 MB and 2.90 / 3.96 / 7.76 ms before W01. With one folder per continent (the layout of
    the download today): 67.8 MB with the first area, 60.5 MB after every area, the frames that load a continent's folder
    154 ms on average (256 ms at most), as before.
  - `Tests/bench_trial.py --long 20`, the same machine, `main` → this change: first exact repetition orc warrior
    3.35 → **4.51 h**, troll mage 5.09 → **5.68 h**, human paladin 3.75 → **3.85 h**; texts repeated in 20 hours
    19.0% → **12.3%**, 16.4% → **13.5%**, 21.5% → **14.2%**: the generic lines widen the choice again.
  - Run-tests projection: 22.6 thousand instructions per pick against the 20.2 reference, no warning.
- **Tests:** TestSelection (a generic line reachable when the specific pools hold 80 lines; the shares over 2,000 picks,
  renormalised, as data; one level = the old pick), TestScale (a narrowed pool may be the generic level), TestDynamism (the
  monologue test no longer lifts the tiers), TestCompanion (any unhappy pet line, not one variant drawn by luck),
  check_archive (the model's shares are the engine's; the shares by slot; constants per file; the split of a full
  texts file round-trips).
- **Not verified in the client.** The shares are hypotheses to tune with `/au prof`.

### Content wave W01: the other starting areas and capitals, the classes, the races, the factions and the moods (issue #138)

The first content wave of [docs/content/WAVES.md](docs/content/WAVES.md), on the soft need of [ADR 0050](docs/adr/0050-need-model-near-duplicates-and-content-waves.md):
**1,006 intentions, 2,515 texts per language** (5,030 in both), written by ten parallel writer subagents (authors
`ai-w01-<unit>`) and passed through the archive (drafts, `cli dups --state draft` with no exact and no near duplicate,
submit, owner sample, approve, export; the round trip is an empty diff). No literary piece. The addon goes from 1,968 to
**2,974 intentions** and from 4,643 to **7,158 texts per language**.

- **Added: eight regional packs, one per area**, as the trial slice: `eastern_dunmorogh` and `eastern_ironforge` (area
  `dunmorogh`), `eastern_tirisfal` and `eastern_undercity` (`tirisfalglades`), `kalimdor_mulgore` and
  `kalimdor_thunderbluff` (`mulgore`), `kalimdor_teldrassil` and `kalimdor_darnassus` (`teldrassil`): 29-30 intentions and
  64-69 texts per language each (the speak key, quests, subzones, flights, NPCs, fights, weather, rest, returns), ids
  `dmo.`, `ifo.`, `tir.`, `und.`, `mul.`, `thb.`, `tel.`, `dar.`. Durotar, Orgrimmar, Elwynn Forest and Stormwind City get
  their missing flights and quests (25 intentions).
- **Added: five landmarks** in `Data/Landmarks.lua`: Coldridge Valley, Kharanos, Deathknell, Camp Narache, Shadowglen.
- **Added: the lines of every class** (`base_classes`, 418 intentions, 1,079 texts per language: the speak key, battle,
  victory, wounds, attacks, heals, blessings, threats, quests, pets), **of every race** (263 intentions, 683 texts, in the
  base packs of their events), **of both factions** (21 intentions, 52 texts), **of seven moods** (city, fire, desert,
  plague, jungle, plains, dark: 39 intentions, 92 texts) and generic quest and weather lines (7 intentions, 16 texts).
- **Changed: `cli need`** has a third target, the **random need** (owner decision of 2026-11-02, ADR 0050: the pick stays
  random, no exhaustive memory of what was said): every pool needs its strict firings times `random_factor(0.05)`, about
  10, for at most 5% of exact repeats in 400 hours; the waves go soft, then strict, then random. Total **284,731** texts
  per language.
- **The gap after W01** (per language): soft need 7,341, gap **4,038** (was 6,539); strict need 30,347, gap **25,951**
  (was 28,462); random need 284,731, gap **279,155**. **96 waves** left (the next is the first row of WAVES.md).
- **Docs:** the owner's review sheet of the wave, [docs/content/reviews/W01.md](docs/content/reviews/W01.md) (20
  intentions, 2%); NEED.md, need.json and the WAVES.md table regenerated; ADR 0050 (owner decision), ROADMAP, README
  counts, wiki Phrase Packs.
- **Known limits:** subzone names are those of the English Classic client, not yet confirmed in Forever (#36). Some pools
  of the model can hardly fire in the client: the flights of zones without a flight master (Dun Morogh, Mulgore, Elwynn
  Forest, Durotar) and the flight starts of Undercity (the bat handler stands in the ruins, zone Tirisfal Glades).

### C0c: the need of the content, a near-duplicate check, and the plan of the content waves (issue #138)

The last technical step of the content-scale plan: tools that tell the content sessions what to write, how much, in
which order, and that refuse the same text twice. No change to the addon. [ADR 0050](docs/adr/0050-need-model-near-duplicates-and-content-waves.md).

- **Added: `cli need`**, the need model (`tools/archive/need.py`, `need_model.json`): for every event x context pool (a
  place, class, race, faction, mood, time, weather, creature or level band of an event, or its generic lines) the texts
  it needs so that no character hears one twice in 400 hours (strict) or in any 40 (soft), from the measured event mix
  at the default pace (22.5 interventions per hour) and the lives of 16 typical characters (level paths of both
  factions, capitals, dungeons, then 200 hours at level 60), against the usable texts the archive holds. `--write`
  writes [docs/content/NEED.md](docs/content/NEED.md), `docs/content/need.json` and the table of
  [docs/content/WAVES.md](docs/content/WAVES.md); `--wave W01` prints a wave's pools and conditions.
  Today: **30,347** texts per language (strict), **7,341** (soft); gap 28,462 and 6,539. With today's random pick the
  same pools would need about 137,000 texts for at most 10% of repeats in 400 hours, 284,000 for 5%: the owner's range.
- **Added: `Tests/bench_trial.py --mix H [--model]`**: the event mix of a day of play (quests, levels, merchants and
  flights added to the route) through the real Narrative Director, written into the need model.
- **Added: near duplicates** (`tools/archive/neardup.py`): `cli check` fails on an exact duplicate (the same words in one
  language, unless the twins are allowed in `thresholds.json`) and warns of near duplicates (word 3-grams, Jaccard at
  least 0.5) and of over-used 3-word openings and closings; `cli dups --state draft` lists those of a wave's drafts.
  Prefix filtering finds every pair: today's 9,286 texts in under a second, 300,000 synthetic texts in about 37 s.
  Today: 6 near pairs in English and 4 in Italian, 2 allowed exact twins (the female and male lines of a friend).
- **Added: `cli sample`**, a seeded review sheet of about 2% of the chosen intentions with every literary piece.
- **Added: the plan of the content waves** ([docs/content/WAVES.md](docs/content/WAVES.md)): 11 waves of about 2,500
  texts per language, the soft need first, and how to run a wave (authors, ids, archive flow, checks, owner review).

### C0b: compact area sources, and a change of area spread over frames (issue #138)

The follow-up of ADR 0048 §4: what visited areas keep is bounded, and a change of area no longer stutters.
**Nothing has run in the client**: the checks are in `docs/G1_checklist.md`, section C0, items 9-14.
[ADR 0049](docs/adr/0049-compact-area-sources-and-a-change-spread-over-frames.md).

- **Changed: regional files give their entries as a source.** `RegisterRegionalPack(key, pack, source)` and
  `RegisterRegionalTexts(key, lang, packId, source)` take the entries as Lua source in a string (`[==[ ... ]==]`); the
  12 regional files of the download are written that way (the same entries, one tab less: the engine builds exactly the
  same rules, ords, texts and index). Builder functions are still accepted. A source is cut into 4 KB pieces on its
  first build and each piece is kept **encoded** (`Core/SourceCodec.lua`: frequent words and runs of punctuation become
  one or two control bytes with `string.gsub`; dictionaries `Data/Codec.lua` and `Codec.lua` of each language folder,
  written by the new `tools/build_codec.py`). The trial slice keeps 31% (rules) and 42% (English texts) of its source.
- **Added: a bound on what visited areas keep** (`Packs.KEEP_KB`, 32 MB): past it the sources of the areas built least
  recently are let go, and those areas have no regional lines until `/reload`. `/au packs` shows the KB kept and the
  areas let go.
- **Changed: a change of area is spread over frames.** `Packs:Update` starts a job that `Packs:Step` runs from an
  `OnUpdate`, at most 4 ms of a frame (`Packs.BUDGET_MS`), never in combat. The area left leaves the selection at once
  and is freed between frames; the new area is built out of the selection (`Engine:BeginStaging`/`EndStaging`) and
  enters it whole, so no pick sees a half-built area and the general lines speak meanwhile. A change towards another
  place stops the one in progress. `/au packs` shows the frames of the last change and the longest one.
- **Measured** (`Tests/bench_scale.py --areas`, 300,000 entries in one language, folders by area; times are CPU time
  of the thread): with the first area 36.2 MB (36.4 before); after every area of both continents **69.0 MB at most
  (221 MB before)**, the sources kept at the bound (117 MB without it); a frame of a change 2.9 ms on average, 3.96 ms at p95, 7.8 ms at most,
  except the frame in which the client reads a new area's folder (11-16 ms, once per area and session). Picks unchanged:
  `Tests/trace_picks.py` byte-identical to `main` in the eight configurations of #239.
- **Changed: the archive** reads and writes the entries of a source (`tools/archive/packfiles.py`); the round trip is
  still an empty diff, and a new regional entry is written inside the string.
- **Added: `Tests/bench_scale.py --areas --form --budget --keep`**, the frames of a change measured in CPU time (wall
  time on a busy machine counts other programs).
- **Docs:** ADR 0049, update of ADR 0048, ARCHITECTURE, PACK_FORMAT (the source form, the bound, the frames), the wiki
  (Installation and Updating, Phrase Packs, Commands, FAQ), the in-game checklists (section C0, items 9-14), ROADMAP
  (row C0).

### C0: a column store for the rules, and regional packs by area (issue #138)

The first technical phase of the content-scale plan approved on 2026-11-02 (100,000-300,000 texts per language):
the engine can now hold 50,000 entries of one language in under 40 MB, and builds regional lines one area at a time.
**Nothing has run in the client**: the checks are in `docs/G1_checklist.md`, section C0.
[ADR 0048](docs/adr/0048-column-store-and-regional-packs-by-area.md).

- **Changed: rules are stored in columns** (`Engine/PhraseRegistry.lua`): a rule is a number, its `ord`; its fields
  are columns of `Engine.R` and its variants one flat array per language (`Engine.TX`). At 50,000 synthetic entries in
  one language the addon uses **38.9 MB instead of 69.9 MB** (`Tests/bench_scale.py --langs enUS`); at today's size
  8.3 MB instead of 9.5. **No pick changes**: the equivalence tests of `Tests/TestScale.lua` pass, and
  `Tests/trace_picks.py` printed byte-identical traces against `main` in the eight configurations of #239. A pick costs
  about 5-10% more Lua instructions (`Tests/perf_baseline.json`: 16.4 → 20.2 thousand at 2,000 entries; `main` itself
  measured 19.3).
- **Changed (for code and tools that read rules): views.** `Engine.byId[id]` and `Engine.Rule(r)` give a view of a
  rule, a table like the rule tables before; `pairs(Engine.byId)` shows nothing, so `Engine:Rules()`,
  `Engine:EventRules(ev)` and `Engine:PackIds(packId)` list rules. `byEvent`, the index, `Eligible`, `EligibleFor` and
  `Candidates` hold ords; `Engine:AddEntry` returns the ord; `Engine.TextList`, `TextCount`, `TextLangs`, `TextRange`,
  `OrdOf`, `IdOf`, `RuleUsable` and `Engine:CopyTexts` are new. A view's text lists are copies, and only its shape fields
  (a cooldown, `twinOf`) can be written. The systems that read rule lists (companion, nemesis, NPC dialogues, story
  arcs, the place hook, the validator, the Versi twins), the tests and the tools follow.
- **Changed: regional packs are built and dropped by area.** An area is a zone, or a capital with the zone around it
  (`Data/Places.lua`: Orgrimmar is in `durotar`, Stormwind City in `elwynnforest`); `ctx.place.area` carries it. The key
  of `RegisterRegionalPack` and `RegisterRegionalTexts` is now an area or a continent: on a change of zone, outside
  combat, the area left is dropped first and the new one built. The folders stay per continent; a folder may declare
  `## X-AzerothUnspoken-Areas` to be loaded only in its areas. `/au packs` shows the region and the area and the last
  change (rules built, ms).
- **Changed: the trial slice** (#241) is in the areas `durotar` and `elwynnforest`; every one of its 583 rules names
  its zone, so no line changes where it can be heard. The two exploration packs stay packs of their continent.
- **Changed: the archive** reads the area of a regional pack (`pack.area`, `intention.area`, `cli search --area`, a
  coverage table by area); the round trip is still an empty diff.
- **Added: `Tests/bench_scale.py --areas`**, the projection of 300,000 entries in one language loaded by area
  (`SYNTH_AREA_SOURCES` in `Tests/SyntheticArchive.lua`): 26 MB for the base and 30,000 resident entries, 36 MB with
  the first area of 6,750 entries when the folders are per area (115 MB when a whole continent's folder is loaded), a
  change of area of that size in about a second. The numbers and what they ask before the content grows (folders by
  area past about 10,000 entries per continent, a build spread over frames, a bound on the code of visited areas) are
  in ADR 0048.
- **Docs:** ADR 0048, updates of ADR 0024 and 0025, ARCHITECTURE, PACK_FORMAT (areas, the `Areas` field), the wiki
  (Installation and Updating, Commands, Phrase Packs, Interlocutor and Place, FAQ), the in-game checklists (section C0),
  ROADMAP (row C0).

### U2: interface mockups in the wiki and a tour GIF in the README

The last step of the development the owner asked for on 2026-11-02: show the interface. **Every image is an
illustrative mockup built from the addon code, not an in-game screenshot**: nothing has been tested in the real client
yet. No Blizzard art, icon, font or screenshot is used (the rules of the UI review, #195).

- **Changed: the mockups of `docs/design/mockups/`** brought up to date with `main` (81 pages and their PNG files): the
  narrator's long private reading (lines revealed one at a time, at most twelve lines, then scrolling), a verse in the
  history, a larger text size, private notices (a level reached, a letter, a song); the journal's Songbook tab and a
  piece, the nemesis stories, letters, griefs and companions among the memories; the Relationships window with its
  seventeen options, "What the addon knows" of an NPC (level, temperament, first meeting, nickname, favor, town and
  title), a Hated NPC (eternal grudge, the mark of a broken oath, a title withheld) and the identity questions of People
  met; the "Literary forms" row of the settings; the culture of origin in the Character soul window. The lines are real
  lines of the database and of the verses pack.
- **Changed: `/au help` and `/au debug` in the mockups are captured from the addon** (`tools/chat_capture.py`, the
  offline runtime of the tests), so they cannot disagree with the code; `tools/debug_output.py` is gone.
- **Added: `interface-tour.gif`** (21 windows, a few seconds each, about 2 MB), built by `make_gif.py tour` from the PNG
  files, near the top of `README.md` and `README.it.md`. `narrator-demo.gif` stays.
- **Added: the images in the wiki**: the manual pages show the mockups of their windows (The Narrator, Chat Gateway,
  Memory and Journal, Story Arcs, Relationships, First-Run Wizard, Character Soul, NPC Dialogues, Literary Forms,
  Settings, Commands, Troubleshooting, Languages, Home), each with an "illustrative mockup" caption, and a new page
  **Interface Tour** lists every window. `tools/sync_wiki.py` now copies the images a page uses into the wiki's
  `images/` folder; the wiki workflow also runs when the PNG files change. `Tests/check_docs.py` checks that every wiki
  image exists, is not a `proposed-*` review proposal and says "illustrative mockup" in its alternative text.
- **Added: `docs/design/mockups/README.md`** with the commands to rebuild everything, and `requirements.txt` with the
  pinned Pillow and lupa versions.

### R5: the trial slice, Durotar, Orgrimmar, Elwynn and Stormwind (part of issue #102)

The content half of the trial slice proposed by the analysis A1: four starting areas written in depth, to measure what
a place needs before the rest of the world is sized. Drafted by AI sessions in the project's voice (author
`ai-draft-102`) and written through the authoring archive (drafts, review, approval, export; the round trip is still an
empty diff), on the owner's decision of 2026-11-02 to finish development without in-game gates. **The in-game playtest
of #102 (two 90-minute sessions per character) is still to do**: section R5 of `docs/G1_checklist.md`. Tested with the
mock client only.

- **Added: four regional packs**, loaded with their continent and dropped when it is left, like the others (ADR 0025):
  `kalimdor_durotar` (170 intentions, 508 texts per language), `kalimdor_orgrimmar` (116, 346), `eastern_elwynn` (178,
  532) and `eastern_stormwind` (119, 355): **583 intentions and 1,741 texts per language**, in English and Italian.
  The rules are in `AzerothUnspoken_Kalimdor/Durotar.lua`, `Orgrimmar.lua`, `AzerothUnspoken_EasternKingdoms/Elwynn.lua`,
  `Stormwind.lua`, the texts in the language folders of each continent.
- **What they cover**: arrival (first visit, home ground for the area's faction, enemy ground for the other, races,
  weather, time of day, a few moods), returns (after a death, after a flight, after a long absence; light ones only after
  a good visit), every subzone of the slice (Valley of Trials, Razor Hill, Sen'jin Village, the Echo Isles, Tiragarde
  Keep, the ridges and the coast; Northshire, Goldshire and the inn, the mines, the lakes and the farms; the valleys of
  Orgrimmar and the districts of Stormwind), the speak key, weather changes, dawn and dusk, the creatures of each area in
  battle and victory, death and revival, level, quests, rest, the hearthstone and flights, the NPCs by role (guards,
  innkeepers, merchants, trainers, bankers, flight masters, quest givers) and the dialogue nodes of the inn, the guard
  (with directions at district level), the merchant, the trainer and the flight master, the manual events, and **8
  literary pieces** (two per area: a Razor Hill saying, a Sen'jin net-mender's song, an inscription at Northshire Abbey,
  a Goldshire inn rhyme, a trainers' formula of the Valley of Honor, a hawker's song of the Drag, a masons' saying and a
  canal song of Stormwind), their review steps left for the owner (`authoring/pieces.csv`). Races, classes, the faction,
  the weather and the hour are conditions inside the lines, never packs.
- **Place leads where the place is the point**: the lines of arrival, return, subzones, the speak key, weather, dawn,
  dusk, rest and flights take the specificity tier of their place; the lines of fights, people and manual events are
  marked `tier = 1`, so they compete by weight with the lines of a relationship or an NPC's temperament instead of
  silencing them (a victory beside a friend, a gruff innkeeper still sound like themselves in Durotar).
- **Variants serve every depth**: the trial lines keep their depths on the rule and none on the variants, so all three
  variants of a line can be said at any depth (a line with one variant per depth would repeat word for word at the
  default depth) and the variants stay compact strings.
- **Added: `Tests/bench_trial.py`**, the simulated playtest of the issue: an orc warrior and a troll mage in Durotar and
  Orgrimmar, a human paladin in Elwynn and Stormwind, two sessions of 90 minutes each through the client's own events
  (subzones, weather, rest, the hour of the server, a death and the return, a visit to the capital), and optionally a
  long run. Measured (three seeds, default intensity): about 25-28 interventions per hour, 56-63% of them from the trial
  packs; **no text repeated within a 90-minute session** (the criterion of A1 §6.2); 0-0.3 repeated across the two
  sessions (2-2.7 before); in 10 hours of play the first exact repetition comes after 2.8-3.3 hours (2.0-2.3 before)
  and 8-11% of the interventions repeat a text (19-21% before). Every remaining repetition is a line of the speak key
  (`muse`, about a third of the interventions). `PickEntry` p95 about 1 ms.
- **Memory** (offline, lupa): one language and one continent 7.90 MB (7.22 MB before), everything loaded 9.53 MB (7.86
  MB before).
- **Changed: the tests** that relied on a generic line where the slice now has its own (the landmark event at the Lion's
  Pride Inn, the innkeepers' temperament in Elwynn) use a place outside the slice; the counts include the new packs.
- **Added: section R5 of the in-game checklist** (`docs/G1_checklist.md`, `docs/G1_checklist.en.md`) for the owner's
  playtest, and the places with lines of their own in the wiki ([Phrase Packs](docs/wiki/Phrase-Packs.md)).
- The subzone names are those of the English Classic client and are not confirmed in Forever (#36): a wrong name only
  keeps a line silent.

### N9: phrases for the NPC relationships, second part (issue #221)

The content of the steps merged after the first part of N9: hostility (N1), the nemesis (N7), the companion pet, grief
and letters (N8), and the songbook's pieces for every culture of origin. Narration only, and nothing goes to public
chat: the lines are in the inner voice, the openers in the dialogue window, the notices and letters in the private
narrator and the journal, the literary pieces in private voices. Drafted by an AI session in the project's own voice and
written through the authoring archive (drafts, export; the round trip is still an empty diff); the pieces' editorial
records are in `authoring/pieces.csv` with their three review steps left for the owner. Tested with the mock client only.

- **Added: 18 hostility intentions** (`base_relations`, EN and IT, two variants each): the grudge by role (a guard, a
  merchant, a trainer, a quest giver you attacked), an NPC you killed, hatred (Hated) and fear, guest-right broken (a
  stoic voice), the town that heard of a betrayal by role and among friends, the other faction's town at night and in
  an ironic voice, and coming home in the rain, at night, after a long road, or to a town that remembers.
- **Added: 6 dialogue-window openers**: a guard, a merchant and a trainer who hold a grudge, the host whose roof you
  struck, a guard who heard of a betrayal, and an innkeeper who greets you home (`homeReturn`, familiarity 25).
- **Added: 21 intentions for the companion pet and grief**: the pet's call (trusted, hungry, in the rain), dismissal
  (bonded, at night), mood (a happy bonded pet, a new one off to a poor start), a demon growing familiar; grief for a
  new, a trusted pet and in a stoic voice; grief for an NPC by role (guard, merchant, trainer, quest giver), for a
  friend and for the NPC of a private vow; an ally's death for a rival, at night, in a stoic or a devout voice
  (`req:faith:devout`). Every grief line carries `topic:death`.
- **Added: 8 nemesis intentions** (`base_arcs`): the narrator at the second fall (HAUNTED), meetings in an ironic, a
  night-time and a stoic voice (SWORN only, where it counts three falls), an ironic opening, and its fall told in a
  stoic, an ironic and a silent narrator's voice.
- **Added: 21 literary pieces** in the verses pack (43 now): four songs of a nemesis's fall (a hunters' boast; an
  orcish feud chant for a nemesis that fell after three falls, `arc.from = SWORN`; a dwarven hall song; a tauren verse
  of respect), four laments (a kaldorei keening for a beast companion, a forsaken dirge and a troll shore lament for a
  group member, a human wake song for an NPC), one piece of each culture of origin in its own people's inner voice
  (human, dwarf, gnome, kaldorei, quel'dorei, orc, troll, tauren, forsaken), a tauren tale and an orcish saying told by
  an innkeeper (any chosen culture hears them), a common tale of the road, and a second song of interchangeable
  stanzas: the innkeeper's song for a newcomer, four stanzas, one a time. No invented names, every piece attributed to
  a voice, no faith named.
- **Changed: a third wording for the hostility notices** (attack, kill, guest-right, witnesses, the city, coming home
  warm and cold) and **five letters per writer**, with **guards and quest givers** writing as themselves
  (`Data/Relationships.lua`: `hostility.variants` 3, `companion.letters.variants` 5, `letters.roles`).
- **Tests:** `Tests/check_versi.py` allows a tale up to 600 bytes, counts the five innkeeper pieces and the two songs of
  stanzas, and checks that every culture of origin has a piece in its own people's voice; `TestCompanion` checks the
  letters of the two new writers.
- **Counts:** base 1,342 intentions, 1,349 loaded with the example packs (`base_relations` 234, `base_dialogues` 193,
  `base_arcs` 52); the verses pack 43 pieces. Coverage report: 1,385 intentions, 2,902 texts per language (+74 and
  +131).

### Faster picks at scale: the groups of the index checked apart (issue #138)

The p95 pick time at 50,000 entries is now under its 5 ms target, **without changing a single pick**: the same seed and context give the same line ([ADR 0024](docs/adr/0024-selection-index-compact-registry-and-bounded-memory.md), "Update: the groups of the index checked apart"). The memory target (40 MB) is not met and #138 stays open for it.

- **Changed, engine:**
  - **The groups of the index are checked apart.** A pick checks each group its context opens and merges only the eligible rules (`Engine:EligibleFor`, `Engine:CandidateGroups`, `Engine.MergeByOrd`), instead of merging thousands of candidates first. The cache of merged lists (`Engine.MERGED_MAX`) is gone. Only the generic group can hold a rule whose check draws random numbers, so the draws are the same: monologues are now always in the generic group, like rules with `chance` or a function.
  - **Conditions already false end the check at once.** A rule whose (shared) conditions the pick already found false is skipped before any other check.
  - **Cheaper checks, weights and tiers.** The common case of a usable text is read inline; the memo of the weights finds its entry with plain lookups and keeps the whole weight of a rule never used (the same number); `TierPool` deduces each tier once per conditions table.
  - `Engine:Candidates` still returns the merged list, for tests, tools and composite situations.
- **Tests:** `Tests/TestScale.lua` compares the groups checked apart with `Eligible` on the merged candidates (every event, both forms, two languages, eight contexts; the same rules, order and random draws) and checks that no keyed group holds a rule that can draw. The memo-off trace now runs the merged path. Eight `trace_picks.py` configurations (up to 20,000 synthetic rules) are byte-identical to `main`. `Tests/perf_baseline.json` follows the new instruction count.
- **Measured** (`Tests/bench_scale.py --langs enUS --archive-dir`, the same archive, median of three alternating runs; instructions are exact):
  - today's size: 15.3 → 15.2 thousand instructions per pick; 7.7 MB.
  - 10,000 entries: 0.56 → 0.49 ms, p95 1.00 → 0.78 ms (24.0 → 17.7 thousand instructions, p95 55 → 43); 18.3 MB.
  - 50,000 entries: 1.30 → 0.76 ms, p95 3.63 → 2.29 ms (59.1 → 28.4 thousand instructions, p95 187 → 127); 60.0 MB.
- **Known limits:** memory is unchanged (60.0 MB at 50,000 entries against the 40 MB target). Only a column store of the rules (no table per rule) reaches it: simulated at 37.8 MB, it would change how every system reads rules, so it waits for the in-game budget (D3, `/au prof`). The p95 of the previous measurement (10.9 ms) came from a busier machine: on this one `main` took 3.63 ms. Nothing is measured in the client yet.

### UI review leftovers and the community profile (issues #179, #180, #182, #196)

The last open parts of the UI review U1 ([#194](https://github.com/Finland6738/azeroth-unspoken/issues/194)), and the community files of the repository. Mock client only: nothing here has run in the real game (the owner decision of 2026-11-02 skips the in-game gates), so the layout is measured with `GetStringHeight()` and `GetStringWidth()` and the numbers in the tests are the review's estimates.

- **Fixed: the setup guide is laid out top-down (#179).** Every page puts each block under the one above it, measured with `GetStringHeight()`; a card (`W.Card:Fit`) is as tall as its title and description need, and the window grows when a page needs more than 480 units. The "Chat and test" page no longer lets the long automatic-sending text run over the next card or the "Try the narrator" button; the same holds for every other page and for a longer translation.
- **Fixed: buttons are sized from their labels (#180).** New `W.FitButton` (a width between a minimum and a maximum, the label cut and the whole text in the tooltip when it does not fit). The guide's Skip, Back, Next, "Try the narrator", "Open key bindings" and "Open settings" use it (the Italian "Salta - tieni i valori predefiniti" is wider than the old 200 units); so do the value buttons of the settings panel, which grow to their value up to the right margin ("on, held: confirm to send until /reload" did not fit 220 units). The Italian text of that state is a little shorter.
- **Fixed: the Relationships window lays its views under the intro (#182).** The tabs sit under the intro, measured with `GetStringHeight()`, and every view under the tabs; an intro of a third line (a larger client font, a longer translation) moves the tabs and the views down and makes the window taller, instead of running into the tabs. With the usual two lines nothing moves (tabs at 84, window 660).
- **Checked: the windows added since the review** (the journal's songbook tab and the other tabs, the culture of origin in the character soul window, the identity questions in People met, the options view with its new options): every button label fits in English and Italian and nothing laid out from the top overlaps. Nothing needed to change; `Tests/TestLayout.lua` keeps it so.
- **Added: two issue forms and a Code of Conduct (#196).** `.github/ISSUE_TEMPLATE/content_report.yml` (labels `content` and `needs-triage`: the line as shown, language, voice, where and when, what is wrong, the version line of `/au debug`) and `ingame_test.yml` (label `in-game`: client build, addon version, checklist steps, pass / fail / partial, what you saw, the `/au debug` output without names). Every form, including the feature request, repeats the privacy rule. `CODE_OF_CONDUCT.md` is the Contributor Covenant 2.1; its enforcement contact is GitHub's "Report content" or the maintainer through GitHub, never an email address. CONTRIBUTING (section 2) and the wiki page Reporting-Bugs-and-Feedback name the four forms; the checklist step R0.13 uses the in-game form.
- **Tests.** New `Tests/TestLayout.lua` (every page of the guide with and without Total RP 3, in both languages, a longer text pushing the blocks down, `W.FitButton`, the settings labels and values, the journal tabs and the soul window) and a test in `Tests/TestRelations.lua` for a longer intro; the mock has an opt-in realistic text measure (`REALISTIC_TEXT`: width- and font-aware); `Tests/check_rules.py` checks the issue forms (known labels, field ids, the privacy rule, no email address) and the Code of Conduct.
- **Not verified in the real client:** the real width of the labels in the client's fonts (the tests use 6.3 units a character), that `GetStringHeight()` of a text in a never-shown frame is what is drawn, and how the guide looks when it grows (G1: the guide's pages at text sizes and in Italian, the Relationships window with a long intro).

### The observed GUID as an identity aid for players (issue #112)

Part of the Player relationships milestone ([ADR 0047](docs/adr/0047-observed-guid-as-an-identity-aid-for-players.md); accepted as written by the owner in #130). Identity stays `Name-Realm`; the game's GUID of a player is kept next to it, never shown, and only ever used to **ask** you. Owner decision of 2026-11-02 (finish without in-game test gates): built defensively, with **GUID stability not confirmed in game** (#111, the in-game identity tests, stays open); tested with the mock client only (what still needs the real client is section ID of the [in-game checklist](docs/G1_checklist.md)).

- **Added: `seen.guid`.** For a person already in your list the GUID is read (through Compat; a secret identity is not read, a secret, malformed or creature GUID is unknown) from the group scan and the target, and stored the first time. Never shown (list, detail, export, `/au debug`), never in the narrator's context, never in the shared list. Proximity still writes nothing and asks nothing.
- **Added: two questions, never a change.** The same name with another GUID ("the same person?") and the same GUID under a new name ("merge?") become a question in the People tab, in `/au relationships identity` and in one private line; only your answer changes anything: **+** (or `identity accept <name>`) replaces the GUID or moves the record to the new name with everything in it (a name already listed refuses), **x** (or `keep <name>`) leaves it and does not ask again this session. The `user` block is never written by the software.
- **Added: guards for GUIDs that prove unstable.** Three same-name mismatches in a session stop the aid until the next login (logged in `/au debug`); the option **Identity code** (on) and `/au relationships guid on|off` turn it off; `/au relationships guid clear` drops every GUID. Removing a person, forgetting the observations and resetting drop the GUID and the open questions.
- **Changed: saved data `relationships.version` 9.** A version 8 file loads unchanged; a `seen.guid` found in an older file was never written by the addon, so it is not trusted and is dropped; malformed GUIDs go and two people never share one. An older addon reads version 9 only.
- **Docs and tests.** ADR 0047, the wiki (Relationships, Settings, Commands, Privacy and Data), ARCHITECTURE, the README commands, the checklist (section ID, EN/IT) and the roadmap row. New `Tests/TestIdentity.lua` (the same name with another GUID, a rename, secret and malformed GUIDs, forgetting, instability, the saved data, nothing leaking); the tests that fix the version follow it.
- **Not verified in the real client:** that `UnitGUID` answers for group members and the target as the dump says, that it is stable across sessions and renames, and how it behaves in secret contexts (section ID of `docs/G1_checklist.md`).

### N8: the companion pet, grief, the death of an ally and letters (issues #220, #125)

Step N8 of the NPC relationships milestone, with the ally's death of the analysis A2 (L11). A bond with the hunter's or
warlock's pet; the narrator mourns once for the pet, an NPC the character was close to and a group member; close NPCs
write letters to the journal. Owner decisions of 2026-11-01 (narration only, never chat, data-driven) and 2026-11-02
(build on the API dump and ADR 0035 without in-game probes or a two-client group test);
[ADR 0046](docs/adr/0046-companion-pet-grief-the-death-of-an-ally-and-letters-in-the-journal.md). The pet, the deaths
and the group are read from signals of the API dump, **not yet confirmed in game**; tested with the mock client only
(what still needs the real client is section N8 of the [in-game checklist](docs/G1_checklist.md)).

- **Added: the companion pet** (`Systems/Companion.lua`). The hunter's beast or the warlock's demon
  (`UNIT_PET`, its name and family; never another class's pet, never a hidden identity) gets a record by its name, with
  no GUID. The bond grows with the hours the pet is out: *a new companion*, *a familiar presence* (2 h), *a trusted
  companion* (12 h), *a bond beyond words* (40 h); each step says a line (`pet_bond`), the last two leave a permanent
  journal line. Calling and dismissing the pet (`pet_call`, `pet_dismiss`, at most once in 20 minutes each, never on
  entering the world or on a flight) and a change of a hunter's pet's mood (`UNIT_HAPPINESS`, `C_PetInfo.GetPetHappiness`:
  `pet_mood`, at most once in 15 minutes) bring a line. Option **Companion pet** (on).
- **Added: grief.** The narrator mourns once per loss, in the inner voice, after the fight: the pet's death
  (`pet_grief`: `UNIT_DIED` with its GUID, the pet dead on `UNIT_PET`, or a demon that vanished a second before its
  death event), an NPC at Friend or above found dead or dying while targeted (`npc_grief`, never one with a grudge, not
  again for 30 days, three a session), with a journal page each (*Fang fell*, *You mourned Bartleby*, kept for good).
  A grief stirs melancholy, a new bond a little joy (`Data/Emotions.lua`).
- **Added: the death of an ally (`ally_death`, #125).** `UNIT_DIED` compared with the GUIDs of the group (read on the
  roster update, never a secret identity), verified on the same unit (`UnitIsDeadOrGhost`, never a feigned death), in
  the open world, dungeons and raids (never battlegrounds or arenas): one lament per loss, five minutes between two (a
  wipe is one), a quarter of an hour for the same member, six a session. The line may name the member and follow the
  relation the user chose; the journal page (*A companion of the road fell*) keeps no name.
- **Added: laments.** With a grief, a literary piece of the event `lament` whose condition `grief` holds goes into the
  songbook (ids and times only) with a private notice, out of combat and unless the literary forms are *never*. Three
  laments in the verses pack, English then Italian (a hunters' lament for a pet, a small-town mourning verse, a lament of
  travelling companions), written through the authoring archive with metadata and editorial records; their three review
  steps are the owner's.
- **Added: letters.** At login (not a `/reload`), the closest NPC at Close friend or above not met for 21 days, never a
  foe, writes a letter: a permanent journal line read in the user's language (an innkeeper's, a merchant's, a
  trainer's or a friend's, three of each, English and Italian) and a private notice. One a login, one a week, the same
  NPC every 60 days. Never game mail, never chat. Option **Letters** (on).
- **Added: lines.** 23 intentions in `base_relations`, English and Italian, all in the inner voice, the griefs tagged
  `topic:death` (base 1289, loaded 1296). Conditions `petMood`, `petStage`, `petKind`, `grief`; placeholder `{pet}`.
- **Changed:** `relationships.version` **8** (`pets`, `letterT`, NPC `mourned` and `letter`; version 7 loads unchanged,
  an older addon reads it only); `/au relationships reset npcs` clears the pets too. N1's `UNIT_DIED` source also tells
  the new module, by GUID, never on the bus. `/au debug` has a line "Companion:". The relationships window has two more
  options (16).
- **Tests:** `Tests/TestCompanion.lua` (366 checks: the data, the private voices and the guards, the pet's call,
  dismissal, mood and bond, who has no companion, the pet's grief once per death and the demon that vanishes, the NPC's
  grief and who is not mourned, the ally's death verified and guarded (secret identity, secret GUID, feigned death,
  roster changes, battlegrounds, quota, raid), the laments, the letters and their gaps, the saved data, no GUID and no
  ally's name saved); `TestRelations`, `TestSchema`, `TestValidator`, `TestPlayers`, `TestHostility`,
  `TestLocalReputation`, `TestConfig`, `check_archive.py` and `check_versi.py` follow the new version, lines and pieces.
- **Docs:** ADR 0046 (and a note in ADR 0035), PACK_FORMAT (conditions, `{pet}`, the events), ARCHITECTURE, the wiki
  pages Relationships, Memory and Journal, Literary Forms, Settings and Privacy and Data, checklist section N8 (IT/EN),
  README (EN/IT), ROADMAP.

### N7: the nemesis and the songs of its fall (issue #219)

Step N7 of the NPC relationships milestone. An elite or rare NPC that kills the character becomes a nemesis, with a
story of its own that grows at each death by its hand and closes with its fall, and a song of that fall in the
songbook. Owner decisions of 2026-11-01 (narration only, never chat, data-driven) and 2026-11-02 (build on ADR 0035
before the N0 run); [ADR 0045](docs/adr/0045-nemesis-arcs-told-for-many-npcs-killed-by-and-the-song-of-a-fall.md).
Who killed the character and the nemesis's fall are read **without the combat log** with the recipe of
[ADR 0035](docs/adr/0035-attacks-kills-and-deaths-without-the-combat-log.md), **not yet confirmed in game**; tested with
the mock client only (what still needs the real client is section N7 of the [in-game checklist](docs/G1_checklist.md)).

- **Added: arcs told for many NPCs** (`Systems/StoryArcs.lua`). An arc may declare `instances = n` (1-5, with
  `subject = "npc"`): one story per NPC, saved as `"<id>#<npcID>"`, at most `n` at a time with slots of their own (not
  those of `arcs.maxActive`); its stories move only on their NPC's events and may close from any opened state. The arc
  itself skipped or disabled stops all of them. Two new real events for the steps: `slain` (an NPC killed the
  character) and `fall` (the character killed an NPC). Journal texts add `subjectTitle` (`{name}`); the journal lists
  the stories under way under the arc's title with their slots (**Nemeses (1 of 3)**). The archive's arc checks
  (`tools/archive/structures.py`) follow.
- **Added: the nemesis** (`Systems/Nemesis.lua`, the arc `nemesis` in `Data/Arcs.lua`). The killer is the last unit
  that held the character's aggro (`UNIT_THREAT_LIST_UPDATE`, `UnitThreatSituation` 2-3) in the last 10 seconds of the
  fight, when only one did, or the target among several; an elite, rare, rare elite or world boss in the open world
  becomes a nemesis (*The Shadow of <name>*: *the mark*, *the long shadow*, *the feud* at the next deaths). At most
  three. Meeting it again (targeting it, or it attacking) brings a line (`nemesis_meet`, at most once every half hour
  each). Its fall by the character's or their pet's hand, or with the character alone on it (N1's `UNIT_DIED` and
  `PARTY_KILL` sources tell the module, by GUID, never on the bus), closes the story: the closing line, its page in the
  journal, a permanent memory. A character who avoids the topic of death has no nemesis; `/au stories disable nemesis`
  turns them off. All the numbers and lists are data: `nemesis` in `Data/Relationships.lua`. Never in chat, no NPC
  behaves differently.
- **Added: the songs of a fall.** When a nemesis falls, a literary piece of the event `nemesis_song` goes into the
  songbook (`Songbook:Add`, ids and times only) with a private notice of its title, after the fight, unless the literary
  forms are set to *never*. Three songs in the verses pack, English then Italian, attributed to a voice: a hunters'
  victory song (a fall at the first meeting), a feud song (after a long feud), a saying of the hill folk that mourns a
  fallen foe. Written through the authoring archive with their metadata and editorial records; their three review
  steps are the owner's.
- **Added: lines.** 11 intentions in `base_arcs`, English and Italian: 7 for the steps of the nemesis's story and 4 for
  meeting it again (base 1266, loaded 1273).
- **Changed:** `arcs.version` **2** (the items `"<id>#<npcID>"`; version 1 data loads unchanged; an older addon reads
  it only). A story never begun is dropped, the arcs come before the stories in the 100 items, and at most 20 closed
  stories are kept for an arc. `/au debug` has a line "Nemesis:".
- **Tests:** `Tests/TestNemesis.lua` (142 checks: the data, the validator of arcs told for many NPCs, killed by one or
  among several, who does not count, the deeper states and the slots, the meeting and its gap, the fall by the
  character, the pet, alone or by someone else, the song after the fight and with the literary forms off, the user's
  choices, the saved data, nothing in chat, no GUID saved); `TestArcs`, `TestSchema`, `TestValidator`,
  `check_archive.py` and `check_versi.py` follow the new arc, lines and songs.
- **Docs:** ADR 0045 (and notes in ADR 0021 and 0035), PACK_FORMAT (Story Arcs: `instances`, `slain`, `fall`,
  `subjectTitle`, the nemesis data), ARCHITECTURE, the wiki pages Relationships, Story Arcs and Literary Forms,
  checklist section N7 (IT/EN), ROADMAP.

### L4: the songbook, a verse that comes back, the culture of origin (issues #122, #123, #124)

Step L4 of the literary forms milestone. The character now keeps the pieces it heard, a piece can come back as a
memory with the same text, and the user chooses the culture the character grew up in. Owner decisions D16, D17 and D19
of #130; [ADR 0044](docs/adr/0044-songbook-recall-and-reading-frames-and-the-culture-of-origin.md). Tested with the
mock client only (the owner chose to skip the in-game gates); what still needs the real client is in section L4 of the
[in-game checklist](docs/G1_checklist.md).

- **Added: the songbook** (#122, `Systems/Songbook.lua`). `cdb.songbook = { version, heard, learned, muted, favourite }`,
  each a map from a piece id to a time: **never a text** (D19). Per character, at most 300 ids and about 10 KB (the
  oldest pieces only heard go first; the user's marks stay), with its version, migration, `Sanitize` and read-only data
  from a newer version. Every literary piece shown is noted (a `lore_test` twin notes its piece); with the memory off
  nothing is. `Songbook:Add(id, "heard" | "learned")` for other systems (N7: the song of a nemesis's fall).
- **Added: the Journal tab Songbook.** The pieces by their first line, favourites first; a piece opens with its whole
  text read from the loaded pack (a song of stanzas with every stanza) and **Learn**, **Favourite**, **Mute**,
  **Forget** (two clicks). A piece whose pack is not loaded is listed by its id. A **muted** piece is never chosen
  again, by any event. `/au songbook [list / reset]`. English and Italian.
- **Added: recall and reading frames** (#123). Frames with `mode = "recall" | "reading"`, `genres` and `styles`, apart
  from the emote frames; six in `Data/Frames.lua`, first person, English and Italian. The event `lore_recall` brings
  back a piece the songbook confirms (heard at least six hours before, not muted, out of its cooldown), in the inner
  voice and with its own id: the frame takes the place of the piece's first line, the attribution, and the verses
  follow. A guard keeps it silent otherwise; never in combat, never with the literary forms set to *never* or the
  inner voice off, never in chat (D16). The Director offers it with the quiet moments (resting, a journey, dusk, night,
  a change of weather), only when the songbook has a candidate; a favourite or learned piece comes back more often.
  Validator: `loreFrameMode`, `loreFrameEvent`, `loreFrameGenre`, `loreFrameLine`, `recallLength` (errors),
  `recallFrame` (warning).
- **Added: the culture of origin** (#124, D17). A row **Culture of origin** in the character soul (a button as wide as
  the longest culture name, measured, and an `x`) and `/au soul culture <culture / ->`: chosen by hand, never from race
  or class, never from Total RP 3 or an archetype; the neutral profile clears it. Cultures in data
  (`literary.cultures`: human, dwarf, gnome, kaldorei, queldorei, orc, troll, tauren, forsaken); a `culture:<people>`
  origin must name one. A `culture:` piece weighs x1.4 in the chosen culture, x0.8 for another culture heard from
  someone else, 0 for another culture in the first person, and is never said with no culture chosen (only `common` and
  `personal` pieces). `ctx.culture` and the condition `culture`. The archive checks the declared cultures too.
- **Changed:** the Journal has one more tab (in the mock's measures the tabs take one more line, so a page of the
  session holds a row less); the soul window has one more row.
- **Tests:** `Tests/TestSongbook.lua` (240 checks: no text saved, the bounds and the saved size, Sanitize, migration and
  newer versions, mute, the guard of `lore_recall`, one id as a song and a memory, recall and reading frames, the
  Director's companions, the validator, the three cases of the culture factor and the unset culture, the Journal tab,
  the culture button); `Tests/check_archive.py` (declared cultures); `TestSoul`, `TestMemory`, `TestLiteraryMeta`
  follow the new row, tab and cultures.
- **Docs:** ADR 0044, PACK_FORMAT (cultures, the songbook and recall frames, validator codes), CONTRIBUTING (the
  attribution line and culture pieces), ARCHITECTURE, the wiki pages Literary Forms, Memory and Journal, Character Soul
  and Total RP 3, Commands, Privacy and Data, checklist section L4 (IT/EN).

### L3: literary metadata, the right moment, songs of stanzas, pieces in the archive (issues #119, #120, #127, #128)

Step L3 of the literary forms milestone. A literary piece now says what it is, what it is for and whose it is; the
validator warns when it comes at the wrong moment; a song can change its verses from one time to the next; and the
pieces are written and reviewed through the authoring archive. Owner decisions D16 and D17 of #130;
[ADR 0043](docs/adr/0043-literary-metadata-genre-matrix-interchangeable-stanzas-and-pieces-in-the-archive.md). Tested with the mock client only (the owner chose to skip the in-game gates); what still needs the
real client is in section L3 of the [in-game checklist](docs/G1_checklist.md).

- **Added: literary metadata** (#119). Rule fields `genre` (verse, song, formula, epigraph, prose, tale), `purpose`
  (remember, mourn, amuse, accompany, bless, warn, advise, celebrate) and `origin` (`common`, `personal`,
  `culture:<people>`, matched later against the culture the user chooses, never the race: D17). Closed vocabularies in
  `Data/Themes.lua` (`literary`), extendable by a pack; carried in the shared rule shape. A genre makes a rule literary
  (category `lore`, private: the Chat Gateway reads it too). No `excerpt`: literary forms never go to chat (D16).
  Validator: `badGenre`, `badPurpose`, `badOrigin`, `literaryField`, `literaryPlaceholder` (errors), `literaryMeta`,
  `verseCount` (warnings).
- **Added: the genre x situation matrix and the warning words** (#120), as data and as validator **warnings**
  (`literaryMatrix`, `literaryWord`): `amuse` never in a dark, plagued or cursed place or after a death, `mourn` never
  ironic or everyday, an `epigraph` at a ruin, a sacred place, a monument or a landmark, `accompany` on a journey; the
  night, snow, a return and faith (English and Italian) ask their condition.
- **Added: songs of interchangeable stanzas** (#127), the one exception to whole lines (ADR 0001). `kind = "stanzas"`,
  `show` 1 or 2: a frame with the refrain and `{stanzas}`, then three to six stanzas; one or two are said, in their
  order, never the same opening twice in a row. Validator errors for a wrong frame, count, verses, metre (a syllable
  estimate), languages, depth, and for any stanza of another song (`stanza*`).
- **Added: literary pieces in the archive** (#128). Columns `genre`, `purpose`, `piece_origin`, `stanza_show`; the table
  `piece_meta` with the editorial record of every piece (metre, rhyme scheme, verses, stanzas, refrain, lore reference,
  review steps metre -> lore -> originality) in `authoring/pieces.csv`, and the view `piece`; `cli piece`; `approve`
  needs the three steps; `check` and `export` report the warnings (matrix, words, the warning phrases of CONTRIBUTING.md,
  verses, records) without failing; `search --genre --purpose`; variants may keep a list of depths.
- **Changed: the verses pack** (`AzerothUnspoken_Versi`) is written through the archive: `Registry.lua`,
  `Texts_enUS.lua`, `Texts_itIT.lua` (its `Versi.lua` is gone) and `Twins.lua`, which makes the `lore_test` twins in
  code. Every piece has its metadata and its record (the 15 of L0 reviewed in PR #136); a new walking song of four
  stanzas, two at a time, on `journey`, waits for the owner's review. The hymn and the late inn song come only in the
  evening and at night (they name it); the Italian saying of trust has four verses, like the English.
- **Tests:** `Tests/TestLiteraryMeta.lua` (319 checks: fields, vocabularies, matrix and words with positive and negative
  samples, stanzas rendered and refused, the Gateway); `Tests/check_archive.py` (literary pieces: archive, record, review
  order, export, warnings); `Tests/check_versi.py` (metadata, the song of stanzas, the archive sees the same facts as the
  validator).
- **Docs:** ADR 0043 (and a note in ADR 0001), PACK_FORMAT (Literary forms, validator codes, the archive),
  CONTRIBUTING (metadata, the right moment, stanzas, the record and its review), ARCHITECTURE, the wiki page Literary
  Forms, checklist section L3 (IT/EN).

### L2: verses on several lines, rare literary forms, long private reading (issues #117, #118, #126)

Step L2 of the literary forms milestone. The engine now gives verses their shape and their rarity, and the narrator
reads long texts. Owner decisions D15, D16 and D20 of #130;
[ADR 0042](docs/adr/0042-literary-forms-category-pacing-line-breaks-and-long-reading.md). Tested with the mock client
only (the owner chose to skip the in-game gates); what still needs the real client is in section L2 of the
[in-game checklist](docs/G1_checklist.md).

- **Added: categories with their own pacing** (#118). `RegisterCategory(id, { budget, window, cooldown, minCooldown })`
  and the pack field `categories = { id = def }`, in data. Such a category paces its **phrases** on any event: the
  Director leaves them out of a spontaneous pick while the category waits (`Pacing:Closed`, `ctx.closed`). The seven
  base categories keep their tables and behave as before. Validator `badCategory`.
- **Added: the literary category `lore`.** One piece in 25 minutes and a pause of 20 at intensity 50, never two within
  10 minutes at any intensity, never in combat. A rule tagged `lore` or `genre_*` is in `lore` unless it says otherwise
  (validator `literaryCategory`). Offline simulation of four hours: 8 pieces at intensity 50, at least 30 minutes apart.
- **Added: the setting "Literary forms"** (`literary.frequency`: never, rare by default, normal), a row in the
  General section of the panel and `/au literary never|rare|normal`, in English and Italian. Normal doubles the pieces;
  never turns them off, also for `/au event lore_test`.
- **Changed: line breaks are kept** (#117). The selection no longer collapses `\n`: one verse per line, at most one
  empty line between stanzas; a text without a break comes out exactly as before (`Engine.NormalizeSpace`).
- **Changed: nothing literary and no line break reaches chat** (D16). The Chat Gateway's private guard also reads the
  category `lore`, in every mode, automatic included; every text bound for chat (`TextFor`, `Send`, the editor) turns a
  break into `" / "`. Validator warning `multilinePublic` for a break in a public voice.
- **Added: long private reading** (#126, D20). The narrator text is in a scroll box as tall as the whole text, up to
  twelve lines; a longer text scrolls with the mouse wheel (taken only when it overflows, never a click). Verses appear
  one at a time, each after the time to read the one before plus 0.8 s; "Reduce motion" shows them at once with the same
  reading time. The history keeps the line breaks (one message per line, indented). A literary form in a private voice
  may reach 600 bytes (`CHAT_LIMITS.READING`).
- **Changed: the verses pack** (`AzerothUnspoken_Versi`): every piece in the category `lore`, the attribution on the
  first line and one verse per line instead of `" / "`; `lore_test` is a `lore` event. `Tests/check_versi.py` follows.
- **Tests:** `Tests/TestLiterary.lua` (131 checks: category pacing, the validator, line breaks, chat safety in every
  mode, the four-hour pacing simulation, the reveal, scrolling, history and the setting); the mock gives line breaks a
  height and keeps scroll offsets and history messages.
- **Docs:** ADR 0042, PACK_FORMAT (line breaks, `categories`), CONTRIBUTING (literary forms rules 7 and 13 and the
  checklist), ARCHITECTURE, README (EN/IT), the wiki pages Literary Forms, The Narrator, Settings, Commands, Chat
  Gateway and First-Run Wizard, checklist section L2 (IT/EN).

### N1: hostility, grudges, betrayal, witnesses and guest-right (issue #213)

Step N1 of the NPC relationships milestone. Raising a hand against an NPC is now remembered. Narration only: no NPC
behaves differently in the game, and nothing goes to public chat. The fight is read without a combat log, with the
recipe of [ADR 0035](docs/adr/0035-attacks-kills-and-deaths-without-the-combat-log.md), which is **not yet confirmed in
game**: the owner chose to build on it before the N0 run. Decisions:
[ADR 0041](docs/adr/0041-hostility-grudges-betrayal-witnesses-and-guest-right.md). Tested with the mock client only.

- **Added: attacks the character starts** (`Systems/Hostility.lua`). A fight counts when the character struck its
  target first (auto-attack, or a spell at an attackable target not already fighting them). The target is read when it
  is chosen, so a neutral NPC that turns hostile when struck still counts as neutral. Players, pets, a target already
  busy with someone else, mobs that were hostile before the fight (left to the nemesis, N7), hidden identities and other
  units hit by area blows never count. No GUID reaches the event bus.
- **Added: grudges of named NPCs.** Only a named NPC (elite, rare, a quest boss, already known, or curated) remembers
  you one by one: it drops to **Hated** and keeps a grudge (`foe`: times, attacks, kills, host). Ordinary NPCs are never
  recorded. A kill by the character or their pet is remembered too.
- **Added: the "Eternal grudge" option** (`relations.eternalGrudge`, on by default): no meeting, quest or good word lifts
  an attacked NPC out of Hated. Off: the grudge holds 180 days after the last attack, then the gains come at a quarter.
- **Added: witnesses, betrayal and the other faction.** Friendly NPCs near on the nameplates shown are the witnesses; a
  known one thinks less of you, and only then does the word reach the town (N6). A witnessed attack on your own faction
  leaves the town wary for a month (slower trust there). The other faction's town or city remembers you as a foe as a
  whole.
- **Added: guest-right.** The innkeeper who binds the hearth is home. Attacking them, or anyone inside their inn, is the
  gravest betrayal: the whole town knows, a long mark, and a permanent journal line *Guest-right broken*. Coming back to
  the hearth's town after five days or more has its own private line, warm or cold.
- **Added: options, notices, conditions, lines.** Options **Eternal grudge** and **Hostility notices** (one private
  notice per fight, never in combat, never in chat). Conditions `relFoe`, `townBetrayed`, `townFoe`, `homeReturn`. Seven
  inner-voice intentions in English and Italian through the authoring archive (base 1,255, loaded 1,262). The NPC detail
  and `/au relationships detail` show the grudge and the keeper of the hearth.
- **Changed: `relationships.version` 7** (NPC `foe`, `home`, town `betray`, `host`, `foe`). Version 6 data load with no
  migration step. All numbers and lists are in `Data/Relationships.lua` (`hostility`, `increments.attack`,
  `attack_host`, `kill`, `attack_witnessed`).

### N9: phrases for the NPC relationships (part of issue #221)

The content of the NPC relationships milestone for the steps already merged (N2-N6). N1, N7 and N8 get their lines in
their own steps. Narration only, and nothing goes to public chat: the recall lines are in the inner voice, the openers in
the dialogue window, the notices in the private narrator. Drafted by an AI session in the project's own voice and
written through the authoring archive (drafts, export; the round trip is still an empty diff): the owner's review of the
pull request is the approval. Tested with the mock client only.

- **Added: 45 recall intentions for `relation_npc`**, in English and Italian, two or three variants each, by NPC role
  (guard, innkeeper, merchant, trainer, quest giver) and by disposition: the first meeting (at dawn, at dusk, in the fog,
  in a sandstorm, back when you were a novice, a stranger who became a close friend, a long and cold acquaintance);
  romance and the vow, subtle and rare (`topic:romance`, weight 0.5); promises (a long wait, a friend waiting, a new
  promise where an oath was broken) and oaths (remembered by a guard, a warm bond that still holds, a cold one, a town's
  inn and watch); nicknames by role and at Deep bond, favours by role and between close friends; titles (Champion, the
  watch, the inn), the word reaching a newcomer by role, and rivals (jealous, ironic, between two inns).
- **Added: 13 dialogue-window openers** (`npcd.<role>.open.*`): a second greeting by the nickname for each role, a
  welcome for whoever holds a title in the town (guard, innkeeper, merchant, flight master), a cold one after a broken oath, and a newcomer's greeting when the word
  of you is good (innkeeper) or bad (guard). `{title}` stays in the inner voice, as ADR 0040 decided.
- **Changed: a third wording for every private notice** of N2-N6 (a level changed, promises and oaths, the vow, favours,
  nicknames, the word, titles, rivals): `variants` is 3 in `Data/Relationships.lua`, with the texts in
  `Data/<lang>/RelationsUI.lua`.
- **Added: more nicknames**: a second one for each people of the classic game and two more for anyone.
- **Counts:** base 1,248 intentions, 1,255 loaded with the example packs (`base_relations` 165, `base_dialogues` 187).

### N6: local reputation, honorary titles and NPC rivalries (issue #218)

A step of the NPC relationships milestone, after N2 and building on N4's town memory. Narration only: NPCs never change
their behaviour in the game, and nothing goes to public chat. Tested with the mock client only: nothing here has run in
the real client yet (G1, steps N6.1-N6.6). The decisions are in
[ADR 0040](docs/adr/0040-local-reputation-word-titles-and-rivals.md).

- **Added: towns.** An NPC belongs to the town where you meet them: the subzone (an inn counts as its village, through
  `towns.aliases`), or the whole city in a capital. None in the open or in an instance.
- **Added: word gets around.** A quarter of every change an interaction or a promise makes to an NPC's trust, respect,
  affection or loyalty goes to the word of their town, good and bad alike, within a limit (15 per axis). The other NPCs
  there hear it at their next meeting, a newcomer all of it ("Remy has heard of you before you say a word: the talk in
  Goldshire has been kind."), and nobody hears their own share back. A broken promise reaches the giver's town even when
  you are far away.
- **Added: honorary titles.** The esteem of a town (its NPCs' dispositions and the quests turned in there) earns
  **Friend of Goldshire**, then **Champion of Goldshire**, with at least three NPCs who know you. Once: a private line
  and a permanent journal memory with no NPC name ("An honorary title: Friend of Goldshire"). A title is kept until the
  esteem falls well below it; a town that remembers a broken oath (N4) withholds it. New placeholder `{title}`.
- **Added: NPC rivalries.** Curated pairs in `Data/NPCs.lua` (`NS:RegisterRivalries`): five pairs of innkeepers who
  compete for the same travellers and the two forges of Goldshire. Become a Friend of one and the other notices at the
  next meeting, once per rival: a little less warmth (`rival_noticed`, not spread to the town) and a jealous or ironic
  line by their temperament.
- **Added: the notices, the window and an option.** All lines go to the private narrator: at most 3 a session, one per
  meeting (a title first, then a rival, then the word), dropped in combat, silent with the narrator. New option **Town
  notices** (on). The NPC detail and `/au relationships detail` show the town, the word there, your title and the
  rivals; the export lists the towns.
- **Added: conditions and lines.** `townTitle`, `townWord` (no person needed) and `relRival` (a relationship
  condition), with four IT/EN recall intentions for `relation_npc` in the inner voice (base 1,190, loaded 1,197, with N5's).
- **Changed: `relationships.version` is 6** (`towns`, the NPC fields `town`, `heard`, `rival`), after N5's version 5.
  Version 4 and version 5 data need no migration (N5's favours and nicknames are kept); an older addon now leaves
  version 6 data read-only. At most 60 towns are kept. All shares, limits,
  thresholds, titles, aliases and pairs are in `towns`, `rivalries` and `increments` of `Data/Relationships.lua` and in
  `Data/NPCs.lua`.
### N5: favours and nicknames (issue #217)

A step of the NPC relationships milestone, after N2. Narration only: NPCs never change their behaviour in the game, and
nothing goes to public chat. Tested with the mock client only: nothing here has run in the real client yet (G1, steps
N5.1-N5.7). The decisions are in [ADR 0039](docs/adr/0039-favours-and-nicknames.md).

- **Added: favours.** A named NPC at Friend or above may ask a small favour when you meet them, one the game checks by
  itself: come back (a meeting from the next day on), buy from me (merchants: a purchase on a later visit), rest at my
  inn (innkeepers: resting in their town hours later, at a login or when the rested state begins), go and see a zone (on
  the same continent and for the character's level; entering it is noted, the next meeting completes it). It completes
  by itself: a reward row (`favour_done`, not counted as a meeting), a journal line with no name ("A favor done for a
  friend") and a private notice. One open favour per NPC, three in all, two asked a session, three days of rest per NPC
  after one; a favour not done in its days lapses without a word and without a cost. A favour is asked only when the
  private narrator can say it.
- **Added: nicknames.** A named NPC at Close friend or above gives the character a nickname once, from curated EN/IT
  lists: the deeds first (quests handed to that NPC, favours done for them, a long road together), otherwise the
  character's class and race, or one for anyone; in Italian the form follows the character's sex. The private narrator
  says it, the journal keeps it ("A nickname: Anvil"), and the NPC's lines use it through the new placeholder
  `{nickname}` and the condition `relNick`.
- **Added: content.** Five dialogue-window openers that greet by the nickname (flight master, guard, innkeeper,
  merchant, trainer) and two recall intentions for `relation_npc` (`rel.npc.nickname`, `rel.npc.favour.open` with the
  condition `relFavour`), in Italian and English: base 1,186 intentions, 1,193 loaded with the example packs.
- **Added: the window and two options.** The NPC detail and `/au relationships detail` show the nickname, the open
  favour with the days left and the favours done. New options **Favors** and **Nicknames** (both on).
- **Changed: `relationships.version` is 5** (the NPC fields `favour`, `favourT`, `favourN`, `quests`, `nick`). Version 4
  data needs no migration; an older addon now leaves version 5 data read-only. NPCs with an open favour or a nickname are
  never dropped by the compaction. Templates, destinations, lists and every number are in `favours`, `nicknames` and
  `increments` of `Data/Relationships.lua`. In-game English uses the American spelling ("favor"); code and data keep
  "favour".

### N4: promises, oaths and oathbreakers (issue #216)

A step of the NPC relationships milestone, after N2. Narration only: NPCs never change their behaviour in the game, and
nothing goes to public chat. Tested with the mock client only: nothing here has run in the real client yet (G1, steps
N4.1-N4.8). The decisions are in [ADR 0038](docs/adr/0038-promises-oaths-and-the-oathbreaker-mark.md).

- **Added: a quest is a promise.** A quest accepted after an NPC's quest dialogue is a promise to that NPC. Only the quest
  id, the NPC's id and times are kept (`relationships.promises`), never a quest title or text. Handing it in keeps it,
  to whoever it is handed. Abandoning it (`QUEST_REMOVED` with no turn-in, settled after a three-second wait or at once
  through the abandon dialog, never for a quest the client flags as completed) lowers the giver's trust
  (`promise_broken`), without counting as a meeting.
- **Added: reminders and relief.** A promise left open a week or more is recalled when you meet the giver ("Marshal
  Dughan has waited 10 days for the task you took on, and has not forgotten it."), not again for most of a day and never
  while the quest is ready to hand in; a late turn-in to the giver brings relief. A promise whose quest left the log
  unseen is let go without a word.
- **Added: oaths and the oathbreaker mark.** With a named NPC already a Friend or more, a promise is an oath, and keeps
  the map where it was sworn. Keeping it earns a little trust and loyalty (`oath_kept`); breaking it costs far more
  (`oath_broken`, usually a level), leaves a journal line with no name ("An oath broken"), and marks the NPC (about eight
  months, longer for the long-lived peoples) and the map (about three months). While a mark fades, the trust that NPC, or
  anyone met on that map, can give is smaller; the NPC and the place each say they remember, once a session.
- **Added: the notices, the window and an option.** Every line goes to the private narrator (`Narrator:Notice`): at most
  4 a session, dropped in combat, silent with the narrator. New option **Promise notices** (on). The detail of an NPC and
  `/au relationships detail` show the open promises and the mark.
- **Added: conditions and lines.** `relPromiseDays` and `relOathbroken` (relationship conditions) and `oathbreakerHere`
  (the place, no person needed), with three IT/EN recall intentions for `relation_npc`. More come with N9 (#221).
- **Changed: `relationships.version` is 4** (`promises`, `marks`, the NPC field `oathT`). Version 3 data needs no
  migration; an older addon now leaves version 4 data read-only. NPCs with an open promise or a mark are never dropped by
  the compaction. `QUEST_REMOVED` is now normalized by the relationships module (`QUEST_STATE` `removed`); the world
  module still rereads the quest log on it. All gains, days and limits are in `promises` and `increments` of
  `Data/Relationships.lua`.

### N3: romance with NPCs, opposite sex only, with a vow (issue #215)

A step of the NPC relationships milestone (owner decisions of 2026-11-01). Narration only and private: NPCs never change
their behaviour in the game, and nothing goes to chat. Tested with the mock client only (G1, steps N3.1-N3.5).

- **Added: attraction grows by itself, slowly, with the attraction axis on (off by default).** Only with a humanoid NPC
  of the opposite sex (the character's `UnitSex` against the NPC's, its `UnitCreatureType`; both read at the dialogue,
  for the session only, never saved). This is a fixed rule, by the owner's decision: there is no preference setting.
  Only from positive interactions with an NPC that was already a **Friend** or more, and never from a merchant or a
  flight master: a chat, quests, the inn, a trainer, the addon's ambient talk. Diminishing returns, a daily cap of 2
  points and the NPC's temperament, all in `romance` of `Data/Relationships.lua`.
- **Added: the vow.** At the top of a romance (attraction 80 and the **beloved** label) a private vow is written in the
  journal once per NPC, as a permanent memory with no name ("A quiet vow, spoken to no one aloud"), and the private
  narrator says one line naming the NPC (never in combat, never with the narrator silent, never in chat). The NPC detail
  in the Relationships window and `/au relationships detail` say "You made a private vow to them." A slider alone never makes
  the vow.
- **Added: two rare recall intentions** for `relation_npc` in Italian and English, in the inner voice: a growing
  attraction (`rel.npc.attraction`) and after the vow (`rel.npc.vowed`), with the new relationship condition
  `relVowed`. More come with N9 (#221). The decisions are in
  [ADR 0037](docs/adr/0037-romance-with-npcs-opposite-sex-and-the-vow.md).
- **Changed: a scale test** no longer assumes that the first synthetic clone shares its shape with another rule (which
  base rule it copies depends on how many base rules there are).

### N2: visible levels, the first meeting and the NPC temperament (issue #214)

Second step of the NPC relationships milestone (owner decisions of 2026-11-01). Narration only: NPCs never change their
behaviour in the game, and nothing goes to public chat. Tested with the mock client only: nothing here has run in the
real client yet (G1, steps N2.1-N2.7).

- **Added: each NPC warms up at its own pace (the temperament).** A multiplier on every automatic gain and on its daily
  cap, both ways, from `temperament` in `Data/Relationships.lua`: a default by role (innkeeper 1.3, guard 0.7, leader
  0.6, banker 0.85), a factor by personality (cheerful 1.15, gruff 0.8, stoic 0.85...), curated overrides in
  `Data/NPCs.lua` (`warmth`, `forget`) and a race factor in the spirit of the long-lived peoples: night elves and draenei
  warm at 0.75 and forget at half the pace (the days of grace before familiarity fades are doubled), blood elves and
  dwarves a little less so. `Data/NPCs.lua` now gives the race of its NPCs and adds a gruff blacksmith (Smith Argus); the
  race of any other NPC is kept when the client gives it. `R:Temper` explains each multiplier.
- **Added: the first meeting.** A new NPC record keeps `met`: the time of day, the weather when the client says it, the
  zone and the character's level then (tokens, a zone name and numbers; no text). New conditions for the recall lines,
  validated and counted as relationship conditions: `relMetLevels` (levels gained since), `relMetDays`, `relMetTime`,
  `relMetWeather`. Five recall intentions for `relation_npc` in Italian and English ("I was still a novice the first
  time I stood here", the first meeting by night, in the rain, in the snow, months ago). More come with N9 (#221).
- **Added: visible levels.** The nine disposition bands are the levels of a bond (Hated 1, Deep bond 9). When an
  interaction moves an NPC to another level, the private narrator says so in one line (`Narrator:Notice`, never chat):
  at most 4 in a session, the same NPC not again for 20 hours (saved), never in combat (held until the fight ends),
  never with the narrator silent, never for a slider the user moved. Reaching Friend, Close friend or Deep bond, or
  falling to Hostile or Hated, leaves a journal line once per NPC and level, with no name (`relation_level`, "A bond
  grows: Close friend"). The numbers are in `levels` of `Data/Relationships.lua`; a new option, **Level notices** (on),
  turns the lines off.
- **Added: the Relationships window shows the level.** The detail of an NPC has a block of its own, **What the addon
  knows**: the level and the way to the next one, the temperament in words and the first meeting.
  `/au relationships detail` prints the same for an NPC.
- **Changed: `relationships.version` is 3** (`met`, `race` and `levelT` on NPC records). Version 2 data moves to 3 with
  nothing to migrate; an older addon now leaves version 3 data read-only instead of dropping the new fields. The journal
  can describe a kind of memory from its tokens (`LivingMemory:RegisterDescriber`).

### N0: probing attacks, kills and deaths without the combat log (issue #212)

The first step of the NPC relationships milestone. Forever gives addons no combat log, so hostility (N1), the nemesis
(N7) and the companion pet (N8) must learn from ordinary events when the player attacks an NPC, kills it or is killed
by it. This step only measures: nothing in the narration changes. Tested with the mock client only: the owner runs the
new section N0 of the in-game checklist, then [ADR 0035](docs/adr/0035-attacks-kills-and-deaths-without-the-combat-log.md)
is confirmed or changed.

- **Added: N0 probes in `/au probe` (#212).** `Core/ProbeCombat.lua` reads on the target the threat situation, dead,
  tapped by others, classification, quest boss, creature type, faction, npcID and interact distance, and a candidate
  "named" verdict (elite, rare, world boss, quest boss, an NPC with a relationship record or in the curated register).
  From the first `/au probe` it also listens to 12 events (`PLAYER_REGEN_DISABLED/ENABLED`, `PLAYER_ENTER_COMBAT`,
  `UNIT_SPELLCAST_SENT`, `UNIT_COMBAT`, `UNIT_THREAT_LIST_UPDATE`, `UNIT_THREAT_SITUATION_UPDATE`, `UNIT_DIED`,
  `PARTY_KILL`, `PLAYER_DEAD` and the nameplate events) and sums up the last 3 fights and 2 deaths: who struck first,
  how many units were engaged or attacking the player, the friendly nameplates around, whether the target died and by
  whose hand, and which unit was attacking the player at the death. Numbers, flags and fixed client words only, never a
  name or a GUID; nothing is saved. `/au probe reset` also forgets the fights and deaths. Every API was checked against
  the Forever dump; `UNIT_DIED` and `PARTY_KILL` were found there and added beyond the issue's list.
- **Added: ADR 0035 (proposed, to confirm in game)**, the detection recipe for attacks, kills, deaths, witnesses and
  named NPCs, and section N0 of `docs/G1_checklist.md` and `docs/G1_checklist.en.md` (ten steps for the owner).
- **Changed: `Core/Probe.lua` can be extended** by other files (`Probe.AddEvent`, `Probe.ITEMS`, free report lines,
  `Probe.resetHooks`); event samples receive the event's arguments. `Tests/check_api.py` reads the event table of
  `Core/ProbeCombat.lua`; the mock has the new unit functions and events (`Tests/TestProbeCombat.lua`).

### U-keyboard-combat: keys, sliders and targets; what the narrator does in a fight (issues #183, #185)

Fixes from the UI review (UI-13 and UI-15 in [`UI_REVIEW.md`](docs/design/UI_REVIEW.md)). Tested with the mock client
only: nothing here has run in the real client yet (G1, checklist K1-K4 and C1-C4).

- **Added: key bindings for every action of the proposal bar, the history, the journal and the NPC answers (#183).**
  Discard, Edit, Next channel, History, Journal and NPC dialogue: answer 1, 2 and 3 join Speak, Another, Pause and NPC
  dialogue in `Bindings.xml`, with their names in English and Italian. The answers of the NPC dialogue window are
  numbered, and the answer keys press the button with that number (Talk on an offer, Close at the end).
- **Added: `/au channel next` (#183).** Moves the waiting proposal to the next channel, like its channel chip; the
  default channel is not touched.
- **Added: "-", "+" and the mouse wheel on every slider (#183).** The Character Soul's 11 trait sliders carry their own
  "-" and "+" (steps of 5); every slider, the relationship axes too, moves by one step with the mouse wheel. The track is
  lighter, 5.4:1 against the window instead of 1.7:1 (3:1 is the minimum for a control), and a slider follows the cursor
  (`OnUpdate`) only while it is dragged.
- **Changed: every button is a 24-unit target (#183).** The window close box, the relationships' filters, column titles,
  "-" and "+" and add/dismiss, and the NPC dialogue's answers and close button were 18 to 22 units high. The narrator's
  header buttons were already 24x24, 6 apart, and its "x" only hides (#209).
- **Changed: short words instead of single symbols (#183).** The journal's row actions say Keep, Delete, Forget, Clear,
  Open, Pause, Skip, Resume, Start, Go, Pick, Turn off, Add and Dismiss instead of "P", "x", "...", "II", ">", "-" and
  "+", each button as wide as its word; the NPC dialogue's close button says Close. The narrator's header keeps its three
  drawn icons: there is no room for words next to the voice label.
- **Added: a "Paused" badge (#183).** While the narrator is paused the speak button shows **Paused** under it (not dimmed
  with the button), and a line asked for while paused says *paused* in its label.
- **Added: an "In combat" setting (#185).** `pacing.inCombat`, in the Narrator section of the panel and with
  `/au combat show|chat|hold|silent`: what a spontaneous line does during any fight. *Show* is the old behaviour;
  *chat frame only* writes it in the chat window and the history, never in the box; *hold until combat ends*, the
  default, keeps the last three lines and shows them half a second after the fight, one after the other, after the
  victory line; *silent* makes the Narrative Director say nothing in any fight (gate reason `combat`). Demanding fights
  stay muted as before.
- **Changed: a chat proposal waits for the end of the fight, in every setting (#185).** A proposal made by a spontaneous
  event in combat is held until `PLAYER_REGEN_ENABLED`, and one already waiting when the fight begins leaves the screen
  and comes back after it, with its time from then and any text typed. With *show*, a line that automatic mode sends by
  itself still goes out. A line the player asks for with a command is never held.
- **Fixed: the proposal editor took the keyboard in combat (#185).** It never opens in combat (button, key or speak key in
  preview mode, which shows the line in chat instead; a second press sends it as it is), and a fight that begins while it
  is open closes it and keeps the text.
- **Fixed: automatic mode retried after the client blocked a send (#185).** After a blocked automatic send the session
  falls back to "confirm to send" and says so once: nothing more is sent by itself, so the client's "blocked" dialog
  cannot come back. The saved choice stays; `/reload`, or choosing automatic sending again, ends it. The settings row and
  `/au debug` show it.
- **Fixed: the speak key made a battle line in combat (#185).** With nothing waiting, in combat it now makes no line and
  says how many lines wait for the end of the fight, or that `/au battlecry` asks for one.

### U-windows: one window shell, Esc, the window scale and sturdier windows (issues #174, #187, #182, #192, #190)

Fixes from the UI review (UI-04, UI-17, UI-12, UI-22 and the rest of UI-20 in
[`UI_REVIEW.md`](docs/design/UI_REVIEW.md)). Tested with the mock client only: nothing here has run in the real client
yet (G1).

- **Added: one window shell, `W.Window` (#187).** The journal, the export window, the relationships, the character soul
  and the setup guide are made by the same factory in `UI/Widgets.lua`: a warm dark surface with a 1-unit bronze edge, a
  title band with the title in one style, a close box at the top right, Esc, the window scale and a redraw when the
  settings change. No Blizzard art: only coloured textures.
- **Added: Esc closes the addon's windows, and every window has a close box (#174).** The five windows are registered in
  `UISpecialFrames`, so Esc closes them before it opens the game menu. Esc on the setup guide does what Skip does (the
  defaults stay and it does not come back at every login). The NPC dialogue window is never registered (ADR 0020: Esc
  would close Blizzard's NPC windows too). The narrator history is left to the narrator's own work (#186).
- **Added: a "Window scale" setting, 80% to 150% (#182).** `ui.windowScale` (default 1) is applied with `SetScale` to the
  five windows and to the NPC dialogue window, at once while they are open.
- **Added: the NPC dialogue window's text size and opacity are in the settings panel (#182).** They existed in the saved
  settings, but no row or command reached them.
- **Changed: the settings panel is grouped (#187).** Five sections under their headers (General, Chat, Narrator,
  Modules, Privacy), each row a plain label next to its control. A stepper is "-", the value as text and "+": its label is
  no longer a button that does nothing. The sections scroll inside the client's settings page. The consents (automatic
  sending, others' Total RP 3, the name from Total RP 3) are under Privacy.
- **Changed: one visual language (#187).** Flat buttons everywhere in these windows. The chosen tab or option has a full
  gold edge and a bar under its label, not a colour only (the green text inside a red button is gone, and so are the
  "» «" marks of the avoided topics and of the relationships' tabs). One brand violet, `#B48CFF`. The actions that lose
  data (Forget everything, Remove person, Forget observations, Neutral profile, deleting a memory, a place or a flag) have
  their own style: a red outline, filled while they wait for the second click.
- **Changed: the text of a consent or a privacy note is 12 units or more (#182).** The introductions of the journal, the
  relationships and the character soul, the relationships' options, privacy note and warning, the export help, the
  consents of the setup guide and the help of the settings panel. Each text is anchored under the one above: the
  journal's tabs start under its introduction, and in the NPC dialogue window the line sits under the title and the
  answers under the line, so nothing overlaps at large text sizes.
- **Fixed: "Neutral profile" took one click (#190).** It now asks for a second click within 6 seconds, like the other
  actions that lose data. Every armed confirmation (Neutral profile and the three of the relationships) disarms only
  by its own token, so an old timer never cancels a newer confirmation, and all of them disarm when the window closes.
  The journal did it already (#200).
- **Fixed: a failed build could leave a window on screen (#192).** Each window is hidden on the line after its
  `CreateFrame`; `Tests/run_tests.py` checks it.
- **Fixed: saved positions (#192).** `W.SavePosition` stores the bottom-left corner read with `GetLeft`/`GetBottom`, so a
  box that grows grows upwards, never down over the action bars.
- **Fixed: the export box (#192).** It is as tall as its text (measured), not a fixed 1000 units, so a long export
  scrolls to its end and a short one has no empty scroll; the line of the cursor stays in view.
- **Fixed: settings changed in one place did not reach the open windows (#192).** One notice, `Config:Changed` (sent by
  `Config:Set` and by every row of the panel), is followed by the panel, the open windows (scale, title, redraw, so a
  change of language re-labels them), the narrator and the NPC dialogue window. Turning the addon or the narrator box
  off takes the line on screen away.
- **Changed: the NPC's name in the dialogue window is the narrator's NPC green (#186).** `#4FB354`, the same as the NPC
  voice of the narrator box, instead of the old `#9BE37A`.
- **Fixed: the classic Interface Options opened on the wrong page (#192).** They are opened with two calls, as that panel
  needs; the newer Settings panel with one.

### U-narrator-look: the narrator's look (issue #186; history parts of #174 and #182)

The PROPOSED narrator of the UI review (UI-16 in [`UI_REVIEW.md`](docs/design/UI_REVIEW.md),
`proposed-narrator.png`), built with coloured textures and the client's fonts only, no Blizzard art. Tested with the
mock client only: nothing here has run in the real client yet (G1, steps N1–N7 of the checklist).

- **Changed: the voices differ in more than a small label (#186).** A 3-unit bar in the voice colour along the left
  edge, the line tinted in that colour, and the inner voice in another typeface (Arial Narrow, one unit larger), a cue
  that needs no colour. The NPC colour is a darker green (`#4fb354`, was `#9be37a`), so the four accents also differ in
  lightness (L\* 87 Character, 81 Inner, 72 Narrator, 65 NPC): for protanopes Character and NPC were ΔE 6.5 apart, now
  about 19. The tint keeps 4.5:1 over a white scene only with a background of 60% or more; under that the text is
  white.
- **Changed: ghost icon buttons in the header (#186, the target size of #183).** Pause (two bars, a triangle while
  paused), history (three lines) and hide (x) are grey icons with no box until hovered, drawn with textures; each is a
  24×24 target, 6 units apart. They replace the three red letter buttons.
- **Changed: "x" only hides the box (#186, #183).** A waiting proposal is no longer discarded: it stays in the Gateway,
  comes back with the next line, and the speak key first shows it again (a second press sends it), so a line that is
  not on screen is never sent (#176). Text typed in the editor is kept as the proposal's edited text, and the editor never opens in a
  hidden box (the speak button's editor option shows the proposal first). The lines held
  behind the proposal are dropped from the box (they are in the history). `Gateway:Confirm` asks the new
  `Narrator:BringBack` first.
- **Changed: the proposal bar (#186).** The channel is a chip in the voice colour at the left (click to change it); on
  the right a quiet text **Discard**, then **Another**, **Edit**, **To chat** and **Send**, the one primary (gold)
  button, which shows the speak key when one is bound and there is room. The buttons are sized to their text and
  right-aligned, with a rule above the bar. The header no longer repeats the channel: it says *proposal* and the
  countdown (`proposal_tag` replaces `proposal_for`).
- **Changed: a thin time line instead of the fade (#186).** A 2-unit line in the voice colour along the bottom edge
  shrinks as the line's time runs out; when it ends the box goes. The frame alpha stays 1, so the opacity setting is
  still applied once, to the background (#173). The line stops 1.5 s before its end while the box is hovered (#21),
  is not drawn for a waiting proposal (its label counts down) and is off with *Reduce motion*.
- **Fixed: fixed offsets at large text sizes (#182, narrator part).** The header height comes from the label's font
  (at least 28, label + 12), the label stops before the buttons, and the text is anchored under the header instead
  of 24 units from the top, so at size 28 the label no longer runs under the buttons or into the line.
- **Added: the history matches the box (#174, #182, history parts).** The same black surface and edge, the narrator's
  font at the narrator's size (its height follows: eight lines), a close box, **Esc** closes it (`UISpecialFrames`),
  and a drag handle with a grip. Until it is dragged it sits above the box and hides with it; once dragged it keeps its
  own place (`ui.narrator.historyPos`, nil by default) and stays when the box hides. `/au narrator reset` forgets it.
- **Changed: the tooltips.** *x* says the proposal is kept; new tooltips for the history's close box and handle.
- **Docs:** [The Narrator](docs/wiki/The-Narrator.md), [Chat Gateway](docs/wiki/Chat-Gateway.md), the G1 checklist
  (new section U-narrator-look); the narrator component of the mockups, the narrator, proposal and history PNGs and
  `narrator-demo.gif` are regenerated from the new layout.
- **Known limits:** the voice label and the muted header text are still under 4.5:1 over a white scene at the 55%
  minimum background (they pass at the default 80%). The dialogue window still uses the old NPC green; it belongs to
  the window style work (u-windows). The inner voice's typeface needs `Fonts\ARIALN.TTF` in the client (G1 N1).

### Licensing touch-ups (ADR 0034)

- **Added:** an express reservation of text and data mining rights for the phrases and narrative data
  (`LICENSE-CONTENT.md`, `tdmrep.json`, `ai.txt`), stated as a reservation of rights, not a technical block.
- **Added:** a `NOTICE.md` in every data folder (licence, reservation, owner), and a statement in `LICENSING.md` that the
  data files are a separate work not covered by the GPL.
- **Added:** a required licensing checkbox in the pull request template, the Developer Certificate of Origin sign-off
  for external contributors, and an advisory (non-blocking) CI job that warns about missing sign-offs.
- **Changed:** the wiki FAQ explains in plain words what players may do with the phrases.

Entries are **grouped by step or activity**, from the most recent to the oldest (milestones M0–M3: S1–S9). Within each group, changes to what already existed (*Changed*) and fixes (*Fixed*) come after the new features. Known limits are at the bottom. The groups for the fix and text-review sessions (Q5, Q6) that run in parallel with this documentation are added above, under their own name.

### U-trp3: Total RP 3 etiquette (issue #191)

Fixes from the UI review (UI-21 in [`UI_REVIEW.md`](docs/design/UI_REVIEW.md)). Checked against the code of Total RP 3
3.5.3 and tested with the mock client only: nothing here has run in the real client with Total RP 3 yet (G1).

- **Added: the narrator stays private while you are out of character.** When your own Total RP 3 status is *out of
  character*, nothing is proposed for chat and nothing is sent by itself, in any mode; a proposal already waiting is
  dropped, not sent or copied, and the reason is said (`gw_ooc`). The first time a line stays private for this reason
  a message says so. New setting `chat.respectOOC`, **on by default**, with the command `/au trp3 ooc on|off`. The
  status is read through the public API (`GetRoleplayStatus`, then `IsInCharacter`) and counts only when Total RP 3
  says OOC plainly. `/au debug` shows *held by Total RP 3 OOC* and the capability `integration:totalRP3:status`.
- **Added: optional emote markup.** With `chat.emoteMarkup` on (`/au trp3 markup on`, **off by default**), a narrator
  emote sent on `/say` or a group channel is written `*action*`, the roleplay convention that Total RP 3's emote
  detection colours, instead of starting with the character's name. `/emote` is unchanged; the closing asterisk
  survives the 255-byte cut.
- **Changed: other players' profiles are read through Total RP 3's public player model only**
  (`AddOn_TotalRP3.Player.CreateFromUnit` and the player object's methods), no longer through the internal
  `TRP3_API.utils.str.getUnitID`, `TRP3_API.register.isUnitIDKnown` and `getUnitIDCurrentProfile`. Every lookup and
  call is inside `pcall`, so an update of Total RP 3 makes the reading answer nothing, never an error. The consent
  rules do not change: off by default, race, class and traits only. Your own character is never read as "another
  player". New capability `integration:totalRP3:others`.
- **Tests:** a shared fake of Total RP 3's public API (`FAKE_TRP3` in `Tests/MockWoWAPI.lua`); the hold in every mode,
  with a waiting proposal and with a broken API; the markup per channel and its length; the adapter with an internal
  API that raises if touched.
- **Not yet:** the row in the settings panel (the panel is being reorganised in parallel; the command covers both
  settings meanwhile).

### U-wizard: consents, the first-run guide and the windows (issues #178, #188, #181)

Fixes from the UI review (UI-08, UI-18 and UI-11 in [`UI_REVIEW.md`](docs/design/UI_REVIEW.md)). Tested with the mock
client only: nothing here has run in the real client yet (G1).

- **Fixed: a double-click passed the two-step confirmations (#178).** Four consents are turned on in two steps: automatic
  sending in chat, the account-shared list, reading other players' Total RP 3 profiles and proximity (nameplates and
  mouseover). The first step shows the whole warning and changes nothing. The second counts only after **2 seconds**
  and inside **30**: a second click or command that comes too soon is ignored. Turning one off is always one step.
  The new `Core/Consent.lua` is the one place that does it, and `Gateway:SelectAuto`, `Relationships:StartSharing`,
  `Relationships:ChangeSetting` and `Interlocutor:ChangeTRP3Consent` use it.
- **Changed: the warning is where the player looks (#178).** It is a confirmation dialog (`StaticPopup`) with the whole
  warning in plain words (for automatic sending: posted in your character's name, seen by everyone nearby, without
  you pressing anything) and two explicit buttons, **Turn on** (disabled for the first 2 seconds) and **Cancel**.
  Without a dialog in the client, the same text goes to chat. The shared-list warning in the relationships window is
  shorter and in the normal font, under the options. Before this the automatic-sending warning went to the chat frame.
- **Changed: the state of every consent is written in words (#178).** *on*, *off*, and while a question is open *off,
  read first* then *off, confirm*; the rows redraw by themselves when the question opens or expires ("click again to
  confirm" can no longer stay on a button). *Read others' Total RP 3* says *on, needs name* when it is on but
  *Name from Total RP 3* is off, and the settings panel explains it in a line. A line under the relationships options
  now explains proximity and the shared list on screen, not only in tooltips.
- **Changed: the commands follow.** `/au mode auto`, `/au relationships share on`, `/au relationships proximity on`
  and `/au who trp3 on` show the warning the first time and ask to repeat the command after a few seconds (within
  30); a repeat that comes too soon says so. The old 10 and 15 second windows are gone. Italian: the settings row is
  now "Total RP 3 degli altri" (it was "Leggi il Total RP 3 degli altri") so that its state fits the button.
- **Changed: the first-run wizard is a guide, in the flat "proposed" design of the review (#188).** A warm dark surface
  with a thin gold edge and a title band, flat buttons (gold fill for Next, gold outline for the others, a text link
  for Skip) in place of the default red buttons (new `W.FlatWindow`, `W.FlatButton`, `W.Card` in `UI/Widgets.lua`).
  7 steps (8 with Total RP 3), with cards, progress dots, a close
  box, **Enter = Next** and **Esc = Skip**. Page 1 is a welcome with the promise ("a private narrator... nothing
  reaches chat unless you choose it"), a **live sample of the narrator** and the language cards. The chat step has one
  card per mode with its description inside, the default marked, and a plain statement that automatic mode posts in
  the character's name for everyone nearby; its confirmation is the dialog above. A new last page lists the four keys
  (speak, pause, another line, NPC) and says no key is bound until you choose, where the speak button is, `/au options`,
  `/au help` and `/au wizard`, with buttons to open the key bindings and the settings, and a line with **the real
  defaults, read from `Config.defaults`** (`Wizard:DefaultsLine`). Every step can be skipped (Skip, the close box, Esc
  or Next); closing the guide in any way counts as skipped.
- **Fixed: the guide opened at the wrong time and built its pages again at every opening (#188).** It now opens
  3 seconds after `PLAYER_ENTERING_WORLD` and waits while the player is in combat; the pages are built once and every
  text is set again on each render, so a change of language is followed.
- **Fixed: windows covered the narrator and stacked without raising (#181).** The new `UI/Windows.lua` registers the
  wizard, journal, relationships and character soul windows: HIGH strata (below the client's dialogs, so a raised
  window never covers a confirmation), `SetToplevel`, raised when clicked and when opened, and **cascaded** when one
  opens exactly over another (the journal's "..." no longer opens Relationships on top of the journal). Whenever a
  window opens, closes or is dragged the narrator box steps out from under it (below it, else above it) and comes
  back to the player's own place afterwards; its saved place is never changed. While the box carries a proposal or
  the wizard's test line it is above every window. A window too tall for the screen to leave room (660 units on a
  768-unit screen) cannot be avoided: the box is then above it. The ambient dialogue window also keeps clear of the
  box.
- **Added: tests** (`Tests/TestWizardConsent.lua`, and the existing tests updated for the two steps): a double-click
  never passes, for each of the four consents; the dialog's text, buttons and disabled button; expiry; commands; the
  state in words and the dependency; every step skippable; the defaults come from `Config`; pages built once;
  opening in combat; windows registered, raised, cascaded, and the narrator never under them. The mock client gained
  strata, levels, `Raise`, `SetToplevel` and a small layout (`GetLeft`, `GetRect`, a screen of 1024 x 768).
- **Docs:** wiki pages First-Run-Wizard (rewritten), Settings, Chat-Gateway, Commands, Relationships, Privacy-and-Data,
  Character-Soul-and-Total-RP-3 and Interlocutor-and-Place; the README files; `ARCHITECTURE.md`; ADR 0003; the mockups
  (`wizard-1` to `wizard-8`, `wizard-test-line`, the four `consent-*` pages; the proposed wizard pages are gone because
  they are now built); the in-game checklist (section U-wizard).
### U: checks for the classes of problems of the third review (issues #162, #165)

The third review (Q8, #167) found problems that every check passed. These checks would have caught them; each passes
on today's content and is tested on a bad example made on purpose (the lines as they were before #198).

- **Added: four validator warnings for the words of a line against its conditions (#162).** `timeWord`: a line that
  names the time of day ("dusk", "night", "tonight", «stasera») asks a `time` the word fits, in its rule, its monologue
  or its situation ("dusk" is not night, as `rain_dusk_return` once allowed). `visitWord`: a zone line that says "new
  ground" or "first time" asks `firstVisit = true`, one that says "here again" a return. `badVisitDeath`: a line that
  names the death ("where I fell") asks `lastVisitBad = "death"`, because `true` is also a flight.
  `itAgreementOther`: in Italian, the speaker and the other together in the masculine plural («ci siamo incrociati»).
  They are warnings (they read words), and the offline tests ask for none on the base packs.
- **Changed: the Italian agreement warning sees more forms (#162).** `itAgreement` now also reads *esserne*, *mi trovi*,
  the third person of a narrator emote (*resta*, *rimane*, *sta*, *sembra*, *sente*: its subject is the character) and
  *degno*, *vicino*, *fermo*, *fidato*, *seduto*, *fradicio*, *primo*, *ultimo*.
- **Added: docs checks (#162).** `Tests/check_docs.py` checks that every `/au` command quoted in the README, the pack
  guide, `CONTRIBUTING.md` and `docs/` exists, with words its keyword table accepts and no old Italian word; that a
  link labelled "ADR NNNN" points to that ADR; that every ADR is in the index with its own title; and that the README
  lists the modules of the Settings window.
- **Added: `Tests/check_api.py` sees more kinds of use (#165).** Events written in a `*_EVENTS` table (the proximity
  events `NAME_PLATE_UNIT_ADDED` and `UPDATE_MOUSEOVER_UNIT` were never checked), in `event = "..."` fields (the items of
  `/au probe`) and in `event == "..."` comparisons; `_G.X` and the frame names of a `*_FRAMES` table, with a new `FRAMES`
  list of FrameXML frames and why each is safe; every string shaped like an API path (`"C_Map.GetMapInfo"`) and the
  names given to `Value(...)`; methods called as `pcall(frame.Method, frame)`; font names written as strings, with a
  new `FONTS` list. It scans every `AzerothUnspoken*` folder, the language and regional packs included. A mutation test
  in `run_tests.py` makes one typo per kind and expects each to be reported.
- **Fixed: lines the new checks found.** `ctx.zone.rest` said "Tonight" at any hour ("Here nobody asks anything of
  you."); `soul.zone.curious` (every variant meets an unknown land) now asks `firstVisit = true`; four Italian lines
  where the speaker and the other were masculine plural are neutral now (`rel.greet.acquaintance`,
  `rel.greet.unknown`, `rel.npc.friend.old`, `rel.player.absent.long`); the README named the Relationships module
  "Relations".

### U-api: client API robustness and a calmer proximity (issues #166, #164)

Fixes from the third review (Q8, #167). Everything here is tested with the mock client only; the in-game checks are
in `docs/G1_checklist.md` and `docs/G1_checklist.en.md` (section "U-api").

- **Fixed: the quest scan no longer invents "no quests" (#166).** If the client raises, hides (secret) or gives an
  unexpected value for the quest log (a count that is NaN, infinite or negative, an entry that cannot be read, a
  completion or objective call that fails), the log is *unknown*: `ctx.quest` is nil, `questActive = false` and
  `questReady = false` do not match, and the next good reading is a fresh baseline (no false progress). A log that
  the client reads as empty is still zero. The quest title is no longer kept in memory (the comment said it was not).
- **Fixed: `/au probe` can no longer lose the report (#166).** The game time with a minute that is not a number
  raised outside the per-probe guard. Now the header, the event samples and every probe are guarded; a probe that
  raises or gives no valid state is shown as `RESTRICTED` and counted, and the others carry on.
- **Fixed: a pack folder that cannot load is not tried again on every continent change (#166).** A failure that cannot
  change in a session (`MISSING`, `DISABLED`, `CORRUPT`, `INTERFACE_VERSION`, the `DEP_*` reasons, `NO_API`) is
  remembered: ten region changes made 23 `LoadAddOn` calls, now one. Any other failure (an error raised by the call)
  gets three tries in all (`Packs.MAX_ATTEMPTS`).
- **Added: a folder that loads but registers nothing is reported once (#166).** The new message `packs_empty` says
  that the folder gave no content, and `/au packs` shows it as "loaded, but gave no content". It used to be silent.
- **Changed: every client call goes through Compat (#166).** New `Compat.After` and `Compat.Ticker` (timers that
  never raise: a missing `C_Timer` or a raising one gives `false`/`nil`), used by the Director, Triggers, the world,
  memory, NPC dialogues, arcs, places, relationships, the journal, the relations window and the speak button.
  `IsInInstance`, `IsInGroup`, `IsInRaid`, `IsInGuild`, `UnitSex`, `UnitExists`, `GetLocale` and `GetCursorPosition`
  are protected too (a raising `IsInGroup` used to raise a Lua error from the channel button). The first-run
  wizard's own `C_Timer.After` is left for the wizard work (#178).
- **Fixed: a crowd of strangers no longer costs a bus event and a name read each (#164).** With "Recognise nearby" on,
  every nameplate and mouseover was an event and a `UnitFullName` read. Now, before anything is published: a
  constant-time check that there is someone to find (a listed player, or the Total RP 3 consent), a throttle per unit
  token (0.5 s) and a global one (20 lookups a second), and one name read checked against the in-memory list.
  Only a person that can be acted on reaches the bus; one already recognised this session does not. Nothing about
  a stranger is kept (the limiter holds times per unit token and counters). Measured offline with a synthetic crowd
  (`Tests/bench_proximity.py`, 300 nameplate events a second for 10 s over 40 tokens, plus the mouse):

  | Scenario | `UnitFullName` reads, before → after | Bus events, before → after | CPU of the mock run |
  |---|---|---|---|
| empty list | 3101 → 0 | 3101 → 0 | 254 → 64 ms |
| 20 listed | 2790 → 221 | 2790 → 1 | 320 → 108 ms |
| 20 listed + TRP3 consent | 2790 → 221 | 2790 → 1 | 263 → 129 ms |

  The CPU column includes the mock's own cost per event, so it understates the gain. In a flood a single sighting of
  a listed player can be thrown away by the throttle: the next nameplate or mouseover is looked at. `/au debug`
  shows how many sightings were throttled.
- **Fixed: switching the relations module off now unregisters the proximity events (#164).** The settings window and
  the presets call `R:ApplyProximity`, and the sources unregister themselves on the first event after the module
  or the option went off by any other path.

### U: slash-command help and the speak button (issues #175, #189)

Fixes from the UI review (UI-05 and UI-19 in [`UI_REVIEW.md`](docs/design/UI_REVIEW.md)). Not yet checked in the real
client (G1).

- **Fixed: `/au help` and the usage messages lost letters and broke lines (#175).** They separated options with a bare
  `|`, which is the client's escape character: `/au narrator [history|reset|clear]` read "historyeset". Options are now
  separated by ` / ` (and `/` inside an option, as in `trp3 on/off`), in the command table and in `soul_help`,
  `mem_help`, `rel_help`, `rel_scope_usage`, `arc_cmd_help`, `other_trait_bad`, `help_prof` and `help_probe`, in
  English and Italian. A new test fails on a bare `|` in any usage line, in any interface text of any language, and
  in what `/au help` prints. The narrator's pause button glyph is fixed separately.
- **Changed: `/au help` comes in five groups (#189).** `/au help` prints the groups (Start, Narrator, Chat, Character,
  Diagnostics) in eight lines, so a default chat window shows all of it. `/au help <group>` prints one group (ten
  lines at most), `/au help <command>` one command and `/au help all` everything, with the diagnostics last. Group
  names are typed in English, like the commands.
- **Changed: the speak button's tooltip says what a click will do (#189).** In private mode (the default) it says that
  nothing is ever sent and that a click shows a line only to you; it no longer says "confirm and speak". With a
  proposal it says "send", or "open it in the editor" in preview mode.
- **Changed: the speak button's default place** is beside the narrator box, no longer 180 units below the centre of
  the screen, over the character. A button you already moved stays where you put it.
- **Added: `/au button editor on|off`.** With it on, a click on the speak button opens a waiting proposal in the editor
  instead of sending it; the speak key and `/au speak` still send. New setting `ui.buttonOpensEditor`, off by default.
- **Added: `/au button on`, `/au button off` and `/au button reset`** (back to the default place). `/au button` alone
  still shows or hides it, and now says which.

### U-journal: journal window layout, confirmations and memory states (issues #179, #180, #190 and #193)

The journal parts of the UI review (UI-09, UI-10, UI-20, UI-23). Tested with the mock client only: the layout and the
tooltips still need a look in the game (G1).

- **Fixed: the tab note no longer covers the last row (#179).** The note (Session, Stories, Relationships, People
  met) has its own line under the tabs; the list shows as many rows as fit below it (10 with a one-line note).
- **Fixed: tab labels no longer overflow their buttons (#180).** Each tab is as wide as its name, measured in the
  game's font, and the tabs take a second line when they do not fit. The open tab is highlighted and underlined
  instead of only coloured (no more `» «`). A row cut at the window's edge shows its whole text in a tooltip.
- **Fixed: deleting a memory, forgetting a place and clearing a flag ask for a second click (#190).** The **x**
  becomes **OK** and the row asks *"Delete this memory? Click OK:"*; any other click, a few seconds or closing the
  window cancels. Each arming has its own token, so the timer of an old "Forget everything" no longer disarms a newer
  one, and closing the window disarms everything.
- **Fixed: memory off or read-only is shown in the journal (#193).** The memory tabs say *"Memory is off: turn it
  on in the settings"* or *"Read-only: saved by a newer version of the addon"*, and their buttons and **Forget
  everything** are greyed out instead of doing nothing.
- **Fixed: `/au debug` (#193).** Hidden values print `<hidden>` instead of the Italian `<nascosto>`, and the report
  lists the **hook** group (and any group it counts) instead of leaving it out of the lines.
- **Changed:** the wiki pages [Memory and Journal](docs/wiki/Memory-and-Journal.md) and
  [Troubleshooting](docs/wiki/Troubleshooting.md), the G1 checklist, and the journal mockups (`journal-*.png`) and
  `chat-debug.png`, regenerated from the updated component.

### U-content: phrase fixes from the third review (issues #158, #159)

The content findings of the third review (Q8, #167), fixed in the language packs and in the rules. The English
meaning is the reference for every Italian rewrite.

- **Fixed (#158, Italian):**
  - The speaker's gender is now marked with `{g:}` where it was always masculine (`world.fog.01`, `world.sub.03`,
    `world.quest.complete.03`, `world.flight.arrive.e`, `rel.player.fear`); `ctx.act.duel.wary` is rewritten without
    a gendered word, since both the speaker and the challenger were involved.
  - The other person is no longer masculine by default: neutral rewrites of `rel.player.trust`, `rel.player.known`,
    `rel.player.shared.duel` and `rel.player.rival`.
  - Meaning errors: «per l'ultima volta» (now «per la volta scorsa»), «civiltà» (now «cortesia»), «abbassa il
    cappuccio» (now «si cala il cappuccio sugli occhi»), and the calque «il più vicino a casa che la strada arrivi».
  - Thirteen calques reworded (Emotions, Situations, World, Relations, Monologues).
  - Light modernisms: "won on points" and "small print" in both languages, «Secondo round» in Italian.
- **Fixed (#159, texts that claimed more than their conditions):**
  - "New ground" / «Terra nuova» removed from `world.zone.rain`, `sit.woundedarrival.inner` and `emo.zone.curious`,
    which also speak on a return.
  - `mem.ret.emo.bad.worried` no longer names a fall: `lastVisitBad = true` also covers a flight.
  - The situation `rain_dusk_return` is now dusk only (it allowed night, and all its texts describe the light going).
  - `mono.rest.hearth` says nothing about the hour ("Tonight", "until morning"), since it speaks at any time.
  - `mono.zone.crest` and `mono.zone.dusk` now need the outdoors and a zone that is not a city (they could speak on
    entering Ironforge or the Undercity); `world.clear.01` now needs the outdoors like every other weather rule.
  - Monologue parts that read wrong in some orders: `mono.muse.stars.2` names the stars itself, `mono.muse.road.3`
    says "the end of the road".
  - `world.flight.long.e` no longer speaks of "hours" of flight; the `sit.secondwind.say` lines no longer assume the
    enemy just beaten is the one who killed the character.
- **Changed:** `PACK_FORMAT.md` and ADR 0032 describe `rain_dusk_return` at dusk only.
- **Added:** a test of these fixes in `Tests/TestContent.lua`, and the night case in `Tests/TestDynamism.lua`.
- Not changed: the Versi line `inn.rhyme.01` ("the friend who won't come again") keeps its ambiguity without
  `topic:death`, the owner's call in #159. The automatic checks for these classes of problem are #162.
- Nothing was tested in the client: the reworded lines remain to be read in game (G1).

### U-narrator: the narrator box and the chat proposal (#176, #173, #177, parts of #179 and #175)

Fixes from the UI review U1 ([UI_REVIEW.md](docs/design/UI_REVIEW.md): UI-06, UI-03, UI-07, the settings part of UI-09 and the pause glyph of UI-05). Nothing here is tested in the game client yet.

- **Fixed: a proposal could be sent after it had left the narrator (#176).**
  - While the Gateway holds a proposal, the narrator box shows it.
  - A private line, a monologue or a story notice that arrives meanwhile goes to the history at once. The label says how many lines wait ("+1 in history"). They reach the box, oldest first, after the proposal is sent, discarded or expired; a line kept waiting more than two minutes stays only in the history.
  - The speak key, the speak button, `/au speak` and **Send** all read the one pending proposal, which is the line on screen.
  - A send the client blocks puts the proposal back on screen even when another line had taken the box.
  - After a send, the history marks the proposal's own entry (with the edited text), not a line that came after it.
- **Fixed: the opacity was applied twice and faded the text too (#173).**
  - The setting is now the background's opacity only: 55–100%, default 80%. Saved values under 55% become 55%.
  - The text always stays fully opaque; the frame alpha is used only for the fade-out.
  - The voice label is 12 px or more.
  - The panel row reads **Background opacity** and steps by 5%.
- **Fixed: fixed time limits (#177).**
  - The mouse over the narrator box stops the proposal's waiting time, not only the fade; it resumes where it was.
  - New setting **Proposal waits**: 25, 60 or 120 s, or until dismissed (`chat.pendingSeconds`, 0 = until dismissed). The label counts the seconds down.
  - New setting **Reading speed** (`ui.narrator.readingSpeed`, characters a second, default 14, about 0.07 s per UTF-8 character; was 0.03 s per byte).
  - New setting **Reduce motion** (`ui.narrator.reduceMotion`): no fade.
  - Story notices get the normal reading time and a place in the history (marked `notice`).
- **Fixed: the settings help text sat on the third row of module buttons (#179, settings part).** It is anchored under the last row of the module grid. The rows are 26 units apart so that the three new rows fit.
- **Fixed: the pause button showed a single bar (#175, pause glyph).** It reads **II**: `|` is the client's escape character. The `/au help` strings are another session's.
- **Added:** strings `proposal_left`, `narrator_held`, `opt_waits`, `waits_forever`, `opt_reading`, `reading_cps`, `opt_motion` and `opt_motion_tip`, in English and Italian; `opt_alpha` reads "Background opacity".
- **Tests:** `Tests/TestNarrator.lua` covers the held lines and their order, discard and x, the blocked send, the hover pause and countdown, "until dismissed", the reading time in UTF-8 characters, reduce motion, the background opacity and label size, the new settings rows and the help anchor. `Tests/TestChatGateway.lua` covers `SetHovered`, `PendingLeft` and the shared source of truth; `Tests/TestConfig.lua` the new limits.
- **Docs:** [The Narrator](docs/wiki/The-Narrator.md), [Settings](docs/wiki/Settings.md), [Chat Gateway](docs/wiki/Chat-Gateway.md) and [ARCHITECTURE.md](docs/ARCHITECTURE.md). The narrator, proposal and settings mockups are regenerated from the new code.
- **To check in game (G1):** the hover pause with a real mouse, the fade and "reduce motion", the **II** glyph, the label length in Italian with the countdown, and the settings canvas height with fourteen rows.

### U-perf: selection speed and memory (issues #157 and #138)

The selection does less work per pick and the registry uses less memory, **without changing a single pick**: the same seed and context give the same line ([ADR 0024](docs/adr/0024-selection-index-compact-registry-and-bounded-memory.md), "Update").

- **Fixed (#157):** the "50% slower since R4" was mostly the benchmark. `Tests/SyntheticArchive.lua` clones rules drawn from all the registered ones, so the 35 rules R4 added made a different, heavier archive. On the same archive R4 cost +5% at 10,000 entries and +7% at today's size; that cost is gone now.
- **Changed, engine:**
  - **Shared rule shapes.** The fields that repeat across rules (pack, events, voice, form, category, depth, weight, cooldown, specificity, tier, monologue fields) live in one interned table, the rule's metatable. A rule table now holds 8 slots instead of 16. Reading `p.field` is unchanged; a write gives that rule its own copy; `pairs(p)` shows only the rule's own fields.
  - **Shared conditions.** Rules with the same conditions share one table. `Engine:DropPack` releases shapes and conditions.
  - **Memo of one pick** (`Engine.MEMO`). Each shared conditions table is checked once per pick. In a pick that weighs at least 128 rules, the weight factors are computed once per combination of descriptive fields, with the same operations in the same order. The union of the index groups is cached until the index changes. Smaller savings in `WeightedPick`, `TierPool`, `AnyUsable` and `Traits.Evaluate` (an empty profile).
  - `Engine:SetWeightHook(factor, name, fn, pure)`: the new `pure` argument (true, or a function of the context) says that the hook reads only the context and the rule's descriptive fields. The hooks of the soul, emotions, interlocutor and relations are pure. The place hook is pure except in battlegrounds, arenas and boss fights.
- **Changed, tools:**
  - `Tests/bench_scale.py` prints the commit and the Lua instructions per pick (exact, independent of the machine's load).
  - `--archive-dir` keeps the synthetic archives, so two versions measure the same rules.
  - `Tests/trace_picks.py` has `--soul` and `--emotion`.
  - `Tests/run_tests.py` prints the instructions per pick at 2,000 entries and warns above 1.25 times `Tests/perf_baseline.json`.
- **Tests:** `Tests/TestScale.lua` runs the same seeded picks with the memo off and on (neutral; a soul with emotions; a hook that is not pure) and requires the same trace. It also checks shapes, copy on write, shared conditions, the cache and `DropPack`. Seven `trace_picks.py` configurations gave byte-identical traces before and after.
- **Measured** (same archive, one language, median of three runs; instructions are exact):
  - today's size: 0.68 → 0.49 ms per pick (18.3 → 14.8 thousand instructions), 5.5 → 5.7 MB.
  - 10,000 entries: 1.66 → 1.16 ms, p95 4.96 → 2.96 ms; 23.3 → 17.2 MB.
  - 50,000 entries: 7.71 → 3.20 ms, p95 27.0 → 10.9 ms (301 → 95 thousand instructions); 93.9 → 61.6 MB.
  - Regional packs (`bench_packs.py`): one region 8.0 → 6.0 MB; every region kept 65.2 → 49.1 MB.
- **Known limits:** the #138 targets at 50,000 entries are not met yet: p95 under 5 ms and memory under 40 MB. Registering 50,000 rules costs about 45% more Lua instructions. The base packs use 0.2 MB more. Nothing is measured in the client yet (D3, `/au prof`).

### Funding: Ko-fi link

- **Added: `.github/FUNDING.yml`** with the Ko-fi account, so GitHub shows a Sponsor button. A short "Support the project" section in the README (English and Italian) and on the wiki home page. Donations are optional, unlock nothing, and are never requested inside the addon.

### U-relations: the Relationships window fits the screen and shows its list (#171, #172, #184, parts of #179 and #180)

Fixes from the UI review U1 ([UI_REVIEW.md](docs/design/UI_REVIEW.md): UI-01, UI-02, UI-14, and the relationships parts of UI-09 and UI-10). Nothing here is tested in the game client yet.

- **Fixed: the list rows hid their own text (#171).** Each row was a red panel button drawn over the cells. The rows are now plain buttons that own their cells, with a stripe every other row and a highlight under the mouse. A cell that is too long ends with "...", and the row's tooltip shows the whole row.
- **Fixed: the window was taller than the screen (#172).** It was 758 units, and 914 for a player's detail, against 768 at UI scale 1. Every view is now 660 units tall and 720 wide:
  - the detail has two columns (axes, label and feelings on the left; how you see them, note and tags on the right), with the observed block across the window and the person's buttons in the footer;
  - the seven options moved to a new **Options** tab, next to **Relationships** and **People met**.
- **Fixed: the label, note and tags boxes lost text or wrote it on the wrong person (#184).**
  - They now save when they lose focus: Enter, another box, another tab, Back, Close.
  - A draft always goes to the person it was typed for, even when the journal opens someone else.
  - Leaving a box untouched writes nothing, so an empty label box no longer clears a label chosen from the list.
  - Esc puts back the saved text.
  - The search box gives the keyboard back on Enter and when the view changes.
- **Fixed: the shared-list warning grew over the detail's buttons (#179, relationships part).** It now appears in the Options tab, under the privacy note, laid out top-down. The confirmation dialog itself is for wave 2 (#178).
- **Fixed: labels wider than their buttons (#180, relationships part).**
  - The trait buttons are 332 units wide, the label and first feeling buttons 244.
  - The tabs, filters, "Add to the list" and the footer buttons are sized from their text with `GetStringWidth()`.
  - The Type column is 76 units.
  - The label button reads "Chosen: friend" or "Automatic: acquaintance"; "click: change" moved to its tooltip.
- **Added:** strings `rel_tab_options`, `rel_options_hint`, `rel_row_tip`, `rel_custom_tip` and `rel_edit_tip`, in English and Italian.
- **Tests:** `Tests/TestRelations.lua` checks four things in Italian and English:
  - every view is at most 680 units tall;
  - no two widgets overlap and no label is wider than its button;
  - the longest trait, label, feeling and option values fit;
  - the cells belong to their row, and the boxes save on focus loss to the right person.
- **Docs:** [Relationships](docs/wiki/Relationships.md) describes the new layout and the Options tab. The relationships and consent mockups are regenerated from the new layout, with a new `relations-options.png`.

### Licensing (issue #2)

The project now has a licence, chosen by the owner ([ADR 0034](docs/adr/0034-licensing-gpl-code-reserved-phrases.md)).

- **Added: [`LICENSING.md`](LICENSING.md)**, the overview of what each licence covers.
  - **Code:** GPL-3.0-or-later ([`LICENSE`](LICENSE)).
    - An additional permission lets phrase packs that use only the public pack interface have any licence.
    - The name "Azeroth Unspoken" is not licensed: a modified version needs another name.
  - **Phrases and narrative data:** all rights reserved, with permitted uses ([`LICENSE-CONTENT.md`](LICENSE-CONTENT.md)). Covered: `AzerothUnspoken/Data/`, the language, regional and verses packs, and `authoring/`.
  - **Example pack and `PACK_FORMAT.md`:** MIT ([`AzerothUnspoken_Example/LICENSE`](AzerothUnspoken_Example/LICENSE)).
  - **Documentation:** CC BY 4.0.
- **Changed:**
  - Every `.toc` file declares its licence in `## X-License`.
  - The Licence sections of `README.md` and `README.it.md`, and the notice at the top of `PACK_FORMAT.md`.
  - `CONTRIBUTING.md` has a new section, "Licensing of contributions".
  - The wiki FAQ answers "Can I reuse its lines or its code?".
  - The ADR index no longer lists the licence as a pending decision.
- No change to the addon's behaviour.

### U1: UI and UX review and mockups of every window (issues #171-#194)

A review of the interface by an expert panel (frontend, visual design, accessibility, WoW addon UI) and mockups of
every window, made from the code only: nothing has been tested in the real client yet. No addon code changed.

- **Added: [`docs/design/UI_REVIEW.md`](docs/design/UI_REVIEW.md).** 23 findings merged from 94 (1 Critical, 9 High,
  11 Medium, 2 Low), each with file and line and a recommendation, a contrast table computed from the code's colours
  and an English/Italian string-length table. Each finding is a GitHub issue (#171-#193); the outcome is #194.
- **Added: `docs/design/mockups/`.** 64 HTML mockups on one shared stylesheet (the
  narrator in each voice, history and pause, the chat proposal and its editor, the speak button, each wizard step in
  English and two in Italian, the settings panel, every journal tab, the relationships window and its details, the
  character soul, the NPC dialogue, the consent screens, `/au help` and `/au debug`), their PNG renders, 6 PROPOSED
  mockups and `narrator-demo.gif`. Original landscapes and stand-in widgets: no Blizzard art, icon, font or
  screenshot. Every image says it is an illustrative mockup, not an in-game screenshot. The generators are in
  `docs/design/mockups/tools/` (headless browser for the PNGs, Pillow for the GIF).
- The README and the wiki are not changed here: the report lists each image and the page it is meant for (U2).

### Q9a: monologues and literary lines never reach public chat (issues #152, #163 and #153)

Fixes from the third review (Q8), the most urgent first ([ADR 0003](docs/adr/0003-private-narrator-and-chat-gateway.md), [ADR 0032](docs/adr/0032-monologues-of-whole-phrases-and-composite-situations.md), owner decision D16 in #130).

- **Fixed: a narrator monologue could become a chat proposal, or be sent automatically** (#152). The Chat Gateway decided from the voice alone, so a narrator monologue (`mono.zone.crest`, `mono.zone.dusk`) was proposed in `PREVIEW` and `CONFIRM_TO_SEND` and could be sent on its own in `AUTO_ONLY_IF_ALLOWED` with the second consent. One central check, `Gateway:PrivateReason(rec)`, now answers for every path to chat: `Propose` (spontaneous lines and the ones you ask for), `Reroll` (an alternative is never a private line), `SendPending`, `CopyToChat` (a private line found in the pending slot is dropped and refused with `private_only`) and `Send` with a proposal. It reads the record **and** the rule it came from (`Engine.byId`), so it holds even when a pack's data is wrong.
- **Fixed: literary forms had no guard** (#163, D16). A line whose rule carries the tag `lore` or a `genre_*` tag is private whatever its voice: it is shown in the narrator and never becomes a proposal. The check reads the tags of the rule, so a narrator or character line from an external pack cannot reach chat.
- **Added: validator error `literaryPublic`** (#163): a `lore` or `genre_*` tag on a line in a public voice (narrator, character). Private voices (inner, npc) stay allowed. The archive refuses the same intention when it is approved or reviewed (`tools/archive/store.py`, `check_content`). Shared definition: `Engine.IsLiteraryTag` and `Engine.HasLiteraryTag`.
- **Fixed: a composite-situation line shrank the anti-repetition window of its event to one entry** (#153). A composite pick weighs only the lines written for its situation, so the window was cut to that pool and the recent victory, levelup or zone lines became eligible again. A composite pick now never trims the window below its current length.
- **Added: `gw_private_only`**, the notice when a private line is refused at sending.
- **Tests:** `Tests/TestChatGateway.lua` (every mode, the key, the copy to the chat box, reroll and the pending slot, with a monologue, a monologue with wrong data, a verses line in each public voice and a composite line that stays ordinary), `Tests/TestValidator.lua` (`literaryPublic` on a planted line), `Tests/TestDynamism.lua` (the window length after composite picks).
- **Still open:** the window of an event is still trimmed to the pool of the current pick for ordinary picks too (a `say` pick shortens what an `emote` pick filled), as noted in #153.

### Q9b fixes: saved data (issues #154, #155 and #156)

Findings of the third review (Q8, #167): whoever loads must respect newer versions and clean what it reads, and records made from the shared list must stay tied to it ([ADR 0006](docs/adr/0006-savedvariables-and-schema-versions.md), [ADR 0030](docs/adr/0030-proximity-session-proposal-and-account-shared-list.md)).

- **Fixed: Personality and Emotion rewrote data from a newer version** (#154). A `personality.version` or `emotion.version` above the known one now makes the module **read-only**: it reads a copy, the saved section keeps its version and every field this version does not know (it used to be saved back as version 2 / 1, with unknown traits, `base` and the archetype lost). `SetTrait`, `SetArchetype`, `ToggleTopic`, the Total RP 3 consent, `Persist` and `Reset` do nothing, `/au soul` and `/au emotion` say why (`soul_readonly`, `emotion_readonly`, English and Italian) and `/au debug` lists the error. `Config:Load` no longer passes such a section through `Merge` and `Validate`.
- **Fixed: a lost or damaged `schemaVersion` migrated the personality again** (#154). Character migration 3 sets `personality.version = 1` only when there is none, global migration 2 acts only on a file that still has `output.mode` (a consent to automatic chat already given is not taken back), and `Personality:Profile` decides by the profile's shape when its version is missing or unusable (`-1`, `0`, `0.5`, a string). Infinity counts as a damaged schema version, like NaN (it used to count as a newer schema and froze both files read-only).
- **Fixed: a record made from the shared list outlived the list** (#155). When a character observes a person who is only on the account's shared list, its record now carries `via = "shared"` and no `source` (it used to copy `source = "user"`, which made a person "added by the user" whom nobody added). Such a record is ignored while the shared record is missing, dropped when that character loads, and dropped at once by the character that turns sharing off. **A record with choices of its own, and every `user` block, are never touched**; a user action that gives the character choices (`SetScope`, `CopySharedHere`) clears `via` and ties the record to the character. Nothing is dropped while the account's list cannot be read (a newer version wrote it). Records already saved by an older version cannot be told apart from people the user added, and stay.
- **Fixed: loaded data was not cleaned** (#156). At start-up the addon now brings back inside their limits, and reports in `/au debug`:
  - **future times**: `memory.last` and the emotions' `at` become now (so a cooldown ends instead of lasting until a date a wrong clock wrote, and a saved emotion decays again); the same for the times, facts and decay day of the relationship records;
  - **huge counters**: `memory.uses`, `seen.count`, `seen.kinds`, `talks` and NPC counts are capped at 1,000,000;
  - **emotion records** are rebuilt as `{ v, at }` with `v` from 0 to 1 (extra fields, such as a 200 KB one, no longer survive);
  - **the list of players** is capped at 300 when loaded, in the character layer, in the account's shared layer (also with sharing off) and in the union of both with sharing on: records without choices go first, the least observed first; a person with choices is never dropped (a list full of them stays over the limit and is reported);
  - an **archetype** that is not a string, or `neutral` with traits, becomes `custom` (it used to become `neutral` with the traits kept).
- **Decided: the dormant path of pack phrases is documented, not changed** (#156, point 3). `DecayMemory` runs when the base addon loads, before the Example, Versi and regional packs register, so their `last` entries are kept for at most 30 days (`Engine.DORMANT_LAST_MAX`, ADR 0025 §7). ADR 0024 and the comment of migration 7 said "when every pack is registered"; both now say what happens. Bounded, and moving the decay later would risk dropping the cooldowns of packs that load on demand.
- **Changed: docs.** ADR 0006 §5 and the new §6 (loaded data is cleaned); ADR 0030 (§11, §13) and ADR 0026 (`via`); ADR 0024; the wiki pages Privacy and Data, Relationships and Troubleshooting (limits and what turning sharing off drops).
- **Tests:** `Tests/run_tests.py` (a real `/reload` of personality v3 and emotion v2 untouched through a session and a second load; a lost `schemaVersion` in four shapes; a chained migration from every schema 0-6 and from no schema at all, with damaged and partial inputs, each with an idempotent second load), `Tests/TestEmotion.lua` (read-only personality and emotion, repaired versions, rebuilt emotions, future `last`, huge `uses`, archetype), `Tests/TestProximityShared.lua` (two characters: removal, sharing off, choices never dropped, a newer account list; the player cap and the counters and times of relationship records), `Tests/TestConfig.lua` (infinity, idempotent migrations, newer sections left alone).
- **Not covered:** the timestamps of the Living Memory entries and places are still taken as saved.
### Q9c: docs and UI text that match the code (issues #160 and #161)

The third review found texts that told the player to type values the commands refuse, a wrong privacy default and developer docs that had drifted.

- **Fixed: the wizard said the Social module "is off by default"** (#160). The default is on and the module is a placeholder: the text (English and Italian) now says that it shares nothing without your explicit consent.
- **Fixed: README and G1 checklist** (#160). The chat modes are `private`, `preview`, `confirm` and `auto` (not the Italian words), the depth values are `natural|literary|elevated`, steps 17-18 ask for "0 errors" instead of exact totals, and step 73 now checks the hint for `/au intensità`.
- **Changed: `/au stories` usage** lists `on`, `off` and `status`; `/au relationships reset` documents `shared` in the wiki.
- **Removed: undocumented argument synonyms** (#160, ADR 0023): `emotion clear`, `soul reset` (use `soul neutral`), `journal flags` (use `journal flag`), `relationships scope <name> this` (use `character`) and `relationships share status` (no argument shows the state).
- **Docs (#161):** ADR 0006 versions and `emotion`, English command names in ADRs 0003 and 0016-0021 with a Step 0 note, links to ADR 0029 labelled correctly, R4 comments cite ADR 0031, counts and lists in the READMEs and ARCHITECTURE, the ADR index, the English checklist scope and the docs rule (every `AzerothUnspoken_*` folder).

### Q7 fixes: shared pack keys, Italian gender agreement, wizard (issues #69, #70, #71 and #77)

Older low-priority issues from the reviews, closed together ([ADR 0033](docs/adr/0033-keys-shared-between-packs-refused-unless-overridden.md)).

- **Changed: a pack that registers a key another pack holds is refused** (#69). It applies to scripts (`RegisterDialogues`), NPCs (`RegisterNPCs`), places (zones, subzones, instances: `RegisterPlaces`) and arcs (`RegisterArcs`), which used to be replaced silently by the last pack loaded. The entry is not registered, the base data stays, `/au debug` lists the notice and `/au validate` reports `keyCollision` (error) with both pack ids. `override = true` on the entry or on the call replaces it on purpose, as a whole, and `/au validate` reports `keyOverride` (warning) with who replaced what. Give each call your `pack` id; the same pack registering its own key again (a regional pack built again) is not a conflict, and a call with no `pack` can take a free key but not register it twice. The base files register under `base_dialogues`, `base_npcs`, `base_places` and `base_arcs`. `PACK_FORMAT.md` ("Keys shared between packs") and the examples are updated, a pack written before this change that relied on replacing needs `override = true`. A refused arc also loses its texts in that call, a refused place does not add its tags.
- **Added: validator code `itAgreement`** (warning, #70, #71): an Italian text with a form of *essere*, *sentire* or *restare* in the first or second person followed by a masculine participle or adjective from a list (stato, venuto, stanco, pronto, sicuro...), outside `{g:}` and `{og:}`. It is strict on purpose, to stay reliable. The whole base content gives none (a test).
- **Fixed: Italian lines that assumed masculine** (#70, #71). The character's own participles take `{g:}` (`Sono {g:stato|stata} su sedili peggiori`, `non mi ha {g:visto|vista}`, `mi hanno {g:trattenuto|trattenuta}`, `non mi ha {g:voluto|voluta}`); a target of unknown sex gets no generic masculine (`chi giace a terra` instead of `il caduto` and `il compagno caduto` in the resurrection emotes, `creatura delle zanne` and `bestia mia` for the beasts, `da dove provieni` for undead and demons, `quanto si è disposti a dare`); the guard that says `Con te posso essere franco` now says `parlare chiaro`. The editorial rule is in `PACK_FORMAT.md` ("Placeholders"). Left as it is: `rel.battle.lover` ("lei, o lui"), neutral on purpose.
- **Checked: `{og:}` in NPC lines** (#71): in a dialogue `ctx.other` is the NPC, so `{og:franco|franca}` gives the NPC's gender and `{g:}` the player's; with the NPC's sex unknown the line is discarded and a neutral variant is used. A test covers a woman NPC, a man NPC, an unknown one and the test NPC.
- **Fixed: the wizard showed NPC dialogues and Stories as not active** (#77). The wizard and the settings panel now read one list, `Config.MODULE_LIVE`, so the `*` appears only for Social and Audio. The note about it is removed from the wiki page of the wizard.
- **Checked: README and wiki commands** (#77). The README documents `/au validate [full|<pack>]` since the English command names (#132), and every command in the README and the wiki exists in `UI/Commands.lua`; nothing to change.
- **Tests:** `Tests/TestKeyClaims.lua` (55 checks: the four registrations, refusal, override on the entry and on the call, the owner registering again, unnamed packs, separate kinds, texts of a refused arc, notices, validator codes), `itAgreement` and the clean base in `Tests/TestValidator.lua`, `{og:}` of NPCs in `Tests/TestNPCAlive.lua`, the module list of the wizard in `Tests/TestNarrator.lua`. The archive round trip is unchanged (an empty diff).

### R3c: monologues and composite situations (issues #99 and #100)

Last part of the Dynamism milestone of the roadmap R3 ([ADR 0032](docs/adr/0032-monologues-of-whole-phrases-and-composite-situations.md); tracking issue #131). Two similar moments can now sound different depending on what comes with them, and a quiet moment can open into a short train of thought, **still with one intervention per moment and only whole, hand-written phrases**. With `Engine.R1_COMPAT` the seeded trace of 3,000 picks (`Tests/trace_picks.py --r1`) is byte-identical to `main`.

- **Added: monologues** (#99). A rule with `kind = "monologue"` and `parts` (two or three ids) is said as one intervention: one gate, one die, one slot of budget and quota, one entry in the narrator. It has no texts of its own: each part is a **whole phrase** with its own variants, marked `chainable` (`"only"` when it is never said alone, `true` when it also stands on its own). `order = "free"` lets the parts after the first change places. Only the **narrator and the inner voice** have monologues, so they never reach chat; a narrator monologue opens with an emote after the character's name and continues with whole sentences. Each part counts as used; a monologue weighs ×0.2 while another one is among the last six interventions.
- **Added: composite situations** (#100). Situations are **data** (`situations = {}` in a pack, `NS:RegisterSituation`; the base ones in `Data/Themes.lua`): `close_call` (a victory after low health in the same fight), `second_wind` (a victory soon after a resurrection), `hard_won_level` (a level right after low health or a death), `wounded_arrival` (a new zone still wounded), `rain_dusk_return` (a return in the rain at dusk or night). The Director remembers the events offered in the last five minutes (names and times, never saved); when the winner of a moment leads a situation, `Director:Compose` puts it in `ctx.situation` and the lines written for it (new condition `situation`) are tried first. **With no fitting line the single winner speaks as before.** The offers it includes are merged once: a candidate of the same moment is logged `merged` (its `onResult` gets `merged`), not `outranked`.
- **Added: validator rules** for monologues (`monologueParts`, `monologueOrder`, `monologuePart`, `monologueVoice`, `monologueForm`, `monologueStyle`, `monologueTheme`, `monologueLength`; warnings `monologueBusy`, `monologueText`, `orphanPart`; load issues `badKind`, `badChainable`) and for situations (`badSituation`, `situationLead`). The weather-word warning knows that a line of `rain_dusk_return` may name the rain.
- **Added: content.** 8 monologues (23 parts, two variants each) for thoughts, arriving in a zone (also at dusk), the inn, a new level and a resurrection, and 10 composite-situation lines (two voices per situation, two or three variants), in English and Italian, in the new packs `base_monologues` and `base_situations` (1,169 base intentions, 1,176 phrases).
- **Added: counters.** `/au prof` reports the monologues and the composite situations of the session; the record of a line carries `kind`, `parts` and `situation`. `Gateway:Narrate` also returns the record it showed.
- **Changed: the archive.** New columns `kind`, `parts`, `part_order` (the rule field `order`) and `chainable` in `intention` and in `authoring/intentions.csv`, read and written by the importer, the exporter (their own line in the canonical style), the overlay and drafts; a draft monologue is refused unless its 2-3 parts are chainable phrases of its own private voice, and needs no texts. The coverage report does not count a part said only in a monologue as a line of its event. The round trip stays an empty diff; `Tests/check_archive.py` has a section for the new fields.
- **Measured** (`Tests/bench_m2.py`, now also reporting monologues and situations; 3 hours, 3 seeds, 2 characters, against `main` on the same machine): a composite line about **5 times per session (5.9% of the interventions**: hard-won level 2.3, close call 1.3, wounded arrival 1.0, second wind 0.3), a monologue about **0.8 times (1%**, in proportion to the eight written); same theme 1.4% -> 0.8%, "says"/"murmurs" 6.3% -> 7.3%, combat 34.8% -> 34.9%; `PickEntry` mean 0.58 -> 0.55 ms, p95 1.0 ms. The seeded trace without `--r1` changes (new candidates change the random draws).
- **Tests:** `Tests/TestDynamism.lua` (a monologue is one record of whole variants in order, parts never alone, fixed and free order, narrator emote then sentences, `R1_COMPAT`, one intervention for the Director, the validator rules; victory after low health gives `close_call` and exactly one line, a candidate of the same moment is merged, no fitting line gives the ordinary winner, windows, order, `withAny` and `when`, no composite line outside its situation, situation validation); `Tests/TestScale.lua`, `TestContent.lua`, `TestChatGateway.lua`, `TestSchema.lua`, `TestValidator.lua` updated for monologues and the new counts.
- **Not verified in the real client**: how a monologue reads in the narrator box, and whether the windows of the situations (30 s, 2-5 minutes) match real fights. Steps R3c.1-R3c.5 of `docs/G1_checklist.md`.

### R2b: Story Arcs and NPC Alive as data in the archive (issue #143)

The 202 intentions that still built their rules in code (`base_arcs`, 33, and `base_dialogues`, 169) and the structures around them are now plain data, so the authoring archive holds **every** intention and the coverage report says **0 not archived** ([ADR 0027](docs/adr/0027-sqlite-authoring-archive-and-exporter.md), item 9). Nothing changes in the game: the registry, events, arcs, dialogue scripts and texts the game registers are the same, checked by running the Lua before and after.

- **Changed: the data files are literal tables.** `Data/RegistryArcs.lua` and `Data/RegistryDialogues.lua` list their rules one by one (the `Rule` helper and the loop over the table of tokens are gone; the legend of the tokens stays in a comment); `Data/Arcs.lua` and `Data/Dialogues.lua` spell out the arcs, the scripts and their replies (the helpers `StarterZone`, `Choice`, `Common` and `With` are gone; the shared starting-zone condition is a local constant of plain data). The engines `Systems/StoryArcs.lua` and `Systems/NPCAlive.lua` stay generic and interpret whatever is registered, so a pack adds arcs and dialogues the same way.
- **Added: `pack` in `NS:RegisterDialogues({ pack, scripts })`** (as in `NS:RegisterArcs`; the game ignores it, the archive files the scripts under it) and the pack id as the third argument of `NS:AddArcTexts` in the base language files.
- **Added: `editable = true` on a dialogue reply**, for a reply the player may rewrite. It is the only exception to the rule that a reply is a neutral question or action.
- **Added: the archive reads, writes and checks the structures.** New tables `arc`, `arc_text`, `arc_step`, `script`, `script_node` and `script_reply`; the importer reads `Data/Arcs.lua`, `Data/Dialogues.lua` and the journal texts of each language folder, the exporter writes them back (unchanged entries byte for byte; a changed or new arc, script or journal text in the canonical style), and a source file can now hold several tables (a language file of arcs has the journal texts and the lines). `python tools/archive/cli.py arcs [ID]` and `scripts [KEY]` list and show them. The round trip is an empty diff over all 1,128 intentions, the 4 arcs (13 steps, journal texts in two languages) and the 5 scripts (27 nodes, 22 replies).
- **Added: validator rules for the new structures** (`tools/archive/structures.py`, run by `check`; the game's own `badArc` and `badDialogue` stay): unreachable nodes and states, dangling transitions and replies, missing languages (journal texts, reply labels), events nobody speaks, a loop that never closes, unknown fields, and **replies that put words in the player's mouth** (a feeling, a trait, a decision or a promise: "I feel...", "I swear...", "Mi sento...", "Ho paura...") unless they are questions or `editable`. The same rule is in `NPCAlive:Check` (`badDialogue`), with the same list of phrases, and a test checks the two lists match.
- **Changed: the coverage report** says how many intentions are not archived (0) and counts the arcs, steps, scripts, nodes and replies with their problems; an error in them is a warning annotation in the CI job.
- **Tests:** `Tests/check_archive.py` has two new sections: "EQUIVALENCE" (runs the Lua of the four data files and the language files with lupa and compares what the game registers with what the archive holds: 202 rules, events, 4 arcs, 5 scripts, journal texts and the texts of the 202 lines in each language) and "ARCS AND DIALOGUE SCRIPTS" (import, indexes, every validator rule on a definition made wrong on purpose, an edited arc and script written in place, a new arc, a new script and new lines exported, the round trip and the canonical rendering over the written folders, the `check`, `arcs` and `scripts` commands). `Tests/TestNPCAlive.lua` has one new test for the rule on replies and the `pack` field. The tests of NPC Alive and Story Arcs pass unchanged.
- **Not done:** the arc definitions, scripts and journal texts are approved content of the folders (no draft or review state, not in the overlay): a new arc is written in the folders by hand and checked. Moving them to the overlay is part of stage 2 of ADR 0027. The list of phrases that detects replies putting words in the player's mouth catches the obvious cases only; the review catches the rest.

### R4: intensity personality, emotions and the tone of a return (issues #96, #97 and #98)

The character now has a personality made of **intensities that coexist** and a **mood** that events change and time heals, and the tone of a return follows how the last visit ended ([ADR 0031](docs/adr/0031-intensity-traits-emotional-state-and-the-tone-of-a-return.md); owner decisions D8 and D9 in #130). **With a neutral profile and a calm mood the narrator chooses exactly as before**: the seeded trace of 3,000 picks (`Tests/trace_picks.py`, with and without `--r1`) is byte-identical to `main`.

- **Added: ten personality axes from 0 to 100** (#96): `idealism` (cynical <-> idealist), `concreteness` (dreamer <-> pragmatic), `optimism` (pessimist <-> optimist), `altruism`, `stoicism`, `ambition`, `spirituality`, `patriotism`, `curiosity`, `vengefulness`, covering the user's twelve features; irony, inner voice and topics to avoid are unchanged. An unset axis is "unknown", never 0. The old choices (`temperament`, `morality`, `faith`, `motivation`) are no longer saved for the character but stay as tag vocabulary, **read from the axes** (`temperament:stoic` = stoicism ≥ 67...), so every existing content tag still applies; the interlocutor (S6c) keeps choosing them.
- **Added: graded affinity and threshold tags.** The soft factor `P` follows the intensity (×1.6 inside a band or past a threshold, ×0.6 at 20 points or more away, in between near the edge); new tags `stoicism>=60`, `req:stoicism>=60`, `not:optimism<=30`; conditions `traitMin` and `traitMax`. Hard exclusions (`req:`, `not:`, topics to avoid, inner voice off) stay rigid.
- **Added: archetypes as editable presets**, plus `patriot` and `dreamer`; editing a slider makes the profile "custom (from ...)". The personality window has a **slider** per trait (saved on release), the side of two-sided traits and an `x` to clear. `/au soul <axis> <0-100|low|mid|high|->`; the old words (`/au soul temperament stoic`) set the matching axes.
- **Changed: saved profiles migrate** (`personality.version` 1 -> 2): an archetype becomes its preset, custom choices become intensities that still satisfy them, the old choices are kept as identifiers in `legacy`; irony, curiosity, inner voice, topics and the Total RP 3 consent are kept. Total RP 3 and the game layers are converted the same way. Tested for every S5 archetype and every old value.
- **Added: the emotional state** (#97, `Systems/Emotion.lua`, `Data/Emotions.lua`): serene, happy, determined, curious, worried, tense, furious, melancholic, nostalgic, admiring, from 0 to 1, each fading with its own half-life (tense 3 minutes ... melancholic 2 hours), computed on demand with no timer. Appraisal rules in data for death, resurrection, low health, battle, victory (a stronger foe), level up, quests, a first visit, a return to a place of a bad memory, a long absence, landmarks, an inn, a long flight, dawn and dusk, prayer, a known friend or enemy, the weather. **The personality modulates them**: a stoic character rises more slowly, an optimist worries less, a vengeful one burns faster.
- **Added: `ctx.emotion`, conditions `emotion`, `emotionMin`, `emotionMax`, and the weight factor `E`** (`W = B×C×P×N×S×R×E`): a line of the dominant emotion (tag `emo:<emotion>`, or `temperament:cheerful`, `:melancholic`, `:fierce`, `:stoic`) weighs up to ×1.6, a line of a clashing one down to ×0.15; the dominant emotion also prefers its registers. Emotion and trait conditions do not raise the specificity tier.
- **Added: `/au emotion [on|off|reset]`**, an **Emotion** line in `/au debug` (state, dominant, last cause, what is saved) and the **Emotions** module in the settings. Off, the narrator behaves as before R4 and the saved mood is cleared; `Engine.R1_COMPAT` switches it off too.
- **Privacy:** only the **slow** emotions (determined, serene, nostalgic, melancholic) at 0.3 or more are saved, as `{ v, at = time() }` in `AzerothUnspokenCharacterDB.emotion`, and decayed at login by the time away. Never the cause, never text (ADR 0017).
- **Fixed: cheerful or ironic lines after a death** (#98). New validator rule `lightReturnAfterBadVisit`: a cheerful or ironic return line must declare `lastVisitBad = false`, and gallows humour about the bad visit must require an ironic character (`req:irony:high`). It found ten lines in the base, all fixed (among them the cheerful forest return of the issue). The guard does not make those lines heavier (`lastVisitBad = false` is not counted in `C`).
- **Added: content.** 35 IT/EN intentions in the new pack `base_emotions` (`Data/RegistryEmotions.lua`, `Emotions.lua` of each language folder), two variants each, for the most common events (zone, return, death, resurrection, battle, low health, victory, level up, inn, prayer, thoughts, rain), conditioned on an emotion or a strong trait; the feeling is implied, never named (1,128 base intentions, 1,135 phrases).
- **Changed: the archive** validates `emo:` tags and the emotion conditions at draft, knows the engine's list of emotions, and the new pack round-trips with an empty diff; `Tests/check_archive.py` covers drafting, exporting and re-importing a line with the new conditions and a threshold tag.
- **Measured.** Scenario M6 of A1 (`Tests/scenario_return.py`, 40 seeds: enter Elwynn, die, come back after 30 minutes; also checked by the suite on 10 seeds): a cheerful or ironic return line was spoken in 9 of 40 runs for a neutral character before R4 (19% of the weight of the eligible return lines) and 11 for the cheerful traveler (24%); now none (0%), and the ironic rogue keeps only the gallows humour written for it. M2 (`Tests/bench_m2.py`) against `main`: same theme 1.8% -> 1.4%, "says"/"murmurs" 8.1% -> 6.3%, combat 34.9% -> 34.8%; `PickEntry` mean 0.74 -> 0.64 ms, p95 1.0 -> 1.2 ms (same machine; noise of a few tenths).
- **Tests:** `Tests/TestEmotion.lua` (about 540 checks: the axes, threshold tags, graded affinity, the migration of every S5 archetype and old value, presets, decay, the personality's modulation, appraisal through the Director, conditions, factor E and registers, module off and `R1_COMPAT`, persistence and malformed data, the commands, the #98 rule, a simulated death with three profiles, the M6 scenario), `Tests/TestSoul.lua` updated to the intensity model, `Tests/scenario_return.py`, the M6 check in `Tests/run_tests.py`, the archive section.
- **Not verified in the real client**: how the mood feels in a real session (all half-lives, gains and thresholds are offline proposals; `/au debug` shows them), the sliders at different interface scales, the migration of a real saved profile. Steps R4.1-R4.6 of `docs/G1_checklist.md`. Not in this change: a Director rhythm that follows the mood, Total RP 3 traits straight to intensities (they still go through the old choices), the culture of origin (#124).

### R4b2: proximity and a list shared in the account (issues #113 and #114)

Second part of the Player relationships milestone ([ADR 0030](docs/adr/0030-proximity-session-proposal-and-account-shared-list.md); decisions D11 and D12 in #130; tracking issue #131). **Both options are off by default.** #111 and #112 (the GUID) wait for the in-game identity tests and are not part of this.

- **Added: recognising people nearby** (#113). With **Recognise nearby** on (`relations.proximity`, `/au relationships proximity on|off`), a **nameplate** or the **mouseover** can offer a player who is **already in the list** to the Narrative Director as `relation_player`, with the existing guard (at most once per person and session) and the Director's own budget and chance. With the Total RP 3 consent of S6c, a person who is not listed but has a TRP3 profile becomes a **session suggestion** in *People met*. It is for this session only: it **never creates a record** (not even with "Register by itself"), **writes nothing** (a sighting is not an encounter: no count, no fact, no `last`), keeps **nothing about strangers**, and **does not read a secret identity** (the unit is dropped before its name is asked for). Limits: 60 seconds between two proposals and 10 per session; a person already recognised costs none of the budget. With the option off the two client events are **not even registered** (new `EventBus:RemoveSource`).
- **Added: a list of people shared by the account's characters** (#114). With **Share with the account** on (`relations.sharePlayers`), the *choices* about people (axes, label, feelings, note, tags, traits, role) live in `AzerothUnspokenDB.sharedPlayers` and every character of the account uses them; the *observations* (`seen`) and the journal flags stay per character. Turning it on needs a **warning (privacy and role play) and a second step**; turning it off is one step and **deletes nothing**. Per character stays the default.
- **Added: how the two combine.** A character record with choices of its own wins **as a whole** (blocks are never mixed field by field); otherwise the shared one counts. Edits go to the block that counts. **Scope per person**: a button in the detail and `/au relationships scope <name> shared|character` move the choices to the account or give the character its own copy. Only user actions put people in the shared list.
- **Added: migration and the way back.** Turning it on moves nothing; `/au relationships share all` moves this character's choices into the shared list (where the account already has choices for a person, the character's own stay, nothing is overwritten) and can be repeated; `/au relationships share copy` copies the shared choices into this character, so turning the option off loses nothing for it. `/au relationships share [on|off]`, `reset shared` (clears the account's list, by name, with confirmation); *Remove person* with sharing on removes from both layers; `reset players` clears the character's records only.
- **Changed: the window** has two more options (**Recognise nearby**, **Share with the account**, with the warning on screen while the confirmation is open), a scope button in the detail of a player when sharing is on, and is 28 pixels taller for the third row of options (the detail of a player 64). `/au debug` shows both options and the proximity counters (proposed, secret).
- **Changed: where code reads a person.** `R:Get("player", key)` may return a **view** (`rec.view`) of the shared choices with this character's observations; the readers (`Resolve`, the window, the export, `Interlocutor`) go through it, `R:IsListed`, `R:ScopeOf` and `R:CharRecord` give the rest. `Config:Load` sets `NS.gdb`, the account-level table.
- **Tests:** `Tests/TestProximityShared.lua` (about 250 checks): off by default and not registered, registered and removed with the option, one recognition per person and session with the saved data byte-for-byte unchanged, mouseover, no record even with "Register by itself", secret identity (the name is not asked for; secret values raise nothing), the pause and the session budget, only players, the TRP3 consent and its limits, the user block never written (also with the shared list), shared list off by default, the warning and the two steps, writes to the shared record, a second character, precedence (as a whole, never mixed, scope in both directions, an empty copy), migration (`share all`, repeatable, nothing overwritten), the way back and off losing nothing, remove and reset, loaded data (cleaned, no observations, a newer version untouched), the window and the commands. The persistence section of `Tests/run_tests.py` saves and reloads the shared list, reads it from a second character and with the option off, and leaves a newer version intact. `Tests/check_user_block.py` knows the two new user actions.
- **Not verified in the real client** (section R4b2 of `docs/G1_checklist.md` and its English counterpart): whether `NAME_PLATE_UNIT_ADDED` and `UPDATE_MOUSEOVER_UNIT` arrive as in the dump, whether `UnitFullName` works on a nameplate unit and how identities behave in secret contexts, the feel of the 60-second pause and the 10-per-session budget, and how the taller window looks. Not in this part: the GUID (#111, #112) and suggestions of a change of feeling (D13).
### Fixes: spell names in Italian lines (#104) and a flaky test (#139)

- **Fixed: no English spell names inside Italian lines** (#104). The client is English, so `{spell}` gave English names ("lanci Fireball"). Rather than ship a translation table of official names that cannot be checked offline, the three Italian lines and the Italian frame that used `{spell}` now say "questo incantesimo" or leave the name out; the English text is unchanged. The validator no longer requires both languages to use `{spell}` together. A test keeps `{spell}` out of the base Italian text. `PACK_FORMAT.md` and the Languages wiki page explain that `{spell}` is the client's name.
- **Fixed: flaky `/au prof` privacy test** (#139). The "no 1234" check could match the digits inside a probe timing; numeric secrets now count only as whole numbers.

### R3a: selection quality, tiers, themes and quotas (issues #89, #90 and #91)

The narrator now varies **what it talks about**, not only the words: a place-specific line comes first where it exists, the same theme, image, voice or opening does not come back at once, "says" and "murmurs" stop framing a third of the emotes, and combat no longer fills the session ([ADR 0029](docs/adr/0029-specificity-tiers-themes-motifs-and-category-quotas.md)). This is the first change of the roadmap meant to make the selection **choose differently** from R1.

- **Added: specificity tiers and an explicit fallback chain** (#89). Every rule has a tier (0 generic, 1 situation or region, 2 zone, 3 subzone, 4 landmark), deduced from its conditions or written as `tier`. The pick keeps the most specific tier that still has three lines not used recently (with the tiers above), and widens one tier at a time as they are used: landmark -> subzone -> zone -> region, atmosphere or situation -> generic of the event. An event with no line can borrow a **related event** declared in data (`events = { rezother = { fallback = "heal" } }`; the base declares `rezother` -> `heal` and `threat` -> `battle`), at most three steps, then silence; the record says `via`. Validator: `badTier`, `badFallback` (unknown event or a cycle).
- **Added: themes, motifs and the thematic memory of the session** (#90). Closed vocabularies in the new `Data/Themes.lua` (pack `base_direction`): 21 themes and 66 motifs, extensible by a pack (`themes = {}`, `motifs = {}`, `RegisterTheme`, `RegisterMotif`); a rule writes `theme` and up to three `motifs`; the validator rejects unknown ones (`badTheme`, `badMotif`). The factor `N` now also weighs the theme and the motifs of the last six interventions, fading in 30 minutes, and the third line in a row in the same voice. A variant does not open with the same two words as the last eight interventions if another can. **This memory lives only in the session and is never saved** (ADR 0017).
- **Added: frames tied to register and theme.** A frame can declare `themes` (it tells only phrases of those themes, and is preferred for them) besides `styles`; a frame used in the last eight interventions, for any event, weighs less. `Data/Frames.lua` gains 20 frames for every event, each tied to a register or a theme (IT/EN, gender-aware); "says" and "murmurs" become a light fallback tied to the registers they suit.
- **Added: per-session category quotas and hunger** (#91), in data (`quotas = {}`, `hunger = {}` in a pack, `SetCategoryQuota`, `SetCategoryHunger`; validator `badQuota`, `badHunger`). Combat may take at most 40% of the last 10 interventions heard in 15 minutes (spellcraft 30%), explicit ones included; never less than two combat lines in a quiet window; death, resurrection and level up are never refused. The refusal reason is `quota:<category>` in `/au debug` and `/au prof`. Exploration (×2 after 10 minutes of silence) and reflection (×1.5 after 15) get **hunger**: a higher chance, and the first turn among candidates of the same priority.
- **Changed: all 891 archived intentions are labelled** with a theme (556 also with motifs), through the archive: the 828 that existed before R3 drafted by AI sessions from the English texts with the rules of CONTRIBUTING, reviewed on a sample; the 63 lines of the world (R3b, `base_world`) tagged by hand after merging it. The arcs and the ambient dialogues (code, not archived) are not labelled yet.
- **Changed: the archive** covers the new fields: columns `theme`, `motifs` (and the search index `intention_motif`) and `tier` in the schema, the overlay CSV, the importer, the exporter (canonical style: theme, motifs and tier on their own line after tags and depth), drafts, `search --theme` and `--motif`, and a check of the vocabularies. **The round trip of the folders is still an empty diff**, also through the canonical renderer.
- **Changed: the main register of a rule is read with `Engine.Tone(p)`**; the field `p.tone` is gone, and the deduced tier is computed when needed (`Engine.Tier(p)`) instead of stored: the rule table keeps its size now that it has a theme and motifs.
- **Changed: the selection equivalence test of R1** (`Tests/TestScale.lua`) now states what still holds (the index gives the same eligible rules as a scan, `Score` equals `Factors().W`) and what changes on purpose (the pick among them), and checks that the tiers only narrow the pool. `Engine.R1_COMPAT = true` turns off all of R3: with it `Tests/trace_picks.py --r1` printed the same 3,000 picks as R1, on the real database and on a synthetic archive.
- **Measured** with the new `Tests/bench_m2.py` (a scripted 3-hour session, two characters, three seeds, through the real Director; run by the suite, which checks the targets), R1 -> R3: same theme as the previous intervention 7.7% -> 1.8% (target < 15%); "says"/"murmurs" among the framed interventions 35.8% -> 8.1% (target < 10%); interventions inside a frame 34.5% -> 30.3%; a content word already in the four previous interventions 21.9% -> 19.4%; same voice three times in a row 14.7% -> 11.3%; combat share 62.7% -> 34.9%; zone lines in 3 hours 2.0 -> 3.8. `PickEntry` (`Tests/bench_scale.py`, lupa): 0.24 -> 0.37 ms on today's database, 1.40 -> 1.29 ms at 10,000 entries, 5.1 -> 4.7 ms (p95 17.9 -> 13.4 ms) at 50,000 entries in one language. Memory per entry is unchanged for content without theme and motifs and +14% (1,940 -> 2,220 bytes) when every entry has both.
- **Tests:** `Tests/TestSelection.lua` (about 100 checks: tier deduction and explicit tiers, the specific tier first and the generic fallback, the window of the whole pool, related events and cycles, the vocabularies and the validator, the labelled content, novelty of theme, motifs and voice and its decay, `Score` = `Factors` with the novelty, consecutive themes before and after, voice alternation, openings, frames by theme and the share of "says"/"murmurs", nothing saved, quotas, span, hunger and a simulated session), the M2 section of `Tests/run_tests.py`, the round trip with the new columns. Tests that measure the Director's pauses and budget run without quotas.
- **Not verified in the real client**: how often the narrator speaks with the quotas and hunger in a real session, and whether the new frames read well in chat. The constants (`TIER_MIN`, the novelty penalties, the quotas, the hunger) are tuned on the offline simulation; the counters of `/au prof` should tune them. Not in this part: the rule "at most one line in n names race, class or emotion", longer pauses after a strong intervention, soft tags for the other dimensions, labels for arcs and dialogues.

### R3b: world variables (issues #92, #93, #94, #95 and #121)

The narrator now notices **what the client tells it**: the weather, whether it is day, the subzone and the landmark, the quest log, reputation standings, rest in an inn and flights ([ADR 0028](docs/adr/0028-world-variables-weather-day-subzones-quests-reputation-rest-and-flight.md); tracking issue #131). **None of these APIs has been tried in the client yet** (`/au probe`, #82): every reading goes through Compat and means "I don't know" when it is missing, restricted or incoherent, and the narrator then behaves as before. No quest or chat text is read or saved; nothing new goes to public chat.

- **Added: weather** (#92). `ctx.weather` (`clear`, `rain`, `snow`, `storm`, `sand`, `fog`, or `unknown`) from `C_Weather.GetCurrentWeather`, read by the name of the `Enum.WeatherType` value; a type the enum does not have, or rain with intensity 0, is `unknown`, never `clear`. The condition `weather`. The event `weather_change` fires when the weather changed and stayed changed for 3 seconds, never for the first reading of the session or the one after a loading screen, never in combat. The validator warns when a text names the weather and its rule has no `weather` condition (events that describe the surroundings, rules not tied to a place).
- **Added: day and night** (#93). `ctx.isDay` from `C_DateAndTime.IsDayTime`; `ctx.time` is night when the client says night, and during the day dawn and dusk are the transition hours (calibrated by the last `DIEL_CYCLE_CHANGED` of the session; the fixed 5-8 and 18-21 until then). Without the client's answer the old fixed thresholds are the fallback, so every `time` condition keeps working. The condition `dayTime` (`true`/`false`); the events `dawn` and `dusk` on `DIEL_CYCLE_CHANGED` (a 60-second poll of the hour when the event does not exist).
- **Added: subzones and landmarks** (#94). `ZONE_CHANGED` and `ZONE_CHANGED_INDOORS` become the event `subzone_enter`, debounced (the subzone must stay for 2.5 seconds, the same one is silent for 10 minutes, not in combat or right after a loading screen) and **never loads a pack**. `Data/Landmarks.lua` (`NS:RegisterLandmarks`) names 16 places inside subzones (`id`, `zone`, `subzone`, `tags`, optional `mapID`, `x`, `y`, `radius` where the position is reliable), validated at load and by `/au validate`. Entering one fires `landmark` instead; the condition `landmark` (an id or a tag) and the placeholder `{landmark}`.
- **Added: quests and reputation** (#95). `ctx.quest` from `C_QuestLog` (ids and counts of numbers only, in memory, for the session) and `ctx.repStanding` / `ctx.repDirection` from `C_Reputation` (the standing, `hated` to `exalted`). Conditions `questActive` (true/false, an id or a list), `questReady`, `questJustCompleted`, `questAttemptsMin` and `repStanding`, `repDirection`. Events: `quest_progress` (an objective finished or a quest ready for turn-in; single kills are not events), `quest_complete` (priority 2; also without `C_QuestLog`) and `reputation_change` (priority 2; a standing changed, never points inside a standing). The existing `QUEST_STATE` event now carries the quest id instead of a second source for the same client events.
- **Added: inns and flights** (#121). `rest_enter` when resting starts and stays (not at login or after a loading screen). `journey` at the start of a flight (`PLAYER_CONTROL_LOST` and then `UnitOnTaxi` true, so a stun is not a flight) and at its arrival (at least 20 seconds); conditions `onFlight`, `journey` (`start`/`arrival`) and `journeyMin` (seconds).
- **Added: content.** 63 new IT/EN intentions in `base_world` (1,093 intentions in the base database, 1,100 phrases with the regional ones), at least two variants each, in `Data/RegistryWorld.lua` and `World.lua` of each language folder: rain, snow, storm, sand, fog and clearing; arriving in the rain, also on a first visit; dawn and dusk (and in a forest); a subzone (generic, in the dark, at night) and landmarks (inn, village, graveyard, camp, mine, abbey, a crossroads); a quest step, a quest ready, done, done after many attempts; each standing up and a fall; an inn and a city; the start of a flight, the arrival, a long journey. Italian lines avoid guessing gender wherever a `{g:...}` form is possible. No invented lore: moods, never facts about a place.
- **Changed: the Director.** The new events have a category (`exploration` or `life`), a default chance and cooldown, the module `world` (weather, dawn, dusk, subzone, landmark, journey) or `personal`, and are subject to the usual gate, pacing and budget. `/au debug` has a **World** line.
- **Changed: `ctx.time`.** `ctx.time` now follows the client when it answers (see above); `Tests/MockWoWAPI.lua` derives day from the hour (5-21) unless a test sets `P.isDay`.
- **Tests:** `Tests/TestWorld.lua` (about 660 checks: the weather by enum names, unreadable, secret, missing and error cases; the fallback and the calibrated time; each event, its debounce, combat, loading screens and login; a stun is not a flight; quests, attempts and ids only; reputation; landmarks by name and by distance; the validator; the Director's category, priority, module, silence and budget), a check in `Tests/TestPacks.lua` that none of these events loads a pack with the packs installed as in the client, and a new section of `Tests/check_archive.py` (the world rules and conditions are archived as data, a draft written through the archive with the new conditions exports, and the folders still round-trip with an empty diff).
- **Not verified in the real client** (section R3b of `docs/G1_checklist.md` and its English counterpart): the values of `Enum.WeatherType` and `C_Weather.GetCurrentWeather`, when `DIEL_CYCLE_CHANGED` fires and how the hours of dawn and dusk compare with the game, the payloads of `QUEST_ACCEPTED`, `QUEST_TURNED_IN` and `QUEST_LOG_UPDATE`, `C_QuestLog` objectives, `FactionData.reaction`, `UnitOnTaxi` and the order of `PLAYER_CONTROL_LOST` and `PLAYER_CONTROL_GAINED` in a flight, `ZONE_CHANGED` at borders, the subzone names of `Data/Landmarks.lua` and `C_Map.GetPlayerMapPosition`. The thresholds (3 seconds for the weather, 2.5 for a subzone, 10 minutes of silence for the same subzone, 20 seconds for a flight, two hours of dawn and dusk) are hypotheses to tune in game.
### R4b: player relationships, first part (issues #106, #107, #108, #109 and #110)

The character remembers the other players the user puts in the list, and keeps **what the user chose** apart from **what the addon observed** ([ADR 0026](docs/adr/0026-player-records-user-choices-apart-from-observations.md); decisions D11-D14 in #130). No player is added without a user action, no chat, whisper or emote text is stored, nothing goes over the network.

- **Added: user choices apart from observations** (#107). A player record is now `{ source, noted, user, seen }`: `user` holds what the user chose (axes edited by hand, label, feeling, note, tags, traits, role), `seen` what the addon observed (`first`, `last`, `count`, encounters by kind, a ring of facts, a reserved `guid`). **The software never writes `user`**: only the user-action functions do (the setters behind `Edit`, `AddPlayer`, `Interlocutor:SetTrait`), proved by a behaviour test over every automatic path and by a source check (`Tests/check_user_block.py`). NPC records stay flat.
- **Changed: `relationships.version` 1 → 2.** `R.MigrateV1` moves the flat player fields into the two blocks when the data loads (nothing lost, nothing invented, idempotent); data from a newer version stays read-only and untouched. A saved version 1 file is migrated in `Tests/run_tests.py` like the earlier schema migrations.
- **Added: two sections and two actions in the window.** The detail of a player shows **What you chose** and **What the addon observed**, with **Forget observations** (empties `seen`, keeps the person and every choice) and **Remove person** (deletes the record), each with a confirmation. The window is taller for players.
- **Added: encounters by type and a visible count** (#108). For a player **already in the list**, `last`, `count` and the tally by kind are updated for a group join, a trade, a duel request, a group invite, an emote aimed at the character, a private reply (the recipient's name only) and the target; a fight in a group is a shared experience (`group_combat`: it updates `last` and the tally, not `count`). The same kind with the same person within 10 minutes is one encounter. A ring of the last 5 facts keeps kind, map id, zone and time, never text. Duels, invites, emotes and targets of people who are not in the list create nothing, not even a suggestion; a person the user adds from a suggestion starts with the encounter that proposed them. New **Encounters** column (sortable) in the relationships window and **Encounters: N (group 3, trade 1...)** in the export.
- **Added: feelings in words and the `ally` label** (#109). Up to two feelings per person (`trust`, `liking`, `wariness`, `fear`, `resentment`, `gratitude`), chosen by the user: tag `rel.feeling:<id>` (a set trait, with `rel.req:` and `rel.not:`), condition `feeling`, a preset of axes the user can ask for (**Typical axes**, `/au relationships feeling <name> <feeling> preset`; it only raises an axis where it is weaker) and the commands `feeling` and `forget`. The label **`ally`** (IT *alleato/alleata*) is manual only: the addon never derives it, so no existing relation changes label. A `warm` line is dropped for a person with wariness, fear or resentment (the #105 rule extended to the user's words), and `relation_player` joins the events whose warm lines must exclude the negative relations (validator).
- **Added: `relation_player` event, a known player recognised** (#106). A Director candidate with the "memory" priority and a guard (`isKnown` and `relationKind = player`), offered **once per person and session** when a listed player joins the group, duels, invites or emotes at the character, and, only if the user turns on the new option **Recognise on target** (`relations.recognizeTarget`, off by default), when they are the target. The Director keeps its budget, moment and chance: silence is a valid outcome and the meeting is recorded either way. The roster is read once, a second after the last `GROUP_ROSTER_UPDATE`. The line goes to the private narrator: no new road to public chat.
- **Added: relationship conditions from the observations** (#110). `relDaysSince` (a number, or `{ min, max }` with the upper end excluded), `relMetHere` and `relShared` (`group`, `trade`, `duel`, `invite`, `emote`, `whisper`, `target`, `group_combat`), validated, read from `seen` and from the state before the first meeting of the session (so "nine days since we last met" does not become 0 the moment the person is recognised). False without a previous meeting.
- **Added: content.** 21 new IT/EN phrases in `base_relations` (1,030 phrases in the base database): a recognition line for each of the six feelings (a short, a literary and an elevated variant each), for ally, friend, rival, enemy, wary, feared and a generic known player, examples of every new condition (a long absence, some weeks, the same day, meeting in the same place, a fight or a duel shared) and a greeting and a farewell for allies. The Italian lines avoid forms that guess the other person's gender.
- **Changed: where code reads a player record.** The repository's own readers (`Resolve`, `Interlocutor`, the window, the export, the tests) use `R.UserOf(rec)` and `R.SeenOf(rec)`, which return the right table for both players and NPCs. A tool that read `players[key].trust` or `.note` directly must read `players[key].user.axes.trust` and `.user.note`.
- **Tests:** `Tests/TestPlayers.lua` (about 570 checks: the record shape, the v1 → v2 migration and its cleaning, the software never writing `user` with a negative control, the window sections and the two actions, every kind of encounter, the 10-minute gap, only listed players, the ring of facts with no text, shared fights, the column and the export, feelings and the `ally` label, presets, warm lines and negative feelings, the validator rules, `relation_player` once per session through the Director with silence, no road to public chat, the three conditions, and the three second-encounter scenarios for trust, wariness and resentment, in both languages), `Tests/check_user_block.py`, the persistence section of `Tests/run_tests.py`, and the existing relationship tests adapted to the two blocks. `Tests/check_versi.py` no longer depends on which text a set yields first (it failed one run in a few).
- **Not verified in the real client** (section R4b of `docs/G1_checklist.md` and its English counterpart): the roster scan after `GROUP_ROSTER_UPDATE`, `UnitFullName` on party and raid members, emotes with a recipient, `C_Map.GetBestMapForUnit` at the moment of an encounter, and how the taller window fits. The thresholds (10 minutes between encounters of one kind, 5 facts, one candidate per session) are hypotheses to tune in game. Not in this part: in-game identity tests (#111), the GUID (#112), proximity (#113) and the shared list (#114).
### R2: authoring archive and coverage reports (issues #87 and #88)

**Content can now be written, reviewed, searched and measured outside the game** ([ADR 0027](docs/adr/0027-sqlite-authoring-archive-and-exporter.md)). The game is unchanged: it still reads the pack folders, and the pack format and the addon files do not change.

- **Added: the authoring archive** (#87), `tools/archive/`, Python standard library only (`sqlite3`). A generated SQLite database (`build/authoring.sqlite`, not committed) holds intentions (rule, events, conditions, voice, registers, depth, tags, weight, cooldown, region, review state, attribution), their variants per language, packs, authors, reviews and a changelog. The unit counted is the **intention**, with the variants per language alongside (D2).
- **Added: importer and exporter.** The importer reads the base and regional pack folders as data (a reader of Lua table literals; no Lua is run) and keeps the layout of every file; the exporter writes the folders from the **approved** intentions. Unchanged entries come back byte for byte, edited ones are rendered again in the canonical style, new ones are appended to the file of their pack and language. **The export of the imported folders is identical to every file of the repository** (a test of the required job `Tests`).
- **Added: the overlay `authoring/*.csv`** (authors, intentions, variants, reviews, changelog): the committed text for everything that is not approved yet, one row per intention and per variant, sorted, so a PR diff reads line by line. Approved content stays in the pack folders, which remain the source of truth until the owner decides the next stage (ADR 0026); `export` moves approved content from the overlay into the folders.
- **Added: review flow and commands** (no GUI), `python tools/archive/cli.py`: `drafts` (JSON Lines written by AI sessions), `list`, `search` (by event, tag, region, voice, register, text, pack, state, language), `show`, `stats`, `submit`, `reject`, `approve`, `retire`, `restore`, `export`, `check`, `report`, `build`. `draft -> review -> approved -> retired` (D6); only `approved` is exported; approval needs a text in every language of the pack and refuses invented lore in a narrator line without an attribution (D7).
- **Added: coverage and gap reports** (#88). `report` prints intentions and texts per region, voice, depth, register and pack; the event x context cells (the index groups of ADR 0024) with fewer than *k* eligible intentions or texts; intentions missing a language; and the cheap part of M1 and M2 (best pool of texts per event against the repetition window of 100, concentration of the first words). Thresholds are in `tools/archive/thresholds.json`.
- **Added: workflow `Content coverage`** (`.github/workflows/content-report.yml`): on every change to the content or the archive tools it prints the report to the job summary, raises a warning annotation per breached threshold and keeps the Markdown and JSON as an artifact. **It reports, it never blocks** (not a required check).
- **Changed: docs.** ADR 0027, `docs/ARCHITECTURE.md` (the folders hold the approved content; the archive), `CONTRIBUTING.md` ("Writing content through the archive"), `PACK_FORMAT.md` (nothing changes for external packs; what keeps a file readable by the archive), the roadmap.
- **Tests:** `Tests/check_archive.py`, run by `Tests/run_tests.py`: the round trip (empty diff), the canonical rendering reading back as the same data, the reader of Lua literals, the whole review flow on a temporary copy (refused drafts, approval rules, only approved exported, a retired line leaving every language, appended entries valid Lua 5.1, rebuild to the same states, an edited line rendered where it was, search), the overlay, the report and its thresholds; `Tests/check_rules.py` checks the new workflow.
- **Measured** (today's database, `tools/archive/cli.py report`): 828 archived intentions, 1,785 texts per language, 241 event x context cells, 29 of them under 10 intentions or 20 texts per language (the poorest, `buff`, `jest`, `rezother`, `threat`, `toast`, have 6 intentions), no intention without a text in a language of its pack, 23 of 26 events with a best pool of texts under 100. On a synthetic overlay of 20,000 approved intentions: `export` about 3 s, import of the folders about 11 s, report about 1 s.
- **Known limits:** 202 intentions (`base_arcs` 33, `base_dialogues` 169) compute their rules in code and are not archived; `attribution` is kept only in the archive (the pack format has no such field yet); "eligible" counts only the first index group of each rule, an upper bound; the repetition numbers are proxies, not the seeded M2 run; a new pack folder is still created by hand once.

### R1: language packs and regional packs (issues #85 and #101)

**One download, several folders, fully automatic** (decision D4 in #130, [ADR 0025](docs/adr/0025-language-and-regional-packs-loaded-on-demand.md)). Only the language chosen by the user is loaded, and the lines of a continent only while the character is there. The user never chooses a folder.

- **Added: language packs** (#85). The phrase texts of the base packs move from `AzerothUnspoken/Data/enUS/` and `Data/itIT/` to the LoadOnDemand folders **`AzerothUnspoken_enUS`** and **`AzerothUnspoken_itIT`** (`## X-AzerothUnspoken-Language`), unchanged except for their first line (`local NS = AzerothUnspoken`). The base addon keeps the engine, every rule, frames, vocabulary and the interface strings of both languages. At login the new module `Core/Packs.lua` loads **only the folder of the chosen language** with `C_AddOns.LoadAddOn` through Compat; the other language is never loaded.
- **Added: missing or broken language folder.** If the folder is missing, disabled or refused by the client (`MISSING`, `DISABLED`, `CORRUPT`, `INTERFACE_VERSION`..., `NO_API`, `ERROR`), the addon prints the folder and the reason once, keeps it in `/au debug`, and uses the English lines instead; with no language folder at all the narrator stays silent and the rest works. Never a Lua error.
- **Changed: changing language.** The interface switches at once; the lines follow at the next reload. The settings, `/au language` and the wizard explain it, and offer **Reload now** (a dialog through Compat, and a button in the settings panel while it is pending). Nothing reloads without a click. Until then the lines stay in the previous language (`NS:TextLang()`), so the narrator never goes silent because of a change.
- **Added: regional packs** (#101). A region is a continent (`kalimdor`, `eastern`): a LoadOnDemand folder of rules (`AzerothUnspoken_Kalimdor`, `AzerothUnspoken_EasternKingdoms`, `## X-AzerothUnspoken-Region`) and one of texts per language (`AzerothUnspoken_Kalimdor_enUS`...). Their files register builders (`AzerothUnspoken:RegisterRegionalPack`, `RegisterRegionalTexts`). When the character enters a continent, outside combat, the base addon loads its folders (rules, and texts of the phrase language) and runs the builders; when it leaves, `Engine:DropPack` removes those rules, texts, frames and vocabulary from the engine's tables so they can be garbage-collected (WoW cannot unload an addon: the folder stays loaded and the builders run again on the way back, with no new `LoadAddOn`). An unknown place keeps what is built; a missing regional folder degrades to the base content.
- **Changed: first regional split.** The 17 exploration lines bound to a named zone move, with the same ids and texts, to `kalimdor_exploration` (11: Ashenvale, Feralas, Durotar, the Barrens, Teldrassil, Mulgore, Silithus, Felwood, Moonglade, Darkshore) and `eastern_exploration` (6: the Hinterlands, Duskwood, Elwynn Forest, Tirisfal Glades, Stranglethorn Vale, Dun Morogh). Generic content stays in the base and language folders. 1,009 intentions in all, as before.
- **Added: nothing loads in combat.** The language step and every region change wait for `PLAYER_REGEN_ENABLED`.
- **Added: external packs can declare a language or a region** in their `.toc` (`## X-AzerothUnspoken-Language: enUS`, `## X-AzerothUnspoken-Region: kalimdor`, with `## LoadOnDemand: 1`): `Packs:Discover` finds them through `C_AddOns.GetNumAddOns`, `GetAddOnInfo` and `GetAddOnMetadata` (through Compat; the built-in folders are known even without them). See `AzerothUnspoken/PACK_FORMAT.md`.
- **Changed: `/au packs`** also lists the folders loaded on demand, each with its state (loaded, not needed now, not installed, could not be loaded and why), the language of the lines, the region and the counters (loads, builds, drops, waits for combat).
- **Changed: `/au prof`** adds the memory of the loaded folders to the memory of the addon.
- **Changed: `/au validate`** checks only the languages whose texts are in memory (the tests load and check both).
- **Changed: anti-repetition memory at login.** An id that is not registered yet may belong to a region not built yet: its uses decay as usual and its last use is kept at most 30 days (`Engine.DORMANT_LAST_MAX`). No schema change.
- **Changed: tools.** `tools/install_addon.py` installs every `AzerothUnspoken*` folder; the docs rule of the PRs covers every `AzerothUnspoken_*` folder; the folders are the source of truth (no build step), and the SQLite exporter (#87) will write them.
- **Tests:** `Tests/TestPacks.lua` (only the chosen language in memory, the region built at login, regional content appearing and disappearing with the zone and leaving no rule in the index, nothing loaded in combat, the reload offered and never automatic, a missing folder, a disabled, corrupt or raising load, no `LoadAddOn`, a missing regional folder, `DropPack`, an external regional pack), a start from a saved Italian installation in `run_tests.py`, the mock `C_AddOns` and `INSTALL_PACKS`, and `Tests/bench_packs.py`. The selection equivalence test of #137 (`TestScale.lua`) passes with every folder loaded.
- **Measured offline** (lupa, one PC):

  | | Lua memory |
  |---|---|
  | today's database, both languages (before) | 4.33 MB |
  | today's database, chosen language only | 3.91 MB (base without texts: 3.49 MB) |
  | +50,000 synthetic entries, both languages | 94.1 MB |
  | +50,000 synthetic entries, chosen language only | 75.6 MB |

  Regions (`Tests/bench_packs.py`, English, two variants per rule): with 8 regions of 5,000 rules, one region built costs 8.0 MB; after visiting all 8, dropping the regions left costs 26.2 MB over login against 64.3 MB keeping them all (a dropped region keeps about a third of its size: the code and strings of its builders); a region change builds in about 0.2 s. With 2 regions of 20,000 rules: 32.6 MB per region, 42.6 MB after both, about 0.9 s per change. Hence the granularity: the continent, whose change always passes a loading screen.
- **Not verified in the client:** `C_AddOns.LoadAddOn`, `IsAddOnLoaded`, `GetAddOnMetadata`, the reload dialog and the change of continent. Steps R1.1 to R1.7 of `docs/G1_checklist.md` (English: `docs/G1_checklist.en.md`).

### R1: scale foundations, index, compact format and bounded memory (issues #83, #84 and #86)

The engine is prepared for an archive of tens of thousands of entries (decision D1 in #130) **without changing what the player sees**: the same seeded sequence of 3,000 picks gives the same phrases, variants and texts before and after the change (`Tests/trace_picks.py`). [ADR 0024](docs/adr/0024-selection-index-compact-registry-and-bounded-memory.md).

- **Added: selection index by event and place** (#83). Every rule is registered in the generic group of its event and form or, when its conditions ask for a zone, subzone, map, class, race, zone mood, creature type or time of day, in the group of each value (`Engine.index`, `Engine.INDEX_DIMENSIONS`). `PickEntry` reads only the generic group and the groups the context opens (`Engine:Candidates`), merged in registration order. Rules with `chance`, `func` or a condition registered by a pack stay generic, so the random numbers drawn are the same; a pack that turns a condition of the engine into a computed one rebuilds the index. The index does not depend on the language, ready for language and regional packs (#85, #101).
- **Changed: compact in-memory format** (#84). `RegisterPack` no longer keeps the pack's source tables (`registry`, `texts`, `phrases`, `frames`, `vocab`); variants are plain strings unless they need more (an empty text, a depth of their own, a text added by another pack); rules share their lists of events, registers, tags and depths. Code that reads texts uses `Engine.VariantText`, `VariantOk`, `VariantDepth`, `VariantPack` or `VariantView`. The pack format and `RegisterPack` do not change; the example pack and the verses pack load as before.
- **Changed: faster weights, same results.** A candidate's weight is computed without a table of factors (bit for bit the same as `Engine.Factors().W`), `NS.Lower` remembers its results for the compared strings (bounded, never a secret value), and the weight hooks skip a tag scope a rule does not use (`Traits.Scopes`).
- **Changed: bounded anti-repetition memory, schema 7** (#86). `cdb.memory.last` is kept only for entries with a `cooldown`, while it runs; `uses` keeps at most 512 entries (the least used go first); `variant` only for phrases still in `uses`. Migration 7 trims the saved memory and the login cleanup drops the last use of entries without a cooldown; running cooldowns survive, no text is stored. A phrase not used for several logins may now repeat its last variant.
- **Changed: data files** `Data/*/Context.lua`, `Dialogues.lua`, `Arcs.lua` and `Soul.lua` pass their pack id to `NS:AddTexts`, so their texts are attributed to their own pack. No text or rule changes.
- **Measured offline** (`Tests/bench_scale.py`, lupa on one PC, synthetic archive of clones of the real rules with unique texts, 60% of the clones bound to one zone, two languages):

  | Entries | Pick, mean (p95) | Lua memory | Per entry | Load of the archive |
  |---|---|---|---|---|
  | 1,012 (today) | 0.61 ms (1.0) → 0.23 ms (0.33) | 6.5 MB → 4.2 MB | | addon 0.20 s → 0.17 s |
  | +10,000 | 5.9 ms (22) → 0.91 ms (1.9) | 53 MB → 22 MB | 4.9 KB → 1.9 KB | 0.55 s → 0.74 s |
  | +50,000 | 23 ms (59) → 4.1 ms (14) | 239 MB → 95 MB | 4.9 KB → 1.9 KB | 3.0 s → 3.8 s |

  With one language (the projection of #85) 50,000 entries take 76 MB. The R1 targets (pick under 5 ms, memory under 40 MB at 50,000 entries) are met for the mean pick time only; they stay hypotheses until the in-game budget is decided (D3) with `/au prof`.
- **Tests:** `Tests/TestScale.lua` (equivalence of the indexed selection with a scan of every rule, same order and same random draws, on the current database and on a synthetic archive, for every event, form, language and eight contexts; `Score` equal to `Factors().W`; index keys; format; bounded memory after 3,000 distinct entries; cooldowns; no text saved; migration from schema 6). `run_tests.py` runs a reduced projection of 2,000 entries and checks the memory per entry; the full sizes run on demand with `Tests/bench_scale.py`. Tests that read variants use the accessors; the schema checks expect 7.
- **Docs:** `docs/ARCHITECTURE.md` (index, format, memory, scale limits), ADR 0024 and the ADR index, ADR 0006 (schema 7), ROADMAP. The wiki does not change: nothing visible to the player changes.
- **Not verified in the client:** time and memory in the real client (`/au prof`); the targets of D3.

### Greetings and actions match the relationship (issue #105)

- **Fixed: a warm greeting could be picked for an enemy.** Measured offline: with the relationship set to *enemy* the explicit greeting could say "the fire is warmer with old friends around it" (`greet.03`), and `rel.greet.player` applied to every known player. The generic warm lines of greetings and farewells (`greet.03`, `greet.08`, `greet.orc.02`, `greet.human.01`, `bye.07`, `bye.tauren.01`, `bye.nelf.01`, `bye.dwarf.01`, `rel.greet.player`, `rel.bye.player`) and the warm reactions to an invitation or an emote now exclude **enemy, disliked, wary and feared** with `not = { relation = ... }`, in the data and not in the engine. Those people still get their own lines (`rel.greet.enemy`, `rel.greet.wary`, `rel.greet.feared`, `rel.bye.hostile`...).
- **Changed: duel lines depend on the relationship.** `ctx.act.duel` (banter) is now for strangers, acquaintances and the indifferent; new lines for a friend, a respected rival, an enemy or disliked person, and a wary or feared one (4 phrases, English and Italian). The inner duel line "with no grudge behind it" no longer comes out for hostile people or rivals.
- **Added: validator rule `warmWithoutRelation`.** A line tagged `warm` (and not `ironic`) in `greet`, `farewell` or `other_action` must exclude the negative relationships; the report names each offending line. New engine helper `Engine.ExcludesNegativeRelation`. Documented in the pack guide.
- **Tests**: second encounter with an enemy, a wary, a disliked and a feared player never gets a warm line (greeting and farewell, by eligibility and by repeated picks), a trusted friend still does; the duel by relationship; the rule catches planted bad lines and accepts the good forms; shipped data passes. Phrase counts updated (+4).
- **Docs**: wiki page Relationships, pack guide.

### Literary forms prototype: verses pack and editorial rules (step L0, issues #115 and #116)

- **Added: the verses pack `AzerothUnspoken_Versi`** (pack id `versi`), a separate addon with `## Dependencies: AzerothUnspoken` and no engine change. 15 original pieces, each re-created in English and Italian with its own metre: 4 inscriptions and solemn formulas (first visit to a ruin or a sacred place), 3 verses remembered on return (`memory_return`, each with its memory condition), 2 inn rhymes in the innkeeper's voice (ambient dialogue nodes `sit` and `news`, and meeting an innkeeper), 2 road songs on `travel` (one only for the Hearthstone) with a short form for the natural depth, 2 sayings for an encounter with someone known (trust, wariness), 1 hymn on `pray` and 1 lament after a lost boss fight.
- **Private only (decision D16 in #130):** every piece is spoken by the `inner` or `npc` voice, so it reaches the private narrator and never becomes a chat proposal. Every invented song, legend or inscription says who carries it (D7); no race or faction condition (D17); no prophecy (D18).
- **Rare (D15):** never in combat, a cooldown of three to seven days per piece, specific conditions instead of weight. Tags `lore`, `genre_*`, `origin_*`, and `topic:death` / `topic:religion` on the lament, the "where you fell" verse and the hymn.
- **Added: manual event `lore_test`.** `/au event lore_test` shows one piece at random, with no condition and no cooldown, through twins with their own ids (`versi.test.*`), so trying a piece does not spend the real one. The event has chance 0: nothing fires it automatically.
- **Form for now:** one line per text, verses separated by " / ", at most 231 bytes (limit 255). Real line breaks are #117; the in-game A/B judgement decides it.
- **Added: editorial rules for literary forms in `CONTRIBUTING.md`** (#116): classic era only, attribution of invented lore, no invented names or languages, prophecies last, culture chosen and never deduced, private voices only, frequency, tags, originality with a list of warning phrases, metre (English and Italian traditional metres), re-creation instead of translation, no placeholders, the one-line form; a review checklist, a new quality rule 10 and a checkbox in the PR template.
- **Changed: `tools/install_addon.py` also installs `AzerothUnspoken_Versi`**, so the owner can try it in game; for players the pack stays optional (do not copy the folder, or `/au pack versi off`). The docs rule (`tools/check_pr_docs.py`) and `Tests/check_api.py` cover the new folder.
- **Tests:** `Tests/check_versi.py`, run by `run_tests.py`, loads the pack as an external addon and checks the .toc, zero validator errors and warnings, 12-16 pieces with their twins, private voices, `combat = false`, cooldowns, tags, both languages, 255 bytes, one line, no placeholders, no warning phrase, the mix of #115, `/au event lore_test` 150 times in the confirm mode with public chat on (always shown, no proposal, nothing sent, in English and Italian), and the right candidates for a ruin, a sacred place, a prayer and a Hearthstone, with the cooldown.
- **Docs:** wiki pages Literary Forms (new), Phrase Packs (enabling the verses pack), Installation and Updating, Commands, sidebar; `README.md`, `README.it.md`, `docs/README.md`, `docs/ARCHITECTURE.md`; steps 104-108 in `docs/G1_checklist.md`.
- **Not verified in the client:** how the pieces read in the narrator, the timing of the real events, and the innkeeper nodes (G3).

### R0: measure in the client, `/au prof` and `/au probe` (issues #81 and #82)

Tools for the owner to run in the real client, so that the decisions D3 (memory and time budget), D5 and D14 are taken on real data (tracking issue #131). **Nothing in it has run in the real client yet**: the numbers and the API states in the tests are those of the simulated client.

- **Added: `/au prof`** (`Core/Profiler.lua`): timings of `Engine:PickEntry` and `NS:BuildContext` with `debugprofilestop` (p50, p95, max and mean over the last 512 calls of each), the memory of the addon (`UpdateAddOnMemoryUsage` and `GetAddOnMemoryUsage`, through Compat; a sample 10 s after login and one per report, so the memory after login and after one hour can be compared), and the **Director counters of the whole session**: candidates, spoken, silent, each silence reason (`chance`, `paused`, `module:*`, `cooldown:*`, `budget:*`, `no_phrase`, `outranked`...), per event, per category and per hour of the session, with the interventions per hour. The Director log still keeps only the last 12 entries; the counters are separate. `/au prof reset` starts again; `/au prof copy` shows the same text in the export box, ready for Ctrl+C. The report is plain English text, with no colour codes and no names.
- **Added: `/au probe`** (`Core/Probe.lua`): checks through Compat `C_Weather.GetCurrentWeather` and `Enum.WeatherType`, `C_DateAndTime.IsDayTime`, `C_AddOns.LoadAddOn` (with whether you are in combat), `UnitPosition` (also in instances), the area POIs of the map, `C_QuestLog`, `C_Reputation`, `UnitReaction` (is it an index 1-8?), `UnitOnTaxi`, `IsResting`, `C_Secrets` and the restriction states, plus the profiling functions, and prints `AVAILABLE`, `MISSING` or `RESTRICTED` with a sample value. The first run listens for 14 events for the session (`WEATHER_CHANGED`, `DIEL_CYCLE_CHANGED`, `PLAYER_UPDATE_RESTING`, the three `ZONE_CHANGED*`, `MAP_EXPLORATION_UPDATED`, `AREA_POIS_UPDATED`, `QUEST_LOG_UPDATE`, `QUEST_ACCEPTED`, `QUEST_TURNED_IN`, `UPDATE_FACTION`, `FACTION_STANDING_CHANGED`, `TAXIMAP_OPENED`) and reports whether each fired, how many times, its payload and what the API said at that moment (for example the weather type each time). `/au probe reset`, `stop` and `copy`. `PlaySoundFile` is not probed: audio was dropped (decision D10).
- **Privacy:** both reports show only numbers, flags and fixed identifiers. Text returned by the client (names, quest titles, chat) appears only as its length; coordinates, GUIDs and the name of the character never appear. Counters keep no text and are bounded (a key beyond 64 distinct ones, or with unexpected characters, is counted as `other`). Nothing is saved between sessions. `/au debug` shows one summary line (**Profile**).
- **Tests**: `Tests/TestProfile.lua` (format of both reports, percentiles from a fake clock, counters beyond the 12-entry log, per hour, bounded keys, reset, copy box, every API of the list probed, events counted with payload and samples, `UnitPosition` in an instance, missing, failing and secret APIs, an unknown event, and that no name, title or coordinate of the mock ever reaches a report). The mock gains the probed APIs. `Tests/check_api.py` now also checks the event names listed in `EVENT_PROBES` against the API dump; every probed name is in the dump (no new exception).
- **In-game checklist**: new section **R0** in `docs/G1_checklist.md` (Italian; steps R0.1 to R0.13: login, memory, loading time with and without the addon, a capital, the open world, an instance, rain or snow, dusk, quests and reputation, inn and flight, combat, after one hour, and how to send the results in an issue with the Bug report form) and its English counterpart `docs/G1_checklist.en.md`.
- **Docs**: wiki pages Commands (new commands), Troubleshooting (slow or heavy addon) and Reporting Bugs and Feedback (new section "Helping with tests"), Privacy and Data; `README.md` and `README.it.md` command tables; `docs/ARCHITECTURE.md` (the two new modules); ROADMAP (row R0).

### English first: default language and English command names (Step 0, issue #132)

- **Changed: the addon starts in English.** A new install (no saved variables) has `locale = "en"`, for both the interface and the lines. The wizard still opens with the language choice, now listing **English** first and **Italiano** second. Saved settings are never touched: a user who already has `locale = "it"` keeps Italian (test for every schema).
- **Changed: command names and arguments are always English, in every interface language.** `/au journal`, `/au relationships`, `/au talk`, `/au stories`, `/au soul`, `/au who`, `/au place`, `/au wizard`, `/au mode`, `/au channel party`, `/au depth natural|literary|elevated`... The interface language translates the descriptions and the messages, never the words you type. In the Italian interface `/au help` still lists the English commands, with Italian descriptions; usage and error messages show the English command.
- **Removed: all the Italian command and argument aliases** (`diario`, `relazioni`, `prova`, `gruppo`, `naturale`, `intensita`, `valida`...), and the English synonyms that were not short forms (`chat`, `relations`, `npc`, `welcome`, `diary`, `say`, `send`...). The remaining extra spellings are the short forms `/au lang` and `/au rel` and the channel names `s`, `e`, `p`, `g`, `i`. The localized names of trait values and archetypes are no longer accepted as arguments, only the English identifiers (`stoic`, `rogue`, `death`...).
- **Added: "did you mean" hint.** An unknown word, in particular an old Italian one, answers with the closest English command, for example "unknown command 'diario'. Did you mean /au journal?". Anything else points to `/au help`.
- **Changed: one command table** (`Commands.list` in `UI/Commands.lua`) instead of the `if cmd == ... or cmd == ...` chains; subcommand words are registered in the new `Core/Keywords.lua`. `/au help` is generated from the table (new interface keys `help_*`, `cmd_unknown*`; the old multi-line `help` key is gone).
- **Changed: English is the base locale and Italian the translation.** `NS:Lang()` and `NS:L()` fall back to English, no longer to Italian; `en` is always first in `NS.languageOrder`. Interface texts that quoted Italian command names now show the English ones.
- **Tests**: a table test fails if any command or argument keyword is not English (ASCII, and none of the old Italian words) or if two commands collide; tests for the default language, the kept Italian choice, the fallback, the help in both languages and the hint; all existing tests moved to the English command names (the per-file harness sets `it` where a test checks Italian texts).
- **Docs**: wiki pages Commands (rewritten), Languages, Settings, First-Run Wizard, FAQ, Troubleshooting and every page that shows a command; `README.md`, `README.it.md` (the English commands described in Italian), the pack guide, `docs/G1_checklist.md`, the architecture and the new [ADR 0023](docs/adr/0023-english-first-addon-and-english-command-names.md).

### Automatic rules: CI, docs check and wiki sync (task R1)

- **Workflow `CI`** (`.github/workflows/ci.yml`, job `Tests`): on every pull request and every push to `main`, Ubuntu with Python and `lupa`, the whole offline suite. The public API dump is shallow-cloned into the runner only (never committed) and passed with `AU_API_JSON`; `AU_REQUIRE_API=1` makes a missing dump a failure instead of a skipped `check_api.py`. Actions are pinned to a commit.
- **Workflow `Docs rule`** (`.github/workflows/docs-check.yml`, job `Docs rule`, rule in `tools/check_pr_docs.py`): a PR that changes `AzerothUnspoken/` or `AzerothUnspoken_Example/` must also change `CHANGELOG.md` and at least one of `docs/` (wiki included), `README.md`, `README.it.md`, `AzerothUnspoken/PACK_FORMAT.md`, unless it has the label `no-docs-needed`. The failure message says what to update.
- **Workflow `Wiki sync`** (`.github/workflows/wiki-sync.yml`): on a push to `main` that changes `docs/wiki/**`, and by manual dispatch, it publishes the wiki with `tools/sync_wiki.py` as `github-actions[bot]`; if the wiki repository does not exist the job passes with a warning. `tools/sync_wiki.py` now reads the token from the environment (in an HTTP header, never in the URL, scrubbed from messages), never prompts, takes the repository from `GITHUB_REPOSITORY` and has `--warn-if-missing`.
- **PR template** (`.github/pull_request_template.md`): tests, CHANGELOG, docs, wiki pages in `docs/wiki/`, in-game checklist, no personal data, `Closes #N`.
- **Tests**: `Tests/check_rules.py` (the docs rule, the privacy scanner and the shape of the workflows) and `Tests/check_privacy.py` (no personal email address or path in any tracked text file), both run by `run_tests.py`.
- **Rules in writing**: ROADMAP ("Documentation and CI rules"), CONTRIBUTING (sections 5, 6 and 8) and the new [ADR 0022](docs/adr/0022-automatic-rules-ci-docs-check-and-wiki-sync.md): every step or fix PR updates CHANGELOG, docs and the wiki pages in the same PR; the wiki is never edited on GitHub; CI must be green before merging. ADR 0009 and ADR 0013 updated.
- **Branch protection on `main`**: the checks `Tests` and `Docs rule` are required (administrators included), no required reviews, no force push, no deletion. New label `no-docs-needed`.

### Wiki: the player's manual (task W1)

- **`docs/wiki/`**: a complete user manual for players, in English, with no developer content and no personal data. 21 pages plus `_Sidebar` and `_Footer`: Home (motto, what the addon does and never does, quick start, one honest note that it has not been tested in the real client yet), installation and updating, the first-run wizard, the complete commands reference (every alias, the four key bindings), the complete settings reference (every default, the presets, the default event probabilities, the fixed chat limits), the narrator and the four voices, intensity and prose depth, the Chat Gateway (modes, confirmation, copy to chat box, flood protection, the open-world `/say` rule), Character Soul and Total RP 3 (consent for reading others' profiles), memory and journal, relationships, interlocutor and place, NPC dialogues (labelled as simulated), story arcs, phrase packs for players (the pack-writing guide is only linked), languages, privacy and data, troubleshooting (Lua errors, `/au debug` and how to share it), FAQ, glossary, and **Reporting bugs and feedback** (the issue forms and the Feedback category of GitHub Discussions, with what to include and what not to include).
- **`tools/sync_wiki.py`**: publishes `docs/wiki/*.md` to the GitHub wiki. It clones the wiki repository, adds a "generated from docs/wiki, do not edit here" note to every page, removes pages no longer in `docs/wiki/`, commits with the repository's noreply identity and pushes; `--dry-run`, `--no-push`, `--wiki-dir`. The wiki repository does not exist until the first page is created in the browser: the script then exits with code 2 ([#76](https://github.com/Finland6738/azeroth-unspoken/issues/76)).
- **`Tests/check_docs.py`** checks the wiki: every `[[Text|Page]]` and `[text](Page#anchor)` link resolves to a page and anchor of `docs/wiki/`, every page is in the sidebar, and no page has an email address, a personal path, CRLF line endings or a developer term. The generic relative-link check skips `docs/wiki/`, whose links are page names.
- **ADR 0013 revised**: `docs/wiki/` is the only source and the wiki a generated player's manual; the sync on every merge is task R1. `docs/README.md`, `README.md` and `README.it.md` link the manual.
- Found while writing the manual: the wizard marks *NPC dialogues* and *Stories* as not active yet, and the README documents `/au validate all` instead of `full` ([#77](https://github.com/Finland6738/azeroth-unspoken/issues/77)).

### Q6 fixes: editorial review of the texts (issues #60–#66)

- **Gender agreement**: NPC lines and character phrases agree using `{g:}` («{g:Bentornato|Bentornata}», «sveglio/sveglia», «stesso/stessa», «basso/bassa»); where the phrase addresses the interlocutor, `{og:}` is used («Lok'tar, {og:fratello|sorella}», «Non sei {og:solo|sola}», «Sta' {og:fermo|ferma}»), always with a neutral variant for when the sex is not known (#61, choice described in the pack guide). Pets and enemies no longer have a fixed gender («bestia mia», «chi mi accompagna», «il nemico»).
- **Recognizable quotations** rewritten in an original way: «Il tempo è denaro», «Forza e onore», «Tenetemi la birra», «il cuore dell'oscurità», the line about the times we live in and the one about the land we belong to.
- **More precise rules**: the orc greetings, Durotar, the "chosen" desert, Elwynn as "home" and the devotee's prayer require the right race or use `{faith_of}`; the phrases against the undead that talk about "those who breathe" exclude the Forsaken. The arena phrases (absent in the classic era) are marked as a future extension.
- **Fewer stereotypes**: half of the dwarf phrases talk about mountains, forge and ancestors instead of beer and beards; trolls no longer call everyone «amico» and the English dialect stays on half of the phrases.
- **English**: uniform American spelling throughout `Data/enUS` (#66); a few ungrammatical or unnatural phrases corrected. The content tests check for British forms and for the neutral variant of `{og:}`.

### Documentation: alignment with M0–M3 (activity D2, issues #57, #58 and #59)

- `README.md` and `README.it.md` rewritten for the state of `main`: all the features (private narrator, Chat Gateway, intensity and depth, personality and Total RP 3, memory and journal, relationships, interlocutor and place, NPC Alive, Story Arcs), the real numbers (1,005 intentions, 2,109 variants per language, four voices), all the commands and aliases, the four key bindings, privacy (relationships, other players' Total RP 3 only with consent, no chat saved, nothing in public chat without a player action) and the project status with the in-game tests still to be done.
- `AzerothUnspoken/PACK_FORMAT.md`: **all the examples are written for an external pack** (`AzerothUnspoken:` and not `NS:`) and are **tested by the test suite**; it describes what happens with an already existing key (script, NPC, place or arc: full replacement, [#69](https://github.com/Finland6738/azeroth-unspoken/issues/69)) and recommends a new key with `extends`; counts updated.
- **`Tests/check_docs.py`** (hooked into `run_tests.py`): loads every `lua` block of the guide marked `<!-- test -->` as an external pack and runs the validator (`<!-- test: error -->` for the examples that are wrong on purpose); checks all relative links in the Markdown files, anchors included.
- `docs/ARCHITECTURE.md`: diagram and table of how the M1–M3 systems hook into the engine, schema versions and per-character data versions, pack API updated (schema v2, `RegisterDialogues`, `RegisterNPCs`, `RegisterPlaces`, `RegisterArcs`...), complete settings, section on what is still missing rewritten.
- `CONTRIBUTING.md`, ADR 0006 (schema 6, internal module versions, rule for newer data) and this `CHANGELOG.md`, reorganized by step (before, the "Added" and "Changed" sections were mixed).

### Q5 fixes (issues #45, #46, #47, #48, #49, #50, #51, #52, #53, #54, #55, #56)
- **#45 privacy**: `rel.npc.rival` is now an inner voice; the validator rejects `{relation}` (which may contain the label written by the user) in public voices, frames and vocabulary (`userTextPublic`); the engine never composes that text into a public phrase, not even from an external pack (`ctx.relationCustom`, `Engine.USER_TEXT`).
- **#46, #50 respect for modules and version**: NPC Alive writes no flags or relationships when memory or relationships are off or read-only (`LM:SetFlag` refuses automatic sources when memory is off); `R:Sanitize` leaves the data of a newer internal version untouched and switches to read-only, with the error in the diagnostics.
- **#49, #52 loaded data**: `Engine:SanitizeMemory` discards malformed anti-repetition entries (and `DecayMemory` removes those of vanished phrases, without touching frames and vocabulary); the button position is checked; the `today` counters of past days, the NPC cap, the cap on permanent memories (`LM:CapPermanent`) and on flags (1000, `LM:CapFlags`) also apply to loaded data; flags with uppercase letters are lowercased.
- **#51 numbers**: `/au cooldown` goes through `Config:Set` (0-3600), `/au prob` discards `nan` and `inf`, a `schemaVersion` that is not an integer, NaN or negative is normalized (`Config:SchemaOf`).
- **#53 diagnostics**: `/au debug`, `/au debug full` and the trace no longer print the names of other players (unknown text fields come out as `<nascosto>`); anti-regression test.
- **#55 send blocked silently**: the real client does not raise an error for a protected send without a gesture; the Chat Gateway listens to `ADDON_ACTION_FORBIDDEN` and `ADDON_ACTION_BLOCKED` (`ACTION_BLOCKED` source of the bus), does not count the send, puts the proposal back on hold and records `last refusal blocked` (`blocked by the client` in `/au debug`). The fake client behaves the same way (`BLOCKED_SENDS`, `SEND_RAISES`, `BLOCK_EVENT_LATE`).
- **#47 return after a loading screen**: `memory_return` and `zone` are also offered with a non-login `PLAYER_ENTERING_WORLD`, whatever the order of events (the fake client has `LOADING_SCREEN` with three orders and `ENTER_GAME`: `PLAYER_LOGIN` before `PLAYER_ENTERING_WORLD`).
- **#48**: in the actions of another person (`other_action`) the relationship (`ctx.relation`, `rel`, `relTraits`, `relName`, `relationLabel`) is that of whoever acted.
- **#54 `Tests/check_api.py`**: using Lua 5.1 bytecode it checks every global read (including functions passed as a value), the widget methods (`object:Method()`) and the `CreateFrame` templates, with reasoned lists for what exists only in FrameXML (`OBJECTS`, `METHODS`, `TEMPLATES`); `Settings.RegisterAddOnCategory` protected.
- **#56 tests**: `Tests/TestCommands.lua` (basic `/au` commands, ghost resurrection with `P.ghost`, `QUEST_GREETING`, end of an encounter in combat), entering the world as an interruption in NPC Alive.
- Data format: no change. Steps 93–98 in `docs/G1_checklist.md`.


### Step S9: Story Arcs, the personal stories

- **`Systems/StoryArcs.lua`**: micro-stories of the character, **not server quests**: no reward, no effect on the game, no change to real NPCs. States `LOCKED → DISCOVERED → REFLECTED → RESOLVED` (an arc can define its own states between the two ends; from one state you can only go to the next). Every step is data: events (`zone` by uiMapID and zone name, `death`, `level`, `npc`, `flag`, `player`), RuleEngine conditions, a wait and, if needed, a player choice. An arc opens and advances **only from a real event** or from a direct choice: time, a command or another system never open or advance anything; one event moves an arc by one step only. [ADR 0021](docs/adr/0021-story-arcs-micro-stories-without-game-effects.md).
- **At most 1–2 active arcs** (`arcs.maxActive`, `/au storie max`): when the slots are full the arc stays "available" and the player starts it. Every arc can be **suspended, skipped or deactivated**, one by one or all together; the «Storie» module turns everything off. The choices (2–3 neutral options, saved as ids) are always made by the player; an arc about a topic the character avoids (`topic`) does not open.
- **Closing with a permanent memory** in Living Memory (`story`, only id and place); every state leaves the flag `arc_<id>_<state>`. Persistence in `cdb.arcs` with **schema 6** (character migration and internal migration, read-only for newer data); the pending choice, the mode and the choices survive `/reload`.
- **Narrative Director**: the events `arc_open`, `arc_step` and `arc_resolve` have "exceptional event" priority and speak **one at a time** (at least 90 seconds between two arc lines), never in combat, while dead, in a raid or battleground; if the moment is not right they wait up to 15 minutes. The state also advances in silence: the journal tells the story. `Director:Offer(event, extra, onResult)` now returns the outcome to whoever proposes.
- **Journal**: «Storie» tab with the stories in progress, those that can begin, the concluded ones and the skipped or deactivated ones; the detail shows the story and **the choices made**. Command `/au storie` (`lista`, `diario`, `scegli`, `inizia`, `sospendi`, `riprendi`, `salta`, `disattiva`, `attiva`, `max`, `on`, `off`, `stato`).
- **Four base arcs**, bilingual: «Il sentiero ritrovato» (the return to the zone where the adventure began), «Un volto noto» (a known NPC, with the S6b relationships), «Il luogo della caduta» (a loss: death and the return) and «Le tre porte» (the journey between the capitals, with a state of its own and a reflection that starts from the player). 33 IT/EN lines (private voices: thought and narrator).
- **Pack format**: `NS:RegisterArcs{ pack, arcs, texts }`, `NS:AddArcTexts`, condition sub-table `arc = { id, state, from, choice, withSubject }`, `arcDone`, `capitalsVisitedMin`; the validator checks definitions, choices, texts per language and lines (`badArc`). The pack guide has the «Story Arcs» section.
- **Tests**: `Tests/TestArcs.lua` (about 2,000 checks: definitions wrong on purpose, legal and illegal transitions, no opening without a real event, limit of active arcs, suspend and skip, all together, postponed lines and no cascades, persistence, migration, journal, command) and the simulated persistence after `/reload` in `run_tests.py`.

### Step S8: NPC Alive, the ambient dialogues (and issues #41 and #42)

- **`Systems/NPCAlive.lua`** and **`UI/DialogueFrame.lua`**: a **simulated** micro-dialogue with an identifiable NPC, in a **separate, discreet window** with the clearly visible label **«dialogo ambientale dell'addon»** (*addon ambient dialogue*), the role and the name, the line and one to three replies, immediate closing (x, `/au npc chiudi`, key binding). The lines **never go to chat** (neither into the narrator nor into the history), the addon **neither calls nor hides** anything of Blizzard's gossip, quest, vendor, flight or training, and the window is placed where it **does not cover** the visible Blizzard windows (and moves if one opens underneath). It is not in `UISpecialFrames`: Esc does not close it together with the NPC's windows. [ADR 0020](docs/adr/0020-simulated-dialogue-and-real-dialogue-npc-alive.md).
- **State machine** `idle → offered → opened → choice → response → ended` with verified transitions. The **offer** starts from a button that appears on a valid interaction (vendor, flight, training, innkeeper, bank, gossip of an NPC in the registry; **never over a quest**), expires after 20 seconds, at most once every three minutes per NPC and window; or from `/au npc` or the assigned key binding. It stops by itself on combat, death, zone change, another NPC, 120 seconds idle.
- **Identity**: no dialogue if it is uncertain or secret. *Specific NPC*: the `npcID` from the GUID is in the curated registry `Data/NPCs.lua` (now also three city guards) or the user has given it a role (`/au npc ruolo <role>`). *Archetype* (innkeeper, vendor, flight master, trainer): only from the **ongoing interaction** that proves it, or from one that already took place with the same NPC in the session; gossip alone is not enough. Never with players, hostile creatures, dead NPCs, an unreadable GUID.
- **Voice**: **169 lines** IT/EN (`base_dialogues`, voice `npc`, events `npcd_<role>_<node>`) for **innkeeper** (vertical slice B of the GDD: opening, news, "tell me more", rest, staying, thanks, farewell), **vendor**, **guard**, **flight master** and **trainer**, plus lines for four specific NPCs (Innkeeper Farley, Innkeeper Firebrew, Innkeeper Gryshka, Marshal Dughan). They are engine rules: they follow the NPC's `speech` and `temperament` (gruff, jovial, warm, formal, laconic) and the relationship (known, unknown, you already asked them for the news), with the same weights and the same anti-repetition. They come out only inside a dialogue (guard on the event); with a window open the spontaneous narrator is silent.
- **Neutral replies**: questions and actions, never a feeling, a character trait or a decision attributed to the character. **Local effects**: a narrative flag (`npcd_<archetype>_<name>`, S6 memory, never a quest), a bit of relationship with the NPC (sources `ambient` and `ambient_talk`, with daily caps; it does not count as a new interaction), an `npc_talk` memory if a reply was given (without text, name or `npcID`). `/au npc prova [burbero|gioviale|caloroso|formale|laconico]`: a test innkeeper that writes nothing.
- **Scripts as data** (`NS:RegisterDialogues`, `Data/Dialogues.lua`): per archetype or per `npc:<npcID>` with `extends`; checked by `NPCAlive:Check()` and by the validator (`badDialogue`). A pack can add them.
- Settings: `npcAlive.autoOffer`, `ui.dialogue` (`fontSize`, `alpha`, `locked`, `pos`); the «Dialoghi NPC» module and `output.npcDialogues` now take effect; command `/au npc` (aliases `dialogo`, `parla`; `prova`, `chiudi`, `ruolo`, `offerta on|off`, `stato`), key binding «Dialogo ambientale con l'NPC» (`AzerothUnspoken_NPCDialogue`), `NPC Alive` line in `/au debug`.
- `Tests/TestNPCAlive.lua` (about 2,000 checks: transitions, full path, expirations and interruptions, uncertain and secret identity, no interference with Blizzard and with chat, position, flag, relationship and memory, voice by character and relationship, anti-repetition, languages, commands, #41 and #42) and, in `run_tests.py`, the **simulated persistence after `/reload`** of the flags, the memory and the conversation; section G3 in `docs/G1_checklist.md`.

*Fixed*
- **#41 gender of the relationship labels**: in Italian the relationship labels have the gender of the person (`amico`/`amica`, `temuto`/`temuta`, `rivale rispettato`/`rispettata`, `compagno`/`compagna d'armi`...). The data write the name with a list `name = { it = { "amico", "amica" }, en = "friend" }`; the form is chosen from `ctx.other.sex` (`Relationships:LabelName(id, sex)`, `Resolve(kind, rec, sex)`), with the masculine as fallback. New placeholder **`{og:masculine|feminine}`** for the gender of the **interlocutor** (`ctx.otherSex`; with unknown sex the variant is discarded), checked by the validator and not included in the placeholder signature.
- **#42 topics to avoid and vocabulary**: vocabulary entries accept `tags` (`topic:blood`, `topic:undead`, `topic:demons`, `topic:death`, `topic:religion`...); the renderer discards the entries that the Soul profile excludes and, if none is left, discards the variant as for missing data. `{cry}` no longer says «Sangue e tuono!» to those who avoid blood; `{foe}` does not name the undead or demons to those who avoid them; `{faith_of}` is silent for those who avoid religion. The validator checks those tags (`badTag`).

### Q3 fixes (issues #9, #13, #21, #23, #26, #37, #38)

- **#26 safe lowercasing**: `NS.Lower` and `NS.Upper` (`Core/Bootstrap.lua`) handle only ASCII letters and the accented ones of the Latin-1 block (À-Þ), without depending on the process locale; they replace `string.lower`/`upper` in commands, context, rules, relationships, memory, place and Chat Gateway. `Traits.Lower` remains as a fallback. `/au intensità` and `/au profondità` also work with uppercase letters.
- **#9 tables and secret health**: `EventBus.lastKey` has a threshold cleanup (256 keys, older than 60 seconds); `SPELL_SENT` no longer uses `castGUID` deduplication; `sentTargets` of `Triggers` keeps at most 16 pending casts (failed and interrupted ones do not accumulate); with secret health `HEALTH_CHANGED` comes out at most once every 30 seconds (`window` option of `Publish`).
- **#21**: with the mouse removed from the box, the fade starts again (the time stops at the start of the fade, not at the end).
- **#23**: the validator warns (`unknownStyle`) when a frame declares an unknown register and when `RegisterEventStyles` or `RegisterMoodStyles` use one.
- **#13 "Un'altra" (Another one)**: `Gateway:Reroll` (**Un'altra** button next to Edit, `/au altra`, assignable key binding `AZEROTHUNSPOKEN_REROLL`) replaces the pending proposal with another phrase for the same event, form and context (the proposal keeps `ctx` and `id`), without sending anything and without spending the Director's budget. It keeps the chosen channel; with only one phrase available the proposal stays as it is and `no_phrase` appears; with the editor open it refuses; the replaced proposal leaves the history. The proposal bar has narrower buttons to fit the sixth one.
- **#37**: in the detail of the Relationships window a selector for role, temperament, morale, goals and way of speaking (click: next value, then "don't know"; `Interlocutor:CycleTrait`/`GetUserTrait`); the window is taller (700). The **Read other players' Total RP 3** switch is in the settings panel and in the Total RP 3 step of the wizard, off by default (`Interlocutor:SetTRP3Consent`, also used by `/au chi trp3`).
- **#38 emotes in other languages**: an emote is directed at us if the target indicated by the client (`playerName2`) is our character, **or** if the text contains the "you" of the client's language (`Interlocutor.YOU_WORDS`: en, de, fr, es, it, pt, ru, ko, zh; hand-written tables, to be tested). The text is discarded immediately, as before.
- Data format: no change (the proposals in memory have two more fields, `ctx` and `id`, never saved). Interface: new IT/EN strings `btn_another`, `tip_another`, `gw_reroll_*`, `rel_trait*`, `opt_trp3_others*`, `wiz_trp3_others_help`.
- Tests: new sections in `TestCompat`, `TestEventBus`, `TestNarrator`, `TestValidator`, `TestChatGateway`, `TestOtherPlace` and `TestRelations`; steps 69–74 in `docs/G1_checklist.md`.

### Step S7: Narrative Alpha content

- **803 base intentions** IT/EN (there were 588; GDD §9.2 target: 300) with **1,711 variants per language** (before: 612, almost always one per intention). Every intention of the common scenes has **at least two variants** per language: combat (`battle`, `victory`, `lowhp`), arriving in a zone, greetings and farewells, rest, return (`memory_return`), death and coming back to life, new level; almost all the others too.
- **Four voices**: external narrator 108 intentions (there were 32), inner voice 235 (there were 167), character 444 and the **NPC voice** with 16 intentions on the `npc_meet` event (simulated lines for innkeeper, vendor, guard, banker, trainer, flight master and quest giver, different by way of speaking and temperament; they stay private).
- **Three depths** (Natural, Literary, Elevated) written specifically for the key moments: arriving in and returning to the forest, forest zones, death, coming back to life, level, victory, low health, main greetings and farewells.
- **Vertical slices A and C**: 10 first-visit phrases in the forest and 12 return phrases in the forest (three voices, Character Soul temperaments, time of day, return after a death or a flight, after many days or many visits); first visit and return for **every mood** (`mood`), for dungeon, raid and battleground; callbacks of the flags `first_death`, `first_capital`, `level_30/40/60` (issue #29, `base_memory` from 14 to 81 intentions).
- **Relationships** (issue #34, `base_relations` from 51 to 83): every label for greeting, farewell, thanks and healing, and at someone's side in battle and victory; players on the list, NPCs with role, disposition, optional attraction axis, gender of the person (`other.sex`). In Italian `{relation}` appears only between quotation marks, as the name of the relationship, and the phrases address the person in a neutral way.
- **Character Soul tags** (issue #27) on almost all base phrases: soft affinities of temperament, morale, faith, motivation, curiosity and irony; `topic:` for death, blood, undead, demons, religion, family, betrayal, love; `req:` only for the few phrases that assert a belief or a past.
- **External narrator** (issue #18): zone moods for every `mood` and time of day, resting in the open, inn and fireplace, gestures in combat, at death, at coming back to life, at greetings and prayers.
- `place`: entering a dungeon, raid, battleground and arena, enemy capital, end of an encounter with a boss won or lost; phrases within 80 bytes in battleground and arena.
- `Tests/TestContent.lua`: content coverage (intentions, variants per event, voices, depths, slices A and C, memory per mood, tags, relationships per label and gender of `{relation}`, 80 bytes in battleground, Forever era, repeated texts, overused words such as «ombra», «destino», «sangue», «antico»).

*Changed*
- Editorial corrections of existing phrases: missing `{g:…}` genders in Italian; relationship phrases addressing the person in a neutral way; `zone.durotar.01` only for the Horde and `zone.dunmorogh.01` only for dwarves and gnomes (they say "home"); the druid no longer claims to have "slept for centuries in the Dream" (it also applied to tauren); `rez.e.03` also holds for the return from the spirit healer; two lines rewritten that recalled well-known quotations (`lowhp.04`, `battle.giant.01`).

### Step S6c: Interlocutor and place

- `Systems/Interlocutor.lua`: **`ctx.other`**, whoever we meet (target, dialogue NPC, whoever sent us an emote, challenged us to a duel or invited us): type, race, class, faction, sex, level, classification, creature type and family, reaction, **role**, **personality** with the same trait model as S5 (temperament, morale; new `goals`, `speech`, `role` with `other` scope), **recent actions** with their timing and the S6b relationship. Sources in order: user (relationship list, `/au chi tratto`) > the other player's **public** Total RP 3 profile with a **separate consent** (`interlocutor.trp3Others`, off by default, `/au chi trp3`) > `Data/NPCs.lua` by `npcID` > role from reliable interactions (merchant, trainer, flight, inn, quest, bank; never from gossip alone) > **weak class tendency** (weight only, never conditions, never morale) > neutral. Secret identity = empty profile. Actions only from reliable events (never from the combat log), kept in memory for the session only.
- `Systems/Place.lua`: **`ctx.place`**, where we are: zone, subzone, uiMapID, continent, tags and themes, territory (`C_PvP.GetZonePVPInfo`, data as fallback), friendly or enemy capital, instance (type, name, id, difficulty from `GetInstanceInfo`), boss encounter (`ENCOUNTER_START`/`END`), group role, battleground state. `Data/Places.lua`: zones, subzones, capitals, dungeons, raids and battlegrounds of the Forever era by English client name, with Classic Era uiMapID and instanceID values **not yet verified** (order: verified number > name > unverified number).
- **RuleEngine**: `when = { other = {…}, place = {…} }` sub-tables with the same operators (lists, `not`, `any`, `func`), `other.actions` within N seconds (`{ "duel", within = 30 }`), `place.tags`, `place.encounter`; validator for fields and values; every field counts toward specificity. Placeholders `{other}`, `{otherrole}`, `{otherrace}`, `{otherclass}`, `{instance}`, `{encounter}`, localized.
- **Narrative Director**: `C` factor per interlocutor (`other.` tag) and place (`place.` tag, short lines in battlegrounds, arenas and against a boss); pacing by instance type (raids and bosses sober, battlegrounds and arenas rarer, inns and cities with more room; exceptional events do not become rarer); a boss encounter is demanding even without `worldboss`; register according to the interlocutor's way of speaking and role.
- New events: `npc_meet`, `other_action`, `encounter_end` (with guards); sources `ENCOUNTER_START`, `ENCOUNTER_END`, `UPDATE_BATTLEFIELD_STATUS`, `BANKFRAME_OPENED`, `DUEL_REQUESTED`, `PARTY_INVITE_REQUEST`, `CHAT_MSG_TEXT_EMOTE` (standard emotes only, only to know whether they are aimed at us; the text is not kept).
- **86 lines** IT/EN (`base_context`): NPCs by role, temperament and way of speaking; greetings by role, homeland (race) and trade (class); actions (duel, invitation, emote, trade, assignment, at our side); dungeon, raid, battleground, arena, hostile and contested territory, friendly and enemy capitals, sanctuaries, ports, neutral cities, inns; end of a boss encounter.
- Commands `/au luogo` (aliases `dove`, `place`) and `/au chi` (aliases `who`, `interlocutore`).
- `Tests/TestOtherPlace.lua` (over 500 checks) and fake client with `C_Map`, `GetInstanceInfo`, `C_PvP`, `UnitGroupRolesAssigned`, `UnitReaction`, `UnitCreatureFamily`, `UnitIsUnit`, battlegrounds and new events.
- [ADR 0019](docs/adr/0019-interlocutor-and-place-ordered-sources-and-places-by-mapid.md); steps 56–64 in `docs/G1_checklist.md` (in Italian).

*Changed*
- **Place memory by uiMapID** (issue #31): the key of a place is `map:<uiMapID>` when the client provides it, the zone name otherwise; internal migration `memories.version` 1 → 2 (names with a verified uiMapID converted, the others adopted on the next visit), the name stays as a label. The bus carries `mapID` in `WORLD_ENTER` and `ZONE_ENTER`.
- `Integration/TotalRP3.lua`: `GetOtherProfile` (another player's public profile, with consent), `CleanPsycho`, `MapPsycho`.
- `Systems/Relationships.lua`: a relationship also keeps the interlocutor's `traits`, `role` and `roleSource`.
- Base lines: 509 → 595 (with the example pack). The automatic `/say` test in `run_tests.py` searches up to 100 fights (the fixed seed changes sequence with every line added).

### Step S6b: Relationships and affinity

- `Systems/Relationships.lua` (module `relations`): the relationship with people on seven **independent axes**, as scales of the S5 trait model (`familiarity`, `trust`, `respect`, `affection`, `loyalty`, `fear`, and `attraction`, **optional and off by default**). Derived labels (stranger, acquaintance, indifferent, friend, comrade in arms, respected rival, enemy, disliked, wary, feared, beloved), the **overall disposition** −100…100 in nine bands and the register by familiarity bands are **data** in `Data/Relationships.lua` (IT and EN); `NS:RegisterRelationData` extends them from packs. A hand-chosen label takes precedence.
- **NPCs automatically** from the `npcID` of the GUID (nothing if it is missing, secret or not a creature): dialogue, quests accepted and turned in, merchant (opening, purchases, sales, repairs with `hooksecurefunc`), flight master, trainer, innkeeper. Increments as data tables, diminishing returns, daily cap per source and axis, slow decay of familiarity only. New events on the bus: `NPC_INTERACT`, `NPC_INTERACT_END`, `QUEST_STATE`.
- **Players chosen by the user**: the system suggests (group, trades, targets with a Total RP 3 profile, private replies) but a player enters the list only through a user action (`R:AddPlayer(name, "user")`); the "register automatically" option is off by default. Sliders, notes, tags, label, deletion, text export. No chat or whisper content is read or saved (for a private reply only the name is read); nothing over the network.
- **Narrator**: `ctx.relation`, `relationLabel`, `disposition`, `dispositionValue`, `rel` (axes), `relationKind`, `isKnown`, `groupRelations`; conditions `relation`, `disposition`, `relationKind`, `isKnown`, `<axis>Min`/`<axis>Max`, `withRelation`; placeholder `{relation}`; **`R` factor** of the weight with the `rel.` scope tags (`rel.relation:friend`, `rel.req:…`, `rel.not:…`); register going from formal to intimate with familiarity; `relation_npc` event (known NPCs) with guard and "memory recall" priority. The validator recognizes the new conditions and reports `relationWithoutRelation`.
- **51 lines** IT/EN (`base_relations`): greetings, farewells, thanks, healing, battle and victory at someone's side, meetings with known NPCs.
- `UI/RelationsFrame.lua` and `/au relazioni` (aliases `relations`, `relationships`; subcommands `lista`, `persone`, `aggiungi`, `scarta`, `rimuovi`, `dettaglio`, `nota`, `tag`, `etichetta`, `imposta`, `esporta`, `auto`, `attrazione`, `reset`): sortable and filterable table, suggested people, detail view with sliders (`Widgets.Slider`), notes, tags and label; two tabs in the Journal (*Relationships*, *People met*); *Relationships* module in the settings and in the wizard; **Relationships** row in `/au debug`. A bond that becomes important leaves a memory in the Journal (tokens only, never names).
- SavedVariables: schema 5 (`cdb.relationships` with its own version; `relations` settings; migration 5).
- `Tests/check_api.py` also reads the NPC sources (`NpcSource`/`EndSource`); the fake client has the gossip, quest, merchant, group, trade and whisper events, the `npc` and `partyN` units, `UnitFullName` and `hooksecurefunc`.
- Tests: `TestRelations` (axes and optional attraction, derivation of labels and disposition, precedence of the hand-set label, increments with diminishing returns and caps, decay, secret values, no player without a user action, no chat text saved, conditions, placeholders, R factor, register, lines by relationship, migration and corrupted data, read-only, window, Journal, commands) and simulated persistence after `/reload` in `run_tests.py`.
- [ADR 0018](docs/adr/0018-multi-axis-relations-automatic-npcs-and-user-chosen-players.md); steps 46–55 in `docs/G1_checklist.md` (in Italian).

*Changed*
- `Engine/Traits.lua`: a trait can have a `scope` (the tag scope in which it is valid); `CheckTag` and `Evaluate` respect it. Traits without a scope are valid in every scope, as before.
- `UI/JournalFrame.lua`: tabs shrink when there are more than four; `ShowExport(text, title)` also shows other texts.
- `UI/Widgets.lua`: `Widgets.Slider`, a draggable slider drawn with textures.
- SavedVariables schema: 4 → 5. Base lines: 458 → 509 (with the example pack).

### Step S6: Living Memory and Journal

- `Systems/LivingMemory.lua` (module `memory`): three levels (episodic for the session, persistent personal in `cdb.memories`, narrative flags). It remembers only significant moments: first visit to a zone, return after a day, visit that ended badly (death, flight), deaths, levels, capitals; never every click, never chat or whisper text. Fields of §7.4: id, moment, zone, type, importance, tags, origin (plus level and permanence).
- Limits: 500 ordinary memories with compaction of the least significant ones, permanent memories (at most 200), places kept separately with visit counts, reset at five targets, versioned migrations (`memories.version`), data from a newer version read-only.
- Honest recall: conditions `firstVisit`, `repeatVisit`, `lastVisitBad` (also `"death"`/`"flight"`), `visitsMin`/`visitsMax`, `daysSinceLastVisit`, `remembered`; `ctx.memory`; event guards (`Engine:SetEventGuard`): a recall event does not speak without a real memory; `LivingMemory:RegisterRecall`; the validator reports `recallWithoutMemory`.
- Event `memory_return` (return to a known place) with the "memory recall" priority of §10: it beats the zone atmosphere at the same moment. 14 example lines IT/EN for first visit and return (forest, capital, death, flight, repeated visits, days away), pack `base_memory`.
- `UI/JournalFrame.lua` and command `/au diario` (aliases `/au journal`, `/au diary`): tabs Memories, Places, Flags and Session (more with `JournalFrame:RegisterTab`), selective deletion, permanent memory, forgetting a place, "Forget everything" with confirmation, text export in a copyable window; subcommands `lista`, `luoghi`, `flag`, `esporta`, `permanente`, `elimina`, `dimentica`, `reset`. **Living Memory** row in `/au debug`; button in the settings panel; the *Memory* module now takes effect.
- SavedVariables: schema 4 (`memories` becomes the memory; character migration 4).
- Tests: `TestMemory` (no memory for insignificant events, first visit, return, `lastVisitBad`, flight, levels, limit and compaction, permanents, deletion, recall only with a real memory, priority in the Director, topics to avoid, privacy, migrations and corrupted data, Journal, export, commands), simulated persistence after `/reload` in `run_tests.py` (two consecutive runtimes, `SERIALIZE` and `LEAP` in the fake client).
- [ADR 0017](docs/adr/0017-living-memory-selective-memories-and-honest-recall.md); steps 39–45 in `docs/G1_checklist.md` (in Italian).

### Step S5: Character Soul and Total RP 3 traits

- `Engine/Traits.lua`: the trait model (`choice`, `scale` with bands, `set`), reusable for the interlocutor (S6c) and for relationships (S6b); `Sanitize`, `Merge` with priority between sources, affinity tags with scopes.
- `Systems/Personality.lua` (Character Soul): eight opt-in traits (temperament, morale, curiosity, faith, motivation, irony, inner voice, topics to avoid), seven archetypes plus the neutral profile, effective profile *explicit choice > Total RP 3 > game data > neutral values*, `ctx.soul`, condition `soul`.
- Weight factor `P` filled in: soft affinity from `trait:value` tags and hard filters `req:`, `not:`, `topic:` (never contradicted); inner voice off excludes thoughts; irony weights ironic registers; temperament, faith and irony shift the preferred registers (`StyleResolver`).
- `UI/ProfileFrame.lua` and command `/au anima` (`lista`, `neutro`, `archetipo`, `trp3 on|off`, `<trait> <value>`, `evita <topic>`; alias `/au soul`): archetype choice, trait editing, immediate change; button in the settings panel.
- `Integration/TotalRP3.lua`: reads only the **public** psychological traits of the player's **own** profile (`characteristics/PS`), with a separate consent (`personality.trp3`, off by default); it switches itself off if the APIs are missing or change; new capability `integration:totalRP3:traits` in `/au debug`.
- 16 example lines with personality affinity in IT and EN (`Data/RegistrySoul.lua`, pack `base_soul`); the validator checks the affinity tags (`badTag`).
- SavedVariables: schema 3 (the character's `personality` with archetype, traits and TRP3 consent; migration from schema 2).
- Tests: `TestSoul` (trait model, neutral profile, archetypes, P factor, hard filters on every line choice, TRP3 present, absent and with changed APIs, priority between sources, SavedVariables migration, command, window).
- [ADR 0016](docs/adr/0016-character-soul-opt-in-traits-and-total-rp-3-with-consent.md); steps 32–38 in `docs/G1_checklist.md` (in Italian).

*Changed*
- SavedVariables at schema 3: the character's `personality`, which was an empty placeholder, becomes the Character Soul profile (migration 3; trait values are cleaned up at startup).
- The `/au anima` command and the "Character soul..." button in the settings panel are new; no existing command changes.

### Step S4: Narrative Director

- `Engine/NarrativeDirector.lua`: priorities of GDD §10 (explicit > dialogue > exceptional event > memory > atmosphere), opportunity gate driven by intensity, suspension during cutscenes and movies and in demanding fights (boss, raid, elite in an instance), die roll, ordering of candidates; `NS:SetEventPriority` for packs; `SetRhythm` and `SetDemandCheck` hooks for S6c.
- `Engine/Pacing.lua`: minimum pause between any two interventions (no cascades), global, per-category and per-event pauses, per-category budget over 10 minutes scaled by intensity; session-only state.
- `Systems/Director.lua`: `Director:Offer`/`Resolve` collect the candidates of a moment and let at most one speak; silence is an outcome with its reason; **Narrative Director** row in `/au debug` (budget and latest decisions).
- Weight `W = B × C × P × N × S × R` (`Engine.Factors`, `Engine:Weight`): `P` and `R` neutral, hooks `Engine:SetWeightHook("C"|"P"|"R", name, fn)` for S5, S6b and S6c.
- `Engine/StyleResolver.lua`: registers allowed per event and preferred by zone atmosphere, depth and voice, with a neutral fallback (an out-of-place register weighs less, it is not excluded); frames with `styles` accept only lines of a close register. Pack APIs `RegisterEventStyles` and `RegisterMoodStyles`.
- `Compat:InvasiveScreen` (`InCinematic`, `IsInCinematicScene`, `CinematicFrame`, `MovieFrame`) and the two new capabilities in the matrix.
- Tests: `TestNarrativeDirector` (factors and weight distribution, intensity 0/50/100, pauses, budget, priorities, no cascade, silence, suspension, style fallback, frames, no duplicates in the window), with a fixed seed.
- [ADR 0015](docs/adr/0015-narrative-director-one-intervention-per-moment.md); steps 27–31 in `docs/G1_checklist.md` (in Italian).

*Changed*
- Spontaneous events go through the Narrative Director: probability, pauses and the die roll are no longer in `Systems/Triggers.lua`, and a spontaneous line arrives 0.1 seconds after the event (arbitration window).
- A line requested by the player (command, key) prevents a spontaneous line right after it for 4 seconds.
### Q2 fixes (issues #3, #4, #5, #6, #8, #11, #12, #14, #17, #19)

- **"To chat"** output (`Gateway:CopyToChat`, button next to Send, `/au copia`): the proposal goes into the standard chat box already on the right channel and the player sends it with their own Enter (`Compat:OpenChatWith`, `Compat:CanOpenChat`, capability `api:OpenChat`). To be tested in game (G1, step 20).
- `Gateway:TextFor`/`DisplayFor`: the text sent and the preview in the narrator are suited to the channel.
- `Gateway:SelectAuto`: automatic sending is enabled with two gestures (warning, then confirmation within 10 seconds) from the command, the panel and the wizard; **Automatic sending** row in the panel.
- `Compat:IsMouseOver(frame)` (frame method, falling back to `MouseIsOver`).
- `Config.CHAT_LIMITS`: byte limit per channel, read by the Chat Gateway and the validator.
- Tests: `TestContext` (secret identity), `TestMock` (mock client), regressions in `TestChatGateway`, `TestNarrator`, `TestConfig`, `TestDirector`, `TestValidator` and in the `run_tests.py` commands.
- The mock client has real timers (`C_Timer.After`/`NewTicker` with `ADVANCE`), distinct units for `player` and `target`, `IsInRaid`, and a send that rejects every protected channel without a gesture.

*Changed*
- Automatic sending is not turned on by choosing the `auto` mode: it requires a second confirmation gesture (a cautious decision: it publishes less).

*Fixed*
- **#4** With the proposal editor open, the proposal no longer expires (the wait restarts when it closes); a spontaneous phrase does not replace it; if it disappears anyway, the written text goes back to local chat; Enter with no proposal shows a warning.
- **#5** With a fixed channel, an emote in `/s`, `/p`, `/g`… carries the character's name, and a spoken phrase in `/e` becomes «says: «…»».
- **#8** Cycling through the modes no longer enables automatic sending: a warning and a confirmation are required, everywhere. Automatic is not in the panel's cycle; without consent it behaves like `conferma`.
- **#6** With the target's identity secret, the context contains no data about the target (not even `hostile`); every read of the context goes through `SafeCall`.
- **#3** Data from a newer schema is no longer modified: work is done on a copy.
- **#11** `/au canale incursione` works; an unknown value for `canale`, `profondita` and `chat` gets a reply; the help lists `evento` and `vittoria`; the wizard's help text follows the language; two unused keys removed.
- **#17** The mouse over the frame keeps it visible (the frame's `IsMouseOver` method, present in the Forever dump).
- **#19** The 255-byte limit lives in a single place.

### Step S3: data schema v2, phrase migration, validator (entries added with issue #24)

- Data schema v2: the rule registry is separate from the texts. A rule has `events`, `category`, `speaker` (the four voices), `form`, `styles` (registers), `depth` (natural, literary, elevated), `tags`, `weight`, `cooldown` and `when`; the texts are per language, with several variants per id (`Data/Registry*.lua`, `Data/itIT/`, `Data/enUS/`). The old pack format is converted on load.
- Migration of the 421 base phrases (367 plus the 54 of `Classes.lua`, now in the `.toc`) with voice, register and depth assigned phrase by phrase; frames and vocabulary remain.
- `Engine/Validator.lua` and `/au valida [tutto|pacchetto]`: duplicate ids, missing languages, mismatched placeholders, unknown conditions, empty variants, length per channel, UTF-8, rule consistency.
- `ctx.depth` and `ctx.intensity` in the context, conditions `depth`, `intensityMin`, `intensityMax`; the `S` factor of the weight (`Engine.StyleFactor`) prefers the chosen depth without ever excluding.
- `Tests/check_api.py`: compares the functions and events used with the Forever API dump (skipped with a warning if the dump is missing), with justified exceptions; wired into `run_tests.py`.
- `AzerothUnspoken/PACK_FORMAT.md` guide rewritten for schema v2; the example pack uses the new format.
- A language registered by a pack after loading stays the one chosen by the user (issue #7).
- Tests: `TestSchema` and `TestValidator`; steps 17–19 in `docs/G1_checklist.md`.

### Documentation (task D1)

- Professional `README.md` (English) and `README.it.md` (Italian version).
- `docs/adr/`: fourteen project decisions (ADRs) in MADR format, with an index.
- `docs/ARCHITECTURE.md`: modules, flow of an event, data, extension points, with Mermaid diagrams.
- `CONTRIBUTING.md`, this `CHANGELOG.md` and `docs/README.md` (documentation index).

### Step S2: private narrator and Chat Gateway

- Private narrator (`UI/NarratorFrame.lua`): non-blocking, movable frame, with adjustable duration, opacity and text size, recent history (in memory only), phrase editor and immediate pause.
- Chat Gateway (`Integration/ChatGateway.lua`) with the modes `PRIVATE` (default), `PREVIEW`, `CONFIRM_TO_SEND` and `AUTO_ONLY_IF_ALLOWED`; editing of the proposal before sending; channel choice (`/s`, `/e`, party, raid, guild, instance); flood protection; sending from a gesture only through `Gateway:PlayerAction`.
- Voices (`speaker`) on phrases: `narrator`, `inner`, `character`, `npc`; only the first two can become proposals.
- `Systems/Director.lua`: hook point for the future Narrative Director (intensity, immediate pause, modules).
- First-run wizard (`UI/Wizard.lua`), skippable, reopened with `/au benvenuto`.
- Settings panel: language, intensity, style depth, pause between phrases, chat and channel, narrator frame, modules and presets.
- Commands: `/au chat` (alias `/au modo`), `canale`, `intensita`, `profondita`, `pausa`, `narratore [cronologia|reset|pulisci]`, `benvenuto`, `annulla`.
- `AZEROTHUNSPOKEN_PAUSE` key binding (immediate pause) in `Bindings.xml`.
- Tests: `TestChatGateway`, `TestNarrator`, `TestDirector`; the simulated client has widgets with state.
- In-game test checklist: `docs/G1_checklist.md` (in Italian).

*Changed*
- Compared with the prototype, nothing goes to public chat without a choice by the user: the default output is the private narrator.
- `output.mode` is replaced by `chat.mode` (schema migration from 1 to 2: `self` becomes `PRIVATE`, every other mode becomes `CONFIRM_TO_SEND`; `autoPublicSay` is forced to `false`).
- The prototype's automatic emotes became proposals to be confirmed.

*Removed*
- Automatic publishing to chat as the default behavior.

### Step S1: foundations

- `AzerothUnspoken/` structure (`Core/`, `Engine/`, `Systems/`, `Integration/`, `UI/`, `Data/`) starting from the "Voci di Azeroth" prototype (archived in `archive/`), with its 374 phrases in Italian and English.
- `Core/Compat.lua`: capability matrix (`AVAILABLE`, `MISSING`, `RESTRICTED`), secret values, protected event registration, Forever detection.
- `Core/EventBus.lua`: events normalized into envelopes, with deduplication and an anti-cascade queue.
- `Core/Config.lua`: defaults, merge, validation and migrations by `schemaVersion`.
- `Core/Diagnostics.lua` and `/au debug [full|trace]`: client capabilities, latest events, intercepted errors.
- `/au` and `/unspoken` commands; "speak" button and key binding.
- Optional integration with Total RP 3 (profile name).
- Example pack `AzerothUnspoken_Example`.
- Offline tests with a Lua interpreter and a simulated client (`Tests/`).
- WebStorm configuration (`.luarc.json`) and EmmyLua annotations.
- Technical references ([docs/REFERENCES.md](docs/REFERENCES.md)).

*Changed*
- The language is saved with the packs' short code (`it`, `en`).
- Default global pause set to 45 seconds (previously 40) and the anti-repetition window to at most 30 phrases (previously 40).

### Known limits

- **Tested only outside the game**: tests in the real client (G1, G2, G3) are postponed. See [docs/G1_checklist.md](docs/G1_checklist.md) (in Italian).
- The Narrative Director's numbers (budget, category pauses, style weights) are assumptions to be tuned in game (G1, steps 27–31).
- In the settings, the modules Personal, World, Memory, Relationships, NPC Dialogues, Stories, Chat Proposals and Total RP 3 take effect; Social and Audio are placeholders.
- **Story arcs (S9) have not been tested in the real client**: whether `C_Map` gives the uiMapID of the starting zone (the English name is the fallback), the familiarity thresholds, the levels and the step waits (assumptions), the look of the "Storie" tab, the tone of the 33 lines (G1, steps 84–92).
- **NPC Alive (S8) has not been tested in the real client**: the names of the Blizzard windows that the frame avoids, `GetRect`, the `npc` unit during interactions, the registry's `npcID`s (few, from Classic Era, unverified; [issue #36](https://github.com/Finland6738/azeroth-unspoken/issues/36)) and the tone of the 169 lines are to be tested in game (G3, `docs/G1_checklist.md`).
- The Total RP 3 traits (`PSYCHO_MAP`) use the IDs of the default traits of the installed TRP3 and have not been tested with a real profile. Almost all base phrases have affinity tags since S7 (plus the 26 of `base_soul`); the thresholds and factors of the Character Soul (×1.6, ×0.6, inner voice, irony) are assumptions to be tuned in game (G1, steps 32–38).
- The `uiMapID`s, `instanceID`s and `npcID`s in `Data/Places.lua` and `Data/NPCs.lua` come from Classic Era and are not verified in Forever ([#36](https://github.com/Finland6738/azeroth-unspoken/issues/36)).
- The tone, rhythm and frequency of the phrases are not verified: the tests check structure, counts and rules, not literary quality (G2, G3).
- A pack that registers a key that already exists (script, NPC, place, arc) replaces the base one without a warning ([#69](https://github.com/Finland6738/azeroth-unspoken/issues/69)).
- License to be defined ([issue #2](https://github.com/Finland6738/azeroth-unspoken/issues/2)).

[Unreleased]: https://github.com/Finland6738/azeroth-unspoken/compare/v0.3.9...main
[0.3.9]: https://github.com/Finland6738/azeroth-unspoken/compare/v0.3.8...v0.3.9
[0.3.8]: https://github.com/Finland6738/azeroth-unspoken/compare/v0.3.7...v0.3.8
[0.3.7]: https://github.com/Finland6738/azeroth-unspoken/compare/v0.3.6...v0.3.7
[0.3.6]: https://github.com/Finland6738/azeroth-unspoken/compare/v0.3.5...v0.3.6
[0.3.5]: https://github.com/Finland6738/azeroth-unspoken/compare/v0.3.4...v0.3.5
[0.3.4]: https://github.com/Finland6738/azeroth-unspoken/compare/v0.3.3...v0.3.4
[0.3.3]: https://github.com/Finland6738/azeroth-unspoken/compare/v0.3.2...v0.3.3
[0.3.2]: https://github.com/Finland6738/azeroth-unspoken/compare/v0.3.1...v0.3.2
[0.3.1]: https://github.com/Finland6738/azeroth-unspoken/compare/v0.3.0...v0.3.1
[0.3.0]: https://github.com/Finland6738/azeroth-unspoken/compare/v0.2.1...v0.3.0
[0.2.1]: https://github.com/Finland6738/azeroth-unspoken/compare/v0.2.0...v0.2.1
[0.2.0]: https://github.com/Finland6738/azeroth-unspoken/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/Finland6738/azeroth-unspoken/releases/tag/v0.1.0
