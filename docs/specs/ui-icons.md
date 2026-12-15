# Icons: one name, one icon

> English version. The Italian twin is [ui-icons.it.md](ui-icons.it.md); when they differ, fix both.
>
> The reference of every icon of the interface (UI-AC2, [ADR 0064](../adr/0064-the-interface-follows-azeroth-accord-material-3-rules-three-themes-colour-vision-one-main-window.md)).
> It completes [ui-style.md](ui-style.md) sections 6.8 and 9.3. `Tests/check_media.py` reads this file and fails when the code, the
> atlas and the table below do not say the same thing.

## 1. The rule

- **One name, one icon.** The same word has the same icon everywhere in the addon, and where Azeroth Accord has the same word it has
  Accord's icon.
- **One icon, one meaning.** Before using an icon for something new, look at section 3: if it already says something else, choose
  another one.
- An icon **alone**, without a word, always has a tooltip with its name.
- **Outlined** by default, **filled** for what is active: the chosen tab, the voice on screen, a favourite.
- The game's own icons stay where they say a thing of the game (none in today's interface).
- **To add one**, in the same pull request: its Material Symbols name in `tools/make_icons.py` (the tool refuses a name the font does not
  have), the lists of `AzerothUnspoken/UI/Assets.lua`, its row in section 3 of this file and of its twin. A name the atlas does not
  have shows `info`, so that the mistake is seen.

## 2. Where they come from

Google's [Material Symbols Rounded](https://fonts.google.com/icons), Apache License 2.0 (`Media/symbols-LICENSE.txt`,
[third-party.md](../third-party.md)), drawn by `tools/make_icons.py` from the official font at a pinned commit: weight 400, grade 0,
optical size 24. The atlas is `Media/symbols.tga`, 512 by 512, cells of 48 pixels, ten per row: 72 outlined glyphs, then
28 filled ones: the 100 cells are full, so one more glyph needs a larger sheet. Sizes in the interface: 20 in buttons and tabs, 18 in chips and small buttons, 14
inside a line of text, 32 over an empty table, 24 on the emote wheel.

| Table in the code | What it picks |
|---|---|
| `Assets.VOICE_ICONS` | the voices of the narrator (always filled; owner, 2026-12-14) |
| `W.TONE_ICONS` | how something went: a result line, a line of a tooltip |
| `Theme.CUE_ICONS` | the second cue of a state, in the two colour-vision modes |
| `Emotes.ICONS` | the groups of emotes on the wheel |

## 3. The icons of the atlas

"Where" is where the code uses it today; "—" means that it is in the atlas for a step still to come, which the meaning names.

