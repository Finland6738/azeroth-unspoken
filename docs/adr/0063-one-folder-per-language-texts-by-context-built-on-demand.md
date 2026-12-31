# 0063. One folder per language, its texts split by context and built on demand

- Status: Accepted (design and offline measures, step LANG-0; built in LANG-1 to LANG-4, LANG-1 and LANG-2 done on 2026-12-07, LANG-2 measured in §2 "Measured after LANG-2", LANG-3 done on 2026-12-08 and measured in §7 "Built in LANG-3", LANG-4 (docs) done on 2026-12-08; amends [ADR 0025](0025-language-and-regional-packs-loaded-on-demand.md), [ADR 0048](0048-column-store-and-regional-packs-by-area.md) and [ADR 0049](0049-compact-area-sources-and-a-change-spread-over-frames.md). **Nothing of it has run in the client**: every number below comes from lupa on one PC, and the APIs of §8 are in the dump but not proven in game)
- Date: 2026-12-07 (owner decision of 2026-12-07; tracking issue #525)

## Context

The owner decided on 2026-12-07 that each language becomes **one folder** in the client's AddOns list, shown as "Azeroth Unspoken: English", "Azeroth Unspoken: Italian", so that the player can turn a language off by unticking it. Four requests, all to be kept:

1. One folder per language holds everything of that language: phrase texts, regional texts, interface texts. The regional folders per language go.
2. Inside the folder the texts are split by context: general, class, continent, region or area, and the other contexts that exist.
3. Only what is needed is built, when it is needed: the logic of ADR 0025, 0048 and 0049 stays.
4. Those who already have the addon are told, and the old folders left on disk do not interfere.

Today (commit `c0c0131`) the download has eleven folders with a `.toc`. The base addon holds the engine, the rules and the interface strings of both languages (`Data/enUS`, `Data/itIT`); `AzerothUnspoken_enUS` and `_itIT` hold the base texts (18 files, 4.9 and 5.3 MB); `AzerothUnspoken_Kalimdor` and `_EasternKingdoms` hold the regional rules (2.8 and 2.9 MB); `AzerothUnspoken_Kalimdor_<lang>` and `AzerothUnspoken_EasternKingdoms_<lang>` hold the regional texts, one file per area (3.1 to 3.5 MB each), loaded on entering the continent. The content is **95,568 Italian texts** (variants) in **40,065 entries**.

**The constraint of the client.** A `.toc` is an addon, there are no nested addons, and a folder's files run all together in one `C_AddOns.LoadAddOn` call. The Forever API dump (`../WoW-Addons/docs/api.json`, build 70170) has `loadstring` but no `loadfile` and no `dofile`; it lists a global `require` with no signature, never tried. So with one folder per language **the client reads every file of the chosen language at login**, the regional texts of both continents included. That cannot be avoided; what can be kept is that **reading is not building** (ADR 0049: a regional file registers a source, a string, and the area is built only when the character goes there).

The plan targets 100,000-300,000 texts per language (D1 in #130). This step measures both layouts at 1×, 3× and 5× today's content before anything moves: it is the gate of the revamp.

## Decision

### 1. The gate: go

One folder per language costs more at login and nothing more once the character has entered an area; it stays acceptable up to 5× today's content **with the two guards of §4**, and without them it silences areas never visited from about 4.6× today's content. The revamp goes ahead with LANG-1, and the guards are part of LANG-1 and LANG-2, not follow-ups.

### 2. Measures (lupa, one PC; memory exact, times CPU time of the thread)

`Tests/bench_lang_folder.py` builds throwaway copies of the download outside the addon tree, in two layouts:

- **today**: the folders of the repository;
- **one folder**: the regional texts of each language moved into `AzerothUnspoken_<lang>/Regions/<Continent>/` and listed in that folder's `.toc`; the regional rules folders unchanged.

A scale of N clones every entry of the base rules, the base texts, the regional rules and the regional texts N - 1 times under a new id; a clone's variants are the original's with their words rotated (new strings for Lua, the same tokens for the codec of ADR 0049). The real addon then runs in the mock client for an orc warrior (the lines of its class and race only, ADR 0053) with Italian chosen: login with no area, the first area (Durotar, built over frames), then every one of the 39 areas with regional content, Kalimdor first. Media, the verses, the example and the 18+ pack are left out of both layouts. The policies **compact** and **protect** are bench-only patches of `Packs:Trim` that measure the guards of §4 before they are written.

`python -X utf8 Tests/bench_lang_folder.py --scales 1,3,5` at commit `c0c0131`, Italian, an orc warrior, `KEEP_KB` 32 MB, `BUDGET_MS` 4. Memory in MB after a full collection unless said otherwise; "highest during the load" is sampled every 1,000 Lua instructions with the collector running as usual.

**Without the guards** (the code of `main`):

| | 1× today | 1× one folder | 3× today | 3× one folder | 5× today | 5× one folder |
|---|---|---|---|---|---|---|
| texts per language (entries) | 95,568 (40,065) | | 286,704 (120,195) | | 477,840 (200,325) | |
| load of the language: CPU in one `LoadAddOn` call | 237 ms | 290 ms | 676 ms | 903 ms | 1,188 ms | 1,673 ms |
| bytes read in that call (of them regional) | 5.0 MB | 11.6 MB (6.5) | 15.1 MB | 34.8 MB (19.7) | 25.2 MB | 58.0 MB (32.8) |
| memory at login, no area entered | 18.2 | 24.8 | 36.7 | 56.4 | 49.5 | 82.4 |
| highest during the login load | 39.6 | 47.3 | 95.1 | 95.1 | 127.8 | 135.8 |
| after the first area (Durotar) | 25.6 | 29.0 | 56.8 | 66.9 | 92.6 | 104.0 |
| after the first area of the Eastern Kingdoms | 28.7 | 28.7 | 65.9 | 65.9 | 107.9 | 102.9 |
| highest after any change of the journey | 28.7 | 29.0 | 65.9 | 66.9 | 107.9 | 104.0 |
| frames that read folders on entering Kalimdor | 34 + 63 ms | 32 ms | 111 + 136 ms | 93 ms | 186 + 239 ms | 195 ms |
| idle sources after the first area (the bound: 32 MB) | 3.5 | 6.9 | 10.6 | 20.7 | 17.7 | 29.1 after releasing |
| **areas released before their first visit** | 0 | 0 | 0 | 0 | 0 | **10** (at the first change, in name order: Alterac Mountains, Arathi Highlands, Ashenvale, Azshara...) |

**With the guards of §4** (bench patches: idle sources encoded after login and after each change, and `Trim` never releasing an area never built):

| | 1× today | 1× one folder | 3× today | 3× one folder | 5× today | 5× one folder |
|---|---|---|---|---|---|---|
| memory at login | 18.2 | 21.6 | 36.7 | 47.8 | 49.5 | 68.3 |
| after the first area | 23.6 | 25.4 | 53.0 | 56.8 | 83.1 | 92.9 |
| highest after any change of the journey | 26.6 | 26.6 | 62.1 | 60.1 | 98.3 | 98.3 |
| idle sources after the first area | 1.4 | 3.2 | 4.7 | 10.3 | 7.9 | 17.4 |
| encoding the idle sources at login, CPU in all | — | 0.7 s | — | 2.0 s | — | 3.5 s |
| areas released before their first visit | 0 | 0 | 0 | 0 | 0 | 0 |

A frame of an ordinary change stays at 3-4 ms mean and under 12 ms at most in every run without the guards, as in ADR 0049. In the guarded runs the bench encodes in one go inside `Trim` (frames of up to 2 s): that is the bench, not the design, which spreads the encoding over frames (§4). No run logged an error in `/au debug`.

What the numbers say:

- **Login.** One folder reads the regional texts with the language: +53 ms of CPU at 1×, +227 ms at 3×, +485 ms at 5× in the one call that cannot be split, all of it during the login loading screen. Of that call, the regional files cost 79 ms at 1× (a long string is lexed, not compiled). Memory at login grows by the regional sources as written: +6.6 MB at 1×, +19.7 MB at 3×, +32.9 MB at 5×.
- **After the first area the difference is small, and it ends with the first visit to the other continent**: +3.4 MB at 1× and +10.1 MB at 3× after Durotar, the same memory as today after the first area of the Eastern Kingdoms, and within 1 MB of today at the highest point of the journey at 1× and 3×, 3.9 MB less at 5× (today's layout reads a whole continent's texts on entering it and keeps them as written until each area is built).
- **The frame that enters a continent gets lighter**: it reads only the rules folder (32 ms instead of 34 + 63 ms at 1×; 195 ms instead of 186 + 239 ms at 5×).
- **Without a guard, one folder silences areas never visited at 5×**: the regional sources read at login (32.8 MB) pass the bound before any area is built, and the first change releases the areas built least recently, never built first: ten areas of both continents, never visited, lose their lines for the session. Today's layout reaches the same defect a little later (§4).
- **With the guards, one folder costs at most what today's layout costs with the same guards** at the highest point of the journey (26.6, 60.1 and 98.3 MB), more at login (+3.4, +11.1, +18.8 MB, the encoded sources of the areas not visited yet) and nothing is released before its visit.

**Lupa is not the client.** The memory is the Lua heap of lupa's Lua 5.1 and the times are this PC's; the client has its own allocator, collector settings, string handling and file reading. The bench shows the shape of the cost and compares the two layouts on the same footing; the real login time and memory are checked with `/au prof` in game (§8).

#### Measured after LANG-2 (amendment of 2026-12-07)

LANG-2 made the class and race files sources (§5, §6) and put guard 2 in `Core/Packs.lua` (§4). `Tests/bench_lang_folder.py` now drives the real background job (`Packs.encode`) one frame at a time, after the login and after every change, outside the change; the policies `compact` and `protect` above were the bench's stand-ins for it. Measured with the same script on both sides, the same PC and the same run: **LANG-1** is `main` at `bcf3408` (one folder, guard 1, no guard 2, class and race files as `AddTexts` tables) and **LANG-2** is this step. Italian, an orc warrior, `KEEP_KB` 32 MB, `BUDGET_MS` 4; memory in MB after a full collection unless said otherwise.

| | 1× LANG-1 | 1× LANG-2 | 3× LANG-1 | 3× LANG-2 |
|---|---|---|---|---|
| load of the language: CPU in one `LoadAddOn` call | 323 ms | 307 ms | 1,020 ms | 925 ms |
| memory at login (LANG-2: once guard 2 has run) | 24.8 | **21.7** | 56.0 | **47.4** |
| memory at login before guard 2 | 24.8 | 25.0 | 56.0 | 56.1 |
| highest during the login load, collector as usual | 43.7 | 43.4 | 76.6 | 104.9 |
| the same with a full collection after each file: live / live + the garbage of one file | | | 56.2 / 85.5 | 56.3 / 85.6 |
| after the first area (Durotar) | 29.0 | **25.5** | 66.9 | **56.8** |
| highest after any change of the journey | 29.0 | **26.7** | 66.9 | **60.1** |
| idle sources after the first area; at most over the journey | 6.9; 6.9 | 3.2; 4.9 | 20.7; 20.7 | 10.3; 15.7 |
| guard 2 after the login: CPU, frames | — | 739 ms, 238 | — | 2,331 ms, 774 |
| guard 2 over the whole journey: CPU, frames, longest frame | — | 1,095 ms, 356, 4.9 ms | — | 3,384 ms, 1,156, 5.4 ms |
| a frame of a change: mean, longest | 2.9, 5.2 ms | 2.8, 5.2 ms | 3.0, 7.8 ms | 2.9, 8.4 ms |
| class and race sources let go as their file runs | — | 105 (2.2 MB) | — | 105 (6.7 MB) |
| the other language loaded without `/reload` (LANG-3): memory kept, CPU | +23.2 MB, 461 ms | +10.6 MB, 289 ms | +67.5 MB, 1,594 ms | +32.9 MB, 836 ms |
| areas released before their first visit; errors in `/au debug` | 0; 0 | 0; 0 | 0; 0 | 0; 0 |

Every rule, every text in its order and pack, and the seeded pick traces (`Tests/trace_picks.py`, every line and an orc warrior and a human mage with `--own`) are byte-identical between the two.

What the numbers say:

- **Guard 2 does what §4 expected**: at login the regional sources go from 6.5 to 3.3 MB at 1× (19.6 to 10.8 MB at 3×), and the memory after the first area and at the highest point of the journey drops by 3.5 and 2.3 MB at 1×, 10.1 and 6.8 MB at 3×. It costs 0.7 s of CPU at 1× and 2.3 s at 3× after the login, spread over 238 and 774 frames, never in combat and never during a change; its longest frame is 4.9 to 5.4 ms (the piece that passes the 4 ms budget is finished first, as in a change).
- **The class and race sources** cut the CPU of the language load a little (5% at 1×, 9% at 3×: a long string is lexed, a table is compiled). They do not change the memory once the login is over: the engine already dropped the other classes' texts (ADR 0053). The sources of the other classes and races are let go as their file runs, not at `Packs:Settle` as §6 first said: kept until the end of the login they only added to what the collector had to carry through the load (the character is known by then: `Engine:ReadOwn` runs with the first base rule, before any language folder). `Packs:Settle` lets go whatever is still kept, a safety net.
- **The highest memory during the login load is the phase of the collector**, not a cost of LANG-2. With the collector as usual, two loaders that differ only in a table and a timer give opposite answers at 3× (the bench: 76.6 against 104.9 MB; a plain loader: 99.0 against 91.0 MB), while with a full collection after each file the live memory and the live memory plus one file's garbage are the same to 0.1 MB on both sides. The highest point is reached in the regional files, the same in both. Before LANG-2 the bench read every file a second time only to count its bytes, a copy of the whole folder in the garbage of the load; that is fixed, so the "highest during the login load" row of the tables above (LANG-0) is not comparable with this one.
- **A second language loaded without `/reload` keeps half as much** (+10.6 MB instead of +23.2 MB at 1×): its class and race texts are let go as their files run, never built. The 263 ids still kept as pending tables at 1× (789 at 3×) are rules of a list of classes or races in the general files, skipped and forgotten after login: the engine fix of §7 is now worth about 0.5 MB at 1×.

### 3. What grows at login, and whether it stays acceptable

At login the client reads, in one call, every file of the language: today's base texts and, from LANG-1, the regional texts of both continents. Measured (§2): **+53 ms of CPU and +6.6 MB at today's content, +227 ms and +19.7 MB at 3×** (about the top of the plan, 287,000 texts), +485 ms and +32.9 MB at 5×. The time is spent during the login loading screen, where the client already reads every addon; the memory is the regional sources as written, which guard 2 (§4) halves in the background (+3.4 MB at 1×, +11.1 MB at 3×).

That is **acceptable**: the cost lands once, behind a loading screen, and the memory after the first area is within a few MB of today's (the same once the character has been in both continents). Two things make it smaller in LANG-2: the class and race files become sources (an orc warrior reads 44.6% of today's base texts only to drop them, §6), and the idle sources are encoded.

The real time of that call in the client is not known: `/au prof` measures it in game (§8). If it turns out long in the client, the levers are, in order: the class and race sources of LANG-2 (less to compile), then the encoding of guard 2 (less to keep), then splitting the language folder's regional texts out again, which would undo request 1 and goes back to the owner.

### 4. The `Trim` bound and what is done before it is reached

`Packs:Trim` (ADR 0049) releases, when the sources of the keys that are not built pass `Packs.KEEP_KB` (32 MB), the keys built least recently, **never built first**. With today's folders that order was meant for areas visited long ago; a regional folder was read on entering its continent, so the "never built" keys were the other areas of that continent. With one folder, every area of both continents is a never-built source from login on, so the first change of area after login can release areas the character has not visited yet: their lines would never speak in that session. That is a defect, not a trade-off.

**When it happens.** The bound is passed when the idle sources, that is the regional texts of the language as written plus the regional rules of the continents loaded, minus the area built, exceed 32 MB. Measured at today's content, the highest idle total over the journey is **6.9 MB with one folder** (6.0 MB with today's folders; the column "idle at most" of the bench at 1×) and grows with the content. So one folder passes the bound at about **4.6× today's content, about 440,000 texts per language** at today's mix of general and regional lines (today's folders at about 5.3×). The 5× run shows it: ten areas released at the first change after login. That is above the plan's 300,000, but the mix can move towards regional lines, so it is guarded now, not later.

**What is done before it happens: two guards, both in place before the content can reach the bound.**

1. **`Trim` releases only areas that were built and left** (LANG-1). A key never built is never released: its source stays until the character goes there. The bound then does what ADR 0049 meant, a limit on what *visited* areas keep. What areas never visited keep is bounded by the content itself; the check below keeps it in view. By construction no area never visited can then be released; in the bench, with guard 2 as well, none was at any scale.
2. **Idle sources are encoded in the background** (LANG-2, built: `Packs:QueueEncode`, `Packs:EncodeIdle`, measured in §2 "Measured after LANG-2"): after the language loads and after a rules folder loads, a job cuts and encodes (Core/SourceCodec.lua, ADR 0049) every source that is not built, a piece per pause, at most `BUDGET_MS` of a frame, outside combat, and only once no change of area is running; it starts once the login is over (`Packs:Settle`), so the first area of the session is built before it. It halves what areas never visited keep (6.5 to 3.3 MB of Italian regional texts at 1×) and costs 0.7 s of CPU at 1× and 2.0 s at 3×, spread over frames (about 180 and 500 frames at 4 ms). With both guards nothing never visited is released, and the bound on the areas visited is reached at about 9× today's content (3.2 MB idle per today's content after the first area, against 6.9 MB).
3. **A check, so that it never becomes a surprise** (LANG-1): `Tests/check_package.py` (or the suite) adds the bytes of every language's regional texts and the largest regional rules folder, and fails above 75% of `Packs.KEEP_KB` (24 MB; today 6.5 + 2.9 = 9.4 MB for Italian). When it fails, the bound and the guards are measured again with `/au prof` in game before the content grows further; the bound is raised only with those numbers.

