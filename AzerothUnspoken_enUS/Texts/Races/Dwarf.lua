-- Base texts in English, ADR 0063: the lines of the dwarf only (a rule that asks exactly this race and no class). One
-- source per pack, context "race:dwarf": built at login only for a character of this race, let go otherwise (LANG-2).
-- The rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("race:dwarf", "enUS", "base_combat", [==[
	["battle.dwarf.01"] = {
		"For my fathers' fathers! The mountain gives no ground, and neither do I.",
		"Hang on, let me fix my beard. There. Now we're talking.",
	},
	["battle.dwarf.02"] = {
		"The mountains do not yield, and neither do their sons and daughters!",
		"Stone and hammer! Let's see who chips first!",
	},
	["victory.dwarf.01"] = {
		"Hah! A fine warm-up. Now someone buy me a drink.",
		"Fine work. Back in Khaz Modan they'd make a song of that.",
	},
	["lowhp.12"] = {
		"I've taken worse knocks at the forge. I think.",
		"Ow. Right, felt that one all the way into my beard.",
	},
	["race.dwarf.battle.001"] = {
		"Khaz Modan! Come and try your luck against the deep stone!",
		"Ironforge sends its regards. All of them, at once!",
		"Here's a dwarf for you! Mind, we hit higher than we stand.",
	},
	["race.dwarf.battle.002"] = {
		"Every stone has a grain. Every brute has a weak side. Find it.",
		"Look for the seam, as in rock. Strike there, and the rest splits on its own.",
	},
	["race.dwarf.battle.003"] = {
		"sets {g:his|her} feet wide and low, planted like a pillar of the old halls.",
		"lowers {g:his|her} head and squares up, broad and unmovable as a dwarven door.",
	},
	["race.dwarf.lowhp.001"] = {
		"Hold. Mountains crack and still stand for a thousand years.",
		"A cracked anvil still rings. Keep ringing.",
		"Leaking like a sprung barrel. Plug it and keep going, dwarf.",
	},
	["race.dwarf.threat.001"] = {
		"Walk away now. I've been told I'm hard to move, and harder to stop.",
		"You'd have better luck arguing with a mountain. Try me and see.",
	},
	["race.dwarf.victory.001"] = {
		"That's how it's done under the mountain, and above it too!",
		"Stubbornness and a strong arm. They've never failed the dwarves yet.",
		"Down it goes. In Ironforge some old-timer just grinned and doesn't know why.",
	},
	["race.dwarf.victory.002"] = {
		"Breathe. Check the gear. Count the bruises. The miners' rule after a cave-in serves just as well after a fight.",
		"Steady. Heart slowing, hands still sure. Stone teaches you to finish a thing, and then to rest.",
		"Like hauling ore: the weight is gone, and only the ache in the arms stays a while.",
	},
	["race.dwarf.victory.003"] = {
		"Is that it? I've had tougher arguments with a mine cart.",
		"Ha! My cousin's ram puts up more of a fight, and before breakfast.",
	},
	["race.dwarf.battle.w08.001"] = {
		"Ironforge stands! Come and dent it if you can!",
		"For the halls under the mountain! Have at you!",
		"Dun Morogh stubbornness, coming straight at you!",
	},
	["race.dwarf.battle.w08.002"] = {
		"Right, let's get this over with. There's an ale going warm somewhere with my name on it.",
		"Quick now. Somewhere a perfectly good mug is waiting on me.",
		"Make it snappy. The tap room won't hold a seat forever, not even for a dwarf.",
	},
	["race.dwarf.battle.w08.003"] = {
		"Low and heavy. Let them come down to my height and see how they like it.",
		"Short folk fight from under the swing. Stay low, stay planted.",
	},
	["race.dwarf.battle.w08.004"] = {
		"plants {g:his|her} boots, rolls {g:his|her} shoulders once, and meets what comes with the patience of bedrock.",
		"hunches forward, all shoulders and weight, like a boulder that has decided it won't be moved.",
	},
	["race.dwarf.battle.w08.005"] = {
		"Fighting a dwarf? That's a mistake folk only make once.",
		"Wrong mountain to climb, friend. Wrong mountain entirely.",
		"Of all the folk to tangle with, you chose the one built like a keg. Bad choice.",
	},
	["race.dwarf.battle.w08.006"] = {
		"Breathe deep and low, as the mountain guards teach. The rest follows.",
		"The guards of Dun Morogh say a fight is won in the feet before it's won anywhere else. Feet, then.",
	},
	["race.dwarf.battle.w08.007"] = {
		"Go on, take a swing at the short one. Everybody does. Everybody regrets it.",
		"Aim low, if you can manage it. Most can't.",
		"Short? Aye. Light? Try lifting me.",
	},
	["race.dwarf.battle.w08.008"] = {
		"I've got the hold of the Stonewrought Dam! Come and push!",
		"Loch Modan's dam holds back a whole lake. I can hold you back for a minute or two.",
	},
	["race.dwarf.battle.w08.009"] = {
		"Whatever you are, you've the manners of a Dark Iron. Let's fix that.",
		"Dark Iron manners and twice the ugliness. Come on, then.",
	},
	["race.dwarf.battle.w08.010"] = {
		"tugs once at {g:his beard|her braids} and squares up to the fight.",
		"spits to one side, sets {g:his|her} jaw and gets to it, like a dwarf going into cold water: quickly, before thinking better of it.",
	},
	["race.dwarf.battle.w08.011"] = {
		"I've had worse from a Thunderbrew hangover. Come on!",
		"Bring it. I've survived dwarven cooking; you're nothing.",
	},
	["race.dwarf.battle.w08.012"] = {
		"The mountain was here before the first blow of any war and it'll be here after this one. Be a little like the mountain.",
		"Stone doesn't hurry and doesn't flinch. Neither, for the next minute, do I.",
		"Be slow the way stone is slow: not lazy, only certain.",
	},
	["race.dwarf.battle.w08.013"] = {
		"You'll be telling your kin you met a dwarf. If you're lucky enough to tell anyone.",
		"Time to learn what the mountain folk are made of!",
	},
	["race.dwarf.battle.w08.014"] = {
		"lets out a short, deep bark of a laugh, the kind that echoes off cavern walls, and steps in.",
		"grins and goes to meet the fight head-down, all shoulders and stubbornness.",
	},
	["race.dwarf.battle.w08.015"] = {
		"Fine. I was getting bored, and a bored dwarf ends up in trouble anyway.",
		"Good. Idle hands make a dwarf grumpy, and this'll keep them busy.",
	},
	["race.dwarf.battle.w08.016"] = {
		"Magni keeps the throne; the rest of us keep the roads. Here's my stretch of it.",
		"There's peace under the mountain because someone earns it elsewhere. My turn.",
	},
	["race.dwarf.battle.w08.017"] = {
		"Up the hill or down the hole, a dwarf fights the same: forward!",
		"Head down, shoulders in, and through! That's how dwarves go!",
	},
	["race.dwarf.battle.w08.018"] = {
		"Dwarven hands were made for heavy work. This is just heavy work that hits back.",
		"Like tunneling: one step, then the next, and never mind how much rock is left.",
	},
	["race.dwarf.battle.w08.019"] = {
		"growls something in the old dwarven tongue that no one nearby would care to have translated.",
		"mutters a dwarven oath through clenched teeth, low and rumbling as a rockslide far below.",
	},
	["race.dwarf.battle.w08.020"] = {
		"Don't move, I want to see if the Explorers' League has you catalogued.",
		"You'd make a fine exhibit in the Hall of Explorers. Stuffed, of course.",
	},
	["race.dwarf.battle.w08.021"] = {
		"I've got the patience of granite and the temper of a forge. You'll meet both.",
		"Granite patience, forge temper. Pick which one you'd like to meet first.",
	},
	["race.dwarf.lowhp.w08.001"] = {
		"Timbers groaning, roof still up. A miner knows the difference between bad and done for.",
		"A shored tunnel creaks a long while before it comes down. Creaking now. Not down.",
	},
	["race.dwarf.lowhp.w08.002"] = {
		"Is that the best you've got? I'm still on my feet, and that's a dwarf's whole argument!",
		"Bloody, aye, but upright! Ironforge stock doesn't topple that easy!",
	},
	["race.dwarf.lowhp.w08.003"] = {
		"sways, catches {g:himself|herself} on a stubborn heel, and stays upright out of sheer dwarven contrariness.",
		"staggers half a step back, then digs in, giving up not one inch more.",
	},
	["race.dwarf.lowhp.w08.004"] = {
		"Not here, not like this. The ale in Kharanos isn't going to drink itself.",
		"I am not dying before I've tasted the next Thunderbrew batch. Out of the question.",
		"Dying now would mean missing the next round in Ironforge. Unacceptable.",
	},
	["race.dwarf.lowhp.w08.005"] = {
		"Ow! That went through the stone and hit the dwarf underneath.",
		"That one got past the granite. Now you've made me cross.",
	},
	["race.dwarf.lowhp.w08.006"] = {
		"If the mountain wants me back, so be it. But it'll have to come and fetch me; I'm not walking in.",
		"Stone to stone, the old miners say. Not yet. Not this time.",
	},
	["race.dwarf.lowhp.w08.007"] = {
		"Dun Morogh's in me deeper than that! Try again!",
		"You'll have to dig a good deal deeper to find the bottom of a dwarf!",
	},
	["race.dwarf.lowhp.w08.008"] = {
		"spits red and bares {g:his|her} teeth, with the look of a dwarf whose patience has been sorely tried.",
		"presses a thick hand to the wound and growls, low and long, like stone grinding on stone.",
	},
	["race.dwarf.threat.w08.001"] = {
		"Walk on. I've got a short temper and a long memory, and you won't enjoy either.",
		"Clear off, before I decide you'd look better as a doorstop in Ironforge.",
		"Dwarves forget nothing and forgive slowly. Leave now and we'll call it forgotten.",
	},
	["race.dwarf.threat.w08.002"] = {
		"I'm short, I'm grumpy, and I haven't had a drink in hours. Think hard about what happens next.",
		"Look at me. Built low, built thick, and built to keep hitting. Still keen?",
	},
	["race.dwarf.victory.w08.001"] = {
		"Done. Let the dust settle before trusting the ground again.",
		"Over. Wait a breath, the way you would after a blast in the mine, and only then look around.",
	},
	["race.dwarf.victory.w08.002"] = {
		"Ha! Put that on the tally. I'm keeping count, even if nobody else is.",
		"One more for my tally. I'll round it up when I tell it, naturally.",
	},
	["race.dwarf.victory.w08.003"] = {
		"And that's what you get for testing dwarven stone!",
		"Tell the rest of your lot: the dwarves are out and about, and in a mood.",
	},
	["race.dwarf.victory.w08.004"] = {
		"wipes {g:his|her} brow with the back of a forearm and gives a grunt, the whole verdict on the matter.",
		"blows out {g:his|her} cheeks, checks that everything is still attached, and nods.",
	},
	["race.dwarf.victory.w08.005"] = {
		"That's worked up an appetite. A dwarf fights on an empty belly only once, and never by choice.",
		"Right. Now where's the nearest thing resembling a meal? Fighting's hungry work for short folk.",
	},
	["race.dwarf.victory.w08.006"] = {
		"Another one learns what Ironforge is made of.",
		"That's the mountain's answer. It's always the same one.",
		"Should've picked on a gnome. We're the sturdy ones.",
	},
	["race.dwarf.victory.w08.007"] = {
		"Down. No joy in it, really, only the plain satisfaction of a job that won't need doing twice.",
		"Finished. Some dwarves cheer. Others just check their gear and move on. I'm the second kind today.",
	},
	["race.dwarf.victory.w08.008"] = {
		"Hah! A locked keg puts up more of a fight than that.",
		"That's it? A gnome's clockwork toy would've given me more trouble.",
	},
	["race.dwarf.victory.w08.009"] = {
		"lets out a booming laugh that would carry clear across the forges of Ironforge.",
		"raises a fist with a hearty shout, the sort usually saved for a fresh cask being tapped.",
	},
	["race.dwarf.victory.w08.010"] = {
		"Every fight walked away from is a lesson hammered in. Let's hope this one took.",
		"The forge teaches with heat; the road teaches with fights like that. I'll take the lesson.",
	},
	["race.dwarf.victory.w08.011"] = {
		"Rest easy, whoever's watching. The dwarf has it in hand.",
		"There. Nobody tell the mountain guards I needed both hands for that.",
	},
	["race.dwarf.victory.w08.012"] = {
		"Knuckles throbbing, back complaining, and the ground still under me. A good outcome, as these go.",
		"Sore everywhere a dwarf can be sore, which is more places than you'd think.",
	},
	["race.dwarf.victory.w08.013"] = {
		"Raise one for Magni when I'm back home! He'd have liked that one.",
		"Hah! King Magni's beard would bristle with pride at that.",
	},
	["race.dwarf.victory.w08.014"] = {
		"Quiet comes back. In the deep places it always does, after; the world above takes a moment to remember how.",
		"Silence after a fight, like the hush in a tunnel once the last echo dies. I'll stand in it a moment.",
	},
	["race.dwarf.victory.w08.015"] = {
		"Hmph. Barely worth knocking the dust off my boots for.",
		"That'll do. Not a scratch worth bragging about at the bar.",
	},
	["race.dwarf.victory.w08.016"] = {
		"straightens a few disordered {g:beard braids|braids} with thick fingers, as though tidiness were the last step of any fight.",
		"brushes grit from {g:his|her} sleeves with slow, deliberate strokes, the way a mason dusts a fresh-cut block.",
	},
	["race.dwarf.victory.w08.017"] = {
		"If the Explorers' League ever digs up the bones of this fight, they'll find it was a dwarf who won it.",
		"Something for the Explorers' League to puzzle over in a thousand years: who won here. A dwarf did.",
	},
	["race.dwarf.victory.w08.018"] = {
		"Down, and staying down. Good.",
		"That one won't be getting up. Right, on we go.",
		"Settled. Stone over the top, as the miners say, and on to the next.",
	},
	["race.dwarf.victory.w08.019"] = {
		"When I'm back in Ironforge I'll say nothing of this, and drink twice. That's how a dwarf tells a story.",
		"No need to boast. In Ironforge they'll read it on my face, and in how fast I empty the first mug.",
	},
]==])

