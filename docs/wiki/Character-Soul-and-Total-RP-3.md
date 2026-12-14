# Character Soul and Total RP 3

**Character Soul** is your character's personality as the narrator understands it. It is entirely optional: with no choices, the narrator stays neutral and does not decide who your character is.

This page also explains the character's **emotions** (a mood that events change and time heals, which you can switch off) and how Azeroth Unspoken works with **Total RP 3**, with the consent it asks before reading anything.

## What it is

You can give your character:

- ten **traits**, each an **intensity from 0 to 100**: how idealist or cynical, how pragmatic or dreamy, how optimist or pessimist, and how altruistic, stoic, ambitious, spiritual, patriotic, curious and vengeful your character is;
- a level of **irony**;
- an **inner voice** that is louder or quieter, or silent;
- **topics to avoid**, which never appear in lines;
- or simply a ready-made **archetype**, which fills the traits for you as a starting point.

Traits **can coexist**: a character can be stoic *and* vengeful, cynical *and* altruistic. A trait you leave unset is "unknown", never zero.

Traits **weigh** lines; they never force them. A strongly curious character gets curious thoughts more often, but can still be surprised, and not every line shows every trait. Two choices are strict, though:

- a **topic to avoid** is never mentioned in a line, and a [[personal story|Story-Arcs]] about it never begins;
- an inner voice set to **off** means no inner-voice lines at all.

Personality is saved **per character**. If you chose a personality before this version (one temperament, one faith...), it was converted automatically into intensities that mean the same thing: you do not need to do anything.

## How to use it

### The Soul page

The soul is a part of the addon's window. Open it with `/au soul`, with the **Soul** icon in the side bar, from the right-click menu of the speak button, or with a key you bind. **Esc**, the **X** of the title bar, or `/au soul` again closes the window. It is one page with two cards, **Archetype and traits** and **Topics to avoid**; they are side by side in a wide window, one under the other in a narrow one. There you can:

- pick an **archetype** from the menu; a thin bar under it counts how many of the traits you have chosen yourself (*3 of 11 traits chosen*);
- drag the **slider** of each trait (the value is saved when you let go), click its **-** and **+** (steps of 5), or click **x** to clear it. The mouse wheel scrolls the page and never moves a slider;
- set the **inner voice** (*not set* in the menu takes the choice back);
- choose the **culture of origin** from the menu (*not set* to clear it): the people your character grew up among. Only your choice counts, never race or class. It changes which [[verses and songs|Literary-Forms]] come: those of your culture more often, those of another only from someone else's mouth; with none chosen, only the pieces that belong to no culture;
- tick the topics to avoid;
- at the bottom, reset to a **neutral profile**: it removes every choice of the character (archetype, traits, inner voice, topics to avoid, culture of origin), so it asks first. The button has the red outline of the actions that lose data; a click opens a **question** ("Clear the whole profile?") with a red **Neutral profile** button and **Cancel**. **Esc** cancels the question and leaves the window open; a fight cancels it too, and during a fight **Esc** closes the question together with the window; confirming clears the profile and a short message at the bottom right says so. Closing the window cancels the question;
- at the bottom, turn on **Traits from Total RP 3** (only if Total RP 3 is installed).

Next to each trait, the page shows its value in the mono font (for the two-sided traits, which side: *cynical*, *balanced*, *idealist*...) and a small badge that says where it comes from: *chosen* (by you), *Total RP 3*, *game* (a hint from game data) or *neutral*. The source is always written in words; the badge's colour only helps.

### Archetypes

| Archetype | Id | In short |
|---|---|---|
| **Neutral** (default) | `neutral` | No traits: the narrator does not pick the character for you. |
| **Disillusioned veteran** | `veteran` | Stoic and weary, has seen too much to trust promises. |
| **Hopeful traveler** | `traveler` | Cheerful and curious, finds hope at every turn of the road. |
| **Devout guardian** | `guardian` | Merciful and steady in faith, shields those who cannot shield themselves. |
| **Sharp-tongued rogue** | `rogue` | Gruff and pragmatic, irony is the armor. |
| **Scholar** | `scholar` | Stoic, skeptical and endlessly curious: every ruin is a library. |
| **Avenger** | `avenger` | Fierce and conflicted, one reason keeps them walking. |
| **Penitent** | `penitent` | Melancholic and seeking redemption, carries a debt. |
| **Patriot** | `patriot` | Loyal to banner and homeland, steady and ambitious. |
| **Dreamer** | `dreamer` | Head in the clouds, hopeful and curious, idealist to the bone. |

An archetype only fills the sliders. Move any of them afterwards: the profile then shows as *custom (from Disillusioned veteran)*, for example. The inner voice and the topics to avoid are not part of an archetype and stay as you set them.

### Traits and their values