### 5. The folder tree and where a new line goes

The names of the language folders do not change (`AzerothUnspoken_enUS`, `AzerothUnspoken_itIT`): a new zip extracted over the old one overwrites the right folder. Every language has the same tree and the same file names under `Texts/` (a test compares the trees); `Interface/` exists in every language but English, whose interface stays in the core as the fallback (§7). Files move with `git mv`; phrase ids do not change, so no saved data migrates.

```
AzerothUnspoken_itIT/
  AzerothUnspoken_itIT.toc     ## Title: Azeroth Unspoken: Italian, ## X-AzerothUnspoken-Language: itIT,
                               ## X-AzerothUnspoken-Language-Name: Italiano, ## LoadOnDemand: 1
  Codec.lua                    the dictionary of its texts (ADR 0049)
  Interface/                   interface strings and grammar (today AzerothUnspoken/Data/itIT/*.lua), key binding names
    Interface.lua  ArcsUI.lua  ContextUI.lua  NPCUI.lua  RelationsUI.lua  Bindings.lua
  Texts/
    General/                   Combat, Spells, Life, Social, Soul, Emotions, Memory, Relations, Context, World,
                               Situations, Monologues, Dialogues, Romance, Arcs, Exploration
    Classes/                   Warrior.lua  Priest.lua  Rogue.lua  Paladin.lua  Shaman.lua  Druid.lua  Warlock.lua
                               Hunter.lua  Mage.lua
    Races/                     Human.lua  Dwarf.lua  Gnome.lua  NightElf.lua  Orc.lua  Scourge.lua  Tauren.lua  Troll.lua
    Continents/                Kalimdor.lua  EasternKingdoms.lua   (the keys "kalimdor" and "eastern": today's
                               regional Exploration.lua)
    Dungeons/                  Kalimdor.lua  EasternKingdoms.lua   (today's regional Dungeons.lua, continent keys)
    Regions/
      Kalimdor/                one file per area, today's names: Durotar.lua, Orgrimmar.lua, Mulgore.lua ...
      EasternKingdoms/         Elwynn.lua, Stormwind.lua, DunMorogh.lua ...
```

