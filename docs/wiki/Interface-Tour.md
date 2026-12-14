# Interface Tour

Every part of Azeroth Unspoken, one picture each, with a line on what it is for and the page that explains it.

> **These pictures are illustrative mockups, not in-game screenshots.** They are drawn from the addon's own code: the
> sizes, colours, buttons, fonts and texts of each window, with invented characters and real lines from the phrase
> database. The addon has not been tried in the real game client yet, so what you see in game may differ in small ways.
> The backgrounds are simple drawings; no game art is used.

The journal, Relationships, the soul, the settings and Info are parts of **one window**: a title bar with the version, a
pause button and the close button, a side bar with an icon for each part, and a row with the name of the part and the tabs
of its pages. You move it by the title bar and resize it from its bottom right corner; it remembers its place, its size
and its last page for each character. The narrator box, the NPC dialogue, the romance window, the emote wheel and the
setup guide are on their own.

> The pictures still show every part as it was before: the journal, Relationships, the soul and the settings in windows of
> their own, the narrator, the guide and the others with their earlier buttons (they are redrawn in step UI-AC5).

Everything has the same look: rounded panels, the same buttons, icons and fonts. Three themes: **Nebula**, dark, the default, **Aurora**, light, and
**Accord**, dark teal and gold (Settings > Appearance > Theme). The pictures show Nebula unless they say otherwise.

![Illustrative mockup: an animated tour of every window of the addon](../design/mockups/interface-tour.gif)

*Illustrative mockup: the whole tour as one animation, a few seconds per window.*

