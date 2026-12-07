-- Base texts in English, ADR 0063: the lines of the warlock only (a rule that asks exactly this class). One source per
-- pack, context "class:warlock": built at login only for a character of this class, let go otherwise (LANG-2). The
-- rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("class:warlock", "enUS", "base_combat", [==[
	["battle.warlock.01"] = {
		"I have bargained with things that would drive you mad. You are a footnote.",
		"Something is watching you from over my shoulder. I wouldn't make it angry.",
	},
	["threat.07"] = {
		"I keep a soul in my pocket that weighs less than yours. For now.",
		"My collection of souls has one empty slot. It looks about your size.",
	},
	["victory.warlock.01"] = {
		"I won't waste this soul. That would be rude.",
		"One more shard for the bag. You can keep the rest.",
	},
	["lowhp.14"] = {
		"My blood has a price. You will pay it.",
		"Pain is currency, and you just filled my purse.",
	},
]==])

NS:RegisterContextTexts("class:warlock", "enUS", "base_life", [==[
	["lvl.09"] = {
		"The voices grow clearer. Perhaps I should worry.",
		"The pact grows wider. I really should read the fine print.",
	},
]==])

NS:RegisterContextTexts("class:warlock", "enUS", "base_exploration", [==[
	["muse.warlock.01"] = {
		"Everything has a price. The trick is making someone else pay it.",
		"Power never asks how much you're willing to give. It finds out on its own.",
	},
]==])

