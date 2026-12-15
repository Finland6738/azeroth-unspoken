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
		"Look at who practices this art: humans, gnomes, orcs, trolls, the Forsaken. As different as can be, and every one of us wanted the same dangerous thing.",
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
	["cls.warlock.battle.w35.address.001"] = {
		"After you. I insist.",
		"Please, begin. Interrupting is rude.",
		"You first. I'll listen to the end, then object.",
	},
	["cls.warlock.battle.w35.address.002"] = {
		"I've been civil to far worse than you.",
		"I bow to all sorts. It shortens the talks.",
		"Forgive the courtesy. It comes from keeping dangerous company.",
	},
	["cls.warlock.battle.w35.address.003"] = {
		"Whatever you are, welcome. Don't get comfortable.",
		"Make yourself at home. Briefly.",
	},
	["cls.warlock.battle.w35.address.004"] = {
		"Do tell me if this is a bad moment.",
		"Is this a good time? It's about to be a worse one.",
		"I trust I'm not disturbing you. I mean to.",
	},
	["cls.warlock.battle.w35.address.005"] = {
		"You'll be needing the past tense soon.",
		"You are. You were. See how easy grammar is?",
		"Third person, past tense. I'm thinking ahead.",
	},
	["cls.warlock.battle.w35.address.006"] = {
		"Strictly speaking, this is a disagreement.",
		"The proper term is squabble. A duel has better footwork.",
	},
	["cls.warlock.battle.w35.address.007"] = {
		"There are eleven words for what you are. None is kind.",
		"I can insult you in four dead languages. Pick one.",
	},
	["cls.warlock.battle.w35.address.008"] = {
		"You're in none of my books. Hold on, I'll add a line.",
		"I've read about you. The author was generous.",
		"So that's what the illustration was meant to be.",
	},
	["cls.warlock.battle.w35.address.009"] = {
		"Your argument has a hole in it. Allow me.",
		"I've found the flaw in your position: you're standing in it.",
		"I object. In detail.",
	},
	["cls.warlock.battle.w35.address.010"] = {
		"I apologize now. Later I'll be busy.",
		"Sorry in advance. It saves time.",
	},
	["cls.warlock.battle.w35.address.011"] = {
		"Sorry about the language. It has no polite form.",
		"What I'm about to say has no gentle translation.",
		"Excuse the accent. It's from a very bad neighborhood.",
	},
	["cls.warlock.battle.w35.address.012"] = {
		"I regret this already. I'm doing it anyway.",
		"I'll feel bad about this. Just not soon.",
		"Don't forgive me. I'd only have to thank you.",
	},
	["cls.warlock.battle.w35.address.013"] = {
		"If it turns cold around you, that's me. Sorry.",
		"You may feel a chill. Blame the craft, not the company.",
	},
	["cls.warlock.battle.w35.address.014"] = {
		"I was in the middle of a thought. A good one.",
		"There goes my sentence. I'd already found the verb.",
		"You owe me the end of a thought.",
	},
	["cls.warlock.battle.w35.address.015"] = {
		"Could this wait? No. It never can.",
		"Fights never turn up during the dull chapters.",
	},
	["cls.warlock.battle.w35.address.016"] = {
		"I had a list. You weren't on it.",
		"You're not expected. I'll squeeze you in.",
		"No appointment? Typical.",
	},
	["cls.warlock.battle.w35.address.017"] = {
		"I'd promised myself an hour of peace. I hate breaking promises.",
		"I gave my word: no trouble. Look what's become of it.",
	},
	["cls.warlock.battle.w35.address.018"] = {
		"How do you do? Badly, in a moment.",
		"Pleased to meet you. It won't last.",
		"Warlock. Charmed. Let's skip the rest.",
	},
	["cls.warlock.battle.w35.address.019"] = {
		"Meet my left hand. The right one is shy.",
		"This hand makes the offer. This one withdraws it.",
	},
	["cls.warlock.battle.w35.address.020"] = {
		"And you are? No, don't. I'd only have to spell it.",
		"What should I call you? For the short while, I mean.",
	},
	["cls.warlock.battle.w35.address.021"] = {
		"I'm who they mention when children won't eat their soup.",
		"Parents use my sort to get children into bed.",
	},
	["cls.warlock.battle.w35.address.022"] = {
		"I'll be thorough.",
		"Nothing fancy. Just the end.",
		"I mean to see this through, every line of it.",
	},
	["cls.warlock.battle.w35.address.023"] = {
		"What I say next, I mean.",
		"I weigh words for a living. The next ones are yours.",
		"I only say this sort of thing once.",
	},
	["cls.warlock.battle.w35.address.024"] = {
		"Whatever keeps you going, I can make it run out.",
		"Everything has a knot in it. I'll find yours.",
	},
	["cls.warlock.battle.w35.address.025"] = {
		"This is the friendly voice. I only have one other.",
		"Stay, and I'll start being serious.",
		"That was the nice version.",
	},
	["cls.warlock.battle.w35.address.026"] = {
		"Warlock's work, full portion. I don't serve halves.",
		"You'll get the full measure. I don't water it down.",
	},
	["cls.warlock.battle.w35.address.027"] = {
		"I won't be hurried. Hurried words turn into other words.",
		"Don't rush me. A misspoken word is worse for everyone.",
		"Patience. I'm being careful on your account too.",
	},
	["cls.warlock.battle.w35.address.028"] = {
		"Worry when I turn polite.",
		"If I start saying please, run.",
		"I'm still being rude. That's the good sign.",
	},
	["cls.warlock.battle.w35.address.029"] = {
		"Don't repeat anything I say. Really. Don't.",
		"If you hear a word you don't know, leave it where it is.",
	},
	["cls.warlock.battle.w35.address.030"] = {
		"Did you think this through? Nobody ever does.",
		"Have you considered not?",
	},
	["cls.warlock.battle.w35.address.031"] = {
		"What did they promise you?",
		"Who sent you? And did you get it in writing?",
		"Is this for someone, or just for practice?",
	},
	["cls.warlock.battle.w35.address.032"] = {
		"Does this usually work for you?",
		"And how does it end, as a rule?",
		"Is that the whole plan? I ask as a scholar.",
	},
	["cls.warlock.battle.w35.address.033"] = {
		"You can't have me. There's a queue.",
		"Get in line. It's longer than you'd think.",
	},
	["cls.warlock.battle.w35.address.034"] = {
		"If I drop, don't touch anything. I say it for your sake.",
		"Should I fall, stand well back. I've left work unfinished.",
	},
	["cls.warlock.battle.w35.address.035"] = {
		"Kill me and you inherit my debts. All of them.",
		"You want my place? Ask what comes with it.",
	},
	["cls.warlock.battle.w35.address.036"] = {
		"I can't die here. I have things overdue.",
		"Dying is out of the question. I'm promised elsewhere.",
		"Not my funeral. I haven't approved the wording.",
	},
	["cls.warlock.battle.w35.address.037"] = {
		"Back. Further. There.",
		"Stand where I can find you.",
		"Sit. Well, it was worth a try.",
	},
	["cls.warlock.battle.w35.address.038"] = {
		"Quiet. I'm conjugating.",
		"Listen. From farther off, please.",
		"Hush. This part has a subjunctive.",
	},
	["cls.warlock.battle.w35.address.039"] = {
		"Let go of that idea.",
		"Put it down. Whatever it is, put it down.",
	},
	["cls.warlock.battle.w35.address.040"] = {
		"You're well made. Somebody took trouble over you.",
		"Fine shape you have. Pity about the use.",
	},
	["cls.warlock.battle.w35.address.041"] = {
		"I like you. You haven't flattered me once.",
		"No compliments, no promises. What a relief you are.",
		"At last, somebody with nothing to sell me.",
	},
	["cls.warlock.battle.w35.address.042"] = {
		"Good posture. Most things slouch when I talk.",
		"You take up space beautifully.",
	},
	["cls.warlock.battle.w35.address.043"] = {
		"Keep talking. A talker looks prepared.",
		"While I'm speaking, it looks as if I have a plan.",
		"Say something long. I need the time.",
	},
	["cls.warlock.battle.w35.address.044"] = {
		"Does it follow me? The craft never asked that of anyone.",
		"Maybe it can't answer. That would be a rest.",
	},
	["cls.warlock.battle.w35.address.045"] = {
		"Threat first, details later. What are the details?",
		"A good opening line. And after it?",
	},
	["cls.warlock.battle.w35.address.046"] = {
		"Which language was that? Not the one I meant.",
		"Wrong language. Never mind, the tone carries.",
		"I just threatened it in the dative.",
	},
	["cls.warlock.battle.w35.address.047"] = {
		"My voice is braver than I am. Let it go first.",
		"The voice is steady. Who's holding it?",
	},
	["cls.warlock.battle.w35.address.048"] = {
		"Be exact. Insults are for people with no vocabulary.",
		"An insult fades. The right term stays on.",
	},
	["cls.warlock.battle.w35.address.049"] = {
		"I'm being witty. That means I'm nervous.",
		"If I'm joking this early, I'm worried.",
		"That joke came out very fast. Too fast.",
	},
	["cls.warlock.battle.w35.address.050"] = {
		"Save the best line for the end. I'd like to be there for it.",
		"I've a fine last word ready. No hurry to use it.",
	},
	["cls.warlock.battle.w35.address.051"] = {
		"clears {g:his|her} throat like a clerk about to read out a name.",
		"speaks up as clerks do, for those at the back.",
	},
	["cls.warlock.battle.w35.address.052"] = {
		"says something so softly that it can only be a threat.",
		"lowers {g:his|her} voice instead of raising it.",
		"grows quieter with every word.",
	},
	["cls.warlock.battle.w35.address.053"] = {
		"makes a small, correct bow, and comes out of it with both hands ready.",
		"bows exactly as far as manners require, not a hair more.",
	},
	["cls.warlock.battle.w35.address.054"] = {
		"addresses the foe by three titles, none of them flattering.",
		"calls the foe something long, mostly consonants.",
	},
	["cls.warlock.battle.w35.address.055"] = {
		"begins a sentence, corrects one word of it, and only then goes on.",
		"stops, changes one word, and says it all over.",
	},
	["cls.warlock.battle.w35.address.056"] = {
		"looks at the foe as at a page with a mistake somewhere in it.",
		"reads the foe from top to bottom, then from bottom to top.",
	},
	["cls.warlock.battle.w35.address.057"] = {
		"asks the foe a question and leaves a polite gap for the answer.",
		"puts a question to the foe, waits, and shrugs.",
	},
	["cls.warlock.battle.w35.address.058"] = {
		"sets {g:his|her} words down one by one, like thin glasses.",
		"speaks slowly, with a space around every word.",
	},
	["cls.warlock.battle.w35.address.059"] = {
		"winces at {g:his|her} own threat and tries a better one.",
		"starts a threat, finds it badly phrased, and simplifies.",
	},
	["cls.warlock.battle.w35.address.060"] = {
		"straightens both cuffs before speaking, as witnesses do.",
		"smooths down {g:his|her} clothes, then says something dreadful.",
		"sets {g:his|her} sleeves in order first, as if for a hearing.",
	},
	["cls.warlock.battle.w35.address.061"] = {
		"gives a short dry laugh, like a key in a drawer.",
		"laughs once, without a sound.",
	},
	["cls.warlock.battle.w35.address.062"] = {
		"wears the patient look of a tutor who has found the ink spilled.",
		"looks less angry than disappointed, which is worse.",
	},
	["cls.warlock.battle.w35.address.063"] = {
		"turns very polite, all at once.",
		"folds {g:his|her} hands and speaks as gently as a landlord on rent day.",
		"says please. It does not sound like a request.",
	},
	["cls.warlock.battle.w35.near.001"] = {
		"Which side do you lean on? I read slanted things well.",
		"Everything leans somewhere. I'll find your somewhere.",
		"Go on, lean. I'm taking notes.",
	},
	["cls.warlock.battle.w35.near.002"] = {
		"Find what it puts its weight on. Then ask a great deal of that one spot.",
		"Everything rests on something. On what?",
		"What holds it up? Start there.",
	},
	["cls.warlock.battle.w35.near.003"] = {
		"studies the foe from the bottom up, the way one checks a stack of books for the loose one.",
		"looks the foe over like a chair somebody has already fallen off.",
	},
	["cls.warlock.battle.w35.near.004"] = {
		"If I had to translate that stance, I'd start with the verb.",
		"Where's the verb? Find what it's about to do. The rest is adjectives.",
		"Read it for the verb.",
	},
	["cls.warlock.battle.w35.near.005"] = {
		"Whatever you do first, do it slowly. I'm reading.",
		"Move as you like. You're still legible.",
		"I read fast. Do try to surprise me.",
	},
	["cls.warlock.battle.w35.near.006"] = {
		"Who gets bored first? I reread indexes for pleasure. I like my odds.",
		"It won't outwait somebody who enjoys proofreading.",
		"I can outwait a wall.",
	},
	["cls.warlock.battle.w35.near.007"] = {
		"Take your time. I would, in your place.",
		"No hurry on my side. Is there any on yours?",
		"Dawdle. Please.",
	},
	["cls.warlock.battle.w35.near.008"] = {
		"The hasty kind spends it all in the first rush. Is this the hasty kind?",
		"Hare or mule? Hope for a hare.",
	},
	["cls.warlock.battle.w35.near.009"] = {
		"waits to see whether the foe can bear a silence.",
		"leaves the foe a gap to fill, and watches how quickly it is filled.",
		"waits, politely, to be underestimated.",
	},
	["cls.warlock.battle.w35.near.010"] = {
		"Does it wait, or only hesitate? They look alike from here, and they end very differently.",
		"Waiting or stuck? Find out which.",
	},
	["cls.warlock.battle.w35.near.011"] = {
		"If that's a bluff, it's a fine one. Hold it a while longer.",
		"Bluffing? So am I. First one to laugh loses.",
		"Bluff louder. I'm a little deaf.",
	},
	["cls.warlock.battle.w35.near.012"] = {
		"The honest ones make noise. It's good manners I'd worry about.",
		"If it turns polite, double the distance.",
		"Rude is good. Rude means what it says.",
	},
	["cls.warlock.battle.w35.near.013"] = {
		"Half of this is show. My half, I mean. I've no idea about the other.",
		"One of the two is pretending. I can only vouch for me.",
	},
	["cls.warlock.battle.w35.near.014"] = {
		"manages to look larger, mostly by means of sleeves.",
		"squares up inside the cloth until there seems to be a good deal more of it.",
	},
	["cls.warlock.battle.w35.near.015"] = {
		"Is that all of you, or the polite version?",
		"Show me the rest. There's always a rest.",
		"That can't be everything.",
	},
	["cls.warlock.battle.w35.near.016"] = {
		"There's a line on the ground. You can't see it. Respect it anyway.",
		"Stay wherever you are. It suits you.",
		"A line, imaginary and very strict. Mind it.",
	},
	["cls.warlock.battle.w35.near.017"] = {
		"The rule for visitors is an arm and a half. I wonder who's going to mention it.",
		"An arm and a half. Less than that is an ambush.",
	},
	["cls.warlock.battle.w35.near.018"] = {
		"No need to come over. I can ruin your plans from anywhere.",
		"Do stay put. Visits tire me.",
		"Don't trouble yourself on my account.",
	},
	["cls.warlock.battle.w35.near.019"] = {
		"holds one palm out flat, as one asks a stranger to wait on the threshold.",
		"marks out, with a look, exactly how much room {g:he|she} would like to keep.",
	},
	["cls.warlock.battle.w35.near.020"] = {
		"Any nearer and I'll have to learn your habits.",
		"Near is for friends and tailors.",
		"Not an inch. I'm counting in inches.",
	},
	["cls.warlock.battle.w35.near.021"] = {
		"If it gets hold of me, every fine word I know turns to squeaking.",
		"At arm's length my grammar falls apart.",
	},
	["cls.warlock.battle.w35.near.022"] = {
		"And if there's no distance left? Then something short. Keep something short ready.",
		"Short words for short distances.",
		"Up close, no subordinate clauses.",
	},
	["cls.warlock.battle.w35.near.023"] = {
		"gives up a little room the way one gives up a good chair, slowly and with resentment.",
		"yields half a pace and looks wronged by every inch.",
	},
	["cls.warlock.battle.w35.near.024"] = {
		"I'm wearing curtains, more or less. Do be reasonable.",
		"This is cloth. Play fair.",
	},
	["cls.warlock.battle.w35.near.025"] = {
		"Armor: two layers of cloth and a stern expression.",
		"Between you and me, one afternoon of somebody's needlework.",
	},
	["cls.warlock.battle.w35.near.026"] = {
		"Strike where you like, except the seams.",
		"Not the seams. Anything but the seams.",
	},
	["cls.warlock.battle.w35.near.027"] = {
		"What does it want? Every negotiation starts there, even the rude ones.",
		"It must want something. Guess now, ask later.",
		"Wants first. Teeth later.",
	},
	["cls.warlock.battle.w35.near.028"] = {
		"Put what you want in one sentence, and I'll refuse it properly.",
		"State your wish. I'm in a refusing mood.",
		"Refused. Now tell me what it was.",
	},
	["cls.warlock.battle.w35.near.029"] = {
		"Sent, lost or merely cross? It changes what I should expect.",
		"Did somebody send it? I'd like a word with somebody.",
	},
	["cls.warlock.battle.w35.near.030"] = {
		"traces the line of the foe's attention and moves quietly off the end of it.",
		"works out what the foe is after, looks around for it, and finds only {g:himself|herself}.",
	},
	["cls.warlock.battle.w35.near.031"] = {
		"Nothing drawn between you and me. I do miss the chalk.",
		"I prefer my frightening things inside a circle.",
		"Usually there's a circle first.",
	},
	["cls.warlock.battle.w35.near.032"] = {
		"Not so close. The fire is hired help, and it isn't careful.",
		"Stand well back. The help is clumsy.",
	},
	["cls.warlock.battle.w35.near.033"] = {
		"counts the paces to the foe, dislikes the sum, and counts them over.",
		"measures the distance by eye, then adds a pace for bad faith.",
	},
	["cls.warlock.battle.w35.nerve.001"] = {
		"Yes, I'm shaking. Listen to the diction, though.",
		"Ignore the trembling. Admire the vowels.",
	},
	["cls.warlock.battle.w35.nerve.002"] = {
		"Fear, punctual as a creditor.",
		"If it ever failed to turn up, I'd check whether I was still myself.",
		"The fright's arrived. I'd worry if it sent somebody else.",
	},
	["cls.warlock.battle.w35.nerve.003"] = {
		"You frighten me. So does the grammar I work in.",
		"I'm afraid of you and of irregular verbs. I manage the verbs.",
	},
	["cls.warlock.battle.w35.nerve.004"] = {
		"tucks both hands into {g:his|her} sleeves until they stop trembling, then brings them out one by one.",
		"shivers once, shoulders to heels, and is done with it.",
	},
	["cls.warlock.battle.w35.nerve.005"] = {
		"Some part of me has read ahead and doesn't care for the ending.",
		"Don't peek at the last page.",
	},
	["cls.warlock.battle.w35.nerve.006"] = {
		"I'd run. Then I'd step on my own hem.",
		"Have you ever tried fleeing in this much cloth?",
	},
	["cls.warlock.battle.w35.nerve.007"] = {
		"List the fears. First, pain. Second, a wrong vowel in front of strangers.",
		"Being hit, then being heard to stammer. In that order. Just about.",
	},
	["cls.warlock.battle.w35.nerve.008"] = {
		"A ring round the fear. Now the foe.",
		"Draw the circle round the fright, not round me. It can watch from in there.",
		"Fear inside the line. I stay out.",
	},
	["cls.warlock.battle.w35.nerve.009"] = {
		"I've measured it. The fear comes up to my ankles.",
		"Ankle-deep in fright. I can still wade.",
	},
	["cls.warlock.battle.w35.nerve.010"] = {
		"takes hold of {g:his|her} own wrist and waits until the hand sees reason.",
		"holds one hand flat with the other, like a page in a draft.",
	},
	["cls.warlock.battle.w35.nerve.011"] = {
		"Odd, to know how fright is made and still have some.",
		"Knowing the recipe doesn't spare me the taste.",
		"I send others running. Who do I see about mine?",
	},
	["cls.warlock.battle.w35.nerve.012"] = {
		"I haven't lost my temper. I know exactly where I put it.",
		"My temper? Filed. Under you.",
	},
	["cls.warlock.battle.w35.nerve.013"] = {
		"Anger mumbles. I need to be understood.",
		"Never cast in a temper. It swallows the last syllable.",
		"Lower. Slower. Rage slurs the consonants.",
	},
	["cls.warlock.battle.w35.nerve.014"] = {
		"speaks lower, and far more clearly.",
		"grows quieter by degrees, until even the sleeves hang still.",
	},
	["cls.warlock.battle.w35.nerve.015"] = {
		"You rage. I'll count.",
		"Be as furious as you please. Somebody here has to do the sums.",
	},
	["cls.warlock.battle.w35.nerve.016"] = {
		"I'd be furious, but it ruins my handwriting.",
		"No rage, thank you. I've got notes to write after this.",
	},
	["cls.warlock.battle.w35.nerve.017"] = {
		"greets the foe with a politeness cold enough to keep fish on.",
		"is suddenly very courteous, and no warmer for it.",
	},
	["cls.warlock.battle.w35.nerve.018"] = {
		"presses {g:his|her} lips into a line as straight as a ruled margin.",
		"folds something away behind {g:his|her} face, small and neat, like a letter not to be sent.",
	},
	["cls.warlock.battle.w35.nerve.019"] = {
		"Stand up straight. I do this properly.",
		"You're about to be undone by someone who checks the spelling.",
		"There's a right way to lose to me. Chin up.",
	},
	["cls.warlock.battle.w35.nerve.020"] = {
		"No sloppy work. I'd know.",
		"Every accent in place, even for this.",
		"Do it beautifully. Nobody here could tell. I could.",
	},
	["cls.warlock.battle.w35.nerve.021"] = {
		"smooths {g:his|her} clothes with both palms, as if the foe had come to inspect them.",
		"straightens one cuff by the width of a thread. Now it may begin.",
	},
	["cls.warlock.battle.w35.nerve.022"] = {
		"I know two dead languages. Choose.",
		"Any preference as to grammar?",
	},
	["cls.warlock.battle.w35.nerve.023"] = {
		"Help me keep up a dreadful reputation.",
		"Everyone's been warned about people like me. I'd hate to disappoint.",
		"I'm expected to be dreadful. Bear with me.",
	},
	["cls.warlock.battle.w35.nerve.024"] = {
		"lifts {g:his|her} chin as though somebody were painting it.",
		"lets the folds of {g:his|her} clothes settle, like a curtain before a play.",
	},
	["cls.warlock.battle.w35.nerve.025"] = {
		"I'd sooner be copying an index.",
		"Somewhere there's a catalog in no order at all. I'd honestly rather be there.",
	},
	["cls.warlock.battle.w35.nerve.026"] = {
		"If I do it, I look at it.",
		"I know what these hands are about to do. I'd rather not watch. I'll watch.",
		"No looking away. That's the rent on this craft.",
	},
	["cls.warlock.battle.w35.nerve.027"] = {
		"It takes two signatures. Withhold yours.",
		"Refuse. Please. One of the two ought to.",
		"Say no, I'll say never mind, and that'll be that.",
	},
	["cls.warlock.battle.w35.nerve.028"] = {
		"raises a hand, lowers it, and raises it once more with less enthusiasm.",
		"looks at {g:his|her} own palm as if it had volunteered without asking.",
	},
	["cls.warlock.battle.w35.nerve.029"] = {
		"You've caught me at work. I'd have preferred at lunch.",
		"It's an ugly craft, and you've come on a working day.",
	},
	["cls.warlock.battle.w35.nerve.030"] = {
		"Short words. The long ones hurt longer.",
		"If it's frightened, be quick. If it isn't, be quicker.",
	},
	["cls.warlock.battle.w35.nerve.031"] = {
		"Go and be a nuisance to somebody else. I'd tell no one.",
		"Is anyone waiting for you? Then go. I never saw you.",
		"Leave, and I'll forget I ever had the chance.",
	},
	["cls.warlock.battle.w35.nerve.032"] = {
		"Already sorry, and I haven't begun.",
		"Some fool in me wants to apologize first. That fool may stay.",
		"Regret comes before the deed, with me. Wrong order, but it's mine.",
	},
	["cls.warlock.battle.w35.nerve.033"] = {
		"hides a softer look behind a raised sleeve.",
		"gives the foe a glance not wholly unkind, then folds it away.",
	},
	["cls.warlock.battle.w35.nerve.034"] = {
		"Left page, low down, by the stain.",
		"I can see the stain perfectly. The line beside it, less so.",
		"It's on the page with the candle wax. Third line. Or fifth.",
	},
	["cls.warlock.battle.w35.nerve.035"] = {
		"There's a chapter on things like you. I skipped it.",
		"You were in the book. I remember thinking: how unlikely.",
		"I had the page about you marked. Then I needed the bookmark.",
	},
	["cls.warlock.battle.w35.nerve.036"] = {
		"shuts {g:his|her} eyes, turns a page that isn't there, and finds the place.",
		"reads the empty air from left to right, then drops a line.",
	},
	["cls.warlock.battle.w35.nerve.037"] = {
		"Keep calm, says the book. It isn't here.",
		"Chapter four recommends calm. Chapter five has a burn through it.",
		"Easy for a book to be calm. It's bound.",
	},
	["cls.warlock.battle.w35.nerve.038"] = {
		"touches one cuff, then the other, in an order that clearly matters.",
		"knots a loose thread at the wrist, tugs it once, and looks ready.",
	},
	["cls.warlock.battle.w35.nerve.039"] = {
		"My own name first, silently. So I know who's talking.",
		"Say my name once, inside. Then the other words.",
		"Before any word of theirs, one of mine.",
	},
	["cls.warlock.battle.w35.nerve.040"] = {
		"Left sleeve first. It's a superstition, and it's never lost.",
		"Always the left cuff first. Don't ask.",
	},
	["cls.warlock.battle.w35.nerve.041"] = {
		"dusts off both palms, as one does before picking up chalk.",
		"blows dust that may not exist off {g:his|her} fingertips, and seems content with them.",
	},
	["cls.warlock.battle.w35.nerve.042"] = {
		"Want it less. Half of that. Good.",
		"Ask for enough, then stop asking.",
		"I want this a little too neatly, a little too much. Trim it.",
	},
	["cls.warlock.battle.w35.nerve.043"] = {
		"I could end this grandly. I've settled on adequately.",
		"Nothing grand. Enough is a number.",
	},
	["cls.warlock.battle.w35.nerve.044"] = {
		"More, says the craft. It says that about everything.",
		"There's plenty more where this comes from. That's the trouble with it.",
		"It always hands me a bigger spoon than I asked for.",
	},
	["cls.warlock.battle.w35.nerve.045"] = {
		"reaches further than needed, notices, and draws the hand back an inch.",
		"closes {g:his|her} open hand halfway, like someone leaving a little on the plate.",
	},
	["cls.warlock.battle.w35.nerve.046"] = {
		"Don't tempt me. I'm asking politely.",
		"How easy it would be to be dreadful.",
		"I'm trying to be moderate. Kindly don't make it difficult.",
	},
	["cls.warlock.battle.w35.nerve.047"] = {
		"Oh, it's you. I was afraid it was one of my own mistakes.",
		"Only a foe? Good. I was expecting something I'd called by accident.",
	},
	["cls.warlock.battle.w35.nerve.048"] = {
		"Finally. The imagining is over.",
		"My worst fights are the ones that haven't started.",
		"At last, something I can answer back.",
	},
	["cls.warlock.battle.w35.nerve.049"] = {
		"unclenches {g:his|her} jaw, now that there's something to use it for.",
		"lets {g:his|her} shoulders drop, as if a difficult tenant had just moved out of them.",
	},
	["cls.warlock.battle.w35.nerve.050"] = {
		"Good. I'd run out of things to dread.",
		"You I can deal with. It's the quiet I can't stand.",
	},
	["cls.warlock.battle.w35.nerve.051"] = {
		"No clauses, no courtesies. How restful.",
		"A fight is all main verbs. Bliss.",
		"For once nobody wants me to sign anything.",
	},
	["cls.warlock.battle.w35.nerve.052"] = {
		"almost smiles, as people do when bad news turns out to be short.",
		"brightens, which can't be a good sign.",
	},
	["cls.warlock.battle.w35.nerve.053"] = {
		"I was nearly pleasant. Then you.",
		"I was in such a forgiving frame of mind. Look at it now.",
	},
	["cls.warlock.battle.w35.nerve.054"] = {
		"Why me? Do I look unoccupied?",
		"I must look available. I should frown further in advance.",
	},
	["cls.warlock.battle.w35.nerve.055"] = {
		"looks at the foe as a copyist looks at a blot.",
		"rubs the bridge of {g:his|her} nose, slowly, with two stained fingers.",
	},
	["cls.warlock.battle.w35.nerve.056"] = {
		"Very well. One interruption. You're it.",
		"Fine. Fine! But I'm keeping my place in the book.",
	},
	["cls.warlock.battle.w35.nerve.057"] = {
		"shuts an unseen book with both hands, not gently.",
		"marks a place on a page nobody else can see, and only then looks up.",
	},
	["cls.warlock.battle.w35.nerve.058"] = {
		"Never hurry a person who's pronouncing.",
		"Don't rush me mid-sentence. It's bad for everyone nearby.",
	},
	["cls.warlock.battle.w35.nerve.059"] = {
		"Long vowel. The short one means cabbage.",
		"Is it a long vowel? It's a long vowel. Please, let it be.",
	},
	["cls.warlock.battle.w35.nerve.060"] = {
		"If I stammer, duck. Everyone, duck.",
		"Should I stumble on a word, I'd lie flat if I were you.",
	},
	["cls.warlock.battle.w35.nerve.061"] = {
		"Don't think about the r.",
		"The r sits at the back of the throat. Roll it, don't admire it.",
		"And now I've thought about the r.",
	},
	["cls.warlock.battle.w35.nerve.062"] = {
		"shapes a word without sound, twice, before trusting it to the air.",
		"stretches {g:his|her} mouth around an empty vowel, like a singer before a hard first note.",
	},
	["cls.warlock.battle.w35.nerve.063"] = {
		"I'll say it once. Said twice, the meaning changes.",
		"Quiet. This word must come out whole.",
	},
	["cls.warlock.battle.w35.nerve.064"] = {
		"Enunciate. Curses don't forgive a lisp.",
		"A curse with a slip in it goes looking for someone. Pronounce every letter.",
	},
	["cls.warlock.battle.w35.nerve.065"] = {
		"If an idea sounds sweet, it wasn't mine.",
		"No lovely ideas in the middle of this. Check who sent them.",
		"Plain thoughts only. The pretty ones come from elsewhere.",
	},
	["cls.warlock.battle.w35.nerve.066"] = {
		"Behave. No, not you. Me.",
		"Steady. I'm talking to myself. You do as you like.",
		"Sit. Stay. That was for my nerves.",
	},
	["cls.warlock.battle.w35.nerve.067"] = {
		"Stop rehearsing. Start.",
		"What I open, I close. Remember that in the middle.",
		"Begin, finish, sweep up after.",
	},
	["cls.warlock.battle.w35.nerve.068"] = {
		"gives {g:his|her} own hand a stern look, and the hand behaves.",
		"mouths a short order to {g:himself|herself}, and this time obeys it.",
	},
	["cls.warlock.battle.w35.nerve.069"] = {
		"Oh. There's nobody in here but me. How roomy.",
		"For once, only one voice in my head. Mine, I think.",
		"So much space in here, suddenly. Don't furnish it.",
	},
	["cls.warlock.battle.w35.nerve.070"] = {
		"stills all at once, like ink settling in a well.",
		"goes calm from the hands upward.",
	},
	["cls.warlock.battle.w35.nerve.071"] = {
		"I was nervous before. You missed it.",
		"There. Calm. It was under the rest.",
		"All done being afraid. Where do you want to start?",
	},
	["cls.warlock.battle.w35.nerve.072"] = {
		"I know a ritual for fetching people. None for being fetched.",
		"Give me two helpers and I'll pull anyone out of anywhere. Except me, from here.",
	},
	["cls.warlock.battle.w35.nerve.073"] = {
		"Demons obey me. My nerves never have.",
		"I've made horned things kneel. My own knees hold out for better terms.",
	},
	["cls.warlock.battle.w35.nerve.074"] = {
		"goes very still, all but one thumb.",
		"taps one foot, notices, and forbids it.",
		"worries at a cuff until the cuff gives in.",
	},
	["cls.warlock.battle.w35.nerve.075"] = {
		"puts a week's annoyance into one look.",
		"pushes up one sleeve, as if to reach into a gutter.",
		"looks at the foe, then at nothing, then, resigned to it, at the foe.",
	},
	["cls.warlock.battle.w35.odd.001"] = {
		"Before I start: are you all right? No. Forget I asked.",
		"Are you well? Sorry, habit. Carry on.",
	},
	["cls.warlock.battle.w35.odd.002"] = {
		"Buttons! I was going to buy buttons.",
		"Six buttons and some black thread. Not now, head.",
		"A small needle, black thread, six buttons. What a moment for it.",
	},
	["cls.warlock.battle.w35.odd.003"] = {
		"Vinegar. That's what gets chalk out of cloth.",
		"Chalk stains: vinegar, then cold water. Thank you, head. Later.",
	},
	["cls.warlock.battle.w35.odd.004"] = {
		"Do you salt beans before or after? No idea? Never mind.",
		"One question first. Beans: salt at the start or at the end?",
	},
	["cls.warlock.battle.w35.odd.005"] = {
		"What keeps moths off wool? Quickly.",
		"You wouldn't know a cure for moths? It was worth asking.",
		"Cedar or lavender, against moths? Take your time. No, don't.",
	},
	["cls.warlock.battle.w35.odd.006"] = {
		"A cork! Under the wobbly leg, a cork!",
		"Folded paper never holds. Under the short leg, a cork. Now I think of it.",
	},
	["cls.warlock.battle.w35.odd.007"] = {
		"Oh! The ferryman was the goat. I get it now.",
		"Wait. I've just understood a joke.",
		"So that's why the widow laughed! Sorry. Old story. Go on.",
	},
	["cls.warlock.battle.w35.odd.008"] = {
		"mutters three dreadful words and one that sounds a lot like turnips.",
		"moves {g:his|her} lips over what could be a spell or a shopping list.",
	},
	["cls.warlock.battle.w35.odd.009"] = {
		"Pears. Nobody has ever caught one on the right day.",
		"A pear is a stone, a stone, a stone, then mush. Why think of it now?",
	},
	["cls.warlock.battle.w35.odd.010"] = {
		"stops short, remembering some errand.",
		"pats one pocket, finds no comfort there, and looks briefly stricken.",
	},
	["cls.warlock.battle.w35.odd.011"] = {
		"Who sweeps, on the other side?",
		"Do demons own brooms?",
		"All that ash in the Nether, and not one dustpan in the literature.",
	},
	["cls.warlock.battle.w35.odd.012"] = {
		"One nice word first. Meadow. Now, you.",
		"I always say something kind before the rest. Butter. There.",
		"Meadow. That was for me. This part is for you.",
	},
	["cls.warlock.battle.w35.odd.013"] = {
		"Imagine a sinister laugh. Mine's broken.",
		"I've practiced a sinister laugh. You'll be spared it.",
	},
	["cls.warlock.battle.w35.odd.014"] = {
		"Forbidden arts, and I've misbuttoned.",
		"Feared in theory. In practice I've put this on backward.",
	},
	["cls.warlock.battle.w35.odd.015"] = {
		"All that study, and my first thought was a rude word.",
		"A rude word came first. In a dead language, at least.",
	},
	["cls.warlock.battle.w35.odd.016"] = {
		"strikes an ominous pose, holds it, and quietly uncrosses {g:his|her} feet.",
		"lifts both arms like a figure in a forbidden woodcut, then lowers them to where it hurts less.",
		"rises on tiptoe for menace. Comes down.",
	},
	["cls.warlock.battle.w35.odd.017"] = {
		"I'm far more frightening in writing.",
		"You should read me. On paper I'm a terror.",
		"One letter from me would have done it.",
	},
	["cls.warlock.battle.w35.odd.018"] = {
		"Don't die. The notes are a mess.",
		"If I lose, somebody reads my drafts. The spelling alone...",
		"I refuse to be remembered by my marginalia.",
	},
	["cls.warlock.battle.w35.offer.001"] = {
		"The offer stands until I finish this sentence.",
		"You have until the end of this word. It's a long word.",
		"Leave before the full stop.",
	},
	["cls.warlock.battle.w35.offer.002"] = {
		"One free exit. It closes shortly.",
		"There's a way out of this. But I'm in the habit of closing things.",
	},
	["cls.warlock.battle.w35.offer.003"] = {
		"Leave now and you owe me nothing. I never say that.",
		"Go, and it's all forgiven. Rare words, from me.",
		"I'm letting you off. Quick, before I hear myself.",
	},
	["cls.warlock.battle.w35.offer.004"] = {
		"I ask three times. That was twice.",
		"Third time of asking: go.",
		"Once is courtesy, twice is custom, three times is binding. Go.",
	},
	["cls.warlock.battle.w35.offer.005"] = {
		"I can offer you a short fight or a shorter one.",
		"Choose: briefly, or very briefly.",
		"Half now, half never. I can't do better.",
	},
	["cls.warlock.battle.w35.offer.006"] = {
		"I'd settle for an apology. A growl will do.",
		"Say sorry, in any language. I'll look it up.",
	},
	["cls.warlock.battle.w35.offer.007"] = {
		"No answer counts as a yes. Careful.",
		"Say something. With me, silence is as good as a signature.",
		"Nothing to say? I'll put down yes.",
	},
	["cls.warlock.battle.w35.offer.008"] = {
		"Two coppers on me.",
		"I'd wager on you, if the odds weren't so cruel.",
		"A copper says you're sorry before I am.",
	},
	["cls.warlock.battle.w35.offer.009"] = {
		"Bet you can't guess which hand.",
		"Left or right? A wrong guess costs nothing extra.",
	},
	["cls.warlock.battle.w35.offer.010"] = {
		"If you win, tell it any way you like.",
		"Beat me and the last word is yours. I was saving it.",
	},
	["cls.warlock.battle.w35.offer.011"] = {
		"No. In every language I have.",
		"Whatever it is you want: no.",
		"I refuse. The craft teaches that word first.",
	},
	["cls.warlock.battle.w35.offer.012"] = {
		"I don't kneel. It ruins the cloth.",
		"I bow when I please. Knees are not under discussion.",
	},
	["cls.warlock.battle.w35.offer.013"] = {
		"I keep count. I also round up.",
		"I remember amounts. To the last copper.",
		"One nuisance, carried over. I'm still adding.",
	},
	["cls.warlock.battle.w35.offer.014"] = {
		"Nobody gives me mana for nothing. Why should I?",
		"You're costing me effort. I want it back.",
	},
	["cls.warlock.battle.w35.offer.015"] = {
		"Payment on delivery. And here comes the delivery.",
		"I deliver first. Then you settle.",
	},
	["cls.warlock.battle.w35.offer.016"] = {
		"No discounts. You don't look like a regular.",
		"I'd knock something off, but there's no next time.",
	},
	["cls.warlock.battle.w35.offer.017"] = {
		"Honestly? I'd run. I know how I work.",
		"In your place, I'd be elsewhere by now.",
		"A word of advice, free for once: leave.",
	},
	["cls.warlock.battle.w35.offer.018"] = {
		"Never take the first offer. That was the first.",
		"Always ask what happens if you say yes. For future use.",
	},
	["cls.warlock.battle.w35.offer.019"] = {
		"Don't say please. Please is an opening.",
		"No promises. Not even as a joke.",
		"Say nothing I'd have to keep.",
	},
	["cls.warlock.battle.w35.offer.020"] = {
		"One warning. I owe that much, even to this.",
		"Say it plainly, once. Then at least it was said.",
		"Offer it the door. Mean it, too.",
	},
	["cls.warlock.battle.w35.offer.021"] = {
		"Suppose it accepts? I've nothing ready for a yes.",
		"I've a plan for no. I've never had one for yes.",
	},
	["cls.warlock.battle.w35.offer.022"] = {
		"I'd rather argue. Arguing is where I win.",
		"Words are all I ever learned to throw.",
		"Could I talk it out of this? I've talked to worse.",
	},
	["cls.warlock.battle.w35.offer.023"] = {
		"holds up one hand, as one stops a visitor outside a sickroom.",
		"shows the foe a flat palm: one moment, please.",
	},
	["cls.warlock.battle.w35.offer.024"] = {
		"smiles with the mouth only, the way one smiles at a first offer.",
		"produces a thin smile, the negotiating kind.",
		"smiles. It's not an invitation.",
	},
	["cls.warlock.battle.w35.offer.025"] = {
		"points at the foe, then at somewhere far off, hopefully.",
		"suggests, with two fingers, that the foe might go elsewhere.",
		"makes a small shooing motion.",
	},
	["cls.warlock.battle.w35.offer.026"] = {
		"says good-bye to the foe, a little early.",
		"wishes the foe a safe journey, in a tone that rules it out.",
	},
	["cls.warlock.battle.w35.offer.027"] = {
		"names a figure to the foe, reconsiders, and doubles it.",
		"quotes the foe a sum, out loud, and won't hear of less.",
	},
	["cls.warlock.battle.w35.order.001"] = {
		"First the long word, then the short ones. You may interrupt at the comma.",
		"The long word goes first. It has the farthest to travel.",
		"Long word, short word, step.",
	},
	["cls.warlock.battle.w35.order.002"] = {
		"Which one first? The one I'd be sorry to have left for later.",
		"Start with whatever I'd forget.",
	},
	["cls.warlock.battle.w35.order.003"] = {
		"You're second on my list. First I have to find the list.",
		"Item one is you. Item two is also you.",
		"There's an order to this, and you're in it.",
	},
	["cls.warlock.battle.w35.order.004"] = {
		"sorts things nobody else can see: this one here, that one there, the rest behind.",
		"moves an unseen thing one place over.",
	},
	["cls.warlock.battle.w35.order.005"] = {
		"Ward, step, fire. In that order, or it's only shouting.",
		"Covered first, clever second.",
		"My own skin before anything else. I've only the one.",
	},
	["cls.warlock.battle.w35.order.006"] = {
		"A curse first, while I can still be polite about it.",
		"Curse first. It reads better.",
	},
	["cls.warlock.battle.w35.order.007"] = {
		"The verb comes last in this language. Stay alive until the verb.",
		"Get to the verb. All the rest is noise.",
		"Subject, object, trouble.",
	},
	["cls.warlock.battle.w35.order.008"] = {
		"lets three small sparks go and keeps a larger one cupped in the other hand.",
		"clears the small things first, like a desk.",
	},
	["cls.warlock.battle.w35.order.009"] = {
		"I'm about to start something slow. Make yourself uncomfortable.",
		"The slow part needs me once. After that it only needs you.",
		"This one's slow. I hope you brought something to do.",
	},
	["cls.warlock.battle.w35.order.010"] = {
		"Broth on first, chopping after. Same rule, worse kitchen.",
		"Simmer first, fry later.",
	},
	["cls.warlock.battle.w35.order.011"] = {
		"Rush me and I'll do it fast. Leave me be and I'll do it slowly. Your choice.",
		"I do slow and I do sudden. How would you like to be annoyed?",
		"Slow, or sudden? Both. Fine.",
	},
	["cls.warlock.battle.w35.order.012"] = {
		"starts on something long and low, with all the patience of threading a very small needle.",
		"begins slowly, like someone with a great many candles to light.",
	},
	["cls.warlock.battle.w35.order.013"] = {
		"Fire is day labor. Don't send for it before there's something to do.",
		"Short instructions for the fire, and give them early.",
		"Fire works. It doesn't think. I think.",
	},
	["cls.warlock.battle.w35.order.014"] = {
		"I keep the quick trick for emergencies. Please don't become one.",
		"The quick one? You haven't earned it.",
	},
	["cls.warlock.battle.w35.order.015"] = {
		"The smallest flame that will do. Then the next smallest.",
		"Try the cheap key first. Plenty of locks are lazy.",
		"Start small. Big doors are hard to shut.",
	},
	["cls.warlock.battle.w35.order.016"] = {
		"I can afford about a minute of you.",
		"One minute. You're not worth more than that in candles.",
		"You're over budget already.",
	},
	["cls.warlock.battle.w35.order.017"] = {
		"Life into mana only when the well is dry. Dry, and I don't mean low.",
		"No borrowing from my own health while I can help it. I'm a reluctant lender.",
		"Leave my health out of it. For now.",
	},
	["cls.warlock.battle.w35.order.018"] = {
		"The plain version first. The ornate one eats mana like a guest.",
		"You get the plain version. The other is on request.",
		"Nothing ornate. Ornate is dear.",
	},
	["cls.warlock.battle.w35.order.019"] = {
		"weighs one empty hand against the other and goes with the lighter.",
		"starts a very grand gesture, seems to recall what those cost, and makes a small one.",
	},
	["cls.warlock.battle.w35.order.020"] = {
		"snuffs a small flame between two fingers: not needed, not wasted.",
		"lets a spark go out in one palm, pleased with the saving.",
	},
	["cls.warlock.battle.w35.order.021"] = {
		"Spend on the start, save on the middle, keep the end in a pocket.",
		"If half will do, send half.",
		"What's the least I can get away with? A little more than that, then.",
	},
	["cls.warlock.battle.w35.order.022"] = {
		"Interrupt me and I start over. From the top. Louder.",
		"There will be no coughing during the second part.",
		"Questions at the end.",
	},
	["cls.warlock.battle.w35.order.023"] = {
		"Say it interrupts me: something shorter. Say it interrupts that too: legs.",
		"When a working breaks, don't mend it. Begin a smaller one.",
		"Broken? Leave the pieces.",
	},
	["cls.warlock.battle.w35.order.024"] = {
		"stops halfway through a word, holds the place with a finger, and goes on.",
		"drops a syllable, shrugs, and covers the gap with a louder one.",
	},
	["cls.warlock.battle.w35.order.025"] = {
		"Never strike a warlock in the middle of a word. The word has to go somewhere.",
		"Don't jog my elbow. This part spills.",
	},
	["cls.warlock.battle.w35.order.026"] = {
		"talks straight over the noise, like a clerk close to closing time.",
		"asks for quiet, gets none, starts.",
	},
	["cls.warlock.battle.w35.order.027"] = {
		"Leave a gap in the sentence for whatever goes wrong.",
		"Interruptions are coming. Lay a place.",
	},
	["cls.warlock.battle.w35.order.028"] = {
		"There's one thing I'm not going to use. Ask me about it later.",
		"I have a last resort. It hates being called early.",
		"Something stays on the shelf. Be glad.",
	},
	["cls.warlock.battle.w35.order.029"] = {
		"Leave one drawer shut, however hard it rattles.",
		"Never clear the whole shelf in the first minute.",
		"Hold something back. Anything.",
	},
	["cls.warlock.battle.w35.order.030"] = {
		"closes one hand on nothing and keeps it shut, working only with the other.",
		"begins with two fingers. The rest wait.",
	},
	["cls.warlock.battle.w35.order.031"] = {
		"The drain is for when I'm the one running short.",
		"Drain last. Opening with it is greed.",
	},
	["cls.warlock.battle.w35.order.032"] = {
		"I won't show you the worst of it. I'm the one who has to tidy up.",
		"You're getting the version for company.",
		"The rest stays locked. You'd agree, if you saw it.",
	},
	["cls.warlock.battle.w35.order.033"] = {
		"Which spell is pulling at me hardest? That one waits.",
		"The one I want most stays put.",
	},
	["cls.warlock.battle.w35.order.034"] = {
		"The long word now or never. There's no room for it in the middle.",
		"The long one needs four steps of peace. Are there four?",
		"Is there time for the long one?",
	},
	["cls.warlock.battle.w35.order.035"] = {
		"What I need has nine syllables. Do enjoy the first eight.",
		"Nine syllables. You'll only mind the last.",
	},
	["cls.warlock.battle.w35.order.036"] = {
		"draws out the first syllable, judges, and hurries the rest.",
		"holds a gesture two steps longer than is comfortable, then lets it snap shut.",
	},
	["cls.warlock.battle.w35.order.037"] = {
		"Could you hold off for, say, half a sentence?",
		"Only as far as the full stop, if you'd be so kind.",
		"Half a sentence. It's all I ask.",
	},
	["cls.warlock.battle.w35.order.038"] = {
		"makes the whole gesture once in miniature, inside the sleeve, before making it large.",
		"tries it out with nothing in it, then begins in earnest.",
	},
	["cls.warlock.battle.w35.order.039"] = {
		"waits, both hands ready and neither one moving.",
		"lets the first moment go by untouched, and uses the second.",
		"waits. Then doesn't.",
	},
	["cls.warlock.battle.w35.order.040"] = {
		"Forget what I was about to do. You weren't meant to know anyway.",
		"New plan. Same as the old, but ruder.",
	},
	["cls.warlock.battle.w35.order.041"] = {
		"leaves one gesture half made and picks up a harsher one.",
		"crosses it all out and starts afresh.",
	},
	["cls.warlock.battle.w35.order.042"] = {
		"reads ahead in a plan that exists nowhere, and skips a chapter.",
		"hesitates between two gestures and makes a third.",
		"has a better idea; the eyebrows show it first.",
	},
	["cls.warlock.battle.w35.order.043"] = {
		"I reserve the right to amend this.",
		"First amendment: everything I'd planned up to here was a draft.",
		"That was only the draft.",
	},
	["cls.warlock.battle.w35.order.044"] = {
		"Plans are like well-mannered demons: they agree to everything and mean none of it.",
		"This plan agreed too quickly.",
	},
	["cls.warlock.battle.w35.order.045"] = {
		"says one thing and shapes another with the free hand, and neither gets in the way.",
		"works each hand at its own speed, like two clerks not on speaking terms.",
	},
	["cls.warlock.battle.w35.order.046"] = {
		"Left hand keeps the old promise, right hand makes the new one. Don't mix them up.",
		"Two jobs open. Smudge neither.",
	},
	["cls.warlock.battle.w35.order.047"] = {
		"I can walk and ruin your mood at the same time. Watch.",
		"Walking, talking, setting fire to things. Which would you like me to drop?",
	},
	["cls.warlock.battle.w35.order.048"] = {
		"While one thing works, do the other. Never stand and admire.",
		"An idle hand? Give it a job.",
		"No admiring. Next.",
	},
	["cls.warlock.battle.w35.order.049"] = {
		"One eye on you, the other on my grammar.",
		"If I look distracted, I'm handling you and a translation.",
	},
	["cls.warlock.battle.w35.order.050"] = {
		"keeps one low note going while the hands see to something else.",
		"beats time with one foot and makes the hands keep up.",
	},
	["cls.warlock.battle.w35.order.051"] = {
		"Choose where to stop before starting. Otherwise I don't.",
		"Where does this end? Draw the line now, and keep behind it.",
		"Enough has a size. Fix it now.",
	},
	["cls.warlock.battle.w35.order.052"] = {
		"Say enough and I'll stop. I mean it. That's in the terms.",
		"You can end this. It takes no study.",
	},
	["cls.warlock.battle.w35.order.053"] = {
		"The craft will say: one more. The answer is no. Practice it now.",
		"After the last, none. Not a small one.",
	},
	["cls.warlock.battle.w35.order.054"] = {
		"says something brief before beginning, in the tone used for setting limits.",
		"presses both palms down on nothing, as if fixing the height of a lid.",
	},
	["cls.warlock.battle.w35.order.055"] = {
		"I stop when you stop. That's the entire arrangement.",
		"You stop first. I'll copy you.",
	},
	["cls.warlock.battle.w35.order.056"] = {
		"Sleeves, stance, fingers, and... yes, all right, coming.",
		"Circle, candles, chalk... none of that, then. Good.",
		"Item one. Oh, never mind.",
	},
	["cls.warlock.battle.w35.order.057"] = {
		"Hands clean, hem clear, word ready, word... which word?",
		"All ready, except the thing itself.",
	},
	["cls.warlock.battle.w35.order.058"] = {
		"murmurs a list, gets as far as the third item, and skips to the last.",
		"ticks off two things on an unseen list and waves the remainder away.",
	},
	["cls.warlock.battle.w35.order.059"] = {
		"Seven things to check before any working. I get two.",
		"Two checks, in place of seven. Choose well.",
		"Yes, but which two?",
	},
	["cls.warlock.battle.w35.order.060"] = {
		"I had a checklist. You're standing on it, more or less.",
		"Where was I? Four. No, three. Burning.",
	},
	["cls.warlock.battle.w35.order.061"] = {
		"The plan: I win. The details are still being copied out.",
		"Step one, survive. Step two, act surprised.",
		"My plan is you, falling over.",
	},
	["cls.warlock.battle.w35.order.062"] = {
		"My strategy would fit on a thumbnail. Most of it says run.",
		"I have half a strategy. It's the half without the verbs.",
	},
	["cls.warlock.battle.w35.order.063"] = {
		"First I set fire to something. Then I look for a reason.",
		"The answer is fire. There's an appendix: more fire.",
		"Fire, then thinking. Usually the other way round.",
	},
	["cls.warlock.battle.w35.order.064"] = {
		"In the version I rehearsed, this is where you apologize.",
		"You surrender here. It's on the page.",
	},
	["cls.warlock.battle.w35.order.065"] = {
		"explains the plan to {g:his|her} own left hand, which looks unconvinced.",
		"agrees with a plan nobody else has heard, and winces at one part of it.",
	},
	["cls.warlock.battle.w35.order.066"] = {
		"Three plans: one good, one quick, one that needs a goat.",
		"The plan calls for a goat. I'll manage without.",
		"No goat. Second plan.",
	},
	["cls.warlock.battle.w35.snag.001"] = {
		"My own hem has tripped me more often than any foe.",
		"The hem is on its side. I've long suspected it.",
		"Two foes: that one, and my hem.",
	},
	["cls.warlock.battle.w35.snag.002"] = {
		"steps back, finds {g:his|her} own hem underfoot, and stays exactly there, as though by choice.",
		"frees a trodden hem with a small tug and a very calm face.",
	},
	["cls.warlock.battle.w35.snag.003"] = {
		"That was the hem. You had no part in it.",
		"Don't look pleased. The hem did that.",
		"One point to my hem. None to you.",
	},
	["cls.warlock.battle.w35.snag.004"] = {
		"Whoever sewed this thought I'd only ever walk forward.",
		"Cut for sitting at a desk. And here I am, going backward.",
	},
	["cls.warlock.battle.w35.snag.005"] = {
		"gathers a fistful of cloth at the knee, like someone crossing a ditch in good clothes.",
		"hitches the hem up two inches and is suddenly all business.",
	},
	["cls.warlock.battle.w35.snag.006"] = {
		"That vowel was long. It wanted to be short. What have I just asked for?",
		"Wrong vowel. Did anything hear it?",
		"Short! It was short. Now wait and see.",
	},
	["cls.warlock.battle.w35.snag.007"] = {
		"Ignore that last word. It's about a goat.",
		"That came out as a recipe. One moment.",
		"You didn't hear that syllable.",
	},
	["cls.warlock.battle.w35.snag.008"] = {
		"trips on a syllable and glares at the spot where it stood.",
		"repeats one word three times, with a new kind of dislike on each.",
		"bites off the end of a wrong word before it can do any harm.",
	},
	["cls.warlock.battle.w35.snag.009"] = {
		"Nobody chats in this tongue, and I must do it with that in front of me.",
		"A dead language, and it picks now to be difficult.",
		"Who needs six consonants in a row?",
	},
	["cls.warlock.battle.w35.snag.010"] = {
		"I say it much better when nobody's rushing me.",
		"My accent is usually better than this.",
		"You try saying it.",
	},
	["cls.warlock.battle.w35.snag.011"] = {
		"rolls a sleeve up; it rolls itself down. This happens twice.",
		"loses one hand inside a sleeve and sends the other in after it.",
	},
	["cls.warlock.battle.w35.snag.012"] = {
		"One moment. My hand is in here somewhere.",
		"The sleeve has eaten my hand. Bear with me.",
	},
	["cls.warlock.battle.w35.snag.013"] = {
		"Wide sleeves look splendid in portraits. Nobody charges at a portrait.",
		"Who decided magic needs this much sleeve?",
		"Too much sleeve. Far too much.",
	},
	["cls.warlock.battle.w35.snag.014"] = {
		"finds a thread hanging from one cuff and, against all reason, deals with it first.",
		"snaps off a loose thread, looks for a pocket to put it in, and gives up.",
	},
	["cls.warlock.battle.w35.snag.015"] = {
		"Don't step there. That was the good powder.",
		"Leave that where it fell. It's mine, and it isn't healthy.",
	},
	["cls.warlock.battle.w35.snag.016"] = {
		"There goes a pinch of something. What was it for? Not for now, I hope.",
		"Something fell. Let it be pepper.",
	},
	["cls.warlock.battle.w35.snag.017"] = {
		"drops something small, follows it down with {g:his|her} eyes, and writes it off.",
		"pats one pocket, then the next, then the first, with growing interest.",
		"catches a falling pouch against one knee and leaves it there, for now.",
	},
	["cls.warlock.battle.w35.snag.018"] = {
		"Wrong pocket. That's string. Why do I own so much string?",
		"String, wax, more string. Nothing with teeth.",
	},
	["cls.warlock.battle.w35.snag.019"] = {
		"If you find a stub of chalk down there, it's mine.",
		"Mind my chalk. I'll want it back.",
		"Chalk down. Carry on.",
	},
	["cls.warlock.battle.w35.snag.020"] = {
		"pushes back a hood that has come down over both eyes at the worst moment.",
		"flicks away a fold of cloth that keeps coming back to visit {g:his|her} face.",
		"peers out from under a hood with a good deal of dignity.",
	},
	["cls.warlock.battle.w35.snag.021"] = {
		"The hood is there to look mysterious. It works. I can't see a thing.",
		"I can see half a foe. Assume the other half.",
	},
	["cls.warlock.battle.w35.snag.022"] = {
		"Wait, I can't see you. Say something.",
		"Where did you go? Ah. The hood.",
	},
	["cls.warlock.battle.w35.snag.023"] = {
		"Hood up, I look the part. Hood down, I see the foe. Choose.",
		"Down with the hood. Mystery can wait.",
	},
	["cls.warlock.battle.w35.snag.024"] = {
		"Ring finger, pay attention. The sign needs all five of you.",
		"Four fingers obey. The fifth is thinking it over.",
		"Bend, you. Bend.",
	},
	["cls.warlock.battle.w35.snag.025"] = {
		"shakes out a cramped hand as if flicking water from it.",
		"straightens a stubborn finger with the help of the other hand.",
		"cracks one knuckle and frowns at it for speaking out of turn.",
	},
	["cls.warlock.battle.w35.snag.026"] = {
		"Too much copying. The hand has closed around a pen that isn't there.",
		"A scribe's cramp. Of all the ways to begin.",
	},
	["cls.warlock.battle.w35.snag.027"] = {
		"Excuse the gesture. It's a cramp.",
		"That sign was a cramp. The next one is meant.",
	},
	["cls.warlock.battle.w35.snag.028"] = {
		"Where was I? After the second turn, before the part that bites.",
		"I've lost the line. Go back to the last word I trust.",
		"Third line. Or was it the fourth?",
	},
	["cls.warlock.battle.w35.snag.029"] = {
		"You've made me lose my place. That's bad news for you as well.",
		"Quiet, please. I was in the middle of a sentence.",
		"There. Now I must start over.",
	},
	["cls.warlock.battle.w35.snag.030"] = {
		"moves {g:his|her} lips through the words, loses them, and goes back to fetch them.",
		"stops in the middle of a phrase and stares hard at nothing, hunting for the rest.",
		"takes the phrase from the top, faster and slightly offended.",
	},
	["cls.warlock.battle.w35.snag.031"] = {
		"Half a sentence is the dangerous half. Finish it, whatever it says.",
		"Never leave one of these unfinished. Never.",
		"Get to the last word. Quickly.",
	},
	["cls.warlock.battle.w35.snag.032"] = {
		"Luck never gives. Somewhere there's always a receipt.",
		"If luck helps, check it for strings afterward.",
	},
	["cls.warlock.battle.w35.snag.033"] = {
		"I don't use luck. I've seen who lends it.",
		"No luck for me, thank you. Not at those rates.",
		"Keep your luck. Mine has conditions.",
	},
	["cls.warlock.battle.w35.snag.034"] = {
		"Let it be clumsy. I ask for nothing grand. Merely clumsy.",
		"Slow, please. Or clumsy. I'm not fussy.",
	},
	["cls.warlock.battle.w35.snag.035"] = {
		"crosses two fingers, recalls what else that sign means, and uncrosses them in a hurry.",
		"starts a lucky gesture, sees what it really means, and puts the hand away.",
	},
	["cls.warlock.battle.w35.snag.036"] = {
		"I'd wish you luck, but something might grant it.",
		"No good wishes. Something may hear.",
	},
	["cls.warlock.battle.w35.snag.037"] = {
		"The plan had four parts. I've kept the last one, where I win.",
		"Plan's gone. Keep the ending.",
		"Skip to the last page. I like that one.",
	},
	["cls.warlock.battle.w35.snag.038"] = {
		"I'm making this up. That ought to worry you.",
		"This next part isn't in any book.",
		"Hold that pose. It's for research.",
	},
	["cls.warlock.battle.w35.snag.039"] = {
		"Improvised magic is how cellars lose their ceilings. Keep it small.",
		"Improvise, but small. Small things can be swept up.",
	},
	["cls.warlock.battle.w35.snag.040"] = {
		"starts one gesture, turns it into a second, and finishes with a third nobody ordered.",
		"joins halves of two different signs and waits, a little curious, for the result.",
	},
	["cls.warlock.battle.w35.snag.041"] = {
		"What would someone cleverer do? Not be here. Very helpful.",
		"What do the books advise? Don't. They always advise don't.",
	},
	["cls.warlock.battle.w35.snag.042"] = {
		"Do you know, I've never tried it this way round.",
		"Let's see what it does if I say it backward.",
		"This may work. Stand still for it.",
	},
	["cls.warlock.battle.w35.snag.043"] = {
		"I can also simply hit you.",
		"If the words fail, I have an arm. It's not much of an arm.",
		"Grammar's over. Duck.",
	},
	["cls.warlock.battle.w35.snag.044"] = {
		"What's in my hand? Something solid. Good. It has just become a weapon.",
		"Heavy end outward. That's all I know about it.",
		"Is it solid? Then swing it.",
	},
	["cls.warlock.battle.w35.snag.045"] = {
		"changes {g:his|her} grip from the one for lecturing to the one for beating carpets.",
		"weighs what is in {g:his|her} hand with purely scholarly interest.",
	},
	["cls.warlock.battle.w35.snag.046"] = {
		"Swinging things is beneath me. So is losing. Swing.",
		"Thumping is undignified. Also quick.",
	},
	["cls.warlock.battle.w35.snag.047"] = {
		"You saw nothing. Let's keep it so.",
		"That stumble was ceremonial.",
		"An ancient opening step. Few people know it.",
	},
	["cls.warlock.battle.w35.snag.048"] = {
		"I had a cruel remark ready. It's gone. It had a weasel in it.",
		"Skip the threats. My voice has come out a whole tone too high.",
	},
	["cls.warlock.battle.w35.snag.049"] = {
		"straightens up, squares {g:his|her} shoulders and, in the process, loses a button.",
		"recovers {g:his|her} dignity piece by piece, starting with the collar.",
	},
	["cls.warlock.battle.w35.snag.050"] = {
		"They scare children with people like me. Nobody mentions the tripping.",
		"Scary stories leave out the tripping.",
	},
	["cls.warlock.battle.w35.snag.051"] = {
		"I meant to look solemn and terrible. It's been spoiled.",
		"Give me a moment to look sinister.",
		"I had a better entrance planned.",
	},
	["cls.warlock.battle.w35.snag.052"] = {
		"considers a trailing bootlace and tucks it into the boot instead of tying it.",
		"stamps twice on a loose bootlace, to teach it its place.",
	},
	["cls.warlock.battle.w35.snag.053"] = {
		"puts out, with two fingers, a spark on {g:his|her} own collar.",
		"slaps at a small flame that had no business being on {g:his|her} shoulder.",
	},
	["cls.warlock.battle.w35.snag.054"] = {
		"sneezes in the middle of a word of power, and waits to learn what it did.",
		"hiccups on a forbidden syllable, then checks that both feet are still there.",
	},
	["cls.warlock.battle.w35.snag.055"] = {
		"strikes a solemn pose and wobbles slightly in the middle of it.",
		"points at the foe, notices it is the wrong hand, and points with the other.",
	},
	["cls.warlock.battle.w35.snag.056"] = {
		"snags a cuff on {g:his|her} own belt and wins that fight first.",
		"undoes a knot of cords at {g:his|her} belt one-handed, without looking down.",
	},
	["cls.warlock.battle.w35.snag.057"] = {
		"An itch between the shoulder blades, where no spell can reach.",
		"An itch. There's surely a page on that, and surely a catch.",
	},
	["cls.warlock.battle.w35.space.001"] = {
		"Stay about there. I argue better across a room.",
		"Ten paces is cordial. Nine is a quarrel.",
		"Further. No, further than that.",
	},
	["cls.warlock.battle.w35.space.002"] = {
		"What can I get done before the gap closes? Two things. One, to be honest.",
		"Distance is time. I'll invent the rest.",
	},
	["cls.warlock.battle.w35.space.003"] = {
		"retreats in short, even steps, like someone paying out thread.",
		"walks backward as calmly as a draper measuring cloth.",
	},
	["cls.warlock.battle.w35.space.004"] = {
		"Come too near and I'll frighten you back to a decent distance.",
		"One step more and I get frightening.",
	},
	["cls.warlock.battle.w35.space.005"] = {
		"Cloth needs room the way fish need water. Find some.",
		"Wanted: a little emptiness, right in front of me.",
		"Room. Make some room.",
	},
	["cls.warlock.battle.w35.space.006"] = {
		"One arm's length all around me is private. Can you read?",
		"Nobody stands on this side of my sleeve.",
		"Mind the line. Yes, the one you can't see.",
	},
	["cls.warlock.battle.w35.space.007"] = {
		"holds one palm out flat, and guards whatever room there is behind it.",
		"puts a whole sleeve's length in between.",
	},
	["cls.warlock.battle.w35.space.008"] = {
		"backs up until there's space for both sleeves, and only then begins.",
		"backs off at a slant, hem in one hand, lips already busy.",
		"makes room, then noise.",
	},
	["cls.warlock.battle.w35.space.009"] = {
		"Stand where a mistake has room to land.",
		"Where will the worst of it fall? Be elsewhere.",
		"Not under it. Beside it.",
	},
	["cls.warlock.battle.w35.space.010"] = {
		"turns in place once, heel and toe, closing a circle only {g:he|she} can see.",
		"steps as one does around wet paint.",
	},
	["cls.warlock.battle.w35.space.011"] = {
		"I'll stand here. If here goes badly, I'll stand there.",
		"No, this spot. The other one looked too welcoming.",
		"Here. No. Here.",
	},
	["cls.warlock.battle.w35.space.012"] = {
		"No time for a circle. Stand as if there were one.",
		"Without a circle, every side is the front.",
		"No chalk. Feet, then.",
	},
	["cls.warlock.battle.w35.space.013"] = {
		"measures off two paces to one side, very seriously, and stays there.",
		"tries one spot, then the one beside it, like a guest choosing a chair.",
	},
	["cls.warlock.battle.w35.space.014"] = {
		"You take the brave spot. I'll have the sensible one.",
		"The dull end of this for me, please.",
	},
	["cls.warlock.battle.w35.space.015"] = {
		"First the way out, then the way in. Any decent contract has both.",
		"Where's the clause that lets me leave?",
	},
	["cls.warlock.battle.w35.space.016"] = {
		"If this gets dull I'll leave halfway. Don't take it badly.",
		"I may step out. I'd leave something burning.",
		"If I walk off, carry on without me.",
	},
	["cls.warlock.battle.w35.space.017"] = {
		"looks for a way out before looking at the foe, the way some read the last page first.",
		"picks a direction to leave in, marks it with one heel, and returns to work.",
	},
	["cls.warlock.battle.w35.space.018"] = {
		"If it goes badly, I make it run. If it won't run, I will.",
		"Somebody runs. Preferably not me.",
	},
	["cls.warlock.battle.w35.space.019"] = {
		"A retreat needs a signal. The third mishap, say. Then go, no debate.",
		"Three mishaps and I leave. That's binding.",
		"After the third, out.",
	},
	["cls.warlock.battle.w35.space.020"] = {
		"If I start bowing, it has all gone wrong and I'm leaving.",
		"Very polite means I'm leaving.",
	},
	["cls.warlock.battle.w35.space.021"] = {
		"And at the edges? Whatever sits in the middle is there to be looked at.",
		"Check the margins. The truth is always in the margins.",
		"Corners first. Then you.",
	},
	["cls.warlock.battle.w35.space.022"] = {
		"Is that all of you? I always ask.",
		"Nobody else? I like my sums complete.",
		"Any more where you came from? Speak up.",
	},
	["cls.warlock.battle.w35.space.023"] = {
		"runs a look along the edges of things, as one checks a chalk line for gaps.",
		"looks left, looks right, and leaves the foe for last.",
	},
	["cls.warlock.battle.w35.space.024"] = {
		"Every few words, look up. Readers come to grief with their noses down.",
		"Eyes off the words. They won't run away.",
	},
	["cls.warlock.battle.w35.space.025"] = {
		"I'm looking past you. Don't be hurt, it's procedure.",
		"You're not the only thing I'm watching. Professional habit.",
	},
	["cls.warlock.battle.w35.spark.001"] = {
		"makes a face at some taste nobody offered {g:him|her}.",
		"runs {g:his|her} tongue over {g:his|her} teeth and grimaces: iron.",
		"spits to one side, and it sizzles.",
	},
	["cls.warlock.battle.w35.spark.002"] = {
		"Tastes of door key. Just as it should.",
		"Like licking a hinge. So far, so good.",
		"Ash first, then iron. If the iron comes first, stop.",
	},
	["cls.warlock.battle.w35.spark.003"] = {
		"This tastes dreadful, and I'm doing it for you.",
		"Every time, that taste of burnt spoon. And not one word of thanks.",
	},
	["cls.warlock.battle.w35.spark.004"] = {
		"wipes {g:his|her} mouth, and the hand comes away sooty.",
		"speaks, and a thread of smoke leaves with the last word.",
	},
	["cls.warlock.battle.w35.spark.005"] = {
		"speaks, and every sound nearby falls flat, like a drum left in the damp.",
		"says a word, and the echo arrives first.",
		"lifts a hand, and the noise goes dull.",
	},
	["cls.warlock.battle.w35.spark.006"] = {
		"The echo came back before I'd finished. It's eager.",
		"I heard my last word before I said it. Say it anyway.",
		"An early echo. Don't answer it.",
	},
	["cls.warlock.battle.w35.spark.007"] = {
		"Hear how flat it all sounds? My doing.",
		"Make some noise. Go on. Hear how small it comes out?",
	},
	["cls.warlock.battle.w35.spark.008"] = {
		"mutters, and {g:his|her} own voice runs half a word ahead of {g:him|her}.",
		"snaps two fingers and makes no sound.",
		"speaks in silence, then the sound comes all at once.",
	},
	["cls.warlock.battle.w35.spark.009"] = {
		"My ears popped. It's leaning on the air.",
		"Ears hurt. Swallow, and keep the count.",
	},
	["cls.warlock.battle.w35.spark.010"] = {
		"claps, and the clap arrives late.",
		"stamps a heel, and the thud comes from somewhere else.",
	},
	["cls.warlock.battle.w35.spark.011"] = {
		"stands in a faint rattling of buckles and buttons, all of them {g:his|hers}.",
		"holds one hand out, and small loose things begin to fidget.",
		"presses a jittering buckle still with one thumb.",
	},
	["cls.warlock.battle.w35.spark.012"] = {
		"My buttons want to leave. Nearly ready.",
		"There goes a button. Worry about it after.",
	},
	["cls.warlock.battle.w35.spark.013"] = {
		"If your buckles rattle, that's me.",
		"Hold on to anything small.",
	},
	["cls.warlock.battle.w35.spark.014"] = {
		"brings two fingers together and apart, and leaves the smell of a candle just put out.",
		"trails a smell of snuffed wick.",
		"sniffs at {g:his|her} own hands, and holds them farther off.",
	},
	["cls.warlock.battle.w35.spark.015"] = {
		"Snuffed candle. There it is. The smell comes before, never after.",
		"Hot wax and wet stone. Somebody's home.",
	},
	["cls.warlock.battle.w35.spark.016"] = {
		"That smell, like a candle going out? That's the polite part.",
		"Smell that? It's what I'm about to do.",
	},
	["cls.warlock.battle.w35.spark.017"] = {
		"lifts an empty hand the way one lifts an anvil.",
		"gets a shoulder under something unseen and heaves.",
		"lowers both arms by inches, under a load that does not show.",
	},
	["cls.warlock.battle.w35.spark.018"] = {
		"Heavier than last time. Or I'm lighter.",
		"Lift with the words, not with the back.",
		"It weighs about as much as a wet cat, and it's as glad to be held.",
	},
	["cls.warlock.battle.w35.spark.019"] = {
		"This is getting heavy. I'll have to set it down on someone.",
		"Here, hold this for me.",
		"Heavy. Where would you like it?",
	},
	["cls.warlock.battle.w35.spark.020"] = {
		"digs in {g:his|her} heels and leans back against a pull nobody else can feel.",
		"balances something between {g:his|her} palms, with the care owed to a full pot.",
	},
	["cls.warlock.battle.w35.spark.021"] = {
		"Don't drop it. Don't drop it. Throwing doesn't count as dropping.",
		"Two hands. Always two hands, for this.",
	},
	["cls.warlock.battle.w35.spark.022"] = {
		"There goes the warmth in my feet. The feet always pay first.",
		"It wants heat. Take the feet, I'm not using them.",
	},
	["cls.warlock.battle.w35.spark.023"] = {
		"That word cost me the end of a thought. What was I going to...",
		"Something's missing. A color, I think.",
		"I had a tune in mind. Gone. So that's what it took.",
	},
	["cls.warlock.battle.w35.spark.024"] = {
		"sways a little, as people do when they stand up too fast, and goes on.",
		"looks, for the length of one word, a great deal older.",
		"presses {g:his|her} brow and ends the phrase anyway.",
	},
	["cls.warlock.battle.w35.spark.025"] = {
		"A spoonful of my own life, to thicken it. Level, not heaped.",
		"The broth is thin. In goes a bit of me.",
	},
	["cls.warlock.battle.w35.spark.026"] = {
		"This takes more out of me than you'd think. Don't make me waste it.",
		"I'll be tired for an hour after this. I hope you're flattered.",
		"It costs me. Let's not dawdle.",
	},
	["cls.warlock.battle.w35.spark.027"] = {
		"locks two trembling knees and speaks the next word louder.",
		"goes hoarse on one short sentence, as others do on a long speech.",
	},
	["cls.warlock.battle.w35.spark.028"] = {
		"It pulls from behind the ribs. Give it slack, never the whole rope.",
		"A tug behind the ribs. There's the bill.",
	},
	["cls.warlock.battle.w35.spark.029"] = {
		"stops mid-word, because something has picked up the other end.",
		"waits with one hand out, and then, plainly, is no longer waiting.",
		"smiles thinly: the air has just agreed.",
	},
	["cls.warlock.battle.w35.spark.030"] = {
		"There. It took hold.",
		"Like a fish on the line, only the line is me.",
		"A pause. A longer pause. And yes, it's listening.",
	},
	["cls.warlock.battle.w35.spark.031"] = {
		"It's answered. That was the last quiet moment you'll get.",
		"Ah. It heard that. Did you?",
	},
	["cls.warlock.battle.w35.spark.032"] = {
		"Say it and wait. Waiting is most of it.",
		"Nothing. Nothing. Nothing. There.",
	},
	["cls.warlock.battle.w35.spark.033"] = {
		"starts, as at a hand laid on the shoulder, and speaks faster.",
		"feels about in the empty air until {g:his|her} fingers close on something.",
	},
	["cls.warlock.battle.w35.spark.034"] = {
		"peels a clinging sleeve off {g:his|her} arm, and it crackles.",
		"touches finger to thumb, and winces at a tiny snap.",
		"crackles faintly at the cuffs.",
	},
	["cls.warlock.battle.w35.spark.035"] = {
		"Every thread I wear is standing on end.",
		"Prickling at the nape. Send it downhill.",
	},
	["cls.warlock.battle.w35.spark.036"] = {
		"Don't shake my hand just now.",
		"Touch me and you'll get a jolt. I mean that quite literally.",
	},
	["cls.warlock.battle.w35.spark.037"] = {
		"snaps a spark off one knuckle and looks for a bigger one.",
		"combs the crackle down {g:his|her} sleeves with spread fingers, toward the hands.",
	},
	["cls.warlock.battle.w35.spark.038"] = {
		"holds {g:his|her} palms a foot apart, and whatever is behind them looks crooked.",
		"draws a line in the air, and the view no longer matches on either side of it.",
		"blurs a little, as if behind old glass.",
	},
	["cls.warlock.battle.w35.spark.039"] = {
		"You look wavy. Never mind, that's my side of things.",
		"Do I look crooked? Give it a moment.",
	},
	["cls.warlock.battle.w35.spark.040"] = {
		"dips two fingers into the air as into water, and they look broken.",
		"leaves a smear of color wherever {g:his|her} hand has just been.",
	},
	["cls.warlock.battle.w35.spark.041"] = {
		"sets one foot behind the other, braced as for a door that opens hard.",
		"hunches over {g:his|her} own two hands, a cook at a very small pot.",
		"bends both knees, ready for the kick.",
	},
	["cls.warlock.battle.w35.spark.042"] = {
		"Kicks like a mule. Back foot, back foot.",
		"Loose elbow. A stiff one regrets it later.",
	},
	["cls.warlock.battle.w35.spark.043"] = {
		"I'd step aside. It kicks at both ends.",
		"Mind yourself. I'm told this is loud from the front.",
	},
	["cls.warlock.battle.w35.spark.044"] = {
		"lets a half-made thing slip, catches it by the tail, and starts over.",
		"gives {g:his|her} hand a brisk shake, like a quill that will not write.",
	},
	["cls.warlock.battle.w35.spark.045"] = {
		"It fizzled. No matter. Same word, more spine.",
		"Half a spark. Where's the other half?",
		"It's sulking in my fingers. Coax it.",
	},
	["cls.warlock.battle.w35.spark.046"] = {
		"One moment. It's shy.",
		"It's coming. It had a long way to go.",
		"Nearly. Don't go anywhere.",
	},
	["cls.warlock.battle.w35.spark.047"] = {
		"Slow to wake, quick to bite. Mind it.",
		"It wants out by the shortest way. The shortest way is my sleeve. No.",
	},
	["cls.warlock.battle.w35.spark.048"] = {
		"squeezes one fist tighter, until something leaks out between the fingers.",
		"herds whatever it is along {g:his|her} arm, scolding it in a low voice.",
		"wrings the air like a wet rag.",
	},
	["cls.warlock.battle.w35.work.001"] = {
		"says a word slowly, and the word digs in its heels until the last.",
		"chews a syllable loose and spits it out.",
		"stumbles on one hard sound, backs up, and takes it at a run.",
	},
	["cls.warlock.battle.w35.work.002"] = {
		"Three consonants in a row. Whoever made this language had no lips.",
		"There's a sound in the middle that no tongue likes. Push through it.",
		"That vowel bites.",
	},
	["cls.warlock.battle.w35.work.003"] = {
		"Wait. This word has a handle somewhere.",
		"It's a long word, and it kicks.",
	},
	["cls.warlock.battle.w35.work.004"] = {
		"works {g:his|her} jaw sideways around a word built for a different mouth.",
		"mutters something that is all edges, and has to swallow after it.",
	},
	["cls.warlock.battle.w35.work.005"] = {
		"Don't rush the last syllable. It's the one holding up the rest.",
		"End it short. Drag it and it sags.",
	},
	["cls.warlock.battle.w35.work.006"] = {
		"repeats the same short word three times, each time lower, until it catches.",
		"says it once for the tongue, once for the teeth, and the third time in earnest.",
		"grinds one word down until it fits.",
	},
	["cls.warlock.battle.w35.work.007"] = {
		"shakes one hand hard, the way one wakes a foot that has gone numb.",
		"rubs two fingertips together and, by the look of it, feels only one.",
		"works a stiff thumb straight by force.",
	},
	["cls.warlock.battle.w35.work.008"] = {
		"There go the fingertips. Good. That means it's coming.",
		"Numb to the second knuckle. On time.",
		"Can't feel my thumbs. Excellent.",
	},
	["cls.warlock.battle.w35.work.009"] = {
		"My left hand's gone numb. You should take that personally.",
		"Pins and needles to the elbow, for you.",
	},
	["cls.warlock.battle.w35.work.010"] = {
		"folds three fingers in and leaves two out, and the two begin to tremble.",
		"steadies one hand with the other until the shaking finds a rhythm.",
		"hooks two fingers around nothing and tugs.",
	},
	["cls.warlock.battle.w35.work.011"] = {
		"draws something tight between {g:his|her} hands, though nothing can be seen there.",
		"winds nothing at all around one hand, and the nothing pulls taut.",
	},
	["cls.warlock.battle.w35.work.012"] = {
		"murmurs, and the dust around {g:his|her} feet rises to the ankle and stays there.",
		"scuffs up dust that forgets to settle.",
		"speaks low, and the dust nearby draws itself into rings.",
	},
	["cls.warlock.battle.w35.work.013"] = {
		"Grit is climbing my sleeve. It's working, then.",
		"Dust going up, not down. The right sign.",
		"Ash on the rise. Good.",
	},
	["cls.warlock.battle.w35.work.014"] = {
		"See the dust? It has more sense than you. It's leaving.",
		"When dust floats, I'd be elsewhere.",
	},
	["cls.warlock.battle.w35.work.015"] = {
		"opens one hand, and ash drifts upward.",
		"shakes out a sleeve, and the ash that falls takes its time about landing.",
	},
	["cls.warlock.battle.w35.work.016"] = {
		"stands quite still while {g:his|her} sleeves stir on their own.",
		"gathers something in, and every loose fold {g:he|she} wears leans toward it.",
		"lets both cuffs flutter, with no hand to move them.",
	},
	["cls.warlock.battle.w35.work.017"] = {
		"My hem's lifting. It's only the work.",
		"The cloth always feels it before I do.",
		"Sleeves first, then skin, then bone. Then let go.",
	},
	["cls.warlock.battle.w35.work.018"] = {
		"pins a billowing sleeve flat with an elbow and goes on muttering.",
		"slaps down {g:his|her} own collar, which has begun to rise.",
		"shoos {g:his|her} own hem back down.",
	},
	["cls.warlock.battle.w35.work.019"] = {
		"My sleeves? I'm not the one moving them.",
		"Ignore the sleeves. They get excited.",
	},
	["cls.warlock.battle.w35.work.020"] = {
		"clenches {g:his|her} teeth on a hum that is coming from somewhere lower down.",
		"presses a knuckle to {g:his|her} jaw, where something has started to buzz.",
		"hums one low note with closed lips, and the note goes on a little without {g:him|her}.",
	},
	["cls.warlock.battle.w35.work.021"] = {
		"In the back teeth now. Nearly there.",
		"That buzz in the molars is the closest thing I have to a starting bell.",
		"My teeth are ringing. Good.",
	},
	["cls.warlock.battle.w35.work.022"] = {
		"Can you hear that hum? No? It's about to get louder.",
		"That noise is my teeth. Wait for it.",
		"This one hums.",
	},
	["cls.warlock.battle.w35.work.023"] = {
		"lays two fingers on {g:his|her} own breastbone, feels for the tremor, and finds it.",
		"plants both feet and lets the humming climb from heel to hip to hand.",
	},
	["cls.warlock.battle.w35.work.024"] = {
		"Higher than usual, this hum. Pitch it down, pitch it down.",
		"Out of tune by a hair. It'll do.",
	},
	["cls.warlock.battle.w35.work.025"] = {
		"cups {g:his|her} hands, and cold pools in them like water.",
		"turns both palms down, and the cold that drops from them is nearly heavy.",
		"flexes a hand gone stiff with cold.",
	},
	["cls.warlock.battle.w35.work.026"] = {
		"Cold in the palm, wide as a coin. Wait until it's a plate.",
		"A cold spot in each palm. Line them up.",
	},
	["cls.warlock.battle.w35.work.027"] = {
		"You'll want a coat.",
		"Feel that chill? I've only cleared my throat.",
		"It gets colder before it gets worse.",
	},
	["cls.warlock.battle.w35.work.028"] = {
		"tucks one hand under the other arm to warm it, muttering through clenched teeth.",
		"flicks rime from {g:his|her} fingernails.",
	},
	["cls.warlock.battle.w35.work.029"] = {
		"The cold comes in by the fingers and asks for the elbow. The elbow is where it stops.",
		"As far as the elbow, cold. House rules.",
		"Any colder and I'd need a scarf.",
	},
	["cls.warlock.battle.w35.work.030"] = {
		"pulls back a hand grown too hot to hold near {g:his|her} own sleeve.",
		"gives off heat like a shut stove: plenty to feel, nothing to see.",
		"holds out an empty hand, and the air above it ripples.",
	},
	["cls.warlock.battle.w35.work.031"] = {
		"Heat with nothing burning. I'll never like that part.",
		"Hot, and no glow. Don't go looking for the glow.",
		"Whose heat is this? Don't ask. Aim it.",
	},
	["cls.warlock.battle.w35.work.032"] = {
		"Stand back, it's hotter than it looks. I know it doesn't look like anything.",
		"You can't see it. Your whiskers would know, if you've got whiskers.",
	},
	["cls.warlock.battle.w35.work.033"] = {
		"touches a damp thumb to {g:his|her} own palm, and it hisses.",
		"tosses something unseen and very hot from hand to hand.",
	},
	["cls.warlock.battle.w35.work.034"] = {
		"traces a quick sign on {g:his|her} palm with a thumbnail, and closes the hand on it.",
		"knocks two knuckles together, softly, and waits for an answer.",
	},
	["cls.warlock.battle.w35.work.035"] = {
		"wades one step forward, through air that has turned thick.",
		"leans on nothing, and the nothing gives.",
		"moves both hands as if under water.",
	},
	["cls.warlock.battle.w35.work.036"] = {
		"rolls {g:his|her} hands one over the other, winding up something that clicks.",
		"turns one hand with effort, like a key in a rusted lock.",
	},
	["cls.warlock.battle.w35.work.037"] = {
		"rubs {g:his|her} hands, and they rasp like two dry slates.",
		"cracks the knuckles of one hand, and something cracks back.",
	},
	["cls.warlock.battle.w35.work.038"] = {
		"recites quickly and without expression, the way others read out a list of cargo.",
		"chants on two notes, neither pretty.",
		"counts backward in a language that has no one.",
	},
	["cls.warlock.battle.w35.work.039"] = {
		"goes quiet between one word and the next, listening for how much is left.",
		"rests {g:his|her} forehead on the back of one hand, briefly, then raises the hand.",
	},
	["cls.warlock.battle.w35.work.040"] = {
		"glares at a finger that has started to smoke before its turn.",
		"pinches out a flame that came too early.",
	},
	["cls.warlock.battle.w35.work.041"] = {
		"pulls {g:his|her} hands apart slowly, as though they had been glued.",
		"parts {g:his|her} hands with a grunt, like someone opening a swollen drawer.",
	},
	["cls.warlock.battle.w35.work.042"] = {
		"whistles one thin note through {g:his|her} teeth, and nearby metal answers it.",
		"taps a rhythm, and the air picks it up.",
	},
	["cls.warlock.muse.w35.cellar.001"] = {
		"starts a phrase in the Legion's tongue, frowns at how smoothly it comes, and finishes it in plain everyday speech.",
		"mouths one word of the Legion's language without a sound, then wipes {g:his|her} lips on a cuff.",
	},
	["cls.warlock.muse.w35.cellar.002"] = {
		"Under Blackhand the Horde had a warchief everyone obeyed and a council nobody had heard of. Guess which of the two decided things.",
		"How the Shadow Council worked: put somebody loud in front, and sit down comfortably behind him.",
		"Never mind the big chair. Who's behind it?",
	},
	["cls.warlock.muse.w35.cellar.003"] = {
		"A handshake, a hood, and nobody keeps track of the expenses? Don't take your coat off.",
		"A secret council's first secret is that it exists. The second is how badly its members get along.",
		"Never join anything that meets in hoods.",
	},
	["cls.warlock.muse.w35.cellar.004"] = {
		"A war abandoned halfway, an island hauled up from the bottom of the sea, a tomb forced open: and all Gul'dan got out of it was a very short visit.",
		"Gul'dan raised a tomb from the ocean floor to claim what was inside. Nobody had told what was inside that he was in charge.",
		"The sea was keeping that tomb for a reason.",
	},
	["cls.warlock.muse.w35.cellar.005"] = {
		"The word 'just' turns up in every tale of ambition. Just one more seal. Just to see.",
		"Ambitious people never write 'I wanted everything.' They write 'I needed a little more time.'",
		"In the memoirs of the ruined, the trouble always starts with a very reasonable paragraph.",
	},
	["cls.warlock.muse.w35.cellar.006"] = {
		"Looking for a teacher of this trade? Try the stair that's only swept halfway down.",
		"My sort of teacher won't ask why you came. They'll ask who saw you.",
		"Forbidden lessons: the password is an apology.",
	},
	["cls.warlock.muse.w35.cellar.007"] = {
		"In Goldshire, they say, the craft is taught underneath the inn. Upstairs they dance on the tables; downstairs someone is explaining how not to get eaten.",
		"A classroom below a taproom: whenever a mug goes over, the lesson gets wet.",
	},
	["cls.warlock.muse.w35.cellar.008"] = {
		"straightens {g:his|her} back all at once, like a pupil who has heard the teacher's slippers on the cellar stairs.",
		"brushes imaginary damp from one elbow, the habit of anyone who has ever studied below street level.",
	},
	["cls.warlock.muse.w35.cellar.009"] = {
		"The good teachers show you the mark on the floor before they show you the word.",
		"A trainer who claims never to have lost a pupil has had none, or can't add.",
		"Ask a trainer how many pupils there were. Then ask how many there are.",
	},
	["cls.warlock.muse.w35.cellar.010"] = {
		"Out by Ratchet, they say, a warlock hears pupils from both sides of the war. The goblins overcharge every one of them equally. It's the nearest thing to peace I've heard of.",
		"Red banner or blue, they wait for the same teacher in the hills near Ratchet. I wonder what they find to talk about. The walk, probably.",
	},
	["cls.warlock.muse.w35.cellar.011"] = {
		"Scholars call the Nether a place, then spend forty pages explaining that it has no up, no down and no where.",
		"How wide is the Nether? Every author gives a figure, and each of them measured in something different. One used days. One used regrets.",
		"The Nether has no up or down. Pity the mapmakers.",
	},
	["cls.warlock.muse.w35.cellar.012"] = {
		"I can't warm to a place that has no word for 'floor.' The Nether hasn't.",
		"The Nether lies between worlds the way damp lies between stones.",
		"The Nether? Drafty.",
	},
	["cls.warlock.muse.w35.cellar.013"] = {
		"holds both palms a little apart and considers the gap, which is how scholars explain the Nether when the words give out.",
		"starts a sentence about what lies between the worlds, tries two endings, and leaves it to finish on its own.",
	},
	["cls.warlock.muse.w35.cellar.014"] = {
		"'Read no further.' Underlined by four people in four inks, and the next page is the most worn in the book.",
		"Old warnings have one weakness: the authors got away. The ones who could describe the worst of it never sat down to write.",
		"A warning copied out five times starts to look like an invitation.",
	},
	["cls.warlock.muse.w35.cellar.015"] = {
		"copies three words of an old warning onto a scrap of paper, folds it very small, and tucks it where a coin would go.",
		"recites an old warning to the end, then goes back for the one word that had been said too quickly.",
	},
	["cls.warlock.muse.w35.cellar.016"] = {
		"If the page says 'under no circumstances,' somebody has already found the circumstances.",
		"Every 'never' in a grimoire cost a floor.",
		"'Harmless' needs a witness.",
	},
	["cls.warlock.muse.w35.cellar.017"] = {
		"delivers a dreadful warning in the grand manner of the old grimoires. It concerns mice.",
		"mutters an ancient prohibition with great solemnity, loses {g:his|her} place at the seventh 'nor,' and lets the ancients sort it out.",
	},
	["cls.warlock.muse.w35.cellar.018"] = {
		"One war ballad thanks the archers, the priests and both the general's horses. There was a warlock on that field as well. I looked up the muster.",
		"The horse gets a verse. The one in the singed robe who held the left side gets a cough from the singer.",
	},
	["cls.warlock.muse.w35.cellar.019"] = {
		"What rhymes with 'warlock'? Exactly. That's half the trouble.",
		"If they won't sing about me, at least they won't sing about me off key.",
		"Bards skip a verse. I always know which one.",
	},
	["cls.warlock.muse.w35.cellar.020"] = {
		"I'd settle for half a line near the end: 'and others.' One could be very comfortable in 'and others.'",
		"A song would embarrass me. A correct date in a correct footnote, though: for that I'd dress up.",
	},
	["cls.warlock.muse.w35.cellar.021"] = {
		"taps out a marching song against one sleeve and leaves the same beat empty every time, where a name might go.",
		"murmurs a war ballad as far as the list of heroes, waits politely until it's over, and takes up the tune on the far side.",
	},
	["cls.warlock.muse.w35.cellar.022"] = {
		"Thrall lets warlocks stay in Orgrimmar. He also knows exactly which cave. Both seem wise to me.",
		"The Warchief grew up in chains. He can recognize one from a good way off, mine included.",
		"A Warchief who forgot about warlocks would worry me more.",
	},
	["cls.warlock.muse.w35.cellar.023"] = {
		"Down in the Cleft of Shadow nobody asks me which clan's deeds I can recite. They ask whether I know how to stop.",
		"Orgrimmar loves its drums. In the Cleft of Shadow people lower their voices, and an orc can finally hear what the warlocks aren't saying.",
		"Dust, smoke, patience: the Cleft of Shadow.",
	},
	["cls.warlock.muse.w35.cellar.024"] = {
		"Other cities hide the craft in a cellar. Undercity can't. It's all cellar.",
		"In Undercity a warlock is a person with a trade. I almost miss the gossip.",
		"Undercity doesn't stare. It has mirrors.",
	},
	["cls.warlock.muse.w35.cellar.025"] = {
		"Stormwind fell to an army with warlocks in it, was rebuilt stone by stone, and found the craft a room under the Slaughtered Lamb. Humans forgive slowly and rent quickly.",
		"Under the Slaughtered Lamb they teach what once helped to burn the streets overhead. The stairs are steep. Perhaps that's meant as a comment.",
	},
	["cls.warlock.muse.w35.cellar.026"] = {
		"The priests of Stormwind know where the Slaughtered Lamb is, and the Lamb knows when the cathedral empties. Everyone is careful to prefer a different street.",
		"Two schools in one city: one under a tall spire, one under the beer barrels. Between them, some quite good bridges.",
		"The Lamb's cellar hears the cathedral bells.",
	},
	["cls.warlock.muse.w35.cellar.027"] = {
		"I tell people I study in Stormwind's Mage Quarter. It's true. The Slaughtered Lamb is in it.",
		"Tell a Stormwind veteran you're a warlock. Then tell him, quickly, on which side.",
		"Yes, human. Yes, warlock. No, sit down.",
	},
	["cls.warlock.muse.w35.cellar.028"] = {
		"Gnomes don't dabble in forbidden arts. Gnomes run trials. The difference is the note-taking.",
		"Trial forty-one: same circle, smaller hat.",
		"Hypothesis: it bites. Confirmed.",
	},
	["cls.warlock.muse.w35.cellar.029"] = {
		"Ironforge gave its warlocks the Forlorn Cavern. A gnome would have put them nearer the water pumps.",
		"The Forlorn Cavern: fine echo, poor reputation, and nobody borrows the tools.",
		"In Ironforge, 'out of the way' is an address. Ask the warlocks.",
	},
	["cls.warlock.muse.w35.cellar.030"] = {
		"measures a stub of chalk against {g:his|her} smallest finger, writes the figure on a cuff, and adds an exclamation point.",
		"mutters a column of figures in quick Gnomish, reaches the one for 'acceptable losses,' and starts the whole column over.",
	},
	["cls.warlock.muse.w35.cellar.031"] = {
		"presses a fist to {g:his|her} chest in the Horde's salute, then checks whether the hand was clean.",
		"tries the Horde's war cry very softly, as one tries a key in somebody else's lock.",
	},
	["cls.warlock.muse.w35.cellar.032"] = {
		"Don't tell the paladins. Oh, they know. Then don't remind the paladins.",
		"Yes, I serve the Alliance. It's on the muster roll, under 'other.'",
		"For the Alliance. Quietly.",
	},
	["cls.warlock.muse.w35.chalk.001"] = {
		"There are three sorts of chalk: the kind that snaps, the kind that squeaks, and the kind the shop has just run out of.",
		"Good chalk leaves a line. Cheap chalk leaves a suggestion.",
		"Soft chalk lies. Hard chalk sulks.",
	},
	["cls.warlock.muse.w35.chalk.002"] = {
		"Buy your chalk from a tailor, never from a scribe. Tailors are terrified of a crooked line.",
		"Tailor's chalk. Costs double, and it stays with you through the curves.",
		"Chalk? Ask a tailor.",
	},
	["cls.warlock.muse.w35.chalk.003"] = {
		"tries a stub of chalk on one thumbnail, studies the mark, and puts the stub away, plainly demoted.",
		"snaps a stick of chalk in two and pockets the halves separately, like quarrelsome children.",
	},
	["cls.warlock.muse.w35.chalk.004"] = {
		"turns out a pocket lining, and a small white cloud leaves in a hurry.",
		"leaves a row of pale fingerprints on one sleeve and frowns at them as though they were a stranger's.",
	},
	["cls.warlock.muse.w35.chalk.005"] = {
		"To draw a circle you need a peg, a string and no opinions. It's the opinions that turn it into an egg.",
		"Every circle drawn by eye is an egg. A proud one, sometimes.",
		"Peg, string, chalk. Never the chalk first.",
	},
	["cls.warlock.muse.w35.chalk.006"] = {
		"String stretches when it's damp. A whole page of careful sums, defeated by a wet bit of string.",
		"Wax the measuring string. A dry one and a damp one give two different answers, and each will swear it's the right one.",
	},
	["cls.warlock.muse.w35.chalk.007"] = {
		"'Nine feet across,' says the book. Whose feet? A gnome's? The author never says.",
		"When a manual measures in spans, find out how big the author's hands were.",
		"Whose thumb is an inch, exactly?",
	},
	["cls.warlock.muse.w35.chalk.008"] = {
		"spreads thumb and little finger as wide as they'll go, lays the span along one forearm, and mutters a number.",
		"holds two fingers a hair apart, squints through the gap, and brings them a hair closer.",
	},
	["cls.warlock.muse.w35.chalk.009"] = {
		"First I set down a marble. If it rolls, I go and find a different floor.",
		"No marble? A dried pea rolls just as honestly.",
		"Trust the marble, not the landlord.",
	},
	["cls.warlock.muse.w35.chalk.010"] = {
		"Never draw on planks. Half the work ends up under the floor, doing who knows what.",
		"A line that crosses a crack is two lines that have never met.",
	},
	["cls.warlock.muse.w35.chalk.011"] = {
		"My ranking of floors: slate, packed clay, flagstones, planks. Carpet I consider a personal refusal.",
		"Slate takes a line gladly. Polished marble takes it as an insult.",
		"Give me slate and I'll be no trouble.",
	},
	["cls.warlock.muse.w35.chalk.012"] = {
		"sets a dried pea on one open palm and waits to see which way it means to roll.",
		"shuts one eye and checks a row of knuckles for any hint of a slope.",
	},
	["cls.warlock.muse.w35.chalk.013"] = {
		"Seven candles stay the same height for about as long as seven cousins stay polite.",
		"Buy your candles from one batch. Mixed ones burn like a committee.",
		"Seven candles, seven tempers.",
	},
	["cls.warlock.muse.w35.chalk.014"] = {
		"Beeswax. Tallow spits, smokes, and brings the mice out for the solemn part.",
		"Tallow candles? Only if you'd like every rat in the district to attend.",
	},
	["cls.warlock.muse.w35.chalk.015"] = {
		"I like a candle with three notches down its side: begin, hurry, enough.",
		"A notched candle is the only assistant who tells me to stop and never sounds sorry about it.",
	},
	["cls.warlock.muse.w35.chalk.016"] = {
		"picks a fleck of old wax from one cuff, rolls it into a ball, and pockets it, because wax is wax.",
		"scrapes at a spot of candle wax with one thumbnail, loses, and folds the cloth over it.",
	},
	["cls.warlock.muse.w35.chalk.017"] = {
		"reaches for nothing in particular by the long way around, as if a lit candle stood in between.",
		"holds both sleeves well back, out of reach of every candle past and future.",
		"rolls up one sleeve. Then, to be fair, the other.",
	},
	["cls.warlock.muse.w35.chalk.018"] = {
		"A draft under a door moves the smoke, leans the flames and scatters the salt, and it never once raises its voice.",
		"Half the safety in my craft is a rolled-up rug against the gap.",
	},
	["cls.warlock.muse.w35.chalk.019"] = {
		"Drafts are worse than priests. A priest knocks.",
		"I fear what comes through a circle far less than what comes under a door.",
		"Doors. It's always the doors.",
	},
	["cls.warlock.muse.w35.chalk.020"] = {
		"wets a fingertip and holds it up, then holds it a good deal lower, where drafts do their work.",
		"cups a palm around a flame that isn't there, shifting the hand a little this way and that.",
	},
	["cls.warlock.muse.w35.chalk.021"] = {
		"The rite takes a quarter of an hour. Scrubbing the floor takes two. The songs leave that out.",
		"Vinegar for the chalk, hot water for the wax, sand for whatever's left.",
		"Nobody writes grimoires about mops.",
	},
	["cls.warlock.muse.w35.chalk.022"] = {
		"Whoever used it last sweeps. I don't care what you summoned.",
		"You may call up what you like, so long as you put the bucket back.",
	},
	["cls.warlock.muse.w35.chalk.023"] = {
		"Wipe all of it. The worst thing a floor can hold is most of a circle.",
		"A whole circle is a wall and a clean floor is a floor. Half a circle is a question, and something may feel like answering.",
	},
	["cls.warlock.muse.w35.chalk.024"] = {
		"finds chalk in the creases of one knuckle, scrubs at it with a damp cuff, and finds more.",
		"slaps at a pale smear on one sleeve and turns it, with some effort, into two.",
		"inspects ten fingernails and sentences three.",
	},
	["cls.warlock.muse.w35.chalk.025"] = {
		"Where does one throw out a failed rite? I've given that more thought than I gave the rite.",
		"Leftovers are the hard part. I won't be the reason somebody's compost heap has moods.",
	},
	["cls.warlock.muse.w35.chalk.026"] = {
		"'One more correction,' I tell myself. That's the exact sentence to stop at.",
		"When the line is good, the hand comes off it. Nobody ever fussed a curve into being better.",
		"Enough is a measurement, too.",
	},
	["cls.warlock.muse.w35.chalk.027"] = {
		"Tired hands draw tired lines. I'd rather be late than lopsided.",
		"I stop when I start feeling pleased with myself. It's a reliable bell.",
	},
	["cls.warlock.muse.w35.chalk.028"] = {
		"There's a way to stop halfway, and it's worth learning before the way to finish.",
		"An abandoned rite is no disgrace. You close it properly, you sweep, you go and be annoyed somewhere else.",
	},
	["cls.warlock.muse.w35.chalk.029"] = {
		"stops in the middle of a gesture, holds it there unfinished, and lowers it gently, like a full cup.",
		"raises a hand to add one last touch to something, eyes the hand, and calls it back.",
	},
	["cls.warlock.muse.w35.chalk.030"] = {
		"No string? A bootlace. No peg? A fork. No floor? Patience.",
		"A fork makes a decent center pin, provided you remember to pull it out before supper.",
	},
	["cls.warlock.muse.w35.chalk.031"] = {
		"The finest pouring tool in my trade is a soup ladle. Don't tell the soup.",
		"Every kitchen is half a workshop.",
	},
	["cls.warlock.muse.w35.chalk.032"] = {
		"pulls a loose thread from one hem, measures it against a palm, and winds it up to keep.",
		"tests a bootlace for stretch, two sharp tugs, with a craftsman's gravity.",
	},
	["cls.warlock.muse.w35.chalk.033"] = {
		"Flour will stand in for chalk. Then you've a circle, and every sparrow for a mile.",
		"Charcoal instead of chalk? It works. It also works its way up to the elbows.",
		"Never flour. The sparrows remember.",
	},
	["cls.warlock.muse.w35.chalk.034"] = {
		"gathers the hem in one hand before turning, the way one does around wet paint.",
		"flexes ten careful fingers, one by one.",
	},
	["cls.warlock.muse.w35.cinder.001"] = {
		"tucks {g:his|her} fingertips under the opposite arm: the casting hand first, the other one only for company.",
		"folds one cold hand inside the other, like a letter in its envelope, and keeps it there.",
		"warms one hand with the other, in turns.",
	},
	["cls.warlock.muse.w35.cinder.002"] = {
		"lays the back of one hand against {g:his|her} own cheek, and flinches from it.",
		"touches {g:his|her} own neck with two fingers, starts, and gives the fingers a look of reproach.",
		"tries one icy hand on the other, and both seem to come off worse.",
	},
	["cls.warlock.muse.w35.cinder.003"] = {
		"shakes one hand lightly, the way a cook does after touching a pot lid. There is no pot.",
		"fans three fingers that show no mark at all, and goes on fanning them.",
		"waves the heat off a fingertip.",
	},
	["cls.warlock.muse.w35.cinder.004"] = {
		"presses a wrinkled cuff between two palms. When they come apart, the crease is gone, neat as ironing.",
		"runs one hot palm down a creased sleeve and leaves it smooth as pressed linen.",
		"irons {g:his|her} own collar with the flat of one hand.",
	},
	["cls.warlock.muse.w35.cinder.005"] = {
		"runs {g:his|her} tongue along {g:his|her} teeth, finds something there, and swallows it out of politeness.",
		"smacks {g:his|her} lips twice, frowning, like a cook who can't name the spice.",
		"makes the face of someone who has just licked a coin.",
	},
	["cls.warlock.muse.w35.cinder.006"] = {
		"hooks both thumbs into {g:his|her} belt and takes one out at once: the leather has begun to smell toasted.",
		"lifts a palm off {g:his|her} own thigh, finds a faint handprint pressed into the cloth, and rubs it away.",
	},
	["cls.warlock.muse.w35.cinder.007"] = {
		"wriggles the toes in both boots and waits for the cold ones to answer. The last takes its time.",
		"works both feet about inside {g:his|her} boots, like someone knocking on a door and listening.",
		"wakes ten cold toes, by roll call.",
	},
	["cls.warlock.muse.w35.cinder.008"] = {
		"straightens {g:his|her} back by degrees, like a book opened after a long time on the shelf.",
		"unfolds, neck first, clicking all the way.",
	},
	["cls.warlock.muse.w35.cinder.009"] = {
		"catches both shoulders creeping forward over a page that isn't there, and puts them back.",
		"discovers {g:his|her} chin has sunk to reading height, with nothing to read, and lifts it.",
	},
	["cls.warlock.muse.w35.cinder.010"] = {
		"turns {g:his|her} head slowly to the left, meets the click, and comes back the long way round.",
		"presses two fingers into the stiff side of {g:his|her} neck and holds them there, like a seal in wax.",
		"cracks a neck as stiff as a new binding.",
	},
	["cls.warlock.muse.w35.cinder.011"] = {
		"lays one unnaturally cold palm on a sore neck and leaves it there. The chill, for once, is working for its keep.",
		"presses {g:his|her} icy knuckles against {g:his|her} brow, eyes half shut, like a cloth fresh from the well.",
	},
	["cls.warlock.muse.w35.cinder.012"] = {
		"works a last trace of salve into {g:his|her} knuckles, joint after joint, and sniffs the result with suspicion.",
		"rubs {g:his|her} greasy palms together, looks for somewhere to wipe them, and finds only {g:himself|herself}.",
	},
	["cls.warlock.muse.w35.cinder.013"] = {
		"unrolls a cuff, finds the fold full of ash, and rolls it up exactly as it was.",
		"traces one letter in the dust on {g:his|her} own sleeve, and wipes it off before it can be read.",
		"taps a cuff, and old ash smokes out.",
	},
	["cls.warlock.muse.w35.cinder.014"] = {
		"beats the dust out of one sleeve, and sniffs the cloud to find out whose it is.",
		"slaps at a spark on {g:his|her} sleeve. It is a bit of yellow thread.",
	},
	["cls.warlock.muse.w35.cinder.015"] = {
		"holds one hand out flat and watches the little finger tremble until it gives up.",
		"spreads {g:his|her} casting hand, waits for the shiver in it to settle, and only then uses it to scratch an ear.",
		"shuts a tremor up inside one fist.",
	},
	["cls.warlock.muse.w35.cinder.016"] = {
		"puts the left hand through a run of finger shapes, sticks at the fourth, and goes back to the first.",
		"bends each finger back in turn, with the care a fiddler gives to pegs.",
		"laces {g:his|her} fingers, turns them inside out, and hears a run of small cracks with approval.",
	},
	["cls.warlock.muse.w35.cinder.017"] = {
		"rubs the hinge of {g:his|her} jaw with two fingers and tries out a vowel, without sound.",
		"works {g:his|her} jaw from side to side, as if after a meal of hard consonants.",
		"chews on a vowel and swallows it.",
	},
	["cls.warlock.muse.w35.cinder.018"] = {
		"My left hand runs colder than my right. It's the one I reach with. Now and then I put them together, to see whether they still agree.",
		"I greet people with the warmer hand.",
	},
	["cls.warlock.muse.w35.cinder.019"] = {
		"The cold stops at the second knuckle. I measure it every time. So far it keeps to its side.",
		"Cold to the second knuckle, same as always. If it ever gets to the palm, I'll start worrying properly.",
		"Where does the warmth go, I'd like to know? Somebody's hands must be lovely.",
	},
	["cls.warlock.muse.w35.cinder.020"] = {
		"Cold hands, yes. You should meet the feet.",
		"At feasts they have me hold the butter.",
	},
	["cls.warlock.muse.w35.cinder.021"] = {
		"There's a warm spot between my shoulder blades, about the size of a hand. Quite pleasant. I'd still like to know whose.",
		"A warm patch on my back, palm and five fingers. I'd have preferred a plain round one.",
	},
	["cls.warlock.muse.w35.cinder.022"] = {
		"My washing dries twice as fast as anyone else's. Nobody asks. They just hang theirs a little nearer.",
		"I dry linen by standing near it.",
	},
	["cls.warlock.muse.w35.cinder.023"] = {
		"Every working leaves a taste. Fire is burnt milk. The cold ones are the spoon.",
		"Copper first, then something like burnt sugar. If the sugar ever comes first, I stop.",
	},
	["cls.warlock.muse.w35.cinder.024"] = {
		"I've sent back perfectly good stew for tasting of nails. It was me.",
		"Honey, onion, fresh bread, and under all of it a little iron. I've stopped blaming cooks.",
		"Everything tastes faintly of spoon. I've tried other spoons.",
	},
	["cls.warlock.muse.w35.cinder.025"] = {
		"Chew a clove after the difficult words. It won't mend your accent, but it mends the mouth.",
		"A clove, for the mouth. Some words go off.",
	},
	["cls.warlock.muse.w35.cinder.026"] = {
		"A new hole in the belt, closer to the buckle. The craft never sends a bill. It takes me in a notch.",
		"I've moved the buckle two holes and changed nothing at table. That goes in the notes.",
	},
	["cls.warlock.muse.w35.cinder.027"] = {
		"Books shape the reader. Mine have shaped me like a hook.",
		"This back is nobody's fault but mine. I did it page after page, with my own two elbows.",
		"Sit up straight. Nobody ever took in a dead language through the chin.",
	},
	["cls.warlock.muse.w35.cinder.028"] = {
		"It's not menace, it's a stoop.",
		"I was meant to be straighter than this. The books kept the difference.",
		"People think I'm looming. I'm looking for a comfortable angle.",
	},
	["cls.warlock.muse.w35.cinder.029"] = {
		"Goose fat, rosemary, a pinch of salt. It's for my knuckles. Yes, I know how it sounds.",
		"Don't lick your fingers after trying my salve. It smells like supper, and it isn't.",
	},
	["cls.warlock.muse.w35.cinder.030"] = {
		"Good for skin, hooves and harness, says the label. I'm more interested in what it leaves out.",
		"Every ointment works in three days. I always ask what happens on the fourth.",
		"Rub in twice a day, it says. Starting when? Ointment makers can't write terms.",
	},
	["cls.warlock.muse.w35.cinder.031"] = {
		"I know four kinds of tired: legs, eyes, temper, and the one like a drawer that's been emptied and pushed back in.",
		"The legs are fine. The eyes are fine. It's something further in that's been taken out, and the lid put back neatly.",
	},
	["cls.warlock.muse.w35.cinder.032"] = {
		"Life into mana. Afterward my hands feel like somebody else's gloves.",
		"When I trade my own strength for mana, I sit out the next minute until my hands remember whose they are.",
	},
	["cls.warlock.muse.w35.cinder.033"] = {
		"The ward itches where my sleeves end. Right on the line, like two neighbors who can't agree about a hedge.",
		"A second skin might at least come in my size. That ward pinches under the arms.",
	},
	["cls.warlock.muse.w35.cinder.034"] = {
		"My voice comes back from those words a little lower than it went. I talk to myself until it fits.",
		"After a long recitation my voice stays down in the cellar. I don't say anything kind until it comes up. It would sound like a threat.",
	},
	["cls.warlock.muse.w35.cinder.035"] = {
		"A ringing in the left ear, thin as a wire. It stops when I say thank you. I don't inquire.",
		"One ear rings after the longer words. A clean note, quite pretty. I've caught myself tuning to it.",
	},
	["cls.warlock.muse.w35.cinder.036"] = {
		"I wash with lavender. Now I smell of lavender, and of something that has eaten lavender.",
		"Three rinses and a lemon. My sleeves smell of lemon and, patiently, behind the lemon, of themselves.",
		"I rinse my sleeves until they stop arguing.",
	},
	["cls.warlock.muse.w35.clause.001"] = {
		"Write it down. I don't doubt you. But in a month you'll remember six and I'll remember nine.",
		"Two honest people and no paper: that's how the worst quarrels begin.",
		"Memory rounds down for whoever owes.",
	},
	["cls.warlock.muse.w35.clause.002"] = {
		"I'm sorry if you were offended. Look at that little if, sitting there like a toad in a salad.",
		"Remove the if. Now say it.",
	},
	["cls.warlock.muse.w35.clause.003"] = {
		"I collect kinds of yes. One means no, one means go away, one means I wasn't listening. The real one is usually a grunt.",
		"A quick yes is manners. A yes that comes after a silence is an answer.",
		"Yes, yes: that's no, twice.",
	},
	["cls.warlock.muse.w35.clause.004"] = {
		"It's worth asking: is that a yes, or are you only being nice to me?",
		"Of course isn't yes. Of course is a cushion you put over the question.",
	},
	["cls.warlock.muse.w35.clause.005"] = {
		"A summoner wants the yes spoken aloud, by somebody awake who knows what was asked. I've heard of weddings arranged with far less.",
		"No circle takes a shrug for an answer. It's more scrupulous than most matchmakers.",
	},
	["cls.warlock.muse.w35.clause.006"] = {
		"Some folk say yes before the question's over. There are creatures who live off that.",
		"Would you do me a favor? The right answer is: which one?",
	},
	["cls.warlock.muse.w35.clause.007"] = {
		"tries out the word no in three tones: polite, very polite, and one that would stop a cart.",
		"says no, quite firmly, to nobody at all, and looks the better for it.",
	},
	["cls.warlock.muse.w35.clause.008"] = {
		"Refused so far, in no special order: a horse with a history, one third of a mill, eternal youth, seconds of the soup. I regret the soup.",
		"My best refusals are still unused.",
	},
	["cls.warlock.muse.w35.clause.009"] = {
		"No, thank you. And if the offer improves, no, thank you.",
		"I'd love to isn't a yes.",
		"No. Shall I put a date on it?",
	},
	["cls.warlock.muse.w35.clause.010"] = {
		"Ask me properly, and I'll refuse you properly.",
		"I can't means I won't, and I won't means ask somebody nicer.",
	},
	["cls.warlock.muse.w35.clause.011"] = {
		"Two witnesses are better than one, unless they had lunch together first.",
		"Ask three people what was promised and you'll come home with three promises, none of them yours.",
		"Give me a bored witness. He saw it all.",
	},
	["cls.warlock.muse.w35.clause.012"] = {
		"Promise it in front of somebody who dislikes you. There's your witness.",
		"Never take a friend as a witness. He'll remember what you meant.",
	},
	["cls.warlock.muse.w35.clause.013"] = {
		"shakes hands firmly with the empty air, as one does to close a deal, and is careful to let go first.",
		"holds one open palm a little higher than the other, weighing nothing against nothing, and adjusts for fairness.",
	},
	["cls.warlock.muse.w35.clause.014"] = {
		"Don't trouble yourself, they say. So now I have to guess how much trouble they'd like.",
		"When the hostess says there's no hurry, the coats have already been fetched.",
		"Whenever suits you. I've met drawn bowstrings with more slack.",
	},
	["cls.warlock.muse.w35.clause.015"] = {
		"When the manners turn lovely, I ask to hear it once more, rudely. Then I understand it.",
		"Call me dear twice, and I'll ask how much it is.",
	},
	["cls.warlock.muse.w35.clause.016"] = {
		"Demons are never rude before the signing. Neither, I find, are landlords.",
		"Courtesy that warms up the closer you get to the pen: it comes with horns, and it comes selling horses.",
	},
	["cls.warlock.muse.w35.clause.017"] = {
		"Never is a long word for a red face.",
		"Swear nothing until you've eaten.",
	},
	["cls.warlock.muse.w35.clause.018"] = {
		"Anger signs anything. It doesn't even look for a flat surface to write on.",
		"Never, when shouted, is good for about a week.",
		"I agree to nothing while my jaw is tight. Loosen the jaw, read the page over, then talk about ink.",
	},
	["cls.warlock.muse.w35.clause.019"] = {
		"I sign small, and close to the last line, so that nothing can move in underneath.",
		"My signature ends like a slammed lid.",
	},
	["cls.warlock.muse.w35.clause.020"] = {
		"signs the air in two quick strokes, frowns at it, and strikes it out.",
		"practices a signature in the palm of one hand until it looks like nobody's.",
		"blows gently on ink that isn't there, out of pure thoroughness.",
	},
	["cls.warlock.muse.w35.clause.021"] = {
		"Can't read it? Have them read it to you twice, and mark where they hurry.",
		"An X is a perfectly good signature. There are fewer liars among the Xs.",
	},
	["cls.warlock.muse.w35.clause.022"] = {
		"There's always one line left blank, for later. Later is when somebody else's hand fills it in.",
		"I strike out blank lines. All of them.",
	},
	["cls.warlock.muse.w35.clause.023"] = {
		"A farmer wants a week to think over a lease, and no time at all to bet his cow on a frog.",
		"Spit in the palm, shake on it, one cow against one frog. No seal, no scribe, and nobody ever disputes it. I should study frogs.",
	},
	["cls.warlock.muse.w35.clause.024"] = {
		"I'll bet one copper, never more. I don't stake anything that would miss me.",
		"One copper to anyone who can repeat their last promise word for word.",
	},
	["cls.warlock.muse.w35.clause.025"] = {
		"tosses an imaginary coin, slaps it onto the back of one hand, and demands best of three.",
		"offers nobody in particular very fair odds, thinks them over, and declines.",
	},
	["cls.warlock.muse.w35.clause.026"] = {
		"Promise a child a wooden horse and you stand before the strictest judge alive. What you meant won't help you. She was listening.",
		"Children keep the best records. No ink, no paper, and a month later they can quote you, voice and all.",
	},
	["cls.warlock.muse.w35.clause.027"] = {
		"Tell a child soon, and you have as long as a biscuit.",
		"Never promise a puppy to end a quarrel. The quarrel goes, the puppy stays.",
		"To a child, perhaps is a yes with a hat on.",
	},
	["cls.warlock.muse.w35.clause.028"] = {
		"Spit, hop on one foot, swear on a beetle. As rites go it's sound: it's short, everyone knows the words, and the penalty is clear.",
		"I've met binding words in some very old books. None is as tight as what two children swear over a beetle.",
	},
	["cls.warlock.muse.w35.clause.029"] = {
		"No goats upstairs, said a notice I once read. Behind every odd rule there's an occasion I'm sorry to have missed.",
		"No spitting. So somebody did, often enough to pay for the paint.",
		"Rules are footprints. Follow a strange one back and you'll find one particular man.",
	},
	["cls.warlock.muse.w35.clause.030"] = {
		"No dogs, the signs say. On everything else they're silent.",
		"Keep off. Off what? People who paint notices never finish the thought.",
	},
	["cls.warlock.muse.w35.clause.031"] = {
		"goes over a few lines on a crumpled scrap and stops dead at a comma, visibly wronged.",
		"moves a comma with the tip of a fingernail, reads the scrap through, and moves it back.",
	},
	["cls.warlock.muse.w35.clause.032"] = {
		"Soon. Shortly. In due course. They hand me a fistful of smoke and ask me to sign for it.",
		"Which day, exactly, is one of these?",
		"As agreed, people write. Agreed when? By whom? Such a short phrase, and so many doors in it.",
	},
	["cls.warlock.muse.w35.clause.033"] = {
		"Don't tell me soon. Give me a number I can be angry about.",
		"As good as done means it isn't done.",
	},
	["cls.warlock.muse.w35.clause.034"] = {
		"The word reasonable should be kept on a chain. Let it into an agreement and it eats the furniture.",
		"And so forth: a house without a roof.",
	},
	["cls.warlock.muse.w35.clause.035"] = {
		"The pie was terrible. I said I'd never had one like it. The cook was happy, and every word would stand up before a magistrate.",
		"Exact people are a calamity at dinner. How do I look, they ask me, and I begin with the shoes.",
		"Nice buttons, I said. I meant the buttons.",
	},
	["cls.warlock.muse.w35.clause.036"] = {
		"Memorable, I say of certain stews. I stand by the word.",
		"I don't lie. I do stop talking early.",
	},
	["cls.warlock.muse.w35.clause.037"] = {
		"shakes {g:his|her} own hand, left with right, like two parties who don't entirely trust each other.",
		"links one little finger with the other, gives a tug, and seems to consider the matter sworn.",
		"looks down at {g:his|her} two clasped hands, trying to work out which of them made the promise.",
	},
	["cls.warlock.muse.w35.clause.038"] = {
		"begins a promise, hears where it's heading, and finishes it as a question.",
		"starts to say always, tastes the word, and settles for usually.",
	},
	["cls.warlock.muse.w35.clause.039"] = {
		"Lasts forever, the sellers say. I know creatures who'd hold them to that.",
		"Good as new is only ever said of old things.",
	},
	["cls.warlock.muse.w35.clause.040"] = {
		"Read it aloud. If the middle makes you blush, change the middle.",
		"If it takes a second drink to sign it, don't.",
		"Anything read to me that fast, I hear once more, slowly.",
	},
	["cls.warlock.muse.w35.clause.041"] = {
		"Try explaining to a demon why you waited half a day for a friend who'd forgotten. It only asks who won.",
		"A promise with no profit in it for anybody: demons will hunt for the catch until the world ends. I said I'd be there. That's the catch.",
	},
	["cls.warlock.muse.w35.clause.042"] = {
		"practices a polite smile, finds a condition in it, and puts it away.",
		"tries on a gracious smile and takes it off in installments.",
		"smiles nicely at nobody and waits for the bill.",
	},
	["cls.warlock.muse.w35.clause.043"] = {
		"raises a hand to swear something, notices it's the wrong hand, and starts over.",
		"mutters an oath with the care of a locksmith, testing every word twice before letting it close.",
		"lifts two fingers to swear, then lowers one. Half an oath.",
	},
	["cls.warlock.muse.w35.clause.044"] = {
		"adds one line to a very short list, then strikes out two.",
		"writes a single word on a scrap of paper: no. Underlines it. Underlines it better.",
		"puts a full stop after something, hard.",
	},
	["cls.warlock.muse.w35.cuff.001"] = {
		"tugs a sleeve away from {g:his|her} arm. It swings straight back and clings, crackling.",
		"brushes one cuff against the other and gets a tiny snap for {g:his|her} trouble.",
		"peels the cloth off one knee, and it lets go with a row of dry little pops.",
	},
	["cls.warlock.muse.w35.cuff.002"] = {
		"reaches for {g:his|her} belt buckle, pauses, and touches it with a knuckle first. The knuckle takes the shock.",
		"offers the buckle a knuckle before trusting it with any fingertips.",
		"flinches from a buckle before it can bite.",
	},
	["cls.warlock.muse.w35.cuff.003"] = {
		"flicks a bit of fluff from one sleeve. It drifts round and settles on the other.",
		"picks lint off a crackling sleeve, and the lint comes along on {g:his|her} fingers, refusing to be dropped.",
		"loses a short war with a bit of fluff.",
	},
	["cls.warlock.muse.w35.cuff.004"] = {
		"inspects {g:his|her} hem all the way round, inch by inch, for a smear of chalk.",
		"checks the hem front and back, then beats a pale puff of chalk out of it.",
		"brushes chalk off a hem, then the hand.",
	},
	["cls.warlock.muse.w35.cuff.005"] = {
		"gathers {g:his|her} clothes in close before turning, as people do who have once swept through their own chalk.",
		"hitches {g:his|her} hem up by two fingers, which is too little for mud and exactly right for a chalk line.",
	},
	["cls.warlock.muse.w35.cuff.006"] = {
		"turns out a pocket: a lump of soot, a bent pin, a candle end. They go back in the same order.",
		"empties a pocket into one palm, wax crumbs for the most part, and pours it back with care.",
		"finds a stranger's button in a pocket.",
	},
	["cls.warlock.muse.w35.cuff.007"] = {
		"reaches into a pocket, reaches further, and looks mildly surprised at how far down it goes.",
		"feels along the bottom of a pocket, meets something, and withdraws the hand rather slowly.",
		"finds one pocket warmer than a pocket has any reason to be, and tries the other.",
	},
	["cls.warlock.muse.w35.cuff.008"] = {
		"compares {g:his|her} thumbs: one clean, one the color of old plums. The clean one goes on top.",
		"folds {g:his|her} hands so that the stained fingers end up underneath.",
		"hides a stained thumb in a clean fist.",
	},
	["cls.warlock.muse.w35.cuff.009"] = {
		"sorts the stains on {g:his|her} fingers: soot, ink, soot, and one that gets a much longer look.",
		"rubs at a blackened knuckle, and only succeeds in moving the black along.",
	},
	["cls.warlock.muse.w35.cuff.010"] = {
		"runs a thumb round the inside of {g:his|her} belt until it comes back to the buckle. Closed all the way.",
		"follows {g:his|her} own belt with one finger, right round, feeling for gaps.",
		"checks that {g:his|her} belt makes a full circle, with more care than most belts are given.",
	},
	["cls.warlock.muse.w35.cuff.011"] = {
		"smooths {g:his|her} front, plucks up {g:his|her} collar, and looks briefly like a portrait of somebody better paid.",
		"turns back {g:his|her} cuffs to exactly the same width, left and right, and then measures them against each other.",
	},
	["cls.warlock.muse.w35.cuff.012"] = {
		"arranges a sleeve so that the darn falls on the inside, moves the arm, and has to start over.",
		"keeps an elbow clamped over a patch.",
	},
	["cls.warlock.muse.w35.cuff.013"] = {
		"holds {g:his|her} nails at arm's length: five passable, five evidence.",
		"works a crescent of soot out from under one nail, using the corner of another.",
		"bites a nail, tastes ink, and stops.",
	},
	["cls.warlock.muse.w35.cuff.014"] = {
		"evens out a ragged nail on the rough side of {g:his|her} buckle, then tries it on {g:his|her} sleeve for snags.",
		"files down a thumbnail against {g:his|her} belt buckle, in short strokes, until it will catch on nothing.",
	},
	["cls.warlock.muse.w35.cuff.015"] = {
		"takes hold of a loose thread, considers what it may be holding together, and lets go.",
		"follows a loose thread along the seam with a suspicious finger and tucks it back where it started.",
		"knots a loose thread to its own button. It is not going anywhere.",
	},
	["cls.warlock.muse.w35.cuff.016"] = {
		"feels inside {g:his|her} collar for the needle pinned there, as others feel for a charm.",
		"checks that the needle under {g:his|her} collar is still wound with thread, and wound the right way.",
	},
	["cls.warlock.muse.w35.cuff.017"] = {
		"turns up {g:his|her} collar, catches {g:himself|herself} looking sinister, and turns it down.",
		"tries {g:his|her} collar high, then low, then high on one side only, which helps nobody.",
	},
	["cls.warlock.muse.w35.cuff.018"] = {
		"picks a dried drop of candle wax off one sleeve. It comes away whole, like a small seal.",
		"scrapes wax from a cuff with one thumbnail and pockets the flake, thriftily.",
	},
	["cls.warlock.muse.w35.cuff.019"] = {
		"lays one hand along {g:his|her} own forearm, thumb to little finger, measuring something from memory.",
		"measures a sleeve in hand-spans, twice, and gets two different answers.",
	},
	["cls.warlock.muse.w35.cuff.020"] = {
		"rolls both sleeves to the elbow, as careful people do around a flame, finds none, and rolls them down.",
		"pats {g:himself|herself} over, shoulder, sleeve, hem, the way one checks for sparks.",
	},
	["cls.warlock.muse.w35.cuff.021"] = {
		"A hem should clear the ground by three fingers. With two, you rub out your own circle. With four, everyone sees your stockings.",
		"Chalk decides my hems. Whoever trails cloth across a closed line has opened it, politely, for anyone.",
	},
	["cls.warlock.muse.w35.cuff.022"] = {
		"You can read a hem like the rings of a tree. Mud, wax, ash, mud. That pale band was a good week.",
		"Long trains are for people with somebody else to do the chalk.",
	},
	["cls.warlock.muse.w35.cuff.023"] = {
		"Sew a few lead weights into the hem. Cloth that hangs straight never goes visiting a candle.",
		"Lead in the hem. It stays where it's put.",
	},
	["cls.warlock.muse.w35.cuff.024"] = {
		"Contents of the left pocket, from memory: string, a button, more string, a key to nothing, something that used to be bread.",
		"I've never once bought string. So where does it all come from?",
		"Pockets fill themselves. I only supervise.",
	},
	["cls.warlock.muse.w35.cuff.025"] = {
		"I darn the pockets before the elbows. An elbow only lets the cold in.",
		"A hole in a pocket is a way out.",
	},
	["cls.warlock.muse.w35.cuff.026"] = {
		"Don't put your hand in that pocket. No, nothing bites. It's just sticky.",
		"Candle ends and a honey sweet, in the same pocket. They've since become one thing.",
	},
	["cls.warlock.muse.w35.cuff.027"] = {
		"There must be an angle of hood that says: merely cold. I've never found it.",
		"Pointed hats belong to mages, and skulls to fools. That leaves me hoods, and everyone looks guilty in a hood.",
		"Hood up, a threat. Hood down, a draft.",
	},
	["cls.warlock.muse.w35.cuff.028"] = {
		"A brim collects wax. A hood collects rumors. Choose your hat accordingly.",
		"If you must wear a hood, leave your mouth showing. People forgive a lot in a mouth they can see.",
	},
	["cls.warlock.muse.w35.cuff.029"] = {
		"With gloves on, I lisp. It's the fingers that do the consonants.",
		"Half my vocabulary is in my knuckles.",
	},
	["cls.warlock.muse.w35.cuff.030"] = {
		"Gloves aren't for elegance. They're so that you'll take the cup when I hand it to you.",
		"I'd wear gloves to supper, never to work. It's at supper that people stare.",
	},
	["cls.warlock.muse.w35.cuff.031"] = {
		"How does ash get inside a laced boot?",
		"Candle wax in the left boot. I've no memory of any candle at that height.",
	},
	["cls.warlock.muse.w35.cuff.032"] = {
		"Felt soles, if you work with chalk. Hobnails write letters of their own.",
		"Soft soles. A hobnail can spell.",
	},
	["cls.warlock.muse.w35.cuff.033"] = {
		"I always leave the mirror first.",
		"I come at mirrors from the side. It's only manners to let the reflection get ready.",
		"Collar, teeth, whatever is behind me. I check a mirror in that order, out of pride.",
	},
	["cls.warlock.muse.w35.cuff.034"] = {
		"I have a perfectly ordinary reflection. I'd have preferred a flattering one.",
		"People expect my mirror to be empty. No such luck. There I am, collar crooked.",
	},
	["cls.warlock.muse.w35.cuff.035"] = {
		"Let them say wicked, let them say dangerous. If I ever hear shabby, there'll be trouble.",
		"I can bear being feared. Being feared in a badly cut coat is another matter.",
	},
	["cls.warlock.muse.w35.cuff.036"] = {
		"Purple hides soot. Mystery solved.",
		"Black shows everything: wax, ash, flour, somebody's cat. Whoever told warlocks to wear black never did the laundry.",
	},
	["cls.warlock.muse.w35.cuff.037"] = {
		"Short nails. Whoever painted warlocks with talons never had to turn a thin page.",
		"Long nails look the part. They also catch on paper, on wool, and on the one gesture that must not catch.",
	},
	["cls.warlock.muse.w35.cuff.038"] = {
		"My stitches wander. My knots hold.",
		"I sew badly and tie beautifully. No tailor would guess why, and I let them wonder.",
	},
	["cls.warlock.muse.w35.cuff.039"] = {
		"Don't touch the sleeve. Fine, touch it. Told you.",
		"If I crackle, it's the wool. Mostly.",
	},
	["cls.warlock.muse.w35.cuff.040"] = {
		"A healthstone keeps a pocket warm, much like a baked potato. Don't sit on either.",
		"Sit down once on a healthstone and you'll choose your pockets with more care.",
	},
	["cls.warlock.muse.w35.cuff.041"] = {
		"Anyone who calls down a rain of fire should own a hat.",
		"Raining fire, how splendid. Nobody ever mentions what it does to the shoulders of a coat.",
	},
	["cls.warlock.muse.w35.cuff.042"] = {
		"I hang my robe facing the wall. It's only cloth. Cloth with a shape I've been standing in all day.",
		"I fold my robe. Hung up, it waits.",
	},
	["cls.warlock.muse.w35.debt.001"] = {
		"I did someone a good turn and never told them. It lies there like a coin under a floorboard: no use to anybody, and I can't stop thinking about it.",
		"The finest favors are the anonymous ones, I'm told. Then why do I want a receipt so badly?",
		"Nobody knows it was me. I've made sure of it twice, and I'm a little offended.",
	},
	["cls.warlock.muse.w35.debt.002"] = {
		"When I offer help, I never promise cheerful.",
		"I'll carry anybody's load. The complaining is included, at no extra charge.",
	},
	["cls.warlock.muse.w35.debt.003"] = {
		"rehearses a request in a low voice, trims it by half, and seems to find it still too large.",
		"mutters three versions of the same polite question, each shorter than the last, and ends up with only please.",
	},
	["cls.warlock.muse.w35.debt.004"] = {
		"Anyone may borrow my coat. Just don't swear to me that you'll bring it back.",
		"I don't lend money. I give, or I say no.",
	},
	["cls.warlock.muse.w35.debt.005"] = {
		"Nobody laughs harder at my jokes than a man with five silver of mine.",
		"How is he, the fellow with my five silver? Splendid, I hear. New boots.",
	},
	["cls.warlock.muse.w35.debt.006"] = {
		"A tab at an inn is the only account I know that grows while you're laughing.",
		"I admire innkeepers who keep the tabs in chalk. One damp sleeve, and forty people are free.",
		"Forty names on a slate, and one clumsy elbow between them and liberty.",
	},
	["cls.warlock.muse.w35.debt.007"] = {
		"Put it on my tab. What a soft way of saying I can't pay.",
		"I pay by the cup. No surprises.",
	},
	["cls.warlock.muse.w35.debt.008"] = {
		"A good I'm sorry stops right there. I always have a second half ready, and it always spoils the first.",
		"I was wrong: three words. A rite is easier.",
	},
	["cls.warlock.muse.w35.debt.009"] = {
		"works over a scrap of paper with a stub of charcoal, striking out line after line of excuses, until only sorry is left.",
		"folds a half-written apology very small, as though it might weigh less that way.",
	},
	["cls.warlock.muse.w35.debt.010"] = {
		"There's an apology I owe, and it has gathered so much dust that I'd have to begin by apologizing for the dust.",
		"How late is too late to say sorry? I keep asking, which makes it later.",
		"Late apologies should bring a pie.",
	},
	["cls.warlock.muse.w35.debt.011"] = {
		"Nobody heard me promise. I know, I know. I heard.",
		"A promise with no witness weighs the same as any. I've looked hard for a scale that says otherwise.",
	},
	["cls.warlock.muse.w35.debt.012"] = {
		"One neighbor gives another a jar of plums. The jar goes back full of jam. Their grandchildren are still at it, and nobody dares stop.",
		"Whole households have passed the same cake tin back and forth for a generation. Ask who's ahead and they go pale.",
		"Return a dish empty and you're rude. Return it full and it never ends.",
	},
	["cls.warlock.muse.w35.debt.013"] = {
		"If you must give me something, make it something I can eat. Those don't sit on a shelf looking at me.",
		"Gifts larger than an onion worry me.",
	},
	["cls.warlock.muse.w35.debt.014"] = {
		"The books I've lent aren't lost. They live in other people's houses and have stopped asking about me.",
		"A book that's been on loan for a year answers to another name.",
	},
	["cls.warlock.muse.w35.debt.015"] = {
		"After two years in someone's shed, a ladder is family. Don't ask for it back. Ask how it's keeping.",
		"You never lend a good pot. You say goodbye to it.",
	},
	["cls.warlock.muse.w35.debt.016"] = {
		"pats one pocket, then the other, and slowly appears to remember lending it out.",
		"searches every fold of {g:his|her} clothes, with growing suspicion of somebody who isn't here.",
	},
	["cls.warlock.muse.w35.debt.017"] = {
		"Forgive the money, and there are still the excuses to forgive. Those take longer.",
		"Have I let it go? Half of me has. The other half can quote the sum to the copper.",
		"I let somebody off a small sum. How tall I felt, and how soon it got embarrassing.",
	},
	["cls.warlock.muse.w35.debt.018"] = {
		"When I forgive a debt, I forget the sum. If I can't, I forget whose it was.",
		"It's been paid, I tell them, and send them home. By whom is nobody's business.",
	},
	["cls.warlock.muse.w35.debt.019"] = {
		"tears a slip of paper into small, even squares, and looks lighter by exactly that amount.",
		"rubs a chalked figure off one cuff with a thumb, and leaves the smear as the end of the matter.",
	},
	["cls.warlock.muse.w35.debt.020"] = {
		"Six friends, one bill. The one who drank water has gone very quiet.",
		"The bill comes, and everybody finds their boots interesting.",
		"Want to know people? Sieges are slow. Put six of them in front of one bill.",
	},
	["cls.warlock.muse.w35.debt.021"] = {
		"If I have the soup, I pay for the soup. I won't discuss anyone's goose.",
		"Evenly, says the man who had the goose.",
	},
	["cls.warlock.muse.w35.debt.022"] = {
		"When I say thank you, that's all of it. There's no second page.",
		"Don't mention it, I say. I mean it literally.",
		"Pay me in thanks. I've nowhere to put a goat.",
	},
	["cls.warlock.muse.w35.debt.023"] = {
		"Three times through the sums, and I'm one copper ahead. A missing copper I could bear. This one belongs to somebody.",
		"One copper too many. It ought to be a pleasure, and it sits in my head like a stranger on the stairs.",
	},
	["cls.warlock.muse.w35.debt.024"] = {
		"chalks a tiny sum on one sleeve, checks it upside down, and trusts it even less.",
		"moves {g:his|her} lips through a long sum and arrives at the end looking robbed of one copper.",
	},
	["cls.warlock.muse.w35.debt.025"] = {
		"Couples keep accounts as well: who fetched the water, who said sorry last. The happy ones are just dreadful at arithmetic.",
		"Good friends both think they're behind.",
	},
	["cls.warlock.muse.w35.debt.026"] = {
		"The promises I make to myself are badly drafted. No date, no witness, and the one who collects is the one who pays.",
		"I swore I'd write more letters. Swore to whom? To me. And I let me off. I always do.",
	},
	["cls.warlock.muse.w35.debt.027"] = {
		"Read a few wills and you stop laughing at spoons. Two sisters can keep silent half a lifetime over a spoon.",
		"Nobody fights over the farm. The farm's written down. They fight over the kettle, which was promised to everyone.",
	},
	["cls.warlock.muse.w35.debt.028"] = {
		"The lender dies, there are no heirs, and the debt's still there. I'd plant a tree, I think. Something slow to repay.",
		"Who do you pay when there's nobody left to pay? It can't be nobody. I refuse to believe it's nobody.",
	},
	["cls.warlock.muse.w35.debt.029"] = {
		"Somebody owes me a small kindness, and I find I don't want it back. I like knowing it's out there, like a lit window.",
		"It's an odd comfort, being owed. Some stranger hopes never to see me, and so thinks of me more often than anyone fond of me does.",
	},
	["cls.warlock.muse.w35.debt.030"] = {
		"I walked a long way back to return a needle. A needle. I told the woman I happened to be passing.",
		"She'd never have missed that needle. I would have, which is ridiculous: it wasn't mine.",
	},
	["cls.warlock.muse.w35.debt.031"] = {
		"People ask for a curse the way they ask for a loan: in a hurry, and with no thought of paying it back.",
		"Curse him, says the man. Gladly: write down his name, yours, and the reason. They always stop at the reason.",
		"Nobody who wants a neighbor cursed ever wants to sign for it.",
	},
	["cls.warlock.muse.w35.debt.032"] = {
		"Hand someone a soulstone and they go stiff, working out what it binds them to. To getting up. That's the entire debt.",
		"What do I owe you for the soulstone, they ask. Waste it, I say. Never need it. Grow old.",
	},
	["cls.warlock.muse.w35.debt.033"] = {
		"Bringing a friend from far away takes two helpers, and both say it was nothing. It was two pairs of hands. I keep their names.",
		"The one who steps out of the portal gets the welcome. I try to thank the two who held it open.",
	},
	["cls.warlock.muse.w35.debt.034"] = {
		"ties a thread around one finger to remember something owed, and is soon frowning at the thread.",
		"studies a thread tied around one finger, without the least idea why.",
		"winds a loose thread around a thumb. The debt has come back, by the look of it, but not the sum.",
	},
	["cls.warlock.muse.w35.debt.035"] = {
		"divides something by three in silence, and the remainder seems to be a personal insult.",
		"slices an invisible bill into equal parts with the edge of one hand, and frowns at the last piece.",
		"divides by six, and winces.",
	},
	["cls.warlock.muse.w35.debt.036"] = {
		"waves something away with two fingers: a grudge, judging by the size, or a very small loan.",
		"opens a closed fist finger by finger over nothing at all, and leaves it open.",
		"lets something go. It takes three tries.",
	},
	["cls.warlock.muse.w35.doubt.001"] = {
		"writes one short word on the inside of a cuff, reads it over, and pulls the sleeve down to cover it.",
		"ties a knot in a handkerchief, as others do to remember something, and pulls it tight as if to keep something in.",
	},
	["cls.warlock.muse.w35.doubt.002"] = {
		"My angriest letters run to three pages, underlined, and go to nobody. I clean the nib on them. The man will never know how badly he comes out of page two.",
		"Write it, underline it, burn it. With an ordinary candle, please.",
	},
	["cls.warlock.muse.w35.doubt.003"] = {
		"A mage lights every candle on a table, and people clap. I could do it too. They'd start counting the exits.",
		"What I envy mages is the bread. I don't care for the taste. It's how people hold out their plates.",
		"Nobody ever holds out a plate to me.",
	},
	["cls.warlock.muse.w35.doubt.004"] = {
		"I envy the forgetful. They lose a hat, a key and a grudge, all in one afternoon, and only go back for the hat.",
		"There are people who can leave a sentence half read and go for a walk. I look at them the way others look at acrobats.",
	},
	["cls.warlock.muse.w35.doubt.005"] = {
		"A shaman asks nicely, and the water answers nicely. Imagine.",
		"Druids lie down under a bush and get up wiser. I read for a week and get a stiff neck.",
	},
	["cls.warlock.muse.w35.doubt.006"] = {
		"claps very softly, two fingers against a palm, and stops just before it could be taken for sincere.",
		"says how nice, how very nice, to no one, in the voice of a person biting a lemon.",
	},
	["cls.warlock.muse.w35.doubt.007"] = {
		"On days when I feel brilliant, I draw from memory the worst circle I ever made, gap and all. It takes the shine off nicely.",
		"There's a gap in one of my old circles, the width of a thumb. I visit it whenever I start giving advice.",
	},
	["cls.warlock.muse.w35.doubt.008"] = {
		"unfolds a paper, reads one line, and folds it up with great care, like a bill presented too early.",
		"holds a stub of chalk the way some people hold a spoonful of medicine.",
	},
	["cls.warlock.muse.w35.doubt.009"] = {
		"I'll do it. I never said I'd do it smiling.",
		"All right. But I want it known that I grumbled.",
		"Must I? Yes. I heard me.",
	},
	["cls.warlock.muse.w35.doubt.010"] = {
		"Give me something to summon and I find a hundred useful chores. My boots are never so clean as when a circle is waiting.",
		"If my buttons are all sewn on tight, there's a name I should have called two days ago.",
		"Clean boots. What am I avoiding?",
	},
	["cls.warlock.muse.w35.doubt.011"] = {
		"starts a long word, abandons it at the second syllable, and polishes a button that was already bright.",
		"tugs one sleeve straight, then the other, then the first one, like a guest in no hurry to knock.",
	},
	["cls.warlock.muse.w35.doubt.012"] = {
		"There's one page I never mark. Part of me is hoping not to find it.",
		"My thumb skips that page by itself. I've a clever thumb, and I'd like to know whose side it's on.",
	},
	["cls.warlock.muse.w35.doubt.013"] = {
		"One more chapter. Three words, and nobody from beyond the circle has ever had to say them for me.",
		"One more page, one more candle, one more try. It ends with wax on both sleeves and the same question I sat down with.",
	},
	["cls.warlock.muse.w35.doubt.014"] = {
		"How many shards is enough? One for need, one for trouble. From the third on, I'm only admiring them.",
		"A full bag should settle the matter. Then I catch myself sizing up a stranger's quarrel and thinking: room for one.",
	},
	["cls.warlock.muse.w35.doubt.015"] = {
		"The last one. The real last one. The other was for practice.",
		"One more and I'm done. Write that down and show it to me later.",
		"Just one. You didn't hear that.",
	},
	["cls.warlock.muse.w35.doubt.016"] = {
		"presses the stopper back into a small vial, then presses it a second time with the whole thumb.",
		"puts a twist of paper in one pocket, takes it out, weighs it on {g:his|her} palm, and moves it to a deeper pocket.",
	},
	["cls.warlock.muse.w35.doubt.017"] = {
		"Regret comes with its measurements: a door six paces off, a sentence of four words, and me saying nothing.",
		"It's never the great matters. It's a face in a doorway, waiting for a word, and me very busy with a button.",
	},
	["cls.warlock.muse.w35.doubt.018"] = {
		"To be right, in a loud voice, in front of a man's children. I know a great many ways to undo a thing, and none for that.",
		"Right on every point, and I'd pay to have been wrong, and quieter.",
	},
	["cls.warlock.muse.w35.doubt.019"] = {
		"There's an apology I've nearly got right. The word 'but' keeps climbing in.",
		"I'm sorry. No, not to you. I'm trying it on.",
		"So short, 'sorry'. Why does it weigh so much?",
	},
	["cls.warlock.muse.w35.doubt.020"] = {
		"murmurs both halves of some old conversation, and takes longer over {g:his|her} own half.",
		"stops halfway through fastening a cuff, as though somebody had just spoken a name.",
	},
	["cls.warlock.muse.w35.doubt.021"] = {
		"The craft can fetch a thing from the far side of the Nether, and it can't fetch back one sentence. I've looked under S, then under everything else.",
		"If I could call anything back, over any distance, it would be about nine words.",
	},
	["cls.warlock.muse.w35.doubt.022"] = {
		"Read how the worst doors got opened. Hardly anyone writes that they were ambitious. They write that it was a long, dull afternoon and the book was there.",
		"A few went wrong for glory. The crowd behind them had nothing to do until supper.",
	},
	["cls.warlock.muse.w35.doubt.023"] = {
		"I only wonder what would happen if. I know that 'if'. It wears a scholar's cap and has chalk behind its back. I hand it a broom.",
		"What would happen if? Sweep the floor, and then ask me.",
	},
	["cls.warlock.muse.w35.doubt.024"] = {
		"Praise goes through me like a coin through a torn pocket. I hear it drop, and then I spend an hour searching the floor.",
		"Somebody says well done, and I turn it over to see what's written on the back.",
	},
	["cls.warlock.muse.w35.doubt.025"] = {
		"Very kind. Now the second half of the sentence, please.",
		"Say that once more, slower, and tell me what it's for.",
		"Thank you. What do you want?",
	},
	["cls.warlock.muse.w35.doubt.026"] = {
		"Call me clever and I check my purse. Call me patient and I'd carry your trunk into the next province.",
		"I'm proof against being called powerful. Being told I'm good with children, though. There I have no wards at all.",
		"Patient, they said. Me. I'm undone.",
	},
	["cls.warlock.muse.w35.doubt.027"] = {
		"receives an imaginary compliment, bats it away, and looks sidelong to see where it fell.",
		"rubs the back of {g:his|her} neck, the spot where compliments seem to land.",
	},
	["cls.warlock.muse.w35.doubt.028"] = {
		"Three good reasons turn up at once, all of them well dressed. An honest reason comes alone, and a little late.",
		"I plead well, and I'm my own easiest judge. So when the speech is beautiful, the answer's no.",
		"Too well argued. No.",
	},
	["cls.warlock.muse.w35.doubt.029"] = {
		"I keep a list of the times it was just this once. It runs to a second page.",
		"'Just this once' has a shelf all to itself with me, and the shelf is starting to bend.",
	},
	["cls.warlock.muse.w35.doubt.030"] = {
		"Don't argue with me. I'm already doing it, and I'm winning.",
		"I've heard both sides. Both of them are me, and I wouldn't lend either a copper.",
		"I've convinced me. Worrying.",
	},
	["cls.warlock.muse.w35.doubt.031"] = {
		"I can tell by the words. A peek becomes research, a grudge becomes principle. When my vocabulary puts on its good coat, I ask where it's going.",
		"The moment I call a thing 'research', my hands should go in my pockets.",
	},
	["cls.warlock.muse.w35.doubt.032"] = {
		"argues some case in a mutter, loses, and appears to demand a second hearing.",
		"weighs something unseen in each palm, finds them level, and presses slightly with one thumb.",
	},
	["cls.warlock.muse.w35.excuse.001"] = {
		"An answer should come out a little clumsy. A smooth one sounds as if it has been said before, and it has.",
		"Good excuses have a hole in them, left on purpose. People stop digging once they've found something.",
		"Add one useless detail: a cousin, a mule, a bad turnip. Truth is always cluttered.",
	},
	["cls.warlock.muse.w35.excuse.002"] = {
		"moves {g:his|her} lips through some short speech, frowns at the second sentence, and starts over with a duller face.",
		"asks {g:himself|herself} a question in a mutter, and answers it in a slightly different voice.",
	},
	["cls.warlock.muse.w35.excuse.003"] = {
		"What do I do? I travel, I read, and I pay on time. Which of the three troubles you?",
		"My work? Mostly waiting for things to finish burning. Cooking, you might say. You might.",
		"I keep up a correspondence. Long distance.",
	},
	["cls.warlock.muse.w35.excuse.004"] = {
		"says 'only ink', aloud, to a question nobody asked, and looks annoyed at having said it.",
		"mumbles an excuse, then saves it for later.",
	},
	["cls.warlock.muse.w35.excuse.005"] = {
		"You ask, I ask back. Carry on long enough and you'll be telling me about your knees.",
		"Most folk would much rather talk than listen. It's the best lock I know, and it costs nothing.",
	},
	["cls.warlock.muse.w35.excuse.006"] = {
		"Guards ask where you're going. Innkeepers ask how long. Only old women ask what that is on your hand.",
		"A suspicious guard I can handle. A friendly widow with time to spare is another matter.",
		"No one is as dangerous as a person who's merely being kind.",
	},
	["cls.warlock.muse.w35.excuse.007"] = {
		"Ink. Walnut juice. Beets. It depends who's asking and what's in season.",
		"It's beetroot. It has always been beetroot.",
		"Say blackberries in the wrong month and you're finished.",
	},
	["cls.warlock.muse.w35.excuse.008"] = {
		"One burn is an accident with a kettle. Three in a neat row need a better kettle, or a better story.",
		"You can blame one hole on a spark from the hearth. Seven holes in a ring, evenly spaced, want more talent.",
	},
	["cls.warlock.muse.w35.excuse.009"] = {
		"folds a sleeve back once, considers the mark this uncovers, and folds it down to where it was.",
		"covers a small stain with a larger crease.",
	},
	["cls.warlock.muse.w35.excuse.010"] = {
		"Chalk on the knees? Tailor. Chalk on the elbows? Schoolmaster. Chalk on the forehead? There I can't help you.",
		"I've heard chalk dust passed off as flour. It works until someone wants a loaf.",
	},
	["cls.warlock.muse.w35.excuse.011"] = {
		"Blame the boots. Nobody checks boots.",
		"Cheese, lamp oil, a wet dog. Any honest stink will hide a stranger one.",
		"Fish. Say it was fish, and look sad about it.",
	},
	["cls.warlock.muse.w35.excuse.012"] = {
		"Laundresses know everything. If there's ever a hunt for my sort, they should hire the laundresses first and the guards second.",
		"There's no lying to whoever washes your shirts.",
		"A guard looks at your papers. A laundress looks at your sleeves, and she's the one to worry about.",
	},
	["cls.warlock.muse.w35.excuse.013"] = {
		"A letter that says 'burn after reading' gets kept, tied with a ribbon and shown to a sister.",
		"Safe letters are about the cost of wool.",
	},
	["cls.warlock.muse.w35.excuse.014"] = {
		"smooths a scrap of paper, crosses out one word with great thoroughness, then crosses out the two beside it to keep it company.",
		"tears a scrap of paper in half, then in quarters, and divides the pieces between two pockets.",
	},
	["cls.warlock.muse.w35.excuse.015"] = {
		"How do you sign a letter full of things left out? 'All is well.' It takes up so little room.",
		"Letters from people in hiding always mention the food. Three lines of soup where the truth should be.",
	},
	["cls.warlock.muse.w35.excuse.016"] = {
		"Don't write it down. Don't write down that you didn't write it down, either.",
		"A secret code? My handwriting does that for free.",
		"Paper will talk to anybody.",
	},
	["cls.warlock.muse.w35.excuse.017"] = {
		"In careful letters a demon becomes 'the tenant'. 'The tenant has been noisy.' One reader sees a landlord's grumble. The right one packs a bag.",
		"Write 'the lamp oil arrived spoiled' and mean something else entirely. I admire people who can keep that up for pages.",
	},
	["cls.warlock.muse.w35.excuse.018"] = {
		"unfolds a much-creased note, reads it through once, and folds it smaller than before.",
		"runs a thumbnail under the edge of a folded paper, hunting for a sign that somebody opened it first.",
	},
	["cls.warlock.muse.w35.excuse.019"] = {
		"Ritual arrangements. That's how I'd word the sign.",
		"'Negotiations abroad.' See? Nobody faints.",
		"I've heard it called 'unusual hospitality'. I rather like that.",
	},
	["cls.warlock.muse.w35.excuse.020"] = {
		"In good company it's called 'that sort of study', with a little pause before 'sort'. The pause does all the work.",
		"Listen to how polite folk say it: 'your... field'. You could plant cabbages in that silence.",
	},
	["cls.warlock.muse.w35.excuse.021"] = {
		"Call it a study, call it a trade, call it a bad habit. It comes whatever you call it.",
		"Occultist? More letters, same smell.",
	},
	["cls.warlock.muse.w35.excuse.022"] = {
		"I've collected eleven ways of not saying warlock. The worst is 'gifted'.",
		"'Sensitive to other places', somebody's aunt might say, and the craft sounds like a bad tooth.",
	},
	["cls.warlock.muse.w35.excuse.023"] = {
		"tries a word aloud, then a softer one, then a softer one still, and pulls a face at all three.",
		"pronounces the word 'scholar' with care, as one tries on a coat belonging to somebody thinner.",
	},
	["cls.warlock.muse.w35.excuse.024"] = {
		"It's never the guard who nearly finds out. It's the child who asks why the circle has writing in it.",
		"There's a tale about a goat that ate a warlock's notes in the middle of a wedding. Only the goat suspected anything.",
	},
	["cls.warlock.muse.w35.excuse.025"] = {
		"'What's that burning?' I can answer that in four ways before you've finished sniffing.",
		"Strange noises? Pipes. Where there are no pipes, mice. Where there are no mice, me.",
	},
	["cls.warlock.muse.w35.excuse.026"] = {
		"freezes with one hand in a pocket, waits, and takes the hand out empty and innocent.",
		"slides something flat out of sight, and becomes very interested in {g:his|her} own fingernails.",
		"tucks one hand behind {g:his|her} back.",
	},
	["cls.warlock.muse.w35.excuse.027"] = {
		"keeps up a face of perfect innocence well after the need for it has passed, and only then lets it sag.",
		"unclenches {g:his|her} jaw a little, like someone taking off a borrowed face.",
	},
	["cls.warlock.muse.w35.excuse.028"] = {
		"Great mistakes seldom give you away. One word in the wrong language does, after stubbing a toe.",
		"Hit your thumb with a hammer and hear what language comes out. That's how they'll get me.",
		"I practice swearing in ordinary words. It's a safety measure.",
	},
	["cls.warlock.muse.w35.excuse.029"] = {
		"Someone finds a ring of wax on the floorboards and decides it was a bucket. I'm very fond of people who decide it was a bucket.",
		"Let them feel clever. They'll lie for you.",
	},
	["cls.warlock.muse.w35.excuse.030"] = {
		"'And how's work?' Quiet, thank you. Quiet.",
		"'Busy?' Oh, you know. Deliveries. Somebody arrives, somebody leaves.",
	},
	["cls.warlock.muse.w35.excuse.031"] = {
		"The miller complains of his work at table, and the cooper, and the clerk. I sit there with the best complaint of all and keep chewing.",
		"I'd love to grumble about my trade like anybody. 'The left-hand candle went out, would you believe it?'",
	},
	["cls.warlock.muse.w35.excuse.032"] = {
		"My trade in three words: punctuality, patience, manners.",
		"Long hours, strange clients, no tips. Any cook will tell you the same.",
		"Dull work, truly. Don't look under the rug.",
	},
	["cls.warlock.muse.w35.excuse.033"] = {
		"Whoever asks about your day wants one sentence back. Two, if something fell off a cart. I've become rather good at carts.",
		"In small talk you hand over one true thing, very small. 'I burned my thumb.' They're satisfied, and you haven't lied.",
	},
	["cls.warlock.muse.w35.excuse.034"] = {
		"puts on a mild, interested expression, the kind used for other people's vegetable gardens.",
		"rehearses a small polite laugh, twice, and the second one almost passes for real.",
	},
	["cls.warlock.muse.w35.excuse.035"] = {
		"A lie is a thatched roof: cheap to put up, and after that you live on the ladder.",
		"Fake a limp once and you're lame for good.",
	},
	["cls.warlock.muse.w35.excuse.036"] = {
		"Which uncle does the miller know about? The one with the gout, or the one at sea?",
		"An invented uncle should be killed off early. Otherwise they keep asking after his health.",
		"I've heard of a warlock who made up six brothers and then had to remember all their birthdays.",
	},
	["cls.warlock.muse.w35.excuse.037"] = {
		"Lie seldom, lie small, and write down which one.",
		"I try not to lie. Too much to dust.",
	},
	["cls.warlock.muse.w35.excuse.038"] = {
		"mutters a list of small facts, a name, a street, a cousin's trade, and corrects one of them.",
		"winds a thread around one finger, as if to hold some story in place, and tucks the end out of sight.",
	},
	["cls.warlock.muse.w35.excuse.039"] = {
		"More than the craft, what wears you out is the other person, the false one, who must be dressed and fed so the true one can work.",
		"Inside every hidden warlock lives a dull, decent clerk who doesn't exist. I hope he's happy. I hope he's met someone.",
	},
	["cls.warlock.muse.w35.fiend.001"] = {
		"Tell a demon it looks tired and it stays away for a week. Tell it some other demon looks well and it stays away for a month.",
		"Vain, demons, every one. The ugly ones worst.",
	},
	["cls.warlock.muse.w35.fiend.002"] = {
		"No demon has ever been happy with its picture in a book. The horns are too short, the pose is vulgar, and the scribe is to blame.",
		"Insult a demon if you must. Never draw it badly.",
		"In books they always draw demons with their mouths open. The demons complain about it, I'm told, at length, with their mouths open.",
	},
	["cls.warlock.muse.w35.fiend.003"] = {
		"Two demons who have never met will settle which of them bows before either says a word. I've read whole chapters on how it's done. I still couldn't tell you.",
		"Any demon would rather be ninth in a line than alone in a field.",
		"Long title, small demon. Nearly a rule.",
	},
	["cls.warlock.muse.w35.fiend.004"] = {
		"The demons' tongue has no word for 'please'. It has eleven for 'at once', and one of those is considered tender.",
		"Look up 'sorry' in a demon's grammar. The nearest entry means 'observed'.",
		"'Thanks', to a demon, is a technical term.",
	},
	["cls.warlock.muse.w35.fiend.005"] = {
		"A demon's 'soon' has outlived kingdoms.",
		"Ask when it'll be done and a demon says 'shortly'. Ask what that means and it mentions a mountain that used to be a lake.",
		"'One moment', says the demon, and an acorn gets ideas.",
	},
	["cls.warlock.muse.w35.fiend.006"] = {
		"Do demons tell jokes? They do. All of them end with somebody signing.",
		"One demon joke: a mortal walks in. The end.",
		"The demons have one about a priest. You need a map to follow it.",
	},
	["cls.warlock.muse.w35.fiend.007"] = {
		"Tell a demon the one about the miller and the duck. It laughs at 'miller'.",
		"Explain a joke to a demon and it will thank you for the explanation, quite sincerely, and ask when the joke begins.",
	},
	["cls.warlock.muse.w35.fiend.008"] = {
		"A pun stops a demon cold. One word, two meanings, and nobody the richer. It goes over the thing for hours, looking for the trap.",
		"Puns make demons suspicious. On that point I'm with the demons.",
		"Riddles, a demon enjoys. Puns, never. A riddle at least admits it wants something.",
	},
	["cls.warlock.muse.w35.fiend.009"] = {
		"Try explaining bread to a demon. You crush it, drown it, let it go off a little, put it in the fire, and then you share it. It follows you right up to 'share'.",
		"Flour, water, waiting. A demon sees the point of the waiting. Saving the crust for somebody, it doesn't.",
		"Crumbs. A demon never gets past crumbs.",
	},
	["cls.warlock.muse.w35.fiend.010"] = {
		"To a demon, soup is an accident nobody cleaned up.",
		"Salt, demons approve of. Dessert makes them nervous.",
		"Cheese, demons will tell you, is the one mortal idea they might have had themselves.",
	},
	["cls.warlock.muse.w35.fiend.011"] = {
		"What puzzles a demon is the table. Why sit? Why face each other? Why would anybody pass along the good piece?",
		"To a demon, a family dinner is a siege with napkins.",
		"'Have some more.' I'd love to see a demon try to find the threat in that.",
	},
	["cls.warlock.muse.w35.fiend.012"] = {
		"Rain offends a demon. Nobody threw it.",
		"Who ordered it? That's a demon's first question about rain. The second is whether they're pleased with the result.",
		"Fog is the one weather demons admire.",
	},
	["cls.warlock.muse.w35.fiend.013"] = {
		"Autumn strikes a demon as careless: a whole tree going to pieces, and nobody sent for. Spring is worse. All that dying, and no consequences.",
		"What would a demon make of spring? A perfectly good ending, spoiled at the last minute.",
	},
	["cls.warlock.muse.w35.fiend.014"] = {
		"Explain a birthday to a demon. There's a year less of you, so people bring cake. It'll ask you to go over that part slowly.",
		"Ask a demon its age and it tells you who it has outlasted.",
		"Make a wish, for free? No demon believes it.",
	},
	["cls.warlock.muse.w35.fiend.015"] = {
		"Demons don't keep birthdays. Grudges, yes, and with the date.",
		"A present for a demon? It'll want to know what you're after.",
		"Show a demon candles on a cake. It blows them out and waits for the cake to surrender.",
	},
	["cls.warlock.muse.w35.fiend.016"] = {
		"Forgiveness loses a demon completely. The wrong was real, the sum was correct, and then somebody tore up the page and walked off lighter. It keeps asking who won.",
		"Forgive a person in front of a demon, and it'll search for the trick until its horns fall off.",
	},
	["cls.warlock.muse.w35.fiend.017"] = {
		"Can a thing with no end get bored? I think so. I think it's most of what's wrong with demons.",
		"Malice I can plan for. A bored demon has no plan at all.",
		"Half the mischief demons do, in the books, reads like a long wait with nothing to play with.",
	},
	["cls.warlock.muse.w35.fiend.018"] = {
		"Two old men on a bench, watching a road. Which one is guarding it, a demon would ask. Neither? Then what is the bench for?",
		"I couldn't explain a bench to a demon. I've tried it in my head, and by the end I wasn't sure about benches.",
	},
	["cls.warlock.muse.w35.fiend.019"] = {
		"A demon will give you something true and let you finish the sentence. The lie, if there is one, is in your own handwriting.",
		"When a demon is accurate in every word, that's when I worry.",
		"I listen for the word a demon walks around. There's always one, sitting there like a rock in a stream.",
	},
	["cls.warlock.muse.w35.fiend.020"] = {
		"No demon ever says 'I promise'. It says 'you have my word', and doesn't mention which word.",
		"'I would never harm you', says a demon, and leaves a small pause where the rest should be. I've grown fond of those pauses. They're the honest part.",
	},
	["cls.warlock.muse.w35.fiend.021"] = {
		"A sulking demon obeys to the letter. Say 'put it down' and it puts it down. Into a well, if there's a well.",
		"Worse than a furious demon: a correct one.",
	},
	["cls.warlock.muse.w35.fiend.022"] = {
		"What does a demon make of a song? It waits for the demand. Three verses, a chorus, and nobody wanted anything.",
		"A lullaby baffles a demon: all that art, spent on losing your audience.",
		"Whistling. Demons take it for a signal.",
	},
	["cls.warlock.muse.w35.fiend.023"] = {
		"Somebody lying under a tree, doing nothing. Is it broken, a demon would ask. Who do you send for?",
		"Rest looks to a demon like an illness, and a holiday like an epidemic.",
		"Explain idling to a demon. 'I stop, on purpose, and then I'm better.' It sounds like cheating, and it is.",
	},
	["cls.warlock.muse.w35.fiend.024"] = {
		"Things demons ask about: buttons. Sneezing. Why the dead get flowers. Whose idea it was to milk a goat.",
		"Armies? No demon asks. They ask about hats.",
		"Sneezing worries a demon most. It wants to know who's doing it to you.",
	},
	["cls.warlock.muse.w35.fiend.025"] = {
		"Why shake hands? To show they're empty. And are they? And then you let go? A demon can take a handshake apart until you'd sooner wave.",
		"'What is it for?' That's a demon's question about a kitten, and there's no good answer. I suppose that is the answer.",
		"Applause. Try explaining that to a demon.",
	},
	["cls.warlock.muse.w35.fiend.026"] = {
		"Spikes on the back, spikes on the arms: there's a demon's chair for you. And then it wonders why nobody stays to talk.",
		"Comfort doesn't come into it. A demon wants a chair other demons can see.",
		"A footstool with claws. Only a demon would order that. Why would a footstool need claws?",
	},
	["cls.warlock.muse.w35.fiend.027"] = {
		"An imp is the only creature I know of that can slouch while hopping.",
		"Imps complain about the wages, and there aren't any. Ask what they'd spend them on and they complain about the question.",
		"Nothing slams a small door like an imp.",
	},
	["cls.warlock.muse.w35.fiend.028"] = {
		"Imps lie about their height. Nobody asks. They bring it up themselves, on tiptoe.",
		"Every imp used to be much bigger, to hear it tell the tale.",
	},
	["cls.warlock.muse.w35.fiend.029"] = {
		"A voidwalker groans like an empty house. I don't think it's sad. I think it's only roomy.",
		"Everybody takes a voidwalker's silence for depth. Could be. Could be it's wondering what a spoon is.",
	},
	["cls.warlock.muse.w35.fiend.030"] = {
		"Of all demons the succubus has the best manners, and she remembers everybody else's. It's the second part you should fear.",
		"A succubus knows who interrupted whom, and when, and over what.",
		"A succubus never says 'um'.",
	},
	["cls.warlock.muse.w35.fiend.031"] = {
		"A felhunter has no eyes and still manages to look disappointed.",
		"No eyes at all, a felhunter, and it finds the one enchanted spoon in a drawer of forty.",
	},
	["cls.warlock.muse.w35.fiend.032"] = {
		"No titles, no clauses, no views on hats. A felhunter wants its dinner. It's as near as demons come to plain speech.",
		"The felhunter is the one demon with no conversation. How restful that is, I'd rather not say aloud.",
	},
	["cls.warlock.muse.w35.folk.001"] = {
		"Mages label every jar, with a date and a signature. I admire that, in people who lose an eyebrow a month.",
		"A mage's shelf: labeled, dated, signed. A mage's face: one eyebrow short.",
	},
	["cls.warlock.muse.w35.folk.002"] = {
		"The ceiling can be coming down and a mage will still correct your vowels. I like them better for it.",
		"Mages. The house is burning, and they've noticed your accent.",
		"Corrected by a mage, mid-disaster. High praise.",
	},
	["cls.warlock.muse.w35.folk.003"] = {
		"Ask a mage where the power comes from and you get a diagram. Ask me, and you get a question about your journey. The diagram is very good. So is my question.",
		"A mage explains where it all comes from, with arrows. Lovely arrows. Then it's my turn, and I find I've a great deal to say about boots.",
		"Mages love a question. I love a detour.",
	},
	["cls.warlock.muse.w35.folk.004"] = {
		"raises two fingers the way mages do when they lecture, and lectures an empty sleeve at some length.",
		"tries on a mage's lecturing hand, two fingers up, and puts it away when it starts to feel comfortable.",
		"lectures one sleeve, then the other.",
	},
	["cls.warlock.muse.w35.folk.005"] = {
		"Healers make a face when I grow weaker and nothing has touched me. Cooks make the same one when you salt the soup before tasting it.",
		"I pay for my spells with my own strength, and somewhere a healer goes quiet. It's the quiet of a cook watching you reach for the salt.",
		"That face healers make. I know. I know.",
	},
	["cls.warlock.muse.w35.folk.006"] = {
		"When a healer sighs while mending me, I say thank you twice. Once for the work, once for the sigh.",
		"Two thank-yous for every healer: the second one is for not saying it out loud.",
	},
	["cls.warlock.muse.w35.folk.007"] = {
		"A priest asked if I wanted to talk. I said no. So he sat down and told me about his knees.",
		"I'd braced for a sermon. What I got was a priest's honest opinion of boots, and he was right about the soles.",
		"The priest offered to listen. I ended up hearing about his knees. I believe I was a comfort.",
	},
	["cls.warlock.muse.w35.folk.008"] = {
		"rehearses the small bow one owes a healer, overdoes it, and tries a version with less theater.",
		"bows slightly, as if to a healer, then a little less, then settles on a plain thank you.",
	},
	["cls.warlock.muse.w35.folk.009"] = {
		"Paladins polish the inside of their armor, where nobody looks. I don't share the creed. I do respect the inside.",
		"I watched a paladin clean the hidden side of a breastplate. Nobody would ever have known. That's the sort of person I'd want across from me in an argument.",
	},
	["cls.warlock.muse.w35.folk.010"] = {
		"A paladin tells you he disapproves to your face, with his name attached. It's like cold water after a week of syrup.",
		"Say what you like about paladins, their disapproval comes signed.",
	},
	["cls.warlock.muse.w35.folk.011"] = {
		"What does a paladin do with a bad mood? There must be some. All that brightness, and nowhere to slam a door.",
		"I'd like to know where paladins keep their spite. A drawer? A box? I ask as one who owns several.",
		"Do paladins sulk? Where?",
	},
	["cls.warlock.muse.w35.folk.012"] = {
		"Warriors never ask me how it works. They ask where to stand. It's the best question I get.",
		"Where do you want me? That's a warrior's whole curiosity about my craft. Bless them.",
		"Give me a warrior. One question, and it's useful.",
	},
	["cls.warlock.muse.w35.folk.013"] = {
		"A warrior thinks I must be brave, going about in cloth. I think he must be, letting them get that close. Two people, each quietly sure the other is mad.",
		"He wears an anvil's weight of iron and calls me reckless. I stay well back, dressed for a library, and think the same of him. It makes for a pleasant sort of respect.",
	},
	["cls.warlock.muse.w35.folk.014"] = {
		"Every dent in a warrior's armor has a story. The best one is always about a door.",
		"Ask about the dents. The big one was an ogre, they'll say. The bigger one, after some ale, was a staircase.",
		"Never ask about the dent on the back.",
	},
	["cls.warlock.muse.w35.folk.015"] = {
		"knocks on {g:his|her} own chest, as warriors do on a breastplate, and gets the sound of cloth.",
		"thumps a fist to the chest in the warrior's manner. The robe says: fff.",
	},
	["cls.warlock.muse.w35.folk.016"] = {
		"Rogues are the only people who sit beside me on purpose. Everyone's busy staring at me, and nobody remembers them.",
		"Beside me there's always room, and it's always a rogue who takes it. Best seat in any house: all the eyes stop one chair short.",
		"A rogue told me I make excellent cover.",
	},
	["cls.warlock.muse.w35.folk.017"] = {
		"To any rogue it may concern: I don't guard my pockets. Do ask yourself why.",
		"Pick my pocket, by all means. I'd only like to watch your face.",
		"My pockets? Wide open. Think about it.",
	},
	["cls.warlock.muse.w35.folk.018"] = {
		"Rogues lie the way others whistle, lightly, for the tune of it. The lies I have to study all want something. Theirs are practically a holiday.",
		"It's restful, being lied to by a rogue. He isn't after anything. He just likes to keep his hand in.",
	},
	["cls.warlock.muse.w35.folk.019"] = {
		"checks a pocket, finds nothing missing, and looks faintly sorry for the rogues.",
		"pats down every pocket. All there. Insulting.",
	},
	["cls.warlock.muse.w35.folk.020"] = {
		"A hunter reads mud the way I read a codicil. He showed me one heel mark and told me who was limping, who was late, and who was lying about it.",
		"I show a hunter a paragraph, he shows me a puddle. Before long each of them has a liar in it.",
	},
	["cls.warlock.muse.w35.folk.021"] = {
		"A hunter gave me half his dried meat and wanted nothing for it. I looked for the catch. It was chewy. That was the catch.",
		"Free venison. No conditions. Only gristle.",
	},
	["cls.warlock.muse.w35.folk.022"] = {
		"keeps perfectly still, hunter fashion, until one wide cuff slides down and spoils it.",
		"tries a hunter's patience. It lasts as long as the sleeves allow.",
	},
	["cls.warlock.muse.w35.folk.023"] = {
		"Druids look at me as a gardener looks at a stranger carrying a sack of salt. So I ask about their mint. Mint saves every conversation.",
		"With druids I keep to herbs. I've a real question about sage, they've a real answer, and for a while nobody mentions what I do to grass.",
	},
	["cls.warlock.muse.w35.folk.024"] = {
		"A druid told me to listen to the trees. I did. Very few subordinate clauses.",
		"I listened to the oak, as the druid advised. Sound fellow. Repeats himself.",
	},
	["cls.warlock.muse.w35.folk.025"] = {
		"picks a burr from one sleeve, considers where a druid would want it put, and pockets it for now.",
		"finds a seed caught in a cuff and keeps it. Some druid will know what it was meant to be.",
	},
	["cls.warlock.muse.w35.folk.026"] = {
		"A shaman asks the water, and waits. And if the water says no, that's the end of it. I'd like to see that once from close by: someone taking no for an answer.",
		"The shaman's whole art seems to rest on a thing mine never mentions: asking, and being prepared to go home without.",
	},
	["cls.warlock.muse.w35.folk.027"] = {
		"Shamans thank the fire when they're done, like guests leaving supper. I tried it with mine. The silence was long, and I'd say offended.",
		"My fire doesn't know what to do with thanks.",
	},
	["cls.warlock.muse.w35.folk.028"] = {
		"Never interrupt a shaman in conversation. Even if the other party is a puddle.",
		"When a shaman is talking to a stone, I wait my turn. So does the stone.",
		"The puddle has the floor. Let it finish.",
	},
	["cls.warlock.muse.w35.folk.029"] = {
		"Tailors measure me from as far off as the tape allows. Everything I own is two inches too generous.",
		"I know why my robes are roomy. No tailor has ever wanted to be sure.",
		"Two inches of nerves in every seam.",
	},
	["cls.warlock.muse.w35.folk.030"] = {
		"Cooks are never afraid of me. They've got hot fat, forty people shouting and a boy who's dropped the eggs. I'm a customer.",
		"I tried looking sinister at a cook. She handed me a ladle and told me to keep stirring.",
		"No cook has ever feared me. I rank below a burnt sauce.",
	},
	["cls.warlock.muse.w35.folk.031"] = {
		"I said the stew wanted thyme. The cook said my sort always wants something. Then she put in the thyme.",
		"Best argument I ever won was about thyme. The cook still denies it.",
		"It needed thyme. I stand by that.",
	},
	["cls.warlock.muse.w35.folk.032"] = {
		"lets a pinch of invisible salt fall from a great height, as cooks do, then dusts off two clean fingers.",
		"seasons the air like a cook with an audience, tastes it, and adds a little more.",
	},
	["cls.warlock.muse.w35.folk.033"] = {
		"Fishers grasp my trade faster than scholars do. Something nice on a hook, a great deal of patience, and now and then a worry about which end you're on.",
		"I described my work to a fisherman. He looked at his line, then at me. And who's holding the rod, he said. Nobody has put it better.",
		"Bait, patience, doubt. Fishers understand.",
	},
	["cls.warlock.muse.w35.folk.034"] = {
		"A fisherman talked to me for an hour about worms. Nobody had told him to be afraid of me. I certainly wasn't going to.",
		"An hour on worms, from a man who'd missed all the rumors. I didn't correct him.",
	},
	["cls.warlock.muse.w35.folk.035"] = {
		"holds {g:his|her} hands apart to show the size of a fish: first the true one, then the fisherman's.",
		"measures a fish in the air, remembers it's a fisherman's fish, and stretches both arms.",
	},
	["cls.warlock.muse.w35.folk.036"] = {
		"There's a beggar who never asks me for a coin. He asks how I am. I'd rather give the coin.",
		"Beggars read faces for a living, and they read mine too well. One of them told me to get some rest. I'd come over to be generous.",
		"How are you, said the beggar. I gave him silver to stop.",
	},
	["cls.warlock.muse.w35.folk.037"] = {
		"If you give a beggar a coin, leave out the advice. I've seen too many gifts arrive with a speech attached.",
		"A coin in the bowl, and walk on. The sermon costs him more than you gave.",
		"Alms without instructions, please.",
	},
	["cls.warlock.muse.w35.folk.038"] = {
		"touches the one small pocket kept for beggars, the only one that never gets an explanation.",
		"moves a hand to a side pocket, the one set apart for open palms, and does up its button.",
	},
	["cls.warlock.muse.w35.folk.039"] = {
		"Children dare each other to touch my sleeve. The record belongs to a girl of six. Both hands.",
		"Touched by five children in one go, on a bet. I stood very still. It seemed important to them.",
		"Go on, touch it. It's only cloth.",
	},
	["cls.warlock.muse.w35.folk.040"] = {
		"Put a child and a demon at one table and I'd bet on the child. No shame, no fatigue, and the offer gets worse each time you refuse.",
		"Five more minutes. Three. Four, then. I've read of ancient horrors with less nerve than a child at bedtime.",
	},
	["cls.warlock.muse.w35.folk.041"] = {
		"makes the dreadful face meant for scaring children, then the one that makes them laugh, and practices only the second.",
		"puffs out both cheeks, drops the grimace, and goes back to being a respectable terror.",
	},
	["cls.warlock.muse.w35.folk.042"] = {
		"They all want a brother turned into a toad. I send them to the mages. Why should I have all the children?",
		"Toads, sheep, little brothers: that's mages. Next question.",
		"No toads. Ask a mage. Say I sent you.",
	},
	["cls.warlock.muse.w35.folk.043"] = {
		"The very old aren't afraid of me. One of them patted my hand and said I looked thin. I've read of things with horns that unsettled me less.",
		"At ninety they've buried everyone who could have warned them about me. They take my arm on the stairs. They lean.",
		"Too thin, said the old woman, and gave me a bun.",
	},
	["cls.warlock.muse.w35.folk.044"] = {
		"Old women call me dear. I know of no counterspell.",
		"Dear, she called me. Dear! And I said yes, ma'am.",
		"Scolded about my scarf. I apologized.",
	},
	["cls.warlock.muse.w35.folk.045"] = {
		"Old people leave a sentence half finished and trust you with the rest. I spend my days closing gaps in the wording. With them I let the gap stand.",
		"He forgot the end of the story and looked at me to see if I minded. An unfinished thing, and no harm in it. I hadn't known they came like that.",
	},
	["cls.warlock.muse.w35.folk.046"] = {
		"goes through some old man's long story in silence, and smiles at the place where he always laughed first.",
		"retells an old woman's tale with lips alone, down to the pause for effect, and gives the pause its full length.",
	},
	["cls.warlock.muse.w35.folk.047"] = {
		"I don't mind the ones who ask me how. I watch the ones who ask how soon.",
		"How does it work? A fine question. How quickly does it work? I put the books away.",
		"How is curiosity. How soon is trouble.",
	},
	["cls.warlock.muse.w35.folk.048"] = {
		"That's three questions about my work. From the fourth on, I answer with a reading list.",
		"You're curious. Good. How's your patience with dead grammar?",
		"Ask less. Read more. Then ask worse.",
	},
	["cls.warlock.muse.w35.folk.049"] = {
		"You want to study this? Copy one sentence two hundred times with no mistake. Then tell me what it asked of you.",
		"Whoever wants lessons gets a page to copy. Most bring it back unfinished, looking healthier.",
	},
	["cls.warlock.muse.w35.folk.050"] = {
		"The eager ones ask me everything except whether I'd choose it a second time. I keep an answer ready. It changes.",
		"Nobody who wants to learn this ever asks if I'm happy. I'd need a moment. I'd like to be asked, though.",
	},
	["cls.warlock.muse.w35.folk.051"] = {
		"explains something to an invisible student with both hands, reaches the delicate part, and folds the hands away.",
		"starts a lesson for nobody, gets as far as the second step, and changes it into a recipe for soup.",
	},
	["cls.warlock.muse.w35.folk.052"] = {
		"Someone held my bag while I found the other sleeve. Nothing was wanted for it. I've been over it several times.",
		"A stranger picked up what I'd dropped, handed it back and left. No name, no hint, no second visit. I hardly knew what to do with it.",
		"A kindness with no second page. I keep looking for it.",
	},
	["cls.warlock.muse.w35.folk.053"] = {
		"A carter asked if I was comfortable. I've answers ready for forty insults, and I had nothing for that.",
		"Insult me and I'm eloquent. Offer me a cushion and I stammer.",
		"A cushion? For me? Are you certain?",
	},
	["cls.warlock.muse.w35.folk.054"] = {
		"says thank you to nobody, alters the tone, says it once more, and this time it sounds almost used to itself.",
		"practices accepting a kindness: hand out, hand back, hand out, and a smile that arrives late.",
	},
	["cls.warlock.muse.w35.folk.055"] = {
		"Send for me before it's desperate. Desperate people make such terrible tea.",
		"Call me early, for once. I'll bring biscuits.",
	},
	["cls.warlock.muse.w35.folk.056"] = {
		"Once the danger's past, they remember my cloak before I do. They hold it out for me, very kindly, near the door.",
		"First comes the thanks, then the silence, then somebody asks if I've far to go. I've learned to answer yes.",
	},
	["cls.warlock.muse.w35.folk.057"] = {
		"unfolds an invitation that isn't there, reads it with every sign of pleasure, and puts it back in a pocket.",
		"accepts an imaginary invitation with a gracious wave, then politely asks who else is coming.",
	},
	["cls.warlock.muse.w35.folk.058"] = {
		"I don't lend books to other warlocks, and I don't borrow theirs. That's how friendships survive in this trade.",
		"Lend a warlock your purse, if you like. Never your book.",
	},
	["cls.warlock.muse.w35.folk.059"] = {
		"Never share a cart with another warlock. The driver hands over one receipt, and neither of you will touch it first.",
		"Two warlocks, one bill at the inn. They were still reading it when I left.",
		"Two warlocks, one receipt. Bring a book.",
	},
	["cls.warlock.muse.w35.folk.060"] = {
		"greets a colleague who isn't there: a short bow, no hand offered, and both sleeves turned out to show them empty.",
		"performs the greeting of two warlocks, playing both, and neither seems to trust the other.",
	},
	["cls.warlock.muse.w35.gossip.001"] = {
		"Some priests know more about shadow than they let on at supper. I can tell which: they change the subject as neatly as I do.",
		"There's a kind of priest who never asks about my work, and does it very carefully. I pass the bread and don't ask about his.",
	},
	["cls.warlock.muse.w35.gossip.002"] = {
		"Black hides the stains, says every tailor. So does brown. Nobody ever offers a warlock brown.",
		"I asked for a yellow lining. The tailor laughed. I hadn't joked.",
		"Why does everyone assume black?",
	},
	["cls.warlock.muse.w35.gossip.003"] = {
		"A little girl asked if I'm the wicked one in the story. I asked which story. She went off to check.",
		"Are you the wicked one, they ask me, the small ones. I always say it depends how it ends. They accept that. Grown people never do.",
	},
	["cls.warlock.muse.w35.gossip.004"] = {
		"Flatterers begin with my eyes. Amateurs. Anything truly dangerous begins by praising your handwriting.",
		"What lovely eyes, says the flatterer, and I relax. The day one of them admires my footnotes, I'll leave by the back.",
		"Beware whoever praises your footnotes.",
	},
	["cls.warlock.muse.w35.gossip.005"] = {
		"He called me the finest warlock he'd ever met. I asked how many he'd met. He was very honest about it.",
		"The greatest of my trade, he said. Out of one, it turned out. Still, first place.",
		"Best of one. I'll have it framed.",
	},
	["cls.warlock.muse.w35.gossip.006"] = {
		"repeats a compliment in an undertone, taking out one word each time, until all that's left is hello.",
		"weighs a flattering phrase on the tongue, strikes the adjectives, and finds a request for money underneath.",
	},
	["cls.warlock.muse.w35.gossip.007"] = {
		"According to rumor I own eleven black cats and a house without a door. I'd have liked the cats.",
		"Rumor has given me a mansion, a limp and a tragic marriage. I've asked around about the mansion. Nothing.",
		"Eleven cats. If only.",
	},
	["cls.warlock.muse.w35.gossip.008"] = {
		"Country folk spit over the left shoulder when a warlock goes by. The left, please. Some of them have terrible aim.",
		"Spit if you must, but check where I stand.",
	},
	["cls.warlock.muse.w35.gossip.009"] = {
		"Salt on the doorstep, a rowan twig, a horseshoe, all against the likes of me. It wouldn't work. I go round anyway. Someone took the trouble.",
		"They hang garlands to keep warlocks out. Nicely made, some of them. I always pretend it's working.",
		"The charm on the door is useless. I keep out regardless.",
	},
	["cls.warlock.muse.w35.gossip.010"] = {
		"Leave a rumor alone for three inns and it comes back married, with a burned mill. I always ask about the wedding.",
		"I burned down a mill, I'm told. And got married there. Before or after?",
	},
	["cls.warlock.muse.w35.gossip.011"] = {
		"Never lend a warlock a needle, the seamstresses say. Quite right. I lose them.",
		"About those needles: I do mean to return them.",
	},
	["cls.warlock.muse.w35.gossip.012"] = {
		"makes the sign peasants make against warlocks, gets it wrong, and corrects the thumb.",
		"wards {g:himself|herself} off, politely, with a country gesture. Nothing happens.",
	},
	["cls.warlock.muse.w35.gossip.013"] = {
		"mutters the latest rumor about {g:himself|herself}, corrects a date in it, and seems content with the rest.",
		"recites some gossip in the voice of whoever spread it, and adds one small improvement.",
	},
	["cls.warlock.muse.w35.gossip.014"] = {
		"They send for me when the well smells wrong and the priest has shrugged. Never for the wedding. I'm told there was cake.",
		"Trouble has my address by heart. Parties keep losing it.",
		"Sent for in a panic, forgotten for the cake.",
	},
	["cls.warlock.muse.w35.gossip.015"] = {
		"At any gathering they seat me in the draft, next to the tax collector. He's excellent company, as it happens. Nobody has ever told him so either.",
		"My place at feasts: far end, between the tax collector and somebody's deaf uncle. I've never had a dull one.",
	},
	["cls.warlock.muse.w35.gossip.016"] = {
		"Two warlocks meet. Each asks after the other's health, and each remembers exactly how the question was put.",
		"Talking shop with another warlock takes ages. Neither will be the one to finish a sentence.",
	},
	["cls.warlock.muse.w35.gossip.017"] = {
		"Some warlocks wear skulls: shoulders, belt, hat. The ones who worry me wear a pleasant smile and carry spare ink.",
		"The more skulls on the robe, the more trouble with the spelling. I've yet to see it fail.",
		"Nine skulls on one robe. Who does the washing?",
	},
	["cls.warlock.muse.w35.guest.001"] = {
		"Compliment a demon's horns first. Always.",
		"A demon with no horns? Praise the voice. No voice either? Say the hall looks grander with it inside.",
		"With a demon: two compliments, then business. At three it wonders what you broke.",
	},
	["cls.warlock.muse.w35.guest.002"] = {
		"tries out three compliments fit for a demon, strikes 'majestic' as excessive, and settles on 'punctual'.",
		"rehearses a courteous remark about somebody's wings, and has some trouble keeping a straight face.",
	},
	["cls.warlock.muse.w35.guest.003"] = {
		"Where does a demon sit? One place higher than the last demon who sat there.",
		"Never seat two demons. Let them both stand and both complain.",
		"Three demons? Use a round table. They'll still find the head of it.",
	},
	["cls.warlock.muse.w35.guest.004"] = {
		"ranks {g:his|her} own fingers in order of importance, the way a demon would, and the thumb takes it badly.",
		"makes way for somebody who isn't there, then makes way once more, a good deal lower, for whoever that somebody answers to.",
	},
	["cls.warlock.muse.w35.guest.005"] = {
		"'You there' offends a demon. 'O Mighty One' offends it more: it can hear you rolling your eyes.",
		"Address a demon by office, never by size.",
		"With demons: courteous, brief, and no adjectives. They collect adjectives.",
	},
	["cls.warlock.muse.w35.guest.006"] = {
		"recites at full gallop a greeting eleven titles long, and goes off the road at the ninth.",
		"bows slightly to the empty air, frowns, and does it over, two fingers lower.",
		"practices a form of address made almost entirely of consonants, and has to rub {g:his|her} jaw afterward.",
	},
	["cls.warlock.muse.w35.guest.007"] = {
		"How does one begin a letter to a demon? 'Dear' is untrue, 'Sir' is a guess, and 'To whom it may concern' always finds somebody.",
		"Never sign a letter to a demon 'Yours'.",
	},
	["cls.warlock.muse.w35.guest.008"] = {
		"Saying a demon's full style takes a quarter of an hour. Bring something to lean on.",
		"Some demons have forty titles, and not one of them tells you what it does all day.",
		"Skip one of a demon's titles and it starts over. From the top.",
	},
	["cls.warlock.muse.w35.guest.009"] = {
		"tries to say 'pardon' in a language of demons, finds no such word, and borrows one that means 'drafty'.",
		"attempts a polite request in a demon's tongue. It comes out as a siege.",
	},
	["cls.warlock.muse.w35.guest.010"] = {
		"Don't say 'later' to a demon. Scratch a candle and say 'when it burns down to here'.",
		"Candles, yes. Calendars make a demon laugh.",
	},
	["cls.warlock.muse.w35.guest.011"] = {
		"holds thumb and forefinger apart to show how long a demon's 'later' is, widens the gap, and runs short of arm.",
		"holds perfectly still, the way demons wait, and manages it until one foot starts tapping without permission.",
	},
	["cls.warlock.muse.w35.guest.012"] = {
		"says something short in a hissing language and snorts at it. It must lose a lot in translation.",
		"has a try at a demon's laugh: two notes down, one up, no joy in any of them.",
		"laughs the way a demon does: downward.",
	},
	["cls.warlock.muse.w35.guest.013"] = {
		"Never offer a demon a biscuit. It'll be ages working out what you meant.",
		"Hospitality alarms a demon. Use it like pepper.",
		"Feed a demon once and it drafts a reply.",
	},
	["cls.warlock.muse.w35.guest.014"] = {
		"breaks a loaf that isn't there, offers half to the empty air, and gives the empty air time to be suspicious.",
		"holds out an open palm, the way one offers a crumb to something that has never been offered a crumb.",
	},
	["cls.warlock.muse.w35.guest.015"] = {
		"No small talk about the weather with a demon. It wants to know who's responsible, and where they live.",
		"A demon takes drizzle personally.",
		"'Nice weather' is a report, to a demon. It waits for the rest.",
	},
	["cls.warlock.muse.w35.guest.016"] = {
		"wishes somebody a happy birthday in the harshest language there is. It sounds like a door being broken in.",
		"gets through one line of a birthday song in a demon's tongue, and lets the poor song rest.",
	},
	["cls.warlock.muse.w35.guest.017"] = {
		"You can't insult a demon with hatred. Try pardon.",
		"Tell a demon it's forgiven, then stand well back. It's the rudest thing you can say.",
		"Forgive a demon and it checks your sums.",
	},
	["cls.warlock.muse.w35.guest.018"] = {
		"Keep a demon busy. At what doesn't matter.",
		"Give a bored demon beans to sort by size. Then say you meant by color.",
	},
	["cls.warlock.muse.w35.guest.019"] = {
		"If a demon says nobody ever complained, ask how many could.",
		"'Safe', a demon tells you. Ask for whom.",
		"When a demon says 'as far as I know', find out how far it looked.",
	},
	["cls.warlock.muse.w35.guest.020"] = {
		"Talking like a demon is catching. Ask me how I am and I'll tell you something true that isn't the answer.",
		"Too much conversation with demons and you give up lying. You get worse: you get exact.",
	},
	["cls.warlock.muse.w35.guest.021"] = {
		"composes a sentence that is true in every word and tells nobody anything. A demon would frame it.",
		"says one short phrase over and over, leaning on a different word each time, until one of them creaks.",
		"murmurs 'technically', and then, more slowly, 'technically'.",
	},
	["cls.warlock.muse.w35.guest.022"] = {
		"How can you tell a demon is sulking? It says 'as you wish'.",
		"'As you wish', says the demon. Three words, and there goes your week.",
		"When a demon says it isn't angry, only disappointed, run.",
	},
	["cls.warlock.muse.w35.guest.023"] = {
		"folds {g:his|her} arms, turns a shoulder to the world and pushes out {g:his|her} lower lip: a fair likeness of a demon that has been told no.",
		"does an offended demon. Mostly nostrils.",
	},
	["cls.warlock.muse.w35.guest.024"] = {
		"Demons clap between the verses. They think the song has surrendered.",
		"Don't hand a demon a drum. That's all.",
		"Choirs, demons enjoy. So many people doing as they're told.",
	},
	["cls.warlock.muse.w35.guest.025"] = {
		"hums four notes that were never introduced to one another, as demons are said to like them, and winces.",
		"drums on {g:his|her} own forearm a rhythm with one beat to spare, and it limps round and round looking for a place to sit.",
	},
	["cls.warlock.muse.w35.guest.026"] = {
		"Say 'do your best' to a demon and it asks for the measurements.",
		"'More or less there' means nothing to a demon. Point.",
		"Never say 'surprise me' to a demon.",
	},
	["cls.warlock.muse.w35.guest.027"] = {
		"What do demons think of warlocks? What a cat thinks of a door, I suspect: useful, slow, and forever on the wrong side.",
		"To a demon I'm a short season with opinions.",
	},
	["cls.warlock.muse.w35.guest.028"] = {
		"Can demons tell warlocks apart? Easily. By the handwriting.",
		"Ask a demon about warlocks and it says, 'The loud ones or the brief ones?'",
		"A demon's praise for a warlock? 'Legible.'",
	},
	["cls.warlock.muse.w35.guest.029"] = {
		"Demons must compare notes about the people who call them. Who shouts, who stammers, who says please. I'd give good coin to read my line.",
		"Do demons do impressions of warlocks? I'd bet on it. All sleeves, and that deep voice.",
	},
	["cls.warlock.muse.w35.guest.030"] = {
		"plays a warlock as a demon might tell it: chin up, sleeves wide, voice from the bottom of a barrel. Then lowers the sleeves, a little quickly.",
		"strikes a commanding pose, holds it, and seems to hear, from very far off, a demon trying not to laugh.",
	},
	["cls.warlock.muse.w35.guest.031"] = {
		"If a demon asks what a cousin is, say 'a sort of witness' and change the subject.",
		"No 'why' with a demon. It has the time.",
		"Answer a demon one question about socks and you'll be at it till spring.",
	},
	["cls.warlock.muse.w35.guest.032"] = {
		"does up one button and undoes it, with the grave attention of a demon that has only ever read about buttons.",
		"waves good-bye to nobody, then studies the wave as a demon might, hunting for what it was meant to settle.",
	},
	["cls.warlock.muse.w35.guest.033"] = {
		"Never let a demon pick the curtains.",
		"Skulls, skulls, a brazier, more skulls. Ask a demon for a cushion and it thinks that's a prisoner.",
		"Cozy, to a demon? Chains, but matching.",
	},
	["cls.warlock.muse.w35.guest.034"] = {
		"Thank an imp once and regret it for weeks.",
		"An imp will insult your boots. Let it. Boots don't mind.",
		"Never bet with an imp. If you win, it argues. If it wins, it sings.",
	},
	["cls.warlock.muse.w35.guest.035"] = {
		"marks the height of an imp against {g:his|her} own knee, then adds two fingers for the sake of peace.",
		"runs through a list of grievances in an imp's quick, cracked voice, and is still going strong at number twelve.",
	},
	["cls.warlock.muse.w35.guest.036"] = {
		"Don't ask a voidwalker if it's had a bad day. It isn't aware of the other kind.",
		"Nobody cheers up a voidwalker. You join it.",
		"Good news? A voidwalker asks how long it lasts.",
	},
	["cls.warlock.muse.w35.guest.037"] = {
		"lowers {g:his|her} voice as far as it goes, says two gloomy words, and makes a very passable voidwalker.",
		"moves both arms slowly, as if through deep water, in the manner of a voidwalker that has been asked to hurry.",
	},
	["cls.warlock.muse.w35.guest.038"] = {
		"If you must lose an argument, lose it to a succubus. You'll be thanked for coming.",
		"Never play cards with a succubus. She lets you win, and then you have to wonder why.",
	},
	["cls.warlock.muse.w35.guest.039"] = {
		"inspects {g:his|her} cuffs, collar and nails, in that order, as a succubus would, and passes one out of three.",
		"straightens {g:his|her} collar to a standard that only a succubus would call sloppy.",
	},
	["cls.warlock.muse.w35.guest.040"] = {
		"Felhunters adore mages. Nobody has told the mages it's about lunch.",
		"If a felhunter likes you, check your rings.",
	},
	["cls.warlock.muse.w35.guest.041"] = {
		"pats the air at about the height of a felhunter's back, then checks that all five fingers came home.",
		"whistles low, as if for a hound, then seems to recall what sort of hound a felhunter is, and stops.",
	},
	["cls.warlock.muse.w35.heir.001"] = {
		"The Burning Legion practiced on a good many worlds before it reached this one. I study its habits the way a locksmith studies burglars.",
		"An enemy that large must have routines. I collect them.",
		"The Legion surely keeps notes on Azeroth. Mine on the Legion had better be tidier.",
	},
	["cls.warlock.muse.w35.heir.002"] = {
		"My spells were made to be aimed at this world. I'm holding them the other way round.",
		"A captured catapult throws both ways.",
		"The Legion made the spells. I only aim them.",
	},
	["cls.warlock.muse.w35.heir.003"] = {
		"Orcs, humans and night elves held the slope of Hyjal side by side, after doing their best to kill one another. The Legion has that effect on neighbors. I can't find another kind word for it.",
		"It took the end of the world to get so many peoples onto one mountain. I wonder what a smaller occasion might manage.",
	},
	["cls.warlock.muse.w35.heir.004"] = {
		"Look at how the Legion came to Azeroth, each time: somebody already here opened the way, and felt sure of a reward.",
		"The Legion knocks. Someone always answers.",
		"The histories blame the invader at length. The host gets half a line.",
	},
	["cls.warlock.muse.w35.heir.005"] = {
		"The shamans' spirits had fallen silent, and along came Gul'dan with something that answered. I've looked for the cleverness in it. There's hardly any. He chose his moment.",
		"Find people in their worst silence and offer to fill it: the Shadow Council had no better trick than that, and it was enough to ruin a world.",
		"Ruin usually starts out with a kind voice.",
	},
	["cls.warlock.muse.w35.heir.006"] = {
		"Orgrim Doomhammer broke the Shadow Council and let Gul'dan keep his head, because he might be useful. 'Useful' is the word I'd underline.",
		"Gul'dan talked his way out of an execution by promising to be useful. I prick up my ears whenever somebody says it of me.",
	},
	["cls.warlock.muse.w35.heir.007"] = {
		"At Queen Azshara's court they prepared for the Legion as one prepares for a guest of equal rank. I often wonder who was in charge of the flowers.",
		"Azshara's nobles expected to be thanked. It's the part of the tale I find easiest to believe.",
	},
	["cls.warlock.muse.w35.heir.008"] = {
		"Dalaran warned Kel'Thuzad about his studies. He was clever enough to assume the warning was meant for slower people.",
		"Tell a certain kind of scholar that a subject is closed and all he hears is that there's more of it. Dalaran found that out with Kel'Thuzad.",
	},
	["cls.warlock.muse.w35.heir.009"] = {
		"Give a town a few warlocks like the ones in the chronicles and it learns to put a lid on the well. I can't call that prejudice.",
		"I'd watch me.",
		"The ones who distrust me have read the same histories I have. It would be odd to hold their education against them.",
	},
	["cls.warlock.muse.w35.heir.010"] = {
		"You don't trust me? Good. With this craft it's the correct starting point.",
		"Keep your distrust, by all means. Just let it ask me a question now and then.",
		"You're wary of me? I'd worry if you weren't.",
	},
	["cls.warlock.muse.w35.heir.011"] = {
		"I've looked for the chapter where a warlock saves the harvest. The index goes straight from 'warlock' to 'warning.'",
		"If the craft had ever gone well, in all those chronicles, somebody would have mentioned it. Even in passing. Even by mistake.",
		"No chronicle ends with 'and then the warlock went home.'",
	},
	["cls.warlock.muse.w35.heir.012"] = {
		"lowers {g:his|her} gaze a moment, as one does on meeting a widow of the First War.",
		"moves half a step aside, making room for someone long dead who had every right to spit.",
	},
	["cls.warlock.muse.w35.heir.013"] = {
		"A carved skull, guaranteed harmless, sold by a man in very thick gloves. No.",
		"Cheap relic? Ask about the last shelf.",
		"Old, carved and warm? Put it back.",
	},
	["cls.warlock.muse.w35.heir.014"] = {
		"Gul'dan died, and his skull went on finding work. Felwood can tell you how that turned out, if you can get a tree there to speak.",
		"Most people stop doing harm when they're down to a skull. Gul'dan still had a forest to ruin.",
	},
	["cls.warlock.muse.w35.heir.015"] = {
		"Antique dealers call it 'unusual.' That's merchant talk for 'still awake.'",
		"One previous owner, sudden sale, no questions. I could write that label with my eyes shut.",
		"Never buy the amulet that fits.",
	},
	["cls.warlock.muse.w35.heir.016"] = {
		"Some things shouldn't go to a museum. Museums have visitors.",
		"Bury a bad relic? People dig. I'd say lose it, and then lose the map.",
		"Certain relics: don't sell, don't even describe.",
	},
	["cls.warlock.muse.w35.heir.017"] = {
		"weighs a closed fist, as though something old lay in it, something better left buried, and does not open it.",
		"opens an empty hand, studies it for a while, and seems satisfied with everything that isn't there.",
	},
	["cls.warlock.muse.w35.heir.018"] = {
		"Eleven leaves gone from a chronicle of the First War, sliced close to the binding. Whoever did it forgot the index, which still lists them one by one.",
		"A torn page leaves a stub. I read stubs.",
		"'See overleaf,' it says. There is no overleaf.",
	},
	["cls.warlock.muse.w35.heir.019"] = {
		"Kings burn their records. Clerks only misfile them. Anyone who wants the truth should be very kind to clerks.",
		"What my trade really did is written in the old bills: candles, buckets, a new floor, double wages for the mason.",
		"Lime, six sacks, no reason given. That's history.",
	},
	["cls.warlock.muse.w35.heir.020"] = {
		"Who took the page out: somebody ashamed, or somebody interested?",
		"A missing page is still somewhere. That's the part that bothers me.",
		"Torn pages have owners.",
	},
	["cls.warlock.muse.w35.heir.021"] = {
		"runs a thumb down the edge of a scrap of paper, feeling for where the other half was torn away.",
		"reads the half sentence on a scrap of paper and spends some time composing the rest of it, with visible concern.",
	},
	["cls.warlock.muse.w35.heir.022"] = {
		"A craft is handed down like a house, stains included. You can move the furniture. You can't tell visitors that nobody lived there.",
		"The grimoires left me their vocabulary. Their authors' excuses I sent back.",
	},
	["cls.warlock.muse.w35.heir.023"] = {
		"draws a line down a scrap of paper, heads one side 'inherited' and the other 'chosen,' and ends up writing the same word under both.",
		"begins a list of the faults that came with the craft, stops, and moves three of them to a list of {g:his|her} own.",
	},
	["cls.warlock.muse.w35.heir.024"] = {
		"The spells are old. The manners are mine.",
		"I never met the ones who started this craft. I'd have had some remarks.",
		"Somebody else's fire. My own bucket.",
	},
	["cls.warlock.muse.w35.heir.025"] = {
		"I have yet to see a ruin that was built by the doubtful.",
		"Big stones, wide stairs, no back way out: whoever built that was very sure of something.",
		"Doubt builds huts. The huts are still there.",
	},
	["cls.warlock.muse.w35.heir.026"] = {
		"draws a coastline on a scrap of paper, then a spiral in the middle of the sea, and writes beside it, very small: they were certain.",
		"winds a loose thread into a spiral on one palm, the way charts show the Maelstrom, and considers what used to stand there.",
	},
	["cls.warlock.muse.w35.heir.027"] = {
		"Show me a broken tower and I'll show you a plan with no second page.",
		"Certainty makes lovely arches.",
		"Nice columns. Did anyone argue with the architect?",
	},
	["cls.warlock.muse.w35.heir.028"] = {
		"takes a stub of chalk and writes a small question mark on the inside of one cuff, where only {g:he|she} will find it.",
		"says 'unless I'm mistaken' out loud, carefully, like a mason setting the stone that holds up all the rest.",
	},
	["cls.warlock.muse.w35.heir.029"] = {
		"The elders drank, and the cup went round as at any feast. That's what I can't put down: to the ones standing there, it must have looked like a celebration.",
		"Nobody makes a whole people swallow at once. They were thirsty for something, and a warlock noticed.",
	},
	["cls.warlock.muse.w35.heir.030"] = {
		"First the rage, then the long stupor behind the fences, when there was nothing left to burn. Warlocks lit that fire. An orc who studies the craft has to carry both ends of the tale.",
		"Grom Hellscream broke the blood curse with one blow and did not get up again. Warlocks had brought it. I do that sum often, and it never closes.",
	},
	["cls.warlock.muse.w35.heir.031"] = {
		"The shamans went back to the spirits with empty hands, and the spirits took them in. When an orc warlock passes their fires, the talk grows very courteous.",
		"Many of the old warlocks had been shamans first. I wonder how long they kept reaching for the spirits before they stopped.",
	},
	["cls.warlock.muse.w35.heir.032"] = {
		"begins to say Gul'dan's name and finishes it as a growl, which is how most orcs finish it.",
		"closes a broad fist, thinks of who once closed theirs around the same power, and opens it finger by finger.",
	},
	["cls.warlock.muse.w35.heir.033"] = {
		"The Lich King took a whole kingdom by the mind and never asked leave of anyone. Next to that, a demon's offer is almost courteous. It has to wait for a yes.",
		"I have already been somebody's instrument. It makes me a difficult customer.",
	},
	["cls.warlock.muse.w35.heir.034"] = {
		"You're worried the craft will be the death of me? You're late.",
		"Dying was the preface. I skipped ahead to the difficult chapters.",
		"I've read the last page already. It was short.",
	},
	["cls.warlock.muse.w35.heir.035"] = {
		"The priests of Lordaeron warned whole crowds against what I do. I may have been in the front row. It's one of the things that didn't come back with me.",
		"Lordaeron must have kept a list of people caught at this craft. I'd like to find it, and see whether I'm on it, and on which side of the desk.",
	},
	["cls.warlock.muse.w35.heir.036"] = {
		"recites a binding formula in an even, dusty voice, stops at the word for 'will,' and says that one more firmly than the rest.",
		"flexes a set of stiff dead fingers, one by one, with the quiet interest of an owner.",
	},
	["cls.warlock.muse.w35.heir.037"] = {
		"Medivh was human, brilliant and well loved, and he helped open the Dark Portal from this side. When someone tells me only orcs listened to demons, I mention Medivh.",
		"Human histories lay the Portal at the orcs' feet. Fair enough. But a portal has two sides, and the near one was human work.",
	},
	["cls.warlock.muse.w35.heir.038"] = {
		"touches {g:his|her} collar where others in Stormwind wear a token of the Light, finds only cloth, and straightens it.",
		"begins the small bow that humans make at the cathedral door, and turns it halfway down into the business of fixing a hem.",
	},
	["cls.warlock.muse.w35.heir.039"] = {
		"Gnomeregan was lost by clever folk curing one trouble with a larger one. Every gnome knows it. The warlocks among them ought to have it stitched inside their hats.",
		"Someone in Gnomeregan must have checked the sums and found them correct. So I check mine, and then I show them to somebody rude.",
	},
	["cls.warlock.muse.w35.heir.040"] = {
		"The orcs have Gul'dan to be ashamed of, the humans have Medivh. Gnomes have a folder marked 'various.' That makes me more uneasy than a villain would.",
		"Other peoples came to this craft by way of grief or hunger. Gnomes brought a measuring tape. I'm not certain it was the better reason.",
	},
	["cls.warlock.muse.w35.heir.041"] = {
		"Put a shaman, a druid and a warlock at one Horde fire. Two of them will talk about the land. The third will sit very still and try not to singe it.",
		"The Horde once followed its warlocks off a cliff. Now it seats them at the far end of the bench. The bench is generous, considering.",
	},
	["cls.warlock.muse.w35.heir.042"] = {
		"The Horde has already had one Gul'dan. It's entitled to ask me a few questions.",
		"Lok'tar? Gladly. From the back row, where everyone can see my hands.",
	},
	["cls.warlock.muse.w35.heir.043"] = {
		"The Alliance was first sworn against a Horde full of warlocks, and here I am on its rolls. Some clerk must have had a very interesting afternoon.",
		"Paladins and warlocks, under one lion. Somewhere there's a muster roll with both on a single page, and I'd like to thank alphabetical order for its tact.",
	},
	["cls.warlock.muse.w35.idle.001"] = {
		"Every kitchen drawer has one good spoon in it. The whole household knows which, and the subject never comes up.",
		"Wooden spoons remember garlic. Stir a custard with one and you'll hear all about it.",
	},
	["cls.warlock.muse.w35.idle.002"] = {
		"stirs an invisible pot, three turns to the right, and is very careful never to go back to the left.",
		"tastes something imaginary off the tip of a finger and plainly finds it short of salt.",
	},
	["cls.warlock.muse.w35.idle.003"] = {
		"Milk first or milk last? I've seen calmer arguments over a border.",
		"Tea. Hot, no sugar, and no conversation until half of it is gone.",
		"Whoever boils the leaves should drink it.",
	},
	["cls.warlock.muse.w35.idle.004"] = {
		"The chipped cup gets the good tea. The handsome ones sit waiting for visitors, and visitors always want wine.",
		"I like a cup with no handle. If it's too hot to hold, it's too hot to drink, and the matter is closed.",
		"Big cup. No lid. No questions.",
	},
	["cls.warlock.muse.w35.idle.005"] = {
		"I can sew a button on tight or I can sew it on straight. Pick one.",
		"It's a patch. It's supposed to show.",
		"Two buttons match. That'll do.",
	},
	["cls.warlock.muse.w35.idle.006"] = {
		"Weeds arrive uninvited, do well on insults, and have better names than the roses. I can't help taking their side.",
		"Pull a weed in a hurry and you get the leaf, while it keeps the root and the last word.",
		"I'm with the dandelions.",
	},
	["cls.warlock.muse.w35.idle.007"] = {
		"goes through the kitchen herbs in an undertone, in order, as gravely as a roll call after a battle.",
		"starts on a list of herbs, runs aground at marjoram, and goes back to the top.",
	},
	["cls.warlock.muse.w35.idle.008"] = {
		"I don't fish for the fish. I fish because nobody interrupts a person holding a rod.",
		"It was this big. No, this big. Fine: it was wet.",
		"No fish is also an answer.",
	},
	["cls.warlock.muse.w35.idle.009"] = {
		"casts an imaginary line, waits, and gives the imaginary fish plenty of time to reconsider.",
		"holds both hands apart, the size of a remarkable fish, then brings them honestly closer.",
	},
	["cls.warlock.muse.w35.idle.010"] = {
		"One more game. Nobody's that lucky three times. Well, four.",
		"Cards? Gladly. I lose cheerfully and I keep score.",
		"Best of seven, then. Best of nine.",
	},
	["cls.warlock.muse.w35.idle.011"] = {
		"shuffles a pack of cards that only {g:he|she} can see, and cuts it twice, for fairness.",
		"walks two fingers over an open palm like a game piece, stops short, and takes the move back.",
	},
	["cls.warlock.muse.w35.idle.012"] = {
		"Nineteen verses, and she drowns in the second. What are the rest for?",
		"A bad song sung loudly is company. A good one sung loudly is a dispute.",
		"Fa la la means the poet had already gone home.",
	},
	["cls.warlock.muse.w35.idle.013"] = {
		"I sing flat. Always by the same amount, so I've come to think of it as an accent.",
		"This voice was made for short words said once. Put it on a melody and it looks for the way out.",
	},
	["cls.warlock.muse.w35.idle.014"] = {
		"mumbles the verse, mumbles the chorus, and comes in loud and clear on a single word: turnip.",
		"taps out a rhythm on {g:his|her} own ribs, loses it, and picks up another without apology.",
	},
	["cls.warlock.muse.w35.idle.015"] = {
		"Teeth, and never eats? A comb. A comb, and never tidy? A rooster. I can go on.",
		"The more you take from it, the bigger it gets. A hole. Everyone knows that one, and they kindly let me finish.",
		"Nobody ever guesses the third one.",
	},
	["cls.warlock.muse.w35.idle.016"] = {
		"I know one joke, about a goat and a bailiff. The goat wins. That's the joke.",
		"That was a joke. The pause was part of it.",
		"My jokes need explaining. I have the patience.",
	},
	["cls.warlock.muse.w35.idle.017"] = {
		"empties a pocket into one palm: a cork, a bent nail, half a hinge. It all goes back, the hinge last, with respect.",
		"holds a cork up to one eye, finds no fault with it, and pockets it.",
	},
	["cls.warlock.muse.w35.idle.018"] = {
		"Rubbish isn't sorted. This is sorted. So it's a collection.",
		"I keep string by length. The last bundle is labeled 'too short'.",
		"Don't tidy it! It's in order. It's in an order.",
	},
	["cls.warlock.muse.w35.idle.019"] = {
		"Three coppers for a cabbage? Does it sing?",
		"Lovely pears on top. Now show me the ones underneath.",
		"Taste it first, for free? No. That's how it starts.",
	},
	["cls.warlock.muse.w35.idle.020"] = {
		"A hundred coppers make one silver. It takes about thirty to ruin the hang of a pocket.",
		"Copper does all the work and silver gets all the respect. I try to spend them in order of merit.",
	},
	["cls.warlock.muse.w35.idle.021"] = {
		"Keep the change. No, wait. How much is it?",
		"I'd lend it to you, but then there'd be two people thinking about it.",
		"Flip a coin? Let me see both sides first.",
	},
	["cls.warlock.muse.w35.idle.022"] = {
		"stacks coppers on one palm, five, six, seven, and stops moving altogether.",
		"finds a copper in the wrong pocket and looks more suspicious than pleased.",
	},
	["cls.warlock.muse.w35.idle.023"] = {
		"I write long letters and send only the middle.",
		"Bad news in the first line, please. I can't enjoy the part about the hens with it creeping up behind.",
		"A letter that opens with 'dearest' wants something.",
	},
	["cls.warlock.muse.w35.idle.024"] = {
		"composes a letter without paper, gets as far as the greeting, and looks worn out already.",
		"smooths out a scrap of paper to write on, and finds it full on both sides.",
	},
	["cls.warlock.muse.w35.idle.025"] = {
		"I never trust a chair that looks comfortable from across the room.",
		"A good chair beats good advice.",
		"Cushions first. Philosophy after.",
	},
	["cls.warlock.muse.w35.idle.026"] = {
		"I'd like an armchair one day. A vast ugly one, with a dip in the middle that fits nobody else.",
		"Other people picture a palace. I picture a footstool, and no reason to get up from it.",
	},
	["cls.warlock.muse.w35.idle.027"] = {
		"Toads are underrated. They sit, they listen, they never repeat a thing.",
		"The trouble with geese is that they mean it.",
		"Ducks I don't believe. Nobody's that pleased.",
	},
	["cls.warlock.muse.w35.idle.028"] = {
		"The best presents are a little wrong: gloves a size too big, the tea you never drink. It means somebody guessed.",
		"Never give a mirror or a goat. One tells the truth, the other eats the wrapping.",
	},
	["cls.warlock.muse.w35.idle.029"] = {
		"ties a bit of string in a bow, frowns at it, and does it over, plainer.",
		"smooths a crumpled scrap of paper flat against one sleeve, in case it might still wrap something.",
	},
	["cls.warlock.muse.w35.idle.030"] = {
		"I've run out of thoughts and started on the leftovers. Did turnips have to be that color?",
		"An itch, a crumb, an idea about eels. That's all the news from in here.",
		"Eleven. I don't know what. Just eleven.",
	},
	["cls.warlock.muse.w35.idle.031"] = {
		"combs a frayed edge of cloth straight, thread by thread, gets to the end, and musses it to start over.",
		"invents a game for two thumbs, with no clear rules, and loses.",
	},
	["cls.warlock.muse.w35.idle.032"] = {
		"One day I'll keep bees. I say it every so often, and the bees, wherever they are, manage without me.",
		"I'm going to learn to dance. Not soon. It's on the list after the bees.",
		"Great plans: whistle properly, own a ladder.",
	},
	["cls.warlock.muse.w35.idle.033"] = {
		"Plum, apricot, quince. In that order, and I won't be taking questions.",
		"People put the empty jam jar back on the shelf, and then they call me the wicked one.",
		"Strawberry. How brave.",
	},
	["cls.warlock.muse.w35.idle.034"] = {
		"One swears the fence has moved, the other swears it hasn't. Ask the fence. It's the only sober one.",
		"Never settle a quarrel between neighbors. They'll make peace, and then they'll both come for you.",
	},
	["cls.warlock.muse.w35.idle.035"] = {
		"Yes, the weather. There's always some.",
		"Skip the weather. Go straight to the complaining.",
		"Lovely. Damp. Whatever you like.",
	},
	["cls.warlock.muse.w35.idle.036"] = {
		"tugs one sleeve down to match the other, then the other to match the first, until both are too long.",
		"licks a thumb, rubs at a spot, and ends up with a larger, paler spot.",
	},
	["cls.warlock.muse.w35.idle.037"] = {
		"ties a knot in a length of string, admires it, and then can't for the life of {g:him|her} undo it.",
		"lays two bits of string side by side, and plainly takes the part of the shorter.",
	},
	["cls.warlock.muse.w35.idle.038"] = {
		"whistles three sour notes, winces, and tries to pass the wince off as the fourth.",
		"keeps time to a tune no one else can hear, always slightly late.",
	},
	["cls.warlock.muse.w35.ink.001"] = {
		"When two lines end on the same word, a tired copyist jumps from one to the other. I keep wondering what the line between them said, and whether it was the one about closing the circle.",
		"Which line did the copyist skip? There's always one.",
	},
	["cls.warlock.muse.w35.ink.002"] = {
		"A copyist once wrote 'seat' for 'seal'. The next four drew a chair in the circle.",
		"One slip of the quill, and 'salt' became 'malt'. Some scholars still swear by the beer.",
	},
	["cls.warlock.muse.w35.ink.003"] = {
		"Three copies agree, word for word and mistake for mistake. That's one witness wearing three coats.",
		"I trust copies that quarrel a little. Perfect agreement means nobody was reading.",
		"Two copies, two endings. At last, a conversation.",
	},
	["cls.warlock.muse.w35.ink.004"] = {
		"Somebody copied the worst books there are at so much a line, worrying about the rent. I'd have liked to meet that person.",
		"At the foot of a dreadful treatise, a note from the copyist: my back aches, and I paid for the ink myself.",
	},
	["cls.warlock.muse.w35.ink.005"] = {
		"copies a short word three times along the edge of a scrap of paper, then crosses out the two that look too pleased with themselves.",
		"compares two scraps of paper letter by letter and puts a tiny cross beside one vowel.",
		"copies out a word slowly, as if it might object.",
	},
	["cls.warlock.muse.w35.ink.006"] = {
		"Oak galls, iron, a little gum. Most of the terrible things ever written began as a lump on a tree.",
		"Good ink goes on pale and blackens while you're doubting it.",
		"My recipe for ink: soot and stubbornness.",
	},
	["cls.warlock.muse.w35.ink.007"] = {
		"Red ink for what must be said, black for what must be done. Mine always comes out brown.",
		"Red ink is for headings and regrets.",
	},
	["cls.warlock.muse.w35.ink.008"] = {
		"inspects an ink-black thumb, licks it, and makes a face that suggests {g:he|she} knows the recipe.",
		"rubs one ink stain into two.",
	},
	["cls.warlock.muse.w35.ink.009"] = {
		"A long treatise takes a whole flock in parchment. I think of the sheep whenever the author repeats himself.",
		"A calf gave its hide so that some fool could write 'as I have said before'.",
	},
	["cls.warlock.muse.w35.ink.010"] = {
		"Tilt a scraped parchment and the first text rises under the second. Beneath a grim old rite I once found a recipe for cake. I copied out the cake.",
		"Every scraped page is a quarrel between two owners. I try to hear the one who lost.",
	},
	["cls.warlock.muse.w35.ink.011"] = {
		"Bookbinders make their glue from hooves. Worms come for the glue and stay for the philosophy.",
		"A worm had eaten straight through four volumes of theory. It's the only reader I know of who finished them.",
		"Bookworms: small, silent, better read than I am.",
	},
	["cls.warlock.muse.w35.ink.012"] = {
		"Everyone asks if the cover is human skin. It's calf. It's nearly always calf.",
		"The clasp is there because parchment swells. Nothing is trying to get out. Sorry to disappoint you.",
	},
	["cls.warlock.muse.w35.ink.013"] = {
		"runs a thumb along a seam of {g:his|her} sleeve, the way a binder tests a spine, and seems to find it sound.",
		"presses two fingers together and peels them apart, checking for glue that dried long ago.",
	},
	["cls.warlock.muse.w35.ink.014"] = {
		"What I write can be stolen. What I remember can get muddled. So I write it down wrong and memorize the mistake.",
		"There's one false line on every page of my notes. The trouble begins when I'm tired.",
		"Let them steal my notes. I pity them.",
	},
	["cls.warlock.muse.w35.ink.015"] = {
		"consults the inside of {g:his|her} cuff, where something has been written very small.",
		"pushes back a sleeve, reads a word inked on the lining, and lets the cloth fall.",
	},
	["cls.warlock.muse.w35.ink.016"] = {
		"Every diagram has a corner where the artist got bored. That's the corner I measure.",
		"The figure has seven points and the text says six. I suspect the artist just liked seven.",
		"'Not to scale.' Now you tell me.",
	},
	["cls.warlock.muse.w35.ink.017"] = {
		"Which way is up? It's the first question to ask of a diagram. For some it was also the last.",
		"No mark for 'up'? Close the book.",
		"It's upside down. No. Yes. No.",
	},
	["cls.warlock.muse.w35.ink.018"] = {
		"turns a scrap of paper a quarter round, then another quarter, then gives up and turns {g:his|her} head.",
		"holds a folded scrap before one eye and tries to line up two creases that won't meet.",
		"turns a scrap of paper upside down. Much better.",
	},
	["cls.warlock.muse.w35.ink.019"] = {
		"The illustrator had never seen a demon. He drew a cow with grievances.",
		"In the old plates the demons are always smiling. Whoever engraved those had met at least one.",
	},
	["cls.warlock.muse.w35.ink.020"] = {
		"Forgers stain a page evenly. Real age has its favorites: the corners, and the good recipe.",
		"Tea. The great age of that manuscript was tea.",
		"Ancient? The ink still smells.",
	},
	["cls.warlock.muse.w35.ink.021"] = {
		"Suppose a forged rite works. Is it still a forgery? I've burned more candles over that than over all the true ones.",
		"A false rite that works: I'd pay to watch the librarians decide where to put it.",
	},
	["cls.warlock.muse.w35.ink.022"] = {
		"sniffs the corner of a folded paper, then the fold itself, and seems persuaded by neither.",
		"bends a scrap of paper close to one ear and listens to it crackle.",
	},
	["cls.warlock.muse.w35.ink.023"] = {
		"You can see where the writer began to be afraid: the letters lean, and the spaces between them close up.",
		"Halfway down the page the handwriting changes. Nobody says why. I always look for a date.",
	},
	["cls.warlock.muse.w35.ink.024"] = {
		"My handwriting is a lock. Unfortunately I've lost the key as well.",
		"My own note says 'nine drops'. Or possibly 'mind the cat'.",
	},
	["cls.warlock.muse.w35.ink.025"] = {
		"writes one letter on {g:his|her} palm with a fingertip, closes the hand over it, and seems content.",
		"stretches a cramped writing hand, finger after finger, the smallest last.",
	},
	["cls.warlock.muse.w35.ink.026"] = {
		"wets the tip of a pencil stub, writes half a word, and looks around for the other half.",
		"goes through every pocket for something to write on, finds it, and has by then lost the sentence.",
		"chews the end of a pencil stub and gets a splinter for it.",
	},
	["cls.warlock.muse.w35.ink.027"] = {
		"rubs the bridge of {g:his|her} nose, where small letters leave their mark in the end.",
		"covers one eye, then the other, and seems to find the two in disagreement.",
	},
	["cls.warlock.muse.w35.ink.028"] = {
		"Old books smell of almonds, mice and other people's certainty.",
		"Mold I can respect. A grimoire that smells of roses has something to hide.",
	},
	["cls.warlock.muse.w35.ink.029"] = {
		"I can tell a swamp book from a mountain book by the smell. It's a gift that empties benches.",
		"Smell it before you open it. I mean it.",
	},
	["cls.warlock.muse.w35.page.001"] = {
		"The tongue of demons has eleven ways to say 'mine'. To say 'sorry' it borrows a word, and gives it back.",
		"Eleven forms of 'mine', none of 'perhaps'. Grammar tells you a good deal about its owners.",
		"A tongue with no word for 'gift'. Read on with care.",
	},
	["cls.warlock.muse.w35.page.002"] = {
		"In the old tongue 'to bind' is a regular verb. 'To release' is irregular in every tense. I've stopped blaming chance.",
		"The verbs worth knowing are all irregular.",
		"Beware the easy verb.",
	},
	["cls.warlock.muse.w35.page.003"] = {
		"There's a dead script that puts the pause mark first, so you know where you'll stop before you begin. I wish every language were that considerate.",
		"Half my safety is punctuation.",
		"Where does the pause go? Careers have ended there.",
	},
	["cls.warlock.muse.w35.page.004"] = {
		"The dangerous word is the pronoun. 'Bring it to him.' Bring what? To whom? People have vanished into smaller gaps than that.",
		"Never summon with a pronoun.",
		"'Him'? Which him? Names, please.",
	},
	["cls.warlock.muse.w35.page.005"] = {
		"says 'thank you' in a language dead for ages, with care, as if somebody might still be pleased.",
		"tries a hard old consonant twice, winces, and dabs a corner of {g:his|her} mouth with a sleeve.",
	},
	["cls.warlock.muse.w35.page.006"] = {
		"In the margin of a treatise someone wrote 'No.' Below, in a second hand: 'Yes.' Below that there's a burn, and the discussion ends.",
		"The finest argument I've read was in a margin. It stopped halfway through a word.",
	},
	["cls.warlock.muse.w35.page.007"] = {
		"I read the margins first. The author wanted to impress me. The reader wanted to get out of it alive.",
		"Skip the author. Read whoever was arguing with him.",
	},
	["cls.warlock.muse.w35.page.008"] = {
		"Careful readers used to draw a small pointing hand beside the passages that mattered. I've seen one that pointed, with great conviction, at nothing.",
		"Somebody drew a tiny hand in the margin, pointing off the page. I did turn and look. I'm not proud of it.",
	},
	["cls.warlock.muse.w35.page.009"] = {
		"'Onions, thread, see about the roof.' Someone wrote that beside a chapter on binding spirits. I trust that chapter more than any other.",
		"Beside the nastiest rite in the book, someone had worked out the cost of a wedding. I hope it was a good one.",
		"Crumbs in chapter nine. Even the terrible have lunch.",
	},
	["cls.warlock.muse.w35.page.010"] = {
		"writes 'no' very small on the edge of a scrap of paper, considers it, and underlines it.",
		"adds a question mark to an old note, then a second one, slightly larger.",
	},
	["cls.warlock.muse.w35.page.011"] = {
		"How do you shelve a book on binding demons? Under Law, if the librarian is clever. Under Cookery, if he's frightened.",
		"Honest catalogs say 'misplaced'. The word covers theft, fire and embarrassment.",
		"I found it under 'Gardening'. Fear, or a sense of humor.",
	},
	["cls.warlock.muse.w35.page.012"] = {
		"In most catalogs my subject is filed under 'Various, do not lend'.",
		"They shelve my field between poisons and beekeeping. The beekeepers complained.",
	},
	["cls.warlock.muse.w35.page.013"] = {
		"Some libraries chain their books to the shelf. I always look for the chain with nothing on it. That was the one worth the journey.",
		"A gap on a shelf, dust to the left and right of it. Four fingers of clean wood can tell you everything.",
	},
	["cls.warlock.muse.w35.page.014"] = {
		"arranges three scraps of paper by size, then by importance, then hides the third in a pocket.",
		"squares the edges of a few folded notes with both thumbs, twice, though they were square the first time.",
	},
	["cls.warlock.muse.w35.page.015"] = {
		"Scholars say: build a house in your mind and put a word in every room. Mine is drafty, and I can never find the pantry.",
		"I keep the long formulas in an imaginary cupboard. Somebody has been moving the jars.",
		"My memory is a house with one room too many.",
	},
	["cls.warlock.muse.w35.page.016"] = {
		"Fourteen syllables, and I remember them by a nursery rhyme about a goose. No, you may not hear it.",
		"My whole method is a rhyme about a goose. It has never failed me, and it has never helped my reputation.",
	},
	["cls.warlock.muse.w35.page.017"] = {
		"murmurs a list with closed eyes, sticks at one word, and tries to guess it from the one that follows.",
		"taps out a rhythm on one thigh and speaks only the stressed syllables.",
	},
	["cls.warlock.muse.w35.page.018"] = {
		"Never read an unknown page aloud. Not even the title. Least of all the title.",
		"'Read it out loud,' they tell me. They've never met a book that listens.",
		"Mouth shut, eyes open. That's reading.",
	},
	["cls.warlock.muse.w35.page.019"] = {
		"My lips stay pressed tight when I read. It looks like disapproval. It's caution, with a little disapproval.",
		"Silent reading was invented by someone in my trade. I can't prove it.",
	},
	["cls.warlock.muse.w35.page.020"] = {
		"Inn signs, labels, gravestones: before I say them aloud I make sure there are no verbs.",
		"Out of habit I even read a list of soups in silence. Then I have to point.",
	},
	["cls.warlock.muse.w35.page.021"] = {
		"sounds out half a word and, after some thought, keeps the other half to {g:himself|herself}.",
		"shapes a word without voice, slowly, the way one carries a full cup.",
		"mouths a long word and leaves out the middle, on purpose.",
	},
	["cls.warlock.muse.w35.page.022"] = {
		"In one dead tongue, 'guest' and 'prey' are the same word. The translator was an optimist.",
		"The translation says 'a warm welcome'. The original only says 'warm'.",
		"'Dear guest'? Check the original.",
	},
	["cls.warlock.muse.w35.page.023"] = {
		"'For seven days' or 'on the seventh day'? It hangs on one small ending. Two scholars gave two answers, and only one of them went on to a second edition.",
		"Numbers first, when I translate. The author may have had more fingers than I do.",
	},
	["cls.warlock.muse.w35.page.024"] = {
		"I spent a week on a terrible prophecy. It was a laundry list. The sheets shall indeed be counted.",
		"My finest translation turned out to be a receipt for nine buckets.",
		"Doom, doom, doom, I translated. It was a drum.",
	},
	["cls.warlock.muse.w35.page.025"] = {
		"mutters the same sentence in two languages and frowns, as if only one of them had been honest.",
		"says a word, shakes {g:his|her} head, says its cousin, and shakes it rather less.",
	},
	["cls.warlock.muse.w35.page.026"] = {
		"In one old tongue the word for 'banish' also means 'to lend'. I try not to think about that in the middle of the sentence.",
		"One wrong ending, and 'banish' turns into 'postpone'.",
	},
	["cls.warlock.muse.w35.page.027"] = {
		"Nothing sharpens the mind like an enemy with good footnotes.",
		"Better a rival who cites his sources than a friend who agrees with me.",
	},
	["cls.warlock.muse.w35.page.028"] = {
		"Mages have read all about what I do. One can also read about swimming.",
		"A mage once corrected my pronunciation. He was right, and standing much too close to say so.",
	},
	["cls.warlock.muse.w35.page.029"] = {
		"I found a mistake in a famous scholar's circle, on page ninety. I've been almost fond of him ever since.",
		"The great man got a plural wrong. Lovely.",
	},
	["cls.warlock.muse.w35.page.030"] = {
		"argues in an undertone with an absent opponent, loses a point, and wins it back with one raised finger.",
		"mouths a crushing reply to some scholar who isn't there to be crushed.",
	},
	["cls.warlock.muse.w35.page.031"] = {
		"'And what would you want that one for?' Some librarians can fit a whole trial into a question.",
		"Ask for volume three and they stare at you. Ask for volume one, then go back twice.",
	},
	["cls.warlock.muse.w35.page.032"] = {
		"'It's being repaired,' they say, whenever I ask for that book. By now it must be in better health than the binder.",
		"While they refuse me politely, I copy the titles off the spines.",
	},
	["cls.warlock.muse.w35.page.033"] = {
		"On a list of forbidden books I found eleven I'd never heard of. Very helpful of them.",
		"The best catalog? A list of banned books.",
		"Forbidden? Thank you for the title.",
	},
	["cls.warlock.muse.w35.page.034"] = {
		"The keeper wouldn't let me see the book, and her hands were shaking. I didn't insist. Someone has to stand in front of those shelves.",
		"If I kept a library, would I let in someone like me? Clean hands, and a chair where I could watch.",
	},
	["cls.warlock.muse.w35.page.035"] = {
		"practices a harmless expression, the sort librarians trust, and can't hold it to the end.",
		"wipes both palms on {g:his|her} robe, front and back, like a reader about to be inspected.",
	},
	["cls.warlock.muse.w35.page.036"] = {
		"An index is where a book confesses. 'Accidents: see Procedure.'",
		"'Errors: see Results.' I closed that one and went out for some air.",
		"I read indexes for pleasure. There, I said it.",
	},
	["cls.warlock.muse.w35.page.037"] = {
		"No index? Then the author has secrets.",
		"Nine hundred pages without an index is a dare, and slightly an insult.",
	},
	["cls.warlock.muse.w35.page.038"] = {
		"Four days on a single line, and then it opened like a hand. I laughed out loud among strangers and couldn't explain it to one of them.",
		"When a dead sentence makes sense at last, someone long gone has just spoken to me. I always want to answer.",
		"Oh. It was the verb. It was the verb all along.",
	},
	["cls.warlock.muse.w35.page.039"] = {
		"Ask me about the dative. Please. Nobody ever does.",
		"I could explain the old vowels to you in an hour. Where are you going?",
	},
	["cls.warlock.muse.w35.page.040"] = {
		"goes still, says 'a noun, it's a noun' to the world at large, and grins.",
		"gives {g:his|her} own forehead a gentle slap and looks delighted about it.",
		"murmurs 'so that's the verb' and beams.",
	},
	["cls.warlock.muse.w35.page.041"] = {
		"They suppose I study for the power. Some days that's true. The rest of the time I only want to know how the sentence ends.",
		"If the power dried up, I'd keep the footnotes.",
	},
	["cls.warlock.muse.w35.page.042"] = {
		"The joy of understanding never looks at what it has understood. I wait for it to pass before I decide anything.",
		"First I solve it. Then I read it.",
		"Solved it. Oh. Oh, that's unpleasant.",
	},
	["cls.warlock.muse.w35.page.043"] = {
		"The missing page is always the one after 'and above all, never'.",
		"Removed neatly, close to the spine. Somebody wished me ignorant, or wished me safe. From here the two look alike.",
		"There's a page missing. There always is.",
	},
	["cls.warlock.muse.w35.page.044"] = {
		"I lend money, never books. Money comes back the same.",
		"You may borrow it. Sign here, and here, and write a few lines for the funeral.",
		"Borrow my cloak. The book stays.",
	},
	["cls.warlock.muse.w35.page.045"] = {
		"The oldest curse I know is one syllable long. The commentary on it runs to three volumes.",
		"Cursing is mostly spelling.",
		"One wrong letter, and you've blessed somebody.",
	},
	["cls.warlock.muse.w35.page.046"] = {
		"So many books, so many years, and the word I look up most often is 'however'.",
		"I went back to the first primer. It knew more than I remembered.",
	},
	["cls.warlock.muse.w35.page.047"] = {
		"I've corrected the standard text in forty places. It has yet to thank me.",
		"When the great treatise and I disagree, lately, I'm the one who's right.",
	},
	["cls.warlock.muse.w35.page.048"] = {
		"'One more page' has cost me more suppers than poverty ever did.",
		"I forgot to eat. The chapter was about famine.",
	},
	["cls.warlock.muse.w35.page.049"] = {
		"I check the line. I check the translation of the line. Then I look at my hands, which are trembling a little. They've read it too.",
		"The manual says 'simply'. I've gone over that word six times and nothing has become simple.",
	},
	["cls.warlock.muse.w35.page.050"] = {
		"I read the last page first. In my field the author's final sentence is informative, especially when it's short.",
		"Last page first. If the author still sounds cheerful, I go back and begin.",
	},
	["cls.warlock.muse.w35.plain.001"] = {
		"Burnt soup has a skin, a smell and a grudge. You can hide one of the three.",
		"Don't scrape the bottom of the pot. Whatever's stuck down there is best left unconsulted.",
		"Burnt? I prefer to say decided.",
	},
	["cls.warlock.muse.w35.plain.002"] = {
		"Cooks chat with their fire as if it were a cousin. I give it one task, a short one, and stand over it until it's finished.",
		"A low flame does what it's asked. A high one does as it pleases and leaves you the pan to scrub.",
	},
	["cls.warlock.muse.w35.plain.003"] = {
		"'A pinch.' 'A handful.' 'Until it's done.' Nobody who writes recipes has ever seen what a vague word can do.",
		"Salt to taste. Whose? Recipes are the most carelessly worded documents in the world.",
		"I'd like a recipe, just one, that says what happens if you stop halfway.",
	},
	["cls.warlock.muse.w35.plain.004"] = {
		"I time tea by reciting something I'd better not say aloud. It comes out strong, and nobody asks about the method.",
		"One short verse makes tea. One long verse makes leather. The trick is to choose the poet before the water.",
	},
	["cls.warlock.muse.w35.plain.005"] = {
		"My stitches are ugly, and there are far too many of them. I'd sooner be laughed at than find out where one was missing.",
		"I close a seam at the end, then go back and close the beginning. Tailors call it wasted thread. Tailors never needed a thing to stay shut.",
		"It's only an elbow, I know. No gaps all the same.",
	},
	["cls.warlock.muse.w35.plain.006"] = {
		"follows a seam all the way around with one thumb, and looks content only on arriving back at the first stitch.",
		"hunts high and low for a needle, and finds it at last in {g:his|her} own sleeve.",
	},
	["cls.warlock.muse.w35.plain.007"] = {
		"If I ever get a windowsill that stays in one place, I'll grow thyme on it. Thyme thrives on neglect, and I can offer plenty.",
		"One wooden box, three herbs, no ambitions. That's all the land I'd know how to govern.",
		"Thyme, sage, and something for the bees.",
	},
	["cls.warlock.muse.w35.plain.008"] = {
		"Mint goes in a pot. In a pot, I said. It negotiates.",
		"Give mint one corner, and then come and tell me whose garden it is.",
		"Basil dies just to spite you. Parsley never meant to come in the first place.",
	},
	["cls.warlock.muse.w35.plain.009"] = {
		"Some people talk to their plants. I gave it a fair try, and stopped when I caught myself waiting for the reply.",
		"Speaking kindly to a fern is harmless. Agreeing with a fern is where I'd draw the line.",
	},
	["cls.warlock.muse.w35.plain.010"] = {
		"A line, a hook, and something under the surface making up its mind. I know the feeling. Here, at least, the worst you lose is a worm.",
		"What I like in a float is that it keeps quiet for ages, then tells you everything in one word.",
	},
	["cls.warlock.muse.w35.plain.011"] = {
		"A trout sees a fat worm hanging in midwater, all for free, and asks no questions. I despair of trout.",
		"Crust, cheese rind, worm. Choosing bait is the one kind of flattery I practice with a clear conscience.",
		"Pike at least look as if they'd read the hook first.",
	},
	["cls.warlock.muse.w35.plain.012"] = {
		"Before any game I ask for the rules. Then for the exceptions. By then somebody has sighed and put the cards away.",
		"House rules are always remembered just as you're about to win. I ask to see them while I'm still losing.",
	},
	["cls.warlock.muse.w35.plain.013"] = {
		"Fox and geese: everybody wants to be the fox. I take the geese. Dull, slow, and at the end there's a fox in a corner, wondering.",
		"Give me the side with all the little pieces and no glory. I do enjoy watching a ring close.",
	},
	["cls.warlock.muse.w35.plain.014"] = {
		"I don't join in on a chorus until I've heard all the words. Saying things three times, in a crowd, out loud, is no small matter.",
		"Give it a good tune and people will repeat anything. I seem to be the only one at any table this alarms.",
	},
	["cls.warlock.muse.w35.plain.015"] = {
		"Riddles make me uneasy. One side already knows, the other has to answer first, and nobody ever asks what happens if you're wrong.",
		"With a riddle I look for the answer that would do the least harm. It's rarely the right one, and it spoils the fun.",
	},
	["cls.warlock.muse.w35.plain.016"] = {
		"Keys that open nothing: that's what I'd collect, if I let myself. A whole drawer of small, safe refusals.",
		"A key with no lock is the most restful object I know. Nobody is ever going to come through.",
	},
	["cls.warlock.muse.w35.plain.017"] = {
		"Odd buttons, chipped tiles, bent nails. I'm fond of useless things: nobody ever tries to talk you out of them.",
		"The charm of a bent nail is that no one has ever made me an offer for one.",
	},
	["cls.warlock.muse.w35.plain.018"] = {
		"When the stallholder agrees too quickly, I put the turnips back. A fair deal ought to sting somebody a little.",
		"The seller who grumbles is telling the truth. It's the cheerful one who has put the soft plums at the bottom.",
	},
	["cls.warlock.muse.w35.plain.019"] = {
		"When a letter is done, I run a line through the empty space above my signature. It's only a note to the cobbler. Still.",
		"Blank room at the foot of a page bothers me. Anyone could write in it. I usually fill it with a hen.",
		"Never sign a clean sheet. Draw a hen first.",
	},
	["cls.warlock.muse.w35.plain.020"] = {
		"'Hoping this finds you well.' And if it doesn't? Nobody ever writes down what the letter should do then.",
		"'Yours faithfully.' There I stop, every time, with the pen in the air. How faithfully? Until when?",
	},
	["cls.warlock.muse.w35.plain.021"] = {
		"A wobbly chair wants a bit of folded paper under one leg. I always check first what's written on the paper.",
		"Three legs never wobble. Whoever added the fourth was showing off.",
	},
	["cls.warlock.muse.w35.plain.022"] = {
		"A snail goes in, shuts up the house and seals the gap. At last, an animal with sense.",
		"The snail: a roof, no visitors, no hurry. If it had pockets I'd envy it outright.",
	},
	["cls.warlock.muse.w35.plain.023"] = {
		"I don't sweep spiders out. They keep to their corner, they finish what they weave, and they've never asked me for anything.",
		"A spider checks every thread before it settles down in the middle. I'd hire one.",
	},
	["cls.warlock.muse.w35.plain.024"] = {
		"Crows look at you as though you'd come up in conversation.",
		"I'm always polite to crows. They remember faces, and I'd rather not find out what they do with the list.",
		"Magpies only want the spoons.",
	},
	["cls.warlock.muse.w35.plain.025"] = {
		"I respect the donkey. It has heard the offer, and it isn't moving.",
		"Nobody ever talked a donkey into anything. I'd put one in charge of signing things.",
	},
	["cls.warlock.muse.w35.plain.026"] = {
		"Somebody hands you a scarf, and you stand there looking for the catch. Wool. You look a second time, and it's still only wool.",
		"I'm bad at being given things. I say thank you, I turn it over, I look underneath.",
	},
	["cls.warlock.muse.w35.plain.027"] = {
		"It's a present. You owe me nothing. I've gone over it, and you really don't.",
		"Happy birthday, whenever it was. It's a jar. You can put things in it.",
	},
	["cls.warlock.muse.w35.plain.028"] = {
		"I'm not brooding. I'm bored. The face is the same.",
		"Say something. Anything. Tell me about barley.",
		"Nothing sinister. I was thinking about shelves.",
	},
	["cls.warlock.muse.w35.plain.029"] = {
		"When I give this up, I'm opening a hat shop. Only hats. No back room.",
		"Six tables, good tea, and a sign on the door: no offers.",
		"A bakery, maybe. Nobody's afraid of a baker.",
	},
	["cls.warlock.muse.w35.plain.030"] = {
		"Jam is fruit that's been talked into staying. Great heat, great sweetness, and a lid you don't lift just to check.",
		"I'd label every jar: what's inside, who closed it, when it may be opened. For quinces it may be a little much.",
	},
	["cls.warlock.muse.w35.plain.031"] = {
		"A door that sticks gets shoved, kicked, insulted. I knock first. Sometimes that was all it wanted.",
		"I have a weakness for doors that stick. They make you mean it.",
	},
	["cls.warlock.muse.w35.plain.032"] = {
		"Oil the hinge? And then how would I know?",
		"Lift, then push. Every bad door has its password.",
	},
	["cls.warlock.muse.w35.plain.033"] = {
		"In a queue I stand exactly where the line puts me. Edges on the ground are the one thing I never argue with.",
		"Change to the faster queue and it dies on the spot. I've decided it's me.",
	},
	["cls.warlock.muse.w35.plain.034"] = {
		"After you. No, really. I like to see what happens to the first one.",
		"I'm in no hurry. It unsettles people, I've noticed.",
	},
	["cls.warlock.muse.w35.plain.035"] = {
		"Two neighbors will fight over a hedge half their lives, then weep at each other's graves. Dead languages are easier to follow.",
		"It's never about the hedge. I'd still ask to see the hedge.",
	},
	["cls.warlock.muse.w35.plain.036"] = {
		"People say 'lovely weather' and wait. I never know what I've agreed to if I nod.",
		"Two strangers talking about the weather are each holding a door for the other, and nobody goes through.",
	},
	["cls.warlock.muse.w35.plain.037"] = {
		"Socks disappear one by one, never in pairs. Nobody asks where they go. I don't ask either, and I have my reasons.",
		"Of two identical socks, one is the favorite. The other knows.",
		"Somebody, somewhere, has all the left ones.",
	},
	["cls.warlock.muse.w35.plain.038"] = {
		"draws a flawless little chalk circle on {g:his|her} own palm, studies it, and gives it a stalk and a leaf: an apple.",
		"doodles a snail on a scrap of paper, then, after some thought, locks it inside a square.",
	},
	["cls.warlock.muse.w35.plain.039"] = {
		"unfolds a shopping list, reads it, turns it over to make sure there's nothing on the back, and reads it once more.",
		"frowns at a scrap of paper, turns it the other way up, and reads on with far more confidence.",
	},
	["cls.warlock.muse.w35.plain.040"] = {
		"mouths both sides of some small dispute, about a fence by the look of it, and finds in favor of the fence.",
		"pulls a face at a remembered taste. Cabbage, most likely.",
	},
	["cls.warlock.muse.w35.rite.001"] = {
		"A head cold turns every M into a B. There are names in which that matters a great deal.",
		"Ask for a servant through a stuffed nose and you get its cousin.",
		"Blocked nose, closed book.",
	},
	["cls.warlock.muse.w35.rite.002"] = {
		"Slower. No, slower. That's a different word, and it has teeth.",
		"Stress the second syllable. Stress the first, and you've invited it to stay.",
		"The H is silent. It's also vital.",
	},
	["cls.warlock.muse.w35.rite.003"] = {
		"tries one hard consonant three times, each a little rougher, and seems to prefer the second.",
		"repeats a single syllable in a low voice until it stops sounding like part of any word.",
	},
	["cls.warlock.muse.w35.rite.004"] = {
		"What does a warlock do after losing a front tooth? Learn half the trade over, I suppose.",
		"Teeth are tools. No manual says so, and then one day you need an S.",
	},
	["cls.warlock.muse.w35.rite.005"] = {
		"rolls an R for rather longer than any word requires, and looks quietly pleased with it.",
		"clears {g:his|her} throat, tries a long vowel high, then low, and settles somewhere near the cellar.",
	},
	["cls.warlock.muse.w35.rite.006"] = {
		"My accent in the old tongues is dreadful, I'm told, by the only ones in a position to judge.",
		"Every reader of those pages has an accent. What matters is having the same one twice.",
	},
	["cls.warlock.muse.w35.rite.007"] = {
		"Roots keep for a winter, salts keep for good, and anything sold as 'fresh' was lying on the day you bought it.",
		"Everything in the trade goes stale in the end, even the poisons. I find that oddly comforting.",
		"Powder that clumps is powder that's finished.",
	},
	["cls.warlock.muse.w35.rite.008"] = {
		"When mice get into the dried herbs, watch what they leave. No assayer works cheaper.",
		"If the mice won't touch a powder, I'd like to know what they've heard.",
	},
	["cls.warlock.muse.w35.rite.009"] = {
		"'Powdered dragon tooth,' the label says. It's cow. It's always cow.",
		"Dragon tooth, at two silver a jar? Some cow has a grievance.",
		"That dragon mooed.",
	},
	["cls.warlock.muse.w35.rite.010"] = {
		"sniffs two fingertips that must have held some powder once, and wipes them on the lining, not the front.",
		"rubs thumb and forefinger together, slowly, as though judging the grain of something very fine.",
	},
	["cls.warlock.muse.w35.rite.011"] = {
		"My list has nine items. I read them aloud, because in my head I always pass.",
		"Item nine on my list: see item one.",
		"A list of nine. Ten would be vanity.",
	},
	["cls.warlock.muse.w35.rite.012"] = {
		"Each line on a safety list is somebody's worst day, written small.",
		"Somewhere near the bottom of every list is a rule so odd that it must have happened to someone.",
	},
	["cls.warlock.muse.w35.rite.013"] = {
		"unfolds a much-folded scrap of paper, ticks the air beside each line, and folds it along the same tired creases.",
		"recites a list, touching one knuckle for each item, finds a knuckle left over, and begins from the top.",
	},
	["cls.warlock.muse.w35.rite.014"] = {
		"Salt, string, water, exit. Above all, exit.",
		"Did I check? I checked. Did I check after checking?",
		"A bucket of water. Everyone forgets the bucket.",
	},
	["cls.warlock.muse.w35.rite.015"] = {
		"Tired, I forget a step. Clever, I skip one. The list is mostly there for the clever days.",
		"The step I'm sure of is the one I check with a hand on it.",
	},
	["cls.warlock.muse.w35.rite.016"] = {
		"There's a tale among cellar folk of a man who drew the finest circle in the city, then noticed which side of it he was on.",
		"Perfect line, perfect curve, wrong side.",
	},
	["cls.warlock.muse.w35.rite.017"] = {
		"I heard of a man who sneezed on the last word. He's well. He has a different laugh now.",
		"One sneeze in the wrong place, and what arrived was very courteous and asked for someone else.",
	},
	["cls.warlock.muse.w35.rite.018"] = {
		"Sugar and salt look alike by candlelight. Somebody learned that, and the ants still speak of him fondly.",
		"Taste the salt before you pour it. A ward of sugar keeps out nobody and invites the ants.",
		"Salt. Not sugar. Salt. Taste it.",
	},
	["cls.warlock.muse.w35.rite.019"] = {
		"Know what ruins most rites? The hem of whoever drew the lines.",
		"No demon undid that fellow. He turned around, and his own robe swept the line away.",
		"Mind the hem. Always the hem.",
	},
	["cls.warlock.muse.w35.rite.020"] = {
		"My favorite mishap: a man who stood a whole day inside his own ward, trying to recall the closing word.",
		"Explosions, explosions. Nobody ever mentions the fellow who simply forgot how to finish.",
	},
	["cls.warlock.muse.w35.rite.021"] = {
		"I distrust a spotless worktable. Either nothing happens there, or something did.",
		"Show me the table and I'll tell you the warlock. Rings from cups are fine. Rings from anything else, I leave.",
	},
	["cls.warlock.muse.w35.rite.022"] = {
		"There are tidy warlocks, and there are warlocks with stories. Drink with the second sort, work with the first.",
		"An untidy colleague is fine company, two valleys away.",
	},
	["cls.warlock.muse.w35.rite.023"] = {
		"My notes are in perfect order: the order in which I dropped them.",
		"Neat with salt and string, hopeless with everything else. My drawers must never be allowed to testify.",
		"Tidy rites, untidy everything else.",
	},
	["cls.warlock.muse.w35.rite.024"] = {
		"'Do not open' is no use to me. Do not open why? Do not open ever, or only near the curtains?",
		"Label first, fill second. Do it the other way around and you're already guessing.",
		"Better an empty jar with a name than a full one without.",
	},
	["cls.warlock.muse.w35.rite.025"] = {
		"Write your labels as if you'll be reading them in a panic. You will.",
		"Is it a one or a seven? It's always a one or a seven.",
		"Put the bar on your sevens. Please.",
	},
	["cls.warlock.muse.w35.rite.026"] = {
		"I'd date every jar, for the sake of whoever clears the shelf one day, holding each at arm's length.",
		"A clear label is a small kindness toward a stranger with a broom.",
	},
	["cls.warlock.muse.w35.rite.027"] = {
		"brings a scrap of paper close, then far, then close, settling some old quarrel between a one and a seven.",
		"squints at something tiny written inside one cuff, reads it aloud, and doubts the second digit.",
	},
	["cls.warlock.muse.w35.rite.028"] = {
		"I rehearse with the names left out. The silence where a name should go is the part I do most carefully.",
		"First time through without the powders, second without the voice, third only in my head, walking.",
	},
	["cls.warlock.muse.w35.rite.029"] = {
		"moves both hands through a short sequence, left, right, left, and scowls when the right one arrives early.",
		"goes through the motions of pouring, with nothing to pour, and checks for drips.",
		"rehearses a very small, very correct bow.",
	},
	["cls.warlock.muse.w35.rite.030"] = {
		"Run it through dry. If it goes wrong with empty hands, it'll go wrong with full ones.",
		"Once without the words, once without the salt. Then supper. Then the real thing.",
		"Dry run first. Always.",
	},
	["cls.warlock.muse.w35.rite.031"] = {
		"Most people rehearse success. I rehearse the moment the candle goes out with one word left to say.",
		"I practice forgetting. Halfway through, I choose a line and pretend it's gone. What then? That's the lesson.",
	},
	["cls.warlock.muse.w35.rite.032"] = {
		"The bowl, the string, the brazier: each has a cheaper cousin. Salt doesn't. Attention doesn't either.",
		"You can borrow the tools and buy the powders. The steady hand you have to bring yourself.",
	},
	["cls.warlock.muse.w35.rite.033"] = {
		"'Or something similar,' the recipe ends. No. Never something similar.",
		"Put in something close enough and you'll get something close enough.",
	},
	["cls.warlock.muse.w35.rite.034"] = {
		"Ask me for a cloak, a bowl, a favor. Don't ask me for my measuring string.",
		"I don't lend tools. They come home with other people's habits.",
	},
	["cls.warlock.muse.w35.rite.035"] = {
		"A healthstone sets like glass: a moment too long and it clouds, a moment too short and it's a warm pebble.",
		"Lopsided healthstones work as well as pretty ones. I'd still rather be seen handing out a pretty one.",
	},
	["cls.warlock.muse.w35.rite.036"] = {
		"Healthstones are not for chewing. Why do I have to keep saying it?",
		"A healthstone isn't jewelry, and yet I've seen one set in a ring.",
		"You squeeze it. You don't lick it.",
	},
	["cls.warlock.muse.w35.rite.037"] = {
		"How many soul shards are enough? One more than the plan says. Plans are written by optimists.",
		"I plan backward from the shards: what's needed, what's spare, what I'll regret.",
	},
	["cls.warlock.muse.w35.rite.038"] = {
		"cups both hands around nothing and turns them slowly, the motion that rounds off a healthstone.",
		"makes the small twist that seals a soul shard, with empty fingers, and corrects the angle.",
	},
	["cls.warlock.muse.w35.rite.039"] = {
		"With a soulstone, the making is the easy half. The hard half is choosing who carries it.",
		"Give the soulstone to the healer. Heroes get songs; healers get everyone else home.",
		"Soulstone: healer first. Argue later.",
	},
	["cls.warlock.muse.w35.rite.040"] = {
		"Soulstones go off, like milk. Ask when it was made before you do anything brave.",
		"A soulstone is a spare key, and spare keys get lost. Try not to need it.",
	},
	["cls.warlock.muse.w35.rite.041"] = {
		"For the ritual of summoning I need two helpers. Not the two who are giggling.",
		"My rules for helpers: hands still, feet still, and no jokes until it's shut.",
		"Two helpers. Sober ones.",
	},
	["cls.warlock.muse.w35.rite.042"] = {
		"The ritual of summoning takes three pairs of hands, and one pair has always wandered off to buy arrows.",
		"Whoever gets summoned across half the world is always in the middle of something. Some arrive with the spoon.",
	},
	["cls.warlock.muse.w35.rite.043"] = {
		"arranges two imaginary helpers with small, exact gestures, then moves one of them half a step to the left.",
		"marks out a summoning portal's width with both hands, then widens it, perhaps thinking of someone in plate.",
	},
	["cls.warlock.muse.w35.rite.044"] = {
		"Banishing is housekeeping: for a little while, a thing isn't where it was. Use the while.",
		"I never count a banishment to the end. I stop five short and get ready.",
		"Banish first, tidy second, gloat never.",
	},
	["cls.warlock.muse.w35.veil.001"] = {
		"Candlemaker. It explains the burns, the smell and the odd hours, and nobody ever asks a second question about wax.",
		"Candlemaker: dull, greasy, full of fires.",
	},
	["cls.warlock.muse.w35.veil.002"] = {
		"Claim to be a bookbinder and someone will turn up with a book. Better to claim a trade nobody needs in a hurry.",
		"A cover trade has one weak point: customers.",
		"Say you mend clocks, and every stopped clock in the world becomes a threat.",
	},
	["cls.warlock.muse.w35.veil.003"] = {
		"I know a little about hops, glue, ducks and roof tiles. Enough to bore anyone off the subject of me.",
		"Ask what I do. Do you like glue?",
	},
	["cls.warlock.muse.w35.veil.004"] = {
		"tries out the stoop of a clerk, then the rolling walk of a porter, and keeps neither.",
		"squares {g:his|her} shoulders like a carter, lets them drop like a scribe, and pulls a face at both performances.",
	},
	["cls.warlock.muse.w35.veil.005"] = {
		"There are warlocks, I've heard, who opened a button shop as a disguise and ended up minding more about the buttons. I can't decide whether that's a defeat.",
		"Pretend to keep bees for long enough and you'll own honey, stings and opinions about clover. The lie pays in kind.",
	},
	["cls.warlock.muse.w35.veil.006"] = {
		"Herbalist? Everybody says herbalist. Show some imagination.",
		"If you must lie about your trade, don't say herbalist. Guards have heard herbalist.",
		"Not herbalist. Anything but herbalist.",
	},
	["cls.warlock.muse.w35.veil.007"] = {
		"Onions on top. Nobody digs past the fourth.",
		"The art of packing: first what you couldn't explain, then a blanket, then socks nobody would touch.",
		"Dirty laundry stops more searches than a padlock.",
	},
	["cls.warlock.muse.w35.veil.008"] = {
		"pats {g:his|her} belongings into a duller shape, and leaves something very ordinary sticking out at the top.",
		"shifts a strap until the heavier side of {g:his|her} load sits where it shows least.",
	},
	["cls.warlock.muse.w35.veil.009"] = {
		"Books on demons go inside the cover of a book on ditches. Nobody borrows a book on ditches.",
		"Want a book safe from thieves and readers alike? Write 'Taxes, volume six' on the spine.",
	},
	["cls.warlock.muse.w35.veil.010"] = {
		"The best hiding place is the one you'll remember. I say this with some bitterness.",
		"Too clever a hiding place hides a thing from everybody, its owner first of all.",
	},
	["cls.warlock.muse.w35.veil.011"] = {
		"When a guard searches your pack, help him. Hold things up. Offer him the jam.",
		"Be the most tedious bag he opens all week. There's no other secret to getting through a gate.",
	},
	["cls.warlock.muse.w35.veil.012"] = {
		"feels along the lining of {g:his|her} clothes for something flat, and the search ends without a change of face.",
		"checks a seam by touch, and smooths it flat.",
	},
	["cls.warlock.muse.w35.veil.013"] = {
		"Two warlocks in a crowd know each other by what they won't step on. Chalk, mostly.",
		"I can spot one by the way a wet mug's ring on a counter makes the eyes stop.",
		"It shows in the hands. Where others have calluses, there's somebody who washed a little too well.",
	},
	["cls.warlock.muse.w35.veil.014"] = {
		"makes a small sign with two fingers, low, against {g:his|her} own belt: the sort of greeting meant for one person or for none.",
		"strokes {g:his|her} chin with two fingers, slowly, the way certain folk ask a thing without asking it.",
	},
	["cls.warlock.muse.w35.veil.015"] = {
		"You wash your hands a great deal for a baker. So do I. Let's leave it there.",
		"My sleeves? Let's discuss yours first.",
	},
	["cls.warlock.muse.w35.veil.016"] = {
		"Meeting another warlock in disguise is like meeting someone in the same borrowed coat. A short look, and each goes off to find a different door.",
		"You'd expect some comfort in being recognized by one of the trade. Mostly it's arithmetic: what did I let slip, and how much of it was seen?",
	},
	["cls.warlock.muse.w35.veil.017"] = {
		"I can sense a demon close by. The harder skill is guessing which respectable person is pretending not to have brought it.",
		"Knowing that a demon is about takes a spell. Knowing whose it is takes one look at who started whistling.",
	},
	["cls.warlock.muse.w35.veil.018"] = {
		"What I dread is the wave from across a market. 'You! From the cellar!' No. Never. Wrong person.",
		"There's always one who greets you by your trade, loudly, in front of the baker.",
	},
	["cls.warlock.muse.w35.veil.019"] = {
		"Brown gloves. Black ones look as if they have something to say.",
		"Never buy gloves in the exact shade of your stains. The shopkeeper will remember.",
	},
	["cls.warlock.muse.w35.veil.020"] = {
		"Dyers are lucky. Blue to the elbows, and they only get asked what shade it is.",
		"I envy dyers: hands like a crime, and the whole market says good day.",
		"Soot on a smith is honesty. Soot on a scholar is a conversation.",
	},
	["cls.warlock.muse.w35.veil.021"] = {
		"Gloves in the heat raise more questions than the hands inside them would. Some disguises point straight at you.",
		"Never taking your gloves off is an announcement. Let them come off once, casually, and let the hands be clean that day.",
	},
	["cls.warlock.muse.w35.veil.022"] = {
		"holds {g:his|her} hands out at arm's length, turns them over, and hides the worse one in a fold of cloth.",
		"tugs a cuff down over {g:his|her} knuckles, and leaves only the respectable fingers showing.",
	},
	["cls.warlock.muse.w35.veil.023"] = {
		"Dye a robe black and it looks guilty. Dye it the color of porridge and you could carry a skull in the pocket.",
		"Violet shows through under a lamp, whatever you dye over it. Better to wear violet openly and complain about the tailor.",
	},
	["cls.warlock.muse.w35.veil.024"] = {
		"Some loud fellow explains demons over his beer and gets every bit of it wrong. Staying in one's chair through that is the hardest discipline I know.",
		"Hard to bear: a fool explaining circles.",
	},
	["cls.warlock.muse.w35.veil.025"] = {
		"I could tell you something that would ruin your supper. I won't. Admire my restraint.",
		"Don't ask me. Please. I'd love to answer.",
	},
	["cls.warlock.muse.w35.veil.026"] = {
		"A perfect circle, closed without a wobble, and nobody to show it to. Bakers don't have this problem.",
		"Other crafts get a shop window. In mine, the masterpiece is wiped up with a rag.",
	},
	["cls.warlock.muse.w35.veil.027"] = {
		"draws {g:himself|herself} up to announce something splendid, and ends by remarking on the state of {g:his|her} boots.",
		"smiles at a private triumph, finds no decent way to explain it, and turns the smile into a cough.",
	},
	["cls.warlock.muse.w35.veil.028"] = {
		"Vanity has unmasked more warlocks than any guard. Mispronounce the right word on purpose, and watch who winces.",
		"I can keep a secret from an enemy forever. From someone who says 'I bet you couldn't', about a minute.",
	},
	["cls.warlock.muse.w35.veil.029"] = {
		"Would you tell someone dear? Not at dinner. Not by letter. That leaves a few bad moments and one good one, and I doubt I'd recognize it.",
		"If I told somebody dear to me, I'd begin with the small part. Then I'd watch the chair: does it come closer, or go back?",
		"Telling is a weight you hand over. I'd want to ask first if their hands were free.",
	},
	["cls.warlock.muse.w35.veil.030"] = {
		"The lie protects them. That's the reason I'd give. The other reason is their face, the first second after.",
		"Shouting can be borne. It's the polite 'I see' that nobody wants to hear.",
	},
	["cls.warlock.muse.w35.veil.031"] = {
		"Tell them or don't. But don't let them find the book first.",
		"If they love you, they've noticed the chalk.",
		"Pick a day when nothing is boiling over.",
	},
	["cls.warlock.muse.w35.veil.032"] = {
		"What would I want from a person who knew? Forgiveness, no. Perhaps only to be asked, now and then, how the work went.",
		"To hear 'how did it go?' and answer truthfully. I'd give up a good many comforts for that.",
	},
	["cls.warlock.muse.w35.veil.033"] = {
		"rehearses a confession in a murmur, gets as far as 'there's something you should', and goes back to the beginning.",
		"moves {g:his|her} lips around three difficult words, and gives up on the second.",
	},
	["cls.warlock.muse.w35.veil.034"] = {
		"There's a kind of innkeeper who gives you the bed over the stable, where odd noises don't count, and never says why. I tip that kind.",
		"Some people know, and sell you chalk without a word, and wrap it in plain paper. The world holds together on people like that.",
	},
	["cls.warlock.muse.w35.veil.035"] = {
		"'Don't tell me' means they already know.",
		"'Look after yourself, whatever it is you do.' Turn a sentence like that over from every side, and there's no reproach in it.",
	},
	["cls.warlock.muse.w35.veil.036"] = {
		"You know. I know you know. So: apples. Do you like them?",
		"Thank you for not asking. I mean that.",
		"Say nothing. You do it beautifully.",
	},
	["cls.warlock.muse.w35.veil.037"] = {
		"Silence may be kindness, or it may be somebody waiting for a good offer. From outside they look much alike.",
		"Anyone who knows and keeps quiet is holding one end of a string. Most never pull. I still like to know where the string is.",
	},
	["cls.warlock.muse.w35.veil.038"] = {
		"The elderly see through it fastest. They've had longer to watch people hide things. Then they pat the stained hand and ask if you're eating properly.",
		"A certain sort of baker hands over the loaf, looks at your fingers, and remarks only that the crust came out well.",
	},
	["cls.warlock.muse.w35.veil.039"] = {
		"Warlock. Yes. You heard it right. Next question.",
		"Warlock, since you ask. Fainting is optional.",
		"Hiding is bad for the back. Warlock. There.",
	},
	["cls.warlock.muse.w35.veil.040"] = {
		"Some wear the craft on the outside: skulls, horns, runes along the hem. Courage or a bad tailor, I can't tell which.",
		"The loud ones, all skulls and purple, are the best disguise the quiet ones ever had.",
	},
	["cls.warlock.muse.w35.veil.041"] = {
		"Say it first, plainly, and gossip has nothing left to sell.",
		"Hiding is a job. I have a job already.",
	},
	["cls.warlock.muse.w35.veil.042"] = {
		"rolls both sleeves up to the elbow, stains and all, and leaves them there.",
		"wipes {g:his|her} palms down the front of {g:his|her} clothes, chalk included, and lets the marks be seen.",
	},
	["cls.warlock.muse.w35.veil.043"] = {
		"Shame makes a poor lock. It keeps the owner in, and everyone else can use the keyhole.",
		"What if I simply didn't mind who knew? I try the thought on like a hat. It's roomier than it looks.",
	},
	["cls.warlock.muse.w35.veil.044"] = {
		"sticks a stub of chalk behind one ear, in plain view, like any carpenter.",
		"twirls a stub of chalk between {g:his|her} fingers, quite openly, and offers no account of it.",
	},
	["cls.warlock.muse.w35.will.001"] = {
		"Temptation never turns up in a cloak lined with red. It's a shortcut of four words in the middle of a long page, on a day when I'm tired, and it would work.",
		"Four words instead of forty. The wicked road is mostly that: less copying.",
	},
	["cls.warlock.muse.w35.will.002"] = {
		"I could light a pipe with one word. I use a flint and swear at it, like everybody.",
		"Flint first. The word is for when the flint gives up.",
		"One word would do it. Flint, then.",
	},
	["cls.warlock.muse.w35.will.003"] = {
		"Eleven people ahead of me at a baker's, and I know a look that would clear the shop. I study the loaves instead. Twelfth is a perfectly good number.",
		"There's no medal for waiting twelfth when you know how to be first. I've inquired.",
	},
	["cls.warlock.muse.w35.will.004"] = {
		"starts to snap two fingers, stops them a hair apart, and scratches an elbow with them instead.",
		"reaches for a loose thread on one sleeve, hovers an inch from it, and puts the whole hand away in a pocket.",
	},
	["cls.warlock.muse.w35.will.005"] = {
		"What would I do for a throne? Nothing. Now ask me what I'd do for dry socks, and watch me think.",
		"Thrones leave me cold. Over dry socks I might be open to talks.",
		"A crown? No. A chair with arms? Go on.",
	},
	["cls.warlock.muse.w35.will.006"] = {
		"One candied plum stays in its twist of paper, every time. The plum thinks it's being saved for later. It's holding a line.",
		"I leave the last sweet in the bag. It's the cheapest lock I own, and I test it daily.",
	},
	["cls.warlock.muse.w35.will.007"] = {
		"I say please to barmaids and never inside a circle. Mixing up the two is how accidents happen.",
		"Please is for people. Inside a circle it's an open window.",
	},
	["cls.warlock.muse.w35.will.008"] = {
		"Ten lines of copying before any line I enjoy. Crooked ones don't count. The one who judges what's crooked is me, so I keep a stern eye on the judge.",
		"First the ten boring lines, then the page I actually want, like pudding.",
		"Dull lines first. Always.",
	},
	["cls.warlock.muse.w35.will.009"] = {
		"Now and then I put the craft down for a whole day. No words, no chalk, no candle lit by hand. By the middle of it I'm counting spoons, which tells me the day was needed.",
		"A day with no magic in it. I'm dreadful company, and I keep to it.",
	},
	["cls.warlock.muse.w35.will.010"] = {
		"When I'm angry I count to twenty in a dead language. It has no word for thirteen, so I have to stop and work around it, and by then the fool has usually left.",
		"Dead languages are good for a temper. Nobody stays furious through a declension.",
		"Twenty, in a dead tongue. Slowly.",
	},
	["cls.warlock.muse.w35.will.011"] = {
		"If I'm shouting, all is well. If I thank you twice, look for the door.",
		"I'm not angry. I've only started using your full title.",
		"When I turn polite, stand back.",
	},
	["cls.warlock.muse.w35.will.012"] = {
		"folds a handkerchief in half, then in half, then in half, until no half is left to fold, and only then speaks.",
		"smooths down one sleeve from the elbow down, slowly, the way one quiets a horse.",
	},
	["cls.warlock.muse.w35.will.013"] = {
		"Somebody's elbow in my ribs, and a curse is ready before the elbow is gone. I send it back unsaid. Many of my good deeds look like that: nothing happens to a stranger.",
		"A curse comes to me faster than an excuse me. So I practice the excuse me.",
		"Unsaid. That counts as work.",
	},
	["cls.warlock.muse.w35.will.014"] = {
		"The curve, the pressure of the chalk, the two ends meeting by themselves: my hand is good at this. I'd be modest about it, but then who would know?",
		"I draw a better circle than I let on. There, I've told the one person I trust with it.",
	},
	["cls.warlock.muse.w35.will.015"] = {
		"I don't need help. I need you to stop watching me not need it.",
		"I'll ask the way as soon as I'm certain I'm lost. I'm never certain.",
		"Help? No. An audience? Let's see how it goes first.",
	},
	["cls.warlock.muse.w35.will.016"] = {
		"Somebody at the next table says genitive where it's plainly dative, and I go on drinking my ale. There ought to be a public holiday.",
		"Two wrong dates, one misplaced war, and all I say is mm. People have no idea what that costs.",
		"Dative. And I say nothing.",
	},
	["cls.warlock.muse.w35.will.017"] = {
		"murmurs a sentence, corrects its grammar, and looks quite insufferable about the correction.",
		"straightens a worn collar the way a magistrate straightens a chain of office.",
	},
	["cls.warlock.muse.w35.will.018"] = {
		"The perfect remark about somebody's hat: five words, no survivors. It stays with me, and the hat walks on happy.",
		"Cruel things reach my tongue already polished. I distrust any work I don't remember doing.",
		"Vinegar. Swallow it.",
	},
	["cls.warlock.muse.w35.will.019"] = {
		"Ask me what I'm thinking and I'll say soup. I'm almost never thinking about soup.",
		"I had something to say. It was very good, and you're very welcome.",
		"Never mind. It was only clever.",
	},
	["cls.warlock.muse.w35.will.020"] = {
		"begins a word with a hard consonant, turns it into a cough, and ends up saying something about buttons.",
		"presses {g:his|her} lips together and gives a cuff all the attention in the world.",
	},
	["cls.warlock.muse.w35.will.021"] = {
		"A patched elbow, kept turned away: that's where a word would hurt. I see it at once, and I talk about the road.",
		"Finding a stranger's sore spot takes me about a minute. Then comes the real work, which is leaving it where it is.",
	},
	["cls.warlock.muse.w35.will.022"] = {
		"Push a pin into the candle where you mean to stop. When it drops you stop, in the middle of a word if need be. I've grown to hate that tiny sound. It has never been wrong.",
		"The candle doesn't argue about where the pin goes. I do, so I let the candle decide.",
		"Pin down, hands off.",
	},
	["cls.warlock.muse.w35.will.023"] = {
		"A gambler who gets up while winning looks like a fool to the whole table. Once a week I try to be that fool.",
		"The time to put the chalk down is when the line is going beautifully. It feels like leaving a feast before the roast.",
	},
	["cls.warlock.muse.w35.will.024"] = {
		"That's enough. I was talking to myself, but take it if it's any use.",
		"Enough. No, not you.",
		"Enough, I said. Am I deaf?",
	},
	["cls.warlock.muse.w35.will.025"] = {
		"begins a ring of chalk on one palm and rubs it out just before the ends can meet.",
		"lifts a hand to go on, looks at it, and lowers it like a drawbridge.",
	},
	["cls.warlock.muse.w35.will.026"] = {
		"The coin goes under the plate, never on top. On top, they'd run after me to give it back.",
		"I leave a coin and I'm off before the plate is lifted. I've stepped out of circles with less care.",
		"Coin under the plate. Then walk.",
	},
	["cls.warlock.muse.w35.will.027"] = {
		"I had nothing to do with it. Fences mend themselves all the time.",
		"If you tell people I was kind, I'll deny it, and I lie very well.",
		"Good deeds? You want someone with a nicer hat.",
	},
	["cls.warlock.muse.w35.will.028"] = {
		"A wasps' nest over a widow's washing line, one quiet word when nobody's about, and no more wasps. She thanks her luck. Good.",
		"The best curse is the one on a patch of bindweed in somebody else's beans.",
	},
	["cls.warlock.muse.w35.will.029"] = {
		"takes out a few coppers, frowns at them, and puts two in a separate pocket, the one nothing is ever spent from.",
		"rolls a copper over {g:his|her} knuckles and makes it vanish, the plainest trick there is, the one small children ask for twice.",
	},
	["cls.warlock.muse.w35.will.030"] = {
		"If I carry an old man's sack, I grumble the whole way. A warlock doing it cheerfully would frighten him.",
		"Do a good turn and look annoyed about it. People ask far fewer questions.",
		"Grumble, lift, deny everything.",
	},
	["cls.warlock.muse.w35.will.031"] = {
		"Don't leave me idle. Give me beans to shell. I mean it.",
		"When I'm bored, I shell beans. The alternative is footnotes, and people come to grief in footnotes.",
		"Beans. Buttons. Anything. Quickly.",
	},
	["cls.warlock.muse.w35.will.032"] = {
		"draws a very small circle on the heel of one hand, gives it ears and whiskers, and wipes it off.",
		"sorts three buttons on {g:his|her} palm by size, then by color, then drops them into a pocket rather quickly.",
	},
	["cls.warlock.muse.w35.will.033"] = {
		"They call it nerve. I'd only stopped to think, and after that it would have been embarrassing to move.",
		"Take away my dislike of being pushed, and I don't know how much courage you'd find left in the pot.",
	},
	["cls.warlock.muse.w35.will.034"] = {
		"Brave? No. Contrary. From the front it looks the same.",
		"I'd run, but I've already told people I'm staying.",
		"Say it can't be done, and then move aside.",
	},
	["cls.warlock.muse.w35.will.035"] = {
		"sets {g:his|her} jaw, loosens it, and sets it a little harder.",
		"sticks out {g:his|her} chin at nobody whatsoever, holds it there, and seems to win.",
	},
	["cls.warlock.muse.w35.will.036"] = {
		"My hands shake before the hard words. I let them. They stop around the second line, and who's to say it wasn't the candle?",
		"The knees may be as frightened as they please. They're not the ones reading.",
		"Shake, then. And read.",
	},
	["cls.warlock.muse.w35.will.037"] = {
		"Some days it all weighs no more than a satchel. I find out three miles on, when I notice I've been looking at hedges.",
		"There are days I'm only somebody with ink on one thumb, and I correct nobody who thinks so.",
	},
	["cls.warlock.muse.w35.will.038"] = {
		"I can tell a decent day by the boots. If I set them down side by side instead of kicking them off, I've nothing to hide from myself.",
		"Both boots standing straight. They know before I do.",
	},
	["cls.warlock.muse.w35.will.039"] = {
		"I've no quarrel with myself just now. Keep your voice down, it might hear.",
		"I'm at peace. It won't last, so be quick.",
		"So quiet. In my head, I mean.",
	},
	["cls.warlock.muse.w35.will.040"] = {
		"turns both hands palm up, looks them over like borrowed tools, and seems to find nothing missing.",
		"tucks {g:his|her} hands into opposite sleeves and leaves them there, for once with no work to do.",
	},
	["cls.warlock.muse.w35.will.041"] = {
		"I'd expected peace to be bigger. It's about the size of a full cup, and one can walk with it, if nobody jostles.",
		"I wouldn't call it forgiveness. The judge has gone out to eat and left the window open, and I'm enjoying the air.",
	},
	["cls.warlock.muse.w35.will.042"] = {
		"I can say no in six languages. In the sixth it smokes a little.",
		"That was the whole answer. Anything longer would be manners.",
		"No, thank you. Also no, without the thanks.",
	},
	["cls.warlock.muse.w35.will.043"] = {
		"I won't read another person's letters, even left open, even upside down. I read very well upside down, so it does cost me.",
		"A letter lies open on a table, and I look up. I've become an authority on ceilings.",
	},
	["cls.warlock.muse.w35.will.044"] = {
		"I don't practice on animals. Not on mice, not on crows, not on the spider in the washbasin, which I carry out on a card, complaining.",
		"A spider in the basin gets a cup, a card and a lift to the window. The craft stays out of it.",
	},
	["cls.warlock.muse.w35.will.045"] = {
		"I won't teach it for a bet, for a kiss, or for a barrel of cider. The cider did take me a moment.",
		"Want a small demonstration? Watch how I lace a boot.",
		"No lessons. Not even for cider.",
	},
	["cls.warlock.muse.w35.will.046"] = {
		"I never use the craft at dice. I lose honestly, four coppers at a sitting, and I complain like an honest person.",
		"With dice in my hand I'm as lucky as the next fool, and I mean to stay that way. My purse has asked me to reconsider.",
	},
]==])