The `.toc` lists `Codec.lua`, `Interface/`, `Texts/General/`, then the other contexts. Its `## Notes` say what the folder holds and that unticking it removes the language. Outside the core the files use `local NS = AzerothUnspoken` (a LoadOnDemand folder has its own `...`). The regional rules folders keep their names and their files.

Where a new line goes (the authoring archive and the wave templates write these paths after LANG-1):

| The rule of the line asks | Its texts go in |
|---|---|
| exactly one class of the character (`class = "WARRIOR"`), with or without a race | `Texts/Classes/<Class>.lua`, one `NS:RegisterContextTexts("class:warrior", lang, packId, [==[ ... ]==])` source per pack (LANG-2) |
| exactly one race of the character (`race = "Orc"`) and no class | `Texts/Races/<Race>.lua`, one `"race:orc"` source per pack (LANG-2) |
| a list of classes or of races, a faction, or neither | `Texts/General/<Category>.lua`, the file of its category as today |
| a regional pack whose key is an area (`durotar`, `elwynnforest`) | `Texts/Regions/<Continent>/<Area>.lua`, the file named as today |
| a regional pack whose key is a continent (`kalimdor`, `eastern`), places all over it | `Texts/Continents/<Continent>.lua` |
| a dungeon of a continent (today's regional `Dungeons.lua`) | `Texts/Dungeons/<Continent>.lua` |
| the interface, grammar (class and race names with their gender), key binding names | `Interface/` of each language but English; English in `AzerothUnspoken/Data/enUS/` |

The rules stay where they are: base rules in `AzerothUnspoken/Data/Registry*.lua`, regional rules in `AzerothUnspoken_Kalimdor` and `AzerothUnspoken_EasternKingdoms`.

### 6. Context: when it is built and when it is let go

| Context | Read from disk | Built | Let go |
|---|---|---|---|
| Interface and grammar | with the language folder, at login | when the folder loads | never (a change of language overwrites it) |
| Key binding names | with the language folder | when the folder loads (`BINDING_NAME_*`) | never |
| General | with the language folder | at login (`AddTexts`, as today) | never |
| Class | with the language folder | at login, only the character's class, where its file runs (LANG-2: a source per class and pack) | the other classes' sources, as their file runs (amended by LANG-2, §2; `Packs:Settle` lets go anything left); the character's own once built |
| Race | with the language folder | at login, only the character's race (LANG-2: a source per race and pack) | the other races' sources, as their file runs; the character's own once built |
| Continent, dungeons of a continent | with the language folder | on entering the continent | on leaving it; the source is kept (encoded) |
| Region (an area) | with the language folder | on entering the area, over frames (ADR 0049) | on leaving it; the source is kept (encoded), bound by `Trim` (§4) |

**Race: proposed, with its number.** In today's Italian base texts, 44.2% of the bytes belong to rules of one class, 16.1% to rules of one race and no class, 1.7% to rules of one faction and neither (`Tests/bench_lang_folder.py`, first lines). C0f (ADR 0053) already drops the other classes' and races' texts after reading them, so the gain of a context is what the client reads and compiles at login for nothing: **44.6% of the base texts for an orc warrior** today (the warrior has the most class lines; a mage's share is larger), of which races are about 14 points (seven races of eight at about 2% each). Race files cost nothing more than class files in LANG-2 (the same source mechanism), so they are part of the tree. **Faction is not**: 1.7% of the bytes, split in two, is not worth a context; its lines stay in `General/`.