NS:RegisterContextTexts("race:dwarf", "enUS", "base_spells", [==[
	["race.dwarf.attack.001"] = {
		"From the mountain, with my compliments!",
		"Feel that? That's Khaz Modan knocking.",
		"Some dwarven craftsmanship, delivered to your door!",
	},
	["race.dwarf.buff.001"] = {
		"There, {target}. That'll put a bit of granite in your spine.",
		"Stand a little sturdier now. The mountain lends you some of itself.",
	},
	["race.dwarf.heal.001"] = {
		"Hold still, {target}. Patching folk is like mending a bellows: firm hands, no fuss.",
		"There. Sealed tight as a good keg. Off you go.",
	},
	["race.dwarf.heal.w06.001"] = {
		"The old miners say a wound is like a seam in the rock: it can look closed and still hide a crack. Best check twice.",
		"Down in the deeps they say you don't trust a mended thing until it's carried weight. Fair enough.",
	},
	["race.dwarf.heal.w06.002"] = {
		"Tastes worse than the cheapest ale in Ironforge, and does twice the good.",
		"Down the hatch. Not a patch on a proper stout, but it stops the bleeding.",
	},
	["race.dwarf.buff.w07.001"] = {
		"Settled in and set, like good mortar. The old builders of Ironforge never hurried the setting.",
		"There, it's taken hold, like mortar between two good stones. Now let them try to shift me.",
	},
	["race.dwarf.heal.w07.001"] = {
		"Chipped, not cracked. The old stonecutters say there's a world of difference.",
		"A nick off the edge, nothing through the core. Any mason in Ironforge would call that sound.",
	},
	["race.dwarf.attack.w08.001"] = {
		"Here's a bit of Dun Morogh for you!",
		"Have that, straight from Ironforge!",
		"And another, for luck and for Loch Modan!",
	},
	["race.dwarf.attack.w08.002"] = {
		"Strike, and set the feet again. Strike, and the feet. Like a hammer at the anvil, never off the beat.",
		"Keep the rhythm. Any smith knows the work's in the rhythm, not the force.",
		"Steady work wins. Ask any dwarf who's ever cut through a mountain.",
	},
	["race.dwarf.attack.w08.003"] = {
		"Hold on, there's more where that came from, and a dwarf never runs short!",
		"Dwarven delivery, no charge! Mind the step!",
		"Here's the dwarven bill for your trouble, payable at once!",
	},
	["race.dwarf.attack.w08.004"] = {
		"grunts with the effort, every ounce of a stocky frame behind it.",
		"throws {g:his|her} whole squat weight into it, like a miner going at a stubborn rock face.",
	},
	["race.dwarf.buff.w08.001"] = {
		"Ready. Like a forge that's been banked for hours: give it air and it roars.",
		"Set and ready, like a charge packed into the rock before the foreman shouts.",
		"Prepared. The stone's been measured; now it's only a matter of the hammer.",
	},
	["race.dwarf.buff.w08.002"] = {
		"There. Dressed for trouble, as they say in Dun Morogh.",
		"That's better. A dwarf shouldn't leave the house half ready, and certainly not the mountain.",
		"All set. Let trouble knock; it'll find a dwarf behind the door, and that's never good news for trouble.",
	},
	["race.dwarf.buff.w08.003"] = {
		"Something's settled in, firm as a keystone. The road ahead can do its worst.",
		"Girded and ready. Whatever's out there, a dwarf meets it prepared or not at all.",
		"Ready for the road. Short legs, but they'll carry everything that's needed.",
	},
	["race.dwarf.buff.w08.004"] = {
		"There, {target}. Now you're harder to knock over than a Kharanos keg.",
		"Go on. You'll take a shove now the way a boulder of Dun Morogh takes one: without noticing.",
	},
	["race.dwarf.buff.w08.005"] = {
		"Sending someone out well armed is a dwarven courtesy. With the Light behind it, all the better.",
		"Nobody leaves a dwarf's side unready, if the dwarf can help it.",
	},
	["race.dwarf.heal.w08.001"] = {
		"Patched. Not pretty, but neither is a mine prop, and those hold up mountains.",
		"That'll hold. Rough work, but a pit prop is rough too, and it keeps the roof off your head.",
	},
	["race.dwarf.heal.w08.002"] = {
		"Better. Now, where was I? Ah, yes: being a dwarf about it.",
		"There we are. Back to being as hard to shift as anything in Dun Morogh.",
	},
	["race.dwarf.heal.w08.003"] = {
		"Should've kept my guard up. Stone forgives nothing, and neither does a body that's been handled carelessly.",
		"Carelessness costs, the miners of Dun Morogh say, and I've just paid the fee. Cheap, as these things go.",
	},
	["race.dwarf.heal.w08.004"] = {
		"flexes {g:his|her} hand, testing the mended flesh the way a smith tests a cooled weld.",
		"rolls a stiff shoulder, grunts at what it says, and seems to find the answer acceptable.",
	},
	["race.dwarf.heal.w08.005"] = {
		"Dwarves are made to last, the elders of Ironforge like to say. I mean to prove them right a good while longer.",
		"Built to last, folk say of dwarven work. That goes for the dwarves as well, if they're looked after.",
	},
	["race.dwarf.heal.w08.006"] = {
		"Good as new. Well, good as gently used. Dwarven goods age well.",
		"Mended. A few more scars and I'll look like a proper old mountain guard.",
	},
	["race.dwarf.heal.w08.007"] = {
		"Good enough to stand on. A dwarf doesn't need more than that.",
		"Closed up enough to keep going. Whatever's still sore can complain to me later, over an ale.",
		"It'll hold. The rest of the mending can wait until there's a bench and a mug.",
	},
	["race.dwarf.heal.w08.008"] = {
		"The ache drains off slowly, like water seeping out of a flooded gallery. Patience. It always goes in the end.",
		"Easing now. Like a mine after the pumps have run: still damp, but you can get back to work.",
	},
	["race.dwarf.heal.w08.009"] = {
		"Down it goes. If a brewer in Kharanos made this, they'd be run out of the village by supper.",
		"Brewed by someone who's never met a hop in their life. Still, it works.",
		"Gah. Medicine, they call it. Back home we'd call it grounds for a feud.",
	},
	["race.dwarf.heal.w08.010"] = {
		"Wrap it tight, the way you'd bind a cracked haft: snug, no slack, and don't trust your full weight to it yet.",
		"Linen and a firm knot. Not as handsome as a healer's work, but a dwarf knows a good knot when one's tied.",
	},
	["race.dwarf.heal.w08.011"] = {
		"A warlock's stone. Can't say I care where it comes from, but stone's stone, and this one's kind to a dwarf.",
		"A stone that heals. Every miner in Dun Morogh would want to know where the seam runs.",
	},
	["race.dwarf.heal.w08.012"] = {
		"Hmph. Closed. Next one that tries that pays for it.",
		"Sealed up. Whoever did this owes me a drink and an apology, in that order.",
	},
	["race.dwarf.heal.w08.013"] = {
		"Warmth spreading through the chest, like stepping in from the cold to the glow of a tavern hearth in Kharanos.",
		"There's the warmth back. Like coming in from the passes of Dun Morogh to a fire and a full mug.",
	},
	["race.dwarf.heal.w08.014"] = {
		"Hurt is the hammer and the body is the iron. Take the shaping well, and you come out harder.",
		"Each blow taken and mended makes the metal a shade tougher. So the smiths of Ironforge believe, and I'm in no position to argue.",
	},
	["race.dwarf.heal.w08.015"] = {
		"Stop squirming, {target}. The rams of Dun Morogh take mending better than you.",
		"Still, now. You'd think nobody had ever been mended by a dwarf before.",
	},
	["race.dwarf.heal.w08.016"] = {
		"The Light's as solid as any stone, {target}. Lean on it.",
		"There. The Light holds you up now, and the Light doesn't buckle.",
	},
	["race.dwarf.heal.w08.017"] = {
		"Mending others is like shoring a tunnel: you don't do it for thanks, you do it so nobody's buried.",
		"Keep the people standing and the work goes on. The same rule holds underground as anywhere.",
	},
	["race.dwarf.heal.w08.018"] = {
		"lays a broad hand on the wounded one's shoulder, firm as a mason checking a keystone.",
		"squints at the wound with professional disapproval, as if it had been badly built, and sets about fixing it.",
	},
	["race.dwarf.heal.w08.019"] = {
		"There you go, {target}. Mended and good for another round. The first one's on you.",
		"On your feet. A dwarf just patched you up, so the drinks are your treat later.",
	},
	["race.dwarf.heal.w08.020"] = {
		"Dwarves took to the Light the way we take to anything worth keeping: slowly, then for good. It doesn't fail me now.",
		"The Light keeps as steady a glow as the forges of Ironforge. Steady now, too.",
	},
	["race.dwarf.heal.w08.021"] = {
		"Stay behind me and stay upright, {target}. I'll keep you in one piece.",
		"Up you get. Nobody falls while I'm watching; with dwarves it's a point of pride.",
	},
	["race.dwarf.heal.w08.022"] = {
		"Healing's a craft like any other. Find the crack, clean it, fill it, and don't rush the work.",
		"Treat a wound like a flawed casting: find where it's weak, mend it properly, and don't skimp.",
	},
	["race.dwarf.heal.w08.023"] = {
		"Light, give this one back their strength. They've earned it.",
		"By the Light and a dwarf's stubbornness, you'll be fine.",
	},
	["race.dwarf.heal.w08.024"] = {
		"Hold still. I've a miner's steady hand; it's my patience that runs short.",
		"Done, {target}. Try not to need that again before I've had a drink.",
	},
	["race.dwarf.heal.w08.025"] = {
		"mutters a gruff word to the Light, the way a dwarf might speak to an old friend who's running late, and the wound begins to close.",
		"rests two thick fingers on the hurt and frowns hard until the glow takes hold.",
	},
	["race.dwarf.heal.w08.026"] = {
		"Easier to mend someone else than to sit still while you're mended. Dwarves make terrible patients and decent healers.",
		"Funny: a dwarf will take a hammer on the thumb without a word, but watching someone else bleed is another matter.",
		"Better them standing than me grieving. That's the whole of it.",
	},
	["race.dwarf.rezother.w08.001"] = {
		"Back you come. The mountain can keep its dead a while longer; this one's still needed.",
		"Up from the dark, like a miner hauled out of a collapse. Breathe. You're out.",
		"There. Whatever was down there, it's let you go. Don't look back at it.",
	},
	["race.dwarf.rezother.w08.002"] = {
		"Up. The Light's not done with you, and frankly, neither am I.",
		"On your feet. Dwarves don't leave anyone in the ground before their time.",
		"Welcome back. The next round's on you, for the trouble.",
	},
	["race.dwarf.travel.w08.001"] = {
		"A stone that always knows the way back. Of course it's a stone.",
		"Dwarves trust stone more than roads, and here's the proof sitting in my palm.",
		"Turn the stone and the road folds up behind me. Whoever thought of it must have been half dwarf.",
	},
]==])

