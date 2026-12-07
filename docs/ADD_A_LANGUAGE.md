# Add a language

How to add a language to the download of Azeroth Unspoken, for example German. Since [ADR 0063](adr/0063-one-folder-per-language-texts-by-context-built-on-demand.md) (step LANG-3) a language is **one folder**, and adding one means adding that folder and **one line** in `tools/languages.py`. No file of the core (`AzerothUnspoken/`) names a language but English, whose interface stays in the core as the fallback of every other language.

For a pack that only adds a few translations or a language of its own outside the download, see [PACK_FORMAT.md](../AzerothUnspoken/PACK_FORMAT.md#new-languages-translations-and-extra-texts) instead.

## How the addon finds a language

- A language folder of the download is an addon named `AzerothUnspoken_<xxYY>` (the client's locale code: `deDE`, `frFR`, `esES`) whose `.toc` says `## X-AzerothUnspoken-Language: <xxYY>`. `Core/Packs.lua` finds it in the client's list of addons, by that name and that line.
- The language list of the wizard, of the settings and of `/au language` is the language folders **installed and ticked** in the client's AddOns list, English first. The name shown is `## X-AzerothUnspoken-Language-Name` of the `.toc`, read without loading the folder.
- Only the folder of the chosen language is loaded, at login or at once when the player changes language (outside combat). Its interface, its key binding names and its texts register in that one call.
- What the folder does not translate is shown in English: `NS:L` and the grammar readers (`NS:Grammar`) fall back to the core's English (`AzerothUnspoken/Data/enUS/`).

## Steps

1. **The folder.** Copy the tree of an existing language folder (`AzerothUnspoken_itIT/`) to `AzerothUnspoken_deDE/` and keep every file name: `Tests/check_package.py` checks that every language has the same tree.
2. **The `.toc`** (`AzerothUnspoken_deDE/AzerothUnspoken_deDE.toc`), the same lines as the other languages':

   ```
   ## Interface: 16001
   ## Title: Azeroth Unspoken: German
   ## Notes: Azeroth Unspoken in German: its interface, key binding names and lines (general, class, race and place). Untick this folder to remove the language: it leaves the language list, and without it the narrator has no German lines.
   ## Author: ...
   ## Version: <the core's version>
   ## Dependencies: AzerothUnspoken
   ## LoadOnDemand: 1
   ## X-AzerothUnspoken-Language: deDE
   ## X-AzerothUnspoken-Language-Name: Deutsch
   ## X-Category: Roleplay
   ## X-License: All rights reserved (phrases and narrative data). See LICENSING.md
   ```

   Then the files, in this order: `Codec.lua`, the files of `Interface\`, the files of `Texts\` (the same order as the other languages; `Tests/check_package.py` compares them).
3. **The interface** (`Interface/`): the same files as `AzerothUnspoken/Data/enUS/` (`Interface.lua`, `ArcsUI.lua`, `ContextUI.lua`, `NPCUI.lua`, `RelationsUI.lua`), each starting with `local NS = AzerothUnspoken` and calling `NS:RegisterLanguage("de", { name = "Deutsch", ui = { ... } })` (`name` only once, in `Interface.lua`). Every English key is translated, with the same `%s` and `%d` placeholders; command names stay English ([ADR 0023](adr/0023-english-first-addon-and-english-command-names.md)). The grammar is part of `ui`: `classNames`, `raceNames` and the other tables of nouns, a `{ "masculine", "feminine" }` pair where the language has two forms. `Tests/check_locale.py` checks every file, key and placeholder against English.
4. **The key binding names** (`Interface/Bindings.lua`): `NS:RegisterLanguage("de", { bindings = { SPEAK = "...", ... } })` with every key of `NS.BINDING_NAMES` in `Core/Bootstrap.lua`. The addon sets them when German is the language in use, whatever the client's language, and sets the core's English names again when the player goes back to English. `Tests/check_locale.py` checks that every key is named.
5. **The texts** (`Texts/`): the same tree and file names as the other languages, with the language code `deDE` in every call: `NS:AddTexts("deDE", { ... }, "<pack>")` in `Texts/General/`, `NS:RegisterContextTexts("class:warrior", "deDE", "<pack>", [==[ ... ]==])` in `Texts/Classes/` and `Texts/Races/`, `NS:RegisterRegionalTexts("<area>", "deDE", "<pack>", [==[ ... ]==])` in `Texts/Continents/`, `Texts/Dungeons/` and `Texts/Regions/`. The ids are those of the rules in `AzerothUnspoken/Data/Registry*.lua` and in the regional rules folders; the rules themselves are shared by every language and never copied. Where a line goes is the table "Where a new line goes" of ADR 0063, section 5.
6. **The tools' list**: one line in `tools/languages.py`, `("deDE", "de", "German")`. The checks, the codec builder and the mockups read the languages from there.
7. **The codec**: `python -I -X utf8 tools/build_codec.py` writes `AzerothUnspoken_deDE/Codec.lua`, the dictionary that keeps the regional sources small in memory (ADR 0049). Any dictionary decodes exactly; a stale one only costs memory.
8. **The checks**: `python -I -X utf8 Tests/check_locale.py`, `python -I -X utf8 Tests/check_package.py`, then the whole suite (`python -I -X utf8 Tests/run_tests.py`) and `/au validate` in the game.

## What still lives in the core

A few data files of the core write short texts inline, by language (`{ it = "...", en = "..." }`): the answers of the ambient dialogues (`Data/Dialogues.lua`), the flirts (`Data/RomanceFlirts.lua`), the vocabulary and the narrative frames (`Data/Vocabulary.lua`, `Data/Frames.lua`), the relationship labels and nicknames (`Data/Relationships.lua`) and a few rules. A language that has none of them shows the English answers, flirts and labels at run time (`NS:Localized`); a vocabulary word or a frame without a text in the language is not used, so a line that needs that word is left out until the word is written. The validator checks the answers of the dialogues and the arcs in every language of the download (`Packs:ContentLanguages`), so `/au validate` and the suite list what the new language still misses there; those texts are added to the core's data files, the only place where a new language touches the core, and that is content, not code.

Some checks are written for one language and do not apply to another: the Italian agreement and syllable checks of `Engine/Validator.lua`, and the per-language list of words an answer must not put in the player's mouth (`NPCAlive.PUTS_WORDS`, mirrored in `tools/archive/structures.py`). A new language simply has none until someone writes them.

The authoring archive (`tools/archive/`, [ADR 0027](adr/0027-sqlite-authoring-archive-and-exporter.md)) keeps texts by language code; it has been used with English and Italian only, so check what `cli export` writes for a third language before relying on it.

## Trying it in the game

- The folder appears in the AddOns list as "Azeroth Unspoken: German"; ticked, "Deutsch" is in the wizard, the settings and `/au language`.
- Unticked, it leaves the list; a player who had chosen it gets the first language ticked (English first), with one notice, and gets German back when the folder is ticked again.
- `/au language de` switches at once (after the fight in combat); `/au packs` and `/au prof` show the time of the folder's load and of the change.

None of this has run in the client yet (ADR 0063, section 8): the `in-game` issue of LANG-4 lists what to check.
