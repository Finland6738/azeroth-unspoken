# Azeroth Unspoken beside Azeroth Accord

> The two addons are meant to look like one family ([ADR 0064](../adr/0064-the-interface-follows-azeroth-accord-material-3-rules-three-themes-colour-vision-one-main-window.md),
> [ui-style.md](ui-style.md)). This page puts the matching elements side by side, so that a difference can be seen.

**Every picture is an illustrative mockup, not an in-game screenshot**, on both sides: neither addon's interface has been
tried in the game client. Unspoken's pictures are in [mockups/](mockups/README.md); Accord's are linked from its own
public repository, at one commit (`178f2e1`), and are not copied here. The characters and guilds are invented. The two
sets were drawn by different tools (Accord's by its own HTML pages, Unspoken's by running the addon's Lua), so small
differences in spacing and font smoothing say nothing about the addons.

## Colours

The 30 colour tokens that both name have **the same value in all three themes** (Nebula, Aurora, Accord), read from the
two `tools/mockup_lib.py` files on 2026-12-14. Accord names seven more: a gradient (Unspoken holds its four stops as
`grad-1` to `grad-4`), two glows, and four colours for its toast (Unspoken's snackbar uses `inverse-surface` and
`inverse-on-surface`). Unspoken adds `neon-core`, the four gradient stops, `inverse-surface`, `inverse-on-surface`,
`on-error` and the six voices of the narrator: 40 in all.

## Elements

| Element | Azeroth Unspoken | Azeroth Accord | Same, and what differs |
|---|---|---|---|
| Design system | ![Illustrative mockup: the design system of Azeroth Unspoken](mockups/au-design-system-nebula-en.webp) | ![Illustrative mockup: the design system of Azeroth Accord](https://raw.githubusercontent.com/Finland6738/azeroth-accord/178f2e18499ccf8fc470fbffbbffcb6709c8392e/docs/specs/mockups/img/clean/00-design-system.webp) | The same fonts (Orbitron, Outfit, JetBrains Mono), button kinds, chips with a check, segmented control, select menu, switch and badges. Unspoken has the voice colours; Accord has class squares, bank slots and coins. |
| Window | ![Illustrative mockup: Unspoken's main window on the journal](mockups/au-journal-nebula-en.webp) | ![Illustrative mockup: Accord's standalone window](https://raw.githubusercontent.com/Finland6738/azeroth-accord/178f2e18499ccf8fc470fbffbbffcb6709c8392e/docs/specs/mockups/previews/window-standalone.webp) | A title bar with the round logo and an Orbitron title, a side bar of icons with Settings at the bottom, one row of tabs, a resize grip. Accord can also sit inside the guild window; Unspoken has no such host. |
| Settings and themes | ![Illustrative mockup: Unspoken, Settings > Appearance](mockups/au-settings-look-nebula-en.webp) | ![Illustrative mockup: Accord's settings](https://raw.githubusercontent.com/Finland6738/azeroth-accord/178f2e18499ccf8fc470fbffbbffcb6709c8392e/docs/specs/mockups/previews/settings.webp) | Cards with a title, the three themes in a segmented control, switches. Unspoken's card also has colour vision and the size of the text and of the window on the same page. |
| Sortable table | ![Illustrative mockup: Unspoken, the list of relationships](mockups/au-relationships-nebula-en.webp) | ![Illustrative mockup: Accord's roster](https://raw.githubusercontent.com/Finland6738/azeroth-accord/178f2e18499ccf8fc470fbffbbffcb6709c8392e/docs/specs/mockups/previews/roster-table.webp) | Small capitals in the header, an arrow on the sorted column, filters above, mono numbers. |
| A person beside the list (Accord theme) | ![Illustrative mockup: Unspoken, an NPC beside the list, Accord theme](mockups/au-relationship-npc-accord-en.webp) | ![Illustrative mockup: Accord's member card, Accord theme](https://raw.githubusercontent.com/Finland6738/azeroth-accord/178f2e18499ccf8fc470fbffbbffcb6709c8392e/docs/specs/mockups/previews/member-card-accord.webp) | A card of sections beside the row chosen. Unspoken's is a side sheet inside the window, with a close button and sliders that the player moves; Accord's floats over the right edge and only shows. |
| Info | ![Illustrative mockup: Unspoken, Info](mockups/au-settings-info-nebula-en.webp) | ![Illustrative mockup: Accord's Info](https://raw.githubusercontent.com/Finland6738/azeroth-accord/178f2e18499ccf8fc470fbffbbffcb6709c8392e/docs/specs/mockups/previews/about.webp) | Logo, version, who made it, the NEBULA logo. Unspoken's Info has its own icon on the side bar and only the Ko-fi link (owner's rule); Accord's is a tab of Settings with repository links. |
| A text to copy | ![Illustrative mockup: Unspoken, the export of the journal](mockups/au-export-nebula-en.webp) | ![Illustrative mockup: Accord's diagnostics box](https://raw.githubusercontent.com/Finland6738/azeroth-accord/178f2e18499ccf8fc470fbffbbffcb6709c8392e/docs/specs/mockups/previews/diagnostics-box.webp) | A selected text in a field, with a button to close. |
| Light theme | ![Illustrative mockup: Unspoken's journal in Aurora](mockups/au-journal-aurora-en.webp) | ![Illustrative mockup: Accord's roster in Aurora](https://raw.githubusercontent.com/Finland6738/azeroth-accord/178f2e18499ccf8fc470fbffbbffcb6709c8392e/docs/specs/mockups/previews/roster-aurora.webp) | The same Aurora colours. |

## Only one side

The narrator box, the NPC dialogue, the romance popup, the emote wheel and the Speak button are Unspoken's own: Accord has
no counterpart. They use the same tokens, type roles, corner radii and widgets as the window.