### 7. A change of language, and the key binding names (brief section 4)

**The choice follows the folders.** The wizard, the settings and `/au language` list only the languages whose folder exists and is enabled, read with `C_AddOns.GetAddOnEnableState` or `C_AddOns.IsAddOnLoadable` through Compat; the name shown ("Italiano") is read from `## X-AzerothUnspoken-Language-Name` with `GetAddOnMetadata`, without loading the folder. Without those APIs a folder counts as enabled, and `LoadAddOn`'s reason `DISABLED` (already handled by `Packs`) catches it. A saved language whose folder is off: the first enabled one is used (English first) with **one** notice, and the saved choice is **not** rewritten, so the language comes back when the folder is ticked again. No language folder enabled: the English interface from the core, a narrator with no lines, one notice (`packs_none`, as today).

**A change of language loads the new folder at once**, outside combat (in combat it waits for `PLAYER_REGEN_ENABLED`, as the language step does today): its interface, its key binding names and its general, class and race texts register in that call, and the current area is built again in the new language by an ordinary change (§6, over frames). The narrator speaks the new language at once; ADR 0025's "the phrases follow at the next reload" ends. The previous language stays in memory until `/reload` (a folder cannot be unloaded): its regional sources are released at once (they cannot be built while another language is chosen), and the addon offers **Reload now** to free the rest, with a click, never by itself. Switching back to a language loaded in the same session uses its texts still in memory; its regional lines come back after `/reload`, which the same button offers.