NS:RegisterContextTexts("race:dwarf", "enUS", "base_life", [==[
	["death.dwarf.01"] = {
		"Someone... finish my ale...",
		"Take me... under the mountain... to my fathers...",
	},
	["rez.dwarf.01"] = {
		"The ancestors sent me back. They say the forge isn't cold yet.",
		"Feels like the morning after an Ironforge brawl. Did I at least win?",
	},
	["race.dwarf.levelup.w08.001"] = {
		"Harder, like iron after another quench. The forge isn't finished with me yet.",
		"Another layer of stone settled. A mountain grows like that too: slowly, and for good.",
	},
	["race.dwarf.levelup.w08.002"] = {
		"Stronger! Somebody tell the brewers; I'll be needing bigger mugs.",
		"A notch tougher. Ironforge had better start building its doorways wider.",
	},
]==])

NS:RegisterContextTexts("race:dwarf", "enUS", "base_exploration", [==[
	["zone.snow.03"] = {
		"Ah, the air of home! Cold keeps the blood awake.",
		"Hear that crunch underfoot? That's a proper song, that is.",
	},
	["muse.dwarf.01"] = {
		"Every stone in Ironforge has a name. My grandfather knew them all.",
		"Stone never lies. If a seam cracks, there was a reason.",
	},
	["race.dwarf.muse.001"] = {
		"Under Ironforge the Great Forge is roaring this very moment. I can almost feel the heat of it on the back of my neck.",
		"Wherever I stand, part of me still hears the Great Forge breathing, deep inside the mountain.",
		"The Great Forge never goes out. It's a comfort, knowing that, wherever the road has put me.",
	},
	["race.dwarf.muse.002"] = {
		"Too much sky up there. A proper ceiling of rock never hurt anybody.",
		"Open sky is fine for birds and elves. I like a roof I could knock on with my knuckles.",
		"Nobody in Ironforge ever had to look up and wonder what the weather had in mind.",
	},
	["race.dwarf.muse.003"] = {
		"The Explorers' League swears our beginnings are carved in some forgotten rock. I'd give a good deal to read that first line.",
		"Brann and his diggers are hunting for the story of how the dwarves were made. Strange, to be a riddle to yourself.",
		"Whoever shaped the first of us did it with patience. You can tell from the stubbornness they left in.",
	},
	["race.dwarf.muse.004"] = {
		"Rams. Stubborn, smelly, bad-tempered beasts. I miss them more than I'd ever tell one to its face.",
		"Any beast that climbs a cliff and tries to bite you on the way up is a proper mount. I mean the rams of Dun Morogh, naturally.",
		"Say what you like about rams: not one of them ever asked me where we were going.",
	},
	["race.dwarf.muse.005"] = {
		"Bronzebeard, Wildhammer, Dark Iron: one people under one mountain, once. Every dwarf still carries a splinter of that quarrel.",
		"We were a single kin before the hammers turned on each other. Some cracks no forge can weld shut.",
		"To the scholars the War of the Three Hammers is a chapter. To us it's a family table with chairs nobody sits in.",
	},
	["race.dwarf.muse.006"] = {
		"squints at the stitching of {g:his|her} own boots with a craftsman's frown, the way every dwarf is taught to judge a piece of work.",
		"tests the weight of {g:his|her} pack in one hand, frowning like a smith weighing an ingot.",
		"hums something low and tuneless, the kind of hum that carries well down a mine shaft.",
	},
	["race.dwarf.muse.007"] = {
		"King Magni sits the High Seat as if the throne had been carved around him. Say what you like, the mountain feels steadier with him in it.",
		"Magni Bronzebeard laughs louder than any king I've heard of, and drinks like a miner. A king like that you can respect without pretending.",
		"A king who knows the weight of a hammer. Whatever else they say of Magni, nobody calls him soft-handed.",
	},
	["race.dwarf.muse.008"] = {
		"Since Gnomeregan fell, Ironforge rattles and whistles with gnomish contraptions. I grumble about it, but the place would feel empty without them now.",
		"Tinker Town clanks without pause these days. Our little neighbors lost their home; the least we could do was lend them a corner of ours.",
		"The gnomes took a corner of Ironforge and filled it with whistles and sparks. Odd lodgers. Good ones, mostly.",
	},
	["race.dwarf.muse.009"] = {
		"Copper smells of old coins, tin of nothing much, and iron of honest work. Any dwarf could tell you that blindfolded.",
		"Put a lump of ore in my hand in the dark and I'll tell you what it is. That's not a gift, that's a childhood.",
		"Dwarf children learn the names of the seams before the names of the stars. Seems the right order to me.",
	},
	["race.dwarf.muse.010"] = {
		"Stubborn? I prefer 'built to last'. Same as the mountain.",
		"Folk call us stubborn. We just see no point in changing our minds when we were right the first time.",
		"Bend like a reed? No, thank you. Reeds don't hold up roofs.",
	},
	["race.dwarf.subzone_enter.001"] = {
		"{subzone}. Let's see what the ground here is made of.",
		"{subzone}. Decent footing, at least. A dwarf notices these things first.",
		"{subzone}. I'd wager there's a seam of something worth having under all this.",
	},
	["race.dwarf.landmark.w02.01"] = {
		"{landmark}. Before anything else I look at what it stands on and what it's built from. The rest is decoration.",
		"{landmark}. Somebody picked this ground and dug in. A dwarf respects that before anything else.",
	},
	["race.dwarf.subzone_enter.w02.01"] = {
		"stamps once on the ground of {subzone}, like someone knocking to hear what lies underneath.",
		"crouches to rub a pinch of the soil of {subzone} between finger and thumb, reading it like a ledger.",
	},
	["race.dwarf.landmark.w08.001"] = {
		"{landmark}. Somebody gave this place a name. A dwarf would have carved it over the door, deep enough to outlast the carver.",
		"{landmark}. Names painted on boards fade. Names cut in stone stay. I wonder which kind this one is.",
		"{landmark}. Good. A place with a name usually has a roof, and a roof usually has a cellar.",
	},
	["race.dwarf.landmark.w08.002"] = {
		"stops before {landmark} and studies every detail the way a dwarf studies another's work: slowly, thoroughly, and keeping any verdict private.",
		"takes the measure of {landmark} with a long, unhurried stare, as though counting every stone.",
		"gives {landmark} a curt, respectful nod, the greeting a dwarf keeps for any place that bears a name.",
	},
	["race.dwarf.muse.w08.001"] = {
		"Every tavern outside Khaz Modan pours something it calls ale. I drink it out of courtesy and judge it out of habit.",
		"Ale brewed away from the mountain tastes of water that never had to fight its way up through rock. Polite, but thin.",
		"I've yet to meet a foreign brewer who understood that ale ought to be chewed a little.",
	},
	["race.dwarf.muse.w08.002"] = {
		"I can't walk past a wall without checking the mortar. Most of the world is held together with hope and mud.",
		"Whoever laid most of the walls in this world never had a dwarf looking over their shoulder. It shows in the joints.",
		"A crooked doorframe bothers me more than a hungry wolf. The wolf, at least, means what it does.",
	},
	["race.dwarf.muse.w08.003"] = {
		"tugs a loose braid back into order and ties it off with a quick, practiced twist.",
		"runs a thumb along a braid, finds a knot gone slack, and redoes it without looking.",
		"unpicks a braid that has worked itself loose and plaits it again, quick and tight, as dwarves have done for longer than anyone remembers.",
	},
	["race.dwarf.muse.w08.004"] = {
		"Put me in a cave with a lamp and a bit of quiet, and I'll be calmer than any king on any throne.",
		"Rock overhead, rock underfoot, and my own breath coming back off the walls. That's the nearest thing to peace a dwarf knows.",
		"Give me a low ceiling and thick walls. Others would call it cramped; a dwarf calls it being held.",
	},
	["race.dwarf.muse.w08.005"] = {
		"The Wildhammer cover themselves in tattoos and sleep beside gryphons at Aerie Peak. Kin, certainly. Whether they're sensible is another matter.",
		"A Wildhammer will tell you the mountain is a cage. A Bronzebeard will tell you the sky is a draft. We've had that argument for centuries.",
		"The Wildhammer left the deep halls for the cliffs of the Hinterlands. Every time I meet one, I can't decide whether to pity them or envy them.",
	},
	["race.dwarf.muse.w08.006"] = {
		"The Dark Iron are dwarves too. That's the part that sits worst. Same stubbornness, same skill, pointed the wrong way.",
		"Under Blackrock, dwarves of our own blood keep forges burning for a lord of fire. I'd sooner face a dragon. A dragon, at least, isn't family.",
		"Every dwarf child hears of the Dark Iron sooner or later and asks the same thing: why. Nobody has a good answer, only old ones.",
	},
	["race.dwarf.muse.w08.007"] = {
		"If a gnome tells me a thing is perfectly safe, I take two steps back. If a gnome says it's dangerous, I take ten.",
		"Fond as I am of gnomes, I never stand downwind of their workbenches. Fondness has limits, and eyebrows are slow to grow back.",
		"Gnomes solve a problem by adding a rocket. Dwarves solve it by adding a wall. Each of us thinks the other reckless.",
	},
	["race.dwarf.muse.w08.008"] = {
		"Humans build fast and die young, and somehow their cities still stand. I'll never quite understand the trick.",
		"A human calls a thing old when it has seen three kings. A dwarf would call it barely broken in.",
		"Humans are always in a hurry. With lives that short I can't blame them, but they could at least let the mortar set.",
	},
	["race.dwarf.muse.w08.009"] = {
		"Night elves live in trees and call it architecture. I've kept quiet about it. Mostly.",
		"Ten thousand years, the elves say, and not one proper cellar to show for it.",
		"An elf will tell you the trees remember. Ask whether they remember the woodcutters, and the conversation ends.",
	},
	["race.dwarf.muse.w08.010"] = {
		"Troggs crawl up from the deep places like rot out of a bad beam. Somebody has to keep knocking them back down, and it's usually a dwarf.",
		"Every dwarf learns to listen for scratching under the floor. Troggs never knock first.",
		"Below every mine, likely enough, a trogg is wondering what's above. A dwarf keeps a lamp burning for that reason alone.",
	},
	["race.dwarf.muse.w08.011"] = {
		"The Explorers' League talks of makers, of titans who shaped the world. Maybe so. I'd still want to see the tool marks.",
		"If the League is right and greater hands shaped us out of stone, then stubbornness was in the recipe. Nobody can fault us for it.",
		"Titans, the scholars say. I'm a dwarf: I'll believe it once I've held the proof and weighed it.",
	},
	["race.dwarf.muse.w08.012"] = {
		"Show me any mountain in this world and I'll find something to like about it. Show me a marsh and we'll talk.",
		"Mountains are honest. They don't pretend to be anything but a great deal of rock, and they don't move to suit you.",
		"Mountains don't flatter anyone. Climb one and you'll learn exactly how strong your legs are. I like that in a thing.",
	},
	["race.dwarf.muse.w08.013"] = {
		"Bad air in a shaft has a taste: flat, like a coin left in water. Every dwarf learns it before it's needed.",
		"Seasoned miners judge a tunnel by the way a lamp burns. A flame that leans means the tunnel has something to tell you.",
		"A miner's first lesson: never trust a quiet tunnel. The second: never trust a noisy one either.",
	},
	["race.dwarf.muse.w08.014"] = {
		"The Thandol Span crosses a gorge so deep you could drop a stone and finish a mug before you heard it land. Dwarves built it. Of course we did.",
		"Folk who cross the Thandol Span look down once and then keep their eyes on the far side. The dwarves who built it looked down every day.",
	},
	["race.dwarf.muse.w08.015"] = {
		"The elders speak of Grim Batol the way you'd speak of a friend who went bad: low voice, short sentences, and a change of subject.",
		"Grim Batol was a dwarven hold once. The Wildhammer left it, the stories say, because something in the stone had gone wrong. Dwarves don't give up stone lightly.",
	},
	["race.dwarf.muse.w08.016"] = {
		"The Stonewrought Dam holds back a whole loch, and it has held longer than most kingdoms. Whenever I need to trust something, I think of that dam.",
		"Humans ask why the dam in Loch Modan doesn't break. A dwarf asks why on earth it would.",
		"Water is patient, but stone is more patient still. The dam is the proof, and every dwarf in Loch Modan knows it.",
	},
	["race.dwarf.muse.w08.017"] = {
		"Short? I'm the right height. Everyone else simply overshot.",
		"Tall folk hit their heads on every beam. I've never once had that trouble, and I don't plan to start.",
		"Next to a gnome I'm tall. I make a point of standing next to gnomes.",
	},
	["race.dwarf.muse.w08.018"] = {
		"We dwarves can wait out nearly anything: a siege, a winter, a bad king. We're built the way a cellar is built, for the long dark.",
		"Hurry is for folk who think the mountain will move if they don't. It won't. Take the time to do it right.",
		"Dwarves don't hurry the stone. It was here first and will be here after; it deserves the courtesy.",
	},
	["race.dwarf.muse.w08.019"] = {
		"Forgiving, my people can manage. Forgetting is a separate trade, and none of us was ever apprenticed to it.",
		"I'm keeping a list. Every dwarf keeps one. Mine is shorter than most, which is either a sign of good character or of a poor memory.",
		"Ask a dwarf whether a grudge is a burden. You'll hear it's more like an heirloom: heavy, and kept polished.",
	},
	["race.dwarf.muse.w08.020"] = {
		"Miners in Khaz Modan say that when one of us dies far from home, a friend should carry a stone back in their place. I've never asked who checks.",
		"A dwarf who falls far from the mountain should have a stone carried home for them: so the miners of Khaz Modan say. I'd ask for a heavy one.",
	},
	["race.dwarf.muse.w08.021"] = {
		"Not every dwarf kneels to the Light. But every dwarf knows what it is to tend a fire that mustn't go out, and that's halfway to faith already.",
		"Some of my people pray, some of them swear, and in a tight spot most do both in the same breath.",
		"My people trust what they can hold. The Light is the one thing many of them trust without holding it, and woe to anyone who smiles about it.",
	},
	["race.dwarf.muse.w08.022"] = {
		"Haggling with goblins is like mining a seam that keeps moving. You get something, but never what you came for.",
		"A goblin's smile costs nothing. Everything after the smile costs double.",
		"Goblins and dwarves both love a good bargain. The difference is that a dwarf wants the other side to walk away happy too. Mostly.",
	},
	["race.dwarf.muse.w08.023"] = {
		"Dwarves invented half the ways there are to make a loud noise, and we're proud of every one of them.",
		"Black powder: the finest thing my people ever poured into a barrel that wasn't ale. The smoke is just a bonus.",
		"Ask a dwarf how much powder to use and the answer is always 'a bit more'.",
	},
	["race.dwarf.muse.w08.024"] = {
		"goes very still for a moment, head cocked, as if listening for the creak of a beam somewhere deep underground.",
		"lays a flat palm on the nearest solid surface and waits, like a miner feeling for the tremor of a distant pick.",
	},
	["race.dwarf.muse.w08.025"] = {
		"Kharanos and the Thunderbrew Distillery. If I ever go missing, look there first, and bring a cup.",
		"In Kharanos, right now, somebody is tapping a fresh cask of Thunderbrew, and I'm not there. The world is unjust.",
		"Thunderbrew from Kharanos, the dwarves say, is the second-best reason to come home. Nobody agrees on the first.",
	},
	["race.dwarf.muse.w08.026"] = {
		"Dun Morogh teaches you to carry the cold like a pack: you stop noticing it, and only notice when it's gone.",
		"Anyone raised in Dun Morogh knows the difference between cold and the cold that bites. Most of the world never gets past the first kind.",
		"Folk from warmer lands shiver at the mere name of Dun Morogh. A dwarf only hears 'home', and feels something warm in the chest.",
	},
	["race.dwarf.muse.w08.027"] = {
		"raises an empty hand as if lifting a mug to someone absent, then lowers it with a grunt.",
		"wipes {g:his|her} mouth with the back of a hand out of pure habit, though nothing has been drunk.",
		"taps two fingers on {g:his|her} belt where a tankard might hang, then remembers there is none and sighs.",
	},
	["race.dwarf.muse.w08.028"] = {
		"Any steady sound and my hands start keeping time, as if an anvil were waiting for them somewhere. Footsteps, a drip, a heartbeat.",
		"There's a forge rhythm in every dwarf, the smiths say: strike, breathe, strike. I catch myself walking to it.",
	},
	["race.dwarf.muse.w08.029"] = {
		"Give a dwarf bread, cheese and something dark to wash it down, and you'll have a friend until the plate's empty. Then you'll need more bread.",
		"Food on the road is food. Only in Khaz Modan does it stick to your ribs and stay there for the season.",
		"A dwarf judges an inn by its bread. Soft bread means a baker in a hurry, and a hurried baker is a warning.",
	},
	["race.dwarf.muse.w08.030"] = {
		"I see a crack in the rock and think: iron, maybe, or tin. A dwarf's mind never quite stops prospecting.",
		"A glint in the rock and my fingers itch. Copper, mica or a rich vein: you never know until you look closer, and a dwarf always looks closer.",
	},
	["race.dwarf.muse.w08.031"] = {
		"If I go quiet for too long, check whether I'm well. Dwarves are many things, and silent is rarely one of them.",
		"My people talk at the top of their lungs because they learned to talk over a forge. That's our excuse, and we're keeping it.",
		"Whispering is a skill dwarves have heard of. We just never saw the use of it.",
	},
	["race.dwarf.muse.w08.032"] = {
		"Dwarves and deep water get along the way stone does with it: we sink, and we don't complain.",
		"Boats. A floor that moves and a roof made of sky. I can't think of a worse house.",
		"Dwarves crossed seas when they had to, the elders say, and kissed the stone of the far shore on landing.",
	},
	["race.dwarf.muse.w08.033"] = {
		"Ironforge pledged its hammers to the Alliance when the orcs came, and it has never taken them back. A dwarf's word weighs more than most kings' gold.",
		"We stood with the humans in the Second War because the orcs were in our mountains. We stay with them because a promise doesn't rust.",
	},
	["race.dwarf.muse.w08.034"] = {
		"When the orcs held Khaz Modan, the elders say, they worked our mines and burned our woods for their war. Some debts the mountain hasn't stopped counting.",
		"The veterans who fought the Horde across Khaz Modan talk about it sparingly, and always with their fists closed.",
	},
	["race.dwarf.muse.w08.035"] = {
		"My legs are short and the world is wide. It evens out: I simply walk longer than anyone else.",
		"Every road in this world was measured by somebody with longer legs. I've stopped taking it personally.",
		"Long-legged folk stride; dwarves plod. Plodders get there in the end, and with more breath to spare.",
	},
	["race.dwarf.muse.w08.036"] = {
		"Smoke from the wrong wood reminds me how far I am from a proper coal fire. Pine spits; coal sings.",
		"Wood fires are pleasant enough, but they don't hold their heat. A dwarf misses coal the way others miss a voice.",
	},
	["race.dwarf.muse.w08.037"] = {
		"If it's worth making, it's worth making so it outlives you. That's the whole of dwarven wisdom; the rest is ale talk.",
		"Build it once, build it right, and let the grandchildren argue over who built it.",
		"Anything that wobbles was made by somebody who stopped too soon. A dwarf would sooner skip a meal than stop too soon.",
	},
	["race.dwarf.muse.w08.038"] = {
		"A bed is a bed, but a bedroll on stone is where a dwarf truly sleeps. Soft things make my back suspicious.",
		"Feather mattresses are a human invention, and the sign of a people with too much time and too few rocks.",
	},
	["race.dwarf.muse.w08.039"] = {
		"The Wildhammer bond with a gryphon for life, the story goes. Anyone who's watched a gryphon chew through a saddle strap knows what a life of patience that must be.",
		"A Wildhammer and a gryphon: two creatures who'd rather be up in the sky and argue with you from there.",
	},
	["race.dwarf.muse.w08.040"] = {
		"sniffs the air, frowning, as if trying to tell iron from tin by smell alone.",
		"picks up a pebble, turns it over, and pockets it with the air of someone who has seen promise in worse.",
		"kicks a loose stone, watches how it rolls, and makes a quiet note of the lay of the land.",
	},
	["race.dwarf.muse.w08.041"] = {
		"rolls {g:his|her} shoulders the way a dwarf does before lifting something heavy, though there is nothing to lift.",
		"cracks {g:his|her} knuckles one by one, unhurried, like a smith counting rivets.",
	},
	["race.dwarf.muse.w08.042"] = {
		"pats the pouch at {g:his|her} belt to hear the reassuring clink of coin, then nods, satisfied with the music.",
		"weighs {g:his|her} purse in one palm and counts the coins inside by heft alone, without opening it.",
	},
	["race.dwarf.muse.w08.043"] = {
		"A mug of stout cures nothing. It just makes the cure feel less urgent.",
		"Dwarven medicine: rest, red meat and a stout. If that fails, a second stout.",
		"Every injury feels smaller after a stout. The injury disagrees, but it's outvoted.",
	},
	["race.dwarf.muse.w08.044"] = {
		"Dwarves keep their histories the way they keep their halls: carved deep, so nobody can scrub them out. Even the parts we'd like to.",
		"Most dwarves can recite the deeds of a great-great-grandsire before the names of their neighbors. Priorities.",
	},
	["race.dwarf.muse.w08.045"] = {
		"You can tell a lot about folk by how they treat stone. Those who carve it with care usually treat their friends the same way.",
		"Granite forgives nothing and remembers every blow. I've known people like that. Good people, mostly, so long as you never hit them.",
	},
	["race.dwarf.muse.w08.046"] = {
		"In Ironforge there's a seat at a long table that stays warm for every dwarf on the road. That's what the mountain is for.",
		"However far I wander, the gate of Ironforge stands open for a dwarf. Knowing that makes the road lighter.",
		"Wherever I end up, there's a mountain that counts me as one of its own. Not every traveler can say as much.",
	},
	["race.dwarf.muse.w08.047"] = {
		"Wood. The whole world loves wood. It burns, it rots, it warps in the damp. Give me a lintel of granite and it'll stand ten generations.",
		"Trees are fine. Trees are lovely. But nobody ever dug anything worth keeping out of a tree.",
	},
	["race.dwarf.muse.w08.048"] = {
		"A dwarf doesn't run from trouble. We back away from it slowly, at a dignified pace, while working out how to hit it.",
		"Retreat is a word we keep in the language for visitors.",
		"Dwarves have a saying about running away. It's very short, and nobody would write it down.",
	},
	["race.dwarf.muse.w08.049"] = {
		"The world beyond the mountain is quieter than a dwarf expects. No hammers in the walls, no voices booming down a hall. It takes some getting used to.",
		"Away from the forges, silence grows thick enough to lean on. A dwarf has to whistle now and then, just to keep it honest.",
	},
	["race.dwarf.muse.w08.050"] = {
		"Gold is pretty, but it's soft. A dwarf respects iron more and admires gold in secret, like a bad habit.",
		"Folk think dwarves love gold. We love what gold buys: good ale, good steel and a long silence from creditors.",
	},
	["race.dwarf.muse.w08.051"] = {
		"Pound for pound, nothing in the Alliance outlifts a dwarf. Not a horse, not a cart, and certainly not an elf.",
		"Give a dwarf a keg and a flight of stairs and you'll see two talents at once: hauling, and complaining the whole way up.",
	},
	["race.dwarf.muse.w08.052"] = {
		"Stone carries sound farther than air. Put an ear to the rock and the world tells you what's coming: footsteps, water, sometimes worse.",
		"Miners say rock talks to those who listen low enough. I've only ever heard creaks, never words. Maybe I'm not listening low enough.",
	},
	["race.dwarf.muse.w08.053"] = {
		"Dwarves go gray slowly and complain about it quickly.",
		"Among dwarves a gray braid is a medal. Nobody earns one by sitting still.",
		"My people count age in gray hairs and good stories. The second count matters more.",
	},
	["race.dwarf.muse.w08.054"] = {
		"Whenever I pass a ruin I wonder whether the Explorers' League has been through. If not, I'm half tempted to take the notes myself.",
		"A tumbled wall, a carved stone half sunk in the dirt: a dwarf can't pass that by without a long look. The League has ruined us all for walking past.",
	},
	["race.dwarf.muse.w08.055"] = {
		"The siege engines of the Second War rolled out of dwarven forges with gnomish gears in their bellies. Neither people will say who did the hard part.",
		"Dwarven iron and gnomish cleverness: together they built things that made the Horde think twice. Apart, they argue about the bolts.",
	},
	["race.dwarf.muse.w08.056"] = {
		"Dwarves don't weep in public. We go and hit something hard for a while, then come back and buy the next round.",
		"Grief among my people sounds like a hammer working late. Nobody asks what's being made.",
	},
	["race.dwarf.muse.w08.057"] = {
		"However far I go, there's rock under every road. Dig deep enough anywhere and you reach the same stone that holds up Ironforge. That's a comfort.",
		"The world is only a thin skin of grass and dirt over a great deal of honest rock. A dwarf never forgets what's underneath.",
	},
	["race.dwarf.muse.w08.058"] = {
		"Dark Iron raiders hold Dun Modr at the north end of the Wetlands, close enough to the Thandol Span to put every honest dwarf on edge.",
		"Dun Modr belongs to the Dark Iron now. A dwarven hold, held by dwarves, and still a loss. That's our kind of riddle.",
	},
	["race.dwarf.muse.w08.059"] = {
		"Bah. If it can't be fixed with a hammer, it wasn't worth fixing.",
		"Hmph. The world would run smoother if more of it were built by dwarves and fewer of its plans were drawn by elves.",
		"Hmph. Elves call it patience when they wait a century. Dwarves call it a slow afternoon.",
	},
	["race.dwarf.muse.w08.060"] = {
		"Measure twice, strike once. It works for stone, for iron, and for most of the trouble I meet.",
		"Every apprentice in Ironforge hears it first: look at the grain before you swing. I've found it holds for people too.",
	},
	["race.dwarf.muse.w08.061"] = {
		"The mountaineers patrol the passes of Khaz Modan in every season the mountains can throw at them. I raise a mug to them whenever I remember.",
		"The mountaineers of Ironforge keep the roads clear of troggs and worse, so the rest of us can complain about the roads. Thankless work. Someone ought to thank them.",
	},
	["race.dwarf.muse.w08.062"] = {
		"Humans learned to dig from us and to drink from us. They're better at one of those than the other.",
		"The masons of Stormwind picked up a trick or two from dwarves. They'll admit it, after the third mug.",
	},
	["race.dwarf.muse.w08.063"] = {
		"A dwarf says 'not bad' and means 'magnificent'. Foreigners never learn the exchange rate.",
		"If a dwarf calls your work 'sound', frame it. We don't hand out bigger praise.",
		"Praise from a dwarf comes in grunts. One grunt is politeness. Two is high honor. Three, and somebody's buying you a drink.",
	},
	["race.dwarf.muse.w08.064"] = {
		"Dun Algaz guards the road between Loch Modan and the Wetlands. Every pass in Khaz Modan has a gate, or the ruin of one. We never trusted an open door.",
		"Khaz Modan is a land of gates: on the passes, on the dams, on the mines. A dwarf likes to know which side of a door the trouble is on.",
	},
	["race.dwarf.muse.w08.065"] = {
		"Stars. Pretty enough. The miners of Dun Morogh say each one is a lantern somebody forgot to put out.",
		"A whole sky of little lights, and not one of them gives off any heat. The elves can keep them; I'll take a brazier.",
	},
	["race.dwarf.muse.w08.066"] = {
		"Snow. Finally a weather that knows what it's doing.",
		"Snow underfoot and cold in the lungs. Anywhere in the world, snow makes a dwarf feel the next valley over might be Dun Morogh.",
	},
	["race.dwarf.muse.w08.067"] = {
		"Rain. In a proper hall, water only comes through the ceiling if somebody cut it badly.",
		"Water falling out of the sky, and no ceiling to stop it. The surface world really hasn't thought things through.",
	},
	["race.dwarf.muse.w08.068"] = {
		"Rock overhead once more. My shoulders drop an inch, the way other folk's do when they see the sky.",
		"Tunnels and stone. Others peer into the dark; I read the walls.",
	},
	["race.dwarf.muse.w08.069"] = {
		"Forest all around and not a stone in sight worth the name. I feel like a fish on a tabletop.",
		"Trees, roots, more trees. Lovely for elves. For a dwarf it's like living inside a very large salad.",
	},
	["race.dwarf.muse.w08.070"] = {
		"Steep ground and bare rock. Any range like this is kin to Khaz Modan, and a dwarf greets kin.",
		"My legs know a slope like this before I do. Mountain air tastes the same wherever it's breathed: of stone and of home.",
	},
	["race.dwarf.muse.w08.071"] = {
		"Sand. Stone that gave up. I can't bring myself to respect it.",
		"Dust and heat and not a cool cellar for leagues. A dwarf in the desert is a barrel left out in the sun.",
	},
	["race.dwarf.muse.w08.072"] = {
		"Mud to the knees. For a dwarf that's mud to the belt, and I'll thank nobody to mention it.",
		"Swamp. The ground won't hold a footing, let alone a wall. I've never trusted earth that moves when you stand on it.",
	},
	["race.dwarf.muse.w08.073"] = {
		"Dwarven runes are all straight lines, the scribes of Ironforge say, because they were meant to be cut, not painted. Even our letters are built to last.",
		"A dwarf's signature is a mark cut into something hard. Ink is for people who expect to change their minds.",
	},
	["race.dwarf.muse.w08.074"] = {
		"Darnassus is a long voyage and a longer climb from any honest stone. They say it's beautiful. They say the same about clouds.",
		"Elves build their city in a tree on an island at the edge of the world. Dwarves build theirs inside a mountain. Each of us thinks the other is hiding.",
	},
	["race.dwarf.muse.w08.075"] = {
		"When a dwarf goes quiet over a mug, leave them be. They're not sulking. They're working something out, slowly, the way we work stone.",
		"Some thoughts have to be worked cold, blow after blow, without a fire to make them easy.",
	},
	["race.dwarf.muse.w08.076"] = {
		"Dwarven bootmakers put a double sole on everything. Elsewhere they call that heavy. We call it finished.",
		"A good pair of boots outlasts three roads and two arguments with the cobbler. Any dwarf will tell you so.",
	},
	["race.dwarf.subzone_enter.w08.001"] = {
		"runs a hand along the nearest beam or stone at the edge of {subzone}, judging the work by touch alone.",
		"takes in {subzone} with one sweep of the eyes and, before anything else, looks at what it all rests on.",
		"walks into {subzone} with a craftsman's squint, as if pricing the whole place by the cartload.",
	},
	["race.dwarf.subzone_enter.w08.002"] = {
		"{subzone}. First question: where would I put a door if I had to hold this place. Second question: where's the ale.",
		"{subzone}. Good stone or bad, I'll know within a dozen steps.",
		"{subzone}. If anyone here brews, I'll find them. A dwarf's nose for ale is a fine guide.",
	},
	["race.dwarf.subzone_enter.w08.003"] = {
		"{subzone}. Hm. Seen sturdier. Seen worse.",
		"{subzone}. It'll do, so long as nothing falls on me.",
		"{subzone}. A dwarf or two could straighten it out.",
	},
	["race.dwarf.subzone_enter.w08.004"] = {
		"{subzone}. Under every name on a map there's rock that never cared what it was called.",
		"{subzone}. Up top, names come and go. Down in the stone, nothing has changed in an age.",
		"{subzone}. Every place sits on older places. A dwarf feels the weight of all of them.",
	},
	["race.dwarf.subzone_enter.w08.005"] = {
		"takes a long look around, eyes going first to the ground, then to anything that might serve as cover, then, hopefully, to anything that looks like a tavern.",
		"sizes the place up in the dwarven order: footing, shelter, something to drink.",
		"stops, plants both heels and rocks on them once, as if testing a plank before trusting it.",
	},
	["race.dwarf.subzone_enter.w08.006"] = {
		"{subzone}. I check the slope of the ground out of habit. Water runs downhill, and so does trouble.",
		"{subzone}. Which way would a cave-in fall here? A useless question most places, and I ask it anyway.",
		"{subzone}. Where's the high ground, where's the dry ground. Then I can start enjoying myself.",
	},
	["race.dwarf.subzone_enter.w08.007"] = {
		"{subzone}. One more name to tell them about, back in Ironforge.",
		"{subzone}. Somebody in Kharanos will want to hear about this.",
		"{subzone}. Worth a line in a letter home, if I ever write one.",
	},
	["race.dwarf.subzone_enter.w08.008"] = {
		"{subzone}. If this ground could talk it would tell of floods and quakes and slow ages. Rock is a poor gossip, but an honest one.",
		"{subzone}. The layers under my boots took longer to settle than any kingdom has lasted.",
	},
	["race.dwarf.subzone_enter.w08.009"] = {
		"glances up at whatever passes for a ceiling in {subzone}, and seems to find it wanting.",
		"takes in {subzone} with a slow nod, the kind a mason gives to work that is merely acceptable.",
	},
	["race.dwarf.subzone_enter.w08.010"] = {
		"{subzone}. Somebody dug here once, or should have.",
		"{subzone}. Solid underfoot or not? A dwarf's heels always want to know.",
		"{subzone}. Fair ground. Fairer still if somebody laid a few flagstones.",
	},
	["race.dwarf.subzone_enter.w08.011"] = {
		"{subzone}. Looks like the sort of place where a sensible dwarf would sink a well, a shaft and a brewery, in no particular order.",
		"{subzone}. Under here there's a cellar waiting to be dug. I can feel it.",
	},
	["race.dwarf.subzone_enter.w39.city.001"] = {
		"{subzone}. My people would have cut the name in stone first and argued about the place afterward.",
		"I judge a name by how it would sit on a lintel. {subzone}: I've seen worse ones carved, and by better masons.",
	},
]==])

