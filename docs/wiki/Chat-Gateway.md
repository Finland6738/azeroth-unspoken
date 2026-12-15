# Chat Gateway

The Chat Gateway decides whether a line stays private or may become something your character says in chat. Its first rule: **nothing reaches public chat without your action.**

## What it is

By default every line stays in the private [[narrator box|The-Narrator]]. If you want, you can let your character's lines become **proposals**: ready-made lines that wait for you to read, edit, change channel and send, or ignore. The addon never posts on your behalf unless you deliberately choose the *automatic* mode, which asks for a confirmation.

Only two [[voices|The-Narrator]] can ever become chat: the **character** voice (as spoken words) and the **narrator** voice (as an emote). The inner voice and NPC voices never go to chat. Neither do [[NPC dialogues|NPC-Dialogues]] and [[personal stories|Story-Arcs]].

Some lines are private whatever their voice, in every mode (also in automatic mode, and when you press "Another" or "To chat"): the narrator's **monologues**, **literary forms** (verses, songs, inscriptions, tales: lines tagged `lore` or `genre_*`, or in the literary category), and every line of **romance** (an NPC's reply to a romantic answer, a scene of the romance window, a private thought after it, any line of the 18+ pack), whatever voice a phrase pack gives it. They appear in the narrator box and nowhere else, with one exception you start yourself: the **Share** button of the [[Bard|Literary-Forms#the-bard]], which sings a song, verse or tale in chat line by line when you click it.

### Sharing a Bard piece

A share is not a proposal and never comes by itself, in any mode (also in automatic mode): it starts only from your click on **Share** (or the songbook's Share row, or `/au bard sing`). It works even in the private mode, because you asked for it; it is refused while the module **Chat proposals** is off, while the narrator is paused, in combat, while Total RP 3 says you are out of character, while a proposal waits, and while another share runs. The first message is an emote on `/emote` (*sings an old song:*), then one verse per message on the channel you chose (`/say` or `/emote`). Every message goes through the gateway's own send: one line, at most 255 bytes, never within the time between two messages (**Settings > Chat**, *Limits*; a share goes at an even pace through the minute, at least 4 seconds apart), never past the messages per minute (the share waits), never while the narrator is paused, never while the game holds chat. On `/say` in the open world each verse needs a click (**Next verse**); on `/emote`, and on `/say` inside an instance, the share goes on by itself. **Stop** ends it.

A chat message is always **one line**. If a line written with a line break ever becomes a proposal, the break is shown and sent as " / ", and the proposal box shows exactly that.

## The four modes

| Mode | Command | What happens |
|---|---|---|
| **Private narrator only** (default) | `/au mode private` | Lines appear in the box, visible to you alone. Nothing goes to chat. |
| **Preview** | `/au mode preview` | Your character's lines become proposals. The speak key opens an **editor** with the text: change it if you like and press **Enter** to send. |
| **Confirm to send** | `/au mode confirm` | The proposal is ready. One press of the speak key or button, or `/au speak`, sends it. You can still edit, change channel or discard it first. |
| **Automatic (where allowed)** | `/au mode auto`, twice | Emotes go out by themselves, and `/say` only inside instances. Everything else stays a proposal. A few per minute at most. |

The command is `/au mode`. Mode names: `private`, `preview`, `confirm`, `auto`, in every interface language.

You can also change the mode in the [[wizard|First-Run-Wizard]] (last step) or in **[[Settings|Settings#chat]] > Chat** (**Mode**).

### Turning on automatic mode

Automatic mode means lines go out in your character's name, seen by everyone nearby, **without you doing anything**. So it never turns on with one click, and never with a double-click:

1. Type `/au mode auto` (or click **Automatic sending** in **Settings > Privacy**, or the automatic card in the wizard).
2. A **confirmation dialog** shows the whole warning: emotes, and `/say` inside instances, would be posted by themselves, in your character's name, visible to everyone nearby, without you pressing anything. Its **Turn on** button is disabled for the first two seconds. Without a dialog (some clients), the same warning goes to the chat box.
3. Press **Turn on**, or repeat the same command or click again **after the short pause and within 30 seconds**. A second click that comes too soon is ignored, and the words beside the switch say *off, read first* and then *off, confirm*. If you do nothing, nothing changes.

To leave automatic mode, choose any other mode, for example `/au mode confirm` or `/au mode private`. Clicking **Automatic sending** while it is on switches you to *Confirm to send*.

## The open-world `/say` rule

World of Warcraft only lets an addon post to `/say` and `/yell` in the open world right after a key press or a mouse click from you. Azeroth Unspoken follows this rule strictly:

- In every mode, `/say`, `/yell`, party, raid, guild and instance messages are sent only from **your gesture**: the speak key, the speak button, a click on **Send**, Enter in the editor, or a command you typed.
- In automatic mode, only **emotes** go out by themselves everywhere, and **`/say` only inside instances**. Everything else waits as a proposal.
- If the game still refuses a send, nothing goes out, the proposal stays where it is, and a message tells you to press the speak key or button to try again.

> This is a careful reading of what the game allows. How the real client treats addon emotes and instance `/say` has not been measured in game yet, so the addon stays on the safe side.

## Proposals: how to use them

When a proposal is waiting:

- the narrator box shows the line, the label says *proposal* and counts down, and a bar of buttons appears under it: the channel in a menu at the left, then **Discard**, **Another**, **Edit**, **To chat** and **Send**, the one coloured button (the theme's accent);
- the speak button lights up (an accent ring and a soft glow), and its tooltip shows the text and the channel.

| Action | Button on the box | Key or command |
|---|---|---|
| Send it | **Send** | speak key, speak button, `/au speak` |
| Edit it | **Edit** (opens the editor, with a **length counter** under it, for example *length 12 of 255*: the bytes the line will take in chat and the channel's limit; over it the counter turns red and says *(cut)*, and the end is cut when sent; Enter sends, Esc closes) | in preview mode, the speak key opens the editor |
| Get a different line | **Another** | `/au another` or its key |
| Copy into the chat box | **To chat** | `/au copy` |
| Change the channel | the channel menu at the left of the bar (choosing one sends nothing) | `/au channel next`; `/au channel <channel>` sets the default |
| Throw it away | **Discard** (the **x** only hides the box: the proposal keeps waiting) | `/au cancel` |

**No proposal waiting?** The speak key, button and `/au speak` ask for a new line that fits the moment (a battle cry in combat, a thought otherwise). It comes as a proposal: press again to send it. In private mode it is shown only to you, in the narrator box.

### The speak button

The speak button is a small round button with the addon's logo (the open scroll) inside a ring in the colours of the current theme. It starts **beside the narrator box**, to its right. The ring lights up under the mouse; while a proposal waits the ring lights up and glows; while the narrator is paused the ring turns amber, the logo grey, the button a little dimmer, and **Paused** is written under it. Drag it with the right mouse button to move it; `/au button reset` puts it back. `/au button` shows or hides it (also **Show the button** in **Settings > Chat**).

- **Left click:** what the tooltip says, below.
- **Shift and a left click:** pauses or resumes the narrator.
- **Right click** (without moving): a menu with **Journal**, **Relationships**, **Soul**, **Settings** and **Pause the narrator**. The first four open that part of the addon's window.

Its tooltip (the addon's own, dark on the light theme and light on the dark one) says what a left click will do now, and reminds you of the right click and of Shift:

| Situation | The tooltip says |
|---|---|
| Private mode (the default) | nothing is ever sent to chat; a click shows a line for the moment, only to you |
| No proposal waiting | a click proposes a line; nothing is sent yet |
| A proposal is waiting | the line, its channel, and "send this line to chat" |
| A proposal is waiting, preview mode | "open it in the editor, then send it from there" |
| A proposal is waiting, `/au button editor on` | "open it in the editor" |

**The button opens the editor instead of sending.** If you prefer to read every line in the editor before it goes out, turn on **A click opens the editor** in **Settings > Chat**, or type `/au button editor on`. A click on the button then opens the waiting proposal in the editor, and you send it with Enter or **Send**. The speak key and `/au speak` still send at once. `/au button editor off` turns it back off (the default).

**Copy to chat box** puts the line into the game's own chat box, already on the right channel. You read it there and press Enter yourself, or edit it with the normal chat tools. This is the most hands-on way to send.

**Another** never sends anything. If you edited the text, your edited version is printed in your chat window so you do not lose it. You cannot swap the line while the editor is open: close it with Esc first.

### How long a proposal waits

A proposal waits **25 seconds** by default; the label of the narrator box counts the seconds down. You can choose 25, 60 or 120 seconds, or **until dismissed**, with **Proposal waits** in **[[Settings|Settings#chat]] > Chat**.

- While the mouse is over the narrator box, the time stops; it resumes where it was when you move the mouse away.
- While you are editing the proposal it does not expire, and after you close the editor the wait starts again.
- When it expires, nothing is sent. If you had typed something, your text is printed in your chat window.

### The line you send is the line you see

While a proposal waits, it stays in the narrator box. Another line that arrives meanwhile (a thought of the inner voice, a monologue, a story notice) goes to the history at once and comes to the box only after the proposal is sent, discarded or expired. So the speak key, the speak button, `/au speak` and the **Send** button always send the line on screen, never one that has already left it. If the client blocks a send, the proposal comes back to the box.

## Channels

The default channel is **automatic**: your character's words go to `/say` and the narrator's lines go to `/emote`. You can pick a fixed default:

| Channel | Command value | Short form |
|---|---|---|
| automatic (default) | `auto` | |
| `/say` | `say` | `s` |
| `/emote` | `emote` | `e` |
| party | `party` | `p` |
| raid | `raid` | |
| guild | `guild` | `g` |
| instance | `instance` | `i` |

Command: `/au channel <value>`. Settings: **Chat**, **Default channel**. If the chosen default is not available when a line is born (no party, no guild...), that line is proposed on the **automatic** channel instead, so it can still be sent. If you cycle a proposal to a channel that is not available, or the group goes away while it waits, the addon tells you and nothing is sent.

When a spoken line is sent as an emote, it is written as *says, "..."* so it still reads naturally.

When a narrator emote is sent on `/say` or a group channel instead of `/emote`, it starts with your character's name
(*Thalia sighs.*), since the game shows the name only in front of real emotes. With **Emotes between asterisks** on, it is
written between asterisks instead (`*sighs.*`), the usual roleplay way to write an action in `/say`, which Total RP 3
colours as an emote (its *emote detection*, on by default in Total RP 3). The game already shows who is speaking, so
the name is not repeated. This is **off by default**: turn it on in **Settings > Chat** or with `/au trp3 markup on`. Lines sent with
`/emote` never change.

## Out of character (Total RP 3)

If Total RP 3 is installed and your status there is **out of character**, nothing is proposed for chat and nothing is
sent by itself: the narrator stays private, whatever the mode. A proposal already waiting is dropped, not sent.
`/au debug` shows *effective PRIVATE* and *held by Total RP 3 OOC true*. This is on by default; **Silent out of character**
in **Settings > Chat**, or `/au trp3 ooc off`, turns it off. See [[Character Soul and Total RP 3|Character-Soul-and-Total-RP-3#out-of-character-the-narrator-stays-private]].

## In combat

A chat proposal never comes up during a fight: the bar and its keys would ask for your attention when you need it most. A proposal made by a spontaneous event in combat waits for the end of the fight, and one that was already waiting when the fight began leaves the screen and comes back after it, with its time counting from then and any text you had typed in the editor. If it cannot come back (another proposal is waiting by then, the mode went private, you are out of character, or it was held too long), **the text you wrote is said in your chat frame**, never dropped in silence. The editor itself never opens in combat: in preview mode the speak key shows the line in your chat window instead, and a second press sends it as it is. With nothing waiting, the speak key makes no new line in combat; `/au battlecry` asks for one. A line you ask for with a command is never held.

With the **In combat** setting on **Show**, a line that automatic mode sends by itself (an emote, `/say` in an instance) still goes out in combat; any other proposal waits. See [[The Narrator and the Four Voices|The-Narrator#in-combat]].

## When the client blocks an automatic send

The game client decides what an addon may send without a key press. If it blocks one of the addon's automatic sends, nothing went out, the line becomes a proposal, and the addon says so once: **for the rest of the session nothing is sent automatically**; every line waits for you to confirm it, as in confirm mode. This keeps the client's "blocked" message from coming back. Your choice is kept: `/reload`, or choosing automatic sending again, turns it back on. The settings row says *on, held: confirm to send until /reload* meanwhile, and `/au debug` shows it.

## Flood protection

To keep chat pleasant for everyone, these limits always apply. The first three can be changed in **[[Settings|Settings#limits]] > Chat**, card *Limits*:

| Limit | Default | Range |
|---|---|---|
| **Between two messages**: the least time between two sends | 4 seconds | 1–60 |
| **Messages a minute**, any channel | 6 | 1–30 |
| **Automatic messages a minute** | 2 | 1–10 |
| Longest message | 255 bytes (longer lines are cut with "..."); with **To chat** the channel's prefix (`/s `) counts too, so the line in the chat box is also 255 bytes at most | fixed |

The game silences anyone who writes too fast. With the default values the addon never gets near that.

If you try to send too fast, you see *"too fast: wait a few seconds before sending again."* Nothing is sent while the game's chat lockdown is active, and empty messages are never sent.

## Examples

**Confirm mode with a key.** Bind *Confirm and speak the proposed line (or improvise)* to a key (Options → Keybindings → AddOns → Azeroth Unspoken), then `/au mode confirm`. When a line you like appears as a proposal, press the key: your character says it.

**Preview mode for careful roleplayers.** `/au mode preview`. Press the key to open the editor, adjust the words to your character's voice, press Enter.

**A greeting in party chat.** `/au channel party`, then `/au greet`, then the speak key.

## Settings

| Setting | Default | Where |
|---|---|---|
| Mode | Private narrator only | wizard, **[[Settings|Settings#chat]] > Chat**, `/au mode` |
| Automatic sending | off | **[[Settings|Settings#privacy]] > Privacy**, `/au mode auto` twice |
| Default channel | automatic | Settings > Chat, `/au channel` |
| Proposal waits | 25 s | Settings > Chat |
| Chat proposals module | on | **[[Settings|Settings#modules]] > Modules**; off works like private mode |
| Show the button | on | Settings > Chat, `/au button on\|off` |
| A click opens the editor | off | Settings > Chat, `/au button editor on\|off` |
| Silent out of character (Total RP 3) | on | Settings > Chat, `/au trp3 ooc on\|off` |
| Emotes between asterisks, outside `/emote` (`*action*`) | off | Settings > Chat, `/au trp3 markup on\|off` |
| The limits | see [Flood protection](#flood-protection) | Settings > Chat |

## What you will see

- In private mode: nothing changes, lines stay in the box.
- In preview and confirm modes: proposals in the box with **Send**, **Edit**, **Another**, **Discard**, **To chat** and the channel; the speak button lights up.
- After a send: the line in the box is marked *"sent to /say"* (or the channel), and your character's message appears in chat like any other.
- In automatic mode: the occasional emote sent by itself, also marked *"sent to"* in the box.

![Illustrative mockup: a line proposed for chat](../specs/mockups/au-proposal-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: a line proposed for /say: the channel, then Discard, Another, Edit, To chat and Send.*

![Illustrative mockup: the proposal in the editor](../specs/mockups/au-proposal-editor-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: Edit opens the line in an editor before it is sent.*

![Illustrative mockup: a proposal after it was sent](../specs/mockups/au-proposal-sent-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: after Send the label says where the line went.*

![Illustrative mockup: the speak button and its tooltips](../specs/mockups/au-speak-button-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: the speak button and its tooltip, in private mode and with a proposal waiting.*

![Illustrative mockup: the confirmation for automatic sending](../specs/mockups/au-consent-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: automatic sending is turned on only through this dialog; its button waits two seconds.*

## Tips

- If you are unsure, stay in **private** mode for a few sessions to get to know the lines, then try **confirm**.
- **To chat** is perfect if you like to add a word or two before sending.
- Your own chat etiquette still applies: the addon limits speed, but you decide what is appropriate where you are.
