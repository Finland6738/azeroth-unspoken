# Azeroth Unspoken

![Azeroth Unspoken logo](../../assets/logo-source.webp)

*An immersive roleplay companion for World of Warcraft*

Welcome to the player's manual for **Azeroth Unspoken**, a roleplay addon for **World of Warcraft: Forever**.

Azeroth Unspoken is a quiet narrator that walks beside your character. It notices where you are and what happens to you, such as a new zone, a hard fight, a serious wound, a level gained or a greeting. Now and then it shows you a short, hand-written line that fits the moment. Some lines are your character's thoughts, some are a narrator's voice, and some are words your character could say out loud, if you choose to.

> **Before you start.** Azeroth Unspoken is young (version 0.3.5). So far it has only been tested outside the game, against a simulated client, and not yet in the real WoW Forever client. Most things should just work, but some details may look or behave a little differently in game. If you find something odd, please [[tell us|Reporting-Bugs-and-Feedback]].

![Illustrative mockup: an animated tour of the windows of Azeroth Unspoken](../design/mockups/interface-tour.gif)

*Illustrative mockup built from the addon code, not an in-game screenshot; it still shows the journal, Relationships,
the soul and the settings as separate windows, before they became one (it is redrawn in step UI-AC5). Every window, one
by one, in the [[Interface Tour|Interface-Tour]].*

## What it does

- **A private narrator.** Lines appear in a small box on your screen that only you can see. You decide how often it speaks and in what style.
- **Hand-written lines, never generated.** Over a thousand situations, each with several versions in English and Italian, written by people. The same line is never repeated back to back.
- **Four voices.** The narrator, your character's inner voice, your character speaking, and the NPCs around you. See [[The Narrator and the Four Voices|The-Narrator]].
- **Your character's personality and mood.** Give your character traits from 0 to 100 (stoic and vengeful at once, if you like) or a ready-made archetype, and the lines follow them. The character also has a mood that events change and time heals. It can also start from your [Total RP 3](https://totalrp3.info/) profile if you allow it.
- **Memory and a journal.** It remembers the moments that matter (your first time in a zone, a return, a death, a level) and recalls them only when they really happened.
- **Relationships.** It keeps track of how you stand with the NPCs you deal with, and with the players you choose to add.
- **Who you meet and where you are.** Lines change with the person in front of you and the place: a capital, a dungeon, a raid, a battleground.
- **NPC dialogues.** A small, clearly labelled, simulated chat with innkeepers, merchants, guards, flight masters and trainers.
- **Personal stories.** Small story arcs for your character that grow from real events, with choices that are yours.
- **An emote wheel.** Hold a key, point at an emote, let go: wave, dance, bow or moo without typing. See [[Emote Wheel|Emote-Wheel]].
- **Optional chat lines.** If you want, your character's lines can become proposals that you edit and send to chat with one key.

## What it never does

- **Nothing reaches public chat without your action.** With the default settings, nothing ever leaves the narrator box. Even when you turn chat proposals on, a line goes out only when you press a key, click a button or type a command. The single exception is the *automatic* mode, which you must choose yourself and confirm twice.
- **It is fully offline.** No internet connection, no external service, no artificial intelligence, no tracking. Everything stays on your computer.
- **It does not save chat.** It never stores the text of chat messages or whispers.
- **It does not change the game.** No quests, rewards, vendors or game windows are touched. The stories and dialogues are the addon's own storytelling.

## Quick start

1. **Install it.** Copy every folder whose name starts with `AzerothUnspoken` into `<WoW>\_forever_\Interface\AddOns`. See [[Installation and Updating|Installation-and-Updating]].
2. **Log in.** A few seconds after you enter the world, the [[setup wizard|First-Run-Wizard]] opens. Pick your language first (English or Italiano): the addon starts in English. Then pick a style and an intensity. You can skip any step.
3. **Play.** Walk into a new zone, start a fight, level up. Lines appear in the narrator box near the bottom of the screen.
4. **Try a few commands.** Type `/au` for the list, `/au pause` to silence the narrator at once, and `/au options` for the settings. You can also right-click the speak button: its menu opens the journal, Relationships, the soul and the settings, all in one window. See the [[Commands Reference|Commands]].
5. **Make it yours.** Give your character a personality with `/au soul`, and read your journal with `/au journal`.

## Find your way

| I want to... | Read |
|---|---|
| install or update the addon | [[Installation and Updating|Installation-and-Updating]] |
| understand the setup wizard | [[First-Run Wizard|First-Run-Wizard]] |
| see what every window looks like | [[Interface Tour|Interface-Tour]] |
| look up a command | [[Commands Reference|Commands]] |
| look up a setting and its default | [[Settings Reference|Settings]] |
| change how often and how the narrator speaks | [[Intensity and Prose Depth|Intensity-and-Depth]] |
| send my character's lines to chat | [[Chat Gateway]] |
| give my character a personality | [[Character Soul and Total RP 3|Character-Soul-and-Total-RP-3]] |
| read or clean my character's memories | [[Memory and Journal|Memory-and-Journal]] |
| see how I stand with people | [[Relationships]] |
| check what the addon knows about a place or a person | [[Interlocutor and Place|Interlocutor-and-Place]] |
| talk with innkeepers and merchants | [[NPC Dialogues|NPC-Dialogues]] |
| follow my character's personal stories | [[Story Arcs|Story-Arcs]] |
| add more lines from a phrase pack | [[Phrase Packs|Phrase-Packs]] |
| switch between English and Italian | [[Languages]] |
| know what is stored and how to erase it | [[Privacy and Data|Privacy-and-Data]] |
| fix a problem | [[Troubleshooting]] |
| read quick answers | [[FAQ]] |
| look up a word | [[Glossary]] |
| report a bug or share an idea | [[Reporting Bugs and Feedback|Reporting-Bugs-and-Feedback]] |
| see the credits, the licence and the links | [[About and Credits|About]] |

## About

Azeroth Unspoken is a free fan project by Finland. It is not affiliated with or endorsed by Blizzard Entertainment. World of Warcraft® is a trademark of Blizzard Entertainment, Inc. All lines are original and do not reproduce in-game text.

The source code and the documentation for pack authors and developers live in the [GitHub repository](https://github.com/Finland6738/azeroth-unspoken).

Azeroth Unspoken is free, and every feature is available to everyone. If you want to support its development, you can buy the author a coffee on [Ko-fi](https://ko-fi.com/finland6738). Donations are optional and unlock nothing; the addon never asks for them (the link is only on its Info page). More in [[About and Credits|About]].