NS:RegisterContextTexts("race:dwarf", "enUS", "base_social", [==[
	["greet.dwarf.01"] = {
		"Hail! Thirsty? I am. I always am.",
		"Ho there! Coming down from the mountain or heading up? Either way, it's uphill.",
	},
	["bye.dwarf.01"] = {
		"May the stone hold firm under your feet and the forge keep your heart warm!",
		"Come back soon! And next time, the drinks are on you.",
	},
	["toast.dwarf.01"] = {
		"For Ironforge, for our fathers' fathers, and for the second round!",
		"To the mountain that made us, and the brewer who puts us back together every night!",
	},
	["race.dwarf.farewell.w08.001"] = {
		"Go well, and may every road you take have solid rock beneath the mud.",
		"Safe travels. If you're ever in Ironforge, ask for me in any tavern; one of them will know.",
	},
	["race.dwarf.farewell.w08.002"] = {
		"Off with you, then. And don't go getting killed; I'll not drink to your memory alone.",
		"Right, that's me away. Mind your footing, and mind your purse in human towns.",
	},
	["race.dwarf.greet.w08.001"] = {
		"Hail, and well met. You look like you could use a sit and a drink, and I'm the dwarf to arrange both.",
		"Hail! Hands where I can shake them. That's how we greet under the mountain.",
		"Well met, well met. Khaz Modan says hello, loudly, as always.",
	},
	["race.dwarf.greet.w08.002"] = {
		"There you are! Good. Come stand by me as if we were at the Great Forge, and tell me the news.",
		"Ah, a friendly face! My day was dull as a slag heap until now.",
		"Hail! Sit, sit. Talk goes better with your boots off the road.",
	},
	["race.dwarf.jest.w08.001"] = {
		"A dwarf walks into a tavern. Then out, then in again: that's how we check the ale's still there.",
		"Somebody asked a dwarf how deep the mine went. 'Till the ale runs out,' says he, 'then a bit further, to find more.'",
	},
	["race.dwarf.jest.w08.002"] = {
		"Gnomes build things that explode. Dwarves build things that don't. Somehow we're the dull ones.",
		"A dwarf's idea of a light snack is anything you can lift with one hand.",
	},
	["race.dwarf.pray.w08.001"] = {
		"Light keep us, and the stone hold over us, and the deep places stay quiet a while longer.",
		"To the earth that bore us and the Light that finds us even down there: watch over the halls, and the folk in them.",
		"The old miners raise a cup to the rock before a long dig. No cup to hand, so take the words: hold, and let us pass.",
	},
	["race.dwarf.thanks.w08.001"] = {
		"My thanks. Give me your hand; where I come from, a debt is sealed with a grip, and mine's a strong one.",
		"Thank you kindly. That's a favor I'll repay in stone, not in words.",
		"Much obliged. I don't say it often, so mind you hear it properly.",
	},
	["race.dwarf.thanks.w08.002"] = {
		"Thanks. There, I said it. Don't make me say it twice; it's bad for a dwarf's reputation.",
		"Aye, thanks. Now let's both pretend I'd have managed alone.",
	},
]==])

