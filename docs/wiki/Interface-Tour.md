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

Everything has the same look: rounded panels, the same buttons, icons and fonts. Three themes: **Nebula**, dark, the default, **Aurora**, light, and
**Accord**, dark teal and gold (Settings > Appearance > Theme). The pictures below use all three, so that you can see them.

![Illustrative mockup: an animated tour of every window of the addon](../../assets/interface-tour.gif)

*Illustrative mockup: the whole tour as one animation, a few seconds per window.*

Want every case, not one picture per window? The [assets folder](https://github.com/Finland6738/azeroth-unspoken/tree/main/assets) of the repository is a gallery of all of them, in the three themes and in Italian.

## The narrator box

![Illustrative mockup: the narrator box in its four voices](../specs/mockups/au-narrator-voices-nebula-en.webp)

*Illustrative mockup: the four voices (NPC, character, inner voice, narrator), each with its colour bar and tint. Only
you see the box.* See [[The Narrator and the Four Voices|The-Narrator]].

![Illustrative mockup: a long private reading appearing line by line](../specs/mockups/au-narrator-reading-nebula-en.webp)

*Illustrative mockup: a verse or a song appears one line at a time; the box is as tall as the whole text from the
start.* See [[Literary Forms|Literary-Forms]].

![Illustrative mockup: a reading longer than twelve lines, scrolled to its last line](../specs/mockups/au-narrator-reading-scroll-nebula-en.webp)

*Illustrative mockup: past twelve lines the text scrolls with the mouse wheel, and the box follows the line just
revealed.*

![Illustrative mockup: the history of recent lines above the narrator box](../specs/mockups/au-narrator-history-nebula-en.webp)

*Illustrative mockup: the history (the clock icon at the top of the box), where a verse keeps its line breaks.*

![Illustrative mockup: three private notices of the narrator](../specs/mockups/au-narrator-notices-nebula-en.webp)

*Illustrative mockup: private notices, here a bond reaching a new level, a letter waiting and a song in the songbook.
In game they come one at a time.* See [[Relationships]].

![Illustrative mockup: the narrator box and the NPC dialogue with the largest text](../specs/mockups/au-text-large-nebula-en.webp)

*Illustrative mockup: the largest text of the narrator and of the NPC dialogue; buttons, icons and the top strip grow with it.* See [[Settings Reference|Settings]].

![Illustrative mockup: the narrator paused](../specs/mockups/au-narrator-paused-aurora-en.webp)

*Illustrative mockup: the narrator paused: the box says so, its button resumes, and the speak button wears the "Paused" badge.*

## Lines for chat

![Illustrative mockup: a line proposed for /say, waiting for confirmation](../specs/mockups/au-proposal-nebula-en.webp)

*Illustrative mockup: a line proposed for chat. Nothing is sent until you press Send (or the speak key).* See
[[Chat Gateway]].

![Illustrative mockup: the proposal open in the editor](../specs/mockups/au-proposal-editor-nebula-en.webp)

*Illustrative mockup: Edit opens the line in an editor; Enter sends it, Esc keeps it as it was.*

![Illustrative mockup: the speak button and its tooltips](../specs/mockups/au-speak-button-nebula-en.webp)

*Illustrative mockup: the speak button and its tooltip, in private mode and with a proposal waiting.*

## NPC dialogue

![Illustrative mockup: the NPC dialogue window with an innkeeper](../specs/mockups/au-dialogue-nebula-en.webp)

*Illustrative mockup: a short dialogue with an innkeeper, answered with a click or the keys 1 to 3.* See
[[NPC Dialogues|NPC-Dialogues]].

## The journal

![Illustrative mockup: the journal, Memories page](../specs/mockups/au-journal-nebula-en.webp)

*Illustrative mockup: the Memories page, with a letter, a bond that grew, a companion and a grief among the memories.*
See [[Memory and Journal|Memory-and-Journal]].

![Illustrative mockup: the journal, Stories page with the nemeses](../specs/mockups/au-journal-stories-nebula-en.webp)

*Illustrative mockup: the Stories page, with the stories of two nemeses under their own heading.* See
[[Story Arcs|Story-Arcs]].

![Illustrative mockup: the journal, Songbook page](../specs/mockups/au-songbook-nebula-en.webp)

*Illustrative mockup: the Songbook, the verses and songs your character heard, with their marks.* See
[[Literary Forms|Literary-Forms]].

## Relationships

![Illustrative mockup: Relationships, the list of people](../specs/mockups/au-relationships-nebula-en.webp)

*Illustrative mockup: the page List, with NPCs and players, from the closest bond to a Hated foe. A click on a person opens
a panel beside the list.* See [[Relationships]].

![Illustrative mockup: the detail of an NPC](../specs/mockups/au-relationship-npc-accord-en.webp)

*Illustrative mockup: the panel of an NPC, scrolled to what the addon knows: the level of the bond, the temperament and
the first meeting.*

![Illustrative mockup: the detail of an enemy NPC](../specs/mockups/au-relationship-foe-nebula-en.webp)

*Illustrative mockup: an NPC who counts you as an enemy, with what you chose about them.*

![Illustrative mockup: the page People met with three suggestions](../specs/mockups/au-relationship-people-accord-en.webp)

*Illustrative mockup: People met, with a box to add a player and three suggestions, each to add or dismiss.*

![Illustrative mockup: the options of Relationships](../specs/mockups/au-relationship-options-nebula-en.webp)

*Illustrative mockup: the options of relationships in cards, each on or off with a click.*

## Your character

![Illustrative mockup: the Soul](../specs/mockups/au-soul-nebula-en.webp)

*Illustrative mockup: personality traits, the inner voice, the culture of origin and the topics to avoid.* See
[[Character Soul and Total RP 3|Character-Soul-and-Total-RP-3]].

## The emote wheel

![Illustrative mockup: the emote wheel held at the cursor, Dance lit](../specs/mockups/au-emote-wheel-nebula-en.webp)

*Illustrative mockup: hold the wheel's key, point at an emote, let go. Released in the centre, nothing is played.* See
[[Emote Wheel|Emote-Wheel]].

## Settings and first run

![Illustrative mockup: the top of the settings](../specs/mockups/au-settings-general-nebula-en.webp)

*Illustrative mockup: the settings. In the window they have eight pages: General, Appearance, Narrator, Chat, NPCs, Emote
wheel, Modules and Privacy; the game's own Options > AddOns > Azeroth Unspoken has the same pages in one column.* See [[Settings Reference|Settings]].

![Illustrative mockup: the Info part, with the NEBULA community logo](../specs/mockups/au-settings-info-nebula-en.webp)

*Illustrative mockup: Info, the last icon of the side bar: who made the addon, the thanks to the NEBULA community with its
logo (dark art on the dark themes, light art on Aurora), the licence, and the Ko-fi link to copy with Ctrl+C. `/au about` opens it.*
See [[About and Credits|About]].

![Illustrative mockup: the journal in the light theme Aurora](../specs/mockups/au-journal-aurora-en.webp)

*Illustrative mockup: the light theme Aurora, here on the journal. Every window and the narrator box follow the theme
at once, without reloading.* See [[Settings Reference|Settings]].

![Illustrative mockup: the first-run guide, step 1](../specs/mockups/au-wizard-language-aurora-en.webp)

*Illustrative mockup: the first-run guide opens on the language and a sample of the narrator.* See
[[First-Run Wizard|First-Run-Wizard]].

![Illustrative mockup: the first-run guide, the chat step](../specs/mockups/au-wizard-chat-accord-en.webp)

*Illustrative mockup: the step that decides what may reach chat; private is the default.*

![Illustrative mockup: the confirmation for automatic sending](../specs/mockups/au-consent-nebula-en.webp)

*Illustrative mockup: a consent shows its whole warning, and its button waits two seconds before it can be pressed.*
See [[Privacy and Data|Privacy-and-Data]].

## In the chat frame

![Illustrative mockup: /au help in the chat frame](../specs/mockups/au-chat-help-accord-en.webp)

*Illustrative mockup: `/au help` lists the five groups of commands.* See [[Commands Reference|Commands]].

![Illustrative mockup: /au debug in the chat frame](../specs/mockups/au-chat-debug-nebula-en.webp)

*Illustrative mockup: `/au debug`, the report to attach to a bug report; the values shown are those of a test
environment, not of a real client.* See [[Troubleshooting]].
