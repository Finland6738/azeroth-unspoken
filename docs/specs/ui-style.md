# Interface style: the NEBULA look and the Azeroth Accord interface in Azeroth Unspoken

> English version. The Italian twin is [ui-style.it.md](ui-style.it.md); when they differ, fix both.
>
> Sections 1 to 3: specification of step **UI-0** of the UI-ECO plan. Decision: [ADR 0058](../adr/0058-nebula-ecosystem-look-and-credits.md).
> Tracking issue: [#284](https://github.com/Finland6738/azeroth-unspoken/issues/284). Steps: [ROADMAP.md](../../ROADMAP.md), section "UI-ECO".
>
> **Status of sections 1 to 3: final.** Every step of UI-ECO (UI-0 to UI-8) is merged; section 3 lists them. The mockups of these
> sections (the design system and every window in Nebula and Aurora, English and Italian, side by side with the sister addon) are in
> [mockups/](mockups/README.md). Nothing is verified in the game client yet.
>
> **Since 2026-12-08 the interface follows Azeroth Accord** ([ADR 0064](../adr/0064-the-interface-follows-azeroth-accord-material-3-rules-three-themes-colour-vision-one-main-window.md),
> tracking issue [#532](https://github.com/Finland6738/azeroth-unspoken/issues/532), ROADMAP section "UI-AC"). Sections 4 to 11 are the
> specification of step **UI-AC0**: the Material 3 rules, the three themes, colour vision, the destination map, the widgets and media to add.
> Where sections 4 to 11 and sections 1 to 3 disagree, **sections 4 to 11 win**; sections 1 to 3 describe the code as UI-ECO left it, until
> the steps UI-AC1 to UI-AC5 change it. **Status of sections 4 to 11: UI-AC1 (the theme), UI-AC2 (the widgets), UI-AC3 (the main window),
> UI-AC4 (the popups) and UI-AC5 (the pictures and texts) are built**; nothing has been seen in the client (section 10 has the steps,
> [#566](https://github.com/Finland6738/azeroth-unspoken/issues/566) the checks).

## 1. The source, and what this file is

The look of Azeroth Unspoken is the look of Finland Dragon Credit Points (FDCP), the sister addon of the NEBULA community.
FDCP's specification is the source and is **not copied here**:

- in the sister repository checked out next to this one: `../finland-dragon-credit-points/docs/specs/ui-style.md` (Italian);
- on GitHub: [`docs/specs/ui-style.md` of FDCP](https://github.com/Finland6738/finland-dragon-credit-points/blob/main/docs/specs/ui-style.md), with its decision in [ADR 0004](https://github.com/Finland6738/finland-dragon-credit-points/blob/main/docs/adr/0004-interface-style-of-the-community-site.md).

**Read FDCP's spec first.** Its section numbers below are written "FDCP §n". Everything in it applies to this addon, unless this
file says otherwise. This file holds only the **differences**: where Azeroth Unspoken (AU) does something else, and
what is specific to it. A step that needs a token, a component, a texture size, a font rule or a feasibility verdict looks it up
in FDCP; a step that needs to know what AU does differently looks here.

What is taken over unchanged:

| From FDCP | What |
|---|---|
| §2 | the tokens (names and values), forms, shadows, glows, durations, curves, spacing; the text sizes with the exception of §2.4 below |
| §3 | the components and how they are built in the game: white textures tinted at runtime, 9-slice, the theme registry that recolours without `/reload`, own tooltip, own selection list (no `UIDropDownMenu`) |
| §4 | the fonts and their licences (Outfit, JetBrains Mono, Orbitron, SIL OFL 1.1) and the fallback to the game's fonts, with the setting *Font: Addon / Game* |
| §5 | the feasibility verdicts (no background blur, no letter spacing, no spring curves, two-colour gradients) |
| §7 | the textures and the performance rules: at most four regions per card, pooled rows, no permanent `OnUpdate`, no protected frame |

## 2. Differences

### 2.1 Separate windows, not one tabbed window

> **Superseded by ADR 0064** (section 7 below): Journal, Relationships, Soul, Settings and Info become one main window like Azeroth
> Accord's; the narrator and its history stay separate, the popups stay popups. This section describes the code before step UI-AC3; section 7 is the code of today.

FDCP has one main window with horizontal tabs (FDCP §6). AU does **not**: it keeps its separate windows, because the narrator
has to stay visible beside them and each window is opened on its own by a command or a button
([#181](https://github.com/Finland6738/azeroth-unspoken/issues/181)). Each window is built by `W.Window` (the name stays) on the FDCP
shell: the 52-point title bar (the addon's own round logo, `assets/logo-icon.jpg`, the window's name in Orbitron, a mono subtitle, a status chip when the
window has one, the close box), the 12-unit window shape with its ring and shadow, movable, clamped to the screen, Esc closes it, the window scale
of [#182](https://github.com/Finland6738/azeroth-unspoken/issues/182). `Windows.lua` still stacks and raises them and moves the narrator out of the way. A window with
sections uses Tabs (FDCP §3) *inside* itself, never to hold other windows. The position is remembered per character.

### 2.2 The windows and frames of AU, and the components each one uses

Components are those of FDCP §3 (the Button kinds *primary*, *secondary*, *ghost* and *neon*, and AU's two more, *danger* and
*text*). "Shell" is the FDCP window shell of §2.1. The steps are those of the ROADMAP section "UI-ECO".

| Window or frame (global name) | Shell | Components | Step |
|---|---|---|---|
| Narrator box (`AzerothUnspokenNarrator`) | own frame, not the shell | Panel (translucent, §2.3), voice label and accent bar, ghost icon buttons, Chip (channel), proposal bar with one primary button and quiet ones, ThinBar (time) | UI-4 |
| Narrator history (`AzerothUnspokenNarratorHistory`) | own frame (Panel), Esc closes it | a ScrollingMessageFrame (one message per verse; a DataTable would break the verses), a handle to drag it, a ghost close button | UI-4 |
| Speak button (`AzerothUnspokenButton`) | own frame | a disc and a ring (`circle`), the sheet's quill icon, Badge, own Tooltip, paused state also in words | UI-4 |
| Emote wheel (`AzerothUnspokenEmoteWheel`, [ADR 0059](../adr/0059-a-radial-emote-wheel-held-on-a-key.md)) | own frame, `FULLSCREEN_DIALOG`, never takes the mouse | `disc_256` in `surface-1` at 86 % and `ring_256` in `border-strong`; the dead zone in `surface-3` with the sheet's cross; separators in `border-subtle`; icons of the sheet (hand, note, smile, train were added) and Small labels in `text-2`; the lit slice an `accent` shape (`rr_fill_12`) with `on-accent` ink and the view's one glow; a caption (Panel, `surface-2`) that names the lit emote or says Cancel; `Motion.PopIn` 0.15 s from 0.85 and a 0.1 s fade-out | after UI-8 |
| Chat Gateway proposal and editor | inside the narrator box | Chip, FlatButtons, EditBox with a byte counter | UI-4 |
| NPC dialogue (`AzerothUnspokenDialogue`) | own frame, **does not close with Esc** (ADR 0020) | Panel, a Badge "addon ambient dialogue" that is always there, the NPC's title in the voice token, FlatButtons for the answers (a ChoiceList is a radio list: an answer acts at once, so it does not fit) | UI-4 |
| Journal (`AzerothUnspokenJournal`) | shell | Tabs (one for every registered section: eight today, with the sliding indicator), a sortable DataTable of the section's rows, Button, Dialog for irreversible actions, Toast for results; no Segmented here (no section has a filter of its own) | UI-5 |
| Journal export (`AzerothUnspokenJournalExport`) | shell | read-only EditBox with Ctrl+C on a `surface-2` field, Button, Toast | UI-5 |
| Relationships (`AzerothUnspokenRelations`) | shell | Tabs (list, people, options), sortable DataTable, Segmented (kind filter), EditBox, Dialog, Toast, the player's detail in two columns | UI-5 |
| Character soul (`AzerothUnspokenProfile`) | shell | two Sections (a quiet card with a title and a rule), Slider for every trait with its value in the mono font, Badge for where a value comes from, ThinBar for how many traits are chosen, Button (cycling values, topics), Dialog for the neutral profile, Toast | UI-6 |
| First-run wizard (`AzerothUnspokenWizard`) | shell | Segmented (the step indicator, numbered), ChoiceList (the language), Card (single-choice answers and consents), Button primary and secondary, the narrator's sample (UI-4) | UI-6 |
| Settings (the client's Settings canvas) | **no shell**: the client draws the frame | a `bg` surface of its own, a Section for each group, Switch, Segmented, Slider (with its - and +), Button (the choices too long or too many for a segment, and the consents); the content is on the theme (§2.5) | UI-6 |
| Confirmations, results | Dialog (layer `DIALOG`) and Toast, from the shell's windows | Dialog, Toast | UI-3 |

### 2.3 What is specific to AU

- **The narrator is not a window.** It sits over the game world, with the opacity the player chose. FDCP's rule for a glass look,
  a nearly opaque surface, does not fit it. The narrator keeps the rules of the UI review: the opacity setting applies to the
  background only (a Panel in the `bg` token whose fill carries the opacity; the ring, the shadow and the text keep their own),
  the text stays fully opaque, and the effective background is at least 0.55 ([#173](https://github.com/Finland6738/azeroth-unspoken/issues/173)) **and at least what the theme's text
  needs** to keep 4.5:1 over the brightest and the darkest world (`Narrator:Floor()`, worked out from the tokens: 0.6 in Nebula, whose light text
  needs a darker surface; 0.55 in Aurora). The contrast is computed over a white scene in both themes, as in `docs/design/UI_REVIEW.md`, and over a
  black one, which is the worst for Aurora (`Narrator.WorstContrast`).
- **The voices** (narrator, inner voice, character, NPC, the Bard since [ADR 0060](../adr/0060-the-bard-voice-and-sharing-a-piece.md), and romance since [ADR 0061](../adr/0061-active-romance-flirt-answers-an-affinity-table-one-beloved-and-three-tone-tiers.md)) are AU's only addition to FDCP's token list (UI-4): one colour token per voice per theme,
  chosen to differ in lightness as well as in hue, and passing the contrast test in Nebula and in Aurora. A voice is
  also told by its written label, by its accent bar and by the typeface of the inner voice
  ([#186](https://github.com/Finland6738/azeroth-unspoken/issues/186)); a colour is never the only difference. The Character and NPC colours must be
  told apart by a protanope (their luminance ratio is at least 1.8:1 in both themes, `Tests/TestNarrator.lua`).

  | Token | Nebula (dark) | Aurora (light) | Used for |
  |---|---|---|---|
  | `voice-narrator` | `#C4B0FF` | `#4B2BB3` | the bar, the time line, the label and the text of the narrator's lines |
  | `voice-inner` | `#7FD4FF` | `#005F8F` | the inner voice |
  | `voice-character` | `#FFE08A` | `#935E00` | the character's words |
  | `voice-npc` | `#5BBF66` | `#0E5A28` | the NPC's words, and the NPC title of the ambient dialogue |
  | `voice-bard` | `#FF8FB8` | `#9C1F5E` | the Bard's box (ADR 0060): the songs, verses and tales the character remembers; also its note icon |
  | `voice-romance` | `#FF7F6E` | `#A3301F` | active romance (ADR 0061): the flirt answers of the ambient dialogue, the romance popup's bar, label and heart |

  The tokens are **4.5:1 or more on the opaque `bg` surface** in both themes (the lowest is Aurora's Character, 5.1). Over a translucent box the
  text is the voice's token **only where it keeps 4.5:1 over the brightest and the darkest world at that opacity** (`Narrator:Ink`), and `text-1`
  otherwise, which the floor above keeps at 4.5:1: Nebula's four voices read in their own colour from 0.8 up, a lower opacity gives `text-1`, and
  Aurora's give `text-1` over a dark world unless the box is opaque. The bar and the time line are always the voice's token (a graphic, 3:1). The
  muted words (`text-2`) follow the same rule. UI-8 compares the mockup tokens with `Theme.TOKENS`, which now has 32 names: FDCP's 27 and these five.
- **Button kinds.** *danger* (an action that loses data: the `err` token for outline and label, never a fill) and *text* (a link-like
  button, for Skip in the wizard). They add no colour token: *danger* uses `err`.
- **Consents.** The text a player reads to give a consent, and every privacy note, is 12 units or more. A consent that is on shows the
  state in words, not only by colour. An irreversible action asks through a Dialog.

### 2.4 No third theme, and the sizes AU does not follow

> **Superseded by ADR 0064** (section 5 below): three themes, Nebula, Aurora and Accord, with Accord's values, from step UI-AC1; click
> targets of 32 points. The 12-point minimum for text stays.

- **Two themes only**: **Nebula** (dark, the default) and **Aurora** (light). FDCP's third theme, **Drago**, is not built; its column in FDCP §2.1 is
  ignored. The token names are the same, so a theme is still only a table of colours, and a third one can be added without touching a window.
- **No text under 12 units.** FDCP writes eyebrows in 11 pt and table headers in 10 pt (FDCP §2.3). In AU both are 12 (the UI review,
  [#182](https://github.com/Finland6738/azeroth-unspoken/issues/182)); body text is 13, mono numbers 12 or 13. Click targets are at least 24 by 24 units.
- **Density.** FDCP's 36-40 unit table rows stay, with the text at 13.
- **What FDCP has and AU does not**: no Roster, Credits, Progress or Loot windows, no class names with a lit square, no instance covers,
  no site-export screens. Of FDCP's components AU uses what §2.2 lists and nothing more.

### 2.5 Names, files and saved data

| | FDCP | Azeroth Unspoken |
|---|---|---|
| Folder and toc | `FinlandDragonCreditPoints/` | `AzerothUnspoken/` (`AzerothUnspoken.toc`, `## Author: Finland6738` stays) |
| Namespace and prefix | `FDCP` | `AU` (global names `AzerothUnspoken...`, module table `NS`) |
| Saved variables | the addon's own | `AzerothUnspokenDB` (account) and `AzerothUnspokenCharacterDB` (character) |
| UI files | `UI/Assets.lua`, `Theme.lua`, `Motion.lua`, `Widgets.lua`, `Widgets/{Controls,DataTable,ThinBar}.lua`, `Windows/About.lua` | the same names under `AzerothUnspoken/UI/`; the windows keep their files (`JournalFrame.lua`, `RelationsFrame.lua`, ...) |
| Media | `Media/*.tga`, `Media/Fonts/` | `AzerothUnspoken/Media/` and `AzerothUnspoken/Media/Fonts/`, listed in `UI/Assets.lua`, one OFL text per font family |
| Tools | `tools/make_media.py`, `make_fonts.py`, `mockup_lib.py`, `make_mockups.py`, `check_addon.py`, `check_locale.py` | copied and adapted into `tools/` and `Tests/` (the checks join the suite) |
| Text | locale keys | every visible string is a locale key, enUS and itIT ([ADR 0023](../adr/0023-english-first-addon-and-english-command-names.md)); nothing is written in code |

| Personal look settings (UI-2) | the profile of its database (`theme`, `effects`, `animations`, `fontSource`) | `AzerothUnspokenDB.settings.ui`, **in the account** like `windowScale` and not per character: `ui.theme` (`nebula` \| `aurora`), `ui.neon` (glows and shadows, `effects` in FDCP), `ui.animations`, `ui.fontSource` (`addon` \| `game`). Defaults Nebula, on, on, addon; `Config.THEMES` lists the theme ids and `Tests/TestTheme.lua` checks them against `Theme.ORDER`. `Theme.Set(id)` or `Config:Set("ui.theme", id)` switches live. The Settings rows are in Settings > Appearance since UI-3 (below) |
| Window positions (UI-3) | per character | `AzerothUnspokenCharacterDB.windows[<global name>]` = `{ point, relativePoint, x, y }`, written when a window is dragged (by its frame or its title bar), restored the first time it opens in a session; a broken entry is dropped by `Config:Validate`. Settings > Appearance > *Reset window positions* forgets them |

**Widgets and the shell (UI-3).** `UI/Widgets.lua` and `UI/Widgets/{Controls,DataTable,ThinBar}.lua` hold the components of FDCP §3,
every one built on `NS.Theme` and `NS.Motion`: the Button kinds (`W.FlatButton(parent, text, width, height, onClick, kind)`, the default kind is
*secondary*, a boxed button), Card, Badge, Chip, Tabs, Segmented, TitleBar, Dialog, Toast, DataTable, EditBox, ChoiceList, Select, Switch,
Slider, ThinBar and the addon's own Tooltip (inverted: a `text-1` surface, `bg` text; `GameTooltip` stays for the game's items only). The flat
bronze palette (`W.PALETTE`, `W.BRAND`) is gone; the narrator box and the NPC dialogue were rebuilt in UI-4 and `W.LegacyFlatButton`, `W.Button`, `W.Background`, `W.SetBackgroundAlpha` and
`W.SetFontSize` are gone. The 36-unit
band became the 52-unit title bar, which rises 16 units above a window's frame (`W.BAR_ABOVE`), so the contents of every window keep their place
(`W.TOP`, 46 units from the frame's top); `Windows.lua` counts the bar when the narrator steps aside. The
window's name is written in capitals in Orbitron; the mono subtitle is the addon's name and version; `:SetStatus(text, tone)` shows a status
chip. Every text of every window is a theme font with a token since UI-6 (the journal and the relationships window since UI-5), so `W.Adopt`
(the game's gold becomes `accent-text`, its white `text-1`, its small white `text-2`) finds nothing to do; it stays in the window shell as a net, and a coloured word inside a line uses `W.Hex(token)`; the
Settings page has a `bg` surface of its own inside the client's frame, so its texts keep their contrast in Aurora. The narrator's sample in the
wizard is the narrator's own look since UI-4 (a Panel, the accent bar, the text in `voice-narrator`). The DataTable takes the first backend the client has: the ScrollBox with a
linear view and a DataProvider, then a FauxScrollFrame, then a pool of rows scrolled by the wheel (`Core/Compat.lua` makes each one inside
`pcall`; a ScrollBox that fails while it is filled moves the table to the next one for good).

**Animations: one setting (UI-3).** Settings > Appearance has *Theme* (Nebula, Aurora), *Neon effects*, *Animations* and *Fonts* (addon,
game), each live through `Config:Set` without `/reload`. The narrator's older *Reduce motion* row is **folded into Animations**: the row writes
`ui.animations` only. Since UI-4 the narrator box takes its motion from `NS.Motion` (the short fade of its entrance, the time line, the verses
that appear one at a time), and `ui.narrator.reduceMotion` is **neither written nor read any more**: `Theme.AnimationsOn()` reads `ui.animations`
alone, and the migration of `Config:Load` (below) moved a player who had the old setting on to `ui.animations = false`, once. One switch, because
the reason to turn motion off (motion sickness, a slow client) is the same for the narrator and for the windows. The narrator had no fade of
its own to replace since #186 (the box goes when its time line has run out, the frame alpha stays 1: #173); UI-4 adds only the entrance.

**Narrator, speak button, Chat Gateway and dialogue (UI-4).** The narrator box (`UI/NarratorFrame.lua`) is a Panel (radius 12, `bg`, ring, shadow)
with the voice's accent bar along the left edge inside the corners, a label (the voice's name in its colour, then the muted proposal countdown or
channel), three 24-unit ghost icon buttons (pause, history, hide: drawn with textures in `text-2`, `text-1` on hover; the sheet has no pause or
history icon, and the cross is the sheet's), the text in a scroll box as before, a ThinBar for the time (2 units, the voice's token), and for a
proposal a Chip with an arrow for the channel (click: next channel), a quiet *Discard* (kind *text*), *Another*, *Edit* and *To chat* (*ghost*) and
the one primary *Send* with the speak key. The proposal editor is a themed EditBox with a **byte counter** on its right: the bytes the line will take in chat
(`Gateway:TextFor`, so an emote's name or asterisks count) over the channel's limit, in `text-3`, in `err` and with the words "(cut)" over it (never
colour alone); Enter sends and Esc closes it as before. The history (`AzerothUnspokenNarratorHistory`) has the same surface at least 0.8 opaque, a handle, a ghost
close button, Esc, and its inline colours (the voice's name and text, the times) follow the theme. A change of theme or of the font setting
paints the box, the label and the history again (`Theme.OnChange`, `Config:OnChange`). The speak button (`UI/SpeakButton.lua`) is a 36-unit disc
in a ring (`circle`), the sheet's **quill** instead of the game's book icon, an accent ring, a lit icon and an accent glow while a proposal waits,
the addon's own **tooltip** (`W.Tooltip`, the lines one under the other) and a Badge *Paused* under it. The NPC dialogue
(`UI/DialogueFrame.lua`) is a Panel with the NPC's accent bar, the Badge *addon ambient dialogue* in its header (always visible), the title in
`voice-npc`, the answers as *secondary* FlatButtons ("1. ..." and the key as before), *Listen* as the *primary* one, and a fade-in from `NS.Motion`;
it is still not in `UISpecialFrames`: **no Esc** (ADR 0020). Its opacity setting (0.3-1, times 0.85) is raised to the narrator's floor.

**Journal and Relationships (UI-5).** The contents of the two windows are rebuilt on the widgets of UI-3 and need no `W.Adopt` any more (every text is a
`Theme.NewText`: `Tests/TestWindows.lua` checks that `W.Adopt` finds nothing in any view). *Journal* (`UI/JournalFrame.lua`, 760 by 540 units): the
introduction, `W.Tabs` (one tab for every registered section, the 2-unit bar sliding under the chosen one in 200 ms by `Motion.Slide`, at once with
Animations off; `bar:AddTab` adds a section another module registers later), the section's note, and one **sortable DataTable**: a text column
(flexible), a date column (`mono`, in `accent-text`, 104 units) and a column of at most two row buttons (196 units); a section with no dates or no actions gives
that room to the text. There are no pages: the table scrolls (ScrollBox, FauxScrollFrame or the pool with the wheel). A section keeps the order the player
chose while the window is open (`sorts[id]`); the stories and an open song are `plain` (read in their own order): no header, no sort
(`DataTable:SetHeaderShown`, `:SetSortable`, `:ClearSort`). A row of a tab is `{ text, t?, actions? }`: `t` is the date of the entry. An action that cannot be
undone (`confirm = <question key>`, `done = <toast key>`) asks through the window's **W.Dialog** (title: the question; text: "This cannot be undone."; the red
confirm button carries the action's own word; **Esc** cancels the question and nothing else: the Dialog takes the keyboard while it is up and does not let Esc
go on to the client, which would close the window under it) and then says the result in a **W.Toast** (bottom right, over the footer). Closing the
window cancels a question that is open. *Export* has the read-only copy box on a `surface-2` field and a toast at the left of its footer saying the text
is selected. *Relationships* (`UI/RelationsFrame.lua`, 720 by 680 units, the height grows with a longer introduction): `W.Tabs` for list, people
and options (the people tab carries the count of suggestions waiting; the detail of a person belongs to the list tab); in the list a **`W.Segmented`**
(All, NPCs, Players), the label filter, the search box and a sortable DataTable (name, type, label, disposition, last seen and encounters, the dates and counts in mono /
`accent-text`; a first sort by the last meeting, newest first, and the player's own order after it); in the people tab the name box and a sortable DataTable (name,
where the addon saw them, the **+** and **x** buttons); the detail and the options keep their layout with themed texts. Forget observations, Remove person and Forget
everything ask through the Dialog, and say the result in a Toast. The inline coloured words use `W.Hex(token)` and are drawn again by `Refresh`, which the window runs on a theme change.

**The guide, the soul window and the Settings page (UI-6).** The last three surfaces are rebuilt on the widgets of UI-3 and need no `W.Adopt` either
(`Tests/TestWindows.lua` checks every page, in both languages, with and without Total RP 3). `W.Confirm` (the two-click button) is gone: every action
that cannot be undone asks through a Dialog. The widgets gain `W.Section` (a quiet surface-1 card with a title in the H2 font and a rule, for the groups
of a window; `W.Card` stays the selectable one), `W.Segmented:SetItemText/:SetItemShown/:Layout` (the words change with the language, a page the
guide skips has no segment) and a text on every `W.ChoiceList` row. *The guide* (`UI/Wizard.lua`, 520 by 500 units, taller when a page needs it): the
step indicator is a `W.Segmented` of numbered segments under the title bar (the chosen step is the raised, bright one, the status chip says
"step n of N" in words, a click on a number goes to that page: the answers are independent), the language is a `W.ChoiceList`, the other answers
and the consents are single-choice `W.Card`s (marker, ring and raised fill; they carry a description that a plain list row cannot), every text is
`Theme.NewText` with a style (title, body, small, label, number), the consent pages keep their words and their dialogs. *The soul window*
(`UI/ProfileFrame.lua`, 700 wide, about 715 tall): two `W.Section`s, *Archetype and traits* (the archetype, a `W.ThinBar` and "n of 11 traits chosen",
a row for each trait with a `W.Slider` and its "-" and "+", the value in the mono font in `accent-text` and a `W.Badge` that says in words where it
comes from, then the inner voice and the culture of origin) and *Topics to avoid*; the **neutral profile** asks through a `W.Dialog` (Esc cancels it
and only it) and says the result in a `W.Toast` at the top of the window. *The Settings page* (`UI/SettingsFrame.lua`, 640 wide content): one
`W.Section` for each of General, Appearance, Chat, Narrator, Modules, Privacy and Info; an on/off setting is a `W.Switch` with *on* or *off* written next
to it, a choice of two to four short words (theme, fonts, style depth, literary forms, how long a proposal waits) a `W.Segmented`, a number a
`W.Slider` with "-" and "+" (whole percent for a fraction; the wheel scrolls the page and never moves these sliders), and a button that shows the value and
goes to the next for the choices too many or too long for a segment (language, chat mode, channel, pause, reading speed, combat, the character's name)
and for the two consents, which are asked in two steps and say their state in words. There is no `UIDropDownMenu`, and no `W.Select` here: its list
would be clipped by the scrolling canvas. `SettingsFrame.panel.sections` lists the sections; the Info section (UI-7, §2.6) is the last, after Privacy.

**Migration (UI-2).** A player who had turned the narrator's fades off (`ui.narrator.reduceMotion`, [#177](https://github.com/Finland6738/azeroth-unspoken/issues/177)) starts with
`ui.animations = false`: `Config:Load` sets it once, only when `ui.animations` is not in the file yet. The narrator setting still stops the
animations after that (`Theme.AnimationsOn()` reads both), so nothing the player chose is undone. The schema version does not change: `Merge`
adds the new keys and `Validate` brings a wrong theme or font source back to the default.

**Text written in code (UI-2).** `Tests/check_locale.py` (run by `Tests/run_tests.py`) fails when a string literal in `AzerothUnspoken/UI/*.lua` is
visible text: an argument of `SetText`, `Print`, `AddMessage` and the like, the value of a field such as `text`, `title`, `label` or `tooltip`, or
anything that reads like a sentence (two words with a space). A locale key such as `help_depth` is not text. The syntax of a slash command
(`usage = "mode private / preview"`) is English by ADR 0023. A line that holds no text to translate (a format of a command line, a developer
diagnostic) says so with `-- nolocale: the reason`; without a reason it fails. The same check compares the `ui` tables of
`AzerothUnspoken/Data/enUS/*UI.lua` and `AzerothUnspoken_itIT/Interface/*UI.lua` (the same keys, the same `%s` placeholders; ADR 0063) and that every `NS:L("key")` of the UI exists.

### 2.6 The Info page and the credits

FDCP shows its credits on an About tab of its main window. AU has no such tab: the **Info page lives in the client's Settings canvas** (a
last section of `UI/SettingsFrame.lua`, `SettingsFrame.LINKS`, `LogoKey` and `ApplyLogo`; AU has no `UI/Windows/About.lua`). `/au about` opens Settings and scrolls to it, and `/au about chat` prints the same
credits and the links to the chat. The page shows the credit to Finland and to the NEBULA community, the licence (code GPL-3.0-or-later, phrases and narrative data all rights reserved, example
pack MIT, documents CC BY 4.0), the fan-made notice (not affiliated with or endorsed by Blizzard Entertainment) and one link, Ko-fi (owner rule 2026-11-24: the addon carries no link to the NEBULA site or the GitHub pages), as a read-only box (`W.EditBox`:
the text is selected when the box takes the keyboard, and a change is put back at once) to copy with Ctrl+C. The texts are laid out in `Refresh`, because their height depends on the language. **Ko-fi appears only there and in the documents, never as a prompt.** The
Info page also shows the **NEBULA community logo**, a picture of its own (not the addon's own round logo of the title bar): full-colour and never tinted, in a dark variant
for Nebula and a light variant for Aurora, swapped with the theme without `/reload` ([ADR 0058](../adr/0058-nebula-ecosystem-look-and-credits.md), decision 7). The community logo is used with its owner's permission
and is not covered by the code licence; `docs/third-party.md` says so. The sources are `assets/nebula/nebula-logo-dark.png` and `-light.png` (cropped to their content); `tools/make_media.py` makes `Media/nebula_dark_256.tga` and `nebula_light_256.tga` (the art centred on a transparent square, 256 by 256), listed in `UI/Assets.lua`. `Theme.Call` swaps the file with the theme; a client that cannot load it shows the word NEBULA instead.

### 2.7 Accessibility invariants

The rules of the UI review (#171-#194) are in [ADR 0058](../adr/0058-nebula-ecosystem-look-and-credits.md), section "Invariants that must survive". They
take precedence over a token or a component of FDCP wherever the two disagree. In short: contrast tests pass in both themes, 24 by 24 click
targets, text of 12 or more, selection never by colour alone, Esc closes every window (except the NPC dialogue), an *Animations: no* setting makes everything immediate,
the narrator's text stays opaque, the window scale and the fallback fonts keep working.

## 3. Status

Each row is filled when its pull request merges. Nothing is verified in the game client until the owner says so: the look, the fonts, the 9-slice
shapes, the glows and the animations are predictions until then.

| Step | What | Pull request | Status |
|---|---|---|---|
| UI-0 | ADR 0058, this spec and its Italian twin, the ROADMAP section, issue #284 | [#285](https://github.com/Finland6738/azeroth-unspoken/pull/285) | done (docs only) |
| UI-1 | media: `make_media.py`, `make_fonts.py`, textures, fonts and OFL texts, `UI/Assets.lua`, packaging, `docs/third-party.md` | [#289](https://github.com/Finland6738/azeroth-unspoken/pull/289) | done: files generated and checked offline; **not tried in the client** (TGA loading, font glyphs) |
| UI-2 | `UI/Theme.lua`, `UI/Motion.lua`, config keys, theme tests, the check of text written in code | [#290](https://github.com/Finland6738/azeroth-unspoken/pull/290) | done: tokens equal FDCP's, switch without reload, contrast of both themes, `Tests/TestTheme.lua` and `Tests/check_locale.py`; **not tried in the client** (`SetFont` with the bundled fonts, 9-slice, ADD glows, gradients, animations) |
| UI-3 | widgets, the 52-point title bar, `W.Window`, Appearance settings | [#291](https://github.com/Finland6738/azeroth-unspoken/pull/291) | done: every widget of FDCP §3 on the theme, the windows on the new shell, positions per character, Settings > Appearance live, Reduce motion folded into Animations, contrast of every widget in both themes (`Tests/TestLayout.lua`), `Tests/TestWidgets.lua`; **not tried in the client** (the look, the fonts, the 9-slice shapes, the glows, the animations, the ScrollBox and the FauxScrollFrame, the position saving) |
| UI-4 | narrator box, speak button, Chat Gateway proposal and editor, dialogue frame, the four voice tokens | [#292](https://github.com/Finland6738/azeroth-unspoken/pull/292) | done: the narrator, the speak button, the proposal bar and editor (with a byte counter) and the NPC dialogue on the theme, `voice-*` tokens in both themes, the floor of the box worked out from the tokens, Reduce motion no longer written or read, `W.LegacyFlatButton`, `W.Button`, `W.Background`, `W.SetBackgroundAlpha` and `W.SetFontSize` removed, contrast of every voice in both themes (`Tests/TestLayout.lua`), `Tests/TestNarrator.lua`; **not tried in the client** (the look, the fonts, the fades, the voice colours on real scenes, the translucency, the editor and its counter, the speak button's tooltip) |
| UI-5 | Journal and Relationships | [#293](https://github.com/Finland6738/azeroth-unspoken/pull/293) | done: tabs with the sliding bar, sortable DataTables with mono numbers (no pages), Segmented kind filter, Dialog and Toast for what cannot be undone and for results, every text a Theme font (no `W.Adopt` in these two windows), `Tests/TestWidgets.lua`, `Tests/TestMemory.lua`, `Tests/TestRelations.lua`, `Tests/TestLayout.lua`; **not tried in the client** (the look, the fonts, the ScrollBox and the FauxScrollFrame, the tab slide, the dialog and its Esc, the toast, sorting) |
| UI-6 | Wizard, Character soul, the Settings canvas | [#294](https://github.com/Finland6738/azeroth-unspoken/pull/294) | done: the guide on a numbered step indicator and a language list, the soul window on two Sections with sliders, badges and a thin bar, the Settings page on Sections with switches, segments and sliders, a Dialog and a Toast for the neutral profile, `W.Confirm` removed, every text a Theme font (no `W.Adopt` left to do in any window), `Tests/TestWindows.lua`, `Tests/TestLayout.lua`, `Tests/TestWidgets.lua`, `Tests/TestWizardConsent.lua`, `Tests/TestSoul.lua`, `Tests/TestNarrator.lua`; **not tried in the client** (the look, the fonts, the numbered indicator and the language list, the sliders and switches in the client's canvas and its scroll bar, the dialog and its Esc, the toast) |
| UI-7 | credits: the Info page with the NEBULA community logo (dark and light), the `about` command, README, wiki About page, CurseForge text | [#295](https://github.com/Finland6738/azeroth-unspoken/pull/295) | done: the Info section (credits, licence, fan-made notice, four copy boxes, the logo of the theme), `/au about` and `/au about chat`, `make_media.py` makes the two full-colour logos, README and wiki credits with `prefers-color-scheme`, `docs/third-party.md`, `Tests/TestWindows.lua`, `TestLayout.lua`, `TestNarrator.lua`; **not tried in the client** (the logo and its TGA loading, the copy boxes and Ctrl+C, the scroll to Info, the swap with the theme) |
| UI-8 | mockups and assets regenerated, README GIF, wiki Interface Tour, final status of this spec | [#298](https://github.com/Finland6738/azeroth-unspoken/pull/298) | done: `tools/mockup_lib.py` (the 31 tokens of `Theme.lua`, the fonts, the widgets, the locale texts) and `tools/make_mockups.py` (`docs/specs/mockups/`: the design system and every window in both themes and languages, side by side with FDCP), the wiki mockups and their index, the `assets/` gallery (with the Appearance and Info sections and Aurora), both GIFs and the Interface Tour redrawn, `Tests/check_mockups.py` (mockup tokens = `Theme.lua`) and `Tests/check_theme_colors.py` (colours only in `Theme.lua`); **not tried in the client**: the mockups are drawn from the code and this spec, not screenshots |

## 4. The source: Azeroth Accord, and how to read sections 4 to 11

The interface of Azeroth Unspoken (AU) is, from UI-AC1 on, the interface of **Azeroth Accord**, the owner's other addon for the same client
(Interface 16001, Lua 5.1). Accord is **read only**: never changed from here. The common part moves to the shared kit when the kit has it
([ADR 0068](../adr/0068-shared-code-comes-from-azeroth-lib-and-the-kit.md)). Its sources:

- in the sister repository checked out next to this one: `../azeroth-accord`; on GitHub: `Finland6738/azeroth-accord`;
- its decisions: ADR 0021 (the FDCP family look) and ADR 0027 (Material 3 rules adapted to Accord);
- its spec `docs/specs/ui-style.md` (Italian; written "Accord §n" below): §3 (views and states of the kit), §4 (the three themes, contrast),
  §9 (Material 3: §9.1 colour roles, §9.2 states, §9.3 shapes, §9.4 type, §9.5 spacing, §9.6 components, §9.7 what is not taken, §9.8 how
  it is applied, §9.9 sortable tables, §9.10 Material Symbols, §9.11 two-level navigation, §9.12 on-screen notices, §9.13 full-width
  Settings pages, §9.14 the group graph) and §10 (colour vision); and `docs/specs/ui-icons.md` ("one name, one icon");
- its code: `AzerothAccord/UI/Theme.lua`, `UI/Shell.lua`, `UI/Window.lua`, `UI/Toast.lua` and `UI/Widgets/` (`Core.lua`, `Controls.lua`,
  `DataTable.lua`, `Gloss.lua`, `Sheet.lua`, `ThinBar.lua`, `Tooltip.lua`).

**Material 3 gives the structure, FDCP and Accord give the look** (Accord ADR 0027). Material 3 decides the colour role of every part of a widget,
the state layers, the shape scale, the type roles, the component sizes and which component fits which job; FDCP's fonts and Accord's three
themes give the colours and the faces. Sections 5 to 9 port Accord's rules **adapted to AU**: an adaptation is said where it is made, with the
reason. Where a rule of Accord and an invariant of [ADR 0058](../adr/0058-nebula-ecosystem-look-and-credits.md) disagree, **the stricter one
wins** (text of at least 12 points, contrast in every theme, Esc, reduced motion, the narrator's legibility).

**Copying code.** What `azeroth-lib` or the kit already has is not copied: it is embedded from there ([ADR 0068](../adr/0068-shared-code-comes-from-azeroth-lib-and-the-kit.md)). For the rest, Accord's code is GPL-3.0 by the same owner: a step may copy a file of Accord and adapt it (`NS` for `ns`, `W` and
`NS.Widgets` for `Widgets`, `AzerothUnspoken...` global names, `AzerothUnspokenDB` and `AzerothUnspokenCharacterDB`, locale keys of the
language folders, ADR 0063). The file's header says "Adapted from Azeroth Accord (`AzerothAccord/UI/...`), same owner, GPL-3.0 (ADR 0064)", and
the step adds the file to `docs/third-party.md`, as UI-ECO did for FDCP. The glossy pill came to Accord from Azeroth Guild Finder (same owner,
GPL-3.0): its credit names both. Accord's modules that AU has no use for are **not** copied: the guild window skin, the notice centre and its
on-screen boxes (Accord §9.12), the group graph (§9.14), the line chart, the provenance line, the class mark, the quest and recipe colours.

## 5. The three themes

**Nebula** (dark, the default), **Aurora** (light) and **Accord** (dark: the dark teal, gold and mint of Accord's logo). AU takes **Accord's
token values** in all three (owner decision 2 of 2026-12-08). Accord's own logo palette fits AU too: AU's logo is a parchment scroll with a
green wisp on dark teal. The theme ids are `nebula`, `aurora`, `accord` (`Theme.ORDER`, `Config.THEMES`).

### 5.1 The tokens

The token list has **40 names**: FDCP's 27, Accord's `outline` and `control-active`, Accord's five M3 roles and AU's six voices. Accord's
quest, recipe, notice and graph tokens are not taken (AU has none of those views).

The values are those of Accord's `main` at commit `be42a07a` (2026-12-13), read in UI-AC1. **What had changed in Accord since this spec was first
written**, followed here: the new token `control-active` (Accord issue #437, 2026-12-02); `err` in Aurora (`#C0262D` → `#B02329`) and in Accord
(`#FF6B5E` → `#FF877C`), so that the three states are 4.5:1 on every surface; nine colours of the colour-vision palettes (section 8); and the flat
outlines of form controls (section 6.3), which are UI-AC2's.

- **Nebula**: FDCP's values, unchanged (as today), plus `outline` and the M3 roles below.
- **Aurora**: FDCP's values with **Accord's three corrections**: `ok` `#176A46` (was `#1B7A50`), `warn` `#835300` (was `#8F5B00`) and `err`
  `#B02329` (was `#C0262D`), so a status badge keeps 4.5:1 on its 16 % tint; plus `outline` and the M3 roles.
- **Accord**: Accord §4.1, all of it:

| Token | Accord | Use (as in FDCP) |
|---|---|---|
| `bg` | `#04171A` | window background |
| `surface-1` / `surface-2` / `surface-3` | `#0A2327` / `#102E31` / `#16393B` | cards and title bar / table headers, fields, row hover / chips, nested containers |
| `raised` | `#1D4546` | the highest surface |
| `border-subtle` / `border` / `border-strong` | `rgba(232,243,236,.08)` / `.14` / `.26` | row dividers / window and fields / an open or hovered card |
| `text-1` / `text-2` / `text-3` | `#E8F3EC` / `#BFD6CB` / `#8FB0A3` | main, secondary, muted text |
| `on-accent` | `#261C00` | text on the filled button |
| `accent` / `accent-hover` / `accent-text` | `#D9B54E` / `#E8CB72` / `#D9B54E` | the banner's gold: selection, tab indicator, filled button / its hover / numbers, sorted column, active tab |
| `accent-2` | `#4FBF8E` | mint, the second colour of a gradient |
| `neon` / `neon-core` | `#7DE8B5` / `#3FB07F` | the one neon element of a view |
| `ok` / `warn` / `err` | `#5CCB8D` / `#F2B33D` / `#FF877C` | states |
| `highlight` | `rgba(255,255,255,.06)` | the 1-pixel light line on top of a card |
| `scrim` | `rgba(1,10,12,.72)` | behind a dialog |
| `grad-1` ... `grad-4` | `#D9B54E` → `#9FE3A8` → `#4FBF8E` → `#1F7A64` | thin bars (gold → mint → green) |

**New in all three themes** (Accord §9.1 and §9.10):

| Token | Nebula | Aurora | Accord | M3 role and use |
|---|---|---|---|---|
| `outline` | `#6D637D` | `#748493` | `#65867F` | outline: the edge of a field, a chip, an outlined or segmented button, a switch that is off; 3:1 on `bg` and `surface-1..3` (WCAG 1.4.11) |
| `control-active` | `#2EC4A6` | `#00695F` | `#3DD9BA` | *(Accord)* a form control in use: a switch that is on, a chosen chip, segment or card, the filled part of a slider, the focused field, an open Select; a teal that is no class colour of the game, 4.5:1 on every surface. What lies on it is `surface-1`. `accent` stays for the tabs and the filled button |
| `secondary-container` | `#3B2A52` | `#C8DAF0` | `#3D4426` | the tonal fill: the tonal button, the chosen row |
| `on-secondary-container` | `#EBDDF8` | `#0A2A4F` | `#F1E7BE` | text and icons on it |
| `inverse-surface` | `#E9E2F0` | `#24303D` | `#DDEBE3` | the plain tooltip, the snackbar |
| `inverse-on-surface` | `#251B30` | `#EEF3F7` | `#10292A` | text on it |
| `on-error` | `#3D0509` | `#FFFFFF` | `#3D0702` | text on `err` (the badge of things to do) |

**AU's voices in the Accord theme.** The six voice tokens (section 2.3) need a value in the new theme. UI-AC1 gave the Accord theme
 **Nebula's voice values**, both being dark themes. Computed for this spec with the WCAG formula:

| Voice | Value | On `bg` | Worst on `bg`, `surface-1..3`, `raised` | Own colour over the box from |
|---|---|---|---|---|
| `voice-narrator` | `#C4B0FF` | 9.63 | 5.52 | 0.77 |
| `voice-inner` | `#7FD4FF` | 11.17 | 6.41 | 0.72 |
| `voice-character` | `#FFE08A` | 14.25 | 8.17 | 0.66 |
| `voice-npc` | `#5BBF66` | 7.95 | 4.56 | 0.82 |
| `voice-bard` | `#FF8FB8` | 8.64 | 4.96 | 0.79 |
| `voice-romance` | `#FF7F6E` | 7.45 | **4.27** on `raised` | 0.84 |

Every voice passes the rule of section 2.3 (4.5:1 on the opaque `bg`); `voice-romance` is under 4.5:1 only on `raised` and on
`secondary-container`, where AU draws no voice text (a test of UI-AC1 says so). Character and NPC keep their lightness ratio (1.79, the same as
Nebula). The narrator's floor (`Narrator:Floor()`) in the Accord theme is **0.62** (Nebula 0.59, Aurora 0.55): `text-1` keeps 4.5:1 over a white
and a black world. The last column is the opacity from which `Narrator:Ink` draws the voice in its own colour; under it the text is `text-1`.
The tests recompute all of these in `Tests/TestLayout.lua` and `Tests/TestNarrator.lua`; if the owner wants voices of their own for the Accord
theme, they are one column of `Theme.lua`.

### 5.2 Contrast

The rules of Accord §4.2 and §9.1, checked by `Tests/TestTheme.lua` and `Tests/TestLayout.lua` in **the three themes and the three colour-vision
modes** (nine looks). The worst case is the one computed for AU in UI-AC1:

| Rule | Minimum | Worst case |
|---|---|---|
| `text-1`, `text-2` on `bg`, `surface-1..3`, `raised` | 4.5:1 | `text-2` on `raised`, Accord: 6.88 |
| `text-3` on `bg`, `surface-1..3` / on `raised` | 4.5:1 / 3:1 | Aurora on `surface-3`: 4.97 / Accord 4.47 (nothing is written with it there) |
| `accent-text` on every surface | 4.5:1 | Accord on `raised`: 5.36 |
| `on-accent` on `accent` and on `accent-2` (the two ends of the filled button) | 4.5:1 | Nebula on `accent-2`: 5.26 |
| `ok`, `warn`, `err` on every surface | 4.5:1 | 4.50 (Accord, `err` on `raised`, both deficiency modes) |
| a badge: its tone on 16 % of it over `bg` or `surface-1` | 4.5:1 | Nebula, red-green `ok`: 4.68 |
| `control-active` on every surface; `surface-1` on it | 4.5:1 | Aurora on `surface-3`: 5.37; 6.59 |
| `outline` on `bg`, `surface-1..3` | 3:1 | 3.13 on `surface-3`, every theme |
| a disabled control: its content on its container (section 6.2) | 3:1 | Aurora: 3.42 |
| `accent` on `bg` (not text) | 3:1 | Aurora: 6.69 |
| `on-secondary-container` on `secondary-container` | 4.5:1 | Accord: 8.24 |
| `inverse-on-surface` on `inverse-surface` | 4.5:1 | Aurora: 12.01 |
| `on-error` on `err` | 4.5:1 | Nebula, blue-yellow: 4.93 |
| `secondary-container` on `surface-1` (a fill, not an edge) | 1.3:1 | Aurora: 1.42 |
| `inverse-surface` on `bg` (the tooltip stands out) | 3:1 | Aurora: 12.58 |
| a voice on `bg`, `surface-1`, `surface-2` | 4.5:1 | Aurora, Character on `surface-2`: above 4.5 |

**On the narrator's box** (#499), at its floor, at 0.8 and opaque, over a white and a black world: everything drawn straight on the translucent surface
takes its colour through `Narrator:Ink(token, alpha, minimum)`: 4.5:1 for a text (the label, Discard, the quiet buttons, the channel), 3:1 for a mark
(the voice's bar and icon, the time line, the edge of the chip). A token that does not reach it gives way to a fallback (`accent-text` → `text-2` →
`text-1`; `outline` → `text-3` → `text-2` → `text-1`; a voice → `text-1`), and `text-1` is guaranteed by the floor. From the default opacity up,
the bar and the icon of every voice keep their own colour in the three themes.

**Over the world** (#385): the Paused badge has an opaque base and an edge in its tone; the Speak button's ring is `outline` (`warn` while paused), and
paused it is at 90 %, never under 80: icon and edge stay at 3:1 over a white, a grey and a black world.

A test compares the token names of the three themes (parity), and `Tests/check_mockups.py` compares them with `tools/mockup_lib.py`.

## 6. The Material 3 rules, adapted to AU

Accord §9 is the reference; this section repeats what a step needs and says where AU differs. Sizes are in points of the game (M3's dp).

### 6.1 Colour roles

Every part of a widget uses a **role**, never a token picked by eye. An *on-...* colour goes on its own container only.

| M3 role | Token | Use |
|---|---|---|
| surface | `bg` | the main window, the body of a page, the narrator box |
| surface container lowest / low | `bg` / `surface-1` | filled cards, the title bar, the side sheet, the rail |
| surface container | `surface-2` | table headers, menus, fields |
| surface container high | `surface-3` | nested containers, rich tooltips, dialogs |
| surface container highest | `raised` | a highlighted card, the track of a switch that is off |
| on surface / on surface variant | `text-1` / `text-2` | main text and icons / secondary text, inactive tab labels, icons |
| *(AU and Accord)* | `text-3` | metadata (times, counts), never text one must read to act |
| outline / outline variant | `outline` / `border` (dividers `border-subtle`) | edges of controls / dividers, outlined cards, the window |
| primary / on primary | `accent` / `on-accent` | filled button, tab indicator |
| *(Accord)* active control | `control-active`, with `surface-1` on it | switch on, chosen chip, segment and card, slider, focused field, open Select |
| primary as text | `accent-text` | active tab label and icon, sorted column, text buttons, the active rail icon |
| secondary container / on secondary container | `secondary-container` / `on-secondary-container` | tonal button, chosen row |
| tertiary | `accent-2` | the second colour of the title's gradient with effects on |
| error / on error | `err` / `on-error` | errors, the badge of things to do |
| inverse surface / inverse on surface | `inverse-surface` / `inverse-on-surface` | plain tooltip, snackbar |
| scrim | `scrim` | behind a dialog inside the main window |
| *(AU only)* | `voice-*` | the voices of the narrator box, the NPC dialogue and the romance popup (section 2.3) |

### 6.2 State layers

A **state layer** lies between the container and the content, in the **colour of the content**, at a fixed opacity: hover 8 %, focus 10 %,
pressed 10 %, dragged 16 %. Disabled shows no layer: the content at **55 %** and the container at 12 % of `text-1`, never the whole control faded.
(Material 3 and Accord have 38 % for the content, which falls to 2.2:1 in Aurora; AU keeps 3:1, [#501](https://github.com/Finland6738/azeroth-unspoken/issues/501).) One layer at a time. A press
also shrinks the control to 0.97 (`Motion.Press`) when animations are on. In code (Accord §9.2): `Theme.STATE`, `W.StateLayer(frame, token,
opts)`, `W.SetState(layer, state)`, `W.TrackState(frame, layer)`; the layer of a texture whose opacity the state sets is registered with
`Theme.Ink` (in the game `SetVertexColor`'s alpha and `SetAlpha` are one value). This replaces AU's white hover of UI-ECO, which does not show in
Aurora, and gives a hover to every control that lacks one (UI-AC1 has `Theme.STATE` and `Theme.Ink`; UI-AC2 the layers of every control and row: [#507](https://github.com/Finland6738/azeroth-unspoken/issues/507))).

### 6.3 Shapes

The M3 scale **0, 4, 8, 12, 16, 28, full** (`Theme.SHAPES`: `none`, `extra-small`, `small`, `medium`, `large`, `extra-large`, `full`;
`Theme.ShapeSlice(shape, "fill" | "ring")`). Radii 18 and 20 draw the full shape of 36- and 40-point controls (`W.FullRadius`).

| Radius | Components in AU |
|---|---|
| 0 | table rows, dividers, bars |
| 4 | menus, plain tooltips, text fields and the proposal editor, snackbar, chosen row |
| 8 | chips, table headers, small containers |
| 12 | cards, the main window, rich tooltips, the narrator box, the narrator history |
| 16 | the side sheet (the detail of a person) |
| 28 | dialogs, the romance popup, the consents |
| full | buttons, segmented buttons, badges, switches, the rail's state layer, the Speak button's disc |

**Flat form controls (UI-AC2).** Since 2026-12-02 Accord draws its fields, Selects, menus and choice chips as **flat boxes of radius 0** with four
solid edges of whole physical pixels (Accord §9.3, its issue #436), because a soft 1-point ring falls between two pixels at a fractional scale. The table
above is the older rule: UI-AC2 took Accord's new one with its widgets (`Theme.Flat`, `Theme.Outline`, `Theme.LineWidth`; the proposal of section 11,
question 10). Buttons, badges, switches and the segmented button keep the full shape.

### 6.4 Type roles

Accord's roles and font objects (Accord §9.4), with **AU's 12-point floor** (ADR 0058): where Accord uses 10 or 11, AU uses 12.

| M3 role | Font object | Accord | **AU** | Use |
|---|---|---|---|---|
| headline small | `Display` (Orbitron) | 22 | 22 | the title "AZEROTH UNSPOKEN" in the title bar |
| title large | `TitleLarge` (Outfit SemiBold) | 18 | 18 | dialog titles, the destination's name in the tab row, the side sheet's title |
| title medium | `H1` | 16 | 16 | card titles |
| title small | `H2`, `Tab` | 14 | 14 | tab labels, section titles |
| body large | `BodyLarge` | 14 | 14 | long text: a story, a song, the wizard's pages |
| body medium | `Body`, `BodyMedium` | 13 | 13 | text and table cells |
| body small | `Small` | 11 | **12** | help, notes under the tab row, tooltips |
| label large | `Button` | 13 | 13 | buttons, chips |
| label medium | `Eyebrow` | 11 | **12** | column headers, eyebrows |
| label small | `Th`, `MonoSmall` | 10 | **12** | badges, small labels |

`Theme.TYPE_ROLES` maps a role to a font object; `Theme.Font`, `Theme.NewText` and `W.Text` take a role name or an id. The narrator box keeps its
own text size setting (`ui.narrator.fontSize`); a text-size setting for the other surfaces ([#503](https://github.com/Finland6738/azeroth-unspoken/issues/503)) is an open question (section 11).
Titles in capitals use the locale-aware `NS.Upper`, never `string.upper` on accented text ([#470](https://github.com/Finland6738/azeroth-unspoken/issues/470)).

### 6.5 Spacing, density and elevation

- A **4-point grid**: page margin 16, gap between cards 12 (16 in the Settings grid), card padding 16.
- **Density** −2 for tables, toolbars and menus: controls and table rows of 32 to 36. The least click area is **32 points** (ADR 0058 had 24);
  the narrator's 24-point icons sit in 32-point icon buttons.
- **Tonal elevation**: levels are surface containers, not shadows. A **shadow** only for what floats: the main window, the narrator box and its
  history, menus, dialogs, rich tooltips, the side sheet, the popups.
- **Lines** are one physical pixel (`Theme.Line`, measured again when the scale of the window or of the screen changes), never a texture scaled to a fraction ([#470](https://github.com/Finland6738/azeroth-unspoken/issues/470)).

### 6.6 Components

| Component | Sizes (points) | Colours and shape | When AU uses it |
|---|---|---|---|
| **Tabs** (primary) | 48 high; indicator 3 under the label, rounded on top, at least 24 wide; 1-point divider under the row; icon 20 | active label and icon `accent-text` (icon filled), inactive `text-2`; indicator `accent`; state layer on the tab; no glow, no fill | the pages of a destination (section 7) |
| **Filled button** | 40 (36 in toolbars), padding 24 (16 with an icon) | `accent` / `on-accent`, full shape; with effects on, the accent glow | **one** main action per page or dialog: Send in the proposal bar, Listen in the NPC dialogue, Finish in the wizard |
| **Tonal button** | as filled | `secondary-container` / `on-secondary-container` | important secondary actions, a button repeated on every row; the default kind |
| **Outlined button** | as filled, 1-point edge | edge `outline`, label `text-2` | alternatives, Cancel |
| **Text button** | 40, padding 12 | label `accent-text`, no container | minor actions: Discard, Skip, Close next to an action |
| **Danger** *(AU, kept from UI-ECO)* | as outlined | edge and label `err`, never a fill | an action that loses data, and the confirm of its Dialog |
| **Icon button** | 40 (32 dense), icon 20 (24 in the narrator) | icon `text-2`, round state layer, a tooltip with its name | close, pause, history, hide, help |
| **Filter chip** | 32, padding 16 (8 with an icon), icon 18 | off: edge `outline`, label `text-2`; on: `control-active`, no edge, **check mark** on the left, label `surface-1`; radius 8 (Accord now: flat) | the filters of Relationships (kind, label) |
| **Segmented buttons** | 32 (40 outside toolbars), 1-point edge | the chosen segment `control-active` with a check, both words in `surface-1`; full shape; every segment keeps room for the check | exclusive **choices** of 2 to 5 short words: theme, fonts, colour vision, depth, literary forms; never navigation |
| **Select** (menu) | field 32, menu 112 to 280 wide (as wide as its field), rows 32, at most 5 rows then a scroll bar | `surface-2`, radius 4, shadow; the chosen item checked | a choice of more than five or of long words: language, chat mode, channel, pause, reading speed, combat, name; replaces the buttons that cycle forward ([#491](https://github.com/Finland6738/azeroth-unspoken/issues/491)) |
| **Text field** | 40 (36 dense), radius 4 | edge `outline`, at focus 2 points `control-active` (`rr_ring2_4`) | search, a note, a name, the proposal editor (with its byte counter) |
| **Text area** | as the text field, several lines | the same | a longer note; the read-only export box with Ctrl+C |
| **Card** | padding 16, radius 12; a title in title medium with its icon in `accent-text` | filled `surface-1`, outlined `bg` + `border`; the light line on top in dark themes | the groups of a page (Settings, Soul, Info) |
| **Table** (DataTable) | rows 32 (36 with a button, 44 with two lines), header 32 | header `surface-2` radius 8, label medium `text-3`, sorted column `accent-text` with an arrow; hover layer 8 % of `text-1`; chosen row `secondary-container` | every list with columns (section 6.7) |
| **Side sheet** | up to 400 wide, padding 24, header 72 | `surface-1`, radius 16, shadow | the detail of a person next to the Relationships list |
| **Dialog** | 280 to 560 wide (a long text or an export may be wider), padding 24, 8 between buttons | `surface-3`, radius 28, `scrim` behind (inside the main window only); title in title large; the confirm at the right, Cancel outlined | what cannot be undone, the consents, the exports |
| **Plain tooltip** | at least 24 high, padding 8 | `inverse-surface` / `inverse-on-surface`, radius 4, body small | one short line: an icon's name, a hint |
| **Rich tooltip** | padding 16 | `surface-3`, radius 12, shadow; title `accent-text` | several lines: the Speak button, a row of the journal |
| **Badge** | small: a 6-point dot; large: 16 high, padding 4, at most 34 wide | `err` / `on-error`, full shape | things to do (people waiting); a status label (Paused, a source) is the same widget in its tone at 16 % with the word |
| **Switch** | track 40 × 20 in a 40 × 32 click area; handle 12 off, 14 on | on: track `control-active`, handle `surface-1`; off: track `raised`, edge 2 `outline`; the whole `pill`, never 9-sliced; the word *on* or *off* next to it | every on/off setting, one way only ([#493](https://github.com/Finland6738/azeroth-unspoken/issues/493)) |
| **Slider** | track 4, handle 20, value in mono `accent-text`, "-" and "+" | track a thin line in `outline`, filled part three times as thick in `control-active`: no two colours are 3:1 from each other and from the window in Aurora, so the thickness tells them apart (#501) | intensity, opacity, the soul's traits |
| **Progress bar** (ThinBar) | track 4 | `accent` (or a voice) on `surface-3` | the narrator's time line, the number of traits chosen |
| **Snackbar** | 380 × 48, radius 4 | `inverse-surface` / `inverse-on-surface`; no coloured tone mark | the result of an action (section 6.9) |
| **Skeleton** | as the content | `surface-3`, radius 4, a slow pulse (still with animations off) | a page while its rows are built (the journal of a long-lived character) |
| **Gloss button** | 30 / 36 / 44, the pill with its gloss and rim | kinds `primary` (`accent` / `on-accent`, ring `neon`) and `tonal` | only where the owner asks for it (section 11) |
| **Divider** | 1 | `border-subtle` (`border` on the rail) | rows, sections |

Not used in AU: the FAB and the elevated button (as in Accord), the class mark, Accord's on-screen notice boxes.

### 6.7 Sortable tables

- **Every list with columns** is a `W.DataTable` with a header. A click sorts ascending, a second descending; the sorted column has the arrow and
  `accent-text`; empty values go **last** both ways; ties keep the order the page gave. A column that makes no sense to sort (buttons) has no
  click and no arrow.
- The order chosen is remembered **per character and per table** (`AzerothUnspokenCharacterDB.ui.tableSort[<table>]`); a table may give a first
  order (Relationships: last met, newest first).
- **Pages that are text, not lists** (a story, an open song: `plain` today) are **sheets** (`W.Sheet`, a scrolling page of text), read in their own
  order, with no header and no sort. A list of cards without columns has a **Sort by** menu (`W.SortMenu`).
- An empty table shows its page's icon (32, `text-3`) with a sentence, and where there is an obvious step a tonal button (`emptyIcon`,
  `emptyAction`).
- A column of **names** (`name`, `who`...) is at least as wide as 30 characters of the Body font (`W.NameWidth()`).
- The table is Accord's: **an own pool of rows** scrolled by the wheel, with a thin position indicator; it replaces AU's three backends
  (ScrollBox, FauxScrollFrame, pool), so it behaves the same on every client. No region is made during a refresh.

### 6.8 Icons: Material Symbols

- Every icon of AU's own interface comes from **Material Symbols Rounded** (Google, **Apache 2.0**, compatible with GPL-3.0; licence text in
  `Media/symbols-LICENSE.txt`, credited in `docs/third-party.md` and on the Info page), **outlined** by default and **filled** for the active state
  (the active destination and tab, a chip that is on).
- **One atlas**, `Media/symbols.tga`, holding only the glyphs AU uses, built by a tool adapted from Accord's `tools/make_icons.py` from the
  official variable font (`google/material-design-icons`, a pinned commit and SHA-256, downloaded into `tools/.cache/`, never shipped), weight
  400, grade 0, optical size 24, cells of 48 px. The old hand-drawn sheet `Media/icons.tga` is gone; `Assets.IconCoords(name, filled)`
  takes the Material Symbols names only (the old ones, in the table of section 9.3, have left the code).
- **Sizes**: 24 on the rail, 20 in tabs and buttons, 18 in chips and menus, 14 inside a line of text, 12 the sort arrow; the narrator's icon
  buttons and the emote wheel keep 24.
- **The game's own icons** stay where they say a thing of the game (spells in `/au cast`, none in today's UI).
- An icon alone, without text, **always** has a tooltip with its name.
- **One name, one icon** (Accord `ui-icons.md`): the same word has the same icon everywhere in AU, and an icon has one meaning. Where AU shares a
  meaning with Accord it takes Accord's icon (`history`, `location_on`, `flag`, `schedule`, `list`, `person_search`, `tune`, `info`,
  `settings`, `favorite`, `share`, `edit`, `delete`, `close`, `check`, `chat`, `content_copy`, `file_export`, `search`). The map of section 7
  is the list of AU's names; [ui-icons.md](ui-icons.md) (with its Italian twin) is the reference, icon by icon, and `Tests/check_media.py` checks it
  against the atlas and the code, as Accord does.
- Every name was checked against the font by the atlas tool (UI-AC2): the font has them all, so no name was replaced.

### 6.9 Snackbars instead of fixed toasts

The results of an action (a memory forgotten, a person added, the neutral profile set, an export selected) are said by a **snackbar** (Accord
`W.Snackbar`): 380 × 48 at the bottom right of the main window, `inverse-surface` with `inverse-on-surface`, radius 4, a fade in and out. It
replaces UI-ECO's `W.Toast`, which stayed a fixed 4 seconds wherever the mouse was. **AU's adaptation** ([#507](https://github.com/Finland6738/azeroth-unspoken/issues/507)):
4 seconds for a short line and 6 from 60 characters, **the time stops while the mouse is on it**, and a close icon button. A result never
appears only in a snackbar when it matters later: the page shows the new state too. Accord's on-screen notice boxes (§9.12) are not taken: AU's
messages on the screen are the narrator.

### 6.10 Full-width Settings pages

Each page of the Settings destination puts its **cards in columns that fill the width** (Accord §9.13, `View.Grid`): three columns from 1292
points of page, two from 856, one under that (the client's own Settings canvas, section 7.6). No column narrower than 420 when there are two
or more; 16 points between cards; each card goes to the shortest column, in order; the layout is redone when the page changes size. A label and
a control that do not fit side by side go one above the other. The Info page stops at two columns.

### 6.11 What is not taken

From M3 (as in Accord §9.7): dynamic colour and the baseline palette, Roboto, 48-point targets and 56-point list rows, spring motion (the short
fades of `Motion` stay, 100 to 320 ms, off with *Animations*), the elevated button and the FAB. From Accord: what section 4 lists, and text under
12 points.

## 7. Navigation and the destination map

Owner decision 1 of 2026-12-08: **one main window like Accord's** for Journal, Relationships, Soul, Settings and Info; the narrator's messages
window stays separate; the NPC dialogue, the emote wheel, the romance popup, the consents and the wizard stay popups.

### 7.1 The main window

- One window, `AzerothUnspokenWindow`, on the FDCP shell of section 2.1: the 52-point title bar (the addon's round logo, "AZEROTH UNSPOKEN" in
  Orbitron, the mono subtitle with the version, the close icon button), radius 12, `bg`, ring, shadow, movable, Esc closes it
  (`UISpecialFrames`; a Dialog open over it takes Esc first, as today).
- **Size** (proposal): 1040 × 700 by default, never larger than the screen; at least 760 × 520, at most 1600 × 1000; resizable by the
  `south_east` grip at the bottom right (24 × 24 hit area). The scale is today's `ui.windowScale` (0.8 to 1.5, #182). 1040 leaves a page of
  about 940 points: two columns of Settings cards.
- **Place**: the window's centre and size are saved per character and the window always stays entirely on the screen (Accord's
  `Window.ClampCenter`, fix of 2026-11-29). The first time, it takes the place the player gave the Journal window (or, without one, the
  Relationships window, then the Soul window); the old entries are then dropped.
- `Windows.lua` keeps the narrator box out of its way, as today for the separate windows, and still raises the narrator's history and the
  wizard over it.

### 7.2 Level 1: the rail

A vertical **navigation rail** on the left (Accord §9.11): 64 points wide with **icons only** by default, items 56 high, icon 24 (outlined, `text-2`;
the active destination **filled in `accent-text`**, no indicator behind it), a round 40-point state layer under the mouse only, the name in a plain
tooltip to the right. *Settings → Appearance → Names on the side bar* (off by default, `ui.railLabels`) shows the names under the icons, 88 wide (the Italian names need it).
Badges of M3 on an item: the sum of the counts of its pages. **Settings** and **Info** sit at the bottom, under a 1-point `border` divider inset 16.
A click opens the page of the destination seen last, otherwise its first page.

### 7.3 Level 2: the tab row

On top of the content, **one row** the same in every destination: the destination's name in title large, then the **primary tabs** of its pages
(48 high, an icon 20 each, filled on the open page), and at the right what the page offers (the search box of a list). A destination with one
page shows only its name. When the row is too short the gaps shrink first, then the icons go, then the last tabs go behind **More**. **No third
level**: sub-categories are filters (chips) or a menu, the segmented control is only for choices. A page's note (today's `note` of a journal
tab, such as "This session only: forgotten when you log out") is one line of body small `text-2` under the row.

### 7.4 The destinations and their pages

The page key is `destination:page`, the one remembered per character and given to `Open`. Icon names are Material Symbols (section 6.8).

| Destination (id, rail icon) | Page (tab, key, icon) | Content, and what it was | Main actions (icons) |
|---|---|---|---|
| **Journal** (`journal`, `history_edu`) | Memories, `journal:memories`, `history` | the journal's tab *Memories* of `AzerothUnspokenJournal` | pin `push_pin`, delete `delete`, export `file_export`, forget everything `delete_sweep` |
| | Places, `journal:places`, `location_on` | tab *Places* | forget a place `delete` |
| | Facts, `journal:flags`, `flag` | tab *Flags* (renamed, #497) | clear `close` |
| | Session, `journal:session`, `schedule` | tab *Session* (note: this session only) | |
| | Stories, `journal:stories`, `auto_stories` | tab *Stories*: a sheet, read in order (section 6.7) | the story's choices `check` |
| | Songbook, `journal:songbook`, `queue_music` | tab *Songbook*: a table of pieces; an open song is a sheet | learn, mute, favourite `star`, share `share` |
| **Relationships** (`relations`, `handshake`; badge: people waiting) | List, `relations:list`, `list` | the window `AzerothUnspokenRelations`, tab *Relationships*: filter chips for the kind (NPCs, Players) and the label, the search box at the right of the row, a sortable table; the **detail of a person** in a side sheet next to it (section 6.6) | note `edit`, forget observations `delete`, remove person `person_off`, export `file_export` |
| | People met, `relations:people`, `person_search` (badge: suggestions and identity questions waiting; today "(n)" in the name) | tab *People met*: the name box and the table | add `person_add`, dismiss `close` |
| | Options, `relations:options`, `tune` | tab *Options*: the consents and switches of the module, as cards by subject | (forget everything is on the list) |
| **Soul** (`soul`, `psychology`) | one page, `soul` | the window `AzerothUnspokenProfile`: cards *Archetype and traits* (sliders, the source badge with its word, the thin bar of traits chosen, inner voice, culture) and *Topics to avoid*, in the grid of section 6.10 | neutral profile `restart_alt` (asks through a Dialog) |
| **Settings** (`settings`, `settings`; at the bottom) | General, `settings:general`, `tune` | section *General* of the client's Settings canvas (`UI/SettingsFrame.lua`); its buttons that open the Journal, Relationships and Soul go (the rail does it), *Reopen the setup guide* stays | |
| | Appearance, `settings:appearance`, `palette` | section *Appearance*: theme (segmented, three), **colour vision** (segmented, section 8), neon effects, animations, fonts, window scale, names on the rail, reset window positions | reset `refresh` |
| | Chat, `settings:chat`, `chat` | section *Chat*: mode, channel, combat as Select menus (#491) | |
| | Narrator, `settings:narrator`, `record_voice_over` | section *Narrator* | |
| | Emote wheel, `settings:wheel`, `mood` | section *Emote wheel*: slices, labels, presets, the key | bind `keyboard` |
| | NPCs, `settings:npcs`, `forum` | the NPC dialogue (it was in *Narrator*) and section *Romance* (ADR 0061), with the attraction axis it needs | |
| | Modules, `settings:modules`, `extension` | section *Modules* | |
| | Privacy, `settings:privacy`, `privacy_tip` | section *Privacy*: the consents (two steps, their state in words) | |
| **Info** (`info`, `info`; at the bottom) | one page, `info` | section *Info*: credits to Finland and the NEBULA community with the community logo (dark in Nebula and Accord, light in Aurora), the licence, the fan-made notice, **Ko-fi** in a read-only copy box (the only link); two columns at most | copy `content_copy` |

The eight Settings pages are today's nine sections less *Info*, which becomes its own destination; grouping them as tabs answers
[#492](https://github.com/Finland6738/azeroth-unspoken/issues/492). Each card of a Settings page has its icon in `accent-text` before its title.

**The journal's two borrowed tabs.** Today `RelationsFrame.lua` adds two tabs to the Journal, *Relationships* and *People met*, which repeat the
Relationships window in short. In the main window the Relationships destination is one click away, so **they are not carried over** (proposal; the
data and every action stay in Relationships > List and People met). Section 11 asks the owner.

**Built in UI-AC3**: `UI/MainWindow.lua` (the window), `UI/Shell.lua` (the rail, the row, the pages), `UI/Widgets/Form.lua` (the layout). Where it
differs from the sections above, and why:

- **The pages of Settings** are General, Appearance, Narrator, Chat, **NPCs**, Emote wheel, Modules, Privacy: the wheel comes after what is used more, and
  *NPCs* holds the NPC dialogue and romance, with the attraction axis as the first row of the romance card, because nothing said where it was
  (#492). The character's name is in General, the Bard and the time between lines in Narrator.
- **Each card is a form**: a name beside its control, or over it where the two do not fit, so a page follows the width of the window, the language and the size
  of its text. A choice whose segments do not fit its card is a menu there (`W.Options`).
- **The options that only a command or nothing could reach** have a control (#494): stories at once, the offer of the NPC dialogue, silence out of
  character, emotes between asterisks, the editor on a click, the chance of each moment, the spells left out, the packs of lines, the limits of the
  chat, the lines before a repeat, the size of the history.
- **The scale** is the player's or, where the smallest window would not fit the screen, the largest that fits (at 150 % on a 1024 × 768 screen, 135 %);
  Settings says so. No page is ever narrower than 760 × 520 gives. The same rule holds for the setup guide. The window is dragged by the pointer's own
  movement, not by the client's `StartMoving`, as in Accord; a saved size larger than the screen is shown smaller and kept, as in Azeroth Threatwarden.
- **The place** is saved as the centre, in the screen's units, with the size once the player has changed it: `windows.AzerothUnspokenWindow = { "CENTER",
  "CENTER", x, y, w =, h = }`. The old entries are read and dropped the first time the window opens; a damaged one is only dropped.
- **The narrator** goes below, above, at the left or at the right of the window. With no room on any side the window gives it a **strip of its own at its
  bottom edge**, at the right of the rail: the page gets shorter for as long as the box is on screen ([#377](https://github.com/Finland6738/azeroth-unspoken/issues/377)). The narrator's history opens over the window.
- **The detail of a person** is the side sheet, beside the list from 840 points of page and over it under that. Beside the sheet, and in a small
  window, the table drops the columns that matter less; the tooltip of a row says everything.
- **The search box** of the list is with its filters, not in the row of the tabs: in Italian, and at the smallest size, the row has no room for it.
- **The text to copy** is a dialog with one frame for every export and report (`AzerothUnspokenExport`); opened with the window closed, it closes the window with it.
- **The title bar** has the pause of the narrator (#490), and its badge says *Paused*.
- **The client's Settings** have the pages in one column, made when they are first shown; Info is one of them.
- Four glyphs complete the atlas: `format_size`, `speed`, `badge`, `library_books` (100 of 100 cells).
- *Not done*: the `help` button of a page (Accord's), a Skeleton (no page waits for anything), `W.SortMenu` (no list without columns).

### 7.5 The separate windows and the popups

| Piece (global name) | What it stays | Restyle in UI-AC4 (and fixes) | Icons | Opened by |
|---|---|---|---|---|
| Narrator box (`AzerothUnspokenNarrator`) | a separate frame over the world, never inside the main window | radius 12, its opacity and floor (section 2.3, Accord floor 0.62), icon buttons 24 in 32, the time as a ThinBar, the proposal bar: channel as a Select menu (#491), *Discard* text, *Another*, *Edit* and *To chat* outlined, *Send* the one filled button; the editor a text field with its byte counter and the 2-point focus ring; narrator contrast in the three themes ([#499](https://github.com/Finland6738/azeroth-unspoken/issues/499)) | pause `pause` / `play_arrow`, history `history`, hide `visibility_off`, channel `forum` | the narrator itself; keys AZEROTHUNSPOKEN_REROLL, _DISCARD, _EDIT, _CHANNEL, _PAUSE |
| Narrator history (`AzerothUnspokenNarratorHistory`) | separate, Esc closes it | the same surface (at least 0.8), an icon button to close | `history`, `close` | `/au narrator history`, key AZEROTHUNSPOKEN_HISTORY, the box's history button |
| Speak button (`AzerothUnspokenButton`) | separate, dragged with the right button | the 36-point disc (full shape) with the addon's logo (`logo_64`, full colour, never tinted, inside a 1-point band of the disc; the state is in the ring and the glow: outline quiet, accent on hover, accent and glow while a proposal waits, `warn` and a grey logo when paused), a rich tooltip of what a click does, the badge *Paused* (`warn` tone with the word); a quick menu of destinations ([#488](https://github.com/Finland6738/azeroth-unspoken/issues/488): **built in UI-AC3**, on a right click; Shift and a left click pause) | `ink_pen` | always on screen (`/au button`); key AZEROTHUNSPOKEN_SPEAK |
| NPC dialogue (`AzerothUnspokenDialogue`) | a popup, **no Esc** (ADR 0020) | a radius-12 card with shadow, the NPC's accent bar in `voice-npc`, the badge *addon ambient dialogue*, the answers as tonal buttons with their number and key, *Listen* the one filled button, a flirt answer with `favorite` in `voice-romance` | `forum`, `favorite` | key AZEROTHUNSPOKEN_NPC and _ANSWER1 to _ANSWER5; `/au talk test` |
| Romance popup (`AzerothUnspokenRomance`) | a popup, Esc is *Not now* | the dialog shape (radius 28, `surface-3`), no scrim (it is over the world), the bar, label and heart in `voice-romance`, one filled button | `favorite` (filled) | a moment of romance (ADR 0061) |
| Wizard (`AzerothUnspokenWizard`) | a popup window with its title bar | the step indicator as primary tabs with numbers (it navigates, so not a segmented control), the language a list, the answers and consents cards, *Back* outlined, *Next* / *Finish* filled, *Skip* text; Esc does what *Skip* does, also in its dialogs ([#452](https://github.com/Finland6738/azeroth-unspoken/issues/452)) | `school` | first run; `/au wizard`; Settings > General > *Reopen the setup guide* |
| Consents | dialogs of the wizard, of Settings > Privacy and of Relationships > Options | M3 dialog (radius 28, `scrim` over the host window, title large), the text 12 or more, two steps, the state in words, Esc cancels ([#452](https://github.com/Finland6738/azeroth-unspoken/issues/452)) | `privacy_tip` | the consent's switch or card |
| Emote wheel (`AzerothUnspokenEmoteWheel`, ADR 0059) | a popup, `FULLSCREEN_DIALOG`, never takes the mouse | the icons from the atlas (section 9.3), the caption that names the lit emote ([#469](https://github.com/Finland6738/azeroth-unspoken/issues/469)); the lit slice keeps `accent` / `on-accent` | `Emotes.ICONS`, mapped | key AZEROTHUNSPOKEN_WHEEL (held) and _WHEEL_NEXT |
| Journal export (`AzerothUnspokenJournalExport`) | **gone**: a wide Dialog of the main window (`AzerothUnspokenExport`) with a read-only text area and the Ctrl+C hint | done in UI-AC3 | `file_export` | `/au journal export`, `/au relationships export`, the Export buttons |

**Built in UI-AC4**, every row of the table, in the three themes and the colour-vision modes. Where it differs from the table, and why:

- **The size of the text** ([#503](https://github.com/Finland6738/azeroth-unspoken/issues/503)): the name of the voice, its icon, the three buttons, the proposal bar, the editor with its counter and the history
  follow the size the player gave the narrator (12 to 28); the answers, the keys and the buttons of the NPC dialogue follow the dialogue's (12 to 24), and so does the
  romance popup, which comes from it. The setup guide keeps its own size: the window scale is for it.
- **The bar never overlaps** ([#468](https://github.com/Finland6738/azeroth-unspoken/issues/468)): what does not fit in a row goes on a row above it (`W.FlowEnd`), with words and not with icons alone. At the usual size one row is enough
  in both languages. The counter of the editor is under the field, at its right, where Material 3 has it.
- **The channel** is a menu of the channels that can be used now; closed, it shows the slash command. Choosing one sends nothing. While it is open the proposal waits.
- **The layer of the box** ([#375](https://github.com/Finland6738/azeroth-unspoken/issues/375)): always `MEDIUM`, under the game's menu, popups and map, also with a proposal. Only while a window of the addon is open, and the box
  has a proposal or the window's strip, it goes to the layer of those windows (`HIGH`) and stays on top of them.
- **Consents** are the kit's Dialog over the window the player is in (the guide, the main window), or a card with no veil when they come from a command; the client's
  shared `StaticPopup` is not used for them any more ([#448](https://github.com/Finland6738/azeroth-unspoken/issues/448), [#452](https://github.com/Finland6738/azeroth-unspoken/issues/452)). The first paragraph of the warning is the title; a line under it says in words that it is
  off and why *Turn on* waits; one question at a time; Esc, Cancel, 30 seconds, another page or a fight cancel it.
- **The NPC dialogue** is 420 wide (380 before) and its answers start at the left, so that a long one reads as text; the key bound to an answer is at its right end. *Close* is a text button.
  *Position locked* is a setting, and *Reset window positions* includes it ([#454](https://github.com/Finland6738/azeroth-unspoken/issues/454)); `output.npcDialogues`, which nothing could change, is gone.
- **The romance popup** has an opaque `surface-3`, not the narrator's opacity: it is a dialog. The name of the NPC is its title.
- **The last page of the guide** ([#489](https://github.com/Finland6738/azeroth-unspoken/issues/489)) presents every key binding with its part of the addon, its icon and the key bound to it now, and the Bard.
  The language needs no reload since LANG-3.
- **The emote wheel** ([#504](https://github.com/Finland6738/azeroth-unspoken/issues/504), [#469](https://github.com/Finland6738/azeroth-unspoken/issues/469)): its caption stays on the screen with it; it grows up to a radius of 200 for long names and a name of two words takes two lines; a
  name that still does not fit is whole in the caption. The preset's name has a surface of its own. *Press, then choose* (`ui.wheel.mode`, off by default) is the one way in which it
  takes the mouse, over its disc, and, outside a fight, the keys 1 to 9 and 0. The right stick of a controller is read, never taken. In free look the wheel asks
  the client to end it.
- **The slice under the mouse** (owner, 2026-12-14) is coloured whole, `accent` from the centre to the edge (`wedge_4` to `wedge_12`, turned to its place), in place of the square behind
  its icon and its glow. The emote chosen keeps a round mark of 38 behind its icon (`accent` with `on-accent`, the other way round on the coloured slice): for 0.35 s before the wheel goes (not with
  animations off) and the next times it opens, until the end of the session. Nothing of it is saved. The slices carry no number
  (owner, 2026-12-14): the keys 1 to 9 and 0 count from the top, clockwise.
- The icons of the wheel are the ones UI-AC2 gave it: no closer glyph was needed, so the atlas did not change.
- `W.FlatButton` and `W.FitButton` are gone. The kit gained `W.WideButton`, `W.FlowEnd`, `W.ControlHeight`, `W.SetFontSize`, `:SetTextSize` on the button, the Select and the badge,
  and a Dialog with `icon`, `note`, `ready`, `delay`, `expires` and `free`.
- *Not done*: the question to reload after a change of language is still the client's own popup (it is not a consent); the wheel's slices 11 and 12 have no number key (there is no
  key with the same name on every keyboard).

### 7.6 Commands, key bindings and the client's Settings canvas

| Command or binding | Opens today | Opens after UI-AC3 |
|---|---|---|
| `/au journal`, key AZEROTHUNSPOKEN_JOURNAL | the Journal window (toggle) | the main window on Journal, its last page (toggle: closes it if Journal is the open destination) |
| `/au stories journal` | the Journal on Stories | Journal > Stories |
| `/au songbook` | the Journal on Songbook | Journal > Songbook |
| `/au relationships`, `/au rel`, `/au relations` | the Relationships window (toggle) | Relationships, its last page (toggle) |
| `/au soul` | the Soul window (toggle) | Soul (toggle) |
| `/au options`, `/au settings` | the client's Settings canvas | Settings, its last page (General the first time) |
| `/au about` | the Settings canvas, scrolled to Info | Info (the credits go to the chat when no window can be built, #365) |
| `/au about chat`, `/au wizard`, `/au narrator history`, `/au talk test` | as today | as today |
| the other key bindings (speak, reroll, discard, edit, channel, pause, history, NPC, answers, wheel) | as today | as today |

- UI-AC3 adds the words that issue #532 names: *settings* for the command `options` and *relations* for `relationships`, so that, with
  `journal`, `soul` and `about`, every destination has a command of its own name. They are English in every language, like every command (ADR 0023).
- **Key bindings** (built in UI-AC3, unbound by default): AZEROTHUNSPOKEN_RELATIONS, AZEROTHUNSPOKEN_SOUL and AZEROTHUNSPOKEN_SETTINGS, their
  names in the language folders (ADR 0063).
- `/au journal` opens also with the memory off: the page can be read, and the stories and the songbook are there ([#460](https://github.com/Finland6738/azeroth-unspoken/issues/460)).
- `NS.OpenSettings` opens the Settings destination; the wizard's *Options* button goes there too.
- **The client's Settings canvas** (Game menu > Options > AddOns > Azeroth Unspoken) stays, as Accord's does: the same Settings pages, **one
  column**, with a page selector at the top (it has no tab row) and a button that opens the main window. Info is a page there too.

## 8. Colour vision

Owner decision 3 of 2026-12-08: **exactly as Accord** (Accord §10). A setting apart from the theme, *Settings → Appearance → Colour vision*,
saved per account (`ui.vision`), applied at once without `/reload`: `Theme.ApplyVision` repaints every registered region and the pages redraw
the cues in their texts (AU has no event for it: the listeners of `Config:OnChange` and `Theme.OnChange` do it).

| Mode | For | Success | Warning | Error |
|---|---|---|---|---|
| **Normal** (`normal`, default) | everyone | the theme as it is | the theme as it is | the theme as it is |
| **Red-green** (`rg`) | deuteranopia, protanopia | blue | amber-yellow | vermilion |
| **Blue-yellow** (`by`) | tritanopia | teal | pink | red |

- **Only the tokens that carry a meaning** change (`Theme.VISION_TOKENS`). In AU these are **`ok`, `warn` and `err`**: the states of badges,
  of a result, of the byte counter, of a locked tab. AU has no quest levels, recipe colours or graph, so Accord's other vision tokens do not
  exist here. Backgrounds, texts, accent, borders and **the voices** stay as the theme has them: a voice is told by its written label, by
  **a filled icon of its own** (section 9.3) in the mark the player chose (section 10) and, for the inner voice, by its typeface (#186), as a class colour in
  Accord is told by the class name. The colour alone is not enough: simulated, Narrator and inner voice are 2.8 apart (CIEDE2000) for a deuteranope in
  Nebula and Accord, and NPC and romance 2.9 for a protanope in Aurora (`tools/check_colour_vision.py --voices`).
- **Normal is the theme, exactly**: no colour and no cue changes. A test checks it token by token.
- **Accord's palettes**, `Theme.vision[theme][mode]`, read by `Theme.Color(token, theme, mode)` before the theme:

| Theme | Red-green: `ok` / `warn` / `err` | Blue-yellow: `ok` / `warn` / `err` |
|---|---|---|
| Nebula | `#268AF5` / `#FBC837` / `#CA765F` | `#19EBBF` / `#FAA7DE` / `#FE431E` |
| Aurora | `#065BB5` / `#7D4D05` / `#845144` | `#146350` / `#9F0F80` / `#B12307` |
| Accord | `#6DACFE` / `#FBC837` / `#DF9885` | `#19EBBF` / `#F77FD9` / `#FF8773` |

- **How they were chosen** (Accord §10.2): from the owner's hues, by a search on an OKLCH grid, keeping WCAG contrast (text 4.5:1 on the
  surfaces and on `secondary-container`, `on-error` 4.5:1 on `err`, in Aurora also the 16 % badge) and a CIEDE2000 distance of at least 10
  between the three states, with normal vision and with the deficiency simulated (Machado, Oliveira and Fernandes 2009, severity 1, linear RGB).
  `tools/check_colour_vision.py` (Accord's, for the three states; `Tests/check_theme_colors.py` runs it) repeats the simulation: the closest pair is
  10.9 apart (Aurora, red-green). `Tests/TestTheme.lua` checks contrast in every theme × mode.
- **Never colour alone** (Accord §10.3). In a deficiency mode (`Theme.VisionOn()`) a state has a second cue, a shape in its colour before the
  text: a check (`check`) for `ok`, a triangle (`warning`) for `warn`, a cross (`close`) for `err` (`Theme.Cue(token)`, `Theme.WithCue(token,
  text)`; empty in Normal). AU's places where a state is coloured all carry words already (the badges, the byte counter's "(cut)", the locked tab's
  sentence, the chosen option of a story): the cue is added in front of them; none read by colour alone.
- *(UI-AC2)* A result line (`W.Say`) begins with its tone's icon in every mode (`check_circle`, `warning`, `error`), as in Accord.

With the icon of each voice, this fixes [#500](https://github.com/Finland6738/azeroth-unspoken/issues/500).

## 9. Widgets and media to add or change

### 9.1 The widget kit (UI-AC2)

AU's kit is `UI/Widgets.lua` and `UI/Widgets/{Controls,DataTable,ThinBar}.lua` (UI-ECO). Against Accord's `UI/Widgets/`:

| AU today | Accord | What UI-AC2 does |
|---|---|---|
| no state layers; a white hover on some controls | `StateLayer`, `SetState`, `SetStateColor`, `TrackState`, `Theme.STATE`, `Theme.Ink` | **add**; every control uses them (section 6.2) |
| `W.FlatButton(parent, text, w, h, onClick, kind)`: *primary*, *secondary*, *ghost*, *neon*, *danger*, *text* | `Widgets.Button(parent, opts)`: *filled*, *tonal* (default), *outlined*, *text*, with an icon, `dense`, `compact`, `:SetIconOnly`; `Widgets.HEIGHT` 40 / 36 / 32 | **change** to Accord's; *primary* → filled, *secondary* → tonal, *ghost* → outlined (or an icon button), *neon* → filled, *text* → text; **keep *danger*** (edge and label `err`); `W.FlatButton` stays a thin wrapper while views move |
| none | `IconButton` | **add** (narrator, close boxes, help) |
| `W.Chip` (a toggle without a check) | `Chip` with a check mark when on, `opts.icon`, `ChipRow`, `Flow` | **change** |
| `W.Segmented` (raised fill) | `Segmented` with a check, dense 32 | **change** |
| `W.Select` (no scroll bar; unused in Settings because the canvas clipped it) | `Select` (5 rows then a scroll bar), `Menu` (`Menu.Show`), `ModeMenu`, `SideMenu` | **change** to `Select` and `Menu`; `ModeMenu` and `SideMenu` only if a page needs them |
| `W.EditBox(parent, w, h)` | `EditBox(parent, opts)` (search icon and clear cross, focus ring), `TextArea` | **change** and **add** `TextArea` |
| `W.Tooltip`, `W.ShowTip` (the inverted plain one) | `Tooltip.Show/Attach` in two forms: plain (`inverse-surface`, radius 4) and rich (`surface-3`, radius 12, title `accent-text`); `Tooltip.Item` for items only | **change**: the themed plain and rich tooltip |
| `W.Toast(host)` (fixed 4 s) | `Snackbar(host)` | **change** to the snackbar of section 6.9 (with AU's pause under the mouse) |
| none | `Skeleton` | **add** |
| none | `SideSheet` | **add** (the detail of a person) |
| `W.Tabs` (2-point sliding bar, no icons) | `Tabs`: 48 high, indicator 3, an icon per tab filled when active, `:SetBadge`, overflow into More | **change** |
| `W.TitleBar`, `W.Window` (52-point bar, one window each) | `TitleBar`; `UI/Window.lua` (size, clamp, scale, resize) and `UI/Shell.lua` (rail, tab row) | **change** `TitleBar` in UI-AC2; the window and the shell are **UI-AC3** |
| `W.Dialog` | `Dialog` (radius 28, `surface-3`, `scrim`, `:SetTitle`, `Widgets.DIALOG`) | **change** |
| `W.Card`, `W.Section` | `Card` (padding 16, radius 12, title with an icon, `SECTION_ICONS`), `Divider` | **change**; `W.Section` becomes a Card with a title |
| `W.Badge` (tones) | `Badge` (`err` / `on-error` for things to do; a tone at 16 % with its word for a status) | **change** |
| `W.Switch` | `Switch` (track 40 × 20 in a 32-high area, the whole pill) with the word on/off | **change** |
| `W.Slider` | `Slider` | **change** (track in `outline`) |
| `W.ChoiceList` | `ChoiceList` (with its scroll bar) | **change** |
| `W.DataTable` (ScrollBox / FauxScrollFrame / pool) | `DataTable` (own pool, sort memory, `PERSON_IDS`, `NameWidth`, empty state, `SetMetrics`), `Sorted`, `Sheet`, `SortMenu` | **change** to Accord's (section 6.7) |
| `W.ThinBar` | `ThinBar` | **change** (track 4; the narrator may keep 2, section 11) |
| none | `Say` (a result line with its tone icon), `Text` (type roles), `RowHover`, `Selection` | **add** |
| none | `GlossButton` (Guild Finder's pill) | **add**, used only where the owner asks (section 11) |
| `W.Adopt`, `W.FitButton`, `W.Hex`, `W.SavePosition` / `RestorePosition` | (none) | `W.Hex` stays; `W.Adopt` stays a net until UI-AC3; positions move to the window code |

Not ported: `LineChart`, `Provenance`, `ClassMark`, `PaintName`, the notice buttons (`notice`, `noticeText`).

**Built in UI-AC2** (files: `UI/Widgets.lua`, `UI/Widgets/{Tooltip,Controls,Fields,DataTable,Sheet,ThinBar,Gloss}.lua`). Every existing view is on these
widgets. Where the kit differs from the table, and why:

- **One tooltip**, not a plain and a rich one: Accord replaced both with a single form after this section was written (its issue #391).
- `W.Button` has two more kinds than Accord: *quiet* (words alone in `text-2`, for the narrator's *Another*, *Edit*, *To chat*) and *romance* (the heart's
  colour). `W.FlatButton` was the thin wrapper for the pieces UI-AC4 rebuilt; it is gone.
- `W.EditBox` returns the edit box itself, not a frame around it. A field shows its tooltip while it has the keyboard, and `W.FormKeys` sends Tab round a
  form ([#502](https://github.com/Finland6738/azeroth-unspoken/issues/502)).
- **One menu frame** for every Select and menu of the addon (Accord makes one per field), in the scale of the window it belongs to.
- **Colour in the status badges** stays at 16 % with the word (20 high); the count badge is Accord's.
- The detail of a person stays a **page** of the Relationships window: beside a list 860 wide there is no room for the sheet. UI-AC3 puts it in
  `W.SideSheet`. `W.Skeleton`, `W.SortMenu` and the glossy pill are in the kit and nothing uses them.
- `W.Sheet` (a story, a song: a page read in its order, with its actions) is written for AU; Accord's is a list of rows.
- *Not ported*: `ModeMenu` and `SideMenu` (no page needs them), `PERSON_IDS`, `NameWidth`, `SetMetrics`.
- **From Azeroth Threatwarden** (same owner, GPL-3.0): the read-only area an export is copied from, and a choice that is shown but cannot be taken, with
  its reason beside it (automatic sending in the chat modes).
- The order of a table is kept for each character (`AzerothUnspokenCharacterDB.ui.tableSort`); the scroll position stays through a refresh and
  after a person's page is closed ([#371](https://github.com/Finland6738/azeroth-unspoken/issues/371)).
- Motion ([#381](https://github.com/Finland6738/azeroth-unspoken/issues/381)): the final state is set first and the animation only draws the way there.
- The journal and Relationships are 860 × 640, the soul window 944 wide: with the larger controls the old sizes cut Italian words. At **window scale 1.5**
  they were taller than a 768-unit screen: UI-AC3 fixed it.
- The narrator box, the NPC dialogue, the guide, the romance popup and the wheel use the new widgets in the layout they had. One thing moved: a long
  answer of the NPC dialogue takes the lines it needs, instead of being cut with the whole text in a tooltip.

### 9.2 Media (UI-AC1, and the atlas in UI-AC2)

`tools/make_media.py` draws them as white shapes (the theme tints them), `UI/Assets.lua` lists them, `Tests/check_media.py` checks both,
`docs/third-party.md` credits them.

| File | Size | What for | Step |
|---|---|---|---|
| `rr_fill_4`, `rr_ring_4` | 64 × 64, slice 4 | radius 4: menus, plain tooltips, fields, snackbar, chosen row | UI-AC1 |
| `rr_fill_16`, `rr_ring_16` | 64 × 64, slice 16 | radius 16: the side sheet | UI-AC1 |
| `rr_fill_20`, `rr_ring_20` | 64 × 64, slice 20 | the full shape of a 40-point control (the `pill` is exact only at 32 and has no ring) | UI-AC1 |
| `rr_fill_28`, `rr_ring_28` | 64 × 64, slice 28 | radius 28: dialogs, the romance popup, the consents | UI-AC1 |
| `rr_ring2_4`, `rr_ring2_16` | 64 × 64 | 2-point rings: the focus of a text field (4), a 16-radius highlight | UI-AC1 |
| `pill_fill`, `pill_gloss`, `pill_rim` | 64 × 64 | the glossy pill (shaded fill, gloss on the top half, 1-pixel edge): copied from Accord, which copied them byte for byte from Azeroth Guild Finder | UI-AC1 |
| `symbols.tga` and `symbols-LICENSE.txt` | 512 × 512, cells of 48, 10 by 10 | the Material Symbols atlas: 72 outlined and 28 filled glyphs (four added by UI-AC3), all of the 100 cells | UI-AC2 |
| `circle_ring_32` | 64 × 64 | the half rings at the ends of the segmented button (a 9-slice corner is drawn squarer by the client, Accord #440) | UI-AC2 |
| `icons.tga`, `voices.tga` | | **removed** in UI-AC2: 384 KB of sheets replaced by the 1 MB atlas, in memory only once an icon shows | UI-AC2 |

The existing `rr_fill_8/12/18`, `rr_ring_8/12/18`, `shadow`, `glow_s`, `glow_l`, `pill`, `circle`, `blob_radial`, `disc_256`, `ring_256` (and, since UI-AC4, `wedge_4` to `wedge_12`, 256 × 256: one slice of the emote wheel), the logos
and the fonts stay.

UI-AC1 made them: the rounded shapes and rings come out of `tools/make_media.py` byte for byte equal to Accord's, and the pill is copied. No widget
uses the new ones yet, so nothing more is loaded at login; they are 213 KB on disk.

### 9.3 The icons: AU's old names and their Material Symbols

How the names of the old sheet moved (UI-AC2; the code says only the new ones, the emote wheel of `Core/Emotes.lua` too). **The list of today is
[ui-icons.md](ui-icons.md)**: a glyph of this table that nothing uses is not in the atlas.

| Old name | Material Symbols | | Old name | Material Symbols |
|---|---|---|---|---|
| `chevron` | `chevron_right` | | `crown` | `crown` |
| `check` | `check` | | `coin` | `paid` |
| `cross` | `close` | | `refresh` | `refresh` |
| `dashed` | `south_east` | | `download` / `upload` | `download` / `upload` |
| `skull` | `skull` | | `bell` | `notifications` |
| `shield` | `shield` | | `flag` | `flag` |
| `heal` | `medical_services` | | `minus` | `remove` |
| `sword` | `swords` | | `gem` | `diamond` |
| `star` | `star` | | `bag` | `shopping_bag` |
| `gear` | `settings` | | `book` | `menu_book` |
| `arrow_up` / `arrow_down` | `arrow_upward` / `arrow_downward` | | `link` | `link` |
| `lock` | `lock` | | `arrow_left` | `arrow_back` |
| `eye` | `visibility` | | `heart` | `favorite` |
| `dot` | `fiber_manual_record` | | `quill` | `ink_pen` |
| `plus` | `add` | | `chat` | `chat` |
| `info` | `info` | | `scroll` | `history_edu` |
| `warn` | `warning` | | `hand` | `waving_hand` |
| `search` | `search` | | `note` | `music_note` |
| `filter` | `filter_alt` | | `smile` | `mood` |
| `copy` | `content_copy` | | `train` | `train` |
| `trash` | `delete` | | `share` | `share` |
| `edit` | `edit` | | `calendar` | `calendar_month` |
| `clock` | `schedule` | | `user` / `users` | `person` / `group` |

**The voices of the narrator** (UI-AC1, owner's request of 2026-12-14) have **filled** Material Symbols already: narrator `menu_book`, inner voice
`visibility`, character `person`, NPC `forum`, Bard `music_note`, romance `favorite`. They are filled cells of the atlas (`Assets.VOICE_ICONS`,
`Assets.VoiceCoords`); UI-AC1 had them in a small sheet of their own, removed by UI-AC2.

New for AU's pages and actions (section 7): `handshake`, `psychology`, `auto_stories`, `queue_music`, `push_pin`, `delete_sweep`,
`person_add`, `person_off`, `person_search`, `list`, `tune`, `palette`, `record_voice_over`, `extension`, `privacy_tip`, `restart_alt`,
`keyboard`, `forum`, `school`, `pause`, `play_arrow`, `visibility_off`, `file_export`, `location_on`, `history`, `south_east`, `help`,
`check_circle`, `error`. The emote wheel keeps its groups of `Emotes.ICONS` (greetings, music, laughter, cheers, bows...) with the glyphs of
this table; UI-AC4 kept them.

## 10. Look settings, saved data and steps

**Settings** (account, `AzerothUnspokenDB.settings.ui`, as UI-ECO's): `ui.theme` gains `accord` (`nebula` | `aurora` | `accord`, default
`nebula`); `ui.vision` (`normal` | `rg` | `by`, default `normal`); `ui.railLabels` (default `false`); `ui.textSize` (`normal` | `large` | `larger`, default `normal`; UI-AC3: the text of the main window at 100, 115 or 130 %). `ui.neon`, `ui.animations`,
`ui.fontSource` and `ui.windowScale` stay. `ui.narrator.voiceMark` (`bar` | `small` | `large` | `band`, default `bar`; owner, 2026-12-14) is
how the narrator box marks the voice: the bar along the left edge with the icon before the name; a 24-point square beside the name; a 40-point
square beside the text; a band of 52 as tall as the box, above its buttons. The square and the band have the voice's colour, opaque, with the icon in
`bg` on it (4.5:1 or more in every theme, whatever the world behind). **Per character** (`AzerothUnspokenCharacterDB`): the main window's centre and size (in `windows`,
under its global name), its last page (`ui.page`, "destination:page") and the tables' sort order. `Config:Merge` adds the new keys and `Config:Validate` brings a wrong value back
to its default; the schema version does not change, as in UI-2. Nothing else of the saved data, no phrase data, no phrase id and no pack format
changes (issue #532, rules).

| Step | What | Pull request | Status |
|---|---|---|---|
| UI-AC0 | ADR 0064, sections 4 to 11 of this spec and its Italian twin (the ROADMAP section "UI-AC" is written by the parent session from this pull request). Docs only | this one | done (docs only; nothing to verify in game) |
| UI-AC1 | Theme: the Accord theme and Accord's values, `outline` and the M3 roles in the three themes, the voices in Accord, `Theme.STATE`, `Theme.SHAPES`, `Theme.TYPE_ROLES` (12-point floor), the media of section 9.2 (not the atlas), colour vision (`ui.vision`, `Theme.vision`, cues, the check tool), switching without `/reload`; tests of token parity, contrast and the vision palettes | [#561](https://github.com/Finland6738/azeroth-unspoken/pull/561) | done: all of it, plus `control-active`, an icon per voice, `Narrator:Ink` for everything on the translucent box, disabled controls, the choice of the voice's mark with filled icons, edges in `outline`, the slider, the opaque badge, `Theme.Line`, capitals with accents, fonts that follow the setting; issues #385, #470, #499, #500 and #501. **Not tried in the client** (section 11) |
| UI-AC2 | Widgets on Accord's kit (section 9.1) and the `symbols.tga` atlas with its tool, licence and credits, [ui-icons.md](ui-icons.md); every existing view still opens; offline tests updated | [#563](https://github.com/Finland6738/azeroth-unspoken/pull/563) | done: the kit, the atlas (96 glyphs, `icons.tga` and `voices.tga` removed), every view on the new widgets, Motion (#381), tables that keep their place and order (#371), scroll bars (#498), switches for every on/off (#493), menus for every choice (#491), hover, snackbars and empty pages (#507), Tab, Enter and answers that wrap (#502), reasons written on the page (#458); mockups drawn from the addon's own frames (`tools/ui_render.py`). Differences in section 9.1. **Not tried in the client** (section 11) |
| UI-AC3 | Shell: `AzerothUnspokenWindow`, the rail and the tab row, the destinations of section 7.4, full-width Settings pages, the client's canvas in one column, commands and key bindings of section 7.6, positions moved | [#564](https://github.com/Finland6738/azeroth-unspoken/pull/564) | done: all of it, plus the size of the text (#503), the options without a control (#494), their grouping (#492), one name for each thing (#496), plain words (#497), the Speak button's menu (#488), the pause on the screen (#490), the narrator's strip (#377), the window whole at every scale (#383). Differences in section 7.4. **Not tried in the client** (section 11) |
| UI-AC4 | The separate pieces of section 7.5 on the new kit: narrator and history, Speak button, NPC dialogue, wizard and consents, romance popup, emote wheel | [#565](https://github.com/Finland6738/azeroth-unspoken/pull/565) | done: all of it; issues [#503](https://github.com/Finland6738/azeroth-unspoken/issues/503), [#489](https://github.com/Finland6738/azeroth-unspoken/issues/489), [#495](https://github.com/Finland6738/azeroth-unspoken/issues/495), [#504](https://github.com/Finland6738/azeroth-unspoken/issues/504), [#469](https://github.com/Finland6738/azeroth-unspoken/issues/469), [#375](https://github.com/Finland6738/azeroth-unspoken/issues/375), [#452](https://github.com/Finland6738/azeroth-unspoken/issues/452), [#448](https://github.com/Finland6738/azeroth-unspoken/issues/448), [#450](https://github.com/Finland6738/azeroth-unspoken/issues/450), [#454](https://github.com/Finland6738/azeroth-unspoken/issues/454), [#468](https://github.com/Finland6738/azeroth-unspoken/issues/468) (of #504 the controller is read only). Differences in section 7.5. **Not tried in the client** (section 11) |
| UI-AC5 | Mockups in the three themes, a design-system sheet, an Accord-vs-Unspoken comparison, wiki, README and README.it, CHANGELOG, an `in-game` issue | this one | done: every picture is made by [`tools/make_mockups.py`](../../tools/make_mockups.py) (the hand-drawn set of `docs/design/mockups` is removed), the gallery and GIFs of `assets/` by `tools/build_assets.py`; the [design-system sheets](mockups/README.md#the-design-system), the [comparison with Accord](accord-comparison.md), #505, #506, [#566](https://github.com/Finland6738/azeroth-unspoken/issues/566) |

## 11. Not verified in the client, and open questions

**Nothing of this part has been tried in the game client**, UI-AC1 to UI-AC4 included. To try in game before trusting the details
(each step repeats its own list):

- the **Accord theme** on screen (its colours were chosen from Accord's logo, never seen in AU's views), and the three themes switching without
  `/reload`, the narrator box included;
- the **new 9-slice radii** (4, 16, 20, 28) and the 2-point rings at fractional UI scales, and the glossy pill;
- the **`symbols.tga` atlas**: TGA loading (a new file needs a client restart), the glyphs at 14 to 24 points, outlined against filled;
- **state layers** with `SetVertexColor` and `SetAlpha` (in the game they are one value: `Theme.Ink`), and the press shrink;
- the **main window**: its default size on small screens, the clamp to the screen, the resize grip, the scale, the rail with and without names,
  the tab row in Italian (the overflow into More), Esc with a Dialog open, the narrator stepping aside;
- what UI-AC3 adds: dragging against the edges of the screen, the strip of the narrator while the page gets shorter, the text at 115 and 130 %, the
  right click of the Speak button next to its drag (the client says which of the two it was), the pages in the client's own Settings, the
  three new key bindings;
- what UI-AC4 adds: the box under the game's menu, popups and map, and over the addon's window while a proposal waits (`SetToplevel`, `Raise`); the menu of the channel over the box;
  a consent over the guide and Esc on it; the free consent over the client's Settings; the texts at 28 and 24 points; the press mode of the wheel (its
  mouse, its number keys, the second press), the end of free look (`MouselookStop`), the right stick (its number and direction), the separators of the wheel (a turned texture);
- the **Select menu** over the main window and over the client's Settings canvas (strata, clipping), the scroll bar of a long menu;
- the **widgets of UI-AC2**: the flat boxes and their edges at fractional scales, the segmented button's half circles, the dialog's Tab and Enter (and
  that Enter does not also open the chat), the dragged scroll bars, the fields of the Settings canvas (focus, Tab), the menu over it;
- the **snackbar** pausing under the mouse; the **side sheet**; the **sheet** pages of a story and a song;
- **colour vision**: the palettes on the real screen, the cue icons inside a line of text (`|T...|t`, size and alignment);
- the move of the saved **window positions** to the main window;
- the voice colours of the Accord theme over real scenes, and its narrator floor of 0.62;
- the **four marks of the voice** (UI-AC1): the filled icons at 16, 24 and 28 points, the corners of the band, a long text beside the large
  square.

**Open questions for the owner** (each step may proceed with the proposal written here):

1. **The voices in the Accord theme**: built with Nebula's values in UI-AC1 (section 5.1). Voices of its own for the teal and gold theme?
2. **The journal's tabs Relationships and People met**: dropped in UI-AC3, since the Relationships destination is one click away (the proposal,
   section 7.4). Right, or should they come back as pages of Journal?
3. **Soul**: one page with two cards, as proposed (UI-AC3). Right, or two tabs (*Traits*, *Topics to avoid*)?
4. **The Speak button's quick menu** ([#488](https://github.com/Finland6738/azeroth-unspoken/issues/488)): which click opens it (the right button
   drags the button today), and which entries? UI-AC3: a right click that does not move opens it, a right drag still moves the button, the entries are
   the proposed ones (Journal, Relationships, Soul, Settings, Pause). Right?
5. **The glossy pill**: where, if anywhere (the narrator's *Send*, the wizard's *Finish*, the romance popup)? Accord uses it only on its guild page. UI-AC4 uses it nowhere (the
   proposal). Right?
6. **Text size** outside the narrator and the dialogue ([#503](https://github.com/Finland6738/azeroth-unspoken/issues/503)): one setting that
   scales the main window's text, or is the window scale enough? UI-AC3 built it: *Normal*, *Large*, *Largest* (100, 115, 130 %). UI-AC4: the narrator
   box and the NPC dialogue follow their own sizes, buttons included; the guide keeps one size.
7. **The main window's default size** (1040 × 700, minimum 760 × 520): fine beside the narrator on the owner's screen?
8. **New key bindings** for Relationships, Soul and Settings (section 7.6): added in UI-AC3, unbound. Wanted?
9. **The narrator's time line**: 2 points as today, or Accord's 4? UI-AC4 keeps 2 (the proposal). Right?
10. **Flat form controls** (section 6.3): Accord's fields, Selects and chips are now square, with solid edges. UI-AC2 followed it (the
    proposal). Right, or back to the rounded ones?
11. **The page *NPCs* of the Settings** (UI-AC3): the NPC dialogue and romance together, in place of the page *Romance* of section 7.4. Right?
12. **The narrator's strip** (UI-AC3): with no room around the window the page gets shorter while a line is on screen. Right, or should the box cover a
    corner of the window?
13. **A waiting proposal under the game's windows** (UI-AC4, #375): it can now be hidden by the map or a panel of the game until you close it. Right?
14. **The consents from a command** (UI-AC4): a card in the middle of the screen with no veil. Right, or at the top like the game's popups?
15. **The press mode of the wheel** (UI-AC4): off by default, as the ADR asks. Right?
