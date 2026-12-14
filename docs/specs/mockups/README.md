# Mockups of the interface style

> The pictures of [ui-style.md](../ui-style.md) (Italian twin: [ui-style.it.md](../ui-style.it.md)), made by
> [`tools/make_mockups.py`](../../../tools/make_mockups.py) in UI-ECO step UI-8.

**Every image here is an illustrative mockup, not an in-game screenshot.** Each one is drawn from the addon's code: the
sizes and anchors of `AzerothUnspoken/UI/`, the 40 tokens of `UI/Theme.lua` (the three themes), the widgets of
`UI/Widgets.lua` and the texts of the locale files (English and Italian). Nothing has been tried in the game client yet:
the fonts, the 9-slice shapes, the glows and the animations may look different there. The characters are invented, the
icons are Google's Material Symbols (Apache 2.0, [third-party.md](../../third-party.md)), the only pictures are the addon's own
logo and the NEBULA community logo (used with its owner's permission). No Blizzard art.

## How they are made

```
.venv/Scripts/python -I -X utf8 tools/make_mockups.py              every image (each scene in its looks, in 2 languages)
.venv/Scripts/python -I -X utf8 tools/make_mockups.py journal      only the scenes whose name contains the word
.venv/Scripts/python -I -X utf8 tools/make_mockups.py --lang it    only one language
```

- [`tools/mockup_lib.py`](../../../tools/mockup_lib.py) holds the tokens (the same values as `Theme.lua`), the fonts the
  addon ships (Orbitron, Outfit, JetBrains Mono, loaded from `AzerothUnspoken/Media/Fonts/`), the widgets as HTML and CSS
  and `L(lang, key)`, which reads the locale files with the addon's own registration call.
- **Nothing of the addon is drawn by hand** (the windows since UI-AC2, the main window since UI-AC3, the popups since UI-AC4): [`tools/ui_render.py`](../../../tools/ui_render.py) runs the addon's own Lua in the mock client of the
  tests, with the real fonts measured, and draws the frames it makes. Only the swatches of the design system are HTML, and the landscape behind the popups is a simple drawing.
- The wiki's pictures and the `assets/` gallery are still the ones of [`docs/design/mockups/tools/components.py`](../../design/mockups/tools/components.py), drawn by hand, until UI-AC5.
- `Tests/check_mockups.py` (part of `Tests/run_tests.py`) fails when a token of the library differs from `Theme.lua`,
  when `docs/design/mockups/mockups.css` is not the one the library writes, when a scene does not build, or when an image
  is missing or left over. `Tests/check_theme_colors.py` fails when a colour is written in `UI/` outside `Theme.lua`.

The files are named `au-<scene>-<theme>-<lang>.webp` (`au-colour-vision-accord-<mode>-<lang>.webp` for the colour-vision modes): unique names, because the wiki publishes every image in one folder.

## The design system

| Nebula (dark, the default) | Aurora (light) |
|---|---|
| ![Illustrative mockup: the tokens, widgets and fonts of the Nebula theme](au-design-system-nebula-en.webp) | ![Illustrative mockup: the tokens, widgets and fonts of the Aurora theme](au-design-system-aurora-en.webp) |

The 40 tokens: the 34 of Azeroth Accord, with the same names and values, and the six voices of the narrator
(`voice-narrator`, `voice-inner`, `voice-character`, `voice-npc`, `voice-bard`, `voice-romance`, spec section 2.3). The buttons are the seven kinds of
`W.Button` (filled, tonal, outlined, text, quiet, danger, romance), on and not available; the badges are the five tones of `W.Badge`; Orbitron is
written in capitals only. Italian: [Nebula](au-design-system-nebula-it.webp), [Aurora](au-design-system-aurora-it.webp). In the Accord theme: [English](au-design-system-accord-en.webp), [Italian](au-design-system-accord-it.webp).

## Every window in both themes

| Scene | Nebula | Aurora |
|---|---|---|
| Narrator box, proposal and speak button | ![Illustrative mockup: the narrator box in Nebula](au-narrator-nebula-en.webp) | ![Illustrative mockup: the narrator box in Aurora](au-narrator-aurora-en.webp) |
| Journal | ![Illustrative mockup: the journal in Nebula](au-journal-nebula-en.webp) | ![Illustrative mockup: the journal in Aurora](au-journal-aurora-en.webp) |
| Relationships | ![Illustrative mockup: the relationships list in Nebula](au-relationships-nebula-en.webp) | ![Illustrative mockup: the relationships list in Aurora](au-relationships-aurora-en.webp) |
| A person beside the list | ![Illustrative mockup: a person in the side sheet, in Nebula](au-relationship-person-nebula-en.webp) | ![Illustrative mockup: the same page in Aurora](au-relationship-person-aurora-en.webp) |
| A section of the journal with nothing in it | ![Illustrative mockup: the empty Facts page in Nebula](au-journal-empty-nebula-en.webp) | ![Illustrative mockup: the empty Facts page in Aurora](au-journal-empty-aurora-en.webp) |
| A question before something is lost | ![Illustrative mockup: the dialog in Nebula](au-dialog-nebula-en.webp) | ![Illustrative mockup: the dialog in Aurora](au-dialog-aurora-en.webp) |
| Soul | ![Illustrative mockup: the character soul in Nebula](au-soul-nebula-en.webp) | ![Illustrative mockup: the character soul in Aurora](au-soul-aurora-en.webp) |
| First-run guide | ![Illustrative mockup: the first-run guide in Nebula](au-wizard-nebula-en.webp) | ![Illustrative mockup: the first-run guide in Aurora](au-wizard-aurora-en.webp) |
| Info | ![Illustrative mockup: the Info section in Nebula, with the dark NEBULA logo](au-settings-info-nebula-en.webp) | ![Illustrative mockup: the Info section in Aurora, with the light NEBULA logo](au-settings-info-aurora-en.webp) |
| NPC dialogue | ![Illustrative mockup: the NPC dialogue in Nebula](au-dialogue-nebula-en.webp) | ![Illustrative mockup: the NPC dialogue in Aurora](au-dialogue-aurora-en.webp) |
| The Bard's box and a share (ADR 0060) | ![Illustrative mockup: the Bard's box in Nebula](au-bard-nebula-en.webp) | ![Illustrative mockup: the Bard's box in Aurora](au-bard-aurora-en.webp) |

Every scene also exists in Italian: replace `-en` with `-it` in the file name.

## The main window (UI-AC3)

Each scene is in the three themes and in two languages: change `nebula` and `en` in the name of the file.

| Scene | English | Italian |
|---|---|---|
| Settings > General | ![Illustrative mockup: Settings > General, in English](au-settings-general-nebula-en.webp) | ![Illustrative mockup: Settings > General, in Italian](au-settings-general-aurora-it.webp) |
| Settings > Appearance | ![Illustrative mockup: Settings > Appearance, in English](au-settings-look-accord-en.webp) | ![Illustrative mockup: Settings > Appearance, in Italian](au-settings-look-accord-it.webp) |
| Settings > Narrator | ![Illustrative mockup: Settings > Narrator, in English](au-settings-narrator-accord-en.webp) | ![Illustrative mockup: Settings > Narrator, in Italian](au-settings-narrator-accord-it.webp) |
| Settings > Chat | ![Illustrative mockup: Settings > Chat, in English](au-settings-chat-nebula-en.webp) | ![Illustrative mockup: Settings > Chat, in Italian](au-settings-chat-aurora-it.webp) |
| Settings > NPCs | ![Illustrative mockup: Settings > NPCs, in English](au-settings-npcs-nebula-en.webp) | ![Illustrative mockup: Settings > NPCs, in Italian](au-settings-npcs-aurora-it.webp) |
| Settings > Emote wheel | ![Illustrative mockup: Settings > Emote wheel, in English](au-settings-wheel-nebula-en.webp) | ![Illustrative mockup: Settings > Emote wheel, in Italian](au-settings-wheel-aurora-it.webp) |
| Relationships > Options | ![Illustrative mockup: Relationships > Options, in English](au-relationship-options-nebula-en.webp) | ![Illustrative mockup: Relationships > Options, in Italian](au-relationship-options-aurora-it.webp) |
| A text to copy, over its page | ![Illustrative mockup: A text to copy, over its page, in English](au-export-nebula-en.webp) | ![Illustrative mockup: A text to copy, over its page, in Italian](au-export-aurora-it.webp) |
| The smallest window, with the largest text and the names on the side bar | ![Illustrative mockup: The smallest window, with the largest text and the names on the side bar, in English](au-window-small-accord-en.webp) | ![Illustrative mockup: The smallest window, with the largest text and the names on the side bar, in Italian](au-window-small-accord-it.webp) |
| The narrator beside the window: with no room around it, a strip of its own | ![Illustrative mockup: The narrator beside the window: with no room around it, a strip of its own, in English](au-window-narrator-nebula-en.webp) | ![Illustrative mockup: The narrator beside the window: with no room around it, a strip of its own, in Italian](au-window-narrator-aurora-it.webp) |
| The menu of the Speak button | ![Illustrative mockup: The menu of the Speak button, in English](au-speak-menu-nebula-en.webp) | ![Illustrative mockup: The menu of the Speak button, in Italian](au-speak-menu-aurora-it.webp) |
| The game's own Settings: the same pages in one column | ![Illustrative mockup: The game's own Settings: the same pages in one column, in English](au-settings-client-accord-en.webp) | ![Illustrative mockup: The game's own Settings: the same pages in one column, in Italian](au-settings-client-accord-it.webp) |

## The popups (UI-AC4)

Each scene is in the three themes and in two languages: change `nebula` and `en` in the name of the file.

| Scene | English | Italian |
|---|---|---|
| The narrator box: the voices, a proposal, its editor, the menu of the channel | ![Illustrative mockup: The narrator box: the voices, a proposal, its editor, the menu of the channel, in English](au-narrator-nebula-en.webp) | ![Illustrative mockup: the narrator box, in Italian](au-narrator-aurora-it.webp) |
| The narrator's history, and the tooltip of the Speak button | ![Illustrative mockup: The narrator's history, and the tooltip of the Speak button, in English](au-narrator-history-aurora-en.webp) | ![Illustrative mockup: the history, in Italian](au-narrator-history-accord-it.webp) |
| The largest text of the narrator and of the NPC dialogue | ![Illustrative mockup: The largest text of the narrator and of the NPC dialogue, in English](au-text-large-accord-en.webp) | ![Illustrative mockup: the largest text, in Italian](au-text-large-nebula-it.webp) |
| The four marks of the voice | ![Illustrative mockup: The four marks of the voice, in English](au-voice-marks-nebula-en.webp) | ![Illustrative mockup: the four marks, in Italian](au-voice-marks-aurora-it.webp) |
| The Bard's box and a share under way | ![Illustrative mockup: The Bard's box and a share under way, in English](au-bard-aurora-en.webp) | ![Illustrative mockup: the Bard, in Italian](au-bard-accord-it.webp) |
| The NPC dialogue: the offer, long answers with their keys, a flirt | ![Illustrative mockup: The NPC dialogue: the offer, long answers with their keys, a flirt, in English](au-dialogue-accord-en.webp) | ![Illustrative mockup: the NPC dialogue, in Italian](au-dialogue-nebula-it.webp) |
| The romance popup: a declaration and a date | ![Illustrative mockup: The romance popup: a declaration and a date, in English](au-romance-nebula-en.webp) | ![Illustrative mockup: the romance popup, in Italian](au-romance-aurora-it.webp) |
| The last page of the guide | ![Illustrative mockup: The last page of the guide, in English](au-wizard-keys-aurora-en.webp) | ![Illustrative mockup: the last page of the guide, in Italian](au-wizard-keys-accord-it.webp) |
| A consent in the guide, while it is read | ![Illustrative mockup: A consent in the guide, while it is read, in English](au-wizard-consent-accord-en.webp) | ![Illustrative mockup: a consent in the guide, in Italian](au-wizard-consent-nebula-it.webp) |
| A consent over the settings, ready | ![Illustrative mockup: A consent over the settings, ready, in English](au-consent-nebula-en.webp) | ![Illustrative mockup: a consent, in Italian](au-consent-aurora-it.webp) |
| The emote wheel: held, and with one press | ![Illustrative mockup: The emote wheel: held, and with one press, in English](au-emote-wheel-aurora-en.webp) | ![Illustrative mockup: the emote wheel, in Italian](au-emote-wheel-accord-it.webp) |

