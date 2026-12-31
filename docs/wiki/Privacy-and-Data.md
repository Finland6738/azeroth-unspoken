# Privacy and Data

Azeroth Unspoken is built to respect your privacy and that of the people you play with. This page explains what it stores, what it never stores, and how to erase everything.

## The short version

- **Everything stays on your computer.** The addon opens no connections, downloads nothing and sends no data anywhere. There is no AI and no tracking.
- **Nothing reaches public chat without your action**, except in the *automatic* mode you choose and confirm yourself. See [[Chat Gateway]].
- **No chat text is saved**, and no whisper text.
- **No player is recorded unless you choose them.** Nameplates and mouseover can never add one, and are off by default.
- **Other players' Total RP 3 profiles are read only with your consent**, never saved, and only through Total RP 3's public functions.
- **You can erase everything**, at any time.

## What is stored

The game saves addon data in its own saved-data folder (see [below](#where-the-files-are)). Azeroth Unspoken uses two files with the same name, `AzerothUnspoken.lua`, in two folders.

**For your whole account** (the file in the account's folder):

- your [[settings|Settings]]: language, intensity, style, chat mode, modules, narrator box, and so on;
- which phrase packs you turned off, your event probabilities and ignored spells;
- **only if you turn on [[Share with the account|Relationships]]** (off by default): the **choices** you made about players (name, axes, label, feelings, note, tags, how you see them), shared by all your characters. Never what a character observed, never any text.

**For each character** (the file in the character's folder):

- the list of lines recently used, so the narrator does not repeat itself;
- where you put the windows and the narrator box and the size of the main window (as numbers), and which of its pages you saw last;
- your character's [[personality|Character-Soul-and-Total-RP-3]]: the intensity of each trait you set (a number from 0 to 100), the culture of origin you chose (a word such as `dwarf`), the archetype it started from and, if you had chosen a personality in an earlier version, those old choices as plain words ("stoic", "devout");
- **only if emotions are on**: the slow, strong part of your character's [[mood|Character-Soul-and-Total-RP-3#emotions]] (resolve, serenity, nostalgia, melancholy), each as **a number and the time** it was recorded. Never what caused it, never any text. Fast emotions (tension, anger, worry...) are never saved. Turning emotions off clears it;
- the [[journal|Memory-and-Journal]]: significant moments, places visited, facts (small named markers);
- the **songbook** of the [[literary forms|Literary-Forms]]: which verses and songs your character heard and when, and which ones you marked (learned, favourite, muted), as **names of pieces and times only**, never their words; at most about 300, under 10 KB;
- the [[relationships|Relationships]]: the NPCs you dealt with (and the circumstances of the first meeting with each: the time of day, the weather, the zone and your level then; and the quests you promised them, by number only; the favor one of them asked and the nickname one gave, by their number in the list; the towns where you met them, with what the word of you there adds up to and any honorary title, as numbers and place names; the grudge of an NPC you attacked, as times and counts; the innkeeper of your hearth, by number, with their town and inn; what a town remembers of a betrayal or a foe, as times; your hunter's or warlock's pets, by their name and family, with the hours together and their bond; when you last mourned an NPC and when one last wrote you a letter, as times; the stage of a romance with an NPC and which one is your beloved, as a word, times and small counters; never anything of a group member) and, **only for players you chose**, their name (with, if the game gave it, the code the game gives that character, never shown, never sent and never in the account file) with the notes, tags, labels and feelings you wrote, kept apart from what the addon observed about them (how many times you met, of which kind, where and when: never what was said);
- the state of your [[personal stories|Story-Arcs]] (a nemesis keeps only its NPC number and name, the state of its story and the times).

When the game loads these files the addon checks them. Numbers out of range, times in the future and lists longer than their limit (300 players, 1,000 NPCs, and so on) are brought back to what is allowed, and `/au debug` lists what was cleaned (never a name). A value of the wrong kind is replaced by the default, and what was there is kept in the same file, under `setAside` (at most ten in each file). Data written by a newer version of the addon is read but never changed, and so is data that could not be updated.

## What is never stored

- The text of chat messages, whispers or emotes.
- The lines of the NPC dialogues.
- Anything about a player you did not add yourself.
- Anything read from other players' Total RP 3 profiles.
- The narrator history: it lives in memory and is gone when you log out.

## What is used only during your session

Some information helps the narrator in the moment and is forgotten when you log out:

- that someone made an emote at you (not its text);
- people whose nameplate appeared or whom you pointed at, **only if** you turned on *Recognise nearby* (off by default): the addon notes in memory that it already recognised a person from your list, and it keeps nothing about strangers;
- the name of someone you whispered to, so the addon can **suggest** them as a person to add. It does not add them;
- suggested people, recent actions of the person in front of you, the current encounter;
- your character's mood (all emotions) and what last changed it: only the slow, strong emotions are saved (see above).
- what the game said about the world: the weather, whether it is day, your quests (their numbers and whether a step or the whole quest is done, **never their text**), your reputation standings, whether you are resting or on a flight. None of it is saved.

## Consent switches

Five of them are **consents that cannot be given by mistake**: automatic sending, reading others' Total RP 3 profiles, recognising people who are nearby, the shared list, and the 18+ tier of the romance. The first two are in **Settings > Privacy**, the next two in **Relationships > Options** (the card *Asked first*), the last in **Settings > NPCs**. Turning one on takes two steps: a confirmation dialog shows the whole warning, and its **Turn on** button (or a second click, or the same command again) counts only after a couple of seconds, so a double-click never passes. Turning one off is always one step.

| What | Default | Where |
|---|---|---|
| Sending lines to chat | off (private) | [[Chat Gateway]] |
| Automatic sending | off; a warning dialog and a confirmation | [[Chat Gateway]] |
| Registering players by themselves | off | [[Relationships]] |
| Recognising a known player when you target them | off | [[Relationships]] |
| Recognising a known player who is nearby (by nameplate or mouseover) | off; a warning dialog and a confirmation | [[Relationships]] |
| Sharing your choices about players between your characters (in the account file) | off; a warning dialog and a confirmation | [[Relationships]] |
| **Tell namesakes apart**: keeping the code the game gives each character, for players in your list, to ask you about a new character with a known name or a known person with a new name | on; turn it off in **Relationships > Options** or with `/au relationships guid off` | [[Relationships]] |
| Your own Total RP 3 name | on | [[Settings]] |
| Your own Total RP 3 traits | off | [[Character Soul and Total RP 3|Character-Soul-and-Total-RP-3]] |
| Reading other players' Total RP 3 | off; a warning dialog and a confirmation | [[Character Soul and Total RP 3|Character-Soul-and-Total-RP-3]] |
| Explicit romance texts (18+), in the account file | off; a warning dialog and a confirmation | [[Settings|Settings#romance]] |
| **Silent out of character**: staying private while your Total RP 3 status is out of character | on | [[Chat Gateway]] |

The addon never writes anything to Total RP 3.

With *Silent out of character* on, the addon asks Total RP 3 only whether **your own** status is in or out
of character, when a line is about to be proposed or sent. The answer is never saved and never shown to anyone: it can
only keep a line private. Other players' profiles are read through Total RP 3's public player functions, never its
internal ones, with the same consent and the same limits as before: race, class and personality traits only.

Your private notes, tags and own labels on relationships are **never** used in a line that could go to chat.

## Where the files are

On Windows, the game keeps saved data in:

```
<WoW>\_forever_\WTF\Account\<account>\SavedVariables\AzerothUnspoken.lua
<WoW>\_forever_\WTF\Account\<account>\<realm>\<character>\SavedVariables\AzerothUnspoken.lua
```

`<WoW>` is your game folder, `<account>` your account folder, `<realm>` and `<character>` the realm and character names. The game writes these files when you log out or reload the interface.

> **Do not share these files publicly.** They contain your character names, the names of players you added and your private notes. If you turned on the shared list, the account file contains them too.

### The copy of the old names

Up to 0.3.9 a player was saved in more than one form (`Anna-Bell`, `Anna Bell`). A newer version saves everybody as `Anna-Bell-Forever` and joins the records of one person. Before it changes a person, it keeps **each record as it was**, under the key `oldNames` of the same file: your notes, tags and choices, and what the addon had observed. Nothing shows it, reads it aloud or sends it: it is there in case something was joined by mistake.

- It stays **as long as that person is in your list**. There is no date on which it ends.
- **Remove person**, **Forget everything**, `/au relationships reset` (`players` or `shared`), **Forget observations** and `/au relationships guid clear` do the same in the copy.
- **Changing or emptying a note does not change its copy.** To erase an old note for good, remove the person and add them again.

## How to reset

### Inside the game

The commands that delete [[ask first|Commands#commands-that-delete]]: type the same command again within 30 seconds.

| What to erase | How |
|---|---|
| Journal (memories, places, facts) | `/au journal reset` (or `memories`, `ordinary`, `places`, `flags`), then the same command again within 30 seconds; or **Forget everything** in the journal |
| Relationships | `/au relationships reset` (or `npcs`, `players`), then again within 30 seconds; or **Forget everything** in **Relationships > List** |
| The shared list of the account | `/au relationships reset shared`, then again within 30 seconds (turning the option off keeps it, unused; your other characters drop the records they made only because someone was on it) |
| The character codes of players | `/au relationships guid clear` (names and choices stay); removing a person, **Forget observations** and `/au relationships reset players` drop them too |
| One memory, place or relationship | the buttons **Delete** and **Forget** in the journal, **Remove person** in Relationships, or `/au journal delete <n>`, `/au relationships remove <name>` |
| What the addon observed about one player | **Forget observations** in the panel of that person, in Relationships, or `/au relationships forget <name>` (the person and your choices stay) |
| Personality | `/au soul neutral`, then again within 30 seconds; or **Neutral profile** in Soul |
| Mood (emotions) | `/au emotion reset`, or `/au emotion off` to stop it altogether |
| Stories | `/au stories skip all`, or turn them off with `/au stories off` |
| Lines recently used | `/au memory` |
| Narrator history | `/au narrator clear` |

### Everything

1. Log out of the game completely.
2. Delete `AzerothUnspoken.lua` from the account's folder (all settings) and, for each character you want to reset, `AzerothUnspoken.lua` from the character's folder. Both folders are shown above.
3. Log in again. The addon starts fresh and the wizard opens.

Uninstalling the addon does not delete these files by itself: delete them as above if you want them gone.

## Sharing diagnostics safely

`/au prof` and `/au probe` print reports meant to be pasted into an issue: they show numbers and states only, and keep nothing after you log out. `/au debug` prints a report you can paste into a bug report. It does not print other players' names. Still, read it before sharing, and replace any name, account or folder path with a placeholder such as `<player>`. See [[Troubleshooting]] and [[Reporting Bugs and Feedback|Reporting-Bugs-and-Feedback]].