NS:RegisterContextTexts("race:dwarf", "enUS", "base_memory", [==[
	["mem.ret.dwarf.w08.001"] = {
		"{zone} once more. I know its ground now, the way you know a tunnel walked in the dark: by how it answers underfoot.",
		"Back on ground I've walked before. A dwarf remembers a place by its footing, and this footing remembers me.",
		"I know {zone} already. The stones haven't moved. Stones rarely do; that's why I trust them.",
	},
]==])

NS:RegisterContextTexts("race:dwarf", "enUS", "base_relations", [==[
	["race.dwarf.relation_player.001"] = {
		"{other}. A debt is cut into a dwarf's memory like a rune into stone. This one's still there, sharp as the day it was made.",
		"There goes {other}. I owe them, and a dwarf keeps that kind of tally longer than any ledger.",
		"{other}. Owed, and not forgotten. The mountain doesn't forget its debts either.",
	},
	["race.dwarf.thanks.001"] = {
		"My thanks. Look me up in Ironforge some day and the first round's on me.",
		"Much obliged. Dwarves keep long accounts, and you've just gone into the good column.",
	},
	["race.dwarf.relation_player.w02.01"] = {
		"{other}! I'd share my last keg with someone like that, and a dwarf doesn't say such things lightly.",
		"There's {other}. Some friendships are like good masonry: no mortar showing, and they hold.",
	},
	["race.dwarf.relation_npc.w08.001"] = {
		"A merchant I know. A dwarf remembers honest weights longer than names, and I remember these.",
		"Ah, this one. I keep a tally of every trader who ever short-weighted me. This name isn't on it.",
		"A known counter. Good. I'll still bite the coins, but only out of habit.",
	},
	["race.dwarf.relation_player.w08.001"] = {
		"{other}. I'd go down a dark shaft with that one holding the rope, and not look up once.",
		"There's {other}. Some people you test like a tunnel roof, tapping as you go. With that one I stopped tapping long ago.",
		"{other}. Sound as bedrock.",
	},
	["race.dwarf.relation_player.w08.002"] = {
		"{other}! Now there's someone I'd let choose the next round. That's high praise from a dwarf.",
		"Ha, {other}. Some company goes down like a good stout: smooth, and you want another.",
		"{other}! There, the day's mended.",
	},
	["race.dwarf.relation_player.w08.003"] = {
		"{other}. Dwarves forgive slowly, if at all. I'm still somewhere around the 'if at all'.",
		"There's {other}. Even a mountain wears down in the end, they say. My grudge is cut from better stone.",
		"{other}. Hmph.",
	},
	["race.dwarf.relation_player.w08.004"] = {
		"{other}. I'll be polite, and I'll keep a hand on my pack the way miners keep an ear on the timbers.",
		"There's {other}. A dwarf can smell bad air in a tunnel. I'm smelling something now.",
	},
	["race.dwarf.relation_player.w08.005"] = {
		"{other}. Whatever that one does, I'll do it heavier, longer and with less complaining.",
		"There's {other}. A rival is a whetstone: hard on you, and good for the edge.",
		"{other}. Right. Sleeves up.",
	},
	["race.dwarf.relation_player.w08.006"] = {
		"{other}. We've stood in the same line with trouble coming at us. Among dwarves, that makes you near enough to kin.",
		"There's {other}, who fought at my side. A dwarf needs no second introduction after that.",
	},
	["race.dwarf.relation_player.w08.007"] = {
		"{other}! A long while, that. Long enough to work out a vein and find a new one.",
		"There's {other}, after all this time. Dwarves are patient with absences. Mostly.",
	},
	["race.dwarf.relation_player.w08.008"] = {
		"{other}! Mountain blood, and a friend besides. We'll want a table; there's catching up to do.",
		"There's {other}. Two dwarves meeting far from Ironforge: that's a homecoming, whatever the distance.",
		"{other}. Same mountain, same stubbornness. Good to see.",
	},
	["race.dwarf.relation_player.w08.009"] = {
		"{other}. We've traded before. I remember the weight of every coin, as any dwarf would.",
		"There's {other}. Fair dealer, as I recall. I've checked those sums since, and they still add up.",
	},
	["race.dwarf.relation_player.w08.010"] = {
		"{other}. Some quarrels set like mortar. This one set long ago, and nothing short of a hammer will shift it.",
		"There's {other}. The War of the Three Hammers ended, the old ones say. Not every feud heard the news.",
		"{other}. Steady, now.",
	},
]==])

