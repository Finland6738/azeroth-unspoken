# 0068. Shared code comes from azeroth-lib and the kit, embedded in the package

- Status: Accepted (the owner's decision). Applied by [ADR 0069](0069-the-port-to-azeroth-lib-takes-jobs-and-store-only.md) for the library, and by [ADR 0071](0071-the-kit-enters-fetched-beside-the-addon-not-loaded-not-shipped.md) for the kit, which has its first version, `v1.0.0`, since 2027-01-01 and is not loaded yet. Amends the "no shared library" part of the decision of [ADR 0058](0058-nebula-ecosystem-look-and-credits.md) and decision 7 of [ADR 0064](0064-the-interface-follows-azeroth-accord-material-3-rules-three-themes-colour-vision-one-main-window.md)
- Date: 2026-12-26

## Context

ADR 0058 (the look of FDCP) and ADR 0064 (the interface of Azeroth Accord) chose copies and no shared library: a library would tie two addons to one release cycle and one load order, and make one addon a dependency of the other.

On 2026-12-26 the owner's six addons were compared. The copies have drifted apart, and fixes made in one did not reach the others. The owner wants a change to be made once, in a shared place. The earlier objections were against a shared addon that players install, or against one addon depending on another. Neither is needed: shared code can travel inside the package, as Ace3 does in the owner's other addons.

## Decision

1. **Shared code comes from two repositories** ([azeroth-lib ADR 0003](https://github.com/Finland6738/azeroth-lib/blob/main/docs/adr/0003-one-library-for-everybody-one-kit-for-the-owners-addons.md)):
   - **`azeroth-lib`** (MIT), generic modules that run in the game, each a LibStub library: events, long messages, and in time timers, guarded calls, the player's identity, saved variables, long work and the error report;
   - **the kit** ([`azeroth-kit`](https://github.com/Finland6738/azeroth-kit), GPL-3.0), the interface of the family (theme engine, common themes, motion, widgets, media) and the development tools (mock client, checks, release scripts, workflows). Its interface files are embedded and run in this addon's own namespace, so another addon never changes the look of this one.
2. **The addon stays independent.** Both are embedded at a fixed tag. The player installs nothing more, there is no load order between addons, and no addon comes to need another one because of them.
3. **Our own code stays until its replacement is ready:** the module or the kit part is released, the tests of this addon pass with it, and one pull request makes the change. Only what the addon uses is embedded.
4. **Until then the copies are valid.** A fix found in one copy is carried to the others by hand, and to the shared module when there is one. No new code is copied from another addon when the library or the kit already has it.
5. **What stays here:** the engine, the phrases and the language packs, the event bus with its envelopes and event sources ([ADR 0014](0014-normalized-event-bus-and-isolated-modules.md)), the narrator and the other windows, the settings, and the wrappers of client functions that only Unspoken uses.
6. **Azeroth Unspoken has no embedded library today**, and `tools/package_release.py` packs only what git tracks. Before the first module, one step adds LibStub, the fetching of the libraries at their tag and their place in the zip, and teaches the mock client what the modules need.

## Alternatives considered

- **Go on with copies.** No work now, and every fix must be repeated in each addon, or is lost.
- **A library addon that players install.** Still rejected, for the reason given before: one more thing to install and update.
- **The interface as a LibStub library.** The newest copy would serve every addon, so a release of one would restyle the others.

## Consequences

- Positive: a fix is written and tested once, and the addons stop drifting apart.
- Negative: this addon must raise its tag and be released to receive a fix, and moving to the shared code is work spread over many steps.
- For `azeroth-lib` the newest copy embedded by any addon is the one that runs in the game, so its released functions must keep working.
- Not verified in the game: when this was written nothing had been moved.
