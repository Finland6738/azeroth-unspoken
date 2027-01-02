# The refactor of the inner code

***Open: CODE-1 to CODE-4 are done, the other steps are not started.*** Written on 2027-01-01 against `main` at `1dc77d7`, at the owner's request. It is a proposal: it comes from reading and measuring the code on the computer. Nothing was tried in the game. What CODE-1 measured again is in [its own section](#what-code-1-gave), with the corrections to the numbers below.

**Goal:** the code of `Core/`, `Engine/` and `Systems/` is easier to read, to test and to extend, and the player notices nothing. The interface is not here: it has [its own plan, with azeroth-kit](roadmap-kit.md).

**Exit criterion:** every step below is ticked or given up with a reason, the same sessions played before and after give the same lines and the same saved files, and no pick costs more.

## What is good already, and stays

The code was not built without a design. These patterns are in place and work, so no step touches them:

| Pattern | Where |
|---|---|
| Observer: one bus, uniform envelopes, a failing handler does not stop the others | `Core/EventBus.lua` ([ADR 0014](adr/0014-normalized-event-bus-and-isolated-modules.md)) |
| Strategy: a system adds a factor of the weight, a rhythm or a guard without touching the engine | `SetWeightHook`, `SetRhythm`, `SetEventGuard` |
| Adapter: every doubtful call to the client goes through one place | `Core/Compat.lua` ([ADR 0005](adr/0005-compat-secret-values-and-defensive-events.md)) |
| Registry: phrases, events, vocabulary and places are data that packs register | `Engine/PhraseRegistry.lua`, `NS:Register…` |
| Gateway: one door to the chat, and the Director alone decides when to speak | `Integration/ChatGateway.lua`, `Systems/Director.lua` |
| Command table for `/au` | `UI/Commands.lua` |

Nor did the search find a module that touches the private members (`X._name`) of another one.

## What is wrong

Measured on 2027-01-01. Lines include comments.

