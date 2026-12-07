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
		"Dalaran sits under its dome, they say, mending itself behind the shield. I'd like to see it one day, even from the outside.",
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
]==])
