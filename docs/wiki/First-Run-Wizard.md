# First-Run Wizard

The first time you enter the world with Azeroth Unspoken installed, a short guide opens a few seconds after the game has finished loading (and never while you are in combat: it waits until you are free). It helps you choose the most important settings in a minute, and it tells you where everything else is. Everything it sets can be changed later.

## How to use it

- **Next** goes to the next step, **Back** to the previous one, and **Finish** (on the last step) closes the guide. **Enter** does nothing in the guide: it opens the chat, as usual.
- **A fight does not close the guide**: it stays on its step, and every key goes to the game. During a fight **Esc** closes it through the game's own Esc, as *Skip* does.
- **Every step can be skipped.** **Skip - keep the defaults** (and the **X** at the top right of the title band, and **Esc**) closes the guide at once and keeps what you have chosen so far; everything else stays at its default. With a question open, **Esc** cancels the question and the guide stays. The defaults are the safe ones: the narrator stays private and nothing goes to chat.
- A row of numbers under the title shows where you are: the step you are on is the coloured one with a line under it, and the title bar says it in words too (*step 3 of 7*). A click on a number jumps to that step; the answers are independent, so you can go in any order. You can drag the window to move it. It has the same frame as every other window of the addon, and its size follows the **Window scale** setting.
- The texts you read before giving a consent (what may reach chat, reading others' Total RP 3, the social note) are in the normal text size, not the small one.
- It never covers the narrator box: when the narrator needs room (for the test line, for a proposal) the box steps aside for as long as the guide is open.
- Reopen it at any time with `/au wizard`, or with the **Reopen the setup guide** button in **[[Settings]] > General**.

The guide opens only once per account. After you finish or skip it, it does not come back by itself.

## The steps

The guide has **7 steps**, or **8 if Total RP 3 is installed**. Every step lays its blocks out from the top, each under the one above, and the window grows by itself when a step needs more room (a long text in your language, for example); its buttons are as wide as their labels. A chosen card has an accent border, a lighter background and a filled circle (never colour alone); the card of the default choice says "default". The texts follow the look you chose in [[Settings]] (Nebula, dark, or Aurora, light) without a reload.

### 1. Welcome and language

A promise in one sentence: *a private narrator for your character; lines appear only on your screen and nothing reaches chat unless you choose it.* Under it, a **live sample of the narrator**, so you see the box before you change any setting.

Then choose the language of the narrator's lines and of the addon's interface from the short list: **English** or **Italiano**. The list shows the language folders installed and ticked in the game's AddOns list, so an unticked language is not offered. The chosen row has a dot and a lighter background. This does not depend on the language of your game client.

The change takes effect at once: the next step is already in the language you chose. When you finish the guide after changing language, a box offers **Reload now** to free the memory of the previous one (or **Later**: nothing else changes). See [[Languages]].

> **Note.** The addon starts in **English**. If you prefer Italian for the interface and the lines, choose **Italiano** on this first page. If you skipped the guide, type `/au language it`. Command names stay English in both languages. See [[Languages]].

### 2. What experience do you want?

Choose a preset, a ready-made combination of modules:

| Preset | What it turns on |
|---|---|
| **Complete** (default) | everything: your character, the world, NPCs, memory, stories, relationships |
| **Personal RPG** | your character: thoughts, memories, personal stories (less world and no NPC dialogues) |
| **Narrative world** | places, atmosphere and NPCs, less introspection (no stories) |

### 3. Intensity

How often the narrator speaks up, from 0 to 100, in steps of 10 with the **-** and **+** buttons. The default, **50**, is the suggested value. A short description tells you what each range feels like. See [[Intensity and Prose Depth|Intensity-and-Depth]].

### 4. Style

How elevated the language is: **Natural**, **Literary** (default) or **Elevated**. Each choice shows an example line. The other styles stay possible, just less likely.

The guide does not ask about **literary forms** (verses, songs, inscriptions, tales in the private narrator): they are on and **rare** by default, about one every 20-30 minutes at intensity 50, never in combat. Change it any time in **Settings > Narrator** (**Literary forms**: never, rare, normal) or with `/au literary`. See [[Literary Forms|Literary-Forms]].

### 5. Modules

Turn single modules on or off: Personal, World, NPC dialogues, Memory, Relationships, Stories. Each card says **On** or **Off** in words. Changing a module here makes your preset "Custom".

Earlier versions also offered a *Social RP* preset and the modules *Social* and *Audio*, which did nothing yet: they are gone until they do something. If you had picked *Social RP*, your preset is now "Custom" with the modules it had set: the world, NPC dialogues and stories are off. To turn them on again, run `/au wizard` and choose **Complete**, or switch them on one by one in **Settings > Modules**.

### 6. Total RP 3 (only if installed)

Two separate choices:

- **Name from Total RP 3** (on by default): the narrator may use your RP profile's name in lines, first name and last name (`/au name` chooses first, last or both). It reads your own profile only, and only the name.
- **Read others' Total RP 3** (off by default): with your consent, the addon reads only race, class and personality traits from **other players'** public profiles, so the narrator can react to who is in front of you. Never notes or history. **Turning it on asks for a confirmation in a dialog** (see below), and it does nothing unless *Name from Total RP 3* is on too: the card says "on, needs Name from Total RP 3" in that case.

See [[Character Soul and Total RP 3|Character-Soul-and-Total-RP-3]].

### 7. What may reach chat?

One card per mode, with its description inside it:

| Choice | Meaning |
|---|---|
| **Private narrator only** (default) | lines stay on your screen; nothing ever goes to chat |
| **Preview** | the speak key opens the line in an editor and you send it with Enter |
| **Confirm to send** | the speak key or button sends the proposed line in one gesture |
| **Automatic (where allowed)** | emotes, and `/say` in instances, are posted by themselves **in your character's name, visible to everyone nearby**. It needs a separate confirmation |

Choosing **Automatic** does not turn it on: a **question** opens over the guide with the whole warning. **Turn on** cannot be pressed for the first two seconds, and the question says so, so a double-click cannot get through; **Cancel**, **Esc**, thirty seconds or a fight leave it off. See [[Chat Gateway]].

The **Try the narrator** button shows a sample line in the narrator box. The box steps out from under the guide, so the line is always visible.

### 8. Keys, button and settings

The last page presents every part of the addon with its icon and, when you have bound one, its **key**: speak, the proposed line (another, edit, discard, next channel), pause, the narrator's history, the NPC dialogue and its answers, the emote wheel, the journal, Relationships, the soul, the settings, and the Bard, who speaks by himself. Then:

- **The keys:** none is bound until you choose. Bind them under *Options > Keybindings > AddOns*; the **Open key bindings** button takes you there when the client allows it.
- **The speak button** sits beside the narrator box (shown by default). Drag it with the right mouse button; a right click without moving opens its menu (Journal, Relationships, Soul, Settings, Pause), Shift and a left click pause the narrator at once; `/au button` shows or hides it.
- **The settings:** `/au options` (the **Open settings** button does the same). All commands: `/au help`. This guide again: `/au wizard`.
- A line with **the defaults**, read from the addon's own configuration: intensity, the time between lines, how long a proposal waits, the chat mode, the speak button, reading others' Total RP 3, proximity and the shared list.

## What you will see

When you click **Finish** or **Skip**, the chat box shows:

> ready. The narrator is private: nothing goes to chat without a gesture from you. /au help for commands, /au wizard to redo the guide.

From now on lines appear in the narrator box while you play.

![Illustrative mockup: the first-run guide, step 1](../specs/mockups/au-wizard-language-aurora-en.webp)

*Illustrative mockup, not an in-game screenshot: the guide opens on the language and a sample of the narrator.*

![Illustrative mockup: the first-run guide, intensity](../specs/mockups/au-wizard-intensity-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: the intensity step: how often the narrator speaks.*

![Illustrative mockup: the first-run guide, the chat step](../specs/mockups/au-wizard-chat-accord-en.webp)

*Illustrative mockup, not an in-game screenshot: what may reach chat; private is the default.*

![Illustrative mockup: the first-run guide, last step](../specs/mockups/au-wizard-keys-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: the keys, the speak button and the settings.*

![Illustrative mockup: the guide trying the narrator](../specs/mockups/au-wizard-test-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: Try the narrator: the box steps aside below the guide.*

## Tips

- Not sure? Click **Skip**, then come back later with `/au wizard`. Just remember that the language can be changed at any time with `/au language it` or `/au language en`.
- Start with the default intensity of 50 for an evening, then adjust: lower if the narrator talks too much, higher if you miss it.
