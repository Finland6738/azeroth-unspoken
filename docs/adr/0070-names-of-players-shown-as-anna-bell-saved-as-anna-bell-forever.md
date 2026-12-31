# 0070. Names of players: shown as "Anna Bell", saved as "Anna-Bell-Forever"

- Status: Accepted (the owner's decision of 2026-12-31, for all their addons; step U4 of the port). Amends [ADR 0018](0018-multi-axis-relations-automatic-npcs-and-user-chosen-players.md), [ADR 0026](0026-player-records-user-choices-apart-from-observations.md), [ADR 0030](0030-proximity-session-proposal-and-account-shared-list.md) and [ADR 0047](0047-observed-guid-as-an-identity-aid-for-players.md), which call a player `Name-Realm`. Built and tested offline, not tried in the game
- Date: 2026-12-31

## Context

On WoW Forever a character has a first name and a surname, and there are no realms: `GetNormalizedRealmName()` gives an empty text. `UnitName` and `UnitFullName` give the surname as their **second result**, where other clients give the realm. A chat message gives `Anna Bell`.

Up to release 0.3.9 the addon read the second result as a realm. So the same person had one key from a unit (`Anna-Bell`) and another from chat (`Anna Bell`): two records, two rows, two notes. The character's own surname was never read: the addon called the character by the first name only, and could suggest the character to themselves.

The people in the list, with their notes and choices, are the player's own work. Losing one of them is the worst outcome of this step.

## Decision

### The name

1. **One function makes the key, one shows it.** `R.PlayerKey` makes `Name-Surname-Forever` from every source: a unit, a chat sender, a typed name, a key. `R.ShownName` gives `Anna Bell` back. No other code cuts or joins a name of a player.
2. **What the key does with each form:**

| Given | Key |
|---|---|
| `Anna` + `Bell` (unit), `Anna Bell`, `Anna-Bell`, `Anna-Bell-Forever` | `Anna-Bell-Forever` |
| `Anna-Bell-Stormrage` (a realm after the surname) | `Anna-Bell-Forever`: Forever has one world |
| `Anna Van Bell` | `Anna-Van Bell-Forever` |
| `Anna`, `Anna-Forever` | `Anna`: a missing surname is never guessed |
| `Anna-Bell-Stormrage-Forever` (if Forever ever gave a realm) | as it is, shown `Anna Bell` |
| digits, underscores and other signs | as they are, spaces cleaned |
| more than 64 bytes with `-Forever` | without `-Forever`: release 0.3.9 drops a longer key |

3. **A client with realms behaves as before**: `Name-Realm`, shown whole, and nothing is converted.
4. **The character itself** is recognised by `R.IsOwnKey`, from the unit, each time: the surname may come after the login. While it is missing, whoever has the character's first name is not suggested. The key of the character is never saved.
5. **On the screen** people are `Anna Bell` in the list, the panel, the suggestions, the questions, the notices, the exports and the answers of the commands. `NS:PlayerName` uses the surname for *last* and *both*; the Total RP 3 name still wins. The titles of the exports have the name and the surname in the game.
6. **The commands** find a person by `Anna Bell`, `Anna-Bell`, the whole key, or `Anna` when only one person fits, in any case. Before a text (`note`, `tags`, `label`...) the longest name that is in the list counts.

### The people already saved

7. **The conversion runs at every load** (`ConvertNames` in `Systems/Relationships.lua`), in the account's list first and then in the character's, and changes nothing the second time. Each character converts its own list at its own login; the order of the characters does not change the result.
8. **No new version of the data.** `relationships.version` stays 13 and `sharedPlayers.version` 1. With a higher one, 0.3.9 would refuse the whole section: no people, no NPCs, and nothing lived there would be recorded. So going back works, and what 0.3.9 adds under the old form is joined at the next load.
9. **Two records of one person become one.** The order of trust is fixed: the new key, then `Name-Surname` (the form from a unit), then the others in name order.

| Field | Result |
|---|---|
| note | both, `first / second` (once when they are equal). Up to 1000 bytes; a typed note keeps its limit of 240 |
| each axis, each trait, the label, the role | the first record's; the second fills what is missing |
| tags (6), feelings (2) | joined up to the limit |
| meetings by kind and in all | added |
| first and last time | the earliest and the latest |
| last facts (5) | the most recent of both |
| added by | the player, if one of the two was |

10. **Two different GUIDs are two people.** Every record of that name stays as it is, and `/au debug` counts them. They are shown as `Anna Bell (Anna-Bell)`, so that they can be told apart. The account's list has no GUIDs: there the name decides.
11. **The conversion comes before everything that can drop a record**: the clean-up of a GUID that two records share, the records without the shared one, the limit of 300 people.
12. **No note goes out of sight.** A character's own choices hide the shared ones (ADR 0030). When this character has choices of its own for Anna and saw other ones in the account's list under another form of the name, these are joined to its own, once.
13. **What stays as it is:** a bare first name; a text that is not clearly a name and a surname; data the addon may not write (a newer version, a failed update).

### The safety copy

14. **`oldNames`**, in the character's `relationships` and in the account's `sharedPlayers`: for each converted person, each record as it was before the change, with its old key and the time. Nothing shows it; it is there to repair a mistake by hand.
15. **It lives as long as the person is in the list, and has no other end.** Removing the person, erasing the players or the shared list, forgetting the observations or the character codes does the same in the copy. A new name moves it. A person removed with 0.3.9 leaves it at the next load. Emptying a note does **not** empty its copy; the wiki says so.
16. It also holds a joined note longer than 240. Release 0.3.9 cuts such a note when it loads; if the player has not changed it, it comes back whole.

### Seen in passing

`Triggers.CastOnSelf` and `Interlocutor.EmoteIsForMe` compared the target with the first name only. They now ask `R.IsOwnKey`, because the new key gives them the answer.

## Alternatives considered

- **A new version of the data.** The usual way, and safe for the conversion, but it turns relationships off in 0.3.9 (point 8).
- **Converting only what is shown, and leaving the keys.** The two records of one person would stay two.
- **Asking the player about each pair.** A list of 300 people could ask 150 questions, for pairs that are the same person by their name.
- **One note wins, the other goes to the copy only.** Nothing shows the copy: for the player the note would be lost.
- **A copy that ends after some days.** A character may log in after months. The copy is small: about the size of the records it holds.
- **The *Client* module of azeroth-lib.** It stays out ([ADR 0069](0069-the-port-to-azeroth-lib-takes-jobs-and-store-only.md)): it makes the key of the own character, not of any player.

## Consequences

- **Back to 0.3.9.** It reads everything. It shows `Anna-Bell-Forever`, does not recognise that person when they are met, may suggest them again, and may ask whether `Anna-Bell-Forever` "may now be called" `Anna-Bell`. Each answer is safe: the next load of a newer release puts them together again. Tried offline with the real 0.3.9, there and back.
- **More text before an emote.** With *both*, the default, the narrator and the emotes proposed outside `/emote` now begin with the name and the surname, where 0.3.9 wrote the first name.
- **An old `Name-Realm` looks like a name and a surname** on Forever, and is converted as one. The key saved before stays in the copy.
- **A name typed in lower case** is still a record of its own: a key keeps the letters it was given, as before.
- **`note Anna Bell hello` when only Anna Stone is in the list** is read as a note for Anna, "Bell hello": the addon cannot know that Bell is a surname. So `note`, `tags` and `label` with a first name alone ask for the same command again, naming the person, when they would replace what is there or when the name typed is that of someone met in this session (added on 2027-01-01, `AskWhose`). In the other cases they write, and the answer names the person. `remove`, `forget` and `set` use the whole text and refuse.
- `Tests/check_user_block.py` allows two more functions: `KeepOldNames` and `ConvertNames` shape loaded data and add nothing the player did not write (ADR 0026).
- **Not known until the game says so:** that `UnitName` and `UnitFullName` give the surname of *another* player in the same way, and when the own surname arrives. The [checklist](../G1_checklist.en.md) asks both.

## References

`Systems/Relationships.lua` (`R.NameParts`, `R.PlayerKey`, `R.ShownName`, `R.IsOwnKey`, `ConvertNames`, `KeepOldNames`), `Core/ContextResolver.lua` (`NS:CharacterName`, `NS:PlayerNameParts`), `Tests/TestPlayerNames.lua`, issues #112, #114, #281, #417, #422.
