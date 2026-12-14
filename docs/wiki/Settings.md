# Settings Reference

Every setting of Azeroth Unspoken, its default value and where to change it.

## Where settings live

- **The Settings of the main window.** Open them with `/au options` (short form `/au settings`), with the **Settings** icon at the bottom of the side bar, from the right-click menu of the speak button, or with a key you bind. They have eight pages, one for each tab: **[General](#general)**, **[Appearance](#appearance)**, **[Narrator](#narrator)**, **[Chat](#chat)**, **[NPCs](#npcs)**, **[Emote wheel](#emote-wheel)**, **[Modules](#modules)** and **[Privacy](#privacy)**. On a page the settings are grouped in cards, each with its title. The credits are in a part of their own, [Info](#info).
- **The game's own options.** Under **Options > AddOns > Azeroth Unspoken** there are the same pages in one column, with a menu to choose the page and a button **Open the window**.
- **The other parts of the window.** The soul has its own page, the choices about people are in **Relationships > Options**, and each story is handled in **Journal > Stories**. They are on this page too, further down.
- **Commands.** Many settings also have a command. See the [[Commands Reference|Commands]].
- **The wizard.** The [[setup wizard|First-Run-Wizard]] sets the most important ones in one go.

**Per account or per character?** General settings (everything on this page unless noted) are shared by all characters on your account. Personality, memories, relationships, stories and the place of the windows belong to **each character**; the only exception is the optional **Share with the account** list of relationships (off by default), which keeps your choices about people in the account.

Changes take effect at once. There is no Save button.

### The controls

Each row is a name with its control beside it, or under it where there is no room:

- a **switch** for an on/off setting (it slides to the right when on, and the word *on* or *off* is written next to it);
- a row of **segments** for a choice among a few short words (the chosen one is filled and has a check); in a narrow card it becomes a menu;
- a **slider** with **-** and **+** for a number, with its value written beside it (the mouse wheel scrolls the page and never moves a slider);
- a **menu** when the choices are many or long: click it, then click the value you want. The longest ones (the emotes, the packs) have a field to type a few letters in;
- a **field** to type in (a spell, an emote, the name of a preset): press Enter.

The **consents** are switches that ask first: the first click shows the warning and the switch stays where it is, the words beside it say what it waits for (*off, read first*, then *off, confirm*), and a second click confirms. Turning one off is always one click.

### The main window

The journal, Relationships, the soul, the settings and Info are parts of **one window**. The side bar at its left has an icon for each part (point at it to read its name); the row at the top has the name of the part and the tabs of its pages. The title bar has the version, a **pause** button for the narrator and the close button.

- **Move it** by its title bar. **Resize it** from its bottom right corner: the pages follow the new width. It is always whole on the screen.
- Its place, its size and the page you saw last are kept **for each character**. **Reset window positions** in [Appearance](#appearance) puts it back to its first place and size.
- **Esc** closes it. So does the key of the part on screen, or `/au journal`, `/au relationships` or `/au soul` typed again while that part is on screen.

The setup guide, the NPC dialogue and the romance window are windows of their own. The NPC dialogue is the exception to Esc, because Esc also closes the game's own NPC windows (see [[NPC Dialogues|NPC-Dialogues]]).

![Illustrative mockup: the settings panel, unrolled](../design/mockups/png/settings.png)

*Illustrative mockup, not an in-game screenshot. The pictures on this page still show the settings as one long panel, before they became pages of the main window (they are redrawn in step UI-AC5).*

## General

### The addon

| Setting | Default | Row | Command | What it does |
|---|---|---|---|---|
| Addon on/off | on | **The addon speaks** | `/au on`, `/au off` | Off: no spontaneous lines, no NPC dialogues, stories stop. Commands still work. |
| Language | English (`en`) | **Language** | `/au language it` | Language of lines and interface, among the language folders ticked in the AddOns list. It changes at once (in combat, after the fight). While two languages are in memory a **Reload now** button appears in this card and frees the old one; it changes nothing else. See [[Languages]]. |
| | | **Reopen the setup guide** | `/au wizard` | Opens the [[setup wizard|First-Run-Wizard]] again. |

### Your character's name

| Setting | Default | Row | Command | What it does |
|---|---|---|---|---|
| Name from Total RP 3 | on | **Name from Total RP 3** | — | Uses your own RP profile's name (first name and last name) in lines. It reads only your profile, and only the name. Also in the wizard. |
| First or last name | both names | **First or last name** (first name, last name, both names) | `/au name first\|last\|both` | How the addon names your character before an emote: in the narrator box, in an emote proposed for a channel other than `/emote`, in the `/au test` preview. The name comes from your Total RP 3 profile (first name and last name) when *Name from Total RP 3* is on and the profile has a first name; otherwise from your character's name, whose first word is the first name and the rest the surname (on WoW Forever a name may be "Arthas" or "Arthas Menethil"). Without a surname every choice gives the first name. On the real `/emote` channel the game itself writes your character's WoW name before the emote, and no addon can change it (Total RP 3 users see your RP name there, through Total RP 3). |

### Stories

| Setting | Default | Row | Command | What it does |
|---|---|---|---|---|
| Stories at once | 2 | **Stories at once** (1 or 2) | `/au stories max <1\|2>` | How many [[personal stories|Story-Arcs]] can go on at the same time. Each story is started, paused or skipped in **Journal > Stories**. |

### What is loaded

Not a setting: how many lines there are in your language and from how many packs, and, if there are any, the folders of an earlier version that you can delete.

## Appearance

The look of the addon. Each change shows at once, without `/reload`.

### Colours and motion

| Setting | Default | Row | What it does |
|---|---|---|---|
| Theme | Nebula | **Theme** (three segments) | **Nebula** is dark, **Aurora** is light, **Accord** is dark teal and gold, as in the addon Azeroth Accord. All three keep the text readable (4.5:1 contrast). |
| Colour vision | Normal | **Colour vision** (three segments) | **Red-green** (deuteranopia, protanopia) and **Blue-yellow** (tritanopia) give success, warning and error other colours, in every theme, and put a shape before the words: a check, a triangle, a cross. The other colours stay. **Normal** changes nothing. |
| Fonts | Addon | **Fonts** (two segments) | **Addon**: the addon's own fonts (Outfit, JetBrains Mono, Orbitron for the window titles). **Game**: the game's fonts. If a font file cannot be read, the game's font is used for it anyway. |
| Neon effects | on | **Neon effects** | The glows and soft shadows of the windows and buttons. Off: a flat look. |
| Animations | on | **Animations** | Fades and short movements of the windows, the buttons and the narrator box. Off: everything changes at once. It replaces the narrator's older **Reduce motion** (that setting is no longer used; if you had it on, Animations started off). With Animations off the narrator box appears at once, with no time line. |

### Size and text

| Setting | Default | Row | What it does |
|---|---|---|---|
| Text size | Normal | **Text size** (Normal, Large, Largest) | The text of the main window: *Large* is 15% bigger, *Largest* 30%. The narrator box and the NPC dialogue have a text size of their own, in [Narrator](#narrator) and [NPCs](#npcs). |
| Window scale | 100% | **Window scale** (- / + by 10%) | 80–150%. Text and controls together, in the main window, the setup guide, the NPC dialogue, the romance window and the emote wheel. Open windows follow at once. A window is never larger than the screen: if yours has no room for the scale you chose, a line under the slider says how far it goes. |
| Names on the side bar | off | **Names on the side bar** | Writes the name of each part of the addon under its icon, at the left of the main window. |
| Window positions | first place | **Reset window positions** | The windows remember where you left them, per character. This button puts them all back, the NPC dialogue included, and the main window with its first size. |

## Narrator

How much the [[narrator|The-Narrator]] speaks, its box, the Bard, and what it comments on.

### How much it speaks

| Setting | Default | Row | Command | What it does |
|---|---|---|---|---|
| Intensity | 50 | **Intensity** (- / + by 10) | `/au intensity <0-100>` | How often the narrator speaks. 0 = silent for spontaneous events. |
| Style | Literary | **Style** (three segments) | `/au depth natural\|literary\|elevated` | Which style of line is preferred. |
| Time between lines | 45 s | **Time between lines** (15, 30, 45, 60, 90, 120, 180) | `/au cooldown <0-3600>` | The least time between two spontaneous lines. A death or a new level does not wait. |
| In combat | hold until combat ends | **In combat** | `/au combat show\|chat\|hold\|silent` | What a spontaneous line does during a fight. **Show**: as usual, in the box. **Chat frame only**: written in your chat window (visible only to you) and in the history, not in the box. **Hold until combat ends** (default): nothing on screen during the fight; the last three lines come after it, one after the other. **Silent**: no spontaneous line during any fight. In every setting a chat proposal waits for the end of the fight, the editor never opens in combat, and lines you ask for yourself (a command) are never held. See [[The Narrator and the Four Voices|The-Narrator#in-combat]]. |
| | | **Pause the narrator** (**Resume the narrator** while paused) | `/au pause` | For this session only. The same button is in the title bar of the window. |
| | | **Try the narrator** | `/au narrator` | Shows a sample line. |

See [[Intensity and Prose Depth|Intensity-and-Depth]] for how intensity, style and the time between lines work together.

### The box

| Setting | Default | Row | What it does |
|---|---|---|---|
| Narrator box on/off | on | **Show the box** | Off: lines appear in your chat window instead, visible only to you. Turning the box or the addon off takes the line on screen away at once. |
| Text duration | 8 s | **Text duration** (- / + by 1) | 2–30 s. The base time; the reading time of the line is added to it. |
| Reading speed | 14 characters/s | **Reading speed** | 8, 11, 14, 18 or 24 characters a second. Each line stays the text duration plus its length divided by this speed: slower = longer on screen. |
| Background opacity | 80% | **Background opacity** (- / + by 5%) | 55–100%. Only the box's background: the text always stays fully opaque, so it stays readable over bright scenes. |
| Text size | 14 | **Text size** (- / + by 1) | 12–28. The name of the voice, the buttons, the editor and the history follow it. |
| Voice mark | Bar | **Voice mark** (four segments) | How the box shows who is speaking. **Bar**: a line along the left edge. **Small**: a small square beside the name. **Large**: a large square beside the text. **Band**: a band as tall as the box. Each one is in the colour of the voice, with its icon. With Large and Band the text is a little narrower. |
| Position locked | no | **Position locked** | Locked: the box cannot be dragged. |
| Lines in the history | 30 | **Lines in the history** (- / + by 5) | 5–100. How many of the last lines the history keeps, in this session only. |
| History | | **History** | Opens the list of the last lines. Also `/au narrator history`. |
| Position | near the bottom centre | **Move the box back to the middle** | Drag the box to move it. `/au narrator reset` also resets it. The place is saved by the box's bottom-left corner, so a longer line makes the box grow upwards, never down over the action bars. |

![Illustrative mockup: the narrator box with text size 20](../design/mockups/png/narrator-large-font.png)

*Illustrative mockup, not an in-game screenshot: with a larger text size the top strip grows with the label.*

### Bard

| Setting | Default | Row | Command | What it does |
|---|---|---|---|---|
| Literary forms | Rare | **Literary forms** (three segments) | `/au literary never\|rare\|normal` | How often verses, songs, inscriptions and tales come, in the private narrator (never offered for chat by themselves; only the Bard's Share sends one) and never in combat. Rare: about one every 20-30 minutes at intensity 50. Normal: about twice as often. Never: none at all. See [[Literary Forms|Literary-Forms]]. |
| Bard | on | **The Bard's box** | `/au bard on\|off` | The songs, verses and tales your character remembers appear in the Bard's box, in its own colour. Off: in the inner voice. See [[Literary Forms|Literary-Forms#the-bard]]. |
| Share button | on | **Share button** | `/au bard share on\|off` | The Bard's box and the songbook offer **Share**, which sings the piece in chat line by line, only on your click. Off: no Share button. |
| Share on | /say | **Share on** (two segments) | `/au bard channel say\|emote` | The channel of a share. The first line is always an emote; on `/say` in the open world each verse needs a click. |

### What it comments on

| Setting | Default | Row | Command | What it does |
|---|---|---|---|---|
| Chance of a moment | per moment, see below | **Moment**, then **Its chance** (- / + by 5%) | `/au chance <event> <0-100>` | Choose a moment in the menu (a fight begins, a new zone, a quest is done...), then how often it brings a line. The menu has the common moments; `/au chance` lists every one, also those a phrase pack adds. |
| Lines before a repeat | 30 | **Lines before a repeat** (- / + by 5) | — | 5–200. How many other lines for the same moment pass before one may come back. |
| Spells left out | none | **Spell to leave out**, **Spells left out** | `/au ignore <spell>` | Type the name of a spell and press Enter: the narrator no longer comments on it. The menu below says how many are in the list; choose one to hear about it again. |

### Default event probabilities

These are the chances at the start, before intensity is applied. Intensity 50 keeps them as they are; lower intensity makes them smaller, higher intensity makes them bigger (up to double at 100). Important moments (death, coming back to life, a level, resurrecting someone) never get rarer than at 50. `/au chance` with no values lists the current ones.

| Event | When | Chance |
|---|---|---|
| `zone` | you enter a new zone | 40% |
| `battle` | a fight starts | 35% |
| `victory` | a fight of at least six seconds ends with a kill: yours or your pet's, or your target dead and not claimed by someone else (fleeing, an enemy that resets or Feign Death are not victories) | 30% |
| `lowhp` | your health gets low | 60% |
| `death` | you die | 85% |
| `rez` | you come back to life | 70% |
| `levelup` | you gain a level | 100% |
| `attack` | you cast an attack spell | 8% |
| `heal` | you cast a heal, or (warrior, rogue, hunter, mage) put a bandage on yourself; a line that speaks to the one you heal is said only when the heal goes to someone else, never on a potion or a heal on yourself | 15% |
| `buff` | you cast a buff; out of combat also a warrior's Battle Shout, a rogue's poison or sharpening stone, a hunter's aspect; a line that speaks to the one you buff is said only when the buff goes to someone else | 25% |
| `travel` | you cast a travel spell | 60% |
| `rezother` | you resurrect someone | 80% |
| `weather_change` | the weather changes and stays changed | 60% |
| `dawn`, `dusk` | the game passes from night to day, or from day to night | 50% |
| `subzone_enter` | you enter a new subzone | 30% |
| `landmark` | you enter a named place (an inn, a village, a graveyard...) | 50% |
| `quest_progress` | a quest step is finished, or a quest is ready to hand in | 35% |
| `quest_complete` | you hand in a quest | 75% |
| `reputation_change` | your standing with a faction goes up or down | 70% |
| `rest_enter` | you start resting (an inn, a city) | 55% |
| `journey` | a flight starts or ends | 70% |

Events added by phrase packs have their own default (30% if the pack sets none).

## Chat

### What may reach chat

| Setting | Default | Row | Command | What it does |
|---|---|---|---|---|
| Chat mode | Private narrator only | **Mode** (private, preview, confirm; automatic is listed but is turned on only in [Privacy](#privacy)) | `/au mode private\|preview\|confirm` | What may reach chat. Under the menu the page explains the mode you chose. |
| Default channel | automatic | **Default channel** | `/au channel <channel>` | Where proposals go. Automatic = `/say` for your character's words, `/emote` for the narrator's. To change the channel of the proposal that is waiting, choose it in the menu at the left of its bar, use the **Next channel** key or type `/au channel next`. |
| Proposal waits | 25 s | **Proposal waits** (25, 60, 120 s, until dismissed) | — | How long a proposal waits before it expires. The time stops while the mouse is over the narrator box and while you edit the proposal. *Until dismissed*: it waits until you send or discard it. |

The **Chat proposals** module is in [Modules](#modules): off, it is the same as private mode.

### The Speak button

| Setting | Default | Row | Command | What it does |
|---|---|---|---|---|
| Speak button | shown | **Show the button** | `/au button` | Shows or hides the speak button. |
| A click opens the editor | off | **A click opens the editor** | `/au button editor on\|off` | A click on the button opens a waiting proposal in the editor instead of sending it. The speak key still sends (see [[Chat Gateway]]). |

### With Total RP 3

| Setting | Default | Row | Command | What it does |
|---|---|---|---|---|
| Silent out of character | on | **Silent out of character** | `/au trp3 ooc on\|off` | While your Total RP 3 status says that you are out of character, nothing is proposed or sent to chat. Without Total RP 3 it changes nothing. |
| Emotes between asterisks | off | **Emotes between asterisks** | `/au trp3 markup on\|off` | An emote sent on `/say` or to a group is written `*like this*` instead of starting with your name. |

### Limits

| Setting | Default | Row | Range |
|---|---|---|---|
| Least time between two sends | 4 s | **Between two messages** | 1–60 s |
| Sends per minute, any channel | 6 | **Messages a minute** | 1–30 |
| Automatic sends per minute | 2 | **Automatic messages a minute** | 1–10 |

The game silences anyone who writes too fast; the default limits keep the addon far from that. One limit is fixed: a message is at most 255 bytes long, and a longer line is cut with "...".

See [[Chat Gateway]].

## NPCs

### NPC dialogue

| Setting | Default | Row | Command | What it does |
|---|---|---|---|---|
| Automatic offer | on | **Offer it by itself** | `/au talk offer on\|off` | The dialogue button appears by itself when you open a vendor, flight or training window, or talk to a known innkeeper. Off: the dialogue opens with its key or `/au talk`. |
| Text size | 13 | **Text size** (- / + by 1) | — | 12–24. The text of the [[NPC dialogue window|NPC-Dialogues]], its answers and buttons included, and of the romance window. |
| Background opacity | 92% | **Background opacity** (- / + by 5%) | — | 30–100%. The background of the NPC dialogue window. |
| Position locked | off | **Position locked** | — | The NPC dialogue cannot be dragged. **Reset window positions** in [Appearance](#appearance) puts it back in its first place. |

The dialogue window can be dragged, and follows the **Window scale** of [Appearance](#appearance). See [[NPC Dialogues|NPC-Dialogues]]. How NPCs see you, the favors and the nicknames are in [Relationships > Options](#relationships).

### Romance

Everything here needs the **Attraction axis**, the first row of the card (it is also in [Relationships > Options](#relationships)): with it off, *Active romance* is greyed out and says so. See [[Relationships|Relationships#romance]].

| Setting | Default | Row | Command | What it does |
|---|---|---|---|---|
| Attraction axis | off | **Attraction axis** | `/au relationships attraction on\|off` | Turns on the optional attraction axis. |
| Active romance | on | **Active romance** | `/au romance on\|off` | Romantic answers in the NPC dialogues and the romance window, with an NPC of the opposite sex you know well enough (an NPC of your own sex always declines, in their own words). |
| Tone | Courteous | **Tone** | `/au romance tone` | *Courteous*: words and glances. *Intimate*: closer moments that fade to black. *Explicit (18+)*: only with the 18+ consent and the separate 18+ pack; it reads as Intimate without the pack. Until the consent is on, the page says that *Explicit* needs it. |
| Explicit texts (18+) | off | **Explicit texts (18+)** | `/au romance adult` | A consent in two steps (the warning, then a second click after a couple of seconds). Kept for the whole account. Off in one click; the tone goes back to Intimate at most. |
| 18+ pack | — | **18+ pack** | — | Not a setting: says whether the optional pack is *not installed*, *installed* or *loaded*. The pack, `AzerothUnspoken_Romance18`, is a separate zip on the GitHub [Releases page](https://github.com/Finland6738/azeroth-unspoken/releases) from 0.3.4, never on CurseForge; it loads only with the 18+ consent on and the tone *Explicit*. Below it, a short note says that the pack exists for adults, is not distributed with the addon, and is described on the project's GitHub page (plain words, no link). |

## Emote wheel

The [[emote wheel|Emote-Wheel]]: hold its key, point at an emote, let go. Shared by the characters of your account; each
change counts the next time the wheel opens.

### Key and opening

| Setting | Default | Row | What it does |
|---|---|---|---|
| Key | none | **Key** | Says which key opens the wheel now. The wheel has no key until you choose one. Any key but the middle mouse button: the game's Key Bindings, *Emote wheel (hold, release to choose)*. |
| | | **Use the middle mouse button** | The first click says what the middle mouse button does now; a second click within ten seconds gives it to the wheel (never in combat). Also `/au wheel bind`. |
| | | **Free the middle mouse button** | The middle button no longer opens the wheel. Also `/au wheel unbind`. |
| How it works | Hold and release | **How it works** (Hold and release, Press, then choose) | *Hold and release*: keep the key down, point, let go. *Press, then choose*: one press opens the wheel and it stays; click an emote or press its number. See [[Emote Wheel|Emote-Wheel#press-then-choose]]. |
| Hold delay | 0 ms | **Hold before opening** (0 to 500 ms) | 0: the wheel opens on the press. Longer: a short click does nothing, only a held key opens it. |
| Cancel zone | 30 | **Cancel zone** (16 to 80) | The size of the circle in the centre where letting go plays nothing. |
| Emote names | on | **Emote names** | The name under each icon. |
| Sounds | on | **Sounds** | A tick when the lit slice changes and a sound when an emote is played. |

### Slices

| Setting | Default | Row | What it does |
|---|---|---|---|
| Number of slices | 8 | **Number of slices** (4 to 12) | How many emotes the wheel shows; a wheel with more slices is a little wider. |
| The emote of each slice (of the preset shown) | Wave, Dance, Bow, Cheer, Laugh, Train, Moo, Salute (then Thank, Kiss, Point, Roar) | **Slice to change**, **Its emote**, **Or type one**, **Default emotes in every slice** | Choose a slice, then its emote from the menu of the game's list, or type an emote's name or command and press Enter. Also `/au wheel set <slice> <emote>`. |

### Presets

A preset is a whole wheel with its own emote in every slice. There is one at the start, *Default*; up to 10. Also `/au wheel save`, `use`, `delete`, `presets`, and the key *Emote wheel: next preset*.

| Row | What it does |
|---|---|
| **Preset** | Chooses the preset the wheel shows. |
| **New preset** | Type a name and press Enter: a copy of the preset shown, which the wheel then shows. |
| **Delete this preset** | Asks for a second click. The default preset cannot be deleted. |

## Modules

Modules are big switches for whole features. All are on by default. Each one is a name and a switch with *on* or *off* written next to it.

| Module | Default | What it controls |
|---|---|---|
| **Personal** | on | spontaneous lines about you: fights, low health, death, coming back, levels, spells, quests, reputation, rest in an inn |
| **World** | on | spontaneous lines about the world: entering a zone, travelling, the weather, dawn and dusk, subzones and named places, flights |
| **NPC dialogues** | on | [[NPC dialogues|NPC-Dialogues]] |
| **Memory** | on | the [[journal and memories|Memory-and-Journal]] |
| **Emotions** | on | your character's [[mood|Character-Soul-and-Total-RP-3#emotions]]: events change it, time heals it, lines follow it. Off = the narrator as before, and the saved mood is cleared. Also `/au emotion on\|off` |
| **Relationships** | on | [[relationships|Relationships]] with NPCs and players |
| **Stories** | on | [[personal stories|Story-Arcs]] |
| **Chat proposals** | on | the [[Chat Gateway]]; off = private only |

### Module presets

A preset sets several modules at once. Choose one in the wizard. Changing a single module makes the preset "Custom". Presets do not change Chat proposals, Emotions or Total RP 3.

| Preset | Personal | World | NPC dialogues | Memory | Relationships | Stories |
|---|---|---|---|---|---|---|
| **Complete** (default) | on | on | on | on | on | on |
| **Personal RPG** | on | off | off | on | on | on |
| **Narrative world** | off | on | on | on | on | off |

### Packs of lines

| Setting | Default | Row | Command | What it does |
|---|---|---|---|---|
| Packs on/off | all on | **Pack**, then **In use** | `/au pack <id> on\|off` | Choose a pack of lines in the menu, then turn it on or off. A pack that is off has the word *off* beside its name. See [[Phrase Packs|Phrase-Packs]]. |

## Privacy

### What asks first

| Setting | Default | Row | Command | What it does |
|---|---|---|---|---|
| Automatic sending | off | **Automatic sending** (a confirmation dialog, then **Turn on**; or click again after a couple of seconds) | `/au mode auto` (twice, a few seconds apart) | Lets some lines go out by themselves, in your character's name, seen by everyone nearby. The row says *off, read first*, then *off, confirm*, then *on*. If the game client blocks an automatic send, nothing goes out by itself for the rest of the session: every line waits for you to confirm it, and the row says *on, held: confirm to send until /reload*. Choosing automatic sending again, or `/reload`, turns it back on. |
| Read others' Total RP 3 | off | **Read others' Total RP 3** | `/au who trp3 on\|off` | Reads race, class and traits from other players' public profiles. Turning it on asks for a confirmation (like automatic sending). Needs *Name from Total RP 3* ([General](#general)) on too: with that off the row says *on, needs name* and a line under it explains it. Also in the wizard. |

### On other pages

The other consents are beside what they are about: **Recognise nearby** and **Share with the account** in [Relationships > Options](#relationships), **Explicit texts (18+)** in [NPCs](#romance).

See [[Character Soul and Total RP 3|Character-Soul-and-Total-RP-3]] and [[Privacy and Data|Privacy-and-Data]].

## Info

Info is a part of the window of its own, the last icon of the side bar: about the addon, not a setting. It says who made it (Finland), thanks the NEBULA community and shows its logo (the dark art with the dark themes, the light art with Aurora), states the licence and that the addon is fan-made and not affiliated with or endorsed by Blizzard Entertainment, and has one box with the only link the addon carries, Ko-fi. The game cannot open a web page, so click the box (its text is selected) and press **Ctrl+C**; the box cannot be edited. `/au about` opens the window on this part and `/au about chat` prints the same in the chat. See [[About and Credits|About]].

## Soul (per character)

| Setting | Default | Where |
|---|---|---|
| Archetype | Neutral | the **Soul** part of the window, `/au soul archetype <id>` |
| Traits, inner voice, culture of origin | none chosen | Soul, `/au soul <trait> <0-100>`, `/au soul culture <culture>` |
| Topics to avoid | none | Soul, `/au soul avoid <topic>` |
| Traits from Total RP 3 | off | the switch at the bottom of Soul, `/au soul trp3 on\|off`. Uses your own profile's public personality traits where you made no choice. |

`/au soul` opens it. See [[Character Soul and Total RP 3|Character-Soul-and-Total-RP-3]].

## Journal (per character)

`/au journal` opens it. It has no switches besides the Memory module; you manage the memories themselves. See [[Memory and Journal|Memory-and-Journal]].

## Relationships

These rows are in **Relationships > Options**, in four cards: **NPCs**, **Players**, **What the narrator tells** and **Asked first**.

**NPCs**

| Setting | Default | Command | What it does |
|---|---|---|---|
| Automatic NPCs | on | — | Works out your standing with NPCs by itself. |
| Favors | on | — | NPCs at Friend or above may ask a small favor the game can check by itself (come back, buy from them, rest at their inn, visit a zone); it completes on its own. Off: no new favors. |
| Nicknames | on | — | NPCs at Close friend or above give your character a nickname, which their lines use. Off: no new nicknames, and the lines stop using them. |
| Attraction axis | off | `/au relationships attraction on\|off` | Turns on the optional attraction axis. Also in [NPCs](#romance). |
| Eternal grudge | on | — | A named NPC you attacked first stays Hated for ever. Off: the grudge holds about half a year after the last attack, then they may come round, very slowly. Narration only. |

**Players**

| Setting | Default | Command | What it does |
|---|---|---|---|
| Suggest people | on | — | Suggests players you meet. It does not add them. |
| Register by itself | off | `/au relationships auto on\|off` | Adds the players you meet without asking. |
| Recognise on target | off | — | Lets the narrator also recognise a known player when you target them (joining your group or an interaction already do). |
| Tell namesakes apart | on | `/au relationships guid on\|off` | For people in your list the addon keeps the code the game gives each character (never shown, exported or sent) to ask you whether a known name is a new character or a known person has a new name. It never changes anything by itself, and stops for the session if codes change too often. Off stops reading and keeping it. |

**What the narrator tells**

| Setting | Default | Command | What it does |
|---|---|---|---|
| Level notices | on | — | A short private line when an NPC moves to another level. Rare, never in combat, never in chat. |
| Promise notices | on | — | A short private line when an NPC reminds you of a quest you promised, is relieved by a late one, or remembers an oath you broke. Rare, never in combat, never in chat. The promises are kept either way. |
| Town notices | on | — | A short private line when word of you has reached a newcomer in a town, when a town gives you an honorary title (Friend of Goldshire), or when an NPC notices you grew close to their rival. Rare, never in combat, never in chat. The word and the titles are kept either way. |
| Hostility notices | on | — | A short private line after a fight you started with an NPC (a grudge, a kill, a betrayal seen, guest-right broken) and when you come back to your hearth's town after a long journey. Never in combat, never in chat. |
| Companion pet | on | — | Your hunter's or warlock's pet: a bond that grows with the hours together, a private thought when you call or dismiss it or its mood changes, and grief if it falls. Off, the bond is still counted. Narration only. |
| Letters | on | — | An NPC you are close to and have not met for weeks may write you a letter: it waits in the journal and is announced at login. Never game mail, never chat. |

**Asked first**

| Setting | Default | Command | What it does |
|---|---|---|---|
| Share with the account | off | `/au relationships share on\|off` | Keeps your choices about people in the account and shares them between your characters. Turning it on shows a warning in a confirmation dialog (privacy, role play) and needs a second step; turning it off deletes nothing. |
| Recognise nearby | off | `/au relationships proximity on\|off` | When their name appears near you, or the mouse passes over them, the narrator can recognise a player already in your list (and suggest people with a Total RP 3 profile if you allowed reading them). Turning it on asks for a confirmation. This session only: nothing is saved and no one is added. |

`/au relationships` opens them. See [[Relationships]].

## Single stories (per character)

| Setting | Default | Where |
|---|---|---|
| Single stories on/off | all on | `/au stories enable\|disable <story>`, **Journal > Stories** |

## Resetting settings

There is no single "reset all settings" button. To start over:

- **Back to safe chat:** `/au mode private`.
- **One value:** set it again with its command or its row (the defaults are on this page).
- **Everything, for all characters:** log out, delete `AzerothUnspokenDB.lua` from the account's saved-data folder, and log in again. The wizard opens again. See [[Privacy and Data|Privacy-and-Data]] and [[Troubleshooting]].
