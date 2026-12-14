# Languages

Azeroth Unspoken speaks **English** and **Italian**. Every line exists in both languages, and so does the interface.

## How it works

- The addon's language is **your choice**, independent of the language of your game client, with the limits below: zones and creature types are read by number on any client, but subzones and spells are recognised by name. You can play an English client with Italian lines, or the other way round.
- The language covers both the narrator's lines and the addon's own texts (windows, buttons, messages).
- **The addon starts in English**, for both the interface and the lines. English is the base language of the addon and Italian is the secondary one. Choose Italian on the first page of the [[setup wizard|First-Run-Wizard]], or type `/au language it`.
- **If you already chose Italian**, an update keeps it: the saved choice is never changed.
- **Command names are always English**, in both languages (see below).
- The setting is shared by all characters on your account.
- The list of languages is made of the language folders you have installed **and ticked** in the game's AddOns list. Phrase packs can add more: a new language appears as soon as its folder is installed and ticked.
- **Spell names are not translated.** The game client gives the addon the spell name in the client's own language, so an English client reports English names. The curated Italian lines therefore never name the spell ("questo incantesimo" instead): an English name would stand out in the middle of an Italian sentence.
- **Places on a client in another language.** The lines are written with the English names of places. On a client in another language the addon recognises **zones** by their map number, so zone lines speak whatever the client's language; **subzones and landmarks** need the client's names in a table (`Data/Places.lua`). The **Italian** client has one: about seventy towns, city districts and landmarks the lines name (Borgodoro, Crocevia, Baia del Bottino, the valleys of Orgrimmar, the quarters of Undercity...). A name the Italian client keeps in English needs none; a few names not yet confirmed are left out, and their lines stay silent there. Other client languages have no table yet: there, subzone and landmark lines stay silent, and `/au debug` says so. Auto attacks and creature types are read by number on any client; other spells are classified by their English and Italian names.
- Only the language you chose is read at login. The download contains both, and you do not need to delete the other one.

## How to change it

| Where | How |
|---|---|
| Wizard | step 1, click **English** or **Italiano** |
| Settings | **Settings > General**, **Language** (a menu) |
| Command | `/au language it` or `/au language en` |

Short form: `/au lang`. With no code, `/au language` lists the available languages:

> available languages: en = English, it = Italiano. Usage: /au language <code>

### One language, one folder

Everything of a language is in one folder: its lines (general, class, race and place) and, for every language but English, its interface and its key binding names. The English interface is part of the addon itself, so there is always an interface, and any text missing in another language is shown in English.

In the AddOns list on the character selection screen the two folders are called **Azeroth Unspoken: English** (`AzerothUnspoken_enUS`) and **Azeroth Unspoken: Italian** (`AzerothUnspoken_itIT`). Unticking one removes that language: it leaves the language list.

- **The folder of your language is unticked:** the addon uses the first language still ticked (English first) and says so once in the chat. Your choice is kept: tick the folder again and your language comes back by itself.
- **No language folder is ticked:** the interface is in English and the narrator has no lines. The addon says so once.

### Changing takes effect at once

There is no need to reload. The addon loads the folder of the new language, and the windows, the messages, the key binding names and the lines switch together; the lines of the area you are in are prepared again in the new language over the next moments. Expect a short pause when you click (its real length in game is not measured yet). **In combat** the change waits for the end of the fight, and the chat says so.

The previous language stays in memory until you reload the interface, because the game cannot unload a folder. Reloading only frees that memory, and nothing ever reloads without your click:

- at the end of the [[setup wizard|First-Run-Wizard]], a box offers **Reload now** or **Later**;
- **Settings > General** shows a **Reload now** button while two languages are in memory;
- after `/au language` or a change in the settings, a chat line says so.

If you switch back to a language you used earlier in the same session, its interface and general lines are there at once, but the lines of the places come back only after a reload.

![Illustrative mockup: the first-run guide in Italian](../specs/mockups/au-wizard-language-aurora-it.webp)

*Illustrative mockup, not an in-game screenshot: the guide in Italian.*

![Illustrative mockup: the narrator box in Italian](../specs/mockups/au-proposal-nebula-it.webp)

*Illustrative mockup, not an in-game screenshot: a proposal in Italian.*

![Illustrative mockup: a long reading in Italian](../specs/mockups/au-narrator-reading-nebula-it.webp)

*Illustrative mockup, not an in-game screenshot: an inscription read in Italian.*

![Illustrative mockup: the reload dialog at the end of the guide](../specs/mockups/au-language-reload-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: at the end of the guide after a change of language, a dialog offers to free the memory of the previous one.*

## Gender in Italian

Italian agrees participles and adjectives with the speaker. The lines use your character's gender (the game's, or the one Total RP 3 gives) wherever the character talks about themself, and the gender of the person in front of you where the line is about them. When the addon does not know someone's gender (a creature, a target you have not looked at, an NPC the game does not describe), the line uses a form that needs no agreement, or another line is chosen. English lines never need this.

## Commands are always in English

The language you choose changes what the addon **says**: lines, windows, buttons, messages, and the descriptions in `/au help`. It never changes what you **type**. Command names and their arguments are English in every language: `/au journal`, `/au pause`, `/au channel party`, `/au depth literary`. With Italian chosen, `/au help all` still lists `/au journal`, with the description in Italian, and the help groups keep their English names (`/au help character`).

There are no Italian command names. If you type one, for example `/au diario`, the addon answers with the English command to use: "Did you mean `/au journal`?". The full list is in the [[Commands Reference|Commands]].

In the same way, any text the addon shows that is missing in Italian is shown in English: English is the base and Italian the translation.

## Key bindings

The names of the [[key bindings|Commands]] in the game's Keybindings screen follow **the language you chose in the addon**, not your game client's: an Italian client with English chosen shows English names. If the Keybindings screen is open while you change language, close it and open it again (not tried in game yet).

## Tips

- If you want the interface and the lines in Italian, click **Italiano** in the wizard or type `/au language it`. The choice is kept for all your characters.
- Some names shown by the addon, such as phrase pack names, are written by their authors and may stay in one language.
- If you are bilingual, try the other language now and then: the lines are written separately in each language, not translated word by word.
