# Memory and Journal

**Living Memory** lets the narrator remember what your character has lived through, and recall it later. The **journal** is where you read, keep or erase those memories.

## What it is

The addon keeps only **significant moments**, never chat text. For example:

| Memory | When it is saved |
|---|---|
| **First visit** | the first time you enter a zone (a capital counts more). Zones flown over on a flight path do not count, nor a zone you only cross: leaving it within 30 seconds, without dying or fleeing, takes the visit back |
| **Return** | you come back to a zone after at least a day away. Logging in where you logged out is not a return: the visit goes on |
| **Death** | you die (two deaths in the same zone within a minute count as one) |
| **Flight** | you leave a zone in combat or with low health (below about a third) |
| **Level reached** | you gain a level (every tenth level is a milestone) |
| **Story** | a [[personal story|Story-Arcs]] ends |
| **A bond changes** | a [[relationship|Relationships]] changes in a meaningful way |
| **An oath broken** | you abandon a quest you had sworn to an NPC who was your friend (see [[Relationships]]) |
| **A favor done** | you did a small favor a friendly NPC asked of you (see [[Relationships]]) |
| **A nickname** | a close friend among the NPCs gave your character a nickname: the line shows it (see [[Relationships]]) |
| **Guest-right broken** | you raised your hand against the innkeeper of your hearth, or under their roof (kept for good, the town only; see [[Relationships]]) |
| **An honorary title** | a town gives you a title for the first time, such as *Friend of Goldshire* (kept for good; see [[Relationships]]) |
| **A bond with a companion** | the bond with your pet becomes *trusted* or *beyond words* (kept for good; see [[Relationships]]) |
| **A companion fallen** | your pet died |
| **Mourning** | you found dead an NPC you were close to (kept for good) |
| **A companion of the road lost** | a member of your group died beside you (no name is kept) |
| **A letter** | an NPC you are close to wrote to you while you were away: the line is the letter (kept for good; never game mail) |
| **A chat** | you finish an [[NPC dialogue|NPC-Dialogues]] |

It also remembers **places**: how many times you visited, when first and last, and whether the last visit ended badly.

### Honest recall

The narrator only says *"I remember this place"* when there **really is** a memory behind it. It never pretends. A return after one day might bring a line about the first time you came; coming back to where you fell might bring a darker thought. If there is no memory, there is no recall line.

Memory is saved **per character**.

## How to use it

### The journal

The journal is the first part of the addon's window. Open it with `/au journal`, with the **Journal** icon at the top of the side bar, from the right-click menu of the speak button, or with a key you bind. **Esc**, the **X** of the title bar, or `/au journal` again closes it. How to move and resize the window is in the [[Settings Reference|Settings#the-main-window]].

| Page | Shows |
|---|---|
| **Memories** | your saved memories, newest first, with their date |
| **Places** | the places you remember, with visits and whether the last one ended badly |
| **Facts** | small markers set by stories, dialogues or you (the commands call them *flags*) |
| **Session** | the moments of this session only; forgotten when you log out |
| **Stories** | your [[personal stories|Story-Arcs]] |
| **Songbook** | the verses, songs and inscriptions your character heard or read (see [[Literary Forms|Literary-Forms]]): open one to read it whole, learn it by heart, mark it as a favourite, mute it or forget it |

How you stand with people is in a part of its own, [[Relationships]].

The pages are tabs in the row at the top of the window; the one on screen is brighter and has a bar under its name, so it does not depend on colour alone. A page's note, such as *"This session only"*, sits on its own line above the list. The rows are a **table** that scrolls with the mouse wheel: the text of the entry, its date in the monospaced font, and the buttons of the row. Click a column title (**Entry**, **Date**) to sort by it; click it again to reverse the order, and the sorted column is marked with an arrow. Each page keeps the order you chose, for each character. The Stories page and an open song are read in their own order, so they have no column titles and do not sort; **Back to the list** takes you back from a story or a song. A row too long for the window is cut: point at it to read it whole in a tooltip, or make the window wider.

On each row you can:

- **keep** a memory to make it **permanent** (it is never removed to make room), or **release** it;
- **delete** a memory;
- **forget** a place (the next visit counts as a first visit again);
- **clear** a fact.

Deleting, forgetting and clearing cannot be undone, so their buttons have the red outline of the actions that lose data and **ask in a dialog** over the window: *"Delete this memory?"* with *This cannot be undone.*, the action's own word as the red button (**Delete**, **Forget**, **Clear**) and **Cancel**. **Esc**, **Cancel** or closing the window cancels the question and changes nothing; **Esc** closes only the dialog, not the journal. If a fight starts, the question is cancelled; a question you open during a fight does not keep **Esc** to itself: it closes together with the journal, and nothing changes. In a question **Enter** presses the highlighted answer (Cancel, when something would be lost) and **Tab** moves to the other one. When you confirm, a short **notice** at the bottom right says what happened (*Memory deleted.*, *Place forgotten.*, *Fact cleared.*); it goes by itself after a few seconds, waits while the mouse is on it, and has a close button. Keeping a memory, or opening a story, asks nothing: you can undo it.

The first button of a memory says what a click does. **Keep** makes it permanent and yours: it is never removed to make room (a permanent memory the addon recorded also says *Keep*: yours, it never goes back to ordinary for another). **Release**, on a memory you keep, makes it ordinary again. When the journal is full of ordinary memories, releasing one also removes the least important ones, so **Release** then has the red outline and asks first, saying how many would go.