NS:RegisterContextTexts("race:dwarf", "enUS", "base_context", [==[
	["race.dwarf.npc_meet.001"] = {
		"The first thing I check in any inn is the cellar door. A good cellar, and the rest forgives itself.",
		"An inn is only as good as its kegs. Let's see what this keeper keeps below.",
	},
	["race.dwarf.npc_meet.002"] = {
		"Workmanship first, prices after. A dwarf never buys the other way round.",
		"Let's have a look at the goods. Prices are talk; good work doesn't need any.",
	},
	["race.dwarf.other_action.001"] = {
		"A party? Count me in. Every expedition needs someone who can tell rock from rubbish.",
		"Aye, I'll come along. A dwarf in the group is like a good lamp in the mine.",
	},
	["race.dwarf.npc_meet.w02.01"] = {
		"A banker. My people trust two things: stone vaults and their own counting. Let's see how this one counts.",
		"Gold kept in someone else's vault. Every dwarf knows the itch: you want to go down and check on it yourself.",
		"A vault and a keeper for it. Good. I'll still count everything twice, as a dwarf should.",
	},
	["race.dwarf.other_action.w02.01"] = {
		"A duel? Gladly. Swing as hard as you like; stone takes a while to notice.",
		"A bout for sport? Aye, I'm in. Just don't go crying to the innkeeper after.",
	},
	["race.dwarf.npc_meet.w08.001"] = {
		"Whatever's on tap, and none of the thin stuff. I can tell, you know. A dwarf always can.",
		"Pour me the darkest you've got. If I can see the bottom of the mug, it isn't ale, it's a rumor.",
		"Something dark and heavy, in the biggest mug on the shelf. Road water has been thin as gossip.",
	},
	["race.dwarf.npc_meet.w08.002"] = {
		"Low beams, thick walls, a fire somebody has fed all day. Some inns are nearly a cave, and I mean that as praise.",
		"A bench by the hearth and my back to good stone. Away from Ironforge, that's as near home as the world gets.",
		"Warm, close and a little smoky. Put a forge in the corner and I'd never leave.",
	},
	["race.dwarf.npc_meet.w08.003"] = {
		"Three words and a mug set down hard. This keeper would fit right in at Kharanos.",
		"No smile, no chatter, honest measure. Half the innkeepers under the mountain talk exactly like this, and I like them all.",
	},
	["race.dwarf.npc_meet.w08.004"] = {
		"One of ours behind the bar! Then I needn't explain what I mean by a proper head on the ale.",
		"A dwarf keeping the house. Good. Pour as you'd pour at home, and I'll pay as I'd pay at home.",
		"Ah, a keeper from the mountain. Is there a cask from Dun Morogh hiding back there, by any chance?",
	},
	["race.dwarf.npc_meet.w08.005"] = {
		"First I tap it, then I weigh it in my hand, then I listen. Only after that do I ask the price.",
		"Rivets, seams, the temper of the metal. A merchant can talk all day; it's the goods that have to talk to me.",
		"Let me turn it over. My people can tell a bad weld by the sound it makes when you knock on it.",
	},
	["race.dwarf.npc_meet.w08.006"] = {
		"That might pass for a fair price among humans. Among dwarves it's where the haggling starts.",
		"I'll give you half, and a story about the mines. Trust me, the story's worth the other half.",
	},
	["race.dwarf.npc_meet.w08.007"] = {
		"A gnome's stall. Since Gnomeregan fell, they sell the way they build: fast, clever, and a touch too eager.",
		"Gnomish goods. Half of Ironforge runs on their tinkering these days, and the other half pretends it doesn't.",
		"The gnomes lost their city and kept their wits. I'll buy something, if only to keep a good stall standing.",
	},
	["race.dwarf.npc_meet.w08.008"] = {
		"Lesson time. The old masons say you learn a craft the way you cut stone: slowly, along the grain, never against it.",
		"Lessons. A dwarf learns stubbornly, which is to say once, and for good.",
		"Teach me well and I'll not need telling twice. Slow to learn and slower to forget: that's my people.",
	},
	["race.dwarf.npc_meet.w08.009"] = {
		"Bark away. Dwarves talk over anvils all day long; a loud teacher only sounds like home.",
		"Few words, plenty of hammer. That's how it's taught under the mountain, and it suits me fine.",
	},
	["race.dwarf.npc_meet.w08.010"] = {
		"Up there with nothing under my boots but wind. A dwarf belongs under the mountain, not above it. Still, it's quicker.",
		"Flying. My stomach and I have a pact: it keeps quiet until we land, and I feed it something heavy afterward.",
		"The Wildhammer take to the sky as if it were a hall they owned. The rest of us grip the saddle and count the peaks.",
	},
	["race.dwarf.npc_meet.w08.011"] = {
		"A gryphon, and a dwarf to handle it. Good. Tell the beast I'm heavier than I look and twice as stubborn.",
		"Mountain folk at the roost. Pick me a gryphon with a strong back and a short memory.",
	},
	["race.dwarf.npc_meet.w08.012"] = {
		"I'll be wanting to see the lock. Not open it, mind, just look at it. A dwarf likes to know who did the ironwork.",
		"Keep my things dry, and keep my ore apart from my gold. Those two don't get along.",
	},
	["race.dwarf.npc_meet.w08.013"] = {
		"Speak plainly and I'll answer plainly. A dwarf's word is short, but it carries weight.",
		"Out with it. If it wants strong arms and a thick skull, you've found the right folk.",
		"Trouble, is it? Lay it on the table. We'll look it over the way a miner looks over a crack.",
	},
	["race.dwarf.npc_meet.w08.014"] = {
		"One of ours, asking for help. You don't say no to that. Not if you mean to drink in Ironforge with your head up.",
		"When a dwarf asks for a hand, it's because both of theirs are already full. I'll listen.",
	},
	["race.dwarf.npc_meet.w08.015"] = {
		"Humans and their troubles, always in a hurry. I suppose that's what seventy-odd years does to a people.",
		"Humans ask for help as if the world might end by suppertime. To be fair, now and then it nearly has.",
	},
	["race.dwarf.npc_meet.w08.016"] = {
		"Cheerful, aren't we? Careful, laughter's catching, and I haggle better when I'm grumpy.",
		"Smile all you like. A dwarf can grin and count at the same time; we practice at weddings.",
	},
	["race.dwarf.npc_meet.w08.017"] = {
		"An elven inn. The rooms will be airy and the ale will be... well. Let's be polite about the ale.",
		"Night elf hospitality: soft voices, open windows, and not one decent keg in sight. I'll manage.",
		"Elves are gracious hosts. I only wish they'd build a ceiling a dwarf can't see the sky through.",
	},
	["race.dwarf.npc_meet.w08.018"] = {
		"laughs along with {other} and brings a broad fist down on the counter, hard enough to rattle the mugs.",
		"answers the grin behind the counter with a deep dwarven laugh that fills the room up to the rafters.",
	},
	["race.dwarf.npc_meet.w08.019"] = {
		"This one loves coin nearly as much as a dwarf does. Nearly. We'll see who blinks first.",
		"A merchant with a miser's eyes. Back under the mountain we'd call that a respectable trade.",
		"Sharp prices and a sharper smile. Fine by me: I can squint at a coin as long as any goblin.",
	},
	["race.dwarf.npc_meet.w08.020"] = {
		"No need for all the bowing. I'm a dwarf, not a duke. Tell me what's wrong.",
		"Fine words. I'd sooner have a plain map and a plain answer, if it's all the same to you.",
	},
	["race.dwarf.npc_meet.w08.021"] = {
		"Mountain folk at the vault. Good. Gold sleeps better when someone who understands stone is minding it.",
		"One of ours keeping the strongboxes. That's one less thing to lie awake over.",
	},
	["race.dwarf.npc_meet.w08.022"] = {
		"A teacher from the mountain. Show me how it's done in Ironforge, and I'll not shame it.",
		"Teach me the way they teach at home: hard, plain, and twice over if I'm thick about it.",
	},
	["race.dwarf.other_action.w08.001"] = {
		"A trade, is it? Let me see it in good light. I don't buy ore on its reputation.",
		"Aye, let's deal. Fair weight on both sides, and no sulking after.",
		"Trade? Gladly. Mind, a dwarf weighs coin with the eyes first and the scales second.",
	},
	["race.dwarf.other_action.w08.002"] = {
		"Taken on, then. Once a dwarf shoulders a load, setting it down halfway is a shame there's no living down.",
		"Another job. Good. Idle hands were never welcome under the mountain.",
		"Fine, it's mine now. I'll follow it like a seam of iron: to the end, or until the rock says otherwise.",
	},
	["race.dwarf.other_action.w08.003"] = {
		"answers the gesture by raising an imaginary mug, then drains it to the bottom with great ceremony.",
		"returns the gesture with a broad nod and a thumbs-up that could crack walnuts.",
		"lifts a broad hand in reply, palm out, like a miner signaling all clear down the tunnel.",
	},
	["race.dwarf.other_action.w08.004"] = {
		"A bout between friends! Swing hard, I'll take it as a compliment. Dwarves bruise; they don't crack.",
		"Ha! Done. And when it's over, I'll tell the whole tavern how close it was.",
		"Friends make the best sparring. Mind the knees; I'm built low for a reason.",
	},
	["race.dwarf.other_action.w08.005"] = {
		"Gnomes call, dwarves come. As it should be. You do the thinking, I'll stand in front of it.",
		"Aye, I'll come. Gnomes and dwarves: same mountain, same tram. Lead on.",
	},
]==])