| Trait | Command word | 0 means | 100 means |
|---|---|---|---|
| Cynical - idealist | `idealism` | cynical | idealist |
| Dreamer - pragmatic | `concreteness` | dreamer | pragmatic |
| Pessimist - optimist | `optimism` | pessimist | optimist |
| Altruism | `altruism` | not at all | entirely |
| Stoicism | `stoicism` | not at all | entirely |
| Ambition | `ambition` | not at all | entirely |
| Spirituality | `spirituality` | not at all | entirely |
| Patriotism | `patriotism` | not at all | entirely |
| Curiosity | `curiosity` | not at all | entirely |
| Vengefulness | `vengefulness` | not at all | entirely |
| Irony | `irony` | none | constant |
| Inner voice | `voice` (also `innervoice`) | `off`, `quiet`, `present`, `vivid` | |
| Topics to avoid | `avoid` | `death`, `blood`, `betrayal`, `family`, `religion`, `undead`, `demons`, `romance` | |

A trait takes a number from 0 to 100, or `low`, `mid`, `high`. The old words still work as shortcuts: `/au soul temperament stoic`, `/au soul faith devout` or `/au soul motivation glory` set the matching intensities (stoicism 80, spirituality 90, ambition 80).

The trait names and the values are always the English words above, in every interface language. The interface shows their names in your language, but you type the English ones.

## Emotions

Besides a personality, your character has a **mood**. Things that happen move it, and it fades with time:

- a **death** leaves the character worried and heavy-hearted for a while, sometimes angry; getting up again brings resolve;
- coming back to a place where things **went badly** brings the unease back; coming back after a long time brings nostalgia;
- a fight makes the character tense, a victory or a new level lifts the mood;
- an **inn** calms things down; a long flight, dawn, a prayer or a friend's face do too; a landmark can inspire admiration; rain can make the mood heavier.

The emotions are: serene, happy, determined, curious, worried, tense, furious, melancholic, nostalgic and admiring. Each fades at its own pace: tension in a few minutes, worry in about twenty, melancholy in a couple of hours.

Your **personality shapes the mood**: a stoic character is shaken less and more slowly, an optimist worries less, a vengeful one is quicker to anger, a curious one is more easily intrigued.

The narrator lets the mood **colour the lines**, without naming it: after a death you will not hear a cheerful "hello again!" when you come back to the place, and a worried character may notice the bushes that look like an ambush. Most lines stay as they are.