Measured (§2, the folder of the other language loaded at once after the journey): **0.4 s of CPU in one frame and +11.6 MB until `/reload` at today's content** (one folder; 1.3 s and +33.2 MB at 3×). That figure needs one engine fix in LANG-3: after login `Engine:ForgetSkipped` forgets the ids of the other classes' and races' rules, so the texts of those rules in a second language are kept as pending tables (`Engine.pendingTexts`): +23.2 MB instead of +11.6 MB at 1×. The fix keeps dropping a base text whose rule was never registered for the character once the login is over (8,398 ids at 1×). Since LANG-2 the class and race files of the second language let the other classes' and races' texts go as they run, never built: the change keeps +10.6 MB at 1× (+32.9 MB at 3×) and the fix is left with the 263 ids of the rules of a list of classes or races in the general files (§2, "Measured after LANG-2"). A freeze of 0.4 s after a click in the settings or the wizard is acceptable; at 3× it is not small, and the in-game time decides whether the change waits for a loading screen instead (a decision for LANG-3 with `/au prof`).

**Key binding names.** Today they follow the client's locale (`GetLocale() == "itIT"` in `Core/Bootstrap.lua`), apart from the addon's language. From LANG-3 the core sets the English names, and each language folder sets its own `BINDING_NAME_*` from `Interface/Bindings.lua` when it loads; a change back to English sets the core's English names again. So the names follow **the language chosen in the addon** (ADR 0012), not the client: an Italian client with English chosen shows English names, an English client with Italian chosen shows Italian ones. The folder loads during the login, before the key bindings window can be opened. Whether names set by a LoadOnDemand folder after the core show in the key bindings window is unproven in game (§8).

#### Built in LANG-3 (amendment of 2026-12-08)

What the code does now (`Core/Packs.lua`, `Core/Bootstrap.lua`, `Core/Config.lua`, `Engine/PhraseRegistry.lua`):

