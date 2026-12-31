# Commands Reference

Every command of Azeroth Unspoken. Type them in the chat box, like any other slash command.

## How commands work

- The addon answers to **`/au`** and to **`/unspoken`**. They are the same: `/unspoken journal` equals `/au journal`.
- **Command names and their arguments are always in English, whatever language you chose.** The interface language (see [[Languages]]) changes the descriptions and messages, never the words you type. In Italian, for example, you still type `/au journal`; the addon answers in Italian.
- Commands are not case-sensitive.
- Each command has one name. The only extra spellings are a few short forms, listed in the tables (`/au lang` for `/au language`, `/au rel` and `/au relations` for `/au relationships`, `/au settings` for `/au options`, and `s`, `e`, `p`, `g`, `i` as channel names), and a few spare words for a value: `yes` and `1` for *on*, `no` and `0` for *off*, `off` for *never* in `/au literary`, `chat` for *chatframe* in `/au combat`, `full` for *both* in `/au name`.
- Typing `/au` alone or `/au help` prints the **groups of commands**: Start, Narrator, Chat, Character, Bard, Emotes and Diagnostics. `/au help <group>` prints one group (for example `/au help chat`), `/au help <command>` one command (`/au help journal`) and `/au help all` every command. Each fits in a default chat window, except `all`: scroll the chat up to read it. Group names are typed in English, like the commands.
- A word the addon does not know gets a short answer with the closest command, for example "Did you mean `/au journal`?" if you type `/au diario`.
- Commands do not send anything to chat by themselves. A command that produces a line shows it in the narrator box, or as a proposal if you turned chat proposals on (see [[Chat Gateway]]).
- In the tables, `<this>` is a value you fill in, `[this]` is optional, and `a\|b` means "a or b". In the game, `/au help` writes `a / b` (or `a/b` inside an option): a bare `|` is the client's escape character, so the addon never prints one.

![Illustrative mockup: /au help in a chat window](../specs/mockups/au-chat-help-accord-en.webp)

*Illustrative mockup, not an in-game screenshot: /au help lists the groups of commands.*