**Switching it off.** Turn **Emotions** off in **[[Settings|Settings#modules]] > Modules**, or type `/au emotion off`. With emotions off the narrator behaves exactly as it did before they existed, and the saved mood is cleared. `/au emotion on` turns them back on.

**What is saved.** Only the slow emotions (resolve, serenity, nostalgia, melancholy), only when they are strong, as a number and the time it was recorded, so they can carry over to your next session and keep fading while you are away. Never what caused them, never any text. See [[Privacy and Data|Privacy-and-Data]].

| Command | What it does |
|---|---|
| `/au emotion` | shows the current mood, the strongest emotion and what last changed it |
| `/au emotion off` / `on` | switches emotions off (and clears the mood) or on |
| `/au emotion reset` | clears the current mood |

`/au debug` also shows the mood on its **Emotion** line.

## Commands

| Command | What it does |
|---|---|
| `/au soul` | opens the Soul page, or closes it when it is on screen |
| `/au soul list` (`lista`, `show`, `mostra`) | prints the current personality |
| `/au soul archetype` (`archetipo`, `arch`) | lists the archetypes |
| `/au soul archetype <id>` | picks an archetype, for example `/au soul archetype scholar` |
| `/au soul <trait>` | shows the current value of a trait |
| `/au soul <trait> <value>` | sets a trait, for example `/au soul stoicism 75` or `/au soul optimism low` |
| `/au soul <trait> -` | removes your choice (also `none`) |
| `/au soul avoid <topic>` | adds a topic to avoid, or removes it if already there |
| `/au soul avoid -` | clears all topics to avoid |
| `/au soul culture <culture>` | chooses the culture of origin: `human`, `dwarf`, `gnome`, `kaldorei`, `queldorei`, `orc`, `troll`, `tauren`, `forsaken`; `-` clears it, with no word it shows it |
| `/au soul neutral` | clears every choice; type it again within 30 seconds to confirm |
| `/au soul trp3 on\|off` | reads traits from your own Total RP 3 profile (see below) |

Every change takes effect at once.

## Examples

```
/au soul archetype veteran
/au soul vengefulness 70
/au soul irony high
/au soul avoid family
/au soul voice quiet
```

A stoic, disillusioned veteran who has not forgotten an old wrong, jokes a lot, never talks about family, and thinks quietly.

## Total RP 3

Total RP 3 is a popular roleplay profile addon. **Azeroth Unspoken works fully without it.** If it is installed, the addon can read four things from it, each with its own switch. It never writes anything to Total RP 3.

| What | Default | How to turn it on or off | Reads |
|---|---|---|---|
| **Name from Total RP 3** | on | Settings > General, wizard | the first name and last name of **your own** profile, used in lines |
| **Traits from Total RP 3** | off | `/au soul trp3 on\|off`, the Soul page | the public personality traits of **your own** profile |
| **Read others' Total RP 3** | off | Settings > Privacy, wizard, `/au who trp3 on\|off` | race, class and personality traits of **other players'** public profiles |
| **Silent out of character** | on | Settings > Chat, `/au trp3 ooc on\|off` | whether **your own** status is *in character* or *out of character* |

### Your name: first, last or both

With *Name from Total RP 3* on and a first name in your profile, the addon names your character from the profile: by
default the first name and the last name together ("Uther Lightbringer"). The **First or last name** row of
**[[Settings|Settings#general]] > General**, or `/au name first|last|both`, picks the first name only, the last name only, or both. A
profile with no last name is always named by its first name; a profile with no first name falls back to your character's
name. The name is used before an emote: in the narrator box, in an emote proposed for `/say` or a group channel, and in
the `/au test` preview. On the real `/emote` channel the game itself writes your character's WoW name before the emote, and no addon can change it (Total RP 3 users see your RP name there, through Total RP 3).

### Your own traits

With **Traits from Total RP 3** on, a trait you did not choose by hand can come from your Total RP 3 profile. The order is always:

1. what **you chose** in Azeroth Unspoken;
2. your **Total RP 3** profile, if you allowed it;
3. a light hint from **game** data;
4. otherwise **neutral**.

So your own choices always win.

### Other players: consent first

Reading other players' profiles is a separate consent, **off by default**. When you turn it on:

- the addon reads **only** race, class and personality traits from other players' **public** Total RP 3 profiles, so the narrator can react to who is in front of you;
- it **never** reads notes, history, or other private or free-text fields;
- nothing it reads is saved;
- *Name from Total RP 3* must be on too.

Turn it on with `/au who trp3 on`, the **Read others' Total RP 3** row of **[[Settings|Settings#privacy]] > Privacy**, or the wizard. Turning it **on** takes two steps: a confirmation dialog shows the warning, and **Turn on** (or the same click or command again, after a couple of seconds) confirms. Turning it **off** is one step. While *Name from Total RP 3* is off, the row says *on, needs name*: it is on but does nothing yet. See also [[Interlocutor and Place|Interlocutor-and-Place]].

### Out of character: the narrator stays private

When your Total RP 3 status is **out of character** (OOC), your character is not speaking, so the addon does not
propose in-character lines for chat:

- the narrator still shows its lines in its box, **privately**, as in the private mode;
- nothing becomes a proposal, and nothing is sent by itself, even in automatic mode;
- a proposal that was waiting when you went OOC is **dropped**, not sent: the speak key, the button, `/au speak` and
  `/au copy` say why;
- the first time a line stays private for this reason, a message in the chat frame tells you.

Switch back to *in character* in Total RP 3 and proposals come back. This is **on by default**. Turn it off with
**Silent out of character** in **Settings > Chat**, or `/au trp3 ooc off`, if you want proposals whatever Total RP 3 says; `/au trp3` shows how it is set and what Total RP 3
says right now. It only ever keeps lines private, so it works even when *Name from Total RP 3* is off. Without Total
RP 3, or when Total RP 3 gives no clear status, nothing is held.

### How the addon talks to Total RP 3

The addon uses only Total RP 3's **public** player model (`AddOn_TotalRP3.Player`): your own profile through
`GetCurrentUser`, other players through `CreateFromUnit`, and plain questions to them (first name and last name, traits, custom race
and class, roleplay status). It does not use Total RP 3's internal functions. Every call is protected: if a Total RP 3
update renames or breaks something, the answer is simply "nothing", never an error and never a different field.
`/au debug full` shows each part as a capability: `integration:totalRP3`, `:traits`, `:status` and `:others`. An older
Total RP 3 without the last name is still used: `integration:totalRP3` then says *GetLastName missing: first name only*.

If Total RP 3 is missing, or changes in a way the addon does not understand, the integration simply switches itself off. `/au soul trp3` then says that Total RP 3 is not installed.

## What you will see

- In the Soul page: each trait with its value and source.
- In chat, after a command, a short confirmation such as *"Stoicism: 75 (high). Takes effect now."*
- In play: lines that sound more like your character over time. The effect is gentle by design.

![Illustrative mockup: the Soul](../design/mockups/png/profile.png)

*Illustrative mockup, not an in-game screenshot: traits from 0 to 100, the inner voice, the culture of origin and the topics to avoid. The pictures on this page still show the windows as they were before they became one window (they are redrawn in step UI-AC5).*

![Illustrative mockup: Neutral profile waiting for a second click](../design/mockups/png/profile-reset-armed.png)

*Illustrative mockup, not an in-game screenshot: Neutral profile clears every choice; the picture shows the old way of asking, a second click, now a dialog.*

![Illustrative mockup: the consent to read other players' Total RP 3](../design/mockups/png/consent-trp3-others.png)

*Illustrative mockup, not an in-game screenshot: reading other players' Total RP 3 profiles is a consent of its own.*

## Tips

- Start with an archetype, then adjust one or two sliders. Leave the traits you have no idea about unset: unknown is better than a guess.
- Use **topics to avoid** for anything you do not want in your roleplay. It is a hard rule, not a preference.
- If your character keeps quiet inside, set the inner voice to `quiet`, or to `off` to remove inner thoughts entirely.
