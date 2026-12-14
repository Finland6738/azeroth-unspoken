# NPC Dialogues

**NPC Alive** adds small **dialogues** with the NPCs you deal with: a few words with the innkeeper, a remark from a merchant, a guard's warning.

> **These dialogues are simulated.** They are written by the addon, not spoken by the real NPC. They never appear in chat, never change quests, vendors, gossip or any game window, and have no effect on the game. The window always carries the label **"addon ambient dialogue"** so there is no confusion.

## What it is

When you deal with an NPC, the addon may offer a short exchange: the NPC says a line, and you pick one of one to three neutral answers. The conversation can go on for a few steps, then ends.

There are five kinds of NPC: **innkeeper**, **merchant**, **guard**, **flight master** and **trainer**, with 169 lines in all. The NPC speaks according to their character (gruff, jovial, warm, formal, terse...) and according to whether **you know each other**: a stranger is greeted differently from a regular customer. An NPC's own lines (its name, its temperament, its manner of speaking) make up most of what it says, about six lines in ten, however many lines of its trade or for your race the addon holds; the same line never comes twice in a row.

## How to use it

### When the offer appears

A small button, **Listen (NPC dialogue)**, appears when you:

- open an NPC's **vendor**, **flight** or **training** window;
- talk to an **innkeeper** you already know.

Click it to open the dialogue. If you ignore it, it goes away by itself after about 20 seconds.

### Opening it yourself

- Target an NPC and type `/au talk`.
- Or bind the key **NPC dialogue (open/close)** under Options → Keybindings → AddOns → Azeroth Unspoken.

### In the dialogue window

- The header always says **addon ambient dialogue** (a label that cannot be hidden): the conversation is made up by the addon, it is not the real NPC. The NPC's role and name are in the NPC voice's colour, with a bar of the same colour along the left edge.
- Read the NPC's line.
- Click one of the answers to reply, or press its key: the answers are numbered 1 to 5, and the key you bound to one is written at its right end. A long answer takes the lines it needs.
- Click **Close**, use the key again, or type `/au talk close` to end it.
- Drag the window to move it, unless **Position locked** is on; **Reset window positions** (Settings > Appearance) puts it back. It tries not to cover the game's own windows.
- **Esc** does not close it, on purpose: Esc also closes the game's own NPC windows (gossip, vendor, quests), and the dialogue must never take part in that. Use **Close** in its header, the key or `/au talk close`.
- Its **Text size** and **Background opacity** are in **[[Settings|Settings#npcs]] > NPCs**, and its size follows **Window scale** in **Settings > Appearance**. The line always sits under the NPC's name, and the answers under the line, so nothing overlaps at large sizes.

The dialogue closes by itself if combat starts, you die, you change zone, you open the window of another NPC (a vendor, a trainer, a quest giver), or you do not answer for two minutes. Only selecting another NPC does not close a dialogue that is open; it does withdraw an offer you had not accepted yet.

**Romantic answers.** With the **Attraction axis** on (see [[Relationships|Relationships#romance]]), one or two extra answers may come after the usual ones, numbered 4 and 5, with an NPC of the opposite sex you know well enough: a heart before the words, a coral (Nebula) or brick red (Aurora) border and text, and a tooltip that says the NPC may welcome it, stay cold or refuse. They are always extra: the usual answers stay, and nobody is ever made to flirt. After the NPC's reply they leave the conversation. An answer that starts a moment (*Ask for a word alone*) closes the dialogue and opens the romance window. The NPC's reply fits their temperament (cheerful, gruff, stoic...) or their trade (innkeeper, guard, merchant, trainer, quest giver). With a humanoid NPC of your own sex the answer appears too, and the NPC always declines it, kindly and clearly (see [[Relationships|Relationships#active-romance]]). Children never get a romantic answer, and neither does an NPC whose role you set by hand with `/au talk role` (the role must come from the game).

## When there is no dialogue

The addon tells you why when it cannot open a dialogue. The most common reasons:

| Message | Meaning |
|---|---|
| *No NPC in front of you* | select an NPC, or open their vendor, flight or training window |
| *The dialogues are only with NPCs* | never with other players |
| *There is no dialogue with a hostile creature* | only friendly NPCs talk |
| *I am not sure who this is, and I will not guess* | open their window first, or say their role with `/au talk role <role>` |
| *I do not have a dialogue for this NPC yet* | this kind of NPC has no lines yet |
| *Not during combat* / *Not during a cinematic* / *Not while dead* | try again later |
| *The narrator is paused* | resume with `/au pause` |
| *Intensity is zero: dialogues open only by hand* | at intensity 0 the button does not appear by itself, but `/au talk` still works |
| *NPC dialogues are off* | turn the **NPC dialogues** module back on in **Settings > Modules** |

## Commands

| Command | What it does |
|---|---|
| `/au talk` | opens the dialogue with the NPC in front of you |
| `/au talk test [style]` | opens a dialogue with a **test innkeeper**, without a real NPC; leaves no trace. Styles: `gruff`, `jovial`, `warm`, `formal`, `terse`, `neutral` |
| `/au talk close` | closes the dialogue |
| `/au talk role <role>` | tells the addon the role of the NPC in front of you: `innkeeper`, `merchant`, `guard`, `flightmaster`, `trainer`, `banker` |
| `/au talk offer [on\|off]` | whether the button appears by itself; with no value, switches it |
| `/au talk status` | prints the current state, for troubleshooting |

`/au talk role` works for NPCs already in your [[relationships|Relationships]] list: talk to them once through the normal game dialogue first.

## What it leaves behind

The dialogue itself is not saved: no line of it is kept. When it ends, it may leave:

- a small **fact** and a short memory (*"A chat"*) in your [[journal|Memory-and-Journal]];
- a small change in your **relationship** with that NPC.

Nothing else changes, in the game or in the addon. If the Memory or Relationships module is off, nothing is written there.

## Settings

| Setting | Default | Where |
|---|---|---|
| NPC dialogues module | on | **[[Settings|Settings#modules]] > Modules** |
| Automatic offer | on | **[[Settings|Settings#npcs]] > NPCs**, **Offer it by itself**; `/au talk offer on\|off` |
| Text size | 13 (12–24) | **Settings > NPCs** |
| Background opacity | 92% (30–100%) | **Settings > NPCs** |
| Key binding | none | Options → Keybindings → AddOns |

## Examples

- Try it anywhere: `/au talk test jovial`.
- Your favourite innkeeper is not recognized: target them and type `/au talk role innkeeper`.
- You prefer to open dialogues only by hand: turn **Offer it by itself** off (or `/au talk offer off`), then use the key.

## What you will see

- The small **Listen (NPC dialogue)** button next to the NPC's window.
- A separate dialogue window with the NPC's name, the label **addon ambient dialogue**, the NPC's line and your answers.
- Nothing in chat.

![Illustrative mockup: the NPC dialogue offered](../design/mockups/png/dialogue-offered.png)

*Illustrative mockup, not an in-game screenshot: the dialogue offered when you talk to an innkeeper.*

![Illustrative mockup: an NPC dialogue with its answers](../design/mockups/png/dialogue-line.png)

*Illustrative mockup, not an in-game screenshot: a line and its answers, chosen with a click or the keys 1 to 5.*

![Illustrative mockup: the last line of an NPC dialogue](../design/mockups/png/dialogue-last.png)

*Illustrative mockup, not an in-game screenshot: the last line of the dialogue, with Close.*