At the bottom:

- **Export** shows the whole journal as text, in a box over the page that scrolls to the end however long the journal is. The text is already selected: press **Ctrl+C** to copy it; **Esc** or **Close** closes it. The addon cannot write files, so copying is the way to keep a copy outside the game.
- **Forget everything** (red outline) erases the memory. It asks in the same kind of dialog (*"Forget everything?"*, *Erases every memory, place and fact. The relationships stay. This cannot be undone.*) and confirms with a notice. When the memory is switched off or cannot be changed, the line beside the buttons says why. It does not touch relationships.

The same line sums up what the journal holds. The colours of the window follow the theme you chose in **Settings > Appearance** at once, without `/reload`.

## Commands

| Command | What it does |
|---|---|
| `/au journal` | opens the journal, or closes it when it is on screen |
| `/au journal list` | prints a summary and the 8 newest memories with their numbers |
| `/au journal places` | prints the places you remember |
| `/au journal flag` | lists the facts |
| `/au journal flag <name>` | notes a fact, or clears it if already there (letters, digits and `_`) |
| `/au journal export` | shows the journal as text to copy |
| `/au journal pin <n>` | keeps memory `n` for good; on one you keep already, releases it |
| `/au journal delete <n>` | deletes memory `n`; asks first |
| `/au journal forget <place>` | forgets a place; asks first |
| `/au journal reset [what]` | erases memories (see below); asks first |
| `/au memory` | clears the list of **lines already used** (see below) |

### Resetting

`/au journal reset` erases part or all of the memory. Choose what:

| Value | Erases |
|---|---|
| `all` (default) | everything |
| `memories` | all memories |
| `ordinary` | memories that are not permanent |
| `places` | the places |
| `flags` | the facts |

A word that is not in the table erases nothing. As with [[every command that deletes|Commands#commands-that-delete]], the addon asks you to **repeat the same command within 30 seconds** to confirm. If you do not, nothing is erased.

### Two different "memories"

- The **journal** holds your character's memories, described on this page.
- `/au memory` clears something else: the list of **lines recently used**, which the addon keeps so it does not repeat itself. Clearing it lets familiar lines come back sooner. It does not touch the journal and asks no confirmation.

## Examples

- See your last memories: `/au journal list`, then keep the one you like: `/au journal pin 12`.
- Make a place feel new again: `/au journal forget Elwynn Forest`.
- Mark something for yourself: `/au journal flag met_the_stranger`.
- Start a character's memory over: `/au journal reset all`, then the same command again within 30 seconds.

## Limits

To keep things light, the journal keeps up to **500 ordinary memories** per character. Above that, the least significant and oldest ones are dropped first. **Permanent** memories are never dropped (up to 200). When 200 are permanent and the addon records another permanent one (a vow, a title, the end of a story), the oldest permanent memory the addon recorded becomes ordinary again (it is not deleted) and `/au debug` reports it; the memories you pinned yourself always stay permanent, and when all 200 are yours the new one stays ordinary. Up to 300 places and 1,000 facts are kept. Small moments of low importance stay only in the **Session** page.

## Settings

| Setting | Default | Where |
|---|---|---|
| Memory module | on | **[[Settings|Settings#modules]] > Modules** |

With the module off, nothing new is remembered, recall lines stop, and the commands that print or change the memory (`/au journal list`, `pin`, `delete`...) say that memory is off.

The journal itself still opens, with `/au journal` or from the side bar. A line at its bottom then says *"Memory is off: turn it on in the settings (the Memory module)"*: you can read the journal, but the row buttons and **Forget everything** are greyed out. The same happens, with *"Read-only: saved by a newer version of the addon"*, when the memory was saved by a newer version of the addon. The Stories page follows its own module.

## What you will see

- New entries in the journal after the moments listed above. There is no pop-up when a memory is saved.
- Now and then, a line that recalls a real memory, in the narrator box.
- After a command, a short confirmation in your chat window, such as *"memory #12 is now permanent."*

![Illustrative mockup: the journal, Memories page](../design/mockups/png/journal-memories.png)

*Illustrative mockup, not an in-game screenshot: the Memories page, with a letter, a bond that grew, a companion and a grief. The pictures on this page still show the windows as they were before they became one window (they are redrawn in step UI-AC5).*

![Illustrative mockup: a letter in the journal](../design/mockups/png/journal-letter.png)

*Illustrative mockup, not an in-game screenshot: a letter from an NPC you are close to; a row too long for the window shows its whole text when you point at it.*

![Illustrative mockup: deleting a memory asks for a second click](../design/mockups/png/journal-delete-armed.png)

*Illustrative mockup of the earlier look, not an in-game screenshot: the old way of asking, a second click that turned the button into OK. Now the window asks in a dialog instead (see above).*

![Illustrative mockup: the export of the journal](../design/mockups/png/journal-export.png)

*Illustrative mockup, not an in-game screenshot: Export opens the journal as text, selected and ready to copy.*

## Tips

- Keep the memories that define your character, so they stay forever.
- Export the journal now and then and paste it into your RP notes or a document.
- If you play a character who "forgets", reset the ordinary memories and leave only the ones you kept.
