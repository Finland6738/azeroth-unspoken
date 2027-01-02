# Azeroth Unspoken Architecture

This document describes how the addon is built **today, on `main`** (version 0.3.9, see [the CHANGELOG](../CHANGELOG.md)), and where the things the [roadmap](../ROADMAP.md) plans will plug in. The parts that are not there yet are marked as *planned*. For the reasons behind the choices see the [ADRs](adr/README.md); for the product specification, the [GDD](Immersion_Director_GDD_v1.0.md) (in Italian; §11 is the Lua architecture).

## Contents

1. [Overview](#1-overview)
2. [Modules and responsibilities](#2-modules-and-responsibilities)
3. [Flow of an event](#3-flow-of-an-event)
4. [How a line is chosen](#4-how-a-line-is-chosen)
5. [The Chat Gateway](#5-the-chat-gateway)
6. [Data and SavedVariables](#6-data-and-savedvariables)
7. [Extension points](#7-extension-points)
8. [What is planned and not there yet](#8-what-is-planned-and-not-there-yet)
9. [Known limits](#9-known-limits)

## 1. Overview

The addon is a chain: the **client** emits an event, a **bus** translates it into a uniform format, the **Director** decides whether it is the moment to speak, the **engine** picks a whole line from the pack **database**, the **Chat Gateway** decides where it may go, and the **private narrator** shows it. Every client API goes through **Compat**, which says what is available, missing or restricted.

```mermaid
flowchart LR
    subgraph Client["WoW Forever client"]
        EV["Game events"]
        API["Client APIs"]
        CHAT["Chat (SendChatMessage)"]
    end

    subgraph Core["Core/"]
        COMPAT["Compat<br/>capabilities and secret values"]
        BUS["EventBus<br/>normalized envelopes"]
        CFG["Config<br/>SavedVariables and schema"]
        CTX["ContextResolver<br/>game context"]
        DIAG["Diagnostics<br/>errors and /au debug"]
    end

    subgraph Sys["Systems/"]
        TRG["Triggers<br/>event → narrative event"]
        DIR["Director<br/>candidates and arbitration"]
    end

    subgraph Eng["Engine/ (no texts)"]
        REG["PhraseRegistry"]
        RULE["RuleEngine<br/>when"]
        ND["NarrativeDirector + Pacing<br/>gate, priority, budget"]
        SEL["WeightedSelector<br/>W = B×C×P×N×S×R×E"]
        STY["StyleResolver<br/>registers"]
        TPL["TemplateRenderer"]
    end

    subgraph Out["Integration/ and UI/"]
        GW["ChatGateway<br/>modes and sending"]
        NAR["NarratorFrame<br/>private narrator"]
        TRP["TotalRP3<br/>optional adapter"]
        UI["Settings, Wizard,<br/>Commands, Button"]
    end

    DATA[("Data/ and packs<br/>lines, frames, vocabulary")]

    EV --> COMPAT --> BUS --> TRG --> DIR
    DIR --> ND
    DIR --> CTX
    DIR --> GW
    API --> COMPAT
    CTX --> TRP
    GW --> SEL
    SEL --> RULE
    SEL --> STY
    SEL --> TPL
    REG --> SEL
    DATA --> REG
    GW --> NAR
    GW --> CHAT
    UI --> GW
    UI --> CFG
    DIAG -. observes .-> BUS
    DIAG -. observes .-> COMPAT
```

Principles that underpin everything else:

- **The engine contains no texts** ([ADR 0001](adr/0001-engine-and-narrative-database-separated.md)).
- **No network** ([ADR 0002](adr/0002-fully-offline-no-ai.md)).
- **Nothing in chat without a player action** ([ADR 0003](adr/0003-private-narrator-and-chat-gateway.md)).
- **If a client function is missing, that function is switched off, not the addon** ([ADR 0005](adr/0005-compat-secret-values-and-defensive-events.md)).
- **An error in one module does not stop the others** ([ADR 0014](adr/0014-normalized-event-bus-and-isolated-modules.md)).

## 2. Modules and responsibilities

Files are loaded in the order of the `.toc` (`AzerothUnspoken/AzerothUnspoken.toc`). Every file receives `ADDON, NS = ...`: `NS` is the addon's namespace, also exposed as the global `AzerothUnspoken`.

| Folder / file | Responsibility |
|---|---|
| **`Libs/`** | third-party code, listed first in the `.toc` and never edited here ([ADR 0069](adr/0069-the-port-to-azeroth-lib-takes-jobs-and-store-only.md), [third-party.md](third-party.md)): LibStub, and *Jobs* of `azeroth-lib`, which runs the work spread over frames of `Core/Packs.lua`, and *Store*, which opens and migrates the saved data for `Core/Config.lua` |
| **`Core/Bootstrap.lua`** | the `NS` namespace; `NS.Lower`/`NS.Upper` (UTF-8-safe lowercase and uppercase, to be used instead of `string.lower`/`upper`); languages (`RegisterLanguage`, `NS:L`, `NS:Lang`); `NS:Print`; the module registry (`NS:RegisterModule`); on `ADDON_LOADED` it runs `NS:Initialize`: `Config:Load`, `Compat:Probe`, `EventBus:Start`, then the `OnInit` of every module, each isolated by `Diagnostics:Guard`; key binding names. |
| **`Core/Util.lua`** | `NS.Util`: the small helpers that several files used to copy (CODE-2). `IsNumber` (a finite number), `Clamp`, `EpochNow` (the date, `time()`) and `SessionNow` (the clock of the session, `GetTime()`), `ClipBytes` (a cut at a byte count that never splits a UTF-8 character) and `EMPTY` (the shared empty table to read from: nobody writes into it). A file keeps a local name for each one it uses (`local IsNumber = NS.Util.IsNumber`). Loaded right after `Bootstrap.lua`. |
| **`Core/Compat.lua`** | the capability matrix (`AVAILABLE`, `MISSING`, `RESTRICTED`); `Query`, `SafeCall`, `IsSecret`, `Readable`; `After` and `Ticker` (the client's timers: a missing or raising `C_Timer` gives `false`/`nil`, never an error, #166); protected event registration; `GetBuildInfo` (recognizes Forever); restrictions (`C_RestrictedActions`); secret identities (`C_Secrets`); chat source and chat lockdown. |
| **`Core/Diagnostics.lua`** | `Guard` (isolated execution with `xpcall`), the error log (at most 30, grouped), the `/au debug` report, a matrix per group. |
| **`Core/Changes.lua`** | `NS.Changes`: "this changed" (CODE-4). A system says it after its data has changed, with `Tell(what)`, and does not know who shows it; a window listens with `Listen(what, fn)`. The names are a closed list: `journal`, `relationships`, `soul`, and `cultures` (the engine says it, `Personality` listens). The listeners run at once, in their order; an error of one goes to the diagnostics and stops nobody; one that says the same thing again does not start another round. It is a call, not an event, so it is not on the bus ([ADR 0014](adr/0014-normalized-event-bus-and-isolated-modules.md)). **No system calls a window to draw it again**, except the narrator, which `Director` and `ChatGateway` drive step by step; opening a window from a command is still a call. |
| **`Core/SourceCodec.lua`**, **`Data/Codec.lua`** | the compact form of a regional source (C0b, [ADR 0049](adr/0049-compact-area-sources-and-a-change-spread-over-frames.md)): `NS:RegisterCodec(kind, tokens)` registers a dictionary (`rules`, or a language for its texts: `Data/Codec.lua` in the base, `Codec.lua` in each language folder, written by `tools/build_codec.py` from the content); `NS.Codec.Encode` turns the frequent words and runs of punctuation of a piece into one or two control bytes with `string.gsub`, `NS.Codec.Decode` gives back the exact piece. A missing dictionary, or a piece holding a control byte, only means a piece kept as written. |
| **`Core/Profiler.lua`** | `/au prof` (R0, #81): wraps `Engine:PickEntry` and `NS:BuildContext` once at start-up and times them with `debugprofilestop` (the last 512 samples per measure, for p50/p95/max); reads the addon memory through `UpdateAddOnMemoryUsage`/`GetAddOnMemoryUsage` (a sample 10 s after login and one per `/au prof`, 24 kept); keeps the **Director counters of the whole session**, which `Director` feeds through `Profiler:Outcome` for every resolved candidate (spoken, and each silence reason: `chance`, `no_phrase`, `outranked`, `paused`, `module:*`, `cooldown:*`, `budget:*`...), per event, per category and per hour of the session. Only numbers and fixed identifiers are kept (a key with any other character, or beyond 64 distinct keys, is counted as `other`): never the text of a line or a name (ADR 0017). Nothing is saved. The report is plain English text with no colour codes, and `/au prof copy` shows it in the export box. `/au debug` shows one summary line. |
| **`Core/Probe.lua`** | `/au probe` (R0, #82): checks through Compat the APIs of the vision features (weather, day and night, `C_AddOns.LoadAddOn`, `UnitPosition`, area POIs, `C_QuestLog`, `C_Reputation`, `UnitReaction`, `UnitOnTaxi`, resting, `C_Secrets`, the restriction states) and prints `AVAILABLE`/`MISSING`/`RESTRICTED` with a sample. The first run registers listeners for 14 events for the session (`EVENT_PROBES`: weather, `DIEL_CYCLE_CHANGED`, resting, the zone events, exploration, area POIs, quests, reputation, taxi) and counts them with the payload and what the API says at that moment. It shows only numbers and flags: text returned by the client appears as its length, and coordinates, names and GUIDs never. Every step is guarded: a probe that raises or answers with something unexpected is shown as `RESTRICTED` and does not stop the report (#166). Nothing is saved. Other files add to it through `Probe.AddEvent` (an event with a sample called with its arguments), `Probe.ITEMS` (an item may also return free `lines`) and `Probe.resetHooks`. |
| **`Core/ProbeCombat.lua`** | The N0 probes of `/au probe` (#212, [ADR 0035](adr/0035-attacks-kills-and-deaths-without-the-combat-log.md), proposed): reads on the target (`UnitThreatSituation`, `UnitIsDead`, `UnitIsTapDenied`, `UnitClassification`, `UnitIsQuestBoss`, `UnitCreatureType`, `UnitFactionGroup`, the npcID, `CheckInteractDistance`, a candidate "named" verdict) and 12 session listeners (`PLAYER_REGEN_DISABLED/ENABLED`, `PLAYER_ENTER_COMBAT`, `UNIT_SPELLCAST_SENT`, `UNIT_COMBAT`, the threat events, `UNIT_DIED`, `PARTY_KILL`, `PLAYER_DEAD`, the nameplate events). It keeps, in memory only and bounded, the last 3 fights and 2 deaths: who struck first, the engaged units (by GUID, only to compare), the units attacking the player, the friendly nameplates around, whether the target died and by whose hand. The report shows numbers, flags and client tokens from fixed lists, never a name or a GUID. |
| **`Core/Emotes.lua`** | the emotes of the wheel ([ADR 0059](adr/0059-a-radial-emote-wheel-held-on-a-key.md)): the list read once from the client (`EMOTE<n>_TOKEN`, `EMOTE<n>_CMD<k>`), a built-in fallback, labels (`emote_<TOKEN>` keys, else the client's command), icons of the sheet, the slices of `ui.wheel`, `Perform` (`C_ChatInfo.PerformEmote`, else `DoEmote`), the two sounds (`SOUNDKIT` by name, fixed ids as the fallback, mute), the binding helpers (`BoundKeys`, `BindMiddleButton` and `UnbindMiddleButton`, never in combat) and `IsHeld` (`IsMouseButtonDown`, `IsKeyDown`). |
| **`Core/Packs.lua`** | language and regional packs (#85, #101, [ADR 0025](adr/0025-language-and-regional-packs-loaded-on-demand.md)): the catalog of the folders loaded on demand (the regional rules folders by name, plus installed addons whose `.toc` declares `X-AzerothUnspoken-Language` or `X-AzerothUnspoken-Region`; a language folder of the download is one named `AzerothUnspoken_<xxYY>` that declares that language, so the core names no language but English, LANG-3 of [ADR 0063](adr/0063-one-folder-per-language-texts-by-context-built-on-demand.md)); at start-up it loads with `C_AddOns.LoadAddOn` (through Compat) **only the language folder of the chosen language**. The language list (`Packs:Languages()`, for the wizard, the settings and `/au language`) is the language folders installed and **ticked** in the AddOns list (`Packs:Enabled`: `C_AddOns.IsAddOnLoadable` or `GetAddOnEnableState`; without them a folder counts as ticked and `LoadAddOn`'s `DISABLED` catches it), English first, each named by `## X-AzerothUnspoken-Language-Name` without loading it (`Packs:LanguageName`). A chosen language whose folder is off: the first one ticked, with one notice (`packs_lang_off`), and the saved choice stays (`Packs:SavedLang` puts back the `Config.pendingLocale` of a language that has a folder). A **change of language** (`Packs:OnLanguageChanged`, `SwitchLanguage`) loads the new folder at once, outside combat (in combat at `COMBAT_END`): its interface, key binding names and texts register in that call; the regional sources of the previous language are let go (`Packs:ReleaseLanguage`), guard 2 is queued for the new ones, and the area the character is in is built again in the new language by an ordinary change (`Packs:Update` rebuilds a key built in another language). The previous language stays in memory until `/reload`, which the settings offer with **Reload now** (`Packs:NeedsReload`), never without a click; `Packs.switch` and `Packs.loadMs` record the time of the change and of each language load for `/au packs` and `/au prof`. `NS:TextLang()` is the language of the phrase texts. On `WORLD_ENTER`/`ZONE_ENTER` it follows the continent and, since C0 ([ADR 0048](adr/0048-column-store-and-regional-packs-by-area.md)), the **area** of the zone (`ctx.place.area`: a zone, or a capital with the zone around it): it drops the regions and areas left (`Engine:DropPack`), loads the folders of the region (and those that declare the area in `## X-AzerothUnspoken-Areas`) once per session, and builds what `RegisterRegionalPack` and `RegisterRegionalTexts` registered for the continent and for the area. Since C0b ([ADR 0049](adr/0049-compact-area-sources-and-a-change-spread-over-frames.md)) a regional entry list is a **source** (Lua source in a string) as well as a builder function: it is cut into pieces of about `Packs.PIECE` (4 KB) on its first build, each piece kept encoded by `Core/SourceCodec.lua` (dictionaries `Data/Codec.lua` and `Codec.lua` of each language folder, written by `tools/build_codec.py`) and decoded on the next build, so a visited area keeps a few hundred bytes per entry instead of its compiled code; past `Packs.KEEP_KB` (32 MB) of sources of areas not built, those built least recently are let go (`Packs:Trim`, back after `/reload`). A change is a **job spread over frames** (`Packs:Update` starts it, `AzerothLib-Jobs` runs it for at most `Packs.BUDGET_MS`, 4 ms of a frame shared with the other addons that use *Jobs*, never in combat, [ADR 0069](adr/0069-the-port-to-azeroth-lib-takes-jobs-and-store-only.md)): the areas left leave the selection at once (`Engine:HidePack`) and are freed between frames (`Engine:FreePack`), the folders load one per frame, the new area is built out of the selection (`Engine:BeginStaging`, `EndStaging`) and enters it whole, then the pieces cut on a first visit are encoded (`Packs:Compact`); a change towards another place stops the one in progress, and what it built half-way is dropped. `Packs.lastChange` records the last change (rules built, ms, frames, the longest frame) for `/au packs`. `Packs:Settle` (on `WORLD_ENTER`, once the language step ran) lets go the ids of the base lines not registered for the character (C0f, [ADR 0053](adr/0053-lines-of-the-character-only.md)); `/au packs` prints the class and race and how many lines were left out. Since LANG-2 ([ADR 0063](adr/0063-one-folder-per-language-texts-by-context-built-on-demand.md)) the class and race files of a language folder register **context sources** (`NS:RegisterContextTexts("class:warrior", lang, packId, source)`, `Packs.contexts`): the character's own class and race are built at once, where the file runs (so every rule gets its texts in the same order as before), the others are let go at once, never compiled (the character is read with the first base rule, before any language folder runs; `Packs:Settle` lets go anything left, `Packs:ReleaseContexts`), also for a language folder loaded after the login; without a known character every context is built. `Packs:CheckContexts()` gives the validator `contextNotBuilt` and `contextNotOwn`. **Guard 2**: the sources of the keys not built (the areas not visited yet, the areas left) are cut and encoded by a background job (`Packs.encode`, `Packs:EncodeIdle`), queued after the language loads and after a rules folder loads (`Packs:QueueEncode`), another job of `AzerothLib-Jobs`, with a lower priority, once the login is over, outside combat, at most `Packs.BUDGET_MS` a frame and only while no change of area runs; `Packs.encodeStats` counts its pieces, CPU time and frames. `/au packs` lists what is built by context (the general lines, the class, the race, the region, the area), the class and race sources let go, and the background encoding. In combat every step waits for `COMBAT_END`. `/au packs` lists the folders and their state. A failure that cannot change in a session (`MISSING`, `DISABLED`, `CORRUPT`, `INTERFACE_VERSION`, `DEP_*`, `NO_API`) is remembered and not tried again on the next region change, any other gets `Packs.MAX_ATTEMPTS` (3) tries; a folder that loads but registers nothing (counted by `Packs:WatchRegistrations`, which wraps the `NS:Add*` and `NS:Register*` functions once) is reported once as `packs_empty` (#166). `Packs:Claim(kind, key, pack, override)` is the one place that decides who owns a script, NPC, place or arc key (refuse, or replace with a notice); `Packs:CheckKeys()` gives the validator its `keyCollision` and `keyOverride` problems ([ADR 0033](adr/0033-keys-shared-between-packs-refused-unless-overridden.md)). |
| **`Core/Consent.lua`** | consents that cannot be given by mistake (#178): `Consent:Register(id, { text, accept })`, `Step`, `Confirm`, `Cancel`, `State`. Turning a consent ON takes two steps: the first shows the whole warning in a `W.Dialog` over the window the player is in (`Consent:Dialog`: the guide, the main window, or a card on the screen; in chat when none can be built; the client's `StaticPopup` until UI-AC4, #448, #452) and changes nothing; the second counts only after `MIN_DELAY` (2 s; the dialog's button is disabled until then) and inside `WINDOW` (30 s), so a double-click cannot pass. Used by automatic sending (`Gateway:SelectAuto`), the shared list (`Relationships:StartSharing`), proximity (`Relationships:ChangeSetting`) and reading others' Total RP 3 (`Interlocutor:ChangeTRP3Consent`). Windows ask `Consent:OnChange` to redraw when a question opens or expires. |
| **`Core/Config.lua`** | defaults, `Validate`, migrations by `schemaVersion` (run by *Store* of azeroth-lib, [ADR 0069](adr/0069-the-port-to-azeroth-lib-takes-jobs-and-store-only.md)), `Get`/`Set` by path, module presets, Chat Gateway modes and channels. Sets `NS.db` and `NS.cdb`. Removes retired keys (`Config.Retire`), tells the player when data is not saved because it comes from a newer version or its migration failed (`ReadOnlyParts`, `NoticeReadOnly`, #389) and is the **one notice to open windows** (`Config:Changed`): `Set` sends it, and code that writes `NS.db` directly calls it, so a command and the settings panel never disagree (#363). A command that deletes asks through `Consent:Repeated`: the same command again within `Consent.REPEAT_SECONDS` (30) does it (#369). |
| **`Core/EventBus.lua`** | WoW sources → normalized types; envelopes; deduplication on identity (type and key, state streams; a secret key is dropped, FX-7 #395); anti-cascade queue (an error while delivering never leaves it stuck); `Publish`, `Subscribe`, `Recent`. Raw arguments go through `Compat.Readable` before any comparison. |
| **`Core/ContextResolver.lua`** | `NS:BuildContext(extra)`: builds the context on which conditions are evaluated (character, place, time, group, instance, target, spell; `ctx.place` before memory, `ctx.other` after relationships), classifies spells, registers the zones and keywords of the packs. |
| **`Engine/PhraseRegistry.lua`** | `RegisterPack`; registers lines, frames, vocabulary and translations in the compact in-memory format (variants as strings, shared tables, no source tables kept; #84; shared rule shapes and conditions, #138; since C0 a **column store**: a rule is a number, its `ord`, with its fields in the columns of `Engine.R` and its texts in one flat array per language, `Engine.TX`, read through views, [ADR 0048](adr/0048-column-store-and-regional-packs-by-area.md)); indexes by id, by event (`byEvent`) and by event, form and place (`Engine.index`, `Engine:Candidates`; #83); provisional speaker; statistics. Since C0f **only the lines of the character**: a rule whose top-level `class` or `race` (the player's) leaves out the character's class or race, read at the first rule from `UnitClass`/`UnitRace("player")` (`Engine:ReadOwn`), is not registered and its texts are dropped (`Engine:NotOwn`, `Engine.skipped`, `Engine.ownStats`); the lines about another unit's class or race (`other`, `targetClass`, `targetRace`) stay; development installs set `AZEROTHUNSPOKEN_ALL_LINES` to keep every line ([ADR 0053](adr/0053-lines-of-the-character-only.md)). See [ADR 0024](adr/0024-selection-index-compact-registry-and-bounded-memory.md). The literary metadata `genre`, `purpose`, `origin` and the stanza fields `kind = "stanzas"`, `show` are shape fields; `NS:RegisterLiterary` fills the vocabularies, the matrix and the warning words from the pack field `literary` (#119, #120, #127, [ADR 0043](adr/0043-literary-metadata-genre-matrix-interchangeable-stanzas-and-pieces-in-the-archive.md)). |
| **`Engine/RuleEngine.lua`** | `Match(when, ctx)`: the declarative conditions (values, lists, `not`, `any`, `func`, ranges), the memory ones (`firstVisit`, `repeatVisit`, `lastVisitBad`, `visitsMin`, `daysSinceLastVisit`, `remembered`), the relationship ones and the `other` and `place` sub-tables (S6c, `Engine.MatchSub`, `Engine.SUB_FIELDS`). |
| **`Engine/StyleResolver.lua`** | registers suited to the moment (GDD §5.2): allowed per event, preferred by zone, depth and voice; the affinity of a line (part of the `S` factor); compatibility between frame and line. |
| **`Engine/Traits.lua`** | the trait model (GDD §7.1): definitions (`choice`, `scale` with bands, `set`), profiles holding only the traits that are set, `Sanitize`, `Merge` (priority between sources), affinity tags (`Evaluate`, `CheckTag`), localized names. It knows nothing about the character: Character Soul (S5), interlocutor (S6c) and relationships (S6b) reuse it. |
| **`Engine/WeightedSelector.lua`** | eligibility over the candidates of the index, weight `W = B × C × P × N × S × R × E` (`Engine.Factors`, `Engine:Weight`, hooks via `Engine:SetWeightHook`), the memo of one pick (`Engine.MEMO`, #157), anti-repetition, bounded memory of uses (#86), event guards (`Engine:SetEventGuard`), `PickEntry`/`Pick`; since C0e a **bounded pick**: a large event is read tier by tier and a large tier is sampled (`Engine:SampledEligible`, `Engine:RuleCheck`, `Engine.SAMPLE*`, [ADR 0052](adr/0052-a-bounded-pick.md)); since C0i **pool shares** and variant preferences set by the systems (`Engine:SetPoolShare`, `Engine.SharePool`, `Engine.SplitShare`, `Engine:SetVariantPreference`, [ADR 0056](adr/0056-pool-shares-the-npc-voice-and-short-lines-in-battle.md)); a song of interchangeable stanzas is its frame with `show` stanzas in their order (`Engine:RenderStanzas`, #127) |
| **`Engine/Pacing.lua`** | cooldowns (moment, global, category, event) and per-category budgets for spontaneous interventions; state in memory only. #118: categories with their own pacing (`Engine.CATEGORY_DEFS`, `RegisterCategory(id, def)`), the literary category and its setting (`Frequency`, `LiteraryClosed`), the set of categories that wait (`Closed`). |
| **`Engine/NarrativeDirector.lua`** | the priorities of §10, an intensity-driven opportunity gate, suspension (intrusive screens, demanding combat), the die roll, candidate order; hooks for rhythm and demand. |
| **`Engine/TemplateRenderer.lua`** | placeholders, gender, vocabulary, frames. If a piece of data is missing, the line is discarded. The vocabulary entries of a line wait in `Engine.pendingVocab` and enter the anti-repetition memory only when the line comes out (`CommitVocabUses`, FX-7 #442). |
| **`Integration/TotalRP3.lua`** | optional adapter ([ADR 0004](adr/0004-total-rp-3-optional-with-adapter.md)): the profile name and, with consent, the public psychological traits of the player's **own** profile, mapped onto the Soul traits ([ADR 0016](adr/0016-character-soul-opt-in-traits-and-total-rp-3-with-consent.md)). |
| **`Integration/ChatGateway.lua`** | modes, proposals, channels, sending only from a player action, anti-flood, `AzerothUnspoken_Speak`; `Reroll` ("Another": replaces the proposal with another line for the same event and context, without sending or spending the Director's budget). `Send` refuses `paused` while the narrator is paused (ADR 0065); `SyncWait` stops a proposal's waiting time for the mouse over the box and for the pause; `ResolveChannel` falls back to the automatic channel when the default one is not available (#478); a proposal held at the start of a fight that cannot come back says its hand-written text (`SayKept`, #430); `CopyToChat` cuts to the channel's limit minus its prefix (#434). |
| **`Systems/Personality.lua`** | the Character Soul: ten opt-in intensities from 0 to 100 (R4) plus irony, inner voice and topics to avoid, archetypes as presets, the migration of S5 profiles, effective profile (choice > Total RP 3 > game data > neutral), the `P` factor of the weight, register preferences, the `soul` condition, `ctx.soul`, the `/au soul` command. #124 ([ADR 0044](adr/0044-songbook-recall-and-reading-frames-and-the-culture-of-origin.md)): the culture of origin chosen by hand (`personality.culture`, never from race, class, Total RP 3 or an archetype), `ctx.culture`, the condition `culture` and the `C` hook `culture` (`CultureFactor`: x1.4 own, x0.8 another heard, 0 another in the first person, 0 when unset). |
| **`Systems/Emotion.lua`** | the emotional state (R4): ten emotions raised by appraisal rules in `Data/Emotions.lua`, modulated by the personality and fading by half-life; `ctx.emotion`, the `E` factor, a register preference, persistence of slow strong emotions, `/au emotion`. A module that can be switched off. |
| **`Systems/LivingMemory.lua`** | the Living Memory ([ADR 0017](adr/0017-living-memory-selective-memories-and-honest-recall.md)): memories, visited places and flags per character (`cdb.memories`), session moments, compaction to 500, permanent ones, reset, migrations, `ctx.memory`, recall events with a guard (`RegisterRecall`), text export, the `/au journal` command. |
| **`Systems/Relationships.lua`** | the relationships ([ADR 0018](adr/0018-multi-axis-relations-automatic-npcs-and-user-chosen-players.md)): seven independent axes, labels and disposition derived from the data, NPCs computed from the `npcID` (dialogue, quest, vendor, flight, trainer, inn) with diminishing returns, a daily cap and decay, players chosen by the user with suggestions and, for each, a `user` block (what the user chose, written only by user actions) apart from a `seen` block (what the addon observed: encounters by type, last facts), feelings in words, `ctx.relation` and the like, the `R` factor, register by familiarity, the `relation_npc` and `relation_player` events, optional proximity recognition by nameplate and mouseover (session only, writes nothing), an optional list shared by the account's characters, the NPC temperament (a multiplier on the gains), the first meeting and the visible levels (N2, [ADR 0036](adr/0036-npc-temperament-visible-levels-and-the-first-meeting.md)), romance with a humanoid NPC of the opposite sex and the private vow (N3, [ADR 0037](adr/0037-romance-with-npcs-opposite-sex-and-the-vow.md)), the `/au relationships` command ([ADR 0026](adr/0026-player-records-user-choices-apart-from-observations.md), [ADR 0030](adr/0030-proximity-session-proposal-and-account-shared-list.md)). |
| **`Systems/Hostility.lua`** | Hostility (N1, #213, [ADR 0041](adr/0041-hostility-grudges-betrayal-witnesses-and-guest-right.md)): watches the fights with the recipe of [ADR 0035](adr/0035-attacks-kills-and-deaths-without-the-combat-log.md) (unconfirmed in game) and turns an attack the character started into a grudge of a named NPC (`rec.foe`, Hated, the "Eternal grudge" ceiling), the word of witnesses to the town, a betrayal mark (`town.betray`, `town.host`), an enemy city (`town.foe`) and guest-right (`relationships.home`); extends `NS.Relationships` |
| **`Systems/Place.lua`** | the place ([ADR 0019](adr/0019-interlocutor-and-place-ordered-sources-and-places-by-mapid.md)): `ctx.place` (zone, uiMapID, continent, tags, territory, capital, instance, boss encounter, role in the group, battleground), `Place:Lookup` on the data in `Data/Places.lua`, `Place.Key` (stable memory key), the `C` factor of `place.` tags and short lines, the pool share and the variant preference of the short lines in a battleground, an arena or a boss fight (`Place.SHORT_SHARE`, `Place.HasShort`, [ADR 0056](adr/0056-pool-shares-the-npc-voice-and-short-lines-in-battle.md)), rhythm by instance type, demand during bosses, the `encounter_end` event, the `/au place` command. |
| **`Systems/Interlocutor.lua`** | the interlocutor ([ADR 0019](adr/0019-interlocutor-and-place-ordered-sources-and-places-by-mapid.md)): `ctx.other` (game data, role, personality with the S5 traits, recent actions, relationship), sources in order (user > public TRP3 with consent > `Data/NPCs.lua` > role from reliable interactions, the strongest shown kept by `I.ROLE_RANK` and never downgraded, #355 > weak tendency > neutral), the `C` factor of `other.` tags, register by manner of speaking and role, the `npc_meet` and `other_action` events, the `/au who` command. |
| **`Systems/NPCAlive.lua`** | NPC Alive ([ADR 0020](adr/0020-simulated-dialogue-and-real-dialogue-npc-alive.md)): ambient dialogues with an NPC. State machine `idle → offered → opened → choice → response → ended` with verified transitions, identity (a specific NPC from the curated registry or an archetype from the current interaction; never if uncertain or secret), scripts (`NS:RegisterDialogues`: nodes, replies, flags), lines from the engine rules (the NPC's own voice, its `npcID`, name, temperament or manner of speaking, keeps `VOICE_SHARE` of the picks: `NPCAlive.IsVoice`, [ADR 0056](adr/0056-pool-shares-the-npc-voice-and-short-lines-in-battle.md)), local effects (flag, relationship, memory), an automatic offer that expires, interruptions (combat, death, zone, another NPC, quest), the `AzerothUnspoken_NPCDialogue` key binding, the `/au talk` command. |
| **`Systems/Nemesis.lua`** | the nemesis (N7, #219, [ADR 0045](adr/0045-nemesis-arcs-told-for-many-npcs-killed-by-and-the-song-of-a-fall.md)): reads who killed the character (the units holding its aggro, `UNIT_THREAT_LIST_UPDATE`, its own source that publishes nothing) and the fall of a nemesis (told by N1's `UNIT_DIED`/`PARTY_KILL` sources, by GUID, never on the bus) with the recipe of [ADR 0035](adr/0035-attacks-kills-and-deaths-without-the-combat-log.md) (unconfirmed in game); publishes `SLAIN_BY` and `FOE_FELL` (npcID and name) that `Systems/StoryArcs.lua` turns into the steps `slain` and `fall` of the arc `nemesis`; offers `nemesis_meet` when a nemesis is met again; puts the song of a fall in the songbook (`Songbook:Add`). Data: `nemesis` in `Data/Relationships.lua`. Nothing saved of its own. |
| **`Systems/Companion.lua`** | the companion pet, grief and letters (N8, #220, #125, [ADR 0046](adr/0046-companion-pet-grief-the-death-of-an-ally-and-letters-in-the-journal.md)): the hunter's or warlock's pet (its own sources `UNIT_PET`, `UNIT_NAME_UPDATE` (a rename) and `UNIT_HAPPINESS`, which publish `PET_CHANGED` and `PET_MOOD` with no GUID, and `PLAYER_LEAVING_WORLD` as `WORLD_LEAVE`), a bond counted in hours after each fight and on leaving the world (`relationships.pets`, no GUID: a pet is matched by name, kind, family and `species`, the creature id its GUID names; a rename seen on the same unit keeps the record; ids come from the counter `petNext`, FX-6 #426); an NPC of the character's own fight (`R.Watch`) is never mourned (#351); lines on a call, a dismissal, a mood and a new stage; griefs for the pet, an NPC the character was close to and a group member (`ally_death`, verified against the group's GUIDs read on `GROUP_CHANGED`, never a secret identity), told by N1's `UNIT_DIED` source by GUID, held during a fight, with a journal page and a lament in the songbook; letters of close NPCs at login, as journal lines. Extends `NS.Relationships` (`R.CleanPets`, `R:CompanionContext`). Data: `companion` in `Data/Relationships.lua`. |
| **`Systems/Bard.lua`** | the Bard ([ADR 0060](adr/0060-the-bard-voice-and-sharing-a-piece.md)): which literary pieces are the Bard's (`IsBardRule`: genre verse, song or tale, not an NPC's voice) and `Claims(rec)` for the narrator, which shows them with the Bard's look (`rec.voice = "bard"`, the token `voice-bard`, the note icon, the Share bar); the share of a piece in chat (`Share`, `Next`, `Stop`, `Tick`): only inside `Gateway:PlayerAction`, the attribution as an emote on `/emote`, one verse per message through `Gateway:Send`, paced by `Bard:Gap()` (the largest of 4 s, `chat.floodSeconds` and an even step through the minute, 60 / (`chat.maxPerMinute` - 1), #473), refused when longer than `Bard.MAX_MESSAGES` (30), stopped by `Tick` when paused (#341), when the addon, public chat or sharing is off, a click for each `/say` line in the open world; `ShareFromSongbook` for the Journal's row; the settings `bard = { enabled, share, channel }` and `/au bard`. |
| **`Systems/Songbook.lua`** | the songbook (#122, #123, [ADR 0044](adr/0044-songbook-recall-and-reading-frames-and-the-culture-of-origin.md)): the literary pieces heard or read and the user's marks (learned, favourite, muted) in `cdb.songbook`, ids and times only, never a text; bounded (300 ids, about 10 KB), with version, migration and `Sanitize`; `Add(id, how)` for other systems (N7). A piece shown by the Gateway is noted (`NoteShown`); a muted one is never eligible (`Engine.muted`). The event `lore_recall` has no rules: a picker (`Engine:SetPicker`) brings back a piece the songbook confirms, in the inner voice and with its own id, its first line replaced by a recall or reading frame (`Engine.loreFrames`, `Data/Frames.lua`), behind a guard; the Director offers it with the quiet moments (`Director:AddCompanion`). The `/au songbook` command; the Journal tab is in `UI/JournalFrame.lua`. |
| **`Systems/StoryArcs.lua`** | the story arcs ([ADR 0021](adr/0021-story-arcs-micro-stories-without-game-effects.md)): personal micro-stories, **not quests**, with no rewards and no effects on the game. States `LOCKED → DISCOVERED → REFLECTED → RESOLVED` (plus custom states), steps with an event (`zone`, `death`, `level`, `npc`, `flag`, `player`, and N7's `slain`, `fall`), RuleEngine conditions, arcs told once per NPC (`instances`, items `"<id>#<npcID>"` with slots of their own, [ADR 0045](adr/0045-nemesis-arcs-told-for-many-npcs-killed-by-and-the-song-of-a-fall.md)), waiting and player choice; at most 1–2 active arcs, suspend/skip/disable (also all of them); state in `cdb.arcs` with migration; lines from the Narrative Director (`arc_open`, `arc_step`, `arc_resolve`, one at a time, postponed if the moment is not good); closing with a permanent `story` memory. The `/au stories` command. |
| **`Systems/World.lua`** | the world the client describes ([ADR 0028](adr/0028-world-variables-weather-day-subzones-quests-reputation-rest-and-flight.md)): `ctx.weather`, `ctx.isDay` and the calibrated `ctx.time`, `ctx.landmark`, `ctx.quest`, `ctx.repStanding`, `ctx.onFlight`, `ctx.journey`; its own sources (`WEATHER_CHANGED`, `DIEL_CYCLE_CHANGED`, `ZONE_CHANGED`, `PLAYER_UPDATE_RESTING`, `PLAYER_CONTROL_LOST`/`GAINED`, `QUEST_LOG_UPDATE`, `UPDATE_FACTION`) and the events `weather_change`, `dawn`, `dusk`, `subzone_enter`, `landmark`, `quest_progress`, `quest_complete`, `reputation_change`, `rest_enter`, `journey`, each debounced and offered to the Director; `NS:RegisterLandmarks`; session state only. |
| **`Systems/Director.lua`** | the Narrative Director of spontaneous events: `Offer` (candidate), `Resolve` (at most one intervention per moment; each candidate is protected on its own and logged `error` when it fails, FX-7 #440; the checks that need no context, `NarrativeDirector:PreGate`, run before `NS:BuildContext`, #393), `Evaluate` (the gate, S2's hook point), the immediate pause (`SetPaused`, [ADR 0065](adr/0065-pause-freezes-the-narrator-and-resume-continues-the-same-line.md): it freezes the line, a proposal and the held lines, stops a Bard share and lets `Gateway:Send` refuse; Resume continues the same line, or clears it after `PAUSE_STALE`, 600 s), summary for `/au debug`. |
| **`Systems/Notices.lua`** | `NS.Notices`: the one gate of the private notices (CODE-3), the short lines the addon says to the player alone (a level, a promise, a letter, a song). `Free` answers "may the private narrator show one now?": narrator there and its box on, not paused, intensity above 0, no film or cinematic (`Compat:InvasiveScreen`), not in a fight. `Show(key, ...)` asks, shows the text of the key and returns whether it was shown; a notice not shown is lost, not queued. `ShowAfterFight` is for a notice its caller held during a fight and shows on the event that ends it: it does not ask about the fight, because the client may still say the character is in one. Options, quotas, turns of the variants and quiet hours stay with the callers, which spend them only when the notice was shown. |
| **`Systems/Triggers.lua`** | subscriber to the bus: turns normalized events into narrative events (`battle`, `victory`, `lowhp`, `death`, `rez`, `levelup`, `zone`, `attack`, `heal`, `buff`, `travel`, `rezother`) and offers them to the Director; holds the probabilities and cooldowns specific to each event, and `NS.SELF_CASTS`: the gestures a class makes for itself (a bandage, Battle Shout, poisons and stones, aspects) and the event each fires for the classes whose lines fit it ([ADR 0054](adr/0054-event-rates-per-class-and-the-gestures-a-class-makes-for-itself.md)); every cast event says whether the cast went to the character itself (`castOnSelf`, from the target of `UNIT_SPELLCAST_SENT`; [ADR 0055](adr/0055-a-cast-on-oneself-and-a-cast-on-someone-else.md)). A profession craft, which carries the name of what it makes, fires neither `heal` nor `buff` (`CRAFT_START`, from `UNIT_SPELLCAST_START` and `Compat:IsCraftCast`). `lowhp` fires only in combat. `victory` needs a kill (FX-7 #472): `Triggers:NoteKill` (PARTY_KILL by the character or the pet) and `Triggers:NoteDeath` (UNIT_DIED of the target, not tapped by others), both called by the sources of `Systems/Hostility.lua`, or `Triggers.TargetKilled()` at the end of the fight. |
| **`UI/Assets.lua`** | the one table of the textures and fonts of `Media/` (UI-ECO UI-1), and the glyphs of the icon atlas `symbols.tga` (UI-AC2): `IconCoords(name, filled)`, `SetIcon`, `IconText` (an icon inside a text), `VOICE_ICONS`. The icons are listed in [docs/specs/ui-icons.md](specs/ui-icons.md). |
| **`UI/Theme.lua`** | the look (UI-ECO UI-2, [ADR 0058](adr/0058-nebula-ecosystem-look-and-credits.md)): the 40 colour tokens of the Nebula (dark, default), Aurora (light) and Accord (dark) themes and the colour-vision palettes (`Theme.vision`, `Theme.Cue`; UI-AC1, [ADR 0064](adr/0064-the-interface-follows-azeroth-accord-material-3-rules-three-themes-colour-vision-one-main-window.md)), the weak-key registry of tinted regions that `Theme.Apply` recolours without `/reload`, `Px()`, `Theme.Line` (one-pixel lines measured again when the scale changes), the fonts of the main window at the size of `ui.textSize` (`Theme.FontFor`, UI-AC3, #503), the 9-slice `Theme.Panel`, `Theme.Glow` (ADD in the dark theme only, off with the neon setting), font objects with the fallback to the game's fonts, class colours read from the client, contrast helpers. Reads the settings `ui.theme`, `ui.vision`, `ui.neon`, `ui.animations`, `ui.fontSource`, `ui.textSize`. The widgets use it since UI-3; the narrator, the speak button and the NPC dialogue use it since UI-4 (the five voice tokens `voice-narrator`, `voice-inner`, `voice-character`, `voice-npc` and `voice-bard`, ADR 0060, are its only addition to the sister addon's list); the window contents move to it in UI-5 and UI-6. |
| **`UI/Motion.lua`** | the transitions (UI-ECO UI-2): `AnimationGroup` only, 120, 200 and 320 ms with the OUT curve, and every call finishes at once with animations off. A call sets the final state first and the group only draws the way there (UI-AC2, #381); a region that cannot be seen is not animated. |
| **`UI/Widgets.lua`** | the base of the widget kit (UI-AC2, on Azeroth Accord's, [docs/specs/ui-style.md](specs/ui-style.md) section 9.1) and the shell of every window: icons and texts (`W.Icon`, `W.Text`, `W.Say`: a result line with the picture of its tone), the state layers (`W.StateLayer`, `W.TrackState`, `W.RowHover`, `W.Selection`), `W.Button` (kinds filled, tonal, outlined, text, quiet, danger, romance), `W.IconButton`, `W.WideButton` (an answer: its words wrap and the button grows), `W.Flow`, `W.FlowEnd` (the bar of buttons that takes another row when it does not fit), `W.SetFontSize` and `W.ControlHeight` (controls that follow the size of a text, #503), `W.Card`, `W.ChoiceCard`, `W.Window` (52-unit title bar with the round logo, the name in Orbitron capitals, mono subtitle, status chip, close box, Esc, scale, the position saved per character in `cdb.windows`), `W.CatchKeys` and `W.EscapeKey` (the keyboard of the Dialog and of the first-run guide: the keys they use stay with the frame and every other key goes on to the game; `SetPropagateKeyboardInput` is never called in combat, a frame whose value cannot be set takes no keyboard until the fight ends, a fight cancels an open question, and in combat Esc is left to `UISpecialFrames`, #379), `W.Adopt` (a safety net: every window's texts are theme fonts, so it finds nothing) and `W.Hex`. `W.FlatButton` and `W.FitButton` are the old calls, for the pieces UI-AC4 rebuilds. |
| **`UI/Widgets/Tooltip.lua`** | the addon's own tooltip (UI-AC2), one form for everything: `W.Tooltip`, `W.ShowTip`, `W.HideTip`. |
| **`UI/Widgets/Controls.lua`** | Badge, TitleBar, Chip and ChipRow, Tabs (icons, a count, what does not fit behind *More*), Segmented, Switch, Slider, Skeleton, Snackbar, Dialog (`:Ask`; Tab, Enter, Esc; a question to read first has `delay`, `note` and `expires`), SideSheet (UI-AC2). |
| **`UI/Widgets/Fields.lua`** | EditBox, TextArea, `W.FormKeys` (Tab), ScrollBar, ScrollArea, ChoiceList, Menu and Select, one menu frame for all (no `UIDropDownMenu`) (UI-AC2). |
| **`UI/Widgets/DataTable.lua`** | the sortable table (UI-AC2): header outside the list, its own pool of rows (none is made during a refresh), a thin scroll bar, an empty state, the order kept for each character (`cdb.ui.tableSort`), the scroll position kept through a refresh (#371). |
| **`UI/Widgets/Sheet.lua`** | a page read in its order (a story, a song): headings, text, notes, actions (UI-AC2). |
| **`UI/Widgets/Gloss.lua`** | the glossy pill of Azeroth Guild Finder, not used by any window yet (UI-AC2). |
| **`UI/Widgets/ThinBar.lua`** | the thin bar of a value (UI-3). |
| **`UI/Widgets/Form.lua`** | the responsive layout (UI-AC3): `W.Grid` (cards in one, two or three columns that fill the page), `W.Form` (the rows of a card: a name beside its control, or over it where the two do not fit), `W.Options` (a choice that is a segmented button, or a menu in a narrow card), `W.Foot` (the last line of a page). Nothing is created while it lays out. |
| **`UI/MainWindow.lua`** | the frame of the main window, `AzerothUnspokenWindow` (UI-AC3, [ADR 0064](adr/0064-the-interface-follows-azeroth-accord-material-3-rules-three-themes-colour-vision-one-main-window.md)): the title bar with the pause, the grip, the drag by the pointer's own movement, the place (its centre, in the screen's units) and the size kept in `cdb.windows`, the move of the places saved before it (`Migrate`), the scale that always leaves the window whole on the screen (`Scale`, `FitSize`, `ClampCenter`: plain arithmetic, tested without frames), the strip for the narrator (`Dock`). Built when it is first opened; ordinary frames only, so it opens, closes and moves in a fight. |
| **`UI/Shell.lua`** | what the window shows (UI-AC3): the rail, the row of the destination with its tabs, the pages. A view registers a destination with `Shell:Register{ id, label, icon, pages, build, draw, leave, badge }`; `Shell:Open("journal:places")`, `Toggle`, `Redraw(dest)` (only what is on screen is drawn), `Say` (the snackbar), `ShowExport` (a text to copy), the last page in `cdb.ui.page`, the handlers of the four key bindings of the destinations. |
| **`UI/NarratorFrame.lua`** | the private narrator (a Panel on the theme, the voice in a colour token, a menu for the channel, one filled button, a ThinBar for the time, an EditBox with a byte counter; UI-AC4: every size comes from the size of its text, `UpdateLayer` keeps it under the game's own frames): duration (base plus reading time per UTF-8 character), background opacity (the text is never faded; the frame alpha is only the short entrance fade of `NS.Motion`, skipped with "Animations: off"; the least opacity is `Narrator:Floor()`, worked out from the tokens), history, editor, buttons, pause (while `NS.paused` its `OnUpdate` moves nothing: the time, the verses and the proposal's wait are frozen). While the Gateway holds a proposal the box shows it: other lines go to the history and wait in `Narrator.held` until it is resolved (#176). #126: the text is in a scroll frame (`frame.scroll`, child `frame.body`) as tall as the text up to `MAX_LINES`; a text with line breaks appears one line at a time (`RevealTimes`, `UpdateVerses`), the wheel scrolls it only when it overflows (`Scroll`); the history writes one message per line. |
| **`UI/SpeakButton.lua`** | the "Speak" button and the key binding: the gesture that confirms the Chat Gateway. A disc and a ring, the pen of the icon atlas, the addon's own tooltip (`W.Tooltip`), a "Paused" Badge (UI-4); a right click opens the menu of the pages and the pause (`ShowMenu`, #488), a right drag moves it, Shift and a left click pause (#490). |
| **`UI/ProfileFrame.lua`** | the Soul, a page of the main window (UI-AC3): two cards, archetype and traits (a `W.Slider` each, the value in mono, a `W.Badge` for the source, a `W.ThinBar` for how many are chosen, the inner voice, the culture of origin) and topics to avoid; the Total RP 3 consent; the neutral profile asks through the window's `W.Dialog` and answers in its `W.Snackbar`. |
| **`UI/JournalFrame.lua`** | the Journal, a destination of the main window: its pages are data (memories, places, facts, session, stories, songbook; more via `RegisterTab`), a `W.DataTable` or a `W.Sheet`; selective deletion, permanence, reset with confirmation, the export. |
| **`UI/DialogueFrame.lua`** | the ambient dialogue window (a Panel on the theme since UI-4): the Badge "addon ambient dialogue", role and name in the NPC voice token, line, one to five replies (`W.WideButton`, with the key bound to each), close; it places itself where it does not cover Blizzard's windows (`BLIZZARD_FRAMES`, `GetRect`), is not in `UISpecialFrames`, and does not write to chat. No dialogue logic: it draws `NPCAlive:View()`. |
| **`UI/RelationsFrame.lua`** | Relationships, a destination of the main window: the sortable and filterable list with the detail of a person in a `W.SideSheet` beside it (sliders, label, feelings, traits, note, tags, what was observed), the suggested people, the options in cards. |
| **`UI/Wizard.lua`** | first-run guide (#188): 7 steps, 8 with Total RP 3 (welcome with a live narrator sample and the language, preset, intensity, style, modules, Total RP 3, what may reach chat with a test of the narrator, keys, button and settings). Cards (`W.ChoiceCard`) for the answers and consents, numbered `W.Tabs` as the step indicator, the last page from the table `Wizard.TOUR` (every key binding, #489), a `W.ChoiceList` for the language, every step skippable (Skip, the close box, Esc). Enter is not taken: it goes on to the game and opens the chat (#367). A fight leaves the guide open (`W.EscapeKey`, #379). Pages are built once and every text is set again on each render. It states the real defaults from `Config.defaults` (`Wizard:DefaultsLine`). It opens after `PLAYER_ENTERING_WORLD`, outside combat. |
| **`UI/Windows.lua`** | layering of the windows (#181): the main window and the first-run guide are registered here (`Windows:Register`): HIGH strata (below the client's dialogs), `SetToplevel`, raised on a click and on opening (`SetRaising(false)` while the narrator's box must stay on top), cascaded when one opens on top of another. Whenever one opens, closes, moves or changes size the narrator steps out from under it (`Narrator:Avoid`: below the window, above it, at its left, at its right, else touching it), without touching its saved place; with no room on any side the main window gives the box a strip at its bottom edge (`MainWindow:Dock`, #377). The ambient dialogue window treats the narrator box as a rectangle to avoid. |
| **`UI/EmoteWheel.lua`** | the emote wheel ([ADR 0059](adr/0059-a-radial-emote-wheel-held-on-a-key.md)): `EmoteWheel.Math` (pure: the cursor in UI units, the angle from the top clockwise, the slice centred on its angle, the dead zone, the wheel kept on screen), the overlay `AzerothUnspokenEmoteWheel` (`FULLSCREEN_DIALOG`; takes the mouse and the number keys only in the press mode, `ui.wheel.mode`, #504; on the theme's tokens, `Motion.PopIn` and `FadeOut`), the handler `AzerothUnspoken_EmoteWheel(keystate)` of the binding `AZEROTHUNSPOKEN_WHEEL` (press, release, hold delay), a watchdog that cancels when the client says the bound key is no longer held, a 15-second timeout, the closings (Esc, combat, leaving the world, a cinematic, a hide), and `/au wheel` / `/au emotes`. |
| **`UI/SettingsFrame.lua`** | the Settings, eight pages of the main window, and Info (UI-AC3): `SettingsFrame.PAGES` lists them, `BUILD[id](b)` makes one the first time it is shown, with the builder of `NewView` (`b.Card`, `b.Switch`, `b.Choice`, `b.Segment`, `b.Slide`, `b.Actions`, `b.Note`, `b.Box`). The same pages, in one column with a menu, are in the client's own Settings (`Settings.RegisterCanvasLayoutCategory`, falling back to `InterfaceOptions_AddCategory`): the frame is registered at login and filled when it is first shown. Info (UI-7) has the credits, the licence, the fan-made notice, one read-only copy box, Ko-fi, the addon's only link (`SettingsFrame.LINKS`) and the NEBULA logo of the theme (`LogoKey`, `ApplyLogo`, swapped by `Theme.Call`). `NS.OpenSettings(page)`, `SettingsFrame:OpenInfo()` and `:PrintCredits()` are `/au options`, `/au about` and `/au about chat`. |
| **`UI/Commands.lua`** | `/au` and `/unspoken` ([ADR 0023](adr/0023-english-first-addon-and-english-command-names.md)). One table (`Commands.list`) maps each English command name, and its English short forms, to a handler; `/au help` is built from it, with the descriptions in the interface language. An unknown word gets a "did you mean" hint (`Commands.Suggest`, with the old Italian words in `Commands.HINTS`, which never run anything). |
| **`Core/Keywords.lua`** | the registry of command keywords (`NS.Keywords.Register`): every table of words a command accepts (channels, depths, modes, reset targets, traits, axes...) is registered here, and a test fails if one is not English or if two commands collide. `NS.Keywords.OnOff` reads `on|off|yes|no|1|0`. |
| **`Data/enUS/Interface.lua`**, **`Data/enUS/*UI.lua`** | the English interface texts and grammar (class and race names...), the fallback of every language: `NS:L` and `NS:Grammar` read the language in use, then English. Every other language's interface is in `Interface/` of its folder (ADR 0063, LANG-3). The English key binding names are `NS.BINDING_NAMES` in `Core/Bootstrap.lua`; `NS:ApplyBindingNames` sets those of the language in use (the `bindings` a folder registers in `Interface/Bindings.lua`), whatever the client's language. |
| **`Data/Relationships.lua`** | axes, labels, disposition, register and increments of the NPCs of the relationships, the temperament (by role, personality and race) and the rules of the level notices, in IT and EN (data, not code). |
| **`Data/Landmarks.lua`** | named places inside subzones (`NS:RegisterLandmarks`): id, zone, subzone, tags and, where reliable, map coordinates and radius; validated at load and by `/au validate` (R3b). |
| **`Data/Places.lua`**, **`Data/NPCs.lua`** | tags and themes of zones, subzones, capitals, dungeons, raids and battlegrounds (English client name, uiMapIDs not yet verified); Zephras Isle belongs to no continent (`zephras`) and names the folder of its pack with `region` ([ADR 0066](adr/0066-the-skyborne-one-token-two-orders-and-one-table-of-peoples.md)); curated registry of NPCs by `npcID` (with their race and, where curated, `warmth` and `forget`) and weak class tendencies (S6c). |
| **`Data/Dialogues.lua`**, **`Data/Arcs.lua`** | the structure of the ambient dialogues (scripts by archetype: nodes and replies) and of the story arcs (states, steps, choices); the lines are engine rules (`Data/RegistryDialogues.lua`, `Data/RegistryArcs.lua`) and the texts live in the language packs (`AzerothUnspoken_<language>/Texts/`). |
| **`Data/*.lua`** | base phrase packs (schema v2, 19 base packs): `Vocabulary`, `Frames` and the `Registry{Combat,Spells,Life,Exploration,Social,Classes,Soul,Emotions,Memory,Relations,Context,World,Situations,Monologues,Dialogues,Arcs}` rules, plus the packs `base_direction`, `base_npcs` and `base_places`; `Data/enUS/` keeps only the **English interface strings** (`Interface.lua`, `*UI.lua`). A few data files write short texts inline by language (`{ it = ..., en = ... }`: answers of the dialogues, flirts, vocabulary, frames, relationship labels), read with `NS:Localized` (the language in use, else English). |
| **`AzerothUnspoken_enUS/`**, **`AzerothUnspoken_itIT/`** | one folder per language (LoadOnDemand, `## X-AzerothUnspoken-Language` and `-Language-Name`, [ADR 0063](adr/0063-one-folder-per-language-texts-by-context-built-on-demand.md)): its interface, grammar and key binding names in `Interface/` (every language but English, LANG-3), and every phrase text of that language, split by context with the same tree in each: `Texts/General/` (one file per category), `Texts/Classes/` and `Texts/Races/` (the lines of exactly one class, or one race and no class; one `RegisterContextTexts` source per pack, context `class:<token>` or `race:<token>`), `Texts/Continents/`, `Texts/Dungeons/` and `Texts/Regions/<Continent>/` (regional sources, one file per area), and `Codec.lua`. `Core/Packs.lua` loads only the chosen one; the general texts are built at login, the character's class and race at login (the other classes and races are let go as their file runs, LANG-2), the regional ones with their area. |
| **`AzerothUnspoken_Kalimdor/`**, **`AzerothUnspoken_EasternKingdoms/`** | regional packs (LoadOnDemand, `## X-AzerothUnspoken-Region`): the rules of the lines bound to a zone of the continent, as sources (C0b, [ADR 0049](adr/0049-compact-area-sources-and-a-change-spread-over-frames.md): the entries in a string, `[==[ ... ]==]`) that `Core/Packs.lua` builds, with their texts from the language folder, when the character enters their **area** and again after a return (C0, [ADR 0048](adr/0048-column-store-and-regional-packs-by-area.md)); two packs of each continent are built anywhere on it (its places all over it, and its dungeons). The Kalimdor folder also holds the pack of Zephras Isle (`Zephras.lua`, ADR 0066). The zones WoW Forever adds have packs of their own since PLACES-1 (`Riverglades.lua`, `Shendralas.lua`, `MountHyjal.lua`; Dalaran is in `Alterac.lua`: [ADR 0067](adr/0067-the-places-of-forever-one-table-contested-ground-and-dalaran.md)). |
| **`Bindings.xml`** | the key bindings (16), among them `AZEROTHUNSPOKEN_SPEAK` (confirm), `AZEROTHUNSPOKEN_REROLL` (another line), `AZEROTHUNSPOKEN_PAUSE` (immediate pause), `AZEROTHUNSPOKEN_NPC` (ambient dialogue); their names follow the addon's language, not the client's (English in `Core/Bootstrap.lua`, the others in `Interface/Bindings.lua` of each language folder, ADR 0063). |
| **`AzerothUnspoken_Example/`** | example pack, a separate addon with `## Dependencies: AzerothUnspoken`. |
| **`AzerothUnspoken_Versi/`** | verses pack (step L0, issue #115): 16 literary pieces in English and Italian (inscriptions, remembered verses, inn rhymes, road songs, a walking song of interchangeable stanzas, sayings, a hymn, a lament) with their literary metadata (`genre`, `purpose`, `origin`, #119), private voices only, and the manual event `lore_test`. `Registry.lua` and `Texts_enUS.lua`/`Texts_itIT.lua` are archive files (#128); `Twins.lua` makes the `lore_test` twins from the registered pieces. A separate addon on the same API. |
| **`AzerothUnspoken_Romance18/`** | the optional 18+ pack of active romance (step R4, [ADR 0061](adr/0061-active-romance-flirt-answers-an-affinity-table-one-beloved-and-three-tone-tiers.md)): nine sample lines of tier 3 and three flirt answers, in English and Italian, mature and never graphic; `README.md` documents the format for authors. LoadOnDemand, loaded only by `Romance:LoadPack`; every file registers through `Romance:Register18`. Not in the main zip: `tools/package_release.py` zips it alone for the GitHub release. |
| **`Tests/`** | offline tests (lupa) and a mock client ([ADR 0007](adr/0007-offline-tests-with-lupa-and-mock.md)). |

Direction of dependencies (**no load-time dependency**: a few `Core` files call `Engine`, `Systems` or `UI` at run time, for example `Core/Packs.lua`, `Core/Profiler.lua`, `Core/Probe.lua` and `Core/Diagnostics.lua`, always after everything is loaded): `Core` does not depend on `Engine`, `Systems` or `UI` when it loads; `Engine` uses `Core` but knows nothing about the Gateway or the interface; `Integration` and `Systems` use `Core` and `Engine`; `UI` uses everything. A module is found with `NS.ModuleName` (for example `NS.Gateway`, `NS.Director`, `NS.Narrator`).

### How the systems hook into the engine

The systems of M1–M3 (personality, memory, relationships, interlocutor, place, NPC Alive, arcs) **do not modify** the engine or the Director: they attach to planned points. The engine remains a single chain; each system gives it data (`ctx.*`) and tells it how to weigh, when to stay silent and when a line has the right to speak.

```mermaid
flowchart TB
    BUS["EventBus<br/>NPC_INTERACT, QUEST_STATE, GROUP_CHANGED, TRADE_OPENED, WHISPER_SENT,<br/>ENCOUNTER_START/END, BATTLEFIELD_STATUS, OTHER_DUEL/INVITE/EMOTE,<br/>MEMORY_FLAG, ARC_STATE"]

    subgraph SYS["Systems/ (each one is a module with its own switch)"]
        SOUL["Personality<br/>the character's nature"]
        EMO["Emotion<br/>the character's mood"]
        MEM["LivingMemory<br/>memories, places, flags"]
        REL["Relationships<br/>axes, labels, people"]
        PLC["Place<br/>where we are"]
        INT["Interlocutor<br/>who we meet"]
        NPC["NPCAlive<br/>simulated dialogues"]
        ARC["StoryArcs<br/>micro-stories"]
    end

    subgraph HOOK["Hook points"]
        CTX["BuildContext<br/>ctx.soul · ctx.emotion · ctx.memory · ctx.relation<br/>ctx.place · ctx.other · ctx.arcs"]
        WH["Engine:SetWeightHook<br/>factors P, R, C, E"]
        SM["StyleResolver:SetModifier<br/>preferred registers"]
        EG["Engine:SetEventGuard<br/>the event speaks only if the guard says yes"]
        RH["NarrativeDirector<br/>SetRhythm · SetDemandCheck · SetEventPriority"]
        JT["JournalFrame:RegisterTab<br/>Journal pages"]
    end

    BUS --> MEM & REL & INT & NPC & ARC & PLC
    SOUL --> CTX & WH & SM
    EMO --> CTX & WH & SM
    SOUL -. "modulates the appraisal" .-> EMO
    MEM --> CTX & EG & JT
    REL --> CTX & WH & SM & EG & JT
    PLC --> CTX & WH & RH & EG
    INT --> CTX & WH & SM & EG
    NPC --> EG & RH
    ARC --> CTX & EG & JT
    ARC -. "permanent story memory" .-> MEM
    NPC -. "npcd_… flags, ambient relationship" .-> MEM
    NPC -. "talks, npc_talk memory" .-> REL
    ARC -. "reacts to the dialogue flags" .-> NPC
```

| Hook | Used by | What it is for |
|---|---|---|
| `ctx.soul` | Personality | the effective profile: choice > Total RP 3 > game data > neutral |
| `ctx.emotion` | Emotion | the emotions above 0.05 and the dominant one; nil with the module off |
| `ctx.memory` | LivingMemory | first visit, return, visit that ended badly, flags: **only from real memories** |
| `ctx.relation` (and `rel`, `disposition`, `isKnown`) | Relationships | the relationship with the person of the interaction |
| `ctx.other`, `ctx.otherTraits` | Interlocutor | who we have in front of us, with the source of each piece of data |
| `ctx.place` | Place | zone, map, territory, instance, encounter, role in the group |
| `ctx.arcs` | StoryArcs | the arcs in progress and concluded, and the line about to come out |
| `P` factor | Personality (`soul`) | soft affinity (graded by intensity) and hard filters of the `trait:value`, `trait>=n`, `req:`, `not:`, `topic:` tags |
| `E` factor | Emotion (`emotion`) | a line of the dominant emotion (`emo:` tag, or an old tag that implies one) weighs more, a clashing one less |
| `R` factor | Relationships (`relations`) | tags with the `rel.` scope |
| `C` factor | Place (`place`), Interlocutor (`other`) | tags with the `place.` and `other.` scope, short lines in battlegrounds |
| register modifier | Personality, Emotion, Relationships, Interlocutor | temperament, the dominant emotion, familiarity and manner of speaking shift the preferred registers |
| event guard | memory (`memory_return`…), relationships (`relation_npc`, `relation_player`), interlocutor (`npc_meet`, `other_action`), place (`encounter_end`), NPC Alive (`npcd_*`), arcs (`arc_*`) | an event that cites a fact does not speak if the fact is not there |
| `SetRhythm` / `SetDemandCheck` | Place, NPC Alive | more sober in raids and against bosses, silence during a dialogue |
| `SetPoolShare` / `SetVariantPreference` | NPC Alive, Place | the NPC's own voice keeps 60% of a dialogue's lines; the short lines keep 85% in a battleground, an arena or a boss fight, and say a short variant (C0i, ADR 0056) |
| `SetEventPriority` | memory, relationships, arcs | memory recall or exceptional event in §10 of the GDD |
| `RegisterTab` | LivingMemory, Relationships, StoryArcs | the Journal tabs (memories, places, flags, session, relationships, people, stories) |

This is why the systems can be switched off one by one from the panel (`modules.*`): without `memory` no recall, without `relations` no `R` factor, and so on, while the base narrator keeps working.

## 3. Flow of an event

The complete path, from the client to the line shown (and, only after a gesture, to chat):

```mermaid
sequenceDiagram
    autonumber
    participant W as WoW client
    participant B as EventBus
    participant T as Triggers
    participant D as Director
    participant C as ContextResolver
    participant G as ChatGateway
    participant E as Engine
    participant N as NarratorFrame
    actor P as Player

    W->>B: event (e.g. PLAYER_REGEN_DISABLED)
    Note over B: OnGameEvent → normalize (isolated by Guard)<br/>secret values removed from the context, field RESTRICTED
    B->>B: envelope + deduplication + anti-cascade queue
    B->>T: COMBAT_START (subscriber "triggers")
    T->>T: handler → Fire("battle")
    T->>D: Offer("battle")
    Note over D: arbitration window (0.1 s):<br/>the candidates of the same moment are added together
    D->>C: BuildContext(extra)
    C-->>D: ctx
    D->>D: Evaluate: gate, suspension, cooldowns, budget<br/>then the die roll (probability × intensity)
    D->>G: Narrate("battle", ctx, auto = true)
    G->>E: PickEntry(event, ctx, form)
    E-->>G: record: text, speaker, form, id
    G->>G: Propose: mode and voice decide the output
    G->>N: Present(record)  (always)
    N-->>P: line in the private panel
    opt PREVIEW, CONFIRM_TO_SEND or AUTO mode and a public voice
        G->>G: pending proposal (25 s)
        P->>G: click, key binding or /au speak (PlayerAction)
        G->>W: SendChatMessage (after the checks)
    end
```

The steps, in words:

1. **Client → bus.** `Core/EventBus.lua` registers the client events through `Compat:RegisterEvent` (with a validity check, inside a `pcall`). Every source (`EventBus:AddSource`) has a `normalize` function that produces a type, a context and options (deduplication key, expected fields). The function runs inside `Diagnostics:Guard`.
2. **Envelope.** `NewEnvelope` creates `{ type, timestamp, source, context, fields }`. Secret values do not enter the context and their field is `RESTRICTED`; fields that are expected but absent are `MISSING`.
3. **Deduplication and queue.** A duplicate (same type and key within the window) is discarded and counted. An event published while another is being delivered goes into a queue (at most 32; older than 5 seconds, it is discarded).
4. **Delivery.** To the handlers of the type and to those of `"*"`, each in `Guard`.
5. **Triggers.** The handlers in `Systems/Triggers.lua` keep a little state (start of combat, a kill in the fight, previous zone, spell targets, a death not yet followed by the return to life) and call `Fire(event, extra)`, that is `Director:Offer`; some delay with `C_Timer.After` to let the game update its state.
6. **Narrative Director.** The candidates that arrive within the arbitration window are resolved together, in priority order; for each one the Director first runs the checks that need no context (`PreGate`: addon off, pause, module, silence, full-screen window), then builds the context, asks for the rest of the gate (`Evaluate`) and rolls the die; an error on one candidate is logged and the next one still gets its turn. The first that produces a line wins, the others stay silent ([details below](#the-narrative-director)).
7. **Context.** `NS:BuildContext(extra)` gathers the data of the moment. With the target's identity secret, no target data is read or compared (it stays `targetSecret`); every read goes through `SafeCall`; the character's name may come from Total RP 3.
8. **Gateway and engine.** `Gateway:Narrate` chooses the form (speech or emote) and asks `Engine:PickEntry` for a line ([section 4](#4-how-a-line-is-chosen)). If no line fits, **nothing happens**: silence is valid.
9. **Output.** `Gateway:Propose` always shows the line in the narrator. Only if the mode provides for it and the voice may go to chat does it also create a **proposal** ([section 5](#5-the-chat-gateway)).

**Explicit requests.** `/au greet`, `/au event`, `/au cast` and the "Speak" button do not go through the Narrative Director: they call `NS:Trigger`/`Gateway:Narrate` directly, even when paused and at intensity 0 (GDD §4.2). They consume no budget, but they open the "moment": for a few seconds no spontaneous line follows them. They are still subject to the Gateway's rules: never a send to chat without a player action.

### The Narrative Director

```mermaid
flowchart TD
    O["Offer(event)"] --> Q["moment queue"]
    Q -- "after 0.1 s" --> R["Resolve: candidates in priority order<br/>explicit > dialogue > exceptional > memory > atmosphere"]
    R --> C["context"]
    C --> G{"Gate"}
    G -- "addon off, pause, module off,<br/>intensity 0" --> S["silence (reason in the log)"]
    G -- "cinematic or movie" --> S
    G -- "demanding combat<br/>(below the exceptional priority)" --> S
    G -- "cooldowns: moment, global, category, event;<br/>category budget; category quota" --> S
    G -- "green light" --> D{"Die roll: event probability<br/>× intensity / 50 × hunger"}
    D -- no --> N["next candidate"]
    D -- yes --> P["Gateway:Narrate → engine"]
    P -- "no line" --> N
    P -- "line" --> REC["Pacing:Record; the other candidates stay silent"]
    S --> N
    N --> R
```

| Check | Rule | Who skips it |
|---|---|---|
| Moment | 4 s between any two interventions (explicit ones too) | nobody |
| Global cooldown | `pacing.globalCooldownSeconds` (45) × (1.5 − intensity/100) | exceptional events |
| Category cooldown | `Pacing.CATEGORY_COOLDOWN` (combat 15 s, exploration 30 s...) × the same factor; a category declared with its pacing (`Engine.CATEGORY_DEFS`, #118) uses its own `cooldown`, never under `minCooldown` | exceptional events |
| Event cooldown | `NS.EVENT_COOLDOWN` × the same factor | nobody |
| Budget | `Pacing.BUDGET` per category in 10 minutes (combat 6...) × intensity/50; a declared category uses its own `budget` in its own `window` | exceptional events |
| Category of the phrase (#118) | the categories of `Engine.CATEGORY_DEFS` pace their **phrases** on any event: `Pacing:Closed` puts those that wait (pause, budget, and for `lore` the setting `literary.frequency` and a fight) in `ctx.closed` and `Engine:Eligible` leaves their phrases out; `Pacing:RecordPhrase` starts the pause (a request) and spends the budget (spontaneous). `lore`: 1 in 25 minutes, pause 20, floor 10 ([ADR 0042](adr/0042-literary-forms-category-pacing-line-breaks-and-long-reading.md)) | nobody; `never` and a fight close `lore` for requests too |
| Quota (#91) | `Engine.QUOTAS` (data, `Data/Themes.lua`): a category at most `share` of the last `window` interventions, explicit ones included, of the last `span` seconds (combat 40% of 10 in 15 minutes); reason `quota:<category>` | exceptional events |
| Intrusive screens | `InCinematic`, `IsInCinematicScene`, `CinematicFrame`/`MovieFrame` visible | nobody |
| Demanding combat | in combat with a boss, in a raid, elite in an instance (`pacing.suppressInHighDemand`) | exceptional events |
| Line cooldown (id) | the rule's `cooldown` and the anti-repetition window, in the engine | nobody (it also applies to explicit ones) |

**Hunger** (#91, `Engine.HUNGER`, data): a category silent for a while multiplies the chance of its events, up to its `factor` after `after` seconds (exploration ×2 after 10 minutes, reflection ×1.5 after 15), and goes first among candidates of the same priority. Quotas and hunger are in [ADR 0029](adr/0029-specificity-tiers-themes-motifs-and-category-quotas.md).

The log of the latest decisions (`Director.log`) and the budget used appear in `/au debug` on the **Narrative Director** row. The reasoning behind the choices is in [ADR 0015](adr/0015-narrative-director-one-intervention-per-moment.md).

#### Composite situations and monologues

See [ADR 0032](adr/0032-monologues-of-whole-phrases-and-composite-situations.md).

**Composite situations** (#100). `Director:Offer` also notes every event offered in `Director.recent` (the last 300 seconds, at most 24, names and times only, never saved). When a candidate has passed the gate and the die, `Director:Compose` looks for the situations it leads (`Engine.SITUATIONS`, data in `Data/Themes.lua` or a pack's `situations = {}`): its `with` events (all) and `withAny` events (one) offered in this moment or within `within` seconds, and its `when` conditions on the candidate's context. Their ids go in `ctx.situation`. `Gateway:PickRecord` then tries first only the lines with the condition `situation` (`Engine:PickEntry(event, ctx, form, true)`, both forms, no related-event fallback) and, with none that fits, the ordinary pick. Still one line: the offers the composite line was written for are marked `merged` (once per situation), a candidate of the same moment is logged `merged` instead of `outranked`, and the record carries `situation`.

**Monologues** (#99). A rule with `kind = "monologue"` and `parts` (2-3 ids of whole phrases with `chainable`) is a candidate like any line: `Engine:Eligible` admits it when its conditions hold and `Engine:MonologueUsable` finds every part chainable, enabled, out of its cooldown, matching its own conditions and with a usable variant; a `chainable = "only"` phrase is never a candidate alone. `Engine:RenderMonologue` renders one variant of each part (`MonologueOrder`: as written, or the parts after the first shuffled with `order = "free"`) and joins them; each part counts as used. The Director sees one record, so a monologue spends one gate, one die, one slot of budget and quota and one moment of pacing. Only the narrator and the inner voice have monologues, so they never reach chat. `Engine.R1_COMPAT` switches both features off; `/au prof` counts them.

## 4. How a line is chosen

```mermaid
flowchart TD
    A["PickEntry(event, ctx, form)"] --> B["Candidates of the index:<br/>generic group + groups of the<br/>zone, class, race, mood... (#83)"]
    B --> C{"Eligible?<br/>(pack on, own pause,<br/>placeholder data, when)"}
    C -- no --> X["discarded"]
    C -- yes --> D["W = B × C × P × N × S × R<br/>(base, context, personality, novelty,<br/>style, relationship)"]
    D --> T["Tiers (#89, #138): one level drawn by share<br/>(place 50, situation 35, generic 15)"]
    T --> E["Recent lines excluded<br/>(as long as others remain)"]
    E --> F["Weighted random pick"]
    F --> G["Render: placeholders, gender,<br/>vocabulary, frame if emote"]
    G --> H{"Missing data?"}
    H -- yes --> I["weight 0, new attempt<br/>(up to 6)"]
    I --> F
    H -- no --> J["Remember: uses, recent, tone"]
    J --> K["{ text, speaker, form, id, event }"]
    X2["no candidate at all"] -.-> FB["related event (fallback, #89),<br/>then silence"]
```

- **Weight** (`Engine.Factors`, GDD §10): `W = B × C × P × N × S × R × E`. `B` = `weight`; `C` = 1 + 0.35 × conditions (plus the `C` hooks of S6c); `P` = personality (Character Soul): soft affinity of the `trait:value` tags (×1.6 / ×0.6), inner voice and irony; 0 excludes the line via `req:`, `not:` and `topic:`; neutral (1) with the neutral profile ([details](#the-character-soul)); `N` = ÷ (1 + 0.3 × recent uses), ×0.6 if the register is the same as that of the last line of the event, and the novelty of the session (#90, `Engine.ThemeNovelty`): ÷ (1 + 1.5 × presences of its theme in the last 6 interventions), ÷ (1 + 0.8 × presences of its motifs), ×0.35 if it would be the third line in a row in the same voice; `S` = depth (×0.3 if different) × register affinity of the StyleResolver (×0.5 outside the event, +25% for each zone, depth and voice preference); `R` = relationship with the person of the interaction ([see below](#relationships)): tags with the `rel.` scope as soft affinity or hard filter (0 excludes), neutral without a person; `E` = the emotional state ([see above](#the-emotional-state)): ×1.6 for a line of the dominant emotion, down to ×0.15 for a clashing one, 1 when calm or with the module off. `Engine:Weight(line, event, ctx)` returns the breakdown.
- **Specificity tiers** (#89, `Engine.Tier`, `Engine.TierPool`): each rule has a tier, deduced from its conditions or written as `tier` (0 generic, 1 situation or region, 2 zone, 3 subzone, 4 landmark). The tiers form three levels with a share of the picks each (`Engine.TIER_SHARES`, #138): **place** 50 (zone, subzone, landmark: inside it the most specific tier with `Engine.TIER_MIN` (3) lines not used recently wins, with the tiers above it), **situation** 35 (class, race, faction, mood, time, weather, level band...), **generic** 15. The pick draws one level by share, renormalised over the levels that have a line not used recently, then weighs its lines as usual; a level with fewer than `TIER_MIN` such lines competes in the level below, the generic level stands with one. So specific lines are preferred and no level with usable lines goes silent. An event with no line at all tries its related event (`fallback`, at most three steps; the record says `via`), then stays silent. See [ADR 0029](adr/0029-specificity-tiers-themes-motifs-and-category-quotas.md) and [ADR 0051](adr/0051-tiers-mixed-by-share.md).
- **Themes and motifs** (#90): a rule declares one `theme` and up to three `motifs` from the closed vocabularies of `Data/Themes.lua`. The memory of the session (`Engine.lines`: theme, motifs, voice, frame and first two words of the last 12 interventions, fading in 30 minutes) is **never saved**. It weighs `N`, keeps a variant from opening like the last 8 interventions, and weighs down a frame used in the last 8 interventions for any event; a frame with `themes` tells only phrases of those themes.
- **Character**: traits weight the lines and, for hard tags, exclude them; see [the Character Soul](#the-character-soul).
- **Style**: registers weight and do not exclude, so the neutral fallback is automatic. In emote form, a frame with registers accepts only lines of the same or a close register (`StyleResolver:Compatible`). The main register of a rule is its first one, read with `Engine.Tone(p)` (no longer a field of the rule).
- **Conditions** (`when`): see [PACK_FORMAT.md](../AzerothUnspoken/PACK_FORMAT.md). More conditions → more specific line → greater weight; a place condition also raises the tier.
- **Monologues and composite situations** (#99, #100, [ADR 0032](adr/0032-monologues-of-whole-phrases-and-composite-situations.md)): a monologue is a candidate like any line and renders a variant of each of its parts; it weighs ×0.2 while another monologue is among the last 6 interventions. With `ctx.situation` set by the Director, `PickEntry(event, ctx, form, true)` keeps only the lines whose conditions ask one of those situations (the flag `situational`); outside it they are never eligible. See [the Narrative Director](#composite-situations-and-monologues).
- **R1 compatibility**: `Engine.R1_COMPAT = true` turns off tiers, fallback, the novelty of the session, quotas, hunger, monologues and composite situations; the offline tools use it to measure before and after (`Tests/trace_picks.py --r1`, `Tests/bench_m2.py --r1`).
- **Candidates** (`Engine:Candidates`, #83): each rule is registered in the generic group of its event and form or, if its conditions ask for a zone, subzone, map, class, race, mood, creature type or time of day (the first of `Engine.INDEX_DIMENSIONS`), in the group of each value. A pick reads the generic group and the groups its context opens (`Engine:CandidateGroups`): the same rules, in the same order, as a scan of all the lines of the event. Rules with `chance`, `func` or a condition of a pack stay generic, and so do monologues (their parts' conditions may draw), so the random sequence does not change. Since #138 a pick checks each group apart and merges only the eligible rules (`Engine:EligibleFor`, `Engine.MergeByOrd`): only the generic group can draw random numbers, and it is checked in its own order. `Engine:Candidates` still gives the merged list (tests, tools). Since C0e each group is also **split by tier** when a pick first reads it (`Engine.Split`, kept until the group changes), and the composite pick reads the situational lines of the split groups (`Engine:SituationalCandidates`). The index does not depend on the language, so language and regional packs (#85, #101) add their rules to it.
- **In-memory format** (#84): a variant is a plain string unless it needs more (an empty text, a depth of its own, a text of another pack); read it with `Engine.VariantText`, `VariantOk`, `VariantDepth`, `VariantPack` or `VariantView`. Rules share their lists of events, registers, tags and depths. `RegisterPack` does not keep the pack's source tables.
- **A bounded pick** (C0e, #138, [ADR 0052](adr/0052-a-bounded-pick.md)): an event whose open groups hold more than `Engine.SAMPLE_FROM` (64) candidates, with a tier of more than `Engine.SAMPLE_SCAN` (24), is read tier by tier from the split groups: a small tier is checked whole, a large one is **sampled** (rules drawn at random without repetition and checked one at a time until `Engine.SAMPLE_KEEP` (16) hold or `Engine.SAMPLE_CHECKS` (48) were checked; a line in the window is passed over before its check). The kept rules are weighed, mixed by tier and picked as every candidate was before; the window keeps its size from the rules that hold, estimated. When the sample keeps nothing every candidate is checked, as before. So a pick costs about the same however many lines an event has; smaller events pick exactly as before, and `Engine.SAMPLE = false` checks every candidate always (the reference of the tests). The cost of a pick is gated in Lua instructions by `run_tests.py` (`Tests/perf_baseline.json`).
- **A pick that does not grow with its pools** (C0j, #138, [ADR 0057](adr/0057-a-pick-that-does-not-grow-with-its-pools.md)): the weight of a candidate is computed when the pick first reads it (`Engine.Lazy`): `Engine.TierPool` counts the fresh candidates of a tier only up to `TIER_MIN`, which draws the same level, and `WeightedPick` weighs the level drawn, so the picks are the same random number for random number and a pick weighs a few rules per tier instead of every rule kept. A group of the index of at least `Engine.SPLIT_EAGER` (64) rules keeps its split by tier (and the splits of the pool shares) as rules are registered or an area is merged, and `HidePack` cuts it in place: no pick splits a large group. `Tests/bench_pool.py` grows the large pools of the M2 session 16 times, and `run_tests.py` fails when a pick then costs more than 1.25 times its mean (1.5 times its p95) on today's pools.
- **Pool shares** (C0i, #138, [ADR 0056](adr/0056-pool-shares-the-npc-voice-and-short-lines-in-battle.md)): a system can say that some candidates keep a share of the picks in a context (`Engine:SetPoolShare(name, share, test)`; `test` reads only the rule). Before the tiers, `Engine.SharePool` keeps only the preferred candidates with that probability, when there is a preferred one outside the window and another one; the narrowed pool has a window of its own size (`KeepFor(#preferred)`), and the bounded pick samples the preferred rules of each tier apart (`Engine.SplitShare`, kept per group like `Engine.Split`). Two shares today: **the NPC's voice** in a dialogue (`npcalive.voice`, 0.6: the lines whose `other` asks `npcID`, `name`, `temperament`, `morality`, `goals` or `speech`) and **the short lines** in a battleground, an arena or a boss fight (`place.short`, 0.85: a variant of at most 80 bytes). A variant preference (`Engine:SetVariantPreference`) makes a short line say its short variant there. So a small set of lines stays heard however many lines the waves add.
- **Column store** (C0, #138, [ADR 0048](adr/0048-column-store-and-regional-packs-by-area.md)): a rule is a number, its `ord`. Its fields are columns of `Engine.R` indexed by `ord` (`id`, `shape`, `when`, `styles`, `tags`, `theme`, `motifs`, `impure`) and its variants are contiguous slots of one flat array per language (`Engine.TX[lang].v`, located by `Engine.TextRange(r, lang)`). `byEvent`, the index and the results of `Eligible`, `EligibleFor` and `Candidates` are lists of ords; the selection reads the columns, and the weight hooks get the rule loaded into one reused table with its shape as metatable. Everything else reads a rule through a **view**: `Engine.Rule(r)` or `Engine.byId[id]` give a table like the rule tables before (with `text = { [lang] = variants }`), made on demand and kept in a weak cache; a write to a shape field of a view goes to the column, its texts are copies. `Engine:Rules()`, `Engine:EventRules(ev)` and `Engine:PackIds(packId)` list rules (`pairs(Engine.byId)` shows nothing); `Engine.OrdOf(id)`, `Engine.IdOf(r)`, `Engine.TextList`, `TextCount`, `TextLangs` and `Engine.RuleUsable` read texts. A pack dropped from the top of the ords gives them back, so the columns do not grow with every change of area.
- **Shapes and shared conditions** (#138): a rule table holds `id`, `text`, `when`, `ord`, `styles`, `tags`, `theme` and `motifs` (and `impure` when true); the fields that repeat across rules (pack, events, voice, form, category, depth, weight, cooldown, specificity, tier, the monologue fields) are in its **shape**, an interned table that is its metatable, so `p.speaker` reads as before. A write to one of those fields gives that rule a copy of its shape (copy on write); `pairs(p)` shows only the rule's own fields. Rules with the same conditions share one `when` table. `Engine.ShapeOf(p)` returns the shape; `Engine:DropPack` releases the shapes and conditions of the pack.
- **Memo of one pick** (#157, `Engine.MEMO`): during a pick nothing that the weight reads changes, so `Eligible` answers each shared table of pure conditions once and, in a pick that weighs at least `Engine.MEMO_MIN` (128) rules, `ScoreMemo` computes the factors once per shape, registers, tags, theme and motifs (C, P, R, E only when every hook of the factor is *pure*, see below), with the operations of `Score` in the same order: the same weights, so the same picks (with every hooked factor pure, a rule never used is one lookup: `W0`, #138). A rule whose conditions table the memo already found false is skipped before any other check. `Engine.MEMO = false` switches all of it off, and checks the merged candidates instead of the groups apart; `Tests/TestScale.lua` runs the same seeded picks both ways and requires the same trace.
- **Memory**: `NS.cdb.memory` (`uses`, `last`, `variant`, `recent`, `lastTone`), per character, bounded (#86): `uses` fade at every login (`DecayMemory`, ×0.75) and keep at most `Engine.USES_MAX` (512) entries, `variant` (last variant used) only for phrases in `uses`, `last` only for entries with a running cooldown. The window of recent lines is about 60% of those available, at most `pacing.recentPhraseWindow` (30). No text is saved.
- **Voice (`speaker`)**: `narrator`, `inner`, `character`, `npc`; each rule declares it (if missing it is inferred from `form`: `say` → `character`, `emote` → `narrator`, with a validator warning). A spoken line placed in a frame is `narrator`. The `inner` and `npc` voices never become proposals for the chat.
- Silence is a valid outcome: if no line is eligible, the engine returns `nil`.

### The Character Soul

`Systems/Personality.lua` gives the character a voice of its own (GDD §7.1, [ADR 0016](adr/0016-character-soul-opt-in-traits-and-total-rp-3-with-consent.md)). Everything is optional: with no choices the profile is **neutral** and the narrator stays as it was.

```mermaid
flowchart LR
    E["Explicit choice<br/>(archetype, traits, /au soul)"] --> M
    T["Total RP 3<br/>(own public profile only,<br/>with consent)"] --> M
    G["Game data<br/>(no tendency in S5)"] --> M
    M["Traits.Merge<br/>per trait, the first wins;<br/>topics to avoid are united"] --> S["ctx.soul"]
    S --> P["P factor of the weight<br/>soft affinity · hard filters"]
    S --> R["Register preferences<br/>(StyleResolver)"]
    S --> C["soul condition"]
```

- **Traits** (R4, [ADR 0031](adr/0031-intensity-traits-emotional-state-and-the-tone-of-a-return.md)): ten intensities from 0 to 100 that can coexist: `idealism` (cynical <-> idealist), `concreteness` (dreamer <-> pragmatic), `optimism` (pessimist <-> optimist), `altruism`, `stoicism`, `ambition`, `spirituality`, `patriotism`, `curiosity`, `vengefulness`; plus irony (a scale), inner voice and topics to avoid (a set). Archetypes are **presets**: choosing one fills the sliders, editing one makes the profile "custom (from ...)". A change takes effect immediately. A saved S5 profile (version 1) is converted once (`Personality:Migrate`): each old choice becomes intensities that still satisfy it.
- **Old choices, derived.** `temperament`, `morality`, `faith`, `motivation` are no longer saved for the character but stay as tag vocabulary: each value is a rule on an axis (`temperament:stoic` = `stoicism >= 67`), read from the axes when the profile has not chosen it. The interlocutor (S6c) still chooses temperament and morality.
- **Tags on lines** (`tags` field): `trait:value` and `axis>=n` / `axis<=n` soft affinity, **graded**: ×1.6 inside the band or past the threshold, ×0.6 at 20 points or more away, in between near the edge; never zero. `req:trait:value`, `req:axis>=n` (the line asserts something about the character: it comes out only if the profile says so), `not:...` and `topic:topic` are **hard** filters (factor 0). A line that only a strong trait may say uses the conditions `traitMin` / `traitMax` instead, so it is not even a candidate for a neutral profile. Tags without a colon stay descriptive. The validator checks the affinity tags.
- **Priority** (GDD §8), trait by trait: explicit choice > Total RP 3 > game data > neutral values; the summary (`/au soul list`) says the source of each trait.
- **Total RP 3**: only with the `personality.trp3` consent and the `totalRP3` module on; it reads only `characteristics/PS` of your own profile and never writes. If the API is missing or changes, the layer disappears and the choices remain (capability `integration:totalRP3:traits`).
- **Reuse**: `Engine/Traits.lua` knows nothing about the player. S6c uses it for `ctx.other` (tag scope `other.`) and for place tags (scope `place.`), S6b for the relationship axes.
- **Interface**: `/au soul` opens `UI/ProfileFrame.lua` (archetype, a slider per intensity, inner voice, topics, consent, neutral profile); `/au soul list | neutral | archetype <id> | trp3 on|off | <trait> <0-100|low|mid|high|-> | avoid <topic>`; the old words (`/au soul temperament stoic`) set the matching axes.

### The emotional state

`Systems/Emotion.lua` gives the character a mood that events change and time heals ([ADR 0031](adr/0031-intensity-traits-emotional-state-and-the-tone-of-a-return.md), owner decision D8).

```mermaid
flowchart LR
    EV["Director:Offer(event)"] --> AP["Appraisal rules<br/>(Data/Emotions.lua)<br/>event + conditions -> gains"]
    SO["ctx.soul<br/>(stoic rises slower...)"] --> AP
    AP --> ST["State: value + GetTime()<br/>per emotion, decays by half-life<br/>(computed on demand)"]
    ST --> CE["ctx.emotion<br/>dominant + intensities"]
    CE --> C1["emotion · emotionMin · emotionMax"]
    CE --> E1["E factor: emo: tags<br/>match ×1.6 · clash ×0.15"]
    CE --> R1["register preference"]
    ST -. "slow and ≥ 0.3:<br/>{ v, at = time() }" .-> SV["cdb.emotion"]
```

- **Emotions**: serene, happy, determined, curious, worried, tense, furious, melancholic, nostalgic, admiring, each from 0 to 1 with its own half-life (tense 3 minutes ... melancholic 2 hours). No timer: the value is decayed when read.
- **Appraisal**: `Director:Offer` appraises every spontaneous event before its line is chosen (death, resurrection, low health, battle, victory, level up, quest, first visit, a return to a place of a bad memory, landmark, inn, long flight, dawn, dusk, prayer, a known player, weather). Rules are data: `{ event, when?, gain = { emotion = -1..1 } }`. The personality multiplies a rise (`modulation`): a stoic character rises more slowly, an optimist worries less, a vengeful one burns faster.
- **Lines**: conditions `emotion` (the dominant one), `emotionMin`, `emotionMax`; the `E` factor (a line of the dominant emotion weighs more, a line of a clashing emotion much less, `temperament:cheerful` counts as happy); a register preference for the dominant emotion. These conditions do not raise the specificity tier.
- **Off**: the module `emotion` (settings, `/au emotion off`). Then `ctx.emotion` is nil, E is 1, every emotion condition is false and the saved values are cleared: the narrator behaves as before R4. `Engine.R1_COMPAT` switches it off too.
- **Saved**: only slow emotions at 0.3 or more, as a number and `time()`; decayed at login by the time away. Never the cause, never text (ADR 0017).
- **Debug**: `/au debug` has an **Emotion** line (state, dominant, last cause, what is saved); `/au emotion [on|off|reset]`.


### Living Memory

`Systems/LivingMemory.lua` gives the character continuity across sessions (GDD §7.4, [ADR 0017](adr/0017-living-memory-selective-memories-and-honest-recall.md)). Only significant moments, never every click, never chat text.

```mermaid
flowchart LR
    B["Bus: WORLD_ENTER, ZONE_ENTER,<br/>PLAYER_DEATH, LEVEL_UP"] --> LM["LivingMemory"]
    LM --> S["Session<br/>(in memory only)"]
    LM --> P["cdb.memories<br/>memories · places · flags"]
    P --> X["ctx.memory<br/>(true data only)"]
    X --> R["Line conditions<br/>firstVisit · repeatVisit · lastVisitBad<br/>visitsMin · daysSinceLastVisit · remembered"]
    LM -- "return to a known place" --> D["Director: memory_return<br/>(priority: memory recall)"]
    X --> G["Event guard<br/>without a true memory: no line"]
    P --> J["Journal (UI/JournalFrame)<br/>and manual export"]
```

- **What is remembered**: first visit to a zone (more so if it is a capital), return after a day, a visit that ended badly (death or flight), deaths, levels (a milestone every ten). Places keep their counts (visits, deaths, outcome) separate from the memories: compacting the memories does not make a place forgotten.
- **Limits**: 500 ordinary memories (compaction of the least significant down to 450), 200 permanent, 300 places, 60 session moments. Reset has five targets, always with confirmation.
- **Honest recall**: memory conditions read `ctx.memory`; recall events (`memory_return`) have a guard in the engine and the validator requires a memory condition on their lines. Recall has the priority of §10 and beats the zone atmosphere in the same moment.
- **Privacy**: no chat source, no free text; `Record` and `Sanitize` admit only the expected fields.

### Relationships

`Systems/Relationships.lua` keeps the relationship with people ([ADR 0018](adr/0018-multi-axis-relations-automatic-npcs-and-user-chosen-players.md)). The axes are scales of `Engine/Traits.lua` (scope `rel`); labels, disposition, register and increments are data in `Data/Relationships.lua`.

```mermaid
flowchart LR
    W["Client: GOSSIP_SHOW, QUEST_*, MERCHANT_*,<br/>TAXIMAP_OPENED, TRAINER_SHOW, merchant hook"] --> B["Bus: NPC_INTERACT, QUEST_STATE"]
    B --> N["npcID from the GUID<br/>(secret or non-creature: nothing)"]
    N --> I["Increments: gain × decay^n × temperament,<br/>daily cap × temperament, decay"]
    I --> D["cdb.relationships<br/>npcs · players"]
    G["Group, trades, TRP3 profiles,<br/>private replies (name only)"] --> C["Proposals<br/>(session only)"]
    C -- "user click" --> D
    U["Window / commands<br/>(user actions)"] -- "writes user" --> D
    E["Group, trade, duel, invite, emote at us,<br/>target (players already listed)"] -- "writes seen only" --> D
    D --> X["ctx.relation · ctx.rel · ctx.disposition<br/>ctx.isKnown · ctx.groupRelations<br/>ctx.relFeelings · relDaysSince · relMetHere · relShared<br/>relMetLevels · relMetDays · relMetTime · relMetWeather<br/>relPromiseDays · relOathbroken · oathbreakerHere<br/>relFavour · relNick"]
    X --> R["Conditions, {relation}, R factor,<br/>register by familiarity, relation_npc, relation_player"]
```

- **Axes**: `familiarity`, `fear` and `attraction` 0…100; `trust`, `respect`, `affection`, `loyalty` −100…100. Attraction is optional (off by default).
- **Derived label**: the first rule, by priority, that holds; a label chosen by hand takes precedence. **Disposition**: weighted average −100…100 in nine bands.
- **NPCs** are automatic (`relations.npcAuto`); **players** only with a user action (`R:AddPlayer(name, "user")`) or with the explicit option "register automatically".
- **Privacy**: no chat or whisper text (of a private reply only the name is read), nothing over the network, proposals are not saved.
- **Interface**: `/au relationships` opens `UI/RelationsFrame.lua`; the pages are List, People met and Options.
- **Temperament** (N2, #214, [ADR 0036](adr/0036-npc-temperament-visible-levels-and-the-first-meeting.md)): `R:Temper(npcID, rec, source)` gives two multipliers from `temperament` in `Data/Relationships.lua`. `gain` (on every automatic gain and on its daily cap, both ways) is the curated `warmth` of `Data/NPCs.lua`, else role × personality, times the race factor; `forget` (on the familiarity lost per day; the days of grace are divided by it) is the curated `forget` times the race factor. Role: the user's, the curated one, the saved or session one, or the one the source shows (`binder` → innkeeper). Race: the curated one, or the token the client gave at an interaction (kept as `race`). Clamped to `min`…`max`.
- **The cap, the day and the decay** (FX-6): `R:CompactNPCs` keeps at most `MAX_NPCS` NPC records and never removes one `R.KeptNPC` protects (a label, note, tags, feeling, chosen `traits`, a role with `roleSource = "user"`, a promise or oath, favour, nickname, grudge, the hearth, a romance; #347). The session keeps a count and a town index of the records (bound to the `npcs` table, rebuilt on a new one; `R:NewNpc`, `R:IndexTown`, `R:NpcsOfTown`), so a meeting does not count every record and `R:Esteem` reads only the town's NPCs; when the kept records alone pass the cap, the next attempt waits for `COMPACT_SLACK` more (#482). The day of the daily caps and of the decay is the character's local day (`R.Day`, the offset read from `date`, #487). `R:Decay` applies at most `decay.maxStepDays` (30) days in one step, so a clock far ahead cannot wipe familiarity (#421). The own realm of player keys is kept only once read (#422).
- **The names of players** ([ADR 0070](adr/0070-names-of-players-shown-as-anna-bell-saved-as-anna-bell-forever.md)): `R.PlayerKey(name, second)` is the one place that makes a key and `R.ShownName(key)` the one that reads it back. Without realms (WoW Forever) the key is `Name-Surname-Forever` and the second result of `UnitName`/`UnitFullName` is the surname; with realms it is `Name-Realm`. `R.IsOwnKey` knows the character itself, read from the unit each time. `R:Sanitize` converts the keys saved in an older form at each load (`ConvertNames`: the account's list first, before the clean-up of the GUIDs and the limits), joins two records of one person, leaves two GUIDs apart, and keeps each record as it was in `oldNames`, which follows the list (`KeepOldNames`, `MoveOldName`). The versions of the data do not change.
- **First meeting** (N2): a new NPC record keeps `met = { time, weather, zone, mapID, level }` (`R:Circumstances`, every reading through Compat, an unreadable weather absent). `R:MetContext` adds `ctx.relMetLevels`, `relMetDays`, `relMetTime`, `relMetWeather` for the `relation_npc` recall lines.
- **Visible levels** (N2): the disposition bands are the levels (`R:Level`). `RecordNPC` compares the band before and after an interaction: `R:LevelChanged` leaves a `relation_level` memory (tokens only, once per NPC and band, for the `levels.memorable` bands) and a notice (`NS.Notices:ShowAfterFight`, never chat): `levels.perSession` per session, `levels.npcHours` per NPC (saved as `levelT`), held during combat and shown on `COMBAT_END`, silent under a cinematic, with the narrator off, paused or at intensity 0, off with `relations.levelNotices`. The user's sliders never announce.
- **Romance** (N3, #215, [ADR 0037](adr/0037-romance-with-npcs-opposite-sex-and-the-vow.md)): only with `relations.attraction` on. `InteractionNPC` also reads the NPC's sex and creature type (`R.Kin`, through Compat), kept for the session in `R.session.kin` (never saved). `R:RomanceEligible` is a fixed rule: both sexes known and opposite, humanoid (id 7 or a name in data). In `RecordNPC`, `R:Romance` adds attraction from the sources of `romance.gain` (no merchant) when the NPC was already at `romance.minLevel` and the interaction gave nothing negative, through `R:Increment` with a row of its own (`"romance"` in `rec.today`) and the temperament. `R:Vow` (attraction at `romance.vow.attraction` and derived label `lover`): `rec.noted.vow`, a permanent `relation_vow` memory with no name, one notice (`NS.Notices:Show`); `ctx.relVowed` and the condition `relVowed`.
- **Active romance** ([ADR 0061](adr/0061-active-romance-flirt-answers-an-affinity-table-one-beloved-and-three-tone-tiers.md), spec [romance.md](specs/romance.md)): `Systems/Romance.lua` (`NS.Romance`), loaded after the other systems, on top of the passive romance. Its numbers are `Data/Romance.lua`, merged by `R:RegisterData` into `Ro.config` (`Ro:Merge`); the increments `romance_*` are ordinary rows. Settings in the account: `relations.romanceActive`, `romanceTone`, `romanceAdult` (the consent `romance_adult` of `Core/Consent.lua`). `Ro:Gate` checks the gates each time (the axis, the setting, the soul's `avoid`, `R:RomanceEligible`, `romance.exclude` and `romance = false` in the register, the band, `rec.foe`, a calm moment, the rests). Flirts are registered with `NS:RegisterDialogues({ flirts })` (`Ro:RegisterFlirts`) and checked by `Ro:Check` inside `N:Check` (no neutrality test; a script choice with `romance` is an error). `ComputeChoices` adds `Ro:Flirts` after the neutral answers; `N:ChooseFlirt` runs `Ro:Answer` (the score `Ro:Score`: base, race, class, soul, relation, stage, situation, mood, momentum, random; welcome, cold, refuse and their effects, `Ro:MaybeJealous`), then `Ro:Reply` (event `npcd_romance_<outcome>`) and `Ro:Inner` (event `romance_inner`, Director); a moment answer ends the dialogue (`End("romance")`) and opens `NS.RomanceFrame`. `Ro:DueMoment`, `Ro:DateOptions`, `Ro:Decide` and `Ro:Scene` (event `romance_scene`) serve the popup; `Ro:BreakUp` the player's break-up. Every romance line is picked at one tier (`ctx.romanceTier`, `Ro:PickTier` up to `Ro:TierCap` = min(`Ro:AllowedTier`, `Ro:SituationTier`)). Hooks in `Systems/Relationships.lua`: `R.CleanRomance` (in `CleanRecord`), `R.SanitizeRomance` (version 10, the migration and `relationships.beloved`), `R:RomanceMet` (after `RecordNPC`: `Ro:Advance`, a waiting jealousy), `R:RomanceHoldsVow` and `R:RomanceVowed` (around `R:Vow`), `R:RomanceContext` and `R:RomanceWorldContext` (`ctx.romanceStage`, `romanceBeloved`, `romanceOther`, `romanceJealous`, `romanceNight`). `N:Identify` reads the kin from the target (`R.Kin("target")`). Nothing is offered until the interface says it can draw it (`NS.DialogueFrame.ROMANCE`, `NS.RomanceFrame`, R2). Step R2: `UI/DialogueFrame.lua` draws a flirt as a FlatButton of the kind `romance` (`W.BUTTON_KINDS.romance`, the token `voice-romance`) with the heart and a tooltip, five buttons and the keys *NPC answer 4-5*; `UI/RomanceFrame.lua` (`NS.RomanceFrame`, frame `AzerothUnspokenRomance`, strata DIALOG, Esc through UISpecialFrames, closed by `COMBAT_START`, `PLAYER_DEATH`, `WORLD_ENTER`) shows a moment (`RF:Open`), the date options, the choice (`RF:Choose` → `Ro:Decide`, `Ro:Scene` or the interface's `rom_scene_<moment>_<phase>`) and the fade to black (`RF:FadeToBlack`); Settings > Romance (`opt_romance_*`: the switch, the tone segment, the consent `romance_adult`, the pack's state from `Ro:PackWord`); the Relationships detail shows `Ro:Text` and the danger button **End the romance** (`frame.dEndRomance`, a Dialog, `Ro:BreakUp`); `/au romance` is `Ro:Command` (group Character). Step R3: the content, pack `base_romance`: `Data/RegistryRomance.lua` (133 rules of the six romance events, each at a tier), the texts in `AzerothUnspoken_enUS|itIT/Romance.lua`, the flirts in `Data/RomanceFlirts.lua` (offered only while their pack is on, like lines); `Ro:Person` puts the NPC's name and sex in the context of every romance line (`{other}`, `{og:}`); the popup colours the NPC's quoted words (`RF.Voiced`); `romance.exclude` lists the children. Step R4: the 18+ pack `AzerothUnspoken_Romance18` registers every part through `Ro:Register18(pack, fn)`: `fn` runs only while `Ro:AdultOn()`, and `Ro:Sync18` (called by the consent, on and off) drops the 18+ packs (`Engine:DropPack`, `Ro:DropFlirts`) when it goes off and runs them again when it comes back; the validator refuses tier 3 outside a pack with `romance18 = true` and anything but tier-3 romance lines inside one (`romance18`); `tools/package_release.py` zips a folder with `X-AzerothUnspoken-Romance` apart from the main zip (`Tests/check_package.py`). Same-sex flirts ([ADR 0062](adr/0062-same-sex-flirts-an-npc-always-declines-in-its-own-words.md)): `R:SameSexFlirtEligible` (a humanoid of the character's own sex) is a second eligibility next to `R:RomanceEligible`; only `Ro:Flirts` and `Ro:Answer` ask `Ro:Gate(npcID, { sameSex = true })`, whose fourth value says so; `Ro:AnswerSameSex` always refuses (no score, no attraction), keeps the stage `samesex` and the attempts `ss` (`relationships.version` 11), and from `romance.samesex.insist` applies `Ro:Cool` (the row `romance_insist`, undone below `romance.samesex.floor`); `Ro:Reply` picks `npcd_romance_samesex_insist`, then `npcd_romance_samesex`.
- **Promises and oaths** (N4, #216, [ADR 0038](adr/0038-promises-oaths-and-the-oathbreaker-mark.md)): `QUEST_STATE` accepted after an NPC's quest dialogue → `R:Promise` (`relationships.promises[questID] = { npc, t, r?, oath?, map? }`, ids and times only); turned in → `R:KeepPromise` (relief notice when late to the giver, `oath_kept`); removed → `R:QuestRemoved`, settled by `R:SettlePromises` after `promises.settle` seconds (at once after the `C_QuestLog.SetAbandonQuest`/`AbandonQuest` hooks; never for a quest flagged completed) → `R:BreakPromise` (`promise_broken`, or `oath_broken` plus `oathT` on the NPC, `relationships.marks[mapID]` and a `relation_oath` memory). `R:Affect` applies those increments with the temperament without counting a meeting. `R:MarkTrust` multiplies positive trust gains while a mark fades; `R:MeetPromises` (on `NPC_INTERACT`) gives at most one notice (`NS.Notices:Show`): the NPC or the place remembers an oath, or a promise open `remindDays`. `R:PromiseContext` adds `ctx.relPromiseDays`, `ctx.relOathbroken`; `R:Context` adds `ctx.oathbreakerHere`. Numbers in `promises` of `Data/Relationships.lua`; option `relations.promiseNotices`. `QUEST_REMOVED` is a source of this module now; World rereads the log on the `removed` state.
- **Favours and nicknames** (N5, #217, [ADR 0039](adr/0039-favours-and-nicknames.md)): on `NPC_INTERACT`, after `R:MeetPromises`, `R:MeetFavours` does at most one thing: completes an open favour (`return` from its wait on, `visit` once its zone was reached), gives a nickname (`R:GiveNickname`: a named NPC at `nicknames.band`, an id from `R:PickNickname` by deeds, then class, race and anyone's lists, kept as `rec.nick`), or asks a favour (`R:AskFavour`: a named NPC at `favours.band`, one per NPC, `perSession`, `max`, `restDays`, `chance`, templates by role; `rec.favour = { k, t, e, map?, zone?, s? }`). `R:FavourBought` (the `BuyMerchantItem` hook) completes `buy`; `R:FavourPlaceCheck` on `WORLD_ENTER`, `ZONE_ENTER` and `REST_CHANGE` completes `rest` and notes `visit`. `R:CompleteFavour` applies `favour_done` through `R:Affect` and records `relation_favour`; a lapsed favour goes silently (`R:LapseFavour`, also in `MaintainAll`). Asks and nicknames happen only when a notice can be shown (`NS.Notices`) (options `relations.favours`, `relations.nicknames`). `R:FavourContext` adds `ctx.relFavour` and `ctx.relNick` (placeholder `{nickname}`). Data: `favours`, `nicknames` in `Data/Relationships.lua`.
- **Hostility** (N1, #213, [ADR 0041](adr/0041-hostility-grudges-betrayal-witnesses-and-guest-right.md)): `Systems/Hostility.lua` keeps a fight in memory (`R.Watch`: the target's snapshot from `TARGET_CHANGED`, the opening blows from `FOE_SIGNAL` (its own sources for `PLAYER_ENTER_COMBAT` and `UNIT_COMBAT`; `UNIT_COMBAT` is registered for the character and the target only and is quiet once the fight is engaged and past its opening window, #481) and `SPELL_SENT`, the witnesses read from the nameplate units at `COMBAT_START`, the death from `FOE_DIED` (its sources for `UNIT_DIED` and `PARTY_KILL` compare GUIDs and publish none; a `UNIT_DIED` with no killer counts as the character's only when the unit is still the target, the character is alive, alone and not tapped out, #349, as in `Systems/Nemesis.lua`)); `COMBAT_END` waits `hostility.linger` seconds, then `R:Hostility(fact)` applies `increments.attack`/`attack_host`/`kill`/`attack_witnessed` (rows in `towns.word.skip`), drops a named NPC to `hostility.grudge.drop`, writes `rec.foe`, adds `hostility.word[kind]` to the town's word when witnessed (or the host was struck), marks `town.betray`/`town.host`/`town.foe`, records `relation_host`, and shows one `R:FoeNotice` (option `relations.hostilityNotices`). `R:Increment` and `R:Hear` ask `R:GrudgeLimit` for a positive change of an NPC with `foe` (ceiling for ever with `relations.eternalGrudge`, else for `grudge.graceDays`, then `grudge.redeem`); `R:MarkTrust` multiplies by `R:BetrayalTrust`. `R:SetHome` on `binder`, `R:Home` checks `GetBindLocation`, `R:CheckHome` on the place events. Context: `ctx.relFoe` (`R:FoeContext`), `ctx.townBetrayed`, `ctx.townFoe`, `ctx.homeReturn` (`R:HostilityContext`).
- **Local reputation** (N6, #218, [ADR 0040](adr/0040-local-reputation-word-titles-and-rivals.md)): `R:TownHere` gives the town (a capital's city by `Place.zones[zone].capital`, else the subzone folded by `towns.aliases`; none in the open or an instance). `RecordNPC` puts the NPC in it (`rec.town`), lets them `R:Hear` the town's word (`relationships.towns[name].word`, minus what they already `heard`), counts a `quest_turnin` there, and after the gains `R:Spread`s `towns.word.share` of them (both ways, within `word.limit`, never from a source in `word.skip`) and `R:UpdateTitle`s the town: `R:Esteem` sums the NPCs' dispositions (each within `perNpc`) and `perQuest` per quest; titles in `towns.titles`, kept above `keep` x their threshold, none new while `R:CityMark(town.map)` (N4) lasts, the first time a permanent `relation_title` memory. `R:Affect` (N4's promise rows) spreads and updates too. Curated pairs from `NS:RegisterRivalries` (`R.rivals`): `R:NoticeRival` at a counted meeting applies `rival_noticed` once per rival (`rec.rival`). Local notices (`R:LocalNotice`, option `relations.localNotices`, `towns.perSession`) wait in `R.localQueue` until the meeting is settled and only the most important is shown. `R:TownContext` adds `ctx.townName`, `ctx.townWord`, `ctx.townTitle`, `ctx.townTitleName` (`{title}`); `R:RivalContext` adds `ctx.relRival`. `relationships.version` 6 (after N5's 5).

#### Player records: `user` and `seen` ([ADR 0026](adr/0026-player-records-user-choices-apart-from-observations.md))

`relationships.version` is 13 (13 adds the pet field `species`, the creature id of its kind read from its GUID, never the GUID, and the counter of pet ids `petNext`, #426, FX-6; 12 keeps the romance stage `none` while a wait runs and adds the same-sex wait `sst`/`ssc`, #424, #353; 11 adds the romance stage `samesex` and its attempts `ss`, ADR 0062; 10 adds `romance` and `beloved`, ADR 0061; 9 adds `seen.guid` of players, #112; 3 adds `met`, `race` and `levelT` to NPC records, N2; 4 adds `promises`, `marks` and `oathT`, N4; 5 adds `favour`, `favourT`, `favourN`, `quests` and `nick`, N5; 6 adds `towns` and the NPC fields `town`, `heard`, `rival`, N6; 7 adds the NPC field `foe`, `home` and the town fields `betray`, `host`, `foe`, N1; 8 adds `pets`, `letterT` and the NPC fields `mourned`, `letter`, N8; nothing to migrate from 2 to 7). A player record is `{ source, noted, user, seen }`; NPC records stay flat.

| Block | Holds | Written by |
|---|---|---|
| `user` | `axes` (by hand, sparse), `label`, `feeling` (up to two), `note`, `tags`, `traits`, `role` | **only** the user actions: the setters behind `Edit` in `Systems/Relationships.lua`, `AddPlayer`, `Interlocutor:SetTrait`, and the shaping of loaded data (`MigrateV1`, `CleanRecord`) |
| `seen` | `first`, `last`, `count`, `kinds` (encounters by type), `facts` (ring of the last 5: kind, map id, zone, time; no text), `guid` (the observed player GUID, an identity aid, [ADR 0047](adr/0047-observed-guid-as-an-identity-aid-for-players.md): never shown, exported or sent, never in the shared list) | `R:Observe`, `R:NoteGuid` and `R:ForgetObservations` |

- **The GUID as an identity aid** (#112, [ADR 0047](adr/0047-observed-guid-as-an-identity-aid-for-players.md)): identity stays the name (`R.PlayerKey`); `R.UnitGuid(unit)` reads the GUID through Compat (a secret identity is not read, a secret, malformed or creature GUID is unknown), from the group scan and the target only (never proximity). `R:NoteGuid(key, guid)` stores it for a listed person and compares it afterwards: the same name with another GUID or the same GUID under a new name becomes an identity question in `R.session.identity` (memory only, at most 12, `R:IdentityList`) that only the user answers (`R:AcceptIdentity` replaces the GUID or moves the record, `R:KeepIdentity`); three mismatches in a session stop the aid until the next login (`relations.guidAid`, `/au relationships guid on|off|clear`). Removing a person, `R:ForgetObservations`, reset and `R:ClearGuids` drop the GUID. Loading: version 9; older files' GUIDs are not trusted; two people never share one. **Stability in game is unconfirmed (#111).**
- **The software never writes `user`.** Proved by `Tests/TestPlayers.lua` (every automatic path over a full record, with a control) and by `Tests/check_user_block.py` (a source check with a short allowed list of writers). Suggestions of the future are proposals the user accepts through the same setters.
- **Encounters** (`R:Observe`, #108): only for a player **already in the list** (nothing creates a record, D11). `group` (a listed player joins), `trade`, `duel`, `invite`, `emote` (aimed at us), `whisper` (the recipient's name) and `target` update `last`, `count` and `kinds`; `group_combat` (a fight in a group with listed players) updates `last` and `kinds` only. The same kind with the same person within 10 minutes is one encounter. The group is read once, a second after the last roster update.
- **Feelings** (#109): `trust`, `liking`, `wariness`, `fear`, `resentment`, `gratitude`, chosen by the user (the tag `rel.feeling:<id>`, a set; the condition `feeling`). Each has a preset of axes the user can ask for. The label `ally` is `manualOnly`. The `R` factor drops a `warm` line for a negative feeling.
- **`relation_player`** (#106): `R:Recognize(key)` offers one Director candidate per person and session, on joining the group, an interaction aimed at us and, if the user turns it on (`relations.recognizeTarget`), the target. The observation is recorded even when the narrator stays silent.
- **Conditions from the observations** (#110): `ctx.relDaysSince`, `ctx.relMetHere` and `ctx.relShared` come from `seen` and from `session.prior`, the state before the session's first meeting.
- **Migration**: `R.MigrateV1` (version 1 → 2) runs in `Sanitize`; data of a newer version stays read-only.

#### Proximity: nameplates and mouseover ([ADR 0030](adr/0030-proximity-session-proposal-and-account-shared-list.md))

```mermaid
flowchart LR
    O["relations.proximity<br/>(off by default)"] -- "on: AddSource" --> S["NAME_PLATE_UNIT_ADDED<br/>UPDATE_MOUSEOVER_UNIT"]
    S --> F["ProximityReady: option, 60 s pause,<br/>10 per session"]
    F --> T["someone to find? · throttle per unit<br/>and global (20 a second)<br/>player, identity not secret, one name read"]
    T -- "listed and not yet recognised<br/>(or a TRP3 profile)" --> P["PROXIMITY_UNIT → R:Nearby"]
    T -. "a stranger: dropped here" .-> NO2["nothing published"]
    P -- "listed (character or shared)" --> RC["R:Recognize<br/>once per person and session"]
    P -- "not listed + TRP3 consent<br/>+ profile in the registry" --> SG["R:Suggest 'proximity'<br/>(memory only)"]
    RC --> DIR["Director: relation_player<br/>(budget, moment, chance)"]
    P -. "never" .-> NO["no record · no seen · no count<br/>nothing about strangers"]
```

- The two client events are registered **only while the option is on** (`EventBus:AddSource` / `EventBus:RemoveSource`, `R:ApplyProximity`); with it off the client does not call the addon for them.
- `R:Nearby(unit)` reads nothing from a unit whose identity is secret (`Compat:IsUnitIdentitySecret`), and drops a secret name or realm. A listed player goes through `R:Recognize` (the guard shared with the group, the interactions and the target); with the Total RP 3 consent of S6c an unlisted person with a TRP3 profile becomes a session suggestion (`source = "proximity"`).
- It **writes nothing** (a sighting is not an encounter) and keeps nothing about a stranger, not even in memory. "Register by itself" does not apply: `R:Suggest` never registers.
- Limits: `R.PROXIMITY_GAP` = 60 s between proposals and `R.PROXIMITY_MAX` = 10 per session; a person already recognised costs none of the budget.
- A crowd costs almost nothing (#164): the source passes a unit through `R:ProximityReady`, then `R:ProximityHasTargets` (a listed player in the character's or the account's list, or the TRP3 consent: constant time, so with an empty list not even a name is read), then `R:ProximityAllow` (a unit token is looked at again after `R.PROXIMITY_UNIT_GAP` = 0.5 s; all units together get `R.PROXIMITY_LOOKUPS` = 20 lookups a second, a bucket of `R.PROXIMITY_BURST` = 20), and only then reads the name once. A stranger, or a person already recognised this session, is never published. The limiter keeps a time per unit token and counters (`/au debug` shows "throttled"), never a name. In a flood a single sighting of a listed player may be dropped by the throttle; the next one is looked at. `Tests/bench_proximity.py` measures a synthetic crowd.
- The sources unregister themselves when the module or the option is found off (`R:ApplyProximity`), and the settings window and `Config:ApplyPreset` call it when the relations module changes.

#### The list shared in the account ([ADR 0030](adr/0030-proximity-session-proposal-and-account-shared-list.md))

`relations.sharePlayers` (off by default; two steps with a warning to turn on) keeps the **choices** about people in `AzerothUnspokenDB.sharedPlayers` and shares them between the account's characters.

| Layer | Where | Holds |
|---|---|---|
| character (always, the default) | `cdb.relationships.players` | `user` (choices), `seen`, `noted`, `scope` |
| shared (opt-in) | `gdb.sharedPlayers = { version = 1, players = { [key] = { source, user } }, oldNames? }` | choices only: no observations, no journal flags |

- **Precedence**: a character record with choices of its own (non-empty `user`, or `scope = "character"`) wins **as a whole**; otherwise the shared block counts. Blocks are never mixed field by field. `R:Get("player", key)` returns the real character record, or a view (`rec.view`) whose `user` is the shared block and whose `seen` is this character's; `R:ScopeOf(key)` says which one counts.
- **Writes** go to the block that counts (`Edit` calls `R:Adopt` to make the shared record on demand); `R:SetScope` switches a person between *shared* and *character*. Only user actions put people in the shared list (`AddPlayer` with sharing on, `SetScope`, `ShareAll`).
- **Migration and the way back**: turning it on moves nothing; `R:ShareAll` moves this character's choices up (the character's own win where the account has choices); `R:CopySharedHere` copies the account's choices into the character. **Off** keeps the account list intact and unused.
- Listing, counts, the window and the export use the union of the layers; `Remove person` with sharing on removes from both; `reset players` clears the character's records and `reset shared` the account's list.

### NPC Alive

`Systems/NPCAlive.lua` and `UI/DialogueFrame.lua` ([ADR 0020](adr/0020-simulated-dialogue-and-real-dialogue-npc-alive.md)) are the ambient dialogues: a **simulated** micro-dialogue with an identifiable NPC, in a separate window, never in chat.

```mermaid
stateDiagram-v2
    [*] --> idle
    idle --> offered: valid interaction (button) or command
    offered --> opened: the player presses "Listen"
    offered --> ended: expires (20 s), closes, combat, quest
    opened --> choice: opening line and replies
    choice --> response: the player chooses (flag, relationship)
    response --> choice: the response has more replies
    response --> ended: closing
    choice --> ended: x, 120 s idle, combat, death, zone, other NPC
    ended --> idle
```

- **Identity**: the `npcID` from the GUID. *Specific*: it is in `Data/NPCs.lua` (or the user gave it a role). *Archetype*: the role is proven by the current interaction (merchant, flight, training, innkeeper setting the home) or one already done with the same NPC; gossip alone is not enough. Players, hostile creatures, dead NPCs, secret identity and unreadable GUIDs: no dialogue.
- **Scripts** (`Data/Dialogues.lua`): per archetype (`innkeeper`, `merchant`, `guard`, `flightmaster`, `trainer`) or per `npc:<npcID>` (with `extends`), nodes with the event of the lines and the replies they offer; each reply has a neutral IT/EN label, the target node, a narrative flag and a relationship source. Checked by `NPCAlive:Check()` and by the validator (`badDialogue`).
- **Voice** (`Data/RegistryDialogues.lua`, texts `Texts/General/Dialogues.lua` and the race files): engine rules with `speaker = "npc"` and events `npcd_<role>_<node>`: chosen by `Engine:PickEntry` with the context of the interlocutor (way of speaking, temperament) and of the relationship (`isKnown`); they come out only inside a dialogue (guard on the event); anti-repetition as for every line. During a dialogue the spontaneous narrator is silent (`SetRhythm`).
- **Effects**: a narrative flag `npcd_<archetype>_<name>` (S6 memory, never a quest), a bit of relationship (`ambient`, `ambient_talk`), an `npc_talk` memory if the player replied (without text or name). The test NPC (`/au talk test`) writes nothing.
- **Window**: always-visible label, position that avoids the visible Blizzard windows and corrects itself if one opens underneath, draggable and resettable; it neither calls nor hides anything of Blizzard's.
- **Commands**: `/au talk` (`test [gruff|jovial|warm|formal|terse|neutral]`, `close`, `role <role>`, `offer on|off`, `status`), key binding "Ambient dialogue with the NPC (open/close)".

### Story Arcs

`Systems/StoryArcs.lua` ([ADR 0021](adr/0021-story-arcs-micro-stories-without-game-effects.md)) keeps the personal micro-stories: they are **not server quests**, give no rewards, and do not touch real NPCs. The structure of the arcs is data (`Data/Arcs.lua`, `NS:RegisterArcs`), the lines are rules of three events (`arc_open`, `arc_step`, `arc_resolve`), the texts are per language.

```mermaid
stateDiagram-v2
    [*] --> LOCKED
    LOCKED --> DISCOVERED: real event + conditions (free slots)
    LOCKED --> LOCKED: slots full: "available", the player starts it
    DISCOVERED --> REFLECTED: event or player choice (wait, conditions)
    REFLECTED --> RESOLVED: event (permanent memory in Living Memory)
    DISCOVERED --> DISCOVERED: choice pending
    RESOLVED --> [*]
```

An arc's own states (for example `JOURNEY` in "The Three Doors") sit between `LOCKED` and `RESOLVED`; from one state you only go to the next.

**Arcs told for many NPCs** (N7, [ADR 0045](adr/0045-nemesis-arcs-told-for-many-npcs-killed-by-and-the-song-of-a-fall.md)): a definition with `instances = n` and `subject = "npc"` is a template. `SA:Fire` with an NPC (`extra.arcNpc`) uses the story `"<id>#<npcID>"`, whose definition is the view `SA:Def(key)` (`id` = the key, `base` = the arc, `npcID`, the rest from the arc); its stories have their own slots (`SA:InstanceCount`, `SA:HasSlotFor`), move only on NPC events (`npc`, `slain`, `fall`) and may close from any opened state. The arc's own item skipped or disabled stops all of them. `ctx.arc.id` is the arc (the rules name it), `ctx.arc.key` the story; the journal lists the stories under way in the bucket `many`, under the arc's title, and titles each with `subjectTitle` (`{name}`). At most `SA.KEEP_CLOSED` closed stories are kept per arc. The nemesis (`Systems/Nemesis.lua`) is the first.

- **Events**: `SA:Fire(event)` is subscribed to the bus: `ZONE_ENTER`/`WORLD_ENTER` (evaluation after two seconds), `PLAYER_DEATH`, `LEVEL_UP`, `NPC_INTERACT` (not quests), `MEMORY_FLAG` (a new flag set by a system of the addon, for example the ambient dialogues; not hand-set ones, nor the automatic ones of the memory, nor the `arc_…` ones of the arcs themselves). Only the arcs with a step from that state and for that event build the context. One event moves an arc by a single step.
- **Choices**: a step with `choose` waits for the player (`pending`); the journal or `/au stories choose` apply the step with the **option id**. `player` steps have no event: they are offered when conditions and wait hold.
- **Slots and modes**: `arcs.maxActive` (1–2); mode `active`, `suspended`, `skipped` or `off`; `waiting` for an arc whose opening arrived with slots full. The `storyArcs` module turns everything off.
- **Lines**: `QueueBeat` puts the line in `SA.owed`; `Flush` offers it to the Director (`Director:Offer(event, extra, onResult)`, "exceptional" priority, one at a time, at least 90 s after the previous one) only in a quiet moment; the event guard requires `ctx.arc.beat`, so `/au event` does not produce them. The state advances even if the line stays silent.
- **Data** (version 2 since N7: the items `"<id>#<npcID>"`): `cdb.arcs = { version, items = { [id] = { state, mode, since, t, choices, subject, pending, waiting, memoryId, ended } }, stats }`, schema 6, internal `SA.migrations`, `SA:Sanitize`. Closing records a permanent `story` memory (only id and place).
- **Conditions** (`Engine/RuleEngine.lua`): sub-table `arc = { id, state, from, choice, withSubject }`, `arcDone`, `capitalsVisitedMin`.
- **Journal** (`UI/JournalFrame.lua`): "Stories" page with in progress, available, concluded, skipped, and the detail with the story and the choices made. **Command** `/au stories`.

### Interlocutor and place

`Systems/Interlocutor.lua` and `Systems/Place.lua` say **whom we meet** and **where we are** ([ADR 0019](adr/0019-interlocutor-and-place-ordered-sources-and-places-by-mapid.md)).

```mermaid
flowchart LR
    U["Relationships list (user)"] --> M["Traits.Merge<br/>for each trait the first source"]
    T["Public TRP3<br/>(separate consent)"] --> M
    N["Data/NPCs.lua (npcID)"] --> M
    R["Role from reliable interactions<br/>merchant, flight, inn, quest, bank"] --> M
    M --> O["ctx.other<br/>+ recent actions (session only)"]
    W["Class tendency (weak)"] -. "weight only" .-> C
    O --> C["Conditions other = {...}<br/>C factor (other.*), register"]
    G["C_Map, GetInstanceInfo, C_PvP,<br/>ENCOUNTER_*, UnitGroupRolesAssigned"] --> P["ctx.place"]
    D["Data/Places.lua<br/>(verified map > name > map?)"] --> P
    P --> C2["Conditions place = {...}<br/>C factor (place.*, short lines)"]
    P --> Y["Pacing per instance, demand during bosses"]
    P --> K["Stable place key<br/>(memory, issue #31)"]
```

- **Actions**: only from reliable events (dialogue, quest, merchant, trade, group, duel, invitation, standard emotes aimed at us, target), never from the combat log; they stay in memory for the session.
- **Secrets**: with a secret identity `ctx.other = { secret = true }`; a secret place value means "I don't know".
- **Events**: `npc_meet`, `other_action`, `encounter_end`, each with a guard in the engine.
- **Commands**: `/au place` and `/au who` (`trp3 on|off` for consent to read other people's public Total RP 3 profile, and `trait <trait> <value>` to correct an interlocutor's trait by hand).

### The world: weather, day, places, quests, reputation, rest and flight

`Systems/World.lua` reads what the client says about the world and offers events to the Director ([ADR 0028](adr/0028-world-variables-weather-day-subzones-quests-reputation-rest-and-flight.md)).

```mermaid
flowchart LR
    A["C_Weather, C_DateAndTime, UnitOnTaxi,<br/>C_QuestLog, C_Reputation, IsResting,<br/>C_Map.GetPlayerMapPosition"] --> K["Compat readings<br/>unknown = nil or 'unknown'"]
    K --> C["ctx.weather, ctx.isDay + ctx.time,<br/>ctx.landmark, ctx.quest, ctx.repStanding,<br/>ctx.onFlight, ctx.journey"]
    C --> R["Conditions weather, dayTime, landmark,<br/>questActive..., repStanding, onFlight, journey"]
    E["WEATHER_CHANGED, DIEL_CYCLE_CHANGED, ZONE_CHANGED,<br/>PLAYER_UPDATE_RESTING, PLAYER_CONTROL_*,<br/>QUEST_*, UPDATE_FACTION"] --> S["World: settle (debounce),<br/>baseline, combat and loading-screen silence"]
    S --> D["Director:Offer<br/>weather_change, dawn, dusk, subzone_enter, landmark,<br/>quest_progress, quest_complete, reputation_change,<br/>rest_enter, journey"]
```

- **Unknown is never a value.** A missing, restricted, secret or incoherent reading gives `"unknown"` (weather) or `nil`; a condition on it is false for `true` and for `false`, so the lines that name it are not chosen and everything else behaves as before.
- **Debounce.** Each event waits for the state to stay (3 seconds for the weather, 2.5 for a subzone, 2 for rest, 1 for the quest log, 0.8 for a flight start); the first reading is a baseline, not a change; the world is silent in combat and for six seconds after a loading screen.
- **Time.** `ctx.time` is night when the client says night; dawn and dusk are the transition hours, calibrated by the last day/night change of the session (fixed hours until then). Without `IsDayTime` the fixed thresholds are the fallback.
- **Subzones never load packs.** Regional packs listen to `WORLD_ENTER` and `ZONE_ENTER` only; a landmark is a subzone with a name (`Data/Landmarks.lua`) and an optional position check.
- **Privacy.** Quest ids and numbers, reputation standings: session only, never text, never saved.
- **Director.** `quest_complete` and `reputation_change` have priority 2, the others are ordinary atmosphere; `weather_change`, `dawn`, `dusk`, `subzone_enter`, `landmark` and `journey` belong to the module `world`.

## 5. The Chat Gateway

```mermaid
flowchart TD
    R["Chosen line (record)"] --> M{"Effective mode<br/>(publicChat off = PRIVATE)"}
    M -- "PRIVATE" --> NAR["Narrator only"]
    R --> V{"Inner or npc voice?"}
    V -- yes --> NAR
    M -- "PREVIEW / CONFIRM_TO_SEND / AUTO" --> A{"AUTO, spontaneous event,<br/>autoPublicSay and a channel<br/>without a gesture (emote; /say in instance)?"}
    A -- yes --> S["Gateway:Send (auto)"]
    A -- no --> PR["Pending proposal<br/>(25 s) + narrator"]
    PR --> G{"Player gesture<br/>(click, key, /au speak, Enter)"}
    G -- "PREVIEW, first time" --> ED["Opens the editor"]
    ED --> G
    G -- "confirm" --> S
    S --> CK{"Checks: text, channel,<br/>action, anti-flood, sender,<br/>chat lockdown"}
    CK -- ok --> OUT["Compat chat sender"]
    CK -- refused --> LOG["reason in Diagnostics<br/>(the proposal stays)"]
```

Fixed rules, verified by the tests (`Tests/TestChatGateway.lua`):

- Sending by gesture goes only through `Gateway:PlayerAction(fn)`. Outside that scope `Gateway:Send` refuses everything except `EMOTE` and, in an instance, `SAY` and `YELL` (`needs_action`).
- The `inner` and `npc` voices never become proposals.
- Anti-flood: `floodSeconds` (4), `maxPerMinute` (6), `autoMaxPerMinute` (2); text of at most `Config.CHAT_LIMITS[channel]` bytes (255; the same table is read by the validator); pending proposal `pendingSeconds` (25 by default; 60, 120 or 0 = until dismissed, from the settings panel), and a new one replaces the old one. With the editor open the proposal does not expire and a spontaneous line does not replace it; with the mouse over the narrator the wait pauses (`Gateway:SetHovered`) and resumes where it was. `Gateway:PendingLeft` gives the countdown shown in the narrator.
- The text sent is adapted to the channel (`Gateway:TextFor`: emote outside `/e` with the name, spoken line in `/e` with "dice: «…»"). As an alternative to sending, `Gateway:CopyToChat` puts the proposal in the standard chat box (`Compat:OpenChatWith`).
- Automatic sending is activated only with two steps (a confirmation dialog with the whole warning, then a confirmation that counts after `Consent.MIN_DELAY` seconds and within `Consent.WINDOW`: a double-click does not pass, `Gateway:SelectAuto`, [Core/Consent.lua](../AzerothUnspoken/Core/Consent.lua)) and is not in the panel's mode cycle.
- Channels: `SAY`, `EMOTE`, `YELL`, `PARTY`, `RAID`, `GUILD`, `INSTANCE_CHAT`, with an availability check.
- **Hypothesis not yet measured in game**: which channels the client accepts without a gesture ([G1](G1_checklist.md) (in Italian), SP-05).

## 6. Data and SavedVariables

```mermaid
flowchart LR
    subgraph Disk["Saved files (WTF)"]
        G["AzerothUnspokenDB<br/>(account)"]
        C["AzerothUnspokenCharacterDB<br/>(per character)"]
    end
    subgraph Mem["In memory"]
        DB["NS.db = settings"]
        CDB["NS.cdb"]
        HIS["narrator history<br/>(never saved)"]
    end
    G -- "Config:Load: Store (migrate, fill), Validate" --> DB
    C -- "Config:Load" --> CDB
```

| Variable | Content |
|---|---|
| `AzerothUnspokenDB` | `schemaVersion` (currently 7), `sharedPlayers` (only if the user turned the shared list on: `version` 1 and the choices about people, see above) and `settings`: `locale`, `preset`, `intensity`, `proseDepth`, `modules`, `output`, `chat`, `pacing`, `enabled`, `chance`, `ignored`, `disabledPacks`, `relations` (`npcAuto`, `attraction`, `autoRegisterPlayers`, `proposePlayers`, `recognizeTarget`, `proximity`, `sharePlayers`), `interlocutor` (`trp3Others`: consent to read other people's public Total RP 3 profile), `npcAlive` (`autoOffer`), `arcs` (`maxActive`), `ui` (button, wizard done, `narrator`: duration, reading speed, background opacity, size, reduce motion (legacy, no longer read since UI-4), lock, history; `dialogue`: size, opacity, lock, position). |
| `AzerothUnspokenCharacterDB` | `schemaVersion`, `memory` (anti-repetition, bounded: uses, last variants, running cooldowns, recent lines, tone), `personality` (`version`, `archetype`, `base`, `traits`, `trp3`, `legacy`: explicit Character Soul intensities, the preset they started from, consent to Total RP 3 and the S5 choices before the conversion, as identifiers), `emotion` (`version`, `values`: only slow emotions at 0.3 or more, each as `{ v, at = time() }`) `relationships` (relationships: `version` 3, `npcs` by `npcID` with the first meeting `met`, `players` by the key of `R.PlayerKey` with a `user` and a `seen` block, `oldNames` with the records as they were before their key changed; see above), `memories` (Living Memory: `version`, `nextId`, `entries`, `places`, `flags`, `stats`, see above) `arcs` (Story Arcs: `version`, `items` by arc with state, mode, choices and moment, `stats`; see above), `songbook` and `windows` (where each window was left; the main window with its size), `ui` (the order of the tables, `tableSort`, and the page of the main window seen last, `page`). |

Every per-character datum also has its **own version** (`personality.version`, `emotion.version`, `memories.version`, `relationships.version`, `arcs.version`), with migrations and cleanup (`Sanitize`) in its own module. A version newer than the one known (you went back to an older addon) is read but **not rewritten**.

| Datum | Schema version | Where the migration lives |
|---|---|---|
| `AzerothUnspokenDB` / `AzerothUnspokenCharacterDB` | `Config.SCHEMA_VERSION` = 7 | `Config.migrations.global[n]` and `.character[n]` |
| `cdb.personality` | 2 (intensities, R4; 1 = S5 choices, converted by `Personality:Migrate`) | `Personality:Profile`, `Personality:Sanitize` |
| `cdb.emotion` | 1 | `Emotion:Load` |
| `cdb.memories` | 3 (2: place key by uiMapID, #31; 3: pin, #476) | `LM.migrations[n]` |
| `cdb.relationships` | 13 (2: user/seen blocks, #107; the later ones are listed above) | `R:Sanitize`, `R.MigrateV1` |
| `gdb.sharedPlayers` | 1 (#114) | `R:SanitizeShared` |
| `cdb.arcs` | 2 (the stories `<id>#<npcID>`, N7) | `SA.migrations`, `SA:Sanitize` |
| `cdb.songbook` | 1 | `Songbook:Sanitize` |

```mermaid
flowchart LR
    S1["1: prototype"] --> S2["2: Chat Gateway<br/>(output.mode → chat.mode)"]
    S2 --> S3["3: personality"]
    S3 --> S4["4: memories"]
    S4 --> S5["5: relationships"]
    S5 --> S6["6: arcs"]
    S6 --> S7["7: bounded memory"]
```

- Defaults are in `Config.defaults` and `Config.characterDefaults`; validity rules in `Config.rules`.
- Migrations are `Config.migrations.global[n]` and `.character[n]` ([ADR 0006](adr/0006-savedvariables-and-schema-versions.md)), run by *Store* on a copy: when one raises, the file stays as it was and nothing is saved in that session.
- Each file can have a `setAside` key, written by *Store*: at most ten values of the wrong type that a default replaced ([ADR 0069](adr/0069-the-port-to-azeroth-lib-takes-jobs-and-store-only.md)). Nothing reads it.
- **Chat content is never saved**, nor the lines of the dialogues, nor the arcs' texts (only the ids of the choices); of the relationships with players only those chosen by the user are saved, with the counts, places and times of the meetings the addon observed for people already in the list (never a text). Proximity (nameplates, mouseover) saves nothing and keeps nothing about strangers; the account-wide list of choices exists only if the user turned it on. The `privacy.*` fields (`socialOptIn`, `shareMemories`, `acceptSceneInvites`) already exist, switched off, for the future Social module.
- The rest of the state (immediate pause `NS.paused`, pending proposal, history, error log, memory of the last send) lives in memory only.

### Folders of the download and when they are loaded

One download, several folders (decision D4 in #130, [ADR 0025](adr/0025-language-and-regional-packs-loaded-on-demand.md)). The folders hold the **approved** content and are what the game reads: content is written directly in them or exported into them by the authoring archive (see [the next subsection](#the-authoring-archive-outside-the-game)).

| Folder | Holds | Loaded |
|---|---|---|
| `AzerothUnspoken` | engine, every base rule, frames, vocabulary, places, structures, the English interface (the fallback of every language) | at login by the client |
| `AzerothUnspoken_enUS`, `AzerothUnspoken_itIT` | everything of one language (ADR 0063): its interface and key binding names (`Interface/`, every language but English), every phrase text, base and regional | at login, **only the chosen language**, by `Core/Packs.lua` (outside combat); the first one ticked in the AddOns list (English first) if the chosen one is off or missing; on a change of language, the new one at once (after the fight in combat), the previous one staying in memory until `/reload`. The class and race texts are sources: the character's are built at login, the others let go as their file runs (LANG-2). The regional texts stay sources until their area is built, encoded in the background meanwhile (guard 2) |
| `AzerothUnspoken_<Region>` | the rules of the lines bound to that region (a continent: `kalimdor`, `eastern`) | when the character enters the region, outside combat |
| `AzerothUnspoken_<Region>_<language>` (earlier versions) | retired (`Packs.RETIRED`) | never: skipped by the catalog; one left on disk is reported once per version, in the chat and in the settings |
| `AzerothUnspoken_Example`, `AzerothUnspoken_Versi`, other packs | their own content | by the client at login (not LoadOnDemand), unless their `.toc` declares a language or a region |
| `AzerothUnspoken_Romance18` | the optional 18+ pack of active romance (tier 3, [ADR 0061](adr/0061-active-romance-flirt-answers-an-affinity-table-one-beloved-and-three-tone-tiers.md)); its `.toc` has `X-AzerothUnspoken-Romance`, so it is not in the main zip nor in the catalog of `Core/Packs.lua` | LoadOnDemand, only by `Romance:LoadPack` (the 18+ consent on and the tone *Explicit*: at once, at `WORLD_ENTER` or at `COMBAT_END`) |

```mermaid
sequenceDiagram
    participant C as Client
    participant P as Core/Packs.lua
    participant E as Engine
    C->>P: ADDON_LOADED (base)
    P->>C: LoadAddOn(AzerothUnspoken_<chosen language>)
    C-->>E: AddTexts (texts of the general rules)
    C-->>P: RegisterContextTexts (a source per class, race and pack)
    P->>E: AddTexts (the character's class and race only, at once; the others let go)
    C-->>P: RegisterRegionalTexts (a source per area, not built)
    C->>P: WORLD_ENTER / ZONE_ENTER (continent changed, out of combat)
    P->>E: DropPack(packs of the region left)
    P->>C: LoadAddOn(region rules) (first visit only)
    C-->>P: RegisterRegionalPack (sources or builders)
    P->>E: RegisterPack + AddTexts, a few ms per frame, out of the selection until whole (C0b)
    P->>P: encode the idle sources, a few ms per frame, after the change (guard 2)
```

`Packs:Trim` bounds what visited areas keep (`Packs.KEEP_KB`) and never releases the source of an area not built yet (ADR 0063, guard 1); the sources of the areas not built are encoded in the background (guard 2). A loaded folder stays loaded until `/reload`: what a region left keeps in memory is its sources, encoded (C0b, ADR 0049: about 280 bytes per synthetic entry, a third of the compiled builders of before), or the code of its builders for a pack written with builder functions (`Tests/bench_packs.py`). At login `Engine:DecayMemory` does not know the ids of a region not built yet: their uses decay as usual and their last use is kept at most `Engine.DORMANT_LAST_MAX` (30 days).

### The authoring archive (outside the game)

[ADR 0027](adr/0027-sqlite-authoring-archive-and-exporter.md), issues #87 and #88. An addon cannot read a database, so the archive is only where content is **written, reviewed, searched and measured** (`tools/archive/`, Python standard library, never loaded in game).

```mermaid
flowchart LR
    F["pack folders (Lua)<br/>approved content"] -- import --> D[("build/authoring.sqlite<br/>generated, not committed")]
    O["authoring/*.csv<br/>drafts, review, retired,<br/>reviews, changelog"] -- load --> D
    D -- "export (approved only)" --> F
    D -- save --> O
    D -- report --> R["coverage and gaps<br/>(CI job summary + artifact)"]
```

- **Each intention is in one committed place:** approved ones in the folders (hand-written or exported), everything else in the overlay `authoring/*.csv` (text, one row per intention and per variant, sorted, so a PR diff reads line by line). `export` moves approved content from the overlay into the folders. The archive becomes the single source of truth only in a later stage (ADR 0027).
- **The importer reads Lua as data** (`lualit.py`, no Lua is run) and keeps each file as prelude, entries and the gaps with their comments; **`export` of the imported folders is identical byte for byte to every file** (a test of the full suite, `Tests/check_archive.py`). Changed entries are rendered again in the canonical style, new ones are appended to the table of their pack. A rules file that computes its rules by code is reported as "not archived"; since #143 there is none: the 202 intentions of `base_arcs` and `base_dialogues` are literal tables like the others.
- **Arcs and dialogue scripts are data too (#143).** `Data/Arcs.lua` (`NS:RegisterArcs({ pack, arcs })`), `Data/Dialogues.lua` (`NS:RegisterDialogues({ pack, scripts })`) and the journal texts of each language (`NS:AddArcTexts(lang, map, packId)`) are read into the tables `arc`, `arc_text` and `script` (the definition as JSON, the form the exporter writes back), with the search indexes `arc_step`, `script_node` and `script_reply`; the engines (`Systems/StoryArcs.lua`, `Systems/NPCAlive.lua`) are unchanged and generic, they interpret whatever is registered. A file can hold more than one table (a language file of arcs has the journal texts and the lines), so a source file is a list of parts. `check` also validates the structures (`structures.py`: unreachable states and nodes, dangling transitions, missing languages, replies that put words in the player's mouth); the game runs its own checks on load (`badArc`, `badDialogue`). `Tests/check_archive.py` runs the Lua of these files with lupa and compares what the game registers with what the archive holds.
- **Review flow:** `draft -> review -> approved -> retired` (`submit`, `approve`, `reject`, `retire`, `restore`); only `approved` is exported; approval needs a text in every language of the pack and, for invented lore in a narrator line, an attribution (D7).
- **Reports:** `report` counts intentions (D2) with their variants per language, by region, voice, depth and register; lists the event x context cells (the index groups of ADR 0024) with fewer than *k* eligible intentions or texts; and gives the cheap part of the M1 and M2 measurements. Thresholds are in `tools/archive/thresholds.json`; the CI workflow `Content coverage` prints the report as a job summary and an artifact and **never blocks**.
- **Need, duplicates and waves** (C0c, [ADR 0050](adr/0050-need-model-near-duplicates-and-content-waves.md)): `need` (`tools/archive/need.py`, model `need_model.json`) computes, for every pool (an event and a place, class, race, faction, mood, time, weather, creature or level band, or its generic lines), how many texts it needs so that no character hears one twice in 400 hours (strict) or in 40 (soft): the interventions per hour of each event in the open world, a capital and an instance (measured by `Tests/bench_trial.py --mix` through the real Director, the rest assumed, scaled to the default pace), the share each layer answers, and the lives of 16 typical characters (level paths of both factions, then the life at 60); the need is the sum over the pools of the most any character fires, the gap what the archive lacks. `--write` puts the report in `docs/content/NEED.md` and `need.json` and the plan of the waves in `docs/content/WAVES.md`. `check` and `dups` (`neardup.py`) find exact duplicates (an error unless allowed in `thresholds.json`), near duplicates (Jaccard of word 3-grams at least 0.5, through an index with prefix filtering) and over-used openings and closings; `sample` draws a review sheet for the owner.
- **Themes, motifs and tiers** (ADR 0029): the intention has the columns `theme`, `motifs` (JSON list, also in the search index `intention_motif`) and `tier`, read and written by the importer and the exporter like the other fields (canonical style: on their own line after tags and depth); `search --theme`, `--motif`; a draft is refused with an unknown theme or motif (the vocabularies are read from `AzerothUnspoken/Data/Themes.lua`). The full M2 of a simulated session is `Tests/bench_m2.py`.
- **Monologues and composite situations** (ADR 0032): the columns `kind`, `parts` (JSON list), `part_order` (the rule field `order`) and `chainable` (JSON: `true` or `"only"`), in the overlay and in drafts, written on their own line by the canonical style; `situation` is a condition. A draft monologue is refused unless it has 2-3 parts that are chainable phrases of its own private voice; it needs no texts. The coverage report counts a monologue as a line of its event and a `chainable = "only"` part as none.
- **Literary pieces** (#119, #127, #128, [ADR 0043](adr/0043-literary-metadata-genre-matrix-interchangeable-stanzas-and-pieces-in-the-archive.md)): the rule fields `genre`, `purpose`, `origin` and `show` are the columns `genre`, `purpose`, `piece_origin` and `stanza_show` (a song of stanzas is `kind = 'stanzas'`, its frame then its stanzas as variants); the editorial record of every piece (metre, rhyme scheme, verses, stanzas, refrain, lore reference, the review steps metre -> lore -> originality) is the table `piece_meta`, kept in `authoring/pieces.csv` for approved pieces too, with the view `piece` joining both. `cli piece` sets the record and the steps in order; `approve` needs the three steps; `check` and `export` print the warnings of `tools/archive/literary.py` (the matrix and the warning words read from `Data/Themes.lua`, the warning phrases, the verses across languages, the record), never failing. The verses pack is read like the language folders: `Registry*.lua` and `Texts*.lua` of a folder with no language or region.

## 7. Extension points

### For phrase pack authors (stable)

A pack is a separate addon with `## Dependencies: AzerothUnspoken`. The API is described in [PACK_FORMAT.md](../AzerothUnspoken/PACK_FORMAT.md), whose examples are tested by the tests as external packs. **An external pack calls the functions from the global `AzerothUnspoken:` object**; the `NS` in the first line `local ADDON, NS = ...` is the pack's own namespace and does not have these functions.

| Call | What it is for |
|---|---|
| `AzerothUnspoken:RegisterPack({ id, name, languages, registry, texts, events, styles, categories, conditions, frames, vocab })` | schema v2: rules (`registry`), texts per language with variants (`texts`), events, registers, new categories and conditions, frames and vocabulary |
| `AzerothUnspoken:AddTexts(language, { [id] = texts }, packId)` | texts (also translations and extra variants) for ids of this or of other packs (`AddTranslations` is the old alias) |
| `AzerothUnspoken:RegisterEvent(name, { category, chance, cooldown })` · `RegisterStyle` · `RegisterCategory(id, { budget, window, cooldown, minCooldown }?)` · `RegisterCondition` | new events, registers, categories (with their own pacing, #118) and conditions |
| `AzerothUnspoken:RegisterLanguage(code, { name, ui })` | adds a language (interface texts) |
| `AzerothUnspoken:RegisterSpellKeywords({ kind = …, element = …, classElement = … })` | classifies spells and creates new kinds (each one fires the event of the same name) |
| `AzerothUnspoken:SetEventDefaults(event, probability, pause)` | default probability and pause of a new event |
| `AzerothUnspoken:RegisterZoneMoods({ ["Zone name"] = "atmosphere" })` | atmosphere of the zones, for the `mood` condition and for style |
| `AzerothUnspoken:RegisterEventStyles(event, { registers })` · `RegisterMoodStyles({ atmosphere = { registers } })` | registers allowed for an event and preferred by an atmosphere (StyleResolver) |
| `AzerothUnspoken:SetEventPriority(event, "memory")` | priority of an event in the Narrative Director (`dialogue`, `exceptional`, `memory`, `ambient`) |
| `AzerothUnspoken.LivingMemory:RegisterRecall(event, check)` | a memory recall event: `memory` priority, `memory` module and guard (without a true memory it does not speak) |
| `AzerothUnspoken.LivingMemory:RegisterKind(kind, importance)` · `:Record{ kind, zone, tags, … }` · `:SetFlag(name)` | other systems (arcs, relationships) register memories and flags |
| `AzerothUnspoken:RegisterRelationData({ axes, labels, disposition, … })` · `AzerothUnspoken.Relationships:RegisterRelationEvent(event, check)` | new relationship labels and axes (by id, they replace); events that cite a relationship, with a guard |
| `AzerothUnspoken:RegisterPlaces({ zones, subzones, instances, continents })` · `RegisterNPCs({ [npcID] = … })` · `RegisterTendencies({ class = … })` | places, NPCs and weak tendencies for interlocutor and place. A key another pack already holds is **refused** unless the entry or the call says `override = true`; `pack` says who registers ([ADR 0033](adr/0033-keys-shared-between-packs-refused-unless-overridden.md)) |
| `AzerothUnspoken:RegisterDialogues({ scripts = { [key] = script } })` | ambient dialogues: archetype, or `npc:<npcID>` with `extends`; a key held by another pack is refused unless `override = true` ([ADR 0033](adr/0033-keys-shared-between-packs-refused-unless-overridden.md)) |
| `AzerothUnspoken:RegisterArcs({ pack, arcs, texts })` · `AddArcTexts(language, map, packId)` | narrative arcs: states, steps, choices and texts |

A pack can also use `func = function(ctx) … end` in conditions for rules written in Lua, with the context of `NS:BuildContext`.

### For macros, other addons and tools (in use, no stability guarantee)

| Point | Use |
|---|---|
| `/au event <name>`, `/au cast <spell>`, `/au greet`… | from macros or other addons with `SlashCmdList` |
| `AzerothUnspoken:Trigger(event, extra)` (`NS:Trigger`) | fires a narrative event; it always goes out through the narrator and the Chat Gateway, **never to chat on its own** |
| `AzerothUnspoken_Speak()` | the "speak" gesture (also from a key or macro) |
| `AzerothUnspoken.EventBus:Subscribe(type, owner, fn)` | observe the normalized events (envelope) |
| `AzerothUnspoken.EventBus:AddSource(wowEvent, { normalize, unit })` | translate a new client event; registration goes through Compat. One source per event: a second one for an event that has one is refused with a diagnostic and returns `false` |
| `AzerothUnspoken.Compat` (`caps`, `Query`, `SafeCall`, `Readable`, `IsSecret`) | use the client APIs defensively |
| `AzerothUnspoken.Gateway:Send(...)` | **outside `PlayerAction`** it refuses everything except emotes (and `/say`/`/yell` in instances): whoever uses it does not bypass the rules |
| `AzerothUnspoken.Engine.byId[id]` and `byEvent[event]` | read the registered rules; read their texts with `Engine.VariantText` and the other accessors, because most variants are plain strings since R1 ([ADR 0024](adr/0024-selection-index-compact-registry-and-bounded-memory.md)) |

These points are internal: they may change from one version to the next while the roadmap is open. Only the pack API is meant to last, and its changes will be announced in the [CHANGELOG](../CHANGELOG.md).

### For those writing a new system inside the addon

1. Create the file in the right folder and add it to the `.toc` **after** the modules it depends on.
2. Register the module with `NS:RegisterModule("name")` and initialize it in `OnInit` (isolated by `Guard`).
3. For every new client API: check it in the dump ([ADR 0010](adr/0010-forever-api-dump-as-reference.md)), go through Compat and degrade gracefully.
4. For a new client event add a source to the bus; do not register events on your own.
5. To speak, go through the Director (if it is spontaneous: `NS.Director:Offer(event, extra)`) and the Gateway (always).
   To influence the choice without touching the Director use the hooks: `Engine:SetWeightHook("C"|"P"|"R"|"E", name, fn, pure)` (weight factors; `pure = true`, or a function of the context, declares that `fn` reads only the context and the rule's descriptive fields, never its id, texts or conditions, and draws no random numbers: the selection then calls it once per combination of those fields in a pick, #157), `StyleResolver:SetModifier(name, fn)` (register preferences), `NarrativeDirector:SetRhythm(name, fn)` (probability and pause multipliers), `NarrativeDirector:SetDemandCheck(name, fn)` (demanding moment), `Engine:SetEventGuard(event, name, fn)` (an event speaks only if the guard says yes), `JournalFrame:RegisterTab(id, def)` (a journal tab).
6. New saved data: defaults in `Config.defaults`, rules in `Config.rules`, migration and tests.
7. Annotate the public API with EmmyLua and add the new globals to `.luarc.json` (see [CONTRIBUTING.md](../CONTRIBUTING.md)).

## 8. What is planned and not there yet

From the [roadmap](../ROADMAP.md). The current `main` has milestones M0–M3: foundations, narrator and Chat Gateway (S1–S2), data schema, Narrative Director, Character Soul, Living Memory, relationships, interlocutor and place, Alpha content (S3–S7, [see above](#the-character-soul)), NPC Alive (S8) and Story Arcs (S9). Missing:

| Step | What it adds | Where it hooks in |
|---|---|---|
| S10 (M4) | social play with addon messages, consent and safety; G4 test with two clients | new module, `privacy.*`, `ARC_STATE`; **nothing of an arc, a memory or an NPC goes into a message without a separate consent** |
| S11 (M5) | content up to 1,000 intentions | phrase packs |
| S12 (M5) | accessibility, profiling, manual, privacy, troubleshooting, Definition of Done | cross-cutting |
| G1, G2, G3 | the user's in-game tests (SP-01…SP-05, vertical slice A, B and C, arcs) | [checklist](G1_checklist.md) (in Italian), 108 numbered steps plus the R sections |

## 9. Known limits

- **Authoring archive (R2, #87, #88, #143)**: it covers every intention (0 not archived) and the structures of the arcs and the dialogue scripts. The arcs, the scripts and the journal texts are approved content of the folders only: they do not go through the review flow or the overlay yet (new ones are written in the folders and validated by `check`). `attribution` (D7) lives only in the archive: the pack format has no such field yet, so the archive refuses unattributed invented lore at approval and the exporter does not write the field. "Eligible" in the reports is an upper bound (only the first index group of each rule is used), and the repetition numbers are proxies, not the seeded M2 simulation ([ADR 0027](adr/0027-sqlite-authoring-archive-and-exporter.md)).
- **Scale (R1, #157, #138)**: at 50,000 synthetic entries with one language (`Tests/bench_scale.py --langs enUS`, lupa) a pick takes 0.76 ms on average (p95 2.29 ms; 28 and 127 thousand Lua instructions) and the addon uses 60.0 MB: of the targets of R1 (5 ms, 40 MB) the memory one is not met. A column store of the rules (no table per rule) would reach it, simulated at 37.8 MB, at the cost of reading rules through views everywhere; it waits for the in-game budget (D3 in #130). Compare two versions with `--archive-dir` (the same synthetic rules) and read the instructions per pick, which do not depend on the load of the machine. See [ADR 0024](adr/0024-selection-index-compact-registry-and-bounded-memory.md) and #138.
- **Language and regional packs (#85, #101)**: `C_AddOns.LoadAddOn`, `IsAddOnLoaded`, `GetAddOnMetadata` and the change of continent have not been tried in the real client. A folder loaded on demand stays loaded until `/reload` (WoW cannot unload an addon): a region left keeps its builders in memory, about a third of its built size (`Tests/bench_packs.py`, [ADR 0025](adr/0025-language-and-regional-packs-loaded-on-demand.md)). Since C0 the area is the unit built and dropped, but the compiled builders of every area of a loaded folder stay until `/reload`: with the column store they cost about as much as the built area (`Tests/bench_scale.py --areas`, [ADR 0048](adr/0048-column-store-and-regional-packs-by-area.md)). The change of area on foot, and its cost in the client, are not measured yet (`docs/G1_checklist.md`, section C0). Changing the language takes effect at once since LANG-3 (ADR 0063 section 7): the time of that load in the client, the enable-state APIs and key binding names set after login are unproven in game; `/au prof` prints the time of each language folder's load and of the last change.
- **Nothing has been tested in the real client.** Everything is verified only with the simulated client; the G1 test is postponed ([checklist](G1_checklist.md)).
- In the settings the `personal`, `world`, `memory`, `emotion`, `relations`, `npc`, `storyArcs`, `publicChat` and `totalRP3` modules take effect; social and audio are still placeholders.
- The per-event probabilities and pauses (`NS.DEFAULT_CHANCE`, `NS.EVENT_COOLDOWN`) come from the prototype; the Narrative Director's numbers (budget, category pauses, style bonuses and penalties) are hypotheses to tune with in-game tests ([G1](G1_checklist.md), steps 27–31).
- The recognition of demanding combat uses bosses, raid, elites in an instance and, since S6c, boss encounters (`ENCOUNTER_START`), which have not yet been tested in the real client.
- The ambient dialogues (S8) have not been tested in the real client: neither the names of the Blizzard windows that the window avoids (`GossipFrame`, `MerchantFrame`...), nor `GetRect`, nor which interactions actually put an NPC in the `npc` unit; the curated registry has few NPCs (and the numbers are not verified). See [G1](G1_checklist.md), G3.
- The story arcs (S9) have not been tested in the real client: neither that `C_Map` gives the uiMapID of the starting zone (the English name is the fallback), nor the thresholds of familiarity, levels and waits of the steps, nor the look of the journal's "Stories" tab.
- The uiMapIDs, instanceIDs and npcIDs of the data (`Data/Places.lua`, `Data/NPCs.lua`) come from Classic Era and are not verified in Forever: places are recognized by name until they are (`/au place`).
- The APIs of the capability matrix have not been checked in the client of build 70658: see `/au debug full` and [REFERENCES.md](REFERENCES.md).