| # | Problem | Evidence | Why it matters |
|---|---|---|---|
| 1 | **One file does a dozen jobs** | `Systems/Relationships.lua` has 5,845 lines and 345 functions: keys and names, saved data, conversion of names, NPC levels, promises, towns, favours and nicknames, players, identity by GUID, proximity, the shared list, the context of the lines, texts and export, commands | It is the second most changed file of these folders (37 commits; `Core/Config.lua` has 57). A change to favours is made beside the code that saves everybody's data |
| 2 | **Parts of it are attached by hand** | `Hostility`, `Companion` and `Romance` add functions to the same table. `Hostility` replaces `R.OnInit` with its own version that calls the old one. The main file asks `if self.RomanceContext then…`, `R.CleanFoe and R.CleanFoe(…)` in sixteen places | A new part must be added in four or five places of the main file, and a forgotten one is silent |
| 3 | **One function of 757 lines** | `Validator:Run` in `Engine/Validator.lua`. The next longest in these folders is `R:RegisterData`, 260, in the file of problem 1 | A new check is added in the middle of a loop, and none can be tested alone |
| 4 | **The engine knows the systems** | `Engine/Validator.lua` names seven of them (World, LivingMemory, Romance, Relationships, Director, NPCAlive, StoryArcs), `Engine/RuleEngine.lua` three, `Engine/PhraseRegistry.lua` one (Personality) | The engine should not know who uses it ([ADR 0001](adr/0001-engine-and-narrative-database-separated.md) asks it for the texts; the same reason holds here) |
| 5 | **The same gate written seven times** | "May the private narrator show a notice now?" is in Companion, Nemesis, Romance, StoryArcs and three times in Relationships. They differ: the copies in Companion and Nemesis do not look at a fight or at a full-screen window | A new rule of the narrator must be written seven times. The difference may be meant or forgotten: nothing says which. **Solved by [CODE-3](#what-code-3-gave)**: one gate, and the owner decided that the two are like the others |
| 6 | **Systems call the windows** | 14 direct calls of `JournalFrame:Refresh`, `ProfileFrame:Refresh` and `RelationsFrame:Refresh` in four systems | The logic must know which windows exist. `Config:Changed` already solves it for the settings: the windows listen. **Solved by [CODE-4](#what-code-4-gave)**: they listen here too |
| 7 | **Small helpers copied** | `IsNumber` in 10 files, `EMPTY` in 11, `Clamp` in 5. `Now` is in 11 files with **two meanings**: the date (`time`) in six, the clock of the session (`GetTime`) in five | Copying a line from one file to another can compare a date with a session clock, and no error appears |

## What is left alone, and why

- **The pick of a line** (`Engine:PickOwn`, `Engine/WeightedSelector.lua`). It is long (186 lines) because it is the hot path, with limits on its cost ([ADR 0052](adr/0052-a-bounded-pick.md), [ADR 0057](adr/0057-a-pick-that-does-not-grow-with-its-pools.md)). Cutting it into small calls costs at every line and brings nothing.
- **`PhraseRegistry` and `Packs`**. Large, but one job each: the column store, and the loading of folders. Their shape was chosen for memory.
- **`NS:BuildContext`**. 99 lines in a fixed order, and the order has reasons (the place before the memory, for one). A list of providers would hide them.
- **`StoryArcs`, `Romance`, `LivingMemory`, `ChatGateway`, `Config`**. Long, but each about one thing. To look at again when a feature changes them.
- **No framework.** No class library, no container of dependencies, no second event bus. Plain tables and functions are the custom of Lua 5.1, cost nothing at run time, and every reader of an addon knows them.

## Rules

1. One step, one session, one pull request, with the [rules of the roadmap](../ROADMAP.md#rules-for-every-step-session). No other code step is open meanwhile.
2. **The same behaviour.** No feature, no fix, no new text in these pull requests. What looks like a bug is written down and fixed apart.
3. **The same names.** The functions of a module keep their name and their table, so the other modules, the tests (27 of the 65 Lua test files use the relationships) and the external packs do not change. Code moves; it is not rewritten on the way.
4. **The same saved data**: no new version, and 0.3.9 can still read the files.
5. **Proved, not believed.** Before a step is merged, the comparison of CODE-1 gives no difference, and the cost of a pick and the memory are written before and after.
6. New files go in the `.toc` in the right order. So the player who updates must restart the game: the release notes say it once.

## The steps

Model and effort are proposals, looked at again when a step opens.

| | Step | What it does | Pattern | Use / risk | Model / effort |
|---|---|---|---|---|---|
| [x] | **CODE-1 The safety net** (2027-01-01) | Why `TestNemesis` always failed and `TestWorld.lua:499` now and then, and the two tests repaired; `Tests/compare_versions.py`, which plays the same sessions on two versions and compares them; `Tests/check_layers.py`, which counts who uses whom, the largest files and functions and the copies, with today's exceptions in a file whose numbers only go down. [What it gave](#what-code-1-gave). No file of the addon changed | characterization tests, layer check | high / low | Opus · high |
| [x] | **CODE-2 Common helpers** (2027-01-02) | `Core/Util.lua` with the helpers of problem 7, each file keeping a local name for speed. The two clocks get two names, one for the date and one for the session. [What it gave](#what-code-2-gave) | – | medium / low | Sonnet · medium |
| [x] | **CODE-3 One gate for the notices** (2027-01-02) | `Systems/Notices.lua` asks whether the private narrator may speak, and shows the notice. The rule is the same for everyone: no full-screen window, no fight. Only the level notice, held during a fight by its caller, does not ask about it. [What it gave](#what-code-3-gave) | Facade | high / low | Opus · medium |
| [x] | **CODE-4 Windows listen** (2027-01-02) | The systems say "the journal changed", "the relationships changed", "the soul changed"; the windows that are interested listen, as for the settings. The engine's one call to Personality (a new culture was registered) goes the same way. Opening a window from a command stays a call. [What it gave](#what-code-4-gave) | Observer | medium / low | Opus · medium |
| [ ] | **CODE-5 Parts of the relationships** | A part (hostility, companion, romance, and those of the next steps) registers itself with what it has: start, cleaning of its data, context of the place, context of the person. The main file goes through the list in a fixed order. Each part also reads its own numbers from `Data/Relationships.lua`, so `R:RegisterData` gets shorter as the parts move. The replaced `OnInit` and the `if self.X` go away | Plug-in registry | high / medium | Opus · high |
| [ ] | **CODE-6 Relationships, what is at the edge** | To files of their own, in `Systems/Relationships/`: texts and export, commands (a table of words and functions in place of one function of 216 lines), proximity, identity by GUID, the shared list | single responsibility, Command | high / low | Opus · medium |
| [ ] | **CODE-7 Relationships, the stories** | Promises and oaths; towns, titles and rivals; favours and nicknames; levels and the slow romance: one file each, as parts of CODE-5 | single responsibility | high / medium | Opus · high |
| [ ] | **CODE-8 Relationships, the data** | Shape, cleaning, migration and conversion of names in one file that touches nothing else. What is left in the main file: axes, labels, records, the context and the weight. It is the riskiest step, so it comes when the others have proved the net | Repository | high / **high** | Opus · high |
| [ ] | **CODE-9 The validator as a list of checks** | `Validator:Run` becomes a loop over small named checks. The systems register the checks that are about them, and the engine stops naming them; `RuleEngine` gets its three closed lists the same way. Same messages, same order | Chain of checks, dependency inversion | medium / medium | Opus · high |

**What the nine steps give at the end:** no file of the relationships above about 900 lines, no function above about 150 but the pick of a line, one gate for the notices, no system that calls a window to refresh it, an engine that names no system. These are aims, not measures: each step writes what it really got.

**Why the large file can be cut.** Of its 120 local names at the top of the file, 69 are used only in their own section. 43 are used in more than one, and the most used of these are the module itself and the helpers that CODE-2 moves out (`IsNumber`, `Now`, `EMPTY`, `Clamp`). About thirty are left, most of them used by two or three sections: they become the small private interface between the parts.

**Order.** 1 first, always. 2, 3 and 4 are small and independent. 5 before 6, 7 and 8. 9 can be done at any time after 1. If only some are wanted, the best for their cost are **1, 3, 5 and 6**.

## What CODE-1 gave

**The two tests.** The addon was right and the tests were wrong. Both looked for a name (the nemesis, the inn) in the one line that came out, picked at random. Since wave W15 ([#273](https://github.com/Finland6738/azeroth-unspoken/pull/273)) some good lines leave the name out: 5 of the 16 that can open the story of a nemesis never say it, and 15 of the 77 that can greet that inn. So the test passed or failed by luck. The random numbers belong to the process, not to the test, so the luck depended on the tests run before. With the seed set before the scene, the test of the nemesis passed with 45 seeds of 80 and that of the inn with 43. Now `T.names` (in `Tests/MockWoWAPI.lua`) checks the line that came out against the variant picked, then **every** variant with the placeholder that could have come out there, in both languages. It is stricter than before and needs no luck. Three places of `TestCompanion` had the same weakness and use it too.

**The comparison** (`Tests/compare_versions.py`; how to use it is in [CONTRIBUTING](../CONTRIBUTING.md#6-tests)). Twenty-five sessions with 3,076 moves: two factions, two languages, new characters, several characters of one account, saved files of old releases, damaged ones, ones over every limit and ones of a newer version, and packs wrong on purpose. Nothing is left to chance: the seed, the clock and the order of `pairs` are the tool's own, and the working copy against its own commit gives no difference, run after run. Five more sessions are in the longer mode (`--long`). One comparison costs about 120 seconds of processor time for each version, in two processes; the record of a commit is kept, so the next comparisons with it play only the working copy.

**For CODE-3, the gates of the narrator.** Four sessions (`gates-*`) make each notice fall due in every state a gate may ask about: free, in a fight, under a full screen (a cinematic, a scene, and the two frames of `INVASIVE_FRAMES`, `CinematicFrame` and `MovieFrame`), paused, at intensity 0, with the private narrator off. What the seven copies did before CODE-3, seen in the records:

| Copy | What it says | In a cinematic | In a fight | Paused, intensity 0, narrator off |
|---|---|---|---|---|
| Companion | laments, letters | **said** | **said** | lost |
| Nemesis | the song of a fall | **said** | waits for the end | lost |
| Romance | jealousy, the end | lost | lost | lost |
| StoryArcs | a story waits, a choice to make | lost | lost | lost |
| Relationships, level | a new level | lost | held, said after it | lost |
| Relationships, vow | the private vow | lost (the journal keeps it) | lost (the journal keeps it) | lost (the journal keeps it) |
| Relationships, `NarratorFree` | promises, favours, nicknames | lost; a favour is not asked | lost; a favour is not asked | lost; a favour is not asked |

**For CODE-4, the redraws.** `redraws` and `redraws-stories` change each thing with its window open and read the words after it, then again with the window closed.

**For CODE-7, what is allowed only so often.** `allowances` goes over each limit: four notices of a level in a session, three held in a fight and one for each person, two favours asked in a session and three open. It also turns off the switches of the levels, the nicknames and the eternal grudge; `switched-off` does it for the others.

**The proof.** One change at a time in a copy of the addon: every question taken from a gate or added to it, every one of the 16 redraws taken away, 33 conditions of what CODE-5 to CODE-9 move, and the sixteen changes of the first round. All are found but these, where nothing can be seen:

- a fight asked by the gate of the **level notice** or by the one of **Nemesis**: who calls them already waits for the end of the fight, so the gate never runs in one;
- the redraw after `/au stories on` and `off`, one of the nine places that share the one redraw of `StoryArcs`: no word of the page says whether the stories are on. The shared redraw and the other eight are found;
- a question asked in two places, with only one of them taken away: the setting `npcAuto` in `R:Hostility`, the switch and the quota of the level notices, the switch of the nicknames. For the last three, both taken away together are found.

`--coverage` counts the functions entered and the conditions (each part of an `and`, an `or`, a `not`, an `if`) that were both true and false in some session:

| File | Functions entered | Conditions both true and false |
|---|---|---|
| `Systems/Relationships.lua` | 342 of 345 | 885 of 2,050 |
| `Systems/Hostility.lua` | 61 of 61 | 144 of 339 |
| `Systems/Companion.lua` | 77 of 79 | 121 of 316 |
| `Systems/Romance.lua` | 94 of 97 | 253 of 603 |
| `Systems/Nemesis.lua` | 37 of 38 | 38 of 152 |
| `Systems/StoryArcs.lua` | 112 of 115 | 271 of 682 |
| `Systems/LivingMemory.lua` | 81 of 83 | 175 of 494 |
| `Systems/Personality.lua` | 37 of 43 | 74 of 240 |
| `Systems/Emotion.lua` | 20 of 21 | 48 of 122 |
| `Engine/Validator.lua` | 54 of 54 | 331 of 556 |
| `Engine/RuleEngine.lua` | 116 of 116 | 178 of 313 |
| **in all** | **1,031 of 1,052** | **2,518 of 5,867** |

A function entered is not a function tried in every case, and a condition is the measure of it. Of the 3,349 conditions that were always the same, most are guards against what cannot come (a value of the wrong type after the cleaning, a number of the addon's own data out of range, a part of the addon not loaded, something the client hides). `--conditions` lists them all: **read the lines of the piece that moves before moving it.** What is left and is not a guard:

- **CODE-6**: a player seen by proximity with the consent for other people's Total RP 3 profiles, or just after the option goes off; a GUID that changes too often to be trusted; "do not ask again" answered to a question about an identity; the commands of the shared list with the sharing off, that list over its limit or written by a newer version;
- **CODE-7**: a promise made to one person and handed in to **another**; a city that recalls a broken oath when the notice cannot be shown; a favour when none fits, or to rest in a place without a name; a vow whose person is excluded from romance or no longer fits the label;
- **the parts that CODE-5 registers**: in the companion, more griefs than a session allows, a pet's death on a flight path; in the romance, two flirts within the same hours, more flirts than a talk allows, refusals in a row, a beloved not close enough to be jealous; in the nemesis, one killed by the pet, one met again after the pause;
- **CODE-9**: verses over the reading limit when recalled, a stanza out of its metre, a brace left open, and the last ranges of UTF-8;
- **not moved by any step**: stories in a raid or a battleground and a line owed for too long, the journal with only its memories erased, and most of the ironic soul.

The 21 functions never entered:

- **nobody calls it in the addon**: `R.ForgetOwnRealm`, `R:AdjustAxis`, `R:ShareArmed` (the three left of the relationships), `Personality:IsNeutral`, `Personality:ExcludedBy`, `SA:State`, which only the tests use, and `Ro:Status`, which not even a test calls. To remove, or to give a caller, apart from the refactor;
- **they report data written wrong inside the addon** (a flirt, an emotion): `TestRomance` and `TestEmotion` look at those;
- **guards of events that only the addon starts**: the lament, the song of the nemesis, the inner voice of a romance;
- **moments not played**: the journal's words for the bond of a pet, more memories or more waiting stories than are kept, a journal and a soul of the very first shape, the old consent of Total RP 3, an ironic soul, the conditions `soul` and `arcDone`.

It does not see what the windows look like (only their words and the names of their icons), the sounds, the time and the memory: the benches do that. It plays the simulated client, not the game. And since it puts `pairs` in order, a change that only moves the order of a `pairs` loop is not seen: read those by eye.

**The check of the layers** (`Tests/check_layers.py`, in both suites, 4 seconds). Its first numbers, in `Tests/layer_exceptions.json`:

| What | Today | Step that lowers it |
|---|---|---|
| names of a folder above, in `Core` | 87 in 10 files, 46 of them `Packs.lua` naming the engine | – |
| names of a folder above, in `Engine` | 37 in 5 files | 4, 9 |
| names of the interface, in `Systems` and `Integration` | 113 in 12 files | 3, 4 |
| a system that redraws a window | 16 | 4 |
| a function of a module replaced by another file | 1 (`R.OnInit`) | 5 |
| "is this part there?" in `Relationships.lua` | 21 | 5 |
| files above 900 lines | 14, the largest 5,845 | 5 to 9 |
| functions above 150 lines | 4: 757, 260, 216, 186 | 5, 6, 9 |
| copies of `IsNumber`, `EMPTY`, `Clamp` | 10, 11, 5 | 2 |
| `Now` as the date, as the clock of the session | 6, 5 | 2 |
| copies of the narrator's gate | 7 | 3 |

**Corrections to the table of the problems.** The measures were right but for these:

- problem 2: the main file asks "is this part there?" **21** times, not sixteen;
- problem 4: the engine names the systems in **five** files, not three. `NarrativeDirector.lua` and `Pacing.lua` read the chances, the cooldowns and the exceptional events of `Systems/Triggers.lua`. CODE-9 does not plan for them;
- problem 5: the copy of the **level notice** does not look at a fight either, and there it is meant: its caller holds the notice until the fight is over. CODE-3 must keep it. The songs of a nemesis are like it: who sings them waits for the end of the fight;
- problem 6: two more calls, `Narrator:Refresh`, in `Director.lua` and `ChatGateway.lua`.

**Found on the way, to fix apart** (seen in the simulated client only):

- `/au debug full` writes the address of a table (`table: 000001D1…`) for a setting repaired because it held a table. Cosmetic;
- after going to the other language and back in the same session, `/au validate full` lists thousands of lines of the region (Orgrimmar, Durotar) as having no text. Before the change of language it lists none. The cause was not looked for.

## What CODE-2 gave

`Core/Util.lua` (`NS.Util`, in the `.toc` right after `Bootstrap.lua`) holds `IsNumber`, `Clamp`, `EpochNow` (the date, `time()`), `SessionNow` (the clock of the session, `GetTime()`), `ClipBytes` and `EMPTY`. The two clocks read their global at each call, as before, because the tests replace it. Each of the 19 files that changed keeps a local name (`local IsNumber = NS.Util.IsNumber`), so a call costs what it cost and the diff is one line for each copy. Public names stay: `LM.Now`, `SA.Now`, `Engine.Finite`.

**What went.**

| Copy | Files | How |
|---|---|---|
| `IsNumber` | 10 (Companion, Emotion, Hostility, Interlocutor, LivingMemory, Nemesis, NPCAlive, Relationships, Romance, StoryArcs) | One function. The two ways of writing it (`~= math.huge` and `> -math.huge`) give the same answer for every value: NaN fails `v == v`, and each infinity is on the wrong side of both forms |
| `Finite` (the same function under another name) | 3 (PhraseRegistry, WeightedSelector, World) | `local Finite = NS.Util.IsNumber`. The `Finite` of `Probe` returns the number or nil, so it stays |
| `Clamp` | 5 (Hostility, LivingMemory, Relationships, Romance, StoryArcs) | As written, `math.max(lo, math.min(hi, v))` |
| `Now` as the date | 6 (Companion, Hostility, LivingMemory, Relationships, Romance, StoryArcs) | `EpochNow` |
| `Now` as the clock of the session | 5 (Diagnostics, Probe, ProbeCombat, Profiler, Emotion) | `SessionNow` |
| `Clock` (the clock of the session, under another name) | 3 (Companion, Hostility, Nemesis) | `SessionNow` |
| `Clip` (cut at a byte count, whole UTF-8 characters) | 2 (LivingMemory, Relationships) | `ClipBytes`, the same body, compared by machine. The `Clip` of `ChatGateway` cuts to 255 and adds "...", so it stays |
| `EMPTY` | 6 of 11 (TemplateRenderer, WeightedSelector, Companion, Hostility, NPCAlive, Romance), and the `EMPTY_SUB` of RuleEngine; the one of `Nemesis` was never used and is gone | `NS.Util.EMPTY` |

**What stayed, and why.**

- `EMPTY` in **Relationships, Interlocutor, Place and StoryArcs**. Each hands it to someone else: `ctx.relTraits`, `ctx.relFeelings` and `ctx.otherTraits` are fields of the context that every condition, and the hooks a pack may register, can reach; `Place.Traits` and `SA:Text` are returned by public functions. Nothing writes into any of them today (every use in the addon reads), but that is not proved for a pack's hook, so one shared table is not worth the risk. Because of it the shared `EMPTY` has **no** metatable that refuses a write: it would throw in the game for a write that is harmless today. CODE-5 to CODE-8 can share these four if they first give the two context fields their own empty table. `EMPTY_SET` and `EMPTY_LIST` of `PhraseRegistry` are another use (stored in the phrases, compared by identity when they are shared) and stay.
- `InCombat`, `Trim`, `CleanText`, `CleanTags`, `Finite` of `Probe`, `Clock` of `Packs`, `Duration`, `InRange`, `Lower`, `Num` and `Str`: same name, not the same function. `Duration` (`Probe`, `Profiler`) is the one identical pair left; it is not in the list of the step.

**The proof.** The whole comparison of 25 sessions and 3,076 moves: the same; the longer mode (`--long --seeds 2`, 30 sessions, 6,332 moves): the same. The Lua tests of every file that is not about content: no failure. The cost of a pick is the same instruction for instruction (`pick_kinstr` 36.313 before and after; the times 0.864 and 0.832 ms are the noise of a busy machine). The memory the addon holds after loading: 89,325.6 KB before, 89,316.5 KB after. `check_layers`: `IsNumber`, `Clamp` and both `Now` from 10, 5, 6 and 5 to 0; `EMPTY` from 11 to 4; `Relationships.lua` from 5,845 lines to 5,836, its local names unchanged (each helper is a local again).

**Five mistakes made on purpose**, each played against `main`:

| Mistake | Seen by |
|---|---|
| the two clocks swapped in `Relationships.lua` | the comparison, 22 of 25 sessions |
| the same in `Emotion.lua` | the comparison, 9 sessions |
| `Clamp` with the limits swapped | the comparison, 24 sessions |
| NaN taken for a number | the comparison, one session only (`damaged`) |
| `ClipBytes` cutting one byte short | **nothing**: not the comparison, not `TestMemory`, `TestRelations`, `TestPlayers`, `TestPromises`, `TestFavours` or `TestIdentity`. No session saves a text over its limit in a way that shows. The body was compared with both old copies by machine instead, and `Tests/TestUtil.lua`, added in review, now sees it, like a `Clamp` without its lower limit in `Util.lua` |

**Swapped clocks, file by file.** The comparison sees them in Relationships, Emotion, Companion (both), Hostility (the date), LivingMemory, Romance and StoryArcs. It does **not** see them in `Diagnostics`, `Probe`, `ProbeCombat`, `Profiler` (no Lua test sees them either), nor in the `Clock` of `Hostility` and `Nemesis`. Read by eye: `Diagnostics` writes `first` and `last` and nothing reads them; `ProbeCombat`, `Profiler`, `Hostility` and `Nemesis` use their clock only against values that file wrote with the same clock; `Probe` subtracts `Profiler`'s start from its own clock once, in the text of the probe report. In all six the diff is the one line, `local Now = NS.Util.SessionNow` or `local Clock = NS.Util.SessionNow`, for the function they had.

## What CODE-3 gave

`Systems/Notices.lua` (`NS.Notices`, in the `.toc` after `Director.lua`) is the one place that asks whether the private narrator may show a notice now:

- `Notices:Free()` is the question alone. A favour uses it: what nobody could hear is not asked;
- `Notices:Show(key, ...)` asks, makes the words of the key and shows them, and returns whether they were shown;
- `Notices:ShowAfterFight(key, ...)` is the same without the question about the fight, for the **level notice** only. Its caller holds it and shows it on the event that ends the fight, when the client may still say that the character is in one: asked there, the notice would be lost.

The rule is one for everyone: the narrator is there and its box is on, not paused, intensity above 0, no film or cinematic, not in a fight. It is not in `UI/`, which the kit will rewrite: the question is about the moment, not about the box. It is not in the `Director` either, which picks lines, while a notice is a fixed text.

**What went.** The seven copies; no eighth was found. `SessionNotice` and `FavourNotice` stay, because the option, the quota and the turns of the variants are theirs. Each caller now spends its quota, its turn and its quiet hours after the notice was shown, not before: with one question it cannot spend them for nothing. The words are made only when the gate is open, as before.

**What changed for the player** (decided by the owner on 2027-01-02): the notices of a lament, a letter and a nemesis's song are silent during a film or cinematic and during a fight. They are not queued. The lament and the song are in the songbook, the letter is in the journal. In a fight only the letter really changes: griefs and songs already waited for its end, and still do, with their notice.

**The proof.** The whole comparison with `main`, 25 sessions and 3,076 moves: two sessions differ. Their whole records, read with `diff`:

| Session | Notices that are now silent |
|---|---|
| `gates-companion` | four laments and four letters, one for each full screen (cinematic, scene, `CinematicFrame`, `MovieFrame`), and one letter in a fight |
| `gates-stories` | four songs of a nemesis, one for each full screen |

The other lines that differ are the narrator's box, which shows what was there before instead of the notice, and its count of lines in the history. No saved field, no random draw and no decision of the Director differs. A copy, not committed, where those two callers ask as they did before is **the same** as `main` on all 25 sessions. So nothing else is hidden behind the first difference.

`check_layers`: the copies of the gate from 7 to 1, the names of the interface in `Systems` and `Integration` from 113 to 94, `Relationships.lua` from 5,836 lines to 5,818. One exception is new, `Systems/Notices.lua -> UI` (3): it is the one place left that names the narrator for a notice.

**Eleven mistakes made on purpose**, one at a time, each played on six sessions (the four `gates-*`, `allowances`, `friends`) and through the Lua tests of the modules touched. In bold the tests added by this step:

| Mistake | The comparison | The Lua tests |
|---|---|---|
| the fight not asked | 5 sessions of 6 | **TestNotices**, TestPromises, TestFavours, TestHostility, TestLocalReputation, TestNPCRomance, **the letter in TestCompanion** |
| the full screen not asked | the 4 `gates-*` | only the new ones: **TestNotices, TestNPCLevels, TestPromises, TestCompanion, TestNemesis** |
| the pause not asked | the 4 `gates-*` | **TestNotices** and TestNPCLevels, TestPromises, TestFavours, TestHostility, TestLocalReputation, TestNPCRomance |
| the intensity not asked | the 4 `gates-*` | **TestNotices**, TestNPCLevels, TestFavours, TestNPCRomance, TestArcs |
| the narrator off not asked | the 4 `gates-*` | **TestNotices**, TestNPCLevels, TestHostility, TestNPCRomance |
| quota and turn of `SessionNotice` used by a notice not shown | `gates-people` | TestPromises, TestLocalReputation |
| quota and quiet hours of the level used by a notice not shown | `gates-people`, `allowances` | TestNPCLevels |
| turn of a favour used by a notice not shown | `gates-people` | none |
| a favour asked without the question alone | `gates-people` | none |
| the level notice asks about the fight | **does not see it**: the simulated client is out of the fight when the event comes | only the new one: **TestNPCLevels** |
| the returned value lost | 4 sessions of 6 | **TestNotices**, TestNPCLevels, TestPromises, TestFavours, TestHostility, TestLocalReputation |

## What CODE-4 gave

`Core/Changes.lua` (`NS.Changes`, in the `.toc` before `Config.lua`) has two functions. A system calls `Tell("journal")` after its data has changed; a window calls `Listen("journal", fn)` when its file is loaded. The names are a closed list, and a wrong one is an error at once:

| Name | Who says it | Who listens |
|---|---|---|
| `journal` | `LivingMemory` (8 places), `StoryArcs` (1, shared by nine callers), `Relationships` (1) | `UI/JournalFrame.lua` |
| `relationships` | `Relationships` (`R:Changed`) | `UI/RelationsFrame.lua` |
| `soul` | `Personality` (3) | `UI/ProfileFrame.lua` |
| `cultures` | `Engine/PhraseRegistry.lua` (`NS:RegisterLiterary`) | `Personality:CulturesChanged`, which then says `soul` |

**Why not what was there.**

- **The bus.** It puts in a queue what is published during a delivery, and most changes come during one: the window would be drawn later than today, after other handlers. It also makes an envelope and two tables each time, and it would fill the 25 events that `/au debug` shows.
- **`Config:OnChange`.** It has one list for everything: each change of the journal would draw all the windows again. `Changes` is the same few lines with one list for each name.

**How it behaves.**

- The listeners run at once, before `Tell` returns, in the order in which they came.
- `R:Changed` says `relationships` and then `journal`, whose pages name the same people. The order of the two redraws is written there, and does not depend on the order of the files.
- An error of a listener goes to `/au debug` as `changes:journal`, and the system and the other listeners go on. Before, such an error stopped the system that had called the window. An error in the drawing of a page was already caught by the window itself, and still is.
- A listener that says the same name again does not start another round, as for the settings. No session ever does it.
- A window that is not loaded does not listen, so nobody asks whether it is there.
- A call makes no table and no function.

**What stays a call, and why.** `Narrator:Refresh` in `Director:SetPaused` and in `Gateway:Changed`. The narrator is not a window that shows data that changed: it is the way out of these two files, which drive it step by step (`Clear`, `NotePause`, `NoteBlocked`, `ShowProposal`), and its `Refresh` also changes things: it lets a proposal go and closes the editor. In `SetPaused` it must come after the clock of the proposal and before the speak button and the title bar. A listener would hide one call of a series, and both files would name the narrator as before. Opening, closing and toggling a window from a command, and its export, are calls too.

**The numbers** (`check_layers`): systems that redraw a window from 16 to 2; names of the interface in `Systems` and `Integration` from 94 to 65; names of a folder above in `Engine` from 37 to 34, in four files instead of five. `Personality.lua` has one line more, 922: the one that listens to `cultures`. Its number is raised by hand.

**The proof.** The whole comparison with `main`, 25 sessions and 3,076 moves: the same. It reads the words of the windows, not how many times they are drawn, so it was played again on copies of both versions, not committed, that print each request to redraw a page: **4,258 requests, the same ones, in the same order and at the same moment**, 74 of them with the page on screen.

**Twenty-four mistakes made on purpose**, one at a time, played on `redraws` and `redraws-stories` and through the new `Tests/TestChanges.lua`:

| Mistake | The comparison | `TestChanges` |
|---|---|---|
| each of the 15 announcements taken away | all 15 | 14; not the place only crossed on the road (`LM:TakeBack`) |
| each of the 4 listeners taken away | all 4 | all 4 |
| the two redraws of the relationships swapped | **does not see it**: one page at a time is on screen | yes |
| a listener may start another round | **does not see it**: none does | yes |
| an error of a listener not stopped | **does not see it**: no window fails | yes |
| an error of a listener not written down | **does not see it** | yes |
| a function made at each call | **does not see it**: memory is not compared | yes |

**For CODE-5.** A part that changes a bond calls `R:Changed()`, as today. A new window only listens. A new kind of change is a new name in the list of `Core/Changes.lua`. `Changes` is not the registry of the parts: what they answer (a context, a cleaning) needs an order and a result, and a listener gives neither.

## With the other plans

- **With the kit.** The kit waits for Threatwarden and Accord ([its plan](roadmap-kit.md#what-the-owner-decided)), and works on `UI/`, the media, the tools and the mock client of the tests. These steps work on `Core/`, `Engine/` and `Systems/`, so they can be done **in that wait**, one at a time. CODE-4 adds a few lines to three windows, and KIT-9 finds them already listening. Two steps are never open together: when the kit's turn comes, the step that is open is finished first.
- **With the releases.** None of its own: it comes out with the kit and W40, in 0.4.0. The whole suite runs once, with the code finished, before that release.
- **With W40.** A content wave runs only when no code step is open, and it comes after the kit. Nothing changes there.
- **With the features of M9 and M10.** They come after, and find the parts they extend in files of their own.

## Asked of the owner

1. **Whether to open it, and how much of it**: all nine steps, only the four that give most, or only the kit.
2. **Companion and Nemesis, in a fight.** The notice of a lament, of a letter and of a nemesis's song did not look at a full-screen window or at a fight, as the others do. **Answered on 2027-01-02:** every private notice stays silent during a film or cinematic and during a fight, these included. Done in [CODE-3](#what-code-3-gave).
