# 0064. The interface follows Azeroth Accord: Material 3 rules, three themes, colour vision and one main window

- Status: Accepted (a plan, step UI-AC0; nothing built yet, and nothing seen in the game client). Supersedes decisions 1 (separate windows) and 3 (two themes only) of [ADR 0058](0058-nebula-ecosystem-look-and-credits.md); the rest of 0058 stays
- Decision 7 amended by [ADR 0068](0068-shared-code-comes-from-azeroth-lib-and-the-kit.md) (2026-12-26): shared code comes from azeroth-lib and the kit
- Date: 2026-12-08 (owner decisions of 2026-12-08; tracking issue [#532](https://github.com/Finland6738/azeroth-unspoken/issues/532))

## Context

In UI-ECO ([ADR 0058](0058-nebula-ecosystem-look-and-credits.md), PRs #285 to #298, finished on 2026-11-24) Azeroth Unspoken took the look of Finland Dragon Credit Points (FDCP): the Nebula and Aurora tokens, the Orbitron, Outfit and JetBrains Mono fonts, a small widget kit, and separate windows, each on its own shell.

The owner's other addon for the same client, **Azeroth Accord** (`Finland6738/azeroth-accord` on GitHub, checked out next to this repository as `../azeroth-accord`), started from the same FDCP look (its ADR 0021) and then moved on:

- **Material 3 rules for structure** (its ADR 0027, its `docs/specs/ui-style.md` §9): a colour role for every part of a widget, state layers in the colour of the content, the shape scale, the type roles, the component sizes, and which component fits which job. Material 3 gives the structure; FDCP keeps the look.
- A third theme, **Accord**, drawn from the palette of its logo, with M3 role tokens (`secondary-container`, `inverse-surface`, `on-error`...) and an `outline` token for controls in all three themes.
- **Colour vision** (its ui-style §10): normal, red-green and blue-yellow, saved per account, replacing only the colours that carry a meaning.
- **Material Symbols** icons everywhere (its ui-style §9.10 and `docs/specs/ui-icons.md`), and **two-level navigation** (§9.11): a vertical icon bar for the destinations and one row of tabs for the pages of a destination, in one main window.
- A much larger widget kit (`AzerothAccord/UI/Widgets/`): four button kinds, icon buttons, chips with a check mark, segmented buttons with a check, a select menu with a scroll bar, a text area, a plain and a rich tooltip, a snackbar, a skeleton, a side sheet, tables that can always be sorted, and the glossy pill button.

On 2026-12-08 the owner looked at Unspoken, found its graphics still immature next to Accord's, and asked to make the two addons uniform. A player who uses both should see one interface.

The constraints are this project's own: no Blizzard art, every visible string a locale key in the language folders ([ADR 0063](0063-one-folder-per-language-texts-by-context-built-on-demand.md)), no colour written outside `UI/Theme.lua`, no protected frame and no `UIDropDownMenu`, the accessibility invariants of ADR 0058, no change to phrase data, phrase ids, the saved-data schema (beyond the new look settings) or the external pack format, and Ko-fi as the only link in the addon.

## Decision

Azeroth Unspoken takes **Azeroth Accord's interface**: its Material 3 rules, its three themes with its token values, its colour vision, its Material Symbols icons, its two-level navigation and its widget kit, adapted to an addon whose centre is a box on the screen.

The owner decided on 2026-12-08:

1. **One main window like Accord's.** Journal, Relationships, Soul (the character's profile), Settings and Info become one window: a vertical icon bar on the left and one row of tabs for the pages of each destination (Accord ui-style §9.11).
   - **The narrator's messages window stays separate**, with its history: it must stay visible beside the game and beside the main window.
   - The floating popups stay popups: the **NPC dialogue**, the **emote wheel**, the **romance** popup, the **consents** and the **wizard**. They are restyled with the new widgets.
   - This replaces decision 1 of ADR 0058 ("separate windows, not one tabbed window").
2. **The same three themes as Accord: Nebula, Aurora and Accord, with Accord's token values.** Nebula stays the default. Unspoken's six voice tokens (narrator, inner voice, character, NPC, Bard, romance) are its only addition, and get values in the Accord theme too. This replaces decision 3 of ADR 0058 ("only Nebula and Aurora").
3. **Colour vision exactly as Accord's**: normal, red-green and blue-yellow, saved per account, applied without `/reload`, replacing only the colours that carry a meaning, with Accord's palettes. Normal is the theme, colour for colour.

And, from the plan of issue #532:

4. **Material 3 gives the structure, FDCP and Accord give the look**, as in Accord's ADR 0027: colour roles, state layers, the shape scale (0, 4, 8, 12, 16, 28, full), type roles, density for a mouse inside a game, which component fits which job. Where Accord's rules and the invariants of ADR 0058 disagree, the stricter one wins: no text under 12 points stays (Accord goes down to 10 and 11), and click targets grow from 24 to Accord's 32.
5. **Material Symbols icons** (Google, Apache 2.0) in one atlas, `Media/symbols.tga`, built by a tool from the official font, outlined by default and filled for the active state; "one name, one icon" as in Accord's `ui-icons.md`. The hand-drawn sheet `Media/icons.tga` goes away.
6. **Snackbars instead of the fixed 4-second toasts**, sortable tables everywhere a list has columns, and full-width Settings pages with cards in columns.
7. **Copy and adapt Accord's code; no shared library.** Accord is only read, never changed. Its code is GPL-3.0 by the same owner, so its `Theme`, widgets, shell, tools and tests may be copied and adapted (names `AzerothUnspoken...`, the module table `NS`, the saved variables `AzerothUnspokenDB` and `AzerothUnspokenCharacterDB`), as was done with FDCP in UI-ECO. Each adapted file says so in its header ("Adapted from Azeroth Accord (path), same owner, GPL-3.0"), and `docs/third-party.md` lists what came from Accord, in the step that brings it (UI-AC1 for the theme and the media, UI-AC2 for the widgets and the icon atlas, UI-AC3 for the shell). The glossy pill (`pill_fill`, `pill_gloss`, `pill_rim`) came to Accord from Azeroth Guild Finder, by the same owner; the credit names both.

The specification is [`docs/specs/ui-style.md`](../specs/ui-style.md) (Italian twin [`ui-style.it.md`](../specs/ui-style.it.md)), section 4 onward. It ports Accord's rules, adapted, and holds **the destination map**: every window, view, tab and popup of `AzerothUnspoken/UI/`, with its destination, its tab, its Material Symbols icon and the commands and key bindings that open it. The work is six steps, one session and one pull request each, in order: UI-AC0 (this ADR and the spec, docs only), UI-AC1 (theme), UI-AC2 (widgets and icons), UI-AC3 (shell), UI-AC4 (popups) and UI-AC5 (mockups and wiki), in [ROADMAP.md](../../ROADMAP.md).

### What stays from ADR 0058

The fonts and their fallback, the logo in the title bar, the credits to Finland and the NEBULA community, the NEBULA community logo on the Info page (the dark variant in Nebula and Accord, the light one in Aurora), the voices and their rules, the narrator's legibility rules (#173, #186), and every invariant of its section "Invariants that must survive", with two changes: Esc closes the **main window** (and still not the NPC dialogue, ADR 0020), and click targets are at least 32 points.

## Alternatives considered

- **Keep the separate windows and restyle only the widgets.** Less work, but the two addons would still look different where it shows most (the window and its navigation), which is what the owner asked to fix.
- **Put the narrator inside the main window too.** The narrator is read while playing, over the world, with the main window often closed; inside a window it would be hidden. The owner kept it separate.
- **One shared UI library for Accord and Unspoken.** It would avoid the copy but ties the two to one release cycle and one load order, and makes one addon a dependency of the other. A copy that is adapted keeps each one standalone, as ADR 0058 already chose for FDCP.
- **Only Nebula and Aurora.** The owner wants the same three themes in both addons. The Accord theme (dark teal and gold) also fits Unspoken's own logo, a parchment scroll on dark teal.
- **All of Material 3** (Roboto, dynamic colour, 48-point targets, spring motion). Rejected by Accord's ADR 0027 for the same reasons: it would break the family look and waste room inside the game.

## Consequences

- **Positive:** one interface across the owner's addons; one set of rules for every future session instead of choices window by window; clear selected states (a check mark, a tonal fill, a filled icon); a colour-vision mode; open UI issues get a fix in the kit: #500 (colour vision), #499 (narrator contrast), #493 (on/off drawn four ways), #492 (settings grouping), #491 (values that only cycle forward), #507 (missing hover states, fixed 4-second toasts), #503 (text size), #470 (font, 1-pixel lines, capitals), #488 (Speak button quick menu), #469 (emote wheel caption), #452 (Esc in the wizard and the consents). Each step closes only the ones it really fixes.
- **Media grow.** Four more radii (4, 16, 20, 28) with their rings, two 2-point rings (`rr_ring2_4`, `rr_ring2_16`), the glossy pill (`pill_fill`, `pill_gloss`, `pill_rim`) and the `symbols.tga` atlas (about 1 MB uncompressed at 512 by 512). A new icon needs a client restart.
- **The window model changes.** Commands, the Speak button and key bindings open a destination of the main window instead of a window; saved positions of the Journal, Relationships and Soul windows move to the main window once; `Windows.lua` keeps the narrator out of the main window's way.
- **Saved data.** Only look settings and window state are added: `ui.theme` gains `accord`, `ui.vision` (normal, rg, by), `ui.railLabels`, and per character the main window's place and size, its last page and the tables' sort order. No phrase data, phrase id, pack format or other schema changes.
- **Costs and risks:** five pull requests of UI work under every view, many offline tests to update, and the look changes for players of 0.4.x. **Nothing of it is seen in the client**: the shapes, the atlas, the state layers, the rail, the snackbar and the colour-vision palettes are predictions until the owner runs the game; every step lists what is unverified.

## References

- Spec: [`docs/specs/ui-style.md`](../specs/ui-style.md) and [`ui-style.it.md`](../specs/ui-style.it.md), sections 4 to 10.
- Tracking issue [#532](https://github.com/Finland6738/azeroth-unspoken/issues/532); [ADR 0058](0058-nebula-ecosystem-look-and-credits.md) (the NEBULA look, partly superseded here); [ADR 0020](0020-simulated-dialogue-and-real-dialogue-npc-alive.md) (the NPC dialogue, which does not close with Esc); [ADR 0034](0034-licensing-gpl-code-reserved-phrases.md) (licensing); [ADR 0063](0063-one-folder-per-language-texts-by-context-built-on-demand.md) (texts in the language folders).
- Azeroth Accord (read only): `docs/adr/0021-interface-follows-the-ecosystem-style-of-fdcp.md`, `docs/adr/0027-material-3-rules-adapted-to-accord.md`, `docs/specs/ui-style.md` (Italian: §3, §4, §9, §9.1 to §9.14, §10), `docs/specs/ui-icons.md`, `AzerothAccord/UI/Theme.lua`, `UI/Shell.lua`, `UI/Window.lua`, `UI/Toast.lua`, `UI/Widgets/`.
