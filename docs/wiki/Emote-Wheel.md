# Emote Wheel

A round menu of the game's emotes: hold a key, move the mouse towards an emote, let go. Your character waves, dances, bows,
pretends to be a train or moos, without typing `/dance` in the chat box.

![Illustrative mockup: the emote wheel held at the cursor, Dance lit](../specs/mockups/au-emote-wheel-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: on the left the wheel held on its key, the cursor towards Dance; on the right the same opened with one press, with a second preset and a round mark on the emote chosen last.*

> **Not yet tried in the game.** The wheel is built and tested offline only. How the game reports the key, which emotes it
> lists, the sounds, the size of the wheel at your interface scale, its look, its animations, the way with one press, the controller and free look are all still to be checked
> in the game client. If something does not work, see [[Reporting Bugs and Feedback|Reporting-Bugs-and-Feedback]].

## How it works

1. **Hold** the wheel's key. A round, semi-transparent wheel appears **at the mouse cursor**, with eight emotes around it.
2. **Move the mouse** towards an emote. Only the direction counts, not the distance: the whole slice in that direction is coloured,
   with a soft tick, and its name and command are written under the wheel (for example *Dance /dance*).
3. **Let go** of the key. Your character plays the lit emote, with a short confirmation sound. A round mark shows what you chose for a moment, then the wheel
   fades away. The next time you open it, until you log out, the mark is still on that emote.

To **cancel**, move back to the centre (the circle with a cross; the text under the wheel says *Cancel*) and let go there.
Nothing is played.

If you open it **while you turn the camera** with the right button, the wheel ends that, so the mouse is free to point.

Nothing is lit until you have moved the mouse. Near a screen edge the wheel is kept on the screen, with the name written under it, so it may open a little away from the cursor: a quick tap of the key there plays nothing, and once you move, the lit slice is the one under the cursor on the wheel you see.

![Illustrative mockup: the cursor in the centre, nothing lit](../specs/mockups/au-wheel-cancel-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: released here, the wheel closes and plays nothing.*

## Press, then choose

If holding a key is uncomfortable, set **How it works** to **Press, then choose** in **Settings > Emote wheel**. One press of the key opens the
wheel and it stays open:

- **click** an emote to play it, or press its **number**: 1 is the emote at the top, then clockwise up to 9, and 0 is the tenth;
- the **centre**, **Esc**, the **right button** of the mouse or the key again close it and play nothing.

Only in this way the wheel takes the mouse, and only over its own circle. During a fight the game lets no addon keep a key, so the
numbers stay your action bar's: use the mouse.

**With a controller** the right stick points at an emote, in both ways of use; then let go of the wheel's key (or press it again, with *Press,
then choose*). The addon only reads the stick, so the camera turns with it: the game gives no safe way to stop that.

## What the others see

The emote is the game's own: the same as typing its command. Like `/dance`, it is seen by the players around you, and some
emotes say something different when you have a target (`/bow` to your target, for example). The wheel never sends chat
text and never speaks for you.

## Choosing the key

The wheel has **no key until you choose one**. The addon never takes a key by itself.

- **The middle mouse button (the wheel button).** In **Settings > Emote wheel**, the row *Key* says *none yet*. Click
  *Use the middle mouse button* once: it tells you what the middle button does now, if anything. Click it again within ten
  seconds to give the middle button to the wheel. The same in the chat: `/au wheel bind`. To give the button back: *Free the middle
  mouse button*, or `/au wheel unbind`; the button then does nothing until you bind it again.
- **Any other key or button.** Open the game menu, **Options → Keybindings → AddOns → Azeroth Unspoken**, and bind
  **Emote wheel (hold, release to choose)**.

Keys cannot be changed during a fight: the game refuses it. Do it out of combat.

## The emotes

The wheel shows **8 slices** by default, clockwise from the top:

| Slice | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|
| Emote | Wave | Dance | Bow | Cheer | Laugh | Train | Moo | Salute |

With more slices (up to 12) it adds Thank, Kiss, Point and Roar. You can put **any emote the game knows** in any slice:

- In the settings: choose the slice with *Slice to change*, then click *Its emote* and choose from the game's list (type a few
  letters in the field at the top of the menu to shorten it). Or type the emote's name or command in *Or type one* (for example `train`,
  `moo` or `/lol`) and press Enter. *Default emotes in every slice* puts the table above back.
