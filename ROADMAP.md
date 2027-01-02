# Azeroth Unspoken: development roadmap

**Name:** Azeroth Unspoken
**Motto:** *An immersive roleplay companion for World of Warcraft*
**Short description:** An immersive narrative companion for World of Warcraft, distinctive and mysterious, that recalls unspoken thoughts and stories.

The reference specification is [docs/Immersion_Director_GDD_v1.0.md](docs/Immersion_Director_GDD_v1.0.md) (in Italian).
In place of "Immersion Director", the product is called **Azeroth Unspoken**.
Where the GDD and this file disagree, this file prevails.

## Plan to 1.0 (from 2026-12-08)

This section is the plan from today to 1.0. The sections after it are the history of the steps already done.

On 2026-12-08:
- the last release was **0.3.4** (2026-11-25);
- `main` holds 18 merged PRs that are not released yet, among them the content waves W23–W31 and the LANG revamp (ADR 0063), which changes the install;
- there are 134 open issues: the 131 findings of the review of 2026-12-06 (#524), the client-only checks of LANG (#530), the interface plan UI-AC (#532) and #258.

Each open issue below belongs to one step. A step that finds an issue already fixed closes it with a note. An issue opened later goes to the step that touches the same files, or to the next milestone.

### When to open a PR

- **One step, one session, one PR.** A step groups issues that touch the same files, so two open PRs never edit the same code. One session runs at a time.
  - Exception: a docs-only or read-only session, such as a step 0 of a plan, may run beside a code step if it touches none of its files.
- **The PR is opened when the step is done**, not before. Done means:
  - the tests of what changed are green: no workflow runs them (owner, 2026-12-26), so the PR says which ran, on which commit. The owner was asked whether to run a whole suite too (owner, 2026-12-31);
  - `check_docs`, `check_privacy` and, for anything that goes in the zip, `check_package` pass;
  - `tools/kit.py check` passes (`tools/kit.py fetch` first, in a fresh working copy; [ADR 0071](docs/adr/0071-the-kit-enters-fetched-beside-the-addon-not-loaded-not-shipped.md));
  - the docs are updated in the same PR (CONTRIBUTING §5.9).
- **The PR closes its issues** (`Closes #N`, one line each). It names the issues it found already fixed, and the checks only the game client can do.
- **Merge** as soon as `Docs rule` is green and the tests chosen for the PR have passed on the last commit. Squash merge with the PR title.
- **A content wave** is its own PR and runs only when no code step is open, so the CHANGELOG and the archive never conflict.

### When to release

- **Every content wave is a release** (owner, 2026-12-14). Its number is the number of the wave: W35 was 0.3.5, **W36 is 0.3.6**, W37 is 0.3.7, and so on; read the same way, W40 is 0.4.0 and W95 is 0.9.5. What was merged before the wave comes out with it: the Accord interface (M7) comes out in 0.3.6, not in a release of its own. A release comes out once every step before it is merged and the last CI run on `main` is green, never with `main` red. 1.0.0 stays the end of the plan. (Until 0.3.5 a release held a block of waves: owner, 2026-12-09.)
- **An urgent fix between two waves** takes a fourth number (0.3.6.1), because the third one belongs to the wave. It comes out within a day for:
  - a fix of a privacy leak, of lost saved data or of a Lua error at login or in combat.
- **No more than about four weeks between two releases.** When a milestone without waves takes longer, one wave is written in between and the merged part comes out with it.
- **The Regista publishes each wave's release on GitHub without asking** (owner, 2026-12-14), once the conditions above are met, and tells the owner. CurseForge stays with the owner, and 1.0.0 needs the owner's go.

### How to release

1. **A release PR** "Release 0.x.y" that:
   - sets `## Version:` in every `.toc`;
   - moves `[Unreleased]` in the CHANGELOG to `[0.x.y] - <date>`, with "Upgrading from …" notes when the install changes;
   - brings the status lines of `README.md` / `README.it.md` up to date;
   - runs `check_package`.

   Merge it like any PR.
2. Tag `v0.x.y` on that merge commit, then run `python -I tools/package_release.py v0.x.y` (two zips in `build/`).
3. **The GitHub release** from the tag gets:
   - English notes taken from the CHANGELOG, with the upgrade notes first;
   - the main zip;
   - the 18+ zip (GitHub only, with its "optional, adults only" line).
4. **CurseForge**: the owner uploads the main zip only, never the 18+ zip.
5. **Optional but recommended before 0.3.5, 0.3.6 (the Accord interface) and 1.0:** a ten-minute smoke test in the client, done by the owner if possible. Log in, open every window, change language, `/au packs`. The smoke test is not a gate (owner rule: no in-game gates before 1.0); what it finds becomes an urgent fix or goes into the next wave's release.

### The milestones

| Milestone | Release | What | Steps |
|---|---|---|---|
| **M6 Fixes, languages and waves to W35** | **0.3.5** | The LANG revamp (done), the review's bugs and quick wins (FX-1 … FX-9 done), then waves W32–W35 | FX-1 … FX-9, W32–W35 |
| **M7 Accord interface** | with W36, in 0.3.6 | The interface of Azeroth Accord (#532) and the UI, UX and accessibility findings | UI-AC0 … UI-AC5, all done on 2026-12-14; released in 0.3.6 the same day |
| **M8 Content 1** | one per wave, 0.3.6 to 0.4.5 | Waves W36–W45 | waves |
| **M9 New ideas and content 2** | one per wave, 0.4.6 to 0.5.9 | The small new ideas of the review; waves W46–W59 | ID-1 … ID-3, waves |
| **M10 Voices together** | with the next wave | Songs and poems review, resonance between addons, Social RP (old S10) | SR-1 … SR-3 |
| **M11 Release 1.0** | **1.0.0** | In-game test pass, polish, the remaining ideas, the whole local suite green | V-1 … V-4 |

The order is a choice. M6 comes first because:
- `main` already holds a changed install (LANG) and a privacy bug is open (#330), and both should reach players soon;
- the Accord interface changes every window and would hold a release back for weeks.

UI-AC0 (docs only) is done. UI-AC1 starts after release 0.3.5.

#### M6 Fixes, languages and waves to W35 → 0.3.5

| Step | Issues | Model / effort |
|---|---|---|
| LANG-0 … LANG-4 | #525 (done, ADR 0063). Client-only checks: #530 | done |
| **FX-1 Privacy and romance** | #330 B-02 (a romance line can reach public chat), #329 B-01, #479 M-09, #353 B-17, #424 B-53, #480 M-10 | done (#537) |
| **FX-2 Events, quests and promises** | #483 M-13 first (the tests that hide the bugs), then #331 B-03, #332 B-04, #339 B-10, #444 B-63, #343 B-12, #345 B-13, #413 B-47 | done (#538) |
| **FX-3 Memory and places** | #333 B-05, #334 B-06, #335 B-07 and #258, #407 B-44, #405 B-43, #411 B-46, #476 M-06 | done (#539) |
| **FX-4 Commands, saved data and the zip** | #391 B-36 (the licence in the zip, needed before any release), #389 B-35, #359 B-20, #361 B-21, #363 B-22, #369 B-25, #471 M-01, #474 M-04, #446 B-64, #485 M-15 | done (#541) |
| **FX-5 Narrator, bard and docs truth** | #336 B-08, #337 B-09, #341 B-11, #473 M-03, #430 B-56, #434 B-58, #478 M-08; #399 B-40, #484 M-14, #397 B-39, #486 M-16 (the history moved to [docs/roadmap-history.md](docs/roadmap-history.md)), #536 (pause freezes the line, resume continues it; ADR 0065) | done (#542) |
| **FX-6 Relationships, NPCs and companion** | #347 B-14, #349 B-15, #351 B-16, #355 B-18, #421 B-51, #422 B-52, #426 B-54, #432 B-57, #482 M-12, #487 M-17, #481 M-11; #540 (the Italian place names) | done (#545, #546) |
| **FX-7 Engine, director and events** | #357 B-19, #393 B-37, #395 B-38, #436 B-59, #438 B-60, #440 B-61, #442 B-62, #475 M-05, #472 M-02, #401 B-41, #403 B-42, #409 B-45, #419 B-50 | done (#547) |
| **FX-8 Arcs, sharing and commands** | #387 B-34, #428 B-55, #415 B-48, #417 B-49, #456 B-69, #462 B-72, #477 M-07 | done (#548) |
| **FX-9 Three UI bugs before the waves** | Moved here from UI-AC4 (owner, 2026-12-12), one PR each: #373 B-27 (the emote wheel), #367 B-24 (Enter in the first-run guide), #379 B-30 (the keyboard in combat) | done (#550, #551, #552) |
| **Waves W32–W35** | One wave per session, in the order of `docs/content/WAVES.md`, after FX-9 (never while an FX step is open) | Done: W32 (the hunter), W33 (the priest), W34 (the rogue) and W35 (the warlock). Next: release 0.3.5 |
| **Release 0.3.5** | The release PR (every `.toc`, CHANGELOG `[0.3.5]` with the "Upgrading from 0.3.4" notes for the LANG install, README status) and the GitHub release. Done: #559, published on 2026-12-14 as v0.3.5; the smoke test in the client is still to do (the install changed with LANG, #530). | Sonnet · medium |

#### M7 Accord interface

The plan and the owner's decisions are in #532. The decision is [ADR 0064](docs/adr/0064-the-interface-follows-azeroth-accord-material-3-rules-three-themes-colour-vision-one-main-window.md) (it supersedes decisions 1 and 3 of ADR 0058). The spec, with the destination map and the open questions for the owner, is [docs/specs/ui-style.md](docs/specs/ui-style.md) sections 4 to 11 (Italian twin: `ui-style.it.md`). The decisions are:
- one main window with an icon bar and tabs;
- the narrator messages window stays separate;
- the same three themes as Accord;
- colour vision as in Accord.

Each step also closes the UI findings its new parts fix:

| Step | What, and the issues it closes | Model / effort |
|---|---|---|
| **UI-AC0** | ADR 0064, `docs/specs/ui-style.md` and `.it.md`, the destination map (docs only) | done on 2026-12-08 (#534) |
| **UI-AC1 Theme** | The Accord theme, M3 roles, state layers, shapes, colour vision, the choice of the voice's mark. #500 U-13, #501 U-14, #499 U-12, #385 B-33, #470 B-77 | done on 2026-12-14 (#561) |
| **UI-AC2 Widgets and icons** | Accord's widget kit and the Material Symbols atlas. #493 U-06, #498 U-11, #507 U-20, #502 U-15, #491 U-04, #371 B-26, #381 B-31, #458 B-70 | done on 2026-12-14 (#563) |
| **UI-AC3 One main window** | Icon bar and tabs for Journal, Relationships, Soul, Settings and Info. #488 U-01/N-02, #490 U-03, #492 U-05, #494 U-07, #496 U-09, #497 U-10, #503 U-16, #365 B-23, #383 B-32, #377 B-29, #460 B-71, #466 B-74, #464 B-73 | done on 2026-12-14 (#564); of #503 the buttons of the narrator box are left to UI-AC4 |
| **UI-AC4 Popups** | Narrator, NPC dialogue, wizard and consents, romance, emote wheel. #489 U-02, #495 U-08, #504 U-17, #469 B-76, #375 B-28, #452 B-67, #448 B-65, #450 B-66, #454 B-68, #468 B-75, the rest of #503 | done on 2026-12-14 (#565); of #504 the controller is read, never taken |
| **UI-AC5 Mockups, wiki, texts** | All mockups in three themes, design sheet, comparison with Accord, wiki, README, an `in-game` issue (#566). #505 U-18, #506 U-19 | done on 2026-12-14: M7 is complete apart from the release, and nothing of it has been tried in the client (#566) |
| **Release** | None of its own: it came out with wave W36, in 0.3.6, on 2026-12-14. The smoke test in the client is still to do (every window changed, #566). | |

Risks of M7:
- UI-AC2 and UI-AC3 change the widget kit and the window model under every view, so many offline tests (`TestWidgets`, `TestWindows`, `TestLayout`) are rewritten with them.
- UI-AC3 adds the new command words before any doc quotes them, or `check_docs` fails.
- A new texture such as the `symbols.tga` atlas needs a client restart, and every icon name is checked against the font in UI-AC2.
- Nothing is seen in the game until the owner tries it.
- The spec's open questions (§11) go to the owner before the step they concern. Each step may otherwise proceed with the proposal written there.

#### M8 Content 1

| Step | What | Model / effort |
|---|---|---|
| **SKY-1 The Skyborne and the new combinations** | Race, names, Zephras Isle, need model, audit of the lines already written, one table of peoples with its check ([ADR 0066](docs/adr/0066-the-skyborne-one-token-two-orders-and-one-table-of-peoples.md), #572). Done on 2026-12-14; released with W37 in 0.3.7 on 2026-12-15. In-game checks: `docs/G1_checklist.md`, SKY1 | Opus, medium |
| **SKY-2 The voice of the Skyborne (wave W38)** | Done on 2026-12-15: 695 intentions, 1,755 texts per language for the race, Zephras Isle and the small gaps of its row, and the culture of origin `skyborne` with the verse the owner approved (#572). It ships in 0.3.8 | as each wave |
| **PLACES-1 The new places of Forever** | The three zones, Dalaran, Skywatcher Plateau, the nine dungeons, two raids and the battleground as data, Redridge and Duskwood contested, the need model, the audit of the older lines, a small first voice, a check that keeps the places whole ([ADR 0067](docs/adr/0067-the-places-of-forever-one-table-contested-ground-and-dalaran.md), first part of #571). Done on 2026-12-15; no release of its own: it ships with W39 in 0.3.9. In-game checks: `docs/G1_checklist.md`, PL1 | Opus, medium |
| **Waves W36–W45** | One wave per session, in the order of `docs/content/WAVES.md`; after each wave its release, with the number of the wave (W36 is 0.3.6). Done: W36 (the hunter), released in 0.3.6 on 2026-12-14, W37 (the mage), released with SKY-1 and the logo in the speak button in 0.3.7 on 2026-12-15, W38 (the Skyborne and Zephras Isle, SKY-2), released in 0.3.8 on 2026-12-15, and W39 (Forever's new places, #571: Riverglades, Shen'dralas, Dalaran, Deadwind Pass and seven dungeons in full, a first voice for Mount Hyjal, Blackmaw Hold, The Shaper's Terrace, the two raids and Darkspear Islands), done on 2026-12-15; its release 0.3.9 (PLACES-1 and W39) is in a release PR, open and not yet merged. **The owner has decided (2026-12-15) to pause after this release: nothing new starts until the owner says so.** Planned, waiting for the owner: W40 with Mount Hyjal, the two raids and the other high-level places (3,596 texts of random need, by name), then the class waves in the order of `docs/content/WAVES.md`, starting with the shaman | as each wave says |

#### M9 New ideas and content 2

| Step | Issues | Model / effort |
|---|---|---|
| **ID-1 Player-facing extras** | #508 N-01 ("What's new" after an update), #511 N-05 (journal search), #509 N-03 (page of the day) | Sonnet · high |
| **ID-2 New contexts** | #510 N-04 (physical context), #512 N-06 (intensity per context), #513 N-07 (idle lines), #514 N-08 (holidays), #515 N-09 (achievements) | Opus · medium |
| **ID-3 NPCs and professions** | #518 N-12 (banker, mail, auction), #520 N-14 (professions) | Sonnet · high |
| **Waves W46–W59** | As in M8 | as each wave says |
| **Release** | One after each wave, as in M8 | Sonnet · medium |

#### M10 Voices together

The owner asked for these after the last wave. Each starts with a plan the owner approves:

| Step | What | Model / effort |
|---|---|---|
| **SR-1 Songs and poems review** | Expand the bard's repertoire | Opus · high |
| **SR-2 Resonance between addons** | Nearby addons exchange voices, with the owner's design choices (ADR to write) | Opus · high |
| **SR-3 Social RP** | Old step S10: protocol, consent, safety, scenes; release only where the transport is proven. #521 N-15 and #522 N-16 here. Needs the two-client test G4 | Opus · high |
| **Release** | With the next wave, as above | Sonnet · medium |

#### M11 Release 1.0 → 1.0.0

| Step | What | Model / effort |
|---|---|---|
| **V-1 In-game pass** (owner) | G1–G4, `docs/G1_checklist.md`, #530, the `in-game` issue of UI-AC5 (#566) and every issue still labelled `in-game`. What fails becomes issues | owner |
| **V-2 Fixes from the pass** | One or more FX steps, grouped by file as above | per step |
| **V-3 Polish** (old S12) | Profiling, manual, privacy, troubleshooting, Definition of Done. The last ideas, done or moved past 1.0 with the owner: #516 N-10, #517 N-11, #519 N-13, #523 N-17. The whole local suite green on the release commit | Sonnet · medium |
| **V-4 Release 1.0.0** | As above, with the smoke test | Sonnet · medium |

The content target of old step S11 (1,000 intentions) is already exceeded by the waves.

## The refactor with azeroth-kit

*Planned, not started: the owner opens it.* `azeroth-kit`, the common interface and tools of the owner's addons, is taken at `v1.2.0` (the first was `v1.0.0`). It enters in two rounds
([ADR 0071](docs/adr/0071-the-kit-enters-fetched-beside-the-addon-not-loaded-not-shipped.md)).

- [x] **Round 1, the kit enters** (2027-01-01): fetched at its tag into `vendor/`, checked with `tools/kit.py check`, not loaded by the game and not in the package. Nothing changes for the player.
- [ ] **Round 2, the refactor**: thirteen steps, KIT-1 to KIT-13, in [docs/roadmap-kit.md](docs/roadmap-kit.md), with what the player keeps, the memory, what is missing in the kit and what the owner decided. Its
  place: after Threatwarden and Accord and before the next wave, with no release in the middle (owner, 2027-01-01).

## The refactor of the inner code

*Open.* Nine steps, CODE-1 to CODE-9, in [docs/roadmap-code.md](docs/roadmap-code.md): `Core/`, `Engine/` and `Systems/` only, with the same behaviour and the same saved data. It can be done while the kit waits
for Threatwarden and Accord, one step at a time, and it has no release of its own.

- [x] **CODE-1, the safety net** (2027-01-01): the two failing tests repaired, a tool that compares two versions, a check of layers and sizes. Nothing changes in the addon.
- [x] **CODE-2, the common helpers** (2027-01-02): `Core/Util.lua`; the date and the clock of the session have two names. Nothing changes in the addon.
- [x] **CODE-3, one gate for the notices** (2027-01-02): `Systems/Notices.lua`. The notices of a lament, a letter and a nemesis's song are now silent during a film and during a fight, like all the others (decided by the owner).
- [x] **CODE-4, windows listen** (2027-01-02): `Core/Changes.lua`. A system says what changed and the windows listen, instead of being called. Nothing changes for the player.
- [ ] **CODE-5 to CODE-9**: not started.

## The port to azeroth-lib

Decided by the owner on 2026-12-31 ([ADR 0069](docs/adr/0069-the-port-to-azeroth-lib-takes-jobs-and-store-only.md)): of the eight modules
only *Jobs* and *Store* are taken. It is only a port: the same behaviour for the player, the same saved data, the same pack
format; no improvement, open issue, feature or interface change (U4 is the exception the owner asked for). One step at a time: each touches the `.toc`, the CHANGELOG and
`docs/third-party.md`.

| Step | What | State |
|---|---|---|
| **U1 Foundation** | ADR 0069, `tools/fetch_libs.py`, `AzerothUnspoken/Libs/` with LibStub, the checks. No module loaded | done, not tried in the game |
| **U2 Jobs** | The work spread over frames of `Core/Packs.lua` becomes *Jobs* | done, not tried in the game |
| **U3 Store** | The loading and migration of saved data in `Core/Config.lua` become *Store* | done, not tried in the game |
| **U4 Names** | Not a module: the owner's rule for all their addons. Players are shown as `Anna Bell`, saved as `Anna-Bell-Forever`, and the people already saved are converted ([ADR 0070](docs/adr/0070-names-of-players-shown-as-anna-bell-saved-as-anna-bell-forever.md)) | done, not tried in the game |
| **U5 Close** | In-game checklist, final checks, report. The library is at `v1.0.0` since 2027-01-01, with the same *Jobs* and *Store*. The checklist in the game and the release wait for the owner | to do |

### What is left to refactor with the library

Read again on 2027-01-01, with the library at `v1.0.0`: **nothing has to be done.** The two modules that replaced real code are in. Nothing here is started.

| What | Size, risk | When |
|---|---|---|
| The four direct uses of `C_Timer` in `Core/Consent.lua` and `UI/Wizard.lua` go through `Compat.After`, like the others. It is not a module | small, low | when those files are touched for something else |
| *Client* for the names of players (`SavedName`, `ShownName`) | small to medium, medium: they are the keys of saved people | not proposed: 15 of 24 written forms give the same saved name, every normal one among them, and our own code would stay for the others |
| *Timers*, *Safe*, *Bus*, *Report*, *Comm* | – | no: [ADR 0069](docs/adr/0069-the-port-to-azeroth-lib-takes-jobs-and-store-only.md) says why |

The next refactor is the interface kit, in its own turn after Threatwarden and Accord. Then, in this order: the next wave, the whole suite once with the code finished, and its release, 0.4.0 for W40, which waits for the library and the kit (owner, 2027-01-01). The two tests that failed before the port too, `TestNemesis` always and
`TestWorld.lua:499` now and then, are repaired (CODE-1): the tests were wrong, not the addon ([why](docs/roadmap-code.md#what-code-1-gave)).

## Decisions already taken

1. The engine and the narrative database stay separate.
   - The database contains whole, curated lines, never fragments combined at random.
   - It is multilingual (IT and EN, expandable) and the language is chosen in the settings, independently of the client.
2. Everything works offline: no network, external API or AI. It is expanded with local packs.
3. **No automatic publishing** to public chat as the default behavior: the private narrator and the Chat Gateway are used (§7.7 of the GDD). The prototype's automatic emotes become proposals.
4. The client's protections are respected:
   - /say and /yell only after a player action;
   - no decision based on secret values;
   - every event is registered defensively.
5. Total RP 3 is optional: the addon works 100% even without it.
6. Original literary style, in the spirit of epic fantasy and the tone of Warcraft, with no copied quotations. Registers and "four voices" as in §5 of the GDD.
7. Steps are run **one at a time**, each in a separate session, because they touch the same files.
8. The project lives in this git repository (remote `https://github.com/Finland6738/azeroth-unspoken`, `gh` authenticated).
   The user has authorized **automatic** commits, pushes and merges, without asking for confirmation: the PC is unattended.

## Rules for every step session

### Git flow (mandatory, automatic)

1. Each step works on its own branch (`step/sN-name`), started from an up-to-date `main`.
2. Small, readable commits during the work, with messages in English.
3. At the end, with the tests passing:
   - `git push -u origin <branch>`;
   - `gh pr create --base main`, with a title and description that summarize the step and what was not verified (the PR template has the checklist);
   - wait for the required check `Docs rule` (no workflow runs the tests: they have passed locally at this point);
   - `gh pr merge --squash --delete-branch`, without asking for confirmation.
4. After the merge, update the installation in `AddOns` with the files from `main`.
5. Never `--force` on `main`, never rewrite already published history, never skip the hooks.
6. If the merge fails because of conflicts: align the branch with `main`, resolve, repeat the tests and then merge.
   If that does not work, leave the PR open and explain the problem in the report.

### Documentation and CI rules (task R1, [ADR 0022](docs/adr/0022-automatic-rules-ci-docs-check-and-wiki-sync.md))

- **Every step or fix PR updates, in the same PR:**
  1. `CHANGELOG.md` (the "Unreleased" section, in the group of the step or fix);
  2. the affected documents: `docs/ARCHITECTURE.md`, an ADR (and the index) if a decision changed, `AzerothUnspoken/PACK_FORMAT.md` if the pack API changed, `README.md` and `README.it.md`, `docs/G1_checklist.md` if the behavior needs confirmation in game;
  3. **the affected wiki pages in `docs/wiki/`** for any user-visible change (commands, settings, defaults, behavior, privacy, troubleshooting).
- **The wiki is never edited on GitHub.** `docs/wiki/` is the only source; the workflow `Wiki sync` publishes it on every merge to `main` that changes `docs/wiki/` (or by hand: Actions > Wiki sync > Run workflow). A change made in the browser is overwritten.
- **The tests run locally, not on GitHub** (owner, 2026-12-26): no workflow runs `Tests/run_tests.py` or `Tests/run_fast.py`, on a push or on a pull request. The suite must have passed on the last commit before merging.
- **`Docs rule` must be green before merging.** The workflow `Docs rule` (job `Docs rule`) fails a PR that changes `AzerothUnspoken/` or `AzerothUnspoken_Example/` without also changing `CHANGELOG.md` and at least one of `docs/` (wiki included), `README.md`, `README.it.md`, `AzerothUnspoken/PACK_FORMAT.md`. The label **`no-docs-needed`** skips the docs rule, only for pure refactors or tests. `main` is protected: `Docs rule` must pass, no force push, no deletion; no reviews are required.
- If a check fails, local or on GitHub, fix the cause and push again; never merge red, never skip a check, never disable the protection from a session.

### Language

- From L1 on, **English is the default language** of the project: documentation, ADRs, PR titles and descriptions, issues and commit messages are written in English.
- Code comments may stay as they are. Rewriting the existing code comments is out of scope: open an issue if you think it is worth doing.
- The in-game text stays bilingual (Italian and English), as decided in ADR 0012.
- Kept in Italian on purpose, because they are for the Italian-speaking user: `README.it.md`, the in-game checklist `docs/G1_checklist.md`, the original design spec `docs/Immersion_Director_GDD_v1.0.md` (the historical source), the review report `docs/review/REVIEW-2026-12-06.md` (a historical record; its findings are English issues) and the Italian twin of the UI spec `docs/specs/ui-style.it.md` (UI-ECO, decision 4).

### Installation and personal paths

- The addon is installed with `python tools/install_addon.py`: it deletes, copies again and compares byte by byte. `--check` only does the comparison.
- The path of the AddOns folder is personal and is **never written in the repository**. It lives in `tools/local.ini` (ignored by git, template in `tools/local.example.ini`) or in the `AU_ADDONS_DIR` variable.
- In the documents, write only neutral forms: `<WoW>\_forever_\...` and `../WoW-Addons` (the API dump next to the repository).
- No real name, email, account name or PC path in files, commits, PRs or issues. In the credits, use the public name Finland (the `## Author:` line of the toc stays `Finland6738`).

### Work


- Read this file and the GDD sections indicated in the step.
- Work only on the assigned step and leave the rest in working order.
- At the end:
  1. make the offline tests pass, adding tests for what was built;
  2. update the installation in `AddOns`;
  3. update in this file the step's status line and the notes for the next step;
  4. update CHANGELOG, the affected docs and the affected wiki pages in `docs/wiki/` in the same PR (see "Documentation and CI rules");
  5. honestly report what was not verified, in particular everything that requires the real client.
- User's environment: JetBrains WebStorm with the **EmmyLua** and **WoW Lua Language Server** plugins.
  - Annotate with EmmyLua (`---@class`, `---@field`, `---@param`, `---@return`) the public APIs, modules and data structures (context, line, configuration, relationship), so that the IDE completes and type-checks.
  - Every new global variable of the addon (SavedVariables, `SLASH_*`, `BINDING_*`, key functions) must be added to `diagnostics.globals` in `.luarc.json`.
  - The WoW APIs are provided by the plugin: do not duplicate them in the project.
- Technical references: [docs/REFERENCES.md](docs/REFERENCES.md).
  - The Forever API dump (build 70170) is in `../WoW-Addons/docs/api.json`, with the definitions in `types/WowForeverAPI.lua`, linked by `.luarc.json`.
  - Before using a new function or event, check it there and then protect it with Compat.
  - Do not copy files from that repository into ours: it has no declared license.
  - If the local copy is missing: `git clone --depth 1 https://github.com/Atraeau/WoW-Addons ../WoW-Addons`.
- Do not use `%s`, `%l`, `%a` or `%w` in Lua patterns applied to UTF-8 text: with some locale settings they split accented letters. Use explicit classes.

### Postponed in-game tests

By the user's decision (2026-10-29), development proceeds without waiting for G1. As a consequence:
- every new feature that depends on an API not yet tested in the client must be protected by Compat and must degrade gracefully (GDD §3.8);
- `docs/G1_checklist.md` must be updated by the steps that add behaviors to be verified in game;
- problems found in game will become issues with the `in-game` label.

### GitHub issues

- Labels: `bug`, `enhancement`, `docs`, `in-game` (to be verified in the client), `content` (lines), `good first issue`, `priority:high|medium|low`.
- Every issue gives the file and line, or the function, the expected behavior and the observed one, and how to reproduce it (offline test or in-game steps).
- Steps and fixes that resolve an issue close it from the PR (`Closes #N`). A session that finds a problem outside its own step opens an issue instead of widening the step.
## History of the steps already done

The log of the steps S1 to S12, the cross-cutting activities, UI-ECO, the radial emote wheel, the active romance, LANG and the content waves is in [docs/roadmap-history.md](docs/roadmap-history.md). The plan, the rules and the decisions still in force are in this file; what each release contains is in the [CHANGELOG](CHANGELOG.md).