NS:RegisterContextTexts("class:warlock", "enUS", "base_classes", [==[
	["cls.wlk.battle.01"] = {
		"Kneel, demon. I know your true name.",
		"I've bound bigger things than you with fewer words. Down.",
	},
	["cls.wlk.battle.02"] = {
		"Your soul smells delicious. A pity to waste it.",
		"There's an empty shard in my bag. Guess who it's for.",
	},
	["cls.wlk.lowhp.01"] = {
		"Minion, between me and death! Now!",
		"Minion, earn your keep! This is what I summoned you for!",
	},
	["cls.wlk.muse.01"] = {
		"At night the voices are kinder. That is what worries me.",
		"When the candle burns low, the minion stops pretending to sleep.",
	},
	["cls.wlk.lvl.01"] = {
		"Another pact, another invisible scar. Worth it. I think.",
		"The circle widens, and the voices grow more polite. I don't trust polite.",
	},
	["cls.wlk.greet.01"] = {
		"Don't mind the company I keep. It only bites when I ask.",
		"Hello. If my companion stares, it's nothing. It's just sizing you up.",
	},
	["cls.warlock.attack.001"] = {
		"This fire doesn't come from any hearth. It won't go out politely either.",
		"Burn. Not cleanly; I don't do clean.",
		"Let it catch. It knows where to bite.",
	},
	["cls.warlock.attack.002"] = {
		"This won't hurt now. It'll hurt for a while.",
		"Take it with you. It'll keep working long after I've stopped watching.",
	},
	["cls.warlock.attack.003"] = {
		"One more thread pulled. Mind the cost.",
		"Spend, but count. Always count.",
	},
	["cls.warlock.battle.001"] = {
		"I'll curse you slowly. Fast curses are for amateurs.",
		"Let's see how you like rotting from the edges in.",
		"Run if you like. The curse doesn't mind a little exercise.",
	},
	["cls.warlock.battle.002"] = {
		"I'd introduce you to my friends, but they're from out of town. Very far out.",
		"You picked a fight with someone who haggles with demons for fun. What nerve.",
		"Careful. I bruise easily, and I hold grudges professionally.",
	},
	["cls.warlock.battle.003"] = {
		"A little blood for the fire. Not too much. I always say not too much.",
		"The craft wants feeding. I feed it carefully, and from my own plate.",
		"Here's where I start spending myself. Mind the purse.",
	},
	["cls.warlock.battle.004"] = {
		"lifts one hand, and the air around it begins to smoke and stain like old parchment held to a flame.",
		"speaks a word that seems to make the ground beneath {g:him|her} colder.",
		"draws a small glowing sign in the air, and the space around it puckers like a bruise.",
	},
	["cls.warlock.battle.005"] = {
		"Servant, forward. You know the terms.",
		"Go on, then. Show this one why I keep you.",
		"Up front, you. I'll handle the clever part.",
	},
	["cls.warlock.battle.006"] = {
		"I've stared into worse than you, and it looked away first.",
		"You're frightening. I've met frightening. It wanted to make me an offer.",
		"Fear is a tool. I know where you keep yours.",
	},
	["cls.warlock.battle.007"] = {
		"The voices get eager when the fighting starts. I keep my answers short.",
		"Something on the other side leans closer to watch. I don't give it a show.",
		"Fight with a cool head. The hot head is what they're waiting for.",
	},
	["cls.warlock.buff.001"] = {
		"A gift from me. No strings attached. Well. Almost none.",
		"Relax. It's a kindness. Even I'm allowed one now and then.",
		"Don't look at it like that. It won't follow you home.",
	},
	["cls.warlock.buff.002"] = {
		"Go on, breathe down there as long as you like. The water won't argue with me.",
		"Air for the deep places. Don't ask what I traded for it.",
		"Now you can stay under as long as you dare. The drowning part, I've cancelled.",
	},
	["cls.warlock.heal.001"] = {
		"Life is just one more thing that can be moved from here to there. I try not to think about it too hard.",
		"Healing, my way: no mercy in it, only arithmetic.",
		"It isn't gentle, what I do. But it closes the gap.",
	},
	["cls.warlock.heal.002"] = {
		"Don't ask where it came from. It works, that's what matters.",
		"No blessings here. Just a fair trade, and someone breathing easier.",
		"Patched up. Not prettily, but patched.",
	},
	["cls.warlock.heal.003"] = {
		"Nothing comes from nothing. Whatever mends here was paid for somewhere, by someone. Sometimes by me.",
		"The craft doesn't heal; it balances accounts. I hope I'm on the right side of the book.",
		"Warmth flows where I send it, and leaves a little cold behind. That's the law I live under.",
	},
	["cls.warlock.lowhp.001"] = {
		"You think I'm afraid of bleeding? I bleed on purpose every day.",
		"Hurt? I've seen worse, and some of it I went looking for.",
		"Pain and I have an arrangement. It shows up, I put it to work.",
	},
	["cls.warlock.lowhp.002"] = {
		"Not now. Not here. I know who's waiting to collect, and I'm in no hurry to meet them.",
		"If I go down, the things I've bargained with will be first at the door. Get up.",
	},
	["cls.warlock.lowhp.003"] = {
		"This is fine. I've signed worse contracts.",
		"Remind me to read the next deal more carefully.",
	},
	["cls.warlock.muse.001"] = {
		"The trick isn't summoning. Anyone can open a door. The trick is remembering who is holding it.",
		"Every bargain I strike, I read twice. The demons read it three times.",
		"They're always offering. That's the whole danger: never threats, always offers.",
	},
	["cls.warlock.muse.002"] = {
		"People cross the street when they see me. Saves time at the market, at least.",
		"Yes, the smell is brimstone. No, washing doesn't help. I've tried.",
		"Everyone wants to know what the voices say. Mostly they complain. You'd be amazed how much demons complain.",
	},
	["cls.warlock.muse.003"] = {
		"I pay in small coins: an hour of sleep, a little warmth, a sliver of me. It never feels like much on the day.",
		"I bleed a little to feed the craft. The body forgives it. What else might be keeping count, I prefer not to ask.",
		"There's a ledger with my name in it, wherever such things are kept. I don't look. I don't need to; I can feel the total.",
	},
	["cls.warlock.muse.004"] = {
		"The shards in my bag hum a little when I'm tired. I've learned not to answer.",
		"I keep my soul shards wrapped in cloth. Not for their sake. For mine; the glow gets into dreams.",
		"Counting shards before sleep. Some people count sheep. Mine never doze off.",
	},
	["cls.warlock.muse.005"] = {
		"Fire is honest. Shadow is patient. I use whichever the moment asks for.",
		"A curse is just a promise with a long memory.",
		"Nobody hands you power. You take it, and then you spend your life making sure it doesn't take you.",
	},
	["cls.warlock.muse.006"] = {
		"turns a dim violet stone over in {g:his|her} fingers, as if listening to it.",
		"traces a small circle in the dirt with one finger, studies it, then wipes it away.",
		"glances over one shoulder at nothing at all, then settles again, unhurried.",
	},
	["cls.warlock.muse.007"] = {
		"The first rule nobody teaches: want less. The ones who wanted everything are in the books as warnings.",
		"Discipline is the only thing standing between me and the stories they tell about us.",
		"I study harder than any scholar in a tower. The scholar just doesn't get eaten for skipping a line.",
	},
	["cls.warlock.muse.008"] = {
		"Yes, I deal in curses. No, I won't curse your neighbor. Not at that price.",
		"Being feared is overrated. Mostly it means nobody sits next to you at the inn.",
	},
	["cls.warlock.muse.009"] = {
		"When it's quiet, I can hear the other side breathing. It has never once sounded impatient.",
		"The things beyond the circle can wait forever. I can't. That is the whole of the problem.",
	},
	["cls.warlock.muse.010"] = {
		"They think the darkness made me. I chose it as a tool, and I'm still the one choosing.",
		"I keep a list of what I won't do. It's shorter than people assume and longer than the demons would like.",
		"A blade doesn't make a murderer. A pact doesn't make a monster. People do that, with their own hands.",
	},
	["cls.warlock.pet_call.001"] = {
		"{pet} answers the call the way a debt does: promptly, and with interest in its eyes.",
		"The circle flares and {pet} is here, looking around for something to break. Not yet.",
	},
	["cls.warlock.pet_call.002"] = {
		"There you are, {pet}. Mind the terms, and we'll get along.",
		"{pet} again. I'd call it company, if company didn't need watching quite so closely.",
	},
	["cls.warlock.pet_dismiss.001"] = {
		"{pet} goes back across. The air warms by a degree, and I breathe a little easier than I'd admit.",
		"Gone, {pet}, until I need you. The quiet afterward always feels borrowed.",
	},
	["cls.warlock.quest_complete.001"] = {
		"Done, and nobody had to sign anything. Refreshing.",
		"Paid in coin, for once. Do you know how rare that is in my line of work?",
		"A simple job, a simple reward, and nobody screamed when they saw me walk in.",
	},
	["cls.warlock.quest_complete.002"] = {
		"A promise kept, plainly. No price on it but the walk. I could get used to deals like this.",
		"They thanked me without looking at my hands. I noticed. I always notice.",
		"Some bargains are clean. I collect those too, for the days I need reminding that I can make them.",
	},
	["cls.warlock.quest_complete.003"] = {
		"weighs the reward in {g:his|her} palm and puts it away without a word, as one settles a debt.",
		"gives a short nod, the kind that closes a contract, and turns to go.",
		"pockets what was owed and, out of habit, checks that every finger is still where it should be.",
	},
	["cls.warlock.quest_progress.001"] = {
		"Part of the bargain met. I always finish my side; it's the one habit nobody can take from me.",
		"Halfway. Patience is a craft too, and I've had to learn harder ones.",
	},
	["cls.warlock.rezother.001"] = {
		"Keep this stone close. If you fall, it holds the door open.",
		"There. If death comes for you, it'll find the room already taken.",
		"A little insurance. Try not to need it.",
	},
	["cls.warlock.threat.001"] = {
		"I know a dozen names for pain. Shall I introduce you to one?",
		"I could curse you, but I'd rather you spent the next few days wondering whether I already have.",
		"Keep talking. I'm choosing which curse suits your voice.",
	},
	["cls.warlock.victory.001"] = {
		"Don't fret. Nothing of you goes to waste.",
		"There's warmth in it yet. I'll take what's useful and leave the rest in peace.",
	},
	["cls.warlock.victory.002"] = {
		"My hands are cold again. They always are, after.",
		"A little less blood, a little more weight behind the eyes. The usual bill.",
		"Over. Now the slow part: feeling the cost settle in.",
	},
	["cls.warlock.victory.003"] = {
		"That's what happens when you argue with someone who reads the fine print.",
		"You lasted longer than the curse expected. It's sulking now.",
		"Well. That went exactly as the pact promised. Suspicious.",
	},
	["cls.warlock.victory.004"] = {
		"The demon looks at the body, then at me. I know exactly what it's thinking, and the answer is still no.",
		"My servant is pleased. I make a point of never being pleased at the same moment.",
		"It enjoyed that far more than I did. That's how I know the balance still holds.",
	},
	["cls.warlock.victory.005"] = {
		"flexes {g:his|her} fingers, and the last violet sparks fade from them like embers dropped in water.",
		"exhales slowly, and the faint smell of sulfur around {g:him|her} begins to thin.",
		"steps back from the body, unhurried, and the ring of cold air around {g:him|her} melts away.",
	},
	["cls.warlock.victory.006"] = {
		"The warning was there. Not from me; from the cold in the air. You should have heeded it.",
		"That's the difference between us: I knew what I was bargaining with.",
		"Down you go. My pacts hold. Yours, it seems, did not.",
	},
	["cls.warlock.victory.007"] = {
		"I spent a little of my life to close that account. I'll earn it back. I usually do. Usually.",
		"Every fight costs me twice: once in blood, once in what I'm willing to call necessary.",
	},
	["cls.warlock.victory.008"] = {
		"The bindings held. The will held. Nothing else matters.",
		"Chains for the servant, curses for the foe, and a steady mind for me. There is no more to the art than that.",
		"Every bond held this time. I check them anyway.",
	},
	["cls.warlock.buff.w02.01"] = {
		"There. A little something from my side of the craft. It wears off long before it could want anything.",
		"Take it. It's clean enough, and it asks nothing of you.",
	},
	["cls.warlock.heal.w02.01"] = {
		"watches the wound close with an expression that is not quite relief, like someone checking the price on a receipt.",
		"flexes cold fingers after the mending, and does not look at what it cost.",
	},
	["cls.warlock.pet_call.w02.01"] = {
		"{pet} arrives the way smoke does: all at once, and smelling of somewhere else.",
		"And here is {pet}, punctual as a creditor. Stay close, and stay in line.",
	},
	["cls.warlock.attack.w06.001"] = {
		"Into you, and through you.",
		"Take the dark. It's all I have to give you.",
		"There. A little darkness, delivered by hand.",
	},
	["cls.warlock.attack.w06.002"] = {
		"Burn slow. I've got time.",
		"Fire on top, rot underneath. Let them take turns.",
		"Let the heat do the talking.",
	},
	["cls.warlock.attack.w06.003"] = {
		"There's the curse. Feel it settle in.",
		"Wear this. It won't come off.",
		"A gift from me. No returns.",
	},
	["cls.warlock.attack.w06.004"] = {
		"It starts small. It never stays small.",
		"Let it spread. It knows the way.",
	},
	["cls.warlock.attack.w06.005"] = {
		"pulls a thin red thread out of the foe and draws it in, hand over hand.",
		"holds out a hand, and the foe's strength runs across the gap like water downhill.",
	},
	["cls.warlock.attack.w06.006"] = {
		"A little off the top. It'll grow back.",
		"Pay in, draw out. The simplest sum in the craft.",
		"Health into mana. A poor trade, made gladly.",
	},
	["cls.warlock.attack.w06.007"] = {
		"Look closer. See what's standing behind me.",
		"Run along. The nightmares are waiting for you.",
	},
	["cls.warlock.attack.w06.008"] = {
		"Catch, and keep catching.",
		"Here's a spark from somewhere much hotter.",
		"A fire you'll carry for a while.",
	},
	["cls.warlock.attack.w06.009"] = {
		"Measure each cast. The well isn't bottomless.",
		"Steady hands. The power listens better when I don't shout.",
	},
	["cls.warlock.attack.w06.010"] = {
		"Don't take it personally. Actually, do.",
		"This one I made just for you.",
	},
	["cls.warlock.attack.w06.011"] = {
		"flings a knot of darkness that unravels on impact into grasping strands.",
		"snaps a hand forward, and a bolt of shadow leaves a cold streak in the air behind it.",
	},
	["cls.warlock.battle.w06.001"] = {
		"Let's be quick about this. My curses bill by the hour.",
		"Hold still. Curses are cheaper when they don't have to chase.",
		"I'll be brief. The longer this takes, the more it costs.",
	},
	["cls.warlock.battle.w06.002"] = {
		"Corruption first. Then we talk, while it works.",
		"A little rot to start with. It does the patient work for me.",
		"I'll plant something in you now. It grows best while you're busy hitting me.",
	},
	["cls.warlock.battle.w06.003"] = {
		"rolls a shadow between {g:his|her} palms until it hardens into something heavy and dark.",
		"mutters a phrase in a tongue no mortal throat was made for, and the words leave a faint stink of sulfur behind.",
		"opens one hand toward the foe, and a violet spark gutters there like a candle in a draft.",
	},
	["cls.warlock.battle.w06.004"] = {
		"Before the first spell: how much of me am I willing to spend on this one? Decide now, not halfway.",
		"Set the price now. Halfway through a fight is the worst time to haggle with yourself.",
		"A budget first, then the spells. Warlocks who skip the budget don't stay warlocks for long.",
	},
	["cls.warlock.battle.w06.005"] = {
		"The first bolt is a greeting. The ones after it are an answer.",
		"A bolt of shadow to open. Manners matter, even here.",
		"I'll start with something dark and fast, and see what's left to talk to.",
	},
	["cls.warlock.battle.w06.006"] = {
		"People cross the street when they see me coming. You should have crossed the street.",
		"In town, everyone gives me a wide berth. You're about to learn why.",
		"The guards keep an eye on me in every city. You'd have done well to copy them.",
	},
	["cls.warlock.battle.w06.007"] = {
		"I name you, and the naming sticks. That's the whole of a curse.",
		"A curse is only a promise made in the wrong language. Here is mine.",
		"You'll feel this one tomorrow, if you get a tomorrow.",
	},
	["cls.warlock.battle.w06.008"] = {
		"Every spell I cast was taught, a long way back, by something that wanted this world burned. I try not to think about that mid-fight.",
		"The power comes from the Legion's side of the ledger. I turn it on whoever stands in front of me, and I keep the books honest.",
	},
	["cls.warlock.battle.w06.009"] = {
		"At it. And remember who holds your leash.",
		"To work, servant. Your eyes on the enemy, not on me.",
		"Go and be useful. I'll be behind you, holding the other end of the chain.",
	},
	["cls.warlock.battle.w06.010"] = {
		"snaps {g:his|her} fingers once, and the demon at {g:his|her} side moves forward with poor grace.",
		"waves the demon ahead without looking at it, the way one sends a dog after a thrown stick.",
	},
	["cls.warlock.battle.w06.011"] = {
		"A demon? Wonderful. I know exactly how your kind thinks, and I'm not impressed.",
		"The Nether is a long way off. Let me send you back the short way.",
		"I've read the contracts your kind draws up. You cheat on the third clause, every time.",
	},
	["cls.warlock.battle.w06.012"] = {
		"Already rotting, and still walking. Corruption will feel right at home in you.",
		"Death has had you once. Let's see if a curse finds anything left to spoil.",
	},
	["cls.warlock.battle.w06.013"] = {
		"You've a mind, so you've got fears. I only need to find one.",
		"A thinking creature. Good. Thinking creatures scare properly.",
	},
	["cls.warlock.battle.w06.014"] = {
		"Easy, beast. Nothing personal. You just picked the wrong warlock.",
		"Run home, animal. Or stay, and learn what a curse smells like.",
	},
	["cls.warlock.battle.w06.015"] = {
		"Cloth and a wand. If it gets close, I've already made a mistake.",
		"Keep the distance. This robe won't stop anything sharper than an opinion.",
		"Range is my armor. Everything else is just cloth.",
	},
	["cls.warlock.battle.w06.016"] = {
		"Let's see how you like a fire that hates you personally.",
		"Burn. This fire was lit somewhere far worse than here.",
		"Fire with a grudge. I'll let it introduce itself.",
	},
	["cls.warlock.battle.w06.017"] = {
		"Go on, run. I'll be here when you remember what you came for.",
		"I'd rather you ran away screaming. It's quieter for me in the end.",
		"Fear's an old friend of mine. I'll lend it to you for a few seconds.",
	},
	["cls.warlock.battle.w06.018"] = {
		"I'll be paying for this one in health. Better to spend mine than run dry of mana.",
		"Life for mana, the oldest trade I know. Mind the exchange rate.",
		"Tap the well I carry inside. Just don't tap it dry.",
	},
	["cls.warlock.battle.w06.019"] = {
		"You'll do. I needed a soul anyway.",
		"Right. You, then. I hope you're worth the reagents.",
		"Let's make this efficient. I have shards to fill and better things to curse.",
	},
	["cls.warlock.battle.w06.020"] = {
		"The old orc warlocks broke a world with this craft, the stories say. I'll settle for breaking you.",
		"Once, so the tale goes, this art turned a whole people green with fel. Today it only has to deal with you.",
	},
	["cls.warlock.battle.w06.021"] = {
		"Nobody will thank me for winning this. They'll just stand a little farther off afterward.",
		"Win or lose, I'll smell of sulfur after. People notice that more than they notice who saved them.",
	},
	["cls.warlock.battle.w06.022"] = {
		"I'm going to drink you down to the dregs.",
		"Your life looks wasted on you. I'll take it off your hands.",
		"Every hit you land, I'll take back from you, with interest.",
	},
	["cls.warlock.battle.w06.023"] = {
		"lowers {g:his|her} chin, and something like ink spreads across the whites of {g:his|her} eyes.",
		"tilts {g:his|her} head as if listening to someone just behind {g:him|her}, then nods and raises a hand.",
	},
	["cls.warlock.battle.w06.024"] = {
		"I'd sign you up for something unpleasant, but you'd never read the terms.",
		"Some demon, wherever it is, is taking notes on this fight. Let's give it nothing to laugh at.",
	},
	["cls.warlock.battle.w06.025"] = {
		"Curse, Corruption, then let the rot and the fire argue over it.",
		"Lay the slow things first. The fast things are for when it gets close.",
		"Slow poisons first, quick bolts after. The order matters more than the power.",
	},
	["cls.warlock.battle.w06.026"] = {
		"Last chance to walk away. After this, there's a curse in the conversation.",
		"Turn around. I'm told my company doesn't improve with time.",
	},
	["cls.warlock.battle.w06.027"] = {
		"If this one dies under the drain, I keep a piece of it. I try not to want that too much.",
		"My shard bag is lighter than I'd like. This one might fix that, and I wish the thought bothered me more.",
	},
	["cls.warlock.battle.w06.028"] = {
		"Close enough. I've stood in summoning circles with worse than you on the far side.",
		"I don't flinch. Flinching inside a circle gets you eaten.",
	},
	["cls.warlock.battle.w06.029"] = {
		"My servant's been sulking for hours. You'll cheer it up.",
		"Meet my associate. It doesn't like you, but it doesn't like anyone.",
	},
	["cls.warlock.battle.w06.030"] = {
		"Half my attention on the enemy, half on the thing I summoned. The day I forget the second half is the day it stops being mine.",
		"Watch the foe. Watch the demon. Never let either one see you blink.",
	},
	["cls.warlock.battle.w06.031"] = {
		"Bigger than me, stronger than me. Curses don't care about either.",
		"You're out of my league. Lucky for me, curses come in every size.",
	},
	["cls.warlock.battle.w06.032"] = {
		"You're barely worth the mana. I'll be economical.",
		"This won't need a curse. A harsh word and a bolt should do.",
	},
	["cls.warlock.battle.w06.033"] = {
		"points two fingers, and a ring of flame blooms around the foe before it can take another step.",
		"speaks a single harsh syllable, and the air around the foe catches like dry straw.",
	},
	["cls.warlock.battle.w06.034"] = {
		"If I die here, three different things will argue over who gets me. Let's not give them the satisfaction.",
		"Lose this, and I'm somebody's property. Better win.",
	},
	["cls.warlock.battle.w06.035"] = {
		"This won't be pretty. Nothing I do is pretty. It works, though.",
		"I don't fight fair. Fair is for people whose magic doesn't bite the hand that feeds it.",
	},
	["cls.warlock.battle.w06.036"] = {
		"Wand out, curses ready. Let's not make a saga of this.",
		"A few curses, a few wand shots, and we both go about our business. Well. One of us does.",
		"I'll keep this short and cheap. You don't merit the expensive spells.",
	},
	["cls.warlock.battle.w06.037"] = {
		"pulls back {g:his|her} sleeves with a flick, baring fingertips already stained dark.",
		"settles {g:his|her} weight on one heel and starts a low, rasping chant.",
		"spreads {g:his|her} fingers, and the light nearby seems to thin, as though something were drinking it.",
	},
	["cls.warlock.battle.w06.038"] = {
		"I'd warn you about the side effects, but you won't be around for them.",
		"Fair warning: everything I cast has side effects. Most of them are yours.",
		"There's a price for this fight. Good news: you're paying most of it.",
	},
	["cls.warlock.battle.w06.039"] = {
		"Whatever it is, it has a soul, or something close. I'll treat it as a resource. I hate how easy that's become.",
		"Look at it as a fight, not as a harvest. The day I stop telling the two apart, I'll have lost something.",
	},
	["cls.warlock.battle.w06.040"] = {
		"Shadow, shaped like a bolt, straight at you. No tricks in this part.",
		"Here comes the dark, by the most direct road.",
		"Something dark is coming your way. It's me, mostly.",
	},
	["cls.warlock.battle.w06.041"] = {
		"A thing of raw element. You've never been cursed, have you? Nobody bothers to.",
		"Fire, water, stone, it makes no difference. Rot gets into everything eventually.",
	},
	["cls.warlock.battle.w06.042"] = {
		"Your Light against my shadow, the oldest argument there is. I prefer my ending.",
		"Pray all you like. Curses are more patient than prayers.",
	},
	["cls.warlock.battle.w06.043"] = {
		"Someone from the trade. Let's see whose pact has the better small print.",
		"We're about to learn which of our demons lied. I'd bet on yours.",
	},
	["cls.warlock.battle.w06.044"] = {
		"One good hit and I'm on my knees. So nothing gets a good hit.",
		"I'm fragile. Everyone knows warlocks are fragile. The trick is keeping them too busy to notice.",
	},
	["cls.warlock.battle.w06.045"] = {
		"Scared yet? Give it a moment. I can be very persuasive.",
		"I'll send you running, then curse your back. It isn't noble. It works.",
	},
	["cls.warlock.battle.w06.046"] = {
		"flicks {g:his|her} wrist, and a gray smear settles over the foe like mildew on bread.",
		"murmurs, and a sickly stain creeps across the foe as if it had been left out in the damp too long.",
	},
	["cls.warlock.battle.w06.047"] = {
		"Everything I throw at you, I paid for first. Try to be worth it.",
		"Nothing I cast comes free. You'll see the price on your side too.",
	},
	["cls.warlock.farewell.w06.001"] = {
		"Farewell. If anything follows you out of here, it isn't mine.",
		"I'm off. Mind the dark corners; not all of them are mine to call back.",
		"Until next time. And don't open if something knocks using my voice.",
	},
	["cls.warlock.greet.w06.001"] = {
		"Greetings. Yes, it's exactly the trade you think it is. You can stop guessing.",
		"Well met. Shake hands if you dare; mine are only a little cold.",
	},
	["cls.warlock.heal.w06.001"] = {
		"My own health, poured into a demon. If anyone asks, I'm protecting an investment.",
		"I give up a little of myself so the servant doesn't break. Cheaper than starting over.",
		"Feeding the demon from my own reserves. Somewhere, a scholar is writing a very disapproving footnote.",
	},
	["cls.warlock.heal.w06.002"] = {
		"The thread runs from my hand to the demon, and along it goes something I'll have to earn back.",
		"Strange charity: I weaken myself to mend the thing that would devour me if the binding slipped.",
	},
	["cls.warlock.heal.w06.003"] = {
		"Hold still and drink. And don't get used to it.",
		"Here. Mine, not yours. Remember who's paying.",
		"Stop complaining and take it. I'm the one whose head is spinning.",
	},
	["cls.warlock.heal.w06.004"] = {
		"holds one hand toward the demon, and a sickly green thread of life runs out of {g:him|her} and into the creature.",
		"sways a little as the channel draws on {g:his|her} strength, eyes fixed on the demon it feeds.",
	},
	["cls.warlock.heal.w06.005"] = {
		"A servant is a tool. You sharpen tools, you mend them. You don't love them; you just can't afford to lose them halfway through the job.",
		"I keep the demon standing because the demon keeps me standing. That's the whole of our arrangement.",
	},
	["cls.warlock.heal.w06.006"] = {
		"It drinks my life without a scrap of gratitude. Honestly, I'd think less of it if it thanked me.",
		"No thanks from the demon, of course. A thank-you would mean it owed me something, and it would sooner die.",
	},
	["cls.warlock.heal.w06.007"] = {
		"My own kind of work, cracked in my own fist. Nice when the craft pays its people back for once.",
		"Someone made this stone for exactly this moment. Foresight tastes faintly of sulfur.",
		"Made from a shard, spent in a breath. The only investment of mine that always returns.",
	},
	["cls.warlock.heal.w06.008"] = {
		"crushes the healthstone in {g:his|her} palm, and the glow seeps into skin and wound alike.",
		"breaks the green stone with a practiced twist and lets it do the rest.",
	},
	["cls.warlock.heal.w06.009"] = {
		"One stone, one second chance. I keep count of both.",
		"Soul to stone, stone to flesh. Everything's a conversion, if you know the rates.",
	},
	["cls.warlock.heal.w06.010"] = {
		"An alchemist's honest work. How refreshing, in every sense.",
		"No pact, no price but the coin. I almost don't trust it.",
	},
	["cls.warlock.heal.w06.011"] = {
		"Just a potion. It's restful, sometimes, to heal the way everyone else does.",
		"A vial, a swallow, nothing owed to anyone. I should do this more often.",
	},
	["cls.warlock.heal.w06.012"] = {
		"Mend myself first. Everything I hold on a leash holds only as long as I do.",
		"Me first. Not from vanity: everything I've bound depends on my staying upright.",
	},
	["cls.warlock.heal.w06.013"] = {
		"A priest would kneel and thank someone. I just check that it worked.",
		"No prayer, no thanks. A mended thing is a mended thing.",
	},
	["cls.warlock.heal.w06.014"] = {
		"glances around before the mending, as if someone might object to how it's done.",
		"keeps the mending brief and unremarkable, the way {g:he|she} does everything people might frown at.",
	},
	["cls.warlock.heal.w06.015"] = {
		"Everything I mend, I mend with something that was never meant for mending. It works anyway. That's the unsettling part.",
		"Fel and shadow, put to a gentle use. They don't seem to mind. I do, a little.",
	},
	["cls.warlock.heal.w06.016"] = {
		"Done. Now, where was I? Ah yes: ruining someone's day.",
		"Patched. The curses won't cast themselves.",
	},
	["cls.warlock.heal.w06.017"] = {
		"Someone nearby always pays the price. Today, at least, I get to choose who.",
		"Mending on credit, as always. The bill comes later, in some form or other.",
	},
	["cls.warlock.heal.w06.018"] = {
		"Look at me, healing things. Better not let it get around; I have a reputation.",
		"If anyone saw me mending, they'd assume a trick. Fine by me.",
	},
	["cls.warlock.heal.w06.019"] = {
		"Steady, now. A shaking hand spills more than it gives.",
		"Slow and even. Rushed mending leaves gaps the next blow finds.",
	},
	["cls.warlock.heal.w06.020"] = {
		"Every mending leaves my fingers colder. I can't tell if it's the craft, or me.",
		"It works. It always works. I wish that comforted me more than it does.",
	},
	["cls.warlock.jest.w06.001"] = {
		"I'd tell you a joke about demons, but the punchline takes three days to stop burning.",
		"What's the difference between a warlock and a moneylender? The warlock reads you the terms.",
	},
	["cls.warlock.levelup.w06.001"] = {
		"More power in my hands, so more weight on the will that holds them. If the two stop growing together, I'm finished.",
		"The craft grows, and the leash has to grow with it. That's the part of every step up that nobody sees.",
	},
	["cls.warlock.levelup.w06.002"] = {
		"Another step deeper into the craft. Somewhere, a fresh offer is already being drafted in my name.",
		"Stronger again. I expect new proposals from the other side any moment; they follow each step like peddlers after a pilgrim.",
	},
	["cls.warlock.lowhp.w06.001"] = {
		"Healthstone. Now, before my pride gets in the way.",
		"If there's a healthstone in this bag, this is its moment.",
		"Healthstone. Please tell me I remembered to make one.",
	},
	["cls.warlock.lowhp.w06.002"] = {
		"That last Life Tap was greedy. Note it. Survive first, then note it.",
		"I've spent too much of myself. The mana's there and the body isn't. Bad arithmetic.",
		"Stop tapping. Stop. There's nothing left in the well to trade.",
	},
	["cls.warlock.lowhp.w06.003"] = {
		"Draw it off me, servant. That's an order, not a request.",
		"Get in its way and stay there. That's what the binding is for.",
		"If I fall, you go home in pieces. Remember that, and fight.",
	},
	["cls.warlock.lowhp.w06.004"] = {
		"Run! Go on, run, and give me a moment to think.",
		"Away with you. Be afraid somewhere over there.",
		"Fear, now. I need the room more than I need the dignity.",
	},
	["cls.warlock.lowhp.w06.005"] = {
		"Drink from it. Its life for mine, faster than it can take mine back.",
		"Pull. Keep pulling. Whatever it has left, it owes me now.",
	},
	["cls.warlock.lowhp.w06.006"] = {
		"Small setback. Large, actually. Let's call it medium.",
		"I'm fine. In my trade, this is what fine looks like.",
		"This was not in the plan. The plan was mostly cursing.",
	},
	["cls.warlock.lowhp.w06.007"] = {
		"If I die now, someone on the other side will be very pleased. I refuse to please them.",
		"I can feel them leaning in, the ones I owe. Back off. I'm still paying in installments.",
	},
	["cls.warlock.lowhp.w06.008"] = {
		"staggers, a hand pressed to {g:his|her} side, and the violet glow around {g:his|her} fingers flickers like a failing lamp.",
		"drops to one knee, and for a moment the dark gathered around {g:him|her} grows thin and ragged.",
	},
	["cls.warlock.lowhp.w06.009"] = {
		"Wounds bring out the worst in me. The worst for you, I mean.",
		"Hurt me again. I'll put every bit of it into the curse.",
		"Every wound you give me, the shadow writes down.",
	},
	["cls.warlock.lowhp.w06.010"] = {
		"Focus. Panic is a door, and everything I've bargained with knows where it is.",
		"Calm. Cold. A frightened warlock is a demon's meal. A calm one is its master.",
	},
	["cls.warlock.lowhp.w06.011"] = {
		"Death Coil, and a moment's peace. Let's not waste either.",
		"Back! Take this, and the terror that comes with it.",
	},
	["cls.warlock.lowhp.w06.012"] = {
		"I'd like it on the record that this is not how I pictured it going.",
		"Well, I'm learning. Mostly about what not to do.",
	},
	["cls.warlock.lowhp.w06.013"] = {
		"If I go down here, I hope I remembered the soulstone.",
		"Down to the last scraps. If the soulstone's on me, now would be a fine time to learn that it works.",
	},
	["cls.warlock.lowhp.w06.014"] = {
		"hisses a command, and the demon lurches into the path of the next blow.",
		"stumbles back behind the demon, one hand already sketching a desperate sign.",
	},
	["cls.warlock.lowhp.w06.015"] = {
		"I'm told warlocks are hard to kill. Let's test the rumor.",
		"Hard to kill, that's the reputation. Time to live up to it.",
	},
	["cls.warlock.lowhp.w06.016"] = {
		"To die like this, to something that doesn't even know what I gave up for power? No.",
		"All those bargains, and it ends like this? No. I won't give them the cheap ending.",
	},
	["cls.warlock.lowhp.w06.017"] = {
		"Give me some of that life back. You weren't using it well anyway.",
		"I'll be taking that health back now. All of it, if you don't mind.",
		"Your life, my wounds. A fair swap, by my reckoning.",
	},
	["cls.warlock.lowhp.w06.018"] = {
		"presses a hand to a fresh wound and mutters an old, ugly word, and the pain seems to flinch from it.",
		"sways, teeth bared, as a faint fel glow crawls up {g:his|her} arms like a fever.",
	},
	["cls.warlock.lowhp.w06.019"] = {
		"My own spells hurt worse than you do. Keep trying.",
		"My own fire has burned me worse than this. You'll have to do better.",
	},
	["cls.warlock.muse.w06.001"] = {
		"The grimoires never shout. The dangerous pages are the ones written in the calmest hand.",
		"I've learned to distrust any book that reads too easily. The worst of them practically turn their own pages.",
		"Some pages I read once and close for good. Not because I didn't understand them. Because I did.",
	},
	["cls.warlock.muse.w06.002"] = {
		"Dark arts, forbidden pacts, and I still can't get the ash out of a sleeve.",
		"Every warlock's robe ends up the same color in the end: scorched at the cuffs.",
		"I can call fire out of nothing, and I still haven't found a tailor who'll mend these cuffs without asking how they burned.",
	},
	["cls.warlock.muse.w06.003"] = {
		"Fel fire burns the wrong color and keeps the wrong hours. It took me a long while to stop flinching at my own hands.",
		"The fire I call warms nothing. It only consumes. I try to keep the difference in mind whenever I sit by an ordinary one.",
		"A real fire wants wood. Mine wants something else entirely, and it has never told me exactly what.",
	},
	["cls.warlock.muse.w06.004"] = {
		"The demon tests the leash every day. Small tugs, never a real pull. It isn't looking for weakness; it's teaching me to stop noticing.",
		"My servant obeys perfectly, which is exactly why I watch it. Perfect obedience is a performance.",
		"The day I stop checking the bindings is the day the demon starts. So I check them, every single day.",
	},
	["cls.warlock.muse.w06.005"] = {
		"Merchants count my change twice. Once for the coins, once to make sure none of them is warm.",
		"Shopkeepers wrap my purchases remarkably fast. I believe it's meant as a courtesy.",
		"Funny how quickly a merchant's prices settle down once I stop smiling.",
	},
	["cls.warlock.muse.w06.006"] = {
		"Every word of my craft was spoken first by the Legion. I turn their own words against them. They must find that very annoying.",
		"I learned my spells from the enemy's own grammar. There's no better way to win an argument with someone.",
		"The power comes from the Burning Legion. The intent I keep for myself. That's the one part of the trade I never sell.",
	},
	["cls.warlock.muse.w06.007"] = {
		"mutters a short word, stops halfway, and begins again more slowly, as if the first attempt had been overheard.",
		"checks the clasp of a small pouch, then checks it again, and only then lets it hang from {g:his|her} belt.",
		"rubs {g:his|her} fingertips together until the faint violet stain on them fades, and keeps rubbing a while after.",
	},
	["cls.warlock.muse.w06.008"] = {
		"Kindness makes me suspicious. I spend all day around things that smile before they ask.",
		"When a stranger is friendly, I look for the clause. Old habit of the trade. It's ruined a few good evenings.",
		"I don't trust easily. I bargain with liars for a living; it would be strange if some of it hadn't rubbed off.",
	},
	["cls.warlock.muse.w06.009"] = {
		"Guards have a particular way of not looking at me. It takes more effort than staring, and they manage it every time.",
		"I can feel a guard's eyes settle on my back the moment I pass. They never quite leave until I turn a corner.",
		"Nobody stops me, nobody questions me. They just watch, the way you'd watch a lit candle near the curtains.",
	},
	["cls.warlock.muse.w06.010"] = {
		"No one forced this road on me. I'd like that remembered, by the demons most of all.",
		"I wasn't seduced, whatever the stories say. I read the terms, I weighed them, I signed. That's worse, or better. I'm still deciding.",
		"It was a choice. If it goes wrong, it'll be my choice that went wrong, and I'll not blame the voices for it.",
	},
	["cls.warlock.muse.w06.011"] = {
		"Half my bags are soul shards. The other half is whatever I could fit around them.",
		"Other people carry spare boots. I carry spare souls. Packing is very different for us.",
		"If you ever need to borrow a soul shard, ask. I seem to have collected a small quarry of them.",
	},
	["cls.warlock.muse.w06.012"] = {
		"I only take the soul at the very end, when there's nothing left for it to do here. I tell myself that counts for something.",
		"A shard is a last breath I didn't let go to waste. Put that way, it almost sounds thrifty.",
		"Whatever was in the shard, it didn't choose to be there. I keep it wrapped and I don't spend it lightly. That's the least I owe.",
	},
	["cls.warlock.muse.w06.013"] = {
		"Healthstone? Take one. Don't ask what went into it, and it'll do its job without complaint.",
		"I hand out healthstones like a grandmother hands out sweets. Fewer people thank me, but more of them live.",
		"A green stone for your pocket. When it all goes wrong, squeeze it. No, it isn't a gift; it's an investment in you staying alive.",
	},
	["cls.warlock.muse.w06.014"] = {
		"Most of my work happens after I've stopped casting. I plant something, step back, and let time do the cruel part.",
		"A curse rewards the patient. I never had much patience before; the craft taught it to me, one slow wound at a time.",
		"Other casters want results at once. I'm content to watch the clock work for me.",
	},
	["cls.warlock.muse.w06.015"] = {
		"To put terror in someone's head, you have to know the shape of it from the inside. I know it very well.",
		"When I make a foe run screaming, I feel no triumph. I know where that fear comes from. I've visited.",
		"Fear is the easiest spell I know. It's also the one I'd least like turned back on me.",
	},
	["cls.warlock.muse.w06.016"] = {
		"The orcs paid for the first pacts with a whole green world. Every warlock should know that bill, whoever they are, wherever they come from.",
		"The Shadow Council taught a people to drink from the wrong cup. The craft I practice remembers its teachers, and so must I.",
		"Before me there was Gul'dan, and a world drained dry for his ambition. I keep that name near, the way a sailor keeps a reef on the chart.",
	},
	["cls.warlock.muse.w06.017"] = {
		"Anger makes the fire bigger and the leash shorter. I've learned to cast cold.",
		"A furious warlock is a short-lived one. I keep my temper the way others keep their purse: close, and counted.",
		"The craft runs on will, not rage. Rage is just will that's forgotten who's in charge.",
	},
	["cls.warlock.muse.w06.018"] = {
		"Have you noticed where they put warlock trainers, in every city? Cellars, caves, back rooms. Never a window.",
		"Every city teaches my craft somewhere below street level. The others get towers and cathedrals. We get damp.",
		"Somewhere in each capital, down a stair nobody admits to using, there's a teacher of my art. The rent is cheap, I imagine.",
	},
	["cls.warlock.muse.w06.019"] = {
		"The tools are wicked. I've never claimed otherwise. Watch what the hand does with them before you judge it.",
		"Yes, it's demon magic. Fire is fire, though, when it's standing between you and the thing with teeth.",
		"Judge the work, not the workshop. Mine's ugly, I'll grant you.",
	},
	["cls.warlock.muse.w06.020"] = {
		"The demon is the only one who never asks me to explain myself. It already knows, and it doesn't care. Oddly restful.",
		"Company that doesn't judge me and can't be trusted. I've had worse among the living.",
		"Often the demon is the only presence near me. I keep the conversation short and the terms clear.",
	},
	["cls.warlock.muse.w06.021"] = {
		"The trainers say a warlock earns a steed one day without spending a copper on the beast. Free. In my line of work, that word makes me nervous.",
		"A horse that costs no gold, they promise, if I keep at it. I'll believe it when I see what it eats.",
	},
	["cls.warlock.muse.w06.022"] = {
		"Nobody can tell me where a warlock's soul goes at the end. I have a fair idea who'd like to decide.",
		"Other people fear the dark after death. I'm more worried about the company in it.",
		"When my time comes, I'd like to be somewhere very bright and very crowded. Somewhere hard to be fetched from.",
	},
	["cls.warlock.muse.w06.023"] = {
		"turns {g:his|her} gloves inside out, shakes a pinch of gray ash from each finger, and pulls them back on.",
		"brushes a fine film of soot from {g:his|her} sleeves with the patience of long practice.",
	},
	["cls.warlock.muse.w06.024"] = {
		"I turn my own health into power so often now that I barely notice the trade. That should frighten me more than it does.",
		"A little of my life for a little more craft. I make the exchange without thinking, the way others reach for a waterskin.",
		"Others guard their health. I spend mine, carefully, like a traveler who knows the next town is far.",
	},
	["cls.warlock.muse.w06.025"] = {
		"Mages study the arcane for a lifetime. I just asked someone who already knew. The price was steeper, granted.",
		"The mages have towers and libraries. I have a contract and a very persuasive tutor from somewhere else.",
	},
	["cls.warlock.muse.w06.026"] = {
		"Some days I picture setting it all down: the books, the circle, the voices. Then I picture what would come to pick it up.",
		"I could walk away from the craft. I'm almost sure of it. The almost is what keeps me careful.",
		"There's no leaving this trade clean. But there's practicing it clean, and that much I can choose every day.",
	},
	["cls.warlock.muse.w06.027"] = {
		"Whisper all you like. My answer hasn't changed since the first day, and it won't change for the last.",
		"They offer more every season, as if my price were simply too high for them yet. It isn't a price. It's a wall.",
	},
	["cls.warlock.muse.w06.028"] = {
		"The demon has opinions about everything I do. It shares them by staring. I've grown used to being reviewed.",
		"If my servant ever learned to sigh, I think I'd have to banish it on principle.",
		"My demon watches me eat with open contempt. I've decided to take it as a compliment to the cooking.",
	},
	["cls.warlock.muse.w06.029"] = {
		"Draining a foe's life leaves no taste, no warmth, nothing to savor. That's a mercy. If it were pleasant, I'd worry.",
		"I pull the life out of my enemies and feel it settle in me like borrowed clothes. It fits. I'd rather it didn't.",
	},
	["cls.warlock.muse.w06.030"] = {
		"Children always stare at me. The brave ones ask if I can make fire come out of my hands. I say no. It saves a world of trouble.",
		"When children ask if I keep a monster, I tell them the truth: not in my pocket.",
	},
	["cls.warlock.muse.w06.031"] = {
		"I sleep lightly. Not from fear; from manners. It's rude to be caught unawares by your own guests.",
		"My dreams get visitors I never invited. I've learned to be poor company, and most of them leave early.",
		"Rest is a skill for people like me. You learn to close your eyes and keep one door bolted.",
	},
	["cls.warlock.muse.w06.032"] = {
		"I could reach further. Every warlock can, a little further each time. The art is in stopping where you meant to.",
		"Ambition is the doorway they use. I keep mine small and plain, with a lock on it.",
	},
	["cls.warlock.muse.w06.033"] = {
		"watches the demon out of the corner of {g:his|her} eye for a long moment, then looks away as if nothing had passed between them.",
		"says a single quiet word to the demon, and the creature lowers its gaze, slowly, with visible reluctance.",
		"turns, without hurry, to face the demon whenever it drifts behind {g:him|her}.",
	},
	["cls.warlock.muse.w06.034"] = {
		"If anyone ever offers to teach you my trade, say no the first time. If you still want it after a month, then come ask me why.",
		"People ask how to start in the craft. I tell them to reread every contract they've ever signed, twice. Most of them go home.",
	},
	["cls.warlock.muse.w06.035"] = {
		"The devout look at me as if I were a sum they can't make come out right. Fair enough. Some days I can't either.",
		"A priest's smile goes stiff when I come near. I don't hold it against them. They can see the paperwork.",
	},
	["cls.warlock.muse.w06.036"] = {
		"Names have weight on the other side. I give mine to no one there, and I'm careful how often I say it here.",
		"Every demon I've dealt with wanted my name first. So I've grown fond of being called nothing at all.",
	},
	["cls.warlock.muse.w06.037"] = {
		"Seeing through a demon's eye is useful and unpleasant. Everything looks like something to eat.",
		"When I send the eye out, I come back with the view and a faint hunger that isn't mine. I've learned to wait for it to pass.",
	},
	["cls.warlock.muse.w06.038"] = {
		"Binding a demon that doesn't want to be bound is a contest of nerves. The trick is to be the less frightened party, or to look it.",
		"Every demon I've bound was sure, right to the end, that I'd lower my eyes first. It's a useful belief. I let them keep it.",
	},
	["cls.warlock.muse.w06.039"] = {
		"People think we warlocks never laugh. We do. Usually right before someone else stops.",
		"I do have a sense of humor. It just tends to arrive with a faint smell of sulfur.",
	},
	["cls.warlock.muse.w06.040"] = {
		"People rarely sit close to me. When one does, without flinching, I remember the face for a long while.",
		"I've found friends in this trade, a few. They're the ones who ask what it costs and then actually wait for the answer.",
		"Being trusted by someone who knows what I do is worth more than any pact. It doesn't happen often. I keep it carefully.",
	},
	["cls.warlock.muse.w06.041"] = {
		"The first thing they teach us is a bolt of shadow. Not a ward, not a cure. It tells you a great deal about the curriculum.",
		"Mages start with fire, priests with a prayer. We start with shadow thrown at someone's face. Honest, at least.",
	},
	["cls.warlock.muse.w06.042"] = {
		"Some of my spells burn me too. I cast them anyway, and I don't pretend that says anything good about me.",
		"There's a fire I can call that doesn't care which of us it eats. I keep it for the moments when I don't either.",
	},
	["cls.warlock.muse.w06.043"] = {
		"The demon wants one thing from me, and it's never in a hurry about it. Its patience is the most frightening thing it owns.",
		"My servant doesn't hate me. Hate would be easier to manage. It simply waits, the way water waits for a crack.",
	},
	["cls.warlock.muse.w06.044"] = {
		"counts soul shards into a small cloth bag, one by one, and ties it shut with a double knot.",
		"sorts a handful of soul shards by some measure only {g:he|she} understands, and sets one apart from the rest.",
	},
	["cls.warlock.muse.w06.045"] = {
		"Every summoning leaves me hollow for an hour. I've stopped calling it fatigue; it's more like a door left ajar.",
		"Calling a servant takes something out of me that sleep doesn't quite put back. I just don't know yet what it is.",
	},
	["cls.warlock.muse.w06.046"] = {
		"Something goes missing, something catches fire, a cow stops giving milk. Somehow it's always the warlock's fault.",
		"Yes, I'm the warlock. No, I didn't do whatever it was. I'd have done it better.",
	},
	["cls.warlock.muse.w06.047"] = {
		"I trade in souls every day: other people's, fragments, leftovers. My own stays off the table. That's the one rule I'd die for.",
		"Everything I own is for sale to the right buyer, except the thing they want most. Let them keep wanting.",
	},
	["cls.warlock.muse.w06.048"] = {
		"Animals don't trust me. Dogs bristle, birds go quiet. I've stopped taking it personally. Mostly.",
		"Beasts can smell the company I keep. I'd give a good deal for a cat that didn't arch its back at me.",
	},
	["cls.warlock.muse.w06.049"] = {
		"Cloth robe, no shield, no blade worth the name. People assume I'm defenseless. I let them assume for as long as it's useful.",
		"I don't wear armor. I wear consequences.",
	},
	["cls.warlock.muse.w06.050"] = {
		"Look at who practices this art: humans, gnomes, orcs, the Forsaken. As different as can be, and every one of us wanted the same dangerous thing.",
		"The craft doesn't care what body you were born in, or whether you were born twice. It puts the same question to all of us.",
	},
	["cls.warlock.muse.w06.051"] = {
		"Give me a little room when I work. Not for my sake. Things like to reach out of the circle, and they aren't fussy about whom they touch.",
		"Stand behind me, not beside me. What I call doesn't always know a friend from a meal.",
	},
	["cls.warlock.muse.w06.052"] = {
		"What they promise changes as I grow. First it was strength. Lately it's been peace and quiet, which is far more dangerous.",
		"They've stopped offering me power. Now they offer rest. That's how I know they've been paying attention.",
	},
	["cls.warlock.muse.w06.053"] = {
		"rests a while, the demon crouched nearby, and neither of them seems inclined to break the silence.",
		"lets the demon settle close, as one might a dog of uncertain temper, and goes back to {g:his|her} own thoughts.",
	},
	["cls.warlock.muse.w06.054"] = {
		"In some cities, they say, warlocks are tolerated the way a smith tolerates a burn: something that comes with useful work.",
		"Every capital needs us and none of them wants to say so. We're the poison in the healer's cabinet: locked away, labeled, never thrown out.",
	},
	["cls.warlock.muse.w06.055"] = {
		"It's the constant attention that wears me down. Not the spells, not the fights. Never once being allowed to stop watching.",
		"Other people get to be careless now and then. I've forgotten what that's like, and I'm not certain I miss it.",
	},
	["cls.warlock.muse.w06.056"] = {
		"When the fire I call stands between a stranger and a blade, I feel almost clean. Almost is a lot, in my trade.",
		"Every so often the craft does something plainly good. I hold on to those days the way others hold on to a prayer.",
	},
	["cls.warlock.muse.w06.057"] = {
		"Does it have a name? Yes. Do I use it? Only when I want its attention, which is less often than you'd think.",
		"No, you may not pet it. You may keep all your fingers instead. I think that's a fair trade.",
	},
	["cls.warlock.muse.w06.058"] = {
		"Between this world and the others lies what the old texts call the Twisting Nether. I've only ever looked at it sideways. That's plenty.",
		"Everything I call comes across the Nether, and each one trails a little of it behind. I feel it afterward, at the edges of my sight.",
	},
	["cls.warlock.muse.w06.059"] = {
		"I've sworn never to sell another person's soul for my own gain. Demons find that clause hilarious. I find it essential.",
		"My pacts carry one condition nobody else bothers to write: no innocent pays my debts.",
	},
	["cls.warlock.muse.w06.060"] = {
		"Hunters love their beasts, and the beasts love them back. My companion tolerates me, under contract. It's a different sort of household.",
		"A hunter's beast would die for its master. Mine would watch with interest. We both know where we stand.",
	},
	["cls.warlock.muse.w06.061"] = {
		"If I could tell one thing to whoever is just starting out in this art, it would be this: the small bargains are the ones that add up.",
		"Beginners fear the great pacts. They should fear the small ones; nobody reads those carefully.",
	},
	["cls.warlock.muse.w06.062"] = {
		"catches the demon reaching for something it shouldn't, and stops it with one raised finger and no words at all.",
		"clicks {g:his|her} tongue once, and the demon, halfway into some mischief, abandons it with a sullen look.",
	},
	["cls.warlock.muse.w06.063"] = {
		"The Legion still has servants in this world: cults, satyrs, fools in hoods. Someone who speaks their language has to answer them.",
		"There are cultists out there who think they do what I do. They don't. They've forgotten whose hand belongs on the chain.",
	},
	["cls.warlock.muse.w06.064"] = {
		"No, I won't light your hearth. Well. Fine. But don't cook on it.",
		"Everyone wants a warlock around until there's a warlock at the table.",
	},
	["cls.warlock.muse.w06.065"] = {
		"I keep a soulstone ready for whoever stands nearest to me. It's the closest thing to a kind word I know how to give.",
		"A stone that holds a door open past death, handed to a friend before a fight. Strange gift. The only kind my craft makes.",
	},
	["cls.warlock.muse.w06.066"] = {
		"With two helpers and a shard I can pull a friend across half a continent. Nobody ever asks what lies on the other side of that doorway.",
		"I can shorten anyone's road to nothing at all. People thank me and never once wonder which way they came through.",
	},
	["cls.warlock.muse.w06.067"] = {
		"I speak a word over a living thing and it begins, quietly, to spoil. That I can do this is not the strange part. That it comes so easily is.",
		"Rot is the humblest of my spells. No light, no noise. Just a word, and the slow work of undoing.",
	},
	["cls.warlock.muse.w06.068"] = {
		"A leash has two ends. I hold one; I've never been fully certain what holds the other, beyond the demon itself.",
		"The binding ties the demon to me, and me to it. People see only the first half. The second half keeps me up at times.",
	},
	["cls.warlock.muse.w06.069"] = {
		"The ward I wear is borrowed from the other side: a skin that isn't mine, laid over mine. It fits better than I'd like.",
		"My protection comes from a demon's hide, more or less. I try not to think about the tailoring.",
		"Other casters armor themselves in frost or prayer. Mine has an owner somewhere, and I hope it never wants it back.",
	},
	["cls.warlock.muse.w06.070"] = {
		"Say 'demonology' in a crowded hall and watch it empty. Say 'the study of old texts' and you're asked to dinner. Same work.",
		"Call me a student of forbidden languages, if 'warlock' sticks in your throat. I answer to both.",
		"Names matter. A warlock is feared; a consultant in difficult matters gets paid in advance.",
	},
	["cls.warlock.muse.w06.071"] = {
		"Nobody forgets the first time the circle answers. Whatever comes through looks at you as if it already knows how your story ends.",
		"The first summoning is the one they warn you about, and the warning is never enough. You learn the rest by holding still while it studies you.",
		"I remember how quiet everything went the first time something answered my call. The silence of being noticed.",
	},
	["cls.warlock.muse.w06.072"] = {
		"reads by the faint violet glow cupped in one palm, turning the pages with the other hand.",
		"holds a small, sickly flame above an open book, just long enough to find the line {g:he|she} was looking for.",
		"mouths the words of a page in silence, one finger keeping the place, the other hand curled as if around something hot.",
	},
	["cls.warlock.muse.w06.073"] = {
		"What frightens me isn't the demons. It's how ordinary they've started to seem.",
		"The day the craft feels normal is the day I'm in trouble. Some days it already does.",
		"I used to shiver when the circle opened. Now I only check the edges. I can't decide whether that's mastery or rot.",
	},
	["cls.warlock.muse.w06.074"] = {
		"If the Legion ever comes back in force, it'll find people like me waiting, who know its tricks from the inside.",
		"Let the Legion come. Its own fire will be the first thing thrown back at it.",
		"I've studied the enemy longer than most soldiers have. When it comes, I'll know where it's soft.",
	},
	["cls.warlock.muse.w06.075"] = {
		"Every so often I test myself: do I still like a good song, fresh bread, a stupid joke? So far, yes. I keep testing.",
		"I keep small pleasures on purpose. A good meal, a clean shirt, someone's laugh. They're anchors, and I need every one.",
		"The day I stop enjoying ordinary things, someone should take my books away. I've told myself as much.",
	},
	["cls.warlock.muse.w06.076"] = {
		"After bargaining with demons, haggling over a pair of boots is child's play.",
		"Merchants think they're tough negotiators. They've never sat across from someone who could wait a thousand years.",
		"I've read contracts written by creatures older than mountains. Your price list doesn't scare me.",
	},
	["cls.warlock.pet_call.w06.001"] = {
		"{pet}: perfectly punctual, sulk included. Some things the other side teaches well.",
		"{pet} turns up wearing the face of something that had other plans.",
	},
	["cls.warlock.pet_call.w06.002"] = {
		"The binding pulls tight as {pet} steps through. I feel it in my wrists, like a leash wound twice.",
		"{pet} is here, and so is the weight of keeping the demon here. I never forget the second part.",
	},
	["cls.warlock.pet_call.w06.003"] = {
		"Every time I call, some part of me hopes nothing answers. Something always does: {pet}.",
		"{pet} comes through the gap between worlds, and the gap takes its time closing.",
	},
	["cls.warlock.pet_call.w06.004"] = {
		"{pet} looks at me as if I'd interrupted something important. Demons have no important things. I checked.",
		"{pet} surveys the place like a landlord. Nothing here belongs to you, let's be clear.",
	},
	["cls.warlock.pet_call.w06.005"] = {
		"{pet} first, questions later. In my line of work, you summon before you need to.",
		"A servant summoned early is worth two summoned in a panic. {pet}, take your place.",
	},
	["cls.warlock.pet_call.w06.006"] = {
		"A new pact still has its edges. {pet} keeps testing them, and I keep pointing out where they are.",
		"{pet} and I haven't settled yet who should fear whom. I have an opinion.",
	},
	["cls.warlock.pet_call.w06.007"] = {
		"{pet} arrives and simply waits. No sneer, no test. I'm not sure whether that should worry me.",
		"Longer together than most pacts last. {pet} takes its place as if it had always had one.",
	},
	["cls.warlock.pet_call.w06.008"] = {
		"There's {pet}. Not the company most would choose, but it keeps the wolves off.",
		"{pet} at my side, and anyone with sense keeps their distance. Useful.",
	},
	["cls.warlock.pet_call.w06.009"] = {
		"Lonely work, this craft. {pet} doesn't change that, but it fills the silence with something.",
		"{pet} is no friend. Still, the quiet was getting heavy.",
	},
	["cls.warlock.pet_call.w06.010"] = {
		"A smell of scorched stone, and {pet} is standing where nothing stood.",
		"Brimstone, a flicker, {pet}. The order never changes.",
	},
	["cls.warlock.pet_call.w06.011"] = {
		"I speak the words and {pet} answers. Somewhere, something else heard them too, and decided to wait.",
		"{pet} through the circle. I always count to three afterward, in case anything followed.",
	},
	["cls.warlock.pet_call.w06.012"] = {
		"{pet} has opinions about where I've taken us. It keeps them to itself, which is the most I can ask.",
		"On my word, {pet}. Not yours. We'll keep going over that until it sticks.",
	},
	["cls.warlock.pet_call.w06.013"] = {
		"{pet} takes the front. I take the price. That's how we divide the labor.",
		"There, {pet}. Between me and whatever comes next.",
	},
	["cls.warlock.pet_call.w06.014"] = {
		"Some days I command the demon. Some days it feels the other way round. Today we settle it at once.",
		"{pet} answers. Not out of loyalty: out of terms. I never let myself confuse the two.",
	},
	["cls.warlock.pet_call.w06.015"] = {
		"{pet}. Good. I'd had enough of doing all the work.",
		"{pet}, at last. Someone else can take the first hit.",
	},
	["cls.warlock.pet_call.w06.016"] = {
		"{pet} no longer waits for the whole incantation. Half the words, and it's here. I'm not sure I like that.",
		"We've done this often enough that {pet} arrives already facing the right way.",
	},
	["cls.warlock.pet_call.w06.017"] = {
		"{pet} materializes with all the enthusiasm of a cat being bathed.",
		"Nobody is glad to see {pet} arrive, least of all the one arriving.",
	},
	["cls.warlock.pet_dismiss.w06.001"] = {
		"Back you go, {pet}. Don't wreck the place while you're over there.",
		"Off, {pet}. With my thanks, which you'll pretend not to want.",
	},
	["cls.warlock.pet_dismiss.w06.002"] = {
		"The binding slackens. I flex my hands; they always ache a little afterward.",
		"With {pet} gone, I can hear my own thoughts again, and wish I couldn't.",
	},
	["cls.warlock.pet_dismiss.w06.003"] = {
		"Rest is a strong word for whatever {pet} does over there. Recover, then. You'll be needed.",
		"{pet} goes. One less thing to watch from the corner of my eye.",
	},
	["cls.warlock.pet_dismiss.w06.004"] = {
		"{pet} slips away, and the shadows it stood in take a moment to remember they're only shadows.",
		"Where {pet} stood, the air still smells of something that doesn't belong to this world.",
	},
	["cls.warlock.pet_dismiss.w06.005"] = {
		"Alone again. It's quieter, and quiet has never been entirely safe for me.",
		"{pet} goes, and I'm left with the only company I can't dismiss: myself.",
	},
	["cls.warlock.pet_dismiss.w06.006"] = {
		"Go on, {pet}. I'll call. You'll come. We've done this long enough to skip the threats.",
		"{pet} lingers a moment before it goes. A demon's version of goodbye, I suppose.",
	},
	["cls.warlock.pet_dismiss.w06.007"] = {
		"And {pet} is gone. Somewhere, a hellish realm groans at the homecoming.",
		"Back home, {pet}. Go frighten something your own size.",
	},
	["cls.warlock.pet_grief.w06.001"] = {
		"{pet} is torn back to where it came from. It'll return. That doesn't make this nothing.",
		"{pet} goes in a puff of smoke and spite. A few words will bring it back; the flinch I felt is mine to keep.",
	},
	["cls.warlock.pet_grief.w06.002"] = {
		"I didn't think I'd mind. {pet} gave way guarding me, and I mind.",
		"Servants die for their masters in the old stories. Nobody tells you how it feels on the other side of that.",
		"The debt with {pet} is settled, and even a debt I never wanted weighs something when it's paid.",
	},
	["cls.warlock.pray.w06.001"] = {
		"If anything kind is listening, and doesn't mind who's asking: keep my will steady and my hands my own.",
		"To anyone listening who isn't one of mine: let the leash hold one more day, and let it be my hand on it.",
	},
	["cls.warlock.quest_complete.w06.001"] = {
		"Finished. You may want to wash your hands after shaking mine. Most people do.",
		"Done. You can let your breath out now; I'm leaving.",
		"Job done, and I didn't summon a single thing in front of you. You're welcome.",
	},
	["cls.warlock.quest_complete.w06.002"] = {
		"Honest coin for honest work. It sits differently in the purse than anything the craft pays.",
		"A reward I can spend without wondering who else it belonged to. Rarer than it ought to be.",
		"Plain metal, plainly given. Nothing hums, nothing whispers. I almost don't trust it.",
	},
	["cls.warlock.quest_complete.w06.003"] = {
		"accepts the reward with a curt nod, and is already turning away before anyone can decide whether to thank {g:him|her} properly.",
		"counts the payment once, quickly, and slips it into a pouch well apart from the one {g:he|she} never opens in company.",
		"lets a small, dry smile cross {g:his|her} face at the reward, like someone collecting on a bet nobody else knew was placed.",
	},
	["cls.warlock.quest_complete.w06.004"] = {
		"The demon is unimpressed by honest work. That alone makes it worth doing now and then.",
		"My servant sulked through the whole errand. Nothing burned, nobody screamed. I call that a good day.",
		"No souls, no screams, just a job done well. The demon finds me deadly dull at times like these. Good.",
	},
	["cls.warlock.quest_complete.w06.005"] = {
		"That's settled. If you ever need something like it again, you know who'll do it without asking questions.",
		"Our business is done. Remember the name, in case you need a job done without fuss.",
		"There. Whatever people say about my kind, I keep my word to the letter.",
	},
	["cls.warlock.quest_complete.w06.006"] = {
		"Some of the people I help would rather someone else had done it. The help still counts.",
		"It's odd, being useful to people who'd never invite me in. I've made my peace with doing good from the doorstep.",
		"A thank-you said from a careful distance is still a thank-you. I've learned to accept them at any range.",
	},
	["cls.warlock.quest_complete.w06.007"] = {
		"Look at that: a reward, and nobody's soul in it. You people have such simple economies.",
		"Gold? How quaint. Where I usually bargain, they'd have asked for a memory or two.",
		"Coin is such a restful currency. It never asks to be fed.",
	},
	["cls.warlock.quest_complete.w06.008"] = {
		"Whatever else I've traded away, my word is still mine. Days like this prove it.",
		"A promise made, a promise kept. Demons hate it when I'm reliable; it ruins their best arguments.",
		"I said I'd do it, and it's done. The craft is full of loopholes; I like to keep a few things in my life without any.",
	},
	["cls.warlock.quest_complete.w06.009"] = {
		"blows a fleck of soot off the reward before pocketing it, out of a sort of courtesy.",
		"wipes {g:his|her} fingers before taking the payment, as if to spare it something.",
		"tucks the reward away with fingers that, for once, leave no soot behind, and looks faintly pleased about it.",
	},
	["cls.warlock.quest_complete.w06.010"] = {
		"Done. The craft lent a hand, as it always does, but the walking and the asking were all mine.",
		"The spells did their share. The patience was mine, and that's the part I'm proudest of.",
	},
	["cls.warlock.quest_complete.w06.011"] = {
		"Don't worry. Nothing followed me back. I checked twice.",
		"All done. And before you ask: no, nothing came back with me. Not this time.",
		"Finished. The circle's closed, the job's done, and everyone is still the shape they started.",
	},
	["cls.warlock.quest_complete.w06.012"] = {
		"The coin is fine. What I really collect is the next person who hears I can be trusted.",
		"Each finished job is a small stone set against the stories about my kind. I'm building a long wall.",
		"Let them talk about warlocks. Let them also say the work was finished, every bit of what was asked.",
	},
	["cls.warlock.quest_complete.w06.013"] = {
		"pockets the reward under the demon's covetous gaze, and pats the pouch shut with deliberate slowness.",
		"tucks the payment away while the demon follows every coin with its eyes, and pointedly ignores it.",
	},
	["cls.warlock.quest_complete.w06.014"] = {
		"One more good deed on the scale. I don't know who reads it, but I'd like the numbers to look better than they did.",
		"I set this one on the other pan of the scale. It's lighter than the pacts, but it isn't nothing.",
		"Every errand like this tips something back the other way. Not much. I take what I can get.",
	},
	["cls.warlock.quest_complete.w06.015"] = {
		"Relieved? Is it the job being done, or me being about to leave? No, don't answer.",
		"I'll be going. I know the relief you're about to feel; I'd like to be polite and not watch it.",
		"Finished. I'll see myself off. I gather that's the part you'll enjoy most.",
	},
	["cls.warlock.quest_complete.w06.016"] = {
		"I keep waiting for the hidden cost. With honest work, it seems, there isn't one. It'll take me a while to get used to that.",
		"No clause, no catch, no price I'll discover later. Plain jobs are a holiday for someone in my line.",
		"That's the whole of it? No second payment due later, in some other coin? Honest work is very strange.",
	},
	["cls.warlock.quest_complete.w06.017"] = {
		"makes a small mark on a scrap of parchment, crossing out one debt among many, then folds it away.",
		"folds a list of obligations one crease smaller, and tucks it back inside {g:his|her} robe.",
	},
	["cls.warlock.quest_complete.w06.018"] = {
		"Trust or no trust, the work gets done. I've stopped waiting for people to like me before I help them.",
		"Liking me was never part of the deal. Getting it done was. One out of two is fine.",
	},
	["cls.warlock.quest_complete.w06.019"] = {
		"On the other side, something is disappointed in me today. Good.",
		"A useful day, start to finish. I picture the voices sulking about it, and I enjoy that more than I should.",
		"A day of plain good work. The voices have gone very quiet about it, which I take as applause.",
	},
	["cls.warlock.quest_complete.w06.020"] = {
		"Done and dusted. Next time, send for me sooner; problems ripen fast.",
		"That's off your hands. Pay the warlock, forget the warlock. The usual arrangement.",
		"Settled. The details would only spoil your supper.",
	},
	["cls.warlock.quest_complete.w06.021"] = {
		"Whatever this pays, it goes on bread, new gloves and nothing at all that glows. Ordinary things have their charm.",
		"I'll spend what this brings on something dull and useful. It keeps me tied to the everyday world.",
	},
	["cls.warlock.quest_complete.w06.022"] = {
		"They'll forget my face by tomorrow and remember the work for a long time. That's the right way round.",
		"Let them remember the job and not the one who did it. The less a warlock's face is recalled, the better things go.",
		"Help remembered without its helper. It's the only reputation my kind can count on.",
	},
	["cls.warlock.quest_progress.w06.001"] = {
		"One piece of it done. The rest will come the way curses do: slowly, and then all at once.",
		"Part done. I've been patient with worse things than errands.",
		"Some of it settled. I don't rush; rushing is how people end up in the warning chapters of books.",
	},
	["cls.warlock.quest_progress.w06.002"] = {
		"Progress. Nobody's had to sign anything yet, which I find encouraging.",
		"Getting there, and nothing has caught fire that shouldn't have.",
		"Partway through, and so far everyone involved still has all their fingers.",
	},
	["cls.warlock.quest_progress.w06.003"] = {
		"That's everything they asked for. Time to go and collect, the honest way.",
		"All of it done. Now the way back, and a payment that asks nothing in return.",
		"Complete. I'll deliver it as promised, to the letter. It's the only way I know to close a deal.",
	},
	["cls.warlock.reputation_change.w06.001"] = {
		"They think a little better of me now. For a warlock, that's practically a statue in the square.",
		"A little more welcome than I was. It took more work than it should have, and it's worth more than it looks.",
		"Word's spreading that I can be relied on. I'll try not to let the voices hear.",
	},
	["cls.warlock.rez.w06.001"] = {
		"Back. Something on the other side reached for me while I was gone, and found the door shut. Good.",
		"Dying is bad enough. Dying as a warlock means a crowd waiting where you land. I didn't stay long enough to meet them.",
	},
	["cls.warlock.rezother.w06.001"] = {
		"A soul set aside in a stone, against a bad hour. Insurance is the most honest magic I know.",
		"The stone keeps a spare way back from death. I hope it gathers dust.",
	},
	["cls.warlock.thanks.w06.001"] = {
		"Thank you. Kindness rarely comes my way; I notice every bit of it.",
		"My thanks. Not many people do me favors. I'll remember that you did.",
	},
	["cls.warlock.thanks.w06.002"] = {
		"Thanks. In my trade, a favor with no strings is practically a miracle.",
		"Much obliged. And you didn't even ask for anything in return. Do you know who I am?",
	},
	["cls.warlock.threat.w06.001"] = {
		"Leave now, and I won't learn your name. Curses work better with names.",
		"I could make your next week very long. Walk away.",
		"One more step, and I'll make you a promise you won't enjoy.",
	},
	["cls.warlock.threat.w06.002"] = {
		"My servant would love a word with you. It only knows the one.",
		"Shall I let the demon off its leash? It's been asking so nicely.",
		"See the thing beside me? It's the polite one.",
	},
	["cls.warlock.threat.w06.003"] = {
		"I don't make threats. I make arrangements, and then I keep them.",
		"That isn't a threat. It's an estimate.",
		"I'd tell you what happens next, but I'd hate to spoil it.",
	},
	["cls.warlock.threat.w06.004"] = {
		"lets a curl of dark smoke slip between {g:his|her} fingers and watches it, saying nothing.",
		"tilts {g:his|her} head, and for an instant {g:his|her} eyes go entirely black.",
	},
	["cls.warlock.threat.w06.005"] = {
		"Your soul would fit in a stone the size of my thumb. I've checked.",
		"Souls are a currency in my trade. Yours is small change.",
		"Careful. I keep pieces of things like you in a little bag.",
	},
	["cls.warlock.victory.w06.001"] = {
		"Now to pay back what I tapped. Sit, eat, wait for the strength to come back.",
		"I borrowed against my own health to finish that. The debt's due now, and I'll pay it sitting down.",
		"Mana full, body empty. The usual trade. Time to sit and even it out.",
	},
	["cls.warlock.victory.w06.002"] = {
		"You should have read the warning on the label. I'm the label.",
		"Hm. Cursed, burned and drained. You really did try everything.",
		"And that's what a bad bargain looks like from the outside.",
	},
	["cls.warlock.victory.w06.003"] = {
		"lowers {g:his|her} hand, and the last wisps of shadow drain back into {g:his|her} sleeve like water into sand.",
		"brushes a little gray ash from {g:his|her} clothes and does not look at where it came from.",
		"stays beside the fallen foe a moment longer than needed, as if waiting for something to leave it.",
	},
	["cls.warlock.victory.w06.004"] = {
		"Check the shards. Always check the shards after. A warlock who runs out finds out at the worst time.",
		"The ritual after: count the shards, wipe the wand, steady the hands.",
		"Every fight ends the same way: I open the bag and count. It's the nearest thing I have to a prayer.",
	},
	["cls.warlock.victory.w06.005"] = {
		"Curse done, and you with it. Next time, pick on a paladin. They forgive more easily.",
		"That curse had your name on it from the first look you gave me.",
		"There's no cure for that curse. There never was, for you.",
	},
	["cls.warlock.victory.w06.006"] = {
		"My wounds have closed, mostly at its expense. It doesn't feel like stealing. That's the part that worries me.",
		"Its life is mine now, or the part I could use. The rest went wherever lives go.",
	},
	["cls.warlock.victory.w06.007"] = {
		"Good work, servant. Don't let it go to your head. You don't have much of one.",
		"Heel. Yes, I saw. No, you don't get to keep anything.",
		"Back to my side. And stop looking pleased; it doesn't suit you.",
	},
	["cls.warlock.victory.w06.008"] = {
		"turns {g:his|her} back on the corpse and clicks {g:his|her} tongue; the demon slinks after {g:him|her}, muttering.",
		"jerks two fingers, and the demon stops sniffing at the remains and comes back, sullen.",
	},
	["cls.warlock.victory.w06.009"] = {
		"It's quiet now. I never know whether the quiet is relief or just the voices catching their breath.",
		"Over. The air goes back to smelling like air. I go back to smelling like sulfur.",
		"The quiet after a fight is never empty for me. Something always lingers to see what I'll do next.",
	},
	["cls.warlock.victory.w06.010"] = {
		"Done. Somebody take a note: curses work.",
		"There. I'd say rest in peace, but I know the trade too well for that.",
		"That's settled. I'll send the bill to whatever's waiting for you.",
	},
	["cls.warlock.victory.w06.011"] = {
		"I enjoyed that. A little. I should write that down and look at it later.",
		"There was a moment, at the end, when the fire felt like mine. Moments like that need watching.",
	},
	["cls.warlock.victory.w06.012"] = {
		"You had a name. I won't take that from you. Just everything else.",
		"No hard feelings. In my place you'd have done the same, with the right pact.",
		"Whatever you believed in, it didn't bargain as hard as I did.",
	},
	["cls.warlock.victory.w06.013"] = {
		"Back to the Nether with you. Tell them a mortal sent you, and watch them laugh a little less.",
		"One less demon loose in the world. One more holding a grudge against me on the other side.",
		"Dismissed for good. I never grant my own servants that much.",
	},
	["cls.warlock.victory.w06.014"] = {
		"Second time's the charm, then.",
		"There. Whatever moved these bones can try again; I'll be waiting.",
		"Rest, and stay rested this time. I won't be so gentle twice.",
	},
	["cls.warlock.victory.w06.015"] = {
		"presses {g:his|her} stained fingertips together until they stop trembling.",
		"rubs {g:his|her} palms together, slowly, as if to scrub off something that will not come away.",
	},
	["cls.warlock.victory.w06.016"] = {
		"I told you the curse was contagious. Well, I meant to.",
		"My condolences. To whoever has to tidy this up.",
		"And that, if anyone's keeping score, is why you don't threaten a warlock.",
	},
	["cls.warlock.victory.w06.017"] = {
		"That bolt came faster than it used to. The craft is settling into my hands, for good or ill.",
		"Each fight teaches me a little more about what the power wants. I don't like the lessons, but I keep the notes.",
		"Another fight, another page in the ledger. The handwriting gets surer every time.",
	},
	["cls.warlock.victory.w06.018"] = {
		"It is paid. The pact asks nothing more of this one.",
		"The account is closed. Let whatever waits for it come and collect.",
	},
	["cls.warlock.victory.w06.019"] = {
		"A small voice inside asks whether that was necessary. I let it ask. I don't answer.",
		"I make myself look at what I did. Every time. It's the one rule I've never bent.",
	},
	["cls.warlock.victory.w06.020"] = {
		"Burn out quietly. I've nothing left to say to you.",
		"Your fire's out, and mine isn't. That's the whole story.",
		"Out you go, like a candle. I'll keep the smoke.",
	},
	["cls.warlock.victory.w06.021"] = {
		"It died running. Fear does that. I'd have preferred another ending, but I prefer even more not to end myself.",
		"Fear first, then the finishing blow. Efficient. I try not to linger on the order of things.",
	},
	["cls.warlock.victory.w06.022"] = {
		"The rot finished what I started. Mostly, I just waited.",
		"Patience and a little Corruption. There's no fight in the world they can't wear down.",
		"I didn't have to hurry. Rot never does.",
	},
	["cls.warlock.victory.w06.023"] = {
		"The demon wants praise. I give it a nod. Demons who get praise start asking for wages.",
		"It's watching me for a reward. It gets nothing. Rewarding a demon is how the trouble starts.",
	},
	["cls.warlock.victory.w06.024"] = {
		"Hardly counted. I owe the curse an apology for wasting it.",
		"Small thing. I almost feel bad. Almost.",
	},
	["cls.warlock.victory.w06.025"] = {
		"Bigger than me, and still down. That's what a good pact is for.",
		"You had the size and the strength. I had better terms.",
		"More of you just meant more to curse.",
	},
	["cls.warlock.victory.w06.026"] = {
		"lets the dark gather back into one palm and closes a fist on it, as one pockets a coin.",
		"watches a faint violet glow fade from the body, and only then lowers {g:his|her} guard.",
	},
	["cls.warlock.victory.w06.027"] = {
		"That took more out of me than it should have. I'll be more careful with the next one.",
		"Tired. The kind of tired that comes from spending things you can't buy back.",
		"Sit. Eat something. The demons will still be there when I'm less hollow.",
	},
	["cls.warlock.victory.w06.028"] = {
		"There'll be whispers about this one, I expect. With warlocks there always are.",
		"No, I won't apologize for the smell. Fel fire smells like that.",
	},
	["cls.warlock.victory.w06.029"] = {
		"Unclench. Let the power go back where it lives. It always wants to stay a little longer.",
		"Release it slowly. Power held after the fight is power that starts making its own plans.",
		"Put it away. Every scrap. Nothing leaves the fight still burning in my hands.",
	},
	["cls.warlock.victory.w06.030"] = {
		"Down, and staying down. My curses don't do half-measures.",
		"That's the end of you. Mine's a long way off, if I keep my bargains.",
	},
	["cls.warlock.victory.w06.031"] = {
		"Each victory is paid for somewhere I can't see. I've learned to stop asking where.",
		"Won again. The bill comes later, and never in the form I expect.",
		"Victory is just the part of the cost you get to see.",
	},
	["cls.warlock.victory.w06.032"] = {
		"Let the embers finish the job.",
		"Ash and a bad smell. Fel fire never leaves much else.",
	},
	["cls.warlock.victory.w06.033"] = {
		"Won it on borrowed health. I'm good for it. Probably.",
		"Paid in my own hide, as usual. Worth it, as usual. Mostly.",
		"I'll pay myself back with a meal and a sit. Cheapest lender I know.",
	},
	["cls.warlock.victory.w06.034"] = {
		"kneels briefly beside the remains, fingers hovering, then rises and closes a small bag with a tug.",
		"turns a small violet crystal over in {g:his|her} fingers before tucking it away.",
		"pinches out a last curl of violet smoke between two fingers, like snuffing a wick.",
	},
	["cls.warlock.victory.w06.035"] = {
		"If anyone asks, it tripped. Into a curse. Several times.",
		"One less thing that wants me dead. The list stays long, though.",
		"Cause of death: disagreed with a warlock. It happens more than you'd think.",
	},
	["cls.warlock.victory.w06.036"] = {
		"No one will come to see what happened here. They'll smell the sulfur and decide they'd rather not know.",
		"If anyone finds the body, they'll guess who did it. Warlock work has a signature.",
	},
	["cls.warlock.victory.w06.037"] = {
		"Leave it. Nothing on that corpse belongs to you.",
		"Away from the remains. You're a servant, not a scavenger.",
		"Off. I didn't summon you to pick at leftovers.",
	},
	["cls.warlock.victory.w06.038"] = {
		"For a moment, as it died, I felt something pass close to me. A draft. I'll tell myself it was a draft.",
		"As it fell, the cold in the air deepened, just for an instant. Something on the other side had noticed.",
	},
]==])