| Icon | Filled too | Meaning | Where |
|---|---|---|---|
| `chevron_right` |  | "This opens a choice": turned down on a menu that is closed, up on one that is open | Select |
| `check` |  | Chosen; done; yes | checks, chips, segmented button, menus, a question about an identity, the cue of `ok` |
| `close` |  | Close, cancel, take away a choice, empty a field, dismiss | title bar, snackbar, search field, traits, people met, the cue of `err` |
| `south_east` |  | The grip that resizes a window | main window |
| `arrow_upward` |  | Ascending order | table headers, "Sort by" |
| `arrow_downward` |  | Descending order | table headers, "Sort by" |
| `arrow_back` |  | Back to the list | journal (a story, a song) |
| `add` |  | One step more | sliders, the guide's intensity |
| `remove` |  | One step less | sliders, the guide's intensity |
| `search` |  | Search | search field |
| `info` | yes | Info: who made the addon, its licence; also what shows for a name the atlas does not have | rail of the window, Info, Settings > Privacy |
| `warning` |  | Careful: something to know before going on | result lines, tooltips, the cue of `warn` |
| `error` |  | It did not work | result lines, tooltips |
| `check_circle` |  | It worked | result lines, tooltips |
| `help` |  | Help for a page (a step still to come) | — |
| `lock` |  | Something locked (a step still to come) | — |
| `history_edu` | yes | The Journal | rail of the window |
| `handshake` | yes | Relationships, the people you know | rail of the window, relationships (empty list) |
| `psychology` | yes | The Soul: traits, yours or another person's | rail of the window, soul page, a person's sheet |
| `settings` | yes | The settings | rail of the window, the guide's last page, the client's Settings |
| `history` | yes | What happened: the memories, the narrator's history | journal page, narrator box, Settings > Narrator |
| `location_on` | yes | Places | journal page |
| `flag` | yes | Facts: what the lines remember of you | journal page |
| `schedule` | yes | This session | journal page |
| `auto_stories` | yes | Stories | journal page, Settings > General |
| `queue_music` | yes | The songbook | journal page |
| `list` | yes | A list of everyone | relationships page, the presets of the emote wheel |
| `person_search` | yes | People met, the players you meet | relationships page, its empty table, relationships (options) |
| `tune` | yes | Options; what you set yourself | relationships page, a person's sheet, Settings > General, Settings > Narrator |
| `palette` | yes | Appearance | Settings > Appearance |
| `chat` | yes | Chat: what others may read; an emote without a picture of its own | Settings > Chat, emote wheel |
| `record_voice_over` | yes | The voice of the narrator: its settings, what it tells | Settings > Narrator, relationships (options) |
| `mood` | yes | Emotes | Settings > Emote wheel |
| `favorite` | yes | Romance; Ko-fi, the support to the addon | romance popup, a flirt answer, the voice of romance, Settings > NPCs, Info |
| `extension` | yes | Modules | Settings > Modules |
| `privacy_tip` | yes | Privacy and consents: what asks first | Settings > Privacy, relationships (options), the question of a consent |
| `school` |  | The setup guide | Settings > General |
| `push_pin` | yes | Kept for good | a permanent memory |
| `delete` |  | Delete one thing | Settings > Emote wheel (a preset) |
| `delete_sweep` |  | Forget everything | journal, relationships |
| `file_export` |  | Export as a text to copy | journal, relationships |
| `edit` |  | Edit a text: the proposed line | the guide's last page |
| `person_add` |  | Add a person | people met |
| `person_off` |  | Remove a person | a person's sheet |
| `restart_alt` |  | Start again from neutral | soul page |
| `refresh` |  | Back to the place or the values of the start; reload the interface | Settings (window and narrator positions, the wheel's slices, after a change of language) |
| `keyboard` |  | Keys | Settings > Emote wheel, the guide's last page |
| `content_copy` |  | Copy (a step still to come: the game lets no addon copy a text by itself) | — |
| `share` |  | Share a piece of the Bard | narrator box |
| `star` | yes | A favourite | songbook |
| `ink_pen` |  | The Speak button: a line of your character | Settings > Chat, the guide's list of keys (the button itself shows the addon's logo) |
| `pause` |  | Pause the narrator | narrator box, title bar of the window, Settings > Narrator |
| `play_arrow` |  | Resume the narrator | narrator box, title bar of the window |
| `visibility_off` |  | Out of sight: hide the box; a topic to avoid | narrator box, soul page |
| `menu_book` | yes | The voice of the narrator | narrator box |
| `visibility` | yes | The inner voice; what the addon observed | narrator box, a person's sheet |
| `person` | yes | The voice of the character | narrator box |
| `forum` | yes | The voice of an NPC, a dialogue, the NPCs | narrator box, Settings > NPCs, relationships (options) |
| `music_note` | yes | The voice of the Bard | narrator box, Settings > Narrator |
| `waving_hand` |  | On the emote wheel only: greetings | emote wheel |
| `train` |  | On the emote wheel only: the train | emote wheel |
| `swords` |  | On the emote wheel only: a taunt | emote wheel |
| `shield` |  | On the emote wheel only: showing off one's strength | emote wheel |
| `skull` |  | On the emote wheel only: the chicken | emote wheel |
| `crown` |  | On the emote wheel only: bows | emote wheel |
| `notifications` |  | On the emote wheel only: the cow | emote wheel |
| `shopping_bag` |  | On the emote wheel only: eating and drinking | emote wheel |
| `fiber_manual_record` |  | On the emote wheel only: tears and mourning | emote wheel |
| `format_size` |  | The size of the text and of the window | Settings > Appearance |
| `speed` |  | How much and how often: the lines, the messages | Settings > Narrator, Settings > Chat |
| `badge` |  | Who your character is: the name, the Total RP 3 status | Settings > General, Settings > Chat |
| `library_books` |  | The packs of lines | Settings > General, Settings > Modules |

## 4. Wanted exceptions

- **The emote wheel** tells groups of emotes apart, in a circle where each slice has its name under it: there an icon stands for a
  gesture, not for a part of the addon. It may use an icon of the table above (`favorite` for a kiss, `flag` for a salute, `menu_book` for a
  prayer, `schedule` for resting, `warning` for anger, `star` for a cheer, `check` and `close` for yes and no, `arrow_upward` for
  pointing, `music_note` for a dance, `mood` for a laugh).
- **The last page of the guide** (UI-AC4) shows each part of the addon with the icon it has everywhere else: `ink_pen`, `edit`, `pause`, `history`, `forum`, `mood`,
  `history_edu`, `handshake`, `psychology`, `settings`, `music_note`.
- **`visibility`** is the inner voice and also what the addon observed of a person: both are a look, and they are never on the same page.