- In the chat: `/au wheel set 3 dance` puts Dance in slice 3. The command of an emote works too: `/au wheel set 5 /lol`.
- `/au emotes` prints every emote the game lists, with its command. The list comes from the game itself, so an emote that
  WoW Forever adds shows up there too.

## Presets

A **preset** is a whole wheel: its own emote in every slice. Keep one for the tavern, one for a fight, one for a ceremony,
and switch between them.

- **The default preset** always exists. You can change its slices and reset them, never delete it.
- **A new preset**: in the settings, type a name in *New preset* and press Enter (or `/au wheel save Tavern`). It starts as
  a copy of the preset shown, and the wheel shows it at once; then change its slices as above. Up to 10 presets, names of
  up to 24 characters.
- **Switching**: choose one in the *Preset* menu of the settings, type `/au wheel use Tavern`, or bind the key
  **Emote wheel: next preset**. That key also works while you hold the wheel open: it changes under the cursor.
- **Deleting**: *Delete this preset* in the settings (a second click confirms it), or `/au wheel delete Tavern` typed twice within 30 seconds. The wheel
  goes back to the default preset.
- `/au wheel presets` lists them; the one shown is marked with `>`. When you have more than one, the wheel writes the name
  of the preset shown above itself.

![Illustrative mockup: a second preset of the player's, its name above the wheel](../specs/mockups/au-emote-wheel-accord-en.webp)

*Illustrative mockup, not an in-game screenshot: on the right, a second preset, its name above the wheel.*

Emotes the addon has a name for are shown in your interface language (English or Italian); any other shows the game's own
command, without the slash.

## Settings

All of them are in **Settings > Emote wheel**, in three cards (*Key and opening*, *Slices*, *Presets*), and are shared by the characters of your account.

| Setting | Default | What it does |
|---|---|---|
| Key, Use the middle mouse button, Free the middle mouse button | none | which key opens the wheel now; the middle mouse button, after a second click (see above) |
| How it works | Hold and release | hold the key and let go to play, or one press and then a click or a number (see [above](#press-then-choose)) |
| Hold before opening | 0 ms | 0 opens the wheel the moment you press the key. Up to 500 ms: a short click then does nothing, and only a held key opens the wheel |
| Cancel zone | 30 | the size of the centre circle where letting go cancels, from 16 to 80 |
| Emote names | on | the name under each icon; off, only the icons. The wheel grows a little for long names; one that still does not fit is whole under the wheel |
| Sounds | on | the tick when the lit slice changes and the confirmation sound |
| Number of slices | 8 | from 4 to 12 emotes on the wheel; a wheel with more slices is a little wider |
| Slice to change, Its emote, Or type one | | which emote each slice of the preset shown holds (see above) |
| Preset, New preset, Delete this preset | Default | the preset shown, a new one by name, deleting one (see [Presets](#presets)) |

The wheel also follows the general settings: the **theme** (Nebula, Aurora or Accord), **Neon effects** (the glow behind the lit
slice), **Animations** (off: the wheel appears and goes at once, without its 0.15-second opening and 0.1-second fade) and the
**window scale**.

![Illustrative mockup: the Emote wheel section of the settings](../specs/mockups/au-settings-wheel-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: the settings of the wheel.*

## It never stays on screen

The wheel closes, **without playing anything**, when you press **Esc**, when a fight starts, during a loading screen or a
cinematic, when you hide the interface (Alt+Z), and after 15 seconds. If the game loses the key's release (for example when
another window took the mouse), the wheel notices the key is no longer held and closes within a tenth of a second. A
`/reload` always starts with the wheel closed.

Inside a fight you can still open it: emotes are allowed there.

![Illustrative mockup: the emote wheel in the light theme Aurora](../specs/mockups/au-emote-wheel-aurora-en.webp)

*Illustrative mockup, not an in-game screenshot: the wheel in the light theme Aurora.*

## See also

- [[Commands Reference|Commands]]: `/au wheel`, its presets, and `/au emotes`.
- [[Settings Reference|Settings]]: every setting of the addon.
- [[Interface Tour|Interface-Tour]]: the other windows.
