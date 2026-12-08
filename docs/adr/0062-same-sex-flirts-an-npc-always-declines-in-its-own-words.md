# 0062. Same-sex flirts: an NPC always declines, in its own words

- Status: Accepted (offline tests only; nothing of it has run in the game client)
- Date: 2026-12-02 (the owner's decisions of the same day; amends [ADR 0037](0037-romance-with-npcs-opposite-sex-and-the-vow.md)
  and [ADR 0061](0061-active-romance-flirt-answers-an-affinity-table-one-beloved-and-three-tone-tiers.md))
- Amended by step FX-1 (2026-12-08, #353): the record is per npcID while the sex is read per unit, so a same-sex refusal
  keeps its own last flirt and wait (`sst`, `ssc`) and never writes the record's `t` and `cd`; a same-sex unit is
  always offered the first stage and tier 1, whatever the record holds. `relationships.version` 12.

## Context

[ADR 0037](0037-romance-with-npcs-opposite-sex-and-the-vow.md) made romance with NPCs **opposite sex only**, as a fixed
rule of the engine, after the owner declined a per-character preference. [ADR 0061](0061-active-romance-flirt-answers-an-affinity-table-one-beloved-and-three-tone-tiers.md)
built active romance on that rule: the flirt answers of the ambient dialogue appear only for an NPC that
`R:RomanceEligible` accepts (a humanoid of the opposite sex, both sexes read by the client). So with a humanoid NPC of
the character's own sex the dialogue simply shows **no flirt answer**: the player cannot try, and the world never says
why.

On 2026-12-02 the owner asked for the other way: let the player try, and let the NPC say no, clearly and in the voice of
Azeroth. The owner's decisions, fixed and not reopened here:

1. **NPCs only.** The flirt answer also appears with a **humanoid NPC of the same sex** as the character, under every
   other gate of ADR 0061 (Relationships on, the attraction axis on, *Active romance* on, the soul does not avoid
   romance, the NPC not excluded, Acquaintance or above, no grudge, a calm moment). With such an NPC every flirt is
   **always refused**: no attraction, no stage, no beloved, no relationship can ever start. Nothing changes with other
   players: the addon never speaks for a real person's character.
2. **The refusal says why**: a woman makes clear she is not drawn to women, a man that he is not drawn to men, and that
   they look to the other sex. **In-world words only**: no modern labels, in either language.
3. **Children, and the raids.** Many refusals add that the NPC wants children of their own; some voices present it as a
   duty of their people (no open war, but raids every day; the ranks must stay full and the people must not die out).
   These are the speaker's own view, attributed to a voice and a culture, in a minority of lines, never a reproach to
   the player and never a judgment on same-sex love. **Never for the Forsaken**: they cannot have children, so their
   refusals give other reasons.
4. **The tone follows the relationship's level** (ADR 0018): brief and polite from a stranger, courteous and a little
   embarrassed from an acquaintance, warm from a friend (the friendship stays), tender from a close friend. The NPC's
   temperament (ADR 0036) and role colour the line, as in the ordinary refusals.
5. **Insisting cools the relationship.** After a refusal the NPC offers no flirt for the usual quiet. From the **third**
   attempt with the same NPC the answer is firmer, never cruel, and the relationship loses a little trust; no grudge,
   and no fall below Acquaintance unless the data says so. The attempts are counted per NPC in the saved record.

## Decision

### 1. A second eligibility, not a change of the first

`R:RomanceEligible` and the fixed rule of ADR 0037 do not change: romance, its stages, the beloved, the vow and the
passive attraction of `R:Romance` stay **with the opposite sex only**. A new, separate question,
`R:SameSexFlirtEligible(npcID)` (`Systems/Relationships.lua`), answers true for a humanoid NPC whose sex the client gave
this session and is the character's own (the same readings as ADR 0037: `R.session.kin`, `UnitSex("player")`).

`Romance:Gate(npcID, opts)` keeps every gate and, only when the caller passes `opts.sameSex`, accepts such an NPC and
says so in a fourth return value. Only two callers pass it: `Romance:Flirts` (the answers of a dialogue) and
`Romance:Answer` (the reply). The moments of the popup, the command `/au romance`, the vow and jealousy keep asking the
ordinary gate, so a same-sex NPC never reaches them.

### 2. What the player sees

The same flirt answers as with an opposite-sex NPC who is still at the first stage: one courteous answer at most
(`flirt.maxEarly`), tier 1 only, never a moment answer. The button, its heart, its colour and its tooltip are the same:
the character does not know beforehand, and the NPC's answer is how they learn.

### 3. Always refused, and the attraction never moves

`Romance:Answer` takes a path of its own for a same-sex NPC: the outcome is always **refuse**; no score is computed, no
increment touches attraction (not even the −1 of an ordinary refusal), the stage does not move, no momentum, no
jealousy. The record keeps:

- `rec.romance.st = "samesex"`, a new saved stage that counts as *none* everywhere (`Romance.STAGE_INDEX` 0, like
  `past`): nothing is offered from it and nothing advances it; the Relationships window shows no romance line for it;
- `rec.romance.ss`, the attempts with this NPC (at most `Romance.COUNTER_MAX`);
- `t` and `cd` as for any flirt: the NPC offers none for `refuse.hours` (20).

The first refusal writes the journal line of a refusal (`relation_refused`, once per NPC, like an ordinary one: *a
gentle no, and the friendship still standing*). The character's private thought after a refusal (`romance_inner`)
follows as for any refusal.

### 4. Insisting: from the third attempt

From the attempt `romance.samesex.insist` (3) on, every refusal is firmer and costs the relationship the increment row
`romance_insist` (trust −2, scaled by the NPC's temperament like every row). If that would bring the NPC below
`romance.samesex.floor` (`acquaintance`) from at or above it, the loss is undone: the level never falls below the floor
because of this. No grudge, no notice, no journal line. A pack can change both numbers, or set `floor = false` to let the
loss go through.

### 5. The NPC's words: two events of their own

- `npcd_romance_samesex`: the ordinary refusal; `npcd_romance_samesex_insist`: the firmer one, from the third attempt.
  If the second has no line for the context, `Romance:Reply` falls back to the first. Both are NPC voice, tier 1
  (`romanceTier = 1`), picked by `Romance:Reply` only inside a dialogue (NPCAlive's guard), never by the Director, never
  sent to chat.
- Their rules use existing conditions only: `sex` (the character's, hence the NPC's), `disposition` (the level:
  `neutral` and below for a stranger, `acquaintance`, `friend`, `close` and `bond`), `other.temperament`, `other.role`,
  and `other.race` for the lines about children and the people's duty.
- **Children and duty need a known race.** A line that speaks of children names a living people in `other.race`
  (`Human`, `Dwarf`, `NightElf`, `Gnome`, `Orc`, `Troll`, `Tauren`); lines with no race never speak of children, so an
  NPC whose race the client does not give and the register does not know (most of them) never hears it, and a
  Forsaken can never be given it by mistake. The Forsaken (`Scourge`) have lines of their own: what is left of the
  heart, the memory of a living spouse, the Dark Lady's cause. A test checks both rules on every text.
- The texts follow ADR 0001 (whole hand-written lines), the editorial rules of the romance content, and the owner's
  words: in-world phrasing, no modern labels, children and duty as the speaker's own view, never a reproach.

### 6. Saved data

`relationships.version` goes from 10 to **11**: the stage `samesex` and the counter `ss` are new, and an older addon
would drop them (ADR 0006: it now sees these data read-only). No migration: nothing older has them.

### Smaller defaults picked in this ADR

- `romance.samesex = { insist = 3, floor = "acquaintance" }`; the increment row `romance_insist = { gain = { trust = -2 }, decay = 1 }`;
- the quiet after a same-sex refusal is the ordinary `refuse.hours` (20); no streak rest of five days (each attempt
  already costs its quiet, and from the third its trust);
- the attempts never reset; `/au romance why` says that the last answer was a same-sex refusal and its attempt number;
- the tooltip of the *Active romance* setting says that an NPC of the character's own sex always declines.

## Alternatives considered

- **No flirt answer at all with a same-sex NPC** (ADR 0037 and 0061 as they were). Simple, but the world never says
  why, and the owner asked for the NPC's own refusal.
- **Modern labels in the texts** (*gay*, *lesbian* and their Italian forms). Clear, but out of the world of Azeroth; the
  owner chose in-world words.
- **Children as a duty in every refusal, for every NPC.** It would turn a personal no into a lecture, and the Forsaken
  cannot have children. Children and duty stay a minority of lines, each one the view of a voice and a culture.
- **Change `R:RomanceEligible`** to accept the same sex and refuse later. One function, but every caller (stages,
  moments, the vow, passive attraction) would then need a new check; a separate eligibility keeps the fixed rule
  untouched where it already holds.
- **Keep the counter in a field of the record outside `romance`.** Same version bump, and a second place to clean; the
  romance table already has a cleaner.
- **A per-character preference** (same-sex romance as an option). Declined by the owner in ADR 0037; not reopened.

## Consequences

- Positive: a player who tries learns why, from the NPC, in words that fit the world; nothing of romance itself changes
  and the fixed rule stays enforced in one place; every number is in data.
- Negative or costs: a saved-data version, two events, a stage and a counter, a new increment row, and a pool of lines
  in two languages that must stay courteous. Lines about children appear only for the few NPCs whose race is known (the
  register or the client), so in play they are rarer than the owner's "many". Insisting costs trust: a player who
  presses repeatedly sees an NPC cool down, by design.
- Not verified in the real client (`docs/G1_checklist.md`, section SS): whether `UnitSex` gives the sex of a same-sex
  NPC in a dialogue opened from the `npc` unit or the target; whether `UnitRace` gives an NPC's race (it decides the
  children lines); how the firmer line and the lost trust read in play.

## References

- `Systems/Relationships.lua` (`R:SameSexFlirtEligible`), `Systems/Romance.lua` (`Gate`, `Flirts`, `Answer`,
  `AnswerSameSex`, `Reply`), `Data/Romance.lua` (`samesex`, `romance_insist`), `Data/RegistryRomance.lua` and
  `AzerothUnspoken_enUS|itIT/Romance.lua` (`rom.samesex.*`), `Tests/TestRomanceSameSex.lua`.
- [ADR 0037](0037-romance-with-npcs-opposite-sex-and-the-vow.md), [ADR 0061](0061-active-romance-flirt-answers-an-affinity-table-one-beloved-and-three-tone-tiers.md),
  [ADR 0018](0018-multi-axis-relations-automatic-npcs-and-user-chosen-players.md) (levels), [ADR 0036](0036-npc-temperament-visible-levels-and-the-first-meeting.md)
  (temperament), [ADR 0006](0006-savedvariables-and-schema-versions.md) (versions), [ADR 0001](0001-engine-and-narrative-database-separated.md)
  (whole lines), [ADR 0056](0056-pool-shares-the-npc-voice-and-short-lines-in-battle.md) (the NPC's voice share).
- Spec: [`docs/specs/romance.md`](../specs/romance.md), point 25.