- **The interface and grammar moved** with `git mv` from `AzerothUnspoken/Data/itIT/` to `AzerothUnspoken_itIT/Interface/` (`Interface.lua`, `ArcsUI.lua`, `ContextUI.lua`, `NPCUI.lua`, `RelationsUI.lua`, plus `Bindings.lua`), listed in that `.toc` after `Codec.lua`. English stays in `AzerothUnspoken/Data/enUS/`. `NS:L` falls back to English as before; the three grammar readers (`Core/ContextResolver.lua`, `Systems/Interlocutor.lua`, `Systems/Relationships.lua`) read `NS:Grammar(group, token)`, which falls back to English name by name. Old `Data/itIT/*.lua` left on disk by an update are not in the core's `.toc` and never run (a test runs a copy of the core with them on disk).
- **No language is named in the core but English.** `Packs.BUILTIN` lists only the two regional rules folders; a language folder of the download is any addon named `AzerothUnspoken_<xxYY>` that declares that language (`Packs:Discover`, `builtin`). Without the listing APIs the catalog tries `AzerothUnspoken_enUS` and the folder of the client's locale. The checks of `Systems/NPCAlive.lua`, `Systems/StoryArcs.lua` and `Engine/Validator.lua` that named `it` and `en` read `Packs:ContentLanguages()` (English and the language folders of the download), and the run-time fallbacks that named `it` read `NS:Localized` (the language asked, else English, else the first in code order). `Packs.RETIRED` keeps the names of the retired folders: history, not a list to extend. The tools have one list, `tools/languages.py`; `docs/ADD_A_LANGUAGE.md` is the guide.
- **The language list** (`Packs:Languages()`) is the language folders installed and ticked, read with `C_AddOns.IsAddOnLoadable(name, character, true)` and, without it, `C_AddOns.GetAddOnEnableState(name, character)` (`Packs:Enabled`, the character from `UnitName("player")`; the reasons `DEMAND_LOADED` and `MISSING` do not count as off), plus the languages registered with no folder, English first. Names come from `X-AzerothUnspoken-Language-Name` (`Packs:LanguageName`). A saved language whose folder is off: `Packs:PickLanguage` loads the first one ticked and says `packs_lang_off` once; `Config:Load` cannot keep a language not registered yet (its folder loads after it), so the choice waits in `Config.pendingLocale` and `Packs:SavedLang` puts it back as soon as the catalog has a folder for it: the saved choice is never rewritten. No language folder at all: `packs_none`, the English interface, no lines.
- **A change of language** (`Packs:OnLanguageChanged`, `Packs:SwitchLanguage`): in combat it waits (`Packs.waiting = "switch"`, after the language step and before a change of area in priority) and says so; outside combat it loads the folder in one call, lets go the regional sources of every other language in memory (`Packs:ReleaseLanguage`), queues guard 2 for the new sources, sets the key binding names and calls `Packs:Update`, which drops and builds again over frames any key built in another language. `Packs.switch` and `Packs.loadMs` give `/au packs` and `/au prof` the time of the change and of each language folder's load. `Packs:NeedsReload()` is now "more than one language in memory": the settings show **Reload now** while it holds, the end of the wizard offers the dialog, and nothing reloads without a click. Choosing "Italiano" in the wizard's first step loads the folder and the next step is Italian (a test clicks it).
- **The engine fix.** After the login (`Engine:ForgetSkipped` with no pack, the filter of ADR 0053 on) `Engine.baseClosed` is set: a text of a base pack (registered, not regional) whose id has no rule is of a rule never registered for the character, and is dropped and counted like one of `Engine.skipped` instead of waiting as a pending table. A language loaded after the login leaves no pending text (0 instead of 263 ids at 1×, 789 at 3×).
- **Key binding names.** The core sets the English names from `NS.BINDING_NAMES` at load; `Interface/Bindings.lua` registers a language's names as `bindings` of `NS:RegisterLanguage`, and `NS:ApplyBindingNames()` sets those of the language in use (at the language step, on a change, and when the folder of the language in use registers), English for a name it does not give. The `GetLocale()` branch of `Core/Bootstrap.lua` is gone.

**Measured** (`Tests/bench_lang_folder.py --scales 1,3 --policies none`, lupa, the same PC, Italian, an orc warrior, `KEEP_KB` 32 MB, `BUDGET_MS` 4; the script now drives the real change of language, `Packs:OnLanguageChanged`, then the frames of the area built again and of guard 2). The LANG-2 columns are the figures of §2, "Measured after LANG-2", from an earlier run of the same script, which timed `Packs:LoadLanguage` alone:

| | 1× LANG-2 | 1× LANG-3 | 3× LANG-2 | 3× LANG-3 |
|---|---|---|---|---|
| load of the language at login: CPU in one `LoadAddOn` call | 307 ms | 331 ms | 925 ms | 1,008 ms |
| memory at login, after guard 2; highest of the journey | 21.7; 26.7 | 21.8; 26.7 | 47.4; 60.1 | 47.4; 60.1 |
| change of language: the folder's `LoadAddOn` | 289 ms | 310 ms | 836 ms | 896 ms |
| change of language: the frame of the click (load, release, first step of the change) | — | 314 ms | — | 900 ms |
| the area built again in the new language: frames, CPU, longest frame | — | 25, 56 ms, 3.7 ms | — | 104, 237 ms, 7.0 ms |
| guard 2 on the new language's regional sources: CPU, frames | — | 798 ms, 360 | — | 2,354 ms, 1,095 |
| memory kept by the change until `/reload` | +10.6 MB | **+4.6 MB** | +32.9 MB | **+12.3 MB** |
| of it, regional sources of the previous language let go | — | 3.3 MB | — | 10.8 MB |
| texts of other classes and races left waiting | 263 ids | **0** | 789 ids | **0** |
| areas released before their first visit; errors in `/au debug` | 0; 0 | 0; 0 | 0; 0 | 0; 0 |

The language load at login grows by 24 ms at 1× and 83 ms at 3× (8%): the interface files now in the folder (about 0.1 MB), and the variation between runs on a PC that other work shared. The change keeps less than half of what LANG-2 measured: the previous language's regional sources are let go, guard 2 encodes the new ones, and the engine fix drops the texts of other classes and races. Rules, texts and seeded pick traces are unchanged (`Tests/trace_picks.py`).

**Decision: the change of language does not wait for a loading screen.** It happens on a click (the settings, the wizard) or a command, outside combat, where a short pause is expected, and the wizard must show its next step in the language just chosen; a loading screen comes only with a boat, a portal, an instance or a hearthstone, so waiting for one would leave the interface in the old language for an unknown time. The cost is 0.31 s of CPU in lupa at today's content and 0.90 s at three times it, in one frame, then the area is built over frames as in any change. **The real figure is checked in game with `/au prof`** ("Last change of language: ... ms in one call", and the time of each language folder's load at login; `/au packs` shows it too): if it passes about one second at the content of the time, waiting for the next loading screen (the interface following then) goes back to the owner with that number.

**Deviations from the text above:**

