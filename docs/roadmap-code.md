# The refactor of the inner code

***Planned, not started: the owner opens it.*** Written on 2027-01-01 against `main` at `1dc77d7`, at the owner's request. It is a proposal: it comes from reading and measuring the code on the computer. Nothing was changed and nothing was tried in the game.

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
| 5 | **The same gate written seven times** | "May the private narrator show a notice now?" is in Companion, Nemesis, Romance, StoryArcs and three times in Relationships. They differ: the copies in Companion and Nemesis do not look at a fight or at a full-screen window | A new rule of the narrator must be written seven times. The difference may be meant or forgotten: nothing says which |
| 6 | **Systems call the windows** | 14 direct calls of `JournalFrame:Refresh`, `ProfileFrame:Refresh` and `RelationsFrame:Refresh` in four systems | The logic must know which windows exist. `Config:Changed` already solves it for the settings: the windows listen |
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
| [ ] | **CODE-1 The safety net** | First, why `TestNemesis` always fails and `TestWorld.lua:499` now and then: without tests that pass there is nothing to lean on. Then a tool that plays the same sessions, with the same seed, on two versions of the code and compares the lines said, the saved files and the output of the commands (it can start from `Tests/trace_picks.py`). Then a check that lists who may use whom among the folders, and the largest file and function; today's exceptions are written in it and may only go down. No file of the addon changes | characterization tests, layer check | high / low | Opus · high |
| [ ] | **CODE-2 Common helpers** | `Core/Util.lua` with the helpers of problem 7, each file keeping a local name for speed. The two clocks get two names, one for the date and one for the session | – | medium / low | Sonnet · medium |
| [ ] | **CODE-3 One gate for the notices** | One function asks whether the private narrator may speak, and shows the notice. Who calls it says whether a fight and a full-screen window count, **as today** | Facade | high / low | Opus · medium |
| [ ] | **CODE-4 Windows listen** | The systems say "the journal changed", "the relationships changed", "the soul changed"; the windows that are interested listen, as for the settings. The engine's one call to Personality (a new culture was registered) goes the same way. Opening a window from a command stays a call | Observer | medium / low | Opus · medium |
| [ ] | **CODE-5 Parts of the relationships** | A part (hostility, companion, romance, and those of the next steps) registers itself with what it has: start, cleaning of its data, context of the place, context of the person. The main file goes through the list in a fixed order. Each part also reads its own numbers from `Data/Relationships.lua`, so `R:RegisterData` gets shorter as the parts move. The replaced `OnInit` and the `if self.X` go away | Plug-in registry | high / medium | Opus · high |
| [ ] | **CODE-6 Relationships, what is at the edge** | To files of their own, in `Systems/Relationships/`: texts and export, commands (a table of words and functions in place of one function of 216 lines), proximity, identity by GUID, the shared list | single responsibility, Command | high / low | Opus · medium |
| [ ] | **CODE-7 Relationships, the stories** | Promises and oaths; towns, titles and rivals; favours and nicknames; levels and the slow romance: one file each, as parts of CODE-5 | single responsibility | high / medium | Opus · high |
| [ ] | **CODE-8 Relationships, the data** | Shape, cleaning, migration and conversion of names in one file that touches nothing else. What is left in the main file: axes, labels, records, the context and the weight. It is the riskiest step, so it comes when the others have proved the net | Repository | high / **high** | Opus · high |
| [ ] | **CODE-9 The validator as a list of checks** | `Validator:Run` becomes a loop over small named checks. The systems register the checks that are about them, and the engine stops naming them; `RuleEngine` gets its three closed lists the same way. Same messages, same order | Chain of checks, dependency inversion | medium / medium | Opus · high |

**What it gives at the end:** no file of the relationships above about 900 lines, no function above about 150 but the pick of a line, one gate for the notices, no system that calls a window to refresh it, an engine that names no system. These are aims, not measures: each step writes what it really got.

**Why the large file can be cut.** Of its 120 local names at the top of the file, 69 are used only in their own section. 43 are used in more than one, and the most used of these are the module itself and the helpers that CODE-2 moves out (`IsNumber`, `Now`, `EMPTY`, `Clamp`). About thirty are left, most of them used by two or three sections: they become the small private interface between the parts.

**Order.** 1 first, always. 2, 3 and 4 are small and independent. 5 before 6, 7 and 8. 9 can be done at any time after 1. If only some are wanted, the best for their cost are **1, 3, 5 and 6**.

## With the other plans

- **With the kit.** The kit waits for Threatwarden and Accord ([its plan](roadmap-kit.md#what-the-owner-decided)), and works on `UI/`, the media, the tools and the mock client of the tests. These steps work on `Core/`, `Engine/` and `Systems/`, so they can be done **in that wait**, one at a time. CODE-4 adds a few lines to three windows, and KIT-9 finds them already listening. Two steps are never open together: when the kit's turn comes, the step that is open is finished first.
- **With the releases.** None of its own: it comes out with the kit and W40, in 0.4.0. The whole suite runs once, with the code finished, before that release.
- **With W40.** A content wave runs only when no code step is open, and it comes after the kit. Nothing changes there.
- **With the features of M9 and M10.** They come after, and find the parts they extend in files of their own.

## Asked of the owner

1. **Whether to open it, and how much of it**: all nine steps, only the four that give most, or only the kit.
2. **Companion and Nemesis, in a fight.** The notice of a lament, of a letter and of a nemesis's song does not look at a full-screen window, as the others do. The refactor keeps it as it is. Whether it should be like the others is a small fix of its own, to decide after CODE-3.