NS:RegisterContextTexts("race:dwarf", "enUS", "base_world", [==[
	["race.dwarf.journey.001"] = {
		"The Wildhammer were born to this. Me, I was born to have a floor under my boots.",
		"Hold tight, dwarf. The ground's still down there; it's just in no hurry to catch you.",
		"Stone below, wind all around, and nothing in between but straps and hope.",
	},
	["race.dwarf.quest_complete.001"] = {
		"Finished. Not pretty, maybe, but sound. A dwarf would always rather have sound.",
		"Job's done. I'd stamp my maker's mark on it, if I had one.",
		"Every task is a piece of work. This one will hold.",
	},
	["race.dwarf.quest_complete.002"] = {
		"Done! If the Explorers' League ever asks, I want this one written down properly.",
		"Another tale for the hearth back home. It'll grow a little every time I tell it.",
		"Finished. Somebody fetch a chronicler; my memory improves with every retelling.",
	},
	["race.dwarf.quest_complete.003"] = {
		"dusts off {g:his|her} hands with two firm claps, like a miner at the end of a shift.",
		"gives a short, satisfied nod and tucks the matter away, the way a smith racks a finished tool.",
		"rolls {g:his|her} shoulders like someone setting down a full hod of stone.",
	},
	["race.dwarf.quest_progress.001"] = {
		"One more cart of ore up the shaft. Plenty still down there, mind.",
		"Progress, stone by stone. The halls of Ironforge weren't carved in an afternoon either.",
	},
	["race.dwarf.journey.w02.01"] = {
		"Down, and the ground stays put. That's the whole of my opinion on flying.",
		"Solid ground again. Flying's for birds and fools, and today I was both.",
	},
	["race.dwarf.journey.w08.001"] = {
		"The ground lets go of my boots. A dwarf and the earth have an understanding, and this breaks it.",
		"Up. Every instinct I own is shouting that rock belongs right beneath me, not a long way below.",
		"Off the ground once more. I'll count the straps, then count them again, then pretend I'm not counting.",
	},
	["race.dwarf.journey.w08.002"] = {
		"grips the saddle with both hands and keeps {g:his|her} eyes fixed straight ahead, jaw set like a closed gate.",
		"settles into the saddle with the grim patience of a dwarf who has decided not to look down.",
		"holds on as the ground drops away, muttering something that might be a prayer and might be a list of complaints.",
	},
	["race.dwarf.journey.w08.003"] = {
		"Steady, beast. Neither of us wants to find out what a dwarf weighs from this high.",
		"Up we go. If I come down early, tell them it was the flight's fault, not mine.",
		"Fly straight, and I'll say only kind things about you at the inn.",
	},
	["race.dwarf.journey.w08.004"] = {
		"From up here the land looks untouched, every hill whole and unmined. A dwarf can't help counting what lies under them.",
		"The world from above is all surface and no depth. I know better; I know what the hills keep underneath.",
	},
	["race.dwarf.journey.w08.005"] = {
		"Whoever first strapped a dwarf to a flying beast must have lost a wager. I'd like a word with them.",
		"Let the beast do the flying. My job is to hold on and think about cellars.",
	},
	["race.dwarf.journey.w08.006"] = {
		"Ground under my boots once more. My knees are telling the rest of me we're never doing that again. They're lying, but it's sweet of them.",
		"Down. The earth takes my weight back without a word, as if I'd never left it.",
		"On solid ground. Every bone in a dwarf's body sighs at once when the earth comes back.",
	},
	["race.dwarf.journey.w08.007"] = {
		"slides from the saddle and stamps hard, twice, as if to make sure the ground hasn't gone soft in the meantime.",
		"steps down, rolls {g:his|her} shoulders and pats the nearest solid thing with open relief.",
		"touches down, checks every buckle and strap with a craftsman's suspicion, and only then lets go.",
	},
	["race.dwarf.journey.w08.008"] = {
		"Thank you, beast. You're a fine flier, and I hope never to see you again until the next time.",
		"Down. Somebody find me a stool and a mug, in that order or the other.",
		"Off at last. Next time I'm taking the long road, blisters and all.",
	},
	["race.dwarf.journey.w08.009"] = {
		"The Wildhammer would call that a pleasant little hop. The Wildhammer have something loose between the ears.",
		"The Wildhammer live like that every day, air in their braids and nothing under their feet. Kin or not, I don't understand them.",
	},
	["race.dwarf.quest_complete.w08.001"] = {
		"Done, and done properly. Put a round on my tab at the Thunderbrew; I've earned the thirst.",
		"There's your job, finished. Now point me at the nearest keg before my throat turns to gravel.",
		"Finished. My thirst waited patiently the whole time, and it expects to be paid as well.",
	},
	["race.dwarf.quest_complete.w08.002"] = {
		"The masons of Ironforge tap a stone before they set it, to hear whether it rings true. I tapped this one. It rang.",
		"In Ironforge nobody sets a block until they've knocked on it and listened. I knocked, I listened, and it's in place.",
	},
	["race.dwarf.quest_complete.w08.003"] = {
		"gives the matter a firm nod and raps a fist against {g:his|her} chest, as if knocking on a sound wall to hear it hold.",
		"hooks {g:his|her} thumbs into {g:his|her} belt and rocks back on {g:his|her} heels with the look of a brewer tasting a batch that came out right.",
	},
	["race.dwarf.quest_complete.w08.004"] = {
		"All finished, and not one gnome contraption blew up. Somebody mark the date.",
		"Finished, and nothing caught fire. A gnome engineer would call that a disappointing day's work.",
	},
	["race.dwarf.quest_complete.w08.005"] = {
		"Ironforge opened its gates to a whole people when Gnomeregan was lost. Next to that, an errand like this is nothing, but it's the same habit.",
		"When the gnomes lost their city, Ironforge made room for all of them. Lending a hand with someone's trouble is the same thing, only smaller.",
	},
	["race.dwarf.quest_complete.w08.006"] = {
		"Another stone in the wall of the dwarven name! A small one, mind, but it'll hold!",
		"Let it be told a dwarf saw this through, down to the last nail!",
		"Khaz Modan breeds folk who finish things. Here's the proof, signed and sealed!",
	},
	["race.dwarf.quest_complete.w08.007"] = {
		"That's done, and my legs are reporting every hill of it. Dwarves were made for tunnels, not for all this up and down.",
		"Finished. Short legs, long roads: whoever shaped the dwarves never planned on this much walking.",
	},
	["race.dwarf.quest_complete.w08.008"] = {
		"Don't thank me, pay me. Then thank me after, if you still feel like it.",
		"Coin first, kind words second, ale last of all. That's the proper order.",
		"Save the speech for the tavern. I listen better with a mug in my fist.",
	},
	["race.dwarf.quest_complete.w08.009"] = {
		"The chroniclers of Ironforge say three clans once tore the mountain apart over a throne. A dwarf finishing honest work for other folk makes the better story.",
		"War of the Three Hammers, the histories call it: dwarf against dwarf over who would rule. I'd rather be remembered for jobs like this one.",
	},
	["race.dwarf.quest_complete.w08.010"] = {
		"pats the pouch at {g:his|her} belt where the reward now sits, the way a miner pats a cart full of good ore.",
		"weighs the reward in one broad hand, gives a grunt that might be approval, and stows it away.",
		"tucks the reward away with the care of a jeweler packing uncut stones.",
	},
	["race.dwarf.quest_complete.w08.011"] = {
		"Finished! Somebody in Kharanos owes me a stout, they just don't know it yet.",
		"All done. The brewers of Dun Morogh had nothing to do with it, but they'll be getting my coin all the same.",
	},
	["race.dwarf.quest_complete.w08.012"] = {
		"Rough ore in, good iron out. A task is like smelting: most of the work is heat and patience, and the rest is knowing when to stop.",
		"Like a pour at the forge: it looked like slag for a long while, and then it came out clean.",
		"Good work is like good ore: you don't know it until it's been through the fire. This one came through.",
	},
	["race.dwarf.quest_complete.w08.013"] = {
		"Glad to help. If you're ever in Ironforge, ask for a dwarf with dust on the boots. That narrows it down to everyone.",
		"Happy to lend a hand. Find me in Ironforge some time and I'll show you where the good ale hides.",
	},
	["race.dwarf.quest_complete.w08.014"] = {
		"Wherever the work's done, it counts for the mountain. That's what I tell myself, anyway.",
		"However near or far Ironforge is, someone under all that stone would nod at this. That's enough.",
		"The mountain doesn't see it, but the mountain would approve. That's how I measure things.",
	},
	["race.dwarf.quest_complete.w08.015"] = {
		"Finished. Took longer than a proper job should, but less long than an elf would have.",
		"Sorted. A human would want a song about it. A gnome, a diagram. I'll settle for supper.",
	},
	["race.dwarf.quest_complete.w08.016"] = {
		"A promise kept is a stone that doesn't shift. Build enough of those and you've got something folk can lean on.",
		"Word given, word kept. That's the whole of dwarven law, as far as the plain folk of Dun Morogh are concerned.",
		"Said I'd do it, and it's done. Stone doesn't bargain, and neither should a dwarf's word.",
	},
	["race.dwarf.quest_complete.w08.017"] = {
		"lets out a long breath through {g:his|her} nose, the sort a dwarf saves for the end of a long haul.",
		"stretches until {g:his|her} back gives a loud crack, then looks quite pleased about it.",
		"sets both fists on {g:his|her} hips and surveys the finished business like a foreman at the end of a shift.",
	},
	["race.dwarf.quest_complete.w08.018"] = {
		"Sorted. If it comes loose again, send for a dwarf.",
		"That'll hold. Did it the Ironforge way: plain, heavy and meant to last.",
	},
	["race.dwarf.quest_complete.w08.019"] = {
		"The Explorers' League digs the world over asking where dwarves come from. I've no answer for them, but I know what dwarves do: they finish the job.",
		"Maybe the Titans shaped us out of stone, as the Explorers' League suspects. If so, they did it so we'd see things through.",
	},
	["race.dwarf.quest_complete.w08.020"] = {
		"Good doing business with you. If you ever need a stubborn pair of hands again, you know the type to ask for.",
		"Pleasure. Next time you've a problem too heavy to shift, look for someone short and unreasonable.",
		"Glad it's sorted. Should trouble dig its way back, you know where to find a dwarf: usually near the ale.",
	},
	["race.dwarf.quest_complete.w08.021"] = {
		"Done at last. Stone's honest: it tells you plainly where it'll split. Errands could learn a thing from it.",
		"Finished. Everything's simpler underground; among other folk even an errand has twists and side tunnels.",
	},
	["race.dwarf.quest_complete.w08.022"] = {
		"If King Magni asks after me, tell him I'm keeping busy and keeping the name clean.",
		"One more good word for Ironforge. Magni won't hear of it, but it's been earned all the same.",
	},
	["race.dwarf.quest_complete.w08.023"] = {
		"Dwarves threw the Thandol Span across a gorge most folk won't even look down into. Next to that, this was a small bridge, but I crossed it.",
		"Whoever raised the Thandol Span didn't stop halfway because the drop was deep. Neither did I.",
	},
	["race.dwarf.quest_complete.w08.024"] = {
		"Done! Even a Dun Morogh ram couldn't have butted through that any faster.",
		"Finished, and I barely had to put my head down. The rams of Dun Morogh would be proud.",
	},
	["race.dwarf.quest_complete.w08.025"] = {
		"The Wildhammer would have done it from gryphon-back and sung about it after. Ironforge folk walk, and grumble, and get there just the same.",
		"A Wildhammer would have flown in, finished it with a whoop, and flown off again. Ironforge does things on foot, and thoroughly.",
	},
	["race.dwarf.quest_complete.w08.026"] = {
		"By hammer and anvil, it's done.",
		"Struck, shaped and quenched. Next!",
		"Forged and finished. What's the next piece on the bench?",
	},
	["race.dwarf.quest_complete.w08.027"] = {
		"squints at the finished task with one eye shut, the way a mason sights down a wall for the slightest lean, and seems satisfied.",
		"gives a short laugh through {g:his|her} nose and shakes the dust out of {g:his beard|her braids}.",
	},
	["race.dwarf.quest_progress.w08.001"] = {
		"Some of it done. The rest is still buried somewhere, and dwarves are good at digging.",
		"Halfway down the vein. Keep swinging.",
		"Progress. Not enough to stop for an ale, but enough to think about one.",
	},
	["race.dwarf.quest_progress.w08.002"] = {
		"That's the lot! Back we go, and somebody had better have the kettle on. Or the keg.",
		"All of it, gathered and counted twice. Time to collect.",
		"Done here. Now for the walk back, which is always longer on short legs.",
	},
	["race.dwarf.quest_progress.w08.003"] = {
		"pauses to count on thick fingers what's been done and what hasn't, and grunts at the second number.",
		"eyes the task still ahead the way a miner eyes the rock left to clear, then rolls {g:his|her} shoulders.",
		"mutters a running tally under {g:his|her} breath, in the clipped way of a dwarf keeping stock.",
	},
	["race.dwarf.reputation_change.w08.001"] = {
		"They think a bit better of me now. A good name's like good masonry: slow to raise, slower to come down, if it's built right.",
		"A little more trust earned. Dwarves keep a grudge for ages; I like to think we keep a friendship just as long.",
		"My name sits easier with them now. In Ironforge they'd say the metal's been tested and rings sound.",
	},
	["race.dwarf.rest_enter.w08.001"] = {
		"A place to rest. First I'll find out who pours here, then whether they pour honestly.",
		"Rest at last. The boots can come off, and the opinions can come out.",
		"Somewhere to sit and nothing to fight. A dwarf asks little: a seat, a mug, a wall at the back.",
	},
	["race.dwarf.rest_enter.w08.002"] = {
		"sets {g:his|her} back against a solid wall, tests it with a shoulder, and only then allows {g:himself|herself} to sit.",
		"drops onto a bench near the hearth, raps the table once for luck, and lets the road go.",
		"unbuckles {g:his|her} pack, sets it down where a foot can reach it, and settles in with a long, gravelly sigh.",
	},
	["race.dwarf.rest_enter.w08.003"] = {
		"Safe walls and other people's noise. A dwarf rests best with a bit of clatter about, like a forge working through the wall.",
		"Somewhere to lay my bones at last. Dwarves have slept on bare rock and called it comfortable; this will do nicely.",
	},
]==])