![Illustrative mockup: /au help all in the chat frame](../specs/mockups/au-chat-help-all-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: /au help all prints every command, group by group.*

## Quick list

| Command | Does |
|---|---|
| `/au help [group]` | shows the groups of commands (also `/au` alone), or one group |
| `/au on` · `/au off` | turns the addon on or off |
| `/au pause` | pauses the narrator at once |
| `/au options` | opens the settings (also `/au settings`) |
| `/au wizard` | reopens the setup wizard |
| `/au about` | opens Info (credits, licence, the Ko-fi link) |
| `/au language it` | switches to Italian |
| `/au intensity <0-100>` | how often the narrator speaks |
| `/au depth <style>` | how elevated the language is |
| `/au literary <value>` | how often verses and songs come: never, rare, normal |
| `/au name <value>` | how your character is named before an emote: first, last, both |
| `/au mode <mode>` | what may reach chat |
| `/au speak` | sends the waiting proposal, or makes a new one |
| `/au soul` | your character's soul: personality, inner voice, topics to avoid |
| `/au emotion` | your character's mood |
| `/au journal` | your character's journal |
| `/au songbook` | the verses and songs your character heard |
| `/au bard` | the Bard: its box, the Share button and its channel |
| `/au relationships` | your relationships |
| `/au romance` | active romance: the stage with your target, its moment, the tone, the end |
| `/au stories` | your personal stories |
| `/au talk` | the dialogue with an NPC |
| `/au wheel` | the emote wheel: its slices, its presets and its key |
| `/au emotes` | every emote the game lists, with its command |
| `/au debug` | the diagnostic report |
| `/au prof` | measures the addon: timings, memory, how often the narrator spoke |
| `/au probe` | tries the client functions the next features need |

## The main window

`/au journal`, `/au relationships`, `/au soul`, `/au options` and `/au about` all open **the same window**, on a different part of it. Typed again while their part is on screen, `/au journal`, `/au relationships` and `/au soul` close it; with another part on screen they go to theirs. See [[Settings Reference|Settings#the-main-window]].

## General

| Command | What it does |
|---|---|
| `/au help` | Prints the groups of commands, one line each, with a description in your interface language. `/au` with nothing after it does the same. |
| `/au help <group>` | Prints the commands of one group: `start`, `narrator`, `chat`, `character`, `bard`, `emotes` or `diagnostics`. |
| `/au help <command>` | Prints the help line of one command, for example `/au help stories`. |
| `/au help all` | Prints every command, group by group, with the diagnostics last (about 40 lines). |
| `/au on` | Turns the addon back on. |
| `/au off` | Turns the addon off: no spontaneous lines, no NPC dialogues, and stories stop moving. Lines you ask for with a command, and the windows, still work. |
| `/au pause` | Pauses the narrator immediately, for this session only: the line on screen, its time, a waiting proposal and a Bard share are frozen and nothing goes to chat. Type it again to resume the same line. Also available as a key binding. |
| `/au language [code]` (short form `/au lang`) | Sets the language of lines and interface: `en` (English, the default) or `it` (Italian). With no code, lists the available languages: those whose folder is installed and ticked in the AddOns list (a code outside the list is refused). The change takes effect at once (in combat, after the fight). See [[Languages]]. |
| `/au options` (short form `/au settings`) | Opens the window on the [[settings|Settings]], on the page you saw last. |
| `/au wizard` | Reopens the [[setup wizard|First-Run-Wizard]]. |
| `/au about` | Opens the window on **Info**: the credits, the licence, the fan-made notice and a read-only box with the Ko-fi link, the only link the addon carries. See [[About and Credits|About]]. |
| `/au about chat` | Prints the same credits and the links in the chat, where you can select and copy them. |

## Narrator style and rhythm

| Command | What it does |
|---|---|
| `/au intensity [0-100]` | Sets how often the narrator speaks. 0 = silent for spontaneous events, 50 = balanced (default), 100 = intense. With no number, shows the current value; a word that is not a number gets an error and changes nothing. |
| `/au depth [natural\|literary\|elevated]` | Sets the style of the lines, **Style** in the settings (default: literary). With no value, shows the current one. |
| `/au name [first\|last\|both]` | How the addon names your character before an emote (narrator box, emotes proposed outside `/emote`, the `/au test` preview): the first name, the last name, or both (the default). The name comes from Total RP 3 (first and last name) when *Name from Total RP 3* is on and your profile has a first name, else from your character's name and surname in the game. Without a surname every value gives the first name. With no value, shows the current choice and the name it gives. The game always writes your WoW name before an emote sent on `/emote`. See [[Settings|Settings#your-characters-name]]. |
| `/au literary [never\|rare\|normal]` | How often [[literary forms|Literary-Forms]] (verses, songs, inscriptions, tales) come in the private narrator: rare (the default, about one every 20-30 minutes at intensity 50), normal (about twice as often) or never (none, not even with `/au event lore_test`). Never in combat. With no value, shows the current one. |
| `/au cooldown <seconds>` | The least time between two spontaneous lines, 0 to 3600 seconds (default 45). A value that is not a number gets an error and changes nothing. |
| `/au chance [<event> <0-100>]` | The probability, in percent, that an event produces a line. With no values, lists every event and its probability. Example: `/au chance zone 60`. An event the addon does not know, or a value that is not a number, gets an error and saves nothing. |
| `/au ignore [<spell>]` | A spell no longer produces lines. Type it again to undo. With no spell name, lists the ignored spells. Example: `/au ignore Hearthstone`. |

All of these are also in **[[Settings|Settings#narrator]] > Narrator** (the name in General). See [[Intensity and Prose Depth|Intensity-and-Depth]] for what they mean in play.

## The narrator box

| Command | What it does |
|---|---|
| `/au narrator` | Shows a sample line, so you can see the box. |
| `/au narrator history` | Opens or closes the list of recent lines. |
| `/au narrator reset` | Moves the box back to its default place, near the bottom centre. |
| `/au narrator clear` | Empties the recent history. |

See [[The Narrator and the Four Voices|The-Narrator]].

## Chat and proposals

| Command | What it does |
|---|---|
| `/au mode [mode]` | Sets what may reach chat. Modes: `private` (default), `preview`, `confirm`, `auto` (see the note below). With no mode, shows the current one and explains it. |
| `/au channel [channel]` | The default channel for proposals: `auto` (default), `say` (short form `s`), `emote` (`e`), `party` (`p`), `raid`, `guild` (`g`), `instance` (`i`). |
| `/au channel next` | Moves the **waiting proposal** to the next channel you can use now (the same as the **Next channel** key). The default channel does not change. |
| `/au combat [show\|chat\|hold\|silent]` | What a spontaneous line does during a fight: shown as usual, written in your chat window only, held until the fight ends (the default) or not said. A chat proposal always waits for the end of the fight. With no value, shows the current setting. |
| `/au speak` | The same as the speak key: sends the waiting proposal (or opens the editor in preview mode; never in combat, where the line is shown in chat and a second press sends it as it is). With no proposal, makes a new one that fits the moment; in combat it makes none (it says how many lines wait for the end of the fight): ask with `/au battlecry` if you want one. |
| `/au another` | Swaps the waiting proposal for another line for the same moment. Sends nothing. |
| `/au copy` | Copies the proposal into the chat box, on the right channel. You send it with Enter. |
| `/au trp3` | Shows the Total RP 3 chat etiquette: whether the narrator stays private while you are out of character, what Total RP 3 says right now, and whether emotes outside `/emote` are written between asterisks. |
| `/au trp3 ooc on\|off` | With `on` (the default), nothing is proposed or sent to chat while your Total RP 3 status is out of character. With no value, switches it. |
| `/au trp3 markup on\|off` | With `on`, a narrator emote sent on `/say` or a group channel is written `*like this*` instead of starting with your name. Off by default. With no value, switches it. |
| `/au cancel` | Discards the waiting proposal. |
| `/au button` | Shows or hides the speak button. |
| `/au button on\|off` | Shows (`on`) or hides (`off`) the speak button. |
| `/au button reset` | Puts the speak button back in its default place, beside the narrator box, and shows it. |
| `/au button editor on\|off` | With `on`, a click on the speak button opens a waiting proposal in the editor instead of sending it. The speak key and `/au speak` still send. Off by default. With no value, switches it. |

> **About `auto`.** `/au mode auto` does not turn automatic sending on at once. It shows a warning, and you must type the same command again **after a couple of seconds and within 30** to confirm. A repeat that comes too soon is ignored.

See [[Chat Gateway]] for the full picture.

## Commands that delete

Every command that deletes something and cannot be undone follows **one rule**: the first time it changes nothing and
says what would be lost; **type the same command again within 30 seconds** and it does it. Another command of this kind,
or the same one for another memory or person, asks again. A word the command does not know deletes nothing.

This covers `/au journal delete`, `forget`, `reset` and a `pin` that releases a memory while the journal is full;
`/au songbook reset`; `/au soul neutral`; `/au relationships remove`, `forget`, `reset` and `guid clear`;
`/au wheel reset` and `delete`; `/au romance end`. The window asks the same question with a dialog or a second click.
What passes by itself is not asked about: the mood (`/au emotion reset`), the lines already used (`/au memory`), the
narrator's history, window positions, and a fact of the journal set with `/au journal flag`, which the same command sets again.

## Asking for a line

These commands ask the addon for a line for a moment you choose. Handy in macros.

| Command | Moment |
|---|---|
| `/au greet [name]` | a greeting |
| `/au farewell [name]` | a farewell |
| `/au toast [name]` | a toast |
| `/au muse` | a thought |
| `/au threat [name]` | a threat |
| `/au battlecry [name]` | a battle cry |
| `/au pray` | a prayer |
| `/au victory` | a victory |
| `/au thanks [name]` | thanks |
| `/au jest [name]` | a joke |

Anything you write after the command is used as the target, for example `/au greet Old Tom`.

| Command | What it does |
|---|---|
| `/au cast <spell>` | A line for a spell: a heal, a resurrection, a travel spell, a buff or an attack, depending on the spell. Example macro: `/cast Flash Heal` then `/au cast Flash Heal`. |
| `/au event <name>` | Asks for a line for any event by name, including events added by phrase packs. Example: `/au event zone`. With the verses pack, `/au event lore_test` shows one of its pieces (see [[Literary Forms|Literary-Forms]]). |
| `/au test [event]` | Prints a preview of a spoken line and an emote for the event, **in your own chat window only**. Sends nothing. With no event, uses `battle`. |

## Your character

| Command | What it does |
|---|---|
| `/au soul` | Opens the window on the **Soul**; again, closes it. |
| `/au soul list` | Prints the current personality. |
| `/au soul neutral` | Clears every choice: neutral profile (also `/au soul archetype neutral`). [Asks first](#commands-that-delete). |
| `/au soul archetype [id]` | Picks an archetype, a starting point for the sliders: `neutral`, `veteran`, `traveler`, `guardian`, `rogue`, `scholar`, `avenger`, `penitent`, `patriot`, `dreamer`. With no id, lists them. |
| `/au soul trp3 on\|off` | Uses the public traits of your own Total RP 3 profile where you made no choice. Off by default. |
| `/au soul <trait> <value>` | Sets a trait to a number from 0 to 100 (or `low`, `mid`, `high`). Traits: `idealism`, `concreteness`, `optimism`, `altruism`, `stoicism`, `ambition`, `spirituality`, `patriotism`, `curiosity`, `vengefulness`, `irony`; `voice` (inner voice: `off`, `quiet`, `present`, `vivid`). Use `-` (or `none`) as the value to remove a choice. With no value, shows the current one. The old words still work as shortcuts: `/au soul temperament stoic`, `/au soul faith devout` set the matching intensities. |
| `/au soul avoid <topic>` | Adds or removes a topic to avoid: `death`, `blood`, `betrayal`, `family`, `religion`, `undead`, `demons`, `romance`. `/au soul avoid -` clears them all. |
| `/au soul culture <culture>` | Chooses the culture of origin, by hand (never from race or class): `human`, `dwarf`, `gnome`, `kaldorei`, `queldorei`, `orc`, `troll`, `tauren`, `forsaken`, `skyborne`. `-` clears it; with no word, shows it. |
| `/au emotion` | Shows your character's mood: the emotions, the strongest one, what last changed it, what is saved. |
| `/au emotion off` · `/au emotion on` | Switches emotions off (the narrator as before, the saved mood cleared) or on. Same as the **Emotions** module. |
| `/au emotion reset` | Clears the current mood. |

See [[Character Soul and Total RP 3|Character-Soul-and-Total-RP-3]] for every value.

## The Bard

The songs, verses and tales your character remembers, in the Bard's box, and their share in chat (only on your click).
The group `/au help bard` also lists `/au literary` and `/au songbook`. See [[Literary Forms|Literary-Forms#the-bard]].

| Command | What it does |
|---|---|
| `/au bard` | Shows the three settings: the Bard's box, the Share button, the channel. |
| `/au bard on` · `/au bard off` | The Bard's box on (default) or off (songs and verses appear in the inner voice, as before). |
| `/au bard share on\|off` | Shows or hides the Share button (in the box and in the songbook). |
| `/au bard channel say\|emote` | The channel of a share: `/say` (default; in the open world each verse needs a click) or `/emote`. |
| `/au bard sing [say\|emote]` | Shares the last Bard piece shown: an emote on `/emote`, then one verse per message. A typed command counts as your click. |
| `/au bard next` | Sends the next verse of the share under way (on `/say` in the open world each one needs a click or this command). |
| `/au bard stop` | Ends the share: nothing more is sent. |

## Emotes

The emote wheel opens on its own key (see [Key bindings](#key-bindings)); these commands set it up from the chat. See
[[Emote Wheel|Emote-Wheel]].

| Command | What it does |
|---|---|
| `/au wheel` | Says which key opens the wheel and lists its slices. |
| `/au wheel set <slice> <emote>` | Puts an emote in a slice (1 to 12): its name or its command, for example `/au wheel set 3 dance` or `/au wheel set 5 /lol`. An emote the game does not list is refused. |
| `/au wheel reset` | Puts the default emote back in every slice of the preset shown. [Asks first](#commands-that-delete). |
| `/au wheel bind` | Gives the middle mouse button to the wheel. Never in combat. |
| `/au wheel unbind` | Takes the middle mouse button back from the wheel (it then does nothing until you bind it again). |
| `/au wheel presets` | Lists the presets; the one shown on the wheel is marked with `>`. |
| `/au wheel save <name>` | Saves the wheel shown as a new preset (a copy you can then change) and shows it. A name that exists just shows that preset. |
| `/au wheel use <name>` | Shows a preset on the wheel (`/au wheel use default` for the default one). |
| `/au wheel next` | Shows the next preset (also the key *Emote wheel: next preset*). |
| `/au wheel delete <name>` | Deletes a preset; the default one cannot be deleted. [Asks first](#commands-that-delete). |
| `/au emotes` | Prints every emote the game lists, with its command. |

## Journal and memory

| Command | What it does |
|---|---|
| `/au journal` | Opens the window on the **Journal**, on the page you saw last; again, closes it. It opens also when the Memory module is off. |
| `/au journal list` | Prints a summary and the latest 8 memories, with their numbers. |
| `/au journal places` | Prints the places you remember. |
| `/au journal flag [name]` | The **facts** of the journal. With a name, notes the fact, or clears it if already there. With no name, lists the facts. Names use letters, digits and `_`. |
| `/au journal export` | Shows the journal as text you can copy. |
| `/au journal pin <n>` | Keeps memory number `n` for good (also a permanent one the addon recorded); on a memory you keep already, releases it. A release that would make the full journal remove other memories [asks first](#commands-that-delete). |
| `/au journal delete <n>` | Deletes memory number `n`. [Asks first](#commands-that-delete). |
| `/au journal forget <place>` | Forgets a place: next time it is a first visit again. [Asks first](#commands-that-delete). |
| `/au journal reset [what]` | Erases memory. `what` is `all` (default), `memories`, `ordinary`, `places` or `flags` (the facts); any other word erases nothing. [Asks first](#commands-that-delete). |
| `/au songbook` | Opens the journal on its **Songbook** page: the verses, songs and inscriptions your character heard or read. |
| `/au songbook list` | Prints the songbook. |
| `/au songbook reset` | Empties the songbook. [Asks first](#commands-that-delete). |
| `/au memory` | Clears the list of **lines already used**, so they can come up again soon. It does **not** touch the journal. No confirmation. |

See [[Memory and Journal|Memory-and-Journal]].

## Relationships

| Command | What it does |
|---|---|
| `/au relationships` (short forms `/au rel`, `/au relations`) | Opens the window on **Relationships**; again, closes it. |
| `/au relationships list` | Prints a summary and the 10 most recent relationships. |
| `/au relationships people` | Lists the people the addon suggests this session. |
| `/au relationships add <name>` | Adds a player to your list. |
| `/au relationships dismiss <name>` | Dismisses a suggestion until your next login. |
| `/au relationships remove <name\|npc:ID>` | Deletes a relationship. [Asks first](#commands-that-delete). |
| `/au relationships detail <name>` | Prints one relationship: label, disposition and axes. |
| `/au relationships proximity on\|off` | Recognise known players by nameplate and mouseover (this session only; off by default). `on` shows a warning; repeat after a couple of seconds, within 30 s, to confirm. `off` is immediate. |
| `/au relationships identity [accept <name>\|keep <name>]` | Lists the questions about identity (a known name that looks like a new character, a known person who may have a new name) and answers one: `accept` remembers the new character or moves the record to the new name, `keep` leaves it. Nothing changes until you answer. |
| `/au relationships guid on\|off\|clear` | Turns **Tell namesakes apart** on or off (on by default); `clear` forgets every stored character code ([asks first](#commands-that-delete)). Names and choices stay. |
| `/au relationships share [on\|off\|all\|copy]` | The list of people shared by your characters (off by default). `on` shows the warning; repeat after a couple of seconds, within 30 s, to confirm. `all` moves this character's choices into it, `copy` copies the shared choices into this character. |
| `/au relationships scope <name> shared\|character` | Whose choices count for one player. |
| `/au relationships note <name> <text>` | Writes your private note. |
| `/au relationships tags <name> <tag,...>` | Sets your tags. |
| `/au relationships label <name> <text>` | Sets your own label. |
| `/au relationships set <name> <axis> <value>` | Sets an axis by hand. Axes: `familiarity`, `trust`, `respect`, `affection`, `fear`, `loyalty`, `attraction`. |
| `/au relationships feeling <name> <feeling> [<feeling>] [preset]` | Sets up to two feelings: `trust`, `liking`, `wariness`, `fear`, `resentment`, `gratitude` (`none` clears them). `preset` also sets the typical axes of the first one. |
| `/au relationships forget <name>` | Forgets what the addon observed about a player (counts, encounters, facts). The person and your choices stay. [Asks first](#commands-that-delete). |
| `/au relationships export` | Shows your relationships as text you can copy. |
| `/au relationships auto on\|off` | Registers the players you meet by themselves. Off by default. |
| `/au relationships attraction on\|off` | Turns the optional attraction axis on or off. Off by default. |
| `/au relationships reset [all\|npcs\|players\|shared]` | Erases relationships; any other word erases nothing. [Asks first](#commands-that-delete). |

## Romance

Active romance needs the attraction axis (`/au relationships attraction on`). See [[Relationships|Relationships#romance]].

| Command | What it does |
|---|---|
| `/au romance` | Says who your beloved is and the stage with the NPC you target; if a moment is due with them (a declaration, a date, the vow), it opens the romance window. |
| `/au romance on\|off` | Active romance (on by default). |
| `/au romance tone courteous\|intimate\|explicit` | The tone you allow. *Explicit* needs the 18+ consent and the separate 18+ pack. |
| `/au romance adult on\|off` | The 18+ consent: `on` shows a warning; repeat after a couple of seconds, within 30 s, to confirm. `off` is immediate and brings the tone back to Intimate at most. |
| `/au romance end` | Ends the romance with your beloved. [Asks first](#commands-that-delete). |
| `/au romance why` | The parts of the last answer's score, to see why an NPC welcomed or refused. |

A player's name can be `Anna Bell`, `Anna-Bell` or, when only one person fits, `Anna`; capital letters do not matter for someone already in the list. With `Anna` alone, a note, tags or a label that would replace what is there ask you to repeat the command, and say whose they are: so a text for an Anna who is not in your list does not take the place of another's. When a short name fits several people (two players called Anna, or two NPCs with one name) the command lists them and asks for `Name Surname` (for an NPC, `npc:` and its number) instead of choosing one. When you **add** someone, write the name as the game does: `/au relationships add Anna Bell`. An NPC is written `npc:` followed by its number, as shown by `/au relationships list`. See [[Relationships]].

## Who and where

| Command | What it does |
|---|---|
| `/au place` | Prints where you are according to the addon (zone, map number, territory, mood, instance, encounter, group role), then who is in front of you. |
| `/au who` | Prints who is in front of you according to the addon: role, character, race, recent actions, relationship, and where each piece of information comes from. |
| `/au who trp3 [on\|off]` | Consent to read other players' public Total RP 3 profiles. With no value, switches it. Off by default. |
| `/au who trait <trait> <value>` | Corrects a trait of the person in front of you (they must be in your relationships list): `temperament`, `morality`, `goals`, `speech`, `role`. `-` clears it. |

See [[Interlocutor and Place|Interlocutor-and-Place]].

## NPC dialogues

| Command | What it does |
|---|---|
| `/au talk` | Opens the dialogue with the NPC in front of you. |
| `/au talk test [style]` | Opens a dialogue with a test innkeeper, with no real NPC. It leaves no trace. Optional style: `gruff`, `jovial`, `warm`, `formal`, `terse`, `neutral`. |
| `/au talk close` | Closes the open dialogue. |
| `/au talk role <role>` | Tells the addon what role the NPC in front of you has: `innkeeper`, `merchant`, `guard`, `flightmaster`, `trainer`, `banker`. |
| `/au talk offer [on\|off]` | Whether the dialogue button appears by itself. On by default. With no value, switches it. |
| `/au talk status` | Prints the dialogue state, for troubleshooting. |

See [[NPC Dialogues|NPC-Dialogues]].

## Personal stories

| Command | What it does |
|---|---|
| `/au stories` | Lists your stories. Same as `/au stories list`. |
| `/au stories journal` | Opens the Stories page of the journal. |
| `/au stories choose <story> [option]` | Makes a choice in a story waiting for you, or moves it on. |
| `/au stories start <story>` | Begins a story that is available. |
| `/au stories suspend <story\|all>` | Suspends a story: it stays as it is and frees a slot. |
| `/au stories resume <story>` | Resumes a suspended story. |
| `/au stories skip <story\|all>` | Skips a story. |
| `/au stories disable <story\|all>` | Disables a story (with `all`: turns all stories off). |
| `/au stories enable <story\|all>` | Enables a story again (with `all`: turns stories on). |
| `/au stories max <1\|2>` | How many stories can be under way together (default 2); **Stories at once** in the settings. |
| `/au stories on` · `/au stories off` | Turns all stories on or off. |
| `/au stories status` | Prints the stories' state, for troubleshooting. |

A story is named by its id or its title: `path`, `knownface`, `fallen`, `capitals`. See [[Story Arcs|Story-Arcs]].

## Phrase packs

| Command | What it does |
|---|---|
| `/au packs` | Lists the phrase packs and whether each is on or off, then the folders of the download that are loaded on demand: the language of the lines, the current continent and area (for example `kalimdor/durotar`), the class and race whose lines are loaded and how many lines of other classes and races were left out, the last change of area (how many lines were prepared, in how many milliseconds, spread over how many frames, and the longest frame), whether an area is being prepared now, how much memory the areas you visited keep and which ones were put away until `/reload`, and for each language or continent folder whether it is loaded, not needed now, off in the AddOns list, not installed or could not be loaded. A loaded language folder shows how long it took to load; after a change of language it also shows that change and which languages stay in memory until `/reload`. |
| `/au pack <id> on\|off` | Turns a pack on or off. |
| `/au validate [full\|<pack>]` | Checks the phrase packs for mistakes and prints a summary. `full` prints every problem; a pack id checks only that pack. |
| `/au stats` | How many lines are available in your language, per event. |

See [[Phrase Packs|Phrase-Packs]].

## Diagnostics

| Command | What it does |
|---|---|
| `/au debug` | A short diagnostic report: version, client, settings, what the client allows, recent events, caught errors. |
| `/au debug full` | The same, with one line per client capability. |
| `/au debug trace` | Prints every event the addon recognizes, until you type it again or log out. |

`/au debug` works even when the addon failed to start. See [[Troubleshooting]].

### Measuring and testing: `/au prof` and `/au probe`

Two commands for the people who help test the addon in the real game. Neither writes to chat, saves anything, or shows other players' names, your character's name or your coordinates. Their reports are always in English, so you can paste them into an issue. See [[Helping with tests|Reporting-Bugs-and-Feedback#helping-with-tests]].

| Command | What it does |
|---|---|
| `/au prof` | Measures this session: how long the addon takes to pick a line and to read the situation (median and 95th percentile, in milliseconds), the memory it uses, and how many times the narrator spoke or stayed silent, and why (per reason, per event, per category and per hour of play). It also shows how long each language folder took to load and the last change of language. |
| `/au prof copy` | The same report in a box with the text selected: press **Ctrl+C** to copy it. |
| `/au prof reset` | Starts a new measurement. |
| `/au probe` | Tries the client functions the next features need (weather, day and night, subzones, quests, reputation, flight, resting, hidden values, and what your target is: threat, dead, elite or rare, quest boss, creature type, faction) and prints one line each: **AVAILABLE** (it works), **MISSING** (the client does not have it) or **RESTRICTED** (the client hides or refuses it), with a sample value. The first time, it also starts counting the related game events until you log out: run it again later to see how many times each one happened. It also sums up your last three fights and two deaths (who struck first, whether the target died, who was attacking you, how many friendly NPCs were around), with numbers only: the NPC relationships will be built on what it finds. |
| `/au probe copy` | The same report in a box with the text selected, to copy with **Ctrl+C**. |
| `/au probe reset` | Sets the event counts back to zero and forgets the fights and deaths. |
| `/au probe stop` | Stops counting the events (`/au probe` starts again). |

Nothing is kept after you log out. `/au debug` also shows one line with the latest timings.

## If you used an older build

Earlier development builds also accepted Italian command names and a few English synonyms (`/au chat`, `/au npc`, `/au welcome`...). They were removed before the first release: each command now has one English name. Type the old word and the addon tells you the new one.

## Key bindings

Open the game menu, then **Options → Keybindings → AddOns → Azeroth Unspoken**. Nineteen actions can be bound, so everything the proposal bar, the history and the NPC dialogue offer can be done without the mouse, each part of the addon's window opens with a key, and the emote wheel has its own. None has a key by default.

| Action | What it does |
|---|---|
| **Confirm and speak the proposed line (or improvise)** | the same as `/au speak` |
| **Swap the proposed line for another one** | the same as `/au another` |
| **Discard the proposed line** | the same as `/au cancel` (Discard in the proposal bar) |
| **Edit the proposed line (never in combat)** | opens the proposal in the editor (Edit in the proposal bar); in combat it says the editor opens after the fight |
| **Next channel for the proposed line** | the same as `/au channel next` |
| **Pause the narrator immediately (toggle)** | the same as `/au pause` |
| **Narrator history (open/close)** | the same as `/au narrator history` |
| **Journal (open/close)** | the same as `/au journal` |
| **Relationships (open/close)** | the same as `/au relationships` |
| **Soul (open/close)** | the same as `/au soul` |
| **Settings (open/close)** | opens the settings, or closes the window when they are on screen |
| **NPC dialogue (open/close)** | opens or closes the NPC dialogue |
| **Emote wheel (hold, release to choose)** | hold to open the [[emote wheel|Emote-Wheel]] at the cursor, release to play the emote towards which the mouse points; release in the centre to cancel. Bind the middle mouse button here, or with *Use the middle mouse button* in **Settings > Emote wheel** |
| **Emote wheel: next preset** | shows the next preset of the emote wheel, even while you hold the wheel open; the same as `/au wheel next` |
| **NPC dialogue: answer 1** to **5** | presses the first to fifth button of the NPC dialogue window: an answer (they are numbered, three neutral ones and up to two flirt answers), **Talk** on an offer, **Close** at the end |

The names of the actions follow the language you chose in the addon (see [[Languages]]), not your game client's.

## Macro examples

A heal with a line. The line appears as a proposal (or in the narrator box, in private mode); press the speak key to send it:

```
/cast Flash Heal
/au cast Flash Heal
```

A toast at the inn, then the speak key to send it:

```
/au toast
```
