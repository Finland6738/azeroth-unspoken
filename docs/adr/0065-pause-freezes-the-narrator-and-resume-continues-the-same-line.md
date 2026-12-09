# 0065. Pause freezes the narrator, and Resume continues the same line

- Status: Accepted (step FX-5, issues #536 and #341; offline tests passed; nothing seen in the game client). Amends the pause of [ADR 0003](0003-private-narrator-and-chat-gateway.md) and the Bard's share of [ADR 0060](0060-the-bard-voice-and-sharing-a-piece.md).
- Date: 2026-12-09 (reported by the owner on 2026-12-08)

## Context

The narrator's pause (the pause button, the key binding, `/au pause`, the settings button) used to throw things away: `Director:SetPaused(true)` discarded the Gateway's proposal and cleared the narrator box, and its `OnUpdate` never looked at `NS.paused`. On Resume the time started again, but with a new line. A Bard share in chat kept sending its verses under a pause, and its Stop button disappeared together with the box (#341). The owner expects the pause of a player: what is on screen stays, and goes on afterwards.

## Decision

1. **A pause freezes, it does not discard.** While `NS.paused`:
   - the line on screen stays, its expiry time stops, and so do the verses of a song or a tale (`Narrator.elapsed` does not move, the `OnUpdate` returns early);
   - a waiting proposal stays and its waiting time stops (the Gateway's `SyncWait` stops the clock for the pause as it did for the mouse over the box, #177); the editor stays open; the lines held behind it wait and do not age (`Narrator:NotePause`);
   - lines held for the end of a fight stay held, and `Director:SetPaused(false)` releases them;
   - a line the player asks for (the speak key with nothing waiting) still shows, whole and without a verse reveal, and stays until Resume; no spontaneous line starts (the Narrative Director's gate, unchanged).
2. **Nothing goes to chat under a pause.** `Gateway:Send` refuses with `paused`, whoever calls it (the Send button, the speak key, a Bard share, an automatic send); the refusal is said in the chat frame. This is the rule that keeps "pause" safe whatever else changes. Copying a proposal into the chat box (**To chat**) is the player's own action and is not an addon send.
3. **Resume continues the same line** with the time it had left, then the held lines follow. It never starts a new line.
4. **A long pause is another moment.** When the pause lasted more than `Director.PAUSE_STALE` (600 s, ten minutes), Resume clears the frozen line and discards the frozen proposal instead of continuing them. A hand-written text of that proposal is said in the chat frame (`gw_text_dropped`), never lost silently. The limit is a constant, not a setting: a line about a moment ten minutes gone is worth less than the surprise of seeing it again.
5. **The Bard.** The Bard's box is the narrator box, so a Bard piece on screen freezes like any other line. A **share in chat stops** when the narrator is paused (`Bard:Stop("paused")`, a word in chat), and does not start again by itself on Resume: sending public lines without a click after minutes is the case ADR 0003 and ADR 0060 forbid. `Bard:Tick` also stops a share when the addon, public chat or sharing is switched off, and `Bard:CanShare` refuses while paused.

## Consequences

- No saved data changes: the pause is a session value (`NS.paused`), `Director.pausedAt` is memory only (ADR 0006 untouched; `Config.SCHEMA_VERSION` stays 7).
- The proposal's `pausedAt` is the one field now set by two causes (the mouse over the box and the pause); `Gateway.hovered` and `NS.paused` are combined in `Gateway:SyncWait`, so neither undoes the other.
- The controls of the message windows were reviewed with this rule: the pause button shows Resume (a triangle) and its tooltip says what a click does, the proposal's Send and the Bard's Share report the pause in words, and Discard, Edit and the channel chip keep working. The bigger rework of the controls (look, place, the on-screen pause control, #490) belongs to UI-AC4 ([ADR 0064](0064-the-interface-follows-azeroth-accord-material-3-rules-three-themes-colour-vision-one-main-window.md)).

## Alternatives considered

- **Resume always continues, however long the pause.** Simplest, but a proposal for a battle cry could come back an hour later. Rejected.
- **A setting for the limit.** One more number nobody needs; the constant is easy to change if the in-game checks say ten minutes is wrong.
- **Freeze the Bard's share too, and continue it on Resume.** It would send public emotes after an explicit stop, without a click. Rejected; #341 asks for the stop.
