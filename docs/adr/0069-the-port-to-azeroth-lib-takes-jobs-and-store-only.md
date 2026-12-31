# 0069. The port to azeroth-lib takes Jobs and Store only, and the libraries are committed

- Status: Accepted (the owner's decision of 2026-12-31). Applies [ADR 0068](0068-shared-code-comes-from-azeroth-lib-and-the-kit.md) (point 6). Step U1 has brought LibStub and the fetching tool; no module of `azeroth-lib` is loaded yet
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
