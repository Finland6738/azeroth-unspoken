# Project decisions (ADRs)

This is where the architecture and method decisions of Azeroth Unspoken are recorded, one per file, in the [MADR](https://adr.github.io/madr/) format in English: **context**, **decision**, **alternatives considered**, **consequences**.

They exist to remember *why* the project is built a certain way, not only *how*. When a decision changes it is not rewritten: a new one is written that supersedes the old one, and the old one moves to the "superseded" status.

## Index

| No. | Decision | Status |
|---|---|---|
| [0001](0001-engine-and-narrative-database-separated.md) | Engine and narrative database kept separate, with curated rather than generated lines | accepted |
| [0002](0002-fully-offline-no-ai.md) | Fully offline, no artificial intelligence | accepted |
| [0003](0003-private-narrator-and-chat-gateway.md) | Private narrator and Chat Gateway: nothing is sent without a player action | accepted |
| [0004](0004-total-rp-3-optional-with-adapter.md) | Total RP 3 optional, through an adapter | accepted |
| [0005](0005-compat-secret-values-and-defensive-events.md) | Compat, secret values and defensive event registration | accepted |
| [0006](0006-savedvariables-and-schema-versions.md) | SavedVariables and schema versions | accepted (migrations and defaults run by *Store*, 0069) |
| [0007](0007-offline-tests-with-lupa-and-mock.md) | Offline tests with lupa and a mock client | accepted |
| [0008](0008-lf-line-endings.md) | LF line endings in all text files | accepted |
| [0009](0009-git-flow-branch-pr-squash.md) | Git flow: one branch per step, pull request, squash merge | accepted |
| [0010](0010-forever-api-dump-as-reference.md) | The Forever API dump as a reference, never copied | accepted |
| [0011](0011-name-azeroth-unspoken.md) | The name Azeroth Unspoken | accepted |
| [0012](0012-languages-chosen-by-user.md) | Languages chosen by the user, independent of the client | accepted |
| [0013](0013-github-wiki.md) | The GitHub wiki: a player's manual generated from `docs/wiki/` | accepted (revised by W1) |
| [0014](0014-normalized-event-bus-and-isolated-modules.md) | Normalized event bus, isolated modules and the Director as the hook point | accepted |
| [0015](0015-narrative-director-one-intervention-per-moment.md) | Narrative Director: one intervention per moment, multiplicative weights, style that weighs but does not exclude | accepted |
| [0016](0016-character-soul-opt-in-traits-and-total-rp-3-with-consent.md) | Character Soul: opt-in traits as data, soft affinity and hard filters, Total RP 3 with consent | accepted (amended by ADR 0031) |
| [0017](0017-living-memory-selective-memories-and-honest-recall.md) | Living Memory: selective memories, honest recall, manual journal | accepted |
| [0018](0018-multi-axis-relations-automatic-npcs-and-user-chosen-players.md) | Relationships: independent axes, labels as data, automatic NPCs, players chosen by the user | accepted |
| [0019](0019-interlocutor-and-place-ordered-sources-and-places-by-mapid.md) | Interlocutor and place: sources in priority order, weak tendencies, places by uiMapID | accepted |
| [0020](0020-simulated-dialogue-and-real-dialogue-npc-alive.md) | NPC Alive: a simulated dialogue is not a real dialogue | accepted |
| [0021](0021-story-arcs-micro-stories-without-game-effects.md) | Story Arcs: micro-stories that do not touch the game | accepted |
| [0022](0022-automatic-rules-ci-docs-check-and-wiki-sync.md) | Automatic rules: CI, a docs check and the wiki sync | accepted |
| [0023](0023-english-first-addon-and-english-command-names.md) | English first: the addon starts in English and command names are always English | accepted |
| [0024](0024-selection-index-compact-registry-and-bounded-memory.md) | Selection index, compact in-memory registry and bounded anti-repetition memory | accepted |
| [0025](0025-language-and-regional-packs-loaded-on-demand.md) | Language packs and regional packs loaded on demand | accepted (folders and language change amended by 0063, from LANG-1) |
| [0026](0026-player-records-user-choices-apart-from-observations.md) | Player records: what the user chose is kept apart from what the addon observed | accepted |
| [0027](0027-sqlite-authoring-archive-and-exporter.md) | SQLite authoring archive, exporter to the pack folders and coverage reports | accepted |
| [0028](0028-world-variables-weather-day-subzones-quests-reputation-rest-and-flight.md) | World variables: weather, day and night, subzones, quests, reputation, rest and flight | accepted |
| [0029](0029-specificity-tiers-themes-motifs-and-category-quotas.md) | Specificity tiers, themes and motifs, and per-session category quotas | accepted |
| [0030](0030-proximity-session-proposal-and-account-shared-list.md) | Proximity as a session proposal, and a list of people shared by the account's characters | accepted |
| [0031](0031-intensity-traits-emotional-state-and-the-tone-of-a-return.md) | Intensity traits, an emotional state with decay, and the tone of a return | accepted |
| [0032](0032-monologues-of-whole-phrases-and-composite-situations.md) | Monologues of whole phrases, and composite situations of the Director | accepted |
| [0033](0033-keys-shared-between-packs-refused-unless-overridden.md) | Keys shared between packs: refused, unless the pack says `override = true` | accepted |
| [0034](0034-licensing-gpl-code-reserved-phrases.md) | Licensing: GPL code, reserved phrases, MIT pack template, CC BY documentation | accepted |
| [0035](0035-attacks-kills-and-deaths-without-the-combat-log.md) | Attacks, kills and deaths without the combat log: threat, blows and two new unit events | proposed (to confirm in game, #212) |
| [0036](0036-npc-temperament-visible-levels-and-the-first-meeting.md) | NPC temperament, visible levels and the first meeting | accepted |
| [0037](0037-romance-with-npcs-opposite-sex-and-the-vow.md) | Romance with NPCs: opposite sex only, slow attraction and a private vow | accepted |
| [0038](0038-promises-oaths-and-the-oathbreaker-mark.md) | Promises, oaths and the oathbreaker mark | accepted |
| [0039](0039-favours-and-nicknames.md) | Favours the game can check, and nicknames from curated lists | accepted |
| [0040](0040-local-reputation-word-titles-and-rivals.md) | Local reputation: word gets around, honorary titles and NPC rivals | accepted |
| [0041](0041-hostility-grudges-betrayal-witnesses-and-guest-right.md) | Hostility: lasting grudges, betrayal, witnesses and guest-right | accepted |
| [0042](0042-literary-forms-category-pacing-line-breaks-and-long-reading.md) | Literary forms: a category paced on its phrases, line breaks kept in private, long reading in the narrator | accepted |
| [0043](0043-literary-metadata-genre-matrix-interchangeable-stanzas-and-pieces-in-the-archive.md) | Literary metadata, the genre x situation matrix, interchangeable stanzas (the one exception to ADR 0001) and pieces in the archive | accepted |
| [0044](0044-songbook-recall-and-reading-frames-and-the-culture-of-origin.md) | The songbook, recall and reading frames, and the culture of origin chosen by hand | accepted |
| [0045](0045-nemesis-arcs-told-for-many-npcs-killed-by-and-the-song-of-a-fall.md) | Nemesis: arcs told for many NPCs, who killed the character, and the song of a fall | accepted |
| [0046](0046-companion-pet-grief-the-death-of-an-ally-and-letters-in-the-journal.md) | The companion pet, grief, the death of an ally, and letters in the journal | accepted |
| [0047](0047-observed-guid-as-an-identity-aid-for-players.md) | The observed GUID as an identity aid for players | accepted (stability unconfirmed in game) |
| [0048](0048-column-store-and-regional-packs-by-area.md) | A column store for the rules, and regional packs built and dropped by area | accepted (loading on a change of zone untested in game; folders of texts by area amended by 0063) |
| [0049](0049-compact-area-sources-and-a-change-spread-over-frames.md) | Compact sources for the regional areas, and a change of area spread over frames | accepted (frames and memory untested in game; §4 and the order of `Trim` amended by 0063; the scheduler replaced by *Jobs*, 0069) |
| [0050](0050-need-model-near-duplicates-and-content-waves.md) | A need model for the content, a near-duplicate check, and the content waves | accepted (offline tools; the rates are hypotheses) |
| [0051](0051-tiers-mixed-by-share.md) | The tiers mixed by share, and data files under Lua's limit of constants | accepted (offline; the shares are hypotheses) |
| [0052](0052-a-bounded-pick.md) | A bounded pick: large events sampled by tier, and the cost of a pick gated in instructions | accepted (offline tests and projections) |
| [0053](0053-lines-of-the-character-only.md) | The lines of the character only: class and race lines of other characters are never registered | accepted (offline; reading the class and race at load untested in game) |
| [0054](0054-event-rates-per-class-and-the-gestures-a-class-makes-for-itself.md) | Event rates per class, and the gestures a class makes for itself | accepted (offline; the factors are hypotheses, the spell names untested in game) |
| [0055](0055-a-cast-on-oneself-and-a-cast-on-someone-else.md) | A cast on oneself and a cast on someone else | accepted (offline; the shares are hypotheses, the target of a potion untested in game) |
| [0056](0056-pool-shares-the-npc-voice-and-short-lines-in-battle.md) | Pool shares: the NPC's voice and the short lines in battle | accepted (offline; the shares 0.6 and 0.85 are hypotheses, untested in game) |
| [0057](0057-a-pick-that-does-not-grow-with-its-pools.md) | A pick that does not grow with its pools: weights read where the pick needs them, and the tiers of a large group kept as it loads | accepted (offline; untested in game) |
| [0058](0058-nebula-ecosystem-look-and-credits.md) | The interface adopts the look and credits of the NEBULA ecosystem (FDCP), and replaces the flat bronze look | accepted (UI-ECO #284; supersedes the flat bronze look of #187; decisions 1 and 3, separate windows and two themes, superseded by 0064; "no shared library" amended by 0068; untested in game) |
| [0059](0059-a-radial-emote-wheel-held-on-a-key.md) | A radial emote wheel, held on a key the player binds | accepted (offline; untested in game: key state, emotes, sounds, cursor scale, look, timings) |
| [0060](0060-the-bard-voice-and-sharing-a-piece.md) | The Bard voice: a box of its own colour for songs and verses, and a share the player asks for | accepted (offline; relaxes D16 only for an explicit share; untested in game: colour, icon, chat messages, pacing) |
| [0061](0061-active-romance-flirt-answers-an-affinity-table-one-beloved-and-three-tone-tiers.md) | Active romance: flirt answers, an affinity table, one beloved and three tone tiers | accepted (design, step R0; built in R1-R4) |
| [0062](0062-same-sex-flirts-an-npc-always-declines-in-its-own-words.md) | Same-sex flirts: an NPC always declines, in its own words | accepted (offline; amends 0037 and 0061; untested in game: `UnitSex` and `UnitRace` of a dialogue's NPC) |
| [0063](0063-one-folder-per-language-texts-by-context-built-on-demand.md) | One folder per language, its texts split by context and built on demand | accepted (design and offline measures, step LANG-0; built in LANG-1 to LANG-4; amends 0025, 0048 and 0049; guard 2 run by *Jobs*, 0069; untested in game) |
| [0064](0064-the-interface-follows-azeroth-accord-material-3-rules-three-themes-colour-vision-one-main-window.md) | The interface follows Azeroth Accord: Material 3 rules, three themes, colour vision and one main window | accepted (a plan, step UI-AC0 of #532; supersedes decisions 1 and 3 of 0058; decision 7 amended by 0068; nothing built or seen in game yet) |
| [0065](0065-pause-freezes-the-narrator-and-resume-continues-the-same-line.md) | Pause freezes the narrator, and Resume continues the same line | accepted (step FX-5; amends 0003 and 0060; untested in game) |
| [0066](0066-the-skyborne-one-token-two-orders-and-one-table-of-peoples.md) | The Skyborne: one token, two orders, and one table of peoples | accepted (step SKY-1; amends 0048 and 0050; untested in game) |
| [0067](0067-the-places-of-forever-one-table-contested-ground-and-dalaran.md) | The places of Forever: one table, contested ground, and Dalaran by its name | accepted (step PLACES-1; amends 0048 and 0050; untested in game) |
| [0068](0068-shared-code-comes-from-azeroth-lib-and-the-kit.md) | Shared code comes from azeroth-lib and the kit, embedded in the package | accepted (amends 0058 and 0064; adopted step by step with 0069 and 0071) |
| [0069](0069-the-port-to-azeroth-lib-takes-jobs-and-store-only.md) | The port to azeroth-lib takes Jobs and Store only, and the libraries are committed | accepted (applies 0068; U1 done: LibStub and the fetching tool; U2 done: *Jobs* runs the work spread over frames; U3 done: *Store* loads the saved data; untested in game) |
| [0070](0070-names-of-players-shown-as-anna-bell-saved-as-anna-bell-forever.md) | Names of players: shown as "Anna Bell", saved as "Anna-Bell-Forever" | accepted (step U4; amends 0018, 0026, 0030 and 0047; offline, untested in game) |
| [0071](0071-the-kit-enters-fetched-beside-the-addon-not-loaded-not-shipped.md) | The kit enters in two rounds: first fetched beside the addon, not loaded and not shipped | accepted (applies 0068; round 1 done; round 2 is planned in [roadmap-kit.md](../roadmap-kit.md), not started) |

## Pending decisions

- [0035](0035-attacks-kills-and-deaths-without-the-combat-log.md): the detection recipe for attacks, kills, deaths and witnesses (N0, #212). It is accepted, changed or rejected after the owner runs section N0 of the in-game checklist.

## How to write a new one

1. Copy the skeleton below into `docs/adr/NNNN-short-title.md`, with the next number (the file name slug is in English).
2. Write it **before or together with** the change that justifies it, not months later.
3. Add it to the index in this file.
4. If it supersedes a previous decision, change the status of that one to "superseded by NNNN" and say so in the new one.

```markdown
# NNNN. Title: the decision in one sentence

- Status: proposed | accepted | superseded by NNNN
- Date: YYYY-MM-DD

## Context

The problem, the constraints and the forces at play.

## Decision

What is done, in the active voice.

## Alternatives considered

- **Alternative A.** Why not.
- **Alternative B.** Why not.

## Consequences

- Positive: …
- Negative or costs: …

## References

Files, issues, GDD sections, other ADRs.
```

ADRs describe the code **as it is on `main`** and what the roadmap plans. What has not yet been tested in the real client is marked as such.