NS:RegisterContextTexts("race:dwarf", "enUS", "base_dialogues", [==[
	["race.dwarf.npcd_flightmaster_bye.w08.001"] = {
		"Up and away, then. Feet back on solid ground before you know it; I know that's what you're counting on.",
		"Hold on tight and think of stone. You'll be standing on some again soon enough.",
	},
	["race.dwarf.npcd_flightmaster_open.w08.001"] = {
		"Climb on. The Wildhammers ride these for pleasure, I'm told; the other dwarves I've met mostly ride them with their eyes shut.",
		"Up you get. Plenty of dwarves have flown with me, and every one of them kissed the ground after. You're welcome to.",
	},
	["race.dwarf.npcd_flightmaster_route.w08.001"] = {
		"Long enough to miss the ground, too short to grow a fear of it. Keep your weight low in the saddle; you're built for it.",
		"Windy, high, and over sooner than you'd care to admit. Dwarves sit a saddle well; it's the looking down they mind.",
	},
	["race.dwarf.npcd_guard_bye.w08.001"] = {
		"Go on. And if a tavern argument starts, let somebody else finish it for once.",
		"Mind the tavern quarrels out there; a dwarf who wins one still pays for the benches.",
	},
	["race.dwarf.npcd_guard_danger.w08.001"] = {
		"Dwarves go into caves the rest of us walk around. Out there, some caves have things in them that walk out. Mind that.",
		"A dwarf will always want to see what's under the hill. Fine, but take a light and a friend, and come back up.",
	},
	["race.dwarf.npcd_guard_directions.w08.001"] = {
		"You'd find your way out of a mine with the lamp gone out. Count the turnings here the same way and you'll do fine.",
		"Do what your kin do underground: one hand on the wall and every turn kept in your head. Streets are only tunnels with the roof off.",
		"Dwarves never get lost, I'm told; they only take the long way on purpose. Take it, then, and ask as you go.",
	},
	["race.dwarf.npcd_guard_open.w08.001"] = {
		"A dwarf. Good. Your lot never start the brawl, though I've seen you finish a few.",
		"Steady on your feet and slow to draw: I've no complaints about your people. What do you need?",
		"Ah, mountain folk. Speak up; I'd sooner hear a dwarf's business than most.",
	},
	["race.dwarf.npcd_innkeeper_bye.w08.001"] = {
		"Mind how you go. If the road runs dry of ale, you know where the barrels are.",
		"Come back with a story worth a round; dwarves always have one.",
		"Take your time coming back. The bench will keep the dent you left in it.",
	},
	["race.dwarf.npcd_innkeeper_news.w08.001"] = {
		"Word from the diggers is the Explorers' League has crews out in every corner of the world. Never a dull week for your people.",
		"Travelers keep asking after the Explorers' League; it seems there's no hole in the world without a dwarf at the bottom of it.",
		"The talk at my tables is the Explorers' League again, digging up ruins nobody else would touch. Your people do love a question under a stone.",
	},
	["race.dwarf.npcd_innkeeper_open.w08.001"] = {
		"Ale first, I take it, and the questions after. Your folk never get that order wrong.",
		"Sit, sit. I'll pull the dark ale before you ask; a dwarf who has to ask is a dwarf kept waiting.",
	},
	["race.dwarf.npcd_innkeeper_open.w08.002"] = {
		"Mind the stool; the last one I lent a dwarf came back with its legs a finger shorter. What'll it be?",
		"Come in and shake the road off. Dwarves always carry half of it in on their boots.",
	},
	["race.dwarf.npcd_innkeeper_rest.w08.001"] = {
		"There's a room at the back with a low ceiling and thick walls. Dwarves sleep best in it; the others call it a cupboard.",
		"Take the little room with the stone wall. It holds the warmth and never creaks, and your people like a wall that keeps still.",
	},
	["race.dwarf.npcd_innkeeper_sit.w08.001"] = {
		"Good, sit. A dwarf at rest is a sight that settles a whole room.",
		"There, that's better. Nothing quiets a common room like one of your people deciding to stay put.",
	},
	["race.dwarf.npcd_innkeeper_thanks.w08.001"] = {
		"Thanks from a dwarf. I'll carve that on the wall; it doesn't come cheap.",
		"Ha! Your people don't thank lightly. I'll take it and keep it by the till.",
	},
	["race.dwarf.npcd_merchant_bye.w08.001"] = {
		"Good trading with you. Dwarven coin always rings true on the counter.",
		"Farewell. If that buckle gives out, bring it back and I'll eat my apron; but it won't, and you know it.",
		"Mind the step. And if anyone asks, say a dwarf found nothing to grumble at; that's worth more than a sign over the door.",
	},
	["race.dwarf.npcd_merchant_news.w08.001"] = {
		"Ore's gone dear, from what the carters tell me. You'll know better than I do; half of it comes out of dwarven mines anyway.",
		"Metal prices are climbing, I hear. Ask a dwarf why and you get an hour on mine shafts, so I won't.",
	},
	["race.dwarf.npcd_merchant_open.w08.001"] = {
		"A dwarf at my counter. Good: you'll look at the seams before the price, and I like that in a buyer.",
		"Go on, tap it, weigh it, squint at it. I know dwarves don't buy a thing until they've tried to break it.",
	},
	["race.dwarf.npcd_merchant_open.w08.002"] = {
		"Ah, sturdy boots and a sharp eye! Come in; there's nothing on these shelves I'm ashamed to show a dwarf.",
		"In you come. Mountain folk pay fair and haggle hard, and I wouldn't have it any other way.",
	},
	["race.dwarf.npcd_merchant_thanks.w08.001"] = {
		"Kind of you. A dwarf's thanks usually come with a complaint attached; I'll count myself lucky.",
		"No grumbling with it? Then I'll take that thanks gladly, and tell the others.",
	},
	["race.dwarf.npcd_merchant_wares.w08.001"] = {
		"Good leather, honest steel, and flasks that don't leak. Nothing that would make a dwarf sniff, I promise.",
		"Everything here's made to last, which is the only thing a dwarf ever asks. The rest is just color.",
	},
	["race.dwarf.npcd_trainer_open.w08.001"] = {
		"A dwarf. Good: you'll be stubborn, and stubborn learns better than clever.",
		"Once a dwarf starts a thing, there's no letting go of it. Hold on to that and we'll get along.",
	},
]==])
