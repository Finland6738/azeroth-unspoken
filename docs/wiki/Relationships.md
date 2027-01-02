# Relationships

Azeroth Unspoken remembers **how your character stands with people**: the innkeeper who always has a room for you, the merchant you trade with, the companions you choose to remember. The narrator's tone follows the bond, from formal with a stranger to intimate with a close friend.

## What it is

Each relationship has several **independent axes**. Together they give a **label** (what the person is to you) and an overall **disposition** (how warm the bond is).

### The axes

| Axis | Range | Meaning |
|---|---|---|
| **Familiarity** | 0 to 100 | how well you know each other |
| **Trust** | -100 to 100 | whether you rely on them |
| **Respect** | -100 to 100 | how highly you rate them |
| **Affection** | -100 to 100 | how much you like them |
| **Fear** | 0 to 100 | how much they frighten you |
| **Loyalty** | -100 to 100 | how bound you feel to them |
| **Attraction** (optional, off) | 0 to 100 | romantic interest; only if you turn it on (see [Romance](#romance)) |

### Labels

The label is worked out from the axes. The first one that fits, from the top, wins:

| Label | Roughly when |
|---|---|
| **beloved** | high affection and attraction, some trust (needs the attraction axis) |
| **enemy** | very low affection |
| **comrade in arms** | high trust and loyalty, well known |
| **respected rival** | low trust but high respect |
| **feared one** | high fear |
| **friend** | trust, affection and familiarity all good |
| **disliked** | low affection |
| **distrusted** | low trust |
| **indifferent** | known, but every feeling close to zero |
| **acquaintance** | known a little |
| **stranger** | everyone else |

You can always **choose a label yourself**, or write your own words. Your choice comes first.

There is one label the addon never gives by itself: **ally**, for someone who stands on your side for a cause, without the long familiarity of a comrade in arms. Only you can choose it (it is in the **Label** menu), so nobody you already have changes label because of it.

### Disposition

From worst to best: **Hated**, **Hostile**, **Unfriendly**, **Suspicious**, **Neutral**, **Acquaintance**, **Friend**, **Close friend**, **Deep bond**.

These are also the **levels** of a bond: Hated is level 1, Deep bond level 9. The panel of an NPC shows the level and how far it is to the next one (for example *Level 7 of 9: Friend. Next: Close friend (40%).*).

## NPCs: automatic

Bonds with NPCs grow **by themselves** from what you actually do together:

- talking to them;
- taking and handing in quests (and keeping or breaking the word you gave: see [Your word](#your-word-promises-and-oaths));
- buying, selling and repairing at a merchant (they warm the merchant to you, but the visit is one encounter however
  many things you sell);
- flights, inns and training (a banker adds nothing).

Quests handed in or taken one after another with the same NPC all count. Growth slows down with repetition and has daily limits, so a hundred clicks on a vendor do not make you best friends. The day of those limits is your **local** day: they start again at your midnight. If you do not see an NPC for a couple of weeks, familiarity slowly fades, never below a small floor, and never by more than a month's worth in one go (so a computer clock set wrongly far ahead cannot wipe your bonds).

All of this is **narration only**: an NPC never behaves differently in the game because of a relationship. What changes is what the narrator, the dialogue window and the journal say.

### Each NPC warms up at its own pace

Some people open up quickly, others take their time. The addon gives each NPC a **temperament**:

- **by what they do**: an innkeeper warms up quickly; a guard slowly; a leader of a capital more slowly still;
- **by their character**, when it is known (from the addon's own list of NPCs, or what you chose under **How you see them**): a cheerful one faster, a gruff blacksmith or a stoic one slower;
- **by their people**: the long-lived peoples (night elves, draenei, and to a lesser degree blood elves and dwarves) are **slower to warm and slower to forget**, both ways. Their familiarity starts to fade later and fades more slowly.

The temperament multiplies every gain and the daily limits too, so a quick NPC really does get there sooner. The panel of an NPC says it in words, for example *Warms up quickly, forgets at an even pace (innkeeper, cheerful).*

### The first meeting

When you meet an NPC for the first time, the addon keeps the **circumstances**: the time of day, the weather if the game says it, the zone and your level then. The panel of the NPC shows them (*First met: 2026-11-01, at night, in the rain, in Elwynn Forest, you were level 7.*), and now and then your character may remember them when you meet that NPC again: the first meeting by night, the rain of that day, how much of a novice you were. NPCs you met before this version show only the date of the first record.

### When a bond changes level

When an NPC moves to another level through something you did together, the narrator says so in a short **private** line, for example *Something has eased between you and Innkeeper Farley (once Acquaintance, now Friend).* It is rare on purpose:

- never during a fight: the line waits until the fight is over;
- at most a few times in a session, and the same NPC is not announced again for most of a day;
- never when the narrator is silent (intensity 0, paused, or the narrator box off), and never in chat;
- never for a change you made yourself with the sliders.

Reaching a level worth remembering (**Friend**, **Close friend**, **Deep bond**, or falling to **Hostile** or **Hated**) also leaves a line in the [[journal|Memory-and-Journal]], once per NPC and level, with no names: *A bond grows: Close friend (Goldshire)*. Turn the narrator lines off with **Level notices** in **Relationships > Options**.

### Romance

Only if you turn on the **Attraction axis** (off by default). Romance is possible only with an NPC of the **opposite sex** to your character, and only with **humanoid** NPCs (the game says both when you talk to them). This is fixed: there is no setting to change it. With **Active romance** on, an NPC of your own sex can still be offered a romantic answer, and always declines it (see below).

- Attraction grows **slowly**, and only from good moments with an NPC who is already at least a **Friend**: talking, quests, the inn, training, the addon's own little conversations. Buying, selling, repairs and flights never count.
- A little each day at most; the NPC's temperament counts here too. Reaching the top takes weeks of play with the same NPC.
- When attraction is high and the bond is **beloved**, your character makes a **private vow**, once per NPC: a quiet line in the narrator, for you only (never during a fight, never in chat), and a permanent line in the [[journal|Memory-and-Journal]] with no name: *A quiet vow, spoken to no one aloud (Goldshire)*. The panel of the NPC then says *You made a private vow to them.*
- Now and then, rarely, your character's inner voice notices the attraction, or remembers the vow.

Nothing changes in the game: the NPC does not behave differently. Moving the attraction slider yourself does not make the vow by itself: only something you do with the NPC can.

#### Active romance

With the **Attraction axis** on, you can lead a romance yourself (setting **Active romance**, on by default, in **Settings > NPCs**; see [[Settings|Settings#romance]]). It is private and narration only: nothing goes to chat, and the NPC does not behave differently in the game.

- **Romantic answers.** In the [[NPC dialogues|NPC-Dialogues]], with an NPC of the opposite sex you know at least a little, one extra answer may appear after the usual ones (two, once you are courting), marked by a heart and a colour of their own. The usual answers always stay. At most one per conversation, and not again with the same NPC for a few hours.
- **The answer.** The NPC may **welcome** it, stay **cold**, or **refuse** gently: their temperament, your character's soul, race and class, how well you know each other, the place, the hour and your mood all count, and a little chance. A refusal costs a point of attraction and some quiet, never the friendship; three in a row and they ask for some room.
- **The stages.** *Interest*, then *Courtship* (from Friend), then a **declaration**, and the **vow** at the top. The big moments open a small **romance window** of their own (a heart, the word *Romance* and the NPC's name, the label *addon ambient dialogue*): *Speak your heart* or *Not yet*, a **date** chosen among a few options that fit the place and the hour, *Make the vow*. It opens only when you click a moment's answer or type `/au romance` with the NPC targeted. Esc, the **x**, a fight or a loading screen close it as *Not now*, at no cost.
- **Your own sex.** With a humanoid NPC of your character's own sex, the same first romantic answer appears, and the NPC **always declines** it, in their own words: clearly, kindly, without modern labels, a woman not drawn to women, a man not drawn to men. How they say it follows how well you know each other (brief from an acquaintance, warm from a friend, tender from a close friend) and their temperament and trade; some, whose people the addon knows, add that they hope for children of their own, or speak of their people's need (never the Forsaken, who give other reasons). Attraction never moves and no romance ever starts. After each no they want some quiet (about 20 hours); a generic NPC (a guard) can be a man or a woman with the same record, and the quiet after such a no never touches your romance with the other one. From the **third** time you ask the same NPC, the answer is firmer and they trust you a little less, though never below Acquaintance. This never concerns other players.
- **A refusal is not interest.** A romantic answer the NPC refuses, or meets coldly, does not count as *Interest*: the stage comes only when attraction grows. A **date** that goes coldly can be asked again only after about 20 hours, like one refused.
- **One beloved.** The declaration makes them your beloved; nobody else is offered one. After the vow, flirting with someone else may reach your beloved (surely in the same town, perhaps elsewhere): they greet you a little colder for some days, and a date mends it sooner.
- **Ending it.** Only you can end it: **End the romance** in your beloved's panel (it asks first), or `/au romance end` twice within 30 seconds. The vow, if made, stays in your journal; you can court again after 30 days.
- **The tone.** *Courteous* by default; *Intimate* moments fade to black. *Explicit* exists only behind a two-step 18+ consent, off by default, and only with a separate optional pack, `AzerothUnspoken_Romance18`. That pack is **never on CurseForge**: from 0.3.4 it is a zip of its own, `AzerothUnspoken_Romance18-<version>.zip`, on the [Releases page](https://github.com/Finland6738/azeroth-unspoken/releases) on GitHub, unzipped into `AddOns` like the other folders. It holds a few samples, mature and never graphic, and stays silent until the consent is on and the tone is *Explicit*; turning the consent off silences it at once. Authors can write their own texts for it: see its `README.md`.

The journal keeps the declaration, the first date, a jealousy, an ending and a first refusal, with no names. The romantic answers are about forty-five gestures and words (a look, a compliment, a small gift found on the road, a walk, an invitation, a few of them by the NPC's trade); the NPC answers in the voice of their temperament or trade, the romance window tells each moment in a few sentences (the NPC's quoted words in the NPC's colour), and now and then a private thought follows. Every line exists in Italian and English, Courteous or Intimate. The saved relationships are version 13: an older version of the addon reads them but does not change them.

**Who is never courted.** Children are never part of a romance: not by the romantic answers, not by the slow attraction of the axis, never with a vow. The addon leaves out an NPC on its list (a few children, by number), one the addon's own register marks, and any NPC whose name has a word such as *Orphan*, *Child*, *Boy*, *Girl* or *Lil* (in Italian *Orfano*, *Bambina*...). An NPC left out by mistake only misses romance. A role you give an NPC by hand with `/au talk role` opens the NPC dialogue, but never the romantic answers: those need a role the game itself showed. If an older version let attraction grow with such an NPC, it is cleared when you log in.

### Your word: promises and oaths

Taking a quest from an NPC is **a promise to them**. The addon remembers which quest you promised to whom, and when: nothing else (never the quest's title or text).

Only the NPC whose quest window showed that quest gets the promise. A quest you declined does not tie that NPC to the
next quest you take from a wanted poster, an object or your group.

- **Abandon it** and that NPC trusts you a little less. Handing it in to someone else still counts as keeping your word.
- **Leave it open a long time** (a week) and, when you next meet the NPC who gave it, they may remind you they are still waiting: *Marshal Dughan has waited 10 days for the task you took on, and has not forgotten it.* Not again for most of a day, and not when you are bringing it back finished.
- **Come back late** (after a week) and hand it in to the one who gave it, and they are relieved: *Relief on the face of Marshal Dughan: 9 days late, but your word held.*

With an NPC who is already your **Friend** or more, a promise is **an oath**. Keeping it earns a little more trust and loyalty. **Breaking it** costs far more: the bond usually drops a level, a line goes to the [[journal|Memory-and-Journal]] with no name (*An oath broken (Elwynn Forest)*), and you carry an **oathbreaker** mark:

- **that NPC remembers** for a long time (about eight months, fading little by little; the long-lived peoples remember even longer). They say so the first time you meet them in a session, and they trust you more slowly while the mark lasts;
- **their town or city remembers** too, for about three months: the first NPC you meet there in a session may let you know the word got there first, and the people there trust you a little more slowly.

All of this is narration: an NPC never refuses you a quest or behaves differently in the game. The lines are **private**, rare (a few a session), never in a fight and never in chat. Turn them off with **Promise notices** in **Relationships > Options**; the promises and marks are still kept. The panel of an NPC shows your word: *Your word: 2 open, the oldest for 12 days (1 sworn as an oath).* and *Remembers the oath you broke (90% of it left).*

### Favors

An NPC who is already your **Friend** or more, and whose name the addon knows, may now and then ask you **a small favor** when you meet them. Only favors the game can check by itself:

- **Come back tomorrow**: meet them again, from the next day on.
- **Buy from me** (merchants): buy something from them on a later visit.
- **Rest at my inn** (innkeepers): spend a night resting in their town, that is, log in or start resting there some hours later.
- **Go and see a zone**: a zone on the same continent, right for your level. Entering it is noted (*So this is the place Elsa wanted you to see: Duskwood.*); the next time you meet them, the favor is done.

A favor **completes by itself**: the NPC trusts you a little more and grows a little fonder, a line goes to the [[journal|Memory-and-Journal]] with no name (*A favor done for a friend (Goldshire)*), and the private narrator says it. Each NPC asks **one favor at a time**, with a few days to do it; a favor not done in time simply lapses, without a word and **without a cost**. A few a session at most, never more than three open at once, and the same NPC waits some days before asking again. A favor is asked only when the narrator can say it (never in a fight, never with the narrator silent). The panel of the NPC shows it: *A favor asked: go to Duskwood, then tell them of it (5 days left).* and *Favors done for them: 3.* Turn favors off with **Favors** in **Relationships > Options**.

### Nicknames

An NPC who is your **Close friend** or more, and whose name the addon knows, gives your character **a nickname** once: *Hilda calls you "Anvil" now. It seems to have stuck.* The nickname comes from short curated lists: first for your **deeds** with them (many quests handed to them, several favors done, a long road together), otherwise for your **class** and **race**, or one anyone could earn. In Italian it takes the form for your character's sex.

The NPC keeps it and **uses it in their lines**: when you open their dialogue window, they may greet you by it (*Ah, Anvil! Your corner by the fire is free, as if it knew.*), and your inner voice may think of it now and then. The journal remembers the moment (*A nickname: Anvil (Goldshire)*) and the panel of the NPC shows it (*Calls you "Anvil".*). Turn nicknames off with **Nicknames** in **Relationships > Options**: they are no longer given, and the lines stop using them (the ones already given are kept).

All of this is narration: an NPC never behaves differently in the game, and nothing goes to chat.
### Local reputation: word gets around, honorary titles, rivals

Every NPC belongs to **a town**: the place where you meet them. In the countryside that is the village or spot the game names under the minimap (Goldshire, Sentinel Hill...; an inn counts as its village), and in a capital it is the whole city. Out in the open, and inside dungeons, there is no town.

- **Word gets around.** A share of what you do with one NPC (about a quarter of it) reaches the others of the same town, good and bad alike: hand in quests to the marshal and the smith greets you a little warmer the next time; break your word to someone and the whole village hears of it. An NPC you meet there for the first time has heard all of it, so a newcomer may greet you as someone already known (*Remy has heard of you before you say a word: the talk in Goldshire has been kind.*) or with caution. The word has a limit, so it can open a door but never makes a friend on its own, and the NPC who caused it does not hear it twice.
- **Honorary titles**, in the spirit of the thanes of old tales. With enough esteem in a town (the bonds with its people and the quests you handed in there) and at least three NPCs who know you, you become **Friend of Goldshire**, and later **Champion of Goldshire**. The private narrator tells you once (*In Goldshire, people have begun to call you Friend of Goldshire.*), the [[journal|Memory-and-Journal]] keeps it for good, and the narrator may use the title when you are there. A title fades only if the esteem falls well below what earned it. A town that remembers **an oath you broke** there withholds your title, and gives no new one, until the memory fades.
- **Rivals.** A few NPCs are rivals by nature (two innkeepers who compete for the same travellers, the two forges of Goldshire). Become a **Friend** of one, and the other notices the next time you meet: a little less warmth, and a jealous or ironic private line (*A cooler welcome from Innkeeper Allison: word is you favour Innkeeper Farley these days.*). Once for each rival.

It is all narration: no NPC changes what it does in the game, and a title is a name the narrator uses, nothing more. The lines are **private**, rare (a few a session, one per meeting), never in a fight and never in chat. Turn them off with **Town notices** in **Relationships > Options**; the word and the titles are still kept. The panel of an NPC shows their town, the word of you there, your title there and their rivals: *Their town: Goldshire, where word of you is good (9). There you are Friend of Goldshire. Rival of: Corina Steele.* The [export](#commands) lists your towns too.

### Hostility: grudges, betrayal, witnesses and guest-right

Raising a hand against an NPC is remembered. The addon notices when **you strike first** in a fight (you start swinging, or cast at someone who was not fighting you) and looks at who your target was **before** the fight:

- **A named NPC remembers you.** Named means an elite or rare NPC, the boss of one of your quests, someone you already know, or one of the addon's curated NPCs. They drop to **Hated** and keep a grudge. With **Eternal grudge** on (the default) no meeting, quest or kind word ever lifts them out of it; turn it off and, after about half a year, they may come round, very slowly. Ordinary NPCs and wolves are never recorded one by one.
- **A kill** by your hand or your pet's is remembered too: *Rel fell by your hand. Whatever comes back, it remembers.*
- **Witnesses.** Friendly NPCs near you whose nameplates are shown are the witnesses. Someone you already know thinks less of you; and only when someone saw it does the **word reach their town** (see the local reputation above), so the other NPCs there hear of it the next time you meet. Friendly nameplates are off by default in the game: with them off, nobody is known to have seen.
- **Your own faction: betrayal.** Attacking an NPC of your own faction (or one friendly to you), when someone saw it, leaves the town wary of you for about a month: the trust anyone there can gain is slower while it fades.
- **The other faction: the city remembers.** Attacking an NPC of the other faction in one of its towns or cities makes the whole place remember you as a foe for a few months, not guard by guard.
- **Guest-right.** The innkeeper who binds your hearthstone is **home**. Attacking them, or anyone inside their inn, is the gravest betrayal: the whole town knows without witnesses, the town stays cold to you for months, and the [[journal|Memory-and-Journal]] keeps *Guest-right broken* for good.
- **Coming home.** Back in your hearth's town after five days or more away, a short private line welcomes you, or tells you the hearth is cold if you broke guest-right there.

Monsters that were already hostile do not count here (they can become a **nemesis**, below). The fight is read **without a combat log** (Forever gives addons none), from the game's ordinary signals (who struck first, who you were fighting, who died): this reading is **not yet confirmed in the real client**. When the game does not say something, the addon stays silent rather than guess. The notices are private (a few a session, after the fight, never in chat); turn them off with **Hostility notices**. The panel of an NPC shows the grudge (*Holds a grudge: you attacked them 3 days ago (2 times). The grudge is for ever.*) and marks the keeper of your hearth.

### Nemesis: the foe that brought you down

Some foes are not forgotten. When an **elite or rare** NPC kills your character in the open world (not in a dungeon or a raid, where elites are many), it becomes your **nemesis**: a [[story|Story-Arcs]] of its own, *The Shadow of Grimtusk*, under **Nemeses** in the journal's Stories page.

- **Meeting it again** (targeting it, or it attacking you) brings a short line from the narrator or your inner voice, at most once every half hour for each nemesis.
- **Each further death** by its hand deepens the story: *the mark*, then *the long shadow*, then *the feud*.
- **Its fall by your hand** (or your pet's, or with you alone on it) closes the story from any point: a closing line, its page in the journal and a permanent memory. A **song of that fall** goes into your [[songbook|Literary-Forms]] (with the verses pack installed), and a private notice gives its title. Someone else's kill does not count.
- At most **three nemeses** at a time, with their own slots (the other stories keep theirs). A fourth waits as a story that can begin: suspend or skip one to make room.

Nothing changes in the game: the nemesis fights as it always did. Who killed you is read **without a combat log**, from who was attacking you in the last seconds (when only one was, or when it was your target): this reading is **not yet confirmed in the real client**, and when the game does not say, no nemesis is made. Everything is private, never in chat. Don't want nemeses? `/au stories disable nemesis` (and `enable` to bring them back), or skip a single one in the Stories page. A character who avoids the topic of death has none.

### Your companion pet

A hunter's beast or a warlock's demon is more than a spell: the addon keeps a **bond** with each pet you have, by its name and its kind. **Renaming** a pet while it is out keeps its bond; a new animal of another kind with an old pet's name starts a bond of its own.

- The bond **grows with the hours the pet spends out with you**, fighting or not (the hours are counted after each fight and when you log out or reload): *a new companion*, then *a familiar presence* (about 2 hours), *a trusted companion* (about 12) and *a bond beyond words* (about 40). Each step brings a line of your inner voice; the last two are written in the [[journal|Memory-and-Journal]].
- **Calling** it and **dismissing** it bring a short thought now and then (at most once in twenty minutes for each pet; never when the pet is simply there as you log in, or on a flight path).
- A hunter's pet has a **mood** (happy, content, unhappy): when it changes, your character may notice. A demon has none.

Nothing changes in the game: the pet behaves as always. Turn the lines off with **Companion pet** (the bond is still counted). The pet is read from the game's ordinary signals (its arrival and departure, its name and its happiness): this reading is **not yet confirmed in the real client**.

### Grief

The narrator **mourns once** for each loss, with a line of your inner voice, a page in the [[journal|Memory-and-Journal]] and, with the verses pack installed, a **lament** in your [[songbook|Literary-Forms]] (a private notice gives its title). A grief that comes in a fight waits for the fight to end.

- **Your pet dies.** Once for each death; a pet you bring back can be mourned again another time. A pet that was already dead when you logged in is not mourned.
- **An NPC you were close to** (Friend or above, never one you attacked, and never one who dies in your own fight with them) is found dead: you target them while they lie dead, or they die while you are looking at them. Not again for a month for the same NPC, at most three a session. The journal page is kept for good.
- **A group member dies** beside you (in a party or a raid, in the open world, a dungeon or a raid; not in a battleground or an arena): one lament for each loss, at most one every five minutes (a wipe is one lament), not again for the same person for a quarter of an hour. The line may say their name, and if they are in your list it follows how you stand with them; the journal page only says *a companion of the road* and keeps **no name**. A hidden identity, a feigned death or a death the game does not confirm is never mourned.

These deaths are read **without a combat log**, from the game's death signal and the group's list: this reading is **not yet confirmed in the real client** (nor tried with two players in a group). A character who avoids the topic of death hears none of these lines.

### Letters

When you log in after a long time away from someone you are **close to** (Close friend or above, not met for three weeks or more, never someone you attacked), they may **write you a letter**: it waits in the [[journal|Memory-and-Journal]], with a private notice (none if you are in a fight or watching a film or cinematic at that moment: the letter is in the journal all the same). An innkeeper, a merchant, a trainer, a guard or a quest giver writes as one; anyone else as a friend; each has five letters to choose from. At most one letter a login and one a week, and the same person writes again only after two months. Letters are **never** game mail and never go to chat. Turn them off with **Letters**.

### What NPCs and your character say about all this

The moments above have their own lines, in English and in Italian, and they change with **who the NPC is** (a guard, an innkeeper, a merchant, a trainer, someone who gives quests) and **how you stand** with them:

- when you meet an NPC you know, your character's **inner voice** may remember how it began (at dawn, in the fog, back when you were a novice and this trainer watched your feet), think of a romance it would never say aloud, of a promise still open or an oath broken, of the nickname they gave you, of the title the town gave you or of a rival who noticed. These thoughts are for you only: they never become a chat proposal;
- when you open their **dialogue window**, an NPC may greet you by your nickname, as someone the town speaks well of, coldly after a broken oath, or warily if bad word of you got there first;
- the private notices (a level changed, a promise, a favor, a nickname, the word, a title, a rival) have **three wordings** each, which take turns.

## Players: your choice

**No player joins your list without an action of yours.** The addon may **suggest** people you meet:

- members of your group;
- someone you traded with;
- people with a Total RP 3 profile nearby;
- someone you replied to in a whisper (only the name is used, never the text).

Suggestions last for this session only. Add someone with **+** in the *People met* page or with `/au relationships add <name>`, or dismiss them.

An option to register players by themselves exists (**Register by itself**), but it is **off** by default.

### What you chose, and what the addon observed

Each player in your list has **two parts** that never mix:

- **What you chose**: the axes you set, the label, the **feelings**, your note, your tags and how you see them. **Only you change these.** The addon never edits them on its own, not even to "correct" a number after a long adventure together.
- **What the addon observed**: how many times you met, of which kind, when you last met, and the last five facts (kind, place and date). It only counts meetings with people **already in your list**: a stranger who duels you or waves at you leaves no trace, and is never added.

What it counts, for a player in your list:

| Kind | When |
|---|---|
| **group** | they join your group |
| **trade** | they open a trade with you |
| **duel** | they challenge you |
| **invite** | they invite you to a group |
| **emote** | they use an emote aimed at you |
| **private reply** | you reply to their whisper (only their name is read) |
| **target** | you target them |
| **fought together** | a fight in a group with them (a shared experience: it does not count as an encounter) |

The same kind of meeting with the same person within ten minutes is **one** encounter, so a wave every second does not run up the count. The **Encounters** column of the list shows the number, the panel of the person shows the kinds, and **Export** includes both. **No chat, whisper or emote text is ever stored**: a fact is only a kind, a place and a time.

## Feelings in words

Besides the axes you can say **how you feel** about a person, in words: **trust**, **liking**, **wariness**, **fear**, **resentment** or **gratitude** (up to two). A feeling shapes the lines the narrator writes for them. It does **not** move the axes or change the label by itself: it is your word, nothing more. If you want the axes to follow, press **Typical axes**: it raises the axes to the usual level for the first feeling (it never lowers a stronger value you set), and you can adjust the sliders afterwards.

| Feeling | Typical axes it offers |
|---|---|
| trust | trust up |
| liking | affection and trust up |
| wariness | trust down |
| fear | fear up |
| resentment | affection and trust down |
| gratitude | affection, loyalty and respect up |

Warm lines are **never** used for someone you feel wariness, fear or resentment for, whatever their label says.

## Recognising a person you know

When a player from your list joins your group, challenges you, invites you or uses an emote at you, the narrator may say something about them: a line for what you feel, for how long it has been, for the place where you last met, or for a fight you shared. It happens **at most once per person per session**, in the **private** narrator (never in chat), and silence is always possible: the narrator's usual budget and chance still apply, and the meeting is recorded either way. By default it does **not** happen when you simply target someone; turn on **Recognise on target** if you want that.

## People who are only nearby (optional, off by default)

Walking past someone is not meeting them, so by default the addon ignores nameplates and the mouseover. If you turn on **Recognise nearby** (**Relationships > Options**, or `/au relationships proximity on`), the narrator may recognise a person **already in your list** when their nameplate appears or you point at them, with the same rule as joining a group: **at most once per person per session**, in the private narrator, and silence is always possible. In a crowd the addon looks at only a few people a second (and not at all while your list is empty), so a busy capital costs almost nothing; in a very dense crowd it may miss someone for a moment and see them on the next nameplate or when you point at them. If you also allowed [[reading other players' Total RP 3 profiles|Character-Soul-and-Total-RP-3]], someone who is **not** in your list but has a Total RP 3 profile can appear in *People met* as a suggestion for this session.

What it never does:

- it **never adds anyone** (not even with **Register by itself**) and never writes anything: a sighting is not counted as a meeting, and adding a suggested person later does not turn it into one;
- it keeps **nothing about strangers**, not even in memory;
- it **does not read a person whose identity the game hides** (some situations, such as certain instances, hide names);
- it is limited: at most one proposal a minute and ten per session.

With the option off, the addon does not even listen for those game events.

## Sharing your list between your characters (optional, off by default)

By default each character has **its own list** and its own opinions. If you play several characters on one account, you can turn on **Share with the account**: your **choices** about people (axes, label, feelings, note, tags, how you see them) are then kept in the account and **all your characters use them**. What each character **observed** (when and where it met someone) always stays with that character.

Before you turn it on, read the warning:

- **Privacy:** anyone using this account sees the shared opinions, and the saved file travels with your other saved data.
- **Role play:** your characters would feel the same about the same people. A character cannot "not know" what another chose, unless you tell it to keep its own.

Turning it on takes **two steps** (click, read the warning in the confirmation dialog, then **Turn on** or click again after a couple of seconds and within 30 seconds; or repeat `/au relationships share on` the same way). A second click that comes too soon, a double-click, is ignored. Turning it off is **one step and deletes nothing** of the shared list. The only thing that goes is a record one of your characters made just because it met someone who was on the list (no choices of its own: how many times it met them): it is cleaned the next time that character logs in. A person you chose to keep for a character, with your choices, never goes.

How it works:

- **Turning it on moves nothing.** What a character already chose stays its own. From then on, new people you add and new choices go to the account's list.
- **A character's own choices win.** If a character has choices of its own for a person, those count for that character **as a whole** (they are not mixed with the account's, so a character that only wrote a note does not inherit the account's axes). Otherwise the shared choices count.
- **Per person:** in the panel of a player, the menu **Choices: shared / Choices: this character** switches it. *This character* gives it a copy of the shared choices to keep and ignores the shared ones from then on. *Shared* moves its choices into the account's list (replacing what was there). `/au relationships scope <name> shared|character` does the same.
- **Move what you already have:** `/au relationships share all` moves the choices of this character into the shared list. Where the account already has choices for a person, **this character's own stay** and nothing is overwritten. You can repeat it. The account's list holds 300 people like the character's: when it is full the people left stay with this character (the command says how many), and `/au relationships scope <name> shared` answers that the list is full.
- **Way back:** before turning it off, `/au relationships share copy` copies the shared choices into this character, so it keeps them. If you turn it off without copying, the shared list stays in the account, unused, and comes back if you turn it on again.
- **Removing** a person while sharing is on removes them from the account's list, for all your characters, and every other character drops what it had noted about them only through the list when it next logs in. `/au relationships reset players` clears only this character's list; `/au relationships reset shared` clears the account's.

## Names, and people saved by an older version

On WoW Forever a player has a name and a surname, and the list shows both: **Anna Bell**. Someone whose surname the addon does not know is shown by the first name alone, and is not joined to anybody.

Versions up to 0.3.9 could save the same person twice: once from your group, once from chat. At the first login with a newer version each character's list is put in order by itself, and the account's shared list too:

- **two records of one person become one.** Both notes stay, one after the other (`first / second`); the meetings are added; tags and feelings are joined up to their limit; where both had a choice, such as the trust, the one of the person met in a group counts;
- **two people stay two** when the game's code of each character says so. They are shown as `Anna Bell (Anna-Bell)` and `Anna Bell (Anna Bell)`, so that you can tell them apart;
- **a copy of each record as it was** stays in the saved data as long as that person is in your list. See [[Privacy and Data|Privacy-and-Data#the-copy-of-the-old-names]].

If you go back to 0.3.9, everything is still there, but it shows `Anna-Bell-Forever` and does not recognise that person when you meet them. What you write there is put together again when you update.

## Same name, new character; same person, new name (Tell namesakes apart)

A person in your list is found by **name and surname**. A character deleted and recreated with the same name, or a rename, can fool that. So, for people **already in your list**, the addon also keeps the **code the game gives each character** (a `GUID`), read when they are in your group or your target. It is **never shown, exported or sent**: it lives only in your saved data, for that character, and is not shared with the account.

It is used to **ask you**, never to decide:

- **Same name, different code:** "this looks like a different character from the one you noted: is it the same person?" **+** remembers the new code; **x** leaves everything as it was and does not ask again this session. If it is another person, use **Forget observations** on them.
- **Same code, new name:** "Aldric may now be called Aldrik: merge them?" **+** moves the record to the new name with everything in it (your choices, what the addon saw, the shared record too); **x** leaves things as they are. A name that is already in your list refuses the merge.

The questions are in the **People met** page (they come first), in `/au relationships identity` and in a private line when they first appear; answer with **+** and **x** or with `/au relationships identity accept <name>` and `keep <name>`. They are never saved and never change by themselves.

What it never does:

- it **never changes or merges anything on its own** and never writes your choices;
- it **keeps nothing about strangers**: a stranger's code is only compared in memory with the codes of people in your list;
- it **does not read a code the game hides** (secret identities), and treats a missing or odd code as unknown: the name keeps working as before;
- it **stops by itself for the session** if codes change too often (three mismatches), since whether they are stable in game is **not yet confirmed**.

Turn it off with **Tell namesakes apart** in **Relationships > Options** or `/au relationships guid off` (`on` turns it back on); `/au relationships guid clear` forgets every stored code (type it twice within 30 s). Removing a person, **Forget observations** and **Forget everything** drop it too.

## Greetings, farewells and duels follow the relationship

What your character says to someone fits what you feel about them. Warm lines ("old friends around the fire", "so good to see you", "good to run into you again") are **never** used for a person you marked as an **enemy**, **disliked**, **distrusted** (wary) or **feared one**; they get their own greetings and farewells, cold, guarded or tense. A **duel** request is answered differently for a friend (playful), a respected rival (a long-awaited match), an enemy (no words left), a distrusted or feared person (an inner warning) and someone you do not know (the usual banter).

Pack authors: a line tagged `warm` in a greeting, farewell or reaction to an action must exclude those relationships, or the validator reports it (see the pack guide).

## How to use it

Relationships are a part of the addon's window. Open them with `/au relationships`, with their icon in the side bar, from the right-click menu of the speak button, or with a key you bind. **Esc**, the **X** of the title bar, or the command again closes the window; what you were typing is kept. How to move and resize it is in the [[Settings Reference|Settings#the-main-window]].

There are three pages, in the row of tabs at the top: **List**, **People met** (a number on the tab, and on the icon of the side bar, says how many suggestions and questions wait) and **Options**.

**The List** is a sortable table with **Name**, **Type** (NPC or Player), **Label**, **Disposition**, **Last seen** and **Encounters**. Click a column title to sort by it and again to reverse it: the sorted column is marked with an arrow, and the first time the newest meeting comes first. The order you choose is remembered for this character. The table scrolls with the mouse wheel or with the thin bar at its right, and stays where you left it when the list changes. In a small window, or beside an open person, some columns go away to leave room for the names: point at the row to read everything. Filter by **All**, **NPCs** or **Players** (the chosen one is filled and has a check), by label (a menu), or type in **Search** (Enter gives the keyboard back to the game); the order you chose stays while you filter. With nothing in the list the table says so. At the bottom of this page are a line with the counts, **Export** (text to copy, in a box over the page) and **Forget everything** (red outline; it asks in a dialog).

**People met** is a table of this session's suggestions, with the name and where the addon saw them, sorted by either column; the questions about a changed identity come first. Add a person with the button at the end of the row, or dismiss with the **x**; a person can also be added by name above the table, and if a name cannot be added the reason is written under the field.

**The panel of a person** opens beside the list when you click a name; in a small window it opens over the list. Click another name to see another person; the close button at its top goes back to the list. From top to bottom, **What you chose**:

- with the shared list on, for a player, the menu **Choices: shared / this character**;
- the axes, with sliders you can adjust;
- **Label**: a menu with *Automatic* (it says which one) and every label (including **ally**), or your own words in the box below it;
- **Feeling**: two menus, for up to two feelings in words (the second waits for the first), and **Typical axes** to set the axes to match the first one.

Then **How you see them**:

- the personality traits of the person (role, temperament, morality, goals, way of speaking) as you see them; *unknown* leaves it to the addon;
- **Note** and **Tags**: private, for you.

The label, note and tags boxes save when you leave them: Enter, **Tab** (it goes to the next box), a click in another box, another person, another page, or closing the window. A text you were typing always goes to the person it was typed for. **Esc** puts back the saved text.

Last, for an NPC **What the addon knows**: the level, the temperament, the first meeting and the rest of your story with them. For a player **What the addon observed**: first recorded, last seen, the number of encounters by kind and the last facts. At the bottom of the panel there are the buttons:

- **Forget observations** (players; asks for confirmation) erases only what the addon observed: the counts, the encounters and the facts. The person stays in your list with everything you chose.
- **End the romance** (only for your beloved; asks for confirmation).
- **Remove person** (asks for confirmation) deletes the person and everything about them.

They have the red outline of the actions that lose data and **ask in a dialog** over the window: the question, a line saying what goes, the action's own word as the red button and **Cancel**. **Esc**, **Cancel**, another page or closing the window cancels the question and changes nothing (**Esc** closes only the dialog, not the window). If a fight starts, the question is cancelled; a question you open during a fight does not keep **Esc** to itself: it closes together with the window, and nothing changes. When you confirm, a short **notice** says it was done (*Observations forgotten.*, *Person removed.*) and goes by itself after a few seconds; adding someone also gets one.

**The Options** have a switch for each choice, in four cards (point at a switch to read what it does):

| Card | Option | Default | What it does |
|---|---|---|---|
| NPCs | **Automatic NPCs** | on | works out NPC bonds by itself |
| NPCs | **Favors** | on | NPCs at Friend or above may ask a small favor the game can check by itself; it completes on its own |
| NPCs | **Nicknames** | on | NPCs at Close friend or above give your character a nickname, which their lines use |
| NPCs | **Attraction axis** | off | turns on the optional attraction axis |
| NPCs | **Eternal grudge** | on | a named NPC you attacked stays Hated for ever; off, after a long time they may come round, very slowly |
| Players | **Suggest people** | on | suggests players you meet; does not add them |
| Players | **Register by itself** | off | adds the players you meet without asking |
| Players | **Recognise on target** | off | lets the narrator also recognise a known player when you target them |
| Players | **Tell namesakes apart** | on | keeps the code the game gives each character, for people in your list, to ask you about a new character with a known name or a known person with a new name ([see above](#same-name-new-character-same-person-new-name-tell-namesakes-apart)) |
| What the narrator tells | **Level notices** | on | a short private line when an NPC moves to another level; rare, never in combat, never in chat |
| What the narrator tells | **Promise notices** | on | a short private line when an NPC reminds you of a quest you promised, is relieved by a late one, or remembers an oath you broke; rare, never in combat, never in chat |
| What the narrator tells | **Town notices** | on | a short private line when word of you reached a newcomer, when a town gives you an honorary title, or when an NPC notices you grew close to their rival; rare, never in combat, never in chat |
| What the narrator tells | **Hostility notices** | on | a short private line after a fight you started with an NPC (a grudge, a kill, a betrayal seen, guest-right broken) and when you come home after a long journey |
| What the narrator tells | **Companion pet** | on | your hunter's or warlock's pet: a private thought when you call or dismiss it or its mood changes, and grief if it falls; off, the bond is still counted |
| What the narrator tells | **Letters** | on | an NPC you are close to and have not met for weeks may write you a letter: it waits in the journal; never game mail, never chat |
| Asked first | **Share with the account** | off | the choices about people are shared by all your characters (a warning and a second step turn it on) |
| Asked first | **Recognise nearby** | off | when their name appears near you, or the mouse passes over them, the narrator can recognise a known player, for this session only; nothing is saved. Turning it on asks for a confirmation, like the shared list |

Each switch says its state **in words**: *on*, *off*, and, for the two that ask first, *off, read first* (the first couple of seconds) and then *off, confirm* while the question is open. When you click **Share with the account** or **Recognise nearby**, the whole warning appears in a confirmation dialog and in the card, under the switches; what the two do and the privacy note are there too. The **Attraction axis** is also in **Settings > NPCs**, beside the rest of the romance.

## Commands

| Command | What it does |
|---|---|
| `/au relationships` | opens the window on Relationships, or closes it when they are on screen (short forms `/au rel`, `/au relations`) |
| `/au relationships list` | summary and the 10 most recent |
| `/au relationships people` | this session's suggestions |
| `/au relationships add <name>` | adds a player |
| `/au relationships dismiss <name>` | dismisses a suggestion |
| `/au relationships remove <name\|npc:ID>` | deletes a relationship; repeat within 30 s to confirm |
| `/au relationships detail <name>` | prints one relationship (for an NPC also the level, the temperament and the first meeting) |
| `/au relationships note <name> <text>` | sets your note |
| `/au relationships tags <name> <tag,...>` | sets your tags |
| `/au relationships label <name> <text>` | sets your own label |
| `/au relationships set <name> <axis> <value>` | sets an axis |
| `/au relationships feeling <name> <feeling> [<feeling>] [preset]` | sets up to two feelings (`trust`, `liking`, `wariness`, `fear`, `resentment`, `gratitude`; `none` clears them); `preset` also sets the typical axes |
| `/au relationships forget <name>` | forgets what the addon observed about a player (keeps the person and your choices); repeat within 30 s to confirm |
| `/au relationships export` | text to copy |
| `/au relationships auto on\|off` | register players by themselves |
| `/au relationships attraction on\|off` | the attraction axis |
| `/au romance` | active romance: the stage with your target and its moment (see [[Commands|Commands#romance]]) |
| `/au relationships proximity on\|off` | recognise known players by nameplate and mouseover (this session only); `on` asks for a confirmation (repeat after a couple of seconds) |
| `/au relationships share [on\|off\|all\|copy]` | the list shared by your characters: `on` shows the warning, repeat after a couple of seconds (within 30 s) to turn it on; `all` moves this character's choices into it; `copy` copies the shared choices into this character; no word shows whether it is on |
| `/au relationships scope <name> shared\|character` | whose choices count for one player |
| `/au relationships identity [accept <name>\|keep <name>]` | the questions about a changed name or a new character with a known name; `accept` or `keep` answers one |
| `/au relationships guid on\|off\|clear` | **Tell namesakes apart**: on or off (on by default); `clear` forgets every stored character code |
| `/au relationships reset [all\|npcs\|players\|shared]` | erases relationships (`shared`: the account's list); repeat within 30 s to confirm |

A player's name can be `Anna Bell`, `Anna-Bell`, or `Anna` when only one person fits; when a short name fits several people the command lists them and asks for name and surname. With `Anna` alone, a note, tags or a label that would replace what is there ask you to repeat the command, and say whose they are: so a text for an Anna who is not in your list does not take the place of another's. NPCs are written `npc:` plus their number, as shown by `/au relationships list`. The axis names are always the English ones: `familiarity`, `trust`, `respect`, `affection`, `fear`, `loyalty`, `attraction`.

## Examples

```
/au relationships add Aria
/au relationships note Aria Saved me in the Deadmines. Owes me a drink.
/au relationships set Aria trust 60
/au relationships label Aria sworn sister
/au relationships feeling Aria gratitude preset
```

## Privacy

- No chat, whisper or emote text is ever read into or saved in relationships. The meetings the addon counts are only a kind, a place and a time.
- Players are in your list only because you put them there (unless you turned on **Register by itself**). Meetings are recorded only for people **already** in your list.
- What the addon observed is kept apart from what you chose, and never changes it.
- Your notes, tags and own labels are **private**: they are never used in a line that could go to chat.
- The first meeting with an NPC keeps only the time of day, the weather, the zone and your level: no text.
- Romance reads the NPC's sex and creature type when you talk to them (or when you open a dialogue with them as your target) and keeps them only until you log out. The vow is a mark on the NPC's record and a journal line with no name. Active romance keeps, per NPC, only a stage and a few times and counters, and which NPC is your beloved: never a text.
- A promise keeps only the quest's number, the NPC's number and the times; an oath also keeps the number of the map where you swore it. Never a quest title or text.
- A favor keeps which favor it is, when it was asked and until when, and the zone or map it is about; a nickname keeps only its number in the list. The NPC also counts the quests you handed to them and the favors you did for them.
- Everything stays on your computer, per character, unless you turn on **Share with the account**: then your choices (not the observations) are kept in the account's file. Erase it with **Forget everything**, `/au relationships reset` or `/au relationships reset shared`.
- **Recognise nearby** writes nothing, never adds a person and never reads a hidden identity.
- For people in your list the addon keeps the **code the game gives each character**, only in this character's saved data: never shown, exported, sent or shared with the account. It only lets the addon ask you whether a known name is a new character or a known person has a new name; it changes nothing by itself and keeps no code of a stranger.
- A nemesis keeps only its NPC number, its name, the state of its story and the times, with the other stories; nothing of a fight is saved.
- A pet keeps its name, its family, its kind (the game's number for that kind of creature, never anything that identifies the one pet), the hours together, its bond and how many times it died; an NPC keeps when you last mourned them and when they last wrote. A letter in the journal keeps only the writer's number and which letter it is. Nothing of a group member is saved: the journal page of their loss has no name.

See [[Privacy and Data|Privacy-and-Data]].

## Settings

| Setting | Default | Where |
|---|---|---|
| Relationships module | on | **[[Settings|Settings#modules]] > Modules** |
| Automatic NPCs | on | Relationships > Options |
| Suggest people | on | Relationships > Options |
| Register by itself | off | Relationships > Options, `/au relationships auto` |
| Attraction axis | off | Relationships > Options, Settings > NPCs, `/au relationships attraction` |
| Recognise on target | off | Relationships > Options |
| Recognise nearby | off | Relationships > Options, `/au relationships proximity` |
| Share with the account | off | Relationships > Options, `/au relationships share` |
| Tell namesakes apart | on | Relationships > Options, `/au relationships guid` |
| Level notices | on | Relationships > Options |
| Promise notices | on | Relationships > Options |
| Favors | on | Relationships > Options |
| Nicknames | on | Relationships > Options |
| Town notices | on | Relationships > Options |
| Eternal grudge | on | Relationships > Options |
| Hostility notices | on | Relationships > Options |
| Companion pet | on | Relationships > Options |
| Letters | on | Relationships > Options |
| Active romance, Tone, Explicit texts (18+) | on, Courteous, off | **[[Settings|Settings#romance]] > NPCs**, `/au romance` |

## What you will see

- The three pages of Relationships, filling up as you play.
- Lines that change tone with the bond: more formal with strangers, warmer with friends, more intimate with close bonds.
- An occasional memory in the [[journal|Memory-and-Journal]] when a bond changes in a meaningful way.
- Now and then a short private line when an NPC reaches another level, and a memory of the first meeting when you see them again.
- With the attraction axis on, very rarely, a romance with an NPC of the opposite sex, and once a private vow; an NPC of your own sex always declines, kindly.
- A reminder from an NPC who is still waiting for a quest you took, their relief when you come back late, and the long memory of an oath you broke.
- Now and then a small favor asked by a friend, done by itself when you do it; and from a close friend, once, a nickname they use from then on.
- Newcomers in a town who have heard of you, an honorary title in a town that esteems you, and a rival who notices.
- After a fight you started: a grudge, a betrayal seen, guest-right broken; and a welcome when you come home after a long journey.
- A thought when you call or dismiss your pet, when its mood changes and when your bond grows; grief when it falls, when an NPC you were close to lies dead, or when a companion of the road dies beside you; and now and then a letter from an old friend at login.

![Illustrative mockup: Relationships, the list](../specs/mockups/au-relationships-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: the list of NPCs and players, from close friends to a Hated foe.*

![Illustrative mockup: the detail of an NPC](../specs/mockups/au-relationship-npc-accord-en.webp)

*Illustrative mockup, not an in-game screenshot: an NPC's panel, scrolled to what the addon knows: the level of the bond, the temperament and the first meeting.*

![Illustrative mockup: the detail of an enemy NPC](../specs/mockups/au-relationship-foe-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: an NPC who counts you as an enemy, with what you chose about them.*

![Illustrative mockup: the detail of a player](../specs/mockups/au-relationship-person-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: a player's panel: what you chose above; what the addon observed is further down.*

![Illustrative mockup: the People met page](../specs/mockups/au-relationship-people-accord-en.webp)

*Illustrative mockup, not an in-game screenshot: People met: a box to add a player, and three suggestions, each to add or dismiss.*

![Illustrative mockup: the options of relationships](../specs/mockups/au-relationship-options-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: the options, each on or off with a click.*

![Illustrative mockup: the confirmation for sharing the list](../specs/mockups/au-consent-share-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: sharing the list with the account asks a second time, with the whole warning.*

![Illustrative mockup: three private notices](../specs/mockups/au-narrator-notices-nebula-en.webp)

*Illustrative mockup, not an in-game screenshot: a bond reaching a new level, a letter waiting in the journal, a song in the songbook; in game they come one at a time.*

## Tips

- The list holds up to 1,000 NPCs and 300 players per character (and 300 in the account's shared list). If a saved list is longer than that, the addon cuts it when you log in: people you chose something about (a label, a note, tags, a feeling, traits or a role) and those the story still needs (a promise, a favour, a grudge, a romance) are never removed, the others go first, the least observed first, and `/au debug` says it happened.
- Playing several characters and want the same opinions of your friends? Try **Share with the account**, then `/au relationships share all` on the character that has them. Want one character to see a person differently? Use the **Choices** menu in the panel of that person.
- Players you saved with an older version keep everything: your choices and the old count and last-seen date are moved to the two new sections the first time you log in.
- The journal's **Forget everything** button does not touch relationships: use the one in **Relationships > List** or `/au relationships reset`.
- To correct how the addon sees an NPC, open their panel and set **How you see them**, or stand in front of them and use `/au who trait`. See [[Interlocutor and Place|Interlocutor-and-Place]].
