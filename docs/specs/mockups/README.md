# Mockups of the interface

> The pictures of the interface, for [ui-style.md](../ui-style.md) (Italian twin: [ui-style.it.md](../ui-style.it.md)), the
> wiki, the READMEs and the manual. Made by [`tools/make_mockups.py`](../../../tools/make_mockups.py).

**Every image here is an illustrative mockup, not an in-game screenshot.** The windows and popups are drawn by the
addon's own Lua outside the game ([`tools/ui_render.py`](../../../tools/ui_render.py)): the mock client of the tests,
with the real fonts measured. Nothing has been tried in the game client yet: fonts, 9-slice shapes, glows, textures and
animations may look different there. The characters are invented, the icons are Google's Material Symbols (Apache 2.0,
[third-party.md](../../third-party.md)), the only pictures are the addon's own logo and the NEBULA community logo (used
with its owner's permission). The client's own frames (its chat frame, its AddOns list, its question to reload) are plain
grey stand-ins. No Blizzard art.

## How they are made

```
.venv/Scripts/python -I -X utf8 tools/make_mockups.py              every image (about a quarter of an hour)
.venv/Scripts/python -I -X utf8 tools/make_mockups.py journal      only the scenes whose name contains the word
.venv/Scripts/python -I -X utf8 tools/make_mockups.py --lang it    only one language
.venv/Scripts/python -I -X utf8 tools/build_assets.py              then: assets/ (gallery, CurseForge images, GIFs)
```

- The files are named `au-<scene>-<theme>-<lang>.webp` (`au-colour-vision-accord-<mode>-<lang>.webp` for the
  colour-vision modes): unique names, because the wiki publishes every image in one folder. The windows and popups are in
  the three themes (`nebula`, `aurora`, `accord`) and in `en` and `it`; a single state or case is in one theme and both
  languages. Each picture is cut around what it shows.
- **Every case, with its caption and links to the other themes and to Italian, is in the
  [gallery](../../../assets/README.md).** This page shows the main ones.
- [`tools/mockup_lib.py`](../../../tools/mockup_lib.py) holds the tokens (the same values as `Theme.lua`), the fonts and
  the locale reader; [`tools/scenery.py`](../../../tools/scenery.py) the simple landscapes behind the popups.
- `Tests/check_mockups.py` (part of `Tests/run_tests.py`) fails when a token of the library differs from `Theme.lua`, when
  a scene does not build, or when an image is missing or left over. `Tests/check_theme_colors.py` fails when a colour is
  written in `UI/` outside `Theme.lua`.

## The design system

One sheet for each theme: the 40 colour tokens, the buttons (on and not available), switches, the segmented control, the
select menu, fields, the slider, chips, badges, the icons, the table, the bar and the result lines, the type roles, the
two kinds of card and a dialog.

| Nebula (dark, the default) | Aurora (light) | Accord (teal and gold) |
|---|---|---|
| ![Illustrative mockup: the design system in Nebula](au-design-system-nebula-en.webp) | ![Illustrative mockup: the design system in Aurora](au-design-system-aurora-en.webp) | ![Illustrative mockup: the design system in Accord](au-design-system-accord-en.webp) |

Italian: [Nebula](au-design-system-nebula-it.webp), [Aurora](au-design-system-aurora-it.webp), [Accord](au-design-system-accord-it.webp).

Beside the sister addon Azeroth Accord, element by element: [accord-comparison.md](../accord-comparison.md).

## The windows and popups in the three themes

