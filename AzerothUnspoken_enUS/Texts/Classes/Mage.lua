-- Base texts in English, ADR 0063: the lines of the mage only (a rule that asks exactly this class). One source per
-- pack, context "class:mage": built at login only for a character of this class, let go otherwise (LANG-2). The rules
-- are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("class:mage", "enUS", "base_combat", [==[
	["battle.mage.01"] = {
		"I studied thirty years for this moment. Do try to make it interesting.",
		"Give me a moment to recall the incantation. Joking. Probably.",
	},
	["battle.mage.02"] = {
		"The lines of power draw taut as harp strings. Hear my song.",
		"The air smells of storm and parchment. Mind what you breathe.",
	},
]==])

NS:RegisterContextTexts("class:mage", "enUS", "base_spells", [==[
	["buff.mage.01"] = { "A little extra intellect. I won't tell anyone you needed it." },
]==])

NS:RegisterContextTexts("class:mage", "enUS", "base_life", [==[
	["lvl.11"] = {
		"A new formula! And hardly any eyebrows burned.",
		"New spell learned. The book survived. The table did not.",
	},
]==])

NS:RegisterContextTexts("class:mage", "enUS", "base_exploration", [==[
	["muse.mage.01"] = {
		"Magic is like wine: a little enlightens, too much burns down your house.",
		"Years spent studying the arcane, and I still can't fold a map properly.",
	},
]==])

NS:RegisterContextTexts("class:mage", "enUS", "base_social", [==[
	["jest.mage.01"] = {
		"No, I'm not conjuring more water. Yes, even if you ask nicely.",
		"Next one to ask for conjured bread gets turned into a sheep.",
	},
]==])

NS:RegisterContextTexts("class:mage", "enUS", "base_classes", [==[
	["cls.mag.battle.01"] = {
		"Really? I won't even waste a difficult formula.",
		"This isn't even an apprentice's exercise. Let's be quick.",
	},
	["cls.mag.battle.02"] = {
		"At last, a problem worthy of an entire library.",
		"Fascinating. Truly. Someone take notes, if they survive.",
	},
	["cls.mag.victory.01"] = {
		"Note: fire solves nearly everything. The rest is solved by more fire.",
		"Result confirmed. The experiment is repeatable, unfortunately for the next subject.",
	},
	["cls.mag.lowhp.01"] = {
		"Silk robes were a terrible idea. I say so every time.",
		"No book covered this chapter. I'll write it myself, if I get out of it.",
	},
	["cls.mag.muse.01"] = {
		"Every spell is a question put to the world. Sometimes the world answers rudely.",
		"Magic isn't hard. What's hard is not wondering what happens if you pull one more thread.",
	},
	["cls.mag.travel.01"] = {
		"Roads are for people who didn't study.",
		"Walk? Two whole steps? Heavens, no.",
	},
	["cls.mage.attack.001"] = {
		"There. Warm yourself.",
		"Heat, focus, release. Simple.",
		"Let's see how you like it hot.",
	},
	["cls.mage.attack.002"] = {
		"Cool down. You're getting worked up.",
		"A little brittle now, aren't we?",
	},
	["cls.mage.attack.003"] = {
		"Shape it. Hold it. Let go. Again.",
		"Mind on the formula, not on the teeth.",
	},
	["cls.mage.battle.001"] = {
		"Stand back. I'd hate to get any of this on you.",
		"Let's see what the theory says about you.",
		"One moment. I'm choosing between hot and cold.",
	},
	["cls.mage.battle.002"] = {
		"You do realize I've read more books than you've had meals?",
		"I'd turn you into something less dangerous, but you'd only make a very confused sheep.",
		"Ah, a practical exam. I did so well on the written one.",
	},
	["cls.mage.battle.003"] = {
		"Distance first. A mage who lets them close has forgotten the first lesson.",
		"Keep the space between us. That space is my armor.",
		"Breathe, focus, count the steps between us. Then begin.",
	},
	["cls.mage.battle.004"] = {
		"raises both hands, and the air between them thickens and glitters like breath on a cold window.",
		"mutters a quick string of syllables, and the hair on everyone's arms stands up.",
		"steps back with sudden lightness, fingers already weaving, eyes fixed and calm.",
	},
	["cls.mage.battle.005"] = {
		"I didn't spend years studying to be interrupted by you.",
		"You've walked into a lesson, and I'm the only one teaching it.",
		"Last chance to walk away. After this, I stop explaining.",
	},
	["cls.mage.battle.006"] = {
		"Keep them off me for three heartbeats. I'll handle the rest.",
		"Give me room, friends. This next part gets warm. Or cold. I haven't decided.",
	},
	["cls.mage.battle.007"] = {
		"The power rises so willingly. That's what I must never get used to.",
		"Every fight, the arcane offers a little more than I asked for. I always hand the change back.",
	},
	["cls.mage.buff.001"] = {
		"A little extra clarity. Use it on something worthwhile; reading, perhaps.",
		"Now you'll think a little quicker. Please don't use it to argue with me.",
		"Sharper wits, on the house. No refunds.",
	},
	["cls.mage.buff.002"] = {
		"May your thoughts run clear and your mind stay your own.",
		"Clarity for the road. The world rewards those who notice things.",
	},
	["cls.mage.heal.001"] = {
		"Healing was never my subject. I make do, and I complain.",
		"No spell for this in my books. Fine. Whatever works.",
		"A mage mending a wound. Nobody write this down.",
	},
	["cls.mage.heal.002"] = {
		"I can set a field alight from fifty paces, and a scraped knee still beats me.",
		"Better. Not elegant, but better.",
		"There. The real healing, later, I'll gladly leave to someone else.",
	},
	["cls.mage.heal.003"] = {
		"Flesh doesn't obey formulas the way fire does. I envy those who understand it.",
		"The body is the one library I've never properly studied. Perhaps I should.",
		"Healing is a kind of magic I respect from a distance, like a cliff edge.",
	},
	["cls.mage.lowhp.001"] = {
		"This is not going the way the diagrams suggested.",
		"I'd like to lodge a complaint with whoever wrote my last textbook.",
		"Observation: being hit is unpleasant. Further research unnecessary.",
	},
	["cls.mage.lowhp.002"] = {
		"Too close. Far too close. Step away, breathe, think. Then live.",
		"So much still unread. Not like this. Not yet.",
		"My mind is the only armor I ever wore. Hold, mind. Hold.",
	},
	["cls.mage.lowhp.003"] = {
		"I'm not finished. I still have notes to write about you.",
		"Fragile, yes. Finished, no.",
		"Robes tear. Will doesn't.",
	},
	["cls.mage.muse.001"] = {
		"Every spell I know is a door someone else found. I want to find one of my own before I'm done.",
		"I read until the letters swim, then I read a little more. The good ideas live just past tired.",
		"The arcane doesn't reward talent. It rewards stubbornness, and it punishes the rest.",
	},
	["cls.mage.muse.002"] = {
		"Conjured water tastes of nothing at all. That's the whole trick, and nobody believes it's hard.",
		"Everyone loves a mage until the bread runs out. Then they want a baker who never gets tired.",
		"Ah, conjured food. Filling, flavorless, and somehow always my fault.",
	},
	["cls.mage.muse.003"] = {
		"Under every stone and leaf, the same hum. Most people never hear it. I can't stop hearing it.",
		"The world is held together by threads I can almost see. Pull the wrong one and it all frays.",
		"There is a pattern beneath the pattern. I've glimpsed its edge twice. I'll spend my life looking for the third time.",
	},
	["cls.mage.muse.004"] = {
		"I've turned enemies into sheep. Sheep, mind you. Nobody has ever once asked how the sheep feel about it.",
		"The secret to a portal is not thinking about the part in between.",
		"Frost in the morning, fire in the afternoon, and a headache by supper. A mage's day.",
	},
	["cls.mage.muse.005"] = {
		"Power is a lantern in a library. Useful, beautiful, and one careless moment from disaster.",
		"The temptation isn't wickedness. It's curiosity with no brakes. I know; I have it.",
		"Every mage I've seen go too far went reaching. Nobody falls standing still.",
	},
	["cls.mage.muse.006"] = {
		"snaps {g:his|her} fingers absently, and a small flame appears, considers the world, and goes out.",
		"traces a few lines in the air while thinking, leaving a faint shimmer that lingers longer than it should.",
		"frowns at a page of tiny, cramped notes, crosses something out, then writes it again exactly as before.",
	},
	["cls.mage.muse.007"] = {
		"The more I learn, the fewer people I can explain it to.",
		"Long hours over books make for short conversations. I've forgotten how to talk about anything else.",
	},
	["cls.mage.muse.008"] = {
		"Knowledge is the only thing I carry that gets lighter the more of it I have.",
		"Teach me something today, world. I'll pay attention, I promise.",
	},
	["cls.mage.muse.009"] = {
		"Fire wants to spread, frost wants to hold still. I spend my days keeping both from getting their way.",
		"Frost is the patient one. Fire never learned to wait. I like them both, which says something about me.",
		"Arcane is the strangest of the three. Fire and frost are things; the arcane is the reason things are.",
	},
	["cls.mage.muse.010"] = {
		"If I had a copper for every time someone asked me to light their pipe, I'd buy a tower.",
		"No, I can't conjure gold. If I could, do you think I'd be out here?",
		"Mages are terribly misunderstood. Mostly because we talk too fast.",
	},
	["cls.mage.quest_complete.001"] = {
		"Done, and I only set one thing on fire. By accident.",
		"Finished. I'd have preferred payment in books, but coin will do.",
		"Another errand done. Remind me why I didn't simply teleport here.",
	},
	["cls.mage.quest_complete.002"] = {
		"A task closed, and I learned two things nobody asked me to. The best kind of errand.",
		"They paid for the result. The curiosity I satisfied for free.",
		"Every errand teaches something, even the dull ones. This one taught me patience, mostly.",
	},
	["cls.mage.quest_complete.003"] = {
		"jots a short line in a small notebook, underlines it twice, and snaps the book shut.",
		"tucks the reward away and, absent-mindedly, conjures a cup of water to celebrate.",
		"makes a small, satisfied flourish with one hand, and a few sparks drift down and wink out.",
	},
	["cls.mage.quest_progress.001"] = {
		"Part one solved. The rest is just a longer equation.",
		"Progress. Slow, measurable and deeply satisfying, like a good experiment.",
	},
	["cls.mage.rezother.001"] = {
		"Not my art, this. Breathe anyway. Please.",
		"I'm no healer, and death is no lecture hall. Still: up you get.",
		"Wake up. I'd hate to explain to the others that I tried my best.",
	},
	["cls.mage.threat.001"] = {
		"I can make you a sheep faster than you can blink. Shall we test it?",
		"Careful. I've turned braver things than you into something with wool.",
		"Do go on. I'm deciding between the ice and the grill.",
	},
	["cls.mage.threat.002"] = {
		"I know words that unmake things. I'd rather not waste one on you.",
		"Leave. I'm told my temper and my fire share a room.",
	},
	["cls.mage.victory.001"] = {
		"Hypothesis confirmed. Please hold your applause; I'm still a little singed.",
		"And that, class, is why we don't interrupt a mage mid-sentence.",
		"Elegant? No. Effective? Very. I'll take it.",
	},
	["cls.mage.victory.002"] = {
		"Mana low, head buzzing. Sit, drink, think. In that order.",
		"Every victory costs a little focus. I'll be useless for a minute, and that's fine.",
		"Done. Now the quiet part, where I wait for my thoughts to stop ringing.",
	},
	["cls.mage.victory.003"] = {
		"pats out a small smoldering spot on {g:his|her} sleeve with great dignity.",
		"brushes a thin crust of rime from {g:his|her} gloves and straightens a crooked hem.",
		"blows on both fingertips as if they were a little too warm, then tucks them into the sleeves.",
	},
	["cls.mage.victory.004"] = {
		"Instructive. I'll write that one down before the details fade.",
		"I learned something just now. It cost the other side considerably more.",
		"Note to self: that worked. Try not to look surprised next time.",
	},
	["cls.mage.victory.005"] = {
		"Power is easy to admire from the inside. I try to remember how it looks from the other end.",
		"There's always a moment, after, when the craft feels too easy. I don't trust that moment.",
		"Ash and silence. The arcane doesn't care which side it served. I have to care for it.",
	},
	["cls.mage.victory.006"] = {
		"Was that it? I prepared three formulas and only needed one.",
		"I'd call that a demonstration rather than a fight.",
		"Well. That was shorter than my introduction.",
	},
	["cls.mage.victory.007"] = {
		"Quick, at least. I made sure of that. It's the only kindness this craft has in a fight.",
		"Such a waste. I'd have liked to understand it first, and now there's nothing left to ask.",
	},
	["cls.mage.victory.008"] = {
		"A few words, a steady will, and chaos sits down. I never tire of it.",
		"This is what the long hours were for. Every one of them.",
	},
	["cls.mage.buff.w02.01"] = {
		"A little extra wit, applied. Side effects may include noticing things and correcting people.",
		"There. Your thoughts should run a touch faster now. Try to point them somewhere useful.",
	},
	["cls.mage.heal.w02.01"] = {
		"eyes the closing wound with professional suspicion, as if it had skipped a step in the formula.",
		"inspects the mended skin, clearly unconvinced that it has followed proper procedure.",
	},
	["cls.mage.attack.w06.001"] = {
		"Raw arcane. No flavor, all force.",
		"Pure craft, nothing added.",
		"Straight from the source.",
	},
	["cls.mage.attack.w06.002"] = {
		"Let it catch. Fire knows the rest.",
		"Lit. Now keep the pressure on.",
	},
	["cls.mage.attack.w06.003"] = {
		"lets the cold gather in {g:his|her} palms until the air itself turns white, then releases it.",
		"sends the cold out with a short, flat gesture, like closing a drawer.",
	},
	["cls.mage.attack.w06.004"] = {
		"And another. I have a whole syllabus.",
		"Next formula. Try to keep up.",
		"Page two of the lesson.",
	},
	["cls.mage.attack.w06.005"] = {
		"Cast, step, cast. Never stand where the last spell left me.",
		"Mana spent, mana counted. On to the next.",
	},
	["cls.mage.battle.w06.001"] = {
		"Robes, a book and a bad temper. You picked the wrong traveler.",
		"Yes, it's only cloth. No, that won't help you as much as you think.",
		"I know how this looks: a robe and no armor. Look again in a moment.",
	},
	["cls.mage.battle.w06.002"] = {
		"Check the reserve. Whatever's in the well, a cool head makes it last.",
		"Mana before anything. I can see the enemy; the reserve I have to feel.",
		"A spell half-cast is mana thrown away. Finish what I start.",
	},
	["cls.mage.battle.w06.003"] = {
		"Fire, I think. Today I'm in no mood for subtle.",
		"Let's skip the delicate formulas. Today calls for something that burns.",
		"Something with flame in it, I think. It suits my mood.",
	},
	["cls.mage.battle.w06.004"] = {
		"Frost, I think. You have the look of something that should slow down.",
		"I'll go cold on this one. Everything is easier to argue with when it moves slowly.",
		"Cold, then. Let's take the hurry out of you.",
	},
	["cls.mage.battle.w06.005"] = {
		"No fire, no frost this time. Just the arcane, plain and unvarnished.",
		"Let's do this in raw arcane. It's rude, but it's honest.",
		"Neither hot nor cold today. Just the force underneath both.",
	},
	["cls.mage.battle.w06.006"] = {
		"If it closes in: the nova, three steps back, then begin again. Simple. Remember it's simple.",
		"Let it come. Ice underfoot, and I'm already walking away.",
		"The plan: freeze the ground, open the distance, cast from there. No improvising until the plan fails.",
	},
	["cls.mage.battle.w06.007"] = {
		"Go on, close the gap. I'll just put it back.",
		"Charge if you like. I'll be somewhere else by the time you arrive.",
	},
	["cls.mage.battle.w06.008"] = {
		"draws a quick sigil in the air with two fingers, and it hangs there glowing for a heartbeat before fading.",
		"tugs both sleeves back past the wrists, the way a scribe does before a long page.",
		"opens one hand, and something gathers in the palm that has not yet decided whether to be flame or frost.",
	},
	["cls.mage.battle.w06.009"] = {
		"Plate would have been kinder to you. Cloth hits back harder.",
		"The robe fools everyone. Every single time.",
		"You've mistaken soft cloth for a soft target. Common error.",
	},
	["cls.mage.battle.w06.010"] = {
		"One solid blow would fold me in half. So no solid blows. That's the entire strategy.",
		"Cloth stops nothing. Every plan I make starts from that.",
		"Next to a warrior I'm made of paper. Paper that burns other things, but still paper.",
	},
	["cls.mage.battle.w06.011"] = {
		"Last chance to stay on two legs. After that, I make no promises about the number.",
		"You could leave as you are, or leave as livestock. Choose, but briefly.",
	},
	["cls.mage.battle.w06.012"] = {
		"Easy now. I can make you something with much less bite.",
		"All this fuss. A sheep makes no fuss at all. Think it over.",
	},
	["cls.mage.battle.w06.013"] = {
		"Front line, keep the enemy busy. From back here, I'll close the matter.",
		"Hold its eyes on you a moment. I'll see that the moment is short.",
	},
	["cls.mage.battle.w06.014"] = {
		"The mana is a purse, not a river. Spend it like it has a bottom, because it does.",
		"Save the costly formulas for the moment they'll actually end something.",
	},
	["cls.mage.battle.w06.015"] = {
		"Let's find out what you're made of. I mean that rather literally.",
		"Hold still. I'd like a closer look at your composition. From a sensible distance.",
		"Curious. Let's take a closer look, from exactly where I'm standing.",
	},
	["cls.mage.battle.w06.016"] = {
		"A real opponent. Good: every formula I know, in the proper order.",
		"Strong one. Fine. I'll need everything, and I'll need it in sequence.",
	},
	["cls.mage.battle.w06.017"] = {
		"Probably too much for me. So I'll need my head more than my luck.",
		"Above my weight. Keep the distance, waste nothing, and leave the moment it turns.",
	},
	["cls.mage.battle.w06.018"] = {
		"First chapter material. I'll keep it short.",
		"You'd barely fill a footnote. Let's not make this a long one.",
	},
	["cls.mage.battle.w06.019"] = {
		"Dead already, and still up and about. Let me fix the second part.",
		"Whoever brought you back did sloppy work. I'll correct it.",
	},
	["cls.mage.battle.w06.020"] = {
		"An elemental. You're nothing but magic holding a shape. So am I, on a good day.",
		"Raw element, badly bound. I could almost admire the work, if it weren't trying to kill me.",
	},
	["cls.mage.battle.w06.021"] = {
		"Gears and rivets. No mind to confuse, then. Just heat, cold and patience.",
		"A machine. Metal goes brittle in the cold, and it hates sudden heat. I happen to carry both.",
	},
	["cls.mage.battle.w06.022"] = {
		"A demon. I know the sort of caster who calls your kind up. I'm the other sort.",
		"All that fury. Unpleasant, but even you obey the laws of magic.",
	},
	["cls.mage.battle.w06.023"] = {
		"lets the cold gather around {g:his|her} fingers until frost feathers the cuffs of the robe.",
		"rolls a small coal of fire idly across {g:his|her} knuckles, the way others crack their joints.",
		"squares {g:his|her} feet, finds the distance with a glance, and lifts one hand as if asking a question.",
	},
	["cls.mage.battle.w06.024"] = {
		"Fire is quicker. Frost is safer. Arcane is louder. Choose, and stop admiring the choice.",
		"Which school today? The one that ends it before it reaches me.",
		"Pick a school and commit. Dithering is how mages get bitten.",
	},
	["cls.mage.battle.w06.025"] = {
		"Please keep back. I'm told I'm dangerous when crowded.",
		"Personal space, if you don't mind. Things near me tend to catch fire.",
		"Stay over there. It's healthier for you.",
	},
	["cls.mage.battle.w06.026"] = {
		"I didn't come out from behind the books to run from the first thing with an opinion.",
		"Plenty of things out here would like to see a scholar fall. Not today.",
		"I may look like I belong in a library. I belong here too.",
	},
	["cls.mage.battle.w06.027"] = {
		"The old masters warn that the arcane feels best when you need it most. They mean it as a warning.",
		"Draw only what this needs. The rest of the power can wait outside, however it knocks.",
		"Careful. The power is cheap now and expensive later.",
	},
	["cls.mage.battle.w06.028"] = {
		"Ten paces, please. I do my best work at the length of a lecture hall.",
		"The perfect range is about where you're standing. Don't ruin it.",
		"Closer is worse for both of us. Mostly for you.",
	},
	["cls.mage.battle.w06.029"] = {
		"I'll give you one warning, which is one more than the fire will.",
		"Turn around now. Once I start, the formula finishes itself.",
		"I'd rather not. You're making me.",
	},
	["cls.mage.battle.w06.030"] = {
		"pushes the sleeves up, glances at the enemy, and sighs like a tutor handed a very poor essay.",
		"marks the distance to the foe with a small, precise nod, as though checking a figure in a ledger.",
	},
	["cls.mage.battle.w06.031"] = {
		"One spark, well placed, settles most arguments. Let's see if you're the exception.",
		"Today I'm in the mood for fire. You'll enjoy it less than I will.",
		"A small flame first. I can always make it larger.",
	},
	["cls.mage.battle.w06.032"] = {
		"Slow the foe, widen the gap, then the heavy work. In that order, even when it's frightening.",
		"Three things to watch: the distance, the mana, and whatever it does next.",
		"Mind the ground behind me. Every step back has to land somewhere.",
	},
	["cls.mage.battle.w06.033"] = {
		"Before we start: I accept no responsibility for scorching, frostbite, or sudden surprise.",
		"Fair warning: my results are excellent and my manners are terrible.",
		"Any complaints may be submitted in writing. Afterward.",
	},
	["cls.mage.battle.w06.034"] = {
		"You can see the robe. You know exactly what's coming. Run, if you're wise.",
		"No duel rules out here. No one calls time, and I don't stop at first touch.",
	},
	["cls.mage.battle.w06.035"] = {
		"If the well runs dry, Evocation can fill it again. Better not to need it in the middle of this.",
		"Mana Shield if it gets close, Evocation if it drags on. I hope it does neither.",
	},
	["cls.mage.battle.w06.036"] = {
		"Ever fought a mage before? It's a brief education.",
		"First time against someone like me? I'll keep the lesson short and memorable.",
	},
	["cls.mage.battle.w06.037"] = {
		"Steady hands. Clean syllables. The rest follows.",
		"Speak it clearly. A mumbled formula is how apprentices end up in the infirmary.",
	},
	["cls.mage.battle.w06.038"] = {
		"No armor, no shield, just what I've learned. It's more than enough.",
		"Everything I carry is in my head. Try taking that from me.",
		"The robe is only cloth. What's under it has read a great deal.",
	},
	["cls.mage.battle.w06.039"] = {
		"glances once at the enemy, once at the ground between them, and starts to speak in a low, measured voice.",
		"flexes {g:his|her} fingers one by one, and a faint crackle follows each of them.",
		"sets {g:his|her} feet apart and lifts one palm, and a low hum rises from nowhere in particular.",
	},
	["cls.mage.battle.w06.040"] = {
		"I was halfway through a thought. Now I'm annoyed.",
		"I had a perfectly good idea a moment ago. You chased it off. Unforgivable.",
	},
	["cls.mage.battle.w06.041"] = {
		"First spell is a question. How it reacts is the answer.",
		"Open with something cheap and watch. Everything shows its weakness, if you look.",
	},
	["cls.mage.battle.w06.042"] = {
		"Fire, frost or arcane? I'd let you choose, but you'd choose badly.",
		"Three schools, and you'll get a taste of whichever I'm in the mood for.",
		"Let's see which school you dislike most.",
	},
	["cls.mage.battle.w06.043"] = {
		"Whatever happens, keep it out of arm's reach. Arm's reach is where people like me end.",
		"If it reaches me, the robe won't argue on my behalf.",
	},
	["cls.mage.battle.w06.044"] = {
		"By word and will. Let's begin.",
		"Mind clear, hands ready. Let the lesson begin.",
		"Attend, then. This is the practical part.",
	},
	["cls.mage.battle.w06.045"] = {
		"Mind the sparks. Some of them are meant for you, and some are just enthusiasm.",
		"If the air starts to crackle, that's me getting started.",
	},
	["cls.mage.buff.w06.001"] = {
		"traces a quick figure in the air, and a pale violet shimmer settles like dust in lamplight, then fades.",
		"speaks three soft syllables, and for a moment the air around the gesture glows faintly before the working sinks in.",
		"draws a slow circle with two fingers; the arcane gathers there, brightens once, and is gone.",
	},
	["cls.mage.buff.w06.002"] = {
		"A small working, cheaply made and quickly gone. The kind of spell that never makes a story, and always helps.",
		"Not every spell has to be loud. Some of the best simply settle in and get on with it.",
		"A little mana, well placed. I'd rather spend it like this than on fireworks.",
	},
	["cls.mage.buff.w06.003"] = {
		"There. Arcane work of the highest quality, and nobody will ever see it.",
		"Invisible, unglamorous, and absolutely correct. My favorite kind of spell.",
		"Another spell nobody will thank me for. That's how you know it's the useful kind.",
	},
	["cls.mage.buff.w06.004"] = {
		"Laying a working on someone is different from hurling one at a foe. It has to be invited, not forced.",
		"Wards and gifts are a gentler grammar than fire. Same words, softer endings.",
		"Fire is spoken against something. This is spoken for something. The difference is all in the wrist.",
	},
	["cls.mage.buff.w06.005"] = {
		"Clarity, poured in like cold water. The world's edges sharpen a little.",
		"The thoughts line up straighter, like books pushed back onto a shelf.",
		"A touch more wit in the world. It can always use it.",
	},
	["cls.mage.buff.w06.006"] = {
		"Your head should feel a little roomier now. Do try to furnish it well.",
		"Sharper thoughts for you. Spend them on something better than worrying.",
		"Now you'll spot the trap a heartbeat sooner. You may thank me then.",
	},
	["cls.mage.buff.w06.007"] = {
		"{target}, may your thoughts stay quick and your judgment quicker.",
		"A clear head for you, {target}. In this work it's worth more than armor.",
		"For you, {target}: a little more light behind the eyes.",
	},
	["cls.mage.buff.w06.008"] = {
		"touches two fingers to a brow, murmuring, and the eyes beneath seem for a moment to brighten.",
		"speaks a short phrase, and a faint violet glow passes over the forehead it was meant for.",
		"lays a hand briefly over a brow, and when it lifts, the face beneath looks a shade more awake.",
	},
	["cls.mage.buff.w06.009"] = {
		"I give clarity away so easily. Pity it doesn't work on regrets.",
		"A spell for a sharper mind. If only there were one for a quieter one.",
		"Sharp wits are a gift. Knowing what to do with them is not something I can cast.",
	},
	["cls.mage.buff.w06.010"] = {
		"Hold still a moment. There, that's yours now.",
		"Don't mind the tingle. It's on your side.",
		"Done. You won't feel much, but it'll be there when it matters.",
	},
	["cls.mage.buff.w06.011"] = {
		"Amplify Magic: every heal goes further, and so does every curse. A generous spell with no judgment at all.",
		"Louder magic, both ways. Wonderful with a good healer nearby, regrettable against a pack of casters.",
		"This ward makes every spell land harder. I try to cast it when the friends are the ones doing the casting.",
	},
	["cls.mage.buff.w06.012"] = {
		"Dampen Magic: hostile spells land softer. Healing does too, sadly. Nothing comes free.",
		"A muffling ward. Fire and frost slide off a little, and so do the kind spells. Choose your fights.",
		"Fewer burns from enemy casters, slower mending from friendly ones. A trade, like everything in this craft.",
	},
	["cls.mage.buff.w06.013"] = {
		"That'll soften whatever the casters throw at you. Healers will have to work harder; tell them it was me.",
		"A muffling ward for you. Spells will hurt less. The healing will help less too, so no carelessness.",
		"Keep that ward close. It's no use against swords, only against the clever ones with books.",
	},
	["cls.mage.buff.w06.014"] = {
		"Amplified. Every heal on you will count for more. So will the bad news, so stay clear of the casters.",
		"There. Healers will love you now. Enemy mages will love you too, in a less pleasant way.",
	},
	["cls.mage.buff.w06.015"] = {
		"Spells that help age better than spells that harm. Nobody remembers a fireball fondly.",
		"I like the quiet spells. They ask little and leave something behind besides ash.",
		"Of everything I cast, this is the spell least likely to be remembered and most likely to have mattered.",
	},
	["cls.mage.buff.w06.016"] = {
		"Intellect, applied. The world is now marginally better informed.",
		"Some days the most useful thing a mage can do is make someone a little less dim.",
		"Wit for the road. It wears off whether anyone uses it or not.",
	},
	["cls.mage.buff.w06.017"] = {
		"Clear heads, all of you. Let's not waste them.",
		"Brilliance for the whole group. Try to think in the same direction for once.",
	},
	["cls.mage.buff.w06.018"] = {
		"finishes the gesture with a small flick of the wrist, the way a scribe dots the last letter.",
		"lowers the hand slowly, as if setting something fragile down on a table.",
		"checks the work with a critical squint, nods, and moves on.",
	},
	["cls.mage.lowhp.w06.001"] = {
		"Ah. This is where cloth shows its limits.",
		"And here's the trouble with dressing for study instead of battle.",
		"Lesson relearned: cloth keeps off the cold and nothing else.",
	},
	["cls.mage.lowhp.w06.002"] = {
		"Out. Now. Think about the rest from farther away.",
		"Get out of reach first. Then be clever.",
	},
	["cls.mage.lowhp.w06.003"] = {
		"Ice underfoot, then walk away. Don't run; running ruins the next cast.",
		"The nova, then distance. Every second of ice is another second of life.",
		"Ice, then out of reach. The wound can wait.",
	},
	["cls.mage.lowhp.w06.004"] = {
		"All right, mana, you'll have to take the blows now.",
		"Shield up, paid from the reserve. Expensive, but cheaper than dying.",
	},
	["cls.mage.lowhp.w06.005"] = {
		"Not here. Not at the hands of something that doesn't even know my name.",
		"I have too many unfinished notes to end in the dust.",
		"Not over a fight this dull. I deserve a better ending than that.",
	},
	["cls.mage.lowhp.w06.006"] = {
		"You've cornered me. Bad idea: this is when I stop being reasonable.",
		"Hurt me again and I'll stop being careful with the formulas.",
		"Fine. No more polite spells.",
	},
	["cls.mage.lowhp.w06.007"] = {
		"staggers back a step, one hand pressed to {g:his|her} side, the other still shaping a spell.",
		"loses the thread of a formula, catches it again, and keeps going through gritted teeth.",
		"stumbles, robe torn at the hem, and somehow keeps both hands raised.",
	},
	["cls.mage.lowhp.w06.008"] = {
		"Panic wastes mana. Slow the syllables down. Clean casts only.",
		"A fumbled spell now costs more than the wound. Steady.",
		"Shaking hands cast crooked. Hold them still. Hold.",
	},
	["cls.mage.lowhp.w06.009"] = {
		"A note for whoever comes after me: I don't recommend this part.",
		"Strike this from the experiment. Strike it entirely.",
	},
	["cls.mage.lowhp.w06.010"] = {
		"My heart is louder than the spell. Quiet it. Speak over it.",
		"Warm blood on the robe. Mine. Focus anyway.",
	},
	["cls.mage.lowhp.w06.011"] = {
		"This body has been ruined once already. I'm not letting it happen a second time out here.",
		"Dead flesh tears like any other. Mind it; there's no spare.",
	},
	["cls.mage.lowhp.w06.012"] = {
		"At the edge, a mage still has words left. Here are mine.",
		"Everything I have left goes into this next one.",
		"Down to the last pages of me. Let them be good ones.",
	},
	["cls.mage.lowhp.w06.013"] = {
		"Choose now: one last big gamble, or a careful retreat while I still can.",
		"Every spell from here has to count. There may not be a second try.",
		"One spell to end it or one step to escape. No time for both.",
	},
	["cls.mage.lowhp.w06.014"] = {
		"A little help over here? The walking library is coming apart.",
		"Anyone who can mend, over here! The one in cloth. Yes, me.",
	},
	["cls.mage.lowhp.w06.015"] = {
		"sways on {g:his|her} feet, blinks hard, and forces the next incantation out word by word.",
		"drops to one knee, then rises again, still murmuring the formula.",
	},
	["cls.mage.lowhp.w06.016"] = {
		"For the record, I'm built for libraries, not for this.",
		"This is why mages stand at the back. I'd like to return there.",
	},
	["cls.mage.lowhp.w06.017"] = {
		"Wool. Make it wool, and use the seconds to think.",
		"The sheep, now. Then bandage, potion, whatever's to hand. Buy the time first.",
	},
	["cls.mage.muse.w06.001"] = {
		"Some pages I've read a dozen times, and on the thirteenth they still tell me something new. I don't know if that's the book or me.",
		"I keep rereading the same chapter on wards. It hasn't changed. I have, a little, each time.",
		"A good spellbook isn't finished when you finish it. It waits for you to become someone who can read it properly.",
	},
	["cls.mage.muse.w06.002"] = {
		"The arcane doesn't tempt the way people think. It doesn't whisper. It just makes the next working a little easier than the last, and lets you draw your own conclusions.",
		"Nobody warns you that power feels like good sense. Each step further seems perfectly reasonable at the time.",
		"The masters in the city say the craft eats those who love it too much. I love it exactly enough. I tell myself that often.",
	},
	["cls.mage.muse.w06.003"] = {
		"I've conjured enough water this week to float a boat. Nobody has thanked the water.",
		"Fresh water, from nothing, on demand. And still someone asks whether it's been boiled.",
		"Conjured water is perfectly clean. Cleaner than any well you've drunk from. Please stop sniffing it.",
	},
	["cls.mage.muse.w06.004"] = {
		"When the mana runs low, the world goes flat, like a tune played without the low notes. I've learned to notice it before it gets that far.",
		"Running dry isn't pain, exactly. It's more like reaching for a word you use every day and finding nothing there.",
		"Empty of mana, I'm just someone in a robe with opinions. It's humbling. I should be humbled more often.",
	},
	["cls.mage.muse.w06.005"] = {
		"conjures a small loaf, turns it over with a critical eye, and eats it anyway.",
		"produces a round of bread out of thin air and breaks it in half, offering the larger piece to no one in particular.",
		"makes a loaf appear, raps it with a knuckle like a carpenter testing a beam, and seems satisfied.",
	},
	["cls.mage.muse.w06.006"] = {
		"Fire, frost, arcane: three dialects of one language. I'm fluent in none of them yet, and I get by in all three.",
		"Fire is the easiest to learn and the hardest to put down. Frost is the reverse. The arcane is hard both ways.",
		"Each school has its own manners. Fire interrupts, frost waits its turn, the arcane answers a question you didn't ask.",
	},
	["cls.mage.muse.w06.007"] = {
		"People think a mage's life is all fireballs. It's mostly reading small print by bad light.",
		"Most of this craft is footnotes. Nobody puts footnotes in the stories.",
		"The glamorous part takes a second. The other ten years are spent arguing with a book.",
	},
	["cls.mage.muse.w06.008"] = {
		"Dalaran has opened its dome, they say, with the mending only half done. I like a city that lets itself be seen in its work clothes.",
		"The Kirin Tor are rebuilding, or so the scholars claim. A city of mages, broken by things stronger than mages. That thought keeps me humble.",
		"Whatever happened at Dalaran, the books that survived must be worth more than gold. I'd give a great deal for an afternoon among them.",
	},
	["cls.mage.muse.w06.009"] = {
		"Hours of study leave a particular kind of quiet behind them. I carry it around for a while afterward, like a smell of dust.",
		"After a long session with the books, other people's voices sound too loud for a while. It passes. Mostly.",
		"Study is a room with one chair. I chose it, and most days I'd choose it again.",
	},
	["cls.mage.muse.w06.010"] = {
		"Bread and water, conjured fresh. The menu has never changed, and it never will.",
		"Whoever's hungry: there's conjured bread. Whoever's picky: there's the walk to the next inn.",
		"I take no requests for flavors. Conjuring is a craft, not a kitchen.",
	},
	["cls.mage.muse.w06.011"] = {
		"Evocation is the strangest rest there is: sitting perfectly still while the mana pours back in like water into a dry cistern.",
		"When I evoke, I stop being a person for a while and become a vessel. It isn't unpleasant. That's the worrying part.",
		"Eight seconds of stillness, and I'm full again. I wish the rest of life refilled so obligingly.",
	},
	["cls.mage.muse.w06.012"] = {
		"People call polymorph cruel. It's the gentlest spell I know. Ask anyone who came out of it without a scratch.",
		"A sheep can't hold a grudge for long. That's half of why the spell works so well.",
	},
	["cls.mage.muse.w06.013"] = {
		"Old places hold magic the way stones hold the day's heat. You can feel it seeping out if you stand still long enough.",
		"Some ground feels crowded with old workings, and some feels swept clean. I've never learned to tell why, and I keep trying.",
		"There are spots in this world where the air feels thinner to the mind, as if someone spent all its magic long ago and never paid it back.",
	},
	["cls.mage.muse.w06.014"] = {
		"I can light a campfire with a word. I still carry flint, out of respect for tradition. And for when I'm tired.",
		"Lighting a fire with magic is easy. Lighting a small fire with magic, that's the advanced course.",
		"Ask a mage to light a candle and you'll find out how much self-control they really have.",
	},
	["cls.mage.muse.w06.015"] = {
		"Every spell takes something from the caster. Usually it's only mana. The masters warn that sometimes it's harder to say what it was.",
		"The craft keeps a ledger I can't read. I just hope the sums come out in my favor at the end.",
		"The old mages look tired in a particular way, as if they lent something years ago and never got it back.",
	},
	["cls.mage.muse.w06.016"] = {
		"turns a hand palm up and lets a tiny mote of frost spin above it, slowly, like a thought being weighed.",
		"draws a circle in the air with one finger; for a heartbeat it hangs there, violet and exact, before unraveling.",
		"murmurs a single syllable and watches the air ahead shiver, then settle.",
	},
	["cls.mage.muse.w06.017"] = {
		"The trainers sell knowledge one spell after another, for a fee. Fair, I suppose. Someone paid far more for it before me.",
		"Each new formula costs coin, then weeks of practice, then a few singed sleeves. By the end it almost feels like I invented it.",
		"The first time a new spell works, it feels borrowed. By the hundredth, it's mine. Somewhere in between it changes hands.",
	},
	["cls.mage.muse.w06.018"] = {
		"Reagents, robes, books, training fees. Magic is a fine career if you happen to be rich already.",
		"The arcane is free. Everything you need to use it properly costs a fortune.",
		"Somewhere a mage is getting rich. I'd like to meet them and ask how.",
	},
	["cls.mage.muse.w06.019"] = {
		"Cloth and thought: that's all that stands between me and the world's teeth. Most days it's enough. I try not to count the other days.",
		"I chose the craft that keeps its back to a wall and its eyes on the distance. Braver people choose otherwise. I'm still here.",
		"The ones in plate laugh at cloth. They also stand in front, which is where the laughing usually stops.",
	},
	["cls.mage.muse.w06.020"] = {
		"The scholars write of lines of power running under the land like veins under skin. I think I've felt one, now and then: a pull underfoot, like a current around the ankles.",
		"Under all this ground the old currents still run. The craft is learning to drink from them without being swept away.",
		"The deepest magic in the world isn't in any tower. It's underfoot, and it has been patient for a very long time.",
	},
	["cls.mage.muse.w06.021"] = {
		"Blink is wonderful. I only wish it let me choose where I land.",
		"Twenty yards, straight ahead, no questions asked. Blink is the most honest spell I know.",
		"The trick with Blink is facing the right way before you cast it. Everything else is detail.",
	},
	["cls.mage.muse.w06.022"] = {
		"I still practice the first spells I ever learned, the small ones. A cracked foundation shows in every floor above it.",
		"Masters are only apprentices who never stopped doing the boring exercises.",
		"The easy spells are where the bad habits hide. I go back to them slowly, the way a scribe goes back to the alphabet.",
	},
	["cls.mage.muse.w06.023"] = {
		"I wear a coat of frost to fight in. Nobody believes how much of my coin goes on woolen socks.",
		"Frost on my shoulders, frost on my sleeves. Every innkeeper asks me to stand away from the ale.",
		"Frost Armor keeps the blows off. It also keeps the conversation short.",
	},
	["cls.mage.muse.w06.024"] = {
		"There's a moment in every fire spell when it wants to keep going. Letting it go is easy. Calling it back is the craft.",
		"Fire is honest about what it wants: everything. The trick is never to agree with it.",
		"Fire never sulks and never forgives. Of all my tools, it's the one I watch most closely.",
	},
	["cls.mage.muse.w06.025"] = {
		"Frost teaches stillness. Hold a thing cold enough and it stops arguing.",
		"I like the sound frost makes as it forms: a small, dry crackle, like a decision being made.",
		"Cold is only the absence of hurry. Frost spells are a way of telling the world to wait.",
	},
	["cls.mage.muse.w06.026"] = {
		"Fire burns and frost binds, but the arcane simply rearranges. That's the one that keeps me awake, thinking.",
		"The arcane has no color of its own. We call it violet because we have to call it something.",
		"Pure arcane feels like the moment before a word is spoken: everything possible, nothing chosen.",
	},
	["cls.mage.muse.w06.027"] = {
		"My pack is half spellbook by weight. The other half is notes about the spellbook.",
		"Other people carry rope and rations. I carry three books, a pot of ink and the faint hope of a dry corner to read them in.",
	},
	["cls.mage.muse.w06.028"] = {
		"counts silently on {g:his|her} fingers, loses track, and starts again from the thumb.",
		"flips through a small book of notes, finds the dog-eared page, and reads it with lips moving soundlessly.",
		"sketches a diagram on the back of a scrap of parchment, frowns at it, and adds an arrow pointing nowhere in particular.",
	},
	["cls.mage.muse.w06.029"] = {
		"Sometimes I cast the simplest spell just to watch it work. It never stops being astonishing that it does.",
		"I've cast this little cantrip a thousand times, and some part of me still holds still when it takes.",
		"Wonder wears thin in most trades. In this one, it grows back.",
	},
	["cls.mage.muse.w06.030"] = {
		"I can be home in ten seconds, provided home is a capital and I've bought the rune.",
		"Teleportation: the fastest way to travel, and the most expensive way to forget something at the inn.",
		"Every time I teleport I leave a little dignity behind. And usually a cup of something.",
	},
	["cls.mage.muse.w06.031"] = {
		"The old warnings speak of mages who drank magic like wine until they couldn't stop. I count my cups. I'm told that's how it starts, too.",
		"There's a hunger the craft can wake, the masters say, that no conjured bread will ever fill. I pay attention to what my hands reach for when they're idle.",
		"Some days I catch myself casting for no reason but the feel of it. Then I put my hands in my sleeves and wait for it to pass.",
	},
	["cls.mage.muse.w06.032"] = {
		"With Detect Magic I see the world's hidden seams: a charm on a bracelet, a ward on a door, a curse nobody admitted to. Most days I'd rather not know.",
		"It's remarkable how much of the world is enchanted when you bother to look, and how little of it anyone remembers enchanting.",
	},
	["cls.mage.muse.w06.033"] = {
		"One day I'll write a page someone else has to study. That's the whole of my ambition.",
		"Somewhere there's a spell nobody has found yet. I intend to be standing nearby when it turns up.",
		"I'd like my name in the margin of one good book. Not the cover. The margin is where the real work is.",
	},
	["cls.mage.muse.w06.034"] = {
		"Sit, conjure, drink, wait. The rhythm of a mage's day has more pauses than anyone admits.",
		"Half of this craft is sitting down with a conjured drink, waiting for the mind to fill back up.",
		"Fight, then drink. Fight, then eat. There's no glory in it, but there's no skipping it either.",
	},
	["cls.mage.muse.w06.035"] = {
		"Everything I own smells faintly of scorch. I've stopped apologizing for it.",
		"My robes have more little burn holes than buttons. I call it ventilation.",
	},
	["cls.mage.muse.w06.036"] = {
		"A spell is half meaning and half sound. Get the meaning right and the sound wrong, and nothing happens; or worse, something does.",
		"The syllables of a formula are older than anyone who speaks them. I try to say them politely.",
	},
	["cls.mage.muse.w06.037"] = {
		"They say the master of Naxxramas was once a respected mage of Dalaran who went looking in the wrong books. Every student should hear that story once a year.",
		"The Scourge's necromancy began with a mage who wanted to know more, the old scholars say. I want to know more. I think about that.",
	},
	["cls.mage.muse.w06.038"] = {
		"I'm a scholar of the arcane, not a well. Though I grant the difference is getting harder to see.",
		"If one more person hands me an empty flask without a word, I'm conjuring them a very small cloud.",
	},
	["cls.mage.muse.w06.039"] = {
		"People step a little back from a mage, even friendly people. They don't mean to. I'd do the same.",
		"Folk watch my hands when I talk. I've stopped gesturing much. It makes conversations calmer.",
	},
	["cls.mage.muse.w06.040"] = {
		"A mage's courage isn't loud. It's staying calm enough to finish the sentence.",
		"Fear makes the hands shake, and shaking hands spoil formulas. So I don't get to be afraid until later.",
		"Brave mages are the ones who keep their voice level. The rest is theater.",
	},
	["cls.mage.muse.w06.041"] = {
		"I write everything down. Half of it is useless, and I can never tell in advance which half.",
		"My notes are a tangle of arrows, crossings-out and words in three hands, all of them mine on different days.",
		"If I lost my notes, I'd lose a year. I keep them closer than my coin.",
	},
	["cls.mage.muse.w06.042"] = {
		"conjures a cup of water, drinks it in one long pull, and conjures another without pausing.",
		"sits down for a moment, a conjured flask in hand, and stares into the middle distance, waiting for the mind to catch up.",
		"rubs both temples with two fingers, the way a scholar does after too many pages.",
	},
	["cls.mage.muse.w06.043"] = {
		"Mana gems: the craft's answer to the question, what if I could keep a spare thought in my pocket?",
		"I carry my reserves in a little stone that glows. Someday someone will try to buy it as jewelry, and I'm not sure I'll say no.",
	},
	["cls.mage.muse.w06.044"] = {
		"A kettle boils by fire, a mill turns by wind. Magic only does the same things without asking permission.",
		"Strip away the robes and the jargon and magic is just persuasion. The world is reasonable, if you speak its language.",
	},
	["cls.mage.muse.w06.045"] = {
		"Slow Fall makes every cliff an invitation. I'm learning to decline most of them.",
		"With a feather and the right words, I come down like a leaf. Undignified, but in one piece.",
	},
	["cls.mage.muse.w06.046"] = {
		"I could burn down a barn from where I stand. Knowing that, every single day, and choosing not to: that's the real discipline.",
		"The craft hands you the means to ruin things before it teaches you why you shouldn't. The order ought to be reversed.",
		"Destruction is the first thing the craft gets good at, and the last thing it should be proud of.",
	},
	["cls.mage.muse.w06.047"] = {
		"Here, take some. Conjured bread is the one gift I can always afford.",
		"Hungry? I've got bread, made fresh a moment ago. It's the least magical thing I do, and the most welcome.",
	},
	["cls.mage.muse.w06.048"] = {
		"Concentration is a muscle nobody sees. Mine aches more than my legs at the end of a day.",
		"Holding a spell steady while the world shouts at you is the whole of the training. The rest is vocabulary.",
	},
	["cls.mage.muse.w06.049"] = {
		"Ask a soldier what magic is and you'll hear 'shouting at the air'. Not entirely wrong, which is the irritating part.",
		"Every swordsman thinks magic is the easy way. Let them try remembering forty syllables in order while being chased.",
	},
	["cls.mage.muse.w06.050"] = {
		"Death took a great deal from me, but it left the formulas. The mind kept its books when the body lost its warmth.",
		"No breath to steady, no heartbeat to calm. Undeath has made me a very tidy caster.",
		"The living worry about their hands shaking. Mine haven't trembled since the grave. A small mercy inside a large misfortune.",
	},
	["cls.mage.muse.w06.051"] = {
		"The old ones of the tribe trust the loa and the voodoo more than any book. I trust the book. I keep the old ones' respect anyway.",
		"Darkspear mages are few, they say. Few is fine. Few means nobody else has read my books first.",
	},
	["cls.mage.muse.w06.052"] = {
		"Other gnomes build engines. I build formulas. It's the same work, really, with fewer bolts to lose.",
		"Gnome mages are known for being small in stature and large in explosions. I only mean to live up to half of that.",
	},
	["cls.mage.muse.w06.053"] = {
		"Stormwind tolerates its mages the way a house tolerates a stove: grateful for the warmth, nervous about the walls.",
		"The Mage Quarter of Stormwind is the loudest quiet place I know. Every window is studying something.",
	},
	["cls.mage.muse.w06.054"] = {
		"If anyone ever asks me to teach them, I'll start with how to stop a spell, not how to start one.",
		"The first thing I'd teach an apprentice: the books are patient, the arcane isn't. Know which one you're talking to.",
	},
	["cls.mage.muse.w06.055"] = {
		"Conjured bread tastes of a bakery you've only heard described. Close enough to comfort, far enough to be strange.",
		"I've started salting the conjured bread. A small rebellion. It helps.",
	},
	["cls.mage.muse.w06.056"] = {
		"The oldest books say the arcane fell into the world from somewhere far beyond the sky. I don't know if I believe them, but I catch myself looking up.",
		"Some scholars hold that magic is older than the world it runs through. If so, we're all guests in its house.",
	},
	["cls.mage.muse.w06.057"] = {
		"The kaldorei look at mages as if they remembered something we've forgotten. The scholars say they do: a well, a queen, and a sundered world.",
		"Ask a druid of Darnassus about the arcane and watch the face close like a door. They have their reasons, I'm told, older than any kingdom.",
	},
	["cls.mage.muse.w06.058"] = {
		"Robes are wonderful for study and terrible for stairs, mud, horses and running. So: wonderful for study.",
		"Trousers would be more practical. But then who would know I'm a mage? The sparks, I suppose.",
	},
	["cls.mage.muse.w06.059"] = {
		"Opening a portal for others is a strange trust. They step into nothing because I said it was safe.",
		"A portal is the only spell I cast that other people walk through. I check my work twice.",
	},
	["cls.mage.muse.w06.060"] = {
		"goes very still, eyes half closed, as if listening to a conversation in the next room.",
		"stops mid-step and tilts {g:his|her} head, attention caught by something no one else can perceive.",
	},
	["cls.mage.muse.w06.061"] = {
		"A lifetime is too short for one school, never mind three. I try not to do that sum too often.",
		"However long I'm given, I'll have read perhaps a tenth of what's worth reading. The arithmetic is unkind.",
	},
	["cls.mage.muse.w06.062"] = {
		"I spend mana like a careful traveler spends coin: a little on what's needed, nothing on what's merely impressive.",
		"Every spell has a price in mana, and the bill always comes at the worst moment. So I keep a little back, always.",
	},
	["cls.mage.muse.w06.063"] = {
		"Lordaeron had mages too, and towers, and libraries. The ruins don't say which books burned. I wonder anyway.",
		"Wars burn the libraries first. Whoever wins, the scholars lose.",
	},
	["cls.mage.muse.w06.064"] = {
		"To the patient mind, the world is a library that never closes.",
		"Knowledge doubles when it's shared. That's my excuse for talking so much.",
	},
	["cls.mage.muse.w06.065"] = {
		"Some mornings I wake with half a formula in my head and spend the day hunting the other half.",
		"The best ideas arrive while I'm doing something else entirely: lacing boots, stirring a pot. The arcane has a sense of humor.",
		"I've solved more problems on the road than at a desk. Walking shakes the thoughts loose.",
	},
	["cls.mage.muse.w06.066"] = {
		"Need something kept cold? I'm good at cold. I'm good at hot too. Lukewarm is where I fall apart.",
		"I could chill your drink, your soup or your enemy. Pick one; I'm saving mana.",
		"Ice in your ale? A waste of a perfectly good formula, and I'll do it anyway.",
	},
	["cls.mage.muse.w06.067"] = {
		"The scholars say it was magic, used too freely, that first drew the Legion's eye to this world. Every spell I cast is a small lamp in a very dark field.",
		"If the old accounts are true, the demons came because the world was too bright with magic. I keep my workings modest. It seems only polite.",
	},
	["cls.mage.muse.w06.068"] = {
		"Too much arcane leaves a taste like old coins at the back of the tongue. I've learned to stop at the first hint of it.",
		"When the mind's been pushed too far, colors go thin at the edges. That's the signal to sit down and stop being clever.",
		"The arcane has its own kind of tiredness: not in the legs, but behind the eyes, where the thinking lives.",
	},
	["cls.mage.muse.w06.069"] = {
		"rolls a tiny flame across {g:his|her} knuckles like a coin, back and forth, then closes the fist and it's gone.",
		"lights the tip of one finger like a candle, studies the flame for a moment, then pinches it out.",
		"lets a thin ribbon of frost curl around one wrist, watches it melt, and wipes the wrist dry on a sleeve.",
	},
	["cls.mage.muse.w06.070"] = {
		"Counterspelling another caster is like finishing their sentence for them, rudely, halfway through. I enjoy it more than I should.",
		"There's an odd intimacy in reading someone's spell fast enough to cut it. For a moment, the two of us know exactly what they meant.",
	},
	["cls.mage.muse.w06.071"] = {
		"The trouble with being clever is that everyone expects it every time. I'd like one stupid afternoon a month.",
		"Being the one who knows things is tiring. Sometimes I'd rather be the one who carries things.",
	},
	["cls.mage.muse.w06.072"] = {
		"Mana moves like water: it finds the low places, fills what's empty, and wears down anything that stands in its way long enough.",
		"I think of my reserves as a well. Draw too fast and you bring up mud.",
	},
	["cls.mage.quest_complete.w06.001"] = {
		"Another errand finished. It goes in the notebook, between a recipe for ink and a theory I'm not ready to show anyone.",
		"Done. The notebook gets a new line, and the line gets a question mark, because I'm still not sure why it worked.",
		"Finished, and filed. My memory is a library, and every task gets a shelf, however small.",
	},
	["cls.mage.quest_complete.w06.002"] = {
		"Paid, or near enough. Reagents don't buy themselves.",
		"Whatever this is worth, I've already spent it on reagents in my head.",
		"My purse thanks you. My reagent pouch thanks you more.",
	},
	["cls.mage.quest_complete.w06.003"] = {
		"accepts the thanks with a small bow and a faint crackle of static from one sleeve.",
		"inclines {g:his|her} head politely, then brushes a few stray sparks off a cuff before shaking hands.",
		"nods once, the way a scholar nods at a correct answer, and turns the page to whatever comes next.",
	},
	["cls.mage.quest_complete.w06.004"] = {
		"Task done. Now a cup of conjured water and five minutes of not being useful to anyone.",
		"That's that. I'll sit, drink something I made from nothing, and let my head stop doing arithmetic.",
		"Finished. The mana can come back at its own pace; nobody is chasing me for the moment.",
	},
	["cls.mage.quest_complete.w06.005"] = {
		"You'll notice everything is still standing. I'd like that mentioned in any report.",
		"Not one scorch mark. I was very restrained. Tell your friends.",
		"Done cleanly, and nobody was turned into anything. You're welcome.",
	},
	["cls.mage.quest_complete.w06.006"] = {
		"The task itself was plain. What I noticed along the way will keep me thinking for days.",
		"Errands are an excuse to look closely at a world I'd otherwise only read about.",
		"Ordinary work, done well. Not everything needs to be a discovery, though I looked for one anyway.",
	},
	["cls.mage.quest_complete.w06.007"] = {
		"Should anything else need a steady mind and a little fire, send word.",
		"If the next problem is beyond a sword, I'm the one to ask.",
		"Call on me again. I'm cheaper than a tower full of masters, and I answer faster.",
	},
	["cls.mage.quest_complete.w06.008"] = {
		"They thanked me for the result and never asked how. Just as well. I'm not sure I could explain it gently.",
		"Gratitude always tastes a little odd when the job was done with spells. Nobody likes to look too closely at the means.",
	},
	["cls.mage.quest_complete.w06.009"] = {
		"Not bad for someone in a robe, hm? People always underestimate the robe.",
		"Mages look fragile until the job is done. Then they just look smug.",
		"Next time, trust the robe a little sooner.",
	},
	["cls.mage.quest_complete.w06.010"] = {
		"tucks the reward into a pocket already crowded with folded notes and a quill that has seen better days.",
		"makes room for the reward by moving a small book from one pocket to another, and then back again.",
		"looks over the reward with the polite interest of someone working out its worth in reagents.",
	},
	["cls.mage.quest_complete.w06.011"] = {
		"They'll forget my name by supper. The work will stay done. I've made my peace with that order of things.",
		"Nobody remembers who fixed a thing, only that it's fixed. Mages ought to be used to that by now.",
	},
	["cls.mage.quest_complete.w06.012"] = {
		"All done! Anyone hungry? I feel like conjuring something to celebrate.",
		"Finished. Bread all round, on me. Well, on the arcane.",
	},
	["cls.mage.quest_complete.w06.013"] = {
		"Spells are the easy part of any errand. Finding the right person, asking the right question: that's where I fumble.",
		"Half of every task is talking to people. The trainers never taught that.",
		"I'd sooner face three elementals than one clerk with a ledger. Still: done.",
	},
	["cls.mage.quest_complete.w06.014"] = {
		"closes {g:his|her} eyes briefly, as though putting a finished page back on its shelf.",
		"rolls {g:his|her} shoulders, and the faint frost that had clung to the sleeves fades away.",
		"glances at {g:his|her} hands, which have stopped humming at last, and folds them behind {g:his|her} back.",
	},
	["cls.mage.quest_complete.w06.015"] = {
		"Next time you need a mage, give me the interesting part. I'll leave the running about to someone else.",
		"Years of study, and here I am doing errands. My trainers would be so proud. Or confused.",
		"Not a single arcane question in the whole affair. I'm almost disappointed.",
	},
	["cls.mage.quest_complete.w06.016"] = {
		"Something small put right. The world didn't need a great spell today; it needed this.",
		"Not every good thing is a grand working. Sometimes it's just being where someone needed a hand.",
	},
	["cls.mage.quest_complete.w06.017"] = {
		"A finished task always leaves one small question behind, like a crumb on the table. I can never leave it there.",
		"The answer they wanted was simple. The question underneath it was not. That one I'll keep for myself.",
	},
	["cls.mage.quest_complete.w06.018"] = {
		"Another page in the record. Small, but written in my own hand.",
		"The work is done, and done properly. That's the only signature a mage needs.",
		"Let it be said I finished what I began, down to the last line.",
	},
	["cls.mage.quest_complete.w06.019"] = {
		"conjures a flask of water, takes a long drink, and offers the rest with a tilt of the head to whoever is nearest.",
		"sits on the nearest flat surface, conjures a cup, and drinks it slowly, like a well-earned reward.",
	},
	["cls.mage.quest_complete.w06.020"] = {
		"Each finished task makes the spellbook feel a little heavier, in the good way. Like a full pantry.",
		"Experience is the one reagent nobody can sell you. Today I gathered a little more.",
	},
	["cls.mage.quest_complete.w06.021"] = {
		"I'd like a receipt. Mages keep records of everything, and I'd hate to start being careless now.",
		"Do note in your ledger: completed by a mage, on time, more or less intact.",
	},
	["cls.mage.quest_complete.w06.022"] = {
		"Nobody hires a mage for the magic, in the end. They hire one for the patience. The magic just comes along.",
		"What finished this task wasn't a spell. It was sitting still long enough to think. That's the real training.",
		"The trainers never mentioned that most of my work would be listening. They should have.",
	},
	["cls.mage.quest_complete.w06.023"] = {
		"Count it? No. Mages count formulas, not coins. Though I'll admit I glanced.",
		"Thank you. I'll pretend this isn't going straight to a tailor to replace the sleeve I scorched.",
		"Kind of you. It'll all be candles and ink by the end of the week.",
	},
	["cls.mage.victory.w06.001"] = {
		"Proof by demonstration. My favorite kind.",
		"There. If anyone asks, it was all in the theory.",
		"Theory holds. I'll tell the library.",
	},
	["cls.mage.victory.w06.002"] = {
		"Conjured water, somewhere to sit and a few minutes of nothing. My whole reward.",
		"The mana comes back by the sip. There's no hurrying it, so I won't try.",
		"Conjured water never quite satisfies, but there's always more of it.",
	},
	["cls.mage.victory.w06.003"] = {
		"sinks down where {g:he|she} stands, eyes half closed, waiting for the spent power to seep back.",
		"shakes out both hands as if flicking off water, and the last sparks scatter and die on the ground.",
		"unwinds, one shoulder after the other, the stiffness of holding a formula too long.",
	},
	["cls.mage.victory.w06.004"] = {
		"Next time, a different school. Purely for the comparison.",
		"I'll try it another way next time. Same result, I suspect, but neater.",
	},
	["cls.mage.victory.w06.005"] = {
		"It didn't know what I was. Most of them don't, until the end.",
		"It ended with a few syllables. That should feel heavier than it does.",
		"It never understood what struck it. I'm not sure that's mercy.",
	},
	["cls.mage.victory.w06.006"] = {
		"Words, will, and the patience to say them right. That's the whole craft.",
		"Not bad for a bookworm in a robe.",
		"That's the craft: a little knowledge, said at the right moment.",
	},
	["cls.mage.victory.w06.007"] = {
		"Let me check the robe. Ah. Another hem to mend.",
		"My robe and I both made it. Only one of us looks it.",
	},
	["cls.mage.victory.w06.008"] = {
		"Interesting, how it moved. I'll want to remember that for the next one.",
		"I spent more mana than I needed to. More thrift next time.",
		"Worth writing down. Not the win, the way it went.",
	},
	["cls.mage.victory.w06.009"] = {
		"Now, where was I? Somewhere around page forty.",
		"Back to my notes. That was a long interruption.",
	},
	["cls.mage.victory.w06.010"] = {
		"lowers {g:his|her} hands, and the air around them slowly forgets what it was asked to do.",
		"lets the last of the gathered power drain from {g:his|her} fingers like water from cupped palms.",
		"closes {g:his|her} hands, and the tingling in the air fades like a struck bell going quiet.",
	},
	["cls.mage.victory.w06.011"] = {
		"A fine specimen. Shame I couldn't keep it in one piece.",
		"I'd have liked to study it further. It didn't share my enthusiasm.",
		"I'd have taken notes, but it kept moving.",
	},
	["cls.mage.victory.w06.012"] = {
		"You held the line, I settled the account. That's how it's meant to go.",
		"Thank you for standing in front. Cloth appreciates it more than it says.",
	},
	["cls.mage.victory.w06.013"] = {
		"A moment ago it was alive and furious. Now it's a lesson. I don't love that arithmetic.",
		"Something was alive here, and a sentence put an end to it. That should never feel ordinary.",
	},
	["cls.mage.victory.w06.014"] = {
		"Done. A minute of quiet, please. The mana comes back slower when people talk.",
		"A moment. My head takes longer than the fight did to settle.",
	},
	["cls.mage.victory.w06.015"] = {
		"checks {g:his|her} sleeves for embers out of pure habit, finds none, and seems faintly disappointed.",
		"straightens the robe, smooths the front twice, and looks around as if for an examiner's mark.",
		"pinches out a last stubborn spark between thumb and finger, like a candle wick.",
	},
	["cls.mage.victory.w06.016"] = {
		"This is why I study. Short fights, more time for books.",
		"Theory, meet practice. Practice, theory. You two should talk more often.",
	},
	["cls.mage.victory.w06.017"] = {
		"My hands are shaking a little. Let them. They did their work.",
		"Afterward is always the strange part: the power gone, and only me left standing in the robe.",
		"The fear comes after. It always waits until it's safe.",
	},
	["cls.mage.victory.w06.018"] = {
		"Somebody note the time. I'd like to beat it.",
		"Faster than the textbook says it should be. I'll have to write to the author.",
		"Was that quick? It felt quick. I should time these properly.",
	},
	["cls.mage.victory.w06.019"] = {
		"A good fight reads like a well-made proof: every step follows from the last.",
		"There was a shape to that fight. I could almost draw it.",
		"Each spell answered the one before it. That's how I like a fight to read.",
	},
	["cls.mage.victory.w06.020"] = {
		"A robe is a warning, not an invitation. Pass it on.",
		"Tell the others: the one in cloth bites.",
	},
	["cls.mage.victory.w06.021"] = {
		"Add it to the notes: approach, reaction, outcome. A page a fight, and someday a book.",
		"Another entry for the notebook. The handwriting gets worse after every fight.",
	},
	["cls.mage.victory.w06.022"] = {
		"draws a flask of conjured water from nowhere in particular and drinks it in long, unhurried swallows.",
		"conjures a cup of water, drinks half, and frowns at the rest as if it had failed an exam.",
	},
	["cls.mage.victory.w06.023"] = {
		"The quiet after spending power is the worst part. Everything feels dimmer for a while.",
		"Some mages chase that rush from one fight to the next. I can see how it happens. I won't let it.",
		"That lift when a spell lands is what eats people. Notice it, then set it down.",
	},
	["cls.mage.victory.w06.024"] = {
		"Ah, that's the feeling. Like getting a long sum right on the first try.",
		"Lovely. Everything went where I put it.",
		"Neat. Very neat. I'd like it framed.",
	},
	["cls.mage.victory.w06.025"] = {
		"Hot or cold, it ends the same way. I only vary it to stay interested.",
		"Fire, frost, arcane: all roads to the same quiet.",
	},
	["cls.mage.victory.w06.026"] = {
		"Check the surroundings before celebrating. Mages who don't learn about ambushes the short way.",
		"Done. Distance, mana, surroundings. Check all three before relaxing.",
		"Before anything else, eyes up. The next one may already be on its way.",
	},
	["cls.mage.victory.w06.027"] = {
		"Let the warriors have their scars. I'll take the clean result.",
		"No blade, no shield. Just study, and the stubbornness to use it.",
		"Nobody needs a shield if the problem never reaches them.",
	},
	["cls.mage.victory.w06.028"] = {
		"conjures a small loaf, looks at it without enthusiasm, and eats it anyway.",
		"produces a round of bread out of thin air and chews it with the expression of someone doing a duty.",
	},
	["cls.mage.victory.w06.029"] = {
		"Any trainer would wince at my form there. Good thing none were watching.",
		"My stance was a mess. The result wasn't. I'll take the trade.",
	},
	["cls.mage.victory.w06.030"] = {
		"Water's on me. Form an orderly line, please.",
		"Who's thirsty? Don't all answer at once; I know the answer.",
	},
	["cls.mage.victory.w06.031"] = {
		"Concluded. A passing mark, with plenty of red ink in the margins.",
		"Acceptable work. I've seen cleaner, mostly in books.",
	},
	["cls.mage.victory.w06.032"] = {
		"Over. And I'm still here to think about it. That part never gets ordinary.",
		"Another fight survived by knowing more than the other side. I'll keep studying.",
	},
	["cls.mage.victory.w06.033"] = {
		"looks over the scene of the fight with a critical squint, as if grading it.",
		"dusts off {g:his|her} hands slowly, one against the other, and lets out a long, satisfied hum.",
		"lets {g:his|her} shoulders drop at last, and the faint hum that hung about {g:him|her} all through the fight dies away.",
	},
	["cls.mage.victory.w06.034"] = {
		"Another for the collection. The experience, I mean; I don't keep trophies.",
		"Good. That goes in the column of things that went well, which is shorter than you'd think.",
	},
	["cls.mage.victory.w06.035"] = {
		"My fingers ache from all that shaping. Odd that magic should tire the hands at all.",
		"A dull ache behind the eyes. The usual bill for concentration.",
		"That took more out of me than it looked. Mages always pay in focus.",
	},
	["cls.mage.victory.w06.036"] = {
		"That's what comes of bothering someone who reads.",
		"Let that be a lesson to whoever's watching. Learning bites.",
	},
	["cls.mage.victory.w06.037"] = {
		"Whatever I called up is still fading from my fingers. It always lingers longest there.",
		"Heat or cold, the hands remember it for a while after.",
	},
	["cls.mage.victory.w06.038"] = {
		"Is anyone hurt? Please say no. Mending isn't one of my schools.",
		"Nobody missing any pieces? Good. Breaking is the only half I know.",
	},
	["cls.mage.victory.w06.039"] = {
		"I'd give a great deal for real bread after that. Not conjured. Real.",
		"Conjured bread again, I suppose. It fills the stomach, not the soul.",
	},
	["cls.mage.victory.w06.040"] = {
		"Nobody watching, and it was some of my best work. Typical.",
		"No one to tell. I'll tell the notebook instead.",
	},
	["cls.mage.attack.w08.001"] = {
		"There. Much less dangerous, and frankly an improvement.",
		"Bleat all you like. It's still my turn.",
		"Wool suits you. Stay like that a while.",
	},
	["cls.mage.attack.w08.002"] = {
		"Stay right there. Your feet already agreed.",
		"Rooted in ice. Now we can keep a polite distance.",
	},
	["cls.mage.attack.w08.003"] = {
		"Catch. No, on second thought, don't.",
		"Here it comes, round and bright. Try to look surprised.",
	},
	["cls.mage.attack.w08.004"] = {
		"sends a stream of violet bolts across the gap, one after another, like beads slipping off a snapped string.",
		"holds out a steady hand, and pale missiles stitch the air between {g:him|her} and the foe.",
	},
	["cls.mage.attack.w08.005"] = {
		"Keep the range. A mage within arm's reach is a mage making mistakes.",
		"Distance is my armor. Mind the gap; spend it slowly.",
	},
	["cls.mage.attack.w08.006"] = {
		"You're not taking notes, are you? Pity. This bit's on the exam.",
		"Pay attention. I won't demonstrate this twice.",
	},
	["cls.mage.buff.w08.001"] = {
		"Arcane Intellect on myself. Vanity, perhaps, but a sharp mind is the only armor I really trust.",
		"A little more clarity for me. The books don't get shorter, so the reader has to get quicker.",
		"Clearer thoughts, self-administered. I'd prescribe it to half the world if they'd hold still.",
	},
	["cls.mage.buff.w08.002"] = {
		"Dampened. Their spells will land softer on me, and so would any healing, so I'd better not need any.",
		"A muffling ward on myself. Against casters it's worth the cost; against anything with a club, it's decoration.",
		"Other people's spells reach me muffled now. A fair trade, in a place crowded with casters.",
	},
	["cls.mage.buff.w08.003"] = {
		"Amplified, on myself. Every mending will count double now. Every curse too, but I'm an optimist today.",
		"Louder magic, aimed at me. If a healer is nearby, splendid. If not, I've made a small mistake.",
	},
	["cls.mage.farewell.w08.001"] = {
		"Farewell. Mind the road, and anything that glows when it shouldn't.",
		"I'm off. Try not to touch anything arcane while I'm gone.",
		"Go well. If something hums at you, don't hum back.",
	},
	["cls.mage.greet.w08.001"] = {
		"Greetings. Don't mind the smell of smoke; it's professional.",
		"Well met. Read anything good lately? No? Ah well.",
	},
	["cls.mage.greet.w08.002"] = {
		"Good day to you. May your thoughts stay clear and your road short.",
		"Greetings. Sharp wits and safe roads to you.",
	},
	["cls.mage.heal.w08.001"] = {
		"Alchemy: magic too shy to say its own name. It works, though, and I'm in no position to sneer.",
		"Somebody else's craft, corked in a bottle. I'll study the taste later, when I'm not bleeding.",
		"Herbs, heat and patience, and none of it mine. Humbling, how well it works.",
	},
	["cls.mage.heal.w08.002"] = {
		"Ugh. I can bend fire to my will, and nobody can make these taste decent.",
		"Down it goes. Note for the alchemists: flavor is also a discipline.",
	},
	["cls.mage.heal.w08.003"] = {
		"A warlock's stone. I won't ask what went into it, and it has the manners not to tell me.",
		"Warm stone, borrowed life. I've stopped asking where these come from; the answer never helped.",
	},
	["cls.mage.heal.w08.004"] = {
		"Linen and a good knot. Every mage should learn this before the first fireball.",
		"No formula, only cloth pulled tight. The oldest magic of all, and the least glamorous.",
		"Over, under, tie it off. The academy never taught me this; the road did.",
	},
	["cls.mage.heal.w08.005"] = {
		"winds the bandage with the same care {g:he|she} gives a spell diagram: neat, even, and checked twice.",
		"ties off the bandage with a precise little tug, as if closing a parenthesis.",
	},
	["cls.mage.heal.w08.006"] = {
		"So much power at my fingertips, and none of it points inward. Strange craft, that can unmake a wall and not mend a wrist.",
		"I can call fire out of nothing, and still I mend like anyone else. The arcane is a poor nurse.",
	},
	["cls.mage.heal.w08.007"] = {
		"Better. Now, where was I? Ah yes. Setting things alight.",
		"There. Back to the interesting part of the day.",
		"Mended enough. Let's resume the lecture.",
	},
	["cls.mage.heal.w08.008"] = {
		"The pain recedes on schedule. I'd keep a record, if anyone would ever want the figures.",
		"Hurt, then less hurt, then a dull ache. Predictable, like a good experiment. I'd rather have been the observer.",
	},
	["cls.mage.heal.w08.009"] = {
		"straightens {g:his|her} collar and resumes an air of complete composure, as if nothing had ever touched {g:him|her}.",
		"clears {g:his|her} throat, tidies a sleeve, and looks about with the dignity of someone who was never hurt at all.",
	},
	["cls.mage.heal.w08.010"] = {
		"Breath coming easy again. Good: no one ever cast a decent spell while gasping.",
		"My breathing settles. Without a steady breath, every incantation comes out crooked.",
	},
	["cls.mage.heal.w08.011"] = {
		"Patched for now. The rest of the argument I'll settle with fire.",
		"Enough to stay in it. Now back to the casting, and quickly.",
		"That buys a few more spells. Spend them well.",
	},
	["cls.mage.levelup.w08.001"] = {
		"Another page of the craft turns over. The trainers will have something new for me, and something new to warn me about.",
		"My grasp reaches a little further. The arcane is endless; that is the whole charm of it.",
		"A little more of the pattern makes sense. The more I see, the larger the part I don't.",
	},
	["cls.mage.levelup.w08.002"] = {
		"Stronger. Let's celebrate by not setting anything on fire. For an hour.",
		"Better at this. Someone stand well back; I'm feeling experimental.",
		"Improved. The next spell will be bigger, and the scorch marks proportionally so.",
	},
	["cls.mage.pray.w08.001"] = {
		"Whatever orders the patterns I study: keep my mind clear, my hands steady, and my hunger for knowing in its place.",
		"If anything stands behind the arcane and listens, let me learn without being devoured by the learning.",
	},
	["cls.mage.quest_progress.w08.001"] = {
		"Partway done. Like a long proof: the middle steps are dull, and that's where people slip.",
		"Progress. The variables are falling into place one by one.",
		"Some of it settled. I'd draw a diagram if anyone would look at it.",
	},
	["cls.mage.quest_progress.w08.002"] = {
		"That's everything. Let's go and report before I find something more interesting to do.",
		"All done. Time to collect, and perhaps borrow a book on the way.",
		"Finished. Back to whoever asked, and then to my reading.",
	},
	["cls.mage.quest_progress.w08.003"] = {
		"makes a quick tally in the air with one finger, frowns at the result, and carries on.",
		"mutters a count under {g:his|her} breath, the way one recites a formula, and moves on.",
		"pauses to reckon the remainder, lips moving silently, then sets off again.",
	},
	["cls.mage.reputation_change.w08.001"] = {
		"They think better of me now. Good: people lend you their books once they stop expecting you to set them alight.",
		"A little more trust from them. The arcane makes people nervous; patience and plain manners are the counterspell.",
		"My name sits easier with them now. Funny how a mage is only frightening until someone has shared a meal with one.",
	},
	["cls.mage.rez.w08.001"] = {
		"Back. Death is the one subject nobody lets you take notes on, and I tried.",
		"Alive again. A shame, in a way: I had questions, and the other side had no time for them.",
	},
	["cls.mage.thanks.w08.001"] = {
		"Thank you. If you ever need a fire lit, or a long word explained, I'm your mage.",
		"Much obliged. I'd repay you in gold, but scholars are paid in footnotes.",
	},
	["cls.mage.thanks.w08.002"] = {
		"Thank you. Kindness isn't in any of my books; I'm glad to see it in practice.",
		"My thanks. I'll remember it, and my memory is trained.",
	},
	["cls.mage.threat.w08.001"] = {
		"Most of you is water, you know. And water freezes. I've checked.",
		"One more step and we'll find out how much of you can turn to ice.",
		"Do you know what you're mostly made of? Something I can freeze.",
	},
	["cls.mage.threat.w08.002"] = {
		"Leave now and you get to keep your eyebrows.",
		"Walk away and you'll stay the same shape. That's my best offer.",
		"Go, and take your eyebrows with you while they're still attached.",
	},
	["cls.mage.threat.w08.003"] = {
		"I've read about things like you. The books all end the same way.",
		"I could explain what's about to happen to you, but you wouldn't follow the arithmetic.",
	},
	["cls.mage.threat.w08.004"] = {
		"Mind your tone. I'm the one with fire in my hands.",
		"Careful. I've been patient all day, and patience is the first thing to burn.",
		"Raise that weapon and I'll raise the temperature.",
	},
	["cls.mage.threat.w08.005"] = {
		"I know a word that turns a body into ash. I'm deciding whether you've earned it.",
		"There's a spell I keep for special occasions. Don't become one.",
	},
	["cls.mage.battle.w37.calm.001"] = {
		"Seven thoughts at once. Now five. Now the one I need.",
		"The chatter thins. One thought stays.",
		"Quieter. Quieter. There.",
	},
	["cls.mage.battle.w37.calm.002"] = {
		"goes quiet in the middle of a muttered sum, and does not pick it up.",
		"stops muttering.",
		"lets an unfinished sentence drop, and the silence after it is very tidy.",
	},
	["cls.mage.battle.w37.calm.003"] = {
		"Forgive the silence. I'm usually chattier.",
		"I'm concentrating. Enjoy the peace.",
		"A little hush, please.",
	},
	["cls.mage.battle.w37.calm.004"] = {
		"A face I haven't thought of in an age. Wait for me. Afterward I'll give you time.",
		"Why that face, now? Stay back. It isn't safe here.",
	},
	["cls.mage.battle.w37.calm.005"] = {
		"How big is this fear? Measure it. There: smaller than it claimed.",
		"Fear has a size. Find it.",
		"Big? Or only close? Measure.",
	},
	["cls.mage.battle.w37.calm.006"] = {
		"straightens the shoulders, the elbows, the fingers, in that order, like someone laying a table.",
		"puts one foot in line with the other, then the fingers, then the voice.",
	},
	["cls.mage.battle.w37.calm.007"] = {
		"Anger pulls everything a hand's width to the left. Let it go.",
		"Angry, I miss. It's that simple.",
		"Put the anger down. It leans on my arm.",
	},
	["cls.mage.battle.w37.calm.008"] = {
		"You won't make me angry. I aim badly when I'm angry.",
		"Angry? No. I need to hit you.",
		"Cross? Me? I'm measuring.",
	},
	["cls.mage.battle.w37.calm.009"] = {
		"lowers {g:his|her} voice, where it would be easier to raise it.",
		"says the angriest word very softly, and aims with it.",
		"holds still until the red has gone out of {g:his|her} gestures.",
	},
	["cls.mage.battle.w37.calm.010"] = {
		"Only what ends it. The rest would be for me.",
		"How much is enough? Settle that now, while it's easy.",
	},
	["cls.mage.battle.w37.calm.011"] = {
		"I'd rather have been wrong about you.",
		"I had hoped to have misread this.",
		"Tell me I've miscounted. No?",
	},
	["cls.mage.battle.w37.calm.012"] = {
		"I know gentler uses for these hands. None of them will help here.",
		"I have gentler skills. Pity.",
	},
	["cls.mage.battle.w37.calm.013"] = {
		"begins slowly, like someone signing a thing {g:he|she} has read twice.",
		"hesitates, and lets it show; then the hands go up.",
		"takes the longest possible time to raise one hand.",
	},
	["cls.mage.battle.w37.calm.014"] = {
		"Who'd notice whether it was elegant? I would.",
		"Make it neat. I'd know if it wasn't.",
	},
	["cls.mage.battle.w37.calm.015"] = {
		"I did not come this far to mumble.",
		"I'll say it once, clearly, with my head up.",
		"Whatever comes, it will find me speaking clearly.",
	},
	["cls.mage.battle.w37.calm.016"] = {
		"lifts {g:his|her} chin by a finger's width, and keeps it there.",
		"draws {g:himself|herself} up as though the next words were to be carved.",
	},
	["cls.mage.battle.w37.calm.017"] = {
		"Everybody watches the hands. Please do.",
		"If you're watching my hands, you're watching the wrong thing.",
	},
	["cls.mage.battle.w37.calm.018"] = {
		"Seven times eight: fifty-six. The world still adds up. Go.",
		"Nine nines, eighty-one. Good. Some things hold.",
		"Two and two. Four. Thank you.",
	},
	["cls.mage.battle.w37.calm.019"] = {
		"mutters a multiplication, gets it right, and looks a good deal steadier.",
		"counts backward from nine and begins at four.",
	},
	["cls.mage.battle.w37.calm.020"] = {
		"repeats one short word, the same each time, like a mason tapping along a wall.",
		"says one word three times, each flatter than the last.",
	},
	["cls.mage.battle.w37.calm.021"] = {
		"Steady, steady. Say it until it's only a sound, then work.",
		"Even. Even. Even. A dull word makes a good handrail.",
	},
	["cls.mage.battle.w37.calm.022"] = {
		"After so many years the hands don't ask anymore. I wish they'd ask.",
		"My hands stopped consulting me years ago. I still notice.",
	},
	["cls.mage.battle.w37.calm.023"] = {
		"Courage for people who bruise: small, renewed often, kept dry.",
		"A small courage, topped up often. It does the job.",
		"The brave are padded. I'll have to be exact.",
	},
	["cls.mage.battle.w37.calm.024"] = {
		"Whatever I get wrong in the next minute, I forgive now. Later I'd be too strict.",
		"Forgiven in advance: one mistake. One.",
	},
	["cls.mage.battle.w37.calm.025"] = {
		"A long table, bad tea, nothing happening. That's what I want.",
		"One dull hour. I'd know what to do with it.",
	},
	["cls.mage.battle.w37.calm.026"] = {
		"Every few years I promise myself quieter work. Then something like you.",
		"Quieter work. I've been promising myself for years.",
	},
	["cls.mage.battle.w37.calm.027"] = {
		"There's someone I'd like to tell about this. So it has to end well.",
		"I know who would laugh at this. Keep the story for them.",
		"One person would want me careful. Be careful.",
	},
	["cls.mage.battle.w37.calm.028"] = {
		"says a name too quietly to be heard, and then begins.",
		"touches the inside of one cuff, the way others touch a letter.",
	},
	["cls.mage.battle.w37.calm.029"] = {
		"A narrow plank. Eyes on the far end.",
		"Between begun and done there's a drop. Walk, and don't look.",
	},
	["cls.mage.battle.w37.calm.030"] = {
		"Whatever you are, you're finely made. I'm sorry.",
		"I'd have been content just to look at you.",
	},
	["cls.mage.battle.w37.calm.031"] = {
		"Unmaking is quick. Making never was.",
		"Ending a thing takes moments. Making one can take a lifetime.",
		"It's easier to take apart than to make. Remember that.",
	},
	["cls.mage.battle.w37.calm.032"] = {
		"regards the foe as one regards a cracked bell, with care and some regret.",
		"lowers {g:his|her} eyes, very briefly, before beginning.",
	},
	["cls.mage.battle.w37.calm.033"] = {
		"I'll be quick. It's the one kindness I can measure.",
		"Quick, then. That much I can give you.",
		"Kinder than this, I can't manage.",
	},
	["cls.mage.battle.w37.calm.034"] = {
		"I'm entirely sure of this. That's a bad sign.",
		"Sure as sums. And sums do go wrong.",
		"I checked it twice. Not three times.",
	},
	["cls.mage.battle.w37.calm.035"] = {
		"I've seen a tower burn because someone was sure. Keep a little doubt.",
		"Keep a crumb of doubt. The very sure don't last.",
	},
	["cls.mage.battle.w37.calm.036"] = {
		"begins with complete assurance, then checks one foot.",
		"goes over something in silence, reaches the end, and goes over it once more.",
	},
	["cls.mage.battle.w37.calm.037"] = {
		"taps each knuckle once, left hand then right.",
		"turns one cuff inward, always the left, and begins.",
		"touches thumb to little finger, unhurried, like someone closing a clasp.",
	},
	["cls.mage.battle.w37.calm.038"] = {
		"Glassblowers say it best: never hurry the hot end.",
		"Slow at the hot end, the glassblowers say. Slow, then.",
	},
	["cls.mage.battle.w37.calm.039"] = {
		"And here the thinking stops. Go.",
		"Thought ends here. Beyond it, hands.",
		"Last thought. Put it down. Move.",
	},
	["cls.mage.battle.w37.calm.040"] = {
		"stops looking like someone who is thinking.",
		"lets the last thought go by, and moves.",
		"grows simple all at once: two hands, one purpose.",
	},
	["cls.mage.battle.w37.calm.041"] = {
		"That's enough thinking.",
		"I've finished thinking. Mind yourself.",
	},
	["cls.mage.battle.w37.calm.042"] = {
		"breathes in for four, out for six, and begins on the five.",
		"breathes out until there is nothing left in there to hurry.",
	},
	["cls.mage.battle.w37.gather.001"] = {
		"lowers both hands an inch, as though something had just been set in them.",
		"cups a hand, and the hand sinks.",
		"shifts {g:his|her} grip on a weight nobody can see.",
	},
	["cls.mage.battle.w37.gather.002"] = {
		"There. The weight in the palms. Two apples' worth, about.",
		"My hands are empty, and they weigh more.",
		"Heavier. Good. Both hands under it.",
	},
	["cls.mage.battle.w37.gather.003"] = {
		"It's heavier than it looks. It looks like nothing.",
		"One moment. It's heavy. No handles.",
	},
	["cls.mage.battle.w37.gather.004"] = {
		"The left hand fills faster than the right. Allow for it.",
		"Too much on the left. Even it out.",
		"Level the two palms. A lopsided load drags the aim along with it.",
	},
	["cls.mage.battle.w37.gather.005"] = {
		"tucks both elbows in, the way one carries a full basin.",
		"bends at the knees, very slightly, then lifts an armful of nothing.",
	},
	["cls.mage.battle.w37.gather.006"] = {
		"That pressure in the ears, like the bottom of a deep pool. Good. It's close.",
		"Ears first. Then the rest.",
		"Something leans on my ears. I lean back.",
	},
	["cls.mage.battle.w37.gather.007"] = {
		"swallows hard, twice, to clear {g:his|her} ears.",
		"presses a palm to one ear, then takes it away, satisfied.",
		"winces as the air tightens.",
	},
	["cls.mage.battle.w37.gather.008"] = {
		"Did your ears just pop? Mine did.",
		"If you have ears, swallow. It helps.",
	},
	["cls.mage.battle.w37.gather.009"] = {
		"Everything sounds as if it came through a wall. Only my own words are clear.",
		"The world goes dull. My voice doesn't.",
	},
	["cls.mage.battle.w37.gather.010"] = {
		"There's a note under everything, too low to sing. I feel it in the soles of my feet.",
		"Below hearing. The knees know it first.",
		"Too deep for ears. Ask the shins.",
	},
	["cls.mage.battle.w37.gather.011"] = {
		"gives off a hum that seems to start at the buttons.",
		"buzzes, faintly, with closed lips.",
	},
	["cls.mage.battle.w37.gather.012"] = {
		"You hear that? No? Good. It's only loud on this side.",
		"That low note is mine. Leave it be.",
	},
	["cls.mage.battle.w37.gather.013"] = {
		"Two notes, nearly the same, rubbing together. Closer. Closer. There: one.",
		"A hair flat. Raise it.",
	},
	["cls.mage.battle.w37.gather.014"] = {
		"hears the pitch climb, and stops it there with an open palm.",
		"quiets a trembling in the air with two spread hands, as one quiets a bell.",
		"lays a hand on the air, and the buzzing drops by half.",
	},
	["cls.mage.battle.w37.gather.015"] = {
		"bites down as if on cold tin.",
		"bares {g:his|her} teeth, which ache at whatever is coming.",
		"unclenches: the teeth were rattling.",
	},
	["cls.mage.battle.w37.gather.016"] = {
		"Like a fork on a plate, isn't it? It stops once I let go.",
		"If you hear rattling, that's my teeth. They're against this.",
	},
	["cls.mage.battle.w37.gather.017"] = {
		"Tin on the tongue. Then salt. After the salt, it's ready.",
		"Tin, then salt. Wait for the salt.",
		"If it tastes of copper, I'm rushing.",
	},
	["cls.mage.battle.w37.gather.018"] = {
		"runs a tongue over {g:his|her} teeth and seems to know the taste.",
		"grimaces, as at a mouthful of cold iron.",
	},
	["cls.mage.battle.w37.gather.019"] = {
		"Tastes of nails. So it's working.",
		"Ugh. Iron. Every time.",
	},
	["cls.mage.battle.w37.gather.020"] = {
		"It tastes like the bottom of a well.",
		"Cold and clean on the tongue, like a washed slate.",
	},
	["cls.mage.battle.w37.gather.021"] = {
		"wets {g:his|her} lips and finds salt on them.",
		"tastes the air, and shapes the next word to fit.",
		"spits, neatly, to one side, and starts on the second word.",
	},
	["cls.mage.battle.w37.gather.022"] = {
		"stands quite still while {g:his|her} hem drifts outward.",
		"keeps {g:his|her} arms low; the cuffs rise anyway.",
		"wears cloth that won't hang straight.",
	},
	["cls.mage.battle.w37.gather.023"] = {
		"Ignore the hem. It gets excited.",
		"My sleeves are floating. I'm aware of it, thank you.",
	},
	["cls.mage.battle.w37.gather.024"] = {
		"peels a sleeve off {g:his|her} forearm. It clings straight back.",
		"plucks at the cloth stuck to {g:his|her} arm, gives up, and carries on.",
		"bats a floating cuff out of the way.",
	},
	["cls.mage.battle.w37.gather.025"] = {
		"speaks, and the folds of {g:his|her} clothes lift and settle with the words.",
		"says a word, and the loose threads at both cuffs point one way.",
	},
	["cls.mage.battle.w37.gather.026"] = {
		"looks down: what little dust there is has gone into rings.",
		"scuffs a foot, and the dust falls in straight lines.",
		"brushes a sleeve, and the lint leaves in a neat row.",
	},
	["cls.mage.battle.w37.gather.027"] = {
		"Small things move first. Crumbs, pins, sand. Then me.",
		"The grit is creeping. Enough, then.",
		"Little things notice before big ones do.",
	},
	["cls.mage.battle.w37.gather.028"] = {
		"Mind the little stones. They wander when I do this.",
		"If something small rolls past you, that's my doing.",
	},
	["cls.mage.battle.w37.gather.029"] = {
		"parts {g:his|her} hands a little, and whatever shows between them looks bent.",
		"turns a palm, and its edges waver like an oar in water.",
		"looks at the foe between two hands; the outline swims.",
	},
	["cls.mage.battle.w37.gather.030"] = {
		"squints at a hand that seems to have a finger too many.",
		"peers at a thumb that has gone slightly wavy.",
	},
	["cls.mage.battle.w37.gather.031"] = {
		"speaks, and the voice comes a moment after the lips.",
		"moves, and the rustle arrives late.",
		"claps once. There is no clap.",
	},
	["cls.mage.battle.w37.gather.032"] = {
		"If it goes quiet, I've only borrowed the noise.",
		"When the sound drops out, I'd move.",
	},
	["cls.mage.battle.w37.gather.033"] = {
		"sniffs one palm, and corrects something.",
		"finds a smell of clean stone on both sleeves, and looks content.",
	},
	["cls.mage.battle.w37.gather.034"] = {
		"Smell that? Like a glassmaker's shop. Don't touch anything.",
		"The hot smell is me. The other isn't.",
	},
	["cls.mage.battle.w37.gather.035"] = {
		"One cheek warm, the other cold. The border runs down my nose.",
		"Warm left, cold right. Stay on the line.",
		"Half my face at a stove, half outdoors.",
	},
	["cls.mage.battle.w37.gather.036"] = {
		"turns {g:his|her} face from {g:his|her} own palm. Heat or cold, hard to tell.",
		"leans away from one palm and toward the other.",
	},
	["cls.mage.battle.w37.gather.037"] = {
		"The first word has to be pushed. The third one pulls.",
		"First syllable: a stuck drawer. Third: downhill.",
		"Force the first sound, then hold on.",
	},
	["cls.mage.battle.w37.gather.038"] = {
		"speaks low, and the word shows in the jaw as it passes.",
		"lifts the first syllable like a stone.",
		"holds a vowel until it stops resisting.",
	},
	["cls.mage.battle.w37.gather.039"] = {
		"Bear with me. The first word is stiff.",
		"Three syllables. The third one's rude.",
	},
	["cls.mage.battle.w37.gather.040"] = {
		"I feel the words in the bone before I hear them. They sit just behind the chin.",
		"This word weighs more than my mouth. Say it.",
	},
	["cls.mage.battle.w37.gather.041"] = {
		"bites off a consonant, and the air answers a little late.",
		"rounds off the last sound, like someone closing a lid.",
	},
	["cls.mage.battle.w37.gather.042"] = {
		"It wants to be round. I need it flat. One of the two will give.",
		"Hold the shape. It's trying on others.",
		"Every corner I give it, it rounds off.",
	},
	["cls.mage.battle.w37.gather.043"] = {
		"presses an invisible thing into shape, thumbs first.",
		"works the air as a potter works clay.",
		"smooths an unseen curve, finds a flaw, and takes it out.",
	},
	["cls.mage.battle.w37.gather.044"] = {
		"It's holding. Barely, and by the edges, but it's holding.",
		"The form stands. One hand away, slowly. It still stands.",
	},
	["cls.mage.battle.w37.gather.045"] = {
		"Stay. Stay. No, not you. This.",
		"Don't rush me, it'll come out crooked.",
	},
	["cls.mage.battle.w37.hum.001"] = {
		"folds something invisible in half, twice, and presses the crease.",
		"tucks in the corners of nothing, briskly, as if making a bed.",
	},
	["cls.mage.battle.w37.hum.002"] = {
		"Too much, too soon. Open one finger and let some out.",
		"Ease off. A third less.",
		"Brimming. Tip a little over the side.",
	},
	["cls.mage.battle.w37.hum.003"] = {
		"loosens two fingers and lets a little go to waste, on purpose.",
		"flicks something unseen off {g:his|her} fingertips and starts with less.",
		"yields by a hair, and the air loosens.",
	},
	["cls.mage.battle.w37.hum.004"] = {
		"Whoa. No. Smaller.",
		"That was going to be too much. You're welcome.",
	},
	["cls.mage.battle.w37.hum.005"] = {
		"The greedy part of me says keep it all. I know that voice. A little less.",
		"A full measure would be easy. So I pour some out.",
	},
	["cls.mage.battle.w37.hum.006"] = {
		"staggers half a step from something still in {g:his|her} hands.",
		"rocks onto {g:his|her} heels, swears softly, and takes a smaller hold.",
	},
	["cls.mage.battle.w37.hum.007"] = {
		"There. Like a latch.",
		"It clicks. Nobody else would know.",
		"Nothing fits. Then one piece does, and all the rest behind it.",
	},
	["cls.mage.battle.w37.hum.008"] = {
		"stops short, as at a key turning.",
		"smiles a little: something has gone into place.",
		"feels it catch, and closes a hand on it.",
	},
	["cls.mage.battle.w37.hum.009"] = {
		"Click. Hear that? No, you wouldn't.",
		"Hah. Got it. You were saying?",
	},
	["cls.mage.battle.w37.hum.010"] = {
		"tries to bring both palms together and can't, quite.",
		"spreads {g:his|her} fingers. Something keeps them spread.",
		"makes a fist around something that won't be held.",
	},
	["cls.mage.battle.w37.hum.011"] = {
		"folds down one finger, then the next, and with each one something shuts.",
		"lifts the thumb last. The rest of the hand was waiting for it.",
	},
	["cls.mage.battle.w37.hum.012"] = {
		"lifts {g:his|her} hands, and their shadow comes out too pale.",
		"has clear, sharp hands, and a blurred shadow of them.",
	},
	["cls.mage.battle.w37.hum.013"] = {
		"Something beats in my palms, and not to my time.",
		"It has a rhythm of its own. Slower than I expected.",
		"Find the beat. Speak between strokes.",
	},
	["cls.mage.battle.w37.hum.014"] = {
		"taps a foot to a beat that comes from between {g:his|her} hands.",
		"listens to {g:his|her} own hands, and falls into step.",
	},
	["cls.mage.battle.w37.hum.015"] = {
		"My heart goes one way, this other pulse goes its own. They'll cross.",
		"Two pulses in this hand. One is mine.",
	},
	["cls.mage.battle.w37.hum.016"] = {
		"Shoulders down. Hands like a table.",
		"Still hands, loose neck, both feet down.",
		"Steady. A tremor here is a yard of error there.",
	},
	["cls.mage.battle.w37.hum.017"] = {
		"stands so still that the hands seem to hold up the rest.",
		"lets the tremor leave by the elbows.",
		"keeps both palms level, with an eye on the left.",
	},
	["cls.mage.battle.w37.hum.018"] = {
		"Don't mistake slow for stuck.",
		"I'm not shaking. The air is.",
	},
	["cls.mage.battle.w37.hum.019"] = {
		"All of it leans outward now. One word is holding it.",
		"Only my fingers are keeping it here.",
		"Last chance to say no. I see it go by, every time.",
	},
	["cls.mage.battle.w37.hum.020"] = {
		"holds it one word longer than needed.",
		"leans in, the last syllable still behind {g:his|her} teeth.",
		"goes quiet, everything gathered and nothing let go.",
	},
	["cls.mage.battle.w37.hum.021"] = {
		"I'm holding this. Think what comes after.",
		"Do you know what it takes to keep this in one hand?",
		"My arms are tiring. That's bad news.",
	},
	["cls.mage.battle.w37.hum.022"] = {
		"Letting go is the easy half. I don't trust the easy half.",
		"Almost. It has to want to leave.",
	},
	["cls.mage.battle.w37.hum.023"] = {
		"A thumb pressing behind each eye. That's the price, and it's honest.",
		"The strain sits behind the eyes.",
	},
	["cls.mage.battle.w37.hum.024"] = {
		"narrows {g:his|her} eyes against a glare that isn't there.",
		"strains to see what only the hands feel.",
		"shuts both eyes for just one syllable.",
	},
	["cls.mage.battle.w37.hum.025"] = {
		"Late. Always late, when I wait for it.",
		"Sideways. It came in sideways. Fine, I'll turn.",
		"How polite. It let me finish the word.",
	},
	["cls.mage.battle.w37.hum.026"] = {
		"It's coming. It had to find its shoes.",
		"Excuse the delay. It's usually prompt.",
		"Finally! No, I was talking to the magic.",
	},
	["cls.mage.battle.w37.hum.027"] = {
		"waits with a hand out, like someone owed change.",
		"holds out a palm, scowls at it, and gives it two good shakes.",
	},
	["cls.mage.battle.w37.hum.028"] = {
		"draws back a hand, and it returns slowly, as if through honey.",
		"reaches to the edge of sight for something, and finds it.",
		"leans on something that comes in from the side.",
	},
	["cls.mage.battle.w37.hum.029"] = {
		"It comes when I call. I thank it all the same, silently.",
		"It came in quietly, like a guest who knows the house.",
	},
	["cls.mage.battle.w37.hum.030"] = {
		"I wanted a thimbleful. This is a bucket.",
		"I asked for a small one. Look at the size of it.",
	},
	["cls.mage.battle.w37.hum.031"] = {
		"leans on the air with the heel of one hand, as on stiff dough.",
		"passes something unseen from palm to palm, baker's fashion.",
	},
	["cls.mage.battle.w37.hum.032"] = {
		"It starts at the heels. People look too high.",
		"Heels, back, arm. No shortcuts.",
		"The feet feel it rise. Then the hands.",
	},
	["cls.mage.battle.w37.hum.033"] = {
		"plants both feet, and seems to weigh more than before.",
		"settles back on {g:his|her} heels and draws upward, slowly, with both arms.",
		"straightens {g:his|her} back, and something climbs it.",
	},
	["cls.mage.battle.w37.hum.034"] = {
		"It's in my hands now. Choose quickly.",
		"This is the quiet part. It's short.",
	},
	["cls.mage.battle.w37.hum.035"] = {
		"After so many years, my hands know the weight before I do.",
		"A thousand times. Never the same touch.",
	},
	["cls.mage.battle.w37.hum.036"] = {
		"tests the air with a fingertip, as if to learn how thick it is.",
		"pushes a hand through air gone stiff as wet canvas.",
	},
	["cls.mage.battle.w37.hum.037"] = {
		"What if it doesn't come? Keep the hand out anyway.",
		"Nothing in the hands. Wait. Wait. There.",
	},
	["cls.mage.battle.w37.hum.038"] = {
		"measures a small gap between both palms, and guards it as if it were full.",
		"holds an empty space the way one holds a hot dish.",
	},
	["cls.mage.battle.w37.hum.039"] = {
		"begins to open a hand, from the last finger inward.",
		"unlocks {g:his|her} elbows, then {g:his|her} fingers, and lets the word run.",
		"holds, holds, and tips the palm.",
	},
	["cls.mage.battle.w37.hum.040"] = {
		"rubs a numb forearm, hard, and lifts it.",
		"opens and shuts a prickling hand before trusting it with anything.",
	},
	["cls.mage.battle.w37.hum.041"] = {
		"builds something in layers, with a pause after each, as if to let it dry.",
		"sets one thing on another in midair, patient as a mason.",
		"adds a little, looks, adds a bit more.",
	},
	["cls.mage.battle.w37.hum.042"] = {
		"murmurs without a pause, marking every fourth word with the chin.",
		"beats out the syllables on one thigh.",
	},
	["cls.mage.battle.w37.hum.043"] = {
		"watches what gathers between {g:his|her} hands with plain, unguarded attention.",
		"stares at two filling palms and, for half a word, at nothing else.",
	},
	["cls.mage.battle.w37.hum.044"] = {
		"hauls on something unseen, hand over hand, and it comes.",
		"takes up the slack of a rope that isn't there.",
		"gives the air a sharp tug, and the air gives a little.",
	},
	["cls.mage.battle.w37.hum.045"] = {
		"pinches something down to the size of a pea, and seems to prefer it so.",
		"presses a wide, vague something until it is no bigger than a plum stone.",
	},
	["cls.mage.battle.w37.near.001"] = {
		"You're a hair off plumb. I only mention it because that's where I plan to push.",
		"Everything upright is busy not falling. How busy are you?",
		"Where's a plumb line when I want one?",
	},
	["cls.mage.battle.w37.near.002"] = {
		"starts at the foe's lowest point and reads upward, like a column of figures.",
		"looks at the foe the way one looks at a bridge before trusting it.",
	},
	["cls.mage.battle.w37.near.003"] = {
		"squints at the foe along a raised thumb, as one checks whether a shelf is level.",
		"sizes up the foe with a thumb, then sizes up the thumb.",
	},
	["cls.mage.battle.w37.near.004"] = {
		"Whatever you do, do it twice. Once proves very little.",
		"Twice, please. Once is only an anecdote.",
		"Once more, slower.",
	},
	["cls.mage.battle.w37.near.005"] = {
		"Left or right? I say left. Half the time I'm a genius.",
		"It favors the left. Or the right. One of those is a fine observation.",
		"Left. But in pencil.",
	},
	["cls.mage.battle.w37.near.006"] = {
		"Guess a side. If it's wrong, let it be wrong early, while that's cheap.",
		"A bad guess can be mended. No guess can't.",
		"Choose. Correct it later.",
	},
	["cls.mage.battle.w37.near.007"] = {
		"Which side do you strike from? I'd like to be on the other.",
		"Show me your good side. I'll keep to the bad one.",
		"Left or right? Hand, paw, whatever.",
	},
	["cls.mage.battle.w37.near.008"] = {
		"steps once to the left, watches what that changes, and steps once to the right.",
		"sways to one side, as bait.",
	},
	["cls.mage.battle.w37.near.009"] = {
		"Three to one it's all for show. I'd put real coin on it.",
		"I bet you're pretending. The stake is me, so I've thought it over.",
		"All show. I'd bet on it. I am.",
	},
	["cls.mage.battle.w37.near.010"] = {
		"Suppose it's bluffing. Suppose it isn't. My hands have the same work either way.",
		"Real or pretend, the answer is the same. Give it.",
		"Bluff or not: work.",
	},
	["cls.mage.battle.w37.near.011"] = {
		"Should it be all show, I'll have been careful for nothing. I can live with that.",
		"Assume it means it. If I'm wrong on that side, I'm wrong and whole.",
		"Treat it as true. Always.",
	},
	["cls.mage.battle.w37.near.012"] = {
		"puts on a look of great confidence, one size too large, and fights from inside it.",
		"smiles, while both feet quietly retreat.",
	},
	["cls.mage.battle.w37.near.013"] = {
		"Are you quick? Be honest. There's a sum that hangs on it.",
		"Do be slow. I've already worked everything out for slow.",
		"How fast, roughly? In steps will do.",
	},
	["cls.mage.battle.w37.near.014"] = {
		"Whatever speed I guess, double it. I want to be wrong on the safe side.",
		"Faster than it looks. Assume it.",
	},
	["cls.mage.battle.w37.near.015"] = {
		"taps a count against one thigh, finds it too slow, and taps faster.",
		"counts silently, and dislikes the total.",
	},
	["cls.mage.battle.w37.near.016"] = {
		"Something about it is wrong by a little. I'd be calmer if it were a lot.",
		"One thing here doesn't fit. Give me an hour and I'd tell you which.",
		"What's missing? Something's missing.",
	},
	["cls.mage.battle.w37.near.017"] = {
		"You don't add up. I've been over you twice.",
		"There's a mistake in you somewhere. Hold on, I'll find it.",
		"Every time I count you, I get a new total.",
	},
	["cls.mage.battle.w37.near.018"] = {
		"frowns at the foe like a cook who smells something and can't say what.",
		"looks away, then back, to catch it out.",
	},
	["cls.mage.battle.w37.near.019"] = {
		"Three more steps. I'm not greedy. Three.",
		"Could you back up a little? A little more. No? Nothing?",
		"Somebody go back two steps. You or me, I don't mind.",
	},
	["cls.mage.battle.w37.near.020"] = {
		"Three steps are a whole sentence. Without them I get one word.",
		"Give me three steps and I'm dangerous. Give me none and I'm somebody in cloth.",
		"No room, no grammar.",
	},
	["cls.mage.battle.w37.near.021"] = {
		"I'd give a year of study for three steps of room.",
		"Three steps. I've never wanted anything so small so much.",
		"Only three steps. Please.",
	},
	["cls.mage.battle.w37.near.022"] = {
		"Come and get me. You'll stay where you arrive, and I won't.",
		"I can nail you down. Briefly. It'll do.",
	},
	["cls.mage.battle.w37.near.023"] = {
		"Blink is for real trouble. Define real trouble. Quickly.",
		"Blink now? No. Now? No. ...Now?",
	},
	["cls.mage.battle.w37.near.024"] = {
		"Back. Back. What's behind me? Back anyway.",
		"Walking backward on trust. Whose trust, I couldn't say.",
		"Let there be nothing behind me. Plenty of nothing.",
	},
	["cls.mage.battle.w37.near.025"] = {
		"backs away with one hand stretched out behind, feeling for whatever might be there.",
		"gives ground, as on unlit stairs.",
	},
	["cls.mage.battle.w37.near.026"] = {
		"If there's a hole behind me, kindly mention it.",
		"I'm going backward. Do shout if you see a ditch.",
		"What's behind me? No, don't say it like that.",
	},
	["cls.mage.battle.w37.near.027"] = {
		"Eyes on it. Let the heels find out about the ground.",
		"Heels first. Let them lead.",
	},
	["cls.mage.battle.w37.near.028"] = {
		"If it gets to me, everything I've studied has to fit in one word.",
		"If it's on top of me: short, ugly, now.",
		"Up close, clever is slow.",
	},
	["cls.mage.battle.w37.near.029"] = {
		"Being reached. That's the fear, the whole of it. Look at it once, then work.",
		"I can bear the noise. It's the thought of being held that I can't bear.",
	},
	["cls.mage.battle.w37.near.030"] = {
		"Don't. Don't come closer. Please.",
		"Keep off me, please. I don't know how to do this gently.",
		"I'm asking you. Stay there.",
	},
	["cls.mage.battle.w37.near.031"] = {
		"holds both palms out flat, as though the air could be asked to stay shut.",
		"closes in around one raised hand, as people do around a candle in a draft.",
	},
	["cls.mage.battle.w37.near.032"] = {
		"Hit as hard as you like. It comes out of the mana, not the ribs.",
		"Strike. I can put something between you and me, and it isn't cloth.",
	},
	["cls.mage.battle.w37.nerve.001"] = {
		"It won't go quiet in there this time. Very well, I'll work in the noise.",
		"Too many thoughts. Thread it anyway.",
		"Loud in here. Proceed.",
	},
	["cls.mage.battle.w37.nerve.002"] = {
		"The beginning is the hard part. After that it's only work.",
		"Starting. Starting is the steep bit.",
		"Give me one clean beginning. I'll manage the rest.",
	},
	["cls.mage.battle.w37.nerve.003"] = {
		"starts, stops, and starts properly.",
		"shapes a word twice without sound, and the third time gives it a voice.",
		"discards one word and takes another.",
	},
	["cls.mage.battle.w37.nerve.004"] = {
		"Bear with me. The opening word sticks, like a drawer.",
		"It's on the tip of my tongue. Duck.",
		"The word! The word. Ah, there.",
	},
	["cls.mage.battle.w37.nerve.005"] = {
		"What's said is said. Let it be the word I meant.",
		"No word goes back in the mouth. Choose.",
		"One word. Mean it.",
	},
	["cls.mage.battle.w37.nerve.006"] = {
		"Two shirts, one sheet, four cuffs. Why am I counting laundry?",
		"Of all the things I know, up comes the laundry list.",
		"Laundry? Now?",
	},
	["cls.mage.battle.w37.nerve.007"] = {
		"A smell of varnish, remembered out of nowhere. Why that? Why now?",
		"Varnish. Go away, varnish.",
		"Of all smells, varnish.",
	},
	["cls.mage.battle.w37.nerve.008"] = {
		"Cinnamon! That's what was missing. Sorry. Separate matter.",
		"I've just remembered where I put the key. Now, of all moments.",
		"Hold on, I nearly had that woman's name.",
	},
	["cls.mage.battle.w37.nerve.009"] = {
		"murmurs what sounds like a shopping list, frowns, and begins properly.",
		"says 'candles, twine, vinegar' very firmly, and only then the right words.",
		"whispers 'vinegar', and looks annoyed.",
	},
	["cls.mage.battle.w37.nerve.010"] = {
		"Fear in the left column, work in the right. Begin on the right.",
		"Two lists: what frightens me, what I can do. Only one is useful.",
		"Sort the fears by size. Good. Now leave them there.",
	},
	["cls.mage.battle.w37.nerve.011"] = {
		"I'm frightened. I'm also very thorough.",
		"Frightened, yes. Careless, no.",
		"My voice may shake. The order of things won't.",
	},
	["cls.mage.battle.w37.nerve.012"] = {
		"I know exactly what can go wrong. I'm starting all the same.",
		"Eleven things could go wrong here. Begin.",
		"I've imagined the worst in some detail. It didn't stop me.",
	},
	["cls.mage.battle.w37.nerve.013"] = {
		"Fear doesn't leave with the years. It learns to wait in line.",
		"Years, and it still knocks. I greet it and go out.",
	},
	["cls.mage.battle.w37.nerve.014"] = {
		"I'm not shouting! I'm aiming!",
		"Perfectly calm! Can't you hear how calm?",
		"I have never been calmer! Never!",
	},
	["cls.mage.battle.w37.nerve.015"] = {
		"There it is: I'm glad. Gladness has no business here.",
		"For a moment I liked it. Watch that.",
		"Who in here is so pleased? Oh. It's me.",
	},
	["cls.mage.battle.w37.nerve.016"] = {
		"smiles, notices it, and puts it away.",
		"covers a smile with the back of one hand until it has gone.",
	},
	["cls.mage.battle.w37.nerve.017"] = {
		"I wish I liked this less.",
		"Don't let me enjoy this.",
		"I was hoping to be bad at this. I'm not.",
	},
	["cls.mage.battle.w37.nerve.018"] = {
		"The grin? Curiosity, I swear.",
		"I'm not excited. I always talk this fast.",
	},
	["cls.mage.battle.w37.nerve.019"] = {
		"Is somebody watching? Stand up straight, in case.",
		"If that looked odd, it was on purpose.",
		"Why does it feel as if there were an audience?",
	},
	["cls.mage.battle.w37.nerve.020"] = {
		"adds a flourish nobody asked for, then the plain gesture that counts.",
		"spares one flourish for the spectators, real or imagined.",
	},
	["cls.mage.battle.w37.nerve.021"] = {
		"Seventeen, nineteen, twenty-three... don't mind me, it helps.",
		"A hundred and forty-four. No, nothing to do with you.",
		"Carry the two... yes, hello.",
	},
	["cls.mage.battle.w37.nerve.022"] = {
		"looks down at hands that are already moving.",
		"follows {g:his|her} own gesture with a moment's delay.",
	},
	["cls.mage.battle.w37.nerve.023"] = {
		"My hands have decided. I'm only here to talk.",
		"Excuse them. They start without me.",
		"Hands first, reasons later. It's not my best habit.",
	},
	["cls.mage.battle.w37.nerve.024"] = {
		"Long or short, that third syllable? Long. It was always long.",
		"It's long. Nearly sure it's long.",
		"Say it long and look confident.",
	},
	["cls.mage.battle.w37.nerve.025"] = {
		"There's one syllable I don't trust. You'll hear about it right after me.",
		"If this goes sideways, blame the fourth syllable.",
	},
	["cls.mage.battle.w37.nerve.026"] = {
		"slows for the hard syllable, the way one slows for a low beam.",
		"tries the difficult syllable two ways and keeps the second.",
		"leaves a small, careful space around one syllable.",
	},
	["cls.mage.battle.w37.nerve.027"] = {
		"I bruise like a pear. And yet here I am.",
		"I bruise if you look at me. So look elsewhere.",
	},
	["cls.mage.battle.w37.nerve.028"] = {
		"Breakable, yes. Movable, no.",
		"I can be broken. I can't be hurried.",
	},
	["cls.mage.battle.w37.nerve.029"] = {
		"stands very straight for someone with so little padding.",
		"plants both feet with great care, and leaves them there.",
	},
	["cls.mage.battle.w37.nerve.030"] = {
		"There's a button hanging by its last thread. Naturally I see it now.",
		"That button won't last. Hold on, button.",
	},
	["cls.mage.battle.w37.nerve.031"] = {
		"One moment. My lace.",
		"If I trip on this lace, you saw nothing.",
		"Are my buttons crooked? No? Fine.",
	},
	["cls.mage.battle.w37.nerve.032"] = {
		"discovers that one cuff is longer than the other, and sets the matter aside.",
		"tucks in a loose thread before anything else.",
	},
	["cls.mage.battle.w37.nerve.033"] = {
		"Apologies in advance. To everyone. To the ground, mostly.",
		"If I botch this, let it be known I was trying.",
		"Whatever happens next, I meant about half of it.",
	},
	["cls.mage.battle.w37.nerve.034"] = {
		"I could be in a quiet shop, sorting nails.",
		"There are people whose work is labeling jars. I envy them deeply.",
		"Beekeeping. One hears good things about beekeeping.",
	},
	["cls.mage.battle.w37.nerve.035"] = {
		"looks like someone who had planned on doing sums instead.",
		"gazes past the foe for a moment, at some far duller place.",
	},
	["cls.mage.battle.w37.nerve.036"] = {
		"Don't go telling people I was afraid. One of them would worry.",
		"Somebody would scold me for this. Rightly.",
	},
	["cls.mage.battle.w37.nerve.037"] = {
		"I can do this as often as it takes.",
		"If it fails, I'll say it better. And then better than that.",
		"Nine failures don't frighten me. There's a tenth try.",
	},
	["cls.mage.battle.w37.nerve.038"] = {
		"sets {g:his|her} jaw like a bolt going home.",
		"leans forward very slightly, as into a heavy gate.",
	},
	["cls.mage.battle.w37.nerve.039"] = {
		"The start I know. The end I can picture. Don't look at the middle.",
		"The middle? Hush about the middle.",
		"Skip ahead in your head: it's done, it's quiet. Now begin.",
	},
	["cls.mage.battle.w37.nerve.040"] = {
		"I have a beginning and an end. The middle is your problem too.",
		"Ask about the middle and I'll change the subject.",
	},
	["cls.mage.battle.w37.nerve.041"] = {
		"My thoughts have heavy boots on.",
		"It's like thinking through wool. Pick short words.",
		"Tired, up there where the words are kept. They still come.",
	},
	["cls.mage.battle.w37.nerve.042"] = {
		"My head is full already. You'll have to squeeze in.",
		"The short version, please. I've been thinking too much.",
	},
	["cls.mage.battle.w37.nerve.043"] = {
		"blinks hard, twice, like someone wiping a slate.",
		"loses the thread, and finds it with visible effort.",
	},
	["cls.mage.battle.w37.nerve.044"] = {
		"The left foot leads. I can't prove it helps.",
		"Left foot first. Don't ask.",
	},
	["cls.mage.battle.w37.nerve.045"] = {
		"My heart is counting faster than I am. Don't race it.",
		"Let the heart run. I'll keep the count.",
	},
	["cls.mage.battle.w37.nerve.046"] = {
		"That thumping? My heart. Talk over it.",
		"If you can hear my heart, kindly pretend otherwise.",
	},
	["cls.mage.battle.w37.notice.001"] = {
		"holds up one palm, politely, until the last syllable is in its place.",
		"asks the foe for patience with a raised palm, and uses up all of it.",
	},
	["cls.mage.battle.w37.notice.002"] = {
		"asks the foe a short question, and looks sorry not to have time for the answer.",
		"puts a real question to the foe and waits, for an instant, to be told.",
	},
	["cls.mage.battle.w37.notice.003"] = {
		"begins a proper bow, gets as far as the elbows, and gives it up.",
		"starts on a formal greeting and drops it at the second word.",
		"attempts a courteous bow and a spell together. The bow loses.",
	},
	["cls.mage.battle.w37.notice.004"] = {
		"speaks to the foe as one speaks to a child with a fever.",
		"lowers {g:his|her} voice until it is almost kind. The hands stay up.",
	},
	["cls.mage.battle.w37.notice.005"] = {
		"promises the foe utter ruin, in the tone of a person ordering flour.",
		"threatens the foe as if reading out the price of turnips.",
		"recites a threat, and skips the dull part.",
	},
	["cls.mage.battle.w37.notice.006"] = {
		"says a number aloud, looks the foe over, and says a smaller one.",
		"tells the foe a number, with no explanation.",
		"gives the foe a figure, then corrects it upward.",
	},
	["cls.mage.battle.w37.notice.007"] = {
		"offers the foe a chair that does not exist.",
		"waves the foe to an invisible seat, with every sign of sincerity.",
	},
	["cls.mage.battle.w37.notice.008"] = {
		"thanks the foe for coming, warmly, and raises both hands.",
		"thanks the foe in advance for its help with something.",
	},
	["cls.mage.battle.w37.notice.009"] = {
		"directs the foe a little to the right, like a person hanging a picture.",
		"points out to the foe, patiently, where it ought to stand.",
		"waves the foe left, then left, then stop.",
	},
	["cls.mage.battle.w37.notice.010"] = {
		"tells the foe, quite plainly, that {g:he|she} is sorry.",
		"says something to the foe that sounds like regret, and may be.",
	},
	["cls.mage.battle.w37.notice.011"] = {
		"says please to the foe, quietly, with the next word ready.",
		"asks the foe to leave, both hands already cupped around something unseen.",
	},
	["cls.mage.battle.w37.notice.012"] = {
		"calls the foe something with five syllables, and waits for it to land.",
		"insults the foe in words so long that the insult needs explaining.",
	},
	["cls.mage.battle.w37.notice.013"] = {
		"warns the foe at length, loses the thread, and sums up: run.",
		"begins a detailed warning, then simply says: boom.",
	},
	["cls.mage.battle.w37.notice.014"] = {
		"says one level sentence, and the air draws back to make room for it.",
		"speaks to the foe without shouting, and every word arrives.",
	},
	["cls.mage.battle.w37.notice.015"] = {
		"tells the foe its chances, rounds them down, and apologizes for the rounding.",
		"works out the foe's chances and politely keeps them quiet.",
	},
	["cls.mage.battle.w37.notice.016"] = {
		"greets the foe with every consonant in its place.",
		"wishes the foe a good day, as carefully as if the words might go off.",
	},
	["cls.mage.battle.w37.notice.017"] = {
		"I promised it this would be quick. Who was I comforting?",
		"It will be quick, I said. I think I was the one who needed to hear it.",
	},
	["cls.mage.battle.w37.notice.018"] = {
		"Let it hurry. My mistakes all live in haste.",
		"Haste is where I keep my mistakes. I won't visit.",
		"Slowly. It can have all the haste it likes.",
	},
	["cls.mage.battle.w37.notice.019"] = {
		"I asked how fast it runs. Now I'll have to find out.",
		"I asked. Silence. That one I'll have to measure.",
	},
	["cls.mage.battle.w37.notice.020"] = {
		"Say yes. Please say yes. I have the other thing ready.",
		"Take the offer. I don't want to use what I'm holding.",
	},
	["cls.mage.battle.w37.notice.021"] = {
		"I told it I was calm. It took that better than I did.",
		"I said I wasn't afraid. The voice did rather well.",
	},
	["cls.mage.battle.w37.notice.022"] = {
		"It, I said. But to itself, surely, it's an I.",
		"I called it a thing, out loud. I'd hate to be called that.",
	},
	["cls.mage.battle.w37.notice.023"] = {
		"So many words, and not one that says: go home.",
		"There ought to be a word that turns a foe around and sends it home.",
		"Nobody has found the word for sending a foe home. I'd have used it.",
	},
	["cls.mage.battle.w37.notice.024"] = {
		"Nine syllables without a slip, and not one good retort.",
		"The perfect answer will come. In an hour.",
	},
	["cls.mage.battle.w37.notice.025"] = {
		"Please, I said. To that. Out loud.",
		"Why am I being so polite? Keep going, it's working on me.",
	},
	["cls.mage.battle.w37.notice.026"] = {
		"Keep the voice kind. The hands will do the other part.",
		"A kind voice, at least. It costs no mana.",
	},
	["cls.mage.battle.w37.notice.027"] = {
		"I'm talking too much. It's the gap before the spell that scares me.",
		"If I keep talking, I needn't hear myself think.",
	},
	["cls.mage.battle.w37.notice.028"] = {
		"Maybe it doesn't follow a word. People don't either, and they nod.",
		"Does it follow me? It's as attentive as most people.",
		"At least it doesn't say: yes, but in practice?",
	},
	["cls.mage.battle.w37.notice.029"] = {
		"What a thing to say first to a stranger.",
		"Some people start with hello. I start with this.",
		"The first thing it hears from me, and it won't be nice.",
	},
	["cls.mage.battle.w37.plan.001"] = {
		"First item: you. There is no second item.",
		"Everything else can queue behind you.",
		"You, then. First on the list.",
	},
	["cls.mage.battle.w37.plan.002"] = {
		"First the dull thing. Then the clever one, if it's still needed.",
		"Dull first. Clever can wait.",
		"Do the dull thing well.",
	},
	["cls.mage.battle.w37.plan.003"] = {
		"murmurs a list of three things to do and begins with the second.",
		"whispers two, then one, then three.",
		"ticks off a list nobody else can see.",
	},
	["cls.mage.battle.w37.plan.004"] = {
		"First this, then that. What was that? Never mind. This.",
		"I had an order for all this. It began with an M. Or an N.",
		"Start anywhere. Start somewhere. Start!",
	},
	["cls.mage.battle.w37.plan.005"] = {
		"A carpenter knocks on the beam before he cuts. So: knock.",
		"Tap. Listen. Then cut.",
	},
	["cls.mage.battle.w37.plan.006"] = {
		"Don't judge me by the first one. It's only there to say hello.",
		"The first one's small. The second has been eating well.",
		"Just a little something to begin.",
	},
	["cls.mage.battle.w37.plan.007"] = {
		"readies something small and plain, the way one tries a stair before trusting it.",
		"starts low and modest, one hand barely raised, saving the other.",
		"raises one hand. Only one.",
	},
	["cls.mage.battle.w37.plan.008"] = {
		"Begin modestly. The proud open with everything, and then they're only people in cloth.",
		"Small beginnings. Pride can wait outside.",
	},
	["cls.mage.battle.w37.plan.009"] = {
		"The long one wants three quiet seconds. Who has ever been given three?",
		"Long version? Short? Short.",
		"The short one, then. Pity.",
	},
	["cls.mage.battle.w37.plan.010"] = {
		"This one takes a while to say. Bear with me.",
		"Would you hold that thought? Mine has a lot of syllables.",
		"I'll need a few more syllables.",
	},
	["cls.mage.battle.w37.plan.011"] = {
		"Four seconds is a long time to stand still and trust my own mouth.",
		"Stand still. Say all of it. That's the brave part.",
		"Don't move. Keep talking.",
	},
	["cls.mage.battle.w37.plan.012"] = {
		"mouths the long version, shakes {g:his|her} head, and settles on the short one.",
		"trims a sentence silently, piece by piece, until it fits the time there is.",
	},
	["cls.mage.battle.w37.plan.013"] = {
		"Not there. Not there either. Here will do.",
		"Where would I aim? Right. Not there.",
		"Anywhere but there.",
	},
	["cls.mage.battle.w37.plan.014"] = {
		"shifts half a pace to the left, weighs the result, and shifts another half.",
		"tries two places to stand, dislikes both, and keeps the first.",
	},
	["cls.mage.battle.w37.plan.015"] = {
		"I'm moving. Please don't feel you have to follow.",
		"Could you stand just there? No, there. Never mind, I'll do it.",
	},
	["cls.mage.battle.w37.plan.016"] = {
		"Never the same spot twice. That's where they find the careful ones who got tired.",
		"Say it, then move. Say it, then move.",
	},
	["cls.mage.battle.w37.plan.017"] = {
		"Keep one thing unsaid: the one I can still say when I'm frightened.",
		"Which one survives panic? Good. Save that one.",
	},
	["cls.mage.battle.w37.plan.018"] = {
		"You're about to meet most of what I know.",
		"I'm keeping one back. Guess which.",
		"All my tricks but one.",
	},
	["cls.mage.battle.w37.plan.019"] = {
		"keeps two fingers folded tight against the palm, holding something back there.",
		"offers the foe one open hand and keeps the other behind {g:him|her}, closed.",
		"keeps one hand out of it.",
	},
	["cls.mage.battle.w37.plan.020"] = {
		"Hold back enough to leave with. Leaving has a price too.",
		"Never spend the way home.",
	},
	["cls.mage.battle.w37.plan.021"] = {
		"Hold the Counterspell. Let the small talk through.",
		"Cut the word it leans on, never the first one.",
		"Wait for the pause before the long word. Then: no.",
	},
	["cls.mage.battle.w37.plan.022"] = {
		"My work goes off sideways when I'm interrupted. Ask anyone sideways.",
		"Let me finish. Really. For everyone's sake.",
		"Don't. I'm only halfway through.",
	},
	["cls.mage.battle.w37.plan.023"] = {
		"holds a word between the teeth like a tailor with a pin, hands already busy.",
		"stops halfway through a word and keeps it whole, lips parted, waiting for the gap.",
		"waits, mouth full of consonants.",
	},
	["cls.mage.battle.w37.plan.024"] = {
		"One of my sentences will get broken. Choose now which I can spare.",
		"Lead with the one I can afford to lose.",
	},
	["cls.mage.battle.w37.plan.025"] = {
		"Find the way out now, while looking is free.",
		"One way out. Two. Good, begin.",
		"Exit first. Then courage.",
	},
	["cls.mage.battle.w37.plan.026"] = {
		"I know how I'm leaving. Have you given it any thought?",
		"I've an exit. I hope to waste it.",
	},
	["cls.mage.battle.w37.plan.027"] = {
		"marks the way out with a sidelong look and turns the back foot toward it.",
		"looks at the foe, at the way out, and at the foe, in that order.",
	},
	["cls.mage.battle.w37.plan.028"] = {
		"Keep Blink. Keep it. Keep it. That's the plan.",
		"Blink is for the second mistake. I'm allowed one before that.",
	},
	["cls.mage.battle.w37.plan.029"] = {
		"Plan one, plan two. Plan three is running, so let's be good at the first two.",
		"Plan three is running. Mostly knees.",
		"Plan one. Cross your fingers.",
	},
	["cls.mage.battle.w37.plan.030"] = {
		"If this doesn't work, you'll see something much less elegant.",
		"The other plan is messier.",
		"Hope the neat way works. You won't enjoy the other.",
	},
	["cls.mage.battle.w37.plan.031"] = {
		"mutters an if, then another if, then a very firm then.",
		"argues briefly with {g:himself|herself}, loses, and takes up position.",
		"recites the last plan, then the first.",
	},
	["cls.mage.battle.w37.plan.032"] = {
		"Something will go wrong. I get one second to be sorry, and then I work.",
		"Be sorry later. Work now.",
	},
	["cls.mage.battle.w37.plan.033"] = {
		"What if it fails? And the second? And the third? Start. Please, start.",
		"I've planned for eleven disasters. It will be the twelfth.",
		"Enough ifs. Go.",
	},
	["cls.mage.battle.w37.plan.034"] = {
		"Wait, I've a better idea.",
		"New plan. Worse for you, sorry.",
		"Forget what I was about to do. I have.",
	},
	["cls.mage.battle.w37.plan.035"] = {
		"begins one gesture, frowns, and bends it into another without lowering the hand.",
		"wipes an unfinished sign away with a flat palm and starts a simpler one.",
		"undoes the gesture and starts over.",
	},
	["cls.mage.battle.w37.plan.036"] = {
		"I'd like to get this right. You'd like me to take all the time I need.",
		"No hurry. I'm only dangerous when I'm careful.",
	},
	["cls.mage.battle.w37.plan.037"] = {
		"The hands want to hurry. The hands have never been right about that.",
		"Half that speed. Now half of that.",
		"Hands, wait for the head.",
	},
	["cls.mage.battle.w37.plan.038"] = {
		"Quick and ugly, then.",
		"No polish. No flourish. There.",
	},
	["cls.mage.battle.w37.plan.039"] = {
		"speaks like a person measuring oil by the drop, and will not be rushed.",
		"waits. Waits a little more. Then both hands move together.",
	},
	["cls.mage.battle.w37.plan.040"] = {
		"Whatever it is, it has a middle. Aim there.",
		"Middle. Edges are for show-offs.",
		"Middle. Middle. Not the clever bit. Middle.",
	},
	["cls.mage.battle.w37.plan.041"] = {
		"The ground never dodges. I'll start with the ground.",
		"I'm aiming at the ground. You're welcome to step off it.",
	},
	["cls.mage.battle.w37.plan.042"] = {
		"picks a spot no wider than a coin and does not look away from it.",
		"lowers the aim by a hand's breadth, then by a finger's.",
		"aims low. Then lower.",
	},
	["cls.mage.battle.w37.plan.043"] = {
		"There's a big one. You'd have to earn it.",
		"The good one isn't for hellos.",
		"You may ask for the big one. I may say no.",
	},
	["cls.mage.battle.w37.plan.044"] = {
		"The big one isn't for opening. The big one isn't for opening. Good.",
		"Put the big one down. Down.",
	},
	["cls.mage.battle.w37.plan.045"] = {
		"The great word last, and only if every small one has failed.",
		"Not the great word. Not for this.",
	},
	["cls.mage.battle.w37.plan.046"] = {
		"lets a huge gesture begin at the shoulder and finishes it with two fingers.",
		"winds up for something enormous, then does something neat.",
		"starts grand and ends small.",
	},
	["cls.mage.battle.w37.plan.047"] = {
		"Hands, if it has hands. Feet, if it has feet. After that, nothing in particular.",
		"Look at all of it. Stare at none of it.",
		"Watch. Watch. Now stop watching.",
	},
	["cls.mage.battle.w37.plan.048"] = {
		"looks high, then low, then lets the gaze go wide and rest on nothing.",
		"studies the foe from the ground up, once, the way one reads a price list.",
	},
	["cls.mage.battle.w37.plan.049"] = {
		"I'm looking slightly to your left. It works better, trust me.",
		"Don't mind the staring. I'm reading ahead.",
	},
	["cls.mage.battle.w37.plan.050"] = {
		"Get to the last syllable. The rest only walk it to the door.",
		"The last syllable does the work. Don't swallow it.",
		"All the way to the end. Then look.",
	},
	["cls.mage.battle.w37.plan.051"] = {
		"I've started now. It'd be rude to stop.",
		"Halfway is no place to stop.",
	},
	["cls.mage.battle.w37.plan.052"] = {
		"Begun by this hand, and by this hand ended.",
		"What I open here, I will close.",
	},
	["cls.mage.battle.w37.plan.053"] = {
		"moves {g:his|her} lips through the whole sentence, to the very end, before giving it any voice.",
		"gives the final syllable its full length, unhurried.",
		"closes the sentence like a latch.",
	},
	["cls.mage.battle.w37.plan.054"] = {
		"If it's pretty, don't look.",
		"Admire it later. From memory.",
		"Eyes front. Let it glow.",
	},
	["cls.mage.battle.w37.plan.055"] = {
		"This will be beautiful, and I'm going to miss it. That's the job.",
		"Tell me later if it was pretty.",
	},
	["cls.mage.battle.w37.plan.056"] = {
		"wipes a small proud smile away with the back of a hand and faces front.",
		"refuses, with visible effort, to look pleased.",
	},
	["cls.mage.battle.w37.plan.057"] = {
		"Bright work draws the gaze. Let it shine unseen; I look ahead.",
		"Whoever stops to watch the light never sees what comes behind it.",
	},
	["cls.mage.battle.w37.plan.058"] = {
		"Backward, yes. Around, never.",
		"Don't turn. Whatever I hear, don't turn.",
	},
	["cls.mage.battle.w37.plan.059"] = {
		"I may step back from you. I will not turn my back on you.",
		"You'll only see me from the front.",
	},
	["cls.mage.battle.w37.plan.060"] = {
		"sets one heel behind the other without looking down, leaving the heels to find their way.",
		"turns as the foe turns, always facing it, steady as a compass needle.",
	},
	["cls.mage.battle.w37.plan.061"] = {
		"End it clean. Nothing should have to wait while I get it right.",
		"Once, then. And properly.",
	},
	["cls.mage.battle.w37.plan.062"] = {
		"I like to leave things as I found them. You'll be the exception.",
		"I tidy up after myself. I'm counting you in that.",
	},
	["cls.mage.battle.w37.plan.063"] = {
		"My guess: it won't like the cold. Now let's see how wrong I am.",
		"Guess. Check. Guess better.",
	},
	["cls.mage.battle.w37.plan.064"] = {
		"I have a theory about you. Hold on to something.",
		"Let me be wrong about you once. Only once.",
		"You're a guess at the moment. I'm about to check.",
	},
	["cls.mage.battle.w37.plan.065"] = {
		"whispers a guess, waits, and whispers a better one.",
		"leans a little to one side, checking the foe against something worked out beforehand.",
	},
	["cls.mage.battle.w37.plan.066"] = {
		"sets both feet, then loosens both hands.",
		"looks only at the very next thing.",
	},
	["cls.mage.battle.w37.plan.067"] = {
		"rearranges something invisible with quick fingers, left to right.",
		"puts the invisible second thing first.",
	},
	["cls.mage.battle.w37.say.001"] = {
		"A word of warning: I finish my sentences.",
		"Half-said sentences bother me. Be warned.",
		"What I start saying, I say to the end.",
	},
	["cls.mage.battle.w37.say.002"] = {
		"Please step aside. What comes next travels straight.",
		"I throw straight. Do be somewhere else.",
		"Not there. There is where it's going.",
	},
	["cls.mage.battle.w37.say.003"] = {
		"Go, please. What leaves my hands can't be called back.",
		"Once I let this go, I can't ask it to return. So go.",
	},
	["cls.mage.battle.w37.say.004"] = {
		"Stop. So far I'm only talking.",
		"These are still just words. Stop while they are.",
		"Stop. The next word does something.",
	},
	["cls.mage.battle.w37.say.005"] = {
		"Six words. Seven, if you're stubborn.",
		"I make it six words. Perhaps a seventh, for neatness.",
		"Six words, and that was one of them.",
	},
	["cls.mage.battle.w37.say.006"] = {
		"About as long as an egg takes. Soft.",
		"An egg's worth of time. Hard-boiled, at worst.",
		"Do you like eggs? This takes one egg.",
	},
	["cls.mage.battle.w37.say.007"] = {
		"I'd put you at four spells. I round up.",
		"Four, I think. Three and a bit, to be honest.",
	},
	["cls.mage.battle.w37.say.008"] = {
		"My estimate? Bad, give or take.",
		"Want a forecast? Bad. I could be off by a little.",
	},
	["cls.mage.battle.w37.say.009"] = {
		"That wasn't an insult. It was a number.",
		"I'm not swearing at you. I'm counting.",
		"It sounds rude, I know. It's arithmetic.",
	},
	["cls.mage.battle.w37.say.010"] = {
		"Rushed work is bad work. Ask any baker.",
		"Do you hurry dough? Then don't hurry me.",
		"Nobody shouts at dough.",
	},
	["cls.mage.battle.w37.say.011"] = {
		"I say you'll go left. Five coppers on it.",
		"Five coppers on left. Don't let me down.",
		"Left? Right? I've got five coppers on left.",
	},
	["cls.mage.battle.w37.say.012"] = {
		"I'd wager you want this as little as I do.",
		"I don't want this. I'd bet you don't either.",
	},
	["cls.mage.battle.w37.say.013"] = {
		"Quickly: what do you weigh?",
		"Your weight, please. A guess will do.",
		"How much do you weigh? It matters, I promise.",
	},
	["cls.mage.battle.w37.say.014"] = {
		"What do you do on a quiet day? I'd truly like to hear.",
		"What's an ordinary day, for you? Before this one, I mean.",
		"Is there something you'd rather be doing? So would I.",
	},
	["cls.mage.battle.w37.say.015"] = {
		"Eleven. I'd got to eleven, out of twelve.",
		"Eleven things in order, one to go, and now you.",
	},
	["cls.mage.battle.w37.say.016"] = {
		"Bad moment. I say that about all of them.",
		"Is there a good moment? I've never been shown one.",
		"Of all the moments. Well, this one, then.",
	},
	["cls.mage.battle.w37.say.017"] = {
		"I had a whole introduction. It had a middle.",
		"The short form, then: hello.",
		"Good day, my name is... No. No time.",
	},
	["cls.mage.battle.w37.say.018"] = {
		"Know who stands here: a mage, ready, and not glad of it.",
		"You face a mage. I say it so that you may choose.",
		"A mage stands here. It's right that you know.",
	},
	["cls.mage.battle.w37.say.019"] = {
		"This can still end with everyone upright.",
		"Nobody has to fall. I've checked. It's possible.",
		"Everyone home in one piece. It can be done.",
	},
	["cls.mage.battle.w37.say.020"] = {
		"I'll turn around if you do. On three.",
		"On three, you go and I go. One. Two. Well?",
		"Both backwards, nice and slow. Who starts?",
	},
	["cls.mage.battle.w37.say.021"] = {
		"Go home. I'll tell everyone you won.",
		"Leave, and the victory's yours. I'll even describe it.",
		"You win. Off you go. Congratulations.",
	},
	["cls.mage.battle.w37.say.022"] = {
		"A bucket. That's what you needed.",
		"Next time, bring a bucket. Full.",
		"Did nobody mention a bucket?",
	},
	["cls.mage.battle.w37.say.023"] = {
		"A tip: avoid people who mumble numbers.",
		"When somebody starts counting at you, leave.",
	},
	["cls.mage.battle.w37.say.024"] = {
		"You stop a mage before the first word. That was the eighth.",
		"The moment to stop me was four words ago.",
	},
	["cls.mage.battle.w37.say.025"] = {
		"Easy now. It's only one word.",
		"There, there. One small word, and done.",
		"Hush. It's shorter than you think.",
	},
	["cls.mage.battle.w37.say.026"] = {
		"I'm speaking softly. Let me go on doing that.",
		"I could be loud. Please don't ask me to.",
		"This is my quiet voice. I'd like to keep it.",
	},
	["cls.mage.battle.w37.say.027"] = {
		"Lie down. Say you were tired. I'll believe you.",
		"Nobody would blame you for lying down.",
	},
	["cls.mage.battle.w37.say.028"] = {
		"Doom, ruin, and so on.",
		"Tremble, et cetera. You know how it goes.",
		"Ruin, ashes, despair. Have I left anything out?",
	},
	["cls.mage.battle.w37.say.029"] = {
		"One disaster, coming up. Shall I wrap it?",
		"The usual disaster? Right away.",
		"A small disaster or a large one? Large it is.",
	},
	["cls.mage.battle.w37.say.030"] = {
		"There are greater mages. You'll have to make do.",
		"You could have met a better one. You got me.",
	},
	["cls.mage.battle.w37.say.031"] = {
		"Do watch the left hand. It's the good part.",
		"The left hand. Everyone misses the left hand.",
		"Are you watching? This bit isn't easy.",
	},
	["cls.mage.battle.w37.say.032"] = {
		"I'm frightened too. In alphabetical order.",
		"Me, scared? Yes. Neatly, but yes.",
	},
	["cls.mage.battle.w37.say.033"] = {
		"Will it work on you? I'd like to know too.",
		"It works on barrels. On you, I'll find out.",
		"Honestly? I've no idea what this does to you.",
	},
	["cls.mage.battle.w37.say.034"] = {
		"My hands shake. The words don't.",
		"Yes, look at my hands. Then listen to me.",
	},
	["cls.mage.battle.w37.say.035"] = {
		"Ask me for bread. I'd so much rather be asked for bread.",
		"I make good bread, you know. I'd sooner do that.",
		"Are you hungry? Say you're only hungry.",
	},
	["cls.mage.battle.w37.say.036"] = {
		"Any last words? I have nine.",
		"Last word? Mine's longer.",
	},
	["cls.mage.battle.w37.say.037"] = {
		"Don't touch it. Don't lick it, either.",
		"It isn't for licking.",
		"Look, don't touch. Same as in a shop.",
	},
	["cls.mage.battle.w37.say.038"] = {
		"Pick a number. Wrong.",
		"Think of a number. No, smaller.",
	},
	["cls.mage.battle.w37.say.039"] = {
		"Behold! Wait. Now behold.",
		"Prepare to be amazed. Not by that. By this.",
	},
	["cls.mage.battle.w37.say.040"] = {
		"Forty-one, forty-two. Sorry, did you want something?",
		"Don't talk to me. Forty-three.",
		"Forty-four. You'll cost me forty-five.",
	},
	["cls.mage.battle.w37.say.041"] = {
		"Twelve. You'll find out what at thirteen.",
		"I'm at twelve. Nobody likes thirteen.",
		"Twelve. Don't ask.",
	},
	["cls.mage.battle.w37.say.042"] = {
		"Three. Two. I can stop at two. Say something.",
		"I'm counting slowly. The slowness is for you.",
		"Two and a half. You see? I'm trying.",
	},
	["cls.mage.battle.w37.say.043"] = {
		"Run, and I won't throw a thing at your back.",
		"I don't strike at backs. Turn yours and go.",
		"If you run, I stay here. You have my word.",
	},
	["cls.mage.battle.w37.say.044"] = {
		"I've decided not to enjoy this.",
		"I won't enjoy it. Help me keep to that.",
		"No, I won't smile about this.",
	},
	["cls.mage.battle.w37.say.045"] = {
		"Weddings, no. Parties, no. This, yes.",
		"I don't do children's parties. I do this.",
	},
	["cls.mage.battle.w37.say.046"] = {
		"You're well made. I'm sorry to be the one testing it.",
		"Whatever made you took care. I can see that.",
		"Well made. What a pity.",
	},
	["cls.mage.battle.w37.say.047"] = {
		"Good entrance. Mine tend to involve a door handle and a sleeve.",
		"As entrances go: not bad.",
	},
	["cls.mage.battle.w37.say.048"] = {
		"One thread breaks. Now try the whole cloth.",
		"Cloth is only thread that was patient. Mind it.",
		"Thread is weak. Cloth isn't. Think it over.",
	},
	["cls.mage.battle.w37.say.049"] = {
		"You're wondering about the sleeves. Keep wondering.",
		"Wide cuffs. There's a reason. Guess.",
	},
	["cls.mage.battle.w37.say.050"] = {
		"Some water first? I always offer.",
		"Water? It's fresh. No? On with it, then.",
		"Thirsty? There's still time to be a guest.",
	},
	["cls.mage.battle.w37.say.051"] = {
		"Excuse the mess. It's about to be one.",
		"I'd have tidied up, but what would be the point?",
	},
	["cls.mage.battle.w37.say.052"] = {
		"A volunteer! At last. Don't move.",
		"How kind of you to help. Stand anywhere.",
		"I needed somebody to try this on. Thank you!",
	},
	["cls.mage.battle.w37.say.053"] = {
		"A little to the left. There. Thank you.",
		"One step left, if you would. Perfect.",
		"Could you turn slightly? The other way.",
	},
	["cls.mage.battle.w37.say.054"] = {
		"If there's a puddle, stay out of it.",
		"Keep out of puddles. I'm serious.",
	},
	["cls.mage.battle.w37.say.055"] = {
		"Sorry, wrong word. Here's the right one.",
		"No, that means butter. One moment.",
		"Let me say that better.",
	},
	["cls.mage.battle.w37.say.056"] = {
		"Wizard is for signboards. Mage.",
		"Not conjurer. Mage. Conjurers get paid.",
	},
	["cls.mage.battle.w37.say.057"] = {
		"I'm not pointing at you. Slightly behind you.",
		"That finger isn't rude. It's exact.",
	},
	["cls.mage.battle.w37.say.058"] = {
		"I know forty ways to end this. I wanted the forty-first.",
		"Forty ways to do harm. I'd trade them all for one good one.",
		"Forty ways, and not a gentle one among them.",
	},
	["cls.mage.battle.w37.say.059"] = {
		"Let it be remembered that I asked first.",
		"I asked. May that count for something.",
		"At least I asked. I'd have asked twice.",
	},
	["cls.mage.battle.w37.slip.001"] = {
		"Pardon me, I appear to be standing on myself.",
		"Held fast by my own hem. Gloat if you must, but briefly.",
		"Hem. All's well. Hem.",
	},
	["cls.mage.battle.w37.slip.002"] = {
		"flicks the hem clear with one heel, a small neat movement that took somebody a lot of falls.",
		"steps back. A seam gives its opinion.",
	},
	["cls.mage.battle.w37.slip.003"] = {
		"Lift the hem, then the foot. People have died of the other order.",
		"Hem first, heel second. Small things in their place.",
		"Hem. Heel. Good.",
	},
	["cls.mage.battle.w37.slip.004"] = {
		"My sleeve's caught. On what? On me, apparently.",
		"A moment. I'm attached to something.",
		"Sleeve. Sleeve! Whose side are you on?",
	},
	["cls.mage.battle.w37.slip.005"] = {
		"tugs at a caught sleeve with one hand and keeps the other raised, as though the two had never met.",
		"loses a brief argument with a cuff.",
	},
	["cls.mage.battle.w37.slip.006"] = {
		"If it comes out crooked and still works, I meant it crooked.",
		"Should this work by mistake, nobody move. I'll want to find the mistake.",
		"Crooked counts.",
	},
	["cls.mage.battle.w37.slip.007"] = {
		"A wrong word that works means I never knew the rule. Only the habit.",
		"If it answers to the wrong word, what have I been saying all along?",
		"What did it answer to, then?",
	},
	["cls.mage.battle.w37.slip.008"] = {
		"mispronounces something, winces, waits, and looks almost let down by the silence.",
		"shuts both eyes on the last consonant.",
	},
	["cls.mage.battle.w37.slip.009"] = {
		"Did I say that with an R? Then I'd stand farther off.",
		"One syllable too many. I wonder where it'll come out.",
		"The stress goes on the second. The second!",
	},
	["cls.mage.battle.w37.slip.010"] = {
		"That's the word for lamps. How does one stop halfway through a lamp?",
		"Lovely word. Perfect word. For drying laundry.",
		"Lamps. I'm doing lamps. Why lamps?",
	},
	["cls.mage.battle.w37.slip.011"] = {
		"You were about to get a warm bath. Let me rephrase.",
		"That one keeps fish fresh. Bear with me.",
		"Wrong one. You'd have been delighted.",
	},
	["cls.mage.battle.w37.slip.012"] = {
		"begins a gesture with great assurance, recognizes it, and turns it into dusting a sleeve.",
		"gets three words in, and turns back.",
	},
	["cls.mage.battle.w37.slip.013"] = {
		"Lost it. Fine. From the start, and slower than feels safe.",
		"Begin over. The beginning is right where I left it.",
		"From the top. No sulking.",
	},
	["cls.mage.battle.w37.slip.014"] = {
		"The first try is for me. The second one's yours.",
		"Forget the first one. I intend to.",
		"Second try. With feeling.",
	},
	["cls.mage.battle.w37.slip.015"] = {
		"drops the half-made gesture and builds it up from the first finger, smaller this time.",
		"goes back to the first word, unhurried.",
	},
	["cls.mage.battle.w37.slip.016"] = {
		"Any nearer and you'll meet my elbow. It has had no schooling whatever.",
		"I know nine ways to hurt you politely. Then there's the elbow.",
		"Elbow: pointed, always ready, costs no mana.",
	},
	["cls.mage.battle.w37.slip.017"] = {
		"sticks out both elbows and revolves slowly, like something built to keep a doorway clear.",
		"jabs with one elbow, then inspects it.",
	},
	["cls.mage.battle.w37.slip.018"] = {
		"Collar up. Don't work out the rest.",
		"Some weaver made this to keep off drafts. I'm asking a great deal of it.",
	},
	["cls.mage.battle.w37.slip.019"] = {
		"Mind the collar. It's the most solid thing I have on.",
		"My heaviest piece of armor is a button.",
	},
	["cls.mage.battle.w37.slip.020"] = {
		"turns up {g:his|her} collar, as though a hand's width of cloth might settle the matter.",
		"fastens a button. The armor is complete.",
	},
	["cls.mage.battle.w37.slip.021"] = {
		"If the spell won't come, there's always a good kick. Older art, fewer syllables.",
		"A kick moves things too. Same principle.",
		"I can shove. People forget I can shove.",
	},
	["cls.mage.battle.w37.slip.022"] = {
		"Boo! ...No. All right, the other way.",
		"Shoo! Go on! Shoo! It was worth a try.",
		"Behind you! No? Pity.",
	},
	["cls.mage.battle.w37.slip.023"] = {
		"kicks at the empty air, mostly to learn how far {g:his|her} leg goes.",
		"puts up both fists, thumbs all wrong.",
	},
	["cls.mage.battle.w37.slip.024"] = {
		"If there's no time for words, push. Just push. It's allowed.",
		"Hands could shove long before they learned the rest.",
	},
	["cls.mage.battle.w37.slip.025"] = {
		"Whatever you see in the next minute, I'm usually very impressive.",
		"I look better from farther off.",
		"This will be undignified. I thought you should know.",
	},
	["cls.mage.battle.w37.slip.026"] = {
		"Dignity goes first. Let it. It was heavy and it never once helped.",
		"Grand entrance: canceled.",
		"Look foolish, stay whole. Cheap at the price.",
	},
	["cls.mage.battle.w37.slip.027"] = {
		"strikes a pose worthy of a statue and has to hop to keep it.",
		"flings one arm wide and hits a hip.",
	},
	["cls.mage.battle.w37.slip.028"] = {
		"This is an old and proven method. I'm inventing it as I speak.",
		"Nobody has ever tried this. There may be a reason.",
		"I'm as curious as you are.",
	},
	["cls.mage.battle.w37.slip.029"] = {
		"Whoever found the first spell was making it up too, and just as frightened.",
		"Every spell was somebody's desperate idea, once.",
	},
	["cls.mage.battle.w37.slip.030"] = {
		"joins two gestures that had never met, and leans back a little, just in case.",
		"tries it left-handed, then with hope.",
	},
	["cls.mage.battle.w37.slip.031"] = {
		"If I'm lucky here, it comes out of somebody's share. I'd like to know whose.",
		"Whose luck am I spending?",
	},
	["cls.mage.battle.w37.slip.032"] = {
		"I do allow for luck. I round it down.",
		"Luck? Yes, a little, in small figures.",
		"Luck, rounded down: none. Carry on.",
	},
	["cls.mage.battle.w37.slip.033"] = {
		"Good luck is an error in my favor. Don't correct it.",
		"Going well? Hush. Don't check.",
	},
	["cls.mage.battle.w37.slip.034"] = {
		"There are three reasons you should leave, and the first has four parts.",
		"Stop me if I'm boring you. No, not like that.",
		"I'd explain, but then I'd explain.",
	},
	["cls.mage.battle.w37.slip.035"] = {
		"goes on explaining something to the foe well after it has stopped being useful.",
		"talks on. Only the hands are fighting.",
	},
	["cls.mage.battle.w37.slip.036"] = {
		"I talk when I'm frightened. Let me talk, then, while the hands work.",
		"Quiet is worse. Say something.",
	},
	["cls.mage.battle.w37.slip.037"] = {
		"Cramp. No, don't help.",
		"This hand has closed, and won't say when it opens.",
		"Wait, wait, wait. Cramp.",
	},
	["cls.mage.battle.w37.slip.038"] = {
		"If the hand locks, use the other one, slowly, and don't let it show.",
		"Stiff fingers? The small gesture, then.",
	},
	["cls.mage.battle.w37.slip.039"] = {
		"bends a stiff hand open against {g:his|her} own hip, finger after finger, without looking at it.",
		"hides a knotted hand and uses the other.",
	},
	["cls.mage.battle.w37.slip.040"] = {
		"Don't blink. Don't. And now I can think of nothing else.",
		"Blinked. What did I miss?",
		"Things move when I blink. I can't prove it.",
	},
	["cls.mage.battle.w37.slip.041"] = {
		"stares until both eyes sting, rubs them, and scowls at whatever {g:he|she} missed.",
		"blinks, and takes the result personally.",
	},
	["cls.mage.battle.w37.slip.042"] = {
		"That was a button. You'll answer for the button.",
		"There goes a button. It was holding up more than you'd think.",
		"Button! Nobody step on it.",
	},
	["cls.mage.battle.w37.slip.043"] = {
		"loses a button, watches it roll, and does a quick sum about going after it.",
		"watches a button go, and mourns it.",
	},
	["cls.mage.battle.w37.slip.044"] = {
		"I had a plan. It's just gone out to see what the noise is.",
		"The plan asks to be excused.",
		"Plan? Hello? Plan?",
	},
	["cls.mage.battle.w37.slip.045"] = {
		"You weren't in the plan. I'd like you to know there was one.",
		"It was a beautiful plan. You'd have hated it.",
	},
	["cls.mage.battle.w37.slip.046"] = {
		"lets go of some careful idea, and looks at the foe with plain attention.",
		"stops arranging, and looks.",
	},
	["cls.mage.battle.w37.slip.047"] = {
		"The plainest spell I know, done properly. That has always been enough.",
		"Do the small one well. Leave the grand one to the painters.",
		"Simple. Straight. Now.",
	},
	["cls.mage.battle.w37.slip.048"] = {
		"I had something brilliant in mind. You'll have to settle for something that works.",
		"Nothing fancy. Fancy is for visitors.",
		"Plain work, then. You won't mind.",
	},
	["cls.mage.battle.w37.slip.049"] = {
		"leaves out every flourish and makes one small movement, done as it should be.",
		"lowers the showy hand and raises the useful one.",
	},
	["cls.mage.battle.w37.slip.050"] = {
		"The hand moved before I'd finished deciding. Who's in charge here?",
		"Quick, that. Was it me?",
		"Faster than my own opinion. Good.",
	},
	["cls.mage.battle.w37.slip.051"] = {
		"raises a hand so quickly that {g:he|she} looks round to see who did it.",
		"is ready sooner than expected, and has to wait for {g:himself|herself}.",
	},
	["cls.mage.battle.w37.slip.052"] = {
		"All part of the method. Don't ask which method.",
		"Mistakes like mine take planning.",
		"You call it a stumble. I call it a result.",
	},
	["cls.mage.battle.w37.slip.053"] = {
		"misses a step, then misses it a second time so that it looks like a dance.",
		"drops one arm too early and leaves it there, as if that were the fashion.",
	},
	["cls.mage.battle.w37.slip.054"] = {
		"A moment, please. Half of one? What can you spare?",
		"Could this wait? I'm nearly sure of something.",
		"Hold that thought. And whatever else you're holding.",
	},
	["cls.mage.battle.w37.slip.055"] = {
		"Nobody hands you the moment. Cast inside the one there is.",
		"There won't be a better second than this one. Use it as it is.",
	},
	["cls.mage.battle.w37.slip.056"] = {
		"lifts one finger to ask for a moment, and sees how that is going to go.",
		"starts to say something courteous and gives it up for something shorter.",
	},
	["cls.mage.battle.w37.tally.001"] = {
		"Six steps would be lovely. Four will do. At two I get rude.",
		"Ten steps is manners. One is war.",
		"Closer costs extra.",
	},
	["cls.mage.battle.w37.tally.002"] = {
		"measures the ground by eye, heel to toe, lips keeping the number.",
		"works out a distance in silence, then adds a step to be safe.",
		"settles on a number of steps.",
	},
	["cls.mage.battle.w37.tally.003"] = {
		"Every step it takes costs me a syllable. Be brief, then.",
		"A step, a syllable. I talk faster.",
	},
	["cls.mage.battle.w37.tally.004"] = {
		"Three should do it. If you hear a fourth, somebody here can't count.",
		"I've put you down for three. Don't make me correct it.",
	},
	["cls.mage.battle.w37.tally.005"] = {
		"presses one finger against a thigh for the first, and leaves it there to wait for the second.",
		"says one, very quietly, in the tone others keep for a name.",
		"counts with the toes, unseen.",
	},
	["cls.mage.battle.w37.tally.006"] = {
		"I said four. I always say four and bring five.",
		"Five spells. Four, and one for nerves.",
	},
	["cls.mage.battle.w37.tally.007"] = {
		"Kindly keep count on your side. I'd like to compare.",
		"One! Say it with me. No? Then I'll count alone.",
	},
	["cls.mage.battle.w37.tally.008"] = {
		"One mind, several problems. Form a line, problems.",
		"One thing. Only one. Every other thought, hush.",
	},
	["cls.mage.battle.w37.tally.009"] = {
		"If it's one, good. If it's two, the quiet one first.",
		"Count them. Then count what I missed.",
		"Nearest first. Loudest last.",
	},
	["cls.mage.battle.w37.tally.010"] = {
		"However many you are, I do this in order.",
		"One queue. No pushing.",
	},
	["cls.mage.battle.w37.tally.011"] = {
		"Polymorph for the second one, if there is a second one. Ask it to wait, politely.",
		"One to fight, one to postpone. If there's one to postpone.",
	},
	["cls.mage.battle.w37.tally.012"] = {
		"One. Wait. See. Two. The waiting is the part I'm bad at.",
		"Not two yet. Look at what one did.",
	},
	["cls.mage.battle.w37.tally.013"] = {
		"Between the first word and the second there's a gap. All my study is for that gap.",
		"Guard the silence between words. That's where I can be reached.",
	},
	["cls.mage.battle.w37.tally.014"] = {
		"goes quiet for a moment, listening as one does after dropping a stone down a shaft.",
		"spends one whole moment looking.",
	},
	["cls.mage.battle.w37.tally.015"] = {
		"If I go quiet, don't take heart. That's the arithmetic.",
		"Hush. I'm adding.",
	},
	["cls.mage.battle.w37.tally.016"] = {
		"At the end, ask: is it over, or does it only look over? Ask twice.",
		"It's done when I've checked. Not a moment sooner.",
	},
	["cls.mage.battle.w37.tally.017"] = {
		"I keep score. One to nothing for me, for turning up with a plan.",
		"A point for the entrance. None for the idea.",
	},
	["cls.mage.battle.w37.tally.018"] = {
		"Mistakes so far: none. Enjoy it while it lasts.",
		"Clean slate. I give it three seconds.",
	},
	["cls.mage.battle.w37.tally.019"] = {
		"draws a small stroke on {g:his|her} own sleeve with a thumbnail and leaves room for the next.",
		"moves the thumb from one knuckle to the next, and waits there.",
	},
	["cls.mage.battle.w37.tally.020"] = {
		"Soldiers start by shouting. It's a waste of good syllables.",
		"A soldier runs in, then thinks. I skip the running.",
		"No war cry. I need the mouth for something else.",
	},
	["cls.mage.battle.w37.tally.021"] = {
		"A soldier trusts the arm. I have a sentence. Let it be a good one.",
		"An arm can miss. A word can't.",
	},
	["cls.mage.battle.w37.tally.022"] = {
		"Greed talks so sensibly: one more, nearly there. Say no in the same voice.",
		"When it starts to feel easy, stop and look around.",
	},
	["cls.mage.battle.w37.tally.023"] = {
		"Enough, and then stop. I'm telling myself, not you.",
		"I promised myself I'd be moderate. Wish me luck.",
		"No seconds. Not even if you beg.",
	},
	["cls.mage.battle.w37.tally.024"] = {
		"stops one hand with the other until the first gives up.",
		"closes the fist before it takes more.",
	},
	["cls.mage.battle.w37.tally.025"] = {
		"speaks the first word clearly and lets no second one hurry after it.",
		"says it once. Says it right.",
	},
	["cls.mage.muse.w37.ask.001"] = {
		"There's always one child who stands apart and doesn't ask for anything. That's the one I do it for.",
		"The shy ones ask with their feet: half a step, and then they wait. I try never to miss the half step.",
		"The trick is for the one at the back.",
	},
	["cls.mage.muse.w37.ask.002"] = {
		"'Is that all?' The harshest critics I know have no front teeth.",
		"'Do it bigger.' No. Bigger needs an open field and a letter of apology.",
		"I was told there'd be clapping.",
	},
	["cls.mage.muse.w37.ask.003"] = {
		"The bucket of sand beside the bed: custom of the house, or is it for me?",
		"A lovely room, they tell me. Detached. Stone floor. It used to be the forge.",
		"The deposit covers what? The roof?",
	},
	["cls.mage.muse.w37.ask.004"] = {
		"'Are you armed?' There's no right answer to that, and every guard knows it.",
		"'Purpose of visit?' Supper. 'And the magic?' It's having supper too.",
		"Anything to declare? How honest should I be?",
	},
	["cls.mage.muse.w37.ask.005"] = {
		"recites name, trade and business in the flat voice people keep for gates, and adds: 'No, nothing alive.'",
		"shows both palms, the way one does for a nervous sentry, then turns them over in case the backs matter.",
	},
	["cls.mage.muse.w37.ask.006"] = {
		"They wrote to ask for a mage, and locked up the children the day one came. I can't fault either decision.",
		"One reason to need me, nine to dread me. I hear the bolts go home, and I get to work on the one.",
		"They needed me. They were afraid. Both at once.",
	},
	["cls.mage.muse.w37.ask.007"] = {
		"The whole village stood in the road and nobody moved, until a woman with flour on her arms said: it's this way. That takes more than a cavalry charge does.",
		"Someone always has to walk ahead and show me the place. It's seldom the strongest. It's whoever has the most to lose there.",
	},
	["cls.mage.muse.w37.ask.008"] = {
		"You can be afraid of me and point at the same time. Just show me what's broken.",
		"Nobody has to like me. Tell me when it started, and how hot it got.",
		"First the trouble. Then you can stare.",
	},
	["cls.mage.muse.w37.ask.009"] = {
		"You want rain on forty acres. I can offer you damp, on one turnip.",
		"No mage owns the rain. If one tells you so, put a hand on your purse.",
		"Rain? I do buckets.",
	},
	["cls.mage.muse.w37.ask.010"] = {
		"I can make heat out of nothing. She asked me to take one fever away, and I couldn't.",
		"There's a look people have just before I answer. I'd give up a spell never to be the one who puts it out.",
		"I had to say no. I said it as slowly as I could.",
	},
	["cls.mage.muse.w37.ask.011"] = {
		"Everyone wants the ring found by magic. Nine in ten are in the flour.",
		"Where did you have it last? It isn't a spell, but it has found more rings than any I know.",
		"Have you looked in the flour?",
	},
	["cls.mage.muse.w37.ask.012"] = {
		"People start with the impossible. I say no, and out comes what they really wanted. Usually it's a shelf.",
		"Missing husbands, squeaking doors, twins who won't confess: no, oil, and ask them separately.",
	},
	["cls.mage.muse.w37.ask.013"] = {
		"The cook had heard that mages eat coals. He'd set some aside for me. The good ones.",
		"Candles? Who told you candles?",
		"Cooked, please. The way you'd do it for a person.",
	},
	["cls.mage.muse.w37.ask.014"] = {
		"A rogue never asks me how a spell works. She asks how long it takes. I respect anyone who goes straight to the number.",
		"Rogues count too. You can see their lips.",
	},
	["cls.mage.muse.w37.ask.015"] = {
		"I asked a priest how she knows it will work. She doesn't, she said. She asks. I've been turning that over ever since. I have never once asked.",
		"A priest speaks to the thing she calls on as if it could say no. I'd like to learn that tone.",
	},
	["cls.mage.muse.w37.ask.016"] = {
		"I gave the paladin the odds. He thanked me and went anyway. I've no column for that.",
		"Some people hear a bad number and tighten a strap. Paladins, mostly. It would be easy to call it poor arithmetic.",
		"One in five, I told the paladin. He smiled at the one.",
	},
	["cls.mage.muse.w37.ask.017"] = {
		"The shaman asks the fire for its opinion. It had never crossed my mind that it had one. It would explain the tone it takes with me.",
		"A shaman and a mage can heat the same pan. Only one of them will be on speaking terms with it afterward.",
	},
	["cls.mage.muse.w37.ask.018"] = {
		"You want the healer. Cloth too, yes. Look for the one people walk toward.",
		"That's a wound. All I could do is make it warmer.",
		"I'm the other kind of cloth.",
	},
	["cls.mage.muse.w37.ask.019"] = {
		"No, I'm not the clerk. Yes, I can see where he added it up wrong.",
		"Ink on your fingers, and people hand you two complaints and a deed.",
		"They took me for the clerk. Signing was quicker.",
	},
	["cls.mage.muse.w37.ask.020"] = {
		"Your palm says you knead bread and once grabbed a hot pan. It's all about the past. Palms always are.",
		"The future? I can't get two clocks to agree about the present.",
		"I do see a tall stranger. He's behind you, waiting to pay.",
	},
	["cls.mage.muse.w37.ask.021"] = {
		"I said I was no seer. She said she knew that, and left her hand in mine, palm up.",
		"She wanted to hear that he'd come home. I looked at her palm for a long time, so that for a while nobody had said no.",
	},
	["cls.mage.muse.w37.ask.022"] = {
		"points the way to an imaginary healer, then to an imaginary clerk, and ends up with both arms out like a signpost.",
		"reads {g:his|her} own palm with great solemnity, finds a smudge, and rubs the future off.",
	},
	["cls.mage.muse.w37.ask.023"] = {
		"Disagree with me, somebody. Anybody. It's been nothing but 'how interesting.'",
		"You don't have to admire the flame. You can ask me to put it out.",
	},
	["cls.mage.muse.w37.ask.024"] = {
		"I'll tell you before I move my hands. Every time. You have my word.",
		"I'll stand over here. Take as long as you need.",
		"Say stop, and it stops.",
	},
	["cls.mage.muse.w37.ask.025"] = {
		"It's only a hand. Nothing lit, nothing frozen. I checked.",
		"Shake it or don't. My arm's getting bored.",
	},
	["cls.mage.muse.w37.ask.026"] = {
		"I rehearse it twice: 'Cold out, isn't it?' Then somebody says 'How cold?' and I tell them, exactly.",
		"How is it done, that talk about nothing? I prepare three remarks about barrels and never find the place to put them.",
	},
	["cls.mage.muse.w37.ask.027"] = {
		"When the thing is mended they run to tell each other. It's what people should do. I pack slowly, in case one of them comes back.",
		"I can tell how well the work went by how soon they forget who did it. Soon is good. Soon is also quiet.",
	},
	["cls.mage.muse.w37.ask.028"] = {
		"answers a question nobody asked with 'it depends', twice, in two different tones.",
		"practices a plain 'good day' until it stops sounding like an incantation.",
		"gets a 'hello' ready. Checks it for errors.",
	},
	["cls.mage.muse.w37.cold.001"] = {
		"Nearly everything shrinks as it goes cold, and sinks. Water, at the very last, swells and floats. If it didn't, ponds would freeze from the bottom up and there'd be no fish.",
		"Ice floats, and people find that normal. Drop lead into melted lead and see where it goes.",
		"Under the ice, the pond carries on being a pond. That thin lid is the only reason.",
	},
	["cls.mage.muse.w37.cold.002"] = {
		"Never leave a full jug out in the frost. Water wants more room as ice, and it won't ask the jug.",
		"Full barrel, hard frost: you own planks.",
	},
	["cls.mage.muse.w37.cold.003"] = {
		"A little water in a crack, one hard frost, and the crack is wider. Whole mountains have come down that way, and nobody raised a hand.",
		"Quarrymen pour water along a seam, let it freeze and go home. By the time they're back the stone has opened. No hammer ever worked so quietly.",
	},
	["cls.mage.muse.w37.cold.004"] = {
		"A frozen lake talks: long groans from shore to shore, and a crack like a whip. Ice-cutters say it's the silent ice that drowns you.",
		"New ice bends before it breaks. Old ice just breaks. It's good to know which one is under your boots.",
		"White ice holds a hat. Black ice, a cart.",
	},
	["cls.mage.muse.w37.cold.005"] = {
		"tests the ground with one heel before trusting it with any weight, the way people start across a pond.",
		"shifts from foot to foot, listening down.",
	},
	["cls.mage.muse.w37.cold.006"] = {
		"A blanket has no heat of its own. Wrap one round a block of ice and the ice lasts for days. I'd like to watch somebody explain that to an innkeeper.",
		"Wool keeps. Hot or cold, it takes no side.",
		"In the worst of the heat the ice-seller piles on blankets, and children laugh. Nobody else on the street has understood what a blanket is.",
	},
	["cls.mage.muse.w37.cold.007"] = {
		"Two thin blankets beat one thick one. The air in between is the third blanket, and it's free.",
		"Cold feet? Put a hat on.",
	},
	["cls.mage.muse.w37.cold.008"] = {
		"draws the collar closed, waits, slips one finger in to check, and shuts it quickly, like a cook with a lid.",
		"pulls both sleeves down over {g:his|her} hands and counts under {g:his|her} voice, timing how long the cloth takes to matter.",
	},
	["cls.mage.muse.w37.cold.009"] = {
		"The buckle feels colder than the strap. It's exactly as cold as the strap. Skin can't tell being cold from being robbed.",
		"Iron and wood, left side by side, are equally cold. Iron is just quicker at taking the warmth from a hand.",
		"My own hand is a terrible instrument.",
	},
	["cls.mage.muse.w37.cold.010"] = {
		"touches the belt buckle, then the leather beside it, then the buckle, frowning as if one of them were lying.",
		"taps metal, taps cloth, looks betrayed.",
	},
	["cls.mage.muse.w37.cold.011"] = {
		"Every cold village has a child who licked the pump handle. Warm water, poured slowly. Don't pull.",
		"Wet fingers, frozen iron: let go at once, or wait for help.",
	},
	["cls.mage.muse.w37.cold.012"] = {
		"Salt melts ice, and makes it colder while it melts. Colder. I've gone through it forward and backward, and it still feels like cheating.",
		"Crushed ice, a fistful of salt, a bowl of cream in the middle, and stir. The cream freezes. Cooks have always known, and none of them thought to mention it to a mage.",
		"Salted slush will freeze fresh water.",
	},
	["cls.mage.muse.w37.cold.013"] = {
		"Salt-makers let the sea into a shallow pan and wait. The water leaves in its own time, and what it was carrying stays behind.",
		"Nobody has ever seen the water go out of a salt pan. There was a piece of sea in it, and then there was a white floor.",
	},
	["cls.mage.muse.w37.cold.014"] = {
		"Salt, sugar, frost: three white things on a windowsill. Kindly don't tell them apart with your tongue.",
		"Frost melts on your finger. Salt sits there. If it stings, you've found the quicklime.",
		"White and cold? Frost. White and sweet? Lucky.",
	},
	["cls.mage.muse.w37.cold.015"] = {
		"Steam vanishes a step from the pot. Smoke climbs to the rafters and stays for supper. From down the road, people shout 'fire' at both.",
		"Right at the spout of a kettle there's a gap where you see nothing. That's the steam. The white cloud farther on is already turning back into water.",
	},
	["cls.mage.muse.w37.cold.016"] = {
		"A child breathes on a cold window and draws a face. It fades. Breathe on the same pane a week later, and the face comes back.",
		"Names written on a misted windowpane are still there when it dries. They wait for the next person who leans in close.",
	},
	["cls.mage.muse.w37.cold.017"] = {
		"blows on one palm with the mouth wide, then with lips pursed, and compares: warm, cold, from the same mouth.",
		"breathes on a button, watches the mist shrink from the rim to the middle, and does it a second time more slowly.",
	},
	["cls.mage.muse.w37.cold.018"] = {
		"Wet cloth round the jug, jug in a draft. The water comes out colder than it went in. No spell, I checked.",
		"Step out of a bath and you shiver, however warm the room is. Water never leaves without taking its fare.",
		"Wet is colder. Ask a swimmer.",
	},
	["cls.mage.muse.w37.cold.019"] = {
		"Frost on a windowpane grows ferns. No seed, no root, nobody watching, and every leaf has smaller leaves of its own.",
		"Look closely at frost: each needle leans at the same angle as its neighbor. Who told them? There's nobody in there to ask.",
		"Frost flowers. Gone if you point at them too closely.",
	},
	["cls.mage.muse.w37.cold.020"] = {
		"In great cold, sounds carry too far. A dog two farms away, an axe across the valley, and between them nothing at all.",
		"Real cold has no smell. The whole world goes clean, and a little absent.",
	},
	["cls.mage.muse.w37.cold.021"] = {
		"One drop, falling on the same step, wears a hollow you can rest a thumb in. Not one of those drops hit hard.",
		"Is water soft? Ask the stone under any gutter.",
		"How many drops to wear a bowl into granite? The sum is easy to begin. The drip always finishes first.",
	},
	["cls.mage.muse.w37.cold.022"] = {
		"Fill a cup to the brim, then slip coins in, gently. The water stands up above the rim. Bet on how many. Bet high.",
		"Water has a skin. A needle can lie on it.",
	},
	["cls.mage.muse.w37.cold.023"] = {
		"Big stone, small stone, same ladder. Let go of both. Listen: one thump.",
		"The heavy one lands first, says everyone who's never tried it.",
		"A feather? Blame the air. Try a brick.",
	},
	["cls.mage.muse.w37.cold.024"] = {
		"lets a button fall from one hand into the other, from a little higher each time, judging the difference by the smack.",
		"tosses a coin straight up and watches only the top of the throw, where it's neither rising nor falling.",
	},
	["cls.mage.muse.w37.cold.025"] = {
		"shuts a coin in one fist, waits, then lays it on the back of the other hand to see what it has picked up.",
		"passes a coin from a closed hand to an open one, and back, like someone moving a very small coal.",
	},
	["cls.mage.muse.w37.cold.026"] = {
		"A top stands up only as long as it's busy.",
		"Why does a spinning top lean, and lean, and not fall? Very learned people change the subject.",
		"First the wobble, then the wide slow circles, then the clatter. A top gives plenty of notice.",
	},
	["cls.mage.muse.w37.cold.027"] = {
		"sets a coin spinning on one palm, follows it down to the last rattle, and closes the hand on the silence.",
		"turns on one heel with both arms out, then pulls the arms in to see if it goes faster. It does.",
	},
	["cls.mage.muse.w37.cold.028"] = {
		"Boiled egg or raw? Spin it. The boiled one spins like a top. The raw one has doubts.",
		"Spin an egg, stop it with a fingertip, let go. If it sets off by itself, don't crack it over your lap.",
	},
	["cls.mage.muse.w37.cold.029"] = {
		"Set a hanging lamp swinging, and count. Wide swing or narrow, the count comes out the same. The first person to notice must have needed a chair.",
		"Make the chain longer and the lamp swings slower. Push harder, and only the width changes. Here is a thing that can't be hurried.",
	},
	["cls.mage.muse.w37.cold.030"] = {
		"lets a pouch swing from its cord, counts something off in a murmur, shortens the cord and counts anew.",
		"holds the loose end of a belt between two fingers, sets it swaying, and waits for it to stop, without helping.",
		"taps one foot to some slow swing that only {g:he|she} can see.",
	},
	["cls.mage.muse.w37.cold.031"] = {
		"pushes at the empty air, gently, the way one starts a heavy cart, then puts the other hand in front to stop it.",
		"leans into a load that isn't there, and has to take two steps to keep from following it.",
	},
	["cls.mage.muse.w37.cold.032"] = {
		"Push a wall. Harder. Now tell me the wall isn't pushing back.",
		"Heavy door? Push it far from the hinge. Strength is mostly a matter of where.",
		"Four people to start a cart, one to keep it rolling, a wall to stop it.",
	},
	["cls.mage.muse.w37.cold.033"] = {
		"sets one palm against the other and pushes with all {g:his|her} strength until both arms tremble, and nothing at all moves.",
		"rocks from heels to toes, finds the point where falling would begin, and stays just this side of it.",
	},
	["cls.mage.muse.w37.cold.034"] = {
		"The two halves of an arch are both falling, each onto the other. That's all that holds the bridge up. I cross with a certain respect.",
		"Every stone in an arch wants to come down. They've been in one another's way for three hundred years, and the carts go over.",
	},
	["cls.mage.muse.w37.cold.035"] = {
		"A flash, and people count. Nine. Eight. Six. It's the smaller numbers that put an end to the talk.",
		"With lightning the light comes running and the sound comes on foot. In between there's just time to think of whoever is out in a field.",
	},
	["cls.mage.muse.w37.cold.036"] = {
		"Flash, then a slow count of five: one mile off. Flash and no time to count: get down.",
		"When lightning's about, never the lone tree. Never. Get wet.",
		"Lightning likes the tall. Slouch.",
	},
	["cls.mage.muse.w37.cold.037"] = {
		"One hand in cold water, one in hot, then both in the same lukewarm bowl. One hand says hot, the other says cold. And these are the hands I trust with magic?",
		"Two hands, one bowl, two answers.",
	},
	["cls.mage.muse.w37.cold.038"] = {
		"looks at both palms for a while, the way one looks at a stove before leaving the house.",
		"lowers one hand through the air by degrees, as if setting down something full to the brim.",
	},
	["cls.mage.muse.w37.ember.001"] = {
		"Stormwind trains its mages, houses them, and keeps a list of where they all are. I'd probably keep the list too.",
		"The crown pays for the teaching and posts a guard at the foot of the tower. I've decided both are compliments.",
	},
	["cls.mage.muse.w37.ember.002"] = {
		"The mages' tower in Stormwind has its ramp on the outside. The whole quarter can see who's late.",
		"A ramp, not stairs, up that tower in the Mage Quarter. Something heavy went up once. Nobody says what.",
	},
	["cls.mage.muse.w37.ember.003"] = {
		"In Stormwind the oldest faces look at a mage and wonder: where was all that power when the city burned? It's a fair thing to wonder.",
		"Stormwind burned, was raised from nothing, and somebody found time to lay grass in the Mage Quarter. I'd like to shake that hand.",
	},
	["cls.mage.muse.w37.ember.004"] = {
		"murmurs the names of the fallen human kingdoms, north to south, and gives each one the same small pause.",
		"begins the old list of human kingdoms in the present tense, hears it, and starts over in the past.",
	},
	["cls.mage.muse.w37.ember.005"] = {
		"Antonidas fell with his city. Jaina had to go on and be sensible for years afterward. I don't know which of them had the harder part.",
		"People quote Antonidas. They seldom ask Jaina what it is to be the pupil who's left.",
	},
	["cls.mage.muse.w37.ember.006"] = {
		"Others list the great engines left in Gnomeregan. I think of the lamps somebody meant to put out on the way back.",
		"Nobody packed. Gnomeregan must be full of benches with the work still on them and the chair pushed back.",
	},
	["cls.mage.muse.w37.ember.007"] = {
		"Tinkers call magic untidy. Fair enough.",
		"Explain a spell to a tinker and you'll be asked where one shuts it off. Best question I know.",
		"Gnomish method: try it, write it down, try it from farther away.",
	},
	["cls.mage.muse.w37.ember.008"] = {
		"Ironforge has been very good to the gnomes. There are little steps by some of the counters. I'm grateful, and I miss low counters.",
		"The dwarves made room in Ironforge for a whole lost city, and I've never heard one of them mention rent.",
	},
	["cls.mage.muse.w37.ember.009"] = {
		"murmurs directions, left, left, down, mind the pipe, and stops before the last door.",
		"tells over the levels of Gnomeregan from the top, quickly at first, then more and more slowly.",
	},
	["cls.mage.muse.w37.ember.010"] = {
		"Troggs can't read. So the notebooks in Gnomeregan ought to be safe, wherever the damp hasn't found them. I take comfort in odd places.",
		"The bad air down in Gnomeregan took everything that breathes. Paper doesn't breathe. I hold on to that.",
	},
	["cls.mage.muse.w37.ember.011"] = {
		"The witch doctor never says a word about the arcane. He does it very pointedly, and I always end up talking first.",
		"The elders ask how the magic is going, in the voice one uses for a cousin in prison.",
	},
	["cls.mage.muse.w37.ember.012"] = {
		"Troll empires once had magic enough to raise cities. The jungle is eating the cities. I'd carve that over the door of every school.",
		"Somebody in the old empire said 'a little more', and nobody in the room said no. In the end the vines said it.",
	},
	["cls.mage.muse.w37.ember.013"] = {
		"begs the loa's pardon, well in advance.",
		"bows slightly toward one loa, then another, then in a full circle, to be fair to everybody.",
		"explains the arcane to some loa or other under cover of one hand, like a merchant with a difficult client.",
	},
	["cls.mage.muse.w37.ember.014"] = {
		"The islands went under, and with them whatever the old ones knew that nobody had thought to ask. So now I ask everyone.",
		"How many Darkspear secrets are lying under the waves? The sea has them all, and it's a poor teacher.",
	},
	["cls.mage.muse.w37.ember.015"] = {
		"An elder asks what all this magic is for? Say: for bringing everyone back. You'll be given a seat.",
		"The loa get greeted first, spell or no spell. Nobody walks into a house and starts moving the chairs.",
	},
	["cls.mage.muse.w37.ember.016"] = {
		"The handwriting is still mine. Whole streets have gone from my head, but the way I cross a t came back with me.",
		"I still sign with the same silly flourish. Whoever that vain person was, I'm glad of the company.",
		"At least my commas survived.",
	},
	["cls.mage.muse.w37.ember.017"] = {
		"My memory has holes with very neat edges. A theory of cold, complete. Then nothing. Then somebody's laugh.",
		"I can recite the proof from the first line to the last. Who used to interrupt me halfway, I can't say.",
		"The learned of Lordaeron kept their studies past the grave and mislaid their own birthdays. I've stopped finding it funny.",
	},
	["cls.mage.muse.w37.ember.018"] = {
		"Dalaran won't admit the Forsaken. A pity. Nobody sits through a long meeting as well as the dead.",
		"Dalaran is shut to me. I can wait. Forever.",
	},
	["cls.mage.muse.w37.ember.019"] = {
		"When the Lich King's hold slipped, the first thing I got back was a question. I've never been so glad of not knowing something.",
		"Inside that one great voice there was no room for a doubt. I keep mine now like good silver.",
		"I don't know. Lovely words. Mine.",
	},
	["cls.mage.muse.w37.ember.020"] = {
		"Undercity is excellent for study. No windows, no visitors, nobody breathing down your neck.",
		"Nobody in Undercity asks when you'll be finished. Best thing about the place. Also the most alarming.",
		"Quiet neighbors, the dead. Mostly.",
	},
	["cls.mage.muse.w37.ember.021"] = {
		"puts one stiff hand through an old exercise, and some of the fingers seem to remember it better than others.",
		"begins a sentence in the tone of some long-gone classroom, loses the end of it, and waits politely for it to come back.",
	},
	["cls.mage.muse.w37.ember.022"] = {
		"Everybody in the Alliance has an opinion on what a mage is for. The kaldorei keep theirs short: nothing.",
		"The kaldorei will fight beside a mage, and look in from time to time, as one does with a pot left on the boil.",
	},
	["cls.mage.muse.w37.ember.023"] = {
		"offers a polite little bow to every kaldorei who ever disapproved of a mage, and needs a moment to get through them all.",
		"rehearses a short speech on why magic is perfectly safe, in the tone one saves for night elves, and cuts the second half.",
	},
	["cls.mage.muse.w37.ember.024"] = {
		"Old orcs check my sleeves for fel before they'll talk to me. I hold them out. They've paid for the right to look.",
		"Orcs were handed power once, and it cost them a world. When I reach for any, I look at who's holding the other end.",
	},
	["cls.mage.muse.w37.ember.025"] = {
		"In the Horde a mage gets a wide seat and a short welcome. Bring something useful.",
		"In the Horde, trust is earned by the bucket. Carried. By hand.",
	},
	["cls.mage.muse.w37.ember.026"] = {
		"keeps both hands in plain view, a courtesy worth having in the Horde, where warlocks are well remembered.",
		"speaks slowly and shows empty palms, the way a mage learns to among the Horde's old soldiers.",
	},
	["cls.mage.muse.w37.ember.027"] = {
		"touches two fingers to the ground, a small courtesy to spirits who never asked for an orc mage.",
		"says 'arcane, not fel' in the patient tone of an answer given many times.",
	},
	["cls.mage.muse.w37.ember.028"] = {
		"No, not a warlock. No, there's no demon. Yes, I'm sure. Yes, you may look behind me.",
		"My axe arm is fine, thank you. I found something with a longer reach.",
	},
	["cls.mage.muse.w37.ember.029"] = {
		"Old warriors remember mages from the other side of the field. They tell me where the fire fell and then, to be fair, that it was well aimed.",
		"I know drum songs about axes, about wolves, about dead chieftains. None about a spell. Give me time.",
	},
	["cls.mage.muse.w37.error.001"] = {
		"Be right at supper, out loud, about somebody else's sum. Then see who passes you the salt.",
		"Being right is quick. Being forgiven isn't.",
		"There's a way to correct people that leaves them taller. I know it exists: I've seen it done.",
	},
	["cls.mage.muse.w37.error.002"] = {
		"A lie I can let pass. A wrong sum, never. I've tried. It gives me a cramp.",
		"Fifty-six. Seven eights are fifty-six.",
		"I correct numbers, that's all. It's hardly my fault if people are holding them.",
	},
	["cls.mage.muse.w37.error.003"] = {
		"starts to correct something, weighs it, and puts the correction away like a coin for later.",
		"bites {g:his|her} tongue over a figure.",
	},
	["cls.mage.muse.w37.error.004"] = {
		"If the mistake costs pride, I wait until nobody's listening. If it costs a hand, I interrupt a king.",
		"Small errors in private, large ones at once, deadly ones with my whole voice.",
	},
	["cls.mage.muse.w37.error.005"] = {
		"When someone corrects me I check it four ways, hoping. It's a bad sign, hoping.",
		"First the sulk. Then the excuses, in order of quality. Then, if I sit still for it, the better answer.",
		"I'm grateful for corrections. Next week.",
	},
	["cls.mage.muse.w37.error.006"] = {
		"Tell me where I'm wrong. Kindly if you can, quickly if you can't.",
		"Did I get it wrong? Show me where.",
	},
	["cls.mage.muse.w37.error.007"] = {
		"Whoever points out my mistake has looked at my work harder than anyone who praised it. I ought to remember that while I'm sulking.",
		"Few people care enough to say: here, this line, look. I'd like to deserve them.",
	},
	["cls.mage.muse.w37.error.008"] = {
		"accepts some invisible correction with good grace, for about as long as good grace lasts.",
		"goes over something in silence, stops, backs up a step, and winces at the exact place.",
		"redoes a gesture the way it should have gone, smaller, with the thumb tucked in.",
	},
	["cls.mage.muse.w37.error.009"] = {
		"Every school of magic has two masters who don't speak. Ask why and you'll hear about a comma.",
		"They sit at opposite ends of the table and pass the salt by way of a pupil: two masters, one quarrel, and the subject is whether to count from one.",
		"A quarrel over the width of a thumb, and neither master ever thought to compare thumbs.",
	},
	["cls.mage.muse.w37.error.010"] = {
		"The sad part, when two teachers fall out: each was the only one alive who could fully enjoy the other's best work.",
		"Two old rivals stop speaking, and both lose the one person who could follow them all the way to the end.",
	},
	["cls.mage.muse.w37.error.011"] = {
		"Never carry messages between two masters. You arrive with a greeting and leave with a theory.",
		"Stuck between two feuding teachers? Agree with both, separately, and drop nothing on the way.",
	},
	["cls.mage.muse.w37.error.012"] = {
		"Demonstrations hate an audience.",
		"Twelve clean tries without a witness. On the thirteenth, with everybody watching, a small sad puff.",
		"There should be a word for the silence after a demonstration fails. Long, with one chair creaking in it.",
	},
	["cls.mage.muse.w37.error.013"] = {
		"One sentence rescues any failed demonstration: 'and that is what happens if you hurry.'",
		"If it fails in front of people, look interested. It's nearly as good as being right.",
		"Do it twice. The first is for the nerves.",
	},
	["cls.mage.muse.w37.error.014"] = {
		"practices the pose of a person whose demonstration has just worked: palms open, chin modest, not too pleased.",
		"rehearses two faces, one in case it works and one in case it doesn't, and spends longer on the second.",
	},
	["cls.mage.muse.w37.error.015"] = {
		"I'd trust the teacher whose demonstration failed, who stayed, and who went looking for the reason with the whole class leaning in.",
		"Let a class see it go wrong once, beside somebody calm. That's worth ten that go right.",
	},
	["cls.mage.muse.w37.error.016"] = {
		"The best in my collection: a recipe where somebody copied 'stir' as 'stare'. I wonder how long they stood there.",
		"A bridge drawn with the river on the wrong side of the paper. I'd frame it.",
		"Some people press flowers. I'm fonder of an order, from a cartwright, for forty left wheels.",
	},
	["cls.mage.muse.w37.error.017"] = {
		"Wrong by a word, by a thumb's width, by a day. The small ones travel farthest: nobody stops them at the gate.",
		"I like best the errors that missed by a hair. Somebody was almost there, and stood wondering, and I know how that feels.",
	},
	["cls.mage.muse.w37.error.018"] = {
		"There's a story about a man who measured a field in his own paces and sold it to somebody taller.",
		"My favorite error: a clock set by another clock, which had been set by the first.",
		"A splendid feast, one day early. No guests.",
	},
	["cls.mage.muse.w37.error.019"] = {
		"Behind every mistake there's somebody who was tired, or hurried, or sure. I try to guess which before I laugh.",
		"Look long enough at an error and you find a perfectly sensible person inside.",
		"Weariness, hurry, certainty. Nearly every error I've kept comes from one of the three, and certainty made the largest.",
	},
	["cls.mage.muse.w37.error.020"] = {
		"smiles at something far off, the private smile of a person recalling somebody else's very good mistake.",
		"repeats a wrong number softly, twice, like the name of a favorite sweet.",
	},
	["cls.mage.muse.w37.error.021"] = {
		"Of all my errors, I keep the best.",
		"I file my own mistakes under 'unusual circumstances'. Nobody else gets that drawer.",
	},
	["cls.mage.muse.w37.error.022"] = {
		"One teacher mishears a word. Ten pupils learn it faithfully, just as it was misheard. Each of them will teach ten.",
		"Long ago a hand shook while writing a seven. People have been reading a one ever since.",
		"Some mistakes are handed down like silver.",
	},
	["cls.mage.muse.w37.error.023"] = {
		"Why do they all turn left first? Because one teacher had a bad knee. That's the whole tradition.",
		"'It's always been so.' Since when, exactly?",
		"Half the solemn gestures in this trade began as somebody shooing a fly.",
	},
	["cls.mage.muse.w37.error.024"] = {
		"What have I told someone in passing, sure of myself, that was wrong? It's out there now, walking on other legs.",
		"An error I can find, I can fix. The ones I'd like back are those I passed on kindly, with a smile.",
	},
	["cls.mage.muse.w37.error.025"] = {
		"explains one small movement of the thumb to the empty air, then notices {g:his|her} own thumb doing something else.",
		"shows a gesture slowly, the way it ought to be taught, then at ordinary speed. The two have nothing in common.",
	},
	["cls.mage.muse.w37.error.026"] = {
		"Copied homework is easy to spot: the same mistake in two handwritings, like twins in different hats.",
		"Two pupils, one identical error on the ninth step. I wouldn't punish either. I'd ask who was reading aloud.",
	},
	["cls.mage.muse.w37.favor.001"] = {
		"Just say what needs warming. The compliments can wait.",
		"First how big the pot is, then please.",
		"Is it a small favor, or a small favor with a cart behind it?",
	},
	["cls.mage.muse.w37.favor.002"] = {
		"Hardly anyone asks for himself. It's always for a brother, a cousin, a man who couldn't come. I'm generous with it, and I don't inquire after the cousin.",
		"They ask on behalf of a friend who's too proud. The friend, oddly enough, has the same chapped hands they do.",
	},
	["cls.mage.muse.w37.favor.003"] = {
		"The poorest ones pay at once, and too much. I take one egg and forget the other five on the doorstep.",
		"Whoever has two coins tries to give me both. I take the smaller and say it's the usual price. From then on, it is.",
		"They overpay and won't hear of change. I give the change to the smallest child, who understands business.",
	},
	["cls.mage.muse.w37.favor.004"] = {
		"A warm bath, two eggs. A warm bath with conversation, three.",
		"Plums? I never haggle over plums.",
		"A mended cuff for a dry blanket. Fair.",
	},
	["cls.mage.muse.w37.favor.005"] = {
		"Some old woman paid a mage for a light on the stairs by patching his sleeve. The light lasted an hour. The patch is holding.",
		"A good seam in exchange for a warm room. One of the two will last ten winters, and it isn't mine.",
	},
	["cls.mage.muse.w37.favor.006"] = {
		"pats one pocket with infinite care, like a person who has been paid in eggs before.",
		"smooths a darn at the cuff with one thumb, slowly, the way others count a purse.",
	},
	["cls.mage.muse.w37.favor.007"] = {
		"A light left at the turn of somebody's stairs, low, where the feet go. It's the best work I do, and it's out before they wake.",
		"A light on the third step. Always the third.",
		"Nobody asks for beautiful stairs. They want to see where the edge is.",
	},
	["cls.mage.muse.w37.favor.008"] = {
		"A child wants to know how long the little light will last. Until you're asleep, I answer. It's the one honest answer I have, and it's usually enough.",
		"Children ask whether the light gets lonely. I tell them it only has to hold out until they drop off, and that it's up to the job.",
	},
	["cls.mage.muse.w37.favor.009"] = {
		"I can leave you a light. A small one. The big ones attract moths and neighbors.",
		"The light starts out blue. Give it time.",
		"No, you can't blow a mage's light out. Go on, try. I'll wait.",
	},
	["cls.mage.muse.w37.favor.010"] = {
		"holds a small steady light in one palm, lowers it to knee height, and tries how far it reaches.",
		"shields the light in one palm with the other hand, out of pure habit.",
		"makes a light the size of a hazelnut, considers it, and makes it the size of a walnut.",
	},
	["cls.mage.muse.w37.favor.011"] = {
		"Warm milk is the hardest thing I ever get asked for. Between tepid and disaster there's an instant.",
		"A bath wants patience. You heat it from below, stir with an arm, and stop sooner than seems right.",
		"Milk says nothing for a while, then says everything at once, and says it to the floor.",
	},
	["cls.mage.muse.w37.favor.012"] = {
		"Cold hands? Near mine. Near, not on.",
		"I warm hands, bricks and bedsheets. Feet by arrangement.",
		"A hot brick in flannel: magic for cold beds.",
	},
	["cls.mage.muse.w37.favor.013"] = {
		"After eleven days on the road, a person puts one foot in hot water and sighs like somebody let off a debt.",
		"Warm the bath and leave. The good part begins once I've shut the door behind me.",
	},
	["cls.mage.muse.w37.favor.014"] = {
		"rubs both hands together hard, tries the warmth on {g:his|her} own cheek, and seems to judge it fit for a stranger.",
		"holds a palm flat at the height of a small saucepan and listens for the simmer.",
	},
	["cls.mage.muse.w37.favor.015"] = {
		"An old man's bed takes a long time to warm, because he apologizes the whole while.",
		"I warm the empty half of the bed, too. Widows never ask for it. They sleep better, that's all.",
	},
	["cls.mage.muse.w37.favor.016"] = {
		"A cloth for a fever should be cool, never icy. Icy makes the sick one shiver, and then the mother looks at you.",
		"Turn the fever cloth, cool it, turn it. An hour of that is worth more than any grand working, and costs more.",
		"About the fever I can do nothing. About the cloth I can, every few minutes, for as long as it's needed.",
	},
	["cls.mage.muse.w37.favor.017"] = {
		"A burn wants cool water and patience. Not ice. Never ice, whatever the neighbor says.",
		"Keep the burn under water, count to three hundred, and don't argue. The counting is part of the cure.",
	},
	["cls.mage.muse.w37.favor.018"] = {
		"There's no harsher audience than a fishwife with her arms folded and forty herrings that won't wait.",
		"Keep one barrel of fish cold and the entire harbor learns your name. So does the smell.",
		"The ice goes between the layers, not on top. Fishermen explain this to me every time, as though the top were my fault.",
	},
	["cls.mage.muse.w37.favor.019"] = {
		"Sometimes they want the room kept cold until a son can arrive. It's the quietest work I know. Nobody says what it's for.",
		"Cold can be a courtesy, too. Two days of it, so that someone far away has time to come and say what he must.",
	},
	["cls.mage.muse.w37.favor.020"] = {
		"There's a way to dry a shirt with magic and still have a shirt. Finding it cost somebody a wardrobe.",
		"Sheets are easy to dry. It's wool that ends up fitting a doll.",
		"Dry the seams first. Everyone forgets the seams, and then everyone sits down.",
	},
	["cls.mage.muse.w37.favor.021"] = {
		"Yes, I can dry it. No, don't put it on right away. I mean that.",
		"Stand clear of the washing line. I'd like to hand back the same number of shirts.",
		"One shirt, dry. One shirt, slightly shorter.",
	},
	["cls.mage.muse.w37.favor.022"] = {
		"A washerwoman's hands in the cold months: red to the wrist, split at every knuckle. I'd warm that tub each day and never mention it.",
		"I'd sooner warm a washtub than win an argument. There are somebody's hands in the washtub.",
	},
	["cls.mage.muse.w37.favor.023"] = {
		"A frozen well isn't broken, only shut. A little heat along the stones, not on the ice, and it opens by itself.",
		"If the well is frozen, warm the rope too.",
		"Never thaw a well all in one go. Down goes the bucket, over goes the slab, and you're short a bucket and a friend.",
	},
	["cls.mage.muse.w37.favor.024"] = {
		"Eleven families, one well. In the hard months, whoever keeps that water open holds up eleven roofs, and goes off with wet knees.",
		"Keeping a well from freezing is dull work, and it has to be done every day. Most of what keeps people alive is like that.",
	},
	["cls.mage.muse.w37.favor.025"] = {
		"It starts with a kettle. Three days later you're heating the entire street, and somebody's aunt has complaints about the warmth.",
		"A favor done twice is a custom. The third time, they're offended if you're late.",
		"Heat one brick for one neighbor and discover how many bricks a village owns.",
	},
	["cls.mage.muse.w37.favor.026"] = {
		"I said I'd heat the kettle. The cowshed was never mentioned.",
		"'While you're here.' Dreadful words.",
	},
	["cls.mage.muse.w37.favor.027"] = {
		"Some favors grow because the need was bigger from the start, and they were ashamed to say so. First the lamp, then the stove, then the sick girl upstairs.",
		"They ask for a light, then for a bit of warmth, and at the door, quite by chance, whether I know anything about coughs.",
	},
	["cls.mage.muse.w37.favor.028"] = {
		"I'd like an invitation and nothing else. No buckets, no barrels, nothing that wants thawing.",
		"Would they wave from across the road if I couldn't heat a thing? I don't ask. I wave first.",
	},
	["cls.mage.muse.w37.favor.029"] = {
		"It's a fine thing to be useful. They give you the chair by the door.",
		"There's a smile that looks at your hands before anything else. I return it. The hands don't take offense.",
		"Now and then someone holds out a cup to me before I can fill one. I never know what to do with my face.",
	},
	["cls.mage.muse.w37.favor.030"] = {
		"Do you like me, or do you like hot water? Take your time. I'll go on heating.",
		"I'm good company. In the cold months.",
	},
	["cls.mage.muse.w37.favor.031"] = {
		"No. But sit down. You look as if you came a long way to be told.",
		"I can't. I could pretend to try, but it's your time I'd be spending.",
		"Ask for less and you'll get all of it.",
	},
	["cls.mage.muse.w37.favor.032"] = {
		"A no should be quick; a yes can dawdle. The other way round, people are left standing there with a bucket and a hope.",
		"I say no the way you put down something fragile: low, slowly, with both hands.",
	},
	["cls.mage.muse.w37.favor.033"] = {
		"They ask if I can bring the warmth back to someone who's gone. I can warm the hands. I say that, and I say nothing else.",
		"The worst no is for the things nobody can do. They ask me because my hands are the strange ones, and somebody has to be asked.",
	},
	["cls.mage.muse.w37.favor.034"] = {
		"At a wedding they want the light to dance. At a wake, to stay still. It's the same light, and the second is harder.",
		"At a birth nobody looks at the light. It means you've put it in the right place.",
		"A wake needs a small light, just enough for a person to cry behind.",
	},
	["cls.mage.muse.w37.favor.035"] = {
		"They always ask how long the light lasts. At a wake I answer: as long as you care to stay. Then I stay too, because it wouldn't last alone.",
		"Keeping one small light steady until the last mourner has left. My arm aches. I'd be ashamed to say so.",
	},
	["cls.mage.muse.w37.favor.036"] = {
		"Little lights above the wedding table, gladly. Hearts made of flame, no. There's always a tablecloth.",
		"I do weddings. I stand at the back, light things up a bit, and go before the speeches.",
		"For the bride, a kind light. For the cook, an honest one.",
	},
	["cls.mage.muse.w37.favor.037"] = {
		"Hot water, says the midwife, more hot water, and out from under my feet. I couldn't wish for clearer orders.",
		"To a midwife a mage is a kettle with legs. I find it restful.",
	},
	["cls.mage.muse.w37.favor.038"] = {
		"opens one hand slowly, and a light no bigger than a pea stands up in the palm, perfectly still.",
		"carries a small light at chest height, very level, as one would among people dressed in mourning.",
	},
	["cls.mage.muse.w37.favor.039"] = {
		"counts off an imaginary line of people with tiny movements of the chin, reaches the end, and loosens both hands.",
		"murmurs a sum, divides it by two, shakes {g:his|her} head, and divides it by three.",
	},
	["cls.mage.muse.w37.favor.040"] = {
		"Best to heat a room before they ask. That way nobody has to thank anyone, and it's just as warm.",
		"The kettle was hot already. That's all they'll ever find out, and it suits me very well.",
		"In the cold months I warm the door handle. Nobody remarks on a thing that didn't hurt.",
	},
	["cls.mage.muse.w37.favor.041"] = {
		"tucks both hands into the sleeves and looks elsewhere, terribly innocent, a little warmth still rising from the cloth.",
		"irons a crease in {g:his|her} sleeve with one hot palm until the crease surrenders.",
	},
	["cls.mage.muse.w37.favor.042"] = {
		"What favor? It was warm when I arrived.",
		"Don't look at me. Ask the stove.",
	},
	["cls.mage.muse.w37.favor.043"] = {
		"wrings out a cloth that isn't there, spreads it flat, and cools it with two fingers.",
		"chills two fingertips until they whiten, then rests them on {g:his|her} own brow, to learn how it feels.",
		"gathers a little cold in one palm, closes the hand over it, and waits to see how long it keeps.",
	},
	["cls.mage.muse.w37.favor.044"] = {
		"rehearses a refusal in a whisper, softens one word, then the next, until there's no refusal left.",
		"says no three times, very quietly, each more kindly than the last, and the third is nearly a yes.",
	},
	["cls.mage.muse.w37.favor.045"] = {
		"runs a warm palm down {g:his|her} sleeve from shoulder to cuff, as one dries a shirt for somebody in a hurry.",
		"takes the hem of {g:his|her} clothes between two fingers, judges the cloth, and lets a little heat into it.",
		"shakes out both sleeves like fresh washing.",
	},
	["cls.mage.muse.w37.favor.046"] = {
		"watches a small light go out in {g:his|her} palm, and keeps the hand open a little longer.",
		"brings a small light down by degrees, to a thread, to nothing, as one does beside a sleeping child.",
	},
	["cls.mage.muse.w37.favor.047"] = {
		"tilts an invisible jug over an invisible cup, stops exactly at the brim, and makes no secret of being pleased.",
		"holds out both hands for a weight that isn't there and sets it down with care, like somebody else's full bucket.",
	},
	["cls.mage.muse.w37.favor.048"] = {
		"starts to ask for something, turns it into a remark about boots, and abandons both.",
		"holds out an empty palm as though to ask, looks at it, and turns the gesture into an offer.",
	},
	["cls.mage.muse.w37.favor.049"] = {
		"stretches every tired finger, treats each thumb to a little warmth, and lets them all lie idle.",
		"warms the left hand with the right, then the right with the left, scrupulously fair about it.",
	},
	["cls.mage.muse.w37.figure.001"] = {
		"How far? In whose legs?",
		"Two people pace out a field and quarrel over the total. Sell them a rope.",
		"Ask three travelers how far it is and believe the middle one. That one's too tired to boast.",
	},
	["cls.mage.muse.w37.figure.002"] = {
		"The best scale I ever heard of was wrong by half an ounce. Its owner knew it, and so did everyone who bought from her.",
		"A scale that errs by the same amount every time is a good scale with an accent.",
		"Crooked, but faithfully crooked. I can work with that.",
	},
	["cls.mage.muse.w37.figure.003"] = {
		"I lean too, the way an old balance does: a little toward the hopeful side. Learning by how much may take me all the time I have.",
		"Everybody weighs the world on something slightly bent. The honest ones try to learn their own error, and subtract it.",
	},
	["cls.mage.muse.w37.figure.004"] = {
		"taps a slow, even beat against one thigh, lets {g:his|her} thoughts go elsewhere, and stops dead on some number that mattered.",
		"keeps time with two fingertips on the other sleeve, never faster, never slower, whatever the face is doing.",
	},
	["cls.mage.muse.w37.figure.005"] = {
		"How long is a second, when nothing is there to measure it? I count, and something keeps step with me that I didn't put there.",
		"Between one number and the next there's a small dark gap. Most counting hurries over it. I've started to look in.",
	},
	["cls.mage.muse.w37.figure.006"] = {
		"Every rule of thumb was true for one thumb.",
		"Twice the time for twice as much: that holds up to about the size of a pie. Beyond it you ruin the dinner, or the bridge.",
		"A rule that has never failed has probably never been taken far from home.",
	},
	["cls.mage.muse.w37.figure.007"] = {
		"Sow the seed one knuckle deep, the farmers say. A gnome and a troll would raise very different crops.",
		"One knuckle deep? Whose knuckle?",
		"A pinch of this, a handful of that. I'd like to see the hand before I agree.",
	},
	["cls.mage.muse.w37.figure.008"] = {
		"There's a quiet joy in checking what was already true. The world didn't have to agree with itself, and it did.",
		"A thing believed and a thing shown look alike from a distance. Only one of them will take my weight.",
	},
	["cls.mage.muse.w37.figure.009"] = {
		"A wrong answer with a good road to it. I'd rather own that than a lucky guess with no road at all.",
		"I was wrong, but I can point to the exact spot where I turned off. That's worth keeping.",
		"Wrong. But beautifully argued.",
	},
	["cls.mage.muse.w37.figure.010"] = {
		"Whatever I'm wrong about, I can't see it from here. It feels exactly like the things I'm right about.",
		"Some of the finest minds that ever studied anything were mistaken, for reasons I'd have agreed with. It makes me gentle with them and careful with myself.",
	},
	["cls.mage.muse.w37.figure.011"] = {
		"Once is a story. Twice is a number.",
		"It worked. Now comes the dull, frightening part, which is doing it the very same way and not helping it along.",
		"The first time only proves that I was there.",
	},
	["cls.mage.muse.w37.figure.012"] = {
		"When the second result comes out like the first, I go quiet. Something out there keeps its word.",
		"Nothing obliges the world to do the same thing twice. Yet it does, patiently, for anyone who asks with care.",
	},
	["cls.mage.muse.w37.figure.013"] = {
		"Want to know if it's level? Ask water. It has no opinions and no cousins.",
		"A dish of water will tell you more about a shelf than the carpenter did.",
	},
	["cls.mage.muse.w37.figure.014"] = {
		"Lower a stone into a brimming bowl and catch what spills: that's the size of the stone, however strange its shape. Someone saw that first, and I envy them the wet floor.",
		"Water takes any shape it's given and never loses count of itself. That moves me, and I couldn't defend it.",
	},
	["cls.mage.muse.w37.figure.015"] = {
		"folds {g:his|her} arms the other way around from usual, endures it briefly, and folds them back.",
		"tries a careful gesture with the wrong hand, and looks on as that hand invents something new.",
	},
	["cls.mage.muse.w37.figure.016"] = {
		"It nearly closes. 'Nearly' is how roofs leak.",
		"Don't stretch the last line to fit. Go back and find the crooked corner.",
		"Nearly closed is open.",
	},
	["cls.mage.muse.w37.figure.017"] = {
		"Nine, eighteen, twenty-seven: add up the digits and it's always nine. I check now and then, in case it has stopped.",
		"Other people hum. I double numbers until they grow too long to hold, then I drop them and go back to one.",
		"Seven times a hundred and forty-three: a thousand and one. What a pleasant place to end up.",
	},
	["cls.mage.muse.w37.figure.018"] = {
		"Hold on. I have half a total, and it's slippery.",
		"Thirty-one, thirty-two... No, go ahead. It was only going to be thirty-three.",
		"Nine left over. Nine!",
	},
	["cls.mage.muse.w37.figure.019"] = {
		"This may be a stupid question. I've been saving it.",
		"What do you mean by 'the same'? No, really. I have time.",
		"Everybody nods at that word. Try asking one of them what it means.",
	},
	["cls.mage.muse.w37.figure.020"] = {
		"begins to ask something, considers how small the question is, and keeps it.",
		"tries out a question in a low voice, shortens it, shortens it further, and is left with a single 'why'.",
	},
	["cls.mage.muse.w37.figure.021"] = {
		"Leave a hard question alone and it goes on working in the back, like dough. I don't know who's in charge there. I'd like to thank them.",
		"I put a problem down like a heavy sack. When I come back for it, someone has sorted the contents.",
	},
	["cls.mage.muse.w37.figure.022"] = {
		"I like this answer. That's one point against it.",
		"When a number comes out exactly as I hoped, I treat it like a stranger who already knows my name.",
		"Answers I dislike, I test once. The ones I love, three times.",
	},
	["cls.mage.muse.w37.figure.023"] = {
		"I wanted it to be true. The wanting gets into the hand, and the hand into the count, and nobody has lied.",
		"Somewhere a clerk adds a column until it says what the master needs. I understand that clerk better than I'd like.",
	},
	["cls.mage.muse.w37.figure.024"] = {
		"Beans in a jar: count one layer, count the layers, multiply. Then add a few, because beans are sly.",
		"Guess first, count second. The other way around, it's only counting.",
		"My guess is three hundred and twelve. If it's three hundred and forty I'll be close enough to be annoyed.",
	},
	["cls.mage.muse.w37.figure.025"] = {
		"hefts something invisible in one palm, names a weight, and knocks off an ounce for vanity.",
		"measures one forearm in spans of the other hand, then swaps, and looks from arm to arm for an explanation.",
	},
	["cls.mage.muse.w37.figure.026"] = {
		"How many grains in a handful of sand? I have a fair guess. Then I think of a whole shore, and put the guess away.",
		"A handful of sand holds more grains than a city has people. I've known that a while, and I still close the hand gently.",
	},
	["cls.mage.muse.w37.figure.027"] = {
		"A braid is three strands politely taking turns. I could watch someone make one for far too long.",
		"Most fences go crooked around the ninth post. That's where the builder got bored.",
	},
	["cls.mage.muse.w37.figure.028"] = {
		"lays one palm against the other, finger to finger, and frowns at the pair that doesn't quite match.",
		"straightens one cuff to agree with the other, then the other to agree with the first. It may go on for a while.",
	},
	["cls.mage.muse.w37.figure.029"] = {
		"Rare things happen all the time. There are so many of them.",
		"'Never' mostly means not while I was looking.",
		"It never happens, people say, and then they explain how to clean up afterward.",
	},
	["cls.mage.muse.w37.figure.030"] = {
		"Impossible, or only unlikely? You'd pack differently.",
		"Never? Or just not so far?",
		"'Always' needs more witnesses than that.",
	},
	["cls.mage.muse.w37.figure.031"] = {
		"A drop of water on a leaf is a lens. It stands a whole tree on its head, free of charge.",
		"A lens adds nothing. It only persuades the light to meet in one place.",
	},
	["cls.mage.muse.w37.figure.032"] = {
		"Grind a piece of glass with enough patience and a blur becomes a face across a valley. The light had been arriving all along, and no eye could use it.",
		"Even the finest lens has a colored fringe at its rim. I've grown fond of it: that's the glass admitting it is glass.",
	},
	["cls.mage.muse.w37.figure.033"] = {
		"Inside a music box there's a small brass drum set with pins. The whole tune is there at once, waiting in silence.",
		"In a music box the last note sits a finger's width from the first, and neither has sounded. Isn't that something?",
	},
	["cls.mage.muse.w37.figure.034"] = {
		"It works, and I don't know why. Those are two separate pieces of news.",
		"You're happy because it worked. I'd be happier if it had failed for a reason.",
		"Good. Why?",
	},
	["cls.mage.muse.w37.figure.035"] = {
		"I don't know. Try saying it yourself, it gets easier.",
		"No idea. But I can tell you roughly how big the idea would have to be.",
		"I don't know, and I'm fairly precise about it.",
	},
	["cls.mage.muse.w37.figure.036"] = {
		"opens an empty hand, shows it to nobody, and seems quite content to have no answer in it.",
		"reaches the edge of some thought, peers over, and steps back without pretending to have seen the bottom.",
	},
	["cls.mage.muse.w37.figure.037"] = {
		"'You were right', said to someone who has waited a long time to hear it. No instrument is fine enough for what happens in that face.",
		"There are people who would sooner lose a friend than an argument. I check, now and then, that I can still lose an argument.",
	},
	["cls.mage.muse.w37.figure.038"] = {
		"waits out some private span with both eyes shut, and opens them as though a bell had rung.",
		"follows some thought at a distance, unhurried, the way one lets a child find the way home.",
	},
	["cls.mage.muse.w37.flask.001"] = {
		"There are the ones who ask with a cup held out, the ones who ask with a speech, and the ones who start by praising my hat. I'm not always wearing a hat.",
		"The longer the speech, the bigger the bucket.",
		"Third compliment. Here comes the favor.",
	},
	["cls.mage.muse.w37.flask.002"] = {
		"Some people can't ask. They tell me how dry the road is, look at the ground, and tell me once more. The second time is the asking.",
		"When somebody says they're not thirsty and I haven't offered anything, I know what to do.",
		"A boy hides an empty jug behind his back and talks about anything else. I ask to see the jug.",
	},
	["cls.mage.muse.w37.flask.003"] = {
		"Hold the cup lower. No, lower. My water arrives with a certain conviction.",
		"Both hands on the jug, please. It goes from empty to heavy with nothing in between.",
	},
	["cls.mage.muse.w37.flask.004"] = {
		"Put the coin away. I don't sell water.",
		"Water isn't for sale. For anything else, I'll name a price.",
		"No coin for water. Not in any land, not from anyone.",
	},
	["cls.mage.muse.w37.flask.005"] = {
		"Seconds are for people who have finished their firsts.",
		"A loaf in each hand and already asking for a third. Admirable. I would like to hear the plan, though.",
	},
	["cls.mage.muse.w37.flask.006"] = {
		"The ones who ask for more with their mouths still full aren't greedy. They've been promised a later before.",
		"I watch where the second loaf goes. If it disappears inside a coat, I make a third and look elsewhere.",
	},
	["cls.mage.muse.w37.flask.007"] = {
		"My loaves come out slightly square. I think about corners too much.",
		"I was aiming for a round loaf.",
		"There's something of the caster in every conjured loaf. Mine lean to the left.",
	},
	["cls.mage.muse.w37.flask.008"] = {
		"Cut a conjured loaf from the thick end. The thin end is where I was interrupted.",
		"For pretty, there's the baker. For a dozen before you've sat down, there's me.",
	},
	["cls.mage.muse.w37.flask.009"] = {
		"brings a roll out of nowhere, notices how far it leans, and gives it a discreet push upright.",
		"shapes the empty space between both palms, a little rounder, a little rounder, then lowers the hands.",
	},
	["cls.mage.muse.w37.flask.010"] = {
		"In a dry country no one calls a cup of water clever. They take it in both hands and stop talking.",
		"Where the wells are few and deep, only one of the things I can do counts for anything.",
		"There are lands where a cup of water is all the magic there is. The rest is noise.",
	},
	["cls.mage.muse.w37.flask.011"] = {
		"You give the first cup slowly. Someone who's been dry for days would hurt himself out of sheer gladness.",
		"Small sips, I say, and I hold the cup myself. The hard part of this favor is keeping some of it back.",
	},
	["cls.mage.muse.w37.flask.012"] = {
		"Children first. Then whoever walked the furthest. Then whoever is shouting.",
		"Drink. There's no hurry, and there's no bill.",
		"There's enough water, right to the end of the line.",
	},
	["cls.mage.muse.w37.flask.013"] = {
		"lets water gather in cupped hands until it trembles at the edge, and doesn't spill a drop.",
		"fills both palms with clear water out of nowhere and studies it for a while, like something on loan.",
	},
	["cls.mage.muse.w37.flask.014"] = {
		"Sit. Eat. Questions after.",
		"I don't need to know who you are to see it's been a while since you ate.",
		"Suspicious? Fine. Chew in the meantime.",
	},
	["cls.mage.muse.w37.flask.015"] = {
		"Sieges are counted in loaves, old soldiers say. One mage on the wall, for as long as that mage can stand, is worth the wagon that never got through.",
		"Of all the wonders told about mages at war, I believe the plainest: someone in the middle of a yard, handing out food until the line came to an end.",
	},
	["cls.mage.muse.w37.flask.016"] = {
		"conjures a roll, splits it by eye, compares the halves, and takes a crumb off the larger one.",
		"pulls a loaf out of thin air and marks it into six with a thumbnail, very fairly, for six people {g:he|she} doesn't name.",
	},
	["cls.mage.muse.w37.flask.017"] = {
		"Bread, yes. Butter, no. Don't ask me where the border runs, I'm looking for it too.",
		"No wine. It comes out brown.",
		"Soup beats any mage alive. Too many things that have to get along.",
	},
	["cls.mage.muse.w37.flask.018"] = {
		"Conjured water is clean, wet, and good for thirst. For the rest you want a healer.",
		"No, it won't bring your hair back. It's water.",
	},
	["cls.mage.muse.w37.flask.019"] = {
		"The next day there's nothing in the bread bundle, not so much as a crumb. They look at me as if I'd come back for it.",
		"Conjured bread never goes stale. At some point it simply hasn't been there.",
		"What I conjure can't be put by. I always say so, and there's always someone wrapping up half for a brother.",
	},
	["cls.mage.muse.w37.flask.020"] = {
		"What I make is gone by the next day. Whoever ate it isn't. That sum comes out right for me.",
		"The bread vanishes; the miles it was good for don't. Somebody is two valleys further along.",
	},
	["cls.mage.muse.w37.flask.021"] = {
		"Eat conjured bread while it still believes in itself.",
		"A week? Conjured bread won't see the day after.",
		"No, you can't leave conjured bread to your grandchildren.",
	},
	["cls.mage.muse.w37.flask.022"] = {
		"For washing a wound, nothing beats water that came from nowhere. No mud, no leaves, and it has never stood in a ditch.",
		"They pour, I fill, they pour. Nobody speaks. Then the water begins to run off clear, and everybody speaks at once.",
		"I can't close a cut. I can see to it that only clean water goes in.",
	},
	["cls.mage.muse.w37.flask.023"] = {
		"Clean water first, then bandages. Bravery whenever it suits you.",
		"You hold the basin. I'll keep it full.",
	},
	["cls.mage.muse.w37.flask.024"] = {
		"Forty people, two hands, one loaf per go. Half an hour, if nobody wants a little something for the journey.",
		"I count the line, divide by what's left in me, round down, and begin with the shortest.",
		"It's never forty mouths. It's forty and an uncle.",
	},
	["cls.mage.muse.w37.flask.025"] = {
		"Past thirty cups I no longer see faces, only hands. For the next one I make myself look up.",
		"The sum is simple and cruel: more people than cups. So I start from the back of the line, where the polite ones stand.",
		"Thirty cups. What do I tell the thirty-first?",
	},
	["cls.mage.muse.w37.flask.026"] = {
		"A single line, one cup each, and no saving places for an uncle.",
		"Nobody gets two loaves until everybody has one. I've done the sum, and it's fair.",
		"Thirty loaves I can do on my feet. After that, someone bring a stool.",
	},
	["cls.mage.muse.w37.flask.027"] = {
		"fills the hollow of one hand with water, rinses {g:his|her} wrist, and shakes off the last drops.",
		"calls up just enough water to wet a thumb and goes after a mark on {g:his|her} cuff.",
	},
	["cls.mage.muse.w37.gate.001"] = {
		"My boots arrive first, then my stomach, then my name. I don't speak to anyone until all three are in.",
		"After a teleport, ask me nothing simple. I'd answer you from the place I just left.",
		"Here, say my feet. Prove it, says the rest.",
	},
	["cls.mage.muse.w37.gate.002"] = {
		"On foot, a grief has miles to wear itself smooth. Teleport, and it lands beside you with every corner still on it.",
		"Bad news I could deliver in an instant. I've come to think it deserves a walk, at least the last street of one.",
	},
	["cls.mage.muse.w37.gate.003"] = {
		"There's a half second in every teleport that belongs to neither place. I keep trying to measure it. It never comes out the same.",
		"Between leaving and landing, where does my weight go? Someone must be holding it.",
		"No floor, no edges, no sound. It's very short. I couldn't swear that it was empty.",
	},
	["cls.mage.muse.w37.gate.004"] = {
		"I begin a sentence before the teleport and finish it after, to see what the middle does to it. So far: nothing, except that it frightens the porters.",
		"Experiment for an idle mage: leave on one word, land on the next. The verb always comes out slightly damp.",
	},
	["cls.mage.muse.w37.gate.005"] = {
		"What's it like, in the middle? Like a stair that's missing. Only it's the rest of the staircase that's missing too.",
		"In the middle? Short.",
	},
	["cls.mage.muse.w37.gate.006"] = {
		"presses down one heel, then the other, as if to make sure the floor hasn't been swapped.",
		"swallows hard, twice, and works a little finger into one ear, as travelers do on the far side of a high pass.",
	},
	["cls.mage.muse.w37.gate.007"] = {
		"My ears pop on arrival. The left one first. I've no idea what the right one is waiting for.",
		"My knees never believe the spell.",
		"Bend your knees before you land. No, more than that. No, that's a chair.",
	},
	["cls.mage.muse.w37.gate.008"] = {
		"A road gives people time to wave. A teleport takes that away from them, and I rarely see their faces when it does.",
		"I can leave a room between one word and the next. So I keep a rule: first the goodbye, then the rune.",
		"It's quick for the one who goes. The one who stays is left looking at a gap the shape of a coat.",
	},
	["cls.mage.muse.w37.gate.009"] = {
		"They'll say I vanished without a word. There was a word. I said it on the other side, to a wall.",
		"What I should have said always reaches me at the far end. It's a useless place to have it.",
	},
	["cls.mage.muse.w37.gate.010"] = {
		"At the edge of a portal, everybody looks at my face instead of the light. They want to read there whether I'd go through it myself.",
		"Soldiers who have stood up to ogres go quiet at the edge. They pat their belts, then their pockets, then the air.",
		"Some take their shoes off first, as they would for a clean floor. I never tell them there's no need.",
	},
	["cls.mage.muse.w37.gate.011"] = {
		"A portal isn't water. Let go of your nose.",
		"Eyes shut, by all means. Everyone shuts them. That's why there's a heap on the other side.",
	},
	["cls.mage.muse.w37.gate.012"] = {
		"puts out a forearm for someone to lean on, as one does beside a gap in the floor, and after a moment takes it back.",
		"makes a small, courteous gesture, after you, toward a spot where there is no door at all.",
	},
	["cls.mage.muse.w37.gate.013"] = {
		"Who goes first? Whoever asked if it's safe.",
		"Tall ones through the portal first. If there's a lamp on the other side, I'd rather hear about it from them.",
		"I go last. Captain's habit, minus the ship.",
	},
	["cls.mage.muse.w37.gate.014"] = {
		"The brave go through a portal at once, to have it done. I keep my eye on the one in the middle who goes on saying: no, please, after you.",
		"Somebody always stays to the end and asks, very quietly, if it hurts. I say no, and count to three along with them.",
	},
	["cls.mage.muse.w37.gate.015"] = {
		"Two people saying 'after you' can outlast a portal. I've done the sum, and it isn't even close.",
		"Portals last a minute. Manners take longer.",
	},
	["cls.mage.muse.w37.gate.016"] = {
		"Land in the middle of a queue and you've two choices: apologize, or buy a ham.",
		"I choose the city. The puddle chooses me.",
		"A puddle. One foot deep, and always the same foot: mine.",
	},
	["cls.mage.muse.w37.gate.017"] = {
		"The worst place to land? Between two people who were finally about to say it.",
		"A stranger appearing in the middle of a quarrel will end it. Some thank you. Some swing.",
	},
	["cls.mage.muse.w37.gate.018"] = {
		"You land in the middle of other people's day. Someone is choosing onions, someone is crying by a wall, and nobody was waiting for you. It puts a person back in scale.",
		"Every arrival interrupts something. I try to see what it was, and step around it.",
	},
	["cls.mage.muse.w37.gate.019"] = {
		"lifts the hem of {g:his|her} clothes an inch, as one does over a puddle, and lets it down dry.",
		"draws in both elbows, ready to turn up in the middle of a crowd.",
	},
	["cls.mage.muse.w37.gate.020"] = {
		"Do I look like a cart?",
		"'Just a quick portal', they say. As one might say 'just a quick bridge'.",
		"Where to? 'Oh, anywhere near the market.' And that's how people end up in fountains.",
	},
	["cls.mage.muse.w37.gate.021"] = {
		"Nobody asks the ferryman to wait while they finish a pie. Me, they ask.",
		"There's always one who turns up just as the portal shuts, holding a pie and looking at me.",
	},
	["cls.mage.muse.w37.gate.022"] = {
		"A man asks for a portal and can't say why he's in such a hurry. I don't press him. I skip the part about the price.",
		"Some ask without a joke and without a please, turning their hat round and round by the brim. For those, I open it first and talk later.",
	},
	["cls.mage.muse.w37.gate.023"] = {
		"One rune, one trip. A horse does both ways.",
		"People who sell runes never haggle. They've already looked at your feet.",
	},
	["cls.mage.muse.w37.gate.024"] = {
		"Worth a rune? That question settles a lot.",
		"For a wedding, yes. For a funeral, yes. For a meeting about the roof, I'll walk.",
		"Most errands, weighed against one rune, turn into a pleasant stroll.",
	},
	["cls.mage.muse.w37.gate.025"] = {
		"A rune gets cut, polished, carried to market and sold, and then one flash and it's gone. Somebody wore out a thumb on that.",
		"Whoever carves the runes sits at it for days and never goes anywhere. When the stone breaks, I think of that hand.",
	},
	["cls.mage.muse.w37.gate.026"] = {
		"Blacksmiths, cooks, drovers: they all use a hearthstone. Then they ask me whether magic is safe.",
		"Everybody trusts a hearthstone. It's the same trick. It just has no face to blame.",
	},
	["cls.mage.muse.w37.gate.027"] = {
		"Every hearthstone is tied to one inn. At some point its owner had to say it aloud, to a stranger behind a counter: here will do.",
		"To bind a hearthstone you must settle on a 'here'. I've seen people take longer over that than over a marriage.",
	},
	["cls.mage.muse.w37.gate.028"] = {
		"Drifting down, I recall I wanted to go up.",
		"The first half of a slow fall is for the view. The second is for wondering who's enjoying yours.",
		"When you drop like a brick, at least no one tries to make conversation.",
	},
	["cls.mage.muse.w37.gate.029"] = {
		"Coming down slowly, I can read the ground before I reach it: a fence, a well, one shirt left out to dry.",
		"There's a kind of mercy in a slow fall. Everything that was about to happen waits its turn.",
		"My clearest thoughts come in mid-air.",
	},
	["cls.mage.muse.w37.gate.030"] = {
		"The feather does the work. I do the face.",
		"I don't jump off cliffs. I step off them, by arrangement.",
	},
	["cls.mage.muse.w37.gate.031"] = {
		"lets both arms drift a little way from {g:his|her} sides and sways, like a person coming down a great height in no hurry.",
		"points one toe downward, feeling for ground that is taking its time.",
	},
	["cls.mage.muse.w37.gate.032"] = {
		"Blink takes you twenty paces on. Who was standing there already, you find out together.",
		"Blink goes forward. It knows nothing of doors.",
		"Look before you blink. Then look at who's looking.",
	},
	["cls.mage.muse.w37.gate.033"] = {
		"Whatever I blink past, I never see. Twenty paces here, twenty there: by now it must add up to a whole country.",
		"Sometimes I look back at the twenty paces I skipped. A bit of ground, one dropped button. I'd have liked to be the one who found it.",
	},
	["cls.mage.muse.w37.gate.034"] = {
		"I can cross a continent before a kettle boils. There's one conversation I've been walking toward for much longer than that.",
		"The spell knows cities. It doesn't know people. For those I still have to go on foot, and knock.",
		"Far is someone who won't open the letter.",
	},
	["cls.mage.muse.w37.gate.035"] = {
		"How far off is a person who has stopped answering? I've tried it in miles, in days, in steps to the door. It doesn't come out in any of them.",
		"Two arm's lengths, across a table. I've known whole roads that were shorter.",
	},
	["cls.mage.muse.w37.gate.036"] = {
		"If it has a name and a great square, I can be there at once. Where you're thinking of, I can't.",
		"The teleport goes to a city. It never asks who's left in it.",
	},
	["cls.mage.muse.w37.gate.037"] = {
		"After the last one is through, the portal stays a little longer, open on people I've just sent away. I look until it shuts.",
		"When a portal closes, the sound goes last: their voices on the far side, already arguing about where to eat.",
	},
	["cls.mage.muse.w37.gate.038"] = {
		"rubs {g:his|her} palms together slowly, as a doorkeeper does when the last guest has gone.",
		"lowers both arms by degrees, as if letting down something wide that everyone has finished passing through.",
	},
	["cls.mage.muse.w37.gate.039"] = {
		"smooths down one sleeve, then the other, as though the two had traveled separately.",
		"sets {g:his|her} collar straight with the haste of somebody about to be seen arriving.",
		"looks down and takes a quick inventory: two feet, two hands, everything the right way round.",
	},
	["cls.mage.muse.w37.gate.040"] = {
		"raises a hand in a small, late wave, meant for someone who left long ago.",
		"starts a goodbye in a low voice, stops, and finishes it with more care.",
	},
	["cls.mage.muse.w37.heat.001"] = {
		"Which side of a pot boils first? Cooks stir it every day of their lives, and not one of them can tell me.",
		"The first small bubbles gather all on one side. Look under that side: there's the good coal.",
		"The first bubble is never in the middle.",
	},
	["cls.mage.muse.w37.heat.002"] = {
		"A lid rattles because the steam is lifting it. Something you can't even pick up is raising iron. Think about that over your beans.",
		"Never hold a lid down. Whatever's under it will only push harder.",
		"Steam: water that has had enough.",
	},
	["cls.mage.muse.w37.heat.003"] = {
		"goes through a list in a low voice: what melts, what cracks, what only goes soft. There's some hesitation over leather.",
		"murmurs 'lead, tin, butter. Butter first.'",
		"sorts something into two columns, under {g:his|her} voice: things that come back from the heat, and things that don't.",
	},
	["cls.mage.muse.w37.heat.004"] = {
		"Water grumbles as it heats, then goes quiet just before it boils. It's the quiet I listen for.",
		"Loud, louder, then suddenly hushed: the pot is about to boil. A good cook turns around at the hush.",
		"How does the water know to go silent first?",
	},
	["cls.mage.muse.w37.heat.005"] = {
		"Black, then a red you can only see in the dark, then cherry, orange, straw. Past straw the iron begins to drip, and the smith to swear.",
		"Iron tells you by its color how hot it is, and in all the ages of smithing it has never lied. I wish everything that burns were so plainly marked.",
		"There's a red so dull you have to shade the iron with a hand to see it. That one has burned more people than white ever did.",
	},
	["cls.mage.muse.w37.heat.006"] = {
		"Iron that's just stopped glowing looks exactly like iron that never started. Ask a smith's helper to show you his palm.",
		"In a forge, fear the iron that's black.",
	},
	["cls.mage.muse.w37.heat.007"] = {
		"names under {g:his|her} voice the colors iron passes through, black, cherry, orange, straw, and then the whole way back.",
		"says 'cherry', then 'orange', and waits.",
	},
	["cls.mage.muse.w37.heat.008"] = {
		"To fit an iron rim, the wheelwright forges it too small on purpose. He heats it until it's grown, drops it round the wheel and pours on the water. No nail ever held like that.",
		"An iron rim grows in the fire by the width of a fingernail. Whole wagons, and the families in them, ride on that fingernail.",
	},
	["cls.mage.muse.w37.heat.009"] = {
		"Glass has to be cooled as carefully as it was heated. Hurry it, and it breaks an hour later, alone on a shelf, with nobody near.",
		"A cup can come out of the furnace flawless and already be lost. The glassblower learns it at supper, from the noise.",
		"What breaks glass is one side cooling while the other hasn't heard yet.",
	},
	["cls.mage.muse.w37.heat.010"] = {
		"Boiling water in a cold glass? Put a spoon in first. Or say goodbye to the glass.",
		"It's the thick, handsome cup that cracks under boiling water. The cheap thin one couldn't care less.",
		"Warm the glass first. Glass hates surprises.",
	},
	["cls.mage.muse.w37.heat.011"] = {
		"turns both hands slowly, one behind the other, the way glassblowers keep the pipe rolling, and doesn't let the rhythm drop.",
		"keeps {g:his|her} hands turning, steady, as though something soft and glowing would sag the instant they stopped.",
	},
	["cls.mage.muse.w37.heat.012"] = {
		"If every candle in a house leans away from the same window, that's the window to mend.",
		"A flame leans before anyone feels the draft. I look at the candles first, and at the faces after.",
		"Ask a candle where the air is going. It will point until it's gone.",
	},
	["cls.mage.muse.w37.heat.013"] = {
		"Blow out a candle, hold a light to the smoke, and the flame runs down it and lands back on the wick. Try it. I'll wait.",
		"It's the smoke that burns. Light a candle from a hand above the wick and you won't pay for your next three drinks.",
		"Free trick: relight a candle by its smoke.",
	},
	["cls.mage.muse.w37.heat.014"] = {
		"There's a dark place in a candle flame, right against the wick. I've looked into it for longer than is good for anyone.",
		"The middle of a flame is dark and hardly hot. All the burning happens at the skin, where it meets the air.",
	},
	["cls.mage.muse.w37.heat.015"] = {
		"A coal can lie under ash for two days and look like a stone. Whole streets have been lost to a bucket of ashes left by a door.",
		"No coal could ask for a better blanket than ash. So I never believe a hearth that looks dead.",
		"It's out, they say, and go to bed. I'd hold the back of my hand over it first.",
	},
	["cls.mage.muse.w37.heat.016"] = {
		"lowers the back of one hand toward the other palm, very slowly, and stops where the warmth begins.",
		"holds one palm above the other without touching, a little higher, a little lower, looking for an edge.",
	},
	["cls.mage.muse.w37.heat.017"] = {
		"A house fire is small for about as long as it takes to lace your boots. After that nobody measures it.",
		"In a burning house the air near the floor goes bad last. I'd teach children that before the alphabet.",
		"Smoke reaches the beds before the fire does.",
	},
	["cls.mage.muse.w37.heat.018"] = {
		"Before I turn my back on a hearth I look at it twice. Three times, if there are children upstairs.",
		"I know to the inch how far a curtain should hang from a candle. I measure it in other people's houses, and say nothing.",
		"What stays with you of a burning roof is the sound. Dry timber, catching, sounds like applause.",
	},
	["cls.mage.muse.w37.heat.019"] = {
		"If a house ever catches, shut the door on it and run. A shut door buys you more than a bucket does.",
		"In a fire, count heads. Chairs can be made.",
	},
	["cls.mage.muse.w37.heat.020"] = {
		"No baker asks how hot the oven is. A pinch of flour goes in, and the time it takes to brown is the answer.",
		"Flour on the oven floor: black at once, wait. Gold by a slow count of ten, in goes the bread.",
		"I've heard of a baker who puts her bare arm in the oven and counts. At what number does she take it out? 'Before,' she says.",
	},
	["cls.mage.muse.w37.heat.021"] = {
		"Bread first, while the bricks are fierce. Then pies. Then plums to dry. One fire, three jobs, and people call my trade clever.",
		"An oven is a heap of bricks remembering a fire.",
	},
	["cls.mage.muse.w37.heat.022"] = {
		"Sometimes smoke climbs straight up, and sometimes it crawls off the roof and into the washing. Same fire, same chimney. I want to know what the air is up to.",
		"Smoke rises until it's no warmer than its surroundings. There it stops and spreads, like a guest who's found the right room.",
	},
	["cls.mage.muse.w37.heat.023"] = {
		"A chimney that smokes wants air. Open a window by a finger. Yes, to get warmer. Trust me.",
		"Hot air goes up, and the room has to feed it. A chimney is a hole that does all the work.",
		"Tall chimney, good draw. Short one, red eyes.",
	},
	["cls.mage.muse.w37.heat.024"] = {
		"mutters something technical about chimneys, then something much less technical about the people who build them.",
		"explains to nobody in particular, with both hands, why hot air goes up, and ends up looking rather proud of the air.",
	},
	["cls.mage.muse.w37.heat.025"] = {
		"A potter bricks up the kiln, feeds it for two days, and then must wait for it to cool before learning anything. I couldn't. I'd have a brick out by lunch.",
		"Open a kiln too soon and you'll hear the pots go, one after another, in small clear notes. Expensive music.",
		"Clay goes in soft as cheese and comes out stone. No amount of water will ever talk it back into mud.",
	},
	["cls.mage.muse.w37.heat.026"] = {
		"Ice melts and freezes and melts, and no harm done. An egg goes through the heat once. I try to know beforehand which kind of thing I'm about to warm.",
		"Wax forgives being heated. Milk doesn't. Most of my caution comes down to wax and milk.",
	},
	["cls.mage.muse.w37.heat.027"] = {
		"Candle gone soft? It's wax, it isn't ill.",
		"Leave a candle on a warm sill and it will bow to you. Very politely, from the waist.",
	},
	["cls.mage.muse.w37.heat.028"] = {
		"Above a hot road the air wobbles, and the far end turns to water. I know there's no water. My eyes go on believing it.",
		"Put a lamp behind a candle and look at the wall: the heat above the flame has a shadow. You can't see the thing, and there's its shadow.",
		"Hot air bends whatever you see through it.",
	},
	["cls.mage.muse.w37.heat.029"] = {
		"A wall that has stood in the light all day goes on giving it back in the dark. Lean on it, and you're leaning on an afternoon.",
		"Some people warm a stone at the hearth and slip it into a child's bed. The stone does the rest, alone, in the dark, until it's only a stone.",
	},
	["cls.mage.muse.w37.heat.030"] = {
		"Never ring a campfire with river stones. There's water shut inside them, and it leaves in a hurry.",
		"Stones from a riverbed, in the fire? Fine. I'll be over there.",
	},
	["cls.mage.muse.w37.heat.031"] = {
		"Damp hay, stacked tight, grows warm by itself. No flame, no careless pipe. A week later a barn is gone, and everyone asks who did it.",
		"Farmers push an iron rod into the haystack, draw it out and feel it. If it comes out hot, they wake the whole farm.",
		"When a barn burns, people look at whoever handles fire for a living. I'd like them to look at the hay, just once.",
	},
	["cls.mage.muse.w37.heat.032"] = {
		"pulls a strap tight and plucks it, lets it out by a hair and plucks it once more, listening to the note sag.",
		"plucks a taut lace, pinches it at the half, plucks it higher, and looks absurdly satisfied.",
		"stretches a thread from one cuff and snaps it, unsure whether that was an accident or a trial.",
	},
	["cls.mage.muse.w37.heat.033"] = {
		"rubs both palms hard together, stops, and holds them apart, feeling for the heat as it goes.",
		"runs a hand fast along one sleeve, then touches the spot with a knuckle and finds it warmer, as expected.",
		"presses {g:his|her} palms together and twists them, slowly, then quickly, with the attention others give to a letter.",
	},
	["cls.mage.muse.w37.heat.034"] = {
		"On a warm pan a drop of water hisses and dies. On a truly hot one it skates about for ages. Cooks, explain yourselves.",
		"Water dancing on the pan? Too hot for pancakes.",
	},
	["cls.mage.muse.w37.heat.035"] = {
		"Set a jar over a candle: the flame shrinks, goes blue and dies, with most of the candle still there. It ran out of air. All it took was a jar.",
		"Fire eats two things, and people only ever remember the wood.",
		"A candle under a jar lasts as long as the jar.",
	},
	["cls.mage.muse.w37.heat.036"] = {
		"Wet wood spends half the fire boiling its own sap. Hence the hissing. Hence the long faces.",
		"Split logs for heat. Whole logs for time.",
	},
	["cls.mage.muse.w37.heat.037"] = {
		"Ask a smith how hot it has to be. 'Like that,' says the smith, and points. Correctly, too.",
		"I'd swap a week of theory for one afternoon at a forge door.",
		"No smith says the iron is 'probably' ready.",
	},
	["cls.mage.muse.w37.heat.038"] = {
		"Pour cold water on burnt lime and it boils. Cold water, white stone, no fire anywhere, and a mason stepping back with an arm over his face.",
		"Quicklime keeps the kiln's heat shut inside until somebody gives it a drink. I find that hard to stop thinking about.",
	},
	["cls.mage.muse.w37.knuckle.001"] = {
		"turns both palms toward the ground before saying anything, and leaves them there.",
		"keeps {g:his|her} hands low and empty, where anybody could check.",
		"lowers both hands by degrees, until they point at nothing anyone could miss.",
	},
	["cls.mage.muse.w37.knuckle.002"] = {
		"I don't point. Not at hills, not at the right loaf on the baker's shelf. I use my chin.",
		"When a mage points, the whole shop ducks. So I describe: the round one, third from the left, with the burst crust.",
	},
	["cls.mage.muse.w37.knuckle.003"] = {
		"If someone hands me a baby, I hold it on my forearms. The fingers stay out of it.",
		"Babies go in the crook of the elbow, and my hands stay closed. The mother thinks I'm awkward. Let her think so.",
	},
	["cls.mage.muse.w37.knuckle.004"] = {
		"folds the right hand into the left and keeps it there until it stops wanting to help.",
		"closes one hand over the other, like a gate.",
	},
	["cls.mage.muse.w37.knuckle.005"] = {
		"Nine times in ten, this gesture only means 'roughly'.",
		"When I wave my arms like that I'm describing a staircase. Nobody needs to lie down.",
		"I talk with my hands. I also apologize with them, mostly right after.",
	},
	["cls.mage.muse.w37.knuckle.006"] = {
		"begins a wide gesture and finishes it tiny.",
		"explains something to the air with both hands, shape, width, depth, then puts the hands away.",
	},
	["cls.mage.muse.w37.knuckle.007"] = {
		"makes the same small turn with the left hand, then the right, then the left, until the two agree.",
		"raises both hands to the same height, finds the left one low, and corrects it by the width of a coin.",
		"makes the slower hand go first, for once.",
	},
	["cls.mage.muse.w37.knuckle.008"] = {
		"I press each fingertip against the thumb and wait to hear from it. One is always slow to answer. I don't go on until it does.",
		"Numb fingers lie about how tightly they're holding. So I look, too.",
		"Every fingertip gets asked. Every one has to reply.",
	},
	["cls.mage.muse.w37.knuckle.009"] = {
		"Cold work splits the fingertips, hot work dries them, and mutton fat cures both. There, one great secret out.",
		"Mutton fat. And keep off the door handles.",
	},
	["cls.mage.muse.w37.knuckle.010"] = {
		"Some days I hold a hand out after the worst of it, and it's perfectly steady. I'd be easier in my mind if it shook a little.",
		"Such steady hands, people say, and they mean it kindly. None of them asks what I did to get them.",
	},
	["cls.mage.muse.w37.knuckle.011"] = {
		"watches a tremor run along one finger, and waits for it to finish as one waits for a cart to go by.",
		"presses a trembling hand flat against {g:his|her} own ribs until it quiets.",
		"makes no secret of the shaking hand, and simply holds it in the other.",
	},
	["cls.mage.muse.w37.knuckle.012"] = {
		"Show these calluses to a blacksmith and he'll ask what instrument I play.",
		"Side of the thumb, inside of one knuckle. That's where this work leaves its mark, and no ditch was ever dug with those.",
		"The wrong calluses for every honest job I can think of.",
	},
	["cls.mage.muse.w37.knuckle.013"] = {
		"I shake hands gently. Call it professional courtesy.",
		"Don't squeeze, please. I need those to finish my sentences.",
		"When a blacksmith offers his hand, I give him two fingers and an apology.",
	},
	["cls.mage.muse.w37.knuckle.014"] = {
		"bends each wrist back with the other hand, slowly, and listens for the click.",
		"cracks one wrist and waits for the other.",
		"rolls both wrists outward, then inward, with a face that keeps the score.",
	},
	["cls.mage.muse.w37.knuckle.015"] = {
		"starts a word, gets only gravel, and tries it lower down.",
		"tries one small vowel, then a larger one.",
	},
	["cls.mage.muse.w37.knuckle.016"] = {
		"Say 'ember' forty times. It goes strange first, then funny, then a little frightening.",
		"Somewhere past the sixtieth repetition a word stops being a word and becomes a thing you do with your jaw. That's when it begins to work.",
		"The voice goes hoarse long before the word wears out.",
	},
	["cls.mage.muse.w37.knuckle.017"] = {
		"moves {g:his|her} lips through something long, stops twice at the same place, and finds a way around it.",
		"mouths four words, refuses the third, and starts over without it.",
		"recites something in complete silence, marking the pauses with {g:his|her} chin.",
	},
	["cls.mage.muse.w37.knuckle.018"] = {
		"This isn't anger. This is long division.",
		"I'm told I look furious. I was carrying the four.",
		"That? That's only my adding face.",
	},
	["cls.mage.muse.w37.knuckle.019"] = {
		"frowns, subtracts something, frowns less.",
		"stares hard at nothing, lips pressed thin, then looks pleased with the total.",
		"goes blank in the face for a while; somewhere behind it, furniture is being moved.",
	},
	["cls.mage.muse.w37.knuckle.020"] = {
		"squints at {g:his|her} own palm, moves it farther off, then nearer, until the lines behave.",
		"shuts both eyes and lets the colors settle.",
	},
	["cls.mage.muse.w37.knuckle.021"] = {
		"tries to look left, and gets halfway.",
		"puts a hand to the back of {g:his|her} neck and finds the exact spot, to judge by the face.",
		"tries the neck to one side, then to the other, and settles for looking straight ahead.",
	},
	["cls.mage.muse.w37.knuckle.022"] = {
		"straightens {g:his|her} back one bone after another, and loses the lot at the first thought.",
		"presses both fists into the small of {g:his|her} back, where the reading collects.",
	},
	["cls.mage.muse.w37.knuckle.023"] = {
		"draws {g:himself|herself} up to full height, holds it as long as it might impress somebody, and lets it go.",
		"straightens: chin level, hands folded, a figure from an old engraving. Then one shoulder sags.",
	},
	["cls.mage.muse.w37.knuckle.024"] = {
		"I have a back I use for strangers. It's straighter than the real one, and I can't sit down in it.",
		"Chin level, voice low, hands folded. Strangers have already imagined a mage, and I try to look like the drawing.",
		"By the third stranger, my neck hurts.",
	},
	["cls.mage.muse.w37.knuckle.025"] = {
		"Keep still and the knee complains, then the shoulder. Then, for a little while, nobody complains, and I could stay there for good.",
		"Hold still long enough and the hands grow heavy, as though they had finally arrived.",
		"Stillness is mostly waiting for the body to run out of remarks.",
	},
	["cls.mage.muse.w37.knuckle.026"] = {
		"stops moving altogether, sleeves included.",
		"goes motionless by stages: shoulders, elbows, hands, and last of all one stubborn thumb.",
	},
	["cls.mage.muse.w37.knuckle.027"] = {
		"rubs {g:his|her} palms together, stops, and lays them on {g:his|her} own cheeks to see what they're worth.",
		"tucks both hands under {g:his|her} arms.",
	},
	["cls.mage.muse.w37.knuckle.028"] = {
		"I could warm these hands with a word. I rub them together instead, like everyone else, and for a moment I am everyone else.",
		"Cold hands. I rub them. The slow way.",
	},
	["cls.mage.muse.w37.knuckle.029"] = {
		"After long work the hands stay wrong for a while. I keep them off people until they're mine.",
		"I let them hang open and touch nothing: no wood, no cloth, nobody. It passes. It has always passed.",
		"Hands down. Wait. Wait a little more than that.",
	},
	["cls.mage.muse.w37.knuckle.030"] = {
		"holds both hands away from {g:his|her} body, fingers apart, as if the paint on them were still wet.",
		"lays the backs of both hands against {g:his|her} belt buckle, where the metal is cool, and leaves them there.",
	},
	["cls.mage.muse.w37.knuckle.031"] = {
		"asks the toes for news, and gets none.",
		"works {g:his|her} toes inside the boots with great concentration and no visible result.",
	},
	["cls.mage.muse.w37.knuckle.032"] = {
		"Everything I know about heat stops at the ankles.",
		"Frost and flame I can discuss for hours. My feet are another matter, and a cold one.",
		"The mind goes anywhere. The feet stay cold.",
	},
	["cls.mage.muse.w37.knuckle.033"] = {
		"holds down a jumping eyelid until it quits.",
		"feels the corner of {g:his|her} mouth twitch, and waits to learn whether it was a smile.",
	},
	["cls.mage.muse.w37.knuckle.034"] = {
		"Weight on the back foot. I do it even when I'm buying onions.",
		"I lean away before I speak. It's habit, not dislike, though try telling that to an aunt at a wedding.",
		"Back foot first. Even in a dance.",
	},
	["cls.mage.muse.w37.knuckle.035"] = {
		"Hands in my sleeves, and the children come closer. Hands out, and their mothers do.",
		"In a crowd I put my hands away first and my smile on second. It spares people the trouble of looking.",
	},
	["cls.mage.muse.w37.knuckle.036"] = {
		"hides one hand in a sleeve; the cloth goes on moving a little, then stops.",
		"draws both hands up inside the cuffs until only cloth is left.",
		"puts {g:his|her} hands out of sight, one after the other, like lamps being covered.",
	},
	["cls.mage.muse.w37.knuckle.037"] = {
		"lowers one shoulder, then the other, like somebody setting down two buckets.",
		"lets both shoulders drop; they begin climbing back at once.",
	},
	["cls.mage.muse.w37.knuckle.038"] = {
		"The same fingers that can break a door will do up a stranger's cloak pin. They don't know the difference. I have to know it for them.",
		"Somebody passes me an egg, and these hands go careful all by themselves. I don't know where they learned it. I'm grateful every time.",
	},
	["cls.mage.muse.w37.knuckle.039"] = {
		"If it has a handle, hand it to me. If it's alive, set it down and let it come by itself.",
		"I don't pat shoulders. Nobody should take it badly. I wave.",
	},
	["cls.mage.muse.w37.knuckle.040"] = {
		"lifts both hands as one lifts a full bowl, and sets them down without spilling anything.",
		"brings the palms together, parts them slowly, and leaves the space between them undisturbed.",
		"joins both hands, fingertip by fingertip.",
	},
	["cls.mage.muse.w37.knuckle.041"] = {
		"Thumb in. Thumb in. Everyone forgets the thumb, and it's always the thumb.",
		"I check my hands twice. They're where I left them. It helps less than I'd hoped.",
		"Before anything else: where are my thumbs?",
	},
	["cls.mage.muse.w37.knuckle.042"] = {
		"arranges {g:his|her} fingers with the other hand, like somebody setting out cups, then lets them all drop.",
		"bends the thumb in. Checks it. Checks it.",
	},
	["cls.mage.muse.w37.knuckle.043"] = {
		"There are mages whose hands never stop shaking. They hold a cup with both and talk about something else. So do I, when I sit with them.",
		"You can tell the ones who reached too far. They do up their buttons with great care, and look at nobody meanwhile.",
	},
	["cls.mage.muse.w37.knuckle.044"] = {
		"When someone takes my hand without looking at it first, I notice. I try not to make anything of it.",
		"Most people glance down before they take a mage's hand. I remember the ones who don't.",
	},
	["cls.mage.muse.w37.knuckle.045"] = {
		"My hand's here, if somebody wants it. It's only a hand.",
		"Where the ground is bad, take my arm. It's a perfectly ordinary arm.",
	},
	["cls.mage.muse.w37.knuckle.046"] = {
		"Every wonder ever raised by magic began with a hand like this: some knuckles, a few nails, a wrist that gets tired. The ruins too.",
		"Skin, bone and a gesture. Whole cities have leaned on no more than that.",
	},
	["cls.mage.muse.w37.knuckle.047"] = {
		"Gloves? Try threading a needle in mittens. Now imagine the needle is angry.",
		"Gloves on for manners, gloves off for work.",
	},
	["cls.mage.muse.w37.knuckle.048"] = {
		"Half of that gesture is work. The other half is me showing off.",
		"The flourish at the end does nothing whatsoever. I'd never leave it out.",
		"That last twirl is free of charge.",
	},
	["cls.mage.muse.w37.knuckle.049"] = {
		"ends a small movement with a flourish it plainly didn't need.",
		"practices a flourish, finds it too much, and practices it smaller.",
		"bows very slightly to {g:his|her} own right hand.",
	},
	["cls.mage.muse.w37.knuckle.050"] = {
		"lets both arms hang, and seems surprised at how much they weigh.",
		"looks for somewhere to put {g:his|her} hands, finds nowhere, and lets them hold each other.",
	},
	["cls.mage.muse.w37.knuckle.051"] = {
		"looks at the backs of {g:his|her} hands for a while, as at a road already traveled.",
		"coaxes an old stiffness out of one thumb, patiently, joint by joint.",
		"touches a pale mark on one knuckle, and goes on to the next.",
	},
	["cls.mage.muse.w37.knuckle.052"] = {
		"I knew these hands when they were quicker. They're surer now. I'm not certain it was a fair trade.",
		"There are little marks on my knuckles I can't account for anymore. Each of them must have seemed important.",
		"Years of work, and even at rest the fingers curl, as if there were something in them to hold.",
	},
	["cls.mage.muse.w37.measure.001"] = {
		"Never in anger, never to impress, never before eating. The third rule rescues the other two surprisingly often.",
		"Three rules, and the dullest is about breakfast. It's the one that has saved the most furniture.",
	},
	["cls.mage.muse.w37.measure.002"] = {
		"A rule is something I decided on a calm day, for the use of a person who won't be calm.",
		"My rules were made for my worst hour. In the good ones they look fussy, and I keep them anyway.",
		"Keep a rule when it's silly. Then it will be there when it isn't.",
	},
	["cls.mage.muse.w37.measure.003"] = {
		"Small rule: if I'm doing it so that someone will see, I don't.",
		"Never to impress. Least of all when it would.",
		"If there's an audience, I cast half.",
	},
	["cls.mage.muse.w37.measure.004"] = {
		"murmurs three short rules, always in the same order, like a person checking that the windows are shut.",
		"stops, goes back over some private list, and seems to find every item where it was left.",
	},
	["cls.mage.muse.w37.measure.005"] = {
		"Before a spell, finish the sentence 'this is for'. If it ends with a person, go on. If it ends with me, sit down.",
		"Who is it for? If I have to think about it, it's for me.",
	},
	["cls.mage.muse.w37.measure.006"] = {
		"I broke the rule about anger once, and nothing bad came of it. The rule has spoken more softly ever since.",
		"I cast in anger once. Nobody hurt, nothing burned that couldn't be bought again. I remember how well I felt, walking away.",
		"That one spell cast in anger went well. Better if it hadn't: I'd have learned something.",
	},
	["cls.mage.muse.w37.measure.007"] = {
		"I've broken my best rule exactly once. It depends how you count, and I count generously.",
		"My best rule? Broken once, in installments.",
	},
	["cls.mage.muse.w37.measure.008"] = {
		"If I changed, who would see it first? I'd be the last to hear, and I'd have an explanation ready.",
		"One ought to keep somebody close who can say 'that wasn't like you', and be believed.",
		"Would I know, if I went wrong? I doubt it.",
	},
	["cls.mage.muse.w37.measure.009"] = {
		"Watch for small signs in a mage: short answers, no patience with slow talkers, a thank-you gone missing. The ruins come much later.",
		"When a mage goes wrong, 'please' goes first.",
	},
	["cls.mage.muse.w37.measure.010"] = {
		"If I ever start explaining why it was necessary, interrupt me. Rudely.",
		"Do me a kindness: the day I call somebody 'an acceptable loss', don't let me finish.",
		"Tell me if I stop laughing at myself. Don't wait for a good moment.",
	},
	["cls.mage.muse.w37.measure.011"] = {
		"I saw it once in someone I barely knew: the answers came too fast, and the hands were never at rest. I said nothing, very politely.",
		"You recognize it from the far end of a crowded hall. Then you pay and leave, because what would you say?",
		"There's a mage I should have spoken to. He'd have laughed. I should have done it anyway.",
	},
	["cls.mage.muse.w37.measure.012"] = {
		"What does one say to a mage who is going too far? 'Come and eat something.' I can't think of anything better.",
		"Sit down beside them and ask about their boots. To answer, they'll have to come back to the ground.",
	},
	["cls.mage.muse.w37.measure.013"] = {
		"I've seen better mages than me go wrong. Better, mind you. Poor ones get tired first.",
		"The mages I saw lost weren't wicked. Just busy.",
	},
	["cls.mage.muse.w37.measure.014"] = {
		"begins to say something in a low, careful voice, as one would to a friend who is already leaving, and lets the words go.",
		"practices a difficult sentence without sound, changes the second half, and keeps it for another day.",
	},
	["cls.mage.muse.w37.measure.015"] = {
		"The high elves thirst for magic, people say, and they say it with a little smile. I can't manage the smile.",
		"High elves hold themselves very straight, travelers tell. I would too, if I had that to carry and everybody watching.",
	},
	["cls.mage.muse.w37.measure.016"] = {
		"If the accounts are true, a whole people of mages found the spring gone dry. And still they set the table and mended their cloaks. I think of the cloaks.",
		"What do the high elves do, I wonder, on a bad day? Sew, I hope. Sewing is good for that.",
	},
	["cls.mage.muse.w37.measure.017"] = {
		"Don't joke about the high elves' thirst. It's any mage's, with the lid off.",
		"The high elves and their thirst? Ask me after a month without. Then I'll have a right to an opinion.",
	},
	["cls.mage.muse.w37.measure.018"] = {
		"When I'm angry I peel potatoes. Some weeks the whole inn eats.",
		"If my hands are in my pockets, let me finish being angry.",
		"I count to a hundred. Then I check the count.",
	},
	["cls.mage.muse.w37.measure.019"] = {
		"An angry smith bends a nail. An angry baker spoils a batch. I have to be calmer than a baker.",
		"Other people can slam a door and be forgiven by supper. I'd rather not learn what I would slam.",
		"Furious, I cast superbly. I don't trust it.",
	},
	["cls.mage.muse.w37.measure.020"] = {
		"unclenches one fist, then the other, and waits until both are only hands.",
		"says something short and sharp in a whisper, then repeats it slower, and slower, until it couldn't hurt anyone.",
	},
	["cls.mage.muse.w37.measure.021"] = {
		"goes very polite, the way some people go red.",
		"smooths both sleeves, twice, with the care one gives to a door that must not slam.",
		"smiles with great courtesy and keeps very, very still.",
	},
	["cls.mage.muse.w37.measure.022"] = {
		"All this strength, and it can't bring back one voice from the next room.",
		"I can move what is heavy. What's gone weighs nothing, and I can't shift it.",
		"For the cold side of a bed, no flame I know of is any use.",
	},
	["cls.mage.muse.w37.measure.023"] = {
		"Given patience and good light, one could copy a face. It wouldn't know where the salt is kept.",
		"What people want back is small: a laugh, a way of closing a gate. No one ever measured those well enough to make them.",
	},
	["cls.mage.muse.w37.measure.024"] = {
		"There's no spell for grief. I can stay, though.",
		"I can't mend a loss. I can carry the chairs.",
		"If magic were any use against grief, mages would be the cheerful ones.",
	},
	["cls.mage.muse.w37.measure.025"] = {
		"I knew a mage who kept a dead friend's tea warm for a whole winter. It was perfect work. Nobody could bear to say so.",
		"There was a widower who lit every lamp in the house with a word, each evening, as if the dark had been the trouble.",
	},
	["cls.mage.muse.w37.measure.026"] = {
		"holds out one palm, open, at the height of another hand, and after a while lowers it.",
		"speaks two or three words in the tone people keep for an empty chair, then straightens {g:his|her} collar.",
	},
	["cls.mage.muse.w37.measure.027"] = {
		"Enough is a small town. You only notice it once you've ridden through.",
		"How much is enough? Less than I want.",
		"The good moment to stop is the one where I'd still like to go on.",
	},
	["cls.mage.muse.w37.measure.028"] = {
		"Enough. There, I said it, and the roof stayed on.",
		"This much and no more. See how little fuss?",
		"A bit left undone is a fine amount.",
	},
	["cls.mage.muse.w37.measure.029"] = {
		"passes the edge of one hand through the air, the way a shopkeeper levels flour in a measure, and leaves the rest alone.",
		"holds two fingers a small distance apart, studies the gap, and makes it smaller.",
	},
	["cls.mage.muse.w37.measure.030"] = {
		"Stopping a spell halfway is like setting a full tray down on a stair. All the strength goes where nobody sees it.",
		"Anyone can finish. Finishing is downhill.",
		"Begin ten, finish nine. The tenth is the exercise.",
	},
	["cls.mage.muse.w37.measure.031"] = {
		"lets a faint glow gather between {g:his|her} palms, then lets it thin out, with great patience, until there's nothing left to see.",
		"starts a gesture, holds it at the halfway point for a while, and puts it away unfinished, like good cloth.",
	},
	["cls.mage.muse.w37.measure.032"] = {
		"Strength? Watch somebody put it down.",
		"Stopping halfway is harder than finishing, and nobody claps for it.",
	},
	["cls.mage.muse.w37.measure.033"] = {
		"One can look at a ruin and think: what lovely control. And only then that there were beds in it.",
		"There's a kind of burned field a mage looks at too long, working out how it was done.",
		"Terrible, I say. Then I ask how. The order comforts me a little.",
	},
	["cls.mage.muse.w37.measure.034"] = {
		"Tell me of a disaster and I'll say how awful it is. Then I'll ask for the measurements.",
		"Spare me the details. I'd start to like them.",
	},
	["cls.mage.muse.w37.measure.035"] = {
		"Could I do it by magic? Yes. It's the least interesting question, and it always arrives first.",
		"'I can' comes running. 'I need to' walks. Wait for the one that walks.",
	},
	["cls.mage.muse.w37.measure.036"] = {
		"'Because I can' is an answer for children, not for magistrates.",
		"Can, yes. Need, no. Next.",
		"If 'because I can' is my best reason, I go and sit down.",
	},
	["cls.mage.muse.w37.measure.037"] = {
		"Think of a crooked wall. It needs a mason, not me. I can walk past it, and it can go on being a wall.",
		"Most of what I could do, nobody needs. It's a large country, and I try to live in the small one beside it.",
	},
	["cls.mage.muse.w37.measure.038"] = {
		"considers everything that could be set right by magic, and deals with a loose thread on one cuff.",
		"looks at something far off and hard to reach, and lets it be far off.",
		"begins to hurry, seems to ask why, and finds no reason.",
	},
	["cls.mage.muse.w37.measure.039"] = {
		"Take the magic out, and who is sitting here? I'd like to meet that person before I have to.",
		"Suppose one day the magic simply didn't come. What would I do with my afternoons, and with my opinion of myself?",
		"With no magic at all I can still wait, listen, and carry one end of a table. It's a start.",
	},
	["cls.mage.muse.w37.measure.040"] = {
		"Without magic I'd have to learn people's names.",
		"Without magic I'd need a hobby. I need two as it is.",
		"No magic? I'd boil eggs very slowly.",
	},
	["cls.mage.muse.w37.measure.041"] = {
		"says {g:his|her} own name in a low voice, without any title, as if trying on an old coat.",
		"does some small thing badly and by hand, and looks oddly pleased with it.",
	},
	["cls.mage.muse.w37.measure.042"] = {
		"I envy people who put their head down and are gone. My head always wants to try one more thing.",
		"Some sleep like a stone dropped in a pond. I lie there arranging the ripples.",
		"Bed. No, don't work it out in bed.",
	},
	["cls.mage.muse.w37.measure.043"] = {
		"The first lie is a small one: only to see whether it still works.",
		"Listen for 'just this once'. It has never been said just once.",
		"'I'm only practicing.' It's remarkable what fits inside that sentence.",
	},
	["cls.mage.muse.w37.measure.044"] = {
		"I only cast to stay in practice. For what? Let's not be pedantic.",
		"Magic is research. Anything is, if you frown.",
	},
	["cls.mage.muse.w37.measure.045"] = {
		"argues with {g:himself|herself} in silence, makes a very good point, and looks annoyed to have heard it.",
		"says 'only', hears it, and stops there.",
	},
	["cls.mage.muse.w37.measure.046"] = {
		"There are three things I've done with magic that nobody will mention to my face. I mention them myself, once a year, and then I wash the dishes.",
		"What I did, I did. I've mended what I could.",
	},
	["cls.mage.muse.w37.measure.047"] = {
		"If you've gone too far, come back. No speech, no fine. There's a chair.",
		"Everyone who casts has one thing they'd take back. Sit down. You're in large company.",
		"I'd forgive you before you finished. I'm slower with myself.",
	},
	["cls.mage.muse.w37.measure.048"] = {
		"Bread, a dry bench, someone telling a long story badly. No spell would improve it, and I did wonder which.",
		"My idea of a good day: nothing broke, nothing shone, one strap mended properly.",
		"A plain day. I'd sign for a hundred.",
	},
	["cls.mage.muse.w37.measure.049"] = {
		"runs a thumb along a seam, finds it sound, and seems content with a world that needs no adjusting.",
		"looks around at everything that could be improved, and improves none of it.",
		"leaves well enough alone, with visible effort.",
	},
	["cls.mage.muse.w37.measure.050"] = {
		"Best thing to do with a free week? Nothing, and thoroughly.",
		"An ordinary day, please. The plainest.",
	},
	["cls.mage.muse.w37.measure.051"] = {
		"I'm proud of my handwriting. It has never hurt anyone.",
		"Let me be vain about something small. My knots are superb.",
		"I fold blankets beautifully. Ask anyone.",
	},
	["cls.mage.muse.w37.measure.052"] = {
		"Do it well where it can't be seen: the inside of a hem, the back of a drawer. That sort of pride never set fire to anything.",
		"One pride needs people looking. The other is happy with a lid that fits. I'm trying to raise the second.",
	},
	["cls.mage.muse.w37.measure.053"] = {
		"inspects a well-tied knot on {g:his|her} pouch and grants it a brief, private bow.",
		"pulls a strap through its buckle, dead straight, and looks round in case someone would like to admire it.",
	},
	["cls.mage.muse.w37.measure.054"] = {
		"It takes nerve to be the one at the table who did nothing remarkable, and to say so, and to pass the bread.",
		"A great deed keeps people at a distance, where they can't look closely. I'd like to dare the other thing.",
	},
	["cls.mage.muse.w37.measure.055"] = {
		"I intend to be completely unremarkable. Wish me luck.",
		"Every crowd needs one ordinary person. Me.",
		"Nothing to see here. I worked hard on that.",
	},
	["cls.mage.muse.w37.measure.056"] = {
		"Ferrymen are proudest of the crossings nobody remembers, I've heard. I'd like to be that sort of mage.",
		"Nobody sings about a dull crossing. The ferryman goes home dry, and so does everyone else. Let me cast like that.",
	},
	["cls.mage.muse.w37.proof.001"] = {
		"Forty-one paces going, thirty-eight coming back. One of those walkers was in a hurry, and both of them were me.",
		"The same stretch, walked twice, gives two numbers. I'm more interested in the gap than in either of them.",
		"Paces lie. Mine lie downhill.",
	},
	["cls.mage.muse.w37.proof.002"] = {
		"A long rope, a knot at every yard, two people who trust each other to keep it taut: most of what is known about distance began like that.",
		"Someone walked the whole length of a coast, counting, so that a stranger could hold it in two hands. I think about those feet.",
	},
	["cls.mage.muse.w37.proof.003"] = {
		"Don't fix the scale. Tell me how wrong it is and leave it alone.",
		"Which way does it lean, and by how much? There. Now it's a useful scale.",
		"Wrong by how much?",
	},
	["cls.mage.muse.w37.proof.004"] = {
		"leans a hair to the left, waits for some private verdict, and leans back.",
		"shifts a strap a finger's width to the left, waits, and shifts it half a finger back.",
	},
	["cls.mage.muse.w37.proof.005"] = {
		"Say 'one silver candlestick' at an easy pace. That's a second. Say it crossly and you've lost a fifth of it.",
		"Everyone counts fast when they're frightened. Count slower than feels right.",
		"My seconds are excellent. It's everyone else's that wander.",
	},
	["cls.mage.muse.w37.proof.006"] = {
		"Between the last word of a spell and the thing itself there's a gap. I've tried to time it. It's shorter when I'm not looking.",
		"How long does a spell wait before it happens? Less than it takes to wink, more than nothing. I'd pay well for a finer answer.",
	},
	["cls.mage.muse.w37.proof.007"] = {
		"Good rule. Where does it stop?",
		"Show me the rule, then show me the spot where it breaks. If you don't know the spot, you don't know the rule.",
		"Always? Even upside down?",
	},
	["cls.mage.muse.w37.proof.008"] = {
		"Yes, it was obvious. Now it's obvious and checked.",
		"Everybody knew it already? Wonderful. How?",
		"It took me some effort to prove that the shortcut is shorter. By nine steps, in case you wondered.",
	},
	["cls.mage.muse.w37.proof.009"] = {
		"ticks off the steps of some argument with small, satisfied nods, and stops short at the fourth.",
		"argues a point in a murmur, taking both sides with equal energy, and seems to lose.",
	},
	["cls.mage.muse.w37.proof.010"] = {
		"I was wrong, and I'd like it known that I was wrong very carefully.",
		"My reasons were excellent. It was the facts that let me down.",
		"Wrong, yes. Sloppy, never.",
	},
	["cls.mage.muse.w37.proof.011"] = {
		"An error has a size and a direction. Most people stop at the apology.",
		"Too much or too little? Tell me that first. Be sorry later.",
		"Which way was it wrong? Start there.",
	},
	["cls.mage.muse.w37.proof.012"] = {
		"Splendid. Now do it once more, and don't improve anything.",
		"Wait. Which foot did I start on? It may matter.",
		"Same as before, please, but without the applause.",
	},
	["cls.mage.muse.w37.proof.013"] = {
		"Sand in a pierced cup, a candle scored with a nail, a tub with a hole in it. Time has always been measured by whatever was leaking.",
		"To learn what a crooked pot holds, fill it with sand and pour the sand into a straight one. I love that trick beyond reason.",
		"Press wax between two things and it shows where they truly touch. Less than they claim, usually.",
	},
	["cls.mage.muse.w37.proof.014"] = {
		"pours nothing at all from one cupped hand into the other, slowly, and watches where the level would be.",
		"cups a palm, judges how much sand it would hold, tries the other palm, and arrives at two answers.",
	},
	["cls.mage.muse.w37.proof.015"] = {
		"Turn it to the right? Facing which way?",
		"Left-handed people follow every instruction in the world backward, and never send a bill.",
		"Your left or mine?",
	},
	["cls.mage.muse.w37.proof.016"] = {
		"Six corners, and the last line misses the first by a hair. It went wrong at the second corner, and waited until the end to tell me.",
		"A figure that won't close is telling the truth about some corner I was proud of.",
	},
	["cls.mage.muse.w37.proof.017"] = {
		"The last line comes down on the first point, and nothing is left over. Few things in a life finish like that.",
		"When a figure finally closes, end to beginning, there's a silence in it that I would cross a kingdom for.",
		"There. It closes.",
	},
	["cls.mage.muse.w37.proof.018"] = {
		"mutters a run of numbers, each twice the last, and gives up somewhere past sixteen thousand.",
		"murmurs a subtraction, disagrees with it, and tries coming at it from the other end.",
	},
	["cls.mage.muse.w37.proof.019"] = {
		"Why does the rim of a wheel travel farther than the hub, if they're one wheel? I can't ask anybody that. They'd pat my arm.",
		"The question is so simple that I keep walking around it, looking for the reason nobody asks.",
		"It's the small questions that have no one standing near them.",
	},
	["cls.mage.muse.w37.proof.020"] = {
		"A child asks why things fall, and is told to eat. I think of all those good questions left on the plate.",
		"Why does anything stay the same from one moment to the next? I carry that one the way others carry a locket.",
	},
	["cls.mage.muse.w37.proof.021"] = {
		"Eleven! Never mind. An old matter.",
		"Oh, so that's how it works. No, it's nothing you said.",
	},
	["cls.mage.muse.w37.proof.022"] = {
		"says 'oh' very softly, to something that was evidently settled a long way from here.",
		"goes perfectly still, then smiles by degrees, like someone finding the two missing coppers in a sum.",
	},
	["cls.mage.muse.w37.proof.023"] = {
		"Too neat. Somebody tidied it, and I'm afraid it was me.",
		"It fits perfectly? Then I'd like to see it move.",
		"Round numbers make me nervous.",
	},
	["cls.mage.muse.w37.proof.024"] = {
		"begins to smile at some private conclusion, stops, and goes back over it with a suspicious face.",
		"follows a thought happily to its end, then looks behind it for whatever made it so easy.",
	},
	["cls.mage.muse.w37.proof.025"] = {
		"Guess the weight before you lift it. Go on, it's free.",
		"About twenty, give or take. I'd like to discuss the give.",
		"'A lot' is not a number.",
	},
	["cls.mage.muse.w37.proof.026"] = {
		"How many steps does anyone get? I've worked it out, roughly. It's a large number, and it has an end. I look where I put mine.",
		"Every count I know stops somewhere. The large ones only take longer to say so.",
	},
	["cls.mage.muse.w37.proof.027"] = {
		"In any staircase there's one step cut lower than the rest. The foot finds it before I do.",
		"One tile laid upside down, and I've stopped seeing the floor.",
		"Give me eleven fence posts where there ought to be twelve, and I'll think about the twelfth for days.",
	},
	["cls.mage.muse.w37.proof.028"] = {
		"A honeycomb, a cracked mud flat, a tiled floor: the same few shapes keep turning up in places that have never met. I lower my voice when I notice.",
		"Cut an apple across and there's a five-pointed star inside. Nobody put it there for show.",
	},
	["cls.mage.muse.w37.proof.029"] = {
		"spans the gap between two buttons with thumb and little finger, then checks the next gap, and so on up to the collar.",
		"counts the stitches along one cuff, loses one at the seam, and goes back to look for it.",
	},
	["cls.mage.muse.w37.proof.030"] = {
		"One in ten thousand sounds small, until you ask the name of the one.",
		"I don't say 'never'. I say I haven't seen it, and I leave a light burning on that side.",
		"Even the rarest thing has a door it comes in by.",
	},
	["cls.mage.muse.w37.proof.031"] = {
		"A mirror swaps left and right but leaves up and down alone. I know the explanation, and it still feels like a dodge.",
		"Set two mirrors face to face and they go on forever, a little greener each time. It's the green I can't leave alone.",
	},
	["cls.mage.muse.w37.proof.032"] = {
		"curls a finger until only a pinhole is left, peers through it, and seems delighted by how sharp the world becomes.",
		"squints at nothing much through the gap between finger and thumb, and widens it by a hair, then by another.",
	},
	["cls.mage.muse.w37.proof.033"] = {
		"Taking a clockwork toy apart is easy. The spring waits until you're sure of yourself.",
		"One piece left over, and it runs better than before. I try to respect that.",
		"First rule of opening things: remember which way the spring was facing.",
	},
	["cls.mage.muse.w37.proof.034"] = {
		"Tap it on the left and it works. On the right, it doesn't. Bakers, smiths and mages all have something like that, and they all lower their voices to tell you.",
		"Plenty of spells have one word in them that does nothing anyone can find. Leave it out and the whole thing sulks.",
		"It works. Nobody touch it.",
	},
	["cls.mage.muse.w37.proof.035"] = {
		"How does a word move a thing? I know which word, how loud, how long. The 'how' itself I have never found, and it still amazes me.",
		"People lean their whole weight on things no one has ever explained. So do I, every time I lift a hand to cast.",
	},
	["cls.mage.muse.w37.proof.036"] = {
		"What I know would fit in a small box. The sides are the part I trust: I've felt my way along all four of them.",
		"'I don't know', said without shame, is like opening a shutter. The dark stays outside, but at least I can see its shape.",
	},
	["cls.mage.muse.w37.proof.037"] = {
		"I said the opposite before, and just as firmly. Please use the newer one.",
		"I take it back. Out loud, so that it counts.",
		"You're right. Give me a moment, I had a whole stack of other opinions leaning on that one.",
	},
	["cls.mage.muse.w37.proof.038"] = {
		"starts a sentence with great certainty, slows down in the middle, and delivers the end as a question.",
		"shakes {g:his|her} head firmly, then less firmly, and converts the last shake into a nod.",
	},
	["cls.mage.muse.w37.pull.001"] = {
		"First time, both knees shake. Second time, one. It's the third I'd keep an eye on.",
		"The second time is easier. I dislike that.",
		"The second casting is the dangerous one. The first still has fright to hold it by the coat.",
	},
	["cls.mage.muse.w37.pull.002"] = {
		"Hard, then easy, then unnoticed. I get nervous at the third word.",
		"Difficult, easy, automatic. I try to stay at easy.",
		"What I do without thinking, I should think about.",
	},
	["cls.mage.muse.w37.pull.003"] = {
		"straightens a cuff by will alone, catches {g:himself|herself} at it, undoes it, and straightens it again with two fingers.",
		"lets a button fall, almost calls it back with a word, and stoops for it with a grunt.",
	},
	["cls.mage.muse.w37.pull.004"] = {
		"Buttons I do up by hand. Don't laugh: some days that's a decision.",
		"I tie my own laces with my own fingers. It's a policy.",
		"Yes, I could. I'm going to use the ladder.",
	},
	["cls.mage.muse.w37.pull.005"] = {
		"When a cup falls off a table, I want to know which of me moves first: the arm or the other thing.",
		"Let a shutter bang, and part of me has reached for it before my legs have heard the news.",
	},
	["cls.mage.muse.w37.pull.006"] = {
		"A bucket carried from the pump weighs what it weighs. I like to be reminded of that.",
		"The long way round at least consults my arms.",
		"Some things I lift only to remember that they are heavy.",
	},
	["cls.mage.muse.w37.pull.007"] = {
		"One day in seven with no casting at all. By the middle of it I know exactly how many doors a person opens.",
		"I keep one day a week empty of spells. It's a very long day, which is the reason to keep it.",
		"A day without magic. Then two. The third is the steep one.",
	},
	["cls.mage.muse.w37.pull.008"] = {
		"The longest I've gone without casting? I could tell you to the hour. I don't much like that I could.",
		"A week without magic? Ask if they counted.",
	},
	["cls.mage.muse.w37.pull.009"] = {
		"folds both arms and keeps them folded, like a person halfway through a promise.",
		"presses {g:his|her} palms together and holds them there until whatever wanted to begin has given up.",
	},
	["cls.mage.muse.w37.pull.010"] = {
		"After a great spell the world comes back a little smaller: a table, a boot, a voice asking something.",
		"Afterward, things are only things. A chair is a chair, and I have to learn to be pleased with it.",
	},
	["cls.mage.muse.w37.pull.011"] = {
		"Colors don't really fade after a big spell. I test it on something red. The red is as red as ever; the dullness is mine.",
		"How flat supper tastes after something enormous, and how unfair that is to the cook.",
		"It's all dull afterward. Then salt returns.",
	},
	["cls.mage.muse.w37.pull.012"] = {
		"falls silent the way a bell does after the ringing, waiting to be only metal.",
		"looks about with mild surprise, as though the world had been put back one size smaller.",
	},
	["cls.mage.muse.w37.pull.013"] = {
		"Halfway through a casting, sometimes, I find that I'm smiling. I'd rather find a mistake.",
		"Check the face. If it's smiling before the spell is done, begin to worry.",
		"Who gave my mouth permission to enjoy a spell?",
	},
	["cls.mage.muse.w37.pull.014"] = {
		"Do I enjoy casting? Yes. I'd trust me less if I said no.",
		"Ask any mage whether they like it. Keep away from the one who says 'not especially'.",
		"Of course I like magic. That's why I'm careful.",
	},
	["cls.mage.muse.w37.pull.015"] = {
		"Keep the sweets on the high shelf, they advise. I can reach the high shelf from anywhere in the house.",
		"Put it out of reach. Out of whose reach?",
	},
	["cls.mage.muse.w37.pull.016"] = {
		"I like magic the way a baker likes butter. Professionally. Mostly.",
		"Fond of magic? Moderately. Stop smiling.",
	},
	["cls.mage.muse.w37.pull.017"] = {
		"catches {g:himself|herself} smiling at nothing anyone else could see, and puts the smile away like a letter meant for another house.",
		"lets {g:his|her} gaze go far off and bright, then brings it home, with some effort, to the nearest ordinary thing.",
	},
	["cls.mage.muse.w37.pull.018"] = {
		"When a thing is done well, nobody asks whether it should have been done. I'd like to be asked, now and then.",
		"Skill is a fine advocate. I always lose.",
	},
	["cls.mage.muse.w37.pull.019"] = {
		"The worst thing I've seen done with magic was done beautifully. People clapped before they understood.",
		"I once watched a brilliant mage ruin a farm, and every gesture was correct. I remember how correct it was, and the farmer holding his hat.",
	},
	["cls.mage.muse.w37.pull.020"] = {
		"So gifted, they say. So is a river in flood.",
		"Being good at it proves that I'm good at it. The proof stops there.",
		"Talent gets you there early. It never asks where.",
	},
	["cls.mage.muse.w37.shelf.001"] = {
		"The longer a letter waits, the better the answer has to be, and so it waits. That sum only grows.",
		"Sorry for the delay. Every letter I owe begins that way, and some have never got any further.",
	},
	["cls.mage.muse.w37.shelf.002"] = {
		"Perhaps the letter went astray. It's a generous explanation, and I've now lent it to four letters.",
		"Silence isn't a no. On good days I'm sure.",
	},
	["cls.mage.muse.w37.shelf.003"] = {
		"composes a letter half aloud, gets as far as the greeting, and changes it three times.",
		"murmurs the end of a letter, warm regards, and then, lower, takes out the warm.",
	},
	["cls.mage.muse.w37.shelf.004"] = {
		"When a table wobbles, blame the floor. Nine times in ten I'm right, and nobody thanks me.",
		"Give it a quarter turn and try it. Good for tables and for some arguments.",
	},
	["cls.mage.muse.w37.shelf.005"] = {
		"Shave one table leg, then the next, then the first one over. I know how it ends: with a very low table.",
		"I can't sit at a table that rocks. I mean, I can sit. I can't listen.",
	},
	["cls.mage.muse.w37.shelf.006"] = {
		"In every kitchen drawer there's a key that opens nothing. Ask about it and people lower their voices.",
		"Keys outlive their doors. I find that sadder than most ruins.",
	},
	["cls.mage.muse.w37.shelf.007"] = {
		"pats one pocket, then the other, then the first more slowly, the way people look for keys.",
		"turns one hand as though locking a door, hesitates, and tries a handle that isn't there.",
	},
	["cls.mage.muse.w37.shelf.008"] = {
		"I check the lock twice. The third time is to keep the other two company.",
		"Did I lock it? Did I lock what?",
	},
	["cls.mage.muse.w37.shelf.009"] = {
		"Corks. Forty-one of them, each with a date. I couldn't tell you a thing about the wine. I could tell you who was at the table.",
		"A row of corks on a shelf is a diary for people who would rather not write things down.",
	},
	["cls.mage.muse.w37.shelf.010"] = {
		"A stone with two stripes is a stone. A stone with three is coming home with me.",
		"If I lean to the left, it's the stones.",
		"Why stripes? Look at one for a while and then ask me.",
	},
	["cls.mage.muse.w37.shelf.011"] = {
		"Every stripe in a stone was the top of the world once, for a while, with the light on it.",
		"Gray, white, gray. That thin white line took longer than all the kingdoms put together.",
	},
	["cls.mage.muse.w37.shelf.012"] = {
		"I collect maps that are wrong. Somebody once drew a lake with such confidence that I feel sorry for the lake.",
		"My favorite map has an island exactly where the mapmaker set down a cup.",
	},
	["cls.mage.muse.w37.shelf.013"] = {
		"fishes a button out of a pocket, holds it to one eye, and surveys the world through its holes.",
		"sorts three buttons by size across one palm, then by color, then by some private rule.",
	},
	["cls.mage.muse.w37.shelf.014"] = {
		"Glue, a cord twisted tight, and a whole day of not sitting down. A mended chair asks very little, and it's the hard part.",
		"The mended leg will outlast the other three. I keep that for the bad days.",
	},
	["cls.mage.muse.w37.shelf.015"] = {
		"One peg left over, and the chair holds. I don't like it. I don't like it at all.",
		"If I mended the chair, sit on another one.",
		"It only creaks when somebody sits down. Otherwise it's perfect.",
	},
	["cls.mage.muse.w37.shelf.016"] = {
		"A door should make it clear which way it opens. That's all I ask of a door.",
		"The sign said pull. I pushed. I was sure of my reasoning.",
		"Push, pull, then read the sign.",
	},
	["cls.mage.muse.w37.shelf.017"] = {
		"Fourteen steps going up, thirteen coming down. I've counted both ways, and I can't make peace with that staircase.",
		"I count stairs. I don't decide to. At the top a number is waiting for me, and it would be rude not to look.",
		"The last step, the one that isn't there: my knee never believes the count.",
	},
	["cls.mage.muse.w37.shelf.018"] = {
		"A quarter of an hour. Any longer and I wake up in the wrong week.",
		"It's a nap until somebody comes looking for you. After that it's an absence.",
		"Asleep? No. Thinking with the lid on.",
	},
	["cls.mage.muse.w37.shelf.019"] = {
		"The best sleep takes you halfway through a sentence, with somebody still talking softly in the next room.",
		"Half asleep in a chair while someone else puts the dishes away. I'd give a good deal for that sound.",
	},
	["cls.mage.muse.w37.shelf.020"] = {
		"With nine people ahead of me, I can't help working out the exact moment of my turn. It's never good news.",
		"All waiting rooms share one sick plant, one hard bench, and one gentleman who was there before you.",
		"In a queue I do sums. It's that or talk.",
	},
	["cls.mage.muse.w37.shelf.021"] = {
		"After you. Really, I'm still rehearsing what to ask for.",
		"The slow line has the better conversation. That's my theory, and I'm always in it.",
	},
	["cls.mage.muse.w37.shelf.022"] = {
		"laces both hands together and turns the thumbs, nine times one way, nine times back.",
		"folds {g:his|her} hands and looks at nothing, as if a name were about to be called out.",
	},
	["cls.mage.muse.w37.shelf.023"] = {
		"Whoever lodges upstairs, at any inn, owns one heavy boot and is looking for the other.",
		"A neighbor who hammers can be borne. The one who gives seven blows and stops is another matter.",
		"Thump, drag, thump. By elimination: a wardrobe, or a very slow dance.",
	},
	["cls.mage.muse.w37.shelf.024"] = {
		"You learn a neighbor's noises when they stop. The cough, the kettle, the third stair.",
		"Somebody humming behind a thin wall, certain that no one can hear. I've never knocked.",
	},
	["cls.mage.muse.w37.shelf.025"] = {
		"Two rooms, a window over the sink, a hook for the coat. I've furnished it so carefully that it's a pity not to live there.",
		"There's a house I'll never have. I know where the light falls on its floor, and which board creaks.",
		"A small house, with a shelf at the right height. It isn't much to want. I've wanted it for a long while.",
	},
	["cls.mage.muse.w37.shelf.026"] = {
		"One day, a front door of my own to paint. Green. No. Give me time.",
		"If I ever build a house, the stairs will all be the same height. You'd be amazed how rare that is.",
	},
	["cls.mage.muse.w37.shelf.027"] = {
		"A free month. First week: mend things. Second: a garden. Third: regret the garden. Fourth: pack early, with relief.",
		"Give me thirty free days. By the third I'd have a list, by the fifth a list of the lists.",
	},
	["cls.mage.muse.w37.shelf.028"] = {
		"The chipped plate stays. Someone dropped it laughing. I've lost the joke and kept the laugh.",
		"I always turn the chip toward me. Guests get the whole side.",
	},
	["cls.mage.muse.w37.shelf.029"] = {
		"Old people stop pretending to like things. I've started practicing.",
		"Past a certain age, a chair is judged by how you get out of it.",
	},
	["cls.mage.muse.w37.shelf.030"] = {
		"Old couples finish each other's errands. One goes for the salt, and the other already has the lid off.",
		"Old hands peel an apple in one long ribbon, without looking. I know what that cost. Nobody gives it a title.",
	},
	["cls.mage.muse.w37.shelf.031"] = {
		"studies the backs of {g:his|her} hands for a while, the way one reads an old map.",
		"follows one line of {g:his|her} palm with a thumb, from end to end, and closes the hand over it.",
	},
	["cls.mage.muse.w37.shelf.032"] = {
		"Some days have nothing in them at all, and afterward those are the ones I'd like to have back.",
		"No discovery, no repairs, no smoke. A good day, and nobody will ever write it down.",
		"Let one day go by uncounted.",
	},
	["cls.mage.muse.w37.shelf.033"] = {
		"I had plans to do nothing. They fell through.",
		"Busy? No. Please don't spread it around.",
	},
	["cls.mage.muse.w37.shelf.034"] = {
		"Boots off, letter sent, kettle on. For a quarter of an hour there isn't a question I want answered.",
		"Contentment makes very little noise. I've mistaken it for boredom, and got up, and left.",
		"Enough, for now. What an odd word, enough.",
	},
	["cls.mage.muse.w37.shelf.035"] = {
		"Some people take up no room while they're there, and the whole house once they've gone.",
		"I'd saved a funny story for somebody, and then I remembered. The story is still with me.",
	},
	["cls.mage.muse.w37.shelf.036"] = {
		"turns as if to share a joke with somebody, and puts the joke away.",
		"smiles over something long finished, and smooths one cuff until the smile has passed.",
	},
	["cls.mage.muse.w37.shelf.037"] = {
		"stays quiet for a while, hands loose and open, with nothing in them and nothing wanted.",
		"closes both eyes, and the thin line that thinking leaves on the brow smooths itself out.",
	},
	["cls.mage.muse.w37.sleeve.001"] = {
		"lets go of a button, and it hangs where it was for a moment before it remembers to fall.",
		"shakes out a sleeve, and all the creases leave it at once, like people dismissed.",
	},
	["cls.mage.muse.w37.sleeve.002"] = {
		"rests two fingers on a cuff, and every loose thread on it turns to point the same way.",
		"strokes one sleeve flat, and the nap of the cloth goes on moving after the hand has stopped.",
	},
	["cls.mage.muse.w37.sleeve.003"] = {
		"says one word very low, and both sleeves fill slowly, as if somebody had leaned into them.",
		"flicks a cuff, and the sound of it arrives a little later than it should.",
	},
	["cls.mage.muse.w37.sleeve.004"] = {
		"A pocket is an experiment nobody is minding. Put in string and a crust, wait a month, take out something new.",
		"At the bottom of every pocket there's a fine dark powder. I've tasted it. Don't.",
		"Pockets have layers. The lint on top is recent.",
	},
	["cls.mage.muse.w37.sleeve.005"] = {
		"turns a pocket inside out, examines the fluff in the seam, and sorts it by color.",
		"goes into a pocket for one thing, comes out with two others, and puts them both back.",
		"pats four pockets in order, then the first one, in case it has changed its mind.",
	},
	["cls.mage.muse.w37.sleeve.006"] = {
		"Wrong buttonhole at the start, and every one after it is perfectly reasonable. I've seen whole careers like that.",
		"One button off. The rest followed it faithfully.",
		"I button from the bottom up. If there's an error, I like it to surface near my face.",
	},
	["cls.mage.muse.w37.sleeve.007"] = {
		"finds one button in the wrong hole, undoes the whole row, and repeats the mistake from the other end.",
		"turns a loose button a little way, then back, to learn how much longer it has.",
	},
	["cls.mage.muse.w37.sleeve.008"] = {
		"I never trust a mage in a new hat. Something happened to the old one.",
		"Ask a mage about the previous hat. Then sit down, because it takes a while.",
		"The hat is so they'll look at the hat.",
	},
	["cls.mage.muse.w37.sleeve.009"] = {
		"The left cuff is for sums. The right one is for wiping out the left.",
		"Never wash a mage's cuffs without asking. There may be an answer on them.",
		"Spotless cuffs? Then nothing got worked out.",
	},
	["cls.mage.muse.w37.sleeve.010"] = {
		"turns back a cuff, reads something written very small on the inside, and covers it up.",
		"checks the inside of one cuff, then of the other, and seems to find they disagree.",
	},
	["cls.mage.muse.w37.sleeve.011"] = {
		"Cloth remembers a fold. You press it flat and there it is, thin as a scar. I wonder what my hands have kept.",
		"Leave a sleeve folded for a month and it'll look for that fold forever. I think of it when I repeat certain words too often.",
	},
	["cls.mage.muse.w37.sleeve.012"] = {
		"smooths a crease in {g:his|her} sleeve; it comes back, and this time is allowed to stay.",
		"follows an old fold to where it fades.",
	},
	["cls.mage.muse.w37.sleeve.013"] = {
		"Cheap cloth, clean collar. People forgive a great deal below the chin.",
		"I'll face anything at all, as long as my collar is straight.",
		"Wait. Collar. There.",
	},
	["cls.mage.muse.w37.sleeve.014"] = {
		"looks for {g:his|her} reflection in a polished button, finds room for one eye only, and approves of the eye.",
		"turns a hand this way and that, admiring the nails as if somebody else had done them.",
	},
	["cls.mage.muse.w37.sleeve.015"] = {
		"Some mages tie a ribbon inside the sleeve, where nobody sees it. It has no use at all. I think they need one thing about them to be only pretty.",
		"A ribbon inside a cuff does nothing. I've thought it through from every side: nothing. And still I understand whoever wears one.",
	},
	["cls.mage.muse.w37.sleeve.016"] = {
		"I sewed this elbow myself. That's why the arm no longer bends.",
		"My stitches hold like a promise at a fair.",
		"I prefer to call that patch a second opinion.",
	},
	["cls.mage.muse.w37.sleeve.017"] = {
		"Small stitches, all of one length, and the tear closes as if it had been persuaded. I know no word that does it half as well.",
		"There may be a word that mends cloth whole. I prefer the needle. It leaves a line, and I like to see where the tear was.",
	},
	["cls.mage.muse.w37.sleeve.018"] = {
		"tugs at a mended seam, waits for it to give way, and tugs harder when it doesn't.",
		"finds a crooked stitch, and looks elsewhere.",
	},
	["cls.mage.muse.w37.sleeve.019"] = {
		"measures one sleeve against the other, pulls at the shorter, and now has a new shorter one.",
		"tugs one cuff down; the other climbs.",
		"pulls both sleeves level and keeps very still, to make it last.",
	},
	["cls.mage.muse.w37.sleeve.020"] = {
		"runs a finger around the inside of {g:his|her} collar, as though someone had tightened it for a joke.",
		"shrugs until the cloth sits right.",
	},
	["cls.mage.muse.w37.sleeve.021"] = {
		"pulls a loose thread a little too far.",
		"winds a loose thread around the nearest button, where it can do some good.",
	},
	["cls.mage.muse.w37.sleeve.022"] = {
		"Tell a tailor you need room in the shoulders and he asks what you lift. Nothing, I say. I just throw my arms up a lot.",
		"A little short in the sleeve, I tell every tailor. I like to see what I'm doing.",
	},
	["cls.mage.muse.w37.sleeve.023"] = {
		"The left heel wears down before the right one. So I lean. Toward what, I'd like to know.",
		"My left boot is older than my right by a good many miles, and they were bought as a pair.",
		"One heel is thinner. I must be turning somewhere.",
	},
	["cls.mage.muse.w37.sleeve.024"] = {
		"With Slow Fall the sleeves arrive last. They float up past my ears and follow me down in no hurry at all.",
		"Hold the hem. Slow Fall does the rest.",
	},
	["cls.mage.muse.w37.spoon.001"] = {
		"I could have onions brown in the time it takes to say onion. I give them an hour. They come out sweeter, and so do I.",
		"Low flame, heavy pan, nowhere to be. The onions and I keep each other company for an hour.",
		"Slow cooking is heat with good manners.",
	},
	["cls.mage.muse.w37.spoon.002"] = {
		"A sauce knows when it's being hurried. It splits out of spite.",
		"People watch me cook and wait for the trick. The trick is stirring.",
		"No, I won't speed it up. Stews take offense.",
	},
	["cls.mage.muse.w37.spoon.003"] = {
		"I weigh the flour twice, level every spoonful, follow the recipe like law. The cake still comes out shaped like a hat.",
		"Same flour, same eggs, same oven, different cake. I'd like that explained to me in writing.",
		"Butter the size of a walnut. Which walnut?",
	},
	["cls.mage.muse.w37.spoon.004"] = {
		"Season to taste, says the recipe. Whose taste?",
		"Add salt, it says, and don't overdo it. That isn't a recipe. That's a warning.",
		"Cook until done, says the recipe. I could have written that.",
	},
	["cls.mage.muse.w37.spoon.005"] = {
		"stirs the air with two fingers, tastes it, and adds salt that isn't there.",
		"recites a recipe from memory, stops at the eggs, and plainly does not know how many.",
		"murmurs flour, butter, sugar, and then, with some tenderness, butter a second time.",
	},
	["cls.mage.muse.w37.spoon.006"] = {
		"Beans take eight days to show. I've thought of pushing them along. I'd rather have one thing in my life I don't push.",
		"The hard part of a garden is the week when the ground looks empty and you have to leave it alone.",
	},
	["cls.mage.muse.w37.spoon.007"] = {
		"I dug up the radish to see how it was getting on. It had been getting on fine.",
		"Radishes hate being checked on. I checked.",
	},
	["cls.mage.muse.w37.spoon.008"] = {
		"holds two fingers a sprout's height apart, moves them a hair wider, and seems encouraged.",
		"mutters a row of planting dates, crosses two of them, and blames the beans.",
	},
	["cls.mage.muse.w37.spoon.009"] = {
		"I have the total before the seller has found the chalk. I wait. It's not my stall.",
		"Give me two coppers too many in change and I'll walk back across the whole market to spoil my own bargain.",
		"Apples, leeks, a candle: twenty-three. Habit.",
	},
	["cls.mage.muse.w37.spoon.010"] = {
		"I'm terrible at haggling. I get curious and start helping the other side.",
		"Eleven for three? Then twenty-two for six. No discount? Then why did I say six?",
		"Fine, full price. But show me the sum.",
	},
	["cls.mage.muse.w37.spoon.011"] = {
		"mutters a price, halves it, adds a copper.",
		"follows a sum with {g:his|her} lips, reaches the end, and goes back to argue with the middle.",
	},
	["cls.mage.muse.w37.spoon.012"] = {
		"I don't cheat at cards. I count. It's like cheating, only more work.",
		"Look up my sleeves all you like. I was counting.",
		"Nobody ever deals me a second game.",
	},
	["cls.mage.muse.w37.spoon.013"] = {
		"Dice have no memory. I do, and that's why I lose to people who don't.",
		"Three sixes running and the whole table looks at my hands. I look at them too. Innocent, both of them.",
		"Loaded dice? No. Merely unkind.",
	},
	["cls.mage.muse.w37.spoon.014"] = {
		"shakes an empty fist by one ear, throws nothing, and leans in to read the score.",
		"rolls two dice that are not there and, to judge by {g:his|her} face, loses.",
	},
	["cls.mage.muse.w37.spoon.015"] = {
		"I think eight moves ahead. The old man across the board thinks of one, the right one, and then asks if I'd like a rematch.",
		"Every village has someone who can't write and can't be beaten at checkers. I always find that person. I always sit down.",
		"Losing a board game to a miller does more for my manners than winning ever did.",
	},
	["cls.mage.muse.w37.spoon.016"] = {
		"There's an hour, late in a long game, when nobody talks and nobody wants to win yet. If I could keep one hour, I'd keep that.",
		"A game left half played ties two people together. I'm never in a hurry to finish one.",
	},
	["cls.mage.muse.w37.spoon.017"] = {
		"moves one invisible piece across an invisible board, lifts the hand, and at once regrets it.",
		"fans out some cards that nobody else can see, and works hard at not looking pleased with them.",
	},
	["cls.mage.muse.w37.spoon.018"] = {
		"I know exactly where the note is. I could point to it.",
		"I sing what's written. The trouble is who's reading.",
		"Too high? Too low? I'll meet it halfway.",
	},
	["cls.mage.muse.w37.spoon.019"] = {
		"tries a low note, finds it occupied, and settles for the one next door.",
		"sings four quiet words, all on one note.",
	},
	["cls.mage.muse.w37.spoon.020"] = {
		"I sing badly, and only where no one can hear. It's the one thing I do without wanting to get better at it.",
		"Let one thing in me stay unpracticed. The singing will do.",
	},
	["cls.mage.muse.w37.spoon.021"] = {
		"Good day, the small loaf, how's the knee. I rehearse it all the way to the baker's, and then ask after the loaf's knee.",
		"Someone remarks that the roads are bad. I must not explain why. I must say: aren't they just.",
		"How are you: a question with a short answer.",
	},
	["cls.mage.muse.w37.spoon.022"] = {
		"Ask people about their stairs. Everyone has one that creaks, and an opinion about it.",
		"Bad roads, dear bread, whose roof leaks. Learn those three and you can sit down anywhere.",
	},
	["cls.mage.muse.w37.spoon.023"] = {
		"nods along to a story nobody is telling, and laughs politely in what is probably the right place.",
		"tries out a remark about turnips, finds it too controversial, and withdraws it.",
		"says 'is that so?' to thin air, with real warmth.",
	},
	["cls.mage.muse.w37.spoon.024"] = {
		"People who are good at small talk are doing a kindness and making it look like nothing. I study them more closely than I let on.",
		"Have you eaten? people ask, and want nothing by it. I know harder questions. I don't know many better ones.",
	},
	["cls.mage.muse.w37.spoon.025"] = {
		"Line, hook, bait, depth: all correct. It's the water that disagrees.",
		"Never caught a thing. I frown at the water.",
		"There are quicker ways for someone like me to get a fish. None of them is fishing.",
	},
	["cls.mage.muse.w37.spoon.026"] = {
		"Fishing is the only kind of waiting that never asks what you're waiting for.",
		"Two hours watching a float that doesn't move, and my head comes back washed and folded.",
		"A still float, and for once a still head.",
	},
	["cls.mage.muse.w37.spoon.027"] = {
		"One honey cake. Then one more, to check the first wasn't a fluke.",
		"Power, I can resist. Candied plums are another matter.",
		"I do my best thinking near sugar.",
	},
	["cls.mage.muse.w37.spoon.028"] = {
		"licks one fingertip, finds a trace of sugar there, and checks the rest.",
		"pats a pocket for something sweet, finds only crumbs, and eats the crumbs.",
	},
	["cls.mage.muse.w37.spoon.029"] = {
		"Vinegar, salt, a clean jar, and a month of leaving it alone. It's the last ingredient I always get wrong.",
		"My pickles are always opened too soon. By me. To see.",
	},
	["cls.mage.muse.w37.spoon.030"] = {
		"A jar with a date on the lid is a letter to whoever opens the cupboard in the cold months.",
		"Plums, and a year, in somebody's careful hand. I've seen grand inscriptions that moved me less than that label.",
	},
	["cls.mage.muse.w37.spoon.031"] = {
		"Cheeses have the best names of anything. Whoever thinks them up should be given the stars to do next.",
		"I choose cheese by name. Results vary.",
		"One soft, one blue, and one named after a village that denies it.",
	},
	["cls.mage.muse.w37.spoon.032"] = {
		"I wash my own bowl, by hand, with a rag. It starts with leaving that to a spell, and ends with not noticing the bowl.",
		"Hot water, a rag, one bowl. It keeps me the right size.",
	},
	["cls.mage.muse.w37.spoon.033"] = {
		"Yes, there's probably a spell for drying plates. There's also a towel.",
		"You wash, I dry. By hand. Plates I do the long way.",
	},
	["cls.mage.muse.w37.spoon.034"] = {
		"Folding sheets, sweeping a step, splitting kindling: work that ends, stays ended, and lets itself be looked at.",
		"Give me a floor and a broom. I start in the far corner, and a better person comes out at the door.",
		"Shelling peas: a whole trade with no errors.",
	},
	["cls.mage.muse.w37.spoon.035"] = {
		"folds a corner of cloth into quarters, then eighths, and presses the last crease flat with a thumbnail.",
		"picks some lint off one sleeve, rolls it into a perfect ball, and is slow to let it go.",
		"shines one button with a cuff, compares it with its neighbor, and starts on the neighbor.",
	},
	["cls.mage.muse.w37.spoon.036"] = {
		"Water just off the boil, count to forty, then pour. The rest of what people say about tea is gossip.",
		"Milk first? I'd like to hear the reasoning.",
		"Weak tea is only a rumor.",
	},
	["cls.mage.muse.w37.spoon.037"] = {
		"Two cups are no more trouble than one. Sometimes I still take down two, and put one back.",
		"There's a tea I don't drink, and I always know where to buy it.",
	},
	["cls.mage.muse.w37.spoon.038"] = {
		"I never remember birthdays. I remember having forgotten them, with the exact date.",
		"With this many people in the world, it's always somebody's birthday. Congratulations.",
		"Whose birthday? Already?",
	},
	["cls.mage.muse.w37.spoon.039"] = {
		"Candles on a cake: one small fire for every year, and then they ask you, of all people, to put them out.",
		"On a birthday I set an hour aside and think of the person properly, from the beginning. It's a good present. They never know they got it.",
	},
	["cls.mage.muse.w37.spoon.040"] = {
		"I give what I'd like to be given. So far nobody else has wanted a very accurate hourglass.",
		"A present you have to explain is two presents, and the second one is a talk.",
		"They said: lovely. Which way up is it?",
	},
	["cls.mage.muse.w37.stare.001"] = {
		"Children don't watch my hands. They watch my pockets. Somebody has told them it all comes out of the pockets.",
		"Five children in a row, all staring at my left pocket. What has that pocket been promising them?",
	},
	["cls.mage.muse.w37.stare.002"] = {
		"A child sees a light above a palm and doesn't wonder how. I'd give a month of study to see it that way for one minute.",
		"They look at the light. I look at the four things holding it up. I think they've got the better seat.",
	},
	["cls.mage.muse.w37.stare.003"] = {
		"shows an empty hand, front and back, as one does for children, and leaves a pause the size of a gasp.",
		"bows to an imaginary front row, then bends a little lower for whoever couldn't find a seat.",
	},
	["cls.mage.muse.w37.stare.004"] = {
		"I held a light the size of a pea, perfectly round, perfectly steady. They clapped for the man juggling turnips.",
		"Steady is hard and loud is easy. Crowds have it backward, and crowds hold the coins.",
		"No smoke, no bang, nothing on the floor. What a dull show mastery makes.",
	},
	["cls.mage.muse.w37.stare.005"] = {
		"finishes a small flourish, allows a reasonable time for applause, and lowers the hand.",
		"takes a bow nobody asked for, and a shorter one by way of encore.",
		"blows a modest kiss to the balcony.",
	},
	["cls.mage.muse.w37.stare.006"] = {
		"Beside the water barrel, or beside the back door? You can tell what an innkeeper has heard about mages by where he puts the chair.",
		"I ask for a quiet table, and the three tables around it go quiet too.",
		"Mages get the seat by the bucket. Always.",
	},
	["cls.mage.muse.w37.stare.007"] = {
		"Some set the plate down at the end of a straight arm. Some lean over and ask if it's hot enough. I remember the second kind by name.",
		"She reached across me to wipe up a spill, as she'd have done with anybody. I carried that with me for miles.",
	},
	["cls.mage.muse.w37.stare.008"] = {
		"Guards go through my bag with great care, give it back, and let my two hands walk straight in.",
		"Every gate has a rule for swords. For me there's only a long look, and then a longer one.",
		"Guards never search the fingers.",
	},
	["cls.mage.muse.w37.stare.009"] = {
		"practices a smile for nervous villages: fewer teeth, then fewer still.",
		"lowers {g:his|her} voice by about a third, down to the size used with frightened people, and tries a word in it.",
	},
	["cls.mage.muse.w37.stare.010"] = {
		"chews an imaginary morsel under imaginary stares, very plainly, to show there's no trick to it.",
		"chews like a perfectly normal person.",
	},
	["cls.mage.muse.w37.stare.011"] = {
		"When I sit down near soldiers the song stops. It starts up after a while, lower, with one verse left out.",
		"Soldiers go quiet around me the way a street does for a cart loaded with lamp oil.",
		"Soldiers skip a verse for me. I know which.",
	},
	["cls.mage.muse.w37.stare.012"] = {
		"An old soldier looked at my hands, then at his own burned one, and wished me good day. I've seldom been forgiven so completely.",
		"Some of them have stood too near a spell, in some war or other. They never say so. They only check where the door is.",
		"He moved over to make room. His cheek was all scar. I sat.",
	},
	["cls.mage.muse.w37.stare.013"] = {
		"Go on with the joke about mages. I know a better ending.",
		"I've heard that one. The version with the bucket is funnier.",
		"Don't stop laughing on my account.",
	},
	["cls.mage.muse.w37.stare.014"] = {
		"I lit every candle in the house at once. 'And who's paying for those?' said the old woman.",
		"She sat through the entire spell, knitting, and then told me I was standing on the wool.",
		"'Very nice. Can it peel?'",
	},
	["cls.mage.muse.w37.stare.015"] = {
		"That old woman has seen two floods, a war, and a son marry badly. I'm not going to be what startles her. There's great rest in that.",
		"She gave me beans to shell and asked me nothing. For a bowl and a half I was nobody in particular.",
	},
	["cls.mage.muse.w37.stare.016"] = {
		"Your well ran dry in spring. I came in autumn. I do see how that looks bad for me.",
		"It's dry because the one uphill is deeper. I can draw you the slope. No? Very well, it was me.",
		"I have never even met your well.",
	},
	["cls.mage.muse.w37.stare.017"] = {
		"A roof leaks, a wheel breaks, and they work out which day I passed through. By that reckoning it's the postman. He passes every week.",
		"Blame me for the cracked bell, if it helps. But do check who was ringing it.",
		"The hail was me too, I hear.",
	},
	["cls.mage.muse.w37.stare.018"] = {
		"They had to be angry at something, and a dry year has no face. Mine was to hand.",
		"It's easier to forgive a mage than a drought. So I let them begin with me.",
		"The drought had no face. I did.",
	},
	["cls.mage.muse.w37.stare.019"] = {
		"He told the girl he was a mage. She asked him to boil her an egg. It was a short courtship.",
		"If you must pretend to be a mage to please someone, pick someone who has never met one.",
	},
	["cls.mage.muse.w37.stare.020"] = {
		"I said I was in heating. Kettles, mostly. It all went beautifully until somebody brought up a kettle.",
		"When do you tell them? Before the first walk it's boasting. After the third it's a confession.",
		"Say 'I'm a mage' and watch which way the chair moves.",
	},
	["cls.mage.muse.w37.stare.021"] = {
		"Somebody takes your hand, and then learns what you do with it. What comes next lasts about a second, and I always look elsewhere while it does.",
		"Let them know, and let them not let go. I wouldn't ask for anything more.",
	},
	["cls.mage.muse.w37.stare.022"] = {
		"A warrior stands where the trouble will arrive, on purpose. I've done that sum several ways. It only comes out if you count the people behind him.",
		"I reckon how far off I can stay. The one in iron reckons how many will fit behind that back.",
	},
	["cls.mage.muse.w37.stare.023"] = {
		"Forty paces, says the hunter, barely looking. I walk it. Forty. I walk it a second time, out of spite.",
		"A hunter guesses, and I calculate. Same number, except his is already in the target.",
		"How do hunters do it, with no sums?",
	},
	["cls.mage.muse.w37.stare.024"] = {
		"A druid told me, gently, that she didn't like what I do. Then she shared her apples. I've had friends share less.",
		"To a druid I'm someone who boils a stream to see how long it takes. I'd like to be able to say that's unfair.",
	},
	["cls.mage.muse.w37.stare.025"] = {
		"Ask a warlock what it costs and you get a figure. Ask me and I change the subject. That has begun to bother me.",
		"People keep mages and warlocks in one drawer. I object at some length. Then I go and check the drawer.",
	},
	["cls.mage.muse.w37.stare.026"] = {
		"A smith called my heat 'clean.' I've been unbearable ever since.",
		"Smiths ask the right things: how hot, how even, and who's paying for the coal.",
		"What color do I bring iron to? Straw. And the smith moved over on the bench.",
	},
	["cls.mage.muse.w37.stare.027"] = {
		"The man at the fair pulls nine scarves out of one ear. There isn't a drop of magic in it, and I can't see how it's done. I went back three times.",
		"No magic at all, I'd swear to it. Then where did the egg go?",
		"The juggler winked. He knows I don't know.",
	},
	["cls.mage.muse.w37.stare.028"] = {
		"A hedge-wizard with three charms and a bad cough looks after a whole valley's doors and cradles. They love him there. I was the one who bowed.",
		"He has three spells and knows everybody's name. I have more spells.",
		"Three charms, and a valley that knows his cough.",
	},
	["cls.mage.muse.w37.stare.029"] = {
		"makes an imaginary coin vanish the fairground way, all fingers and no magic, and looks prouder of it than of any spell.",
		"tries a showman's patter, 'ladies and gentlemen' included, at the volume of a confession.",
	},
	["cls.mage.muse.w37.stare.030"] = {
		"They laugh at my jokes a moment early. So now and then I tell one that has no ending. If they laugh at that, they're afraid.",
		"Laughter that comes before the joke is over isn't about the joke.",
	},
	["cls.mage.muse.w37.stare.031"] = {
		"'What power,' he said, with one hand closed on his little girl's collar. I thanked him and took the long way round.",
		"'Wonderful,' they say, and their backs are flat against the wall.",
	},
	["cls.mage.muse.w37.stare.032"] = {
		"A blind man asked to hold his hand near the flame, to see it. He stood there a good while. I don't think it has ever been looked at better.",
		"A blind man asked how far out the flame went. I guided his hand to the edge of the warmth. 'There,' he said.",
	},
	["cls.mage.muse.w37.stare.033"] = {
		"Nineteen step back and one leans in. I ought to worry about that one. I always hope he'll stay for questions.",
		"A crowd makes a ring around me as neat as a compass would. And there's always one nose on the wrong side of it.",
	},
	["cls.mage.muse.w37.stare.034"] = {
		"Nine ships, I'm supposed to have sunk. I'd like a word with whoever did the counting.",
		"Speak up, please. I'm in this story and I can't hear how I die.",
		"In the rumors I'm taller, I believe.",
	},
	["cls.mage.muse.w37.stare.035"] = {
		"cups one ear, hears or imagines the word 'mage', and strikes a pose to go with it.",
		"mouths a rumor along with whoever may be telling it, and winces at the number.",
	},
	["cls.mage.muse.w37.stare.036"] = {
		"What do I owe to people who are afraid of me? Slow hands. The truth about how far it reaches. And a way out that I'm not standing in.",
		"They owe me no courage. I owe them a warning before every gesture, however small.",
	},
	["cls.mage.muse.w37.stare.037"] = {
		"Fear in a hard face doesn't trouble me. It's the kind faces. They're ashamed of it, and they bring me a chair.",
		"She was afraid of me, and she filled my bowl to the brim. I never know what to do about that, except finish the bowl.",
		"Kind people apologize for flinching. I wish they wouldn't.",
	},
	["cls.mage.muse.w37.stare.038"] = {
		"keeps both hands low and open, in plain sight, the way gentle people do around the frightened.",
		"folds {g:his|her} hands, left over right, and leaves them where anybody could see them.",
	},
	["cls.mage.muse.w37.stare.039"] = {
		"You can see them decide. The hand starts out, slows down halfway, and then arrives, a little too firm. I like those best. They've paid for them.",
		"A handshake from somebody who's heard nothing about me is pleasant. From somebody who's heard it all, it's a gift.",
	},
	["cls.mage.muse.w37.stare.040"] = {
		"rubs {g:his|her} right palm down to an ordinary temperature, as a courtesy to the next handshake.",
		"offers the empty air a hand, finds it too sudden, and offers it once more, slower.",
	},
	["cls.mage.muse.w37.stare.041"] = {
		"At a full table there's a gap on my left, about as wide as whatever they've heard.",
		"They pass the bread around me with great courtesy. I'd trade the courtesy for an elbow in the ribs.",
	},
	["cls.mage.muse.w37.stare.042"] = {
		"They thanked the mayor, the carpenter and the weather. I was the weather.",
		"My name in their story is 'and then it stopped.'",
		"No statue, then? Good.",
	},
	["cls.mage.muse.w37.stare.043"] = {
		"puts on a mysterious face, keeps it up for as long as is comfortable, and scratches it.",
		"gazes into the distance the way people expect of a mage, then checks whether the distance has noticed.",
	},
	["cls.mage.muse.w37.stare.044"] = {
		"narrows {g:his|her} eyes and estimates somebody who isn't there: weight, temper, likely objections.",
		"does a short sum. It concerns a person.",
	},
	["cls.mage.muse.w37.stare.045"] = {
		"meets an anxious look, or the memory of one, and is the first to lower {g:his|her} eyes.",
		"softens {g:his|her} face by degrees, as one turns down a lamp for someone resting.",
	},
	["cls.mage.muse.w37.stare.046"] = {
		"shortens each gesture a little, and leaves the last one out altogether, for the sake of whoever may be watching.",
		"stands slightly to one side, leaving room for someone who hasn't yet decided to come near.",
	},
	["cls.mage.muse.w37.stare.047"] = {
		"looks at {g:his|her} own hands from a little way off, as a stranger might, and turns them palm up.",
		"takes one slow step back from {g:his|her} own shadow, as people do from {g:him|her}, and seems to see the sense in it.",
	},
	["cls.mage.muse.w37.stare.048"] = {
		"puts both hands away in the sleeves, as one leaves a blade by the door before going in to supper.",
		"begins a gesture, seems to remember how gestures look from outside, and lets it end in smoothing a cuff.",
	},
	["cls.mage.muse.w37.stride.001"] = {
		"On foot I find out what lies between two names on a map: a woman selling eggs, a wall built twice, a smell of tar.",
		"No spell ever stopped for a ripe plum.",
		"Slow roads keep the small things: a gate painted on one side only, initials cut under a handrail.",
	},
	["cls.mage.muse.w37.stride.002"] = {
		"Two thousand and some steps to a mile. The 'some' is where I stop and look at things.",
		"Uphill, my stride loses a hand's width. Beside a talkative person, two.",
		"I count steps. The use is in the counting.",
	},
	["cls.mage.muse.w37.stride.003"] = {
		"Mages walk too. It's a very ancient trick.",
		"You thought I'd float. Everyone does.",
	},
	["cls.mage.muse.w37.stride.004"] = {
		"moves {g:his|her} lips over a number, then over the next one.",
		"taps one heel softly, four and four, keeping the count of a road that is somewhere else.",
		"measures three paces with {g:his|her} eyes and adds a fourth, for safety.",
	},
	["cls.mage.muse.w37.stride.005"] = {
		"The map's title fills a whole corner, with ribbons. Under the ribbons is where I'm trying to go.",
		"Every map has a crease, and the pass I need is always in the crease.",
		"Three mapmakers, four opinions on north.",
	},
	["cls.mage.muse.w37.stride.006"] = {
		"There are villages on the map that are only chimneys now. The ink is still very neat.",
		"Maps tell the truth about the day they were drawn. Of the days after, they say nothing.",
		"No one goes back to erase a village. So it stays there, with its little tower, and people set out for it.",
	},
	["cls.mage.muse.w37.stride.007"] = {
		"Where was the mapmaker born? Biggest dot.",
		"Some towns are drawn small. That's where the mapmaker got the bad oysters.",
	},
	["cls.mage.muse.w37.stride.008"] = {
		"One inch to ten miles, says the scale. Then my finger is a day's walk wide.",
		"A single dot of ink, at that scale, would bury four farms and a mill. I try not to set my thumb down carelessly.",
	},
	["cls.mage.muse.w37.stride.009"] = {
		"holds a thumb out at arm's length, shuts one eye, then the other, and watches the thumb jump sideways.",
		"measures something far off between finger and thumb, then brings the gap up close without letting it shrink.",
	},
	["cls.mage.muse.w37.stride.010"] = {
		"'Past the hill.' Which? 'Well, the hill.'",
		"In the country there are three distances: near, a fair step, and take a coat.",
		"A shepherd's mile is one mile, plus whatever the shepherd forgot to mention.",
	},
	["cls.mage.muse.w37.stride.011"] = {
		"'You can't miss it' adds about an hour.",
		"The most exact directions always begin with a tree that fell down.",
	},
	["cls.mage.muse.w37.stride.012"] = {
		"Ask a carrier how far, and you get it in loads. Ask a mother, and it's how many times the little one must be carried. I've stopped converting.",
		"Drovers count a road in watering places. It's a better unit than mine: it tells you what you need to know.",
		"'As far as the midwife's', says a woman, and everyone around her nods. No instrument reads that fine.",
	},
	["cls.mage.muse.w37.stride.013"] = {
		"Milestones are strangers who tell me the exact truth and want nothing for it.",
		"When the number has worn off, a milestone still does half its work: it says that somebody counted.",
		"I touch milestones in passing. One hand, no ceremony. I couldn't defend it in a debate.",
	},
	["cls.mage.muse.w37.stride.014"] = {
		"Never argue with a milestone. Measure it.",
		"Put one milestone in the wrong spot and it lies to everybody, politely, for as long as stone lasts.",
	},
	["cls.mage.muse.w37.stride.015"] = {
		"However you travel, the bag arrives weighing the same. I've checked, hoping.",
		"Take out a third. No, the other third.",
	},
	["cls.mage.muse.w37.stride.016"] = {
		"A needle, a dry shirt, a question. Enough.",
		"I weigh a thing by how sorry I'd be to have it at the top of a long climb.",
		"Upstairs, the bag is light. It starts to speak its mind around the third step down.",
	},
	["cls.mage.muse.w37.stride.017"] = {
		"pats the belt, the pouch, the pocket, always in that order.",
		"resettles whatever hangs at {g:his|her} belt until both sides weigh the same.",
		"lifts one shoulder, then the other, and compares them as a grocer compares two sacks.",
	},
	["cls.mage.muse.w37.stride.018"] = {
		"When people have had to leave in a hurry, I notice what they took: one good plate, a stopped clock, a jar of buttons.",
		"A key is the last thing anyone puts down. Even with the house gone. Even with the town gone off the map.",
	},
	["cls.mage.muse.w37.stride.019"] = {
		"Lost? Never. This is a methodical detour.",
		"I'm not lost. I'm gathering evidence.",
		"I know precisely where I am. It's the names around me that are wrong.",
	},
	["cls.mage.muse.w37.stride.020"] = {
		"Same tree, three times? It's a survey now.",
		"When you've no idea where you're going, walk briskly. People make way, and some of them follow.",
		"Never ask directions of the first person. Ask the second, and look let down by the first.",
	},
	["cls.mage.muse.w37.stride.021"] = {
		"points left with great confidence, looks right, and lets the hand drift over to agree.",
		"looks left, looks right, and chooses an expression before choosing a way.",
		"makes one slow full turn, like a compass needle that would rather not say.",
	},
	["cls.mage.muse.w37.stride.022"] = {
		"Being lost is the only time I look at everything. Once I know the way, half of it goes dark.",
		"I'm never so courteous to a road as when I don't know where it goes.",
	},
	["cls.mage.muse.w37.stride.023"] = {
		"Ferry crews are wary of mages. The magic doesn't trouble them. They're afraid I'll arrive without paying.",
		"A ferryman coils his rope the same way every crossing. I've been watching for a mistake. There isn't one.",
		"Ask a ferryman how long it takes and he looks at the water. He's passing on the question.",
	},
	["cls.mage.muse.w37.stride.024"] = {
		"On ferries, no one asks me to go faster.",
		"Aboard a ferry there's nothing to do but arrive. I recommend it.",
	},
	["cls.mage.muse.w37.stride.025"] = {
		"sways a little from the ankles, out of time with everything around {g:him|her}.",
		"sets {g:his|her} feet half a step wider, as deckhands do just before the bump of the landing stage.",
	},
	["cls.mage.muse.w37.stride.026"] = {
		"I always stop in the middle of a bridge. That spot belongs to neither bank, and no one asks it to choose.",
		"A bridge is an argument between weight and stubbornness, and stubbornness is ahead by a hand's width.",
		"How far across? A bridge answers in planks.",
	},
	["cls.mage.muse.w37.stride.027"] = {
		"Whoever builds a bridge does slowly, and for everyone, what I do quickly, and for a few.",
		"A good bridge outlives the one who promised it.",
	},
	["cls.mage.muse.w37.stride.028"] = {
		"Overtake your own letter, and you must sit there while they read aloud what you've just told them.",
		"'I'll be with you soon', says the letter, and I'm the one handing it over.",
	},
	["cls.mage.muse.w37.stride.029"] = {
		"A letter takes so long on the road that the person you read is always a slightly earlier one.",
		"Some letters arrive after the hand that wrote them is gone. They still say 'see you soon'.",
		"What does one do with a letter that comes too late? Read it standing, I think. Then sit down.",
	},
	["cls.mage.muse.w37.stride.030"] = {
		"Save an hour on the road, and you spend it on a bench, wondering what was on the road.",
		"All the hours I've ever saved, laid end to end, would make one good slow walk.",
		"Whoever comes first gets to see a room before it has tidied its face.",
	},
	["cls.mage.muse.w37.stride.031"] = {
		"puts on the look of a person who has only just arrived, and certainly not an hour ago.",
		"rocks from heel to toe with the patience of a first guest.",
	},
	["cls.mage.muse.w37.stride.032"] = {
		"I get homesick, and when I ask for where, I get no answer. A direction, sometimes. Never a name.",
		"There are lit windows, seen in passing, that make me miss a room I've never set foot in.",
		"I miss a place. It isn't any I know.",
	},
	["cls.mage.muse.w37.stride.033"] = {
		"turns {g:his|her} face a few degrees, stops, and stays that way, like a needle that has found something.",
		"begins to point somewhere, and the hand comes down without having chosen.",
		"looks past everything close by, as people look toward the opposite shore.",
	},
	["cls.mage.muse.w37.stride.034"] = {
		"holds both hands apart to show how far, studies them, and moves them a good deal closer together.",
		"repeats a set of directions in an undertone and gets stuck at the same turning each time.",
		"murmurs 'just past the hill' like the name of somebody who owes {g:him|her} money.",
	},
	["cls.mage.muse.w37.stride.035"] = {
		"says the name of some village with great care, syllable by syllable, and adds nothing to it.",
		"starts to trace a route across one sleeve and smooths the cloth flat before the end of it.",
		"lists four stops of a journey in order, softly, and leaves out the fifth.",
	},
	["cls.mage.muse.w37.stride.036"] = {
		"takes one step longer than it needs to be, as over a missing plank.",
		"sets a foot down slowly, tests it for give, and only then trusts it with the rest.",
	},
	["cls.mage.muse.w37.tower.001"] = {
		"The grass grows right up to the edge of Dalaran's old dome, I'm told, and stops in one clean line. Nobody has told it the dome is open.",
		"Travelers still lower their voices when they pass Dalaran. The dome has opened, and the habit has outlived it.",
		"The farmers out by Dalaran still plow wide of the old dome's edge, the way others plow around a boulder. I find that oddly restful.",
	},
	["cls.mage.muse.w37.tower.002"] = {
		"What did Dalaran do for deliveries, all those years? Somebody under that dome must have run out of candles.",
		"Years shut in with nobody but experts. Imagine the arguments about the drains.",
		"Mages mend Dalaran's roofs? Then they leak.",
	},
	["cls.mage.muse.w37.tower.003"] = {
		"says Dalaran softly, as if at a sickbed.",
		"goes quiet after the word Dalaran, and lets some time pass before using another.",
	},
	["cls.mage.muse.w37.tower.004"] = {
		"Put six mages on a council and the first vote is on how to count votes.",
		"The Kirin Tor have reached a decision, I hear. The question was asked by somebody's grandfather.",
		"Ask a council of mages for a yes. You'll get it in three volumes.",
	},
	["cls.mage.muse.w37.tower.005"] = {
		"A council of mages is slow because each of them knows what one quick mage can do. I grumble about it, and I'd sit there and be slow too.",
		"Delay is the kindest thing a council ever built. Plenty of valleys are still valleys because someone asked to hear the argument once more.",
		"Slow is how a council says it's frightened.",
	},
	["cls.mage.muse.w37.tower.006"] = {
		"votes, counts one hand, and looks satisfied.",
		"weighs two silent arguments, one in each palm, and adjourns the matter with a small bow.",
	},
	["cls.mage.muse.w37.tower.007"] = {
		"Behind every great ruling on magic there was a clerk who wrote it down slightly wrong, and was obeyed for a century.",
		"Members of a council die, quarrel, resign. The minutes stay. Whoever held the pen has ruled the longest.",
		"Give me the clerk's chair. The clerk wins.",
	},
	["cls.mage.muse.w37.tower.008"] = {
		"Since the Legion, restraint is taught the way sailors teach knots: daily, and with somebody's drowning as the example.",
		"Every dull rule about small workings has the Legion standing behind it. Most students only ever see the rule.",
	},
	["cls.mage.muse.w37.tower.009"] = {
		"Before any great working, ask who else might be watching.",
		"Big magic is seen from very far away. The Legion taught everyone how far.",
		"Small magic. It's how this world survived.",
	},
	["cls.mage.muse.w37.tower.010"] = {
		"Did the first mage to draw the Legion's eye ever know it? I think the spell simply went very well, and there was applause.",
		"I wonder about that one instant. Something terribly far off turned to look, and here somebody was delighted with the result.",
		"The Legion heard applause, and came.",
	},
	["cls.mage.muse.w37.tower.011"] = {
		"speaks of the Burning Legion softly, both hands folded away in the sleeves, like someone shading a lamp.",
		"says Legion the way others say plague.",
	},
	["cls.mage.muse.w37.tower.012"] = {
		"Why a tower? Because nobody climbs two hundred steps to ask a silly question.",
		"Towers are for the neighbors' sake. Whatever goes wrong, goes wrong upward.",
		"Great wizards have great knees. The stairs.",
	},
	["cls.mage.muse.w37.tower.013"] = {
		"I saw a tower burn once. I remember the stairwell drawing like a chimney, and how calmly everyone was counting heads.",
		"A mages' tower burns in colors. People stood admiring it until someone asked who had been on the top floor.",
		"Three days later the tower's stones were still warm. I laid a hand on one, and I couldn't say what I was asking.",
	},
	["cls.mage.muse.w37.tower.014"] = {
		"The steps in an old mages' school are worn down on one side only. Everyone who ever climbed them kept a hand on the wall.",
		"A hollow in a stair is the truest record a school leaves: so many feet, most of them tired, all of them going up.",
		"Worn steps. Somebody was always late.",
	},
	["cls.mage.muse.w37.tower.015"] = {
		"rubs both knees and curses spiral stairs.",
		"looks up, then farther up, as if the answer were kept on the top floor and the key at the bottom.",
	},
	["cls.mage.muse.w37.tower.016"] = {
		"Every county has a wizard nobody visits. Ask what he did, and it turns out he was rude to a miller.",
		"Ask three villagers why they avoid the old tower. You'll get nine reasons and a cousin.",
		"One lit tower, and a valley walks around it.",
	},
	["cls.mage.muse.w37.tower.017"] = {
		"The wizard everyone avoids: does he know? Maybe he only thinks the valley is unusually quiet.",
		"I picture that lonely wizard up there, practicing a greeting in case somebody knocks.",
		"Forty years of people crossing the road. Surely at some point he bought better biscuits.",
	},
	["cls.mage.muse.w37.tower.019"] = {
		"Empty towers never get robbed. Boys get as far as the door and remember a chore.",
		"Light in the tower, or no light in the tower? I've heard villagers argue over which is worse.",
		"An empty tower? Knock anyway.",
	},
	["cls.mage.muse.w37.tower.020"] = {
		"When a school of magic falls, the roof goes first, then the walls, then the names. The marks of practice on the floor go last.",
		"Look at the doorposts of a ruined school. Initials, cut during some dull hour. They outlast everything taught inside.",
		"Every ruined school had a bell. I always wonder who rang it the last time, and whether they rang it properly.",
	},
	["cls.mage.muse.w37.tower.021"] = {
		"recites the names of old schools of magic in order, slowly, and leaves a space where one should be.",
		"begins a list of lost schools in a murmur, reaches the fourth, and lets the rest go unsaid.",
	},
	["cls.mage.muse.w37.tower.022"] = {
		"Ruins with stone benches in a half circle? Somebody taught there. The back row had more fun.",
		"Black wall, drain in the floor, hooks for buckets: a school of fire, and a sensible one.",
	},
	["cls.mage.muse.w37.tower.023"] = {
		"The high elves, I've heard, feel the lack of magic like a missing stair: every time, in the same place.",
		"When their great fountain of magic was lost, some high elves fell ill for want of it. I had to stop reading for a while.",
	},
	["cls.mage.muse.w37.tower.026"] = {
		"Kel'Thuzad had colleagues. Someone must have sat beside him at supper and thought he looked tired. That's the one I think about.",
		"What did they say in Dalaran, once they knew about Kel'Thuzad? That he'd been quiet lately, I suppose. People always say that.",
	},
	["cls.mage.muse.w37.tower.027"] = {
		"Nobody sets out to serve a lich. First it's a question, then a letter, then a reply that is very, very kind.",
		"The worst road in the craft begins with being understood. At last, somebody writes back.",
		"A lich's first letter is always kind.",
	},
	["cls.mage.muse.w37.tower.028"] = {
		"A brilliant friend stops complaining about work? Go and knock.",
		"Be kind to the gifted, sulky ones. If you aren't, somebody worse will be.",
		"Shutters closed, letters unanswered, a wonderful mood. That's when you knock.",
	},
	["cls.mage.muse.w37.tower.029"] = {
		"Schools keep count of the apprentices who pass. For the rest, ask the cook how many bowls were put away.",
		"When an apprentice doesn't come back, the place stays laid for a week. Then somebody moves the benches closer together.",
		"A coat on a peg, the right size for nobody else, and no one willing to be the person who takes it down.",
	},
	["cls.mage.muse.w37.tower.030"] = {
		"moves over a little, as if making room on a bench for somebody small.",
		"says a name softly, the way one calls a child in to supper, and doesn't wait for an answer.",
	},
	["cls.mage.muse.w37.tower.031"] = {
		"Two go, two come back. Oldest rule of any school, and somebody small paid for it.",
		"Send an apprentice out alone and you should have to write the letter beforehand.",
		"Count the apprentices. Going and coming.",
	},
	["cls.mage.muse.w37.tower.032"] = {
		"In some towns it's illegal to enchant a weather vane. Consider how there came to be a law.",
		"Every law about magic was once a street.",
		"No spells at weddings. Plenty of towns have that rule, and none will say why.",
	},
	["cls.mage.muse.w37.tower.033"] = {
		"Half the laws about magic forbid things nobody can do. I admire the optimism.",
		"I've heard of an old fine for any mage who stops the tide. Six silver. Who settled on six?",
	},
	["cls.mage.muse.w37.tower.034"] = {
		"Who paid for the great mistakes of the great mages? Millers. Ferrymen. People who had never met one.",
		"The mage who got it wrong usually has a statue. The village has a hollow where the grass comes up a little strange.",
		"The records say 'unfortunate result'. The village had an inn, a mill and a bridge.",
	},
	["cls.mage.muse.w37.tower.035"] = {
		"If I ever get a spell badly wrong, let the bill come to me. History says it won't.",
		"Somebody always lives downhill of a mage's mistake. Find out who before starting.",
	},
	["cls.mage.muse.w37.tower.036"] = {
		"starts to name some famous mage, stops, and names the ruined village instead.",
		"speaks of an old disaster in figures first, and then, more slowly, in people.",
		"gives the names first, and only then the date.",
	},
	["cls.mage.muse.w37.tower.037"] = {
		"Behind glass every relic looks tame. The label says dormant. I'd like to meet whoever checked.",
		"Dangerous relics get put on display so that everyone can see they're safely locked up. In glass.",
		"The label on the relic says 'purpose unknown'. Then who decided it goes on the low shelf?",
	},
	["cls.mage.muse.w37.tower.038"] = {
		"A comb, a cracked lens, one shoe: what remains of a great mage, under glass. The greatness wasn't the part that kept.",
		"They saved the mage's inkwell and lost the mage's jokes. I'd have traded.",
		"Famous for a century. Then one shoe.",
	},
	["cls.mage.muse.w37.tower.039"] = {
		"Don't tap the glass on a relic. Manners have nothing to do with it.",
		"Three locks and a rope around a relic. The rope is for visitors. The locks face inward.",
		"Under glass? Then it has a past.",
	},
	["cls.mage.muse.w37.tower.040"] = {
		"Keep a secret long enough and the order forgets which part was the secret. Then it guards everything, down to the broom cupboard.",
		"By the third generation they were guarding a locked box and a strong feeling. Such is the fate of secret orders.",
		"Some dangers needed a fence and a sign. They got a brotherhood, an oath, and nobody told the shepherds.",
	},
	["cls.mage.muse.w37.tower.041"] = {
		"Ask an old soldier about the mages in the wars. You'll hear about the one who dried everybody's boots.",
		"In soldiers' stories the mage arrives late or just in time. Never at the hour agreed, and never with a name.",
		"For fallen comrades soldiers keep a name. For the mages it's 'the tall one', or 'the one whose hands shook'.",
	},
	["cls.mage.muse.w37.tower.042"] = {
		"presses a closed hand to {g:his|her} chest, briefly, for people who are on no monument.",
		"straightens up, as for old soldiers passing.",
	},
	["cls.mage.muse.w37.tower.043"] = {
		"quotes some chronicle in a very grand voice, then supplies the missing half in {g:his|her} own.",
		"recites the official version of a war with one hand raised, and lowers the hand at each doubtful part. It spends a good while down.",
	},
	["cls.mage.muse.w37.tower.044"] = {
		"Great wars, and children already use the names for skipping rhymes. I can't decide whether that's an insult or the cure.",
		"How long does a warning last? As long as the last person who smelled the smoke.",
		"Give a catastrophe sixty years and it becomes a pleasant spot for lunch.",
	},
	["cls.mage.muse.w37.tower.045"] = {
		"They all swear to remember. Ask the year.",
		"Monuments say 'remember' in huge letters, and what exactly in tiny ones.",
		"Big statue. Short memory.",
	},
	["cls.mage.muse.w37.tower.046"] = {
		"There must be a ward somewhere still guarding a gate whose walls fell long ago. Nobody told it. I hope it's proud.",
		"The mage is bones, the door is firewood, and the ward goes on asking for the password.",
		"A ward doesn't know the war is over. Somebody would have to go and say so, kindly, in the right words.",
	},
	["cls.mage.muse.w37.tower.047"] = {
		"pauses, courteous, as if some very old ward had asked for the password, and offers a slight bow in its place.",
		"holds one palm a little way from nothing at all, like someone greeting an ancient door.",
	},
	["cls.mage.muse.w37.tower.048"] = {
		"Read the losers' account too. It's shorter, and the hand is worse. They were in a hurry.",
		"When a chronicle says 'some resistance', ask who was resisting, and where they lived.",
		"The winners' scribes had better ink. That much I can prove.",
	},
	["cls.mage.muse.w37.tower.049"] = {
		"Medivh: a monster in one chronicle, a victim in the next, a prophet in the third. One man, three scribes, three different suppers.",
		"Nobody writes plainly about Medivh. Each chronicler needs him to have been something.",
	},
	["cls.mage.muse.w37.tutor.001"] = {
		"First I explain it the way I understood it. Then the way I'd draw it. The third time I use beans. By the fourth I'm learning it myself.",
		"The first explanation is mostly for me.",
		"Third version, with apples. Fourth version, with the truth: I've never looked closely at that step.",
	},
	["cls.mage.muse.w37.tutor.002"] = {
		"When an explanation sinks, I start over with a bucket. Everybody has met a bucket.",
		"Picture a bucket. No, bear with me.",
		"You'd be surprised how far one imaginary bucket can take a person.",
	},
	["cls.mage.muse.w37.tutor.003"] = {
		"'Obviously' is a teacher's rudest word.",
		"Three words I'd ban from any classroom: simply, clearly, obviously. Each one closes a face.",
	},
	["cls.mage.muse.w37.tutor.004"] = {
		"builds something invisible with both hands, looks at it from the learner's side, and takes it down to begin elsewhere.",
		"sets an explanation out on the air, first this, then this, and stops at the third piece, which doesn't fit.",
		"moves an invisible object from left to right, very slowly, with the patience kept for whoever hasn't understood.",
	},
	["cls.mage.muse.w37.tutor.005"] = {
		"There's a small stillness when somebody finally understands. The face stops being polite. I'd walk a long way to see that.",
		"When it's clear, the shoulders know first.",
	},
	["cls.mage.muse.w37.tutor.006"] = {
		"Why does it stop? Any child could ask that. And I, who can talk until supper about how a spell begins, sit there.",
		"One question in a hundred makes the whole room go quiet, the teacher included. I'd trade the other ninety-nine for it.",
		"The good question comes in apologizing.",
	},
	["cls.mage.muse.w37.tutor.007"] = {
		"Bring me your stupid questions. The clever ones mostly want to be admired.",
		"Stupid questions take me the longest.",
	},
	["cls.mage.muse.w37.tutor.008"] = {
		"says 'I don't know' to the empty air in three different tones, and keeps the one with the least apology in it.",
		"shrugs, palms up, an honest shrug, the kind every teacher ought to practice.",
	},
	["cls.mage.muse.w37.tutor.009"] = {
		"The ones who ask, I don't worry about. I'd watch the one who says 'yes, clear' too quickly and looks at the door.",
		"Silence in a pupil can mean understanding or drowning. From the front of a classroom they look alike.",
		"Nobody drowns noisily in a classroom.",
	},
	["cls.mage.muse.w37.tutor.010"] = {
		"'Any questions?' is a terrible question. Try: 'and if it goes wrong, what do you do?'",
		"Never ask a class if it's clear. Have the most distracted one explain it to the tallest.",
	},
	["cls.mage.muse.w37.tutor.011"] = {
		"It starts with one nod, out of politeness. After that you have to live as somebody who understood.",
		"The longer I wait to ask, the simpler the question gets, and the worse it looks.",
		"When everyone else is writing, I write too. Some of it is even words.",
	},
	["cls.mage.muse.w37.tutor.012"] = {
		"Put two mages at one table and count how long before somebody says 'no, but'.",
		"Ask a certain kind of mage a question and you get the history of questions.",
		"Fine speech. Which part is proven?",
	},
	["cls.mage.muse.w37.tutor.013"] = {
		"nods along to a long speech nobody else can hear, waiting for the place where a word might fit.",
		"lifts a hand to speak, lowers it, lifts it, as one does beside a very talkative colleague.",
	},
	["cls.mage.muse.w37.tutor.014"] = {
		"moves {g:his|her} lips through both sides of an argument, and seems to award it to the second.",
		"murmurs half a sentence, pauses exactly as long as an interruption, and finishes it with quiet satisfaction.",
	},
	["cls.mage.muse.w37.tutor.015"] = {
		"Trainers take the coin first and say 'practice' afterward. It's a very good trade.",
		"For what a trainer charges, the least I expect is a demonstration that works.",
		"Dearest words in the trade: 'now you do it'.",
	},
	["cls.mage.muse.w37.tutor.016"] = {
		"'Not terrible.' From a mage, that's love.",
		"'Your errors are evenly spread.' That's praise. I'm told it doesn't sound like praise.",
		"Mages measure their compliments: 'better, by about a third.'",
	},
	["cls.mage.muse.w37.tutor.017"] = {
		"One good word, even said badly, can keep somebody going for months. I should say more of mine out loud.",
		"Good work I notice. I never say so.",
		"I think 'well done' and say 'mind the left side'. And somebody goes away carrying only the left side.",
	},
	["cls.mage.muse.w37.tutor.018"] = {
		"tries out a word of praise in a murmur, finds it stiff, and tries a shorter one.",
		"shapes the words 'well done' without a sound, like somebody testing a stair that might creak.",
	},
	["cls.mage.muse.w37.tutor.019"] = {
		"Teach a child to count, and from then on stairs are never only stairs.",
		"Children counting to twenty skip fifteen. All of them. I'd love to find out what fifteen did.",
		"Five small fingers. Then: a second hand!",
	},
	["cls.mage.muse.w37.tutor.020"] = {
		"Lighting a candle takes a child one try. Staying beside it until the wick is cold takes a good deal longer to teach.",
		"Every child wants to do the lighting. I'd give the putting out to the one I trusted most.",
	},
	["cls.mage.muse.w37.tutor.021"] = {
		"To teach a child to wait, wait too.",
		"'How long is a little while?' It's the only serious question about time. I answer: forty, counted slowly.",
	},
	["cls.mage.muse.w37.tutor.022"] = {
		"holds up three fingers, then four, then three, the way one checks that a child is following and not guessing.",
		"lowers a hand to about the height of a small head, and keeps it there a moment, palm down.",
	},
	["cls.mage.muse.w37.tutor.023"] = {
		"The best excuse I know for missing homework: 'I wrote it in ice, and it was a long walk.'",
		"'It burned' is a fair excuse in this trade. So everyone uses it, including people who study frost.",
		"Some excuses take more work than the work.",
	},
	["cls.mage.muse.w37.tutor.024"] = {
		"repeats the same small finger exercise ten times, skipping from six to nine, and checks whether anybody noticed.",
		"stretches each finger in turn, dutifully, like a pupil doing homework at the very last moment.",
	},
	["cls.mage.muse.w37.tutor.025"] = {
		"My writing on a blackboard starts out level and ends near the floor.",
		"On every blackboard the important thing is in the last hand's breadth, tiny, running downhill.",
		"You can read a teacher's whole day off the board: capitals at the top, despair in the lower corner.",
	},
	["cls.mage.muse.w37.tutor.026"] = {
		"wipes an invisible blackboard with one sleeve, in wide, tired sweeps, and misses the same corner twice.",
		"brushes {g:his|her} cuffs the way teachers do, front, back, front, for dust that isn't on them.",
	},
	["cls.mage.muse.w37.tutor.027"] = {
		"A board nobody can read is furniture.",
		"Write it large. The one at the back who can't see will never say so.",
	},
	["cls.mage.muse.w37.tutor.028"] = {
		"Someone quicker than me asks for help, and I catch myself explaining a little worse than I could. That's an ugly thing to catch.",
		"Envy has a low voice and excellent manners. It says: let them find out by themselves.",
		"What costs me a month costs somebody else an afternoon. I smile. The smile is heavy work.",
	},
	["cls.mage.muse.w37.tutor.029"] = {
		"Talented people should be made to struggle in public with something. Buttons, for instance.",
		"Gifted, yes. But can they find their hat?",
	},
	["cls.mage.muse.w37.tutor.030"] = {
		"Let them pass me. I'm no ceiling.",
		"The whole craft is people being overtaken, one after the next, and a few of them waving.",
	},
	["cls.mage.muse.w37.tutor.031"] = {
		"A cook knows the oil is ready by the sound of one drop. I'd need three instruments, and supper would be over.",
		"Ask a bell-ringer how he counts and he'll say: with the knees. Ask how that works and he'll go and ring.",
		"Smiths read heat off the color of iron and can't tell you the rule. The rule would only slow them down.",
	},
	["cls.mage.muse.w37.tutor.032"] = {
		"Want to learn timing? Watch somebody turn pancakes for forty people.",
		"The best teacher of proportion is anyone who ever stretched a stew for one more guest.",
	},
	["cls.mage.muse.w37.tutor.033"] = {
		"People who never studied apologize before telling me something true. I wish they wouldn't. I'm the one who should be writing it down.",
		"'I never had schooling,' they begin, and then comes the only thing worth hearing all week.",
	},
	["cls.mage.muse.w37.tutor.034"] = {
		"One day a pupil stops looking at you before beginning. You should be glad. You are glad. You go on watching their hands.",
		"The last thing to teach is the goodbye, and it's the teacher who has trouble with it.",
		"They stop asking. How quiet it gets.",
	},
	["cls.mage.muse.w37.tutor.035"] = {
		"half raises a hand, as if to help with something, and lets it come down slowly, unneeded.",
		"gazes into the distance the way one watches somebody who is managing very well and doesn't turn round.",
	},
	["cls.mage.muse.w37.tutor.036"] = {
		"If pupils still need you at the end, all you taught them was you.",
		"Good pupils leave. Bad ones quote you.",
	},
	["cls.mage.muse.w37.tutor.037"] = {
		"If an apprentice's hands shake, ask about lunch. By the time they've remembered the beans, the hands are still.",
		"For a frightened apprentice: sit down, name five things that aren't magic, then begin.",
		"Never tell a nervous person to be calm. Give them something to hold.",
	},
	["cls.mage.muse.w37.tutor.038"] = {
		"I check it, and check that I checked, and then I can't recall which of the two came first.",
		"They call it being careful. A kind word.",
		"What if everybody was told something important, just when I wasn't listening?",
	},
	["cls.mage.muse.w37.tutor.039"] = {
		"The frightened ones make good mages, if nobody shames them out of it. They look twice, and what can kill deserves a second look.",
		"Give me the pupil who trembles.",
	},
	["cls.mage.muse.w37.tutor.040"] = {
		"recites something in a small, even voice, the way apprentices are told to before any work with an edge to it.",
		"goes over a short list in a whisper, ticks off every item, and starts it over from the top.",
	},
	["cls.mage.muse.w37.tutor.041"] = {
		"Archmage, High Magister, Keeper of something or other. Splendid. Can you hold a ladder?",
		"Long title, short list of works.",
		"Call me whatever you like, so long as you've read the instructions.",
	},
	["cls.mage.muse.w37.tutor.042"] = {
		"People who insist on 'Master' tend to look round when you say it, to see who heard.",
		"The real masters answer to the wrong title without noticing, because they're busy with the problem.",
	},
	["cls.mage.muse.w37.tutor.043"] = {
		"practices an introduction with three titles, then two, then only the name, and settles on the name.",
		"sketches a very grand bow, the kind that comes with a title, and leaves it half done, half smiling.",
	},
	["cls.mage.muse.w37.tutor.044"] = {
		"I'm capable of spending a whole day not asking a question that takes one minute. I've done the sum. I don't ask anyway.",
		"'Would you look at this for me?' Seven words, and I'd walk a mile to avoid them.",
		"I stumble over every request for help.",
	},
	["cls.mage.muse.w37.tutor.045"] = {
		"I want my work checked. By someone rude.",
		"Four eyes see better than two. Two of them should be suspicious.",
	},
	["cls.mage.muse.w37.tutor.046"] = {
		"clears {g:his|her} throat, arranges {g:his|her} face into a question, and asks nothing.",
		"composes a request in silence. One can see the exact moment when 'sorry to trouble you' is taken out.",
	},
	["cls.mage.muse.w37.tutor.047"] = {
		"You show somebody how it's done, and they go out and do it, and you aren't there. That's teaching. It frightens me properly.",
		"Hand a person a hammer and you've handed over a hammer. Teach them this, and you've handed over every door in the street.",
		"Before teaching a thing that can kill, I'd want to see how they treat whoever brings the plates.",
	},
	["cls.mage.muse.w37.tutor.048"] = {
		"Somebody, long ago, taught another person to throw fire. I hope they thought about it, before and after.",
		"Whoever first put this craft into a second pair of hands must have stood there a moment before speaking. I'd like to think so.",
	},
	["cls.mage.muse.w37.tutor.049"] = {
		"Whatever I teach, I answer for twice: once when it's learned, once when it's used.",
		"Teach it slowly. It will be used fast.",
	},
	["cls.mage.muse.w37.tutor.050"] = {
		"Behind every gesture I make there's a row of people showing it to each other, back and back, to someone who had nobody to ask.",
		"A long line of patient strangers brought this to my hands, and none of them knew where it was going.",
	},
	["cls.mage.muse.w37.tutor.051"] = {
		"turns one hand over and gently corrects its fingers with the other, as one does with a learner, without a word.",
		"waits with quiet hands, as patient as somebody letting another person finish a mistake.",
	},
]==])
