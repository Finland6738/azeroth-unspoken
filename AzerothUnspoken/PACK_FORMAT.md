# Azeroth Unspoken: phrase pack format (schema v2)

> **Licence:** this guide and its examples are under the [MIT licence](../AzerothUnspoken_Example/LICENSE): copy them freely to start your pack. A pack that uses only the interface described here may have any licence ([LICENSING.md](../LICENSING.md)); the phrases of Azeroth Unspoken itself are not covered and may not be copied ([LICENSE-CONTENT.md](../LICENSE-CONTENT.md)).

The engine (`Core\`, `Engine\`, `Systems\`, `Integration\`, `UI\`) contains no texts.
All phrases live in packs: the base rules in `Data\`, every text in one folder per language
(`AzerothUnspoken_enUS`, `AzerothUnspoken_itIT`), the rules of the lines bound to one continent in the regional
folders, and additional packs in separate addons (see the `AzerothUnspoken_Example` folder). Everything works offline, inside the
addon's files. How the language and regional folders are loaded is described in
[Language packs and regional packs](#language-packs-and-regional-packs-loaded-on-demand).

Schema v2 (GDD §9) separates **rules** from **texts**:

- a *rule* says **when** a phrase can appear and **who** speaks: event, category, voice, registers,
  depth, tags, weight, cooldown, conditions. It has an `id` that expresses an intention, the same in every language;
- the *texts* are, for each language, one or more **variants** of that intention: same meaning and same register,
  different rhythm and words.

A pack can add phrases, translations, languages, events, registers and conditions **without touching the engine**.
The previous format (`phrases = { { it=, en= } }`) remains valid and is converted on load (see below).

## Creating a pack

1. Copy `AzerothUnspoken_Example` into `Interface\AddOns\` under a new name, for example `AzerothUnspoken_Nani`.
2. Rename the `.toc` file to match the folder name and keep `## Dependencies: AzerothUnspoken`.
3. Write the rules and texts with `AzerothUnspoken:RegisterPack({...})`.
4. Type `/au validate nani` in game (or `/au validate` for everything): the validator tells you what to fix.

> **In an external pack, always call the APIs from the global `AzerothUnspoken:` object.** In the base database files
> the first line `local ADDON, NS = ...` gives the namespace *of the addon*, and there you write `NS:RegisterNPCs(...)`. In a
> separate addon that same line gives the namespace *of your pack*, which has none of these functions:
> `NS:RegisterDialogues(...)` would give `attempt to call method 'RegisterDialogues' (a nil value)`. All the examples in
> this guide are written for an external pack, and `Tests/check_docs.py` loads them as such (see "Trying the
> examples" at the end).

The typical mistake, in a file of an external pack (this example **does not work**, and is tested as such):

<!-- test: error -->
```lua
local ADDON, NS = ...                  -- NS is the pack's namespace, not the addon's
NS:RegisterDialogues({ scripts = {} }) -- attempt to call method 'RegisterDialogues' (a nil value)
```

A complete, minimal pack (two languages, one rule, one text per language):

<!-- test -->
```lua
AzerothUnspoken:RegisterPack({
    id = "nani",                    -- unique among all packs
    name = "Frasi dei nani",
    languages = { "itIT", "enUS" }, -- languages every phrase in the pack must have (optional)
    registry = {                    -- the rules, one per id
        ["nani.battle.01"] = { event = "battle", speaker = "character", styles = { "epic" }, conditions = { race = "Dwarf" } },
    },
    texts = {                       -- the texts per language, with variants
        itIT = { ["nani.battle.01"] = { "Le montagne non arretrano!" } },
        enUS = { ["nani.battle.01"] = { "The mountains do not yield!" } },
    },
})
```

Besides `id`, `name`, `languages`, `registry` and `texts`, a pack can have `events` (new events), `frames`
(narrative frames), `vocab` (vocabulary for placeholders) and `styles`, `categories`, `conditions` (new registers, categories and
conditions). They are all optional and described below.

Texts can also live in separate files, one per language, as the base database does
(`Data\Registry*.lua` for the rules, the folders `AzerothUnspoken_itIT\` and `AzerothUnspoken_enUS\` for the texts):

<!-- test -->
```lua
AzerothUnspoken:RegisterPack({
    id = "nani_testi",
    registry = { ["nanit.battle.01"] = { event = "battle", speaker = "character", styles = { "epic" } } },
})
AzerothUnspoken:AddTexts("itIT", { ["nanit.battle.01"] = { "Le montagne non arretrano!" } }, "nani_testi")
AzerothUnspoken:AddTexts("enUS", { ["nanit.battle.01"] = { "The mountains do not yield!" } }, "nani_testi")
```

The third argument is the id of the pack that carries the texts: if the user turns it off, those texts are no longer used.
Texts can arrive before the rule (file load order does not matter): they wait.

## One rule

<!-- test -->
```lua
AzerothUnspoken:RegisterPack({
    id = "regola",
    languages = { "itIT", "enUS" },
    registry = {
        ["regola.battle.01"] = {
            event = { "battle", "threat" },         -- one event, or several events
            speaker = "character",                  -- who speaks: narrator | inner | character | npc
            styles = { "epic", "ceremonial" },      -- registers; the first is the main one
            depth = { "natural", "literary" },      -- depths it is written for (absent = all)
            tags = { "forest", "calm" },            -- free labels (affinity, search)
            weight = 2,                             -- relative weight (default 1)
            cooldown = 600,                         -- seconds before it can return (optional)
            theme = "courage",                      -- one theme (see "Themes and motifs")
            motifs = { "mountain", "stone" },       -- zero to three concrete images
            conditions = { race = "Dwarf" },        -- conditions (optional; alias: when)
        },
    },
    texts = {
        itIT = { ["regola.battle.01"] = "Le montagne non arretrano!" },
        enUS = { ["regola.battle.01"] = "The mountains do not yield!" },
    },
})
```

| Field | Meaning | If missing |
|---|---|---|
| `event` | event (or list) in which it appears | validator error |
| `category` | category: `combat`, `spellcraft`, `life`, `exploration`, `reflection`, `social` or your own | the event's category, or `general` |
| `speaker` | voice (see below) | inferred from `form` (validator warning) |
| `form` | `say` = spoken, `emote` = third-person narrative, without the name | `emote` for the narrator, `say` for the other voices |
| `styles` | registers (see below) | none (warning) |
| `depth` | `natural`, `literary`, `elevated`: one or more | applies to all |
| `tags` | list of labels: descriptive, or affinity with the character's traits (see below) | none |
| `weight` | a finite number greater than 0 (not NaN, not infinity) | 1 |
| `cooldown` | seconds, a finite number from 0 (also `cooldownSeconds`) | none |
| `theme` | one theme of the closed vocabulary (see "Themes and motifs") | none (no thematic novelty) |
| `motifs` | list of zero to three motifs of the closed vocabulary | none |
| `tier` | specificity tier: `0`-`4` or `generic`, `situation`, `region`, `zone`, `subzone`, `landmark` | deduced from the conditions |
| `genre`, `purpose`, `origin` | a literary form: what it is, what it is for, whose it is (see "Literary forms") | not a literary form, unless tagged `lore` or `genre_*` |
| `kind`, `show` | `"monologue"` (see "Monologues") or `"stanzas"`, a song of interchangeable stanzas, with `show` 1 or 2 (see "Literary forms") | an ordinary phrase |
| `conditions` | table of conditions (also `when`) | always true |

### The texts, with variants

<!-- test -->
```lua
AzerothUnspoken:RegisterPack({
    id = "varianti",
    languages = { "itIT", "enUS" },
    registry = {
        ["varianti.battle.01"] = { event = "battle", speaker = "character", styles = { "epic" } },
        ["varianti.battle.02"] = { event = "battle", speaker = "character", styles = { "epic" } },
    },
    texts = {
        itIT = {
            ["varianti.battle.01"] = {
                "Le montagne non arretrano!",
                "Né un passo indietro: siamo figli della montagna.",
                { "Come la roccia che ci ha generati, noi non cediamo.", depth = "elevated" },
            },
            ["varianti.battle.02"] = "Una variante sola si può scrivere come stringa.",
        },
        enUS = {
            ["varianti.battle.01"] = {
                "The mountains do not yield!",
                "Not one step back: we are children of the mountain.",
                { "Like the rock that bore us, we do not give way.", depth = "elevated" },
            },
            ["varianti.battle.02"] = "A single variant can be written as a string.",
        },
    },
})
```

- A **variant** is a string, or `{ "text", depth = "elevated" }` (or `{ text = "...", depth = { ... } }`) if it is
  written for a specific depth. Without `depth` it applies to all.
- The engine picks the phrase (weight, conditions, anti-repetition) and then **one variant**: it prefers those written for the
  depth chosen by the user (or with no indication), and **never immediately repeats the last variant used**.
- If a variant has placeholders that are missing from the context, the others are used. That is why a good phrase with
  `{target}` also has a variant without placeholders, which always works (GDD §9.4). The validator requires IT and EN
  to have the same combinations of placeholders.
- Languages are written as `itIT` / `enUS` (or in short form: `it`, `en`). A phrase appears only in the languages in which
  it is written: languages are never mixed.
- **Line breaks** (`\n`, #117) are kept: a verse per line, an empty line (`\n\n`) between two stanzas. Other runs of
  spaces become one space. They are for the private voices (`inner`, `npc`), where the narrator shows the lines one at a
  time and scrolls a long text (#126); a chat message is always one line, so in a public voice a break becomes `" / "`
  (validator warning `multilinePublic`). Literary forms use them; ordinary lines stay one sentence or two.

### Who speaks (`speaker`)

Every phrase has one of the four voices of GDD §5.3, shown in the narrator as a label:

| `speaker` | Voice | Form | In chat |
|---|---|---|---|
| `narrator` | external narrator: atmosphere and actions, does not attribute decisions | emote | can become a proposal (usually `/e`) |
| `inner` | inner voice: thoughts, private | spoken | never in chat |
| `character` | the character's public voice: shorter, inspectable | spoken | can become a proposal (usually `/s`) |
| `npc` | NPC, simulated content (ambient dialogues, S8) | spoken | never in chat |

Phrases **never** go to chat on their own: they reach the private narrator and, only if the user has chosen a Chat Gateway
mode other than the private one, become proposals that the user confirms (see `ROADMAP.md`, S2).
Write as `inner` whatever is a thought, not a line to be said aloud: it will never go to chat.

**Emotes** start with a lowercase letter and without the name: the game writes the character's name by itself
(e.g. "*Brann* snuda l'arma...", that is "*Brann* draws his weapon..."). A spoken `character` line can be told inside a **frame** when an emote
is needed; a thought (`inner`) is never put in a frame.

### Personality: affinity tags

`tags` without a colon (`"wry"`, `"heroic"`) are descriptive: the engine ignores them, with one exception: **`lore` and
`genre_*` mark a literary form** (a verse, a song, an inscription; decision D16). Such a line is only for the private voices
(`inner`, `npc`): the validator reports `literaryPublic` (error) for one in `narrator` or `character`, the archive refuses
it, and the Chat Gateway never turns it into chat text whatever its voice. Monologues (`kind = "monologue"`) are private
in the same way. With a colon (or a threshold) they
link the phrase to the traits of the player's character (Character Soul, optional; without traits the phrase is neutral):

| Tag | Effect |
|---|---|
| `temperament:stoic`, `stoicism:high` | **soft affinity**, graded by intensity: ×1.6 when the profile is inside the band (or has that value), ×0.6 at 20 points or more away (or another value), in between near the edge; no change if the trait is not set |
| `stoicism>=60`, `optimism<=30` | soft affinity with a **threshold** on an axis (0-100), graded the same way |
| `req:faith:devout`, `req:stoicism>=60` | **hard requirement**: the phrase comes out only if the profile has that value (or reaches the threshold). Several `req` of the same trait are alternatives, different traits add up. The neutral profile excludes it as well |
| `not:faith:devout`, `not:optimism<=30` | **hard exclusion**: the phrase does not come out if the profile has that value |
| `topic:death` | **topic to avoid**: the phrase does not come out if the player has chosen to avoid it |
| `emo:worried` | the phrase **carries an emotion** (see "Emotions and strong traits" below): factor `E` |

**Axes** (R4, intensities from 0 to 100, bands `low` 0-33, `mid` 34-66, `high` 67-100): `idealism` (cynical <-> idealist),
`concreteness` (dreamer <-> pragmatic), `optimism` (pessimist <-> optimist), `altruism`, `stoicism`, `ambition`,
`spirituality`, `patriotism`, `curiosity`, `vengefulness`; and `irony` (a scale). **Values read from the axes** (the
traits of S5, still valid as tags): `temperament` (`resolute` ambition ≥ 60, `merciful` altruism ≥ 67, `stoic`
stoicism ≥ 67, `cheerful` optimism ≥ 67, `melancholic` optimism ≤ 33, `gruff` altruism ≤ 33, `fierce` vengefulness ≥ 60),
`morality` (`righteous` idealism ≥ 67, `pragmatic` concreteness ≥ 67, `conflicted` idealism 34-66, `disillusioned`
idealism ≤ 33, `hopeful` optimism ≥ 67), `faith` (`devout` spirituality ≥ 80, `spiritual` ≥ 60, `doubting` ≤ 40,
`skeptic` ≤ 20), `motivation` (`duty` patriotism ≥ 60, `vengeance` vengefulness ≥ 67, `glory` ambition ≥ 67,
`knowledge` curiosity ≥ 67, `redemption` optimism ≤ 40, `freedom` patriotism ≤ 33, `protection` altruism ≥ 60). Several
can hold at once: a character can be stoic and fierce. `innerVoice` (`off`, `quiet`, `present`, `vivid`; concerns phrases
with `speaker = "inner"`) and, for `topic:`, `death`, `blood`, `betrayal`, `family`, `religion`, `undead`, `demons`, `romance`.

Writing rule: a phrase that **states** something about the character (faith, a past of vengeance) uses `req:`; one that says
the same things **in a tone** uses soft affinity; one that touches a delicate topic (blood, family) carries `topic:`. A phrase
that only a strong trait may say is better gated by the **conditions** `traitMin` / `traitMax` (below) than by a `req:`
tag: with a condition the phrase is not even a candidate for a neutral profile.
An `ironic` register without an `irony:` tag is already weighted by the player's irony. The validator flags (`badTag`) affinity
tags with a trait, a value or a threshold that does not exist. Examples in `Data/RegistrySoul.lua` and `Data/RegistryEmotions.lua`.

### Registers (`styles`) and depth (`depth`)

The registers are those of GDD §5.1; the user does not choose them: the engine uses them to keep the tone consistent
(and the Narrative Director, from step S4, to choose them according to event, place and personality).

| Register | Vocabulary and rhythm | Situations |
|---|---|---|
| `ancient` | ancient and contemplative: memory, nature, time | forests, ruins, sacred places |
| `epic` | epic and heroic: clear choices, courage | victories, defense, crucial moments |
| `tragic` | tragic and dark: loss, silence | graveyards, death, corrupted zones |
| `intimate` | intimate and reflective: doubts, regrets | memories, returns, rest |
| `everyday` | everyday: simple, concrete vocabulary | inns, merchants, villages |
| `ironic` | ironic: measured wit | some NPCs and personalities |
| `ceremonial` | ceremonial: invocations and ritual formulas | blessings, vows, shrines |

A pack can add registers with `styles = { "bardico" }` in the pack or `AzerothUnspoken:RegisterStyle("bardico")`;
without that, the validator reports a warning.

From step S4 the **StyleResolver** uses registers to weight phrases (never to exclude them):
- each event admits some registers (battle, for example, not the everyday one); a misplaced register weighs half;
- the zone's atmosphere (`forest` → ancient, `dark` → tragic, `city` → everyday...), the chosen depth
  (natural → everyday, ironic, intimate; elevated → ceremonial, epic, ancient) and the voice (`inner` → intimate,
  `narrator` → ancient, tragic, epic; `npc` → everyday, ironic) each add 25% to the preferred register;
- a pack can change the rules: `AzerothUnspoken:RegisterEventStyles("fishing", { "intimate", "ironic" })`
  (registers admitted for an event) and `AzerothUnspoken:RegisterMoodStyles({ coast = { "everyday" } })` (registers preferred
  by an atmosphere).

### Themes and motifs (`theme`, `motifs`)

From R3 ([ADR 0029](../docs/adr/0029-specificity-tiers-themes-motifs-and-category-quotas.md)) a rule can say what it
is about. The **theme** is the idea (one per rule); the **motifs** are the concrete images the text shows (zero to
three). The engine remembers, for the session only and never in the saved files, the themes, motifs, voices, frames
and openings of the last interventions, and weighs down a phrase that would bring them back too soon. A rule without
a theme is never penalized for it, but it does not help the variety either.

Both come from **closed vocabularies**, listed with their meaning in `AzerothUnspoken/Data/Themes.lua`:

- themes: `courage`, `duty`, `glory`, `wrath`, `fear`, `fatigue`, `mortality`, `loss`, `hope`, `faith`, `magic`,
  `nature`, `landscape`, `home`, `journey`, `memory`, `fellowship`, `growth`, `mystery`, `solitude`, `humour`;
- motifs: arms and war (`blade`, `shield`, `armour`, `banner`, `horn`, `drum`, `arrow`, `scar`, `wound`, `blood`,
  `bone`), elements and sky (`fire`, `ash`, `smoke`, `light`, `shadow`, `sun`, `moon`, `star`, `sky`, `wind`, `rain`,
  `storm`, `snow`, `ice`, `water`, `sea`, `river`), land (`stone`, `earth`, `dust`, `sand`, `mountain`, `tree`,
  `roots`, `leaf`, `flower`, `grass`), creatures (`wolf`, `bird`, `beast`, `dragon`), people and things (`hand`,
  `eye`, `breath`, `voice`, `song`, `heart`, `tears`, `bread`, `ale`, `hearth`, `coin`, `book`, `crown`, `bell`,
  `door`, `road`, `grave`, `mask`, `chain`, `candle`), time (`dawn`, `dusk`, `night`, `season`).

An unknown theme or motif is a validator error. A pack can add its own, like registers:

<!-- test -->
```lua
AzerothUnspoken:RegisterPack({
    id = "mare",
    languages = { "itIT", "enUS" },
    themes = { "seafaring" },                       -- or AzerothUnspoken:RegisterTheme("seafaring")
    motifs = { "sail" },                            -- or AzerothUnspoken:RegisterMotif("sail")
    registry = {
        ["mare.zone.01"] = { event = "zone", speaker = "inner", styles = { "intimate" },
            theme = "seafaring", motifs = { "sail", "wind" }, conditions = { mood = "coast" } },
    },
    texts = {
        itIT = { ["mare.zone.01"] = "Una vela all'orizzonte. Il vento sa dove va, io no." },
        enUS = { ["mare.zone.01"] = "A sail on the horizon. The wind knows where it goes; I do not." },
    },
})
```

How to choose them is in [CONTRIBUTING.md](../CONTRIBUTING.md#themes-and-motifs).

### Specificity tiers (`tier`)

Every rule has a **tier**: `0` generic, `1` situation or region, `2` zone, `3` subzone, `4` landmark. It is deduced
from the conditions (at the top level and in `place`): `landmark` (R3b) gives 4; `subzone` gives 3; `zone`, `place.zone`, `place.mapID` give 2;
`mood`, `instance`, `instanceType`, `place.continent`, `place.tags`, `place.territory` and the capitals give 1, and so
does any other condition that narrows the moment (a class, a target, a memory, a relation); `chance`, `depth`,
`intensityMin`/`Max` and anything under `not` give nothing. Write `tier` only to override it.

When a phrase is chosen, the tiers form three levels that share the picks: **place** (zone, subzone, landmark) about
50%, **situation** (class, race, faction, mood and the other conditions of tier 1) 35%, **generic** 15%, renormalised over
the levels that have phrases not used recently. Inside the place level the most specific tier wins while it has at least
three phrases not used recently (counting the tiers above it). A level with fewer than three such phrases competes inside
the level below it. So phrases for a place are preferred when the character is there, and the generic ones never go
silent. Write at least three for a place if you want them to have their own share.

**Depth** (Natural, Literary, Elevated) is the one chosen by the user (`/au depth`). It does not exclude phrases:
those written for another depth **weigh less** (×0.3), so silence never results from a lack of suitable texts.
A phrase without `depth` is never penalized. As a rule of thumb: `natural` is direct and everyday,
`literary` is the base tone, `elevated` is ornate, ancient or ceremonial.

### Monologues (`kind`, `parts`, `order`, `chainable`)

A **monologue** (#99, [ADR 0032](../docs/adr/0032-monologues-of-whole-phrases-and-composite-situations.md)) is two or
three whole phrases said one after the other as **one** intervention: one line in the narrator, one slot of the
Director's budget and quotas. It is a rule with `kind = "monologue"` and `parts`, the ids of the phrases in the order
they are said; it has **no texts of its own**. Each part is an ordinary rule with its own texts and `chainable`:

- `chainable = "only"`: written to go in a monologue, never said alone (it is not a candidate of its event);
- `chainable = true`: a phrase that also stands on its own.

Rules the validator checks:

- **private voices only**: the monologue and its parts speak as `narrator` or `inner`, never in chat;
- the first part has the **form** of the monologue (a narrator `emote` follows the character's name); the other parts
  are whole sentences in the form `say` (for the inner voice everything is `say`);
- every part has the monologue's **theme** or one of its **motifs**, and a register near the monologue's;
- 2-3 parts; per language the longest variant of a part is at most 160 bytes and the longest combination at most 380;
- `order = "free"` lets the parts after the first change places (the first always opens); the default is `"fixed"`;
- not in combat or spellcraft (a warning): a monologue is for a quiet moment.

**Every variant of a part must go with every variant of the next part**: read them in all their combinations. The
engine never cuts, joins or fills a phrase (ADR 0001); it only says whole phrases in a row. A monologue weighs less
(×0.2) while another one is among the last six interventions, and each part counts as used when the monologue speaks.
`Engine.R1_COMPAT` switches monologues off.

<!-- test -->
```lua
AzerothUnspoken:RegisterPack({
    id = "pensieri",
    languages = { "itIT", "enUS" },
    registry = {
        ["pensieri.ponte"] = { event = "muse", speaker = "inner", styles = { "intimate" },
            theme = "journey", motifs = { "river", "road" },
            kind = "monologue", parts = { "pensieri.ponte.1", "pensieri.ponte.2" } },
        ["pensieri.ponte.1"] = { event = "muse", speaker = "inner", styles = { "intimate" },
            theme = "journey", motifs = { "river" }, chainable = "only" },
        ["pensieri.ponte.2"] = { event = "muse", speaker = "inner", styles = { "intimate" },
            theme = "journey", motifs = { "road" }, chainable = "only" },
    },
    texts = {
        itIT = { ["pensieri.ponte.1"] = { "Il fiume non si ferma per nessuno.", "L'acqua sotto il ponte ha fretta." },
            ["pensieri.ponte.2"] = { "Nemmeno io, a quanto pare.", "Forse ha ragione lei." } },
        enUS = { ["pensieri.ponte.1"] = { "The river stops for no one.", "The water under the bridge is in a hurry." },
            ["pensieri.ponte.2"] = { "Nor do I, it seems.", "Perhaps it knows something." } },
    },
})
```

### Literary forms (`genre`, `purpose`, `origin`, `kind = "stanzas"`)

A verse, a song, an inscription, a saying or a tale is a **literary form** (#119, [ADR 0043](../docs/adr/0043-literary-metadata-genre-matrix-interchangeable-stanzas-and-pieces-in-the-archive.md)).
It is always private (`inner` or `npc`), in the category `lore` (rare, never in combat, the setting "Literary forms"),
and says what it is in three fields with closed vocabularies (`Data/Themes.lua`, `literary`; a pack can add values with
`literary = { genres = {...}, purposes = {...} }`):

| Field | Values |
|---|---|
| `genre` | `verse`, `song`, `formula` (a saying, a proverb, a vow), `epigraph` (carved or written on a place), `prose`, `tale` |
| `purpose` | `remember`, `mourn`, `amuse`, `accompany`, `bless`, `warn`, `advise`, `celebrate` |
| `origin` | `common` (anyone could have heard it), `personal`, `culture:<people>` in lower case: matched against the culture the user chooses, never against the race (decision D17) |

**Cultures** (#124, [ADR 0044](../docs/adr/0044-songbook-recall-and-reading-frames-and-the-culture-of-origin.md)). The
peoples of `culture:<people>` are declared in `literary.cultures` (`human`, `dwarf`, `gnome`, `kaldorei`, `queldorei`,
`orc`, `troll`, `tauren`, `forsaken`, `skyborne`; a pack may add one, with the interface key `culture_<people>`), and an undeclared
one is an error. The user chooses the culture of origin by hand in the character soul, never from race or class. A
`culture:` piece weighs **x1.4** in the chosen culture, **x0.8** for another culture in a voice that is not the
character's (`npc`, `narrator`), **0** for another culture in the first person (`inner`); with **no culture chosen it is
never said** (only `common` and `personal` pieces). The numbers are data (`literary.culture`). A rule may also ask
`conditions = { culture = "dwarf" }` (or a list).

A `genre` alone makes a rule a literary form (category `lore`, private). A `song` or a `formula` has no placeholder.
The validator also warns when a piece breaks the **genre x situation matrix** (an `amuse` piece in a dark, plagued or
cursed place or after a death; a `mourn` piece in an ironic or everyday register; an `epigraph` away from a ruin, a
sacred place, a monument or a landmark; an `accompany` piece away from a journey) or names a **warning word** (the night,
snow, a return, faith) that its conditions do not guarantee. Both lists are data in `Data/Themes.lua` (`literary.matrix`,
`literary.words`); a pack may add rows. Only warnings: the review decides. There is no excerpt: a piece never goes to chat.

**Interchangeable stanzas** (#127, the one exception to whole phrases). A song with `kind = "stanzas"` has, in each
language, a **frame** first (the attribution and the fixed refrain, with `{stanzas}` once where the stanzas go) and then
three to six **stanzas**, in the order they are sung. `show` (1 or 2, default 1) of them are said each time, at random
but always in that order, with an empty line between two; the one that opened the song last time does not open it next
time. The stanzas are written together: the same number of verses and about the same syllables verse by verse, the same
stanzas in every language, none of another song or added by another pack (validator errors).

<!-- test -->
```lua
AzerothUnspoken:RegisterPack({
    id = "canzoni",
    languages = { "itIT", "enUS" },
    registry = {
        ["canzoni.strada"] = { event = "journey", speaker = "inner", styles = { "everyday" },
            tags = { "lore", "genre_road_song", "origin_sung" }, cooldown = 4 * 86400,
            genre = "song", purpose = "accompany", origin = "common",
            kind = "stanzas", show = 1, conditions = { combat = false } },
    },
    texts = {
        enUS = { ["canzoni.strada"] = {
            "A walking song comes to mind:\n{stanzas}\n\nStep by step,\nthe road is long.",
            "The hill is steep,\nthe pack is old.",
            "The rain will come,\nthe sun will go.",
            "The fire is low,\nthe night is cold.",
        } },
        itIT = { ["canzoni.strada"] = {
            "Viene in mente una canzone da cammino:\n{stanzas}\n\nPasso su passo,\nla via è lunga.",
            "Erto è il colle,\nvecchia la sacca.",
            "Viene la pioggia,\nil sole va.",
            "Basso è il fuoco,\nfredda la sera.",
        } },
    },
})
```

**The songbook and recall** (#122, #123, [ADR 0044](../docs/adr/0044-songbook-recall-and-reading-frames-and-the-culture-of-origin.md)).
Every literary piece shown goes in the character's songbook (its id and the time, never its text). Later, at a quiet
moment (`literary.recall.moments`), the event `lore_recall` may bring it back as a memory, in the inner voice, with the
same id: a **recall** or **reading frame** takes the place of the piece's **first line** (the attribution) and the
verses follow. So write the attribution on a line of its own, and keep the verses meaningful without it. Recall frames
are frames with `mode` (`recall` for a piece heard, `reading` for one read), the `genres` they bring back and `{line}`
on a line of its own, after the frame's words; they are never used for emotes and have no `event`:

<!-- test -->
```lua
AzerothUnspoken:RegisterPack({
    id = "ricordi",
    languages = { "itIT", "enUS" },
    frames = {
        { id = "ricordi.vela", mode = "recall", genres = { "song" }, styles = { "everyday", "intimate" },
          en = "A sailor's tune comes back from the harbour:\n{line}",
          it = "Torna dal porto un motivo di marinai:\n{line}" },
    },
})
```

A piece comes back only if the songbook says it was heard (at least six hours before), it is not muted, a frame of its
genre and of a near register exists (validator warning `recallFrame` otherwise), and frame and verses fit in 600 bytes
(error `recallLength`). The user can mute a piece (never said again), mark it as a favourite or as learned by heart
(it comes back more often) in the Journal tab **Songbook**. Other systems add a piece with
`AzerothUnspoken.Songbook:Add(id, "heard" | "learned")`.

## Events

| Event | When |
|---|---|
| `battle` | start of a combat |
| `victory` | end of a combat that lasted at least 6 seconds |
| `lowhp` | health below 30% in combat (once per combat) |
| `death`, `rez` | death and return to life |
| `levelup` | new level |
| `zone` | entering a new zone |
| `memory_return` | return to an already visited zone (memory recall: only with a real memory) |
| `attack` | spell or ability in combat |
| `heal`, `buff`, `travel`, `rezother` | heals, blessings, journeys, resurrection of a companion (a profession craft is never `heal` or `buff`) |
| `weather_change`, `dawn`, `dusk`, `subzone_enter`, `landmark` | the weather changed and stayed changed; the client passes from night to day or from day to night; a new subzone; a named place (`landmark`) |
| `quest_progress`, `quest_complete`, `reputation_change` | an objective finished or a quest ready for turn-in; a quest turned in; a reputation standing changed |
| `rest_enter`, `journey` | resting starts (an inn, a city); a flight starts or ends (`journey = "start"` / `"arrival"`) |
| `greet`, `farewell`, `toast`, `thanks`, `jest`, `pray`, `muse`, `threat` | manual commands (`/au greet`, etc.) |
| any name | `/au event <name>` from a macro, or an event declared by the pack (see below) |

A new event is declared in the pack, with a default category, chance (%) and cooldown (seconds)
(the user's choices with `/au chance` take precedence):

<!-- test -->
```lua
AzerothUnspoken:RegisterSpellKeywords({ kind = { fishing = { "fishing", "pesca" } } })  -- spells -> "fishing" event

AzerothUnspoken:RegisterPack({
    id = "pesca",
    languages = { "itIT", "enUS" },
    events = { fishing = { category = "exploration", chance = 20, cooldown = 300 } },
    registry = { ["pesca.01"] = { event = "fishing", speaker = "inner", styles = { "intimate" } } },
    texts = {
        itIT = { ["pesca.01"] = "L'acqua non ha fretta. Forse dovrei imparare da lei." },
        enUS = { ["pesca.01"] = "The water is in no hurry. Perhaps I should learn from it." },
    },
})
```

An event can also name a **related event** (`fallback`): when it has no phrase in the moment, the engine tries that
one (at most three steps, never back to an event already tried), then stays silent. The base declares
`rezother` -> `heal` and `threat` -> `battle`; the validator rejects a fallback to an unknown event or a cycle.

<!-- test -->
```lua
AzerothUnspoken:RegisterPack({
    id = "pesca_notte",
    languages = { "itIT", "enUS" },
    events = { night_fishing = { category = "exploration", fallback = "fishing" } },
})
```

Every spell that contains those words fires the `fishing` event. An event can also be declared with
`AzerothUnspoken:RegisterEvent("fishing", { category = "exploration", chance = 20, cooldown = 300 })`.
Zones can be added as well with `AzerothUnspoken:RegisterZoneMoods({ ["Booty Bay"] = "coast" })`.

## Conditions (`conditions`)

All conditions must be true. A list `{ "A", "B" }` means "A or B".
Phrases with more conditions are more specific and receive a higher weight.

| Key | Values |
|---|---|
| `class` | `WARRIOR`, `PALADIN`, `HUNTER`, `ROGUE`, `PRIEST`, `SHAMAN`, `MAGE`, `WARLOCK`, `DRUID` |
| `race` | `Human`, `Dwarf`, `NightElf`, `Gnome`, `Orc`, `Scourge` (undead), `Skyborne` (both orders: `faction` tells the High Order, Alliance, from the Windshapers, Horde), `Tauren`, `Troll` |
| `faction` | `Alliance`, `Horde` |
| `sex` | `male`, `female` |
| `levelMin`, `levelMax` | number |
| `hpBelow`, `hpAbove` | fraction from 0 to 1 (e.g. `0.3`) |
| `combat`, `dead`, `ghost`, `resting`, `indoors`, `mounted`, `swimming`, `stealth`, `instance` | `true` / `false` |
| `instanceType` | `none`, `party`, `raid`, `pvp`, `arena`, `scenario` |
| `group` | `solo`, `party`, `raid` |
| `zone`, `subzone` | name of the zone or subzone, as it appears in the client (e.g. `"Duskwood"`) |
| `mood` | zone atmosphere (none on Zephras Isle, in Dalaran and in some dungeons of Forever): `forest`, `dark`, `plains`, `mountain`, `snow`, `jungle`, `swamp`, `desert`, `fire`, `plague`, `ruin`, `coast`, `sacred`, `deep`, `city`, `town` |
| `time` | `dawn`, `day`, `dusk`, `night`: night is what the client says is night, dawn and dusk are the transition hours of the day (server time; the old fixed hours are the fallback) |
| `hour` | range `{ 22, 4 }` (also across midnight) |
| `dayTime` | `true` / `false`: the client says it is day / night (`C_DateAndTime.IsDayTime`). False for both when the client does not say |
| `weather` | `clear`, `rain`, `snow`, `storm`, `sand`, `fog` (one or a list): the weather the client reports. An unreadable weather matches none of them (see "The world" below) |
| `hasTarget`, `hostile`, `friendly`, `targetPlayer`, `targetDead`, `elite`, `boss`, `rare` | `true` / `false` |
| `ctype` | target type: `undead`, `demon`, `dragon`, `elemental`, `beast`, `giant`, `mechanical`, `humanoid`, `critter`, `aberration` |
| `targetClass`, `targetRace`, `targetFaction`, `enemyFaction` | the target is a player: their class, race, faction; `enemyFaction` if they are of the opposing faction |
| `targetStronger`, `targetWeaker` | the target is at least 3 levels above, or 5 below |
| `targetName` | part of the target's name |
| `spell` | part of the spell's name (e.g. `{ "hearthstone", "pietra del ritorno" }`) |
| `spellKind` | `heal`, `buff`, `rez`, `travel`, `taunt`, `shout`, `stealth`, `summon`, `bandage` (First Aid), `weapon` (poisons, sharpening stones, weightstones), `aspect` (a hunter's aspects) or an added kind. A bandage on oneself fires `heal` for a warrior, rogue, hunter or mage; out of combat a shout, a rogue's `weapon` and an `aspect` fire `buff` (`NS.SELF_CASTS`, ADR 0054): a `buff` or `heal` line whose wording does not fit them writes `["not"] = { spellKind = ... }` |
| `castOnSelf` | `true` / `false`: the character's own cast that fired the event (`heal`, `buff`, `rezother`, `attack`...) went to itself, or to someone else. No target (a potion, a healthstone) or the character's own name is on oneself (ADR 0055). Unknown outside a cast of the character: then neither value matches. A `heal` or `buff` line that speaks to the one healed or buffed writes `castOnSelf = false`, so a potion drunk or a heal cast on oneself with a friend targeted never speaks to the friend |
| `element` | `fire`, `frost`, `shadow`, `holy`, `nature`, `arcane`, `physical` |
| `depth` | the depth chosen by the user: `natural`, `literary`, `elevated` |
| `intensityMin`, `intensityMax` | intensity chosen by the user (0–100) |
| `situation` | a composite situation of the Director (one id or a list, see "Direction: composite situations"): the phrase is written for it and speaks only in it |
| `chance` | extra probability for this phrase alone, from 0 to 100 |
| `firstVisit`, `repeatVisit` | `true` / `false`: it is the first visit to this zone, or a return (see "Memory" below) |
| `lastVisitBad` | `true` / `false`, or `"death"` / `"flight"`: the previous visit to this zone ended badly, by a death or a flight |
| `visitsMin`, `visitsMax` | number of visits to the zone, this one included |
| `daysSinceLastVisit` | days since the end of the previous visit: a number (at least that) or `{ from, to }` (from included, to excluded) |
| `remembered` | a narrative flag, or a list (one is enough): `remembered = "first_death"` |
| `["not"]` | conditions that must be **false**: `["not"] = { race = "Scourge" }` |
| `any` | at least one of the groups: `any = { { race = "Human" }, { class = "PALADIN" } }` |
| `func` | Lua function: `func = function(ctx) return ctx.hp > 0.9 end` |

An unknown condition, or one with a wrong value, makes the phrase **never chosen** (it does not raise errors) and the validator reports it.
A `func` that raises an error is false too (the phrase is not said), and the error is listed in `/au debug` under
`conditions`, once with a count, so you can see why your line is silent.

**Only the character's class and race are loaded** (C0f, [ADR 0053](../docs/adr/0053-lines-of-the-character-only.md)). A
phrase whose `class` or `race` (the player's, at the top level of `conditions`, a value or a list of values) leaves out
the class or the race of the character can never be said in that session, so the addon does not register it, in any
pack: built-in, regional or yours. Its texts are dropped when they arrive, and `/au packs` counts them. Nothing changes
in what you write. What it means for a pack:

- A phrase about **someone else's** class or race uses `other = { class = …, race = … }` (the interlocutor) or
  `targetClass`, `targetRace` (the target): those are always loaded. So are `class` and `race` inside `["not"]` or
  `any`, and every phrase when the client does not give the character's class or race at load.
- A phrase of another class is **not in the registry** for this character: `Engine.byId[id]` is `nil`, a monologue
  that lists it as a part cannot be said (as before: the part's condition would fail), and texts or `CopyTexts` aimed
  at it do nothing. Do not look up such ids from code expecting them to exist.
- Logging in with another character reloads the interface: that character loads its own lines.

### Memory: first visit, return, memories

The memory conditions (`firstVisit`, `repeatVisit`, `lastVisitBad`, `visitsMin`, `visitsMax`, `daysSinceLastVisit`,
`remembered`) read `ctx.memory`, built by Living Memory (`Systems/LivingMemory.lua`) **only from real memories**.
If memory is off, or there is no data on the place, they are all *false*: a phrase that cites a memory never comes out
without that memory. `ctx.memory` also has `flags` (the narrative flags) and `session` (`deaths`, `levels`, `zones`).

- **First visit**: use the `zone` event with `firstVisit = true`. It is a zone atmosphere like the others, but only the first time.
- **Return**: the `memory_return` event (declared by the `base_memory` pack) is a **memory recall**: "memory recall"
  priority in the Narrative Director (above atmosphere, below exceptional events), active only if the
  memory module is on and **never if the memory does not exist** (engine guard, even with `/au event memory_return`).
- **Editorial rule**: every phrase of a recall event must declare a memory condition (`repeatVisit`,
  `lastVisitBad`, `visitsMin`, `daysSinceLastVisit`, `remembered`, or an `any` in which every group has one). The validator
  reports `recallWithoutMemory` otherwise. A phrase that says "last time it ended badly" uses `lastVisitBad`; one that
  talks about the first death uses `remembered = "first_death"`.
- A pack can declare **other** recall events with `AzerothUnspoken.LivingMemory:RegisterRecall(event, function(memory, ctx) return … end)`
  (the function confirms that the memory exists); the event must also be declared in `events = { … }`.
- Narrative flags are set with `AzerothUnspoken.LivingMemory:SetFlag("name")` (ASCII letters, digits and `_`, at most
  32 characters) and are also set by the game (`first_death`, `first_capital`, `level_10`, `level_20`…).
- A topic to avoid (`topic:death`) also excludes the recall phrases that touch it: write the tag as for any phrase.
- **The tone follows the last visit** (#98). A cheerful or ironic return phrase (event `memory_return`, or conditions with
  `repeatVisit = true` or `visitsMin`; an `ironic` register or a `temperament:cheerful` / `emo:happy` tag) must declare
  `lastVisitBad = false`, so it never comes out after a death or a flight there. Gallows humour **about** the bad visit
  (`lastVisitBad = true`, `"death"` or `"flight"`) is allowed only for an ironic character: it carries `req:irony:high`.
  The validator reports `lightReturnAfterBadVisit` otherwise. `lastVisitBad = false` does not count for the weight `C`.
- **A death is not a flight** (#162). `lastVisitBad = true` is a death **or** a flight: a phrase that names the death
  ("where I fell", «dove sono {g:caduto|caduta}») uses `lastVisitBad = "death"`. The validator warns (`badVisitDeath`)
  about a death named under `true` or `"flight"`.
- **New ground and coming back** (#162). A phrase of a place event (`zone`, `subzone_enter`, `landmark`) that assumes a
  first visit ("new ground", «terra nuova», "first time") declares `firstVisit = true`; one that assumes a return
  ("here again", «di nuovo qui») declares a return (`repeatVisit = true`, `visitsMin`...). Otherwise it also speaks on the
  other kind of visit. The validator warns (`visitWord`); phrases with another memory condition are left alone, since a
  return may remember "the first time". "Again" alone is not checked ("the grass bends and rises again").

### Relationships: greetings, farewells, companions, known NPCs

The relationship conditions read `ctx.relation` and similar, built by the relationships system (`Systems/Relationships.lua`)
for the **person of the interaction**: the NPC being talked to (dialogue, merchant...) or the target. If the person is not
in the list, **they are all false** (except `isKnown = false`): a phrase that cites a relationship does not come out without that relationship.

| Condition | Holds if |
|---|---|
| `relation = "friend"` (or a list) | the label in use is one of these: `stranger`, `acquaintance`, `indifferent`, `friend`, `comrade`, `rival`, `enemy`, `disliked`, `wary`, `feared`, `lover`, and `ally` (given only by the user, never derived from the axes) (and those added by packs with `AzerothUnspoken:RegisterRelationData`). A label chosen by hand by the user takes precedence over the derived one |
| `disposition = "close"` | the overall disposition: `hated`, `enemy`, `unfriendly`, `suspicious`, `neutral`, `acquaintance`, `friend`, `close`, `bond` |
| `trustMin`, `trustMax`, `respectMin`, `affectionMin`, `fearMax`, `loyaltyMin`... | the axis is at least / at most that number: `familiarityMin`, `trust`, `respect`, `affection`, `fear`, `loyalty`, `attraction` (this one only if the user has turned it on) |
| `isKnown = true` / `false` | the person is known well enough (minimum familiarity, or chosen label; a player in the list is always known) / is not known |
| `relationKind = "npc"` (or `"player"`) | the person is an NPC or a player |
| `withRelation = "friend"` | **a group companion** has that label (for battle or victory beside someone) |
| `feeling = "resentment"` (or a list) | the user chose one of these feelings for the person (up to two): `trust`, `liking`, `wariness`, `fear`, `resentment`, `gratitude`. The user's own words: they do not change the label or the axes by themselves |
| `relDaysSince = 7` or `{ 7, 30 }` | whole days since the **previous** meeting with that player: at least 7, or from 7 up to but not including 30. The state before the first meeting of the session is used, so the days do not drop to 0 the moment the person is recognised. False with no earlier meeting |
| `relMetHere = true` | the previous meeting was in the place where the character is now (the map id, or the zone name when there is none). False with no place on record |
| `relShared = "group_combat"` (or a list) | the addon has recorded that kind of experience with this player: `group`, `trade`, `duel`, `invite`, `emote`, `whisper`, `target` or `group_combat` (a fight fought in a group). Never from chat |
| `relMetLevels = 10` or `{ 5, 10 }` | levels the character gained since the **first meeting** with that NPC: at least 10, or from 5 up to but not including 10 (N2, #214). False when the level then is not known |
| `relMetDays = 60` or `{ 7, 30 }` | whole days since the first meeting with that NPC |
| `relMetTime = "night"` (or a list) | the time of day of the first meeting: `dawn`, `day`, `dusk`, `night` |
| `relMetWeather = "rain"` (or a list) | the weather of the first meeting, when the client said it: `clear`, `rain`, `snow`, `storm`, `sand`, `fog` |
| `relVowed = true` | the character made the private vow to that NPC at the top of a romance (N3, #215); false for a player and for nobody |
| `relPromiseDays = 7` or `{ 7, 30 }` | whole days the oldest open promise to that NPC has waited: a quest accepted from them and not yet handed in or abandoned (N4, #216). False with no open promise |
| `relOathbroken = true` | that NPC remembers an oath the character broke (the mark has not faded yet) |
| `oathbreakerHere = true` | the place where the character is (the map) remembers an oath broken there. It needs no person: it is not a relationship condition |
| `relFavour = true` | that NPC asked the character a favour that is still open (N5, #217) |
| `relNick = true` | that NPC gave the character a nickname (N5, #217), and the **Nicknames** option is on: the placeholder `{nickname}` composes |
| `townTitle = "friend"` (or a list) | the honorary title the character holds in the town where they stand (N6, #218): `friend`, `champion` or one a pack registered in `towns.titles`. False elsewhere, and while the town remembers a broken oath. Not a relationship condition |
| `townWord = "good"` or `"bad"` | the word of the character in the town where they stand: the weakened share of what they did with its NPCs. False in between and outside a known town. Not a relationship condition |
| `relRival = "jealous"` or `"ironic"` (or a list) | that NPC noticed, within the last `rivalries.days` days, that the character grew close to their curated rival; the tone follows the NPC's temperament. A relationship condition |
| `relFoe = "attacked"`, `"killed"` or `"host"` (or a list) | that NPC holds a grudge (N1, #213): the character struck them first, killed them once, or broke guest-right under their roof (the strongest of the three). A relationship condition |
| `townBetrayed = true` | the town where the character stands remembers a betrayal (an attack on its own people that someone saw, or on the host of the hearth), until it fades. Not a relationship condition |
| `townFoe = true` | the town or city where the character stands remembers them as a foe of the other faction. Not a relationship condition |
| `homeReturn = true` | the character came back to the town of their hearth after a long journey, a few minutes ago. Not a relationship condition |
| `petKind = "beast"` or `"demon"` | the companion pet (N8, #220) is a hunter's beast or a warlock's demon: the pet out now, or the one the line is about. Not a relationship condition |
| `petStage = "familiar"` (or a list) | the bond with that pet: `new`, `familiar`, `trusted`, `bonded`, or a stage a pack registered in `companion.pet.stages` |
| `petMood = "happy"`, `"content"` or `"unhappy"` (or a list) | that pet's mood (`C_PetInfo.GetPetHappiness`; hunters only: a demon has none) |
| `grief = "pet"`, `"npc"` or `"ally"` (or a list) | the loss a grief or a lament is about (N8, #220, #125): the pet, an NPC the character was close to, a group member. Only the events `pet_grief`, `npc_grief`, `ally_death` and `lament` carry it |
| `romanceStage = "courtship"` (or a list) | active romance ([ADR 0061](../docs/adr/0061-active-romance-flirt-answers-an-affinity-table-one-beloved-and-three-tone-tiers.md)): the stage with that NPC, `none`, `interest`, `courtship`, `declared`, `vowed`, `ended`, `past` or `samesex`. Only with the attraction axis on. A relationship condition |
| `romanceBeloved = true`, `romanceOther = true` | that NPC is the character's beloved; the character has a beloved who is someone else. Relationship conditions |
| `romanceJealous = true` | that NPC, the beloved, heard of a flirt with another and is still jealous (7 days). A relationship condition |
| `romanceNight = true` | the night of romance (the world's hour between 21 and 5, `tone.night` of `Data/Romance.lua`). Not a relationship condition |
| `romanceTier = 1`, `2` or `3` | the tone the line is written at: 1 Courteous, 2 Intimate (fades to black), 3 Explicit (only in the 18+ pack). **Required** on every rule of a romance event; a line is picked only at the tier the engine chose |
| `romanceOutcome`, `romanceKind`, `romanceMoment`, `romancePhase`, `romanceDate` | the answer to a flirt (`welcome`, `cold`, `refuse`), the kind of flirt (`glance`, `compliment`, `gift`, `walk`, `invite`, `moment`), the popup's moment (`declaration`, `date`, `vow`), its phase (`open`, `welcome`, `cold`, `refuse`) and the date option chosen (`walk`, `supper`, `stargaze`, `night`, or one a pack adds) |

`feeling`, `relDaysSince`, `relMetHere` and `relShared` need a person in the list like the others, and count as a relationship condition for the validator. The last three are for **players** (they come from what the addon observed, `seen`); for an NPC they are false. `relMetLevels`, `relMetDays`, `relMetTime` and `relMetWeather` are for **NPCs** (the first meeting the addon kept, N2): for a player they are false, and an NPC met before version 3 of the relationships has only `relMetDays`. They count as relationship conditions too, as do `relPromiseDays`, `relOathbroken`, `relFavour` and `relNick` (for an NPC only).

- **Placeholder** `{relation}`: the label in the chosen language (or the text the user gave it), **in the person's gender** when the noun has one (`amico`/`amica`, `temuto`/`temuta`; issue #41). Without a person the variant is discarded; with a person whose sex is unknown the first form applies (the masculine). The `RegisterRelationData` data write the noun with a list `name = { it = { "amico", "amica" }, en = "friend" }`. To agree an adjective with the person use `{og:…\|…}`.
- **Placeholder** `{nickname}` (N5, #217): the nickname the NPC of the interaction gave the character, a curated word of `nicknames` in `Data/Relationships.lua`, in the chosen language and in the character's gender. Without one the variant is discarded, so a line that uses it also declares `relNick = true`. Packs add nicknames, favour templates of the four known kinds (`return`, `buy`, `rest`, `visit`) and destinations with `AzerothUnspoken:RegisterRelationData({ nicknames = { ... }, favours = { ... } })`, in the same shape as the base data; each new favour template needs its texts (`rel_favour_ask_<id>_N`, `rel_favour_done_<id>_N`, `rel_favour_what_<id>`) in every language.
- **Affinity tags with the `rel.` scope** (factor `R` of the weight, same grammar as the Soul ones): `rel.relation:friend`, `rel.disposition:close`, `rel.feeling:gratitude` (a person can have two feelings, so this is a set: `rel.req:feeling:fear` asks for it, `rel.not:feeling:resentment` excludes it), `rel.trust:high` (`low`/`mid`/`high` bands of the axes) are **soft affinity**; `rel.req:relation:rival` is a **hard requirement** (without that relationship the phrase does not come out); `rel.not:relation:enemy` a **hard exclusion**. The validator reports (`badTag`) tags without the scope for these traits.
- **Warm lines and relationships (issue #105)**: a phrase tagged `warm` (a friendly line: "old friends", "so good to see you") in the `greet`, `farewell`, `other_action` or `relation_player` events must **exclude the negative relationships** (`enemy`, `disliked`, `wary`, `feared`), otherwise the validator reports `warmWithoutRelation`. Ways to satisfy it: `relation = { "friend", "comrade" }` (any list without the four negatives), `["not"] = { relation = { "enemy", "disliked", "wary", "feared" } }` (also inside `other`), the four tags `rel.not:relation:<label>`, or axis thresholds `affectionMin >= -24`, `trustMin >= -29` and `fearMax <= 59`. A line meant ironically carries the tag `ironic` and is exempt. The weight also drops a `warm` line to zero for a person the user feels `wariness`, `fear` or `resentment` for, whatever the label says (the feeling is the user's word, #109).
- **Register**: with familiarity the narrator prefers different registers (from the formal `ceremonial` to the intimate `intimate`): the phrase's `styles` do the rest.
- **`relation_npc` event** (declared by `base_relations`): meeting an NPC already known. Each of its phrases must declare a relationship condition (`relation`, `isKnown = true`, `relationKind`...): the validator reports `relationWithoutRelation` otherwise. A pack can declare other events of this kind with `AzerothUnspoken.Relationships:RegisterRelationEvent(event, function(ctx) return … end)`.
- **`relation_player` event** (declared by `base_relations`, #106): a known player recognised, with the same "memory" priority. The Director is offered one candidate per person and session, when a listed player joins the group, when one of them duels, invites or emotes at the character, and (only if the user turns it on) when they are the target. Its phrases use `relationKind = "player"` plus `feeling`, `relation`, `relDaysSince`, `relMetHere` or `relShared`, and can use `{other}` (the player's name). Silence stays a valid outcome: the Director's budget, moment and chance still apply, and the meeting is recorded either way.
- Examples: `Data/RegistryRelations.lua` (109 IT/EN phrases; the `rel.player.*` ones show the conditions of the observations, the `rel.npc.met.*` ones those of the first meeting).

### Interlocutor and place: who we meet, where we are

Two **sub-tables** read `ctx.other` (`Systems/Interlocutor.lua`: the target, the NPC being talked to, whoever has just
directed an emote at us or challenged us to a duel) and `ctx.place` (`Systems/Place.lua`). Inside them the same operators as at the
top level apply (lists, `not`, `any`, `func(object, ctx)`); without an interlocutor or a place a required value
does not match, `field = false` does. Every field counts toward the phrase's specificity.

<!-- test -->
```lua
AzerothUnspoken:RegisterPack({
    id = "contesto",
    languages = { "itIT", "enUS" },
    registry = {
        ["contesto.inn.01"] = { event = "npc_meet", speaker = "npc", styles = { "everyday" },
            conditions = { other = { role = "innkeeper", any = { { speech = "jovial" }, { temperament = "cheerful" } } } } },
        ["contesto.raid.01"] = { event = "zone", speaker = "inner", styles = { "ancient" },
            conditions = { place = { instanceType = "raid", tags = { "dragon", "fire" } } } },
        ["contesto.duel.01"] = { event = "other_action", speaker = "character", styles = { "epic" },
            conditions = { other = { actions = { "duel", within = 30 } } } },   -- a duel requested in the last 30 seconds
    },
    texts = {
        itIT = { ["contesto.inn.01"] = "Sempre una buona parola, qui, oltre al boccale.",
                 ["contesto.raid.01"] = "Il fuoco ha una voce antica, e oggi parla di noi.",
                 ["contesto.duel.01"] = "Una sfida? Sia: che il migliore resti in piedi." },
        enUS = { ["contesto.inn.01"] = "Always a kind word here, besides the tankard.",
                 ["contesto.raid.01"] = "Fire has an ancient voice, and today it speaks of us.",
                 ["contesto.duel.01"] = "A challenge? So be it: may the better one stay standing." },
    },
})
```

| `other.` | Values |
|---|---|
| `kind` | `npc`, `player`, `creature` |
| `race`, `class`, `faction`, `sex` | game tokens (`Orc`, `NightElf`, `Scourge`; `PRIEST`; `Alliance`; `male`/`female`) |
| `levelMin`, `levelMax`, `classification`, `ctype`, `family`, `reaction`, `hostile`, `name` (contains), `npcID` | game data; `reaction`: `hostile`, `unfriendly`, `neutral`, `friendly`, `honored` |
| `role` | `innkeeper`, `merchant`, `guard`, `questgiver`, `trainer`, `flightmaster`, `banker`, `leader`, `civilian` |
| `temperament`, `morality` | the Character Soul values (`gruff`, `cheerful`…; `righteous`…) |
| `goals` | `profit`, `duty`, `knowledge`, `faith`, `glory`, `survival`, `family`, `power`, `peace`, `freedom` |
| `speech` | `plain`, `formal`, `gruff`, `warm`, `terse`, `florid`, `cryptic`, `jovial` |
| `actions` | a recent action: `quest_offer`, `quest_given`, `quest_done`, `merchant`, `trainer`, `flight`, `innkeeper`, `banker`, `gossip`, `trade`, `group`, `duel`, `invite`, `emote`, `attacks`, `ally`; within 120 seconds, or `{ …, within = seconds }` |
| `relation`, `inGroup`, `secret` | S6b label; is in our group; the identity is secret |

| `place.` | Values |
|---|---|
| `instanceType` | `none`, `party` (dungeon), `raid`, `pvp` (battleground), `arena`, `scenario` |
| `territory` | `friendly`, `hostile`, `contested`, `sanctuary`, `combat` |
| `tags` | one of the listed tags (`forest`, `ruin`, `sacred`, `cursed`, `capital`, `port`, `deep`, `dragon`, `neutral`, `inn`…: those of `Data/Places.lua`) |
| `capital`, `friendlyCapital`, `hostileCapital`, `faction`, `rest` | capital; of one's own faction or the opposing one; who rules the place; rest in the open world |
| `encounter`, `lastEncounter` | `true`/`false` (boss fight in progress, or recently over) or the name |
| `encounterResult`, `groupRole`, `battleground` | `win`/`wipe`; `tank`/`healer`/`damage`; `none`/`queued`/`active` |
| `zone`, `subzone`, `mapID`, `continent`, `mood`, `instanceName`, `instanceID`, `difficulty` | as given by the client |

- **Affinity tags** (factor `C`): `other.role:innkeeper`, `other.temperament:gruff`, `other.speech:jovial`, `other.goals:profit` (with hard `req:` and `not:`) and `place.tag:deep`, `place.instance:raid`, `place.territory:hostile`. A class tendency (`Data/NPCs.lua`) slightly raises the weight of a soft tag, never of a `req:`.
- **Placeholders**: `{other}`, `{otherrole}`, `{otherrace}`, `{otherclass}`, `{instance}`, `{encounter}` (see below).
- **Events** (`base_context` pack): `npc_meet` (an NPC with a recognized role), `other_action` (someone performs an action toward us), `encounter_end` (end of a boss fight). They do not speak without the person or the fight, not even by hand. Entering a dungeon or a battleground is the `zone` event with `place = { instanceType = … }`.
- **Rhythm**: in a battleground, in an arena and against a boss, short phrases (a variant of up to 80 bytes) weigh more and keep 85% of the picks, and such a phrase says one of its short variants there (C0i, ADR 0056): a battle line may have a long variant for the open world beside a short one; in a raid the narrator speaks less.
- **The NPC's voice** (C0i, ADR 0056): in an NPC dialogue the lines whose `other` asks `npcID`, `name`, `temperament`, `morality`, `goals` or `speech` keep 60% of the picks; lines of the role alone (`other = { role = "innkeeper" }`), of the character's race or class, or of the zone share the rest.
- **Editorial rules** (GDD §5.3, §5.4): a merchant does not declaim like a king; race and class give a greeting tied to the homeland or the trade, never a moral judgment.
- **Data** of the packs: `AzerothUnspoken:RegisterPlaces{ zones, subzones, instances, continents }` (tags and themes by client name; `map`/`id` with `verified = true` only if tested in game; `region` when the packs of a zone are in the folder of another region than its continent, as Zephras Isle, continent `zephras`, region `kalimdor`, ADR 0066), `AzerothUnspoken:RegisterNPCs{ [npcID] = { role, temperament, … } }`, `AzerothUnspoken:RegisterTendencies{ class = { … } }` (never morality). Give each call your `pack` id (`pack = "nani"`, a plain text key next to the `npcID` keys for `RegisterNPCs`). A key that another pack already registered (a zone, an `npcID`) is **refused**, not merged and not silently replaced: see "Keys shared between packs".
- **Rivalries** (N6, #218): `AzerothUnspoken:RegisterRivalries({ pack = "...", { npcA, npcB, kind = "trade" } })` adds curated pairs of NPC rivals (both ways; `kind` is `trade`, `craft` or `lore`). Growing close to one makes the other notice, with a private line only. `NS:RegisterRelationData({ towns = { aliases = {...}, titles = {...} } })` adds a building folded into its town or an honorary title.
  Complete example:

<!-- test -->
```lua
AzerothUnspoken:RegisterPlaces({
    pack = "mio_pacchetto",
    zones = { ["Valle di Prova"] = { tags = { "forest", "sacred" }, mood = "forest", continent = "kalimdor" } },
})
AzerothUnspoken:RegisterNPCs({
    pack = "mio_pacchetto",
    [990002] = { name = "Guardia di Prova", role = "guard", temperament = "resolute", speech = "formal" },
})
AzerothUnspoken:RegisterTendencies({ class = { PRIEST = { goals = "faith" } } })
```

- Examples: `Data/RegistryContext.lua` (110 IT/EN phrases).

### The world: weather, day and night, places, quests, reputation, rest and flight

These conditions read what the client says about the world ([ADR 0028](../docs/adr/0028-world-variables-weather-day-subzones-quests-reputation-rest-and-flight.md)). **None of the APIs has been tried in the client yet**: each reading can be "unknown", and then **every condition below is false, for `true` and for `false`** (the line is not chosen; the rest of the content is unchanged). So write the positive form: `weather = "rain"`, not `not = { weather = "clear" }`, which an unknown weather would satisfy.

| Condition | Holds if |
|---|---|
| `weather = "rain"` (or a list) | the weather is that one: `clear`, `rain`, `snow`, `storm`, `sand`, `fog`. A type the client names in another way, or rain with intensity 0, is unknown |
| `dayTime = true` / `false` | `C_DateAndTime.IsDayTime` says day / night. For dawn and dusk use `time = "dawn"` / `"dusk"` |
| `landmark = "inn"` (id or tag, or a list) | the character is in a landmark (`Data/Landmarks.lua`) with that id (`"elwynn.lions_pride_inn"`) or tag (`village`, `inn`, `graveyard`, `camp`, `mine`, `abbey`...) |
| `questActive = true` / `false`, an id or a list of ids | the quest log has a quest / none / that quest. Unknown without `C_QuestLog` |
| `questReady = true` / `false` | right after a `quest_progress` event: the quest that advanced is ready for turn-in or not; otherwise: some quest is ready for turn-in |
| `questJustCompleted = true` / `false` | a quest was turned in within the last three minutes |
| `questAttemptsMin = 3` | the quest just completed had been accepted at least that many times **in this session** (unknown if it was accepted before: then false) |
| `repStanding = "honored"` (or a list) | the last reputation change, within three minutes, reached that standing: `hated`, `hostile`, `unfriendly`, `neutral`, `friendly`, `honored`, `revered`, `exalted` |
| `repDirection = "up"` / `"down"` | the last change was a rise / a fall |
| `onFlight = true` / `false` | `UnitOnTaxi` says the character is on a flight / on the ground |
| `journey = "start"` / `"arrival"` | the last flight just started / just ended (within three minutes) |
| `journeyMin = 120` | the flight that just ended lasted at least that many seconds ("a long journey") |

Editorial rules:

- **A text that names the weather carries `weather`** (or a place condition that already says it). The validator warns when it does not, for the events that describe the surroundings (`zone`, `weather_change`, `dawn`, `dusk`, `subzone_enter`, `landmark`, `journey`, `rest_enter`, quest and reputation events), in English and Italian.
- A text that names a flight carries `onFlight` or `journey`. A line with `{landmark}` is not composed outside a landmark.
- Quest and reputation conditions are about **ids and standings**, never about text: a line must not claim to know what a quest asked.
- Invented lore stays attributed to a voice (decision D7 in #130): "it is said that...", never the narrator as a fact.

Example (the rule is in `Data/RegistryWorld.lua`, the texts in the language folders):

```lua
["world.zone.rain.first"] = { event = "zone", speaker = "inner", styles = { "intimate", "ancient" },
    tags = { "calm", "curiosity:high" }, depth = { "natural", "literary", "elevated" },
    conditions = { weather = "rain", firstVisit = true, ["not"] = { indoors = true } } },
```

#### Landmarks (`Data/Landmarks.lua`)

A landmark is a named place inside a subzone. A pack registers its own with `AzerothUnspoken:RegisterLandmarks({ ... })`; the format is validated at load and by `/au validate` (error `badLandmark`):

| Field | Meaning |
|---|---|
| `id` | required: letters, digits, `.`, `_`, `-`; unique; the same in every language (`"duskwood.raven_hill_cemetery"`) |
| `subzone` | required: the name as the English client shows it (`GetSubZoneText`), compared without regard to capitals |
| `zone` | the zone name (`GetRealZoneText`); without it the subzone matches in any zone |
| `tags` | what kind of place: `village`, `inn`, `graveyard`, `camp`, `mine`, `abbey`... (the values the `landmark` condition accepts, with the ids) |
| `x`, `y`, `radius`, `mapID` | optional, only where the position is reliable: fractions 0-1 of the map (`mapID`, or the map of the character) and the radius (0.02 if missing, at most 0.5). With coordinates the landmark counts only if the client gives the position (`C_Map.GetPlayerMapPosition`, never in instances) and the character is inside the radius |
| `name` | optional display name; `{landmark}` shows the name the client gives |

Entering a subzone that is a landmark fires `landmark`; any other subzone fires `subzone_enter`; **neither loads a pack** (packs load on a change of continent, see the section on regional packs).

Not all the world's data are in the archive: the rules and texts are (`Data/RegistryWorld.lua` and the language folders, round trip of the authoring archive unchanged); the landmark list is engine data like `Data/Places.lua`.

### Emotions and strong traits

The character's **emotional state** (R4, `Systems/Emotion.lua`, a module the user can switch off) is in `ctx.emotion`:
the emotions above 0.05, from 0 to 1, and the `dominant` one (from 0.25). Emotions: `serene`, `happy`, `determined`,
`curious`, `worried`, `tense`, `furious`, `melancholic`, `nostalgic`, `admiring`. Events raise and lower them (appraisal
rules in `Data/Emotions.lua`) and they fade with time.

| Condition | Value | True when |
|---|---|---|
| `emotion` | an emotion or a list | it is the dominant emotion |
| `emotionMin` | `{ worried = 0.3, tense = 0.2 }` | each listed emotion is at least that strong (an absent emotion counts 0) |
| `emotionMax` | `{ happy = 0.2 }` | each listed emotion is at most that strong |
| `traitMin` | `{ stoicism = 70 }` | each listed axis of the personality is set and at least that value |
| `traitMax` | `{ optimism = 25 }` | each listed axis is set and at most that value |

With the emotion module off **every emotion condition is false**: a phrase written for an emotion never comes out. An
axis that is not set satisfies neither `traitMin` nor `traitMax`. These conditions do not raise the specificity tier: the
phrases compete by weight with the others of their place. A phrase that carries an emotion should also have the tag
`emo:<emotion>`: while an emotion dominates, phrases of that emotion weigh up to ×1.6 and phrases of a **clashing** one
(a happy phrase while worried) down to ×0.15 (factor `E`). The old tags `temperament:cheerful`, `temperament:melancholic`,
`temperament:fierce` and `temperament:stoic` count as happy, melancholic, furious and serene.

<!-- test -->
```lua
AzerothUnspoken:RegisterPack({
    id = "umori",
    languages = { "itIT", "enUS" },
    registry = {
        ["umori.zone.worried"] = { event = "zone", speaker = "inner", styles = { "intimate" },
            tags = { "emo:worried" }, conditions = { emotion = { "worried", "tense" } } },
        ["umori.death.stoic"] = { event = "death", speaker = "character", styles = { "ancient" },
            tags = { "topic:death" }, conditions = { traitMin = { stoicism = 70 } } },
    },
    texts = {
        itIT = { ["umori.zone.worried"] = "Ogni ombra sembra più lunga, oggi. Tengo gli occhi sulla strada.",
            ["umori.death.stoic"] = "Dunque. Io e la terra ci rincontriamo." },
        enUS = { ["umori.zone.worried"] = "Every shadow looks longer today. I keep my eyes on the road.",
            ["umori.death.stoic"] = "So. The ground and I meet again." },
    },
})
```

**Writing rule** (GDD §5.4): the emotion is **implied**, never named. Not "I'm worried", but what a worried person notices
and does ("I keep my hand near the hilt"). Not every phrase must show the mood or a trait: most phrases stay neutral.

### New conditions

A pack can declare its own conditions, for data it puts in the context (`AzerothUnspoken:Trigger(event, { hasPet = true })`)
or that it computes by itself:

<!-- test -->
```lua
AzerothUnspoken:RegisterPack({
    id = "animali",
    languages = { "itIT", "enUS" },
    conditions = {
        hasPet = "bool",                                            -- compares ctx.hasPet with the value; "bool", "str", "num"...
        petNamed = function(valore, ctx) return ctx.petName == valore end,   -- computed
    },
    registry = { ["animali.01"] = { event = "battle", speaker = "character", styles = { "everyday" },
        conditions = { hasPet = true, petNamed = "Brontolo" } } },
    texts = {
        itIT = { ["animali.01"] = "Con Brontolo al fianco, nessuna battaglia è davvero sola." },
        enUS = { ["animali.01"] = "With Grumble at my side, no battle is ever truly alone." },
    },
})
```

or `AzerothUnspoken:RegisterCondition("hasPet", nil, "bool")`.

## Ambient dialogues (NPC Alive)

Dialogues with an NPC (step S8, [ADR 0020](../docs/adr/0020-simulated-dialogue-and-real-dialogue-npc-alive.md)) are data like everything else: a pack can add lines and scripts without touching the engine. They are **simulated**: the window declares it ("addon ambient dialogue") and the lines never go to chat.

**The lines** are rules with `speaker = "npc"` and an event `npcd_<role>_<node>` declared by the pack. They only come out inside a dialogue: `AzerothUnspoken:RegisterDialogues` puts a guard on every node event. The conditions are the usual ones (`other = { role, speech, temperament, npcID }`, `isKnown`, `relation`, `remembered`...): so a gruff innkeeper and a jovial one, a known one and an unknown one, or a specific NPC by `npcID` say different things.

**The script** says which nodes there are and what can be answered. The right way to add a dialogue from a
pack is a **new key**, usually a specific NPC `npc:<npcID>`, which **extends** the archetype's script with
`extends` (its own nodes and replies sit on top of the inherited ones; everything else is inherited). Here is a test
innkeeper (invented `npcID`: in the game use the real one, which you read with `/au who` in front of the NPC) who opens
in his own way and then follows the `innkeeper` script:

<!-- test -->
```lua
AzerothUnspoken:RegisterPack({
    id = "oste_prova",
    languages = { "itIT", "enUS" },
    events = {                                              -- the events of the new nodes
        npcd_oste_open = { category = "social", chance = 100, cooldown = 0 },
    },
    registry = {                                            -- the lines: npc voice, node event
        ["ostep.open.01"] = { event = "npcd_oste_open", speaker = "npc", styles = { "everyday" },
            tags = { "other.speech:gruff" },
            conditions = { other = { npcID = 990001, any = { { temperament = "gruff" }, { speech = { "gruff", "terse" } } } } } },
    },
    texts = {
        itIT = { ["ostep.open.01"] = "Siediti, se devi. E se non ordini, almeno non intralciare." },
        enUS = { ["ostep.open.01"] = "Sit down, if you must. And if you're not ordering, at least stay out of the way." },
    },
})
AzerothUnspoken:RegisterNPCs({
    pack = "oste_prova",
    [990001] = { name = "Oste di Prova", role = "innkeeper", temperament = "gruff", speech = "terse" },
})
AzerothUnspoken:RegisterDialogues({ pack = "oste_prova", scripts = {
    ["npc:990001"] = {
        extends = "innkeeper",           -- the base script: `news`, `bye` nodes, `leave` replies...
        role = "innkeeper", npcID = 990001, start = "open",
        nodes = {
            open = { event = "npcd_oste_open", choices = { "news", "leave" } },   -- the `open` node is its own
        },
    },
} })
```

To change an archetype (`innkeeper`, `merchant`, `guard`, `flightmaster`, `trainer`) give the specific NPC its own
script with `extends`, as above: a key held by another pack cannot be taken over by accident (see below).

### Keys shared between packs (`pack`, `override`)

Scripts (`RegisterDialogues`), NPCs (`RegisterNPCs`), places (`RegisterPlaces`: zones, subzones, instances) and arcs
(`RegisterArcs`) are registered **by key**: the archetype or `npc:<npcID>`, the `npcID`, the client name of the place,
the arc id. The base database registers its own under the ids `base_dialogues`, `base_npcs`, `base_places` and `base_arcs`.
The rule (issue #69) is the same for the four:

- **Say who you are.** Pass `pack = "your_pack_id"` to every call (for `RegisterNPCs`, a text key beside the numeric
  keys; for `RegisterArcs` it already was). The same pack registering its own key again (a regional pack built again
  after a return) simply replaces it. A call with no `pack` is never recognised as the owner: it can take a free key but
  not register it twice.
- **A key held by another pack is refused**: that entry is not registered (the others of the call are), the base
  data stays as it was, and an error appears in `/au debug` and in `/au validate` (`keyCollision`, with both pack ids).
  An arc refused this way also loses its `texts` in that call.
- **To replace on purpose, say it**: `override = true` on the entry, or on the whole call. The entry replaces the old
  one **as a whole** (it is never merged: write all the nodes of a script, all the fields of a place), and a
  `keyOverride` warning in `/au debug` and `/au validate` records who replaced what.

```lua
-- not tested here: this call logs the notice on purpose
AzerothUnspoken:RegisterDialogues({ pack = "mio_pacchetto", override = true, scripts = {
    innkeeper = { role = "innkeeper", start = "open", nodes = { ... }, choices = { ... } },   -- the whole script
} })
AzerothUnspoken:RegisterPlaces({ pack = "mio_pacchetto", zones = {
    ["Elwynn Forest"] = { override = true, map = 1429, tags = { "forest", "farmland", "sacred" } },   -- every field
} })
```

To **extend** an archetype without replacing it, prefer a new key with `extends` (`npc:<npcID>`, or your own role).

A complete script with all its nodes (this is how `Data/Dialogues.lua` is built):

<!-- test -->
```lua
AzerothUnspoken:RegisterPack({
    id = "cantiniere",
    languages = { "itIT", "enUS" },
    events = {
        npcd_cantiniere_open = { category = "social", chance = 100, cooldown = 0 },
        npcd_cantiniere_news = { category = "social", chance = 100, cooldown = 0 },
        npcd_cantiniere_bye = { category = "social", chance = 100, cooldown = 0 },
    },
    registry = {
        ["cant.open.01"] = { event = "npcd_cantiniere_open", speaker = "npc", styles = { "everyday" },
            conditions = { other = { role = "banker" } } },
        ["cant.news.01"] = { event = "npcd_cantiniere_news", speaker = "npc", styles = { "everyday" },
            conditions = { other = { role = "banker" } } },
        ["cant.bye.01"] = { event = "npcd_cantiniere_bye", speaker = "npc", styles = { "everyday" },
            conditions = { other = { role = "banker" } } },
    },
    texts = {
        itIT = { ["cant.open.01"] = "Dimmi pure, ma ho poco tempo.", ["cant.news.01"] = "Niente di nuovo, per fortuna.",
                 ["cant.bye.01"] = "A presto." },
        enUS = { ["cant.open.01"] = "Go on, but I haven't much time.", ["cant.news.01"] = "Nothing new, thankfully.",
                 ["cant.bye.01"] = "See you soon." },
    },
})
AzerothUnspoken:RegisterDialogues({ pack = "cantiniere", scripts = {
    banker = {                       -- a new archetype: the key is the role
        role = "banker", start = "open",
        nodes = {
            open = { event = "npcd_cantiniere_open", choices = { "news", "leave" } },
            news = { event = "npcd_cantiniere_news", choices = { "leave" } },
            bye  = { event = "npcd_cantiniere_bye" },            -- no replies: the dialogue ends here
        },
        choices = {
            news  = { label = { it = "Che notizie corrono?", en = "What news is going round?" }, go = "news",
                      flag = "asked_news", relation = "ambient_talk" },
            leave = { label = { it = "Arrivederci.", en = "Farewell." }, go = "bye" },
        },
    },
} })
```

(The lines can use `speech`, `temperament`, `npcID`, `isKnown`, `relation` and `remembered` to tell characters and
relationships apart, as the base ones in `Data/RegistryDialogues.lua` do.)

**Scripts are data, not code.** `RegisterDialogues` takes `{ pack = "<the pack id>", scripts = { [key] = { role, npcID,
extends, start, nodes, choices } } }`. `pack` is the id of the pack the scripts belong to: the game does not need it, but
the authoring archive files the scripts under it (it is how the base `Data/Dialogues.lua` is archived, #143). The
fields of a node are `event` and `choices` (the ids of the replies it offers); those of a reply are `label` (`{ it = …, en
= … }`, the text of each language of the pack), `go` (the node it leads to; none ends the dialogue), `flag`, `relation`,
`when` and `editable`. Write every script as a **literal table** (no helper function, no loop that builds replies): a
reply shared by two scripts is written in both. That is what lets the archive read, check and write them back
(see [Authoring archive](#authoring-archive-nothing-changes-for-external-packs)).

- **Neutral replies, one to three per node** (at most three appear; `when = { … }` hides one). Questions and actions, never a feeling, a character trait or a moral decision attributed to the character; at most 70 bytes, no placeholders, IT and EN. The validator (`badDialogue`) and the archive (`check`) refuse a reply that states a feeling, a trait, a decision or a promise ("I feel…", "Mi sento…", "I swear…", "Ho paura…": the list is `NPCAlive.PUTS_WORDS`), unless it is a question or it declares **`editable = true`**, which says the player may rewrite it (the engine only shows the label today; the field is how a later, editable reply is told apart from a neutral one).
- **`flag`**: a local narrative flag, which becomes `npcd_<archetype or npcID>_<name>` in the S6 memory (at most 32 characters in all) and is read in the lines with `remembered`. Never a quest.
- **`relation`**: an increment source from `Data/Relationships.lua` (`ambient`, `ambient_talk`: small, with daily caps).
- Every path must be able to end (a node without replies, or a reply without `go`).
- **Flirt answers** (active romance, [ADR 0061](../docs/adr/0061-active-romance-flirt-answers-an-affinity-table-one-beloved-and-three-tone-tiers.md)) are **not** replies of a script: a script reply that declares `romance` is an error. They are a list of their own, `flirts`, in the same call: `RegisterDialogues({ pack = "...", flirts = { { id, kind, stage = { from, to }, tier, roles, when, label = { it, en } } } })`. `kind` is `glance`, `compliment`, `gift`, `walk`, `invite` or `moment` (a `moment` flirt also says `moment = "declaration"`, `"date"` or `"vow"` and opens the romance popup); `stage` is a range of `none`, `interest`, `courtship`, `declared`, `vowed`; `tier` is 1 or 2 (3 only in a pack registered with `romance18 = true`, which holds tier 3 only). They are the one exception to neutral replies: the neutrality test does not run on them, every other check does (70 bytes, no placeholders, IT and EN, valid UTF-8). The engine shows at most two after the neutral replies, one per dialogue, only when every gate of active romance holds.
- **The lines of romance** are the events `npcd_romance_welcome`, `npcd_romance_cold`, `npcd_romance_refuse` and `npcd_romance_jealous_open` (NPC voice, inside a dialogue), `romance_scene` (the popup's narration: speaker `narrator`, `form = "say"`) and `romance_inner` (the inner voice). Every rule declares `romanceTier` (validator `romanceTier`) and speaks in its event's one voice (`romanceVoice`, FX-1): `npc` for the replies, the jealous opening and the same-sex refusals, `narrator` for `romance_scene`, `inner` for `romance_inner`; never the character. Whatever a pack writes, the Chat Gateway keeps every romance line private (#330). A pack can widen the exclusion with `NS:RegisterRelationData({ romance = { exclude = { npcIDs = { ... }, names = { "word", ... } } } })`: an NPC whose id is listed, or whose name holds one of the words, is never courted. Tier 3 lives only in a pack registered with `romance18 = true`, which holds tier-3 romance lines and nothing else (validator `romance18`); such a pack registers through `AzerothUnspoken.Romance:Register18(pack, fn)`, so nothing of it exists while the 18+ consent is off. The format of that pack, with samples, is in [`AzerothUnspoken_Romance18/README.md`](../AzerothUnspoken_Romance18/README.md).
- The **identity** is not chosen by the pack: the dialogue is offered only for an NPC in the curated registry (`AzerothUnspoken:RegisterNPCs`, `Data/NPCs.lua`) or with a role proven by an interaction or chosen by the user. The editorial rules: no prices, quests, news facts, or promises the game does not keep.

## Story Arcs (personal stories)

Arcs (step S9, [ADR 0021](../docs/adr/0021-story-arcs-micro-stories-without-game-effects.md)) are micro-stories of the character: **they are not server quests**, they give no rewards, they do not change the real NPCs and they promise nothing to the game. They live in the addon: a state saved per character, an account in the Journal and a few narrator lines. They are data like everything else: a pack adds arcs without touching the engine. The base arcs are in `Data/Arcs.lua` (structure), `Data/RegistryArcs.lua` (lines) and `Data/itIT|enUS/Arcs.lua` (texts).

**The states.** `LOCKED → DISCOVERED → REFLECTED → RESOLVED`. An arc can define **its own states** (`states = { "LOCKED", "DISCOVERED", "JOURNEY", "REFLECTED", "RESOLVED" }`: uppercase, at most 10 letters, always from `LOCKED` to `RESOLVED`) and from one state you go **only to the next**: no jumps, no steps back.

**The steps.** Each step leads from one state to the next:

A complete arc (structure, texts and lines) in an external pack. The two parts that follow, the texts and the lines,
are discussed below.

<!-- test -->
```lua
AzerothUnspoken:RegisterArcs({
    pack = "mio_pacchetto",
    arcs = {
        ponte = {                                   -- the id: lowercase, digits and _, at most 12 characters
            choices = { cosa = { options = { "coraggio", "prudenza" } } },     -- 2 to 3 options, same ids in every language
            steps = {
                { from = "LOCKED", to = "DISCOVERED", on = { "zone" },
                  when = { levelMin = 20, place = { any = { { mapID = 1436 }, { zone = "Westfall" } } } } },
                { from = "DISCOVERED", to = "REFLECTED", on = { "zone", "player" }, wait = 300, choose = "cosa" },
                { from = "REFLECTED", to = "RESOLVED", on = { "level" } },
            },
        },
    },
    texts = {                                       -- the arc's texts, per language (or with AddArcTexts, further below)
        itIT = { ponte = {
            title = "Il ponte",
            summary = "Un ponte vecchio, e una scelta su come attraversarlo.",
            states = {
                DISCOVERED = "Hai ritrovato il ponte. Aspetta, come sempre.",
                REFLECTED = "Hai deciso come attraversarlo.",
                RESOLVED = "Dall'altra parte, il ponte è solo un ponte.",
            },
            choices = { cosa = { prompt = "Come lo attraversi?",
                options = { coraggio = { label = "Con coraggio", note = "Hai scelto di non guardare giù." },
                            prudenza = { label = "Con prudenza", note = "Hai scelto di provare ogni asse." } } } },
        } },
        enUS = { ponte = {
            title = "The bridge",
            summary = "An old bridge, and a choice about how to cross it.",
            states = {
                DISCOVERED = "You found the bridge again. It waits, as ever.",
                REFLECTED = "You decided how to cross it.",
                RESOLVED = "On the other side, the bridge is just a bridge.",
            },
            choices = { cosa = { prompt = "How do you cross it?",
                options = { coraggio = { label = "With courage", note = "You chose not to look down." },
                            prudenza = { label = "With care", note = "You chose to test every plank." } } } },
        } },
    },
})

AzerothUnspoken:RegisterPack({                      -- the arc's lines (see below)
    id = "ponte_battute",
    languages = { "itIT", "enUS" },
    events = {
        arc_open = { category = "reflection", chance = 100, cooldown = 0 },
        arc_step = { category = "reflection", chance = 100, cooldown = 0 },
        arc_resolve = { category = "reflection", chance = 100, cooldown = 0 },
    },
    registry = {
        ["ponte.open.i"] = { event = "arc_open", speaker = "inner", styles = { "intimate" },
            depth = { "natural", "literary", "elevated" }, conditions = { arc = { id = "ponte", state = "DISCOVERED" } } },
        ["ponte.step.e"] = { event = "arc_step", speaker = "narrator", styles = { "ancient" },
            conditions = { arc = { id = "ponte", state = "REFLECTED" } } },
        ["ponte.done.coraggio"] = { event = "arc_resolve", speaker = "narrator", styles = { "epic" },
            conditions = { arc = { id = "ponte", state = "RESOLVED", choice = "coraggio" } } },
        ["ponte.done.prudenza"] = { event = "arc_resolve", speaker = "narrator", styles = { "intimate" },
            conditions = { arc = { id = "ponte", state = "RESOLVED", choice = "prudenza" } } },
    },
    texts = {
        itIT = { ["ponte.open.i"] = "Il ponte è ancora lì. Chissà da quanto mi aspettava.",
                 ["ponte.step.e"] = "guarda il ponte a lungo, poi muove il primo passo.",
                 ["ponte.done.coraggio"] = "attraversa a testa alta, senza voltarsi.",
                 ["ponte.done.prudenza"] = "attraversa piano, tavola dopo tavola, e non perde nulla." },
        enUS = { ["ponte.open.i"] = "The bridge is still there. Who knows how long it has been waiting for me.",
                 ["ponte.step.e"] = "looks at the bridge for a long while, then takes the first step.",
                 ["ponte.done.coraggio"] = "crosses with head held high, without looking back.",
                 ["ponte.done.prudenza"] = "crosses slowly, plank by plank, and loses nothing." },
    },
})
```

| Step field | Meaning |
|---|---|
| `from`, `to` | states; `to` is the one after `from` in `states` |
| `on` | the **real events** that can trigger it: `zone` (you enter a zone, after two seconds), `death`, `level`, `npc` (gossip, vendor, flight, trainer, innkeeper, bank: not quests), `flag` (a new narrative flag set by an addon system: for example one of the S8 ambient dialogues, with `remembered = "npcd_innkeeper_asked_news"`; not the ones the player sets by hand, nor the automatic memory ones such as `first_death`, which are read with `remembered` inside the `death`, `level` or `zone` event that causes them), `slain` (an NPC killed the character, N7: read without the combat log, unconfirmed in game), `fall` (the character, or their pet, killed an NPC, N7), `player` (a direct choice by the player, from the Journal or with `/au stories choose`). `npc`, `slain` and `fall` carry the NPC |
| `when` | RuleEngine conditions, evaluated on the context of the moment, the same as for phrases (place with `place = { mapID, zone, tags, capital }`; memory with `firstVisit`, `repeatVisit`, `lastVisitBad`, `remembered`; relationships with `isKnown`, `familiarityMin`, `trustMin`; `other = { role, npcID }`; `levelMin`; `race`), plus `arc = { … }` (below), `arcDone = "<id>"` (another arc is finished) and `capitalsVisitedMin = n` |
| `wait` | clock seconds that must pass since entering the starting state |
| `choose` | the step waits for the player to choose among the options of `choices[...]`: the choice is saved as the **option id** |

- **No opening without a real event.** The opening (`from = "LOCKED"`) has one event among `zone`, `death`, `level`, `npc`, `flag`, never `player`, and cannot ask for a choice. Time passing, a command or another system neither opens nor advances an arc.
- **One step per event, per arc.** With a choice pending the arc waits for the player. `player` steps have no event: the Journal offers them when the conditions and the wait hold. The flags that the arcs themselves leave (`arc_…`) advance nothing.
- **`subject = "npc"`**: the arc binds to the first NPC that opens it (`npc` event, with `when = { other = { role = … }, familiarityMin = … }`). In the later steps, `arc = { withSubject = true }` asks that the event's NPC be the same one; in the lines `{other}` is its name. The addon only reads the relationship it already keeps (S6b relationships): it changes nothing about the NPC.
- **`topic = "death"`** (or another Character Soul topic): if the character avoids that topic, the arc neither opens nor advances.
- **`instances = n`** (1 to 5, with `subject = "npc"`; N7, [ADR 0045](../docs/adr/0045-nemesis-arcs-told-for-many-npcs-killed-by-and-the-song-of-a-fall.md)): the arc is told **once for each NPC**, at most `n` at a time, with slots of its own (not those of `arcs.maxActive`). Each story is saved as `"<id>#<npcID>"` with the arc's states and steps; it moves only on the events of its NPC (`npc`, `slain`, `fall`) or the player's choice, and a step to `RESOLVED` may leave **any** opened state (its NPC can fall at any point). Its texts add `subjectTitle`, the title of one story with `{name}` (the NPC's name, at most 70 bytes); the lines still name the arc (`arc = { id = "nemesis" }`). Skipping or disabling the arc itself (`/au stories disable <id>`) stops all its stories. The base arc `nemesis` is the example:

```lua
nemesis = {
    subject = "npc", topic = "death", instances = 3,
    states = { "LOCKED", "MARKED", "HAUNTED", "SWORN", "RESOLVED" },
    steps = {
        { from = "LOCKED", to = "MARKED", on = { "slain" } },
        { from = "MARKED", to = "HAUNTED", on = { "slain" } },
        { from = "HAUNTED", to = "SWORN", on = { "slain" } },
        { from = "MARKED", to = "RESOLVED", on = { "fall" } },
        { from = "HAUNTED", to = "RESOLVED", on = { "fall" } },
        { from = "SWORN", to = "RESOLVED", on = { "fall" } },
    },
},
```

  Who can become a nemesis, where, and the gaps are data: `nemesis = { arc, classes, places, holderAge, linger, meetGap, song }` in `Data/Relationships.lua` (a pack can tune them with `NS:RegisterRelationData`). Meeting a nemesis again speaks the event `nemesis_meet` (rules with `arc = { id = "nemesis", state = … }`, `{other}` = its name; the addon decides when, never `/au event`). When one falls, a literary piece of the event `nemesis_song` (the verses pack: chance 0, never spoken) whose conditions hold for the story (`arc = { id = "nemesis", from = "HAUNTED" }`: the state it fell in) goes into the songbook.

  **The companion pet, grief and letters** (N8, #220, #125, [ADR 0046](../docs/adr/0046-companion-pet-grief-the-death-of-an-ally-and-letters-in-the-journal.md)) are told by `Systems/Companion.lua` on the events of `base_relations` `pet_call`, `pet_dismiss`, `pet_mood`, `pet_bond`, `pet_grief`, `npc_grief` and `ally_death`: each has a guard (the addon decides when, never `/au event`), and a pack may add lines to them, in the inner voice, with the conditions `petKind`, `petStage`, `petMood`, `grief` and `{pet}` (an NPC's or a group member's grief has the person as `{other}` and as the relationship's subject). With a grief, a literary piece of the event `lament` (the verses pack: chance 0, never spoken) whose `grief` condition holds goes into the songbook. The numbers and lists are `companion = { pet, grief, ally, lament, letters }` in `Data/Relationships.lua`.
- **Slots**: at most 1–2 active arcs (`arcs.maxActive`, `/au stories max <1|2>`). If an opening event arrives when the slots are full, the arc stays "available" and the player starts it from the Journal.
- **The player is in control.** Every arc can be **suspended**, **skipped** or **disabled**, one by one or all at once (`/au stories`, Journal); the `storyArcs` module turns everything off. A suspended or skipped arc can be resumed; a disabled one can be re-enabled.
- **The ending** (`RESOLVED`) leaves a permanent memory in Living Memory (`kind = "story"`, tags `arc`, `done` and the arc id: no text). Every state reached sets the flag `arc_<id>_<state>` (lowercase), which phrases read with `remembered`.
- **No field for rewards or effects**: an unknown field in an arc or a step is a validator error (`reward`, `quest`…).

**The arc's texts** (per language; in the base database they are in the `Data/<language>/…` files, in a pack you can give them as `texts` of `RegisterArcs`, as above, or with `AddArcTexts`). `AddArcTexts(lang, { [arcId] = … }, packId)` takes the pack id as a third argument, as `AddTexts` does: the base language files pass it (`"base_arcs"`) and the archive needs it. An excerpt of the shape, complete in the example:

```lua
AzerothUnspoken:AddArcTexts("itIT", { ponte = {
    title = "Il ponte",                       -- at most 70 bytes
    summary = "Una riga o due: di che storia si tratta.",
    stateNames = { JOURNEY = "a metà" },      -- optional: the names of custom states (the addon already has the base ones)
    states = {                                -- the account of each state, except LOCKED: it also says what the story is waiting for
        DISCOVERED = "…", REFLECTED = "…", RESOLVED = "…",
    },
    choices = { cosa = { prompt = "La domanda al giocatore",
        options = { coraggio = { label = "Con coraggio", note = "Che cosa resta nel diario." },      -- label: at most 70 bytes, no placeholders
                    prudenza = { label = "Con prudenza", note = "…" } } } },
} })
```

The options are **chosen by the player**, and the text does not make the character say anything the player did not decide. Title, account of each state, questions, labels and notes are needed in both Italian and English: `/au validate` reports the ones that are missing (`badArc`).

**The lines** are rules of the events `arc_open` (first step), `arc_step` (intermediate steps) and `arc_resolve` (last step), which a pack declares with `events = { arc_open = { category = "reflection", chance = 100, cooldown = 0 }, … }` (as in `Data/RegistryArcs.lua`). Each rule **declares the arc** with the `arc` sub-table, and the validator requires it (excerpt from the `ponte_battute` pack of the example):

```lua
registry = {
    ["ponte.open.i"] = { event = "arc_open", speaker = "inner", styles = { "intimate" }, depth = { "natural", "literary", "elevated" },
        conditions = { arc = { id = "ponte", state = "DISCOVERED" } } },
    ["ponte.done.coraggio"] = { event = "arc_resolve", speaker = "narrator", styles = { "epic" },
        conditions = { arc = { id = "ponte", state = "RESOLVED", choice = "coraggio" } } },
}
```

| `arc.` | Values |
|---|---|
| `id` | the arc (an unknown id is an error) |
| `state`, `from` | the state just reached, and the one it came from (a list is also accepted) |
| `choice` | one of the choices the player made in the arc (the option id) |
| `withSubject` | the event's NPC is the arc's NPC |

- **Private voices**: `inner` and `narrator`. Never `character`, which in proposal mode can become a phrase in chat.
- They come out of the Narrative Director with the "exceptional event" priority, **one at a time** (at least 90 seconds, `BEAT_GAP`, between two arc lines: no cascade). If the moment is not a good one (combat, death, raid or battleground, intrusive screen, pause) the line waits for up to 15 minutes; with intensity at 0 or the module off it stays silent. **The state advances anyway and the Journal tells the story**: silence is a valid outcome.
- They are not spoken by hand (`/au event arc_open` produces nothing): the engine makes them speak only for an arc's step.
- Editorial rules (GDD §5.4, §7.5): original, no invented lore passed off as canon, no promise of consequences on the game. No rewards, "mission" or "loot" in the texts.
- An arc with a wrong definition stays registered but never starts: `/au validate` says why.

**Arcs are data, not code.** Write `arcs = { … }` as a literal table: states, steps (`from`, `to`, `on`, `wait`, `choose`, `when`) and choices spelled out. A condition shared by several steps can be a local constant of plain data at the top of the file (`local STARTER_ZONE = { … }`, then `any = STARTER_ZONE`: the archive reads it as the data it holds), but not the result of a function. The base arcs are written this way (`Data/Arcs.lua`, #143), which is what lets the authoring archive read them, check them (`python tools/archive/cli.py check`: unreachable states, dangling transitions, missing journal texts) and write them back.

## Placeholders

| Placeholder | Value |
|---|---|
| `{player}` | the character's name, as the setting `names.player` asks (`/au name first\|last\|both`, default both): the first name, the last name or both, from Total RP 3 (first and last name) if active and the profile has a first name, else from the character's name and surname in the game. Without a surname it is the first name. No base line uses it today; the name appears before an emote |
| `{target}` | target |
| `{spell}` | the spell just cast, **as the game client names it** (an English client gives English names, whatever the phrase language). The base Italian lines avoid it; a pack in another language than the client's should word the line so the name can stand out (a quoted name, "the spell") or leave it out |
| `{zone}`, `{subzone}` | place |
| `{landmark}` | the name the client gives to the landmark you are in (a line with it is not composed outside a landmark) |
| `{level}`, `{class}`, `{race}`, `{faction}`, `{targettype}` | in the chosen language |
| `{relation}` | the label of the relationship with the person of the interaction (relationships, S6b) |
| `{title}` | the honorary title held in the town where the character stands, "Friend of Goldshire" (N6, #218); a line with it is not composed elsewhere. Use it in private voices (`inner`) |
| `{pet}` | the companion pet's name (N8, #220): the pet out now, or the one the line is about; a line with it is not composed without a pet |
| `{other}`, `{otherrole}`, `{otherrace}`, `{otherclass}` | the interlocutor: name, role, race and class in the chosen language (or the custom race and class from Total RP 3) |
| `{instance}`, `{encounter}` | the instance and the boss fight in progress or just finished |
| `{g:masculine\|feminine}` | gender variant **of the character**: `{g:pronto\|pronta}` |
| `{og:masculine\|feminine}` | gender variant **of the interlocutor** (`ctx.other.sex`): `{og:amico\|amica}`. If the sex is not known the variant is discarded; it does not enter the placeholder signature (a language may have no gender) |
| `{name}` | a vocabulary entry, for example `{cry}` (a war cry suited to the race) |

**Gender: who speaks and to whom** (issue #61). `{g:}` agrees with the character who speaks or thinks (in NPC lines,
with the character the NPC is addressing); `{og:}` agrees with the person of the interaction (`ctx.other`: whoever is
greeted, healed, or stands beside you in battle). The rules:
- use `{og:}` only where the phrase really addresses the interlocutor or talks about them: `{og:Ben trovato|Ben trovata}`
  ("well met"), `Non sei {og:solo|sola}` ("you are not alone"), `Sta' {og:fermo|ferma}` ("stay still"). Never for pets,
  enemies or creatures, whose sex is not known: for them choose words without agreement («bestia mia», "my beast";
  «chi mi accompagna», "whoever accompanies me"; «il nemico», "the enemy");
- every phrase with `{og:}` keeps **at least one variant without `{og:}`**, written in a neutral form (common-gender
  nouns such as «viandante» ("wayfarer") or «ospite» ("guest"), no agreeing adjectives or participles), because without
  the interlocutor's sex the variants with `{og:}` are discarded. The content test checks this;
- before `{og:}` try the neutral form: «Alla prossima» ("see you next time") instead of «Alla prossima, compagno»
  ("see you next time, companion"). If it sounds natural, that is enough;
- English usually does not need it: `{og:}` does not enter the placeholder signature, so Italian can use it
  even if English does not.

**Italian agreement** (issues #70, #71). The text has to read well for a woman, a man and someone whose sex is not known:
- the character's own participles and adjectives always take `{g:}` (`{g:stato|stata}`), also after `mi` / `ti` when the
  participle is in evidence (`non mi ha {g:visto|vista}`): it costs nothing, because without a known sex the masculine
  is used. The masculine without a placeholder is no longer used for the character;
- an NPC that speaks of itself in an NPC line writes `{og:franco|franca}`: in those lines `ctx.other` **is** the NPC, so
  `{og:}` gives the NPC's gender (the same in an offered dialogue, in `/au talk test` and in a dialogue opened by hand).
  The NPC's sex is not always known, so the line keeps a variant with no agreement («Con te posso parlare chiaro»), or
  better is written with no agreement at all;
- a target of unknown sex (the person healed or raised, a beast, an enemy) takes no generic masculine: «chi giace a
  terra» instead of «il caduto», «bestia mia» instead of «vecchio mio». `{og:}` is not for them (it is only for the
  interlocutor);
- the validator warns (`itAgreement`) about the commonest cases: a form of *essere*, *esserne*, *sentirsi* or *restare*
  in the first or second person, or *mi trovi* / *mi trova*, followed by a masculine participle or adjective from a list
  (stato, venuto, stanco, pronto, sicuro, degno, vicino, fermo, primo, ultimo...), outside a placeholder. In a narrator
  emote the third person (*resta*, *rimane*, *sta*, *sembra*, *sente*) counts too, because its subject is the character
  ("scende a terra e resta {g:fermo|ferma}"). It is a warning, not an error: it cannot see every case;
- the speaker and the other person **together** in the masculine plural («ci siamo incrociati», «ci eravamo lasciati»)
  is wrong when both are women, and no placeholder can fix it, because `{g:}` knows one sex only. Write a neutral form
  («le nostre strade si sono incrociate», «ci conosciamo già»). The validator warns (`itAgreementOther`) about a
  reciprocal *ci* or *vi* with *essere* followed by a word in -ati, -iti or -uti.

The English of the base packs follows **American spelling**, the same as the client (`color`, `honor`, `traveler`,
`recognize`, `gray`): the content test flags the most common British forms (issue #66).

If a required piece of data is missing (for example `{target}` without a target), that variant is discarded and the engine
picks another one, or another phrase. Lua strings contained in the texts are never executed.

## Vocabulary

Short complete formulas, chosen according to the context, that are inserted into phrases with `{name}`.
Each entry can have several variants per language:

<!-- test -->
```lua
AzerothUnspoken:RegisterPack({
    id = "vocabolario",
    languages = { "itIT", "enUS" },
    vocab = {
        cry = {
            { when = { race = "Dwarf" }, it = "Per Forgiardente!", en = "For Ironforge!" },
            { it = { "Avanti!", "In marcia!" }, en = { "Onward!", "Forward!" } },
        },
    },
    registry = { ["vocab.battle.01"] = { event = "battle", speaker = "character", styles = { "epic" } } },
    texts = {
        itIT = { ["vocab.battle.01"] = { "{cry} Non ci fermeranno.", "Non ci fermeranno." } },
        enUS = { ["vocab.battle.01"] = { "{cry} They will not stop us.", "They will not stop us." } },
    },
})
```

Entries are **added** to those of other packs with the same name. The vocabulary cannot contain other vocabulary or `{line}`.

An entry can carry `tags`, with the same grammar as those of rules: `{ tags = { "topic:blood" }, it = "Sangue e tuono!", en = "Blood and thunder!" }`. When the Character Soul profile **excludes** that tag (a topic to avoid, a `req:` or a `not:` that does not hold) the entry is never chosen; if none is left, the variant that used the placeholder is discarded as for a missing piece of data (issue #42). Soft tags (`temperament:...`) do not change the vocabulary weight. The validator reports (`badTag`) wrong tags.

## Narrative frames

In emote mode, a `character`'s speech can be placed inside a frame. `{line}` is the phrase:

<!-- test -->
```lua
AzerothUnspoken:RegisterPack({
    id = "cornici",
    languages = { "itIT", "enUS" },
    frames = {
        { event = "battle", when = { race = "Dwarf" },
          it = "si sputa sulle mani e grida: «{line}»", en = "spits on {g:his|her} hands and roars, \"{line}\"" },
    },
})
```

A frame without `event` applies to all events; every variant must contain `{line}`.
A frame can state its registers (`styles = { "ceremonial" }`): then it accepts only phrases of the same or a nearby
register (epic and ceremonial yes, ceremonial and ironic no). Without `styles` it accepts every phrase.
A frame can also state **themes** (`themes = { "loss", "mortality" }`, from the vocabulary above): then it tells only
phrases of one of those themes, and is preferred for them. A frame used in the last interventions, for any event,
weighs less: write frames that fit a register or a theme rather than one more "says".
Frame and phrase together must fit within the 255 bytes of a message (the validator warns).
A frame and a vocabulary entry can have a `weight` and a frame a `cooldown`, checked as for a rule: a value that is not
a finite number (above 0 for the weight, from 0 for the cooldown) is reported by the validator (`badWeight`,
`badCooldown`) and the engine uses the default (weight 1, no cooldown).

## New languages, translations and extra texts

<!-- test -->
```lua
AzerothUnspoken:RegisterLanguage("de", { name = "Deutsch", ui = { help_title = "Befehle (die Namen bleiben englisch):" } })
AzerothUnspoken:RegisterPack({
    id = "tedesco",
    texts = { deDE = { ["battle.gen.12"] = "Keinen Schritt zurück. Keinen einzigen!" } },
})
```

- Texts for ids of **other packs** (including the base one) are **added as variants**: a translation brings a new
  language, an extra text in the same language sits alongside the existing ones (an identical text is not duplicated).
- Missing interface texts fall back to English (the base language of the addon). See `Data\enUS\Interface.lua` for all the keys. Command names are never translated: only the descriptions and messages are, so a language pack adds `help_*` descriptions and messages, not command words. The grammar tables of `ui` (`classNames`, `raceNames`...) fall back to English one name at a time (`NS:Grammar`).
- A language may also name the key bindings: `RegisterLanguage("de", { bindings = { SPEAK = "...", PAUSE = "..." } })`, the keys of `NS.BINDING_NAMES` in `Core/Bootstrap.lua`. They are set while that language is in use; a name it does not give stays English.
- A language registered by a pack stays the one chosen by the user from one session to the next. The language list of the wizard, the settings and `/au language` holds the languages registered and those whose folder (`## X-AzerothUnspoken-Language`) is installed and ticked in the AddOns list ([ADR 0063](../docs/adr/0063-one-folder-per-language-texts-by-context-built-on-demand.md)); a whole new language of the download is a folder of its own: see [docs/ADD_A_LANGUAGE.md](../docs/ADD_A_LANGUAGE.md).
- The old name `AzerothUnspoken:AddTranslations(language, map)` and the pack field `translations` still work.

## Language packs and regional packs (loaded on demand)

The download is one addon made of several folders (#85, #101). The base addon loads **only the language folder of
the language chosen by the user**, and the folders of a **region** (a continent) only while the character is there,
outside combat. Inside a region, the lines of an **area** (a zone, or a capital with the zone around it: Durotar and
Orgrimmar are the area `durotar`) are built only while the character is in that area and dropped when it leaves (C0,
[ADR 0048](../docs/adr/0048-column-store-and-regional-packs-by-area.md)). The user never chooses a folder. The same mechanism is open to external packs: a pack says what it
holds in its `.toc`, and the base addon finds it.

| `.toc` field | Meaning |
|---|---|
| `## LoadOnDemand: 1` | the client does not load the folder at login; Azeroth Unspoken does, when needed |
| `## X-AzerothUnspoken-Language: enUS` | the folder holds phrase texts in that language (`enUS`, `itIT`, `deDE`...) |
| `## X-AzerothUnspoken-Region: kalimdor` | the folder belongs to that region: the continent token of `place.continent` (`kalimdor`, `eastern`) |
| `## X-AzerothUnspoken-Areas: durotar, mulgore` | optional: the regional folder holds only these areas and is loaded only in one of them (without it, the folder is loaded anywhere in its region) |

A **language pack** (language, no region) is a list of `AddTexts` files, in any layout:

```
## Interface: 16001
## Title: Azeroth Unspoken - German phrases
## Dependencies: AzerothUnspoken
## LoadOnDemand: 1
## X-AzerothUnspoken-Language: deDE

Combat.lua
```

Its files start with `local NS = AzerothUnspoken` (a LoadOnDemand addon gets its own `...`, not the addon's) and then
call `NS:AddTexts("enUS", { ... }, "base_combat")` as before. Only the folder of the chosen language is loaded; if it
is missing, the base addon says so and uses English; if it is unticked in the AddOns list, the language leaves the list
and the first language ticked is used (English first), with one notice, the choice staying saved. A change of language
loads the new folder at once, outside combat, and builds the current area again in that language; the previous language
stays in memory until `/reload`. A pack that is not LoadOnDemand (no `LoadOnDemand` line, like the
example pack) is loaded by the client at login and keeps working as it always did, with every language inside.

A LoadOnDemand folder that the client loads but that registers nothing (it never calls `NS:AddTexts`, `NS:RegisterPack`,
`NS:RegisterRegionalPack` or another `NS:Add*` / `NS:Register*` function) is reported once to the user as empty, and
`/au packs` shows it as "loaded, but gave no content". A folder the client refuses for a reason that cannot change in
a session (missing, disabled, corrupt, wrong interface version) is tried once, not on every continent change.

**The language folders of the download** ([ADR 0063](../docs/adr/0063-one-folder-per-language-texts-by-context-built-on-demand.md))
hold every text of their language, base and regional, with the same tree and file names in every language:
`Texts\General\` (one file per category), `Texts\Classes\` and `Texts\Races\` (the lines whose rule asks exactly one
class, or exactly one race and no class), `Texts\Continents\`, `Texts\Dungeons\` and `Texts\Regions\<Continent>\` (one
file per area). Every language but English also holds its interface, grammar and key binding names in `Interface\`
(English is in the core, the fallback). Their `.toc` also has `## X-AzerothUnspoken-Language-Name` (the language's own
name, `Italiano`, shown in the language list without loading the folder): a built-in language folder without it is from
an earlier version and is reported ("update every folder together"). A language folder of the download is any addon
named `AzerothUnspoken_<xxYY>` that declares that language: the core lists none by name. An external pack does not need
this field or this tree. A class or a race file gives its entries as a **source**, one per
pack, under a context key (LANG-2):
`NS:RegisterContextTexts("class:warrior", "enUS", "base_combat", [==[ ["id"] = { variants }, ... ]==])`, or
`"race:nightelf"` (the tokens of `UnitClass` and `UnitRace` in lower case). The addon builds the source of the
character's own class and race at login and lets the others go as their file runs: their lines can never be said by
this character. Without a known character (a development install) every context is built.
`NS:AddTexts` keeps working as before for every other file and for external packs. The folders that held the regional texts before
(`AzerothUnspoken_<Region>_<language>` of the download) are retired: the addon never loads them, whatever their
`.toc` says.

A **regional pack** is a folder of rules (region, no language) and its texts: in a folder of its own per language
(region and language), or registered by a language folder, as the download does. The files do not register their tables directly: they give their entries as a **source**, Lua source in a
string, or as a **builder**, a function that returns the tables. A source or a builder belongs to an **area** or to the
whole **region**: the base addon builds the area the character is in (and its region) when it arrives, drops its rules
when it leaves, and builds it again on the way back (WoW cannot unload an addon, so the folder itself stays loaded
until `/reload`). The source is the form of the download (ADR 0049): what a visited area leaves in memory is its source,
kept as small encoded pieces, instead of compiled code that weighs as much as the built rules.

<!-- test -->
```lua
-- AzerothUnspoken_Nani_Kalimdor/Rules.lua (## X-AzerothUnspoken-Region: kalimdor); built only in the area durotar
AzerothUnspoken:RegisterRegionalPack("durotar", {
    id = "nani_kalimdor",
    languages = { "itIT", "enUS" },
}, [==[
    ["nanir.zone.01"] = { event = "zone", speaker = "inner", styles = { "intimate" }, conditions = { zone = "Durotar" } },
]==])
-- AzerothUnspoken_Nani_Kalimdor_enUS/Texts.lua (## X-AzerothUnspoken-Region: kalimdor and Language: enUS)
AzerothUnspoken:RegisterRegionalTexts("durotar", "enUS", "nani_kalimdor", [==[
    ["nanir.zone.01"] = { "Red dust, and not one stone that remembers a dwarf." },
]==])
-- AzerothUnspoken_Nani_Kalimdor_itIT/Texts.lua (## X-AzerothUnspoken-Region: kalimdor and Language: itIT)
AzerothUnspoken:RegisterRegionalTexts("durotar", "itIT", "nani_kalimdor", [==[
    ["nanir.zone.01"] = { "Polvere rossa, e nemmeno una pietra che ricordi un nano." },
]==])
```

The same pack with builders (the form before C0b, still accepted; fine for a small pack, but its compiled code stays in
memory until `/reload`):

<!-- test -->
```lua
AzerothUnspoken:RegisterRegionalPack("mulgore", function()
    return {
        id = "nani_mulgore",
        languages = { "enUS" },
        registry = {
            ["nanir.zone.02"] = { event = "zone", speaker = "inner", styles = { "intimate" }, conditions = { zone = "Mulgore" } },
        },
    }
end)
AzerothUnspoken:RegisterRegionalTexts("mulgore", "enUS", "nani_mulgore", function()
    return { ["nanir.zone.02"] = { "Grass to the knees, and the wind that never stops." } }
end)
```

- `RegisterRegionalPack(key, pack, source)` or `RegisterRegionalPack(key, builder)`: the key is an **area** (`durotar`, `elwynnforest`: built only there) or a
  **continent** (`kalimdor`, `eastern`: built anywhere on it, for the few lines that name places all over it). The
  area of a zone is the lower-case letters of its English name (`Elwynn Forest` is `elwynnforest`), unless
  `Data/Places.lua` gives it another `area`: a capital shares the area of the zone around it (`Orgrimmar` is in
  `durotar`, `Stormwind City` in `elwynnforest`, `Thunder Bluff` in `mulgore`, `Undercity` in `tirisfalglades`,
  `Ironforge` in `dunmorogh`, `Darnassus` in `teldrassil`). With a source, `pack` is a v2 pack without its registry
  (`id`, optional `name`, `languages` and declarations) and `source` holds the entries of the registry, one
  `["id"] = { ... },` after the other, nothing else (comments between them are fine); with a builder, the function
  returns the whole v2 pack (`id`, `registry`, optional `languages`, `frames`, `vocab`). The `id` must be unique.
  `RegisterRegionalTexts(key, language, packId, source)` (or `builder`): the same key; the source holds
  `["id"] = { variants },` entries (the builder returns `{ [id] = variants }`, like `AddTexts`); `packId` is the pack of
  the rules (the texts then cost the least memory). A source may use any level of long brackets (`[[`, `[==[`) that its
  texts do not contain; a source with a syntax error is reported in `/au debug` and the entries before it still load.
- An area is built when the character enters one of its zones, outside combat, after the area left has been dropped;
  an instance or a zone the data does not know keeps the area that is built. Subzones never change it. The work is
  spread over frames (a few milliseconds each, never in combat): the area's lines start once it is built whole, and
  the lines that hold everywhere speak meanwhile.
- What visited areas keep has a bound (`Packs.KEEP_KB`, 32 MB of sources): past it, the sources of the areas built least
  recently are let go (never those of an area not visited yet), and those areas have no regional lines until `/reload`. `/au packs` shows what is kept and what
  was let go. A builder function is never let go (its code cannot be).
- Put in a regional pack only what is bound to its area: rules with `zone`, `subzone` or `place` conditions of the
  zones of that area (a line outside them would be built and never said). Generic lines stay in a language pack or in an ordinary pack, available everywhere. Races, classes,
  weather and situations are conditions, never a pack of their own.
- The ids keep their anti-repetition memory while the region is not loaded: at login an unknown id keeps its uses
  (they fade as usual) and its last use for at most 30 days.
- Texts registered for an area are built with it only if their `packId` is the pack of rules registered for it (or
  already loaded): texts whose rules folder is missing are left alone.
- A missing regional folder is not an error: the lines that hold everywhere are used. `/au packs` lists every folder
  with its state; `/au validate` checks the packs and the languages that are loaded now.

## Authoring archive (nothing changes for external packs)

The base folders and the regional folders are read and written by the authoring archive (`tools/archive/`, ADR 0027), a
tool outside the game: it imports them, and writes the **approved** content back. The format described in this guide does
not change, and an external pack does not need the archive. To stay readable by it, a base or regional file keeps the shape
shown above: one `RegisterPack` (or `RegisterRegionalPack`) whose `registry` is a literal table of `["id"] = { ... }`, and
one `AddTexts` (or `RegisterRegionalTexts`) per language file with literal variants; a regional file may give its entries
as a source (the form of the download), whose entries the archive reads and writes inside the string. The Story Arcs and the NPC Alive
scripts of the base are read the same way (#143): `RegisterArcs({ pack = …, arcs = { … } })` in `Data/Arcs.lua`,
`RegisterDialogues({ pack = …, scripts = { … } })` in `Data/Dialogues.lua` and `AddArcTexts(lang, { … }, packId)` in the
language folders, each with literal tables. A file that computes its rules in code (a helper function, a loop) still
works in the game, but it is left out of the archive and of its reports, which list it as "not archived". Since #143 no
file of the base is in that case. The verses pack (`AzerothUnspoken_Versi`) is read too (#128): its `Registry*.lua` and
`Texts*.lua` files, in the same shapes; the archive also keeps the editorial record of each literary piece (metre, rhyme
scheme, review), which the game never reads.

## Previous format (converted on load)

```lua
phrases = {
    { id = "nani.battle.01", event = "battle", form = "say", speaker = "character", tone = "eroico", weight = 1,
      cooldown = 600, when = { race = "Dwarf" },
      it = "Le montagne non arretrano!", en = "The mountains do not yield!" },
},
```

Each phrase becomes a rule and a text for each language (also `text = { it = ..., en = ... }`, with strings or lists).
The value of `form` and of `speaker` is deduced as before: `say` → `character`, `emote` → `narrator`. The old `tone` becomes a register:

| `tone` | Register |
|---|---|
| `epico`, `eroico`, `feroce` | `epic` |
| `solenne` | `ceremonial` |
| `oscuro` | `tragic` |
| `malinconico` | `intimate` |
| `ironico` | `ironic` |
| `mistico` | `ancient` |
| other | stays as it is (the validator warns) |

The previous format has no `depth`, `tags` or `category` (the event's one is used): it is better to move to schema v2 for new phrases.
**Warning**: in the previous format `id` is the identifier field, not a language: for Indonesian write `idID`.

## Validator

`/au validate` checks all packs, `/au validate <pack>` just one, `/au validate full` also shows
the problems beyond the first twelve. The same checks run in the offline tests. An **error** must be fixed,
a **warning** is advice.

| Code | Level | Meaning |
|---|---|---|
| `dupId`, `badId` | error | id already used by another pack, or not valid (the duplicate phrase is ignored) |
| `noText`, `emptyLang`, `emptyVariant` | error | no text, all variants empty, empty or non-string variant |
| `missingLang` | error | the text is missing in a language of the pack (`languages`, or those the pack writes in) |
| `placeholderMismatch` | error | IT and EN do not use the same placeholder combinations (`{spell}` is left out of the comparison: one language may name the spell and the other not) |
| `badDialogue` | error or warning | a wrong `RegisterDialogues` script: missing node or reply, event without lines or not of the `npc` voice, invalid flag, text missing in a language, unreachable node, a reply that puts words in the player's mouth (and is not a question or `editable`) |
| `badArc` | error or warning | a wrong `RegisterArcs` arc: invalid id, states or steps, undefined choice, unknown field (including a reward), title, account or choices missing in a language; an `arc_open`/`arc_step`/`arc_resolve` rule without `arc = { id }` or with a state the arc does not have; warning: a step without lines (the arc advances in silence) |
| `keyCollision` | error | a script, NPC, place or arc registered under a key another pack already holds, with no `override = true`: refused (see "Keys shared between packs") |
| `keyOverride` | warning | an entry that replaced one of another pack with `override = true`: who replaced what |
| `contextNotBuilt` | error | a class or race source of the character's own (`NS:RegisterContextTexts`) that was not built: its lines would speak without their texts |
| `contextNotOwn` | warning | a class or race source built for a character of another class or race |
| `itAgreement` | warning | an Italian text with a gendered agreement outside `{g:}` / `{og:}` (see "Placeholders"): a participle or adjective in the masculine that refers to the character or the interlocutor |
| `itAgreementOther` | warning | an Italian text where the speaker and the other person, together, are in the masculine plural («ci siamo incrociati»): wrong when both are women; write a neutral form (see "Placeholders") |
| `weatherWord` | warning | a phrase of an event that describes the surroundings names the weather of the moment (rain, snow, fog...) without the condition `weather` (see "The world") |
| `timeWord` | warning | a phrase names the time of day ("dusk", "night", "tonight", «stasera»...) but its conditions (or those of its monologue or situation, or its `dawn`/`dusk` event) allow another time: "dusk" fits `dusk` only, "night" and "tonight" fit `dusk` and `night`, "dawn" fits `dawn`. Without a `time` condition only the events that describe the surroundings are checked, and there a place-bound phrase may say "dusk" (Duskwood) but not "tonight" |
| `visitWord` | warning | a phrase of a place event assumes a first visit ("new ground") without `firstVisit = true`, or a return ("here again") without a return condition (see "Memory") |
| `badVisitDeath` | warning | a phrase names the character's death under `lastVisitBad = true` or `"flight"`: use `"death"` (see "Memory") |
| `badPlaceholder` | error | unknown placeholder, malformed gender (`{g:}`, `{og:}`), unclosed brace, `{line}` outside frames, vocabulary inside vocabulary |
| `frameNoLine` | error | a frame without `{line}` |
| `badCondition` | error | unknown condition or one with a value of the wrong type |
| `recallWithoutMemory` | error | a phrase of a recall event (`memory_return`…) without a memory condition |
| `lightReturnAfterBadVisit` | error | a cheerful or ironic return phrase without `lastVisitBad = false` (or, about the bad visit, without `req:irony:high`) |
| `tooLong` | error | over 255 bytes in the worst case (long names in placeholders) for `/s`, `/e`, party, guild...; for thoughts, over 400 bytes is a warning (600 for a literary form, category `lore`, #126) |
| `multilinePublic` | warning | a line break in a public voice (`narrator`, `character`): chat gets `" / "` instead (#117) |
| `literaryCategory` | error | a rule tagged `lore` or `genre_*`, or with a `genre` or stanzas, in a category other than `lore` (#118) |
| `badGenre`, `badPurpose`, `badOrigin` | error | a `genre` or a `purpose` not in the vocabularies; an `origin` other than `common`, `personal`, `culture:<people>` (#119) |
| `literaryField`, `literaryPlaceholder` | error | `purpose` or `origin` on a rule that is not a literary form; a placeholder in a `song` or a `formula` (#119) |
| `literaryMeta`, `verseCount` | warning | a literary form without `genre`, `purpose` and `origin`; a different number of verses in two languages (#119) |
| `literaryMatrix`, `literaryWord` | warning | a pairing the genre x situation matrix forbids; a warning word (night, snow, return, faith) without its condition (#120; not for a rule offered only on a manual event) |
| `loreFrameMode`, `loreFrameEvent`, `loreFrameGenre`, `loreFrameLine` | error | a recall or reading frame (#123) with a mode other than `recall` or `reading`, an `event`, no genre or an unknown one, `{line}` not on a line of its own |
| `recallLength` | error | a literary piece whose longest recall frame and longest verses exceed the reading limit of 600 bytes (#123) |
| `recallFrame` | warning | a literary piece in a private voice with no recall or reading frame of its genre and of a near register: it never comes back as a memory (#123) |
| `stanzaGenre`, `stanzaShow`, `stanzaFrame`, `stanzaCount`, `stanzaVerses`, `stanzaMetre`, `stanzaLangs`, `stanzaDepth`, `stanzaMix` | error | a song of stanzas that is not a `song`, a `show` other than 1-2, a frame without `{stanzas}` once (or a stanza with it), fewer than 3 or more than 6 stanzas, stanzas of different length or metre, not the same stanzas in every language, a depth of their own, a stanza of another song or added by another pack (#127) |
| `badCategory` | error | a category's pacing out of range: `budget` and `window` at least 1, `cooldown` and `minCooldown` at least 0 (#118) |
| `tooLongFramed` | warning | with the longest frame it exceeds 255 bytes |
| `badUTF8` | error | text that is not valid UTF-8, control character, U+FFFD (corrupted text) |
| `emoteCase` | error | an emote that starts with a capital letter or with quotation marks |
| `badSpeaker`, `badForm`, `badDepth`, `badWeight`, `badCooldown`, `badConditions`, `badTier`, `noEvent` | error | value not allowed in the rule (the engine falls back to a valid value) |
| `badTheme`, `badMotif` | error | a theme or a motif not in the vocabularies (rule or frame), or more than three motifs |
| `badFallback` | error | a related event that is not declared, or a chain of fallbacks that comes back to its start |
| `badQuota`, `badHunger` | error | a category quota or hunger with values out of range (see "Direction") |
| `orphanText` | error | texts for an id that no pack has registered |
| `monologueParts`, `monologueOrder`, `monologuePart`, `monologueVoice`, `monologueForm`, `monologueStyle`, `monologueTheme`, `monologueLength` | error | a monologue with fewer than 2 or more than 3 parts, a wrong `order`, a part that does not exist, is repeated, is not `chainable` or is a monologue, a public voice (also for a `chainable` phrase), a part in the wrong form, with a far register, with neither the theme nor a motif of the monologue, or too long (see "Monologues") |
| `badKind`, `badChainable` | error | `kind` other than `"monologue"` or `"stanzas"`, `parts` or `order` without a monologue, `show` without stanzas; `chainable` other than `true` or `"only"` |
| `monologueBusy`, `monologueText`, `orphanPart` | warning | a monologue in combat or spellcraft; texts written for a monologue (they are never said); a `chainable = "only"` phrase that no monologue uses |
| `badSituation`, `situationLead` | error | a composite situation with an undeclared event, a window outside 1-300 s, wrong conditions or nothing to compose; a phrase for a situation in an event that is not its lead |
| `noSpeaker`, `noStyle`, `innerEmote` | warning | missing voice or register; a thought in the form of an emote |
| `unknownEvent`, `unknownCategory`, `unknownStyle`, `unregisteredLanguage` | warning | undeclared event, category or register; language without `RegisterLanguage` |

Content checks (verified lore, spelling, the speaker's register) remain editorial: the validator does not do them.

## How the engine chooses

1. It gathers the event's phrases that have at least one usable variant in the chosen language (not empty, with the
   required data, from an enabled pack), that satisfy the conditions and their own `cooldown`.
2. Weight **W = B × C × P × N × S × R × E** (GDD §10):
   - `B` = `weight`;
   - `C` = 1 + 0.35 × number of conditions (context);
   - `P` = the player's personality (Character Soul): soft affinity, requirements and topics to avoid (see "Personality"); 1 if the profile is neutral;
   - `N` = novelty: ÷ (1 + 0.3 × recent uses), and ×0.6 if the main register is the same as that of the last phrase of the same event;
   - `S` = style: depth (×0.3 if the phrase is written for other depths) × registers (StyleResolver, above);
   - `R` = relationship with the person of the interaction (`rel.` tags, see "Relationships"); 1 without a relationship. The interlocutor and the place also weigh in, in the `C` factor (`other.` and `place.` tags);
   - `E` = the emotional state (`emo:` tags, see "Emotions and strong traits"); 1 when the character is calm or the module is off;
   `N` also weighs the novelty of the session: the theme, the motifs and the voice of the last interventions.
3. No factor excludes a phrase for reasons of style: there is always a fallback.
4. The **specificity tiers** share the picks by level: place 50%, situation 35%, generic 15% of the levels with phrases not recent (above).
5. Recently used phrases (about 60% of those available, at most `pacing.recentPhraseWindow` = 30) are excluded as long as there are others.
6. Once the phrase is chosen, it chooses a **variant**: among those of the right depth (or with no indication), different from the last one used and, if it can, not opening with the same two words as the last interventions.
7. The memory of uses and variants is saved between sessions, per character, and uses fade at every access; the memory of themes, motifs, voices, frames and openings lasts only the session.
8. If the event has no phrase at all, its related event speaks (`fallback`), else silence.
8a. A monologue is chosen like a phrase (with its own weight and conditions) and renders a variant of each part.
   When the Director composed a situation for the moment, the phrases written for it are tried before all the others.
9. Before the engine, the **Narrative Director** decides (spontaneous events, not explicit requests): intensity,
   probability per event (`/au chance`), pauses (global `/au cooldown`, per category, per event), budget per category,
   the quota and hunger of each category (see "Direction"), priority and suspension during cutscenes and demanding combat. A new event has the "ambient" priority;
   a pack can change it with `AzerothUnspoken:SetEventPriority("fishing", "memory")`
   (`dialogue`, `exceptional`, `memory`, `ambient`). See [docs/ARCHITECTURE.md](../docs/ARCHITECTURE.md).

## Direction: category quotas and hunger

A pack can also tune how often a whole category speaks in a session (#91, [ADR 0029](../docs/adr/0029-specificity-tiers-themes-motifs-and-category-quotas.md)):

- `quotas = { combat = { share = 0.4, window = 10, span = 900 } }`: the category may take at most `share` (0-1) of the
  last `window` interventions heard in the last `span` seconds; at least half of what a full window allows is always
  possible. Death, resurrection and level up are never refused.
- `hunger = { exploration = { factor = 2, after = 600 } }`: after `after` seconds without a line of the category, the
  chance of its events is multiplied by up to `factor` (1-5), and it goes first among events of the same priority.

The base values are in `AzerothUnspoken/Data/Themes.lua`; a later pack replaces the value of a category. The same with
`AzerothUnspoken:SetCategoryQuota("combat", { share = 0.5 })` and `AzerothUnspoken:SetCategoryHunger(...)`.

### A category with its own pacing (`categories`)

A category can bring its own budget and pause (#118, [ADR 0042](../docs/adr/0042-literary-forms-category-pacing-line-breaks-and-long-reading.md)):
`categories = { id = { budget = 1, window = 1500, cooldown = 1200, minCooldown = 600 } }`, or
`AzerothUnspoken:RegisterCategory(id, def)`. `budget` interventions in `window` seconds (default 600) and `cooldown`
seconds between two, both at intensity 50 and scaled with it like every category, never under `minCooldown`. Such a
category paces **its phrases**, whatever event they speak on: a rule with `category = "id"` on `zone` is left out of a
spontaneous pick while the category waits, and the event keeps its own category. A plain list
(`categories = { "id" }`) declares categories without pacing, as before.

The base data declare **`lore`**, the category of the literary forms: one piece in 25 minutes and a pause of 20 at
intensity 50, never two within 10 minutes, scaled by the user's setting **Literary forms** (`literary.frequency`: never,
rare, normal) and closed during a fight, also for pieces asked for by hand. A rule tagged `lore` or `genre_*` is in
`lore` when it says no category (the validator refuses another one, `literaryCategory`); `lore` is private in every
chat mode, whatever the voice (D16), and its texts may reach 600 bytes in a private voice (`READING`).

<!-- test -->
```lua
AzerothUnspoken:RegisterPack({
    id = "canti",
    languages = { "itIT", "enUS" },
    categories = { canti_rari = { budget = 1, window = 3600, cooldown = 1800 } },
    registry = {
        ["canti.road.01"] = { event = "travel", speaker = "inner", category = "lore",
            tags = { "lore", "genre_road_song", "origin_sung" }, conditions = { combat = false } },
    },
    texts = {
        enUS = { ["canti.road.01"] = "A song from the road, half remembered:\nThe road is long and the sky is wide,\nand every inn has a door inside." },
        itIT = { ["canti.road.01"] = "Una canzone di strada, ricordata a metà:\nLa strada è lunga, il cielo è grande,\ne ogni locanda ha un posto accanto al fuoco." },
    },
})
```

<!-- test -->
```lua
AzerothUnspoken:RegisterPack({
    id = "regia",
    hunger = { social = { factor = 1.5, after = 900 } },
})
```

## Direction: composite situations

When several things happen together, the Director can tell them **in one line written for that combination** instead
of choosing one and dropping the others (#100, [ADR 0032](../docs/adr/0032-monologues-of-whole-phrases-and-composite-situations.md)).
A situation is data:

```text
situations = {
    close_call = { lead = "victory", with = { "lowhp" }, within = 30 },
    rain_dusk_return = { lead = "memory_return", when = { weather = { "rain", "storm" }, time = "dusk" } },
}
```

- `lead`: the event whose line speaks (and whose gate, die and budget count);
- `with`: events that must all have been offered to the Director in this moment or in the last `within` seconds
  (default 30, at most 300); `withAny`: at least one of them;
- `when`: conditions on the context of the lead (the same as in a rule).

A phrase for a situation is a rule of the lead event with the condition `situation = "<id>"`. When the winner of a
moment leads a situation, these phrases are tried **first**; with none that fits, the ordinary phrases of the event
speak as before. They never speak outside their situation. **Still one line**: a candidate of the same moment that
the situation includes is *merged* (it does not speak and its `onResult` receives `"merged"`), and an offer is merged
into a situation once (a second victory after the same low health is an ordinary victory). Write the phrase so that it
carries both halves of the moment without naming the mechanics ("Still standing", not "my health was low").

The base situations are in `AzerothUnspoken/Data/Themes.lua`: `close_call`, `second_wind` (a victory soon after a
resurrection), `hard_won_level` (a level after low health or a death), `wounded_arrival` (a new zone still wounded) and
`rain_dusk_return`. A pack can add its own (`situations = {}`, or `AzerothUnspoken:RegisterSituation(id, def)`) and
write phrases for any of them.

<!-- test -->
```lua
AzerothUnspoken:RegisterPack({
    id = "notturni",
    languages = { "itIT", "enUS" },
    situations = {
        night_close_call = { lead = "victory", with = { "lowhp" }, within = 30, when = { time = "night" } },
    },
    registry = {
        ["notturni.vittoria"] = { event = "victory", speaker = "inner", styles = { "intimate" },
            theme = "mortality", motifs = { "night" },
            conditions = { situation = { "night_close_call", "close_call" } } },
    },
    texts = {
        itIT = { ["notturni.vittoria"] = "Buio, sangue e ancora fiato. Per stanotte basta così." },
        enUS = { ["notturni.vittoria"] = "Dark, blood, and breath still in me. That will do for tonight." },
    },
})
```

## Trying the examples

Every `lua` block in this guide preceded by a `<!-- test -->` line is a complete, working pack.
`Tests/check_docs.py` (launched by `Tests/run_tests.py`) loads them **one after another as an external pack would**
(`local ADDON, NS = ...` is its namespace, the APIs are called from `AzerothUnspoken:`), runs the validator on all the
packs and fails if even one reports an error. A block preceded by `<!-- test: error -->` is an example that is wrong
on purpose and must produce an error. If you change an example, or the API it uses, the tests will tell you; if you add one,
give it the `<!-- test -->` line and ids of its own (that do not coincide with those of the other examples). The same script checks the relative
links of all the Markdown files in the repository.
