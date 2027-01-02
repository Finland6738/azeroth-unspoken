# The refactor with azeroth-kit

***Planned, not started: the owner opens it.*** Written on 2027-01-01 against `azeroth-kit` `v1.0.0` and `main` at `e8bd656`. It is a proposal: reading, and measures on the computer; nothing was tried in the game.

**Goal:** the theme, the widgets, the media and the common tools come from [the kit](https://github.com/Finland6738/azeroth-kit), and no copy of them is left here ([ADR 0068](adr/0068-shared-code-comes-from-azeroth-lib-and-the-kit.md)). Round 1, the kit in the repository at its tag, is done ([ADR 0071](adr/0071-the-kit-enters-fetched-beside-the-addon-not-loaded-not-shipped.md)).

**Exit criterion:** every step below is ticked, the player has lost no setting, and a release with the kit is out.

## Rules

1. One step, one session, one pull request, with the [rules of the roadmap](../ROADMAP.md#rules-for-every-step-session). One step replaces one thing, and the old code goes away in the same pull request.
2. What is missing in the kit is asked there and comes with a new tag. It is never copied here.
3. The look changes a little. The owner sees the new pictures of a step before it is merged.
4. Each step runs the tests of what it touches. The whole suite runs once, with the code finished, before the release. Two tests that fail already are looked at before it ([the port to azeroth-lib](../ROADMAP.md#what-is-left-to-refactor-with-the-library)).

## What `v1.1.0` changes for this plan

Taken on 2027-01-02, after the plan was written; the rest of the page was read and measured on `v1.0.0`. None of it was tried in the game.

- **A name in another alphabet** takes a font that draws it, when it is written with `Theme.SetText`: so the names of players are written with it, and a text is measured after it is written. For Korean, Chinese and Japanese and the rest, the addon takes the kit's other alphabets as one more external (9.1 MB on the disk, 5.0 in the download). The numbers below leave them out: to decide with KIT-5.
- **The colour of what is on** is a new choice of the player, `activeColour`: teal at first, or the colour of the theme. With it come four new texts, in both languages (KIT-4).
- **A family in a folder loaded when it is needed** is now possible, for the tables for example. The plan does not use it; it would change KIT-1.
- **The mock client** can move the clock without running timers, say who listens to an event, end the animations and add a method to a type of widget. `EnableMouse` now gives back the clicks that `SetMouseClickEnabled(false)` took away (KIT-3).
- Nothing [asked of the kit](#asked-of-the-kit) below came with it.

## What becomes of each part

**Replaced** = the kit's takes its place. **Ours** = it stays, and why. **Missing** = asked of the kit first.

### Look and media

| Part of ours | What becomes of it |
|---|---|
| `UI/Theme.lua`: engine, tokens, contrast, pixels, edges, type roles | **Replaced** by `Kit.Theme`. Tokens with another name: `ok`, `warn`, `err`, `on-error` are `success`, `warning`, `danger`, `on-danger`. The six `voice-*` are in the kit |
| The themes Nebula, Aurora, Accord | **Replaced** by Nebula, Aurora, Comet. Nebula changes one colour of ours (`control-active`), Aurora one (`ok`, also in the blue-yellow mode). Comet is not Accord under another name: 30 of the 40 change ([below](#what-the-owner-decided)) |
| The colour-vision modes `normal`, `rg`, `by` | **Replaced** by the palettes `standard`, `red-green`, `blue-yellow`. High contrast is new for the player |
| `Theme.Cue` and `WithCue` (the sign beside a colour) | **Replaced** by the icons of the kit's outcomes (Badge, Alert, Message) |
| Fonts: Outfit, JetBrains Mono, Orbitron | **Replaced**: the same families in the kit. *Easier to read* is new for the player |
| `symbols.tga`: 72 icons, 28 also filled | **Replaced**: all 72, and all 28 filled, are in the kit under the same Material names |
| `rr_*`, `pill`, `circle*`, `shadow`, `glow_*` | **Replaced** by the shapes of the kit |
| `disc_256`, `ring_256`, `wedge_4` to `wedge_12`, `blob_radial` | **Ours**: only the emote wheel and its surroundings draw them |
| The logos, of the addon and of NEBULA | **Ours**: pictures with their own terms |
| `UI/Assets.lua` | **Ours**, much shorter: the wheel, the logos, the voices |
| `UI/Motion.lua` | **Replaced** by `Kit.Motion` |

### Widgets

| Part of ours | What becomes of it |
|---|---|
| `W.Button`, `W.IconButton`, `W.Badge`, `W.Icon`, `W.Text`, `W.Divider`, `W.Tooltip`, `W.ThinBar` | **Replaced** by Button, IconButton, Badge, Icon, Text, Divider, Tooltip, Progress. Our kind *quiet* is the variant `text` |
| The kind *romance* of a button | **Missing**: a button in the colour `voice-romance` |
| `W.WideButton`: words on several lines, higher with them, an icon before, room at the end | **Missing**. The answers of an NPC and of the romance need it |
| An icon button that grows with the player's text | **Missing**: `fontSize` is in Text, Button, Badge, Select, TextBox and TextArea only |
| `W.Card`, `W.ChoiceCard` | **Replaced** by Card (`chosen`, `onClick`) |
| `W.Switch`, `W.Slider`, `W.Select`, the menu, `W.ChoiceList`, `W.Options`, `W.Chip`, `W.ChipRow` | **Replaced** by Switch, Range, Select, Menu, RadioGroup, ButtonGroup, Chip, ChipGroup. That `W.Options` becomes a menu when there is no room is ours, in a few lines |
| `W.EditBox`, `W.TextArea`, `W.FormKeys`, `W.Form` | **Replaced** by TextBox, CopyBox (the export, our only text on several lines, read only), Field and Form. The kit's TextArea is not needed today; its known defect at `v1.0.0`, words not always selectable with the mouse after something was written, counts only if a window of ours lets the player write on several lines |
| `W.ScrollArea`, `W.ScrollBar`, `W.DataTable`, `W.SideSheet` | **Replaced** by ScrollArea, Table, Drawer |
| `W.Sheet`: a story or a song, lines that wrap, with a date and buttons at their right | **Missing** in part: the kit's Sheet has no buttons in a line, and the rows of a List have one height |
| `W.Grid`, `W.Flow`, `W.FlowEnd`, `W.Foot` | **Replaced** by Layout (`grid`, `flow`, `justify`). How many cards stand side by side at a width (`W.Columns`) is ours. To try: a row that breaks and ends at the right, with one thing at its left |
| `W.GlossButton`, `W.Skeleton`, `W.SortMenu`, `W.Segmented` alone | **Deleted**: no window uses them |
| `W.CatchKeys`, `W.EscapeKey`, `W.CloseOnEscape` | **Replaced** by `Kit.Keys`, but for the keys of the wheel, held down, which are ours |

### Windows

| Part of ours | What becomes of it |
|---|---|
| `UI/MainWindow.lua`, `W.Window`, `W.TitleBar` | **Replaced** by Window and TitleBar. The pause in the title bar and the room beside the narrator (`Dock`) are ours |
| `UI/Shell.lua`: rail, tab row, snackbar, export | **Replaced** by Nav, Tabs, Message, CopyBox. The list of destinations and their pages is ours |
| `W.Dialog`, `W.Snackbar`; the consents | **Replaced** by Dialog and Message. What is asked, and when, is ours |
| `UI/Windows.lua`: the free boxes avoid each other and the windows | **Replaced** for the windows, which the kit piles. **Ours** for the free boxes |
| The narrator and its history, the dialogue, the romance, the Speak button, the emote wheel | **Ours**, drawn with the theme and the widgets of the kit. Nothing in the kit is like them |
| Journal, Relationships, Soul, Settings, the guide | **Ours**: what the pages say. Their widgets change |

### Tests and tools

| Part of ours | What becomes of it |
|---|---|
| `Tests/MockWoWAPI.lua` | **Replaced** by the kit's mock client and its domains. **Ours**: what loads our packs, and the parts of the game only this addon asks (Total RP 3, emotes, gossip) |
| `Tests/harness.py`, `run_fast.py`, `run_tests.py` | **Ours**: the content counts, the validator and the benchmarks. The Lua files may later run with the kit's `test` |
| `TestTheme`, `TestWidgets`, `TestLayout`, `TestAssets`, `check_media`, `check_theme_colors` | **Deleted** where they test the kit; the rest stays, on our windows |
| `tools/make_fonts.py`, `make_icons.py`, `check_colour_vision.py` | **Deleted**: the kit makes and checks those |
| `tools/make_media.py` | **Ours**, shorter: the wheel and the logos |
| `tools/check_pr_docs.py`, `sync_wiki.py` and their workflows | **Replaced** by `check-pr-docs`, `sync-wiki` and the kit's workflows. **Missing**: a folder that ships apart, as the 18+ pack, cannot be named in `kit.toml`, so the rule would not see it |
| `tools/package_release.py`, `install_addon.py`, `fetch_libs.py` | **Ours**: two zips, the licences of the texts, the retired folders. The kit's `check-package` works out one package from `.pkgmeta` |
| The kit's `check-addon` | **Added**, with exceptions. Tried on 2027-01-01 in 58 seconds: 45,959 problems, of which 45,792 are "a text written in the code", nearly all our phrases. The data folders go in `[allow.texts]`, and `languages` in `[skip]`: our language files have another shape, and `check_locale.py` reads them |
| `tools/ui_render.py`, `mockup_lib.py`, `make_mockups.py` | **Ours**, moved to the kit's mock client: the kit makes no pictures of an addon |
| `tools/archive/`, `build_codec.py`, `languages.py`, `build_assets.py`, `scenery.py` | **Ours**: content and pictures |

## What the player keeps

`KitSettings.get` and `set` read and write **the saved names of today**. So nothing is converted, nothing is lost, and release 0.3.9 can still read the file (*proposed*).

| Setting of today | In the kit |
|---|---|
| `ui.theme`: `nebula`, `aurora`, `accord` | `theme`: `nebula`, `aurora`, `comet` |
| `ui.vision`: `normal`, `rg`, `by` | `palette`: `standard`, `red-green`, `blue-yellow` |
| `ui.neon`, `ui.animations` | `effects`, `animations` |
| `ui.fontSource`: `addon`, `game` | `font`: `kit`, `game`; `readable` is a new value |
| `ui.textSize`: `normal`, `large`, `larger` (100, 115, 130 %) | `textSize`: the same three. Today it counts in the main window only, in the kit everywhere: [decided](#what-the-owner-decided) |
| `ui.windowScale`: 0.8 to 1.5, by 0.1 | `scale`: 80 to 150 %, by 10. A value between two steps takes the nearest |
| `ui.narrator.fontSize` (12 to 28), `ui.dialogue.fontSize` (12 to 24) | the option `fontSize` and `Theme.Font(text, kind, points)`, from 12 to 34. Not seen in the game |
| `ui.railLabels` | the variant of Nav: `side-menu` or `icons-only` |
| the place and size of the main window, for each character | `window.<id>`: also the centre, from the middle of the screen, in the screen's units |
| the order of the tables, for each character | `table.<id>` |
| the voice's mark, the opacity, the duration, the history, the wheel, the places of the free boxes, the last page | not of the kit: they stay as they are |

New for the player, off at first: high contrast, and the font that is easier to read.

## Memory and download

Orders of size: Lua 5.1 on a mock client, after a full collection, 2027-01-01. Not the game.

| | KB |
|---|---|
| The addon today, a warrior at login, in English | about 28,300 |
| of which the interface | about 1,300 |
| of which what the kit replaces (`Assets`, `Theme`, `Motion`, `Widgets*`) | about 510 |
| The core of the kit | about 1,200 |
| The families needed here, loaded in order after the core: Base 116, Inputs with what it needs 393, Choices 146, Content 152, Data 115, Feedback with its parts 217, Navigation 125, Windows 241 | about 1,510 |
| **What the addon gains at the end** | **about 2,200, or 8 %** |

- *Inputs* brings Actions with it. *Charts* (869) and *Game* (495) are never loaded: nothing here draws a chart or a unit.
- The windows lose some of their own code too, so the end is a little less. Between KIT-4 and KIT-12 both are loaded, and it is a little more.
- On the disk the kit ships 223 files, about 12.5 MB (1.2 MB in the zip). About 1.9 MB of our media go away (0.3 MB in the zip). The other alphabets of the kit (9 MB) stay out.

## The steps

None is started. Model and effort are proposals, looked at again when a step opens.

| | Step | What it does | What it deletes | Model / effort |
|---|---|---|---|---|
| [ ] | **KIT-1 The package takes the kit** | `package_release.py` takes the kit of the tag named at the commit it packs, compares it with a SHA-256 written here, and puts `Kit.xml`, `UI/`, `Media/` without the other alphabets and `LICENSE` in `AzerothUnspoken/Libs/AzerothKit/` of the main zip, never in the 18+ one. The installer and the tests find it in the same place. Behind a switch that KIT-4 turns on, so the download does not change yet | nothing | Opus · high |
| [ ] | **KIT-2 The common tools** | `check-addon` with its exceptions, `check-pr-docs`, `sync-wiki`, the kit's workflows. The required check of the repository changes its name: the owner's hand | `check_pr_docs.py`, `sync_wiki.py`, two workflows | Sonnet · high |
| [ ] | **KIT-3 The mock client** | The tests and the pictures run on the kit's mock client. Files that look inside ours are written again. If it is too much for one pull request: engine and systems first, then the interface | most of `MockWoWAPI.lua` | Opus · high |
| [ ] | **KIT-4 The theme** | The game loads the kit: `KitSettings`, the settings above, the texts the kit asks, in both languages, the three themes and the palettes. Our `Theme` names become a thin door to the kit's. The switch of KIT-1 and the checks of round 1 turn round | the engine, tokens and palettes of `Theme.lua`, `check_colour_vision.py` | Opus · high |
| [ ] | **KIT-5 The media** | Fonts, icons and shapes of the kit | 1.9 MB of `Media/`, `make_fonts.py`, `make_icons.py`, most of `make_media.py` and `Assets.lua` | Sonnet · high |
| [ ] | **KIT-6 Motion and keyboard** | `Kit.Motion`, and `Kit.Keys` for Escape, Tab and Enter | `Motion.lua`, `CatchKeys`, `EscapeKey`, `CloseOnEscape` | Opus · medium |
| [ ] | **KIT-7 Buttons, texts, cards** | Button, IconButton, Badge, Icon, Text, Divider, Tooltip, Progress, Card, where the size is not the player's | their `W.*`, `ThinBar.lua`, `Gloss.lua`, `Tooltip.lua` | Sonnet · high |
| [ ] | **KIT-8 Choices and fields** | Settings, Soul and the forms: Switch, Range, Select, Menu, Chip, TextBox, Form. The page of the look has the two new choices | most of `Fields.lua`, `Form.lua` and `Controls.lua` | Sonnet · high |
| [ ] | **KIT-9 Lists and pages** | Journal and Relationships: Table, ScrollArea, Drawer, Sheet, Layout. Waits for the lines with buttons | `DataTable.lua`, `Sheet.lua` | Opus · medium |
| [ ] | **KIT-10 Windows** | The main window, the guide, the dialogs and consents: Window, TitleBar, Nav, Tabs, Dialog, Message | most of `MainWindow.lua`, `Shell.lua`, `Windows.lua` and `Widgets.lua` | Opus · high |
| [ ] | **KIT-11 Narrator, dialogue, romance** | The free boxes, at the size the player chose. Waits for the buttons that grow and for the colour of the romance. The narrator must still go over our window when a proposal waits and there is no room beside it: see below | `WideButton`, `FlowEnd`, `SetFontSize` | Opus · high |
| [ ] | **KIT-12 The wheel and the Speak button** | Drawn with the theme of the kit | the last uses of `W` | Sonnet · medium |
| [ ] | **KIT-13 No copy left** | The thin doors go; a check refuses a new copy; pictures, wiki, both READMEs, the specification of the style, credits, the list for the game | `UI/Widgets*`, `UI/Theme.lua`, the tests of what is gone | Opus · medium |

Order: the tools first (1 to 3), then the look (4 to 6), then the widgets in groups (7 to 12), then the end. KIT-9 and KIT-11 wait for a new tag of the kit, so what is missing is asked when KIT-1 opens.

**The narrator over the windows (KIT-11).** All the windows of the kit are in the strata `HIGH`, in an order of their own. So our box goes over them with `DIALOG` and back with `MEDIUM`. Read in the code, not tried in the game. To look at in that step: there it also covers an open dialog, it can meet a toast (`DIALOG` too), and a press on it can raise the window under it, which then gets Escape first (`Keys.Opened`, `Keys.Closed`).

**With the other plans of the [roadmap](../ROADMAP.md):**

- A content wave runs only when no code step is open, so the refactor stands **before W40**, in one go: between KIT-4 and KIT-13 the interface is half of one and half of the other, and is not released.
- An urgent fix in that time starts from the tag of the last release, with a fourth number, and is carried to `main`.
- The steps of M9 that add to the interface (ID-1: *What's new*, the search in the journal) come after it, on the kit. So does M10.
- The checks that only the game can do on the interface of today (#566) are done once, on the new one. What is left of #504 stays open: the kit knows no controller either.

## Asked of the kit

Written here, to be asked there when the refactor opens:

1. a button whose words take more lines and that grows with them, with an icon before and room for something at its end, at the player's size;
2. an IconButton that grows with the player's size;
3. a button in the colour `voice-romance`;
4. a page of text whose lines may have a date and buttons at their right;
5. in `kit.toml`, a folder that ships in a package of its own, for the rule on documents and the check of the addon.

## What the owner decided

On 2027-01-01:

- The order is Threatwarden, Accord, Unspoken. No release of Unspoken comes out before the kit is in; then the next wave, W40, and its release.
- **The number of a release stays the number of its wave: W40 is 0.4.0.** The 0.3.10 named before does not come out.
- The size of the text counts in the narrator and the dialogue too, over the size chosen there. For who had chosen 115 or 130 %, the two sizes are lowered once, as far as 12 allows, so that the words stay as large as they are.
- About 2.2 MB more of memory and about 10.5 MB more on the disk are accepted. Each step writes the numbers before and after.
- High contrast and the easier font are new choices in the Settings, off at first.

Still to be seen, not asked again: the theme Accord becomes Comet, one look for all the addons, and **the player will see it** (`text-2` `#BFD6CB` to `#CFC5AE`, `outline` `#65867F` to `#86806C`, `accent` `#D9B54E` to `#C89B58`, a darker ground; the
two colour-vision modes change too, the voices stay). The owner sees the pictures of KIT-4 beside those of today before it is merged.

The glossy button, which no window uses and the kit does not have, is deleted.