## UI-AC1: the Accord theme, colour vision and the voice mark

A small set; every window in the three themes is step UI-AC5.

| Scene | Pictures |
|---|---|
| The Accord theme | ![Illustrative mockup: the narrator box in the Accord theme](au-narrator-accord-en.webp) ![Illustrative mockup: the journal in the Accord theme](au-journal-accord-en.webp) |
| More windows in Accord (UI-AC2) | ![Illustrative mockup: the Relationships list in Accord](au-relationships-accord-en.webp) ![Illustrative mockup: a person's page in Accord](au-relationship-person-accord-en.webp) ![Illustrative mockup: the soul window in Accord](au-soul-accord-en.webp) ![Illustrative mockup: the dialog in Accord](au-dialog-accord-en.webp) ![Illustrative mockup: an empty section in Accord](au-journal-empty-accord-en.webp) |
| Settings, with the themes and the colour vision | ![Illustrative mockup: the Appearance section in Accord](au-settings-look-accord-en.webp) ![Illustrative mockup: the Appearance section in Aurora](au-settings-look-aurora-en.webp) |
| The four marks of the voice | ![Illustrative mockup: bar, small square, large square and band in Accord](au-voice-marks-accord-en.webp) ![Illustrative mockup: the four marks in Aurora](au-voice-marks-aurora-en.webp) |
| Colour vision: normal, red-green, blue-yellow | ![Illustrative mockup: the states in normal colour vision](au-colour-vision-accord-normal-en.webp) ![Illustrative mockup: the states in the red-green mode](au-colour-vision-accord-rg-en.webp) ![Illustrative mockup: the states in the blue-yellow mode](au-colour-vision-accord-by-en.webp) |

Nebula: [Appearance](au-settings-look-nebula-en.webp), [voice marks](au-voice-marks-nebula-en.webp).

## Side by side with the sister addon

Finland Dragon Credit Points (FDCP) is the source of the look ([its spec](https://github.com/Finland6738/finland-dragon-credit-points/blob/main/docs/specs/ui-style.md)).
Its pictures are linked from its own repository; they are not copied here.

| Azeroth Unspoken | FDCP | What is the same, what differs |
|---|---|---|
| ![Illustrative mockup: the design system of Azeroth Unspoken](au-design-system-nebula-en.webp) | ![FDCP mockup: its design system](https://raw.githubusercontent.com/Finland6738/finland-dragon-credit-points/main/docs/specs/mockups/fdcp-design-system-en.webp) | The same 27 tokens and values, the same fonts and button kinds. AU adds the five voice tokens and the `danger` and `text` buttons; FDCP's third theme (Drago) is not here. |
| ![Illustrative mockup: the Info section of Azeroth Unspoken](au-settings-info-nebula-en.webp) | ![FDCP mockup: its Info page](https://raw.githubusercontent.com/Finland6738/finland-dragon-credit-points/main/docs/specs/mockups/fdcp-about-en.webp) | The same credits: made by Finland, the NEBULA community and its logo, the licence, the fan-made notice, the Ko-fi link to copy with Ctrl+C (the addon's only link). In AU it is the seventh section of the client's Settings page, not a tab of the window. |
| ![Illustrative mockup: the journal of Azeroth Unspoken](au-journal-nebula-en.webp) | ![FDCP mockup: its Credits tab](https://raw.githubusercontent.com/Finland6738/finland-dragon-credit-points/main/docs/specs/mockups/fdcp-credits-en.webp) | The same 52-unit title bar (round logo, Orbitron title, mono subtitle, close box), tabs with a 2-unit accent bar, a sortable table with mono numbers in `accent-text`. AU keeps a separate window for each subject (decision 1 of the plan); FDCP has one window with tabs. |
| ![Illustrative mockup: the journal of Azeroth Unspoken in Aurora](au-journal-aurora-en.webp) | ![FDCP mockup: its Credits tab in Aurora](https://raw.githubusercontent.com/Finland6738/finland-dragon-credit-points/main/docs/specs/mockups/fdcp-credits-aurora-en.webp) | The light theme Aurora: the same tokens in both addons. |
| ![Illustrative mockup: the narrator box of Azeroth Unspoken](au-narrator-nebula-en.webp) | ![FDCP mockup: its roll popup](https://raw.githubusercontent.com/Finland6738/finland-dragon-credit-points/main/docs/specs/mockups/fdcp-roll-popup-en.webp) | A frame over the game world: the same panel, primary and ghost buttons. The narrator box is translucent (its opacity is a setting, never under the floor that keeps 4.5:1 over any world) and coloured by the voice on screen. |
