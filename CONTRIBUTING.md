# Contributing to Azeroth Unspoken

Thanks for your interest. This document explains how to report problems, write phrases and packs, change the code and open a pull request.

> **Licensing.** Code is GPL-3.0-or-later, phrases and narrative data are all rights reserved, the example pack is MIT and the documentation is CC BY 4.0 ([LICENSING.md](LICENSING.md)). Read [Licensing of contributions](#licensing-of-contributions) before opening a pull request.

## Language

From now on, **documentation, ADRs, pull request titles and descriptions, issues and commit messages are written in English.**

- **Code comments** may stay as they are: the existing ones are in Italian. Rewriting existing code comments is out of scope for any change that is not about that; if you think it is worth doing, open an issue. New comments may be in English or in Italian, like the code around them (see [section 7](#7-lua-and-emmylua-style)).
- **In-game text stays bilingual** (Italian and English): phrases, UI labels and messages exist in both languages (see [section 3](#3-writing-phrases)). **English is the base language** (the default on a new install and the fallback of a missing translation) and Italian the translation. **Command names and their arguments are always English**, in every interface language ([ADR 0023](docs/adr/0023-english-first-addon-and-english-command-names.md)): a new command goes in `Commands.list` with an English name, and its description goes in both locales.
- **Three documents stay in Italian**: the in-game checklist [docs/G1_checklist.md](docs/G1_checklist.md) (it is used by the Italian-speaking tester), the original design spec [docs/Immersion_Director_GDD_v1.0.md](docs/Immersion_Director_GDD_v1.0.md) (the historical source of the project) and the review report [docs/review/REVIEW-2026-12-06.md](docs/review/REVIEW-2026-12-06.md) (a historical record; its findings are English issues). The UI spec [docs/specs/ui-style.md](docs/specs/ui-style.md) is in English and has an Italian twin, [docs/specs/ui-style.it.md](docs/specs/ui-style.it.md), which changes with it ([ADR 0058](docs/adr/0058-nebula-ecosystem-look-and-credits.md)).

## Contents

1. [Before you start](#1-before-you-start)
2. [Reporting a problem or proposing an idea](#2-reporting-a-problem-or-proposing-an-idea)
3. [Writing phrases](#3-writing-phrases)
4. [Writing a pack](#4-writing-a-pack)
5. [Changing the code](#5-changing-the-code)
6. [Tests](#6-tests)
7. [Lua and EmmyLua style](#7-lua-and-emmylua-style)
8. [Git, issues and pull requests](#8-git-issues-and-pull-requests)
9. [What is not accepted](#9-what-is-not-accepted)

## 1. Before you start

Read, in this order:

1. [README.md](README.md): what the addon does and what it does not do.
2. [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md): modules, flow of an event, extension points.
3. [docs/adr/README.md](docs/adr/README.md): the decisions already taken and the reasons for them. They must not be bypassed: if you think one is wrong, open an issue.
4. [ROADMAP.md](ROADMAP.md): the status, the steps and the working rules.
5. [docs/Immersion_Director_GDD_v1.0.md](docs/Immersion_Director_GDD_v1.0.md) (in Italian): the product spec (the product is still called "Immersion Director" there; where the GDD and the roadmap disagree, the roadmap wins).

Three non-negotiable principles:

- **Everything offline**, without AI ([ADR 0002](docs/adr/0002-fully-offline-no-ai.md)).
- **Nothing in chat without a player action** ([ADR 0003](docs/adr/0003-private-narrator-and-chat-gateway.md)).
- **The engine contains no texts** ([ADR 0001](docs/adr/0001-engine-and-narrative-database-separated.md)).

## 2. Reporting a problem or proposing an idea

Open an [issue](https://github.com/Finland6738/azeroth-unspoken/issues), written in English. **Search first** to see whether it already exists.

Choose the [issue form](https://github.com/Finland6738/azeroth-unspoken/issues/new/choose) that fits:

| Form | For | Labels |
|---|---|---|
| **Bug report** | something that does not work as expected | `bug`, `needs-triage` |
| **Feature request** | a new feature or an improvement | `enhancement`, `needs-triage` |
| **Content report** | a line that is wrong, odd or claims more than its conditions allow (meaning, grammar or gender agreement, tone, lore) | `content`, `needs-triage` |
| **In-game test result** | the result of a step of the [in-game checklist](docs/G1_checklist.en.md) in the real client | `in-game` |

Questions, impressions and ideas you want to talk over go to the [Feedback discussions](https://github.com/Finland6738/azeroth-unspoken/discussions/categories/feedback). Every form repeats the privacy rule: **no other players' names, whispers, chat logs, account names or folder paths from your PC.** Everyone taking part follows the [Code of Conduct](CODE_OF_CONDUCT.md); to report a conduct problem use GitHub's *Report content* option or contact the maintainer through GitHub (the project publishes no email address).

**Labels**: `bug`, `enhancement`, `docs`, `in-game` (to be verified in the client), `content` (phrases), `good first issue`, and a priority `priority:high`, `priority:medium` or `priority:low`.

**A good report** contains:

- the **file and line**, or the function;
- the **expected behavior**;
- the **observed behavior**;
- **how to reproduce it**: an offline test, or the in-game steps;
- for in-game problems: the output of `/au debug full`, the client build and any errors (they show up with `/console scriptErrors 1`).

A work session or a person who finds a problem **outside the current step opens an issue** instead of widening the step.

## 3. Writing phrases

Phrases are the heart of the project. They are **whole, original and curated**: fragments are not assembled at random.

### Format

Data schema v2 separates the **rule** (when and who speaks) from the **texts** (the variants, per language). A phrase is a rule plus its texts:

```lua
AzerothUnspoken:RegisterPack({
    id = "nani",
    languages = { "itIT", "enUS" },
    registry = {
        ["nani.battle.01"] = {
            event = "battle",               -- or several events: { "battle", "threat" }
            speaker = "character",          -- narrator | inner | character | npc
            styles = { "epic" },            -- registers; the first one is the main one
            depth = { "literary" },         -- depth it is written for (absent = all)
            weight = 1,                     -- relative weight (optional)
            cooldown = 600,                 -- seconds before it can come back (optional)
            conditions = { race = "Dwarf" },-- conditions (optional)
        },
    },
    texts = {
        itIT = { ["nani.battle.01"] = { "Le montagne non arretrano!", "Né un passo indietro." } },
        enUS = { ["nani.battle.01"] = { "The mountains do not yield!", "Not one step back." } },
    },
})
```

**Where the base content lives** (one download, several folders: [ADR 0025](docs/adr/0025-language-and-regional-packs-loaded-on-demand.md)). The rules of the base packs are in `AzerothUnspoken/Data/Registry*.lua`; their texts are in the language folders, `AzerothUnspoken_enUS/Texts/` and `AzerothUnspoken_itIT/Texts/`, with the same tree ([ADR 0063](docs/adr/0063-one-folder-per-language-texts-by-context-built-on-demand.md)): the line of exactly one class of the character in `Texts/Classes/<Class>.lua`, of exactly one race and no class in `Texts/Races/<Race>.lua`, every other base line in `Texts/General/<Category>.lua`, each under the call of its pack (`AddTexts` in a general file, a `RegisterContextTexts` source in a class or race file, built only for a character of that class or race; only the chosen language is loaded in game; `cli export` writes each line where it belongs). A line that only makes sense in one continent (a `zone` or `place` condition of that continent) goes into the regional folders: rules in `AzerothUnspoken_Kalimdor/` or `AzerothUnspoken_EasternKingdoms/`, texts in `Texts/Regions/<Continent>/` of each language folder (`Texts/Continents/` and `Texts/Dungeons/` for the packs of a whole continent), written inside the sources already there (a place written in depth has a file of its own, one per area, like `Durotar.lua` and `Elwynn.lua` of the trial slice of #102: the archive writes it for its pack). A line written for the people or the fights of a place, not for the place itself (a battle, a greeting, an NPC's line), takes `tier = 1`, so that it competes with the lines of a relationship or a temperament instead of silencing them. Everything else stays generic. Never make a pack for a race, a class or the weather: those are conditions.

All the details (events, conditions, personality tags, memory, relationships, interlocutor and place, dialogues, story arcs, placeholders, frames, vocabulary, language and regional packs) are in [AzerothUnspoken/PACK_FORMAT.md](AzerothUnspoken/PACK_FORMAT.md), whose examples are exercised by the tests: always follow the version on `main`. A pack in a **separate** addon calls the APIs from `AzerothUnspoken:`, not from `NS:`.

### Conventions

- **`id`**: `pack.event.NN` (for example `nani.battle.01`); emotes may use `.e.NN`. The id expresses an **intention**, the same in every language. Ids are unique across the whole addon: a duplicate is ignored with a warning. Ids are used by memory and by translations: **do not change them** after publication.
- **Both languages and several variants**: every intention must be written at least in Italian (`itIT`) and in English (`enUS`), and for common scenes with **two or more variants** per language (same meaning and same register, different words and rhythm: the engine does not repeat the last one twice in a row). Languages are never mixed: a phrase only appears in the languages in which it exists. `/au validate` reports missing languages.
- **Emotes** (`narrator` voice, emote form): they start in lowercase and **without the name**; the game prepends the character's name («*Brann* snuda l'arma…», that is "*Brann* draws his weapon…").
- **Depth**: `natural`, `literary`, `elevated`. For key moments write one variant for each (`{ "text", depth = "elevated" }`); a phrase without `depth` applies to all and is never penalized.
- **Placeholders** `{player}`, `{target}`, `{spell}`, `{zone}`, `{subzone}`, `{level}`, `{class}`, `{race}`, `{faction}`, `{targettype}`, gender `{g:pronto|pronta}`, vocabulary `{cry}`. If a datum is missing, the phrase is discarded: there is no need to handle it.
- **Voices** (`speaker`): `narrator` describes the atmosphere and does not attribute decisions to the character; `inner` are private thoughts; `character` is the public voice, shorter; `npc` is simulated content. The `inner` and `npc` voices never go to chat ([ADR 0003](docs/adr/0003-private-narrator-and-chat-gateway.md)).
- **Registers** (`styles`): `ancient`, `epic`, `tragic`, `intimate`, `everyday`, `ironic`, `ceremonial` (GDD §5.1). The engine penalizes two consecutive phrases with the same main register (`lastTone`) and the StyleResolver prefers the ones that suit the event, the zone, the voice and the depth, without ever excluding: you need several registers per event. (The "tones" `eroico`, `solenne`, `ironico`… belong to the prototype format and are converted into registers on load.)
- **Personality**: `tags` with a colon tie the phrase to the character's traits: `temperament:stoic` or `stoicism:high` (soft affinity, graded by the intensity of the axis), `stoicism>=60` (soft affinity with a threshold), `req:faith:devout` (only comes out if the profile says so), `not:…`, `topic:death` (a topic the player can exclude). A phrase that **states** something about the character uses `req:`; one that says it in a certain tone uses the soft affinity; one that touches blood, death, family or religion carries `topic:`. A phrase only a strong trait would say is gated with `conditions = { traitMin = { stoicism = 70 } }`. See [Emotion-aware lines](#emotion-aware-lines).
- **Conditions** (`conditions`, alias `when`): more conditions = more specific phrase = higher weight. Use conditions for what makes the phrase *right* at that moment, not to force it. The memory, relationship, interlocutor and place ones (`firstVisit`, `relation`, `other = {…}`, `place = {…}`) only hold if the datum really exists: a phrase that mentions a memory or a relationship must not be able to come out without it.
- **Length**: public phrases must be kept short. The technical ceiling for a chat message is 255 bytes (accented letters take 2); the Chat Gateway truncates beyond that, with "...".

### Quality rules (GDD §5.4)

Every phrase must follow them. They are the review checklist.

1. **Original texts**, consistent with the setting; **no recognizable quotation copied** (from the game, from books, from other addons or from other authors). Do not copy texts from other projects.
2. **Keep verified lore separate from atmospheric invention**: no false statements about canonical events, and no invented lore presented as canon.
3. **Vary structure and length**; do not always pile up "shadow", "fate", "blood", "ancient". Before adding a phrase, reread the ones for the same event.
4. **Accessible without encyclopedic knowledge**, but with a reward for those who know the lore.
5. **No moral decision imposed by race, faction or class.** A race or a class may suggest an *inclination*, never a mandatory stereotype.
6. **Every public text must be assessed for spam risk and for the length** limit of the channel.
7. **The Italian and English variants preserve *intent* and *register***: they are not mechanical calques.
8. **The right register for the moment** (GDD §5.1): a vendor does not declaim like an ancient king; an insignificant moment does not become an apocalypse every time.
9. **The character does not decide in place of the player** in the narrator's voice (GDD §5.3).
10. **Literary forms** (inscriptions, songs, rhymes, hymns, laments, sayings) also follow the stricter rules of the next section, and the review uses its checklist.

Before opening the PR, reread aloud in both languages.

### Peoples and classes

WoW Forever has nine playable peoples and six combinations Classic never had (in bold). The one table is [`tools/archive/peoples.json`](tools/archive/peoples.json) ([ADR 0066](docs/adr/0066-the-skyborne-one-token-two-orders-and-one-table-of-peoples.md)), and `Tests/check_peoples.py` fails when a list of the repository, this one included, misses one.

| Race token | Faction | Classes |
|---|---|---|
| `Human` | Alliance | Warrior, Paladin, **Hunter**, Rogue, Priest, Mage, Warlock |
| `Dwarf` | Alliance | Warrior, Paladin, Hunter, Rogue, Priest, **Shaman** |
| `Gnome` | Alliance | Warrior, Rogue, **Priest**, Mage, Warlock |
| `NightElf` | Alliance | Warrior, Hunter, Rogue, Priest, Druid |
| `Skyborne` (High Order) | Alliance | Warrior, Hunter, Rogue, Mage, Druid |
| `Orc` | Horde | Warrior, Hunter, Rogue, Shaman, **Mage**, Warlock |
| `Scourge` (the Forsaken) | Horde | Warrior, **Paladin**, Rogue, Priest, Mage, Warlock |
| `Tauren` | Horde | Warrior, Hunter, Shaman, Druid |
| `Troll` | Horde | Warrior, Hunter, Rogue, Priest, Shaman, Mage, **Warlock** |
| `Skyborne` (Windshapers) | Horde | Warrior, Hunter, Rogue, Shaman, Druid |

A line with only `class` is spoken by **every** people of that class, so it must be true of all of them:

- **Paladin:** it may be a Forsaken of the Horde. No breath, heartbeat, warm blood, hunger or sleep of one's own, no Light felt as a painless warmth, no undead damned as such, no Alliance or Stormwind as one's own banner: or write `["not"] = { race = "Scourge" }`, or `faction = "Alliance"`.
- **Shaman:** it may be a dwarf of the Alliance or a Windshaper. The elements and the ancestors are everyone's; the Warchief, the Horde and the Earth Mother are not.
- **Mage, hunter, priest, warlock:** it may be an orc, a human, a gnome, a troll (three fingers to a hand). **Druid, rogue, warrior:** it may be a Skyborne; druids are no longer only night elves and tauren.
- **Both factions:** the Alliance has shamans and the Horde has paladins; each has **five** peoples. Never count or list "all" the peoples: the next one makes the line false. "The elves" is not a name for the kaldorei any more, unless the place makes it clear.

**What a Skyborne may say** (`race = "Skyborne"`; every fact from the announcement, the wiki and the client's tables, none checked in game by us):

- Elves, not kaldorei: exiles of Eldre'Thalas saved by the wind spirits ten thousand years ago. They grew up on Zephras Isle, in the sky, and came down only lately: no memory of the wars, no childhood on either continent, no Elune as their own by default. They speak Darnassian. They are alive: they breathe, eat and sleep.
- `faction = "Alliance"`: the High Order, heirs of the magisters, arcane study, ley lines (Read Leyline). `faction = "Horde"`: the Windshapers, shamans of the wind, the skysight. The quarrel between the two is an old family matter, not hatred. Without `faction`, write only what both share.
- Shared: the wind spirits went silent a few years ago, the pylons are failing, the other isles no longer answer; an elected council of elders; heirlooms kept in common and handed on; ashes given to the winds; stormapples, crab, hippogryph feathers. The cult of the Al'Aketh, who serve Al'Akir, is the enemy: never a word in its favour.
- The greetings heard in the game ("Winds be with you") belong to a greeting, not to every line. Do not write wind into every sentence: at most one line in five.
- Zephras Isle: `zone = "Zephras Isle"`, pack `kalimdor_zephras`, levels 1 to 12, both factions and every people may visit; no flight master (one leaves by skycutter), no weather known, no sea. Valanaar is a subzone. A visitor's line writes `["not"] = { race = "Skyborne" }`. Valanaar, the villages, the two watchtowers and the Ruins of Ban'aethal are landmarks: their arrival is the event `landmark` with its ID, and a `subzone_enter` line for one of them never speaks.
- A line with only `race = "Skyborne"` is also heard on the isle, by a character who never left it: one that says "down here", "back home" or "these people" writes `["not"] = { zone = "Zephras Isle" }`.
- In Italian the name stays *Skyborne*, invariable, also as an adjective: "un elfo Skyborne", "gli Skyborne".

### The new places of Forever

What a line may say of each place WoW Forever adds ([ADR 0067](docs/adr/0067-the-places-of-forever-one-table-contested-ground-and-dalaran.md), with the numbers, the levels and the sources). **Sure** = the client's tables; **told** = the wiki or a guide. Nothing was checked in game by us. `Tests/check_peoples.py` fails when a place of [`Data/Places.lua`](AzerothUnspoken/Data/Places.lua) misses its pack, a landmark, its need or its row here. A fact that is not in this table is not known: ask, or leave it out. No weather, colour, smell or tree of these places is known unless it is written here.

| Place | Conditions and pack | What a line may say | What it may not |
|---|---|---|---|
| `Riverglades` | `eastern_riverglades`; contested, levels 33-54 | **Sure:** Farholde Keep (Alliance flights), Rog'mar (Horde flights), Powderfuse Port (both); Sunnyglade, Bolder'ok, farms and granges by name. **Told:** a great river through the middle, the sea to the east; goblins hold the port, with a ship to Tanaris; the Twilight's Hammer holds ruined Sunnyglade and digs for something; gnolls, murlocs, boars, coyotes, vultures, crocolisks, crawdads, harvest golems; the ogres of Bolder'ok are with the Horde now; lakes in the river's old bends; Farholde Keep stands on an island by the coast, with memorials to its dead, and people from Sunnyglade fled there; Sunnyglade was a town of Stormwind's, and its mage's tower still stands; the cult searches the caves below; the port has an arena not open yet; Krol'dok Stronghold is north of Sunnyglade. Roads lead to the Badlands, Redridge, the Burning Steppes and the Swamp of Sorrows | who is winning; what the cult is looking for |
| `Shen'dralas` | `kalimdor_shendralas`; contested, levels 35-45 | **Sure:** Valley of Bones, Evenshade's Overlook, Magram Front, Bristleback Retreat, Outcast Hideaway, Forlorn Gardens; no flight master, so no `journey`. **Told:** Highborne ruins of the Shen'dralar, southeast of Desolace, entered on foot by the Valley of Bones, with old crystal pylons that keep their spirits; Mordent Evenshade lives among them and tends the pylons; Magram and Gelkis centaur, some of them necromancers, and Bristleback quilboar | that these Highborne, or those of Dire Maul, are the last; that it is a city in use |
| `Mount Hyjal` | `kalimdor_mounthyjal`; contested, levels 55-60 | **Sure:** flight masters of both factions at the Summit of Eternity and in the Tainted Foothills; Shrine of Aviana, Elderwild, Malorne's Retreat, Cradle of Tranquility, Felblood Scar, Dae'gun, Mourning's Rest. **Told:** a forested mountain, recovering after Archimonde's defeat; one comes in from Winterspring, through Darkwhisper Gorge | that it is closed, or only a legend; what Nordrassil looks like from near |
| `Dalaran` | `zone = "Dalaran", place = { instanceType = "none" }`, pack `eastern_alterac`; both factions | **Told:** the dome has opened and shows a city under repair; its guards are hostile to both factions at first, the Alliance and the Skyborne are let in sooner | that it is closed under its dome, or a ruin; that the speaker is welcome; its shops, its inn, a flight |
| Skywatcher Plateau | `landmark = "mulgore.skywatcher_plateau"`, pack `kalimdor_mulgore` | **Sure:** a plateau of Mulgore. **Told:** people there have work for the Horde | who lives there |
| `The Hall of Thanes` | dungeon, 13-20 | **Told:** old halls beneath the High Seat of Ironforge, ghosts | that nobody knows of it |
| `Ruins of Lordaeron` | dungeon, 15-22 | **Sure:** King's Alley, Market Street, Lordaeron Graveyard, Lordamere Overlook. **Told:** undead hold the ruins above the Undercity | that the ruins are empty |
| `Excavation Site: Wetlands` | dungeon, 26-33 | **Sure:** Lost Marsh, Stalker's Thicket, Lost Dig Site, Site of the Guardian. **Told:** entered from Whelgar's Excavation Site; a Relic Guardian at the end | |
| `City of Dalaran` | dungeon, 28-35; write `zone = "City of Dalaran"` | **Told:** entered by the sewers, with a key; undead and loose magic in a city the Kirin Tor are still mending | |
| `The Drowned City` | dungeon, 35-42 | **Sure:** Flooded Shrine, Deep Archives, Altar of the Serpent, Sunken Hollow. **Told:** a sunken troll city off Stranglethorn, entered under water | |
| `Krol'dok Stronghold` | dungeon, 40-47 | **Told:** an ogre stronghold in the Riverglades, with the Twilight's Hammer inside | |
| `Alcaz Prison` | dungeon, 48-55 | **Told:** under the keep of Alcaz Island, off Dustwallow Marsh; jailers and naga | who the prisoners are |
| `Blackmaw Hold` | dungeon, 55-60 | **Sure:** Blackmaw Grove, Festering Grotto, Defiled Peak. **Told:** the hold of the Blackmaw furbolgs in Azshara | |
| `The Shaper's Terrace` | dungeon, 58-60 | **Sure:** Verdant Plains, Crystalline Highlands, Botanical Grounds, Lost Tar Pits. **Told:** by the northern pylon of Un'Goro; giant reptiles | who made it, as a fact |
| `The Barrow Deeps` | raid of 10, level 60 | **Sure:** Vault of Chains, Vor'danar Prison, Shimmering Cavern, Fungi Forest. **Told:** old druid dens under Mount Hyjal, once Illidan's prison | |
| `Hyjal Summit` | raid of 20, level 60 | **Sure:** Southern Peaks, Verdant Labyrinth, The Undergrove, Dreambound Pinnacle. **Told:** the top of the mountain, with corrupted keepers of the wild | |
| `Darkspear Islands` | battleground, from level 30 | **Sure:** storm-torn islands off the coast of Durotar, sacred to the Darkspear; the Alliance wants a foothold there | that they are the Echo Isles |

- **The inside of a dungeon and the ground outside its door.** Ruins of Lordaeron, Excavation Site: Wetlands, Krol'dok Stronghold, Blackmaw Hold and The Shaper's Terrace are also the names of subzones. A line about the inside adds `place = { instanceType = "party" }`.
- **Redridge Mountains and Duskwood are contested.** A line that greets Lakeshire or Darkshire as friends, or an orc as the enemy, writes `faction = "Alliance"`.
- **Where the facts of W39 come from.** What the rows of Riverglades and Shen'dralas add to ADR 0067 was read on warcraft.wiki.gg on 2026-12-15 (the pages *Riverglades*, *Farholde Keep*, *Sunnyglade*, *Powderfuse Port*, *Krol'dok Stronghold*, *Shen'dralas*): all of it is **told**. The names of persons and bosses on those pages stay out of the lines.
- **Who is at home.** In a contested zone, a line about the inside of Farholde Keep or Rog'mar as one's own asks for its `faction`. Night elves and Skyborne are not strangers to Highborne ruins or to Hyjal, nor are trolls to the Drowned City, dwarves to the Hall of Thanes or the Forsaken to Lordaeron: an outsider's line excludes them with `["not"] = { race = ... }`.
- **Short lines in Darkspear Islands.** In a battleground only the variants of 80 bytes or less are picked most of the time (ADR 0056): write them all short.
- **Never count or list "all" the zones, dungeons, raids or battlegrounds**, and never write "the last", "the only" or "nobody has ever" about a place: Blizzard has announced more of them.
- The names stay in English in Italian lines.

### Themes and motifs

Every intention declares **one theme** and **zero to three motifs** (`theme = "loss", motifs = { "grave", "rain" }`), from the closed vocabularies of [`AzerothUnspoken/Data/Themes.lua`](AzerothUnspoken/Data/Themes.lua), where each theme has a one-line meaning. The engine uses them to keep the same idea and the same images from coming back too soon ([ADR 0029](docs/adr/0029-specificity-tiers-themes-motifs-and-category-quotas.md)); the validator rejects a name that is not in the lists. How to choose:

- **Theme = the dominant idea of all the variants together** (they share meaning and register), not of the event. A joke in a fight is `humour`, not `courage`; a battle cry of resolve is `courage`, a taunt full of hate `wrath`; weariness or wounds `fatigue`; one's own death `mortality`, the dead and grief `loss`; a prayer `faith`; what a place looks like `landscape`, the living wild `nature`; friends, hospitality and greetings among them `fellowship`; a return `home` or `memory`. Pick the most specific that fits, never one that does not; if two fit, take the one a listener would name first.
- **Motif = a concrete image that is literally in most of the variants** (at least half): a word or an unmistakable picture. `blade` when a sword, a blade, steel or a dagger is named; `blood` when blood is; `road` for a road, a path or a way; `ale` for ale, beer or a tankard; `light` for a light you could see. An idea is not a motif: courage, fate and silence have no motif. No image, no motif: an empty list is a fine answer. At most three, the most prominent first.
- **Be consistent**: the same image always gets the same motif, across packs. Before tagging, `python tools/archive/cli.py search --motif blade` shows how it is used.
- **Use them to vary**, as the quality rule 3 asks: if an event already has many lines with `blood` and `shadow`, write the next one about something else. `python tools/archive/cli.py search --event battle --theme courage` shows how crowded a theme is.
- **A new theme or motif** is a change to `Data/Themes.lua` (with its meaning) in its own PR, or a declaration in an external pack (`themes = {}`, `motifs = {}`): never a misspelling that the validator would reject.
- **Drafts written by AI sessions** carry `theme` and `motifs` like the other fields; the reviewer checks them with the texts. The 828 intentions that existed before R3 were labelled this way (the 63 lines of the world of R3b by hand), drafted by AI sessions and reviewed on a sample: fix a label you find wrong with an archive edit or by hand in the rules file.
- **Tiers** (`tier`) need no tagging: the engine deduces them from the conditions (place-specific, situation-specific, generic) and gives each level a share of the picks (place 50%, situation 35%, generic 15%; ADR 0051). For a place, write **at least three** intentions if they should have their own share there; one or two compete with the situation lines.

### Emotion-aware lines

Since R4 the character has an **emotional state** (worried after a death, serene at an inn, nostalgic on a return; [ADR 0031](docs/adr/0031-intensity-traits-emotional-state-and-the-tone-of-a-return.md)) and a personality made of **intensities** (stoic 80, vengeful 70 at once). Lines can follow both; the examples are in [`Data/RegistryEmotions.lua`](AzerothUnspoken/Data/RegistryEmotions.lua).

- **Show, never name.** The emotion and the trait are *implied* by what the character notices or does, not stated. Not "I'm worried", but "I keep my hand near the hilt"; not "I'm so happy", but "That one I'll tell at the inn". A line that names its feeling is sent back in review (quality rule 3: vary structure, and trust the reader).
- **Condition and tag.** A line written for a mood declares it: `conditions = { emotion = "worried" }` (the dominant emotion, or a list), or `emotionMin = { melancholic = 0.3 }` for a softer one, **and** the tag `emo:worried`, so the weight follows the strength of the mood. A line for a strong trait uses `traitMin` / `traitMax`, not a `req:` tag (a condition keeps it out entirely for a neutral profile).
- **Not every line.** A character does not show every trait or the mood in every line: most lines stay neutral, and an emotion line is one more choice for the moment, not a replacement. Write them for the most common events (zone, return, death, resurrection, battle, victory, level up, inn, thoughts) and keep them few per event.
- **Cheerful and ironic returns.** A cheerful or ironic return line must declare `lastVisitBad = false`: it must never answer a death or a flight there (#98, validator `lightReturnAfterBadVisit`). Gallows humour *about* the bad visit is for ironic characters only: `req:irony:high`.
- **The words must fit the conditions** (#162, found by the third review). A line that names the death ("where I fell") uses `lastVisitBad = "death"`, because `true` is also a flight (`badVisitDeath`). A zone line that says "new ground" or "first time" needs `firstVisit = true`, one that says "here again" a return (`visitWord`). A line that names the time ("dusk", "night", "tonight", «stasera») needs a `time` that the word fits: "dusk" is not night (`timeWord`). The validator warns about the plain cases; a review still reads the rest. In Italian, the speaker and the other together in the masculine plural («ci siamo incrociati») is wrong for two women: write a neutral form (`itAgreementOther`).
- **Italian**: as everywhere, use the gender form `{g:...|...}` where the speaker's gender shows ("sono {g:tornato|tornata}").
- **Emotions**: `serene`, `happy`, `determined`, `curious`, `worried`, `tense`, `furious`, `melancholic`, `nostalgic`, `admiring`. **Axes** (0-100): `idealism` (cynical <-> idealist), `concreteness` (dreamer <-> pragmatic), `optimism` (pessimist <-> optimist), `altruism`, `stoicism`, `ambition`, `spirituality`, `patriotism`, `curiosity`, `vengefulness`.
- With the emotion module off, lines conditioned on an emotion never come out: the rest of the event must still read well without them.

### Monologues

A **monologue** is two or three whole phrases said one after the other as one intervention, by the narrator or the inner voice only ([ADR 0032](docs/adr/0032-monologues-of-whole-phrases-and-composite-situations.md); format in [PACK_FORMAT.md](AzerothUnspoken/PACK_FORMAT.md#monologues-kind-parts-order-chainable); examples in [`Data/RegistryMonologues.lua`](AzerothUnspoken/Data/RegistryMonologues.lua)). It is a train of thought, not a paragraph.

- **Whole phrases, written to follow each other.** Each part is a phrase that makes sense alone, with its own variants (`chainable = "only"` if it is never said alone, `true` if it is also a good line by itself). The engine never cuts, fills or glues words: if two parts only work with a connective in between, the connective belongs in the second part.
- **Every combination must read well.** With two variants per part a three-part monologue has eight readings: read them all, in both languages. A variant that only follows one variant of the part before is a bug. With `order = "free"` the parts after the first also change places: use it only when they are parallel images (three things seen at night), never for a sequence.
- **A shape: open, turn, land.** The first part sets the moment (a gesture, a sensation), the middle one turns it (a memory, a detail, a doubt), the last one lands it (a decision, an image, a dry joke). Each part short: at most 160 bytes, the whole at most 380.
- **The narrator's first part is an emote** (it follows the character's name: "pauses where the road crests"); the next ones are whole sentences in the form `say`, with no name and a capital letter ("Every hill hides another."). The inner voice is `say` throughout.
- **One theme.** Every part has the monologue's theme or one of its motifs (the validator checks it), and a near register. Vary the images across parts: three parts about the same road are one part said three times.
- **Quiet moments only.** Thoughts (`muse`), arriving somewhere, an inn, after a level or a resurrection. Never in combat. They are rarer than single lines by design: write a few good ones rather than many.
- **Italian**: the gender forms (`{g:seduto|seduta}`) go in the part where the speaker's gender shows, as in any line.

### Composite situations

A **composite situation** is two things that happen together and that one line tells better than either alone: a victory after nearly dying, a level reached right after a death, a return in the rain at dusk ([ADR 0032](docs/adr/0032-monologues-of-whole-phrases-and-composite-situations.md); the situations are data in [`Data/Themes.lua`](AzerothUnspoken/Data/Themes.lua), the lines in [`Data/RegistrySituations.lua`](AzerothUnspoken/Data/RegistrySituations.lua)).

- **The line carries both halves.** "Still standing. I am not entirely sure how." is a victory *and* a close call; "Victory!" is not, and neither is a line about low health. Without the composite line the Director would have said one half: write what only the combination can say.
- **Never name the mechanics.** Not "my health was low", but what a person who nearly fell feels; not "I levelled up after dying", but the price paid.
- **The event is the situation's lead** (`victory` for `close_call`) and the condition is `situation = "close_call"` (or a list, when the same line fits several situations). Such a line never speaks outside its situation, so it may assume the situation is true.
- **Two or three intentions per situation, in different voices** (inner, character, narrator), each with two or three variants. If there is no fitting line the ordinary lines speak, so a situation can start small.
- **A new situation** is a few lines of data: `lead`, the events that must have come before (`with`, all; `withAny`, one of them) within `within` seconds, and optional `when` conditions on the context. Keep the windows honest: 30 seconds is "the same fight", a few minutes is "just after". A situation that needs the weather or the time of day declares it in `when`, and its lines can then name the rain.
- **Memory events** keep their rules: a line for a situation led by `memory_return` still declares its memory condition (`repeatVisit = true`) and, if it is light, `lastVisitBad = false`.

### Literary forms

Inscriptions, solemn formulas, remembered verses, inn rhymes, road songs, proverbs, hymns and laments carry more weight than an ordinary line: a reader takes a verse as something the world itself holds. The validator cannot judge most of what matters here, so these rules are checked in review. They apply the owner's decisions in [issue #130](https://github.com/Finland6738/azeroth-unspoken/issues/130) (**D7** lore sources, **D15** frequency, **D16** public chat, **D17** culture, **D18** prophecies). The first pack written under them is `AzerothUnspoken_Versi` ([issue #115](https://github.com/Finland6738/azeroth-unspoken/issues/115)).

**Setting and lore**

1. **Classic era only.** Write only what a character of the classic game (levels 1-60) can know: its places, peoples, faiths, creatures and objects. Nothing from later expansions. Canonical names are spelled as in the client and used correctly.
2. **Invented lore is always attributed (D7).** Local legends, songs, tales, proverbs and inscriptions may be invented, but every one is carried by a voice: an inscription, a singer, "it is said", "a proverb from the market stalls", "a rhyme told to children". The text says where the words come from ("Worn letters on a fallen lintel: ..."). The narrator never states an invented legend as fact.
3. **No invented proper names and no invented languages.** An invented song has no named author, hero or place. A canonical name needs a reference a reviewer can check (a quest, an in-game book, an NPC's text), written in the `lore_ref` of the piece's record in the archive ([#128](https://github.com/Finland6738/azeroth-unspoken/issues/128)) and in the PR. Never attribute an invented song to a canonical character ("the song Thrall sang"). No words in made-up tongues, and no phrases in the game's own languages.
4. **Prophecies come last (D18).** None for now. When they arrive they are attributed to a voice, never stated as truth, and get a lore review.
5. **Culture is chosen, never deduced (D17).** No race or faction condition decides which songs a character knows. A piece says whose it is in its `origin` (rule 8): `common` (anyone could have heard it), `personal` (the character's own) or `culture:<people>`, matched against the culture the user chooses in the profile ([#124](https://github.com/Finland6738/azeroth-unspoken/issues/124), [ADR 0044](docs/adr/0044-songbook-recall-and-reading-frames-and-the-culture-of-origin.md)), never against the race. The peoples are declared in `literary.cultures` (`human`, `dwarf`, `gnome`, `kaldorei`, `queldorei`, `orc`, `troll`, `tauren`, `forsaken`). A `culture:` piece is never said to a character with no culture chosen, and a piece of another culture only in a voice that is not the character's (`npc`): write a culture's piece in the `inner` voice only for that culture's own people. Most pieces stay `common`, any character could have heard them; address no faith by name in a hymn.

**Voice and frequency**

6. **Never in public chat (D16).** A literary piece is spoken by a private voice only: `inner` (what the character reads, remembers or hums) or `npc` (an NPC sings or recites in an ambient dialogue). Never `narrator` or `character`, which can become chat proposals; no chat excerpt either. `Tests/check_versi.py` checks it for the verses pack.
7. **Rare (D15).** `category = "lore"` on every rule (the engine keeps the category to about one piece every 20-30 minutes at intensity 50 and follows the user's setting **Literary forms**, [ADR 0042](docs/adr/0042-literary-forms-category-pacing-line-breaks-and-long-reading.md)), `combat = false`, a cooldown of three to seven days per piece (`cooldown = 3 * DAY` ... `7 * DAY`), and conditions that make the moment right (first visit, a return with a real memory, a known person, a lost boss fight) rather than a high weight.
8. **Tags.** `lore`, one `genre_*` tag (`genre_inscription`, `genre_formula`, `genre_verse`, `genre_nursery_rhyme`, `genre_inn_rhyme`, `genre_road_song`, `genre_saying`, `genre_proverb`, `genre_hymn`, `genre_lament`) and one `origin_*` tag (`origin_carved`, `origin_sung`, `origin_spoken`, `origin_remembered`), plus `topic:death` or `topic:religion` where the piece touches them, so that a player who avoids the topic never sees it. Do not use a colon in the genre and origin tags: a colon makes an affinity tag.
   - **Metadata ([#119](https://github.com/Finland6738/azeroth-unspoken/issues/119), [ADR 0043](docs/adr/0043-literary-metadata-genre-matrix-interchangeable-stanzas-and-pieces-in-the-archive.md)).** Every piece declares three rule fields, from closed vocabularies (`Data/Themes.lua`, `literary`): `genre`, the form (`verse`, `song`, `formula`, `epigraph`, `prose`, `tale`); `purpose`, what it is for (`remember`, `mourn`, `amuse`, `accompany`, `bless`, `warn`, `advise`, `celebrate`); `origin` (rule 5). The tags of rule 8 stay: they are finer and the topic filter reads them. There is no excerpt: a piece never goes to chat (D16). The validator refuses an unknown value and warns about a piece without its three fields.
   - **The right moment ([#120](https://github.com/Finland6738/azeroth-unspoken/issues/120)).** The validator warns when a piece breaks the genre x situation matrix or names a warning word without its condition; a warning is a question for the review, not a ban. The matrix: `amuse` never in a dark, plagued or cursed place, after a death or a resurrection, or touching `topic:death`; `mourn` never `ironic` or `everyday`; an `epigraph` at a ruin, a sacred place, a monument or a landmark; `accompany` on a journey (`travel`, `journey`). The words: the night (`time` dusk or night), snow (`weather = "snow"` or a snowy place), a return (a memory condition or `memory_return`), faith (`pray`, `topic:religion`, a sacred place). Example: the hymn of the verses pack says "tonight", so it asks `time = { "dusk", "night" }`.

**Writing**

   - **The attribution is a line of its own, and the verses stand without it ([#123](https://github.com/Finland6738/azeroth-unspoken/issues/123)).** A piece heard comes back later as a memory: a recall or reading frame (*A tune I heard somewhere starts up again in my head:*) takes the place of its first line, the attribution, and the verses follow. So the first line says who speaks and ends with a colon, and the verses after it make sense in the character's memory. The validator warns when no recall frame fits the genre and register of a piece (`recallFrame`) and refuses a memory longer than 600 bytes (`recallLength`).

9. **Originality.** Original texts only: no recognizable line, structure or rhythm taken from Tolkien or other fantasy authors, from Blizzard's texts (quests, books, NPC greetings), from hymns, nursery rhymes, scripture or famous poems. Read every piece aloud and ask "does this remind me of something?". If the answer is yes, rewrite it. **Warning phrases**: a match is not forbidden by itself, but the review must justify it.
   - Tolkien: "the road goes ever on", "not all who wander", "all that is gold", "far over the misty", "under the mountain", "one ring", "to rule them / to bind them", "speak, friend", "you shall not pass", "where now the horse", "the man in the moon", "the cat and the fiddle", "Elbereth", "westward over the sea", "the grey havens", "the shadow lies", "in a hole in the ground", "seven stars and seven stones"; a walking song built on the fire, the bed and the road round the corner; an "ubi sunt" catalogue ("where is the horse? where is the rider?").
   - Blizzard and the game's greetings: "Light be with you", "Ishnu-alah", "Throm-ka", "Lok'tar ogar", "Strength and honor", "For the Horde", "For the Alliance", "Victory or death", any sentence of a quest text or an in-game book.
   - Elsewhere: "love is patient, love is kind", "ashes to ashes", "ring a ring o' roses", "once upon a time" as the opening of a legend.
10. **Metre.** Every piece has a metre, checked line by line (syllables and stresses) in the review.
    - English: trochaic tetrameter (seven or eight syllables, "Rumor walks in muddy boots"), iambic tetrameter or pentameter, common metre for hymns (8-6-8-6), dactylic lines for drinking songs.
    - Italian: the traditional metres, counting the synalepha: settenario, ottonario, decasillabo, endecasillabo. Rhyme is welcome, not required; mix metres in one piece only on purpose.
11. **Re-create, do not translate.** English and Italian are two poems with the same intention, register and length, each with its own metre; images and rhymes may differ ("three times the kettle knows where you rest" / "alla terza, anche il boccale sa già come bevi il vino"). English is American English ([#66](https://github.com/Finland6738/azeroth-unspoken/issues/66)).
12. **No placeholders** in songs and formulas (`{player}`, `{zone}`, `{target}`...): a song does not know the name of whoever hums it. The validator refuses one in a `song` or a `formula` (`literaryPlaceholder`).
   - **The same number of verses in both languages** (a validator warning, `verseCount`): the re-creation keeps the shape, even when the words change.
13. **Form.** The attribution on the first line, ending with a colon, then one verse per line (`\n`, [#117](https://github.com/Finland6738/azeroth-unspoken/issues/117)); an empty line (`\n\n`) between two stanzas. The narrator shows the lines one at a time and scrolls a long text ([#126](https://github.com/Finland6738/azeroth-unspoken/issues/126)). A song or a verse stays under 255 bytes in every language; only a tale may reach 600.
14. **Interchangeable stanzas ([#127](https://github.com/Finland6738/azeroth-unspoken/issues/127), the one exception to whole lines, [ADR 0043](docs/adr/0043-literary-metadata-genre-matrix-interchangeable-stanzas-and-pieces-in-the-archive.md)).** A song may have three to six stanzas of which one or two are said with its fixed refrain: `kind = "stanzas"`, `show = 1` or `2`, `genre = "song"`. In each language the first text is the frame: the attribution, `{stanzas}` on a line of its own, then the refrain after an empty line; the other texts are the stanzas, in the order they are sung. The stanzas are written together, as one song: the same metre, rhyme scheme and number of verses; each one makes sense alone and with any other in its order; the Italian has the same stanzas as the English. Never move a stanza to another song or add one from another pack: the validator refuses mismatched verses or metre, a different number of stanzas in a language and any mixing (`stanzaVerses`, `stanzaMetre`, `stanzaLangs`, `stanzaMix`). The walking song of the verses pack (`versi.road.stanzas.01`) is the model.

**Review checklist for a literary piece**

- [ ] Classic era only; canonical names correct, with a checkable reference.
- [ ] Attributed to a voice; nothing invented is stated as fact; no prophecy.
- [ ] No invented name or language; no song credited to a canonical character.
- [ ] `inner` or `npc` only; `category = "lore"`; `combat = false`; cooldown of three to seven days; no race or faction condition.
- [ ] `lore`, `genre_*`, `origin_*` and the `topic:` tags it needs; `genre`, `purpose` and `origin` (never a race).
- [ ] No matrix or warning-word warning, or a reason for it in the PR (`/au validate`, `cli check`).
- [ ] Read aloud in both languages; no warning phrase, or a reason for it; nothing it "reminds you of".
- [ ] Metre counted line by line in both languages; the Italian is a re-creation, not a calque.
- [ ] No placeholders; the attribution, then one verse per line; the same number of verses in both languages; 255 bytes at most (600 for a tale); `/au validate` and the tests pass.
- [ ] A song of stanzas: its frame and refrain, three to six stanzas written together, the same in both languages, none from another song.
- [ ] Its record in the archive (`cli piece`): metre, rhyme scheme, verses; the three review steps done by the reviewer, in order.

### Writing content through the archive

Content can be written, reviewed and measured outside the game with the **authoring archive** ([ADR 0027](docs/adr/0027-sqlite-authoring-archive-and-exporter.md)). It needs only Python 3 (no other package). The game never reads the archive: it reads the pack folders, which the archive writes. Writing directly in the Lua files is still allowed (and is how approved lines are fixed by hand); both ways end in the same folders.

Where a line lives, by state (**one place at a time**): `approved` in the pack folders; `draft`, `review` and `retired` (and an approved line waiting for `export`) in `authoring/*.csv`, text that diffs row by row. The SQLite file (`build/authoring.sqlite`) is generated and ignored by git.

**Review states** (decision D6): `draft -> review -> approved -> retired`. One person curates and approves; drafts come from AI sessions. **An AI session writes drafts only: it never approves, retires or exports.**

1. **Write drafts** as JSON Lines, one intention per line (an AI session produces exactly this; a line starting with `#` is a comment):

   ```json
   {"id": "zone.felwood.02", "pack": "kalimdor_exploration", "event": "zone", "speaker": "inner", "styles": ["intimate"], "depth": ["natural", "literary"], "tags": ["melancholy", "topic:demons"], "theme": "nature", "motifs": ["leaf"], "weight": 1, "conditions": {"zone": "Felwood"}, "author": "ai-draft-1", "texts": {"enUS": ["{zone}. The leaves keep their color, and that is the worst of it.", {"text": "Green is not always a good sign.", "depth": "natural"}], "itIT": ["{zone}. Le foglie conservano il colore, ed è la cosa peggiore."]}}
   ```

   Fields: `id` (new, unique), `pack` (an existing pack id, which also decides the region and the files), `event` (one or a list), `speaker` (`narrator`, `inner`, `character`, `npc`), `styles` (registers), `depth`, `tags`, `theme` and `motifs` (see [Themes and motifs](#themes-and-motifs)), `tier` (rarely), `weight`, `cooldown`, for a monologue `kind` (`"monologue"`), `parts` and `order` and for its parts `chainable` (see [Monologues](#monologues); a monologue has no `texts`), `conditions` (a table of the conditions of [PACK_FORMAT.md](AzerothUnspoken/PACK_FORMAT.md); no code), `texts` (per language, a string or `{"text": ..., "depth": ...}`), `author`, and for invented legends `invented_lore` and `attribution` (who says it: "it is said", the singer, the inscription). A literary piece adds `genre`, `purpose`, `origin`, for a song of stanzas `kind` (`"stanzas"`) and `show` (its `texts`: the frame first, then the stanzas), and may add `piece`, the fields of its editorial record: `meter`, `rhyme_scheme`, `lines`, `stanzas`, `refrain`, `singable`, `lore_ref`, `note` (see [Literary forms](#literary-forms)).
2. `python tools/archive/cli.py drafts new.jsonl` adds them as drafts (a line that is not valid is refused with the reason, the others are kept) and writes `authoring/`. Then `list`, `search --event zone --tag "topic:*" --region kalimdor --text felwood`, `show ID` and `stats` to look around.
3. **Review:** `submit ID` (to `review`: needs a text in every language of the pack), `reject ID --note "why"` (back to `draft`), `approve ID` (needs the same, and refuses invented lore in a narrator line without an attribution: **no invented legend without a voice**, decision D7), `retire ID --note "why"`, `restore ID`. Each change is a row in `authoring/reviews.csv` and `authoring/changelog.csv`; pass `--author NAME` (or set `AU_ARCHIVE_AUTHOR`).

   **A literary piece has an editorial record** (`authoring/pieces.csv`, [#128](https://github.com/Finland6738/azeroth-unspoken/issues/128)): its metre, rhyme scheme, verses, stanzas, refrain, lore reference and three review steps, done in order by the reviewer: `python tools/archive/cli.py piece ID --metre ok` (metre and language), then `--lore ok` (or `--lore none` when it names no lore), then `--originality ok` (no warning phrase, nothing it reminds you of). The same command sets the fields (`--meter`, `--rhyme`, `--lines`, `--stanzas`, `--refrain`, `--singable`, `--lore-ref`, `--note`); each change is a changelog row. `approve` refuses a piece whose steps are not done. **An AI session fills the fields of a record, never a step.** `search --genre song --purpose accompany` finds pieces; `show ID` prints the record and the piece's warnings.
4. **Publish:** `python tools/archive/cli.py export` writes the approved lines into the pack folders (appended to the rules file of their pack and to the texts file of each language, in the canonical style; a retired line leaves them) and takes them out of `authoring/`. `python tools/archive/cli.py check` proves that importing the folders and exporting them again changes nothing. Both print the warnings of the literary pieces (the matrix, the warning words, the warning phrases, the verses across languages, a missing record, an approved piece whose review is not complete): they never fail. The verses pack is written this way too: `AzerothUnspoken_Versi/Registry.lua` and its `Texts_*.lua` are archive files (its `lore_test` twins are made by `Twins.lua`).
5. Update the counts the tests and the README report (see [section 6](#6-tests)), run the tests, and open the PR with the changed folders and `authoring/` together.
6. **`python tools/archive/cli.py report`** prints the coverage and gap report: intentions (the unit counted) and texts per region, voice, depth and register, the event x context cells under *k* intentions, and the repetition proxies. Thresholds are in `tools/archive/thresholds.json` and are only reported, never blocking; the CI job `Content coverage` runs it on every change to the content and keeps it as a job summary and an artifact.

   **What to write next** ([ADR 0050](docs/adr/0050-need-model-near-duplicates-and-content-waves.md)): `python tools/archive/cli.py need` prints the need of the content (the texts each event x context pool needs so that no text repeats in 400 hours of a character's life, and in 40) and the gap; `need --write` refreshes [docs/content/NEED.md](docs/content/NEED.md), `need.json` and the table of [docs/content/WAVES.md](docs/content/WAVES.md), which also says how to run a content wave; `need --wave W01` lists the pools of a wave and their conditions. **No duplicates:** `cli check` fails on an exact duplicate (the same words in one language) and warns of near duplicates (word 3-grams with a Jaccard of at least 0.5) and over-used openings and closings; `python tools/archive/cli.py dups --state draft` lists those that involve your drafts, and a wave adds none. `cli sample --by AUTHOR --out sheet.md` draws the owner's review sheet (about 2%, every literary piece).

7. **The lines of a Story Arc and of an NPC Alive dialogue are intentions like any other** (#143): packs `base_arcs` and `base_dialogues`, with the events `arc_open`, `arc_step`, `arc_resolve` (condition `arc = { id, state, choice }`) and `npcd_<role>_<node>` (voice `npc`). Draft them as above; `python tools/archive/cli.py search --pack base_dialogues --event npcd_innkeeper_open` shows what a node can already say.
8. **The arcs and the dialogue scripts themselves** (states, steps and journal texts; nodes and replies) are data in the folders (`Data/Arcs.lua`, `Data/Dialogues.lua`, `Texts/General/Arcs.lua` of each language) and are edited there by hand, as literal tables (see [PACK_FORMAT.md](AzerothUnspoken/PACK_FORMAT.md): no helper function builds them). `python tools/archive/cli.py arcs [ID]` and `scripts [KEY]` list and show them, and `check` validates them: unreachable states and nodes, dangling transitions and replies, missing languages, and replies that put words in the player's mouth (a feeling, a trait, a decision or a promise: neutral questions and actions only, unless the reply declares `editable = true`).

The quality rules of this section and the review checklist for literary forms apply to drafts exactly as to hand-written lines.

## 4. Writing a pack

A pack is a separate addon that adds phrases, frames, vocabulary, translations, languages or events, without touching the engine.

1. Copy `AzerothUnspoken_Example` into a new folder (for example `AzerothUnspoken_Nani`).
2. Rename the `.toc` file to the same name as the folder and leave `## Dependencies: AzerothUnspoken`.
3. Write the rules and the texts with `AzerothUnspoken:RegisterPack({ id = "nani", name = "…", languages = { "itIT", "enUS" }, registry = { … }, texts = { itIT = { … }, enUS = { … } } })`. The pack `id` is unique. In a separate addon always call `AzerothUnspoken:` (the `NS` on the first line of the file is the namespace of your pack).
4. Check with `/au validate nani` (duplicate ids, missing languages, placeholders, conditions, lengths, tags) and try it in the client with `/au packs`, `/au stats` and `/au test <event>`.

Besides phrases, a pack can add events, registers, conditions, places, NPCs, **ambient dialogues** and **story arcs**. For scripts use a new key (`npc:<npcID>` with `extends`): an already existing key **replaces** the base script ([#69](https://github.com/Finland6738/azeroth-unspoken/issues/69)).

The complete guide is [AzerothUnspoken/PACK_FORMAT.md](AzerothUnspoken/PACK_FORMAT.md); if you write or change an example, mark it `<!-- test -->` (or `<!-- test: error -->` for an example that is expected to fail) and `Tests/check_docs.py` loads it as an external pack. A pack must follow the same quality rules as above and must not use the network or send data ([ADR 0002](docs/adr/0002-fully-offline-no-ai.md)).

**Romance 18+.** Texts for the tone *Explicit* of active romance go only in the optional pack `AzerothUnspoken_Romance18`, through `AzerothUnspoken.Romance:Register18`: adults only, consent always, nothing about a minor. Its format, its rules and how to test it offline are in [AzerothUnspoken_Romance18/README.md](AzerothUnspoken_Romance18/README.md). The samples this project writes are few and never graphic.

### Making a release

There is no release workflow: a release is made by hand from its tag. `python -I tools/package_release.py v<version>` builds two zips in `build/`:

- `AzerothUnspoken-<version>.zip`: every addon folder except the 18+ pack. Attach it to the GitHub release and upload it to CurseForge.
- `AzerothUnspoken_Romance18-<version>.zip`: the 18+ pack alone (any folder whose `.toc` has `## X-AzerothUnspoken-Romance:`). Attach it to the **GitHub release only**, with a line in the release notes saying it is optional and for adults; **never** upload it to CurseForge, and do not mention it in the CurseForge description. `Tests/check_package.py` proves the first zip never holds it.

Both zips carry `LICENSE`, `LICENSE-CONTENT.md` and `LICENSING.md`, taken from the commit and added to `AzerothUnspoken/` in the main zip and to the pack's folder in the 18+ zip; the build stops if one is missing. Do not release a zip made any other way (`git archive` alone leaves the licence texts out). `Tests/check_package.py` builds both zips from `HEAD` and checks the files are inside.

## 5. Changing the code

1. **Work on an issue** or open one. For big changes, talk about it first.
2. **Respect the architecture**: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md), section "For those writing a new system inside the addon".
3. **Every client API goes through Compat** and must **degrade gracefully** if it is missing or limited ([ADR 0005](docs/adr/0005-compat-secret-values-and-defensive-events.md)). Before using a new function or event, **check it in the Forever API dump** ([ADR 0010](docs/adr/0010-forever-api-dump-as-reference.md)).
4. **No decision based on secret values** and no use of the combat log.
5. **To speak, go through the Director** (if it is spontaneous) **and through the Chat Gateway** (always). No chat sending from timers or from events.
6. **New saved data**: defaults in `Config.defaults` or `Config.characterDefaults`, rules in `Config.rules`, a **migration** in `Config.migrations` (and `SCHEMA_VERSION` +1) when the shape changes, an **internal version** of the module if the data is complex, `Sanitize` for damaged data, read-only for data from a newer version, and the tests ([ADR 0006](docs/adr/0006-savedvariables-and-schema-versions.md)). Never chat contents.
   To influence the weight, the rhythm or the registers without touching the Director use the **hooks** (`SetWeightHook`, `SetRhythm`, `SetEventGuard`, `RegisterTab`…): see "How the systems hook into the engine" in [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).
6b. **Third-party code lives in `AzerothUnspoken/Libs/`** and is never edited there: `tools/fetch_libs.py` pins each file by tag and SHA-256 and `--check` verifies it ([docs/third-party.md](docs/third-party.md), [ADR 0069](docs/adr/0069-the-port-to-azeroth-lib-takes-jobs-and-store-only.md)). Do not copy code from another addon when `azeroth-lib` or the kit already has it ([ADR 0068](docs/adr/0068-shared-code-comes-from-azeroth-lib-and-the-kit.md)).
6c. **The kit is fetched, never committed**: `azeroth-kit` is named in `.pkgmeta` at a tag, and `python -I -X utf8 tools/kit.py fetch` puts it in `vendor/`, which git ignores (Python 3.11 or later). The game does not load it yet ([ADR 0071](docs/adr/0071-the-kit-enters-fetched-beside-the-addon-not-loaded-not-shipped.md), [the plan](docs/roadmap-kit.md)). `tools/kit.py` is a copy of the kit's file and is never edited here; `.pkgmeta` is not how the package is made.
7. **Do not modify the files that another step is touching** (see the roadmap): if in doubt, open an issue.
8. **Features that need the real client**: if you add behaviors to be verified in game, update [docs/G1_checklist.md](docs/G1_checklist.md) (in Italian) and state in the PR what you could not verify.
9. **Update the documentation** in the same PR: `README.md` (English) **and** `README.it.md` (Italian) (commands, numbers, privacy, status), `PACK_FORMAT.md` if the pack API changes, `docs/ARCHITECTURE.md` and an ADR if the decision is new (and the ADR index), and the [CHANGELOG](CHANGELOG.md) in the "Unreleased" section, **in the group of your step** (not at the bottom). **Also update the wiki pages in `docs/wiki/`** for any user-visible change (commands, settings, defaults, behavior, privacy, troubleshooting): they are the player's manual and the only source of the GitHub wiki. The `Docs rule` check enforces the CHANGELOG and docs part (section 8).

## 6. Tests

The tests run outside the game with lupa (Lua 5.1) and a simulated client ([ADR 0007](docs/adr/0007-offline-tests-with-lupa-and-mock.md)). From the project root:

```bash
python -m venv .venv
.venv/Scripts/python -m pip install lupa
.venv/Scripts/python -I -X utf8 Tests/run_tests.py AzerothUnspoken
```

(On Linux and macOS: `.venv/bin/python`.) The command exits with code 1 if a check fails. **Every check you run must pass before a PR.**

The whole suite takes from one to two and a half hours (the content counts, the validator, the benchmarks, the archive). While you work, run the **fast suite** (#397): `Tests/run_fast.py` is every Lua test file that does not read the content database, plus the API, documentation, link, wiki, locale, theme, mockup, privacy, workflow, packaging, consistency and layer checks, in minutes.

```bash
.venv/Scripts/python -I -X utf8 Tests/run_fast.py AzerothUnspoken
```

**No workflow runs the tests** (owner, 2026-12-26): GitHub runs neither suite, on a push or on a pull request, so your local run is the only proof. Say in the PR which tests or suite you ran, on which commit, and the result.

**The two suites are the owner's choice** (owner, 2026-12-31): the maintainer's sessions run the checks and the test files their change touches, then ask the owner once whether to run the whole suite, the fast one or neither. They go on without waiting: no answer means neither. They never start `run_tests.py` or `run_fast.py` without a yes.

To run one Lua test file while you write it, call `harness.run_lua_test("TestBard")` from a small script that imports `Tests/harness.py`.

How to add tests:

- A file `Tests/TestName.lua` receives `NS` as an argument (`local NS = ...`) and uses `T.run("description", function() … end)`, `T.eq(value, expected, "message")` and `T.ok(condition, "message")`. Each file runs in a **fresh runtime**.
- **Register the file** in the list `LUA_TESTS` of `Tests/harness.py` (the tuple with `TestCompat`, `TestConfig`…; `run_tests.py` and `run_fast.py` both read it). A file that reads the whole content database goes in `CONTENT_LUA_TESTS` too, which keeps it out of the fast suite; a file that must run on a client in another language is listed in `CLIENT_LOCALES` (the mock client then answers `GetLocale` with it, #484).
- If you use a new client API, add it to the mock `Tests/MockWoWAPI.lua`, and also test the "missing API" and "secret value" cases (`MakeSecret()`).
- `Tests/check_api.py` compares the functions and events used with the Forever API dump (it is skipped with a warning if the dump is not there); declare new event sources with **literal strings**, otherwise it does not see them. Since #165 it also reads the events in a `*_EVENTS` table, in `event = "NAME"` fields and in `event == "NAME"` comparisons, `_G.X` and the frame names of a `*_FRAMES` table, every string shaped like an API path (`"C_Map.GetMapInfo"`), the methods called as `pcall(frame.Method, frame)` and the font names written as strings; it scans every `AzerothUnspoken*` folder. A FrameXML frame or font goes into `FRAMES` or `FONTS` with the reason it is safe. `run_tests.py` runs it on a file of typos made on purpose, one per kind of use, and expects each to be reported.
- `Tests/check_locale.py` (UI-ECO UI-2) is the "no text written in code" rule: a visible string in `AzerothUnspoken/UI/*.lua` and `UI/Widgets/*.lua` must be a locale key (`NS:L("key")`, with the text in `AzerothUnspoken/Data/enUS` **and** in `Interface/` of every other language folder, `AzerothUnspoken_itIT/Interface`; ADR 0063). It also compares the `ui` tables of every language with English, and the key binding names of each language folder (`Interface/Bindings.lua`) with the core's. A line with no text to translate (a command format, a developer diagnostic) is marked `-- nolocale: the reason`.
- **The look (UI-ECO UI-3).** A window is made with `W.Window` and its controls with the widgets of `UI/Widgets.lua` and `UI/Widgets/*.lua` (the API is in [docs/specs/ui-style.md](docs/specs/ui-style.md)); a colour is a token of `UI/Theme.lua` (`Theme.Tint`, `Fill`, `Text`, or `W.Hex(token)` for a word inside a line), never an RGB value, so both themes stay readable and recolour without `/reload`. `Tests/TestLayout.lua` checks the contrast of every pair of text and surface the widgets draw, in Nebula and in Aurora: a new pair goes there. `Tests/TestWidgets.lua` holds the widget tests.
- `Tests/check_docs.py` loads the examples of the pack guide as external packs and checks that **all the relative links** of the Markdown files exist (anchors included). A broken link makes the tests fail. Since #162 it also checks that every `/au` command quoted in the README, the pack guide, `CONTRIBUTING.md` and `docs/` exists, with words its keyword table accepts and no old Italian word (a line that talks about Italian words may quote one as an example); that a link labelled "ADR NNNN" points to ADR NNNN; that every ADR is in the index with its own title; and that the README lists the modules of the Settings window. `CHANGELOG.md`, `ROADMAP.md` and `docs/design/` are logs and keep the old names. Each of these checks is tested on a bad example at the end of the script.
- **Errors and warnings.** A validator error (`/au validate`) is a broken rule; a warning (`itAgreement`, `itAgreementOther`, `weatherWord`, `timeWord`, `visitWord`, `badVisitDeath`...) is a heuristic that reads words. The offline tests still ask for **no warnings** on the base packs: fix the line, or the condition, rather than the word list. The script checks (`check_api.py`, `check_docs.py`) fail on what they find; their lists of reasons (`OBJECTS`, `FRAMES`, `FONTS`, the Italian deny list of `TestCommands.lua`) are where an exception is written down.
- **Two versions, the same behaviour** (CODE-1). A change that must not change anything (code moved, a file split) is proved with `Tests/compare_versions.py main .`: it plays the same sessions on both versions, with the same seed, clock and client, and compares the lines said and proposed, what is printed, the words and the icons on the windows, the saved files, the errors and the folders loaded. Exit code 0 is "the same"; otherwise it shows the first differences of each session, with the move that made them. `--only friends,foes` plays some sessions (`--list` says what each one touches), `--seeds 3 --long` is the longer mode, `--coverage .` lists the functions never entered and counts the conditions that were both true and false (`--conditions` shows the others, one by one): look there before moving a piece of code, because a function entered is not a case tried. A new thing to compare is a move in `Tests/compare_sessions.lua`; what depends on the simulated client is only in `Tests/compare_client.lua`.
- **The layers** (CODE-1). `Tests/check_layers.py`, in both suites, counts the uses of a folder above, the windows redrawn by a system, the largest files and functions and the copied helpers. Today's numbers are in `Tests/layer_exceptions.json` and only go down: more is a failure; fewer asks you to write the lower number in the same PR, and `--lower` does it. Raise one by hand only with the reason in the PR.
- **A name in a line picked at random**: do not look for it in the one line that came out, because a good line may leave it out. `T.names(NS, event, "{other}", "Grimtusk", scene, what)` plays the scene and checks every line that could have come out there.
- The counts of phrases and packs are in `Tests/run_tests.py` and in `Tests/TestContent.lua`: if you add content, update them and report the numbers in the README and in the CHANGELOG.
- `Tests/check_archive.py` tests the authoring archive (`tools/archive/`): importing the pack folders and exporting them again must give an **empty diff**, the review flow, the overlay and the coverage report; it runs inside `run_tests.py`. If you change a data file, keep it a literal table (see [PACK_FORMAT.md](AzerothUnspoken/PACK_FORMAT.md)) so that the archive can still read it: since #143 that includes the rules and the structures of the Story Arcs and NPC Alive, and the test also runs the Lua of those files (lupa) and compares what the game registers with what the archive holds.
- `Tests/bench_m2.py` plays a simulated 3-hour session through the real Director and reports the M2 repetition metrics (same theme twice in a row, the share of the frames "says"/"murmurs", repeated content words, voices, categories, pick time); `run_tests.py` runs it and checks the targets of R3. `--r1` measures the same data with the selection of R1 (`Engine.R1_COMPAT`); `Tests/trace_picks.py --r1` prints a seeded trace to compare two versions of the engine. A change to the selection or the frames shows up there first. `Tests/bench_trial.py` plays the trial slice of #102 (three characters, two 90-minute sessions each, through the client's own events; `--long H` for a long run) and reports the texts repeated within a session, the first exact repetition and the share of the regional lines: measure a new place with it.
- `Tests/bench_pool.py` (C0j, ADR 0057) grows the generic and situation pools of the large events of the M2 session to 4 and 16 times their rules (`SYNTH_POOL_SOURCE` in `Tests/SyntheticArchive.lua`) and plays the session on them, counting every pick: the cost of a pick must not follow the size of a pool. `run_tests.py` runs factors 1 and 16 and fails above the ratios of `Tests/perf_baseline.json`. A content wave that trips it has found an engine problem, not a content one.
- `Tests/check_consistency.py` (#484, #399) keeps what the repository says about itself true: every `.toc`, the latest release of the CHANGELOG and its introduction, both READMEs and the wiki footer name the same version; the intentions, the variants per language and the voices the READMEs quote are the validator's own numbers; and every `Tests/fixtures/saved-<version>.lua` (SavedVariables written by that release itself, made with `Tests/make_saved_fixture.py` from an unzipped tag) loads into today's addon without an error, reaches today's versions of the saved data and loads again unchanged. **When you change a number or a version in a document, this is the check that tells you which ones to change too; after a release, make a fixture of it** (ADR 0006).
- `tools/kit.py check` (ADR 0071) says whether the fetched kit is the one of the tag, untouched, and `tools/kit.py` its own copy. Run it before every pull request, after `tools/kit.py fetch`. It is not in the two suites, which need no network. `Tests/check_package.py` keeps the kit out of the zips and of every `.toc`.
- `Tests/check_privacy.py` scans every tracked text file for email addresses (only GitHub noreply ones are allowed) and personal paths; `Tests/check_rules.py` tests the docs rule and the workflows (actions pinned to a commit, permissions declared). Both run inside `run_tests.py`.
- **CI runs the same command** on every PR and on `main` ([section 8](#8-git-issues-and-pull-requests)): the Forever API dump is cloned into the runner only, so `check_api.py` is not skipped there. Locally, `AU_REQUIRE_API=1` makes a missing dump a failure too.
- An offline test **does not prove the client**: state in the PR what remains to be verified in game ([G1](docs/G1_checklist.md)).

## 7. Lua and EmmyLua style

The Lua code is for **Lua 5.1**, like the client. Follow the style of the existing code:

- **Indentation with tabs**; **LF** line endings ([ADR 0008](docs/adr/0008-lf-line-endings.md)); files in UTF-8 without BOM.
- **Comments**: the existing ones are in Italian and may stay as they are (see [Language](#language)); new ones may be in English or in Italian like the surrounding code. Keep them short, explaining the *why* more than the *what*.
- Every file starts with `local ADDON, NS = ...` and **does not create global variables** beyond the declared ones (SavedVariables, `SLASH_*`, `BINDING_*`, key functions, the public API `AzerothUnspoken`). **Every new global must be added to `diagnostics.globals` in `.luarc.json`.**
- Modules register with `NS:RegisterModule("name")` and initialize in `OnInit`.
- Errors are isolated with `NS.Diagnostics:Guard(...)`; client APIs are called with `Compat.Query`/`SafeCall`.
- **Do not use `%s`, `%l`, `%a` or `%w`** in patterns applied to UTF-8 text: with some locale settings they break accented letters. Use explicit classes (for example `[ \t\r\n]`).
- In `.toc` files paths use the backslash (`Core\Compat.lua`).
- Do not duplicate the WoW APIs in the project: the language server plugin provides them.

**EmmyLua.** Annotate public APIs, modules and data structures (context, phrase, configuration, relationship) with `---@class`, `---@field`, `---@param`, `---@return`, so that the IDE completes and checks types. Recommended environment: JetBrains WebStorm with the **EmmyLua** and **WoW Lua Language Server** plugins; `.luarc.json` sets Lua 5.1, the globals and the folders to ignore. For the Forever API definitions you need a clone of the dump next to the project (see [docs/REFERENCES.md](docs/REFERENCES.md)).

**Python.** The tools in `Tests/` are Python 3, run with `-I -X utf8`.

## 8. Git, issues and pull requests

The full flow is in [ADR 0009](docs/adr/0009-git-flow-branch-pr-squash.md). In short:

1. **Branch** started from an up-to-date `main`: `step/sN-name` for steps, `docs/…` or `fix/…` for the rest.
2. **Small commits, with messages in English** that say what and why.
3. **Passing tests** of what you changed before opening the PR; a whole suite only when the owner says yes ([section 6](#6-tests)).
   **Every step or fix PR updates, in the same PR: `CHANGELOG.md`, the affected docs and the affected wiki pages in `docs/wiki/`** ([section 5, point 9](#5-changing-the-code)). The PR template has the checklist.
4. **Pull request to `main`**, with a title and description (in English) that summarize the change and **what has not been verified** (in particular everything that needs the real client).
5. If it resolves an issue, write `Closes #N` in the description.
6. **`Docs rule` must be green before merging** and the tests must have passed on your machine, then **squash merge**, with deletion of the branch (`gh pr merge --squash --delete-branch`). The checks are:
   - **the tests**, run locally ([section 6](#6-tests)): those of what you changed, with the docs, wiki and privacy checks and `tools/kit.py check`, and a whole suite when the owner says yes. No workflow runs them;
   - **`Docs rule`**: a PR that changes `AzerothUnspoken/` or any other `AzerothUnspoken_*` folder (example, verses, language and regional packs) must also change `CHANGELOG.md` **and** at least one of `docs/` (wiki included), `README.md`, `README.it.md`, `AzerothUnspoken/PACK_FORMAT.md`. For a pure refactor or tests only, the owner or the session adds the label **`no-docs-needed`** and the check runs again.
   `main` is protected: `Docs rule` is required (administrators included), no reviews are required, no force push, no deletion. Never merge with a check that has already failed, local or on GitHub, and never disable a check on your own ([ADR 0022](docs/adr/0022-automatic-rules-ci-docs-check-and-wiki-sync.md)).
7. **Never** `--force` on `main`, never rewrite published history, never skip hooks.
8. If `main` changes while you work: update your branch, resolve the conflicts, repeat the tests.

Text files have **LF line endings**: `.gitattributes` enforces it.

**The wiki is never edited on GitHub.** The GitHub wiki is a mirror of `docs/wiki/`: after a merge to `main` that changes `docs/wiki/`, the workflow `Wiki sync` publishes it with `tools/sync_wiki.py` (as `github-actions[bot]`), and anything edited in the browser is overwritten. To change the manual, edit `docs/wiki/` in a pull request. A manual run is possible from Actions > Wiki sync > Run workflow.

## 9. What is not accepted

- Any **network access**, telemetry or external dependency at runtime.
- **Execution of code received** from other players (`loadstring` and the like).
- Code that **bypasses the player's action** to write to chat, or that tries to bypass protected functions, secure actions or the client's restriction system.
- **Saving chat contents** or personal data of other players without an explicit choice by the user.
- **Copying** texts from the game or from other projects, or **files from repositories without a declared license** (like the Atraeau/WoW-Addons dump: it is consulted, not copied).
- Phrases that violate the quality rules in section 3.
- Changes that break the tests or that mix several steps.

Thanks for the help.

## Licensing of contributions

By opening a pull request you confirm that you wrote what you submit, or have the right to submit it, and that it copies
nothing from the game or from other projects without a compatible licence. You keep the copyright of your work, and you
agree that:

- **code** you contribute is licensed under **GPL-3.0-or-later**, with the additional permission for phrase packs in
  [LICENSING.md](LICENSING.md);
- **documentation** you contribute is licensed under **CC BY 4.0**;
- for **phrases, translations and narrative data** (the folders listed in [LICENSE-CONTENT.md](LICENSE-CONTENT.md)),
  you grant the project owner a perpetual, worldwide, non-exclusive, royalty-free and irrevocable licence to use, change,
  distribute and sublicense your contribution as part of Azeroth Unspoken, and to change the licence under which the
  project's content is distributed;
- your contribution to the **example pack** or to `PACK_FORMAT.md` is licensed under **MIT**.

If you cannot accept these terms, say so in the pull request before it is merged.

**The agreement is given in two ways.** Tick the required checkbox of the pull request template ("I have read and agree to
the Licensing of contributions"), and, if you are an external contributor, **sign off every commit** with
`git commit -s`, which adds a `Signed-off-by: Your Name <email>` line. The sign-off means you certify the
[Developer Certificate of Origin 1.1](https://developercertificate.org/): you wrote the contribution or have the right
to submit it under the licences above. The name and email of the sign-off appear in the public history, so use a
GitHub noreply address if you prefer. A CI job warns (it never blocks) when the commits of an external pull request
lack a sign-off. Commits by the project owner and the owner's automated sessions are the owner's own work and need none.
