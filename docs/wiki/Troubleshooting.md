# Troubleshooting

Something does not work as expected? Start here. Most problems have a quick fix.

## First steps

1. Type `/au debug`. If it answers, the addon is loaded. Read the report (see [below](#reading-au-debug)).
2. Make sure the addon is on: `/au on`.
3. Make sure the narrator is not paused: `/au pause` toggles it, and the report says `paused false` when it is running.
4. Reload the interface with `/reload` and try again.

## The addon does not load

**`/au` does nothing, there is no speak button, no wizard.**

- On the character selection screen, click **AddOns** and make sure **Azeroth Unspoken** is ticked.
- If the list says *Out of date* or *Incompatible*, tick **Load out of date AddOns** at the top of the list.
- Check the folder: it must be `<WoW>\_forever_\Interface\AddOns\AzerothUnspoken\`, with the file `AzerothUnspoken.toc` directly inside. A folder nested one level too deep (for example `AddOns\azeroth-unspoken-main\AzerothUnspoken`) is invisible to the game. See [[Installation and Updating|Installation-and-Updating]].
- Make sure you play **WoW Forever**. Other clients are not supported.

## Lua errors

A **Lua error** is the game's message when an addon's code fails. It may appear as a pop-up window, or not at all if error display is off.

- To see errors, type `/console scriptErrors 1` and `/reload`. To hide them again, `/console scriptErrors 0`.
- Azeroth Unspoken catches most of its own errors and keeps working: `/au debug` lists them under **Caught errors**.
- If an error mentions `AzerothUnspoken`, please [[report it|Reporting-Bugs-and-Feedback]] with the full text of the error and the output of `/au debug`.
- If you use an error-catching addon, copy the error from there.

If the addon failed to start completely, most commands answer *"configuration not loaded: start-up failed, see the errors with /au debug"*. `/au debug` still works in that case.

## Nothing happens: no lines appear

The narrator is quiet by design, so first check that it is really silent, not just discreet.

- **Try it:** `/au narrator` shows a sample line. If you see it, the box works.
- **Intensity:** at 0 there are no spontaneous lines. `/au intensity` shows the value; try `/au intensity 50`.
- **Paused:** `/au pause` resumes it.
- **Addon off:** `/au on`.
- **Modules:** in **[[Settings|Settings#modules]] > Modules**, check that **Personal** and **World** are on.
- **Narrator box off:** if **Show the box** is off in **Settings > Narrator**, lines go to your chat window instead. Look there, or turn the box back on.
- **Box off screen:** `/au narrator reset` brings it back to the bottom centre.
- **Wrong moment:** during boss fights, raids and cinematics the narrator holds back on purpose. Try entering a new zone in the open world.
- **Just unlucky:** lines are chances, not certainties, and there is some time between them (45 seconds by default). Give it a few minutes, or ask for one: `/au muse`.
- **Packs off:** `/au packs` shows whether built-in packs are on. `/au stats` shows how many lines you have.

## The lines are in the wrong language

The addon starts in English. Type `/au language it` for Italian, or `/au language en` for English. Command names are always English, in both languages. See [[Languages]].

- **Just changed language?** Windows and lines switch at once, without a reload. In combat the change waits for the end of the fight (*the addon switches to ... after the fight*). The lines of the place you are in take a moment to be prepared again.
- **Switched back to a language you used earlier today?** The lines of the places come back only after `/reload`.
- **Your language is not in the list?** Its folder is missing or unticked in the AddOns list. Tick it on the character selection screen.
- ***The folder of ... is off in the AddOns list***: the folder of your saved language is unticked, so the addon uses another one. Your choice is kept: tick the folder again and it comes back.
- **The chat says a folder "could not be loaded"?** See the next section.

## A folder is missing or could not be loaded

The addon is one download with several folders (see [[Installation and Updating|Installation-and-Updating]]). If one of them is missing, unticked in the AddOns list or damaged, the addon tells you once in the chat, with the folder's name and the game's reason, and carries on:

| Message | What happens | What to do |
|---|---|---|
| *(a language folder is not installed)* | The addon is in English and that language is not in the list; it may not say anything. | Copy every `AzerothUnspoken` folder of the download into `AddOns`, restart the game and choose your language again. |
| *... (DISABLED)* | The folder is unticked in the AddOns list. | Tick the **Azeroth Unspoken** entry on the character selection screen. |
| *the folder of ... is off in the AddOns list: the addon uses ...* | The folder of your language is unticked. The addon uses the first ticked language (English first) and keeps your choice. | Tick the folder again. To change language for good, use `/au language`. |
| *the addon switches to ... after the fight* | You changed language in combat. | Nothing: it switches when the fight ends. |
| *... (CORRUPT)*, *(INTERFACE_VERSION)* or another reason | The game refused the folder. | Delete all the `AzerothUnspoken` folders and copy them again from a fresh download. If it repeats, [[report it|Reporting-Bugs-and-Feedback]] with the message. |
| *the folder ... loaded but gave no content* | The folder is there but empty, damaged or from another version, so it adds no lines. `/au packs` shows it as *loaded, but gave no content*. | Delete all the `AzerothUnspoken` folders and copy them again from a fresh download, then `/reload`. |
| *these folders belong to an earlier version and are never loaded: ...* | Folders of a version before one folder per language are still in `AddOns`. They do no harm. | Delete the folders the message names. |
| *the folder ... is from an earlier version: update every folder together* | The language folder was not updated with the addon: its general lines still come, the lines of the regions are missing. | Delete all the `AzerothUnspoken` folders and copy them again from the new download. |
| *no line texts could be loaded: the narrator stays silent* | No language folder is installed and ticked. Windows and commands still work, in English. | Copy every folder, tick at least one language, then `/reload`. |
| *the regional folder AzerothUnspoken_Kalimdor could not be loaded* | The lines of that continent are missing; the lines that hold everywhere still come. | As above. |

`/au packs` lists every folder with its state: *loaded* (a language folder also says how long it took to load), *not loaded (not needed now)* (for example the other language, or the other continent), *off in the AddOns list*, *not installed*, *could not be loaded* or *loaded, but gave no content*. After a change of language it also says when the previous one is still in memory until `/reload`. A folder that cannot load because it is missing or disabled is tried once per session, not on every continent change; enabling or copying it needs a `/reload`. The first line also says the language of the lines and the continent the addon has loaded.

## Lines are not sent to chat

First: **this is the default.** In *private* mode nothing ever goes to chat. Check with `/au mode`.

| What you see | What to do |
|---|---|
| mode is *private narrator only* | choose `/au mode confirm` or `/au mode preview` |
| *nothing to send.* | there is no proposal waiting; press the speak key again to get one |
| *this channel needs an action from you* | `/say` and group channels need your key press or click; use the speak key or button |
| *channel not available right now* | you are not in a party, raid, guild or instance; change channel with `/au channel` |
| *the narrator is paused: nothing was sent* | you paused the narrator (`/au pause`): resume it first; the proposal was waiting, frozen, and has its time again |
| *too fast: wait a few seconds* | the flood protection: wait 4 seconds between sends, at most 6 per minute |
| *chat is locked by the client right now* | the game locks chat at times; try again in a moment |
| *the client blocked the send* | the game refused it. Nothing went out, the proposal is still there: press the key or button to try again |
| *the proposal is gone (expired, discarded or replaced)* | proposals wait 25 seconds; ask for a new one |
| only emotes go out in automatic mode | correct: `/say` goes out by itself only inside instances; everything else waits for you |

Also check:

- the **Chat proposals** module is on in **Settings > Modules**;
- your Total RP 3 status is not *out of character* (or turn off **Silent out of character** in **Settings > Chat**);
- the line is from the **character** or **narrator** voice: inner voice and NPC lines never go to chat.

See [[Chat Gateway]].

## The speak key does nothing

- Bind it first: Options → Keybindings → AddOns → Azeroth Unspoken. None of the actions has a default key.
- Check that another addon does not use the same key.
- Try `/au speak`: if that works, the problem is the key binding.

## "The addon could not finish starting"

A line in the chat names the step that failed (`config`, `compat` or `events`). Type `/au debug` and report what it says
([[Reporting Bugs and Feedback]]). After `config`, only the diagnostic commands answer until the problem is solved.

## No NPC dialogue

`/au talk` says why. The most common reasons: no NPC selected, a hostile or unknown NPC, combat, the narrator paused, intensity 0 (the button does not appear by itself), the **NPC dialogues** module off, or the automatic offer off (**Offer it by itself** in **Settings > NPCs**, or `/au talk offer on`). Try `/au talk test` to see the window without a real NPC. See [[NPC Dialogues|NPC-Dialogues]].

## The journal or relationships are empty or will not change

- *memory is off* or *relationships are off*: turn the **Memory** or **Relationships** module back on in **Settings > Modules**. The journal still opens with the memory off: a line at the bottom says *"Memory is off"*, and the buttons that change the memory are greyed out.
- *Read-only: saved by a newer version of the addon* at the bottom of the journal: see the next point.
- *the data comes from a newer version of the addon: it can be read, not changed*, or at login *your saved data comes from a newer version of Azeroth Unspoken*: you went back to an older version of the addon after using a newer one. The login line (once per session, also in **Settings > General**) names what is read only: what you change there is lost at logout or `/reload`. Install the newer version again. This also applies to your personality and mood: from a newer version they are read, never rewritten, and `/au soul` and `/au emotion` tell you they cannot change them. Nothing is lost.
- at login *your saved data could not be updated: an error stopped it*: the addon could not bring the data of an older version up to date. The saved data stays as it was, and the addon works on a copy: what you change in the part named is lost at logout or `/reload`, and the relationships are read only if it is this character's data. Installing a newer version helps only if it corrects the error: `/au debug` shows it, please [[report it|Reporting-Bugs-and-Feedback]]. The addon tries again at every login.
- The journal fills slowly by design: only significant moments are kept.
- **Delete** on a memory opens a small dialog that says it cannot be undone: click **Delete** there to delete it, or **Cancel** (or close the window) to keep it.

## A window or the box is in the wrong place

- Narrator box: `/au narrator reset`, or **Move the box back to the middle** in **Settings > Narrator**.
- The box will not move: **Position locked** is on in **Settings > Narrator**.
- The box moves while the addon's window is open: it steps out from under the window, or into a strip at the bottom of it, and goes back to its place afterwards.
- Speak button: drag it with the **right** mouse button (a right click without moving opens its menu). `/au button reset` puts it back.
- The addon's window (journal, Relationships, soul, settings): drag it by its title bar, resize it from its bottom right corner. The setup guide and the NPC dialogue: drag them by their title area.
- Every window at once: **Reset window positions** in **Settings > Appearance**.

## Reset settings

- **Back to safe chat:** `/au mode private`.
- **Redo the setup:** `/au wizard`.
- **One setting:** set it again; the defaults are in the [[Settings Reference|Settings]].
- **Everything:** log out, delete `AzerothUnspoken.lua` from the account's saved-data folder (and, if you want, the one with the same name from each character's), and log in. See [[Privacy and Data|Privacy-and-Data]].

## The addon feels slow, or uses a lot of memory

Type `/au prof`. It shows how long the addon takes to pick a line and to read the situation (a healthy value is a few milliseconds or less), and how much memory it uses. If the numbers look high, or the game stutters when a line appears, type `/au prof copy`, copy the text with **Ctrl+C** and [[report it|Reporting-Bugs-and-Feedback]] together with what you were doing. The report contains no names. See [[Helping with tests|Reporting-Bugs-and-Feedback#helping-with-tests]].

## Reading `/au debug`

`/au debug` prints a short report in your chat window. In order, it shows:

1. the addon version and your client (version, build, language);
2. your main settings: language, intensity, style, whether the narrator is paused;
3. the state of the Chat Gateway (mode, channel, sends, the last refusal), the narrator's rhythm, memory, relationships, NPC dialogues and stories;
4. **Capabilities**: what the client allows the addon to do, marked *AVAILABLE*, *RESTRICTED* or *MISSING*;
5. **Events**: the game events seen so far and the last few recognized;
6. **Caught errors**, if any. A phrase pack that registered a script, NPC, place or story another pack already holds shows up here too, as a refused entry or as a replacement the pack asked for (see [[Phrase Packs|Phrase-Packs]]);
7. how many lines are available.

Variants:

| Command | What it does |
|---|---|
| `/au debug` | the short report |
| `/au debug full` | one line per capability, with details |
| `/au debug trace` | prints every recognized event as it happens, until you type it again or log out. Useful to see if the addon notices something |

The report also has a **Profile** line with the latest timings (`/au prof` has the details).

### Sharing it without other players' names

The report does **not** print other players' names: where a name could appear, it shows `<hidden>` instead. Before you paste it anywhere:

1. Read it through once.
2. Replace anything personal that remains, such as your own character name, an account name or a folder path, with a placeholder like `<character>`, `<account>` or `<path>`.
3. Paste only the lines that matter, if the report is long.

To copy text from the chat window, you can use an addon that copies chat, or take a screenshot (check it for names too).

![Illustrative mockup: /au debug in the chat frame](../specs/mockups/au-chat-debug-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: the report of /au debug; the values shown are those of a test environment, not of a real client.*

## Still stuck?

Ask in the [Feedback discussions](https://github.com/Finland6738/azeroth-unspoken/discussions/categories/feedback) or open a bug report. See [[Reporting Bugs and Feedback|Reporting-Bugs-and-Feedback]].
