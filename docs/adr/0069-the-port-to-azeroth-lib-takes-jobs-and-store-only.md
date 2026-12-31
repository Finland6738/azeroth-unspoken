# 0069. The port to azeroth-lib takes Jobs and Store only, and the libraries are committed

- Status: Accepted (the owner's decision of 2026-12-31). Applies [ADR 0068](0068-shared-code-comes-from-azeroth-lib-and-the-kit.md) (point 6). Step U1 has brought LibStub and the fetching tool, step U2 *Jobs*, step U3 *Store*
- Date: 2026-12-31

## Context

[ADR 0068](0068-shared-code-comes-from-azeroth-lib-and-the-kit.md) says shared code comes from `azeroth-lib`, one module at a time, when the module can replace the addon's own code. Release `v0.6.0` of the library has eight modules. Each was compared with the code of Azeroth Unspoken 0.3.9.

The port is only a port: the same behaviour for the player, the same saved data, the same pack format. A module that cannot keep these stays out.

Measured offline before the decision: the addon holds 28 MB after loading; *Jobs* adds 42 KB, *Store* 27 KB, and loading both takes about 3 ms.

## Decision

1. **Two modules are taken, six stay out.**

| Module | Taken | Reason | What would make us look again |
|---|---|---|---|
| Bus | no | The event bus stays here (ADR 0068, point 5) | The bus needs something that *Bus* has |
| Comm | no | The addon sends nothing to other addons | The owner decides that the addon talks to other addons (step SR-2 of the [roadmap](../../ROADMAP.md) plans an exchange of voices) |
| Timers | no | `Compat.After` and `Compat.Ticker` are about 20 lines, called in about 40 places with a dot and a boolean result. There is one debounce (`World:Settle`) | Several debounces or throttles are needed, or the timer calls are rewritten for another reason |
| Safe | no | `Compat.Query`, `SafeCall` and `IsSecret` keep three states, and their names are used in about 500 places. Only about 40 lines would go, and a refused call would become `RESTRICTED` | The client changes how it refuses a call, and `Compat` must be rewritten anyway |
| Client | no | The keys are for any player (`R.PlayerKey`), not only the own character, and the module's key has another form | The module can make the same key for any player, or the saved keys are migrated for another reason |
| Report | no | `/au debug` would change for the player | The owner wants another error report |
| **Jobs** | **yes, step U2** | `Core/Packs.lua` has its own scheduler (`Step`, `Drive`, `Pause`, two coroutines). Today it takes 4 ms of a frame for itself; with *Jobs* the 4 ms are shared with the other addons that use it | — |
| **Store** | **yes, step U3** | `Core/Config.lua` has its own migration (`Migrate`, `SchemaOf`, `IsNewerSchema`, part of `Merge` and `Load`). Today a step that raises leaves the live data half changed, and the client saves it | — |

2. ***Jobs* is already used by another addon of the family** (Azeroth Threatwarden 1.2.0). **Step U3 is the first real use of *Store* in an addon.** Before the decision, the loader of today and *Store* gave the same result offline on the saved files of releases 0.2.1 to 0.3.8 (56 openings). With one wrong value at a time (3,933 trials), 103 gave another result: a number that is infinite or not a number, which the client does not save, and a default set of the emote wheel filled at load instead of at first use.
3. **Only what is used is shipped.** LibStub, then each module in use as the one `.lua` file that the `.toc` lists (no `embeds.xml`), and the library's `LICENSE`. *Comm* is never shipped ([ADR 0002](0002-fully-offline-no-ai.md)).
4. **The files are committed, byte for byte.** `tools/fetch_libs.py` holds one table with the repository, the tag, the files and their SHA-256. It downloads them into `AzerothUnspoken/Libs/` and refuses a file whose hash differs. `.gitattributes` tells git to convert nothing there. So `git archive`, the installer, the worktrees and the tests work without a network.
5. **A check of our own code skips a file only when it is a pinned one.** A changed or unlisted file under `Libs/` is judged like our code, and `Tests/check_package.py` fails on it. The privacy check reads the libraries too, because they are published.
6. **LibStub comes from the Ace3 tag `Release-r1403`**, alone: its header places it in the public domain.

## Step U2: Jobs (2026-12-31)

`Core/Packs.lua` has two works, and each is a job of `AzerothLib-Jobs-1.0`: the change of area and the background encoding of the idle sources. `Packs:Step`, `Packs:Drive`, `Packs.Pause`, the hidden frame and the two coroutines are gone.

What stayed ours, and why:

- **`Engine.Pause`** is the pause of *Jobs*, set only while a slice of ours runs. It is nil while the job waits, after it ends, raises or is cancelled.
- **`Packs.hold`**: no pause while a folder loads. It now covers a pack's builder function too, which runs inside a `pcall`. Lua 5.1 cannot pause there. Before, a builder that registered texts by itself failed when the time of the frame ended inside it.
- **Combat.** *Jobs* asks only `InCombatLockdown`. The addon's wider question (also `UnitAffectingCombat`) is its option `hold`. *Jobs* asks a held job again after half a second at most.
- **Order.** The change has the higher priority. The encoding is given to *Jobs* only after `Packs:Settle`, and starts in the next frame, so the first area of a login goes first.
- **`Packs.BUDGET_MS`** (4) is given as `maxMs`: it can only lower the limit that all the addons share. `math.huge` does a change whole; only the tests use it.
- **`Packs:Complete`** (tests and tools). *Jobs* cannot end a job before its time. So the job is cancelled, and what is left is planned again and done whole, by the same functions. A newer change has always done the same with the one it replaces.
- **Without frames** `Run` gives nil and the work is done whole, as before.

What is different:

- The 4 ms are shared. With another addon that takes all the time it can, a change needs about twice the frames.
- After a fight that only `UnitAffectingCombat` reports, the work goes on within half a second, not in the next frame.
- In a client without `debugprofilestop` there is one unit of work in a frame, and `/au packs` counts no frames. Before, a change was done in one frame.

Compared offline, frame by frame, with the code before: one login and 24 changes of area, among them one in the middle of another and two stopped by a fight. The rules, their order, the texts, the index, the picks with a fixed seed, the folders loaded and the sources kept are identical. The frames and the CPU time grow by about 3% (login: 130 to 132 frames). The longest slice is the same: 4 to 6 ms, and about 45 ms in the one frame in which the client reads a continent's folder.

## Step U3: Store (2026-12-31)

`Config:Load` opens the two saved variables with `AzerothLib-Store-1.0`. `Config:Migrate`, `SchemaOf` and `IsNewerSchema` are gone. This is the first real use of *Store* in an addon.

The files are the same: names, shape, `schemaVersion` 7, the same steps (`Config.migrations`). `NS.db`, `NS.cdb` and `NS.gdb` are still the tables of the saved files when the data is written, and `NS.gdb` is nil when the account's data is read-only for any reason.

What stayed ours, and why:

- **A number written as a text or with a fraction** (`"8"`, 8.5) counts as its whole part. For *Store* it is a damaged number, and `unnumbered = 0` would run every step again on data of a newer version. So `Config.lua` makes it whole before `Open`, and puts it back when the file is read-only.
- **`Config.Retire` and the old `reduceMotion`** run between `Open` and `Fill`, `Validate` after `Fill`.
- **The sections with a newer internal version** are left out of the defaults given to `Fill` and to `Validate`: their module gets them as they are.
- **The `version` of a section** is not a default for `Fill`. A section without one gets today's afterwards, as before.
- **The list of problems** (`Config.issues`) is made before `Fill`, in the words of before. *Store* keeps at most 50 problems and says the type, not the value.
- **The wheel's own preset** is a list, and `Fill` does not complete a list. Its missing slices are added with `Config.Merge`, which stays for this and for the tests.

What is different:

- **A step that raises** leaves the file as it was. Nothing is saved in that session: `Config.readOnly` is set, the relationships do not write, and the next start tries again. `Config.readOnlyWhy` says `newer` or `failed`, and a second notice (`ro_notice_failed`) does not ask for an update. The error is in `/au debug`, and it also goes to the game's error handler.
- **A missing step** is a failure. Before, it was skipped in silence.
- **`setAside`**, a new key at the top of each file: the values `Fill` replaced because their type was wrong, a file that was not a table, and a damaged schema number. At most ten entries, the oldest goes out; the same value for the same path is kept once, so a login adds nothing. One entry has no limit of size. What `Validate` corrects (a range, a list of choices) and what a step or a module drops is not kept there, as before.
- **An infinite number or NaN** becomes the default, not the nearest limit. The client does not save them.
- **The wheel's own preset of the wrong type** is filled at load, not at first use.

Compared offline with the code before, on the files of releases 0.2.1 to 0.3.8 and on two written by 0.3.9 with relationships, memories, arcs and shared people. Every opening compared both files, `NS.*`, the read-only state, the notice, the errors and the problems: 603 openings with other schema numbers and damaged files, 29,919 with one or more wrong values, 6,000 more with several finite wrong values. The only differences are the last two of the list above. 72 whole logins gave the same files. Release 0.3.9 reads what this version wrote and leaves the same file as this version does. Opening a file again changes nothing; a whole login lowers the anti-repetition counters, as before. With a step that raises, at every number and for each file, the saved file stayed as it was.

## Alternatives considered

- **Fetch the libraries only when packaging**, as the sister addons do with `.pkgmeta` and a packager. The release here is `git archive`, and the installer and the tests would need a download first.
- **A git submodule.** `git archive` leaves submodules out, and a worktree needs one more step.
- **Copy the module's code into our folders.** That is the copy ADR 0068 ends.
- **Embed the whole library.** Modules nobody calls would be loaded in the game, *Comm* among them.

## Consequences

- Positive: the scheduler and the loading of saved data get fixes made once, and a failed migration no longer leaves half-changed data (from U3).
- Negative: the repository holds third-party files; a fix of the library needs a new tag in the table, a commit and a release.
- `LibStub` is a global, shared with every addon that embeds it. The newest copy of each module that any addon embeds is the one that runs.
- Not verified in the game: nothing was tried in the client.

## References

`tools/fetch_libs.py`, `Tests/check_package.py`, [docs/third-party.md](../third-party.md), the [roadmap](../../ROADMAP.md) (The port to azeroth-lib), [azeroth-lib](https://github.com/Finland6738/azeroth-lib).