Want every case, not one picture per window? The [assets folder](https://github.com/Finland6738/azeroth-unspoken/tree/main/assets) of the repository has one image for each: the narrator box in every voice and prose depth, every step of the first-run guide, each part of the settings, the output of `/au place`, `/au who` and `/au packs`, and the Italian interface.

## The narrator box

![Illustrative mockup: the narrator box in its four voices](../design/mockups/png/narrator-voices.png)

*Illustrative mockup: the four voices (NPC, character, inner voice, narrator), each with its colour bar and tint. Only
you see the box.* See [[The Narrator and the Four Voices|The-Narrator]].

![Illustrative mockup: a long private reading appearing line by line](../design/mockups/png/narrator-reading.png)

*Illustrative mockup: a verse or a song appears one line at a time; the box is as tall as the whole text from the
start.* See [[Literary Forms|Literary-Forms]].

![Illustrative mockup: a reading longer than twelve lines, scrolled to its last line](../design/mockups/png/narrator-reading-scroll.png)

*Illustrative mockup: past twelve lines the text scrolls with the mouse wheel, and the box follows the line just
revealed.*

![Illustrative mockup: the history of recent lines above the narrator box](../design/mockups/png/narrator-history.png)

*Illustrative mockup: the history (the icon with three lines), where a verse keeps its line breaks.*

![Illustrative mockup: three private notices of the narrator](../design/mockups/png/narrator-notices.png)

*Illustrative mockup: private notices, here a bond reaching a new level, a letter waiting and a song in the songbook.
In game they come one at a time.* See [[Relationships]].

![Illustrative mockup: the narrator box with a text size of 20](../design/mockups/png/narrator-large-font.png)

*Illustrative mockup: a larger text size; the top strip grows with the label.* See [[Settings Reference|Settings]].

![Illustrative mockup: the narrator paused](../design/mockups/png/narrator-paused.png)

*Illustrative mockup: the narrator paused, with the dimmed speak button and its "Paused" badge.*

## Lines for chat

![Illustrative mockup: a line proposed for /say, waiting for confirmation](../design/mockups/png/proposal.png)

*Illustrative mockup: a line proposed for chat. Nothing is sent until you press Send (or the speak key).* See
[[Chat Gateway]].

![Illustrative mockup: the proposal open in the editor](../design/mockups/png/proposal-editor.png)

*Illustrative mockup: Edit opens the line in an editor; Enter sends it, Esc keeps it as it was.*

![Illustrative mockup: the speak button and its tooltips](../design/mockups/png/speak-button.png)

*Illustrative mockup: the speak button in private mode, with a proposal waiting, and with the editor option.*

## NPC dialogue

![Illustrative mockup: the NPC dialogue window with an innkeeper](../design/mockups/png/dialogue-line.png)

*Illustrative mockup: a short dialogue with an innkeeper, answered with a click or the keys 1 to 3.* See
[[NPC Dialogues|NPC-Dialogues]].

## The journal

![Illustrative mockup: the journal, Memories page](../design/mockups/png/journal-memories.png)

*Illustrative mockup: the Memories page, with a letter, a bond that grew, a companion and a grief among the memories.*
See [[Memory and Journal|Memory-and-Journal]].

![Illustrative mockup: the journal, Stories page with the nemeses](../design/mockups/png/journal-stories.png)

*Illustrative mockup: the Stories page, with the stories of two nemeses under their own heading.* See
[[Story Arcs|Story-Arcs]].

![Illustrative mockup: the journal, Songbook page](../design/mockups/png/journal-songbook.png)

*Illustrative mockup: the Songbook, the verses and songs your character heard, with their marks.* See
[[Literary Forms|Literary-Forms]].

## Relationships

![Illustrative mockup: Relationships, the list of people](../design/mockups/png/relations-list.png)

*Illustrative mockup: the page List, with NPCs and players, from the closest bond to a Hated foe. A click on a person opens
a panel beside the list.* See [[Relationships]].

![Illustrative mockup: the detail of an NPC](../design/mockups/png/relations-detail-npc.png)

*Illustrative mockup: the panel of an NPC, with what the addon knows: level, temperament, first meeting, nickname, a favor,
the town and your title there.*

![Illustrative mockup: the detail of a hated NPC](../design/mockups/png/relations-detail-foe.png)

*Illustrative mockup: a Hated NPC, with a grudge for ever, the mark of a broken oath and a title the town withholds.*

![Illustrative mockup: the page People met with identity questions](../design/mockups/png/relations-people.png)

*Illustrative mockup: People met, with two questions about a person's identity and three suggestions.*

![Illustrative mockup: the options of Relationships](../design/mockups/png/relations-options.png)

*Illustrative mockup: the seventeen options of relationships, each on or off with a click; in the window they are grouped in
four cards.*

## Your character

![Illustrative mockup: the Soul](../design/mockups/png/profile.png)

*Illustrative mockup: personality traits, the inner voice, the culture of origin and the topics to avoid.* See
[[Character Soul and Total RP 3|Character-Soul-and-Total-RP-3]].

## The emote wheel

![Illustrative mockup: the emote wheel held at the cursor, Dance lit](../design/mockups/png/emote-wheel.png)

*Illustrative mockup: hold the wheel's key, point at an emote, let go. Released in the centre, nothing is played.* See
[[Emote Wheel|Emote-Wheel]].

## Settings and first run

![Illustrative mockup: the top of the settings](../design/mockups/png/settings-top.png)

*Illustrative mockup: the settings. In the window they have eight pages: General, Appearance, Narrator, Chat, NPCs, Emote
wheel, Modules and Privacy; the game's own Options > AddOns > Azeroth Unspoken has the same pages in one column.* See [[Settings Reference|Settings]].

![Illustrative mockup: the Info part, with the NEBULA community logo](../design/mockups/png/settings-info.png)

*Illustrative mockup: Info, the last icon of the side bar: who made the addon, the thanks to the NEBULA community with its
logo (dark art on the dark themes, light art on Aurora), the licence, and the Ko-fi link to copy with Ctrl+C. `/au about` opens it.*
See [[About and Credits|About]].

![Illustrative mockup: the journal in the light theme Aurora](../design/mockups/png/journal-memories-aurora.png)

*Illustrative mockup: the light theme Aurora, here on the journal. Every window and the narrator box follow the theme
at once, without reloading.* See [[Settings Reference|Settings]].

![Illustrative mockup: the first-run guide, step 1](../design/mockups/png/wizard-1.png)

*Illustrative mockup: the first-run guide opens on the language and a sample of the narrator.* See
[[First-Run Wizard|First-Run-Wizard]].

![Illustrative mockup: the first-run guide, the chat step](../design/mockups/png/wizard-7.png)

*Illustrative mockup: the step that decides what may reach chat; private is the default.*

![Illustrative mockup: the confirmation for automatic sending](../design/mockups/png/consent-auto.png)

*Illustrative mockup: a consent shows its whole warning, and its button waits two seconds before it can be pressed.*
See [[Privacy and Data|Privacy-and-Data]].

## In the chat frame

![Illustrative mockup: /au help in the chat frame](../design/mockups/png/chat-help-window.png)

*Illustrative mockup: `/au help` lists the five groups of commands.* See [[Commands Reference|Commands]].

![Illustrative mockup: /au debug in the chat frame](../design/mockups/png/chat-debug.png)

*Illustrative mockup: `/au debug`, the report to attach to a bug report; the values shown are those of a test
environment, not of a real client.* See [[Troubleshooting]].