- The key binding names are registered by the folder as data (`bindings` of `RegisterLanguage`) and set by the core for the language in use, instead of each folder setting `BINDING_NAME_*` when it loads: a folder still in memory after a change back would otherwise keep its names, and switching back to a language loaded earlier would not set them again.
- The engine fix drops the texts of a base pack whose rule is missing once the login is over (`Engine.baseClosed`) instead of keeping the 8,398 skipped ids; the effect is the one asked, with no list kept.
- Without the listing APIs the catalog finds the English folder and the client's locale's folder by name (the ADR only said what happens without the enable-state APIs): a saved language of a third folder is then not found, and English is used.
- The core's data files keep a few texts inline by language (the answers of the dialogues, the flirts, vocabulary, frames, relationship labels): they read the language in use, else English (`NS:Localized`). A new language adds a folder and one line in `tools/languages.py`; its translations of those inline texts are content of the core, listed by the validator (`docs/ADD_A_LANGUAGE.md`).
- The end of the wizard offers the reload dialog when a previous language stays in memory; a change in the settings or with `/au language` prints a line and the settings show the button, with no dialog each time.

### 8. What changes against ADR 0025 and decision D4 of #130

D4: "One download, several folders, fully automatic after setup. Only the language chosen by the user is loaded, never the others. Regional packs are loaded and swapped automatically when the player changes zone, with no user action."