| Scene | Nebula | Aurora | Accord |
|---|---|---|---|
| The main window: the journal | ![Illustrative mockup: The main window: the journal in Nebula](au-journal-nebula-en.webp) | ![Illustrative mockup: The main window: the journal in Aurora](au-journal-aurora-en.webp) | ![Illustrative mockup: The main window: the journal in Accord](au-journal-accord-en.webp) |
| Relationships | ![Illustrative mockup: Relationships in Nebula](au-relationships-nebula-en.webp) | ![Illustrative mockup: Relationships in Aurora](au-relationships-aurora-en.webp) | ![Illustrative mockup: Relationships in Accord](au-relationships-accord-en.webp) |
| A person beside the list | ![Illustrative mockup: A person beside the list in Nebula](au-relationship-person-nebula-en.webp) | ![Illustrative mockup: A person beside the list in Aurora](au-relationship-person-aurora-en.webp) | ![Illustrative mockup: A person beside the list in Accord](au-relationship-person-accord-en.webp) |
| Character soul | ![Illustrative mockup: Character soul in Nebula](au-soul-nebula-en.webp) | ![Illustrative mockup: Character soul in Aurora](au-soul-aurora-en.webp) | ![Illustrative mockup: Character soul in Accord](au-soul-accord-en.webp) |
| Settings > Appearance | ![Illustrative mockup: Settings > Appearance in Nebula](au-settings-look-nebula-en.webp) | ![Illustrative mockup: Settings > Appearance in Aurora](au-settings-look-aurora-en.webp) | ![Illustrative mockup: Settings > Appearance in Accord](au-settings-look-accord-en.webp) |
| Info | ![Illustrative mockup: Info in Nebula](au-settings-info-nebula-en.webp) | ![Illustrative mockup: Info in Aurora](au-settings-info-aurora-en.webp) | ![Illustrative mockup: Info in Accord](au-settings-info-accord-en.webp) |
| The narrator box and the Speak button | ![Illustrative mockup: The narrator box and the Speak button in Nebula](au-narrator-nebula-en.webp) | ![Illustrative mockup: The narrator box and the Speak button in Aurora](au-narrator-aurora-en.webp) | ![Illustrative mockup: The narrator box and the Speak button in Accord](au-narrator-accord-en.webp) |
| The narrator's history | ![Illustrative mockup: The narrator's history in Nebula](au-narrator-history-nebula-en.webp) | ![Illustrative mockup: The narrator's history in Aurora](au-narrator-history-aurora-en.webp) | ![Illustrative mockup: The narrator's history in Accord](au-narrator-history-accord-en.webp) |
| NPC dialogue | ![Illustrative mockup: NPC dialogue in Nebula](au-dialogue-nebula-en.webp) | ![Illustrative mockup: NPC dialogue in Aurora](au-dialogue-aurora-en.webp) | ![Illustrative mockup: NPC dialogue in Accord](au-dialogue-accord-en.webp) |
| The romance popup | ![Illustrative mockup: The romance popup in Nebula](au-romance-nebula-en.webp) | ![Illustrative mockup: The romance popup in Aurora](au-romance-aurora-en.webp) | ![Illustrative mockup: The romance popup in Accord](au-romance-accord-en.webp) |
| The emote wheel | ![Illustrative mockup: The emote wheel in Nebula](au-emote-wheel-nebula-en.webp) | ![Illustrative mockup: The emote wheel in Aurora](au-emote-wheel-aurora-en.webp) | ![Illustrative mockup: The emote wheel in Accord](au-emote-wheel-accord-en.webp) |
| The first-run guide | ![Illustrative mockup: The first-run guide in Nebula](au-wizard-nebula-en.webp) | ![Illustrative mockup: The first-run guide in Aurora](au-wizard-aurora-en.webp) | ![Illustrative mockup: The first-run guide in Accord](au-wizard-accord-en.webp) |
| A consent | ![Illustrative mockup: A consent in Nebula](au-consent-nebula-en.webp) | ![Illustrative mockup: A consent in Aurora](au-consent-aurora-en.webp) | ![Illustrative mockup: A consent in Accord](au-consent-accord-en.webp) |

Colour vision, where a state has a colour and, in the two deficiency modes, a shape too:

| Normal | Red-green | Blue-yellow |
|---|---|---|
| ![Illustrative mockup: the states in normal colour vision](au-colour-vision-accord-normal-en.webp) | ![Illustrative mockup: the states in the red-green mode](au-colour-vision-accord-rg-en.webp) | ![Illustrative mockup: the states in the blue-yellow mode](au-colour-vision-accord-by-en.webp) |

## Side by side with the sister addon

Finland Dragon Credit Points (FDCP) is the source of the look ([its spec](https://github.com/Finland6738/finland-dragon-credit-points/blob/main/docs/specs/ui-style.md)).
Its pictures are linked from its own repository; they are not copied here.

| Azeroth Unspoken | FDCP | What is the same, what differs |
|---|---|---|
| ![Illustrative mockup: the design system of Azeroth Unspoken](au-design-system-nebula-en.webp) | ![FDCP mockup: its design system](https://raw.githubusercontent.com/Finland6738/finland-dragon-credit-points/main/docs/specs/mockups/fdcp-design-system-en.webp) | The same fonts and token names. AU now takes its values, button kinds and third theme from Azeroth Accord: see [accord-comparison.md](../accord-comparison.md). |
| ![Illustrative mockup: the Info section of Azeroth Unspoken](au-settings-info-nebula-en.webp) | ![FDCP mockup: its Info page](https://raw.githubusercontent.com/Finland6738/finland-dragon-credit-points/main/docs/specs/mockups/fdcp-about-en.webp) | The same credits: made by Finland, the NEBULA community and its logo, the licence, the fan-made notice, the Ko-fi link to copy with Ctrl+C (the addon's only link). In AU it is the last icon of the window's side bar. |
| ![Illustrative mockup: the journal of Azeroth Unspoken](au-journal-nebula-en.webp) | ![FDCP mockup: its Credits tab](https://raw.githubusercontent.com/Finland6738/finland-dragon-credit-points/main/docs/specs/mockups/fdcp-credits-en.webp) | The same title bar (round logo, Orbitron title, mono subtitle, close box), tabs with an accent bar, a sortable table with mono numbers in `accent-text`. Both are one window with tabs; AU adds the side bar of icons of Azeroth Accord. |
| ![Illustrative mockup: the journal of Azeroth Unspoken in Aurora](au-journal-aurora-en.webp) | ![FDCP mockup: its Credits tab in Aurora](https://raw.githubusercontent.com/Finland6738/finland-dragon-credit-points/main/docs/specs/mockups/fdcp-credits-aurora-en.webp) | The light theme Aurora: the same tokens in both addons. |
| ![Illustrative mockup: the narrator box of Azeroth Unspoken](au-narrator-nebula-en.webp) | ![FDCP mockup: its roll popup](https://raw.githubusercontent.com/Finland6738/finland-dragon-credit-points/main/docs/specs/mockups/fdcp-roll-popup-en.webp) | A frame over the game world: the same panel, primary and ghost buttons. The narrator box is translucent (its opacity is a setting, never under the floor that keeps 4.5:1 over any world) and coloured by the voice on screen. |