- **Kept:** one download; several folders (eleven become seven); only the chosen language is read; regional content built and dropped by area with no user action; races, classes, weather and situations are conditions or contexts inside the loaded content, never a pack to choose.
- **Changed:** the regional texts are read at login with the language instead of on entering a continent (ADR 0025 item 4, ADR 0048 §2.3 for the download's texts, ADR 0049 §4); the interface of every language but English leaves the core (ADR 0025 item 1); a change of language takes effect at once and the reload only frees memory (ADR 0025 item 3); the language list follows the enabled folders, and turning a language off is done in the client's AddOns list, where the player already turns addons on and off (new). The external pack format (`AzerothUnspoken/PACK_FORMAT.md`) does not change: a folder that declares a language and a region keeps working.
- **Retired folders** (`AzerothUnspoken_Kalimdor_enUS`, `_Kalimdor_itIT`, `_EasternKingdoms_enUS`, `_EasternKingdoms_itIT`): the core keeps a list of their names; `Packs:Discover` skips them even though they declare a language and a region, and they are never loaded (their texts would register twice). If one is on disk (`C_AddOns.DoesAddOnExist`) the addon says so once per version, in the chat and in the packs section of the settings: which folders can be deleted, and that they do no harm if they stay. It never calls `C_AddOns.DisableAddOn`: the AddOns list is the player's. The old `AzerothUnspoken/Data/itIT/*.lua` left on disk are not in the `.toc` and never load. A new core with a language folder of the old layout says "update every folder together" and raises no Lua error. `tools/install_addon.py` deletes the retired folders from the target with a message; the changelog, the release notes, the README and the wiki tell those who update to delete every `AzerothUnspoken*` folder and extract the new zip.

**Untested in the client** (in the dump, never tried in game; each goes through Compat and degrades):

| API or behaviour | Use here | Without it |
|---|---|---|
| `C_AddOns.DoesAddOnExist(name)` | a retired folder on disk | no notice; the folder is skipped anyway |
| `C_AddOns.GetAddOnEnableState(name, character)` | the language list follows the ticked folders (used when `IsAddOnLoadable` is missing; a number above 0 is ticked; LANG-3) | every folder counts as enabled; `LoadAddOn` reports `DISABLED` |
| `C_AddOns.IsAddOnLoadable(name, character, demandLoaded)` | the same, and the reason (`DEMAND_LOADED` and `MISSING` do not count as off; the character from `UnitName("player")`; LANG-3) | as above |
| `C_AddOns.GetAddOnMetadata(name, "X-AzerothUnspoken-Language-Name")` | the language's name without loading it | the short code's built-in name |
| `require` (a global in the dump, no signature) | **not used**: no evidence it reads a file; never counted on | — |
| `loadfile`, `dofile` | not in the dump: not available | — |
| `C_AddOns.LoadAddOn`, `IsAddOnLoaded`, `GetNumAddOns`, `GetAddOnInfo` | as since ADR 0025 (#82) | as since ADR 0025 |
| a folder's files all read in one `LoadAddOn` call, the time of that call at login | the cost of §3 | — |
| `BINDING_NAME_*` set by a LoadOnDemand folder after the core | key binding names in the chosen language | the core's English names |
| `BINDING_NAME_*` changed during the session (a change of language), with the key bindings window open or opened later | the names follow the change | the names of the login until `/reload` |
| `C_AddOns.LoadAddOn` of a language folder after the login, outside a loading screen | a change of language without `/reload`: its time (`/au prof`, §7) | — |

They are in the `in-game` issue of LANG-4, #530, with the real login time and memory (`/au prof`), a folder with a disabled dependency, the ticked and unticked states, and the retired folders left on disk.

### 9. The plan: LANG-1 to LANG-4

One session and one pull request per step; `main` works and the whole suite passes between steps; the parent session merges.

| Step | Content | Model / effort, and why |
|---|---|---|
| LANG-1 | The move with `git mv`: the regional texts into `Texts/Regions`, `Texts/Continents`, `Texts/Dungeons` of each language, the base texts into `Texts/General` and `Texts/Classes` (one file per class, split by the rule of §5, still built at login), `Texts/Races`; the `.toc` titles, notes and `X-AzerothUnspoken-Language-Name`; `Packs.BUILTIN` without the retired folders, the retired list and its notice; **guard 1** of §4; the check of the sources read at login; `tools/package_release.py`, `tools/install_addon.py`, `Tests/check_package.py`, the archive's paths (`tools/archive/packfiles.py`), `docs/content/WAVES.md` and the wave templates; tests (the trees of the languages compared, no text registered twice with the retired folders on disk) | Sonnet · high: mostly mechanical moves and path changes in many files, where care matters more than design; the rules it applies are written here |
| LANG-2 | Built on demand inside the folder: class and race files register sources (`RegisterRegionalTexts` with context keys, or a sibling), the character's own built at login and the others released at `Packs:Settle`; **guard 2** of §4 (idle sources encoded in the background, over frames, outside combat, after the area change); the validator knows what is not built; `/au packs` shows the built contexts; a test that after login only the general texts, the character's class and race and its area are built | Opus · high: engine work on the selection's inputs, staging and memory, where the picks must stay byte-identical (`Tests/trace_picks.py`). **Done on 2026-12-07**: a sibling, `NS:RegisterContextTexts`; the other classes and races let go as their file runs (§2, "Measured after LANG-2"); `Packs:CheckContexts` for the validator (`contextNotBuilt`, `contextNotOwn`) |
| LANG-3 | Interface and grammar into each language folder but English; `NS:L` and the grammar readers (`Core/ContextResolver.lua`, `Systems/Interlocutor.lua`, `Systems/Relationships.lua`) with English as the fallback; the language list from the enabled folders; the change of language of §7, with the engine fix it needs; key binding names; no list of languages left in the core (`Packs.BUILTIN`, `Systems/NPCAlive.lua`, `Systems/StoryArcs.lua`, `Engine/Validator.lua`, `Core/Bootstrap.lua`); the guide "add a language" | Opus · high (the brief proposed medium): the change of language without `/reload` touches the engine's dropped texts and the build of the current area, and three systems read the grammar. **Done on 2026-12-08** (§7, "Built in LANG-3"): `NS:Grammar`, `NS:Localized`, `NS:ApplyBindingNames`; `Packs:Languages`, `Enabled`, `LanguageName`, `SwitchLanguage`, `ReleaseLanguage`, `ContentLanguages`; `Engine.baseClosed`; `tools/languages.py` and [docs/ADD_A_LANGUAGE.md](../ADD_A_LANGUAGE.md); the change does not wait for a loading screen |
| LANG-4 | Wiki (`Installation-and-Updating`, `Languages`, `Troubleshooting`, `Phrase-Packs`), mockups, README, CHANGELOG, the upgrade notes, an `in-game` issue with the list of §8 | Sonnet · medium: writing and screenshots of what is built |

## Alternatives considered

- **Keep today's folders** (no revamp). The cheapest at login, but a language is three folders in the AddOns list (its base texts and its two regional texts folders), its interface is in the core, and turning it off means unticking three entries; the owner asked for one.
- **One language folder plus one regional texts folder per language** (`AzerothUnspoken_itIT` and `AzerothUnspoken_itIT_Regions`, loaded on entering a continent). It keeps today's login cost, but a language is two entries again, and unticking one leaves the other half: against request 1.
- **Pre-encoded text files** (the sources written by the exporter in the codec's form, ADR 0049 "a packed file"). The same memory as guard 2 with no work at run time, but the files of the download would be unreadable in a diff and in review; the owner asked for no such form without a written decision, and the measures do not need it: guard 2 encodes at run time in the background.
- **Loading files on demand with `require`.** It is in the dump as a global, with no signature and no evidence that it reads a file from an addon folder; `loadfile` and `dofile` are absent. Not counted on; if a probe in game ever shows it reads a file, a context could stay on disk until needed, and that would be a new ADR.
- **`Trim` with a larger bound** instead of guard 1. It moves the threshold but keeps the defect: an area never visited would still be released first once the bound is passed.
- **A faction context.** 1.7% of the base texts (§6): not worth a context.
- **Building the phrases of a new language only after `/reload`** (ADR 0025 item 3, kept). The folder has to be loaded anyway for its interface, and loading it registers its texts: refusing them would only make the narrator speak the old language next to a new interface.

## Consequences

- Positive: a language is one entry in the AddOns list, and unticking it removes its phrases, regional texts and interface; the texts are split by context with the same tree in every language, so a new language is a new folder and a row in the tools; after login only the general texts, the character's class and race and its area are built; the first frame of a new continent gets lighter (no texts folder to read); a change of language takes effect at once.
- Negative or costs:
  - The login reads every regional text of the language in one call: +53 ms of CPU and +6.6 MB at today's content, +227 ms and +19.7 MB at 3× (in lupa); guard 2 halves the memory.
  - The bound of `Trim` now protects only what was visited; the memory of the areas never visited is bounded by the content itself, encoded (§4).
  - Four retired folders stay on the disks of those who update until they delete them; the addon tells them and never loads them.
  - Key binding names follow the addon's language instead of the client's: a visible change for an Italian client with English chosen.
  - Nothing here has run in the client (§8).

## Update: guard 2 is a job of AzerothLib-Jobs (step U2, 2026-12-31)

[ADR 0069](0069-the-port-to-azeroth-lib-takes-jobs-and-store-only.md) replaces the scheduler that ran guard 2 (§4). The background encoding is now a job of `AzerothLib-Jobs-1.0` with a lower priority than a change of area. When it runs has not changed: after `Packs:Settle`, outside combat, after the change. The 4 ms of a frame are shared with the other addons that use *Jobs*. The measures above are those of the old scheduler.

## References

- Issue #525 (tracking), #130 (D1, D3, D4), #82 (API probes), #138 (memory at scale); the review issues that touch the same files: #335, #391, #399, #484 (not fixed here).
- [ADR 0012](0012-languages-chosen-by-user.md), [ADR 0025](0025-language-and-regional-packs-loaded-on-demand.md), [ADR 0048](0048-column-store-and-regional-packs-by-area.md), [ADR 0049](0049-compact-area-sources-and-a-change-spread-over-frames.md), [ADR 0053](0053-lines-of-the-character-only.md).
- `Tests/bench_lang_folder.py` (this ADR's measures), `Tests/bench_packs.py`, `Tests/bench_scale.py`; `Core/Packs.lua` (`StartLanguage`, `Discover`, `BUILTIN`, `Trim`, `Compact`, `Settle`), `Engine/PhraseRegistry.lua` (`AddTexts`, `ForgetSkipped`), `Core/Bootstrap.lua` (key binding names).
