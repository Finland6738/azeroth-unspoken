-- Base texts in English, ADR 0063: the lines of the rogue only (a rule that asks exactly this class). One source per
-- pack, context "class:rogue": built at login only for a character of this class, let go otherwise (LANG-2). The rules
-- are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("class:rogue", "enUS", "base_combat", [==[
	["battle.rogue.01"] = {
		"Don't look at me. Look behind you. Ah, too late.",
		"Sorry, you dropped something. Oh, no, that was your guard.",
	},
	["battle.rogue.02"] = {
		"The shadows are my friends. They never cared for you.",
		"You didn't hear me come. You won't hear me leave.",
	},
]==])

NS:RegisterContextTexts("class:rogue", "enUS", "base_spells", [==[
	["atk.phys.03"] = {
		"My hand slipped. Between your ribs.",
		"Oops. Thought that was your pocket.",
	},
]==])

NS:RegisterContextTexts("class:rogue", "enUS", "base_social", [==[
	["jest.rogue.01"] = {
		"That purse? It was already open when I found it. In your pocket.",
		"I don't steal. I rearrange other people's property.",
	},
]==])

NS:RegisterContextTexts("class:rogue", "enUS", "base_classes", [==[
	["cls.rog.battle.01"] = {
		"It's nothing personal. Usually.",
		"Someone paid me for this. You didn't. Pity, for you.",
	},
	["cls.rog.battle.02"] = {
		"Nice purse. Shame you won't be needing it.",
		"Lovely boots. I've had my eye on those for a while.",
	},
	["cls.rog.victory.01"] = {
		"Clean, quiet, and nobody saw a thing. Just how I like it.",
		"Job done, nothing to tell. That's how this trade is done right.",
	},
	["cls.rog.lowhp.01"] = {
		"Perfect time to vanish. If only I could stand up.",
		"Remind me never to do that again. Preferably from a safe distance.",
	},
	["cls.rog.muse.01"] = {
		"Everyone has a secret. I sell theirs.",
		"Keys change hands faster than coins. I always know whose.",
	},
	["cls.rog.greet.01"] = {
		"Didn't see me coming? Good. That's my job.",
		"Hello. No, I wasn't following you. Just happened to be going your way.",
	},
	["cls.rogue.attack.001"] = {
		"Here, and there, and there again.",
		"Left. No, right. No, both.",
		"Too late. Try again. Still too late.",
	},
	["cls.rogue.attack.002"] = {
		"darts in, strikes, and is out again before the blow seems to have happened.",
		"finds the gap in the guard and slips the steel through it.",
	},
	["cls.rogue.battle.001"] = {
		"Ah. You noticed me. That's rare, and I'm a little offended.",
		"Saw me coming? Fine. You still won't see where I go next.",
		"Don't blink. Actually, blink. It makes no difference.",
	},
	["cls.rogue.battle.002"] = {
		"Small cuts first. Let them stack up, then cash them all in at once.",
		"Set it up, set it up, set it up. The finish is only as good as what comes before it.",
		"Patience inside the fight too: build, build, then end it.",
	},
	["cls.rogue.battle.003"] = {
		"is suddenly a great deal closer than a moment ago.",
		"drops low, weight on the balls of the feet, blades ready.",
		"slides sideways out of the line of attack, as though it had been politely asked.",
	},
	["cls.rogue.battle.004"] = {
		"You picked the wrong one to corner.",
		"Bad idea, coming at me head-on. It's the only direction I don't need.",
		"Mistake. I'm far more dangerous when I can't slip away.",
	},
	["cls.rogue.battle.005"] = {
		"Plan one was not being seen. This is plan two, and I like it a lot less.",
		"So much for slipping past unnoticed. Fine, the loud way.",
		"I'd hoped to avoid this. Hope is lovely; steel is more reliable.",
	},
	["cls.rogue.battle.006"] = {
		"I'll make it quick. It's the only kindness I carry.",
		"Hold still and this will be short. Struggle, and it'll still be short.",
	},
	["cls.rogue.battle.007"] = {
		"Keep its eyes on you. I'll be round the back.",
		"You hold the front. I'll find the soft side.",
	},
	["cls.rogue.buff.001"] = {
		"A small edge before the work begins. I never turn down a small edge.",
		"Readier than I was. In my line of work, a hair's difference is everything.",
		"Prepared. The fight hasn't started, and already I'm winning it a little.",
	},
	["cls.rogue.buff.002"] = {
		"Now I'm ready. I was ready before, naturally. Now I'm more ready.",
		"There. Faster, sharper, and every bit as charming.",
		"One more trick up the sleeve. The sleeves are getting crowded.",
	},
	["cls.rogue.heal.001"] = {
		"Cheers. To me, mostly.",
		"Ugh. Whoever brewed this hates their customers.",
		"Down the hatch, and back to the knife-work.",
	},
	["cls.rogue.heal.002"] = {
		"A little life back in the legs. Legs are what I need most; everything else follows them.",
		"Better. Not good, but better, and better is enough to move.",
		"The ache backs off a step. I'll take that step and run with it.",
	},
	["cls.rogue.heal.003"] = {
		"presses a hand to {g:his|her} side and lets out a slow, crooked breath as the pain eases.",
		"rolls {g:his|her} wrists, testing them, and seems satisfied enough.",
		"blinks a few times, and the hunted look fades a shade from {g:his|her} eyes.",
	},
	["cls.rogue.levelup.001"] = {
		"Quicker hands, quieter feet. The world just got a little easier to slip through.",
		"My hands move before I tell them now, and my feet land softer. The cracks in the world are wider than they were.",
	},
	["cls.rogue.lowhp.001"] = {
		"This is going badly. I'd like to file a complaint.",
		"Note to self: the plan had a hole in it. Roughly where I'm bleeding.",
		"Ow. Right. Fine. Rethinking.",
	},
	["cls.rogue.lowhp.002"] = {
		"Think. Where's the way out? There is always a way out.",
		"Stop bleeding, start thinking. An exit, a distraction, anything.",
		"Not here. I refuse to end somewhere this ordinary.",
	},
	["cls.rogue.lowhp.003"] = {
		"sways, and for a moment the quick, sure movements turn ragged.",
		"backs off a step, breathing hard, eyes darting for anything that might serve as an exit.",
		"presses a forearm to a fresh cut and keeps moving, because stopping would be worse.",
	},
	["cls.rogue.muse.001"] = {
		"A lock is just a small argument. Listen to it long enough and it comes round to your side.",
		"Pins, springs, a click you feel in the fingers more than hear. I find it restful, which probably says something about me.",
		"Give me a stubborn lock and a quiet corner and I'm happier than at any feast.",
	},
	["cls.rogue.muse.002"] = {
		"People think the trade is the knife. It's the waiting. The blade is only the last breath of a long stillness.",
		"I can keep still longer than most people can keep quiet. That's the whole secret, really.",
		"Patience is the sharpest thing I carry. The steel only finishes what it starts.",
	},
	["cls.rogue.muse.003"] = {
		"Not everyone who walks quietly is up to something. Just most of us.",
		"I pay for my drinks. People still count their spoons when I leave.",
		"Soft boots and dark clothes, and suddenly everyone's patting their pockets. Unfair. Mostly.",
	},
	["cls.rogue.muse.004"] = {
		"Watch the hands, not the face. Faces have been taught to lie; hands never quite learned.",
		"Where someone keeps their purse, which foot they favor, who they glance at before answering. You learn a lot by not talking.",
		"Everyone has a tell. Finding it is half the craft, and the cheaper half.",
	},
	["cls.rogue.muse.005"] = {
		"I mix my poisons as carefully as a cook does a sauce. It troubles me less than it probably should.",
		"A drop on the edge, wiped thin. Unkind work, done with a steady hand.",
		"The vials clink in my pack like little bells. Each one is a fight I won't have to finish the long way.",
	},
	["cls.rogue.muse.006"] = {
		"checks each blade at {g:his|her} belt by touch alone, without once looking down.",
		"drifts without a sound from one dim patch of ground to the next, out of pure habit.",
		"walks a coin across {g:his|her} knuckles and back, never quite letting it settle.",
	},
	["cls.rogue.muse.007"] = {
		"Speed comes in bursts. Spend it, catch your breath, spend it again. My whole life runs on that rhythm.",
		"I'm not strong. I'm quick for exactly as long as I need to be, and then I'm somewhere else.",
		"Short and sharp, that's my way. Long fights are for people with thicker armor.",
	},
	["cls.rogue.muse.008"] = {
		"Nobody says goodbye to someone they never saw arrive. It's the price of being good at this.",
		"I've made myself easy to forget. Now and then I wonder whether I overdid it.",
		"Being unseen is a skill. Being unmissed is the bill that comes with it.",
	},
	["cls.rogue.muse.009"] = {
		"Always know two ways out of a room. And never tell anyone which two.",
		"Soft soles, oiled hinges, and never the obvious door. Three rules. I keep the fourth to myself.",
		"If you can't see the exit, you've already stayed too long.",
	},
	["cls.rogue.muse.010"] = {
		"Every city has two maps: the one the guards know and the one I walk. They rarely agree.",
		"There's a second world folded inside the first: gutters, rooftops, the backs of things. I've always felt more at home there.",
		"Great halls have servants' passages. I've learned the whole world is built the same way.",
	},
	["cls.rogue.quest_complete.001"] = {
		"Done, and done quietly. I'll take my pay the same way.",
		"Finished. No fuss, and only the witnesses I chose.",
		"There. You'll find it all handled. How, you won't find out.",
	},
	["cls.rogue.quest_complete.002"] = {
		"Strange, being thanked for something. My best work usually goes unnoticed by design.",
		"A task done in plain sight, for once. It feels almost indecent.",
		"Someone will remember my face for this. I'm not sure what to make of that.",
	},
	["cls.rogue.quest_complete.003"] = {
		"inclines {g:his|her} head a fraction, already half turned to leave.",
		"allows {g:himself|herself} a small, private smile, gone almost before it arrives.",
		"makes the reward vanish with a flick of the fingers, as though it had never existed.",
	},
	["cls.rogue.quest_progress.001"] = {
		"One piece in place. Nobody's noticed yet, which is exactly how I like a plan to go.",
		"Part of it done, and no one the wiser. Onward.",
	},
	["cls.rogue.rezother.001"] = {
		"Up. Quietly, if you can manage it. We've drawn enough attention.",
		"Back with us? Good. Don't make a habit of it.",
		"Easy now. Open your eyes, nod, and we'll talk about what went wrong later.",
	},
	["cls.rogue.threat.001"] = {
		"I know where you sleep. Not yet, but I'll find out.",
		"Go on. Turn your back on me. I'd like that.",
		"Walk away, then, and at every dark corner you pass, wonder.",
	},
	["cls.rogue.threat.002"] = {
		"I'm quicker than you, and I've already picked three places for the knife. Still keen?",
		"Careful. I'm the friendliest thing in this conversation, and I'm armed.",
	},
	["cls.rogue.victory.001"] = {
		"Barely broke a sweat. Well. A modest sweat.",
		"Quick work. Nobody needs to know how close that last part was.",
		"And that's why you never turn your back on me. Or your front, honestly.",
	},
	["cls.rogue.victory.002"] = {
		"wipes the blade on a sleeve and makes it disappear somewhere about {g:his|her} person.",
		"steps back and glances around, as if the real danger were whoever might have been watching.",
		"flicks the blade clean with a single practiced snap of the wrist.",
	},
	["cls.rogue.victory.003"] = {
		"The heart slows back down to walking pace. I count the beats until it gets there.",
		"Breathe low and slow. Let the quick part of me go back to sleep.",
	},
	["cls.rogue.victory.004"] = {
		"Right. Let's see if that was worth the trouble.",
		"Over. Now for the part nobody sings about: checking what's left behind.",
		"Let me see what you were carrying. Professional curiosity.",
	},
	["cls.rogue.victory.005"] = {
		"Fast is merciful. I tell myself that, and most of the time it holds.",
		"It didn't last long. I keep my work short for both our sakes.",
		"No drawn-out ending. If I'm good at one thing, let it be that.",
	},
	["cls.rogue.victory.006"] = {
		"You were looking the wrong way the whole time.",
		"Never even saw where it came from. That's rather the point.",
	},
	["cls.rogue.victory.007"] = {
		"My legs say that's plenty. My pride says it was magnificent. The legs win.",
		"Everything I had, spent in a few heartbeats. That's the deal, and it's a fair one.",
		"Tired the way only a fast fight leaves you: all at once, everywhere.",
	},
	["cls.rogue.victory.008"] = {
		"Not a scratch. They swung at where I was, never at where I am.",
		"All that effort, and it only ever hit air.",
		"Keep moving and nothing lands. Usually.",
	},
	["cls.rogue.buff.w02.01"] = {
		"Lighter on my feet, quicker in the fingers. I won't thank anyone out loud; that's not how my trade does it.",
		"An extra edge, quietly given and quietly taken. My favorite kind of gift.",
	},
	["cls.rogue.heal.w02.01"] = {
		"Back in one piece, more or less. Nobody saw me wince, and that's what counts.",
		"Better. Let's not make a habit of needing this.",
	},
	["cls.rogue.battle.w05.001"] = {
		"One in each hand, and both of them have your name on.",
		"Left hand, right hand. You'll be busy wondering which.",
		"Two hands, two edges, and I'm not fussy which lands first.",
	},
	["cls.rogue.battle.w05.002"] = {
		"Hold that thought. I'll be at your elbow in a moment.",
		"Stay right there. I'll come to you.",
		"No need to come closer. That's my job.",
	},
	["cls.rogue.battle.w05.003"] = {
		"Find the side it favors and live on the other one.",
		"Which way does it turn first? Wherever that is, I won't be.",
	},
	["cls.rogue.battle.w05.004"] = {
		"turns the grip in {g:his|her} fingers once, the way a card player squares a deck.",
		"adjusts the grip without looking down, as if the hand knew the way on its own.",
	},
	["cls.rogue.battle.w05.005"] = {
		"Fighting fair costs extra. Today I'm saving my coin.",
		"I'd fight fair, but nobody's paying me enough for that.",
		"Rules are for duels. This isn't one.",
	},
	["cls.rogue.battle.w05.006"] = {
		"You swing, I'm elsewhere. That's the whole lesson, and it's free.",
		"Swing all you like. I've an appointment with your blind side.",
		"Aim carefully. It won't help, but it's polite.",
	},
	["cls.rogue.battle.w05.007"] = {
		"Small steps. Big ones are promises the feet can't keep.",
		"Stay light. Heavy feet are how people like me get caught.",
	},
	["cls.rogue.battle.w05.008"] = {
		"Fine. Quick and ugly it is.",
		"No time for anything clever. Ugly will have to do.",
		"No style today. Just results.",
	},
	["cls.rogue.battle.w05.009"] = {
		"Everything I paid the trainer for, all at once, in the next ten heartbeats.",
		"All those coins left at the trainer's. Time to see what they bought.",
	},
	["cls.rogue.battle.w05.010"] = {
		"stops staring at the obvious threat and starts watching everything else.",
		"reads the foe's weight rather than its face, and waits for it to commit.",
	},
	["cls.rogue.battle.w05.011"] = {
		"Let's dance. You lead, I'll cheat.",
		"Shall we? You take the first step, I'll take the liberties.",
		"May I have this fight? I promise to step on your feet.",
	},
	["cls.rogue.battle.w05.012"] = {
		"Closer. I do my best work close.",
		"Come in nice and near. Distance never did me any favors.",
		"Arm's length is too far. Let's fix that.",
	},
	["cls.rogue.battle.w05.013"] = {
		"Nobody will write this one down. Good. I prefer it that way.",
		"This won't make anyone's tavern story. Just as well.",
	},
	["cls.rogue.battle.w05.014"] = {
		"Stronger than me? Then I'll just have to be everywhere you aren't.",
		"You hit harder. I'll make sure you hit nothing.",
	},
	["cls.rogue.battle.w05.015"] = {
		"Really? I've had harder arguments with a locked drawer.",
		"Run along. No? Fine, this will be brief.",
	},
	["cls.rogue.battle.w05.016"] = {
		"tilts {g:his|her} head, like someone pricing a coat at a market stall.",
		"looks the foe over with the frank interest of an appraiser.",
	},
	["cls.rogue.battle.w05.017"] = {
		"Heart says run. Hands say stay. The hands have better judgment.",
		"Part of me is already halfway to the exit. The rest of me is busy.",
	},
	["cls.rogue.battle.w05.018"] = {
		"Come on. I'll be the hardest thing you ever tried to hit.",
		"Try to land one. Go on. I'll wait somewhere else.",
		"Better hands than yours have tried to catch me. They're trying still.",
	},
	["cls.rogue.battle.w05.019"] = {
		"Wherever you keep your kidneys, I'll find them.",
		"No idea where your kidneys are. I'll check everywhere.",
	},
	["cls.rogue.battle.w05.020"] = {
		"There's always a way out. Knowing it is what lets me stay.",
		"The exit's in my pocket. Funny how that makes it easier to stay.",
	},
	["cls.rogue.battle.w05.021"] = {
		"starts counting under {g:his|her} breath: one, two, three, and what comes at five is none of the foe's business.",
		"mouths a quiet count with every cut, saving the last number for the end.",
	},
	["cls.rogue.battle.w05.022"] = {
		"All instinct, no tricks. That makes one of us.",
		"You fight with what you were born with. I fight with what I learned.",
	},
	["cls.rogue.battle.w05.023"] = {
		"Already dead and still bothering people. I admire the work ethic.",
		"Out of the grave just to meet me? I'm flattered, honestly.",
	},
	["cls.rogue.battle.w05.024"] = {
		"Where's the back of something that's all front? I'll pick a side and call it that.",
		"No back, no flank, no pockets. I'll have to improvise.",
	},
	["cls.rogue.battle.w05.025"] = {
		"Every machine has a panel that works loose. Let me find yours.",
		"Gears and rivets. Somewhere in there is a seam weaker than the rest.",
	},
	["cls.rogue.battle.w05.026"] = {
		"Two arms, two legs, one back. I know this shape well.",
		"Ah, someone with a spine. I know right where that is.",
	},
	["cls.rogue.battle.w05.027"] = {
		"Smells like brimstone and bad decisions. Mostly yours.",
		"A demon, and all I have is what's in my hands. Sounds fair.",
	},
	["cls.rogue.battle.w05.028"] = {
		"takes one long look at the foe and quietly plans the way out as well as the way in.",
		"sizes up the foe, then the ground around it, then the nearest way out, in that order.",
	},
	["cls.rogue.battle.w05.029"] = {
		"Don't wait for me. You won't see me arrive anyway.",
		"Go on ahead. I'll be there; you just won't notice when.",
	},
	["cls.rogue.battle.w05.030"] = {
		"Let the loud ones go first. I'll arrive while it's busy hating them.",
		"Somebody else gets its full attention. I get everything it forgets.",
	},
	["cls.rogue.battle.w05.031"] = {
		"If it comes for me, I hit too hard. Someone be more annoying than I am, please.",
		"Should it turn my way, that's on me. Somebody give it a reason to look elsewhere.",
	},
	["cls.rogue.battle.w05.032"] = {
		"Quiet, now. This goes better without a speech.",
		"No speeches. Let's just get it done.",
		"Save your breath. You'll want it shortly.",
	},
	["cls.rogue.battle.w05.033"] = {
		"Leather armor. Lovely for running, less lovely for this.",
		"My armor is mostly optimism and stitched hide.",
	},
	["cls.rogue.battle.w05.034"] = {
		"loosens a strap at the wrist and tightens another, small fussy habits that steady the hands.",
		"gives each buckle a quick tug, the same order every time, and the hands go still.",
	},
	["cls.rogue.battle.w05.035"] = {
		"Tell me where it hurts. Never mind, I'll find out.",
		"Point to your weak spot. No? I'll go looking, then.",
		"Everyone's got a gap somewhere. Let's go find yours.",
	},
	["cls.rogue.battle.w05.036"] = {
		"Don't chase. Let it come onto the edge.",
		"Don't lunge. The opening comes to those who wait for it.",
	},
	["cls.rogue.battle.w05.037"] = {
		"I'm low on patience and high on tricks. Pick which you'd rather meet.",
		"Short on patience, long on dirty tricks. You'll meet both.",
	},
	["cls.rogue.battle.w05.038"] = {
		"Oh, lovely. All that caution was starting to wear on me.",
		"Finally. Being careful all day wears a body out.",
	},
	["cls.rogue.battle.w05.039"] = {
		"Every fight, I bet my life on being faster. One day I'll lose that bet.",
		"Speed is all I've got. Let it be enough once more.",
	},
	["cls.rogue.battle.w05.040"] = {
		"smiles, which is never a good sign for whoever the smile is aimed at.",
		"grins briefly, the way someone grins at a lock they already know how to open.",
		"brightens noticeably, which is the worst thing that could happen to the foe.",
	},
	["cls.rogue.battle.w05.041"] = {
		"Every step you take toward me, I take one sideways. Keep up.",
		"Follow me if you can. Most can't.",
	},
	["cls.rogue.battle.w05.042"] = {
		"You'll hit me eventually. Let's see how long eventually takes.",
		"Sooner or later you'll land one. I'm betting on later.",
	},
	["cls.rogue.battle.w05.043"] = {
		"Count the swings. Everything has a rhythm, and the gap lives between the beats.",
		"Two swings, a breath, two swings. There. That breath is mine.",
		"It pauses between attacks. Everything does. That pause is my door.",
	},
	["cls.rogue.battle.w05.044"] = {
		"Don't move. I'm working.",
		"Easy. This is delicate work.",
	},
	["cls.rogue.battle.w05.045"] = {
		"Sharp things, quick hands, terrible manners. Pleased to meet you.",
		"Introductions: these are my blades, and they're very rude.",
		"Hello. Goodbye. I find it saves time to say both now.",
	},
	["cls.rogue.battle.w05.046"] = {
		"circles to the left, then doubles back right, never staying where a blow could land.",
		"keeps drifting off the line of attack, so the foe has to keep turning to find {g:him|her}.",
	},
	["cls.rogue.battle.w05.047"] = {
		"Oh, the heroic type. I'll try not to ruin your story too much.",
		"Good posture, proud chin. You've clearly never met someone like me.",
	},
	["cls.rogue.battle.w05.048"] = {
		"Tight quarters, walls on every side. Lovely, for me.",
		"Corners and corridors. This is my kind of room.",
	},
	["cls.rogue.battle.w05.049"] = {
		"Let's keep this between us.",
		"This stays our little secret, yes?",
		"No need to shout. Nobody else is invited.",
	},
	["cls.rogue.battle.w05.050"] = {
		"That twitch. It's guarding the wrong side.",
		"Covering high. Then low is mine.",
	},
	["cls.rogue.buff.w05.001"] = {
		"A tingle under the skin, like a held breath that won't let go. I'll never quite trust these things, but I'll borrow them.",
		"Something hums along my arms for a moment, then settles in. I don't understand it. I don't need to.",
	},
	["cls.rogue.buff.w05.002"] = {
		"I feel marvelous. Somebody hide the valuables.",
		"Oh, that's nice. Now I'm dangerous and in a good mood. Rare combination.",
		"Feeling sturdy. Unusual for me. I'll try not to get reckless with it.",
	},
	["cls.rogue.buff.w05.003"] = {
		"flexes {g:his|her} fingers as the effect settles in, as if testing a new pair of gloves.",
		"shifts {g:his|her} weight from foot to foot, measuring the difference with professional interest.",
		"cracks {g:his|her} knuckles one at a time, as if waking them to the change.",
	},
	["cls.rogue.buff.w05.004"] = {
		"It won't last. Nothing borrowed does. Best to spend it before it fades.",
		"A loan, not a gift. I'll put it to work while it's still on the books.",
		"Borrowed time, borrowed vigor. I've never minded borrowing.",
	},
	["cls.rogue.buff.w05.005"] = {
		"Good. That'll keep me upright through the worst of it.",
		"Right. Set for whatever's around the next corner.",
		"There. Nerves settled. Onward.",
	},
	["cls.rogue.buff.w05.006"] = {
		"I feel it settle into my joints like warm oil in a hinge. Everything moves the way it should.",
		"It sinks in like warmth into cold leather, and everything bends the way it ought to.",
	},
	["cls.rogue.buff.w05.007"] = {
		"looks briefly down at {g:his|her} own hands, as if suspecting them of having been swapped for better ones.",
		"draws a slow breath and seems to stand a finger's width taller for it.",
	},
	["cls.rogue.buff.w05.008"] = {
		"My heart beats steadier. Steady is worth more to me than strong.",
		"Steadier inside. A calm pulse is half of every good cut.",
		"A slower pulse, a surer hand. That's all I'd ever ask of any gift.",
	},
	["cls.rogue.buff.w05.009"] = {
		"Ah. Now my knives feel lighter. Or my arms got stronger. One of those.",
		"Lovely. And I'll waste it on something petty, I just know it.",
	},
	["cls.rogue.buff.w05.010"] = {
		"Better for a while. I wish the world had something like this for the parts that ache on the inside.",
		"Bolstered, for now. The parts of me that truly hurt don't take this kind of help.",
	},
	["cls.rogue.buff.w05.011"] = {
		"Now that is a pleasant feeling. Let's go and spoil someone's day with it.",
		"That's put a spring in me. Whoever's next, I almost feel sorry for them.",
		"Ha. I feel like I could climb a city wall barehanded. I won't. But I could.",
	},
	["cls.rogue.buff.w05.012"] = {
		"breathes in slowly as the effect takes hold, then lets the breath out without a sound.",
		"goes very still for a heartbeat, as if listening to something happening under {g:his|her} skin.",
		"half-closes {g:his|her} eyes until the change has settled, then gets on with things.",
	},
	["cls.rogue.buff.w05.013"] = {
		"I'll take any help that doesn't come with a speech attached.",
		"Help without a lecture stapled to it. Those are rare enough to savor.",
	},
	["cls.rogue.buff.w05.014"] = {
		"My eyes feel keener, or I think they do. In this trade, believing you're sharper is half of being sharper.",
		"Everything looks a touch clearer. Could be the effect. Could be my mood. I'll use both.",
	},
	["cls.rogue.buff.w05.015"] = {
		"Excellent. Now if anything goes wrong, it's definitely someone else's fault.",
		"Fortified, prepared, and still planning to avoid any actual fighting. Best of both.",
	},
	["cls.rogue.buff.w05.016"] = {
		"checks the draw of each blade once more, as if the change might somehow reach them too.",
		"tightens a buckle while the effect settles, never one to waste a quiet moment.",
	},
	["cls.rogue.buff.w05.017"] = {
		"Let them come at me now. I'll still prefer they never see me, but let them come.",
		"Primed for trouble. Not hunting it, mind you. Just primed.",
	},
	["cls.rogue.buff.w05.018"] = {
		"A pleasant warmth through the limbs, like a lit hearth after a long road.",
		"Something good settles in the bones. I won't ask what; I'll just enjoy it.",
	},
	["cls.rogue.buff.w05.019"] = {
		"Every bit helps. Fights have been lost by less than this.",
		"Small things win fights. This is a small thing. I approve.",
	},
	["cls.rogue.buff.w05.020"] = {
		"straightens, and something in {g:his|her} bearing turns from careful to quietly dangerous.",
		"lifts {g:his|her} chin a fraction, with the look of someone just dealt a better hand.",
	},
	["cls.rogue.buff.w05.021"] = {
		"Strength I didn't earn. I'll use it anyway; scruples are heavy to carry on the road.",
		"Not my own doing, this extra vigor. I'll spend it without guilt. Mostly without guilt.",
	},
	["cls.rogue.buff.w05.022"] = {
		"If I start to glow, tell me. Glowing is very bad for business.",
		"Is it showing? I hope it isn't showing. Nobody trusts a rogue who sparkles.",
	},
	["cls.rogue.heal.w05.001"] = {
		"The tightness in my chest lets go one notch at a time. I let it, and say nothing.",
		"Breathing comes easier now. I hadn't noticed how shallow I'd been keeping it.",
		"Air all the way down again. Funny how you forget to miss it.",
	},
	["cls.rogue.heal.w05.002"] = {
		"Patched up. Not new, mind you. Lightly worn, one careful owner.",
		"There. Fit to be underestimated all over again.",
		"Mended. Somebody write down that I didn't complain.",
	},
	["cls.rogue.heal.w05.003"] = {
		"flexes {g:his|her} fingers one by one, as if counting them back into service.",
		"loosens the set of the shoulders with a slow roll, and the stiffness drains out of the stance.",
		"works {g:his|her} jaw from side to side, then sets it, done with whatever hurt.",
	},
	["cls.rogue.heal.w05.004"] = {
		"Patched up again. The body keeps a ledger of these, even when I don't.",
		"Every mending leaves a faint seam somewhere. I'm becoming more seam than cloth.",
	},
	["cls.rogue.heal.w05.005"] = {
		"That's better. Now, where were we?",
		"Right. Round two, and this time I'm not holding back.",
		"Patched and ready. Whatever comes next had better be worth it.",
	},
	["cls.rogue.heal.w05.006"] = {
		"A few more breaths bought. Spend them well; there won't be a cheap second batch.",
		"That buys me time, not victory. Don't confuse the two.",
		"Good. Every heartbeat I get back is one more chance to end this properly.",
	},
	["cls.rogue.heal.w05.007"] = {
		"straightens in the middle of the fight, color returning to {g:his|her} face, and goes back in without a word.",
		"finds a second wind, and the next step forward is noticeably quicker than the last.",
	},
	["cls.rogue.heal.w05.008"] = {
		"Quiet now, and mending. A good time to check my gear and count what's missing.",
		"Nothing chasing me, and the hurt fading. I'll take this moment and sit in it a while.",
		"No hurry now, and the pain going. Time for the dull part: tidying up and moving on.",
	},
	["cls.rogue.heal.w05.009"] = {
		"Tastes like a boot that's been through a swamp. Works, though.",
		"Whoever decided potions should taste of punishment, I'd like a word.",
		"Uncorked, swallowed, regretted. In that order.",
	},
	["cls.rogue.heal.w05.010"] = {
		"The empty vial goes back in the pack. Glass is worth something, and I don't leave traces.",
		"I keep the empties. A bottle left behind tells anyone who looks that someone was hurt here.",
	},
	["cls.rogue.heal.w05.011"] = {
		"Whatever was torn is knitting back, a warm itch from end to end. Fascinating, and slightly disgusting.",
		"The hurt draws closed like a purse with its strings pulled. I'd admire it more if it weren't mine.",
	},
	["cls.rogue.heal.w05.012"] = {
		"Better. No fuss. Let's move.",
		"Fine. I'm fine. Nobody make a fuss.",
		"That'll hold. No speeches, please.",
	},
	["cls.rogue.heal.w05.013"] = {
		"A little more life on loan. I try not to ask what for; the answer changes too often.",
		"Mended so I can go back and do it all again. There's a joke in that, and I'm the one in it.",
	},
	["cls.rogue.heal.w05.014"] = {
		"tests a few steps on the spot, a little bounce in them now, and looks quietly pleased.",
		"rolls {g:his|her} neck until something clicks, then nods as though a deal had been struck.",
	},
	["cls.rogue.heal.w05.015"] = {
		"Hands steady again. That matters more than the rest. Shaking hands are how people like me get caught.",
		"The tremor's gone from my fingers. Everything else can mend at its own pace.",
		"Fingers loose and sure again. Anyone in my trade with numb hands is just someone in dark clothes.",
	},
	["cls.rogue.heal.w05.016"] = {
		"Ah, that's the stuff. Not a word of this to anyone who thinks I'm invincible.",
		"Much better. My reputation for never getting hurt survives, provided nobody talks.",
	},
	["cls.rogue.heal.w05.017"] = {
		"Pain talks. Now it's down to a mutter I can make out what it was saying: I was careless on my left side.",
		"With the hurt dulled I can think back over it. Too slow on the turn. Noted.",
	},
	["cls.rogue.heal.w05.018"] = {
		"closes {g:his|her} eyes for the length of one long breath, and opens them sharper.",
		"lets {g:his|her} weight settle back onto both feet, the careful favoring of one side forgotten.",
	},
	["cls.rogue.heal.w05.019"] = {
		"Feeling almost civilized again.",
		"Look at that. Color back in the cheeks, knives back in the hands.",
		"Better. I might even be pleasant company for a minute or two.",
	},
	["cls.rogue.heal.w05.020"] = {
		"Mended enough. Enough is the only measure I've ever trusted.",
		"Not whole, but whole enough to finish what I started.",
	},
	["cls.rogue.heal.w05.021"] = {
		"My body's forgiven me. It's more generous than most people I know.",
		"Pain gone, dignity pending.",
		"The aches are packing up and leaving. Only my pride is still limping.",
	},
	["cls.rogue.heal.w05.022"] = {
		"takes the moment's respite to reset a blade in its sheath, eyes already on the next thing.",
		"brushes dust from a sleeve with quick fingers, the hurt apparently already filed away.",
	},
	["cls.rogue.heal.w05.023"] = {
		"A minute. Then on again, and quieter this time.",
		"Patched. Next time, I pick the ground.",
	},
	["cls.rogue.heal.w05.024"] = {
		"My heart was racing toward a door I don't mean to walk through yet. It's slowing now.",
		"The edge was nearer than my face let on. The heartbeat knows; it's only just calming.",
	},
	["cls.rogue.heal.w05.025"] = {
		"Warmth spreading out from the middle, like the first sip of something strong, without the headache after.",
		"A pleasant warmth from the inside out. If only everything that helped felt this good.",
	},
	["cls.rogue.heal.w05.026"] = {
		"One swig and I'm back in it. You'll need a better plan.",
		"Cheating? It's called planning ahead. Look it up.",
	},
	["cls.rogue.heal.w05.027"] = {
		"I always turn a little away when I mend. Wounds tell people where you're weak.",
		"Healing is a private business. A hurt shown is a hurt someone remembers.",
	},
	["cls.rogue.heal.w05.028"] = {
		"gives a small, satisfied nod at no one in particular, as if approving good work done on {g:himself|herself}.",
		"pats {g:his|her} own chest twice, the way one might thank a reliable horse.",
	},
	["cls.rogue.heal.w05.029"] = {
		"I still get hurt more often than I'd like. The quick ones learn to bleed less; I'm still learning.",
		"Each scrape teaches the same lesson, and I'm slowly starting to listen: get out before the blow, not after.",
	},
	["cls.rogue.heal.w05.030"] = {
		"All this time in the trade, and the mending still surprises me. The body wants to go on more stubbornly than I do.",
		"So many hurts and mendings that I know the order things come back in: breath first, then hands, then nerve.",
	},
	["cls.rogue.heal.w05.031"] = {
		"You'll have to do all of that again. I hope you've got the breath for it.",
		"Undone, every last scratch of it. Start over.",
	},
	["cls.rogue.heal.w05.032"] = {
		"It may leave a mark. I don't mind marks. They're the only record I keep.",
		"Another faint line for the collection. I don't count them; I just make sure there's room.",
	},
	["cls.rogue.heal.w05.033"] = {
		"sits back on {g:his|her} heels for a moment, listening to the surroundings while the hurt drains away.",
		"keeps very still while the hurt fades: only the eyes move, the rest of the body pretending not to be there.",
	},
	["cls.rogue.heal.w05.034"] = {
		"Hm. That's taken the worst of it off.",
		"Good enough. Hurt is a working condition, not an excuse.",
	},
	["cls.rogue.heal.w05.035"] = {
		"Bitter, then warm, then nothing at all. I'd love to know what's in these, and I suspect I'd rather not.",
		"Herbs, something mineral, and an aftertaste I'd rather not name. Alchemists keep better secrets than I do.",
	},
	["cls.rogue.muse.w05.001"] = {
		"Boots first. A soft sole, worn to the shape of my foot, does more of my work than any blade I own.",
		"I can patch a cloak without looking, but a new pair of boots takes a week to break in. Until then I walk like a cart.",
		"Swords get the songs. Boots get the work. I know which I'd save first from a fire.",
	},
	["cls.rogue.muse.w05.002"] = {
		"Outside edge of the foot first, then roll the weight in. Thousands of steps learned that way, and now I can't walk normally even when I try.",
		"Heel down is for people with nothing to hide. I land on the side of my foot without thinking, even crossing an empty room.",
	},
	["cls.rogue.muse.w05.003"] = {
		"My coins ride wrapped in a scrap of cloth. A purse that jingles is a purse that tells on you.",
		"I know to the copper what I'm carrying, and not out of greed. Loose coin rattles, and rattling is a kind of gossip.",
		"Every buckle padded, every clasp tied down. The metal on me isn't allowed to speak unless I say so.",
	},
	["cls.rogue.muse.w05.004"] = {
		"Everyone thinks the trade dresses in black. Black stands out against nearly everything. Gray, brown, the color of old mud: that's what goes unseen.",
		"Pure black is for people who want to look dangerous. I'd rather look like a wall, a stump, a pile of sacks.",
	},
	["cls.rogue.muse.w05.005"] = {
		"Dry leather creaks. I oil mine the way other people brush down a horse: often, slowly, and with a little affection.",
		"A creak at the shoulder, so faint no one else would hear it. Later the leather gets its oil, and I get my peace.",
	},
	["cls.rogue.muse.w05.006"] = {
		"I've worked hard on a face nobody remembers: pleasant, plain, faintly bored. It's the best disguise I own, and it cost nothing.",
		"No scars on show, no bright colors, nothing to describe afterward. If a witness says 'someone, I think', I've done it right.",
		"The trick isn't hiding. It's being so ordinary that the eye slides off you like water off oilcloth.",
	},
	["cls.rogue.muse.w05.007"] = {
		"A lamp is an honest thing. It tells you exactly where not to stand.",
		"Every light makes a promise about where the dark will fall. I've built a whole life on reading those promises.",
		"Where the lamplight stops is a line drawn just for me. I never cross it by accident.",
	},
	["cls.rogue.muse.w05.008"] = {
		"A crowd is the best cover there is. Move at its speed, look where it looks, and you're one more leaf on the river.",
		"People think hiding needs dark corners. Give me a busy market instead: a hundred faces, and not one of them looking at mine.",
	},
	["cls.rogue.muse.w05.009"] = {
		"I know a dozen ways to leave a room without anyone noticing. I've never quite learned how to stay in one.",
		"Slipping out is easy; I could do it asleep. Staying, sitting down, letting someone look at me for a while: that's the hard lock.",
		"I can find the way out of any room before I've found a chair in it. That ought to worry me more than it does.",
	},
	["cls.rogue.muse.w05.010"] = {
		"Anger makes noise. I leave mine at the door like muddy boots, and pick it up on the way out if I still want it.",
		"Hot temper, heavy feet. The angrier I get, the slower and quieter I make myself move.",
	},
	["cls.rogue.muse.w05.011"] = {
		"The fear never really goes. I've only taught it to whisper, and to whisper useful things.",
		"A little dread keeps the steps light. The day I stop being afraid is the day I get careless, and careless doesn't last.",
		"Scared? Always, a bit. It's the taut wire under every quiet step, and I'd miss it if it snapped.",
	},
	["cls.rogue.muse.w05.012"] = {
		"They call a blow from behind dishonorable. Losing is dishonorable too, and it lasts a great deal longer.",
		"Fair fights are for people who can afford to lose them. I take the angle I'm given and leave the speeches to others.",
	},
	["cls.rogue.muse.w05.013"] = {
		"People think creeping is cowardice. Let them stand two paces from something that would kill them, and not breathe, and not run.",
		"There's a kind of nerve nobody sings about: keeping perfectly still while danger walks past close enough to touch.",
	},
	["cls.rogue.muse.w05.014"] = {
		"Being underestimated is a gift. I unwrap it slowly, and I never say thank you.",
		"Let them think I'm harmless, or dull, or not worth watching. I'll correct them later, and briefly.",
		"Nobody fears the quiet one at the back. That's my favorite seat.",
	},
	["cls.rogue.muse.w05.015"] = {
		"Luck? Luck is just preparation nobody happened to see.",
		"People call me lucky. I call it checking the floorboards twice.",
	},
	["cls.rogue.muse.w05.016"] = {
		"Never run when a walk will do. Running is a confession.",
		"Slow down. Nobody looks twice at someone who looks bored.",
	},
	["cls.rogue.muse.w05.017"] = {
		"I'm not sneaking. I'm walking considerately.",
		"This isn't creeping. It's good manners with soft soles.",
		"Creeping? No. I'm just making very little fuss about arriving.",
	},
	["cls.rogue.muse.w05.018"] = {
		"Loud people tell you everything about themselves. Quiet people only tell you to be careful.",
		"Watch the one who isn't talking. The talkers are busy; the quiet one is counting.",
	},
	["cls.rogue.muse.w05.019"] = {
		"I can be three different people before supper. The hard part is remembering which one owes money.",
		"A new walk, a new voice, another way of holding a cup, and I'm someone else entirely. Usually someone more polite.",
	},
	["cls.rogue.muse.w05.020"] = {
		"Relax. If I wanted your purse, you'd already be wondering where you'd left it.",
		"Stop clutching your pockets. All it does is show me which one matters.",
	},
	["cls.rogue.muse.w05.021"] = {
		"I could have been crueler today, and I wasn't. I keep a quiet count of those times. It's the only count I'm proud of.",
		"The quick way is the kind way, mostly. When there's a way that needs no blade at all, I like to take it, and I tell no one.",
	},
	["cls.rogue.muse.w05.022"] = {
		"Quiet feet and quick hands: that's the craft. What I do with them is my own business, and some days it's even honest.",
		"A good locksmith and a good burglar learned exactly the same lessons. The difference is mostly who's paying, and when.",
	},
	["cls.rogue.muse.w05.023"] = {
		"Falling well is half the trade. Go loose, roll, and never argue with the ground; it wins every time.",
		"Tuck the chin, give it the shoulder, keep rolling. A good fall costs a bruise. A stiff one costs a week.",
	},
	["cls.rogue.muse.w05.024"] = {
		"The dark is overrated. A busy street, all errands and elbows, hides more people than any alley ever did.",
		"Everyone watches the dark corners. Nobody looks at the person in plain view carrying a crate.",
	},
	["cls.rogue.muse.w05.025"] = {
		"Guards are easy; they believe their eyes. Beasts are the problem. A wolf believes its nose, and I've no answer to a nose.",
		"The first thing I check is which way the air is moving. Eyes can be fooled. Noses hold grudges.",
		"Air in my face, and I'm a ghost. Air at my back, and every hound for a mile knows what I had for supper.",
	},
	["cls.rogue.muse.w05.026"] = {
		"The first thing I learn in any house is which floorboard sings. Everything else can wait.",
		"Stairs creak in the middle and keep quiet at the edges. Nobody taught me that; I simply listened to a great many stairs.",
	},
	["cls.rogue.muse.w05.027"] = {
		"Other people see a wall. I see a drainpipe, two loose stones and a windowsill. Stairs, really, just badly arranged.",
		"There's no such thing as a wall. Only a ladder I haven't been introduced to yet.",
		"A locked gate is just an invitation to take a closer look at the hinges.",
	},
	["cls.rogue.muse.w05.028"] = {
		"I can't stop noticing. A missing button, fresh mud on a boot, a ring on the wrong finger. Some days I'd give a lot to look at a thing and see nothing.",
		"My eyes don't rest. They count exits, pockets, glances. Even when I beg them for a little quiet, they keep their tally.",
	},
	["cls.rogue.muse.w05.029"] = {
		"A pebble in my boot. Now. Of all the moments it could have picked.",
		"Something is crawling up my sleeve, and I'm not allowed to move. This craft has its glamorous days, and this isn't one.",
	},
	["cls.rogue.muse.w05.030"] = {
		"This isn't invisibility. Anyone who looked straight at me, close enough, would see me. The whole art is giving them no reason to.",
		"Hidden only means unnoticed. Stand too near, move too fast, and the trick comes apart like wet paper.",
	},
	["cls.rogue.muse.w05.031"] = {
		"Slowness is the price of not being seen. I move like cold honey, and the rest of the world won't wait for me.",
		"Every muscle held half-tight, every step a small decision. An hour of this tires me more than a run from one end of a valley to the other.",
		"Hidden means slow, and slow means sore. Nobody mentions how a careful crouch starts to burn after a while.",
	},
	["cls.rogue.muse.w05.032"] = {
		"From here I see everyone and nobody sees me. It sounds like power. Mostly it feels like standing outside a window.",
		"People are different when they think they're alone. Softer, sillier, sadder. I always feel I'm stealing a little of that, too.",
	},
	["cls.rogue.muse.w05.033"] = {
		"Each step picked by hand. Not the gravel, not the loose board, not the twig. Something soft, something solid, then the next.",
		"Toe, test, weight. Toe, test, weight. Counting keeps the feet honest.",
	},
	["cls.rogue.muse.w05.034"] = {
		"Just before anyone knows I'm here, the whole world seems to hold still with me. I'd trade a great deal for that moment.",
		"Unseen, I'm a question nobody has thought to ask yet. I like being that question.",
		"Nobody knows I'm here. For a little while, everything that happens next is mine to decide.",
	},
	["cls.rogue.muse.w05.035"] = {
		"goes perfectly still, listening, and moves on only once sure that nothing is listening back.",
		"flattens against the nearest cover and waits without moving a muscle, as patient as a stone.",
	},
	["cls.rogue.muse.w05.036"] = {
		"moves along the edges of things, unseen, and the world goes on about its business as though no one had passed.",
		"keeps low and unhurried, a quiet disturbance at the corner of nobody's eye.",
	},
	["cls.rogue.muse.w05.037"] = {
		"tests the ground ahead with the toe of a boot before trusting it with any weight.",
		"pauses mid-stride, foot raised, listening, then sets it down somewhere slightly different.",
	},
	["cls.rogue.muse.w05.038"] = {
		"takes in the surroundings in one unhurried sweep: the nearest cover, the nearest way out, the nearest pair of eyes.",
		"glances about with an idle air that misses absolutely nothing.",
	},
	["cls.rogue.muse.w05.039"] = {
		"tightens a strap that wasn't loose, then checks it again, just to be sure.",
		"shifts a sheath at the hip by a finger's width, and looks satisfied at last.",
	},
	["cls.rogue.muse.w05.040"] = {
		"stays motionless for so long that anyone passing would need a second look to be sure someone was there at all.",
		"settles into a stillness so complete it seems less like waiting than like belonging to the place.",
		"becomes part of the surroundings so thoroughly that a moth could settle on {g:his|her} sleeve undisturbed.",
	},
	["cls.rogue.muse.w05.041"] = {
		"balances a small knife point-down on one fingertip for a long moment, then sheathes it without a whisper of steel.",
		"spins a knife once around a finger, catches it by the grip, and puts it away as if nothing had happened.",
	},
	["cls.rogue.muse.w05.042"] = {
		"pats one pocket, then another, then a third, and seems quietly reassured by whatever is still there.",
		"counts something by touch inside a pouch, lips moving without a sound, and the total, apparently, comes out right.",
	},
	["cls.rogue.muse.w05.043"] = {
		"I trust three things without question: a well-oiled hinge, a well-made lock, and my own two hands. People take longer.",
		"Hinges, locks and knives have never lied to me. People have a worse record, and I'm one of the people.",
	},
	["cls.rogue.muse.w05.044"] = {
		"Every lock is somebody's small hope of keeping something safe. Even when I open one, I try to remember that.",
		"Behind each lock there was a person who worried. I like to think I can feel the worry in how stiff they made it.",
	},
	["cls.rogue.muse.w05.045"] = {
		"Strangers hand me their locked boxes and trust me to give them back. Open, even. It's oddly touching.",
		"Word gets around that I can open things. Suddenly everyone has a little box with a stuck lid and a hopeful face.",
	},
	["cls.rogue.muse.w05.046"] = {
		"Thieves' tools, they call these picks. I prefer 'persuasion kit'.",
		"They sell these as thieves' tools. Rude. I mostly use them on chests whose key nobody can find.",
	},
	["cls.rogue.muse.w05.047"] = {
		"The things people carry. A bent spoon, half a biscuit, a button that matches nothing. Every pocket is a small, sad museum.",
		"I've stopped expecting treasure from pockets. Lint, a copper, a tooth wrapped in a rag. Somebody loved that tooth.",
	},
	["cls.rogue.muse.w05.048"] = {
		"To lift something from a pocket you stop being a person for a moment. You become a draft, a brush of cloth, a thing nobody turns round for.",
		"The hand goes in while the other one breathes out. Never on the breath in; on the breath in, people notice everything.",
	},
	["cls.rogue.muse.w05.049"] = {
		"A tap behind the ear and a nice long nap. The gentlest thing I do, and nobody ever thanks me for it.",
		"Knocking someone out cold is an underrated kindness. Nobody gets hurt, and somebody gets a rest they badly needed.",
	},
	["cls.rogue.muse.w05.050"] = {
		"Evasion isn't magic. It's the body refusing, very quickly, to be wherever the trouble is about to land.",
		"When I must, I can make myself impossible to touch for a short while. Then it runs out, and I'd better be somewhere else.",
	},
	["cls.rogue.muse.w05.051"] = {
		"Sprinting is the one time I let myself be loud and graceless. Elbows, dust, no dignity whatsoever. It works.",
		"All this training in moving quietly, and sometimes the answer is to run like a startled hare.",
	},
	["cls.rogue.muse.w05.052"] = {
		"Vanishing costs a pinch of flash powder and a little pride. The powder I buy by the pouch. The pride I've learned to do without.",
		"One puff of powder and I'm gone, mid-fight, as if the floor had swallowed me. I've never stopped finding it slightly funny.",
	},
	["cls.rogue.muse.w05.053"] = {
		"Blinding powder, folded in paper, kept dry. I check it more often than I check my purse.",
		"A pinch thrown at the eyes buys me the room I need. Cruel, maybe, but kinder than most of the alternatives.",
	},
	["cls.rogue.muse.w05.054"] = {
		"Most problems are just heads facing the wrong way. A pebble tossed in the right spot turns them, and the problem wanders off to investigate.",
		"One small noise over there, and every eye goes over there. People are wonderfully obedient to a clatter.",
	},
	["cls.rogue.muse.w05.055"] = {
		"Spellcasters hate me. Something about being interrupted mid-word by a boot.",
		"Nothing silences a spell like a well-timed kick. Rude, I know. Effective, I also know.",
	},
	["cls.rogue.muse.w05.056"] = {
		"Twice I wash my hands after the vials, then once more for luck. The craft forgives plenty of mistakes, but not that one.",
		"Corks pressed tight, vials wrapped in rag, never in the same pocket as my food. Poison is a trade of small, careful habits.",
	},
	["cls.rogue.muse.w05.057"] = {
		"A dagger asks you to come close and mean it. A sword lets you keep a little distance. Either way the work is the same: find the opening.",
		"Short blade or long, it's never really about the edge. It's about where it goes, and when, and whether they saw it leave.",
	},
	["cls.rogue.muse.w05.058"] = {
		"I hone my edges a little and often, the way some people hum. It keeps the hands busy and the head quiet.",
		"A few strokes on the stone whenever I sit down. Not because the blade needs it. Because I do.",
		"The hiss of the stone along the edge is the only lullaby I trust.",
	},
	["cls.rogue.muse.w05.059"] = {
		"I hear a name once and it stays with me, along with the voice that said it and where the speaker was looking at the time.",
		"Names, faces, the order people come into a room. My memory keeps all of it, whether I ask it to or not.",
	},
	["cls.rogue.muse.w05.060"] = {
		"You'd be amazed what needs hushing when you're hiding: knees that click, a belt that creaks, a laugh that wants out at the worst time.",
		"The loudest thing about me is never my feet. It's the cough I've been saving up, or the joke I just thought of.",
	},
	["cls.rogue.muse.w05.061"] = {
		"I'm wonderful company. Ask anyone who noticed I was there.",
		"I'm told I'm a pleasure to have around. By the few who could say where I was standing.",
	},
	["cls.rogue.muse.w05.062"] = {
		"Taking things is easy. Putting them back without anyone noticing: now that's a trick worth showing off, and I can't show it to anyone.",
		"Sometimes I return what I've lifted, just to keep my hands honest. Nobody ever notices that either.",
	},
	["cls.rogue.muse.w05.063"] = {
		"Silence isn't empty. It has a grain, like wood, and if you move along the grain nobody hears you at all.",
		"There are a hundred kinds of quiet. The trick is to match the one you're standing in.",
		"Noise is a cloth full of holes. Step through the holes and nobody hears a thing.",
	},
	["cls.rogue.muse.w05.064"] = {
		"There's no last lesson in this craft. Every lock, every guard, every crowd teaches me something, usually by embarrassing me first.",
		"The day I think I'm good enough is the day somebody catches me. So I keep thinking I'm not.",
	},
	["cls.rogue.muse.w05.065"] = {
		"I stretch my fingers before anything delicate, one by one, like a musician before playing. Stiff hands are loud hands.",
		"My hands are the most valuable thing I own. Nails short, knuckles loose, and never, ever a fist against a wall.",
	},
	["cls.rogue.muse.w05.066"] = {
		"A length of thin cord, a bit of wax, a scrap of dark cloth, a few coppers for bread or luck. My pack is small, but every corner of it has a reason.",
		"Light enough to climb with, heavy enough to cope. I rearrange my pack more often than most people rearrange their opinions.",
	},
	["cls.rogue.muse.w05.067"] = {
		"A good day, by my measure: nobody looked at me twice, and I looked at everything.",
		"Simple pleasures. A door that opens without a sound. A crowd that parts without noticing. A stool in a corner with a view of the way in.",
	},
	["cls.rogue.muse.w05.068"] = {
		"Nobody warns you how dull the craft is. For every moment of nerve there are hours of crouching and thinking about lunch.",
		"The songs leave out the waiting. They also leave out the cramp in the calf, which is most of what I remember.",
	},
	["cls.rogue.muse.w05.069"] = {
		"Some of what I've done I'd rather not explain. Some of it was kind, and nobody saw that either. I hope the two weigh about the same.",
		"My good deeds are as quiet as my bad ones. If someone somewhere keeps the reckoning, I hope they have sharp eyes.",
	},
	["cls.rogue.muse.w05.070"] = {
		"Yes, I carry knives. Several. No, you can't see them. That's rather the point of carrying them like this.",
		"Everyone wants to know how many blades I've got on me. The honest answer is 'one more than you found'.",
	},
	["cls.rogue.muse.w05.071"] = {
		"Talk less, listen more, leave earlier than anyone expects. That's the whole method.",
		"Don't explain, don't boast, don't linger. Whatever's left over is luck.",
	},
	["cls.rogue.muse.w05.072"] = {
		"Wherever I am, part of me is already choosing where I'd hide if I had to. I don't think it ever switches off.",
		"I sleep light and I sleep facing the door. Rest, for me, is something done with one ear open.",
	},
	["cls.rogue.muse.w05.073"] = {
		"I've spent so long watching other people live that I sometimes forget I'm allowed to do it too.",
		"Every life I watch from a corner looks a little warmer than mine feels from the inside. Probably that's just the angle.",
		"I know the habits of a hundred strangers and the names of very few friends. Some bargain, that.",
	},
	["cls.rogue.muse.w05.074"] = {
		"I'm not gentle. I'm quiet. People confuse the two exactly once.",
		"Soft-spoken doesn't mean soft. Ask anyone who tested the difference.",
	},
	["cls.rogue.muse.w05.075"] = {
		"Steady hands are made, not born. Mine shook once. Now they only shake afterwards, where nobody's watching.",
		"The trick with nerves is to let them have their say later. During, I'm stone. After, I'm allowed to sit down.",
	},
	["cls.rogue.muse.w05.076"] = {
		"rolls {g:his|her} shoulders and flexes {g:his|her} fingers one at a time, like someone about to open something very delicate.",
		"cracks no knuckles, clears no throat, and still somehow gives the impression of getting ready.",
	},
	["cls.rogue.muse.w05.077"] = {
		"Rogue, they call it. It sounds wild and reckless. Most of my days are spent being extremely careful.",
		"There's nothing roguish about counting floorboards. If anything, I'm the tidiest person I know.",
	},
	["cls.rogue.muse.w05.078"] = {
		"Full plate sounds like a kitchen falling down the stairs. Every time I hear it, I wince for whoever's inside.",
		"Spellcasters hum, warriors clank. I'm the one nobody hears, and that suits me fine.",
	},
	["cls.rogue.muse.w05.079"] = {
		"If I do this well, nobody will ever tell a story about me. Some days that's a comfort, and some days it isn't.",
		"The best work leaves no tale behind. I've made my peace with being a footnote nobody wrote.",
		"Songs are written about people who were seen. I chose the other kind of life, and most days I'd choose it again.",
	},
	["cls.rogue.muse.w05.080"] = {
		"Quick hands, slow decisions. Get those the wrong way round and you won't get the chance to swap them back.",
		"Hurry the blade, never the choice. The choice is where most of us go wrong.",
	},
	["cls.rogue.muse.w05.081"] = {
		"Now and then I stamp a little, on purpose, just to hear myself arrive like an ordinary person.",
		"It's restful, once in a while, to whistle and scuff my boots and let the whole world know I'm coming.",
	},
	["cls.rogue.muse.w05.082"] = {
		"I could tie someone's bootlaces together from here and they'd never know. I won't. Probably.",
		"Unseen, and with all this time on my hands. It's very hard not to do something silly.",
		"Nobody notices me, and my hands itch to rearrange something. Someone's hat, maybe. A chair, a few inches to the left.",
	},
	["cls.rogue.muse.w05.083"] = {
		"Hidden. Now the questions, in order: what's watching, what's listening, and what's between me and where I'm going.",
		"Unseen is only the start. Next comes the path, then the timing, then the patience to let the two line up.",
	},
	["cls.rogue.muse.w05.084"] = {
		"Trust is the one thing I can't lift from anyone. When it's handed to me freely, I carry it like thin glass.",
		"I could take nearly anything from nearly anyone. Not trust. That one has to be given, which is why I keep it so carefully.",
	},
	["cls.rogue.muse.w05.085"] = {
		"steps around a spot that would have creaked, without once looking down to find it.",
		"stills a loose buckle with two fingers before it can clink, without breaking stride.",
	},
	["cls.rogue.muse.w05.086"] = {
		"Count the people in a room before you count anything else in it.",
		"First the eyes, then the doors, then the valuables. Get the order wrong once and there's no second lesson.",
	},
	["cls.rogue.quest_complete.w05.001"] = {
		"A pleasure doing business. Mostly the business part.",
		"Done. Should anything turn up missing, I was never here.",
		"There, all sorted. Don't bother checking your pockets; today I'm on the clock.",
	},
	["cls.rogue.quest_complete.w05.002"] = {
		"I learned more on that errand than anyone asked me to. I always do. I'll store it away like a squirrel with nuts.",
		"The job's done, but the useful part is whatever I noticed along the way. That never goes in the report.",
	},
	["cls.rogue.quest_complete.w05.003"] = {
		"accepts what is offered without looking at it, the way one returns a nod from an old acquaintance.",
		"weighs what is given for a moment in one palm, as if its true worth could be read from the heft.",
		"glances once over {g:his|her} shoulder before taking what is held out, purely from habit.",
	},
	["cls.rogue.quest_complete.w05.004"] = {
		"Another one off the list. I could get used to being useful.",
		"Done, and nobody got stabbed who didn't deserve it. Well. Probably.",
		"Finished. I'd bow, but bowing draws attention.",
	},
	["cls.rogue.quest_complete.w05.005"] = {
		"In my trade the usual reward is not getting caught. This makes a pleasant change.",
		"Rewarded for honest work. I'll try not to let it go to my head.",
		"Honest work, honest pay. I feel faintly unwell.",
	},
	["cls.rogue.quest_complete.w05.006"] = {
		"Job done, and the road's waiting. Nobody ever asks where I go next, which suits me.",
		"The thanks lasts a moment. The road after it lasts much longer, and I like the road better.",
	},
	["cls.rogue.quest_complete.w05.007"] = {
		"Next time, give me something difficult. I'm wasted on errands.",
		"Is that all? I'd limbered up for something harder.",
		"Easy. Suspiciously easy. I'll be watching my back on the way out.",
	},
	["cls.rogue.quest_complete.w05.008"] = {
		"Every task like this is practice. Moving unnoticed, choosing the moment, leaving clean. The task itself hardly matters.",
		"Whatever they think they paid for, what I got was rehearsal. Patience, timing, a quiet exit.",
	},
	["cls.rogue.quest_complete.w05.009"] = {
		"stifles a grin and manages, just barely, to look modest.",
		"puts on an expression of polite humility that would fool absolutely no one.",
	},
	["cls.rogue.quest_complete.w05.010"] = {
		"Said I'd do it. It's done.",
		"My word was on this. Now it's kept.",
		"Promised, delivered. Nothing more to say.",
	},
	["cls.rogue.quest_complete.w05.011"] = {
		"I did what was asked. Whether it was right is a question I'll put in my pack with the others, and carry.",
		"Done. I don't ask whose side a job is on; I only hope, now and then, that it was the decent one.",
	},
	["cls.rogue.quest_complete.w05.012"] = {
		"A fair trade. Rare enough in my line of work that I'll savor it.",
		"Fair's fair. I'll remember who pays on time.",
	},
	["cls.rogue.quest_complete.w05.013"] = {
		"That went well. I keep waiting for the catch, and for once there isn't one.",
		"Something done right, start to finish. I'll let myself enjoy it until the next thing goes wrong.",
	},
	["cls.rogue.quest_complete.w05.014"] = {
		"lets {g:his|her} gaze sweep the surroundings once, unhurried, before turning back to the business at hand.",
		"checks, out of long habit, who might be watching the exchange.",
	},
	["cls.rogue.quest_complete.w05.015"] = {
		"Signed, sealed, done. Well, unsigned. I don't leave my name on things.",
		"Done. If anyone asks who handled it, say a tall stranger did. Or a short one. Be vague.",
	},
	["cls.rogue.quest_complete.w05.016"] = {
		"Some jobs want a lock picked, some want a long walk. I like the first kind better, but I take both.",
		"Lockpicks or legwork, the job gets done either way. I just know which my fingers enjoy more.",
	},
	["cls.rogue.quest_complete.w05.017"] = {
		"That's that. Next.",
		"Handled. What else?",
		"Finished. Don't make a ceremony of it.",
	},
	["cls.rogue.quest_complete.w05.018"] = {
		"I measure myself by how little noise a job made. This one made very little.",
		"A good job is one nobody needs to tell stories about afterward. I think this was a good job.",
	},
	["cls.rogue.quest_complete.w05.019"] = {
		"makes a small show of patting {g:his|her} pockets, as if to prove everything in them got there honestly.",
		"turns up empty palms with a flourish, a little performance of innocence nobody requested.",
	},
	["cls.rogue.quest_complete.w05.020"] = {
		"One small trouble of the world tidied away, the way you'd straighten a crooked picture on the way past.",
		"The world is a messy room. I've put one more thing back where it belongs.",
	},
	["cls.rogue.quest_complete.w05.021"] = {
		"Nicely done, all of us. I'll pretend I did the hard part.",
		"Good work, everyone. I mostly stood where you couldn't see me, which counts.",
	},
	["cls.rogue.quest_complete.w05.022"] = {
		"Tell the bards. Actually, don't. Tell them it was someone else.",
		"If anyone makes a song of this, leave my name out. Put in someone with a nicer cloak.",
	},
	["cls.rogue.quest_complete.w05.023"] = {
		"Most of any job is waiting and walking. The bit worth telling lasts a few heartbeats, and I never tell it.",
		"Hours of patience, a moment of work, and then this: a nod and something for my trouble. It's a fair rhythm.",
	},
	["cls.rogue.quest_complete.w05.024"] = {
		"rocks once on {g:his|her} heels, pleased and trying not to show it.",
		"lets out a short breath through the nose, the closest thing to a laugh the occasion allows.",
	},
	["cls.rogue.quest_complete.w05.025"] = {
		"Need something else done quietly? Don't look for me. I'll turn up.",
		"If more work comes up, leave word anywhere. I hear most things eventually.",
	},
	["cls.rogue.quest_complete.w05.026"] = {
		"Small jobs, small pay, small lessons. Every master of the craft started on errands like this, I tell myself.",
		"Not glamorous work. But each little errand teaches my feet a road and my eyes a face. It adds up.",
	},
	["cls.rogue.quest_complete.w05.027"] = {
		"I've seen a great many of these through by now. The world still has more troubles than I have patience, but it's close.",
		"By now I could finish most jobs with my eyes half shut. I don't; ease is how people like me end up in ditches.",
	},
	["cls.rogue.quest_complete.w05.028"] = {
		"Generous. I'd have done it for less. Don't tell anyone I said that.",
		"You overpaid, a little. I won't mention it if you don't.",
	},
	["cls.rogue.victory.w05.001"] = {
		"slides the weapon home without looking, the way other people pocket a key.",
		"puts the weapons away in one motion that seems rehearsed in front of a mirror.",
	},
	["cls.rogue.victory.w05.002"] = {
		"And nobody even had to learn my name.",
		"Not bad. I'd tip myself, if I had the coin to spare.",
		"Lovely. I'll be humming the rest of the way.",
	},
	["cls.rogue.victory.w05.003"] = {
		"I telegraphed the finish. Next time, hide it better.",
		"It saw the last strike coming. Lucky for me it couldn't do anything about it.",
	},
	["cls.rogue.victory.w05.004"] = {
		"That was the short version. You wouldn't have liked the long one.",
		"I could've made that last longer. You're welcome.",
		"If you'd like a rematch, I'm hard to find.",
	},
	["cls.rogue.victory.w05.005"] = {
		"Nobody to thank, nobody to blame. Just me and the dust settling.",
		"Alone again, which is how I fight best and how I like it least.",
	},
	["cls.rogue.victory.w05.006"] = {
		"checks every one of {g:his|her} own pockets, as if the fight might have robbed {g:him|her} instead.",
		"pats down belt and pouches, counting, to be sure nothing walked off in the scuffle.",
		"runs a thumb along each buckle and strap, a little ritual to be sure the fight took nothing.",
	},
	["cls.rogue.victory.w05.007"] = {
		"And for my next trick: walking away.",
		"Thank you, thank you. No applause, I'm working.",
		"And the crowd goes wild. Well, the crowd of me.",
	},
	["cls.rogue.victory.w05.008"] = {
		"My grip's gone tight as wire. Open, close. Open. There.",
		"Fingers ache from holding on. They'll forgive me by tomorrow.",
	},
	["cls.rogue.victory.w05.009"] = {
		"With more speed, more strength and a great deal more luck, you'd have had me.",
		"Close. Well, no. Not close at all, actually.",
		"Good effort. Wrong opponent.",
	},
	["cls.rogue.victory.w05.010"] = {
		"stays crouched a moment longer than needed, head bowed, before rising.",
		"lingers over the fallen foe for a breath, then turns away without a word.",
	},
	["cls.rogue.victory.w05.011"] = {
		"That's the feeling. That half a heartbeat where it knows, and it's already over.",
		"I love the moment it realizes. It always comes a moment too late.",
	},
	["cls.rogue.victory.w05.012"] = {
		"Tidy. I hate leaving a mess.",
		"Clean. Nobody will ever know how close that was. Except me.",
		"Not one wasted move. Well, maybe one.",
	},
	["cls.rogue.victory.w05.013"] = {
		"Five steps of setup and one to finish. Today the arithmetic worked.",
		"Built it up, spent it all, and the sum came out right.",
	},
	["cls.rogue.victory.w05.014"] = {
		"rolls {g:his|her} wrists, one way and then the other, until they stop buzzing.",
		"shakes out {g:his|her} hands as though flicking off water.",
	},
	["cls.rogue.victory.w05.015"] = {
		"You hesitated. I didn't.",
		"One wasted heartbeat on your side. That's all it took.",
		"You gave me an inch. I only ever need the inch.",
	},
	["cls.rogue.victory.w05.016"] = {
		"I'm good at this. Some days that's a comfort and some days it's a weight.",
		"Skill like mine is a strange thing to be proud of. I'm proud anyway.",
	},
	["cls.rogue.victory.w05.017"] = {
		"Did anyone see that? No? Typical. My best work, always unwitnessed.",
		"My finest moment, and not a soul watching. Story of my trade.",
	},
	["cls.rogue.victory.w05.018"] = {
		"Nice work up front. I'll take the credit for the rear.",
		"Some of you took the hits, I took the openings. Fair split, I'd say.",
	},
	["cls.rogue.victory.w05.019"] = {
		"Nobody noticed me in that one. In a group, that's a compliment.",
		"I never once had its attention. Whoever stood in front earned their supper.",
	},
	["cls.rogue.victory.w05.020"] = {
		"And not a pocket on it. Honestly, what was the point?",
		"A whole fight and not a single coin to show for it. Animals.",
	},
	["cls.rogue.victory.w05.021"] = {
		"They had a face, and a reason, and now only one of us has either.",
		"Someone may be waiting for that one to come home. I try not to think about it.",
	},
	["cls.rogue.victory.w05.022"] = {
		"Stay down this time. Second deaths are supposed to be final.",
		"Back to the dirt with you, and do try to stay there.",
		"Once was a tragedy. Twice is just careless.",
	},
	["cls.rogue.victory.w05.023"] = {
		"One pin out, and the whole thing quits. I love machines.",
		"There. It's just scrap now, and scrap doesn't hold grudges.",
	},
	["cls.rogue.victory.w05.024"] = {
		"How do you finish something with no throat, no heart, no back? Apparently like that.",
		"Not sure what I hit, exactly. Something in there gave up.",
	},
	["cls.rogue.victory.w05.025"] = {
		"That one had no business losing to me. And yet.",
		"I'll be telling that one for weeks. Quietly, to myself.",
		"On paper, I lose that. I've never trusted paper.",
	},
	["cls.rogue.victory.w05.026"] = {
		"Too close. My whole craft is not getting hit, and I got hit plenty.",
		"So much for being hard to hit. I'll be feeling that one.",
	},
	["cls.rogue.victory.w05.027"] = {
		"is already three steps away before the foe has finished falling.",
		"turns {g:his|her} back on the fight while the foe is still falling, certain how it ends.",
	},
	["cls.rogue.victory.w05.028"] = {
		"Done. Now, where was I going?",
		"Right. Back to whatever I was doing before you.",
	},
	["cls.rogue.victory.w05.029"] = {
		"Somewhere, a trainer would call that sloppy. That trainer isn't here.",
		"Not a move I'd show a teacher. It worked, though, and teachers aren't here.",
	},
	["cls.rogue.victory.w05.030"] = {
		"steps back from the fallen foe as though it had nothing to do with {g:him|her}.",
		"steps over the fallen foe with the polite care of someone leaving a crowded room.",
	},
	["cls.rogue.victory.w05.031"] = {
		"That's the trouble with fighting fair. You tried it.",
		"You played by the rules. Bold choice.",
		"Honest to the end. I almost admire it.",
	},
	["cls.rogue.victory.w05.032"] = {
		"Listen. Nothing coming. All right, now I can breathe.",
		"First I listen, then I breathe. The other way round gets people killed.",
	},
	["cls.rogue.victory.w05.033"] = {
		"Another satisfied customer. Well. Another customer.",
		"No refunds, I'm afraid.",
		"Thank you for your business.",
	},
	["cls.rogue.victory.w05.034"] = {
		"straightens {g:his|her} collar and cuffs, as if about to walk back into polite company.",
		"brushes a smear of dirt from a sleeve, mildly offended by it.",
	},
	["cls.rogue.victory.w05.035"] = {
		"Fast enough. Today I was fast enough.",
		"Every fight is a race. I like winning races.",
		"I beat it and the doubt both, by a step. Good.",
	},
	["cls.rogue.victory.w05.036"] = {
		"Pity it had no lockbox on it. My picks are getting restless.",
		"Nothing locked anywhere on it. My fingers feel cheated.",
	},
	["cls.rogue.victory.w05.037"] = {
		"I should've checked those pockets before I said hello.",
		"Forgot to lighten the pockets first. Sloppy, and expensive.",
	},
	["cls.rogue.victory.w05.038"] = {
		"Should've let me walk past. Easier for both of us.",
		"I offered you a quiet day. Well, I meant to.",
	},
	["cls.rogue.victory.w05.039"] = {
		"Breathing, whole enough, and owing nobody. I'll call that a fair day.",
		"Still in one piece, near enough, and in no one's debt. That's a good account.",
	},
	["cls.rogue.victory.w05.040"] = {
		"I'll see myself out.",
		"Don't get up. I can find my own way.",
		"No need to see me off.",
	},
	["cls.rogue.victory.w05.041"] = {
		"The quiet after is the only part of this I'd call mine.",
		"Afterward is when I feel most alone, and I've learned to like it.",
		"Everyone else talks after a fight. I'd rather listen to nothing.",
	},
	["cls.rogue.victory.w05.042"] = {
		"counts {g:his|her} remaining tricks on {g:his|her} fingers, then nods: enough for the next one.",
		"takes quick stock of pouches, edges and breath, and finds all three acceptable.",
	},
	["cls.rogue.victory.w05.043"] = {
		"Next time, bring friends. You'll still lose, but you'll have company.",
		"Bring help next time. It won't change much, but you'll feel better.",
	},
	["cls.rogue.attack.w08.001"] = {
		"Behind you. Always behind you.",
		"You should have watched your back. Everyone should.",
		"From the back. Terribly rude, I know.",
	},
	["cls.rogue.attack.w08.002"] = {
		"That's one. They add up.",
		"Another nick. I'm a patient sort.",
		"Small cut. Then another. You'll see where this goes.",
	},
	["cls.rogue.attack.w08.003"] = {
		"All those little cuts were me saving up. Here's the bill.",
		"Saved up, now spent. All of it at once.",
		"Every opening I found, cashed in together.",
	},
	["cls.rogue.attack.w08.004"] = {
		"Can't see? That's the idea.",
		"Eyes watering? Take a moment. I'll use it.",
	},
	["cls.rogue.attack.w08.005"] = {
		"Hush. Nobody wanted to hear that one.",
		"No speeches. Not today.",
		"Whatever you were about to say, keep it.",
	},
	["cls.rogue.attack.w08.006"] = {
		"Just there, under the ribs. Your legs will be along shortly.",
		"Stay put a moment. I won't be long.",
	},
	["cls.rogue.attack.w08.007"] = {
		"Feet first. The blade only goes where the feet have already been.",
		"Small cuts, many of them. Patience is the sharpest thing I carry.",
		"Watch the shoulder, not the weapon. The shoulder always tells first.",
	},
	["cls.rogue.attack.w08.008"] = {
		"Stings, does it? That was rather the point.",
		"You felt that one, I see. Splendid.",
		"Sorry, was that a vital bit? Hard to tell with you.",
	},
	["cls.rogue.attack.w08.009"] = {
		"slips half a step to the side, and the steel goes in where the guard used to be.",
		"turns a stumble into a lunge, the blade flashing low and gone again.",
		"feints high with one hand and strikes low with the other, too quick to follow.",
	},
	["cls.rogue.attack.w08.010"] = {
		"Faster now. The rhythm belongs to me.",
		"Quicker hands. Now the dance is mine to lead.",
	},
	["cls.rogue.farewell.w08.001"] = {
		"I'm off. You won't see me leave, so let's say it now.",
		"Farewell. If anyone asks, you never saw me.",
		"Goodbye. Keep your purse close; not on my account, of course.",
	},
	["cls.rogue.greet.w08.001"] = {
		"Hello. Relax, your pockets are safe. With me, anyway.",
		"Well met. Don't mind me; I'm only passing through, the quiet way.",
	},
	["cls.rogue.levelup.w08.001"] = {
		"A little quicker than yesterday. Quick is the only kind of strong I care about.",
		"Steadier hands, a softer step. Somewhere a lock just got easier, and doesn't know it yet.",
		"Better. Not louder, not bigger. Better at not being where the blow lands.",
	},
	["cls.rogue.levelup.w08.002"] = {
		"Better at this every day. Lock your doors.",
		"Sharper, quieter, nimbler. Tell the guards. Actually, don't.",
		"Coming along nicely. Someone's strongbox should be getting nervous.",
	},
	["cls.rogue.lowhp.w08.001"] = {
		"Somebody here is cheating, and for once it isn't me.",
		"Unfair. That's supposed to be my side of the bargain.",
		"I hate a fair fight. This one's getting fair, and I hate it more.",
	},
	["cls.rogue.lowhp.w08.002"] = {
		"Exits: none. Blades: one. Breaths left: don't count those.",
		"Take stock. One knife, no door, and a body that's about done arguing.",
		"Inventory: a blade, a wall at my back, and very little else. Make it enough.",
	},
	["cls.rogue.lowhp.w08.003"] = {
		"drops low and circles just out of reach, buying heartbeats one at a time.",
		"goes quiet and small, the way a cornered animal does just before it bites.",
		"spits to one side and shifts {g:his|her} grip, eyes narrowed to two cold slits.",
	},
	["cls.rogue.lowhp.w08.004"] = {
		"You've cut me. Now you have my full attention.",
		"First blood was yours. The last of it will be mine.",
		"Good hit. Enjoy it; it was your only one.",
	},
	["cls.rogue.lowhp.w08.005"] = {
		"Run or finish it. Decide now, before my legs decide for me.",
		"One heartbeat to choose: cut or flee. Choose well, choose fast.",
		"Too slow to run, too hurt to dance. Then end it quickly.",
	},
	["cls.rogue.lowhp.w08.006"] = {
		"If I go down here, it'll be quietly. That's how I've done everything else.",
		"No one will hear me fall. I spent years learning that, and now it's the part I like least.",
		"A quiet end, if it comes. Fitting, I suppose. I never cared for an audience.",
	},
	["cls.rogue.lowhp.w08.007"] = {
		"Could we talk about this? Split the take, maybe? No? Worth asking.",
		"Is this a bad moment to offer you a share?",
		"I'm open to negotiation. Very open. Bleeding, in fact.",
	},
	["cls.rogue.lowhp.w08.008"] = {
		"Breathe through the teeth. Keep the steel low. Don't let them see it.",
		"Pain later. Right now, eyes on the hands, not the face.",
		"Bleeding is just a clock. Beat the clock.",
	},
	["cls.rogue.lowhp.w08.009"] = {
		"wobbles, catches {g:himself|herself} on nothing at all, and somehow turns the stumble into a feint.",
		"staggers sideways, and even {g:he|she} could not say how much of it is an act.",
	},
	["cls.rogue.lowhp.w08.010"] = {
		"Right. No more playing nice.",
		"Enough. Now I'm properly cross.",
		"That's my blood on my good boots. You'll pay for both.",
	},
	["cls.rogue.lowhp.w08.011"] = {
		"Grip's going slick. Wipe it, hold it, keep holding it.",
		"Fingers going numb. Of everything I could lose, not those.",
		"The hilt keeps sliding. Two hands if I have to. Don't drop it.",
	},
	["cls.rogue.lowhp.w08.012"] = {
		"I misjudged that one. If I live, I'll study it. If not, someone else can.",
		"Lesson noted: never take a fight just because the purse looked fat.",
		"Greed, this is what you cost. I'll want a word with you later.",
	},
	["cls.rogue.lowhp.w08.013"] = {
		"Come and finish it, then. Closer. A little closer.",
		"Want the last of me? Step in and take it. Mind the knife.",
		"You'll have to work for the rest. I don't come cheap.",
	},
	["cls.rogue.lowhp.w08.014"] = {
		"lets {g:his|her} guard sag a hair, as if spent, and waits for the foe to believe it.",
		"keeps the blade flat along the forearm, swaying, patient as a sprung trap waiting to close.",
	},
	["cls.rogue.lowhp.w08.015"] = {
		"Whoever loots my body gets my purse. Over my dead... ah. Right. Stay up, then.",
		"I am not letting some stranger go through my pockets. Get up. Stay up.",
		"Somebody would rifle my pockets afterward. The insult alone is keeping me on my feet.",
	},
	["cls.rogue.pray.w08.001"] = {
		"If anything up there listens to my sort: quiet floors, loose locks, and one more morning.",
		"Whatever keeps watch over those who work unseen: keep my step soft and my luck long, and I'll ask for nothing else. Today.",
	},
	["cls.rogue.quest_progress.w08.001"] = {
		"Partway there. A job's like a lock: the first pins are easy, the last one decides everything.",
		"Some of it done. Every job has an easy middle that lies to you about the end.",
		"Getting there. The careless ones get caught on the last stretch, never the first.",
	},
	["cls.rogue.quest_progress.w08.002"] = {
		"That's the lot. Now to get paid before anyone changes their mind.",
		"Done. Let's collect, and count it twice.",
		"All of it. Time to go and look trustworthy at someone.",
	},
	["cls.rogue.quest_progress.w08.003"] = {
		"ticks off a tally under {g:his|her} breath, lips barely moving, and slips onward.",
		"pauses in a patch of shade to reckon what's left, then moves off without a sound.",
		"counts something on {g:his|her} fingers, hides the hand again, and goes on.",
	},
	["cls.rogue.reputation_change.w08.001"] = {
		"They trust me a little more now. In my trade, that's either an honor or an opportunity. I'm choosing honor. Mostly.",
		"A warmer welcome than before. Funny how much easier honest work gets when people stop counting the spoons.",
		"More doors open to me now, and I didn't have to pick a single one.",
	},
	["cls.rogue.rez.w08.001"] = {
		"Back. Death was the one door I couldn't pick, and it opened anyway, from the other side.",
		"Alive again. Even death couldn't keep hold of me; I slip out of everything sooner or later.",
	},
	["cls.rogue.thanks.w08.001"] = {
		"Thanks. I owe you one, and I always pay. Eventually.",
		"Much obliged. Don't worry, I'm not keeping count. I am, actually.",
	},
	["cls.rogue.thanks.w08.002"] = {
		"Thank you. Help with no price on it; I'll need a while to work out what that's like.",
		"My thanks. I keep looking for the catch, and there isn't one. Strange.",
	},
	["cls.rogue.threat.w08.001"] = {
		"You won't hear me coming. You'll only feel it.",
		"Next time something creaks behind you, it won't be the floor.",
		"Get used to looking over your shoulder. It won't help, but it'll pass the time.",
	},
	["cls.rogue.threat.w08.002"] = {
		"Keep talking. I'm learning where you're soft.",
		"I've a knife for every bad idea you're about to have.",
		"Go on, make your move. I've already made three of mine.",
	},
	["cls.rogue.threat.w08.003"] = {
		"Nothing personal. It never is. That's what should worry you.",
		"I don't hate you. I don't need to. Think about that.",
	},
	["cls.rogue.threat.w08.004"] = {
		"Walk away while your legs still listen to you.",
		"Touch my things again and count your fingers after.",
		"Leave now. I won't say it a second time; I'll just do the other thing.",
	},
	["cls.rogue.threat.w08.005"] = {
		"I'd smile back, but you'd only worry what I was smiling at.",
		"Relax. If I wanted you dead, you'd be wondering why your back felt cold.",
	},
	["cls.rogue.battle.w29.angle.001"] = {
		"If it turned to face me first, fine. The front is where I start, not where I stay.",
		"Faced head-on? Then the front is only my starting point.",
	},
	["cls.rogue.battle.w29.angle.002"] = {
		"The angle isn't given. It's walked to, one sidestep after another.",
		"Nobody hands over a good angle. The feet go and get it.",
	},
	["cls.rogue.battle.w29.angle.003"] = {
		"drifts around the foe in an unhurried half-circle, like someone strolling round a statue they haven't decided to buy.",
		"wanders a slow half-circle around the foe, looking for the side it likes least.",
		"strolls a wide arc around the foe, unhurried, picking a side to keep.",
	},
	["cls.rogue.battle.w29.angle.004"] = {
		"Stand where it has to turn its whole body to see me. Turning costs it a moment; the moment is mine.",
		"A little off to one side. Wherever its eyes have to work hardest.",
	},
	["cls.rogue.battle.w29.angle.005"] = {
		"Turn around. No? Then I'll come round.",
		"You're facing the wrong way. Don't worry, I'll fix it for you.",
		"Keep looking at where I was. It's very flattering.",
	},
	["cls.rogue.battle.w29.angle.006"] = {
		"If the opening went wide, file it with the lessons and keep moving.",
		"A missed opener? No time to sulk about it.",
	},
	["cls.rogue.battle.w29.angle.007"] = {
		"slides a shoulder's width to the left, and suddenly the foe's whole guard is pointing at nothing.",
		"steps half a pace aside, enough that the foe's stance is aimed at empty air.",
		"moves a single step off the line, and the line goes on without {g:him|her}.",
	},
	["cls.rogue.battle.w29.angle.008"] = {
		"Front on is the worst seat in the house. Changing seats.",
		"Nobody good at this stays in front for long.",
	},
	["cls.rogue.battle.w29.angle.009"] = {
		"Every foe has a side it can't guard without turning. Find it before it finds that out.",
		"There's always one side it can't cover without a turn. Get there first.",
	},
	["cls.rogue.battle.w29.angle.010"] = {
		"If you spotted me, well done. It won't help you find me twice.",
		"Sharp eyes, if they caught me. Let's test them again.",
	},
	["cls.rogue.battle.w29.angle.011"] = {
		"edges around until the foe is chasing its own shoulder in a slow circle.",
		"works the foe round by inches, and by inches its guard falls behind.",
	},
	["cls.rogue.battle.w29.angle.012"] = {
		"You've a back like everyone else. I'm just more interested in it than most.",
		"Lovely back. I'd like a closer look.",
	},
	["cls.rogue.battle.w29.angle.013"] = {
		"Four legs, where there are four, turn slower than two. The flank stays open a moment longer than it thinks.",
		"It turns like a cart. Get to the side before it finishes.",
	},
	["cls.rogue.battle.w29.angle.014"] = {
		"Below the knee is the only angle a giant offers. Fine. I like knees.",
		"Up there is the head. Down here are the ankles. Easy choice.",
	},
	["cls.rogue.battle.w29.angle.015"] = {
		"Watch where it gathers itself before it lashes out. Stand anywhere else.",
		"It swells before it strikes. The angle is wherever the swelling isn't.",
	},
	["cls.rogue.battle.w29.angle.016"] = {
		"Not the front, never the front. And mind the tail on the way past.",
		"Teeth at one end, tail at the other. The sides it is.",
	},
	["cls.rogue.battle.w29.angle.017"] = {
		"circles the dead thing anyway, though it has long stopped caring which way it faces.",
		"works toward the corpse's flank out of habit; the dead turn as stiffly as they walk.",
		"steps round the walking dead as one steps round a fallen beam.",
	},
	["cls.rogue.battle.w29.angle.018"] = {
		"Demons like to watch everything at once. Make it choose what to watch.",
		"It wants every side covered. Give it two places to look and take the third.",
	},
	["cls.rogue.battle.w29.angle.019"] = {
		"When it picks one of you to hate, wave. I'll be where it isn't looking.",
		"Whoever it chases, lead it in a slow turn. I'll meet it on the way round.",
	},
	["cls.rogue.battle.w29.angle.020"] = {
		"If it comes at the group head-on, fine: head-on things still have a far side.",
		"Whatever charges a whole group is slow to turn around afterward.",
	},
	["cls.rogue.battle.w29.angle.021"] = {
		"Let it put everything into the first swing. A big swing leaves a big door.",
		"Big first swings open big gaps. Wait for one.",
	},
	["cls.rogue.battle.w29.angle.022"] = {
		"If this is you catching me, congratulations. It's also you being caught.",
		"Who found whom? Doesn't matter now.",
	},
	["cls.rogue.battle.w29.angle.023"] = {
		"drops a shoulder and slides off the foe's line, letting any first rush go past to nowhere.",
		"sways out of the way of whatever the foe meant to do first.",
		"gives ground to the side, never backward, and the foe's first effort lands on air.",
	},
	["cls.rogue.battle.w29.angle.024"] = {
		"The best angle is the one it just stopped watching.",
		"Wherever its attention just left, that's where I'm going.",
	},
	["cls.rogue.battle.w29.angle.025"] = {
		"Turn your back for me, would you? Just for a moment.",
		"Show me your back. I have something sharp that wants a word.",
	},
	["cls.rogue.battle.w29.angle.026"] = {
		"Spotted sooner than I wanted? Then the next few moments are about keeping my skin, not about winning.",
		"Surprise gone? Survive the opening first. Winning comes after.",
	},
	["cls.rogue.battle.w29.angle.027"] = {
		"tilts the approach a few degrees off true, aiming not at the foe but at the space just beside it.",
		"aims beside the foe rather than at it, and arrives at the angle.",
	},
	["cls.rogue.battle.w29.angle.028"] = {
		"Face me all you like. I'm not staying where you're facing.",
		"Square up if it helps you. I won't be there.",
	},
	["cls.rogue.battle.w29.angle.029"] = {
		"If the clever way in is closed, there's always the stubborn way.",
		"Clever approach gone? Stubborn will do.",
	},
	["cls.rogue.battle.w29.angle.030"] = {
		"The jolt that roots it to the spot, if I get to land it, buys more than any single cut.",
		"Rooted and dazed beats wounded and angry. When I can, I choose rooted.",
	},
	["cls.rogue.battle.w29.angle.031"] = {
		"An angle isn't a place, it's a moment. It moves every time the foe does.",
		"The good angle wanders. Follow it with the feet.",
	},
	["cls.rogue.battle.w29.angle.032"] = {
		"Don't mind me. I'm just walking round to your good side. Well, my good side.",
		"Hold on, I'm finding a better spot. This one has a dreadful view.",
	},
	["cls.rogue.battle.w29.angle.033"] = {
		"watches where the foe's attention snags, then moves the other way around it.",
		"notes where the foe keeps glancing and plots a path around the far side of it.",
		"reads where the foe expects trouble and goes to the other place.",
	},
	["cls.rogue.battle.w29.angle.034"] = {
		"Hardly worth a careful approach. Habit says take it anyway; habits are cheaper than lessons.",
		"Too easy a foe for all this circling. The feet don't know the difference.",
	},
	["cls.rogue.battle.w29.angle.035"] = {
		"With this one, the angle is all I have. Lose it and I lose everything after.",
		"Strength I don't have. An angle I can find. Find it.",
	},
	["cls.rogue.battle.w29.angle.036"] = {
		"From the front, if you insist. I'll correct that on the way round.",
		"Head-on? How old-fashioned.",
	},
	["cls.rogue.battle.w29.angle.037"] = {
		"Let it see me if it must. What it sees is where I'm leaving from.",
		"Being seen is fine. Being where I was seen is the mistake.",
	},
	["cls.rogue.battle.w29.angle.038"] = {
		"cuts across the foe's path at a slant, so that its first step forward lands beside {g:him|her}, not on {g:him|her}.",
		"angles in from the side, making the foe's first step a step toward nothing.",
	},
	["cls.rogue.battle.w29.angle.039"] = {
		"Half the craft is just refusing to stand where things are pointed.",
		"Most of this trade is not being in front of things.",
	},
	["cls.rogue.battle.w29.angle.040"] = {
		"{target}, you're facing the wrong way. Allow me.",
		"Over here, {target}. No, the other over here.",
	},
	["cls.rogue.battle.w29.angle.041"] = {
		"Look at me all you like, {target}. You'll be looking at where I was.",
		"Eyes front, {target}. I'll be round the side.",
	},
	["cls.rogue.battle.w29.angle.042"] = {
		"sidles left with the air of someone who has just noticed something interesting on the floor.",
		"drifts sideways, looking almost bored, which is exactly when the angle opens.",
		"wanders off the foe's line with an air of complete innocence.",
	},
	["cls.rogue.battle.w29.angle.043"] = {
		"A foe facing me is a foe with all its tools. Take one away by moving.",
		"Straight on, it gets to use everything it has. Sideways, maybe half.",
	},
	["cls.rogue.battle.w29.angle.044"] = {
		"I'm not circling you. I'm admiring you from several directions.",
		"Don't move, I'm trying to find your good side. You may not have one.",
	},
	["cls.rogue.battle.w29.angle.045"] = {
		"A breath held, a breath let go, and the first step sideways goes out with it.",
		"Breathe out on the move. The angle is easier on an empty chest.",
	},
	["cls.rogue.battle.w29.angle.046"] = {
		"lets out a slow breath and is already a step to the side when it ends.",
		"exhales once through the nose, and the exhale carries {g:him|her} off the foe's line.",
	},
	["cls.rogue.battle.w29.angle.047"] = {
		"Things that rush in can't stop to turn. Step aside and let the rush do the work.",
		"A charge is a promise to keep going straight. Be elsewhere when it keeps it.",
	},
	["cls.rogue.battle.w29.angle.048"] = {
		"Trainers keep saying to get round to the side. Easy to say when the thing isn't swinging at you.",
		"Go for the side, they say. The side keeps moving.",
	},
	["cls.rogue.battle.w29.angle.049"] = {
		"finds the angle almost without looking, the way a long-practiced hand finds the pocket of a coat.",
		"slips to the foe's flank with the unthinking ease of very long practice.",
	},
	["cls.rogue.battle.w29.angle.050"] = {
		"Mind your flanks. Both of them. I can't be on two at once, but you won't know which.",
		"Guard your left. Or your right. Guess.",
	},
	["cls.rogue.battle.w29.angle.051"] = {
		"Getting to the far side of something is a journey of about four steps, and every one of them argues.",
		"Four steps to its far side. Each one is a small fight of its own.",
	},
	["cls.rogue.battle.w29.angle.052"] = {
		"steps round the foe as politely as one steps round a puddle, and with about as much respect.",
		"goes around the foe the way one goes around a chair left in a doorway.",
		"sidesteps the foe like an obstacle on a busy stair.",
	},
	["cls.rogue.battle.w29.angle.053"] = {
		"When it turns its head to anything else, that's not a gap. That's an invitation.",
		"A turned head is a signed invitation.",
	},
	["cls.rogue.battle.w29.angle.054"] = {
		"People guard the side they hold their weapon on. Go round the other way.",
		"Whatever hand it fights with, the other shoulder is the slow one.",
	},
	["cls.rogue.battle.w29.angle.055"] = {
		"circles the machine looking for the side its builder forgot to finish.",
		"walks around the contraption as an inspector would, hunting the unfinished side.",
	},
	["cls.rogue.battle.w29.angle.056"] = {
		"If the opening was meant to be a secret, it's out now. Fast, rude honesty from here.",
		"Secret's out, if it ever was one. Rude and fast, then.",
	},
	["cls.rogue.battle.w29.angle.057"] = {
		"The one up front takes the first blow. My job is to make it sorry it isn't watching me.",
		"While it squares off with the front line, the long way round is open to me.",
	},
	["cls.rogue.battle.w29.angle.058"] = {
		"There's a graceful version of this and an ugly one. You get to find out which.",
		"Graceful or ugly, you'll get one of them.",
	},
	["cls.rogue.battle.w29.angle.059"] = {
		"strikes and moves in the same motion, already hunting the next angle.",
		"never stays where the first blow left {g:him|her}.",
	},
	["cls.rogue.battle.w29.angle.060"] = {
		"Knees bent, weight forward, and the first sidestep already chosen. The rest follows the knees.",
		"Bent knees go sideways faster than straight ones. Keep them bent.",
	},
	["cls.rogue.battle.w29.angle.061"] = {
		"Hold still while I walk round you. It's rude to turn while someone's walking.",
		"Don't turn, I'm nearly round.",
		"No peeking over your shoulder. Spoils the surprise.",
	},
	["cls.rogue.battle.w29.angle.062"] = {
		"Which way are you going to turn? Take your time. Wrong either way.",
		"Left or right? Pick one. I'll be on the other.",
	},
	["cls.rogue.battle.w29.angle.063"] = {
		"Stand square to me if you like. I don't do square.",
		"Straight lines are for people who want to be hit.",
		"I don't come at things straight. It isn't my shape.",
	},
	["cls.rogue.battle.w29.angle.064"] = {
		"Spot me, don't spot me, it comes out the same.",
		"Seen or not, I was on my way regardless.",
	},
	["cls.rogue.battle.w29.angle.065"] = {
		"Keep turning. You'll get dizzy before you get me.",
		"Spin all you like. I'm faster at walking than you are at turning.",
	},
	["cls.rogue.battle.w29.angle.066"] = {
		"Excuse me. Just squeezing past to your other side.",
		"Pardon. Coming through. To your flank.",
	},
	["cls.rogue.battle.w29.angle.067"] = {
		"Wherever you're looking, it's the wrong place. That's not a threat, it's a habit.",
		"Look anywhere you like. I'll be somewhere else on principle.",
	},
	["cls.rogue.battle.w29.feint.001"] = {
		"Knees soft, weight forward, feet never crossed. Begin.",
		"Never cross the feet. Crossed feet are a door left open for a shove.",
		"Soft knees, short steps, heels barely touching. The body remembers if I let it.",
	},
	["cls.rogue.battle.w29.feint.002"] = {
		"steps inside the foe's reach, where long blows have no room.",
		"slips past the end of the foe's reach and settles in close, too near to be struck cleanly.",
		"closes the last stride at an angle, ending up inside the arc of every heavy blow.",
	},
	["cls.rogue.battle.w29.feint.003"] = {
		"Back up all you like. I'm coming with you.",
		"You step away, I step with you. It's almost romantic.",
		"Distance? Never heard of it. I'm the one standing on your toes.",
	},
	["cls.rogue.battle.w29.feint.004"] = {
		"It turns, I turn with it. Stay on the shoulder it can't see past.",
		"Every time it pivots, I pivot further. Let it chase its own tail.",
		"Keep it turning. Something always turning is never quite ready.",
	},
	["cls.rogue.battle.w29.feint.005"] = {
		"starts a strike, abandons it halfway, and lets the foe defend against nothing.",
		"sells a lunge with the shoulders alone, then does something else entirely.",
		"fakes a commitment so convincing that the foe braces for a blow that never leaves.",
	},
	["cls.rogue.battle.w29.feint.006"] = {
		"My shoulder lies. My feet tell the truth. Guess which you watch.",
		"Watch my eyes, if it helps. They're in on the trick.",
		"That move I just started? A rumor. Don't believe everything you see.",
	},
	["cls.rogue.battle.w29.feint.007"] = {
		"Eyes up here. No, wait. Close them a moment.",
		"A little jab at the face, and you lose a moment. I collect moments.",
		"The face first. It can't hit what it can't see, and I need a moment.",
	},
	["cls.rogue.battle.w29.feint.008"] = {
		"Jab the eyes, step round, start fresh from the better side.",
		"Take its eyes for a moment, then use the moment to change sides. Never stay where it last saw me.",
		"A quick jab to the face buys a pause. The pause is for walking round, not for gloating.",
	},
	["cls.rogue.battle.w29.feint.009"] = {
		"Chanting? Not while my boot has something to say.",
		"Start that chant and I'll end it for you. Rudely.",
		"Whatever words you're gathering, my foot gets there first.",
	},
	["cls.rogue.battle.w29.feint.010"] = {
		"If the hands start to weave, the boot goes in.",
		"Anything that chants gives warning first: a lifted hand, a drawn-in word. That's when I interrupt, hard.",
		"Save the quick jab for the chant. Spent on anything else, it's gone when I need it.",
	},
	["cls.rogue.battle.w29.feint.011"] = {
		"Heel on your instep. Sorry. Not sorry.",
		"My knee has opinions about your thigh. Let it share them.",
		"Elbows, knees, the odd heel to the toes. I fight like a crowded tavern.",
	},
	["cls.rogue.battle.w29.feint.012"] = {
		"Honor is a fine coat. I left mine somewhere I won't trip on it.",
		"There's a rulebook for this somewhere. I used it to level a wobbly table.",
		"Someone would call the next bit dishonest. They're welcome to come and fight it themselves.",
	},
	["cls.rogue.battle.w29.feint.013"] = {
		"Fair? Look at me. Do I look like I came for fair?",
		"You'll want a referee. There isn't one. There's me.",
		"Somebody shout foul. Go on. Nobody's coming.",
	},
	["cls.rogue.battle.w29.feint.014"] = {
		"flicks something small at the foe's face and steps in behind the flinch.",
		"tosses a pebble, a button, whatever is to hand, and comes in on the flinch it buys.",
		"throws a trifle from a pocket at the foe's eyes, and is moving before it lands.",
	},
	["cls.rogue.battle.w29.feint.015"] = {
		"Weight on its heels: it wants out. Weight on its toes: here it comes.",
		"A foot slides back: it's bracing. A foot lifts: it's coming. I'm already elsewhere.",
		"The ground under it shifts first, then the rest. I watch the ground.",
	},
	["cls.rogue.battle.w29.feint.016"] = {
		"pivots on one heel and is suddenly at the foe's flank.",
		"turns on the ball of one foot, a small neat quarter-circle, and comes up beside the foe.",
		"spins half around the foe in two short steps, as if the ground had tilted to help.",
	},
	["cls.rogue.battle.w29.feint.017"] = {
		"You've got a rhythm. I'm about to ruin it.",
		"One, two, one, two. Lovely beat. Here's a three.",
		"Nice steady tempo you have. I'll be the one stepping off the beat.",
	},
	["cls.rogue.battle.w29.feint.018"] = {
		"Never the same pace twice. Predictable feet are slow feet.",
		"Quick, quick, slow, then quick when it expects slow. Let it never find the count.",
		"If it learns my rhythm, I've already lost a little. Change it before it learns.",
	},
	["cls.rogue.battle.w29.feint.019"] = {
		"lowers {g:his|her} guard with a look of dismay, then raises it with a grin.",
		"pretends, very badly and on purpose, to have lost track of the foe.",
		"glances past the foe's shoulder in sudden alarm, as if something were coming, and strikes on the turn of its head.",
	},
	["cls.rogue.battle.w29.feint.020"] = {
		"Empty hand. Watch it. No, the other one.",
		"This hand is empty. Ask that one what it's holding.",
		"Nothing up this sleeve. The other sleeve is a different story.",
	},
	["cls.rogue.battle.w29.feint.021"] = {
		"Close is where I'm safest and where I'm most afraid. Both, at once.",
		"Stepping in feels wrong every single time. That's how I know it's right.",
		"Every nerve says back away. The trade says step in. So far the trade has been right.",
	},
	["cls.rogue.battle.w29.feint.022"] = {
		"sticks to the foe like a burr to a cloak, impossible to shake off.",
		"stays pressed close whichever way the foe twists, a nuisance at arm's length or less.",
		"follows every lurch of the foe as though tied to it by a short, invisible cord.",
	},
	["cls.rogue.battle.w29.feint.023"] = {
		"I don't fight clean. I fight finished.",
		"Tidy work and clean work aren't the same. I do tidy.",
		"Low blows are the only kind I know. They work wonderfully low.",
	},
	["cls.rogue.battle.w29.feint.024"] = {
		"Trainers drill the same lesson: don't plant your feet. Fine. Unplanted.",
		"The trainers say the feet do the fighting and the hands only sign for it.",
		"Every trainer's first lesson is the same, and it isn't about steel. It's about where to stand.",
	},
	["cls.rogue.battle.w29.feint.025"] = {
		"I've got a dozen tricks. You'll get to see most of them.",
		"Pick a trick, any trick. Too late, I picked for you.",
		"Card trick, coin trick, footwork trick. Mostly the last one, I'm afraid.",
	},
	["cls.rogue.battle.w29.feint.026"] = {
		"A pinch of powder for your eyes. Go on, rub them.",
		"Here, a little dust. You'll want a minute with that, and I want the minute.",
		"Powder in the eyes is a nasty little trick. Nasty little tricks are my trade.",
	},
	["cls.rogue.battle.w29.feint.027"] = {
		"Feet. Remember the feet. Everything else I'm still learning.",
		"I keep forgetting to move once the steel's out. Move. Move first, think after.",
		"So much to remember: the angle, the openings, the finish. Start with the feet and the rest may follow.",
	},
	["cls.rogue.battle.w29.feint.028"] = {
		"moves with the economy of long practice, not a step wasted.",
		"shifts into a stance worn smooth by years of use, and nothing about it is hurried.",
		"drifts into position with the dull ease of someone who has done this a thousand times.",
	},
	["cls.rogue.battle.w29.feint.029"] = {
		"People flinch at the face. Fake there, hurt anywhere else.",
		"A grab at the belt, a tug on the sleeve. People hate being handled more than being cut.",
		"Tread on a toe, pull a strap, jostle the elbow. People fall apart at small rudeness.",
	},
	["cls.rogue.battle.w29.feint.030"] = {
		"Mind your reach. I'm about to be inside it.",
		"Your reach ends about there. Mine starts just past it.",
		"All that reach. Shame I'll be standing where it doesn't help.",
	},
	["cls.rogue.battle.w29.feint.031"] = {
		"The last step in is the dear one. After it, everything is cheaper.",
		"Getting close costs the most. Staying close costs only attention.",
		"Crossing the gap is the whole price. Once I'm inside, I just have to not leave.",
	},
	["cls.rogue.battle.w29.feint.032"] = {
		"offers the foe a small, mocking bow, and is moving before it ends.",
		"sketches a little courtly bow, entirely insincere, and comes in from the side.",
		"dips {g:his|her} head as if to a partner at a ball, then goes straight for the foe's flank.",
	},
	["cls.rogue.battle.w29.feint.033"] = {
		"ducks low under the foe's guard and comes up inside it.",
		"folds down beneath the first blow and rises within arm's reach of the foe, unhurried.",
		"slips under the line of attack in a flash, and is suddenly impossible to keep at a distance.",
	},
	["cls.rogue.battle.w29.feint.034"] = {
		"Watch the feet. Not mine, yours. They're about to be confused.",
		"My feet have somewhere to be. Several places, in fact. Keep up.",
		"I'd tell you where I'll step next, but I haven't decided either.",
	},
	["cls.rogue.battle.w29.feint.035"] = {
		"plants one foot, lifts the other, and never stands still for long.",
		"shifts weight from one foot to the other in a restless, steady rhythm, never quite settled.",
		"bounces lightly in place, a little to the left, a little to the right, impossible to pin down.",
	},
	["cls.rogue.battle.w29.feint.036"] = {
		"keeps to the side of the snapping jaws, never quite where the teeth land.",
		"circles wide of claws and teeth, toward the flank where the beast must twist to follow.",
		"stays just off the line of the charge, letting the animal's own rush carry it past.",
	},
	["cls.rogue.battle.w29.feint.037"] = {
		"Close is my armor. At this distance nothing big has room to build.",
		"Inside its reach there's no room for a full blow. That's the only armor worth having.",
		"The more I shorten the gap, the shorter its blows have to be. Short blows I can live with.",
	},
	["cls.rogue.battle.w29.feint.038"] = {
		"One crossed step and all this cleverness ends. Mind the feet.",
		"The tricks only work while the feet are honest. A single slip, and I'm just a soft target.",
		"All the craft rests on not tripping. Funny, how small the thing is that holds it up.",
	},
	["cls.rogue.battle.w29.feint.039"] = {
		"You're guessing. I'm choosing. Over a whole fight, choosing wins.",
		"Every move you make is a guess. Every move I make was picked out earlier.",
		"Guess well. I'll be over here, wherever you didn't guess.",
	},
	["cls.rogue.battle.w29.feint.040"] = {
		"Warriors hold their ground. I prefer to borrow someone else's.",
		"Standing toe to toe is noble. Standing beside the toes is smarter.",
		"Some fighters plant themselves like a tree. I'd rather be the squirrel running round the trunk.",
	},
	["cls.rogue.battle.w29.feint.041"] = {
		"switches hands mid-move, and the strike arrives from the wrong side.",
		"tosses the grip from one hand to the other and back, just to watch the foe's eyes follow.",
		"shifts the weapon to the off hand without warning, then lands an elbow with the arm nobody was watching.",
	},
	["cls.rogue.battle.w29.feint.042"] = {
		"Check the footing first. Half my tricks die on bad ground.",
		"Mind what's underfoot: a root, a loose stone, a slick patch. The ground fights too.",
		"Before the first cut, a glance down. Whatever is underfoot has already picked a side.",
	},
	["cls.rogue.battle.w29.feint.043"] = {
		"This next bit is cheating. Write it down for someone who cares.",
		"Cheat? Me? Constantly. It's the only reason I'm any good.",
		"If this were a contest, I'd be disqualified already. Lucky it isn't.",
	},
	["cls.rogue.battle.w29.feint.044"] = {
		"Every false start costs me almost nothing and costs it a guard. Good trade.",
		"Make it defend the wrong thing. Defending is busy work; busy things leave doors open.",
		"Show it a threat it must answer. Then strike where the answer left a gap.",
	},
	["cls.rogue.battle.w29.feint.045"] = {
		"First step decides the rest. I've had mine planned for a while.",
		"Whoever moves first sets the tune. I'd like to choose the tune.",
		"The opening steps matter most. After them, it's mostly the foe catching up.",
	},
	["cls.rogue.battle.w29.feint.046"] = {
		"I'll grab whatever you leave loose: hair, collar, strap.",
		"Loose collar? Long hair? Dangling strap? Handles, every one of them.",
		"Everything that hangs off you is a handle to me. Tuck it in next time.",
	},
	["cls.rogue.battle.w29.feint.047"] = {
		"follows every backward step the foe takes, never giving up the distance.",
		"keeps the gap exactly where {g:he|she} wants it, step for step, as the foe tries to open it.",
		"presses in each time the foe gives ground, near enough to share its shadow.",
	},
	["cls.rogue.battle.w29.feint.048"] = {
		"I'll be close enough to whisper. I won't whisper.",
		"Soon I'll be so close you'll have to apologize for stepping on me.",
		"Get used to my company. I'll be right up against you for all of this.",
	},
	["cls.rogue.battle.w29.feint.049"] = {
		"Nobody hands out medals for this kind of fighting. Good. Medals clink.",
		"There's no song for elbows and toe-stamping. I don't need one.",
		"Ugly little tricks, every one of them. Nobody claps. Everybody falls for them.",
	},
	["cls.rogue.battle.w29.feint.050"] = {
		"Keep one trick in the pocket. The fight always asks for it later.",
		"Never spend every trick in the first moments. Something always needs answering after.",
		"Open with the plain moves. The clever ones are for when it starts to understand me.",
	},
	["cls.rogue.battle.w29.feint.051"] = {
		"I'm a moving target. Mostly moving, rarely target.",
		"Aim at me if you must. I'll be the bit beside where you aimed.",
		"Wherever you're about to hit, I've just moved out. Sorry for the bother.",
	},
	["cls.rogue.battle.w29.flurry.001"] = {
		"Three nicks, four, five. The last cut is already written in them.",
		"Each small cut goes into the pot. At the end I tip the whole pot out.",
		"Little hurts first, strung one by one like beads. Then I pull the string tight.",
	},
	["cls.rogue.battle.w29.flurry.002"] = {
		"Ignore the little ones. Worry about what they add up to.",
		"Scratch, scratch, scratch. You're counting them wrong. I'm counting them right.",
		"Every nick is a coin in a jar. Guess what I buy when the jar is full.",
	},
	["cls.rogue.battle.w29.flurry.003"] = {
		"lands a quick cut, then another, each one setting up the next.",
		"works the foe with short, plain strikes, laying them down like bricks for a wall.",
		"strikes small and often, as if building toward a number only {g:he|she} knows.",
	},
	["cls.rogue.battle.w29.flurry.004"] = {
		"Hold the finish. One more opening first, then all of it at once.",
		"The finish is a door that only gives when enough is stacked against it. Stack.",
		"Spend too early and it's a slap. Wait one more cut and it's an ending.",
	},
	["cls.rogue.battle.w29.flurry.005"] = {
		"That was the setup. This is the sentence.",
		"All the little bits were the question. Here comes my answer.",
		"You've been reading the small print. The large print is next.",
	},
	["cls.rogue.battle.w29.flurry.006"] = {
		"Burst, then wait. The quickness comes back if I don't beg for it.",
		"Spend the speed in one rush, then sit on my hands while it fills up.",
		"My quickness runs out before anything else does. So none of it goes on show.",
	},
	["cls.rogue.battle.w29.flurry.007"] = {
		"eases back half a step and waits, the quick hands briefly idle.",
		"drifts out of reach between flurries, patient while the speed returns to {g:his|her} limbs.",
		"pauses on the edge of the foe's reach, gathering the next rush like a coin held in a fist.",
	},
	["cls.rogue.battle.w29.flurry.008"] = {
		"Hold on. I'm recharging. Feel free to miss me meanwhile.",
		"Give me a moment between the fast bits. You won't like the next fast bit.",
		"That was the quick part. This is the part where I dodge until the quick part comes back.",
	},
	["cls.rogue.battle.w29.flurry.009"] = {
		"It hits harder. It also turns slower. I live in the difference.",
		"Heavier than me in every way but one. That one is speed, and I brought plenty.",
		"Let it carry all that weight. I carry almost nothing, and that's my whole plan.",
	},
	["cls.rogue.battle.w29.flurry.010"] = {
		"Nice armor. Must be hard to turn around in.",
		"All that iron, and you still have to catch me first.",
		"You brought a wall. I brought soft leather and somewhere else to be.",
	},
	["cls.rogue.battle.w29.flurry.011"] = {
		"is all light leather and quick angles, nothing heavy to slow the feet.",
		"travels light into the fight: soft leather, loose joints, nothing that clanks.",
		"carries no iron worth the name, and moves like someone who never missed it.",
	},
	["cls.rogue.battle.w29.flurry.012"] = {
		"If the finish fails, I've spent everything. So it doesn't fail.",
		"The big blow empties me. Miss it, and I'm just someone standing too close.",
		"All in on the last strike. There's no reserve behind it to reach for.",
	},
	["cls.rogue.battle.w29.flurry.013"] = {
		"Faster than you. Not stronger. Faster will do.",
		"I won't outlast you. I'll outpace you, and that comes first.",
		"Strength is a long story. Speed is a short one, and I tell it well.",
	},
	["cls.rogue.battle.w29.flurry.014"] = {
		"One knot, two knots, three. Then I pull, and the whole net closes.",
		"Each opening is a knot tied in the rope. The finish is the yank.",
		"Tie, tie, tie. Then haul. The foe never notices the knots, only the haul.",
	},
	["cls.rogue.battle.w29.flurry.015"] = {
		"unleashes a flurry, then steps back with the air of someone waiting for change.",
		"spends a sudden rush of strikes and then, quite calmly, simply stays out of the way.",
		"goes from blur to stroll in an instant, the speed spent and not yet returned.",
	},
	["cls.rogue.battle.w29.flurry.016"] = {
		"Here's the punchline. The jokes before it were the setup.",
		"Every joke needs a setup. You've been laughing at the setup.",
		"You missed the build-up. Pity. The ending works better if you saw it coming.",
	},
	["cls.rogue.battle.w29.flurry.017"] = {
		"No flourishes. Every quick move pays for itself or doesn't happen.",
		"Pretty footwork costs the same as useful footwork. Buy only the useful kind.",
		"I have so much quickness and not a drop more. None of it is wasted on showing off.",
	},
	["cls.rogue.battle.w29.flurry.018"] = {
		"gathers every small advantage into a single, sudden blow.",
		"stops chipping away and, all at once, commits everything to one strike.",
		"lets the patient little cuts end, and throws the whole weight of them into one.",
	},
	["cls.rogue.battle.w29.flurry.019"] = {
		"Crank the pace up first. Then everything after comes quicker.",
		"First I quicken the hands, the way a drummer picks up the tempo. The rest rides that beat.",
		"Spend one small finish on speed itself. The fight runs faster for me from there.",
	},
	["cls.rogue.battle.w29.flurry.020"] = {
		"The left one isn't for show. Watch it, and the right gets you.",
		"One hand to keep you busy, one to keep you honest. Neither is the polite one.",
		"Keep an eye on the hand in front. The other hand thanks you.",
	},
	["cls.rogue.battle.w29.flurry.021"] = {
		"For a short while nothing lands. Spend that while well.",
		"I can make myself slippery for a little while. Not long. Long enough, if I'm clever.",
		"A short stretch of being impossible to hit. Use it to get somewhere better, not to gloat.",
	},
	["cls.rogue.battle.w29.flurry.022"] = {
		"covers the distance in a sudden, graceless dash.",
		"bolts across the gap in a burst nobody would call dignified, and arrives.",
		"breaks into a flat-out run for a few strides, then is simply there, at the foe's side.",
	},
	["cls.rogue.battle.w29.flurry.023"] = {
		"It's busy with the one in front. I'll stay tucked at its flank.",
		"Let the front line take the noise. My job is to stay at its flank and keep cutting quietly.",
		"Close to its side, out of its eyeline, building my openings while it argues with the front.",
	},
	["cls.rogue.battle.w29.flurry.024"] = {
		"Hold its attention. I'll handle the details.",
		"Keep it looking at you. I'll be the small, persistent problem at its side.",
		"You be the wall. I'll be the draft that gets in through the cracks.",
	},
	["cls.rogue.battle.w29.flurry.025"] = {
		"This won't take many steps. I'll still take them properly.",
		"Less reach than me, less speed than me. I'll keep my footwork tidy anyway; habits matter.",
		"Easy, maybe. My feet don't get lazy for anyone.",
	},
	["cls.rogue.battle.w29.flurry.026"] = {
		"spends the openings on one low, hard blow that roots the foe in place.",
		"turns the openings built so far into a single jarring blow, and the foe stands stunned in place.",
		"trades the gathered advantage for a blow that locks the foe where it stands, briefly helpless.",
	},
	["cls.rogue.battle.w29.flurry.027"] = {
		"Pry the covering loose first. Then every cut after goes deeper.",
		"Spend a few openings to loosen whatever it hides behind. The rest of the fight gets cheaper.",
		"Whatever protects it, hide or plate or shell, I'll peel a corner up before anything else.",
	},
	["cls.rogue.battle.w29.flurry.028"] = {
		"I'm quick in short bursts. Stay for the next burst.",
		"I run hot and cool fast. Enjoy the cool part while it lasts.",
		"Fast, then less fast, then very fast. You'll learn the pattern too late.",
	},
	["cls.rogue.battle.w29.flurry.029"] = {
		"The wait between bursts isn't weakness. It's the rest in the music.",
		"People see the flurry and miss the pause. The pause is where I decide.",
		"Strike, empty, refill. I've stopped fearing the empty part; it's where I think.",
	},
	["cls.rogue.battle.w29.flurry.030"] = {
		"That's enough warm-up. Here's the real thing.",
		"Those were the small coins. Now the gold.",
		"I've been tapping on the door. Time to take it off its hinges.",
	},
	["cls.rogue.battle.w29.flurry.031"] = {
		"Every opening I build belongs to this one foe. Waste it, and it's gone with it.",
		"The groundwork doesn't carry over. Whatever I build here, I spend here.",
		"Built on this foe, spent on this foe. Nothing I stack here comes away with me.",
	},
	["cls.rogue.battle.w29.flurry.032"] = {
		"Let it be big and slow. Big and slow is my favorite size.",
		"Something heavy, I hope. Heavy things take their time turning, and I don't.",
		"If it's the lumbering kind, good. Lumbering is a long word for an open door.",
	},
	["cls.rogue.battle.w29.flurry.033"] = {
		"You're bigger. I'm in more places. Let's see which matters.",
		"One good hit from you would do it. So you'll have to find me for it.",
		"Strong arms. Slow feet, I'm hoping. Time to test the hope.",
	},
	["cls.rogue.battle.w29.flurry.034"] = {
		"No plate on me. Nothing to slow me down, either.",
		"I wear just enough to be decent and not a stitch that weighs.",
		"Light leather, light feet, light fingers. Heavy consequences.",
	},
	["cls.rogue.battle.w29.flurry.035"] = {
		"comes in with a sudden rush of short, quick strikes.",
		"erupts into motion, three quick cuts gone before the foe can set its feet.",
		"springs forward all at once, the first flurry landing before the foe has squared up.",
	},
	["cls.rogue.battle.w29.flurry.036"] = {
		"becomes a blur of short strikes, none of them where the last one was.",
		"hits fast and low and from a new place each time, as if there were more than one of {g:him|her}.",
		"strikes, shifts, strikes, shifts, a tight little whirl of motion around the foe.",
	},
	["cls.rogue.battle.w29.flurry.037"] = {
		"Half my quickness goes on getting somewhere better, not on hitting.",
		"The fastest thing I do isn't the cut. It's the step that comes before it.",
		"Burst to the side, then strike from there. Speed spent on position is never wasted.",
	},
	["cls.rogue.battle.w29.flurry.038"] = {
		"taps the foe lightly, almost playfully, as though marking a place to come back to.",
		"lands a light, careless-looking touch, and the foe does not see what it was for.",
		"touches the foe once, twice, three times, small taps like a tailor marking cloth for the cut.",
	},
	["cls.rogue.battle.w29.flurry.039"] = {
		"I've been saving something for you. Now seems right.",
		"You gave me openings. I'm a collector. Here's the whole collection.",
		"Patient, patient, patient. And now, very much not.",
	},
	["cls.rogue.battle.w29.flurry.040"] = {
		"gives the bigger foe nothing to hit, flitting from flank to flank.",
		"treats the foe's greater strength like a heavy door in motion: easy to slip past while it swings.",
		"moves around the stronger foe like a sparrow around an ox, always close and never caught.",
	},
	["cls.rogue.battle.w29.flurry.041"] = {
		"slips round to the foe's far side while it rages at the front line.",
		"circles wide while the foe is busy with others, and settles in at its flank to start the patient work.",
		"keeps someone else between {g:himself|herself} and the foe's eyes, and works its flank.",
	},
	["cls.rogue.battle.w29.flurry.042"] = {
		"A small finish now, or a big one in three more cuts? Read the foe, then choose.",
		"Spend early on a little ending, or gamble for the large one. Depends what it does next.",
	},
	["cls.rogue.battle.w29.mark.001"] = {
		"It reads my smell, not my face. Every trick I own was made for eyes.",
		"A nose doesn't care how I hold my shoulders. Then the feet will have to do the lying.",
	},
	["cls.rogue.battle.w29.mark.002"] = {
		"Easy, now. I've nothing worth eating. Nothing I'd hand over, anyway.",
		"Shoo. Very little meat here, and a great deal of cheating.",
	},
	["cls.rogue.battle.w29.mark.003"] = {
		"watches the animal's ears instead of its teeth: the ears turn first.",
		"keeps an eye on the creature's ears, which always give the lunge away a moment early.",
		"reads the creature's ears, not its teeth.",
	},
	["cls.rogue.battle.w29.mark.004"] = {
		"Four legs means it turns slower than I do. Stay at its shoulder.",
		"It can't pivot the way I can. Its shoulder is the safest place in reach.",
		"Stay beside it. Turning is the one thing it does badly.",
	},
	["cls.rogue.battle.w29.mark.005"] = {
		"Nothing personal. You're just between me and where I'm going.",
		"You were here first, I know. I'm still not going around.",
	},
	["cls.rogue.battle.w29.mark.006"] = {
		"No grudge in its eyes. Only hunger, or fear, or both. I'd almost prefer a grudge.",
		"It isn't angry with me. Somehow that makes it worse.",
	},
	["cls.rogue.battle.w29.mark.007"] = {
		"drops to the creature's own height, eye to eye, as if to talk it out of this.",
		"sinks low to meet the animal at its level, steel held flat along the forearm.",
	},
	["cls.rogue.battle.w29.mark.008"] = {
		"Not a pocket on you. I'm doing this purely for the exercise.",
		"Not a coin on you, and still you want trouble. Bad business, friend.",
		"No pockets. This is charity work.",
	},
	["cls.rogue.battle.w29.mark.009"] = {
		"Teeth at the front, claws at the front. Everything it has points one way.",
		"All its weapons face forward. I'll be the one thing that doesn't.",
	},
	["cls.rogue.battle.w29.mark.010"] = {
		"You hold that like someone told you how. I learned from people who didn't explain.",
		"Who taught you that guard? Ask for your coin back.",
	},
	["cls.rogue.battle.w29.mark.011"] = {
		"glances at the foe's belt, counting pouches out of pure habit.",
		"notes, by reflex, which side of the foe's belt hangs heaviest.",
	},
	["cls.rogue.battle.w29.mark.012"] = {
		"It's watching my eyes. Good. My eyes are the only part of me that's lying.",
		"Let it read my face. I put the wrong thing there on purpose.",
	},
	["cls.rogue.battle.w29.mark.013"] = {
		"Go on, threaten me. I'll be done before the good part.",
		"Start your speech. I'll interrupt.",
		"Shout if it helps. It won't help.",
	},
	["cls.rogue.battle.w29.mark.014"] = {
		"Somewhere under that coat is everything that matters. A coat is not armor.",
		"All that cloth and buckle, and the important parts are still where they always are.",
	},
	["cls.rogue.battle.w29.mark.015"] = {
		"measures the foe's reach against {g:his|her} own with one flick of the eyes.",
		"compares the length of the foe's arms with {g:his|her} own, and steps half a pace inside the difference.",
	},
	["cls.rogue.battle.w29.mark.016"] = {
		"Same height, same two hands. Shame only one walks away.",
		"You and me, built alike. Only the habits differ.",
	},
	["cls.rogue.battle.w29.mark.017"] = {
		"A person thinks, and a person who thinks hesitates. That pause is worth more than any edge.",
		"It has a mind. Minds stop to wonder. I don't intend to.",
	},
	["cls.rogue.battle.w29.mark.018"] = {
		"Keep your hands where I can see them. Ha. Old joke. Mine are elsewhere.",
		"Hands where I can see them, please. Not mine, obviously.",
	},
	["cls.rogue.battle.w29.mark.019"] = {
		"Wipe that look off your face. Oh. That's just your face.",
		"Don't glare at me like that. Ah, it's how you look at rest.",
	},
	["cls.rogue.battle.w29.mark.020"] = {
		"It won't flinch. Fine. Flinching was only ever a courtesy.",
		"Nothing in there left to scare. Good; scaring things wastes the quickness.",
	},
	["cls.rogue.battle.w29.mark.021"] = {
		"Back to bed. Whoever buried you did a poor job.",
		"You've slipped out of your grave. Let me tuck you in.",
		"Up and about? That won't last.",
	},
	["cls.rogue.battle.w29.mark.022"] = {
		"picks a spot where the rotted cloth gapes, and fixes on it.",
		"eyes the loose seams in the dead thing's gear, choosing one.",
	},
	["cls.rogue.battle.w29.mark.023"] = {
		"Whatever holds it together isn't flesh. Find it, cut it.",
		"Something keeps these bones in line. The strings are where I aim.",
		"Cut what holds it up, not what it's made of.",
	},
	["cls.rogue.battle.w29.mark.024"] = {
		"No purse, no pockets, no manners. You're a terrible mark.",
		"Not a copper on you. What a waste of a corpse.",
	},
	["cls.rogue.battle.w29.mark.025"] = {
		"Dead things don't tire. Then I'll have to be the one who doesn't miss.",
		"It won't slow down later. So everything good happens early.",
		"No tiring this one out. Spend well, spend early.",
	},
	["cls.rogue.battle.w29.mark.026"] = {
		"keeps clear of the grasping hands, which close on anything they touch.",
		"stays just past the reach of the clutching fingers.",
	},
	["cls.rogue.battle.w29.mark.027"] = {
		"You want a bargain? I only deal in coin, and you don't carry any.",
		"Keep your offers. I've seen worse contracts signed in taverns.",
	},
	["cls.rogue.battle.w29.mark.028"] = {
		"It thinks it's the cleverest thing here. That's my favorite kind.",
		"Pride that old leaves doors wide open.",
	},
	["cls.rogue.battle.w29.mark.029"] = {
		"narrows {g:his|her} eyes against the reek of sulfur and finds the gap under the demon's arm.",
		"steps through the stink of sulfur without slowing, eyes on the demon's weight.",
	},
	["cls.rogue.battle.w29.mark.030"] = {
		"Horns, claws, a tail. You're all handles.",
		"So many things to grab hold of. Very generous of you.",
	},
	["cls.rogue.battle.w29.mark.031"] = {
		"It knows what I want before I want it. Then I'll stop wanting and simply move.",
		"Don't think ahead. It feeds on plans. Move first, plan after.",
	},
	["cls.rogue.battle.w29.mark.032"] = {
		"No kidneys, no knees, no nerves. This is going to be a long minute.",
		"Nothing in there hurts in the usual places. I'll find some unusual ones.",
	},
	["cls.rogue.battle.w29.mark.033"] = {
		"Hang on. Nobody told me to bring a shovel.",
		"Somebody should have mentioned you'd need a bucket and a broom.",
		"Am I fighting you or sweeping you up?",
	},
	["cls.rogue.battle.w29.mark.034"] = {
		"watches where the thing gathers itself before each lunge, and marks that spot.",
		"picks out the densest part of the creature and decides that is its middle.",
	},
	["cls.rogue.battle.w29.mark.035"] = {
		"It has no face to watch me with. Then where I stand matters less than when.",
		"No eyes to fool. Timing, then. Only timing.",
	},
	["cls.rogue.battle.w29.mark.036"] = {
		"I've no idea which end of you is the front. I suspect you don't either.",
		"Front, back? With you it's anyone's guess.",
	},
	["cls.rogue.battle.w29.mark.037"] = {
		"Big, slow, and proud of both. I can work with that.",
		"All that height and not one glance at your own ankles.",
	},
	["cls.rogue.battle.w29.mark.038"] = {
		"Stay between its feet. It can't stamp on what's under it.",
		"Close is safer than far with this one. Far is where its fists come down.",
	},
	["cls.rogue.battle.w29.mark.039"] = {
		"picks out the hollow behind the giant's knee, a long way up, and starts toward it.",
		"eyes the great tendon above the giant's heel the way a woodcutter eyes a notch.",
		"looks up the giant's leg, then settles on the heel.",
	},
	["cls.rogue.battle.w29.mark.040"] = {
		"The bigger they come, the more of them there is to hit.",
		"Plenty of you to aim at. I'll try not to waste any.",
		"So much of you. Where to start?",
	},
	["cls.rogue.battle.w29.mark.041"] = {
		"Scales overlap like roof tiles. Roof tiles have a direction.",
		"Every scale lies one way. Go against it.",
	},
	["cls.rogue.battle.w29.mark.042"] = {
		"Keep your hoard. I only want a tooth to show people.",
		"No, I'm not after your treasure. Mostly.",
		"Relax. Your gold is safe. Fairly safe.",
	},
	["cls.rogue.battle.w29.mark.043"] = {
		"keeps to the dragon's flank, as far from the jaws as from the tail.",
		"slides along the creature's side, where neither head nor tail can comfortably reach.",
	},
	["cls.rogue.battle.w29.mark.044"] = {
		"Who wound you up? Tell them I'll send the repair bill.",
		"Nice rivets. I'll be taking a few.",
	},
	["cls.rogue.battle.w29.mark.045"] = {
		"Listen for the click before it moves. There's always a click.",
		"Something inside it catches before every lunge. Wait for the catch.",
	},
	["cls.rogue.battle.w29.mark.046"] = {
		"runs an eye along the plating, looking for the one panel fastened by a tired hand.",
		"studies the seams of the machine as if appraising a strongbox.",
	},
	["cls.rogue.battle.w29.mark.047"] = {
		"No pockets, but I'd wager your insides are worth something.",
		"Stay put. I'm working out which of your parts would sell.",
		"Hold that pose. I'm pricing the gears.",
	},
	["cls.rogue.battle.w29.nerve.001"] = {
		"A cool head is useful. I put the fear on a shelf and take it down later, when there's time.",
		"Fear goes on the shelf. I'll dust it off after.",
	},
	["cls.rogue.battle.w29.nerve.002"] = {
		"Scared, yes. Scared hands are still hands. Use them.",
		"Fear may watch, as long as it keeps its fingers off the work.",
	},
	["cls.rogue.battle.w29.nerve.003"] = {
		"wipes every expression away in an instant, leaving nothing on the face to read.",
		"goes blank in the face, each thought folded away where the foe cannot get at it.",
	},
	["cls.rogue.battle.w29.nerve.004"] = {
		"I picked the way out before I picked where to stand. Now that part of me can hush.",
		"Way out chosen. The rest of the mind is free.",
	},
	["cls.rogue.battle.w29.nerve.005"] = {
		"I had other plans for this hour. Most of them involved a chair.",
		"There was a chair with my name on it. Pity.",
	},
	["cls.rogue.battle.w29.nerve.006"] = {
		"A tavern somewhere is serving stew to people who made better choices.",
		"Some lucky soul is eating hot stew right now. Me, I get this.",
	},
	["cls.rogue.battle.w29.nerve.007"] = {
		"flexes the fingers of one hand, slowly, as if checking that they still answer.",
		"opens and closes a fist once, and the small tremor in it is gone.",
	},
	["cls.rogue.battle.w29.nerve.008"] = {
		"Slow thoughts, quick hands. Never the other way round.",
		"Think slowly. Let the hands be the fast part of me.",
	},
	["cls.rogue.battle.w29.nerve.009"] = {
		"Caught out by this. My pride is going to need stitches.",
		"Found out, and by that of all things. I'll chew on this for a week.",
	},
	["cls.rogue.battle.w29.nerve.010"] = {
		"Whoever wears the most iron, take it. I'll be wherever it isn't looking.",
		"Heaviest armor takes the front. I take the angle.",
	},
	["cls.rogue.battle.w29.nerve.011"] = {
		"Don't touch it yet. Let it settle on whoever's holding it, then go.",
		"Wait for it to fix on the one in front. Then, and only then.",
	},
	["cls.rogue.battle.w29.nerve.012"] = {
		"hangs back a moment, letting the foe choose someone else to hate first.",
		"waits half a step behind the front until the foe has picked its target.",
	},
	["cls.rogue.battle.w29.nerve.013"] = {
		"If this is the fight that finishes me, I would like it to be an interesting one.",
		"Should this be the last, may it not be a dull one.",
	},
	["cls.rogue.battle.w29.nerve.014"] = {
		"There it is, that little room in the head where it's cold and nothing shouts. Stay in it.",
		"Into that cold room. Nothing raises its voice in there.",
	},
	["cls.rogue.battle.w29.nerve.015"] = {
		"lets {g:his|her} gaze go soft and wide, taking in the whole fight rather than one point of it.",
		"widens {g:his|her} gaze to hold the edges of the fight as well as its middle.",
	},
	["cls.rogue.battle.w29.nerve.016"] = {
		"Do it well, even with no one to see it. Especially then.",
		"Clean work, audience or not. That's the only pride worth keeping.",
	},
	["cls.rogue.battle.w29.nerve.017"] = {
		"rolls {g:his|her} eyes at the foe with the look of someone who had other plans entirely.",
		"looks briefly put out, like someone dragged up out of a comfortable chair.",
	},
	["cls.rogue.battle.w29.nerve.018"] = {
		"The knees want to argue about this. The knees can file a complaint later.",
		"Knees, not now. Complain afterward.",
	},
	["cls.rogue.battle.w29.nerve.019"] = {
		"What does it want: to win, or to be left alone? The answer changes how this goes.",
		"Angry or afraid? Each fights differently, and I want to know which.",
	},
	["cls.rogue.battle.w29.nerve.020"] = {
		"rests two fingers on the grip for a moment, the way some people touch wood.",
		"touches the grip once for luck, though {g:he|she} would deny believing in it.",
	},
	["cls.rogue.battle.w29.nerve.021"] = {
		"Fight as though nobody's coming. Then anyone who does is a gift.",
		"Count on no one. Whoever turns up is a bonus.",
	},
	["cls.rogue.battle.w29.nerve.022"] = {
		"slips along the edge of the press, always keeping an ally between {g:himself|herself} and the foe's attention.",
		"drifts to the flank, a heavier ally between {g:himself|herself} and the foe.",
	},
	["cls.rogue.battle.w29.nerve.023"] = {
		"The urge to bolt is a dog on a short leash. Let it pull. Don't let it go.",
		"Running is on a leash. It can strain all it likes.",
	},
	["cls.rogue.battle.w29.nerve.024"] = {
		"says something half aloud that might be a joke, and seems the steadier for having said it.",
		"murmurs a dry remark to nobody, and the shoulders come down an inch.",
	},
	["cls.rogue.battle.w29.nerve.025"] = {
		"I could have gone round. I always could have gone round. Too late for that thought.",
		"A wider path existed. Too late to want it now.",
	},
	["cls.rogue.battle.w29.nerve.026"] = {
		"The first second is the loudest. Get through it and the rest goes quieter.",
		"Hardest part is the first instant. After that, it's only work.",
	},
	["cls.rogue.battle.w29.nerve.027"] = {
		"sets {g:his|her} jaw and stops weighing whether to stay. The choice is made.",
		"decides, visibly, and does not look back at the decision.",
	},
	["cls.rogue.battle.w29.nerve.028"] = {
		"Name the fear, then. Fine: I don't want to be hit. Noted. Moving on.",
		"What I'm afraid of has a name, and the name is small. Go.",
	},
	["cls.rogue.battle.w29.nerve.029"] = {
		"Hold it still for me. Just a moment. That's all I need from you.",
		"Keep it facing you. I'll do the rest.",
	},
	["cls.rogue.battle.w29.nerve.030"] = {
		"If it turns to me, I stop hitting and start being boring. Boring lives longer.",
		"It's looking my way. Ease off. Be dull for a moment.",
	},
	["cls.rogue.battle.w29.nerve.031"] = {
		"Breathe out the fear and keep the rest. Cheap trick, still works.",
		"Let the fear go with the next breath. Keep the edge.",
	},
	["cls.rogue.battle.w29.nerve.032"] = {
		"A small voice at the back of the head says leave. I thank it and stay.",
		"The little voice says go. Thank you, little voice. No.",
	},
	["cls.rogue.battle.w29.nerve.033"] = {
		"Calm isn't the fear gone. It's the fear sitting down.",
		"Fear hasn't left. It's only taken a seat.",
	},
	["cls.rogue.battle.w29.nerve.034"] = {
		"Pride says stay and show it. Sense says the same, for once. Rare agreement.",
		"Pride and sense agree for once. Stay.",
	},
	["cls.rogue.battle.w29.nerve.035"] = {
		"Wished to be elsewhere. Wish noted, wish refused. To work.",
		"Elsewhere would be nice. Elsewhere isn't hiring.",
	},
	["cls.rogue.battle.w29.nerve.036"] = {
		"Nobody's paying me to be brave here. This one I do at cost.",
		"Unpaid courage. My least favorite kind.",
	},
	["cls.rogue.battle.w29.nerve.037"] = {
		"The trick to looking calm is being far too busy for anything else.",
		"Too busy to panic. That's all calm ever was.",
	},
	["cls.rogue.battle.w29.nerve.038"] = {
		"If I come out of this whole, I'm buying the good bread. The expensive one.",
		"Survive this, then the good bread. That's the deal.",
	},
	["cls.rogue.battle.w29.nerve.039"] = {
		"Doubt comes at the start and leaves at the first good cut. Hold on until then.",
		"Doubt never outlasts the first clean hit. Get there.",
	},
	["cls.rogue.battle.w29.nerve.040"] = {
		"The hands know this. Let them lead, and stop interrupting them.",
		"Hands first, thoughts after. Don't get in their way.",
	},
	["cls.rogue.battle.w29.nerve.041"] = {
		"That cold prickle at the back of the neck. Old acquaintance. It means pay attention.",
		"Neck's prickling. Good. Listen to it.",
	},
	["cls.rogue.battle.w29.nerve.042"] = {
		"No thinking about after. After doesn't exist yet.",
		"Afterward is a rumor. Only this is real.",
	},
	["cls.rogue.battle.w29.nerve.043"] = {
		"The fear is honest, at least. It's telling me this one matters.",
		"Fear only shows up for things that count. So this counts.",
	},
	["cls.rogue.battle.w29.nerve.044"] = {
		"Don't hope. Hoping is looking away. Watch.",
		"Hope later. Watch now.",
	},
	["cls.rogue.battle.w29.nerve.045"] = {
		"I don't have to win. I have to not lose, which is a quieter job.",
		"Not losing is enough. Winning is a bonus.",
	},
	["cls.rogue.battle.w29.nerve.046"] = {
		"Every fight starts with a small lie: this will be fine. Then I go and make it true.",
		"Tell yourself it'll be fine. Then make it so.",
	},
	["cls.rogue.battle.w29.nerve.047"] = {
		"If this goes sideways, I'm far too proud to scream. That's something.",
		"Whatever happens, no screaming. Pride has its uses.",
	},
	["cls.rogue.battle.w29.nerve.048"] = {
		"Being seen first stings. Good. Let it sting all the way in.",
		"Seen first. It stings. Use the sting.",
	},
	["cls.rogue.battle.w29.nerve.049"] = {
		"I'd like to be someone very small, very far away. Instead I am this.",
		"Somewhere far off, someone small and safe. Not me.",
	},
	["cls.rogue.battle.w29.nerve.050"] = {
		"draws in the shoulders, makes {g:himself|herself} smaller, and waits to see what the foe does with that.",
		"shrinks a little and waits, curious what the foe will make of it.",
	},
	["cls.rogue.battle.w29.nerve.051"] = {
		"laughs, short and wrong-footed, at nothing anyone else could see.",
		"lets out one odd little laugh, too early and for no reason.",
	},
	["cls.rogue.battle.w29.nerve.052"] = {
		"goes quiet in a way that has nothing peaceful about it.",
		"falls silent, and it is not a restful silence.",
	},
	["cls.rogue.battle.w29.nerve.053"] = {
		"tilts {g:his|her} chin up a fraction: pride, plainly, and no small amount of stubbornness.",
		"lifts the chin slightly, all pride and stubbornness.",
	},
	["cls.rogue.battle.w29.nerve.054"] = {
		"mutters a complaint at luck in general, without much hope it is listening.",
		"grumbles something sour at fortune, which ignores it as usual.",
	},
	["cls.rogue.battle.w29.nerve.055"] = {
		"makes a short, flat sound, the sound of someone revising a plan on the spot.",
		"hums once, flatly, like someone crossing out a line and writing a new one.",
	},
	["cls.rogue.battle.w29.nerve.056"] = {
		"looks, for one unguarded instant, like someone who would rather be anywhere else.",
		"shows, just for an instant, the face of someone who wants to be elsewhere.",
	},
	["cls.rogue.battle.w29.nerve.057"] = {
		"Tell me when it's stuck to you. I'm not touching it before.",
		"Shout once it's yours. Until then, I'm furniture.",
		"Say when it's settled on you. Not a moment sooner.",
	},
	["cls.rogue.battle.w29.nerve.058"] = {
		"Anyone healing here watches the front first. Fair. Then I watch my own skin.",
		"Nobody patches me first. So I don't need patching.",
	},
	["cls.rogue.battle.w29.nerve.059"] = {
		"keeps a careful tally of whom the foe is watching, and is never on that list.",
		"tracks the foe's attention as it moves, and stays wherever it is not.",
	},
	["cls.rogue.battle.w29.nerve.060"] = {
		"In company, the brave thing is the patient thing. Wait.",
		"With friends in front, courage means waiting.",
	},
	["cls.rogue.battle.w29.nerve.061"] = {
		"All these bodies between me and it. I could almost relax. Almost.",
		"Plenty of armor between it and me. Nearly comfortable.",
	},
	["cls.rogue.battle.w29.nerve.062"] = {
		"lets the front take the first rush, measuring the gap that opens on the far side of the foe.",
		"lets others meet the charge and watches for the space it leaves.",
	},
	["cls.rogue.battle.w29.nerve.063"] = {
		"This one outweighs me. Then I don't trade blows with it. I trade moments.",
		"Too strong to meet head on. Meet it sideways.",
	},
	["cls.rogue.battle.w29.nerve.064"] = {
		"takes in the size of the thing, goes still for an instant, and does not take a single step back.",
		"measures the foe twice, dislikes the answer both times, and stays.",
	},
	["cls.rogue.battle.w29.nerve.065"] = {
		"It's outmatched and doesn't know it. Be quick, then. Quick is kind.",
		"Small and stubborn. I'll make it short.",
	},
	["cls.rogue.battle.w29.nerve.066"] = {
		"goes very careful all at once, every flourish dropped, every movement small.",
		"stops showing off entirely. This one gets the plain, careful version.",
	},
	["cls.rogue.battle.w29.nerve.067"] = {
		"{target}. I'll remember the name, if it comes to that.",
		"Keep the name: {target}. Someone should.",
	},
	["cls.rogue.battle.w29.nerve.068"] = {
		"Heart going hard. Fine. The heart can panic; the hands are mine.",
		"Let the chest pound. The hands stay level.",
	},
	["cls.rogue.battle.w29.nerve.069"] = {
		"Mouth's gone dry. Typical. It always picks the worst moment.",
		"Dry mouth. Ignore it. It'll be full of swearing soon enough.",
	},
	["cls.rogue.battle.w29.nerve.070"] = {
		"I've stood at the start of enough of these that the fear knows its place now.",
		"The fear and I go back a long way. It sits where it's told.",
	},
	["cls.rogue.battle.w29.nerve.071"] = {
		"Still learning this. The foe doesn't know that. Look like I know.",
		"Play the part of someone who studied all of it. Nobody checks.",
	},
	["cls.rogue.battle.w29.nerve.072"] = {
		"plants {g:his|her} feet and lets the urge to flee pass straight through, like a draft through an open door.",
		"holds still while the wish to run comes and goes.",
	},
	["cls.rogue.battle.w29.nerve.073"] = {
		"schools {g:his|her} features into mild boredom, which is harder than it looks.",
		"arranges a bored look, as if this were the dullest moment of a long errand.",
	},
	["cls.rogue.battle.w29.nerve.074"] = {
		"levels {g:his|her} voice before speaking, so the foe hears nothing in it but contempt.",
		"speaks low and even, giving away nothing but scorn.",
	},
	["cls.rogue.battle.w29.nerve.075"] = {
		"rolls one shoulder, loose and easy, the very picture of someone not worried. It is a good picture.",
		"looks entirely unbothered, which takes some effort.",
	},
	["cls.rogue.battle.w29.nerve.076"] = {
		"straightens up, briefly embarrassed, like someone caught at a keyhole.",
		"has the guilty look, for a moment, of someone found where they shouldn't be.",
	},
	["cls.rogue.battle.w29.nerve.077"] = {
		"freezes for the smallest moment at being seen, then moves as though that had been the plan all along.",
		"hides the surprise of being spotted almost before it shows.",
	},
	["cls.rogue.battle.w29.nerve.078"] = {
		"Someone always loses the first second. Make it not me.",
		"The first instant goes to somebody. Take it.",
	},
	["cls.rogue.battle.w29.nerve.079"] = {
		"One bad step is all it ever takes, on either side.",
		"Either side could fall to one mistake. Make sure it's the other side's.",
	},
	["cls.rogue.battle.w29.nerve.080"] = {
		"If I'm going to be seen, I'll be seen doing it well.",
		"Spotted? Then give it something worth seeing.",
	},
	["cls.rogue.battle.w29.nerve.081"] = {
		"Panic is only hurry with no plan. I have a plan. No panic.",
		"Panic needs a missing plan. Mine is right here.",
	},
	["cls.rogue.battle.w29.nerve.082"] = {
		"Somewhere inside, a very sensible part of me has already left. Coward. Lucky coward.",
		"My sensible side has gone home. The rest stayed for the show.",
	},
	["cls.rogue.battle.w29.nerve.083"] = {
		"Decide once. Deciding twice is how people stumble.",
		"One decision. Don't reopen it mid-step.",
	},
	["cls.rogue.battle.w29.nerve.084"] = {
		"This is the part nobody teaches: standing here, choosing not to leave.",
		"Trainers teach the cuts. Nobody teaches the staying.",
	},
	["cls.rogue.battle.w29.nerve.085"] = {
		"Every fight I've walked away from started just like this one. Encouraging.",
		"Same start as all the ones I survived. Promising.",
	},
	["cls.rogue.battle.w29.nerve.086"] = {
		"glances once toward the way {g:he|she} came, a brief, private look, then turns back to the foe for good.",
		"spares one look for the way back, and then none.",
	},
	["cls.rogue.battle.w29.nerve.087"] = {
		"Fear in one hand, focus in the other. Drop the first.",
		"Drop the fear. Keep the focus.",
	},
	["cls.rogue.battle.w29.opener.001"] = {
		"The first move gets chosen long before the first step. By the time I'm close, there's nothing left to decide.",
		"Decide the opening far away. Up close there's no room for thinking.",
		"Choose the first move while it's still a speck. Close up, the hands just do it.",
	},
	["cls.rogue.battle.w29.opener.002"] = {
		"closes the last few strides in a low, flat run that barely seems to touch the ground.",
		"covers the final stretch head down, fast and level, like a thrown stone.",
		"eats up the final distance in a few long, low strides.",
	},
	["cls.rogue.battle.w29.opener.003"] = {
		"Hello. That was the polite part.",
		"There. That concludes the courtesies.",
		"Charmed, for the short while this lasts.",
	},
	["cls.rogue.battle.w29.opener.004"] = {
		"The first cut isn't meant to end anything. It's meant to tell the rest of the fight where to go.",
		"Opening cuts don't finish. They point.",
		"First cut, first question. The rest of the fight is the answer.",
	},
	["cls.rogue.battle.w29.opener.005"] = {
		"Unseen by it? Good. Seen? Then the opening is just harder to buy.",
		"Unseen is the cheap way in. Seen is the expensive one. I can afford either.",
	},
	["cls.rogue.battle.w29.opener.006"] = {
		"settles the grip with a small turn of the wrist, and only then moves.",
		"lets the fingers find their places on the hilt before the feet go anywhere.",
		"tests the hold once, a squeeze and a release, then commits.",
	},
	["cls.rogue.battle.w29.opener.007"] = {
		"Sorry, did I start without you?",
		"Oh, did you need another moment? Shame.",
	},
	["cls.rogue.battle.w29.opener.008"] = {
		"I always know my first move. The second, I make up as I go.",
		"One move planned to the inch. Everything after it, improvised.",
		"The opening is rehearsed. The rest is a conversation.",
	},
	["cls.rogue.battle.w29.opener.009"] = {
		"plants the back foot first, giving the opening blow something to push from.",
		"digs the trailing heel in, the way a runner would at the line, and then goes.",
		"sets the rear foot like a peg in the ground before the first push.",
	},
	["cls.rogue.battle.w29.opener.010"] = {
		"First one's on the house. The rest go on your tab.",
		"That one was free. I charge for the others.",
	},
	["cls.rogue.battle.w29.opener.011"] = {
		"Where there are legs, open low. A foe hurt in the leg spends the whole fight thinking about the leg.",
		"Go for the legs, if it has any. Nothing gives chase well on one leg.",
	},
	["cls.rogue.battle.w29.opener.012"] = {
		"comes in on a curve rather than a line, so the foe never quite knows which way to face.",
		"comes on in a long arc, never straight, like water round a rock.",
		"never quite walks at the foe, only near it, and then suddenly not near but on it.",
	},
	["cls.rogue.battle.w29.opener.013"] = {
		"I had a lovely opening planned. You'll have to imagine the good version.",
		"There was meant to be more style to that. Use your imagination.",
	},
	["cls.rogue.battle.w29.opener.014"] = {
		"The worst part is the last three steps. After those, it's just work.",
		"Those final steps before the first blow last longer than the whole fight.",
		"Far away there's calm. Close up there's work. It's the stretch between that I hate.",
	},
	["cls.rogue.battle.w29.opener.015"] = {
		"picks the opening move as carefully as a mason picks the first stone.",
		"weighs the first blow as carefully as a cook weighs salt.",
		"turns the choice of a first blow over like a coin before spending it.",
	},
	["cls.rogue.battle.w29.opener.016"] = {
		"Trainers say the opener shapes the fight. I'd like a tidy shape.",
		"The trainers like to say a fight is decided in its first second. Let's make it a good second.",
	},
	["cls.rogue.battle.w29.opener.017"] = {
		"That's the first cut. Remember it. The others come faster.",
		"Mark that one. It's the slowest you'll see.",
	},
	["cls.rogue.battle.w29.opener.018"] = {
		"When a dagger's in hand and a back is turned my way, there's only one first move. I've drilled it until the wrist complains.",
		"Dagger in hand, back turned my way? Then the choice makes itself.",
	},
	["cls.rogue.battle.w29.opener.019"] = {
		"The strike out of the crouch, all the slow approach spent at once: worth every step, when the steps go unheard.",
		"When the crawl works, the first blow is worth all of it.",
	},
	["cls.rogue.battle.w29.opener.020"] = {
		"Best first blow I know: the one that leaves it dazed and rooted, while I start on everything else.",
		"Given the first touch from hiding, I'd have it reeling while I get to work.",
	},
	["cls.rogue.battle.w29.opener.021"] = {
		"Where there's a throat, the cord goes there first. Don't take it personally.",
		"A throat, a cord, a quiet start. I prefer the quiet ones.",
	},
	["cls.rogue.battle.w29.opener.022"] = {
		"Still learning which opening to trust. This one, probably. Maybe.",
		"The trainer showed three ways to start a fight. Two of them have already slipped my mind.",
	},
	["cls.rogue.battle.w29.opener.023"] = {
		"I've opened enough fights to know the first second lies. It always looks better than it is.",
		"Enough openings behind me to stop trusting how well the first one goes.",
	},
	["cls.rogue.battle.w29.opener.024"] = {
		"arrives at the foe's elbow with the faintly apologetic air of someone late to a meeting.",
		"turns up beside the foe as if {g:he|she} had simply taken a wrong turn and found this instead.",
		"is simply there at the foe's side, as if the spot had always been {g:his|hers}.",
	},
	["cls.rogue.battle.w29.opener.025"] = {
		"No hesitating once I've moved. Half an opener is worse than none.",
		"Committed. A blow started and pulled back is a gift to the foe.",
	},
	["cls.rogue.battle.w29.opener.026"] = {
		"Ah. You've met the sharp end. The rest of me is much the same.",
		"That's the pointy part. Everything else about me is worse.",
	},
	["cls.rogue.battle.w29.opener.027"] = {
		"Come at it from where its nose isn't. Beasts trust the nose before the eyes.",
		"Beasts smell trouble before they see it. Pick the approach the nose can't reach.",
	},
	["cls.rogue.battle.w29.opener.028"] = {
		"runs a slow look along the foe, choosing the place for the first touch.",
		"studies the foe for a single unhurried moment, as though reading a map.",
		"measures the foe top to bottom in one look and picks a spot.",
	},
	["cls.rogue.battle.w29.opener.029"] = {
		"Hold still. The first one's the hardest to aim.",
		"Don't fidget. I'm aiming.",
	},
	["cls.rogue.battle.w29.opener.030"] = {
		"The first cut is the only one that goes where I planned. I'd like it to count.",
		"Only the opener ever goes exactly to plan. Make it worth something.",
		"Plans last until contact. Make sure the contact is the good part.",
	},
	["cls.rogue.battle.w29.opener.031"] = {
		"comes forward with knees bent and weight low, every step placed before it is taken.",
		"moves in on bent knees, each foot set down as carefully as a cup on a crowded table.",
		"approaches low and unhurried, then not unhurried at all.",
	},
	["cls.rogue.battle.w29.opener.032"] = {
		"A thrown knife is just an introduction from a distance. I come for it in person.",
		"Knives thrown first are calling cards. I always collect mine.",
	},
	["cls.rogue.battle.w29.opener.033"] = {
		"Wait for its weight to land on the wrong foot. That's the moment, and it doesn't last.",
		"Strike while it's stepping. Something mid-step can't do much about anything.",
		"Catch it with one foot in the air. Nothing defends well on one foot.",
	},
	["cls.rogue.battle.w29.opener.034"] = {
		"You'll want to remember how this started. It's the last part that makes sense.",
		"Pay attention to the beginning. After that it gets confusing.",
	},
	["cls.rogue.battle.w29.opener.035"] = {
		"flexes the fingers of the free hand once, a small private signal that the work has started.",
		"taps two fingers against a thigh, once, the way some people knock before entering.",
		"touches the hilt once, as some people touch a doorframe for luck.",
	},
	["cls.rogue.battle.w29.opener.036"] = {
		"A good opener should be saved for a foe that deserves it. This one gets the ordinary kind.",
		"Not every fight earns my best first move. This one gets the house special.",
	},
	["cls.rogue.battle.w29.opener.037"] = {
		"Against this one, the first cut has to be the best of the lot. There may not be a second clean chance.",
		"One clean opening is all a foe like this gives. Spend it well.",
	},
	["cls.rogue.battle.w29.opener.038"] = {
		"chooses the opening with unusual care, as if the first blow were the only one that would be allowed.",
		"lingers a moment longer than usual over where to strike first.",
	},
	["cls.rogue.battle.w29.opener.039"] = {
		"Knock, knock. No, don't answer. I've let myself in.",
		"I didn't wait to be invited. Manners were never my strong suit.",
	},
	["cls.rogue.battle.w29.opener.040"] = {
		"Open high and it guards high for the rest of the fight. Then go low.",
		"Show it a threat up top first. It never stops worrying about up top.",
		"Make it fear the high line. Then forget the high line entirely.",
	},
	["cls.rogue.battle.w29.opener.041"] = {
		"goes from perfectly still to fully committed with nothing at all in between.",
		"shifts from waiting to striking without any visible step between the two.",
		"gives no warning at all; the stillness simply turns into the strike.",
	},
	["cls.rogue.battle.w29.opener.042"] = {
		"Brace yourself. That was me being gentle.",
		"That was the soft start. It gets less soft.",
	},
	["cls.rogue.battle.w29.opener.043"] = {
		"Every opening I make is a small bet with no witnesses but me.",
		"First blow, first bet. Nobody else ever sees me place it.",
	},
	["cls.rogue.battle.w29.opener.044"] = {
		"rolls one shoulder, as if the opening move had been sitting in it waiting.",
		"shrugs once, loosening something in the shoulders, and the first blow follows straight from it.",
		"rolls the neck once, a small crack of joints, and the opening follows.",
	},
	["cls.rogue.battle.w29.opener.045"] = {
		"With two in hand, the off hand goes first, so it watches the wrong steel. The main hand was always the point.",
		"Lead with the lesser edge. The better one arrives while it's still looking.",
	},
	["cls.rogue.battle.w29.opener.046"] = {
		"Opening move. I've been practicing it on fence posts.",
		"Fence posts never complained about this one. Let's see how you do.",
	},
	["cls.rogue.battle.w29.opener.047"] = {
		"The instant steel touches, every plan I had becomes a memory. Now it's just hands.",
		"Contact. The planning's over; the hands take it from here.",
		"Once it starts, the clever part of me sits down and the hands stand up.",
	},
	["cls.rogue.battle.w29.opener.048"] = {
		"is already moving before the foe has finished reacting, and the first blow arrives ahead of any guard.",
		"strikes first and thinks second, which in this one instance is the right order.",
	},
	["cls.rogue.battle.w29.opener.049"] = {
		"You'll want to sit down for this part. Too late.",
		"Brace. Ah, no, I see you didn't.",
		"Should have braced. Everyone forgets to brace.",
	},
	["cls.rogue.battle.w29.opener.050"] = {
		"Opening remarks, delivered by hand.",
		"Consider this my opening statement.",
		"I'll keep my introduction short. Sharp, too.",
	},
	["cls.rogue.battle.w29.opener.051"] = {
		"First blow's mine. I insist.",
		"After you. No, wait, after me.",
		"I go first. It's the one rule I keep.",
	},
	["cls.rogue.battle.w29.opener.052"] = {
		"I'd apologize for the start, but I'm not sorry and it isn't over.",
		"No apology for that. There's more coming.",
		"Sorry about the opening. That's a lie, but it sounds nice.",
	},
	["cls.rogue.battle.w29.opener.053"] = {
		"Getting close takes effort. Try to make it worth the walk.",
		"So much walking to reach you. You'd better be interesting.",
	},
	["cls.rogue.battle.w29.opener.054"] = {
		"That's my signature. The rest of the letter follows.",
		"Initials first. I'll sign properly at the end.",
	},
	["cls.rogue.battle.w29.opener.055"] = {
		"My knees will have words with me about that approach later.",
		"Crouching is murder on the knees. You first, though.",
		"Lovely approach. My knees disagree.",
	},
	["cls.rogue.battle.w29.prey.001"] = {
		"Too strong to trade blows with. So I won't be standing there when the blows arrive.",
		"Never be where its weight can find me. That's the whole plan.",
	},
	["cls.rogue.battle.w29.prey.002"] = {
		"Out of my league? I've always liked other people's things.",
		"Bigger than me. Most things are. I've made my peace with it.",
		"Too much for me? Says who?",
	},
	["cls.rogue.battle.w29.prey.003"] = {
		"takes one slow look at the stronger foe and quietly shortens every plan.",
		"trims the plan down to its smallest, surest part.",
	},
	["cls.rogue.battle.w29.prey.004"] = {
		"Go home. I mean that kindly.",
		"You can still run. I won't tell anyone.",
	},
	["cls.rogue.battle.w29.prey.005"] = {
		"Outmatched. Then no flourishes, no cruelty. Quick and clean.",
		"Weaker than me. The trap here is getting bored.",
	},
	["cls.rogue.battle.w29.prey.006"] = {
		"barely bothers with a stance, though the eyes never stop working.",
		"keeps the guard loose and lazy, without once letting it drop.",
	},
	["cls.rogue.battle.w29.prey.007"] = {
		"This one has killed people like me. I can tell by how little it hurries.",
		"It isn't in a rush. The dangerous ones never are.",
		"No hurry in it at all. Bad sign.",
	},
	["cls.rogue.battle.w29.prey.008"] = {
		"Ah. You're the one the bounty notices underpay.",
		"You're worth more than anyone's paying me. Pity.",
	},
	["cls.rogue.battle.w29.prey.009"] = {
		"checks the straps of {g:his|her} leather a second time, something {g:he|she} rarely bothers with.",
		"tightens every buckle one notch further than usual.",
	},
	["cls.rogue.battle.w29.prey.010"] = {
		"{target}. I've heard the name. Never in a sentence that ended well.",
		"So you're {target}. I'd pictured you taller.",
	},
	["cls.rogue.battle.w29.prey.011"] = {
		"{target}. A name means someone will miss it, or pay to learn who did this.",
		"Named things have people who ask questions after. Leave nothing to answer.",
	},
	["cls.rogue.battle.w29.prey.012"] = {
		"murmurs the name {target} once, the way a fence repeats a price.",
		"repeats the foe's name quietly, filing it away.",
	},
	["cls.rogue.battle.w29.prey.013"] = {
		"{target}, is it? I'll remember. You won't need to.",
		"Pleased to meet you, {target}. Briefly.",
		"{target}. Lovely name. Shame.",
	},
	["cls.rogue.battle.w29.prey.014"] = {
		"looks the foe up and down once, the way a tailor takes measurements.",
		"takes the foe's measure in one long glance, as a tailor would.",
	},
	["cls.rogue.battle.w29.prey.015"] = {
		"What does it protect first? That's what it's most afraid to lose.",
		"Watch what it covers. Everything guards what it can't spare.",
	},
	["cls.rogue.battle.w29.prey.016"] = {
		"Truth be told, I'd hoped you'd be smaller.",
		"You're bigger up close. Funny how that always happens.",
	},
	["cls.rogue.battle.w29.prey.017"] = {
		"Size it up fast. In a fight the first impression is usually right; everywhere else, rarely.",
		"Trust the first look. There's no time for a second.",
	},
	["cls.rogue.battle.w29.prey.018"] = {
		"You look like trouble. Lucky for you, so do I.",
		"Trouble, is it? I brought my own.",
		"Trouble? Good. Things were getting dull.",
	},
	["cls.rogue.battle.w29.prey.019"] = {
		"squints at the foe as if trying to recall where they have met before.",
		"studies the foe with the faint frown of someone trying to place a face.",
	},
	["cls.rogue.battle.w29.prey.020"] = {
		"Everything that fights has a habit. Find this one's before it finds mine.",
		"One habit. That's all I need from it. One.",
		"Show me your habit. Everyone has one.",
	},
	["cls.rogue.battle.w29.prey.021"] = {
		"Don't take it personally. I'd do this to anything standing there.",
		"Wrong spot, wrong rogue.",
	},
	["cls.rogue.battle.w29.prey.022"] = {
		"Good. It's angry. Angry things overreach.",
		"Let it get angry. Anger leans too far forward.",
	},
	["cls.rogue.battle.w29.prey.023"] = {
		"watches the foe's first move with real professional interest.",
		"follows the foe's opening move closely, like a buyer watching a horse trot.",
	},
	["cls.rogue.battle.w29.prey.024"] = {
		"You're not what I was hired for. I'll do you for free.",
		"Not on my list. I'll squeeze you in.",
		"Unpaid work. My least favorite kind.",
	},
	["cls.rogue.battle.w29.prey.025"] = {
		"It wants to live as much as I do. Somebody is about to be disappointed.",
		"Same wish on both sides. Only one gets granted.",
	},
	["cls.rogue.battle.w29.prey.026"] = {
		"Easy. I want to see where you keep your nerves.",
		"Calm down. I'm only looking for the part of you that gives.",
	},
	["cls.rogue.battle.w29.prey.027"] = {
		"gives the foe a polite little nod, as one professional to another.",
		"nods to the foe, courteous and entirely insincere.",
	},
	["cls.rogue.battle.w29.prey.028"] = {
		"It hasn't decided what I am yet. Keep it guessing.",
		"Is it looking at a threat or a snack? Let it wonder a little longer.",
	},
	["cls.rogue.battle.w29.prey.029"] = {
		"You're an ugly piece of work. Not an insult; an assessment.",
		"Not pretty, are you? I'll put it in my report.",
	},
	["cls.rogue.battle.w29.prey.030"] = {
		"First I learn its reach. Then I live just outside it, until I don't.",
		"Find the edge of its reach and stand right on the line.",
		"How far does it reach? Learn that first.",
	},
	["cls.rogue.battle.w29.prey.031"] = {
		"studies the foe the way {g:he|she} would a locked door: patiently, looking for the hinges.",
		"regards the foe as if it were a door, and goes hunting for the hinges.",
	},
	["cls.rogue.battle.w29.prey.032"] = {
		"I'm terribly sorry. I'm afraid this is going to be rude.",
		"Apologies in advance. I don't fight politely.",
	},
	["cls.rogue.battle.w29.prey.033"] = {
		"Bigger than it looked from over there.",
		"It grew on the way over, I swear it did.",
	},
	["cls.rogue.battle.w29.prey.034"] = {
		"All temper and no plan. My favorite.",
		"You came in with anger. I came in with a plan.",
	},
	["cls.rogue.battle.w29.prey.035"] = {
		"lets the foe cover the last few steps alone, unhurried, as if it were keeping an appointment.",
		"waits for the foe to come the last few steps alone.",
		"waits for the foe to close the distance itself, as though saving {g:his|her} own legs.",
	},
	["cls.rogue.battle.w29.prey.036"] = {
		"Something that wants me gone. Clarifying, honestly.",
		"Nothing sharpens the mind like a thing that wants you out of the way.",
		"It wants me gone. Good: no doubts left.",
	},
	["cls.rogue.battle.w29.prey.037"] = {
		"You've made a mistake. I'll show you which one.",
		"You went wrong somewhere. Let me point it out.",
	},
	["cls.rogue.battle.w29.prey.038"] = {
		"What is it thinking? Food, probably. Possibly me as food.",
		"I'd love to know what it sees. Something small and edible, I expect.",
	},
	["cls.rogue.battle.w29.prey.039"] = {
		"meets the foe's advance with a calm that has clearly been practiced.",
		"receives the foe's rush with an air of mild, well-rehearsed patience.",
	},
	["cls.rogue.battle.w29.prey.040"] = {
		"I'd say may the better one win, but I've seen you.",
		"May the better one win. Settled, then.",
	},
	["cls.rogue.battle.w29.prey.041"] = {
		"Is it alone? Look. Then look again. Things that fight alone are rarer than they seem.",
		"One in front. Where are its friends? There's usually a friend.",
	},
	["cls.rogue.battle.w29.prey.042"] = {
		"Wonderful. You were on my list of things to avoid.",
		"Oh good. I'd been hoping to avoid you specifically.",
		"Marvelous. Exactly what I didn't order.",
	},
	["cls.rogue.battle.w29.prey.043"] = {
		"makes a small, sour face, like a merchant shown a bad coin.",
		"regards the foe with the weary disapproval of a moneylender.",
	},
	["cls.rogue.battle.w29.prey.044"] = {
		"Don't look at all of it. Look at the one part that moves first.",
		"The whole thing comes at me, but only one part starts it. Watch that part.",
	},
	["cls.rogue.battle.w29.prey.045"] = {
		"Whatever you are, you'll do.",
		"I don't know what you are. I'll have learned by the end.",
	},
	["cls.rogue.battle.w29.prey.046"] = {
		"It's tense in the wrong places. Good.",
		"Stiff where it ought to be loose. That's a door.",
	},
	["cls.rogue.battle.w29.prey.047"] = {
		"breaks into a lopsided grin, as if the foe had told a passable joke.",
		"seems faintly amused by the foe, which does nothing for the foe's confidence.",
		"grins at the foe as if at a decent joke.",
	},
	["cls.rogue.battle.w29.prey.048"] = {
		"I'll make you a deal. You stand there, I'll do the rest.",
		"Here's the arrangement: you lose, I leave.",
		"Deal? You hold still. I handle everything.",
	},
	["cls.rogue.battle.w29.prey.049"] = {
		"It knows exactly where I am. Fine. I know exactly where it is.",
		"No surprises left on either side. Now it's only work.",
	},
	["cls.rogue.battle.w29.prey.050"] = {
		"That's close enough. No, closer. I've changed my mind.",
		"Stop there. Actually, don't.",
		"Keep coming. Good. Little more.",
	},
	["cls.rogue.battle.w29.prey.051"] = {
		"fixes the foe with a long, unimpressed look.",
		"looks the foe over with the air of someone who has seen better at a village fair.",
	},
	["cls.rogue.battle.w29.prey.052"] = {
		"What would I steal from it, if it held still? Answer that and I know where to strike.",
		"Find what it values. That's where it's slow to let go.",
	},
	["cls.rogue.battle.w29.prey.053"] = {
		"I've had worse company. Not much worse.",
		"You're not the worst thing I've met. Close, though.",
	},
	["cls.rogue.battle.w29.prey.054"] = {
		"Learn something from this one, if there's time. There usually isn't.",
		"Every new foe is a lesson paid for in advance.",
	},
	["cls.rogue.battle.w29.prey.055"] = {
		"sets {g:his|her} jaw and picks the one spot on the foe that matters.",
		"settles on a single point of the foe and stops looking anywhere else.",
		"chooses one spot on the foe, and only one.",
	},
	["cls.rogue.battle.w29.prey.056"] = {
		"Relax. I'm only dangerous on my good days.",
		"Don't worry, this isn't one of my good days. Probably.",
	},
	["cls.rogue.battle.w29.prey.057"] = {
		"I don't know this kind. Then the first exchange is all questions.",
		"New shape, new rules. Ask with small cuts.",
	},
	["cls.rogue.battle.w29.prey.058"] = {
		"Show me your best trick. I'll tell you mine after.",
		"Let's see what you've got. Then I'll show you what I took.",
		"Your move. Make it a good one.",
	},
	["cls.rogue.battle.w29.prey.059"] = {
		"regards the foe as a jeweler regards a stone: hunting for the flaw.",
		"searches the foe for its flaw, like a jeweler turning a gem in careful fingers.",
		"hunts the foe for its flaw, as a jeweler would.",
	},
	["cls.rogue.battle.w29.prey.060"] = {
		"It's fast. Faster than me? I'll know in a moment.",
		"Quick. Is it quicker than I am? That question answers itself soon.",
	},
	["cls.rogue.battle.w29.prey.061"] = {
		"Ah, the strong silent type.",
		"Not much of a talker, are you? Suits me.",
		"Say nothing, then. I'll do the talking.",
	},
	["cls.rogue.battle.w29.prey.062"] = {
		"Don't hate it. Hate makes me hurry.",
		"No anger. It's a job, and jobs go better cold.",
		"Keep it cold. Heat makes sloppy hands.",
	},
	["cls.rogue.battle.w29.prey.063"] = {
		"makes a quick, private bet about how the foe will move first.",
		"seems to be laying odds on the foe's opening move.",
	},
	["cls.rogue.battle.w29.prey.064"] = {
		"Hello, trouble. I was just looking for you. No, I wasn't.",
		"Oh, it's you. Whatever you are.",
	},
	["cls.rogue.battle.w29.prey.065"] = {
		"Does it favor something? A stiff side, a short step? Look.",
		"Look for the old injury. Most things that fight carry one.",
	},
	["cls.rogue.battle.w29.prey.066"] = {
		"Let's settle this like professionals. Badly, and fast.",
		"Let's be civilized about this. Quickly.",
	},
	["cls.rogue.battle.w29.prey.067"] = {
		"takes a single step back, not in retreat, but to see the whole of the foe at once.",
		"eases back half a pace to take in the entire foe, then comes forward again.",
		"steps back once, only to see the foe whole.",
	},
	["cls.rogue.battle.w29.prey.068"] = {
		"It was minding its own business. Now it's minding mine.",
		"Two strangers, one fight, and no reason worth saying aloud.",
	},
	["cls.rogue.battle.w29.prey.069"] = {
		"Quick question: do you bite? Never mind, I'll find out.",
		"Any tricks I should know about? No? Mine, then.",
	},
	["cls.rogue.battle.w29.prey.070"] = {
		"Simple or clever? Simple ones hit harder. Clever ones lie.",
		"Clever things lie with their bodies. Simple things just come.",
	},
	["cls.rogue.battle.w29.prey.071"] = {
		"goes from idle to attentive between one moment and the next, eyes fixed on the foe.",
		"loses every trace of idleness the instant the foe turns {g:his|her} way.",
		"goes from idle to watchful in an instant.",
	},
	["cls.rogue.battle.w29.prey.072"] = {
		"Weigh it: teeth or steel, quick or heavy, alone or not. Three answers, then move.",
		"Three questions. How fast, how hard, how many. Then go.",
	},
	["cls.rogue.battle.w29.prey.073"] = {
		"I don't know you, and I'd like to keep it that way.",
		"No introductions. I'd only forget your name.",
	},
	["cls.rogue.battle.w29.prey.074"] = {
		"smiles politely at the foe, the kind of smile shopkeepers keep for thieves.",
		"offers the foe a thin, knowing smile, one trade to another.",
	},
	["cls.rogue.battle.w29.prey.075"] = {
		"It's here and so am I. Everything after that is detail.",
		"Here it is. Here I am. The rest is craft.",
	},
	["cls.rogue.battle.w29.prey.076"] = {
		"If you mean to run, now's the moment. I'll pretend I didn't notice.",
		"Last chance to leave. I won't follow far.",
	},
	["cls.rogue.battle.w29.quip.001"] = {
		"You saw me. Congratulations. There's no prize.",
		"Good eyes. I'd applaud, but my hands are spoken for.",
		"Sharp of you. Don't let it go to your head.",
	},
	["cls.rogue.battle.w29.quip.002"] = {
		"looks faintly insulted at having been noticed at all.",
		"wears the sour look of a professional caught out by an amateur.",
	},
	["cls.rogue.battle.w29.quip.003"] = {
		"Not me. I didn't touch it. Whoever touched it, it's all yours now.",
		"For the record, I pulled nothing. That honor goes elsewhere.",
	},
	["cls.rogue.battle.w29.quip.004"] = {
		"Go on, take your time. I've nowhere better to be. That's a lie, but go on.",
		"No rush. Well, some rush. I've things to do.",
	},
	["cls.rogue.battle.w29.quip.005"] = {
		"I want it noted that I tried good manners first.",
		"Let the record show I very nearly tried civility.",
	},
	["cls.rogue.battle.w29.quip.006"] = {
		"Fine. I'm here, you're here, and nobody leaves this tidy.",
		"Nobody walks out of this neat. Let's begin.",
	},
	["cls.rogue.battle.w29.quip.007"] = {
		"Let me guess: you've never lost. Neither have I. Somebody here is about to learn something.",
		"Never lost? Me neither. How awkward.",
	},
	["cls.rogue.battle.w29.quip.008"] = {
		"Somebody hit it first, please. I'm the shy type.",
		"After you. No, I insist. You've more armor.",
	},
	["cls.rogue.battle.w29.quip.009"] = {
		"I was hoping you'd be someone else's problem.",
		"You were meant to be somebody else's headache.",
	},
	["cls.rogue.battle.w29.quip.010"] = {
		"You look busy. I'll make an appointment. Oh, it's now? Lovely.",
		"I'll fit you in. Right now, apparently.",
	},
	["cls.rogue.battle.w29.quip.011"] = {
		"Please don't make this a long one. I have standards, and a short attention span.",
		"Keep it brief. I bore easily.",
	},
	["cls.rogue.battle.w29.quip.012"] = {
		"gestures politely at the nearest ally, as if introducing the foe to its true opponent.",
		"points the foe toward the front line with a little courtly wave.",
	},
	["cls.rogue.battle.w29.quip.013"] = {
		"Hello. I'll be your problem for the next little while.",
		"Good news: I'm your problem now. Bad news: same thing.",
		"Hello there. I'm what happens next.",
	},
	["cls.rogue.battle.w29.quip.014"] = {
		"Rude of you to notice me. I'll be rude right back.",
		"You noticed. Bad manners. Mine are worse.",
	},
	["cls.rogue.battle.w29.quip.015"] = {
		"Did I say something wrong? I've not opened my mouth.",
		"Already cross with me? I've barely arrived.",
	},
	["cls.rogue.battle.w29.quip.016"] = {
		"You go first. I enjoy watching people make mistakes.",
		"After you. I like a good mistake.",
	},
	["cls.rogue.battle.w29.quip.017"] = {
		"Don't worry. I'm far less dangerous than I look. That was a lie.",
		"I'm harmless. Ask anyone. Don't ask anyone.",
	},
	["cls.rogue.battle.w29.quip.018"] = {
		"Is this a bad moment? It feels like a bad moment.",
		"Bad timing? I'm famous for it.",
	},
	["cls.rogue.battle.w29.quip.019"] = {
		"Nothing to see here. Well, me. But otherwise nothing.",
		"Move along, nothing to see. Except me, unfortunately.",
	},
	["cls.rogue.battle.w29.quip.020"] = {
		"Easy. No sudden moves. Those are mine; I've a license.",
		"Gently now. Sudden moves are my department.",
	},
	["cls.rogue.battle.w29.quip.021"] = {
		"I'm not really here. You're imagining me. Vividly, I'll grant you.",
		"You're seeing things. Mostly me.",
	},
	["cls.rogue.battle.w29.quip.022"] = {
		"Can I skip the part where you threaten me? I've heard it.",
		"Spare me the growling. I know the speech.",
	},
	["cls.rogue.battle.w29.quip.023"] = {
		"Oh, don't look so offended. I haven't even started.",
		"Offended already? Pace yourself.",
	},
	["cls.rogue.battle.w29.quip.024"] = {
		"If you're going to stare, at least make it worth my while.",
		"Staring costs extra. I'll collect.",
	},
	["cls.rogue.battle.w29.quip.025"] = {
		"I'd say this will hurt me more than you, but I don't lie that badly.",
		"This will hurt someone. I've a preference.",
	},
	["cls.rogue.battle.w29.quip.026"] = {
		"Try to keep up. I'll try to keep it short.",
		"Keep pace if you can. I'll be quick about it.",
	},
	["cls.rogue.battle.w29.quip.027"] = {
		"Nobody wake anything else up. One foe is my favorite number.",
		"Leave the rest asleep. One is plenty.",
	},
	["cls.rogue.battle.w29.quip.028"] = {
		"If it comes my way, I'm leaving it at your feet. Fair warning.",
		"Should it chase me, I'm bringing it straight to you.",
	},
	["cls.rogue.battle.w29.quip.029"] = {
		"Loud ones to the front, please. I'm the surprise at the end.",
		"Noisy up front. I'm the twist.",
	},
	["cls.rogue.battle.w29.quip.030"] = {
		"I stay out of its sight, you stay in it. A fair division of labor.",
		"You're the face it sees. I'm the bit it doesn't.",
	},
	["cls.rogue.battle.w29.quip.031"] = {
		"You're very large and I'm very annoying. Let's see who tires first.",
		"Big. Fine. Big things make a lovely noise when they fall.",
		"Bigger than me. Most things are. Hasn't stopped me.",
	},
	["cls.rogue.battle.w29.quip.032"] = {
		"You really want this? I'm giving you a moment to reconsider.",
		"Last chance to wander off. No? Your choice.",
	},
	["cls.rogue.battle.w29.quip.033"] = {
		"Oh, you're important. I can tell. Important things make me careful.",
		"Somebody's a big deal. I'll be on my best behavior. Ish.",
	},
	["cls.rogue.battle.w29.quip.034"] = {
		"{target}, is it? Pleased to meet you. Briefly.",
		"So you're {target}. I'd heard nothing. Good start.",
	},
	["cls.rogue.battle.w29.quip.035"] = {
		"Nothing personal, {target}. All right, a little personal.",
		"{target}. Hold still. This is about to be about you.",
	},
	["cls.rogue.battle.w29.quip.036"] = {
		"I'll be honest with you, which is unusual for me: I'd rather not.",
		"Truthfully? I'd rather be anywhere else. Lucky you.",
		"Honesty, just this once: this was not my idea.",
	},
	["cls.rogue.battle.w29.quip.037"] = {
		"Look at me. Good. Now try to keep looking.",
		"Eyes on me. If you can manage it.",
		"Watch closely. It won't help, but watch.",
	},
	["cls.rogue.battle.w29.quip.038"] = {
		"Lovely to meet you. I'll be leaving shortly, with or without you.",
		"No introductions needed. You'll remember me later, briefly.",
	},
	["cls.rogue.battle.w29.quip.039"] = {
		"Ah. So this is happening. All right. I'm adaptable.",
		"Change of plans. I love a change of plans. I'm lying.",
		"So it's this, then. I can work with this.",
	},
	["cls.rogue.battle.w29.quip.040"] = {
		"I'd rather not do this. I'm going to do it very well anyway.",
		"Unwilling, yes. Careless, never.",
	},
	["cls.rogue.battle.w29.quip.041"] = {
		"I'm told I'm an acquired taste. Let's see if you acquire it.",
		"People warm to me eventually. Usually too late.",
	},
	["cls.rogue.battle.w29.quip.042"] = {
		"My attention, which you asked for, is now entirely yours.",
		"All of my attention, on you. You'll regret asking.",
	},
	["cls.rogue.battle.w29.quip.043"] = {
		"Don't mind me. I'm just here to ruin your plans.",
		"Ignore me. Please. It makes this so much easier.",
		"Pay me no mind. Everyone else manages it.",
	},
	["cls.rogue.battle.w29.quip.044"] = {
		"I counted to ten and you're still here. Disappointing.",
		"Still here? I was sure you'd leave by now.",
	},
	["cls.rogue.battle.w29.quip.045"] = {
		"You've picked a fight with the wrong sort of coward. I fight back.",
		"Cowards like me bite when cornered.",
		"I'm a coward, yes. The kind that stays.",
	},
	["cls.rogue.battle.w29.quip.046"] = {
		"Take a good look. Most never get to say they saw me.",
		"Enjoy the view. It's rare, and it won't last.",
		"A clear look at me. Consider yourself privileged.",
	},
	["cls.rogue.battle.w29.quip.047"] = {
		"I don't scare easily. I scare quietly, and then I get on with it.",
		"Scared? Quietly. And busy.",
	},
	["cls.rogue.muse.w29.brag.001"] = {
		"studies {g:his|her} reflection in the flat of a knife, adjusts nothing, and seems to pass the inspection.",
		"catches {g:his|her} own reflection in a polished buckle and tidies a stray lock of hair that nobody was ever going to see.",
	},
	["cls.rogue.muse.w29.brag.002"] = {
		"Don't look at me like that. You'll be spent by the end of the week, and you know it.",
		"Stay in the pocket and behave. I've plans for you.",
	},
	["cls.rogue.muse.w29.brag.003"] = {
		"Coin kept is coin that can be found on you. I spend mine quickly, on good food and soft gloves, purely for safety reasons.",
		"Saving money is a habit for people who never have to explain where it came from. I prefer to turn mine into supper.",
	},
	["cls.rogue.muse.w29.brag.004"] = {
		"I tip well, which is a mistake. Nobody forgets the stranger who overpaid. Generosity is the worst disguise I own.",
		"Underpay and they remember you. Overpay and they remember you fondly. The sum that buys forgetting is exact to the copper, and never easy to find.",
	},
	["cls.rogue.muse.w29.brag.005"] = {
		"Now and then I buy something bright: a scarf, a hat with a feather. It lives at the bottom of the pack. I visit it.",
		"Deep in my pack is a red sash I will never wear in public. It's still the nicest thing I own.",
	},
	["cls.rogue.muse.w29.brag.006"] = {
		"I could talk a merchant down to half. I never do. Hagglers get remembered, and I'd rather pay fairly and fade than win a bargain and become an anecdote.",
		"Haggling comes easily to me, which is exactly why I can't afford it. Nothing sticks in a seller's memory like the one who beat them.",
	},
	["cls.rogue.muse.w29.brag.007"] = {
		"My finest work has no witnesses, so the audience is one. Luckily, that one is very impressed.",
		"Every triumph of mine has had exactly one round of applause, my own. It's quiet applause, but always sincere.",
	},
	["cls.rogue.muse.w29.brag.008"] = {
		"When someone at the inn boasts of a clever theft, I nod along and say nothing. Sometimes it's mine. I let them keep it.",
		"There's a special pleasure in hearing your own work described by a stranger, wrongly, with tremendous admiration.",
	},
	["cls.rogue.muse.w29.brag.009"] = {
		"allows {g:himself|herself} one small, private smile about something nobody else will ever know.",
		"wears, for a moment, the quietly pleased look of someone who knows a good deal more than {g:he|she} says, and explains nothing.",
	},
	["cls.rogue.muse.w29.brag.010"] = {
		"My hands are quicker than most people's eyes. I don't say it out of pride. I say it because it's true, and also out of pride.",
		"I'm not bragging. I'm reporting, accurately, how good I am.",
	},
	["cls.rogue.muse.w29.brag.011"] = {
		"makes a coin disappear from one hand and reappear in the other for an audience of nobody, then repeats the trick more slowly, to admire the work.",
		"palms a coin, shows an empty hand to no one, and seems a little sorry there's nobody to be amazed.",
	},
	["cls.rogue.muse.w29.brag.012"] = {
		"Never say a job will be easy. Say it's awful, impossible, a disaster in waiting. Luck likes being lied to.",
		"Whatever lies ahead, I never call it easy beforehand. Luck hears that sort of thing and takes it personally.",
	},
	["cls.rogue.muse.w29.brag.013"] = {
		"buffs a scuff from the toe of one boot with a thumb, then studies it from three angles until the shine will do.",
		"rubs at a speck of mud on a cuff with grave seriousness, as though a reputation depended on it.",
	},
	["cls.rogue.muse.w29.brag.014"] = {
		"tests a coin between the teeth out of pure habit, though there's no one about to cheat and nothing to doubt.",
		"holds a silver coin up to eye level and turns it slowly, the way a jeweler studies a gem.",
	},
	["cls.rogue.muse.w29.brag.015"] = {
		"I can peel an apple in one long ribbon without looking. It has no use whatsoever in my trade, and it's my proudest skill.",
		"Of all my skills, the one I show off is juggling three apples. Nobody gets hurt and everybody claps. It's the only applause I can safely accept.",
	},
	["cls.rogue.muse.w29.brag.016"] = {
		"My gloves cost more than some people's armor. Worth every coin. You can't feel a thing through cheap gloves, and feeling is the job.",
		"I'll wear patched trousers without complaint. Gloves, never. The hands get the best of whatever I can afford.",
	},
	["cls.rogue.muse.w29.brag.017"] = {
		"Never been caught. Nearly caught, often. I tell myself the nearly is part of the style.",
		"Caught? Me? Glimpsed, perhaps. Suspected, constantly. Caught is a strong word.",
	},
	["cls.rogue.muse.w29.brag.018"] = {
		"When a job pays, I eat like nobility for one meal: a roast, good bread, something sweet. Then back to dry biscuits and modesty.",
		"Coin in hand means one good meal, eaten slowly, in a corner, with enormous dignity. It's the only feast I ever throw.",
	},
	["cls.rogue.muse.w29.brag.019"] = {
		"I like to stack my coins by size on a quiet table and simply look at them. It isn't greed. It's a sort of report card.",
		"Gold looks best in small, neat stacks. I build them, admire them, and knock them flat before anyone could see.",
	},
	["cls.rogue.muse.w29.brag.020"] = {
		"Silver. Lovely. You and I are going to buy something unnecessary.",
		"Hello, gold. Don't get comfortable.",
	},
	["cls.rogue.muse.w29.brag.021"] = {
		"A surprising share of my coin goes on soap. A thief who smells of anything is a thief who'll be remembered by it.",
		"Unscented soap, plain washing, never perfume. The finest smell in my trade is no smell at all, and it's surprisingly expensive.",
	},
	["cls.rogue.muse.w29.brag.022"] = {
		"Playing dice with strangers, I lose a little on purpose. Winners get watched. Gracious losers get forgotten, and sometimes bought a drink.",
		"I could win at cards most of the time. I let myself win only now and then, and only small. Luck that looks too good draws a crowd.",
	},
	["cls.rogue.muse.w29.brag.023"] = {
		"Any rogue who calls themselves the best is telling you they aren't. The best are the ones whose names you can't recall. I'll let you guess where I stand.",
		"Rogues who brag about their skill are mostly bragging about the times they got caught. I keep my mouth shut, which tells you everything.",
	},
	["cls.rogue.muse.w29.brag.024"] = {
		"Vanity is a luxury in this trade. I allow myself exactly one: a ring on a cord under the shirt, where only I know it's there.",
		"I own one beautiful thing and keep it where no one will ever see it. That's vanity done properly, in my line of work.",
	},
	["cls.rogue.muse.w29.brag.025"] = {
		"sketches a deep bow, flourishes an imaginary hat, and puts the gesture away before anyone can see it.",
		"rehearses a gracious little nod, the kind kept for admirers, and has no admirers to give it to.",
	},
	["cls.rogue.muse.w29.brag.026"] = {
		"adjusts the fall of a cloak until it hangs just so, then ruins it at once by sitting down.",
		"smooths a crease from one sleeve, then from the other, though that leather has never held a crease in its life.",
	},
	["cls.rogue.muse.w29.brag.027"] = {
		"When I leave a gathering properly, the host is still raising a cup to me an hour later, sure I'm in the next room.",
		"My favorite compliment is one I'll never hear: 'Is that one still about? I'd have sworn I was talking to them a moment ago.'",
	},
	["cls.rogue.muse.w29.brag.028"] = {
		"A clipped coin gives itself away to me from across a room. It's no use at parties, but merchants hate me.",
		"Hand me a false silver piece and I'll know before it settles in my palm. A modest talent. I mention it often.",
	},
	["cls.rogue.muse.w29.brag.029"] = {
		"On my best days I'm a rumor. On my worst, a slight draft. Either way, nobody can prove a thing.",
		"Am I real? Ask around. Half say yes, half say no, and the rest swear they saw nothing. That's a reputation.",
	},
	["cls.rogue.muse.w29.brag.030"] = {
		"walks a few paces with exaggerated care, then a few with a swagger, and can't seem to decide which suits {g:him|her} better.",
		"tries out a swagger, enjoys it for three steps, and folds it away like a borrowed coat.",
	},
	["cls.rogue.muse.w29.brag.031"] = {
		"flicks a crumb from {g:his|her} sleeve with great ceremony, as though dismissing a minor courtier.",
		"brushes off a fleck of dust with the air of someone who fully expects to have a portrait painted one day.",
	},
	["cls.rogue.muse.w29.brag.032"] = {
		"sorts a handful of coins by metal with quick fingers, gold to one side, and gives the little gold pile a long, fond look.",
		"weighs a pouch in one palm, nods at the heft of it, and tucks it away with an air of modest prosperity.",
	},
	["cls.rogue.muse.w29.brag.033"] = {
		"tosses a knife up, catches it neatly, and looks about for applause that does not come.",
		"performs a little flourish with a knife, notices nobody watching, and does it a second time, better.",
	},
	["cls.rogue.muse.w29.brag.034"] = {
		"checks {g:his|her} teeth in the polished side of a cup, rubs one with a fingertip, and finds the result acceptable.",
		"tilts {g:his|her} head before a scrap of mirror, trying out an expression even easier to forget than the last.",
	},
	["cls.rogue.muse.w29.brag.035"] = {
		"stretches like a cat, unhurried, with the look of someone who has just finished something no one will ever hear about.",
		"leans back with folded arms and the serene expression of someone who got away with it.",
	},
	["cls.rogue.muse.w29.brag.036"] = {
		"turns a silver coin over and over, plainly arguing inwardly about some frivolous thing to buy with it.",
		"eyes a coin with the guilty longing of someone about to waste it on something pretty.",
	},
	["cls.rogue.muse.w29.brag.037"] = {
		"Applause would be nice. Silence will do. It always does.",
		"That was beautiful work. Somebody should say so. Fine. I'll say so.",
	},
	["cls.rogue.muse.w29.brag.038"] = {
		"Spend it or lose it. I always choose spend.",
		"Coin in the pocket is just bad luck waiting. Time to buy something.",
	},
	["cls.rogue.muse.w29.brag.039"] = {
		"A nod from certain doormen gets me into rooms that cost others a fortune. I earned that nod, and I'm childishly proud of it.",
		"My name, the real one, is whispered in a few back rooms now. It took long enough. I'd like to hear it said aloud just once, but that's the price.",
	},
	["cls.rogue.muse.w29.brag.040"] = {
		"Fine things are within my means now, and I've found I don't much want them. A disappointing thing to learn about oneself.",
		"Enough coin, at last, for anything on a merchant's shelf. I look it all over and buy a pair of socks. Habit is stronger than wealth.",
	},
	["cls.rogue.muse.w29.brag.041"] = {
		"New to the trade, and already my bored face is excellent. Some never get it right.",
		"I don't know much yet. But I can look as if I know nothing at all, and that's apparently half of it.",
	},
	["cls.rogue.muse.w29.code.001"] = {
		"Everyone in the trade swears by the code, and no two of them can recite it the same way. It's less a law than a rumor with good manners.",
		"Ask ten thieves what the code says and you'll get ten codes, each one flattering its owner.",
		"The code is the one law every thief agrees on, provided nobody asks them to write it down.",
	},
	["cls.rogue.muse.w29.code.002"] = {
		"A mark someone else is already working belongs to them until they walk away. Cutting in isn't clever; it's how two people end up caught instead of one.",
		"If another pair of hands got there first, the mark is theirs. Elbowing in is the fastest way to share a cell.",
	},
	["cls.rogue.muse.w29.code.003"] = {
		"A fence who doesn't haggle has already sold you to someone. Haggle back, and leave by a different door.",
		"When a fence takes the first price I name, I stop smiling and wonder who else is in the back room.",
	},
	["cls.rogue.muse.w29.code.004"] = {
		"Fences weigh the seller before the goods. A nervous hand gets a third of the worth; a bored one gets half.",
		"The goods matter less than the face across the counter. Look like you need the coin, and the coin shrinks.",
	},
	["cls.rogue.muse.w29.code.005"] = {
		"A good fence never asks where a thing came from. Only how many people are looking for it.",
		"Where it's from is none of the fence's business. Who wants it back is all of it.",
	},
	["cls.rogue.muse.w29.code.006"] = {
		"A rumor loses half its price every time it changes hands. Buy it from the first mouth or don't buy it at all.",
		"By the third telling, a secret is just gossip, and gossip comes free with the ale.",
		"Informants sell freshness, not truth. Truth you sort out yourself, later, at your own expense.",
	},
	["cls.rogue.muse.w29.code.007"] = {
		"A name is the only thing in the trade nobody can lift from me. I can only drop it myself, and once dropped it never comes up clean.",
		"Coin comes and goes. A clean name in the right ears is built slowly, over many jobs, and spent with one loose word.",
		"I can lose a fortune and earn it again. Lose my name in the right circles and nothing I earn will buy it back.",
	},
	["cls.rogue.muse.w29.code.008"] = {
		"I've been called many things in many places. The trick is answering to the right one without looking up too fast.",
		"Names are like coats. I keep a few, and I never wear the good one to work.",
	},
	["cls.rogue.muse.w29.code.009"] = {
		"The one who sells you out is never a stranger. It's always someone you paid well enough to have choices.",
		"Betrayal in this line of work rarely comes from enemies. Enemies don't know enough to be worth bribing.",
		"Every betrayal I've heard of in the trade had the same shape: the one closest, the price highest, and the excuse ready.",
	},
	["cls.rogue.muse.w29.code.010"] = {
		"Loyalty in the trade isn't love. It's a habit two people keep up because breaking it would cost them both.",
		"Call it loyalty if you like. Mostly it's two people who've worked out that the other one knows too much.",
		"What passes for loyalty among thieves is mostly a careful balance of what each one could tell.",
	},
	["cls.rogue.muse.w29.code.011"] = {
		"The hardest word in the trade is no, said so politely that the client hears neither a threat in it nor a price.",
		"Turning a job down is its own craft. Too blunt and they take offense; too soft and they think you're bargaining.",
		"No, thank you, and a smile, and nothing left hanging in the air that sounds like 'for more'.",
	},
	["cls.rogue.muse.w29.code.012"] = {
		"When the pay is too good, you're being paid for something nobody has mentioned yet.",
		"Generous clients frighten me. Nobody overpays for the easy part.",
	},
	["cls.rogue.muse.w29.code.013"] = {
		"'Just give him a little scare,' the client says, as if fear came in measured spoons. It never does, and the client never pays for the spill.",
		"A little scare is the job clients think costs nothing. Fear doesn't stay the size you ordered.",
	},
	["cls.rogue.muse.w29.code.014"] = {
		"Never take from someone with less than you. It's the rule the whole trade quotes and half of it keeps. I try to be in the right half.",
		"Plenty in the trade claim they never rob the poor. Some of them even mean it. I'd like to be counted among those.",
	},
	["cls.rogue.muse.w29.code.015"] = {
		"Rule worth keeping: never steal from the cook. Kitchens remember, and they decide what goes in your stew.",
		"Rob a lord if you must. Never a cook. A lord sends guards; a cook sends supper.",
	},
	["cls.rogue.muse.w29.code.016"] = {
		"They say whoever Ravenholdt sends never knocks and never bargains. I've no wish to learn whether they're right.",
		"Ravenholdt, the old hands whisper, keeps its own accounts of who broke their word. I'd rather not be a line in them.",
	},
	["cls.rogue.muse.w29.code.017"] = {
		"The Defias wear their red masks like a uniform. A gang that dresses alike has forgotten that the trade is about not being picked out.",
		"Matching red kerchiefs, the Defias Brotherhood. Very loyal, very brave, and very easy to describe to a magistrate.",
	},
	["cls.rogue.muse.w29.code.018"] = {
		"SI:7 serve the human crown, and so their code comes with a seal on it. I can't decide whether that makes it stronger or only more polite.",
		"The crown's own quiet hands, SI:7. The same craft as the rest of the trade, but with a pension and someone to answer to.",
	},
	["cls.rogue.muse.w29.code.019"] = {
		"In the Cleft of Shadow nobody asks what you did before you came down the steps. They ask what you can do now, and watch your hands while you answer.",
		"The trainers in the Cleft care little where a rogue learned to keep quiet. Only that the quiet holds.",
	},
	["cls.rogue.muse.w29.code.020"] = {
		"Some of the trade, they say, leave chalk marks by doorways for each other: a mean dog, a soft touch, a house to leave alone. I never trust a mark I didn't make.",
		"Scratches on a doorpost that mean nothing to a guard. If the stories are true, some of the trade still talk that way. I read them, and I check anyway.",
	},
	["cls.rogue.muse.w29.code.021"] = {
		"Never talk shop in front of a barkeep. Half of them sell to the guards, and the other half sell to whoever sells to the guards.",
		"A barkeep hears everything and owes nobody silence. Order, pay, and save the interesting talk for somewhere with no tap.",
	},
	["cls.rogue.muse.w29.code.022"] = {
		"A thief's oath weighs nothing. A handshake with a coin pressed between the palms weighs exactly that coin, which at least is a number.",
		"Swear all you like. I'll believe the silver in your hand before the words in your mouth.",
	},
	["cls.rogue.muse.w29.code.023"] = {
		"The thief who brags is the thief whose name gets sold first. Stories travel, and they all know the way to a guardhouse.",
		"Boast in a tavern and somebody will have found a buyer for it before you finish your cup.",
	},
	["cls.rogue.muse.w29.code.024"] = {
		"An honest thief isn't a joke. It's a very narrow ledge: keep every promise, open every lock, and never mix up which is which.",
		"I keep my word and I take what isn't mine. People find the pair odd. To me they've always fit.",
	},
	["cls.rogue.muse.w29.code.025"] = {
		"A guard's informer eats well and sleeps badly. Everyone in the trade can name one, and nobody stands near them.",
		"There's always someone selling names to the watch. You can tell by the empty space around them in a crowded room.",
	},
	["cls.rogue.muse.w29.code.026"] = {
		"The take is split on an open table with sleeves rolled up. Not because anyone is a cheat. Because everyone is.",
		"Count the shares in plain view, palms open. Suspicion is cheaper than a quarrel, and it keeps the friendship.",
	},
	["cls.rogue.muse.w29.code.027"] = {
		"Trust a partner's greed, not their heart. Greed you can measure; hearts change their minds without warning.",
		"I like a partner who wants money. Wanting money is honest and steady. It's the ones who want something else who worry me.",
		"Greed is the most reliable partner in the trade. It always wants the same thing and never pretends otherwise.",
	},
	["cls.rogue.muse.w29.code.028"] = {
		"If they catch you: you know nothing, you've met nobody, and your name is the first dull one that comes to mind.",
		"Caught? Then I'm someone passing through, with a poor memory and no friends at all. A part I rehearse more than I'd like.",
	},
	["cls.rogue.muse.w29.code.029"] = {
		"If a mark is kind to me before I've done a thing, I let them go. Not a rule of the trade. A rule of mine, and it costs me now and then.",
		"I skip the ones who share their bread without being asked. Bad business, probably. I sleep better, though.",
	},
	["cls.rogue.muse.w29.code.030"] = {
		"Secret knocks change often, and there's no humiliation in the trade quite like knocking the old one at the right door.",
		"Three short, one long, or was it two? Whoever stands behind the hatch enjoys that pause far more than I do.",
	},
	["cls.rogue.muse.w29.code.031"] = {
		"Keeping the code is easy while everyone else keeps it. The test comes the first time someone breaks it on you, and you have to decide whether you still do.",
		"Anyone can be honorable among the honorable. What matters is what's left of the rule after somebody has cheated you with it.",
	},
	["cls.rogue.muse.w29.code.032"] = {
		"The trade never forgives. It does, however, forget, for a reasonable fee.",
		"Nobody in the trade forgives a thing. Memory, though, can be bought by the week.",
	},
	["cls.rogue.muse.w29.code.033"] = {
		"The code has no judge and no court. Only a long memory, passed hand to hand, that sooner or later finds whoever broke it.",
		"There's nobody to appeal to in the trade. Just everybody else, remembering.",
	},
	["cls.rogue.muse.w29.code.034"] = {
		"When two of the trade end up in the same room, there's a single nod and then nothing, ever. It's the politest thing I know.",
		"One nod across a crowded room, then neither one looks again. Strangers would call it rude. In the trade it means 'good luck, and keep out of my way.'",
	},
	["cls.rogue.muse.w29.code.035"] = {
		"A calling card left behind is a signed confession with nicer lettering.",
		"Leave a token at the scene and you've done the guards' work for them. Vanity has caught more of the trade than any patrol.",
	},
	["cls.rogue.muse.w29.code.036"] = {
		"Every fence's back room smells the same: dust, lamp oil, and other people's keepsakes. I never stay in one longer than the haggling takes.",
		"Shelves of things somebody once loved, waiting for a buyer who won't. The back room of a fence is the saddest shop in the world.",
	},
	["cls.rogue.muse.w29.code.037"] = {
		"A fence pays a third. The other two parts are the price of nobody asking questions, and honestly, it's fair.",
		"One coin in three. That's the going rate for a buyer with a bad memory.",
	},
	["cls.rogue.muse.w29.code.038"] = {
		"Being vouched for is worth more than any coin. Someone has put their name next to mine, and if I slip, they fall with me.",
		"When someone in the trade calls me reliable to a stranger, they've lent me their own name. I mean to hand it back unspent.",
	},
	["cls.rogue.muse.w29.code.039"] = {
		"I'll vouch for nobody I haven't watched keep a promise that hurt them.",
		"Vouch for a stranger? Show me a promise they kept when breaking it would have paid better.",
	},
	["cls.rogue.muse.w29.code.040"] = {
		"There are jobs I won't take at any price. The list is short, and I keep it short on purpose, so that it stays true.",
		"Plenty in the trade have a line they say they'll never cross. Mine is drawn in ink, not chalk, and I've had to check it more than once.",
	},
	["cls.rogue.muse.w29.code.041"] = {
		"reads a scrap of paper twice, commits it to memory, then tears it into strips too small to mean anything.",
		"folds a little note into a tight square, then a smaller one, and tucks it somewhere no search would reach first.",
	},
	["cls.rogue.muse.w29.code.042"] = {
		"shakes {g:his|her} head slowly at nothing, as if rehearsing a polite refusal for someone not yet present.",
		"mouths a few words, stops, and tries them again more gently, like someone practicing how to say no.",
	},
	["cls.rogue.muse.w29.code.043"] = {
		"repeats a single name quietly, twice, the way one fixes something in memory before it can slip.",
		"says a name under the voice, once, and seems to file it somewhere careful.",
	},
	["cls.rogue.muse.w29.code.044"] = {
		"smiles faintly to {g:himself|herself}, the private, slightly crooked smile of someone remembering a bargain that went very well.",
		"lets out a short, quiet laugh at some recollection, then sobers and shakes {g:his|her} head, as though the joke had cost something.",
	},
	["cls.rogue.muse.w29.code.045"] = {
		"takes out a stub of charcoal and a scrap of paper, hovers over it a moment, then puts both away unwritten.",
		"writes a single word, looks at it, and rubs it out with a thumb until nothing is left but a gray smudge.",
	},
	["cls.rogue.muse.w29.code.046"] = {
		"scratches a short line on the ground with the toe of a boot, studies it for a long moment, and pointedly does not step across.",
		"taps a boot against the ground twice, like a merchant closing a deal, and seems to settle some private question.",
	},
	["cls.rogue.muse.w29.code.047"] = {
		"presses two fingers to {g:his|her} lips for a moment, like someone sealing a thing that will not be repeated.",
		"closes {g:his|her} mouth on whatever was coming, and the words visibly go back where they came from.",
	},
	["cls.rogue.muse.w29.code.048"] = {
		"goes very still for a moment at some passing thought, jaw tight, then lets it go with a small shrug.",
		"stops in the middle of nothing, mouth hardening, then shrugs off whatever name had crossed {g:his|her} mind.",
	},
	["cls.rogue.muse.w29.code.049"] = {
		"glances at {g:his|her} own hands as if checking that they still belong to {g:him|her} and not to whoever paid last.",
		"looks down at {g:his|her} open hands for a while, then closes them, apparently content with what they have and have not agreed to.",
	},
	["cls.rogue.muse.w29.code.050"] = {
		"tilts {g:his|her} head as if hearing a rumor from far off, weighs it, and plainly decides it isn't worth the copper.",
		"half-closes {g:his|her} eyes, sorting what is known from what is merely said, the way a merchant sorts good coin from bad.",
	},
	["cls.rogue.muse.w29.debt.001"] = {
		"A favor I owe is a door I've left unlocked in my own house. Sooner or later someone walks through it.",
		"Owing someone is the one lock I can't pick. It opens only from their side.",
		"Every debt I carry is a key to me that someone else holds.",
	},
	["cls.rogue.muse.w29.debt.002"] = {
		"I keep a list of who owes me what, and none of it is on paper. Paper can be stolen. I'd know; I've stolen plenty.",
		"No ledger, no notes. Every debt owed to me lives behind my eyes, where the only thief who can reach it is my own forgetting.",
	},
	["cls.rogue.muse.w29.debt.003"] = {
		"Coin is for strangers. Between people in the trade, the real money is favors, and the exchange rate changes without notice.",
		"Anyone can pay in silver. Pay me in a favor and I'll know you mean to stay in touch.",
	},
	["cls.rogue.muse.w29.debt.004"] = {
		"Pay a debt early in the trade and your creditor starts wondering what you know that they don't.",
		"Nothing worries a lender like being paid ahead of time. It smells of someone tidying up before they disappear.",
	},
	["cls.rogue.muse.w29.debt.005"] = {
		"Never let someone dangerous owe you too much. Some people settle a large debt by settling the creditor.",
		"A small debt makes a friend. A large one, owed by the wrong person, makes a target, and the target is you.",
	},
	["cls.rogue.muse.w29.debt.006"] = {
		"Terms are spoken, never written. The only signed contract in this trade is a confession.",
		"Put it in writing? Lovely. Shall I hand the guards a map while I'm at it?",
	},
	["cls.rogue.muse.w29.debt.007"] = {
		"Client words, translated: 'discreet' means they'll swear they never met you; 'urgent' means someone else already failed; 'simple' means nobody has tried.",
		"When a client says 'easy', I add a third to the price. When they say 'quick', I add half. When they say 'trust me', I leave.",
		"'Nothing dangerous,' says the client, and somewhere in my head the price goes up like a bell.",
	},
	["cls.rogue.muse.w29.debt.008"] = {
		"Half before, half after. Clients who balk at the first half always balk harder at the second.",
		"Half in advance, or no job. The ones who argue are the ones who were never going to pay the rest.",
	},
	["cls.rogue.muse.w29.debt.009"] = {
		"A job's price has three parts: the risk, the distance, and the size of the lie the client is telling. The last is usually the largest.",
		"I price a job by what it'll cost me, plus what the client hasn't mentioned, plus a little for the face they made when I asked.",
		"Every price I name is really a question: how badly do you want this, and how much are you hiding?",
	},
	["cls.rogue.muse.w29.debt.010"] = {
		"Discretion costs extra. Cruelty has no price on my list at all, and clients who want it can find another list.",
		"I'll charge for silence, for speed, for danger. There's one thing I won't put a number on, and those who ask for it get no number at all.",
	},
	["cls.rogue.muse.w29.debt.011"] = {
		"Haggle over the price of a quiet job and you'll get a loud one. Quiet is the expensive part.",
		"Cheap work makes noise. You're paying for the silence, not the deed.",
	},
	["cls.rogue.muse.w29.debt.012"] = {
		"The small debts I pay fastest: a stable hand who looked away, a cook who saved a bowl. Big debts get remembered by everyone. Small ones only by me.",
		"Big creditors chase you. Small ones just stop smiling. I'd rather keep the smiles.",
	},
	["cls.rogue.muse.w29.debt.013"] = {
		"An innkeeper who asks no questions gets a tip that asks none either.",
		"Tip the ones who don't ask. Silence should always come out ahead of curiosity.",
	},
	["cls.rogue.muse.w29.debt.014"] = {
		"The worst debt is the one with no price: someone did me a kindness and asked for nothing. I can't settle it, and I can't put it down.",
		"Give me a debt in coin any day. A kindness with nothing asked in return sits in my pack like a stone I'm not allowed to drop.",
		"Owe someone coin and you can pay. Owe them a kindness and you're theirs, a little, for good.",
	},
	["cls.rogue.muse.w29.debt.015"] = {
		"Owe the wrong person and you stop being your own. You become a tool they keep in a drawer until the day they need it.",
		"Every unpaid favor is a handle someone can pick me up by.",
	},
	["cls.rogue.muse.w29.debt.016"] = {
		"You only get to call a big favor in once. Spend it on something small and you'll be paying full price when it matters.",
		"A favor saved is worth more than a favor spent. I sit on mine the way some people sit on gold.",
	},
	["cls.rogue.muse.w29.debt.017"] = {
		"Favors earn interest, same as coin. The rate is set by the creditor's mood, which is why I bring them sweets.",
		"A debt of honor grows like any other. Faster, sometimes, if the lender has had a bad week.",
	},
	["cls.rogue.muse.w29.debt.018"] = {
		"A client who dies owing me leaves a question no magistrate will answer: does the debt go into the grave, or to the heirs? I've never found a polite way to ask the widow.",
		"Death settles a great many debts. Sadly, never the ones owed to me.",
	},
	["cls.rogue.muse.w29.debt.019"] = {
		"Owing nobody and owed by nobody: the lightest feeling I know. It never lasts long, and I never quite know what to do with it.",
		"Clean books, nothing due either way. It feels like a pack emptied of everything heavy, and strangely like belonging to no one at all.",
	},
	["cls.rogue.muse.w29.debt.020"] = {
		"Forgiving a debt is the cruelest thing I can do to some people. They spend the rest of their days wondering what I'll want instead.",
		"Wave away what someone owes you and watch their face. Gratitude for a moment, then a long, uneasy look at the door.",
	},
	["cls.rogue.muse.w29.debt.021"] = {
		"Collecting debts teaches you that there are only six excuses in the world, and everyone thinks theirs is new.",
		"The cart lost a wheel, the cousin fell ill, the money's on its way. I've heard them all, often from the same mouth.",
	},
	["cls.rogue.muse.w29.debt.022"] = {
		"A client who pays in jewels is paying in trouble. Somebody owned those, and somebody is looking.",
		"Coin forgets where it's been. Rings and brooches remember everything, and they talk to the first fence who squints at them.",
	},
	["cls.rogue.muse.w29.debt.023"] = {
		"Some clients pay in information instead of coin. It's lighter to carry, but it goes off faster than milk.",
		"Paid in a secret. Fine. Now I've something to sell before it spoils, and someone who'd prefer I didn't.",
	},
	["cls.rogue.muse.w29.debt.024"] = {
		"Fences like to tell of an old custom: a coin cut in two, one half given with a favor, the other shown when it's called in. A pretty story. I've never seen it done, and I'd keep my half anyway.",
		"Half a coin as a promise, so the old hands say: match the halves and the debt is due. Charming, until someone you've never met turns up holding the other half.",
	},
	["cls.rogue.muse.w29.debt.025"] = {
		"'And no one gets hurt,' the client adds, as if it were a detail. It's the most expensive clause there is, and nobody ever offers to pay for it.",
		"Clients love to tack on 'nobody hurt' at the end, free of charge. Keeping it costs me more than the rest of the job together.",
	},
	["cls.rogue.muse.w29.debt.026"] = {
		"Never accept 'and anything else you find' as part of the fee. Whatever else you find is always the thing that gets you hanged.",
		"'Keep whatever else you find,' they say. Kind of them. It's usually the piece with a family crest on it.",
	},
	["cls.rogue.muse.w29.debt.027"] = {
		"I used to think everyone has a price. Now I think everyone has a price and a list of things they'd do for it, and the list is the part that changes.",
		"What I'd do for enough coin is a list I look over now and then, the way one looks at a wound. It's always a relief to find it no longer.",
	},
	["cls.rogue.muse.w29.debt.028"] = {
		"Pay an informant after, never before, and always a little more than agreed. The extra is what brings them to my door instead of somebody else's.",
		"A copper over the price buys an informant's memory of my face. It's the cheapest loyalty there is.",
	},
	["cls.rogue.muse.w29.debt.029"] = {
		"The trade has a price for nearly everything. For a life pulled out of trouble it has none, which is why those debts never get settled, only carried.",
		"Somebody hauls you out of a bad spot, and from then on there's a door in you that's theirs. Nothing on the trade's price list covers it.",
	},
	["cls.rogue.muse.w29.debt.030"] = {
		"A guard who owes me a little is worth ten who owe me nothing. Not for what he'll do. For what he'll suddenly fail to notice.",
		"Lend a guard a few silver and forget to ask for it back. You'll find he's grown short-sighted in the most convenient direction.",
	},
	["cls.rogue.muse.w29.debt.031"] = {
		"Most of the leashes in the trade are made of dice. Owe a gambling house and you'll do work you swore you'd never touch.",
		"I don't play dice with anyone in the trade. Losing coin is fine. Losing it to someone who'd rather be paid in favors isn't.",
	},
	["cls.rogue.muse.w29.debt.032"] = {
		"Every job has a moment where I walk away and keep the advance. I decide where that moment is before I start, because afterward I'd only argue.",
		"Before any job I pick the point past which I'll quit, money or no money. Deciding it later means deciding it with greed in the room.",
	},
	["cls.rogue.muse.w29.debt.033"] = {
		"Nobles pay in promises and look hurt when you ask for coin. Take the coin. Promises don't fit in a pouch.",
		"A lord's word is good, they say. A lord's silver is better, and it needs no herald standing beside it.",
	},
	["cls.rogue.muse.w29.debt.034"] = {
		"There are no refunds in the trade. A job that goes wrong is paid back in favors, slowly, with interest and a long face.",
		"A botched job can't be undone, only owed. I'd rather lose the coin than spend a season working off an apology.",
	},
	["cls.rogue.muse.w29.debt.035"] = {
		"A client who pays late is testing whether I'll come asking. I always come asking, politely, at an hour they weren't expecting.",
		"Late money is a question. The answer has to be prompt, polite, and standing at their door.",
	},
	["cls.rogue.muse.w29.debt.036"] = {
		"Some debts are paid in silence: I keep a secret for someone, and every day I don't tell it is a coin into their hand.",
		"There are things I know and will never sell. That isn't virtue. It's a debt, paid in installments of keeping my mouth shut.",
	},
	["cls.rogue.muse.w29.debt.037"] = {
		"divides a small heap of coins into equal stacks, then counts each stack a second time, aloud, for an audience of nobody.",
		"sorts a few coins into two neat piles, frowns, and moves a single copper from one to the other.",
	},
	["cls.rogue.muse.w29.debt.038"] = {
		"runs a thumbnail along a row of tiny notches on the inside of a belt, as though reading a list of names only {g:he|she} knows.",
		"touches a small nick in a strap, then another, lips shaping words without sound, like someone going over old accounts.",
	},
	["cls.rogue.muse.w29.debt.039"] = {
		"murmurs a short list of names and sums to no one in particular, nodding at each one as if crossing it off.",
		"nods slightly at nothing, as if a debtor had just made a promise worth hearing.",
	},
	["cls.rogue.muse.w29.debt.040"] = {
		"turns a single coin over and over between finger and thumb, studying both faces as if one of them owed {g:him|her} something.",
		"tucks a small worn coin into an inner pocket apart from the rest, and pats the spot once, as one does with a promise.",
	},
	["cls.rogue.muse.w29.debt.041"] = {
		"bites a coin lightly at the edge, inspects the mark, and seems to conclude that someone, at least, was honest.",
		"rings a silver piece against a fingernail and listens to the note with a moneylender's patience.",
	},
	["cls.rogue.muse.w29.debt.042"] = {
		"sets one coin apart from the others with a fingertip, as if it came from somewhere it ought not to be mixed with the rest.",
		"keeps two pouches, and drops a coin into the smaller one with a care the larger never gets.",
	},
	["cls.rogue.muse.w29.debt.043"] = {
		"weighs a little pouch on an open palm, names a sum to no one, then counts it out and nods: the guess was right.",
		"hefts a small bag of something, frowns, hefts it again, and looks inside with the air of someone who suspects short change.",
	},
	["cls.rogue.muse.w29.debt.044"] = {
		"ties a small knot in a length of cord kept for no visible purpose, then runs a thumb along all the knots already there.",
		"adds one more knot to a frayed string full of them and puts the string away without explanation.",
	},
	["cls.rogue.muse.w29.debt.045"] = {
		"sets aside a careful stack of coins, then another, with the absorbed face of someone working out what a job should cost.",
		"taps a coin against {g:his|her} teeth, eyes far away, plainly putting a price on something that has not happened yet.",
	},
	["cls.rogue.muse.w29.debt.046"] = {
		"slips a coin under the edge of something nearby, the way one leaves a quiet payment for a favor nobody saw.",
		"sets one copper apart from the rest, marked in some private way as already spent.",
	},
	["cls.rogue.muse.w29.debt.047"] = {
		"counts off terms on three fingers, then folds a fourth down with a firm little nod.",
		"lifts one finger, then two, then hesitates over a third, haggling with an invisible client.",
	},
	["cls.rogue.muse.w29.debt.048"] = {
		"smooths a crumpled scrap of paper flat on one knee, reads the few words on it, and nods, as if a promise had been kept after all.",
		"unfolds a creased note, frowns at a figure on it, and folds it again along the same tired lines.",
	},
	["cls.rogue.muse.w29.dwarf.001"] = {
		"Dwarves have a nose for buried gold; trainers swear it's in the blood. For a rogue it's a mixed blessing. I can tell which hall hides a hoard, and I can never quite stop looking.",
		"Put a dwarf in a strange room and some old instinct starts counting the treasure. In my trade, that instinct pays the rent.",
		"Gold hums for a dwarf. Not aloud, but somewhere behind the eyes. A dwarven thief simply follows the hum.",
	},
	["cls.rogue.muse.w29.dwarf.002"] = {
		"The Explorers' League digs up lost vaults and calls it scholarship. I open sealed rooms too, and nobody gives me a medal or a museum.",
		"An explorer and a tomb robber use the same rope, the same lamp and the same crowbar. The difference is who signs the report.",
		"The Explorers' League keeps a whole hall of what dwarves have dug up. I've walked through it twice, counting the cases. Purely professional interest.",
	},
	["cls.rogue.muse.w29.dwarf.003"] = {
		"hitches the leather jerkin down over a broad dwarven chest and grumbles at the seams, which were plainly cut for somebody narrower.",
		"lets out a buckle on the leathers by one hole, pats the stomach underneath with dwarven dignity, and declares the matter closed.",
	},
	["cls.rogue.muse.w29.dwarf.004"] = {
		"The Dark Iron have their own sneaks, the scouts of the Searing Gorge say. Facing one would be like picking a lock of my own making.",
		"A Dark Iron spy would know all the same tricks: the soft dwarven tread on stone, the ear for a loose rock. That's the worry of it. You can't surprise someone built like yourself.",
	},
	["cls.rogue.muse.w29.dwarf.005"] = {
		"Aye, a quiet dwarf. Rarer than a dry tavern, and twice as dangerous.",
		"A dwarf who doesn't stomp? Don't tell anyone. They'll want to study me.",
		"Soft boots on a dwarf. Ironforge still hasn't got over the shock.",
	},
	["cls.rogue.muse.w29.dwarf.006"] = {
		"Dun Morogh miners lay a palm on the rock to feel who's coming down the tunnel. I picked up the habit. Walls tell tales to anyone who touches them politely.",
		"Stone is a gossip. Rest a hand on it and it tells you about every boot heel on the far side.",
		"Dwarves trust the rock to warn them before it falls. I trust it to warn me who's coming.",
	},
	["cls.rogue.muse.w29.dwarf.007"] = {
		"Ale loosens dwarven tongues faster than any coin. The trick is matching a dwarf mug for mug and still remembering what was said. I've never fully managed it.",
		"A thirsty dwarf talks. A sober one listens. Being both at once, at the same table, is the hardest trick I know.",
	},
	["cls.rogue.muse.w29.dwarf.008"] = {
		"tucks a thick dwarven braid down inside the collar where it can't snag on anything, then pats it flat like a secret kept.",
		"twists a braid tight and ties it off with a dark cord in place of the usual bright bead or clasp, so that nothing is left to glint.",
	},
	["cls.rogue.muse.w29.dwarf.009"] = {
		"King Magni would rather have honest dwarves, they say in the Hall of Explorers. He'd rather have them alive, too, and that's where folk like me come in: finding things out before they find him.",
		"Every throne has its quiet servants. Magni Bronzebeard's is no different, though I'll wager he'd laugh to hear a dwarf say so aloud.",
	},
	["cls.rogue.muse.w29.dwarf.010"] = {
		"There's a stony stubbornness in dwarven flesh. When I call on it, poison and bleeding slide off for a while, and I feel like a wall somebody forgot to put a door in.",
		"Dwarven skin can turn hard as granite when it's needed. Rogues of other peoples envy that more than they'll ever admit.",
	},
	["cls.rogue.muse.w29.dwarf.011"] = {
		"Treasure's not stolen if it's been lost long enough. That's just archaeology.",
		"Lost for a thousand years, found by me. Sounds like a rescue to my ears.",
		"Finders keepers is old dwarven law. Older than the Explorers' League, anyway.",
	},
	["cls.rogue.muse.w29.dwarf.012"] = {
		"Since Gnomeregan fell, Ironforge has gnomes in every corner, and gnomes notice everything. A dwarf in my trade has had to learn quiet around folk who spot a loose screw at forty paces.",
		"Tinker Town hums and clanks without a pause. Best cover in Ironforge, if you don't mind a little soot.",
	},
	["cls.rogue.muse.w29.dwarf.013"] = {
		"Most dwarves would sooner open an argument with a gun at fifty paces. My way is closer and quieter, and whenever someone in Ironforge hears that, they look at me as if I'd refused a free drink.",
		"A dwarven gun says hello to the whole valley. I prefer greetings that stay between two people.",
	},
	["cls.rogue.muse.w29.dwarf.014"] = {
		"Dwarven masons leave a hairline gap around every secret panel, and a dwarven thief learns to feel for it with a thumb. I can't pass a fine wall without testing it.",
		"No dwarf builds a vault without a second way in, the masons' apprentices say. Finding it is my kind of homework.",
	},
	["cls.rogue.muse.w29.dwarf.015"] = {
		"Dwarves are built to plant their feet, not to lift them. Teaching my boots to land gently took longer than any trick I ever learned with a lock.",
		"Every dwarf walks as if the ground owed money. Unlearning that walk was the first job the trade gave me.",
		"A dwarf on tiptoe is a sight the trainers in the Forlorn Cavern never tire of laughing at. I've given them plenty to laugh at.",
	},
	["cls.rogue.muse.w29.dwarf.016"] = {
		"holds a small gem up and turns it slowly, judging cut and clarity with the narrowed eye of a dwarf who has priced a great many stones, rightly or otherwise.",
		"breathes on a little gem, polishes it on a sleeve and raises it to the eye, muttering a dwarven jeweler's figure.",
	},
	["cls.rogue.muse.w29.dwarf.017"] = {
		"Uldaman's traps were set by hands older than any dwarf, the diggers say. A rogue can't help admiring a trap that still works after all that time.",
		"Titan doors in Uldaman, they say, still shut on anyone foolish enough to rush them. I'd love to meet whoever designed them. Briefly, from a safe distance.",
	},
	["cls.rogue.muse.w29.dwarf.018"] = {
		"Dwarven history is a long list of doors closed behind people: halls abandoned, vaults sealed, tunnels brought down on purpose. A dwarven rogue opens doors. Some days I wonder if that's a kind of rebellion.",
		"Dwarves seal what they can't defend and swear they'll be back for it someday. I'm the sort who goes back early.",
	},
	["cls.rogue.muse.w29.dwarf.019"] = {
		"Gold's heavier than it looks. Ask any dwarf who's had to run with full pockets.",
		"Never trust a dwarf who says gold doesn't matter. Never trust me either, mind.",
	},
	["cls.rogue.muse.w29.dwarf.020"] = {
		"spreads thick dwarven fingers wide, then works them through a slow, careful drill, proof that hands built for a hammer can learn to be delicate.",
		"clenches and opens a broad fist with great deliberation, as though talking a miner's hand into doing a jeweler's job.",
	},
	["cls.rogue.muse.w29.dwarf.021"] = {
		"Dwarven locks are honest work: heavy, stubborn, no tricks. Gnomish ones laugh at you. Given the choice, I'll take the dwarven lock every time.",
		"A Bronzebeard lock fights like its makers: straight on, no surprises, very stubborn. I respect it the way I'd respect a tough old guard.",
	},
	["cls.rogue.muse.w29.dwarf.022"] = {
		"A dwarf's word is supposed to be stone. Mine is closer to clay: it holds its shape, as long as nobody leans on it.",
		"Ironforge prizes a word given and kept. I give mine sparingly, which is the closest a rogue gets to keeping it.",
	},
	["cls.rogue.muse.w29.dwarf.023"] = {
		"pauses to sniff, short and sharp, the way dwarven miners test a tunnel for firedamp, and seems content with whatever the nose reports.",
		"wrinkles a broad nose at something, sniffs twice, and relaxes: whatever it was, a dwarven nose has ruled it harmless.",
	},
	["cls.rogue.muse.w29.forsaken.001"] = {
		"Before the plague, Lordaeron had its cutpurses and burglars like any kingdom. Some of them are Forsaken now, and the old habits got up out of the grave with them.",
		"Thieves, soldiers, bakers, clerks: the Forsaken were all of it once. Whatever I was, my hands seem to have done something nimble for a living.",
	},
	["cls.rogue.muse.w29.forsaken.002"] = {
		"No breath to hold, no heart to quiet. The living spend years learning a stillness I got for free the day I died.",
		"A living rogue fights their own lungs to keep still. I have nothing in my chest that wants anything. It is, I admit, unfair.",
		"Stillness costs the living effort. For me it's the resting state. Fidgeting is what I have to work at.",
	},
	["cls.rogue.muse.w29.forsaken.003"] = {
		"Among the fallen, I can lie down and simply become one more. No rising chest, no flicker of the eyelids. It's the one disguise nobody has ever seen through.",
		"Anywhere there are bodies, a Forsaken can hide in plain sight. You only have to stop moving, and the dead are very good at that.",
	},
	["cls.rogue.muse.w29.forsaken.004"] = {
		"My own vials are crude next to what the Royal Apothecary Society brews below Undercity. Crude is enough for an edge. Their work aims at something much larger.",
		"Every Forsaken rogue who buys a poison in Undercity is buying a little of the Apothecaries' craft. I try not to wonder what they tested it on first.",
	},
	["cls.rogue.muse.w29.forsaken.005"] = {
		"The Apothecaries keep their real work behind locked doors, and rumor in the Rogues' Quarter says it's a plague to answer the one that killed us. I don't ask. Knowing would make me a target.",
		"Nobody in Undercity's Rogues' Quarter asks the Apothecaries what they're brewing. Those who did, the rumor goes, became part of the answer.",
	},
	["cls.rogue.muse.w29.forsaken.006"] = {
		"The living back away from me in any crowd. Wonderful for space, terrible for blending in. A Forsaken rogue learns to hide behind gloves, a hood and very good posture.",
		"No crowd in the world swallows a walking corpse. So I don't count on crowds; I count on corners and on people's wish not to look at me too closely.",
		"Here's a Forsaken advantage nobody mentions: the living don't want to look at us. Half my disguise is their own disgust.",
	},
	["cls.rogue.muse.w29.forsaken.007"] = {
		"When I'm perfectly still, the only sound I make is a joint settling. I've learned which ones, and I put my weight where they keep quiet.",
		"Dead knees click. Not loudly, but enough. I know every noisy hinge in this body the way a burglar knows a house.",
	},
	["cls.rogue.muse.w29.forsaken.008"] = {
		"presses a thumb against a stiff knee until it gives with a small dry pop, then flexes it twice, as if bargaining for a little quiet from it.",
		"works a stiff ankle in slow circles until the joint stops ticking, the patient upkeep of a body that no longer mends itself.",
	},
	["cls.rogue.muse.w29.forsaken.009"] = {
		"Once these feet walked where the Lich King pointed them. Now every careful step is mine to choose, and I choose them with great care.",
		"A puppet has no need to be quiet; it simply goes where it's sent. Every silent step I take now is a small proof that nobody is pulling the strings.",
		"Sent, marched, pointed: that was the Lich King's way with the dead. I go nowhere I haven't chosen, and I go there softly.",
	},
	["cls.rogue.muse.w29.forsaken.010"] = {
		"Lady Sylvanas was a ranger before she was a queen, and a ranger knows the worth of the scout who comes back with news. The Dark Lady's people make good use of my kind.",
		"The Banshee Queen led rangers once, in the elven forests. She knows what quiet feet are worth, and in Undercity that makes the trade respectable.",
	},
	["cls.rogue.muse.w29.forsaken.011"] = {
		"The deathstalkers serve the Dark Lady as her eyes in Silverpine and beyond, they say. I'm not one of them. I watch how they work anyway, and take notes.",
		"Everyone in Undercity knows the deathstalkers: Sylvanas's own scouts and knives. They're others, not me. But their way of standing still is worth a long look.",
	},
	["cls.rogue.muse.w29.forsaken.012"] = {
		"Guards I can fool. Dogs are another matter. To a hound, a Forsaken smells like a dinner that walked off. I avoid kennels as a rule.",
		"Every dog in the world seems to know what I am from a field away. There's no oil or salve that hides the smell of the grave from a nose like that.",
		"I can slip past a sentry with ease. A farm dog, never. They smell the grave on me and say so to the whole valley.",
	},
	["cls.rogue.muse.w29.forsaken.013"] = {
		"Undercity was built in the crypts and sewers under Lordaeron's capital. Some of the Forsaken knew those tunnels when they were alive. The rest learned them dead.",
		"Under the ruined capital lie the halls my people made home. A rogue of the Forsaken knows the way down better than the way up, which suits the trade.",
		"Lordaeron's sewers were someone else's problem before the plague. Now they're the Forsaken's front hall, and every rogue of Undercity learns them stone by stone.",
	},
	["cls.rogue.muse.w29.forsaken.014"] = {
		"Dead men tell no tales, they say. I tell plenty. I just never tell them to you.",
		"Been in the grave once, and kept its silence. Clients pay extra for both.",
	},
	["cls.rogue.muse.w29.forsaken.015"] = {
		"No hunger on a long wait. No cramp, no thirst, no itch I can't ignore. If the dead were paid by the hour, we'd all be rich.",
		"A living rogue's long watch ends when the stomach says so. Mine ends when the job does.",
	},
	["cls.rogue.muse.w29.forsaken.016"] = {
		"Cold fingers make poor company and very good pickpockets. Nobody feels a touch that carries no warmth.",
		"A living hand leaves warmth behind on whatever it brushes. Mine leaves nothing. Pockets never notice the dead.",
	},
	["cls.rogue.muse.w29.forsaken.017"] = {
		"The Forsaken can stay underwater far longer than the living, and a rogue of my people uses it. A river is a corridor nobody thinks to watch.",
		"Living things surface for air. I take my time down there. A lake bottom is a fine place to wait while the searchers lose interest.",
	},
	["cls.rogue.muse.w29.forsaken.018"] = {
		"The Scarlet Crusade keeps watchers on the roads out of Tirisfal, hunting for Forsaken. I've grown fond of being the thing they missed.",
		"Scarlet patrols burn any Forsaken they catch. That makes the craft of not being caught less a hobby than a way of keeping my bones unburnt.",
	},
	["cls.rogue.muse.w29.forsaken.019"] = {
		"lowers {g:his|her} gaze to the ground, hiding the faint glow of {g:his|her} eyes beneath the brow, a habit of the Forsaken who would rather not be noticed.",
		"keeps {g:his|her} eyes half lidded, the pale glow in them narrowed to two slivers, as if even that small light were too much to be seen carrying.",
	},
	["cls.rogue.muse.w29.forsaken.020"] = {
		"The living fear me before I've done anything at all. In a strange way it frees me. I can't disappoint someone who already expects the worst.",
		"A Forsaken rogue begins every meeting with the living already suspected. There's a relief in it: no reputation to protect, only one to live down.",
		"Children of the living run from me. Their parents only wish they could. Being feared has its uses in this trade, though it was never my plan.",
	},
	["cls.rogue.muse.w29.forsaken.021"] = {
		"Pulse? Gone. Breath? Gone. Patience? Oh, plenty of that left.",
		"No heartbeat to give me away. Just the jokes.",
	},
	["cls.rogue.muse.w29.forsaken.022"] = {
		"Some of the Forsaken have bare bone at the jaw or the wrist. A rogue of my people learns to wrap it, not from shame, but because bone catches light the way skin never did.",
		"Bare bone is pale, and pale is the worst color in this trade. A Forsaken rogue binds it in dark cloth, pride or no pride.",
	},
	["cls.rogue.muse.w29.forsaken.023"] = {
		"wraps a fresh strip of cloth around one bony wrist, tight and neat, so that nothing pale shows between glove and sleeve.",
		"tucks a stray scrap of cloth back over a pale bit of wrist between glove and sleeve, smoothing it flat with care.",
	},
	["cls.rogue.muse.w29.forsaken.024"] = {
		"Orc guards reach for their weapons when a Forsaken comes up on them too softly. I've taken to scuffing a boot on the way, out of courtesy to my allies.",
		"Allies or not, the Horde's sentries can't always tell me from the Scourge at a glance. Quiet feet don't help. Among friends, I make a small noise on purpose.",
	},
	["cls.rogue.muse.w29.forsaken.025"] = {
		"The old life comes back in scraps, never the faces, only the trivia. Where a Lordaeron householder hid the good silver. How a shutter latch lifts from outside.",
		"Names from before are gone. What stayed is that Lordaeron townsfolk kept their savings under the third stair. Death has a peculiar sense of priorities.",
	},
	["cls.rogue.muse.w29.forsaken.026"] = {
		"Every Scourge patrol in the Plaguelands walks the way I once did: without thought, without care, without a single quiet step. I find them easy to avoid and hard to forgive.",
		"The mindless dead never learned to be careful. They had no reason; nothing of theirs was ever theirs to lose. Being careful is how I remind myself I'm free.",
	},
	["cls.rogue.muse.w29.forsaken.027"] = {
		"goes without blinking for an uncomfortably long time, then blinks twice, deliberately, as if remembering that the living expect it.",
		"holds a perfectly unblinking stare at nothing, then adds a slow blink as an afterthought, a courtesy to any living watcher.",
	},
	["cls.rogue.muse.w29.forsaken.028"] = {
		"A Forsaken with a poisoned edge confirms every fear the living have of us. I coat the steel anyway. Their fear was never mine to solve.",
		"Undead and poisoner: the living would call that a matched set. I'd rather they called it careful work, but I've stopped waiting for them to.",
	},
	["cls.rogue.muse.w29.forsaken.029"] = {
		"Quiet as the grave? I'm quieter. The grave had me in it, and I was rattling.",
		"Stiff joints, steady hands. Death took the one and spared the other.",
	},
	["cls.rogue.muse.w29.forsaken.030"] = {
		"A demon stands at the Banshee Queen's side in the Royal Quarter. Everyone sees him; nobody trusts him. I think every Forsaken rogue keeps one idle eye on that dreadlord, just in case.",
		"The dreadlord who serves Sylvanas serves her, they say, out of fear. Any rogue of Undercity knows how long fear's loyalty lasts, and watches him accordingly.",
	},
	["cls.rogue.muse.w29.forsaken.031"] = {
		"rests against whatever is nearest and lets the time pile up, untroubled, with the effortless patience of a body that has nothing left to be impatient with.",
		"sinks into a stillness without effort, the dead flesh asking for nothing, as if waiting were simply what it was made for now.",
	},
	["cls.rogue.muse.w29.gaze.001"] = {
		"People tell the truth with their shoulders long before their mouths catch up. A lie sits up very straight.",
		"Shoulders are honest. Anyone can smile through anything, but a lie makes a person stand as if a tailor were measuring them.",
	},
	["cls.rogue.muse.w29.gaze.002"] = {
		"A true story has holes in it, because people forget the boring parts. When every minute is accounted for, someone rehearsed.",
		"Honest memories come out lumpy and out of order. The smooth, complete ones were made for me to hear.",
	},
	["cls.rogue.muse.w29.gaze.003"] = {
		"Anyone who starts with 'honestly' has just told me which part to doubt.",
		"'To be perfectly frank,' they say. Lovely. Now I know where the lie begins.",
	},
	["cls.rogue.muse.w29.gaze.004"] = {
		"When someone repeats my question back to me, I count three in my head. That's how long they're buying.",
		"A question handed straight back is a little loan of time. I let them have it, and I watch what they spend it on.",
	},
	["cls.rogue.muse.w29.gaze.005"] = {
		"Liars often look right at me while they lie. It's the honest ones who glance away, embarrassed at being asked at all.",
		"People think a liar can't hold your gaze. A practiced one holds it beautifully. The truthful are the ones who fidget.",
	},
	["cls.rogue.muse.w29.gaze.006"] = {
		"Rooms keep their arguments after the people leave. You can read them in the angle of the chairs.",
		"A cup left half full, a stool kicked back, a door not quite shut. A room tells me how it felt before anyone speaks.",
	},
	["cls.rogue.muse.w29.gaze.007"] = {
		"The loudest table is never the dangerous one. Danger orders water and pays in exact coin.",
		"Noise is just noise. The one I keep an eye on is the drinker who sips, tips nothing, and never needs change.",
	},
	["cls.rogue.muse.w29.gaze.008"] = {
		"Children and dogs see through me at once. I've stopped taking it personally.",
		"Every disguise I own falls apart in front of a small child, who stares, and points, and is entirely right.",
		"Grown folk believe my faces. Children just squint at me as if I were wearing a very bad hat.",
	},
	["cls.rogue.muse.w29.gaze.009"] = {
		"A sealed letter left on a table is the hardest thing in the world not to read. I've managed it. Now and then.",
		"Wax seals are a kind of dare. Most of the time I walk away from them, and the walking is the hard part.",
	},
	["cls.rogue.muse.w29.gaze.010"] = {
		"Curiosity has gotten me into more trouble than greed ever did. Greed, at least, knows when it's been paid.",
		"Greed stops when the pockets are full. Curiosity never has pockets, which is why it keeps me up so late.",
	},
	["cls.rogue.muse.w29.gaze.011"] = {
		"The best lie I know is the truth, told at the wrong moment to the wrong person, with a perfectly straight face.",
		"No need to invent anything. Pick the right true thing, say it where it misleads, and let the listener do the rest.",
	},
	["cls.rogue.muse.w29.gaze.012"] = {
		"Every lie needs looking after. Tell too many and you spend your days feeding them, like a stable full of horses.",
		"Lies are livestock. One is easy to keep; a dozen need mucking out, and they bite when you forget their names.",
	},
	["cls.rogue.muse.w29.gaze.013"] = {
		"I trust people in small amounts, like coins I can afford to lose.",
		"Trust goes out of my hands the way change does: counted, a little at a time, never the big coins first.",
	},
	["cls.rogue.muse.w29.gaze.014"] = {
		"The few people I trust are the ones who had a fair chance to betray me and simply didn't bother.",
		"I don't trust promises. I trust the people who could have sold me out and found they had better things to do.",
	},
	["cls.rogue.muse.w29.gaze.015"] = {
		"Being trusted makes me nervous. Someone is going to be disappointed, and I'd like to know in advance who.",
		"When someone trusts me without being asked, I start looking for the catch. Usually the catch is me.",
	},
	["cls.rogue.muse.w29.gaze.016"] = {
		"Now and then I catch one of my own tells: a tapping thumb, a smile that arrives too early. It's humbling to be caught by yourself.",
		"I study everyone's little giveaways, so it stings to notice mine. I scratch my ear when I'm bluffing. Not anymore, I hope.",
	},
	["cls.rogue.muse.w29.gaze.017"] = {
		"Flattery is the easiest lie to spot. It's just very hard to stop enjoying.",
		"Oh, I know when I'm being flattered. Keep going anyway.",
	},
	["cls.rogue.muse.w29.gaze.018"] = {
		"People rarely lie about the big things. They lie about how much they drank, what they paid, and whether they were frightened.",
		"The small lies are the true portrait. Ask anyone what a thing cost them and watch the number shrink.",
	},
	["cls.rogue.muse.w29.gaze.019"] = {
		"Kind people are the hardest to read. There's nothing underneath to find, and I keep digging anyway.",
		"I search good people for the trick the way I'd search a chest for a false bottom. It shames me a little that there's none.",
	},
	["cls.rogue.muse.w29.gaze.020"] = {
		"Everyone wants to be noticed by someone. Give a person that, even falsely, and they'll tell you nearly anything.",
		"The quickest key to a stranger is attention. It's a cruel thing to know, and I use it more than I'd like.",
	},
	["cls.rogue.muse.w29.gaze.021"] = {
		"Fear and greed are the easiest things to read in a face. Love is harder. I've mistaken it for both.",
		"I can spot a frightened person at twenty paces, and a greedy one at forty. Affection I still get wrong.",
	},
	["cls.rogue.muse.w29.gaze.022"] = {
		"The first person to laugh at a joke wants something from whoever told it.",
		"Laughter has a queue. Whoever pushes to the front of it is after a favor.",
	},
	["cls.rogue.muse.w29.gaze.023"] = {
		"Truth is a tool like any other. I use it sparingly, so it still works when I really need it.",
		"I save the truth for when it counts. Spend it on every trifle and it goes dull, like any edge used to cut string.",
	},
	["cls.rogue.muse.w29.gaze.024"] = {
		"Sometimes the truth is the best disguise there is. Nobody believes a word of it.",
		"Tell them exactly what you're doing. They'll laugh, and then they'll stop looking.",
	},
	["cls.rogue.muse.w29.gaze.025"] = {
		"Lie to me if you must. Just make it a good one; I'd hate to be insulted.",
		"Go on, lie. But put some work into it.",
	},
	["cls.rogue.muse.w29.gaze.026"] = {
		"I don't trust anyone who trusts me too quickly.",
		"You believe me already? Then somebody here hasn't been paying attention.",
	},
	["cls.rogue.muse.w29.gaze.027"] = {
		"Everybody lies. The interesting part is what about.",
		"Of course you're lying. I only want to know which bit you care about.",
	},
	["cls.rogue.muse.w29.gaze.028"] = {
		"When something is hidden, I want to know why. The why is usually worth more than the thing.",
		"Anyone can find what's been tucked away. Working out who hid it, and what they were afraid of: that's the prize.",
	},
	["cls.rogue.muse.w29.gaze.029"] = {
		"I'd rather be lied to well than told the truth badly. A good lie at least respects my time.",
		"A clumsy truth wastes an afternoon. A neat lie gets to the point, and I can always untangle it later.",
	},
	["cls.rogue.muse.w29.gaze.030"] = {
		"The more I learn to read people, the harder it gets to dislike them. Most lies are small and frightened.",
		"Peel back nearly any lie and there's a scared person underneath, trying to keep something small and dear.",
	},
	["cls.rogue.muse.w29.gaze.031"] = {
		"turns a scuffed ring over between two fingers, reading the wear on it the way others read a letter.",
		"studies a small trinket for a long moment, as though it might confess something about whoever owned it.",
	},
	["cls.rogue.muse.w29.gaze.032"] = {
		"goes over some old conversation in {g:his|her} head, lips moving faintly at the places where the other person hesitated.",
		"replays a remembered exchange in silence, mouthing a word here and there, the spots where someone paused too long.",
	},
	["cls.rogue.muse.w29.gaze.033"] = {
		"tilts {g:his|her} head at some private doubt, with the look of someone rereading a contract that seemed too generous.",
		"frowns faintly at a thought, the expression of a person who has just noticed that an offer was a little too kind.",
	},
	["cls.rogue.muse.w29.gaze.034"] = {
		"smiles faintly at nothing, the private smile of someone who has just worked out who was lying, and why.",
		"lets a small, knowing smile come and go, as if some puzzle about another person had finally clicked into place.",
	},
	["cls.rogue.muse.w29.gaze.035"] = {
		"traces an invisible floor plan on {g:his|her} knee with one fingertip, then nods once, apparently satisfied.",
		"sketches something on {g:his|her} palm with a fingertip, a doorway here, a corner there, and wipes it away.",
	},
	["cls.rogue.muse.w29.gaze.036"] = {
		"rests {g:his|her} chin on a fist, with the look of someone deciding whether a friend is really a friend.",
		"sits very still, chin propped on one hand, weighing a promise someone made a shade too quickly.",
	},
	["cls.rogue.muse.w29.gaze.037"] = {
		"stares into the middle distance with narrowed eyes, rearranging a remembered face until the lie in it makes sense.",
		"squints at nothing, plainly turning a face over in memory, looking for the moment its expression slipped.",
	},
	["cls.rogue.muse.w29.gaze.038"] = {
		"glances down at {g:his|her} own hands as if they belonged to a stranger, one {g:he|she} hasn't yet decided to trust.",
		"considers {g:his|her} own fingers for a moment with a wary look, the way one sizes up a new acquaintance.",
	},
	["cls.rogue.muse.w29.gaze.039"] = {
		"People answer the question they wish I'd asked. The gap between that and the one I did ask is where the interesting part lives.",
		"Ask anything and listen for the swerve. Whatever they steer around is the thing worth knowing.",
	},
	["cls.rogue.muse.w29.gaze.040"] = {
		"The most dangerous words in any language are 'I'm sure it's nothing.' I've built a living on other people saying them.",
		"Somewhere, right now, a guard is telling himself it was only the cat. Bless him.",
	},
	["cls.rogue.muse.w29.gnome.001"] = {
		"Tall folk look over a gnome the way they look over a stool. I've stood in plain view of whole rooms without anyone filing me as more than furniture.",
		"Being small isn't hiding. It's simply living below the line most people bother to look at.",
		"At a crowded bar a gnome sees mostly belts and pouches, and hears every word said above them.",
	},
	["cls.rogue.muse.w29.gnome.002"] = {
		"Ordinary lockpicks are crude little hooks. I've filed mine to Gnomeregan tolerances and added a tiny lever nobody else would understand. Engineers can't help themselves.",
		"Any lock is just a mechanism that hasn't met a gnome yet.",
	},
	["cls.rogue.muse.w29.gnome.003"] = {
		"Gnomeregan's survivors still draw its corridors from memory on tavern napkins. A gnome rogue studies those drawings the way a hungry cat studies a pantry: one day the way in will matter.",
		"The front gate of Gnomeregan belongs to the troggs now. Every gnome thief I know has an opinion about the ventilation shafts.",
	},
	["cls.rogue.muse.w29.gnome.004"] = {
		"Nobody suspects the gnome. That's the whole plan, start to finish.",
		"Nobody ever blames the short one. Very handy when the short one did it.",
	},
	["cls.rogue.muse.w29.gnome.005"] = {
		"adjusts a tiny screw on some homemade gadget with the point of a knife, holds it up to one eye, and gives a short, satisfied nod.",
		"takes a small clockwork trinket apart, lays the pieces out in a neat row, and puts it back together with one part left over, which goes into a pocket without comment.",
	},
	["cls.rogue.muse.w29.gnome.006"] = {
		"Gnomes are hard to hold. Ropes, nets, grasping hands: something in how a gnome is put together lets it wriggle free. Trainers call it escape artistry. I call it not being worth the trouble of tying up.",
		"Tie up a gnome and mostly you've made a knot. I've slipped bindings that would hold a grown ogre; it's less talent than having very little to hold on to.",
	},
	["cls.rogue.muse.w29.gnome.007"] = {
		"Mekkatorque poisoned his own city's air to drive out the troggs, on the worst advice anyone ever took. A rogue knows about desperate plans. Mine always include a way out; his forgot to.",
		"Never take advice from the one who stands to gain by it. Gnomeregan taught every gnome that at a terrible price; the trade teaches it more cheaply.",
	},
	["cls.rogue.muse.w29.gnome.008"] = {
		"Gnomes build machines that whistle, clank and now and then explode. A gnome who prizes silence gets very odd looks at any table in Tinker Town.",
		"Suggest a quieter gear to a Tinker Town engineer and watch the face. Noise, to them, is proof the thing is working.",
	},
	["cls.rogue.muse.w29.gnome.009"] = {
		"flips a small magnifying lens down over one eye, inspects a fingertip for a splinter, and flips it back up with a neat click.",
		"polishes a monocle-sized lens on a cuff and slots it back into a pocket sewn, by the look of it, for nothing else.",
	},
	["cls.rogue.muse.w29.gnome.010"] = {
		"A trap is only a machine with a bad temper. Gnomes talk to every machine; I just use a gentler voice with the cranky ones.",
		"Springs, catches, a tensioned wire: mechanisms have never once lied to me. I can't say the same for tall people.",
		"Every trap was built by someone proud of it. I like to think the gnome who sees through it is paying the builder a compliment.",
	},
	["cls.rogue.muse.w29.gnome.011"] = {
		"Small hands, small pockets, enormous ambitions.",
		"Everything about me is compact. Except the plans.",
	},
	["cls.rogue.muse.w29.gnome.012"] = {
		"Plenty of honest gnomes in Ironforge feel like guests who must behave. A gnome in my trade feels it twice over: one slip, and every refugee pays for it in dwarven suspicion.",
		"A guest takes nothing from the host's table. That's the rule I keep in Ironforge, and I keep it harder than any other.",
	},
	["cls.rogue.muse.w29.gnome.013"] = {
		"Troggs aren't clever, but they are many, and they never all sleep at once. Anyone planning a quiet walk into Gnomeregan has to plan around a crowd that never leaves.",
		"Sneaking past one trogg is easy. Sneaking past the next forty is arithmetic, and gnomes love arithmetic.",
		"Troggs dig, troggs breed, troggs stay. Any plan for Gnomeregan that forgets the third part is just a nice drawing.",
	},
	["cls.rogue.muse.w29.gnome.014"] = {
		"measures a short stretch of ground in careful heel-to-toe steps, then tucks the figure away with the air of a gnome who files everything.",
		"squints at the space between two objects, estimates the gap aloud in gnomish units, and seems pleased that a gnome could fit through it.",
	},
	["cls.rogue.muse.w29.gnome.015"] = {
		"Most gnomes solve problems with a machine. A gnome rogue is what happens when the machine would have been too loud.",
		"Every gnome invents something. I invented a way of standing where nobody looks, and I'm prouder of it than of any gadget.",
		"Gnomish problem-solving has two branches: build the device, or be the device. I took the second branch.",
	},
	["cls.rogue.muse.w29.gnome.016"] = {
		"A mechanostrider announces itself from a very long way off. Every gnome rogue I know has drawn up plans to muffle one. None of the plans work yet.",
		"Clank, whirr, clank. Lovely engineering. Hopeless for anyone hoping to arrive unannounced.",
	},
	["cls.rogue.muse.w29.gnome.017"] = {
		"Going unnoticed has a price. Tall folk talk over a gnome's head, in every sense. I've learned a great deal that way, and I've heard a great many insults.",
		"People say the most remarkable things in front of a gnome, as if height and hearing went together.",
	},
	["cls.rogue.muse.w29.gnome.018"] = {
		"unrolls a soft leather wrap of tiny tools, each in its own snug pocket, counts them twice with a fingertip, and rolls it up again with evident affection.",
		"tests the spring of a tiny homemade tool against a thumb, frowns, bends it by a hair, and tests again until it answers just right.",
	},
	["cls.rogue.muse.w29.gnome.019"] = {
		"Gnomes take to engineering faster than anyone, and engineers make things that go bang. As a rogue I mostly spend that gift on things that go click.",
		"Half my pockets hold tools of the trade, the other half hold tools nobody has named yet. Both halves have saved me.",
	},
	["cls.rogue.muse.w29.gnome.020"] = {
		"Mind the gap. I fit through it. You don't.",
		"Every vent is a door if you're the right size.",
	},
	["cls.rogue.muse.w29.gnome.021"] = {
		"Most rogues dream of breaking into somewhere grand. A gnome rogue dreams of breaking into home.",
		"Every lock in Gnomeregan was made by gnomes for gnomes. One day, perhaps, a gnome thief will be the best key that city has left.",
		"I keep a list of Gnomeregan's doors in my head, the ones the survivors describe. It's the only map of home I have.",
	},
	["cls.rogue.muse.w29.gnome.022"] = {
		"slips a hand out of a buckled glove without undoing it, then back in, as if rehearsing for a pair of manacles.",
		"folds one small hand narrow, thumb tucked under, and studies it with a professional eye, measuring it against an imaginary shackle.",
	},
	["cls.rogue.muse.w29.gnome.023"] = {
		"The right size to get in, the right head to get out. The second one matters more.",
		"Gnomeregan engineers measure twice. Gnome thieves measure the door.",
	},
	["cls.rogue.muse.w29.human.001"] = {
		"Stormwind was rebuilt by stonemasons who were never paid. Half the Defias trade began with that unpaid bill, and every human rogue hears the story sooner or later.",
		"The Defias were builders before they were thieves. A kingdom that forgets to pay its masons ends up meeting them again, masked, on the road through Westfall.",
	},
	["cls.rogue.muse.w29.human.002"] = {
		"A red kerchief over the face, and suddenly every farmer in Westfall takes me for a Defias. I've given up red altogether. A whole color, lost to the trade.",
		"Wear a red scarf in Elwynn and the guards' hands go straight to their hilts. The Defias have ruined a perfectly good color for every honest cutpurse in the kingdom.",
	},
	["cls.rogue.muse.w29.human.003"] = {
		"Humans notice the ones who try not to be noticed. Trainers call it a knack of the race. I call it the reason I practice twice as hard around my own kind.",
		"A human eye snags on whatever shouldn't be there. Useful when I'm the one watching; humbling when it's another human watching me.",
		"Humans were made to spot the odd one out in a crowd, the trainers in Old Town say. A human rogue spends a lifetime trying to be the one even other humans miss.",
	},
	["cls.rogue.muse.w29.human.004"] = {
		"weighs a Stormwind silver on a fingertip, bites the edge lightly, and pockets it with the look of someone who has met clipped coins before.",
		"flicks a silver coin up, catches it flat on the back of the hand, and runs a thumbnail round the rim, feeling for the shaving a coin-clipper would leave.",
	},
	["cls.rogue.muse.w29.human.005"] = {
		"The orcs burned Stormwind in the First War. The city that rose again was built by people who remembered which doors had held. A thief reads that memory in every heavy bolt.",
		"Stormwind's doors are heavier than they need to be. A city that was sacked once never quite trusts a hinge again, and I can hardly blame it.",
	},
	["cls.rogue.muse.w29.human.006"] = {
		"SI:7 serves the crown, and they say it never forgets a face. Fine for the kingdom; a nuisance for any human in my line of work who would rather be forgotten.",
		"In Old Town, the story goes, SI:7 keeps a list. I like to think I'm not on it. I'd like it even better to be sure.",
	},
	["cls.rogue.muse.w29.human.007"] = {
		"Stormwind pays its guards on time. That's more than it ever did for its masons.",
		"Honest wages make honest guards. Stormwind learned that the expensive way.",
		"Pay the mason, keep the kingdom. Somebody ought to carve that over the gate.",
	},
	["cls.rogue.muse.w29.human.008"] = {
		"Humans tell everything over a mug in a crowded tavern: debts, quarrels, who's left town and why. A human rogue hardly needs to steal secrets. Sitting near the hearth and staying sober will do.",
		"Give a human three drinks and a sympathetic ear and the rest follows. I've learned more at taproom tables than at any keyhole.",
		"Human gossip outruns any courier. All I do is stand where it passes.",
	},
	["cls.rogue.muse.w29.human.009"] = {
		"Some Forsaken were human thieves of Lordaeron once, people say. Same tricks, same little tells in the hands. Meeting one would be like watching my own habits walk about without me.",
		"Lordaeron had its cutpurses too, before the plague. Some of them still work, the stories go, under another banner and with nothing left to lose.",
	},
	["cls.rogue.muse.w29.human.010"] = {
		"slouches a little, loosens the collar and lets the shoulders drop, and in a moment is the very picture of a tired Elwynn farmhand sent out on an errand.",
		"rubs a smear of dust into one cuff and takes on the slow, bored walk of a carter at the end of a long shift.",
	},
	["cls.rogue.muse.w29.human.011"] = {
		"Now and then I still light a candle in the Cathedral. Not for luck. A human rogue does things the Light might frown at, and I'd rather it heard my side first.",
		"The priests say the Light sees everything. Most days that's an argument for being careful. Some days it's a comfort that someone saw the good parts too.",
	},
	["cls.rogue.muse.w29.human.012"] = {
		"The rogue trainer at Northshire keeps to the stables behind the abbey. The monks pretend not to know. Very human, that.",
		"They teach the trade in a stable behind an abbey full of monks. Humans never did mind a bit of contrast.",
		"Monks out front, cutpurses round the back. That's Northshire for you.",
	},
	["cls.rogue.muse.w29.human.013"] = {
		"The Syndicate are Alterac nobles who took up thieving once their kingdom was taken from them. Humans love to sneer at them. I'd sneer harder if they were worse at it.",
		"Perenolde sold out the Alliance in the Second War, and his heirs now run the Syndicate. Treachery, it seems, is the one inheritance a human noble never squanders.",
	},
	["cls.rogue.muse.w29.human.014"] = {
		"tries a Stormwind accent, then a Lakeshire one, then a Westfall drawl, muttering the same short phrase in each until it sounds like somebody else's.",
		"mutters a greeting in a broad Redridge drawl, frowns, and tries it again with the clipped vowels of a Stormwind clerk.",
	},
	["cls.rogue.muse.w29.human.015"] = {
		"Humans want things. Land, titles, a better seat at the table. Want is the handle I take hold of people by; I just try to remember I have one too.",
		"Every human has a price, the fences of Stormwind like to say. They're half right. Some humans have a grudge instead, and a grudge comes cheaper.",
	},
	["cls.rogue.muse.w29.human.016"] = {
		"The king went missing on his way to a peace parley, and the court of Stormwind carries on as if a throne could keep itself warm. A human rogue can't help counting who profits from an empty chair.",
		"An empty throne is a riddle of the kind my trade likes. Somebody gained when the king vanished. In Stormwind, plenty of my sort quietly wonder who.",
	},
	["cls.rogue.muse.w29.human.017"] = {
		"The Stockade is full of Defias. Lovely neighbors, I'm told. I don't plan to check.",
		"There's a waiting list for the Stockade these days. I'm not putting my name down.",
		"Every cell in the Stockade has a Defias in it. That's not a prison, it's a reunion.",
	},
	["cls.rogue.muse.w29.human.018"] = {
		"A Stormwind guard is trained to look for trouble at head height. Humans build tall and look straight ahead, and a great deal happens around the knees that nobody in a tabard ever sees.",
		"The City Guard drills in pairs and gossips in pairs. Two guards chatting are one guard watching, and a human who knows Stormwind learns to wait for the chatter.",
	},
	["cls.rogue.muse.w29.human.019"] = {
		"Old Town raises two kinds of human rogue: the ones SI:7 hires and the ones SI:7 hunts. Often the same face, a few years apart.",
		"Between the crown's spies and the Defias, a human rogue gets asked to pick a side a lot. The answer that keeps most doors open, I've found, is a smile and no answer at all.",
	},
	["cls.rogue.muse.w29.human.020"] = {
		"nods pleasantly at nothing in particular, the smooth, practiced courtesy a human uses to slide past questions before anyone has thought to ask them.",
		"tries on a warm, open smile, the kind Stormwind merchants wear across the counter, and lets it fade the moment it is no longer needed.",
	},
	["cls.rogue.muse.w29.human.021"] = {
		"Three wars in one lifetime, the veterans say, taught every human household to bar the shutters and keep a knife within reach. Half a rogue's caution is plain human memory.",
		"Human caution was bought in the wars: barred doors, buried silver, a loose stone over a hiding place in every cellar. My trade simply never stopped paying attention.",
		"A human home always has one hiding place under the floor and another the owner forgot. My trade lives on the second one.",
	},
	["cls.rogue.muse.w29.human.022"] = {
		"Every child in Stormwind is warned about pickpockets. A few take notes instead.",
		"Stormwind mothers warn their children about people like me. Fair enough. I'd warn them too.",
	},
	["cls.rogue.muse.w29.human.023"] = {
		"touches brow and chest in the quick sign of the Light that half of Stormwind makes without thinking, and seems faintly surprised to have done it.",
		"murmurs a few plain words to the Light, the short kind humans learn as children, then shakes the thought off with a small movement of the head.",
	},
	["cls.rogue.muse.w29.hush.001"] = {
		"Don't whisper. Whispers hiss, and hisses carry. Speak low and dull instead.",
		"Low, not soft. A mumble dies in a pace; a whisper crosses the room.",
	},
	["cls.rogue.muse.w29.hush.002"] = {
		"Never bring an apple on a job. Bread, yes. Cheese, yes. An apple is a confession with a crunch.",
		"Soft bread and quiet cheese. Anything that crackles between the teeth stays at home.",
		"Crisp things are for picnics. On a job I eat like a mouse in a larder: softly, and nothing that snaps.",
	},
	["cls.rogue.muse.w29.hush.003"] = {
		"The loudest sound in any hiding place is my own swallowing. Nobody else can hear it. I never quite believe that.",
		"Hold still long enough and you start to hear yourself: the click of the tongue, the throat working. All of it seems deafening, and none of it is.",
	},
	["cls.rogue.muse.w29.hush.004"] = {
		"sets down whatever is in {g:his|her} hand on two fingertips first, then slides the fingers out from under it, and it lands without a sound.",
		"puts things down the way other people lay down sleeping infants: slowly, with a small held stillness at the end.",
	},
	["cls.rogue.muse.w29.hush.005"] = {
		"Wool whispers. Linen hisses. Waxed cloth crackles like a fire catching. I chose every sleeve on me by ear.",
		"Cloth has a voice. Wool barely mutters, linen rasps, waxed canvas never shuts up. I dress by listening.",
		"Before I trust a new shirt, I swing my arms in it and listen. Most of them fail the test.",
	},
	["cls.rogue.muse.w29.hush.006"] = {
		"Crickets make the best sentries. When they fall silent around me, they're telling everyone exactly where I am.",
		"Small creatures in the grass go quiet as I pass, and the quiet spreads in a ring with me at the middle. I've learned to move slower than their worry.",
	},
	["cls.rogue.muse.w29.hush.007"] = {
		"Step when the cart wheel bangs, when the smith's hammer falls, when someone at the next table laughs. Borrowed noise is the best kind.",
		"Every loud thing nearby is a coat I can wear for a moment. A slammed shutter, a dropped pail: I move inside the noise and stop when it does.",
	},
	["cls.rogue.muse.w29.hush.008"] = {
		"All that practice at going unnoticed, and now I can't get a drink poured.",
		"The trouble with being good at this: barkeeps are people too, and they don't notice me either.",
	},
	["cls.rogue.muse.w29.hush.009"] = {
		"clears {g:his|her} throat before speaking, a small courtesy to people who would otherwise jump out of their boots.",
		"knocks lightly on the edge of something before speaking up, a kindness to anyone who didn't know {g:he|she} was there.",
	},
	["cls.rogue.muse.w29.hush.010"] = {
		"People who spend time with me keep saying I ought to wear a bell. They laugh when they say it. Not always all the way.",
		"'Make a noise when you come in,' they tell me. It's a joke, and it isn't. Nobody likes finding someone at their elbow who wasn't there a moment ago.",
	},
	["cls.rogue.muse.w29.hush.011"] = {
		"'Who's there?' Two words, and everything depends on what I do next, which is: nothing. Not a twitch. Most people talk themselves out of it before they could count to ten.",
		"Someone asks the empty air who's there. The air and I say nothing together, and after a while they decide it was the cat.",
	},
	["cls.rogue.muse.w29.hush.012"] = {
		"Don't hold your breath. Breathe slow and shallow. A held breath always comes out in a rush.",
		"Holding your breath is for amateurs. Sooner or later it bursts out of you like a cork.",
	},
	["cls.rogue.muse.w29.hush.013"] = {
		"I can silence a buckle, a sleeve, a footstep. My stomach answers to nobody, and it always picks the quietest moment to complain.",
		"Eat before the careful work. An empty belly is the one spy I can't bribe.",
	},
	["cls.rogue.muse.w29.hush.014"] = {
		"takes any stretch of gravel flat-footed and slow, so the stones settle under {g:him|her} rather than scatter.",
		"picks a way across loose stones as though each one had something to say and must not be given the chance.",
	},
	["cls.rogue.muse.w29.hush.015"] = {
		"Moss is a friend. Sand is honest. Dry leaves are gossips, and gravel is a town crier. I learn the ground before I learn the guards.",
		"Every kind of ground has a temper. Packed earth keeps a secret, dead leaves blab, and old straw rustles like someone turning in bed.",
		"Wet wood is quieter than dry, rotten wood quieter still, and green twigs bend where dead ones snap.",
	},
	["cls.rogue.muse.w29.hush.016"] = {
		"There's always an itch. Nose, ear, the back of the neck. The craft isn't ignoring it. The craft is letting it be the loudest thing in the world and still not moving.",
		"An itch comes the moment I need to be still, right on cue, as if it had been waiting all along. I let it scream. It gets bored before I do.",
	},
	["cls.rogue.muse.w29.hush.017"] = {
		"A finger pressed hard under the nose. Stops a sneeze nine times in ten. The tenth time, run.",
		"Sneezes can be stopped, mostly. Press here, under the nose. The rest of the time, apologize and leave quickly.",
		"Pinch the nose, push the tongue up hard, think of something dull. Sneezes hate dull.",
	},
	["cls.rogue.muse.w29.hush.018"] = {
		"I've learned to laugh with my shoulders and nothing else. It's a strange way to enjoy a joke, and the only one I have left.",
		"Something funny happens and my body laughs without a sound, shaking like a dog shaking off water. Habit. I'm not sure I could laugh out loud now if I tried.",
	},
	["cls.rogue.muse.w29.hush.019"] = {
		"unfolds a scrap of paper and refolds it along the same creases, slowly, until it stops making any sound at all.",
		"works a folded note soft between finger and thumb, the way some people break in new gloves, until the paper no longer crackles.",
	},
	["cls.rogue.muse.w29.hush.020"] = {
		"I caught myself humming just now, and stopped mid-note as if someone had slapped me. Nothing to hide from. Habit doesn't care.",
		"A tune slipped out of me, three notes, and my whole body went stiff with alarm. It took a moment to remember nobody was hunting me.",
	},
	["cls.rogue.muse.w29.hush.021"] = {
		"A room's noise has a level, like water in a barrel. When it drops all at once, someone has noticed something. I make sure it was never me.",
		"Listen to the room more than to any one voice. When the whole hum of it dips, eyes are turning, and I want to know toward what.",
	},
	["cls.rogue.muse.w29.hush.022"] = {
		"Shh. Not you. The boots.",
		"Hush, you. Yes, you, left boot. I heard that.",
		"Quiet, belt. I did warn you.",
	},
	["cls.rogue.muse.w29.hush.023"] = {
		"ties down a loose strap end and tucks a dangling lace away, trimming anything on {g:his|her} gear that might tap against something else.",
		"goes over {g:his|her} gear for anything that dangles, a tassel, a thong, a loose tie, and tucks each one out of reach of a buckle.",
	},
	["cls.rogue.muse.w29.hush.024"] = {
		"closes {g:his|her} eyes for a moment to listen better, and seems to count the sounds nearby one by one.",
		"tilts {g:his|her} head a fraction, listening, and sorts the noises around {g:him|her} into the harmless and the not.",
	},
	["cls.rogue.muse.w29.hush.025"] = {
		"The best thing I ever do makes no sound. There's no one to tell, and even if there were, what would I say? 'Listen: nothing.'",
		"My finest moments are silences. Try boasting about a silence.",
	},
	["cls.rogue.muse.w29.hush.026"] = {
		"Walk behind someone and step when they step. Two footfalls landing together sound like one, and the one belongs to them.",
		"Put your feet down in time with the person ahead and your steps hide inside theirs. It takes practice to fall into someone else's rhythm without falling into their sight.",
	},
	["cls.rogue.muse.w29.hush.027"] = {
		"Yes, I chew with my mouth closed. I also chew so nobody across the table can hear it. Manners, taken a bit far.",
		"My table manners are flawless. Nobody has ever heard me eat. Some find that unsettling.",
	},
	["cls.rogue.muse.w29.hush.028"] = {
		"Ears are poor at telling high from low. A noise from a beam overhead sounds, to most people, as if it came from somewhere ahead. That mistake is a hiding place.",
		"People can tell left from right by ear, near enough. Up from down, hardly at all. A sound from above gets blamed on the floor.",
	},
	["cls.rogue.muse.w29.hush.029"] = {
		"gives the pack a gentle shake and listens, then reaches in to wedge a rag between two things that clinked.",
		"hops lightly on the spot, once, listening to every piece of gear, and goes back in to silence the one that answered.",
	},
	["cls.rogue.muse.w29.hush.030"] = {
		"A dog barking somewhere is just a dog barking. A dog barking at me is a bell rung over my head. The trick is knowing which, before its owner does.",
		"Dogs don't care how softly I move. They hear the thing under the softness. When one starts up, I don't argue with it. I leave.",
	},
	["cls.rogue.muse.w29.hush.031"] = {
		"A half-full waterskin sloshes like a drunk in a barrel. Full or empty, never in between.",
		"Drink it all or don't drink at all. A waterskin with a little left in it gurgles at every step.",
	},
	["cls.rogue.muse.w29.hush.032"] = {
		"waits for a distant creak to finish before taking the next step, as politely as someone letting another finish a sentence.",
		"stops moving whenever something nearby makes a sound, and goes on only once the sound has passed, like a guest waiting a turn to speak.",
	},
	["cls.rogue.muse.w29.hush.033"] = {
		"Even at a friendly table I end up at the edge of the talk, where no eyes have to rest on me. I never decide it. My feet do.",
		"Some habits never take a day off. At a feast, by a fire, at a wedding, I drift to wherever the attention isn't.",
	},
	["cls.rogue.muse.w29.hush.034"] = {
		"Someone says my name across a room and I flinch, as if I'd been caught out. They only wanted the salt.",
		"Being called by name still startles me a little. It feels like being found, even when it's only someone asking whether the seat is taken.",
	},
	["cls.rogue.muse.w29.hush.035"] = {
		"Listen first. Then listen to what stopped.",
		"Hear the noise, then hear the hole where a noise used to be.",
		"The silence is the message. Read it.",
	},
	["cls.rogue.muse.w29.hush.036"] = {
		"lowers {g:himself|herself} onto whatever seat is handy with the weight taken on both palms first, so the wood has no cause to complain.",
		"sits down the slow way, hands first, as if the seat were an old acquaintance best not startled.",
	},
	["cls.rogue.muse.w29.hush.037"] = {
		"eases a blade an inch out of its sheath and back again, a thumb on the mouth of the scabbard to hush the steel.",
		"rubs a little wax into the throat of a sheath and tries the draw twice, listening hard, until it slides out as quietly as a thought.",
	},
	["cls.rogue.muse.w29.hush.038"] = {
		"I spent so long learning to make no noise that I sometimes wonder what my own voice is for.",
		"Days go by when the only words I say are to a vendor. The silence I practiced so hard has started practicing on me.",
	},
	["cls.rogue.muse.w29.hush.039"] = {
		"Getting into a hiding spot is easy. Getting out of it after an hour, with everything stiff and the floor gone gritty under me, is where most of the noise happens.",
		"The leaving is louder than the arriving. Tired legs, a dropped guard, the itch to be done. I make myself leave as carefully as I came.",
	},
	["cls.rogue.muse.w29.hush.040"] = {
		"runs a thumb along the seam of a boot, finds a flap of sole coming loose, and frowns at it as if it had said something rude.",
		"flexes a boot back and forth, listening for the faint slap of a sole working free, and sets it aside for mending.",
	},
	["cls.rogue.muse.w29.hush.041"] = {
		"feels a tickle rise in {g:his|her} throat and swallows it twice, patiently, until it gives up and goes away.",
		"folds a cough into the crook of an elbow, letting it out in pieces too small to carry.",
	},
	["cls.rogue.muse.w29.hush.042"] = {
		"Everything makes noise. The art is choosing which noise, and when, and who gets the blame for it.",
		"Silence is impossible. Picking the right noise isn't.",
	},
	["cls.rogue.muse.w29.hush.043"] = {
		"There was a time every creak made me freeze. Now I can hear a board decide to creak a moment before it does, and step off it in time.",
		"At this point I don't listen for noises so much as for the shape of the quiet around them. I couldn't explain it to anyone newer at this. I barely explain it to myself.",
	},
	["cls.rogue.muse.w29.hush.044"] = {
		"I'm still learning to keep my elbows in. Every corner I pass, I catch it with something: a sleeve, a scabbard, my own clumsy pride.",
		"The trainers make it look easy. Then I try, and my gear rattles, my feet thud, and somewhere a cat looks offended.",
	},
	["cls.rogue.muse.w29.kaldorei.001"] = {
		"Every kaldorei can go still and simply fade, a gift older than any trainer's lesson. The rogue's craft only teaches me to keep walking while I do it.",
		"Other rogues had to learn how to disappear. My people only had to learn how to move afterward.",
		"Shadowmeld asks for stillness; the trade asks for a stillness that walks. Between the two, I've hardly any excuse to be seen.",
	},
	["cls.rogue.muse.w29.kaldorei.002"] = {
		"The Sentinels send scouts ahead who never draw steel unless they must. A kaldorei rogue is cut from the same cloth, the elders admit, though they say it with a sigh.",
		"Sentinel scouts and kaldorei thieves learn the same lessons: where to set the foot, how long to wait. The difference is whom they answer to.",
	},
	["cls.rogue.muse.w29.kaldorei.003"] = {
		"Kaldorei elders recall the War of the Ancients like last season's harvest. Grudges kept ten thousand years are a rich vein for anyone in my trade who knows whom to ask.",
		"Among a people who forget nothing, a rogue's finest skill is being the one detail nobody bothered to remember.",
	},
	["cls.rogue.muse.w29.kaldorei.004"] = {
		"Since Hyjal the kaldorei grow old like everyone else. A rogue's caution used to be a matter of centuries. Now every risk is counted in ordinary years, and I count them.",
		"Patience is easy when the waiting has no end. My people lost that ease at Mount Hyjal, and a kaldorei rogue feels the loss in every long watch over a mark.",
		"The elders still talk of centuries the way others talk of seasons. Since Hyjal, I've had to learn to talk of years.",
	},
	["cls.rogue.muse.w29.kaldorei.005"] = {
		"folds one long ear back against the hair and holds it there a moment, keeping its tip from snagging on anything, a habit that only a kaldorei would need.",
		"lets the tips of both long ears droop and relax, which on a kaldorei is about as close to a sigh as anything gets.",
	},
	["cls.rogue.muse.w29.kaldorei.006"] = {
		"Elune watches without judging, the priestesses teach. I hope that's true. A kaldorei in my trade gives her a great deal to watch.",
		"I don't ask the goddess to bless my work. I only ask her to look kindly on whoever is left standing when it's done.",
		"Elune's light falls on the honest and the sly alike. That's the part of the teaching I like best.",
	},
	["cls.rogue.muse.w29.kaldorei.007"] = {
		"The Highborne courts of Azshara ran on whispers, poisons and smiling lies, the histories say. When the elders frown at a kaldorei rogue, I suspect it's that memory they're frowning at.",
		"My craft has a poor pedigree among the kaldorei. Ten thousand years ago it served a queen who drowned the world. That's a long shadow to work in.",
	},
	["cls.rogue.muse.w29.kaldorei.008"] = {
		"Patience? I'm kaldorei. Waiting is a family trade.",
		"Hurry if you like. Kaldorei don't.",
	},
	["cls.rogue.muse.w29.kaldorei.009"] = {
		"A kaldorei body leans out of harm's way a little sooner than others do; trainers say it's in the race. I don't argue. I just try not to rely on it.",
		"There's an inborn quickness in my people, a flinch that comes a moment early. It has saved me more than once, and never once asked for thanks.",
	},
	["cls.rogue.muse.w29.kaldorei.010"] = {
		"traces a small crescent in the air with one fingertip, swift and private, a gesture a stranger would take for brushing off a fly.",
		"murmurs a few words in Darnassian, too softly to carry, and the set of {g:his|her} shoulders eases a little.",
	},
	["cls.rogue.muse.w29.kaldorei.011"] = {
		"Darnassus is young, as kaldorei things go, and hasn't yet learned where to keep its secrets. To someone in my trade, a new city is like a freshly raked garden: every footprint shows.",
		"A city grown rather than built has no cellars, no sewers, no forgotten back stairs. Darnassus is a hard place to be a thief, and I say that with respect.",
		"Darnassus sleeps lightly and remembers everything. Two qualities I'd rather find in an ally than in a mark.",
	},
	["cls.rogue.muse.w29.kaldorei.012"] = {
		"The Watchers held kaldorei prisoners in the Barrow Deeps for millennia, the tales go. A kaldorei rogue hears those tales and learns what patient, silent hunters do to someone who runs.",
		"My people once had an order whose whole craft was hunting the hunted. I think of them whenever I'm tempted to believe nobody is looking for me.",
	},
	["cls.rogue.muse.w29.kaldorei.013"] = {
		"Hiding is harder when you stand taller than most doorways. Gnome rogues have no idea how lucky they are.",
		"Long legs are wonderful for leaving. Less so for crouching behind a barrel.",
		"Being tall in this trade is like being loud in a library. Possible, but everyone notices the effort.",
	},
	["cls.rogue.muse.w29.kaldorei.014"] = {
		"folds long kaldorei limbs down into a crouch with unhurried, jointed grace, like a heron settling, and holds it without a tremor.",
		"sinks onto the heels, elbows on knees, the tall kaldorei frame somehow folded small enough to pass unnoticed.",
	},
	["cls.rogue.muse.w29.kaldorei.015"] = {
		"Orc loggers in Ashenvale never hear a kaldorei until it's too late, the Sentinels say. I'd rather they heard nothing at all and simply found their axes mysteriously blunted.",
		"Sabotage is the kindest thing I know how to do for a forest. A loosened axe-head, a saw gone missing. No blood, and the trees go on standing.",
	},
	["cls.rogue.muse.w29.kaldorei.016"] = {
		"Quiet isn't a skill for my people. It's manners.",
		"Among kaldorei, stomping is rude. I was raised properly, that's all.",
	},
	["cls.rogue.muse.w29.kaldorei.017"] = {
		"Every kaldorei carries the lesson of the Well of Eternity: power wanted too badly will drown you. I keep my wants small, and easy to carry.",
		"The Highborne reached for everything and the sea took it. A thief who takes only what fits in a pocket is, in a way, the humblest kaldorei alive.",
	},
	["cls.rogue.muse.w29.kaldorei.018"] = {
		"runs a thumb along the stitching of a pair of soft Darnassian boots, approves the work with a nod, and pulls the laces snug.",
		"flexes a foot inside a soft Darnassian boot, testing the give of the sole the way a Sentinel scout would before a long patrol.",
	},
	["cls.rogue.muse.w29.kaldorei.019"] = {
		"Humans find my quiet suspicious. Among kaldorei it's merely ordinary. Strange, to look like a rogue mostly because of one's manners.",
		"In Darnassus a silent kaldorei is simply well brought up; in Stormwind the same silence sets the guards trailing after me.",
	},
	["cls.rogue.muse.w29.kaldorei.020"] = {
		"Kaldorei herbalism knows a hundred gentle plants and a few unkind ones. My poisons come from the second list, and I keep the first in mind as a kind of apology.",
		"Every poison I mix began as a plant some druid would know by name. I try not to think about what they'd say to me about it.",
	},
	["cls.rogue.muse.w29.kaldorei.021"] = {
		"Tyrande leads both the Sentinels and the temple. A kaldorei rogue lives in a land ruled by a priestess-general; it pays to be useful to her, and never to stand in her way.",
		"The Sentinels have long memories and sharp eyes. If I want to keep working among my people, I make sure nothing I do ever reaches Tyrande's ears.",
	},
	["cls.rogue.muse.w29.kaldorei.022"] = {
		"draws a small leaf from a pocket, pressed flat and long dried, studies its veins for a moment, and puts it carefully away again.",
		"smooths a pressed leaf between two fingers, a keepsake of Teldrassil by the look of it, and slips it back inside a pocket.",
	},
	["cls.rogue.muse.w29.kaldorei.023"] = {
		"lets a single low, wordless note hum in the throat, the start of a Darnassian melody, and lets it die before it can become a tune.",
		"hums two notes of some kaldorei air, so faint they barely stir the quiet, and leaves the rest unsung.",
	},
	["cls.rogue.muse.w29.knack.001"] = {
		"Climbers want calluses, thieves want soft fingertips. I keep the palms hard and file the tips down, and both trades grumble at me.",
		"A rough fingertip can't feel a fine edge. So the calluses go, now and then, against a smooth stone, and the hands stay half climber, half thief.",
	},
	["cls.rogue.muse.w29.knack.002"] = {
		"works a splinter out of a fingertip with the very tip of a knife, patient, tongue caught between {g:his|her} teeth.",
		"frowns at a splinter lodged under a nail and coaxes it out with the point of a small knife, bit by bit.",
	},
	["cls.rogue.muse.w29.knack.003"] = {
		"Wrapping a bandage one-handed, teeth holding the end, is a skill no trainer teaches and everyone in this trade learns sooner or later.",
		"One hand, my teeth and a strip of linen. It isn't pretty, but the knot holds, and nobody had to watch me do it.",
		"Nobody ties a neat bandage on their own good arm. I've made my peace with lumpy knots.",
	},
	["cls.rogue.muse.w29.knack.004"] = {
		"I roll my bandages tight and tie each with a thread, so one can be pulled free without unpacking the rest.",
		"Bandages packed in the order they'll be needed: small strips on top, the long ones underneath, for the days I'd rather not think about.",
	},
	["cls.rogue.muse.w29.knack.005"] = {
		"tears a worn shirt into neat strips, rolls each one tight, and tucks them away against the next bad moment.",
		"cuts linen into strips with careful, even strokes, counting them as they pile up.",
	},
	["cls.rogue.muse.w29.knack.006"] = {
		"A potion is only useful if either hand can reach it without looking. Mine ride at the front of the belt, corked twice.",
		"The worst place for a potion is the bottom of the pack. My knees learned that, kneeling and digging while things went badly.",
	},
	["cls.rogue.muse.w29.knack.007"] = {
		"A bandage asks for stillness and a little time. A potion asks for nothing but coin. I prefer the bandage, and keep the potion for when the bandage would be a joke.",
		"Linen is cheap and slow. Potions are quick and dear. My whole life is choosing between cheap and quick.",
	},
	["cls.rogue.muse.w29.knack.008"] = {
		"Hold, you. That's all I ask of a knot.",
		"Tight enough. Don't argue.",
		"There. Now stay put, knot.",
	},
	["cls.rogue.muse.w29.knack.009"] = {
		"Good leather wears in like a second skin. New leather is a polite stranger; it takes a few climbs before it stops resisting the shoulders.",
		"A jerkin is broken in at the elbows and shoulders first. Until then every reach feels like asking permission.",
	},
	["cls.rogue.muse.w29.knack.010"] = {
		"Mail would keep out a few more cuts. It would also ring like a sack of spoons on every crouch and pin me down like a wet cloak.",
		"Leather lets a blow in now and then. In exchange it lets me bend in half, climb, roll and get away. I've never regretted the bargain.",
		"Mail is a coat made of tiny bells. Leather, whatever its faults, has never once rung.",
	},
	["cls.rogue.muse.w29.knack.011"] = {
		"stitches a fresh patch over the worn knee of {g:his|her} leggings, pulling the needle through with a leatherworker's tug.",
		"rubs a thumb over a knee gone thin and shiny from kneeling, and shakes {g:his|her} head at it fondly.",
	},
	["cls.rogue.muse.w29.knack.012"] = {
		"My gloves are thin enough to feel the milled rim of a coin. Thicker ones would save my knuckles and cost my fingers their good sense.",
		"Gloves are a compromise between the hand that climbs and the hand that feels. Mine lean toward feeling, and my knuckles pay.",
	},
	["cls.rogue.muse.w29.knack.013"] = {
		"Some joint always clicks: a thumb, a wrist, the jaw. Whichever it is this week, I bend it slowly when everything around me is still.",
		"There's always one hinge in me that needs oil. I can't oil it, so I move it carefully and pretend it belongs to someone else.",
	},
	["cls.rogue.muse.w29.knack.014"] = {
		"Strapped, scolded, back to work. That's all a sprain gets from me.",
		"Sprains don't get rest. They get leather and a stern word.",
	},
	["cls.rogue.muse.w29.knack.015"] = {
		"The old cuts have opinions now. One complains when a crouch goes on too long, another when I reach up. I know them by name, like regulars at a tavern.",
		"Every old hurt has its own moment of complaint. I don't argue with them anymore; I simply plan around them.",
	},
	["cls.rogue.muse.w29.knack.016"] = {
		"My fingertips read more than my eyes do: the grain of wood, the weave of cloth, the place where a seam is weaker than the rest.",
		"Eyes can be fooled by paint. Fingers know rough from smooth, damp from dry, real from almost.",
	},
	["cls.rogue.muse.w29.knack.017"] = {
		"ties a knot in a length of cord using only one hand, unties it, and ties it again, faster.",
		"practices knots with the left hand alone, frowning when one comes out lopsided, and starts over.",
	},
	["cls.rogue.muse.w29.knack.018"] = {
		"I make the off hand do the chores: buckles, laces, the tinderbox. It resents me for it, and gets a little cleverer every time.",
		"A hand that can only do half the work is half a hand. So the weaker one practices, grudgingly, until it's merely the other one.",
	},
	["cls.rogue.muse.w29.knack.019"] = {
		"Half this trade is done on the knees, and the knees were never consulted. I pad them with leather and apologize to them, inwardly.",
		"Kneeling on stone is a slow tax. The knees pay it without a word, and remember every coin.",
		"If the knees could talk, they'd ask for a different trade. Luckily they only creak.",
	},
	["cls.rogue.muse.w29.knack.020"] = {
		"The crouch is kind to the hidden and cruel to the lower back. When I finally stand straight, something down there sends a short, rude message.",
		"Crouching is a loan taken out against the lower back. The back always collects, usually the moment I try to look dignified.",
	},
	["cls.rogue.muse.w29.knack.021"] = {
		"kneads the palm of one hand with the thumb of the other, working slowly out toward each fingertip.",
		"presses a thumb into the heel of {g:his|her} hand and works the stiffness out in small circles.",
	},
	["cls.rogue.muse.w29.knack.022"] = {
		"Grazes are the trade's small change. A scraped elbow, a skinned knuckle: I stopped counting them the way I stopped counting coppers.",
		"Hardly a day without a scrape somewhere. The body has turned into a map of every rough wall and loose plank.",
		"A skinned knuckle, a scraped shin, a nick on the thumb. None of them deserves a bandage, and all of them sting.",
	},
	["cls.rogue.muse.w29.knack.023"] = {
		"Bruises go through their colors like fruit on a shelf: purple, then green, then a sickly yellow, then nothing. My shins keep a better calendar than I do.",
		"Bruises bloom on the shins and fade in their own good time. I've stopped asking where each one came from; the answer is always something hard.",
	},
	["cls.rogue.muse.w29.knack.024"] = {
		"binds {g:his|her} wrist with a strip of soft leather, wrapping it in a tight, practiced spiral.",
		"wraps a strap around one wrist for support and tests the hold by bending the hand back and forth.",
	},
	["cls.rogue.muse.w29.knack.025"] = {
		"After a long stillness the body pays it back in twitches: a calf jumping, an eyelid fluttering, a finger tapping on its own.",
		"Hold still long enough and the body starts a small rebellion. I let it twitch for a moment, then call it back to order.",
	},
	["cls.rogue.muse.w29.knack.026"] = {
		"After a long hang the fingers stay curled, as if still holding on. I have to pry them open with the other hand and remind them there is floor now.",
		"Fingers that held a ledge too long forget how to let go. I open them like stiff hinges and tell them the climb is finished.",
	},
	["cls.rogue.muse.w29.knack.027"] = {
		"Tools get oiled, straps get mended. The body wants the same care and gets less of it, and keeps careful accounts.",
		"Of all the tools I carry, the body is the one I can't replace at a market. So it gets stretched, wrapped and rested, and it sulks anyway.",
	},
	["cls.rogue.muse.w29.knack.028"] = {
		"Years of this, and the hands have stayed quick while the rest of me grew opinions. I'll take that bargain. The hands are what earn.",
		"After all this time the fingers are as fast as ever. It's the shoulders that want a word before every climb.",
	},
	["cls.rogue.muse.w29.knack.029"] = {
		"Just a scratch. Mostly to the leather.",
		"Barely a nick. The jerkin took the worst of it.",
	},
	["cls.rogue.muse.w29.knack.030"] = {
		"I sew a split seam in my jerkin with neater stitches than any healer would put in me. Leather, at least, holds still.",
		"Needle, waxed thread, a split along the shoulder seam. Mending leather is restful. Mending skin is the same work, only louder.",
	},
	["cls.rogue.muse.w29.knack.031"] = {
		"turns a hand over to inspect a fresh scrape across the knuckles, decides it is nothing, and forgets it.",
		"examines a shallow cut on one forearm with the calm of someone reading a receipt, then pulls the sleeve back down.",
	},
	["cls.rogue.muse.w29.knack.032"] = {
		"Cloth is quieter. Leather forgives a scrape. I'd like a jerkin that was both and weighed nothing, and so would anyone in the trade.",
		"Some wear cloth for the hush of it, some leather for the elbows. I wear whatever lets me bend in half and still look respectable.",
	},
	["cls.rogue.muse.w29.knack.033"] = {
		"My bracers are scuffed in a pattern only I can read: every wall I pushed off, every ledge I dangled from, every floor I crawled across.",
		"Scuffed bracers, worn knees, shiny elbows. Leather keeps a diary, and it never lies about the roads I've taken.",
	},
	["cls.rogue.muse.w29.knack.034"] = {
		"reaches awkwardly over one shoulder to knead a stubborn knot, fails, and settles for rolling the arm in slow circles.",
		"digs the knuckles of one hand into the stiff muscle at the base of the neck, grimacing, until it gives.",
	},
	["cls.rogue.muse.w29.knack.035"] = {
		"I can thread a needle by touch, eyes closed. Nobody has ever needed that from me, but it keeps the fingers from getting lazy.",
		"Small, pointless dexterities: threading a needle blind, picking up a grain of salt, balancing a pin on a nail. The fingers need games, or they go dull.",
	},
	["cls.rogue.muse.w29.knack.036"] = {
		"Scrapes are free, cuts cost linen, worse costs silver. I try to get hurt cheaply.",
		"Every hurt has a price. I shop at the cheap end.",
		"Linen for the little ones. Silver for the rest. Stay little.",
	},
	["cls.rogue.muse.w29.knack.037"] = {
		"twists from side to side, testing how the jerkin moves, and loosens one lace at the ribs by a notch.",
		"reaches both arms overhead, then crosses them, listening to the leather settle across the shoulders.",
	},
	["cls.rogue.muse.w29.knack.038"] = {
		"Stiffness is the body's way of asking where I think I'm going. I answer slowly, one joint after another, until it lets me pass.",
		"Stiff joints don't refuse; they haggle. A little rubbing, a little patience, and they give way, grumbling.",
	},
	["cls.rogue.muse.w29.knack.039"] = {
		"Chilled fingers are clumsy fingers. Between jobs I keep mine tucked under my arms, the way a miser keeps his coins close.",
		"Numb fingers can't feel a thing. Before anything delicate I rub them together until they tingle back to life.",
	},
	["cls.rogue.muse.w29.knack.040"] = {
		"Easy, fingers. Nothing to prove.",
		"Behave, hands. Not now.",
	},
	["cls.rogue.muse.w29.knack.041"] = {
		"Some swear by elixirs that make the hands quicker. For a little while the fingers feel like someone else's, and that's not what I want from fingers.",
		"An elixir for nimble hands works, more or less. It also leaves me feeling I've borrowed the hands from a stranger, and I like mine.",
	},
	["cls.rogue.muse.w29.knack.042"] = {
		"ties off a bandage around {g:his|her} forearm, makes a fist, opens it, and nods: tight, but not too tight.",
		"finishes wrapping a cut on the palm and tests it on the hilt at {g:his|her} belt, closing and opening the hand twice.",
	},
	["cls.rogue.muse.w29.knack.043"] = {
		"Fold yourself into a crate long enough and you learn exactly how many joints you own. More than anyone needs, and all of them talking.",
		"Small spaces are a census of the body. Every joint gets counted, and every one of them files a complaint.",
	},
	["cls.rogue.muse.w29.knack.044"] = {
		"All ten fingers. Good start.",
		"Ten fingers, two knees, no complaints. Well, few.",
	},
	["cls.rogue.muse.w29.knack.045"] = {
		"I keep a tin of grease for cracked knuckles. Split skin catches on cloth, and a hand that snags is a hand that gets noticed.",
		"Dry, cracked hands rasp against fabric. A thumb of tallow rubbed in, and they slide past wool like they were never there.",
	},
	["cls.rogue.muse.w29.knack.046"] = {
		"A blister on the heel changes how I walk, and how I walk is half of who I am in this trade. So blisters get lanced, wrapped and taken seriously.",
		"Blisters are small, and they rewrite every step. I treat them like a rumor of guards: early, and properly.",
	},
	["cls.rogue.muse.w29.limber.001"] = {
		"Getting up off the floor without a sound is harder than any climb. Knees, hips, one hand flat, and nothing allowed to pop.",
		"Anyone can crouch. Rising again in silence, with every joint wanting to comment, is the part that takes practice.",
		"Kneeling takes a moment. Standing back up without a grunt or a creak takes a great deal of practice, and I'm still at it.",
	},
	["cls.rogue.muse.w29.limber.002"] = {
		"sinks into a low crouch and rises again without using {g:his|her} hands, slowly, as if checking that the knees still agree.",
		"drops onto {g:his|her} heels and comes back up, three times, each slower than the last, hands never touching the ground.",
	},
	["cls.rogue.muse.w29.limber.003"] = {
		"Land on the front of the foot and let the knees fold like a hinge. The ground should learn I arrived only after I've left it.",
		"A jump is two problems: the leap and the landing. The leap is easy. The landing is where the knees earn their keep.",
		"Soft knees, front of the foot, and let the landing travel up through the legs like a shrug.",
	},
	["cls.rogue.muse.w29.limber.004"] = {
		"The quickness drains in a few moves and creeps back while I stand there looking idle. I've learned to make the waiting look like a choice.",
		"Three quick moves and the legs are empty. A few counts later they're full again. The trick is never letting anyone see the gap.",
		"Speed isn't a well, it's a cup. Empty it fast, wait while it refills, and look bored doing it.",
	},
	["cls.rogue.muse.w29.limber.005"] = {
		"Not one creak, knees. I mean it.",
		"Hold together, ankles. Just for one more climb.",
		"Quietly, spine. Quietly.",
	},
	["cls.rogue.muse.w29.limber.006"] = {
		"Climbing up, the hands find everything. Climbing down, the feet must find it blind, and feet are terrible at guessing.",
		"Up is the easy half of any climb. Down, I'm feeling for holds with a toe and trusting a stranger's mortar.",
	},
	["cls.rogue.muse.w29.limber.007"] = {
		"laces one boot while standing on the other foot, unhurried, and does not wobble once.",
		"balances on one leg to tighten a boot strap, the raised knee steady as a shelf.",
	},
	["cls.rogue.muse.w29.limber.008"] = {
		"If the head fits, the rest can be argued through. Shoulders turn sideways, hips follow, and pride waits outside.",
		"Narrow gaps are a matter of order: head, one shoulder, then the other, then a great deal of wriggling no one should ever see.",
	},
	["cls.rogue.muse.w29.limber.009"] = {
		"Anyone can run. Stopping dead on a loose floor without skidding, that's the part the legs have to learn.",
		"Speed is cheap. Stopping in one step, with nothing sliding and nothing scraping, is what costs.",
		"The faster the run, the more the stop costs. I spend half my practice on the last step.",
	},
	["cls.rogue.muse.w29.limber.010"] = {
		"turns on the ball of one foot, a full half circle, and ends facing the other way without a scuff.",
		"pivots in place so neatly that the dust under {g:his|her} boot barely shifts.",
	},
	["cls.rogue.muse.w29.limber.011"] = {
		"My legs still don't trust me. Every jump, they wait half a moment to see whether I'm serious.",
		"The body hasn't caught up with the trade yet. I know where to put my feet; my feet are still thinking it over.",
	},
	["cls.rogue.muse.w29.limber.012"] = {
		"Thousands of crouches, and my knees have opinions about every one of them. They still bend. They simply complain in more detail.",
		"The knees remember every rooftop and every ditch. They still do the work; they just keep a longer list of grievances.",
	},
	["cls.rogue.muse.w29.limber.013"] = {
		"I can do a cartwheel. In this whole trade it has been useful exactly never.",
		"Yes, I can walk on my hands. No, it has never once helped.",
	},
	["cls.rogue.muse.w29.limber.014"] = {
		"Give me a fence rail and I'll walk along the top of it instead of the path beside it. Not to show off. Balance goes stale if you don't feed it.",
		"A narrow beam calls to my feet the way a kitchen door calls to a stray. I walk it every time, because balance is a thing that rusts.",
	},
	["cls.rogue.muse.w29.limber.015"] = {
		"rolls {g:his|her} spine upright one bone after another, as if stacking coins, and ends perfectly straight.",
		"straightens slowly from a stoop, vertebra by vertebra, until the head arrives last.",
	},
	["cls.rogue.muse.w29.limber.016"] = {
		"Hanging by the fingers is a matter of counting. Ten honest fingers buy a while. Nine buy less. With eight, I'd better have found the next hold.",
		"Fingertips on a ledge: I give them a number and I keep to it. When the number runs out, I'd better be somewhere with a floor.",
		"A ledge doesn't care how brave I am. It cares how long my fingers last, and I'd better know that number before I hang.",
	},
	["cls.rogue.muse.w29.limber.017"] = {
		"Downhill is where the legs try to run ahead without me. Short steps, knees soft, and never trust the promises of loose gravel.",
		"Running down a slope, the body wants to fall and call it speed. I keep my steps small and my knees loose and let it believe it's in charge.",
	},
	["cls.rogue.muse.w29.limber.018"] = {
		"leans against the nearest upright as though nothing in the world could hurry {g:him|her}, weight on one heel, the other foot ready.",
		"props a shoulder against a post, a picture of idleness, though the knees are never quite locked.",
	},
	["cls.rogue.muse.w29.limber.019"] = {
		"Everything quiet starts in the hips. Stiff hips mean short steps, and short steps mean noise. So the hips get stretched, every chance I have.",
		"People think it's the feet. It's the hips. Loose hips, long soft steps; tight ones, and I walk like a chair being dragged.",
	},
	["cls.rogue.muse.w29.limber.020"] = {
		"My feet know steps my head forgot learning. Somewhere along the way the body started keeping its own notes.",
		"Half of what I can do, I can't explain. The body learned it and kept the lesson to itself.",
	},
	["cls.rogue.muse.w29.limber.021"] = {
		"practices a standing jump, lands it softly, and does it twice more for no reason anyone could see.",
		"hops lightly from foot to foot, then springs straight up from a standstill and comes down without a scuff.",
	},
	["cls.rogue.muse.w29.limber.022"] = {
		"A rope is a ladder that wants to spin. Lock it between the feet, let the legs do the lifting, and keep the arms for the last stretch.",
		"Arms tire on a rope long before legs do. The ones who climb with their shoulders find that out halfway up.",
	},
	["cls.rogue.muse.w29.limber.023"] = {
		"Stretch first. Regret less.",
		"A moment of stretching saves a week of limping.",
	},
	["cls.rogue.muse.w29.limber.024"] = {
		"Elbows are the clumsiest things I own. They find every doorframe, every shelf, every jar on every shelf.",
		"Keep the elbows in. Half the clatter in this trade comes from elbows wandering off on their own.",
	},
	["cls.rogue.muse.w29.limber.025"] = {
		"draws slow circles with one ankle, then the other, as though tracing letters with the toes.",
		"sits and works each ankle round in a slow circle, frowning slightly at the one that clicks.",
	},
	["cls.rogue.muse.w29.limber.026"] = {
		"Before any drop I measure it in my own heights. Once is nothing. Twice, the knees want a word. Three times, I go looking for another way down.",
		"Every drop has a price in knees. I've learned to read it before I jump, not after, when the bill arrives.",
		"Jumping down is free. Landing is paid for in knees, and the knees never give credit.",
	},
	["cls.rogue.muse.w29.limber.027"] = {
		"After a hard burst my lungs work like a forge bellows, and I make myself breathe through the nose so no one hears the bill being paid.",
		"The legs refill faster than the lungs. I stand very still, mouth shut, and let the breath come back without telling anyone.",
	},
	["cls.rogue.muse.w29.limber.028"] = {
		"No one pays me to stay fit. But a knee that fails on a ledge costs more than any trainer, so I do the dull exercises and grumble.",
		"Fitness, in this trade, is mostly boredom: the same deep knee bends, the same slow stretches, the same hanging from a beam until the fingers object.",
	},
	["cls.rogue.muse.w29.limber.029"] = {
		"lowers {g:himself|herself} to the ground for a short set of push-ups on the fingertips, then stands again with the air of having been elsewhere.",
		"does a few slow push-ups on spread fingertips, unhurried, and rises dusting off {g:his|her} palms.",
	},
	["cls.rogue.muse.w29.limber.030"] = {
		"A small body hides more easily; a long one reaches further. Whatever shape I was given, the trade finds a way to use it and a way to complain about it.",
		"Every frame has its gaps to slip through and its ledges out of reach. I stopped wishing for another shape and learned the one I have.",
	},
	["cls.rogue.muse.w29.limber.031"] = {
		"I can walk backward across a room without looking. A strange skill to be proud of, and I'm enormously proud of it.",
		"Backing away without a glance behind takes practice: the heel feels, the toes decide, the eyes stay where they're needed.",
	},
	["cls.rogue.muse.w29.limber.032"] = {
		"There's a moment, right after a burst, when the legs are empty and everything depends on nobody noticing. I've grown fond of it the way one grows fond of a bad tooth.",
		"The quickness always comes back. Never when I want it, always a few counts later, like a friend who's unreliable but honest.",
	},
	["cls.rogue.muse.w29.limber.033"] = {
		"Up, and gently.",
		"Feet, don't fail me. Hands, don't drop me.",
	},
	["cls.rogue.muse.w29.limber.034"] = {
		"rubs a pinch of dust between {g:his|her} palms out of habit, as climbers do, then seems to notice there is nothing to climb.",
		"dries {g:his|her} palms on {g:his|her} trouser legs, a climber's habit, though nothing about the moment calls for climbing.",
	},
	["cls.rogue.muse.w29.limber.035"] = {
		"Crawling is an art nobody admires. Belly low, elbows doing the rowing, and the whole time hoping no one walks in.",
		"Under a cart, under a table, under a fence: the body learns to go flat as a letter slid under a door.",
	},
	["cls.rogue.muse.w29.limber.036"] = {
		"When I truly run, flat out, it lasts only a short while and it uses everything. Afterward the legs feel borrowed, and the lender wants them back.",
		"A real dash, the kind that smears the world at the edges, is a short loan. The legs pay it back slowly, with interest.",
	},
	["cls.rogue.muse.w29.limber.037"] = {
		"Forearms are where a climb ends. The fingers would go on forever; it's the meat behind them that gives out first.",
		"My forearms are always a little tighter than I'd like. They hold up everything else: me on a ledge, me in a doorway, me on a rope.",
	},
	["cls.rogue.muse.w29.limber.038"] = {
		"settles cross-legged, back straight, and stays that way, unbothered, long past the point where most knees would have lodged a complaint.",
		"sits back on {g:his|her} heels in the manner of those who wait for a living, and looks as comfortable as anyone on a cushion.",
	},
	["cls.rogue.muse.w29.limber.039"] = {
		"Quick, quick, quick, then a little pause while I pretend to study my fingernails. People think the pause is style. It's the legs filling up.",
		"Three moves fast and one slow: that slow one isn't elegance, whatever anyone thinks. It's the account being topped up.",
	},
	["cls.rogue.muse.w29.limber.040"] = {
		"Decide on the run-up. Never on the edge.",
		"Doubt belongs before the jump. On the edge, it only trips you.",
	},
	["cls.rogue.muse.w29.limber.041"] = {
		"stands on the toes for a long moment, heels lifted and not a sway in the body, then sinks back down without a sound.",
		"rises onto tiptoe and holds there, perfectly balanced, as though listening for something with the feet.",
	},
	["cls.rogue.muse.w29.limber.042"] = {
		"My toes do half the work and get none of the thanks. They grip, they test, they feel the floor through the leather. I wiggle them now and then, just to say I've noticed.",
		"Thin soles, so the toes can read the ground. They are the only part of me that does any reading on the job.",
	},
	["cls.rogue.muse.w29.limber.043"] = {
		"I swim like a sack of tools. Nobody needs to see that.",
		"In water, every bit of my quickness sinks. Please don't watch.",
	},
	["cls.rogue.muse.w29.limber.044"] = {
		"I sit on the front edge of every chair, feet tucked under me. A proper slouch takes two moves to get out of, and I only ever want to spend one.",
		"Deep chairs are traps with cushions. I perch, weight forward, so that standing up is a single motion and not a negotiation.",
	},
	["cls.rogue.muse.w29.limber.045"] = {
		"Knowing exactly how far my arm reaches is worth more than a longer arm. I measure it against shelves and lintels without meaning to.",
		"My reach is a number I keep in my fingers. Every shelf, every beam, every high latch gets measured against it, out of habit.",
	},
	["cls.rogue.muse.w29.limber.046"] = {
		"Windows go feet first or head first, never belly first. Belly first is how people get stuck halfway, waving their legs at the sky.",
		"A window is a door with ambitions. Go through it sideways, one leg, the body, the other leg, and keep the hands free for the sill.",
	},
	["cls.rogue.muse.w29.limber.047"] = {
		"folds forward to touch {g:his|her} toes, holds it, and comes up slowly, wincing only a little.",
		"bends double, palms flat beside the boots, and stays folded there for a slow count before unrolling.",
	},
	["cls.rogue.muse.w29.limber.048"] = {
		"Mind the shoulder. It does all the hanging and none of the mending.",
		"Shoulders. Treat them kindly; they hold me up when nothing else does.",
	},
	["cls.rogue.muse.w29.limber.049"] = {
		"snatches a fly out of the air, considers the closed fist for a moment, and lets it go again.",
		"closes a hand around a passing fly without seeming to look, then opens it and watches the fly leave, slightly offended.",
	},
	["cls.rogue.muse.w29.limber.050"] = {
		"lets a pebble roll off the back of {g:his|her} hand and catches it again before it can reach the ground.",
		"tosses a small stone up, lets it drop past the hip, and plucks it out of the air at the last moment, twice.",
	},
	["cls.rogue.muse.w29.limber.051"] = {
		"Catching a ledge is the easy part. Then comes the pull: fingers, wrists, elbows, chest over the lip, and never a kick, because kicking scrapes.",
		"The hands get me to the edge; the stomach gets me over it. Nobody warns you that climbing is mostly a matter of the belly.",
	},
	["cls.rogue.muse.w29.mask.001"] = {
		"The secret of a disguise is one loud detail. Give them a limp or a feathered hat, and they'll remember that instead of me.",
		"Witnesses describe the oddest thing they saw. So I hand them something odd to keep, and leave it behind at the next corner.",
	},
	["cls.rogue.muse.w29.mask.002"] = {
		"The hard part of being someone else is the small choices. Whether they'd laugh at a bad joke. Which foot they'd lead with on a stair.",
		"Anyone can change clothes. The trouble is knowing whether this other person would say thank you, or apologize, or neither.",
	},
	["cls.rogue.muse.w29.mask.003"] = {
		"Sometimes I wear a face so long I forget to take it off. Then someone says my own name and I flinch.",
		"After a long stretch of being somebody else, my real name sounds like a stranger calling across a road.",
	},
	["cls.rogue.muse.w29.mask.004"] = {
		"I've lost count of which version of me is the real one. I suspect it's the one who worries about it.",
		"So many faces, and only one of them lies awake wondering which face it is. Probably that one's me.",
	},
	["cls.rogue.muse.w29.mask.005"] = {
		"A mask fits a little worse the longer it's worn. They're made for an afternoon, not a season.",
		"False faces chafe. Keep one on past its time and it starts to pinch in places you didn't know you had.",
	},
	["cls.rogue.muse.w29.mask.006"] = {
		"A false name is easy to give and hard to answer to. The trick is choosing one I'd actually turn round for.",
		"Pick a borrowed name that starts like your own. When you begin to say the wrong one, your mouth is already halfway right.",
	},
	["cls.rogue.muse.w29.mask.007"] = {
		"Most of a disguise is confidence. Walk in as if you were sent for, and everyone assumes someone sent for you.",
		"Look expected. People will invent the reason you're there and defend it for you if anyone asks.",
	},
	["cls.rogue.muse.w29.mask.008"] = {
		"Looking lost is the oldest trick I know. It gets me into places, out of trouble, and now and then to the front of a queue.",
		"A puzzled frown and a wrong turn open more doors than any key. Nobody questions someone who plainly wants directions.",
	},
	["cls.rogue.muse.w29.mask.009"] = {
		"My conscience never stops me. It just follows me around afterward, asking questions.",
		"I have a conscience. It doesn't do much in the moment; it waits until I'm sitting down, and then it clears its throat.",
	},
	["cls.rogue.muse.w29.mask.010"] = {
		"The worst of lying for a living is that kindness starts to look like another trick. Even my own.",
		"I've played at warmth so often that when I truly feel it, I check it for seams like any other costume.",
	},
	["cls.rogue.muse.w29.mask.011"] = {
		"I'm braver when nobody knows my name. Being anonymous lends a person courage they never paid for.",
		"Under a false name I'm bolder than I've any right to be. The real me would never have tried half of it.",
	},
	["cls.rogue.muse.w29.mask.012"] = {
		"Nerves are always at their worst before, never during. If I could start every job halfway through, I'd be fearless.",
		"The waiting is the frightening part. Once my hands are busy, the fear has nowhere to sit.",
	},
	["cls.rogue.muse.w29.mask.013"] = {
		"Walking away is a kind of nerve too. Anyone can follow a bad plan to the end. It takes spine to stop.",
		"There's a courage nobody admires: turning round when it's gone wrong, with everyone watching you give up.",
	},
	["cls.rogue.muse.w29.mask.014"] = {
		"I talk to myself more than I'd admit. Somebody has to hear about the clever parts.",
		"My best audience is me, muttering. Tough crowd, but fair.",
	},
	["cls.rogue.muse.w29.mask.015"] = {
		"Solitude suits me. It's the only company that never asks where I've been.",
		"Being alone is restful. Nobody wants an account of my afternoon.",
	},
	["cls.rogue.muse.w29.mask.016"] = {
		"Some people are lonely among others. I'm the reverse: lonely only when someone looks straight at me and waits for the truth.",
		"Company I can manage. What empties me out is a steady, patient look from someone who'd honestly like to know me.",
	},
	["cls.rogue.muse.w29.mask.017"] = {
		"I'll dress plain for anyone, but my gloves are very good. Nobody looks at gloves. I know, and that's enough.",
		"One small vanity: fine gloves under a dull sleeve. No one has ever noticed them, which is half the pleasure.",
	},
	["cls.rogue.muse.w29.mask.018"] = {
		"I like being clever more than I like being rich. It's an expensive preference.",
		"Give me the choice between a fat purse and a neat solution, and I'll pick wrong every time, smiling.",
	},
	["cls.rogue.muse.w29.mask.019"] = {
		"Nobody will ever praise my best work. So I praise it myself, quietly, and I'm a very generous critic.",
		"My finest moments get one review, and it's always glowing. I write it.",
	},
	["cls.rogue.muse.w29.mask.020"] = {
		"What I want is simple: a door with a lock only I can open, and a chair behind it.",
		"Someday, a small room with one way in, one key, and nobody else's secrets in it. That's all.",
	},
	["cls.rogue.muse.w29.mask.021"] = {
		"Someday I'd like to be known by one person. Not famous. Just known, all the way down.",
		"I don't need a crowd that knows my name. One person who knows the rest of me would do.",
	},
	["cls.rogue.muse.w29.mask.022"] = {
		"I want to see everything there is to see, and be seen by almost none of it.",
		"All of it, every road and every room, looked at closely and left exactly as I found it. That's my ambition.",
	},
	["cls.rogue.muse.w29.mask.023"] = {
		"I'm not after gold, or fame, or revenge. I simply like the work. That's the embarrassing truth.",
		"People expect a grand reason. There isn't one. I enjoy this, and I'd rather they didn't know.",
	},
	["cls.rogue.muse.w29.mask.024"] = {
		"Freedom, to me, is a pack I can lift with one hand and nobody who'd know where to look for me.",
		"Own little, owe less, tell no one the road. As far as I can tell, that's what free means.",
	},
	["cls.rogue.muse.w29.mask.025"] = {
		"I lie to everyone but myself. That's the rule. Some days it's the only one I manage to keep.",
		"The lies I tell myself are the dangerous ones. They're the only lies nobody else is checking.",
	},
	["cls.rogue.muse.w29.mask.026"] = {
		"Witnesses remember height, but height is mostly posture. I can lose a hand's width just by looking disappointed.",
		"Slump the shoulders, bend a knee a little, and the tall stranger everyone described simply never existed.",
	},
	["cls.rogue.muse.w29.mask.027"] = {
		"Age is the easiest disguise. Stoop a little, slow down, and the young stop seeing you entirely.",
		"Add a bent back and a hitch in your step, and people step politely round you without a glance.",
	},
	["cls.rogue.muse.w29.mask.028"] = {
		"Nobody looks twice at someone apologizing. I keep a good apology ready, the way others keep a spare knife.",
		"A sorry, a bow, a step back. Best tool I carry, and nobody ever searches me for it.",
	},
	["cls.rogue.muse.w29.mask.029"] = {
		"Smile at the guard. Not too much. A wide smile is a question; a nod is an answer.",
		"Give a sentry a nod, never a grin. Grins make people wonder what's funny.",
	},
	["cls.rogue.muse.w29.mask.030"] = {
		"I keep a face for merchants, a face for guards and a face for strangers on the road. The one for myself I'm still working on.",
		"I've a whole wardrobe of expressions for other people. Alone, I never know which one to put on.",
	},
	["cls.rogue.muse.w29.mask.031"] = {
		"Courtesy is the best mask there is. Say please and thank you, and people forget to wonder who you are.",
		"Good manners are a hood nobody notices. Hold a door, mind your elbows, and you're simply 'that polite one'.",
	},
	["cls.rogue.muse.w29.mask.032"] = {
		"Pity is a fine disguise. Look a little shabby and a little sorry, and people look away out of good manners.",
		"Nothing turns a gaze aside like mild misery. It works so well that I feel guilty every time.",
	},
	["cls.rogue.muse.w29.mask.033"] = {
		"There are things I won't do for any price. The list is short, and I never read it aloud, in case someone makes an offer.",
		"I do have limits. I keep them to myself, mostly so nobody tries to buy them.",
	},
	["cls.rogue.muse.w29.mask.034"] = {
		"Guilt is only curiosity about the other person's side of things, arriving late.",
		"Remorse is a slow messenger. It turns up long after, carrying the other person's view of what happened.",
	},
	["cls.rogue.muse.w29.mask.035"] = {
		"Regret keeps odd company. It never comes over the big things; it comes over something small, a word, someone's surprised look.",
		"What troubles me later is never what I'd expect. A shrug, a thank you I didn't deserve, the trifles stick.",
	},
	["cls.rogue.muse.w29.mask.036"] = {
		"What frightens me isn't being caught. It's being caught by someone who looks disappointed rather than angry.",
		"Anger I can dodge. A quiet, let-down look from someone who expected better is the thing I have no answer for.",
	},
	["cls.rogue.muse.w29.mask.037"] = {
		"My oddest fear is the ordinary kind: that one day I'll walk into a room with nothing at all to hide, and not know what to do with my hands.",
		"I'm afraid of very few things. Honest questions, asked kindly, are one of them.",
	},
	["cls.rogue.muse.w29.mask.038"] = {
		"A mask is just a face with better manners.",
		"Masks? Everyone wears one. Mine's simply better made.",
	},
	["cls.rogue.muse.w29.mask.039"] = {
		"I'm exactly who I say I am. This week, anyway.",
		"Of course that's my name. For now.",
	},
	["cls.rogue.muse.w29.mask.040"] = {
		"Conscience? I've got one. It's small, but it bites.",
		"Yes, there's a conscience in here somewhere. Little thing. Sharp teeth.",
	},
	["cls.rogue.muse.w29.mask.041"] = {
		"I'd give you my real name, but you haven't earned it. Frankly, neither have I.",
		"My real name? Not for sale. Not even to me, some days.",
	},
	["cls.rogue.muse.w29.mask.042"] = {
		"Curiosity's a bad habit. I take very good care of mine.",
		"They say curiosity gets people into trouble. Mine has excellent taste in trouble.",
	},
	["cls.rogue.muse.w29.mask.043"] = {
		"Ask me anything. I'll answer something.",
		"Go ahead, question me. You'll get an answer. Possibly yours.",
	},
	["cls.rogue.muse.w29.mask.044"] = {
		"mutters a name, then a second one, as if testing which of the two sounds more believable.",
		"tries a few names under {g:his|her} voice, discarding them one by one like coats that don't fit.",
	},
	["cls.rogue.muse.w29.mask.045"] = {
		"runs through a grin, a frown and a look of mild confusion in quick succession, like a musician practicing scales.",
		"practices a look of honest surprise, the sort that would satisfy any guard, and seems rather pleased with it.",
	},
	["cls.rogue.muse.w29.mask.046"] = {
		"shifts {g:his|her} posture by small degrees, taller, then humbler, then nothing in particular, trying on strangers like coats.",
		"tries out a stoop, then a swagger, then settles somewhere in between, as if choosing who to be next.",
	},
	["cls.rogue.muse.w29.mask.047"] = {
		"checks {g:his|her} reflection in a polished buckle and permits {g:himself|herself} a small, vain nod.",
		"catches sight of {g:his|her} own face in a bit of polished metal, adjusts a strand of hair, and looks away a little too quickly.",
	},
	["cls.rogue.muse.w29.mask.048"] = {
		"picks at a loose thread on {g:his|her} glove, frowns, then decides the glove is too good to ruin and leaves it be.",
		"smooths a crease from {g:his|her} sleeve with surprising care for someone who dresses to be overlooked.",
	},
	["cls.rogue.muse.w29.mask.049"] = {
		"goes still for a moment, head slightly tilted, like someone checking whether a conscience has anything to add.",
		"pauses mid-thought with a faint wince, as though some small inner voice had cleared its throat.",
	},
	["cls.rogue.muse.w29.mask.050"] = {
		"flips a coin to settle some question, catches it, and pockets it without looking, the answer apparently already known.",
		"tosses a coin, slaps it onto the back of a hand, and does not lift the hand to look.",
	},
	["cls.rogue.muse.w29.mask.051"] = {
		"rehearses a short story under {g:his|her} voice, changing one small detail each time until it sits right.",
		"murmurs the same few sentences over and over, adjusting a word here, a pause there, polishing an alibi.",
	},
	["cls.rogue.muse.w29.mask.052"] = {
		"lets {g:his|her} shoulders drop and {g:his|her} gaze go dull, and in a moment becomes someone hardly worth a second look.",
		"wipes all interest from {g:his|her} face at once, like chalk from a slate, leaving a perfectly uninteresting stranger.",
	},
	["cls.rogue.muse.w29.mask.053"] = {
		"laughs once, softly, at some private joke, and plainly does not intend to share it with anyone.",
		"chuckles to {g:himself|herself} at nothing anyone else could see, then composes {g:his|her} face as if caught.",
	},
	["cls.rogue.muse.w29.mask.054"] = {
		"says a few words in a borrowed accent, frowns at the result, and tries them again a shade lower.",
		"repeats a simple greeting in three different accents, apparently unhappy with all of them.",
	},
	["cls.rogue.muse.w29.mask.055"] = {
		"ticks off points on {g:his|her} fingers, with the look of someone keeping several stories straight at once.",
		"counts something on {g:his|her} fingers, loses track, and begins again from the thumb, frowning: names, perhaps, or versions.",
	},
	["cls.rogue.muse.w29.mask.056"] = {
		"hums a few bars of something cheerful, stops abruptly, and looks around as if caught being someone else.",
		"begins to whistle, thinks better of it, and resumes the expression of a person who has never whistled in {g:his|her} life.",
	},
	["cls.rogue.muse.w29.mask.057"] = {
		"smooths {g:his|her} hair with a quick hand, then deliberately musses it again: tidy, apparently, is memorable.",
		"straightens {g:his|her} collar, considers, and puts it crooked again, as if neatness were a risk worth avoiding.",
	},
	["cls.rogue.muse.w29.mask.058"] = {
		"rolls a small pebble between two fingers, slowly, until whatever was nagging at {g:him|her} seems to go quiet.",
		"worries at a smooth little stone in one palm, a small private ritual for steadying the nerves.",
	},
	["cls.rogue.muse.w29.mask.059"] = {
		"rubs both hands over {g:his|her} face, slowly, like someone taking off a mask that has been worn too long.",
		"presses the heels of {g:his|her} hands to {g:his|her} eyes for a moment, and lowers them with a plainer, wearier face.",
	},
	["cls.rogue.muse.w29.mask.060"] = {
		"practices a warm, forgettable 'thank you' under {g:his|her} voice, the tone of a good customer nobody will remember.",
		"murmurs a few pleasantries to nobody, testing them for exactly the right amount of dull.",
	},
	["cls.rogue.muse.w29.mask.061"] = {
		"Every new face I learn to wear teaches me something about the people who wear it for real. That part I didn't expect.",
		"Pretend to be a tired porter long enough and you start to understand tired porters. It's an odd way to grow kinder.",
	},
	["cls.rogue.muse.w29.mask.062"] = {
		"Still learning which faces to put on and when. Mostly I put on the wrong one, then apologize in the right one.",
		"So far my disguises fool a mule and one very tired innkeeper. It's a start.",
	},
	["cls.rogue.muse.w29.mask.063"] = {
		"The trick to nerve is deciding beforehand. Then, when the moment comes, there's nothing left to argue about.",
		"I make the choice early, in calm, and leave the frightened version of me no vote.",
	},
	["cls.rogue.muse.w29.orc.001"] = {
		"For generations an orc who struck from hiding was spoken of the way one speaks of a thief at a feast. I chose the craft anyway, and I carry that old frown with it.",
		"The clans of old met their enemies face to face, howling. A hidden blade earned no songs among them, and some elders still look at mine as if it smelled.",
		"My people prized the charge and the open challenge. Choosing the hidden way means carrying a little of their disapproval, and I've made room for it in my pack.",
	},
	["cls.rogue.muse.w29.orc.002"] = {
		"Around the fires the elders still argue whether a scout's work is honorable. They argue it loudly, which is how I always know where they're sitting.",
		"Is the hidden road an honorable one? Orc elders have argued it for as long as anyone remembers, and the arguing has never stopped them asking a scout what lies ahead.",
		"Half the clans think a scout's blade is cowardly and the other half think it's clever. All of them want the scout's news first.",
	},
	["cls.rogue.muse.w29.orc.003"] = {
		"Those who came out of the internment camps say the first lesson there was how to go unnoticed by the guards. Thrall freed the orcs from the walls. The lesson stayed, and some of us made a trade of it.",
		"In the camps, the survivors say, the orc the guards forgot was the orc who ate. Thrall broke those walls; the knack of being forgotten outlived them.",
	},
	["cls.rogue.muse.w29.orc.004"] = {
		"Orgrimmar keeps its warriors in the Valley of Honor and its rogues down in the Cleft of Shadow. Nobody had to write the opinion down; they built it.",
		"Honor gets a valley with open sky. My kind gets a crack in the rock. Orgrimmar's builders made their feelings plain.",
		"Warriors train up where everyone can see them. Rogues train in the Cleft, where nobody has to. Orgrimmar is honest about its tastes.",
	},
	["cls.rogue.muse.w29.orc.005"] = {
		"folds {g:his|her} broad shoulders inward and lowers {g:his|her} head, making an orc's frame take up as little of the world as it can manage.",
		"draws the heavy orc shoulders in and down, a big body practicing, as it often does, how to be a smaller one.",
	},
	["cls.rogue.muse.w29.orc.006"] = {
		"No orc will ever be small. So I don't try to be small; I try to be still. A boulder nobody looks at twice is as good as a pebble.",
		"Big shoulders don't fold away. What I can do is stop moving them, and a motionless orc turns out to be just another lump of the landscape.",
	},
	["cls.rogue.muse.w29.orc.007"] = {
		"Every orc is raised to let the war cry out. Keeping it behind the teeth, where it rattles and wants to leave, is the hardest discipline of this trade for one of my people.",
		"The cry is in an orc's throat from the first fight. A rogue of the Horde learns to swallow it and keep it for later, when it can do some good.",
		"Under my ribs a war cry is always waiting. Most days I sit on it like a lid on a pot.",
	},
	["cls.rogue.muse.w29.orc.008"] = {
		"Leather, not mail. Yes, I heard the grunts laughing. They laugh louder than they walk, and they walk very loudly.",
		"Skin for cowards, the grunts call leather. Fine. Cowards hear them coming from three hills away.",
	},
	["cls.rogue.muse.w29.orc.009"] = {
		"A wolf stalks low and silent for a long time before it ever howls. My people always loved the howl. I took the other part of the lesson.",
		"Orcs have ridden wolves for longer than they've had a Horde. Watch one hunting and the whole craft is there: belly low, ears forward, and the howl kept for afterward.",
		"Wolves taught the orcs to ride. They could have taught us to hunt quietly too, if anyone had been willing to listen past the howling.",
	},
	["cls.rogue.muse.w29.orc.010"] = {
		"Thrall's Horde is new and surrounded. It needs scouts, messengers and quiet hands as much as it needs axes. That's where an orc like me earns a place.",
		"A young Horde with enemies on every border can't win everything by charging. Somebody has to look first. The Warchief knows it, even if the old warriors grumble.",
	},
	["cls.rogue.muse.w29.orc.011"] = {
		"The word 'shadow' sits badly with older orcs. The last time our people trusted something called a Shadow Council, it sold us to demons.",
		"Mention shadows to an orc who remembers the old Horde and watch the face close. The warlocks of the Shadow Council made that word dirty long before any rogue used it.",
	},
	["cls.rogue.muse.w29.orc.012"] = {
		"Honor, as I keep it, lives in the word I give and the ones I spare. Where the blade happens to land was never part of the bargain.",
		"Orc honor has room in it for me, if you read it right. Keep faith with your own, spare the helpless, pay your debts. Nothing in it says 'from the front'.",
		"My edge has no rules about angles. My word does have rules, and among orcs that's the part that counts.",
	},
	["cls.rogue.muse.w29.orc.013"] = {
		"Nobody lowers their voice around a peon hauling lumber. Make friends with the peons first, chieftains later.",
		"Peons are the best-informed orcs alive. Everywhere, ignored, hearing every word. I admire them professionally.",
	},
	["cls.rogue.muse.w29.orc.014"] = {
		"knocks a little red dust out of the seams of {g:his|her} boots, the dust of Durotar that never quite leaves an orc's gear.",
		"brushes at a stain of red Durotar earth worked deep into the leather at one knee, and gives up on it with a grunt.",
	},
	["cls.rogue.muse.w29.orc.015"] = {
		"Strong doesn't have to mean loud. Took me a while to convince my own feet.",
		"Green skin, light feet. Go on, laugh. I'll be gone before you're done.",
	},
	["cls.rogue.muse.w29.orc.016"] = {
		"The old Horde had its spies, the stories say, and one of them was half orc and trusted by nobody. I think of her sometimes when the warriors look at me sideways.",
		"There are tales of a half-orc spy in the days of the first war, used by every side and loved by none. The tale is old. The sideways looks it describes are not.",
	},
	["cls.rogue.muse.w29.orc.017"] = {
		"Orc fingers were made for an axe haft, not a lockpick. Teaching mine to feel a pin give was slow, and every stubborn chest still feels like a small win.",
		"A pick looks like a toothpick in an orc's hand. The lock doesn't care about the size of the hand, only about how patient it is.",
	},
	["cls.rogue.muse.w29.orc.018"] = {
		"rests {g:his|her} heavy green hands flat on {g:his|her} knees and keeps them there, perfectly still, as though stillness were a muscle in need of training.",
		"sets both big hands flat against {g:his|her} thighs and holds them motionless for a long count, an orc teaching restless strength to wait.",
	},
	["cls.rogue.muse.w29.orc.019"] = {
		"Thrall grew up among humans and learned their way of reading a battlefield before choosing one. The Warchief knows the worth of knowing first. It's why he listens to scouts.",
		"They say Thrall studied human tactics as a slave and never forgot them. A leader who learned the value of information the hard way gives my trade more respect than the old chieftains did.",
	},
	["cls.rogue.muse.w29.orc.020"] = {
		"Tusks tucked, mouth shut, eyes down. My finest disguise. Convincing, isn't it?",
		"Hide an orc? Easy. Find something bigger and stand behind it.",
	},
	["cls.rogue.muse.w29.orc.021"] = {
		"My people spent years being watched by jailers. Now I watch for the Horde, from places no jailer ever thought to look. I like the turn of that wheel.",
		"Orcs were the watched ones, once, counted like cattle behind walls. Being the one who does the watching feels like a debt paid in the right coin.",
	},
	["cls.rogue.muse.w29.orc.022"] = {
		"Orc stomachs are loud. Before a long wait I eat, every time, because a growl from my belly carries farther than any footstep.",
		"I chew a strip of dried meat before any careful work. An orc's empty belly complains like a sulking wolf, and I can do without the company.",
	},
	["cls.rogue.muse.w29.orc.023"] = {
		"practices a light, rolling walk for a few steps, then hears the old orcish stomp creep back in out of plain habit, and starts over.",
		"tries a few soft-footed steps, hears the familiar heavy fall of an orc heel creep back into the rhythm, and begins afresh with a sigh.",
	},
	["cls.rogue.muse.w29.orc.024"] = {
		"The orcs who served the demons were brave and loud and wrong. Bravery told them nothing. A single quiet scout who'd looked behind the curtain might have saved a world.",
		"Nobody in the old Horde asked what the warlocks were really doing. There was no one whose work was to look. I think about that more than the elders would like.",
	},
	["cls.rogue.muse.w29.orc.025"] = {
		"Sharp ears, green skin, no speeches. The worst orc at a feast and the best one on a scouting trip.",
		"Ask me to howl at a feast and I'll disappoint you. Ask me what's over the next ridge and I won't.",
	},
	["cls.rogue.muse.w29.orc.026"] = {
		"Orcish rage is a fire that wants air. A rogue of my people learns to bank it like coals: low, hidden, still hot enough to use.",
		"The anger every orc knows doesn't leave just because I chose a quiet trade. I fold it small and keep it close, where it warms the hands without lighting the room.",
	},
	["cls.rogue.muse.w29.orc.027"] = {
		"reads the ground ahead with narrowed eyes, as orc trackers do, looking for the bent stalk and the turned stone before anything else.",
		"lowers {g:his|her} head and studies the nearest stretch of earth with a tracker's patience, the orcish way of asking the ground who passed.",
	},
	["cls.rogue.muse.w29.orc.028"] = {
		"A grunt who falls in the front line gets a song. A scout who never comes back gets a shrug. I knew that when I chose, and I chose anyway.",
		"Front-line deaths are sung about in Orgrimmar. Scouts just stop turning up. That's the price of the trade among my people, and I've paid the first part of it in pride.",
		"Warriors die loud and get remembered. Scouts die somewhere far off and get guessed at. I went into this with my eyes open.",
	},
	["cls.rogue.muse.w29.orc.029"] = {
		"Troll rogues laugh at how orcs move. Fair. Next to a troll I look like a cart full of anvils.",
		"The Darkspear in the Cleft move like water poured from a jug. I move like the jug. We've agreed to study each other.",
	},
	["cls.rogue.muse.w29.orc.030"] = {
		"Orcs barter more than they buy. A scout's report is a currency too, and among my people it pays better when it's short.",
		"Say it short, say it true, then stop talking. Orc chieftains want a report the way they want an axe: plain and sharp.",
	},
	["cls.rogue.muse.w29.orc.031"] = {
		"sits with {g:his|her} back to something solid and listens, ears turned, with the stillness of an orc who has decided, for once, not to fill the silence.",
		"settles down without a word, a big green shape gone quiet, listening outward rather than speaking.",
	},
	["cls.rogue.muse.w29.purse.001"] = {
		"Coin sinks. In any purse it gathers in the bottom corner, and that corner is where the fingers go first.",
		"Coins always settle low, in the corner nearest the ground. Fingers learn to go straight there and nowhere else.",
	},
	["cls.rogue.muse.w29.purse.002"] = {
		"Every wolf I've crept up on gave me the same answer: no pockets. Disappointing creatures.",
		"Sooner or later everyone in the trade tries to rob a bear. The bear has no pockets. The bear does, however, have opinions.",
	},
	["cls.rogue.muse.w29.purse.003"] = {
		"rubs thumb against two fingertips, slowly, the way someone tests the fineness of flour.",
		"brushes a palm down the front of a coat hanging nearby, again and again, practicing a touch too faint to stir a cobweb.",
	},
	["cls.rogue.muse.w29.purse.004"] = {
		"Coin, yes. Letters, never. Rings only if the mark is wearing more than one.",
		"Rules for pockets: take the coin, leave the keepsakes, and never the last copper of anyone who has only coppers.",
		"I take what spends. What someone kept for love, a lock of hair, a pressed flower, a little wooden horse, stays where I found it.",
	},
	["cls.rogue.muse.w29.purse.005"] = {
		"Now and then a pocket gives up a battered little junkbox, locked, rusty, rattling. Even thieves carry things they want kept from thieves.",
		"Lift a pocket and out comes a dented little box, locked tight. So the one I robbed was hiding something from people like me. Fair enough.",
	},
	["cls.rogue.muse.w29.purse.006"] = {
		"Shallow pockets, loose flaps, a purse on a single string. People dress as if they want to be robbed.",
		"Tailors are my silent partners. Every shallow pocket is a little gift.",
	},
	["cls.rogue.muse.w29.purse.007"] = {
		"If a hand is ever caught in a pocket, it had better turn into a handshake very quickly.",
		"Getting caught halfway through calls for one move above all: smile, and let the hand become a friendly pat on the arm.",
	},
	["cls.rogue.muse.w29.purse.008"] = {
		"tips a small pile of oddments onto one palm, a wax stub, a single die, a tin whistle, and considers each with grave interest before keeping the die.",
		"picks through a handful of lifted odds and ends, sets aside a cracked marble, and seems oddly fond of it.",
	},
	["cls.rogue.muse.w29.purse.009"] = {
		"Most purses hang from a knot the owner tied once and never looked at again. That knot is the whole lock.",
		"A purse string is a lock nobody thinks of as a lock. Tie it in a lazy knot and you've left the door ajar.",
	},
	["cls.rogue.muse.w29.purse.010"] = {
		"The coin weighs nothing. What I took along with it weighs a little more, and I carry that longer.",
		"Lifting is light work. The light part is the coin. The rest is a small, chilly feeling I've decided to keep, so I never grow careless with it.",
	},
	["cls.rogue.muse.w29.purse.011"] = {
		"The best pocket belongs to someone explaining something. Nobody guards a pocket while they're busy being right.",
		"People arguing are wide open. Pride takes up all the room where caution used to sit.",
	},
	["cls.rogue.muse.w29.purse.012"] = {
		"The pickings from pockets are small. A few coppers, a crust, a cheap ring. Honest work pays better, which is the most embarrassing thing I know.",
		"Empty pocket after pocket and you'll still earn less than one decent bounty. Nobody tells you that at the start.",
	},
	["cls.rogue.muse.w29.purse.013"] = {
		"Looting the fallen is just emptying pockets without the skill. I do it anyway; everyone does. But I don't count it as craft.",
		"Going through a fallen foe's belongings takes no talent at all. A purse lifted from a living one: that's the craft.",
	},
	["cls.rogue.muse.w29.purse.014"] = {
		"Most of what I lift I don't need. I take it to prove my hands still remember. That's not a good reason, and I know it.",
		"Half of what I lift I don't even want. It's the doing that's hard to give up, not the having.",
	},
	["cls.rogue.muse.w29.purse.015"] = {
		"practices on {g:his|her} own pack, slipping a hand under the flap and out again so lightly the buckle never stirs.",
		"lifts a coin from {g:his|her} own pouch without looking, returns it, lifts it again, the way other people drum their fingers.",
	},
	["cls.rogue.muse.w29.purse.016"] = {
		"Lifted coin comes away still holding somebody's warmth. I spend it quickly, before it cools and starts to feel like mine.",
		"A copper fresh from a stranger's pocket keeps their warmth a moment. It's the nearest I come to shaking hands.",
	},
	["cls.rogue.muse.w29.purse.017"] = {
		"Not from anyone at a graveside. Not from anyone counting their coppers twice. Some pockets are sacred, whatever the trainers think.",
		"There's a list of people I don't rob. It's longer than the list of people I do, and I'm told that's bad for business.",
	},
	["cls.rogue.muse.w29.purse.018"] = {
		"Cutting a purse string is crude. Untying it is art. Neither beats the mark who sets the purse down to point at something.",
		"Knives are for amateurs and knots are for artists, but the best purses are the ones put down on a counter for a moment.",
	},
	["cls.rogue.muse.w29.purse.019"] = {
		"So many pockets hold a letter that was never sent. Folded, refolded, soft as cloth at the creases. I put those back.",
		"An unsent letter, worn soft from being taken out and read again. Half the world carries one, I think, and I've never kept one.",
	},
	["cls.rogue.muse.w29.purse.020"] = {
		"Nearly everyone carries a lucky something. A rabbit's foot, a bent nail, a pebble from home. I've never taken one. Stolen luck is the worst kind to carry.",
		"Lucky charms stay in their pockets. Whatever luck there is in the world, I'd rather not have it angry with me.",
	},
	["cls.rogue.muse.w29.purse.021"] = {
		"Count the keys on someone's belt and you know their work. Many small ones: a steward. Three heavy ones: a jailer. One on a cord under the shirt: something personal.",
		"A single key worn on a cord at the neck says more than a whole jangling ring at the hip. The ring guards a storeroom. The cord guards a secret.",
	},
	["cls.rogue.muse.w29.purse.022"] = {
		"Guards carry dice, always. Loaded ones, about half the time. Even the law cheats a little when it's bored.",
		"Look in any guard's pockets and you'll find dice. They're the only people I know who gamble on duty and call it vigilance.",
	},
	["cls.rogue.muse.w29.purse.023"] = {
		"Merchants carry two purses: a thin one to show, and a fat one somewhere awkward. The awkward place is always the same one.",
		"A merchant who pays from a thin purse has a fat one strapped where no respectable person would look. Lucky nobody ever asked me to be respectable.",
	},
	["cls.rogue.muse.w29.purse.024"] = {
		"The poorer the traveler, the more they carry. A whole life in two pockets: that's someone to leave alone.",
		"The rich carry little; they have houses for their things. It's the ones with everything sewn into their coat who have the most to lose.",
	},
	["cls.rogue.muse.w29.purse.025"] = {
		"Scholars' pockets are ink and crumbs. Miners' are grit that never washes out. Soldiers carry a whetstone and something from home.",
		"A cook's apron pocket holds salt and a little knife. A farmer's holds seed, always a few seeds, just in case.",
		"Hunters carry dried meat and a spare bowstring. Clerks carry sealing wax and three kinds of nib.",
	},
	["cls.rogue.muse.w29.purse.026"] = {
		"pats {g:his|her} own pockets in the order a thief would try them, and moves the coin to the last one.",
		"tests {g:his|her} own pockets with a light, thieving touch, then shifts a few coins to a safer seam, unimpressed with the result.",
	},
	["cls.rogue.muse.w29.purse.027"] = {
		"A pocket is just a lock that forgot to lock.",
		"Pockets. Little bags full of trust.",
	},
	["cls.rogue.muse.w29.purse.028"] = {
		"An open purse left on a table makes my fingers itch like a healing cut. I sit on my hands, and it's harder than any lock.",
		"Unattended coin is a test, and I hate the tests I set myself.",
	},
	["cls.rogue.muse.w29.purse.029"] = {
		"laces {g:his|her} fingers together and holds them still, the way someone keeps a restless dog on a short leash.",
		"folds {g:his|her} hands firmly together, as if they had ideas of their own that needed watching.",
	},
	["cls.rogue.muse.w29.purse.030"] = {
		"Ordinary errands are hard. I buy bread like anyone else, and some part of me has already worked out where the baker keeps his takings.",
		"At the baker's I pay, I smile, I count my change. And the whole while, part of me is noting that his till drawer sticks.",
	},
	["cls.rogue.muse.w29.purse.031"] = {
		"The pocket that matters is never the obvious one. Inner seams, a false hem, a boot cuff. People think they're clever, and they're all clever in the same places.",
		"Hidden pockets have a shape. A seam too thick, a hem that hangs wrong. Cloth gossips if you know how to listen.",
	},
	["cls.rogue.muse.w29.purse.032"] = {
		"stitches a narrow pocket inside the lining of a sleeve, with small, even, entirely unremarkable stitches.",
		"bites off a thread and smooths a newly sewn inner pocket flat, so that not even a thief would find it. Especially not a thief.",
	},
	["cls.rogue.muse.w29.purse.033"] = {
		"The day someone lifts my purse, I'll be furious for a moment, and then I'll buy them a drink and ask how.",
		"If anyone ever manages to empty my pocket, I'll be cross for a little while. Then I'll want lessons.",
	},
	["cls.rogue.muse.w29.purse.034"] = {
		"flicks a coin from one sleeve to the other and back, so smoothly that the hands never seem to meet.",
		"palms a coin, shows an empty hand, and produces the coin from the other sleeve, for an audience of nobody.",
	},
	["cls.rogue.muse.w29.purse.035"] = {
		"loosens the drawstring of {g:his|her} own purse, reties it in a knot that is fiddly to undo, and tugs it to be sure.",
		"reties the strings of a belt pouch twice, the second knot stranger than the first, and seems pleased with how awkward it is.",
	},
	["cls.rogue.muse.w29.purse.036"] = {
		"Light fingers, heavy conscience. I'm working on the second one.",
		"Quick hands, slow regrets. The regrets always catch up.",
	},
	["cls.rogue.muse.w29.troll.001"] = {
		"Jungle hunters of my people wait in the branches for half a day for one good moment. The trade the others call new is the oldest thing a troll knows.",
		"Long before anyone called it a rogue's craft, trolls were lying along jungle branches above the trails, waiting. We just never gave it a fancy name.",
	},
	["cls.rogue.muse.w29.troll.002"] = {
		"The Darkspear were driven from island to island before the Warchief found us. A small tribe on the run learns early to strike once and be somewhere else before the answer comes.",
		"Hunted across the sea, outnumbered on every shore. My tribe's whole history is the craft I practice: hit, slip off, live to hit some other time.",
		"Island after island, shore after shore, always the smaller side. Darkspear survival was never about standing firm. It was about not being where the blow landed.",
	},
	["cls.rogue.muse.w29.troll.003"] = {
		"A headhunter of the tribe can stand at the edge of a clearing for hours without a twitch, the elders say. I'm no headhunter. I borrowed the patience anyway.",
		"The Darkspear headhunters are known for their throwing arm. Fewer people notice how long they wait before they throw. That's the part I study.",
	},
	["cls.rogue.muse.w29.troll.004"] = {
		"Trolls throw things well. Spears, axes, knives, insults. The knives are the ones the trainers let me practice on purpose.",
		"A troll's arm is made for throwing, the hunters say, and I've no reason to argue. A knife leaving my hand still feels like the most natural thing I do.",
		"Give a troll anything with a point and a little weight and it'll find a target. I just prefer the ones who never see the hand move.",
	},
	["cls.rogue.muse.w29.troll.005"] = {
		"The loa like a clever hunter better than a loud one, the witch doctors say. I don't ask them for much. I just try to do the kind of work they'd watch with a grin.",
		"Some of the loa are tricksters themselves, so the old stories go. If they're watching my work, I hope at least one of them is laughing.",
	},
	["cls.rogue.muse.w29.troll.006"] = {
		"Doorframes, low branches, tavern beams. My people grow tall, and tall rogues spend half their lives bent at the waist. It turns out to be a very good posture for the work.",
		"Nobody expects someone my height to be the one they didn't notice. A troll's size is a disguise that works backward.",
	},
	["cls.rogue.muse.w29.troll.007"] = {
		"Hood, tusks. Tusks, hood. Every day the same argument.",
		"Whoever designs hoods has never met a troll.",
	},
	["cls.rogue.muse.w29.troll.008"] = {
		"Vol'jin is a shadow hunter, and he trusts the ones who move quietly. When the tribe needs eyes somewhere, it's people like me who go.",
		"Our leader walks with spirits and sees more than he says. A Darkspear rogue serves Vol'jin best the same way: seeing much, saying little.",
	},
	["cls.rogue.muse.w29.troll.009"] = {
		"Watch a raptor stalk. Head level, tail still, every step placed. Trolls have ridden them a long time; some of us also learned to walk like them.",
		"A raptor on the hunt keeps its head perfectly level while the body moves beneath it. I've spent a long while trying to copy that, and I'm close.",
		"Raptors don't charge until the last few strides. Everything before that is a slow, level glide. It's the best lesson in approach I know.",
	},
	["cls.rogue.muse.w29.troll.010"] = {
		"Forest trolls of the old Amani empire fought the elves from the treetops for centuries, the stories say. My tribe isn't Amani, but every troll hears that kind of war in the elders' tales.",
		"In the oldest tales, troll hunters struck the elves from the branches and were gone before the arrows answered. The empires fell. The trick of the branches didn't.",
	},
	["cls.rogue.muse.w29.troll.011"] = {
		"Relax, mon. A troll grinning at you is only a troll grinning at you. Mostly.",
		"Don't mind me, mon. Just somebody tall with long fingers, having a little rest.",
	},
	["cls.rogue.muse.w29.troll.012"] = {
		"Long troll arms reach a belt pouch from a step farther away than anyone expects. Pockets have no idea how far a Darkspear can reach.",
		"A troll can take a purse from a pace and a half off. People guard the space they think is close. Ours is wider.",
	},
	["cls.rogue.muse.w29.troll.013"] = {
		"The tribe's old darts were tipped with jungle poisons long before any vendor sold a vial. When a troll takes up this craft, the hands remember something the head never learned.",
		"Blowpipes and tipped darts are an old troll art, the witch doctors say. The poisons in a rogue's kit are only the newest branch of a very old tree.",
		"Trolls were poisoning darts when other peoples were still sharpening sticks, the witch doctors like to boast. A vial in a rogue's pack is an heirloom of a whole people, of sorts.",
	},
	["cls.rogue.muse.w29.troll.014"] = {
		"Darkspear elders say venom should be handled with respect, clean hands and no audience. I keep all three rules each time a vial comes out.",
		"Poison is no cheat among trolls. It's a hunter's tool, as old as the spear. I coat an edge with the same calm my people bring to a dart.",
	},
	["cls.rogue.muse.w29.troll.015"] = {
		"stretches out one long arm, slowly, as if measuring the distance to something invisible, then draws it back with quiet satisfaction.",
		"reaches out to arm's length, a troll's arm's length, and taps the air there with a fingertip, as if marking where a careless stranger's belt would be.",
	},
	["cls.rogue.muse.w29.troll.016"] = {
		"The Echo Isles sit just off the coast, close enough to see from Sen'jin and out of reach for now. I keep a small plan for them, the way one keeps a knife for a special occasion.",
		"Home is a ring of islands the tribe had to leave. Until we return, the craft is a way of staying ready and keeping busy.",
	},
	["cls.rogue.muse.w29.troll.017"] = {
		"Among trolls, a good trick earns the same laugh as a good hunt. Orcs frown at my craft. My own people just ask how I did it.",
		"Orcs worry over whether the hidden way is honorable. Trolls only want to know whether it worked, and whether it was funny.",
		"Ask an orc about my trade and you'll get a speech on honor. Ask a troll and you'll get a grin and a story about someone's missing sandal.",
	},
	["cls.rogue.muse.w29.troll.018"] = {
		"settles onto {g:his|her} heels, long arms loose, and goes so still that only the slow turning of a tusked face shows {g:he|she} is watching anything.",
		"rests back on {g:his|her} heels with an easy troll patience, hands hanging loose between the knees, face turning slowly to follow nothing in particular.",
	},
	["cls.rogue.muse.w29.troll.019"] = {
		"In Stranglethorn, the stories say, the Gurubashi priests are trying to wake Hakkar. If they manage it, every troll who can move unseen will be needed, and I mean to be ready.",
		"A blood god stirring under Zul'Gurub is a troll problem before it's anyone else's. Of all the tribe's quiet hands, I'd like mine to be among the steadiest.",
	},
	["cls.rogue.muse.w29.troll.020"] = {
		"Patience of a jungle cat, reach of a troll, manners of neither.",
		"Hunters of the tribe say it best: the one who waits is the one who eats.",
	},
	["cls.rogue.muse.w29.troll.021"] = {
		"Troll wounds close fast, and that makes some of my people careless. A good rogue of the tribe ducks anyway, as if the flesh were as slow as anyone's.",
		"Mending quickly is a gift and a trap. The Darkspear who trust it too much stop getting out of the way, and one day the wound is bigger than the gift.",
	},
	["cls.rogue.muse.w29.troll.022"] = {
		"The shadow hunters of the tribe walk between the living and the spirits. My work is plainer than theirs. Still, they're the only ones who never ask me why I chose it.",
		"No spirits whisper to me; the shadow hunters' road isn't mine. But when one of them looks my way, it's with the nod of someone who knows what patience costs.",
	},
	["cls.rogue.muse.w29.troll.023"] = {
		"runs a thumb along one tusk, absently, checking it for chips with the same care {g:he|she} gives an edge.",
		"taps a fingernail against a tusk, listening to the faint click as if it were a lock that might answer.",
	},
	["cls.rogue.muse.w29.troll.024"] = {
		"Orcs gave the Darkspear a home in Durotar, and the tribe repays it with spears. A troll rogue repays it with what the spears can't do: knowing where the enemy sleeps.",
		"The Horde took in a tribe with nowhere left to go. I pay my share of that debt in information, which the Horde is always short of.",
		"Durotar gave my tribe a coast to stand on. I give the Horde a pair of eyes in places its banners can't go.",
	},
	["cls.rogue.muse.w29.troll.025"] = {
		"My people forgive a good trick almost anything. A trick that gets a tribesman killed, never. That's the line I walk.",
		"Clever is admired among trolls; clever at another troll's expense is remembered for a long time. I'm careful which side of that I end up on.",
	},
	["cls.rogue.muse.w29.troll.026"] = {
		"Murlocs drove my tribe off more than one beach, the elders admit, when they think nobody's listening. I learned to respect anything that can sneak up on a troll.",
		"If you want to learn ambush, study murlocs. Nobody likes to admit it, but they've caught the Darkspear napping more times than the tribe would care to count.",
	},
	["cls.rogue.muse.w29.troll.027"] = {
		"I can be quiet in Zandali and in Orcish. Common, I just pretend not to understand.",
		"Silence is the same in every tongue. Even Zandali, and Zandali is a loud tongue.",
	},
	["cls.rogue.muse.w29.troll.028"] = {
		"Jungle teaches you that the hunter in the tree is hunted in turn by something in a taller tree. A troll rogue never forgets to look up.",
		"Sen'jin's hunters say the first rule of an ambush is to check above you for someone with the same idea. I check, every time.",
		"In the jungle, every branch might hold another patient hunter. That's why trolls look up first and down second.",
	},
	["cls.rogue.muse.w29.troll.029"] = {
		"weighs a small knife on one flat palm, tips it toward the fingertips, and nods, the way Darkspear hunters judge a spear before a long throw.",
		"balances a small knife across two long fingers, eyes half closed, judging its throw the way the tribe's hunters judge a spear.",
	},
	["cls.rogue.muse.w29.troll.030"] = {
		"lets a low troll chuckle escape at some private thought, then smothers it behind one long hand with a guilty glance around.",
		"chuckles softly at nothing anyone else can see, a deep, rolling troll sound that {g:he|she} reins in almost at once.",
	},
	["cls.rogue.muse.w29.troll.031"] = {
		"Many Darkspear say a word to the loa before a hunt. I say mine before careful work. It isn't a request, just a way of letting them know where to look.",
		"I mutter a word to the loa now and then, before the hard part. Not asking for help. Just inviting an audience.",
	},
	["cls.rogue.muse.w29.tumbler.001"] = {
		"Picks go back in the roll in the same order every time. Hook, rake, the thin one, the bent one. Reach in without looking and the right one finds my fingers.",
		"I keep my picks in a fixed order, so that a hand groping in the roll never has to think.",
		"Hook first, rake second, the thin one third. A tidy roll is a fast roll.",
	},
	["cls.rogue.muse.w29.tumbler.002"] = {
		"unrolls a strip of leather on one knee, counts the picks inside with a fingertip, and rolls it up again, satisfied.",
		"lays out a row of slender picks, runs a thumb along each one, and puts them away in exactly the same order.",
	},
	["cls.rogue.muse.w29.tumbler.003"] = {
		"Blacksmiths sell skeleton keys now, in silver and gold and rarer metals. A whole craft undercut by a lump of metal and a hammer.",
		"In some forge, a blacksmith is hammering out a key that opens what I open. I try not to take it personally.",
	},
	["cls.rogue.muse.w29.tumbler.004"] = {
		"Engineers open chests with a charge and call it lockpicking. Ask the contents what they think.",
		"Blowing the lid off isn't opening a lock. It's just a very loud way of giving up.",
	},
	["cls.rogue.muse.w29.tumbler.005"] = {
		"The whole trick is the tension. Too much and nothing moves, too little and everything falls back. Most of life, honestly, works the same way.",
		"Light pressure on the turning bar, lighter than seems sensible. Locks punish a heavy hand the way people do.",
	},
	["cls.rogue.muse.w29.tumbler.006"] = {
		"holds a bent pick up to the eye, frowns at it, and coaxes it straight again between two fingernails.",
		"files a burr off the tip of a pick with slow, patient strokes, testing it against a thumb after each one.",
	},
	["cls.rogue.muse.w29.tumbler.007"] = {
		"The worst sound in the trade is a pick snapping inside a lock. Half of it is still in there, and the lock knows it.",
		"Snap a pick in a keyhole and you've given the lock a souvenir, and yourself a long hour of fishing for it.",
	},
	["cls.rogue.muse.w29.tumbler.008"] = {
		"Lockboxes promise so much. A heavy rattle, an ornate lid, and inside: four silver and a ring nobody wants.",
		"Every lockbox rattles like treasure. Most of them are lying.",
		"The prettier the lockbox, the sadder the copper inside. I've stopped letting the engraving excite me.",
	},
	["cls.rogue.muse.w29.tumbler.009"] = {
		"Open it for you? Of course. Tell me first what's inside, so I know it's really yours.",
		"Happy to open it. Just tell me what you hope is in there, for my own amusement.",
	},
	["cls.rogue.muse.w29.tumbler.010"] = {
		"Trainers keep practice locks scratched pale around the keyhole by every pair of clumsy hands they've ever taught.",
		"In some training hall, a practice lock still wears my scratches beside everyone else's.",
	},
	["cls.rogue.muse.w29.tumbler.011"] = {
		"Dwarven locks are heavy and honest: they fight you plainly. Gnomish ones are full of springs that seem to be laughing at you.",
		"Every people builds its locks the way it builds everything else. Dwarves make them stubborn, gnomes make them clever, goblins make them cheap and sell the key separately.",
	},
	["cls.rogue.muse.w29.tumbler.012"] = {
		"runs a fingertip around the seam of a lid before touching the lock, feeling for a wire, a needle, anything that shouldn't be there.",
		"peers into a keyhole at a slant, the way one might look down a well, before letting any tool go near it.",
	},
	["cls.rogue.muse.w29.tumbler.013"] = {
		"A needle hidden in a keyhole is the meanest little idea anyone ever had. Somebody sat down and decided to hurt whoever came after.",
		"Chests with needles in the lock offend me more than chests with guards. The guard, at least, has to stay awake.",
	},
	["cls.rogue.muse.w29.tumbler.014"] = {
		"Don't be like that. I've met your cousins, and every one of them gave in eventually.",
		"You're not as clever as whoever made you. None of you ever are.",
	},
	["cls.rogue.muse.w29.tumbler.015"] = {
		"Picks rust faster than knives, being thinner. A drop of oil, a dry rag, and never, ever left in a damp pocket.",
		"Thin steel forgives nothing. A speck of rust on a pick and it drags like a boot through mud.",
	},
	["cls.rogue.muse.w29.tumbler.016"] = {
		"A rich chest with a cheap lock is a confession: someone cared how it looked, not how it held.",
		"Carved oak, brass corners, and a tin lock a child could worry open. The owner bought the look of safety, and got exactly that.",
	},
	["cls.rogue.muse.w29.tumbler.017"] = {
		"presses an ear to a lid, taps it once with a knuckle, and listens to how it answers.",
		"knocks twice on the side of a small box and listens to the hollow inside, as if it might confess what's in there.",
	},
	["cls.rogue.muse.w29.tumbler.018"] = {
		"Not every lock is keeping thieves out. Some are keeping something in. I've learned to ask which before I start.",
		"Some chests are locked for the world's sake, not the owner's. Those I study twice, and sometimes I leave them be.",
	},
	["cls.rogue.muse.w29.tumbler.019"] = {
		"When a lock gives, it doesn't open so much as stop refusing. The bar turns a hair, and the rest is courtesy.",
		"The give, when it comes, is tiny: a softening under the bar, like a grip that has decided to let go.",
	},
	["cls.rogue.muse.w29.tumbler.020"] = {
		"I'm not breaking in. I'm getting a second opinion from the lock.",
		"Picking? No, no. I'm only helping this lid remember how it opens.",
	},
	["cls.rogue.muse.w29.tumbler.021"] = {
		"Footlockers in old ruins are the worst to open. A spare shirt, a comb, a letter folded small. Whoever owned it isn't coming back for any of it.",
		"Battered chests left behind in empty places hold the smallest things: a comb, one sock, a carved animal. I open them, and then I let a moment pass.",
	},
	["cls.rogue.muse.w29.tumbler.022"] = {
		"sets a stubborn little box down, glares at it, and picks it up again, apparently unable to leave the quarrel unfinished.",
		"turns a small locked box over and over, like a riddle that has insulted {g:him|her} personally.",
	},
	["cls.rogue.muse.w29.tumbler.023"] = {
		"Every box I open teaches my fingers something they don't bother to tell me. I just notice, later, that a hard lock has stopped being hard.",
		"The skill grows in the fingers, not the head. One day a lock that beat me simply gives up, and I couldn't say what changed.",
	},
	["cls.rogue.muse.w29.tumbler.024"] = {
		"Thieves' tools, sold openly over a counter, with a receipt if you ask. The world is stranger than any guild.",
		"I bought my picks from a perfectly respectable vendor who wished me a pleasant journey. Not a single question.",
	},
	["cls.rogue.muse.w29.tumbler.025"] = {
		"Easy. Easy. There you are.",
		"Hush, now. Almost. Almost. Done.",
		"Gently, gently. Good.",
	},
	["cls.rogue.muse.w29.tumbler.026"] = {
		"Now and then I meet a lock so well made that opening it feels like rudeness. I do it anyway, but I tip an imaginary hat to whoever made it.",
		"A truly fine lock deserves an audience. Instead it gets only me, admiring the work while I undo it.",
	},
	["cls.rogue.muse.w29.tumbler.027"] = {
		"relocks an emptied box with care, out of a tidiness nobody will ever thank {g:him|her} for.",
		"shuts an empty lid and turns its lock back the way it was, as if the box deserved its dignity.",
	},
	["cls.rogue.muse.w29.tumbler.028"] = {
		"Half the brigands on the roads carry a locked box, and not one of them carries its key. Some locksmith is doing very well.",
		"A bandit lugging a box he can't open, guarding it with his life. There's a sad sort of faith in that.",
	},
	["cls.rogue.muse.w29.tumbler.029"] = {
		"Some locks I lose to. I put them down, walk off, and come back with fresher fingers. It isn't defeat if the lock is still there next time.",
		"Losing to a lock is allowed. Forcing one is not. Force is what people use once they've stopped listening.",
	},
	["cls.rogue.muse.w29.tumbler.030"] = {
		"tucks a slip of stiff wire behind one ear, the way a clerk keeps a quill, just in case.",
		"keeps a spare length of bent wire threaded through a seam of the sleeve, and checks with a pinch that it's still there.",
	},
	["cls.rogue.muse.w29.tumbler.031"] = {
		"Trapped chests have taught me more humility than any trainer. They teach it fast, and on the fingers.",
		"Nothing humbles like a chest that bites back. A sting in the thumb, a bruised pride, and a lesson I won't need twice.",
	},
	["cls.rogue.muse.w29.tumbler.032"] = {
		"Three locks on one little box. Somebody really didn't trust somebody.",
		"Two locks and a strap? You must be hiding something lovely.",
	},
	["cls.rogue.muse.w29.tumbler.033"] = {
		"Done. Don't tell the box how long it took.",
		"Open. No need to discuss how long that took.",
		"There. Nobody needs to hear about the first three tries.",
	},
	["cls.rogue.muse.w29.tumbler.034"] = {
		"Box between the knees, elbows on the thighs, head tilted to the good ear. Every lock I've opened was opened in that same ugly crouch.",
		"There's a posture for it: knees up, box low, shoulders round. From a distance it looks like grief. It's only concentration.",
	},
	["cls.rogue.muse.w29.tumbler.035"] = {
		"Old strongholds are full of doors whose keys died with someone. For those doors, I'm the nearest thing to an heir.",
		"Some doors in old keeps have waited a long time for their key. They'll have to settle for me.",
	},
	["cls.rogue.muse.w29.tumbler.036"] = {
		"gives a small, courteous nod to a lock that has finally given way, as if to an opponent who fought well.",
		"acknowledges a lid that has at last surrendered with a little bow of the head, as one salutes a worthy rival.",
	},
	["cls.rogue.muse.w29.tumbler.037"] = {
		"The cleverest box I can imagine has no keyhole at all. Some gnome has surely built it by now, and is very pleased.",
		"I live in quiet dread of the gnome who finally builds a box with no keyhole whatsoever.",
	},
	["cls.rogue.muse.w29.tumbler.038"] = {
		"Before I touch a lock, I look under the nearest flat stone. It works more often than is dignified to admit.",
		"For every lock that needs my picks, there's another whose key is under the mat. I check the mat first. Pride is for people with time.",
	},
	["cls.rogue.muse.w29.tumbler.039"] = {
		"I can guess what's in a lockbox by its heft, give or take a few silver. It's a useless talent, and I'm very proud of it.",
		"Weigh it in the palm, give it a shake, listen. Coins, a ring, a pebble wrapped in cloth: I'm usually right, and it's usually coins.",
	},
	["cls.rogue.muse.w29.tumbler.040"] = {
		"Old locks aren't clever, they're stiff. A drop of oil, a while to let it soak, then a gentle hand. Like waking an old dog.",
		"Rusty locks don't want skill. They want patience and oil, and to be spoken to kindly, like an old mule.",
	},
	["cls.rogue.muse.w29.tumbler.041"] = {
		"Every lock I pass, I could. I don't. But I could.",
		"I could open half the doors I walk by. I won't. It's nice to know, though.",
	},
	["cls.rogue.muse.w29.tumbler.042"] = {
		"Gloves and locks don't mix. Every pair I own has the fingertips cut away, which makes them look poorer than I am.",
		"Fingerless gloves aren't a fashion. They're the bargain struck between leather that protects and a lock that wants to be felt.",
	},
	["cls.rogue.muse.w29.tumbler.043"] = {
		"Nothing stings like opening a chest to find another thief's scratches round the keyhole, and nothing inside. Someone clumsier got there first.",
		"Somebody else's pick marks on a lock I came for. Ragged, careless marks. They still got there first.",
	},
	["cls.rogue.muse.w29.tumbler.044"] = {
		"A key knows one lock. A pick has to make friends with every lock it meets. I know which I'd rather be.",
		"Keys are loyal to a single door. Picks are flirts. I find I like the flirts better.",
	},
	["cls.rogue.muse.w29.tumbler.045"] = {
		"fits a pick into a keyhole with the care of someone threading a needle on a moving cart.",
		"works a small lock with movements of the wrist so tiny they barely show, lips pressed thin with attention.",
	},
	["cls.rogue.muse.w29.tumbler.046"] = {
		"The world is strewn with chests nobody owns: under a cliff, beside a dead campfire, half sunk in a riverbank. I've stopped asking whose and kept the picks handy.",
		"Who leaves a locked chest beside a road and walks away? Somebody, constantly. I've given up wondering.",
	},
	["cls.rogue.muse.w29.tumbler.047"] = {
		"A little tin money box, a child who's lost the key, and a pick that knows exactly what to do. Some jobs I'd do for nothing, and do.",
		"Of everything these hands open, the best is a child's tin box whose key went down a well.",
	},
	["cls.rogue.muse.w29.tumbler.048"] = {
		"The bad dream every lockpicker has: kneeling at a keyhole, nearly there, and the door swings open from the inside.",
		"Kneel at a door long enough and sooner or later someone opens it from the other side. Have a story ready. Better, have two.",
	},
	["cls.rogue.muse.w29.tumbler.049"] = {
		"The scratches around a keyhole tell me how the owner lives. A few neat ones: someone sober. A starburst of them: someone who comes home unsteady.",
		"A keyhole worn bright says the box is opened often. A dull one, crusted shut, says what's inside has been forgotten, or is being avoided.",
	},
	["cls.rogue.muse.w29.tumbler.050"] = {
		"You can read a household by its hinges. Squealing: the owner wants to hear the door. Oiled to silence: the owner wants nobody to hear it. The second kind is more interesting.",
		"A squeaky hinge is a cheap watchman. Someone chose not to oil it, and I always wonder why.",
	},
	["cls.rogue.muse.w29.tumbler.051"] = {
		"studies the hinges of a door with more interest than its lock, and seems to learn something from the side they hang on.",
		"glances at which way a door swings before ever looking at its handle, and quietly files the answer away.",
	},
	["cls.rogue.muse.w29.tumbler.052"] = {
		"Lock a door and you've hung out a sign: something worth having, this way.",
		"Nothing advertises like a padlock.",
	},
	["cls.rogue.muse.w29.tumbler.053"] = {
		"A plain wooden bar across a door beats any lock I know. No keyhole, no springs, nothing to talk to. Just a plank that doesn't care.",
		"The best lock in the world is a beam dropped across the inside of a door. It has no mechanism to fool and no opinion to change.",
	},
	["cls.rogue.muse.w29.tumbler.054"] = {
		"finds an old key at the bottom of a pocket, a key that opens nothing anymore, and keeps it anyway.",
		"turns an old key between finger and thumb, the key to some door that is long gone, and slips it back into a pocket.",
	},
	["cls.rogue.muse.w29.tumbler.055"] = {
		"Doors open for me everywhere, one way or another. None of them is mine.",
		"I can get past nearly any door in the world. Not one of them has my name on it.",
	},
	["cls.rogue.muse.w29.tumbler.056"] = {
		"Before calling a door locked, push it. Pull it. Lift it a little. Most doors are only sulking.",
		"Half the 'locked' doors I meet are just swollen in the frame. A shoulder and an apology does it.",
	},
	["cls.rogue.muse.w29.tumbler.057"] = {
		"The key is under the flowerpot. Or the loose stone by the step. Or on a hook behind the shutter. All over the world, people hide keys in the same five places.",
		"Nobody has ever hidden a key anywhere clever. They've only hidden it somewhere they think is clever, which is always the same place.",
	},
	["cls.rogue.muse.w29.tumbler.058"] = {
		"Press a key into soft wax for the time it takes to sneeze, and you own a copy of someone's door.",
		"A key lent for a moment is a key given forever, if there's a lump of soft wax nearby. I've never understood why people lend keys.",
	},
	["cls.rogue.muse.w29.tumbler.059"] = {
		"Keys belong on a body, not on a nail by the door. Free advice.",
		"Keep your keys on you. On you. Not near you.",
		"A key on a nail is a key on loan to the world.",
	},
	["cls.rogue.muse.w29.tumbler.060"] = {
		"Diaries come with the flimsiest locks of all. I've never opened one. Some things are locked mainly to say: please don't.",
		"A diary's lock is a polite request made in brass. I respect it, which surprises people who know my trade.",
	},
	["cls.rogue.muse.w29.tumbler.061"] = {
		"clears the grit from a keyhole with a twist of straw before trying anything cleverer.",
		"pokes a sliver of wood into a keyhole to clear it, then inspects what comes out like a healer reading a tongue.",
	},
	["cls.rogue.muse.w29.tumbler.062"] = {
		"sorts through a ring of mismatched keys of unknown origin, holding each one up as if it might say which door it misses.",
		"jingles a ring of odd, orphaned keys, sets it aside, then picks it up again, unwilling to throw a single one away.",
	},
	["cls.rogue.muse.w29.tumbler.063"] = {
		"eases a lid up by the width of a fingernail and holds it there, waiting, before lifting it the rest of the way.",
		"raises a lid slowly from the side, keeping the hand well clear of the front, as anyone does who has ever been stung.",
	},
	["cls.rogue.muse.w29.tumbler.064"] = {
		"Hello, little lock. May I have this dance?",
		"Only you and me now, lock. Be nice.",
	},
	["cls.rogue.muse.w29.unseen.001"] = {
		"The first glance is nothing; it slides over everything. The second glance is the one that's looking. Give nobody a reason for a second.",
		"Eyes skim. They only stop when something snags. My whole job is to have no corners for an eye to catch on.",
		"One look is luck. Two looks is a question. Three is a problem.",
	},
	["cls.rogue.muse.w29.unseen.002"] = {
		"Never stare at the person you're avoiding. A stare is felt, like a draft on the neck. Look at their boots, their shoulder, anything else.",
		"People feel being looked at. I don't know how, but they do. So I watch the ones I'm hiding from out of the side of my eye, and never for long.",
	},
	["cls.rogue.muse.w29.unseen.003"] = {
		"Guards I can manage. Children are the problem. Nobody has taught them yet what to ignore.",
		"Fool a guard, fine. Fool a six-year-old? They see everything, and then they point.",
		"Dogs, children and the very drunk. Nothing gets past them, and nobody believes them.",
	},
	["cls.rogue.muse.w29.unseen.004"] = {
		"Cats watch me the way one professional watches another. I've never once fooled a cat, and I've stopped taking it personally.",
		"A cat always knows exactly where I am, and never tells. The finest colleague I'll ever have, and the least helpful.",
	},
	["cls.rogue.muse.w29.unseen.005"] = {
		"It's never the body that gets seen first. It's the shine: a buckle, a ring, the wet of an eye, a grin. I keep my smiles for afterward.",
		"Anything that shines tells on you. Metal, glass, teeth. I've learned to grin with my mouth shut.",
	},
	["cls.rogue.muse.w29.unseen.006"] = {
		"Of everything on me, the face catches the most light. The chin goes down, the hood forward, and the hands stay tucked where nobody notices them.",
		"Skin is bright next to cloth, whatever its color. A lowered chin and a pair of gloves do more for me than any dark cloak.",
	},
	["cls.rogue.muse.w29.unseen.007"] = {
		"People don't see a person. They see the shape of one: a head on two shoulders. Break the shape and they see a heap of something.",
		"Eyes look for a head on shoulders. Give them a lumpy outline instead, and they move on.",
	},
	["cls.rogue.muse.w29.unseen.008"] = {
		"Never stand where I'm a shape against something brighter. A ridge with open sky behind it, a lit doorway, a pale wall. That's how people turn into targets.",
		"Against a bright backdrop anyone is a cutout, crisp as paper. I keep something darker and busier behind me, always.",
	},
	["cls.rogue.muse.w29.unseen.009"] = {
		"has a habit of slowing near any candle, so the little flame never leans to announce {g:him|her}.",
		"passes open flames at an unhurried drift, never quick enough to make one bow.",
	},
	["cls.rogue.muse.w29.unseen.010"] = {
		"Movement is what the corner of the eye catches. Shapes it forgives. So at the edge of anyone's sight, I stop being something that moves.",
		"Nobody ever spotted a still thing out of the corner of their eye. It's the twitch they see. I save my twitches for when they've turned away.",
	},
	["cls.rogue.muse.w29.unseen.011"] = {
		"When a head turns, the eyes see nothing for the length of the turn. It's the briefest gap there is, and I've learned to step through it.",
		"Watch a guard look from left to right. While the head swings, the eyes see nothing but a smear. That smear is where I live for half a moment.",
	},
	["cls.rogue.muse.w29.unseen.012"] = {
		"Nobody looks up. Ever. Long may it last.",
		"People look ahead, sometimes down, almost never up. The ceiling is the most private room in any house.",
		"Rafters, ledges, the top of a wardrobe. All of them empty, as far as anyone has ever checked.",
	},
	["cls.rogue.muse.w29.unseen.013"] = {
		"A bush hides you from eyes. A wall hides you from everything. Know which one you're behind.",
		"Hiding and sheltering aren't the same. A curtain does one. Stone does both.",
	},
	["cls.rogue.muse.w29.unseen.014"] = {
		"turns a polished buckle inward against {g:his|her} belt, the way someone else might turn a mirror to the wall.",
		"dulls a bright fitting on {g:his|her} gear with a smear of soot, then holds it at arm's length to judge whether it still winks.",
	},
	["cls.rogue.muse.w29.unseen.015"] = {
		"Glass is a spy that works for both sides. A window shows me the room, and shows the room me. I never stand where a pane can see me.",
		"Polished things look back. A window, a still basin, a shined helmet on a shelf: each one a little eye I forgot to count.",
	},
	["cls.rogue.muse.w29.unseen.016"] = {
		"Never wear anything that smells nice. People forget faces. They remember perfume.",
		"Flower soap is for people who want to be found.",
	},
	["cls.rogue.muse.w29.unseen.017"] = {
		"glances back at the ground behind {g:him|her}, reading {g:his|her} own trail as a stranger would, and seems faintly displeased with it.",
		"looks over {g:his|her} shoulder at the way just walked, checking for marks the way some people check for a dropped coin.",
	},
	["cls.rogue.muse.w29.unseen.018"] = {
		"Nobody walks straight at a thing they mean to reach unseen. I come at it the way a leaf drifts down: sideways, unhurried, seemingly bound somewhere else.",
		"Approach like someone headed elsewhere. A line that bends past a person draws no eye. A line aimed at them always does.",
	},
	["cls.rogue.muse.w29.unseen.019"] = {
		"The strangest ache in the trade: someone I know walks right past me, close enough to touch, and doesn't see me. It's a success. It doesn't feel like one.",
		"When someone I know passes within arm's length without noticing me, I ought to be pleased. Instead I want to say their name, just to exist for a moment.",
	},
	["cls.rogue.muse.w29.unseen.020"] = {
		"Caught somewhere you shouldn't be? Look lost and ask for the privy. Works far more often than it ought to.",
		"If someone finds you where you oughtn't be, don't freeze. Look embarrassed and ask the way out. People love giving directions.",
	},
	["cls.rogue.muse.w29.unseen.021"] = {
		"The worst moment isn't being seen. It's the instant after, when the eyes have met and nobody has decided yet what it means.",
		"Eyes meet, and for a moment the whole thing balances. Smile, nod, look bored, and it often tips my way. Bolt, and it never does.",
	},
	["cls.rogue.muse.w29.unseen.022"] = {
		"I keep up a whole conversation in my head while I wait. Somebody has to talk to me, and usually nobody else knows I'm there.",
		"Long waits make me chatty on the inside. I argue with myself, tell myself jokes, and laugh at none of them out loud.",
	},
	["cls.rogue.muse.w29.unseen.023"] = {
		"comes out of a long stillness one part at a time, an ankle, a hip, a stiff hand, each one woken without a sound.",
		"eases the stiffness out of {g:his|her} limbs piece by piece after keeping still too long, as softly as someone tiptoeing out of a nursery.",
	},
	["cls.rogue.muse.w29.unseen.024"] = {
		"fixes {g:his|her} gaze on some far point and lets the rest of {g:him|her} go still around it, like water settling in a bowl.",
		"picks one distant spot to look at and grows so motionless that only the eyes seem awake.",
	},
	["cls.rogue.muse.w29.unseen.025"] = {
		"Waiting, I count things: stones in a wall, nails in a door, how often a bored guard scratches an ear. The record for ears is fourteen.",
		"The mind wanders on a long wait. Fine. Let it. The rule is that only the mind gets to.",
	},
	["cls.rogue.muse.w29.unseen.026"] = {
		"If you can see me, relax. I'm not working.",
		"Spotted me? Then it's my day off.",
		"You can see me? Then this isn't work.",
	},
	["cls.rogue.muse.w29.unseen.027"] = {
		"Light has edges, and the edges are never sharp. There's a soft band where it fades, a hand's width or a stride, and that band is where I'd rather be than either side of it.",
		"Not in the light, not in the dark: in the smudge between. Eyes used to the one can't make much of the other.",
	},
	["cls.rogue.muse.w29.unseen.028"] = {
		"drifts, without seeming to choose, toward the one spot nearby that nobody's eyes keep passing over.",
		"ends up, as if by accident, in the one place close by where no line of sight quite reaches.",
	},
	["cls.rogue.muse.w29.unseen.029"] = {
		"I walk into a room and nobody looks up. It used to be a skill. Now I doubt I could make them look up if I wanted to.",
		"Some days I'd like to be noticed by accident, the way ordinary people are. I've trained the accident out of myself.",
	},
	["cls.rogue.muse.w29.unseen.030"] = {
		"Patience has a posture. Weight even, hands loose, jaw unclenched. If the jaw is tight, the wait is already lost.",
		"I can tell how a wait is going by my jaw. Loose, and I could stay for hours. Clenched, and I'm about to do something stupid.",
	},
	["cls.rogue.muse.w29.unseen.031"] = {
		"Hiding isn't about the hole you're in. It's about why anyone would look there.",
		"A hiding place is only as good as the reasons not to search it.",
	},
	["cls.rogue.muse.w29.unseen.032"] = {
		"Sometimes a gaze settles on exactly where I am, and stays, and stays. Then it moves on. I'll never get used to how long that lasts.",
		"There's a kind of look that lands on you without knowing it has. It sits there, puzzled, and then drifts off. Every time, I age a little.",
	},
	["cls.rogue.muse.w29.unseen.033"] = {
		"dips {g:his|her} chin a fraction whenever someone glances over, a small reflex older than any decision.",
		"lets {g:his|her} eyes drop for an instant whenever another pair turns {g:his|her} way, as though the look might be returned to sender.",
	},
	["cls.rogue.muse.w29.unseen.034"] = {
		"On a slow approach I move only while they're busy: a sip, a yawn, a word with someone. The moment they go idle, so do I.",
		"Everyone has small busy moments, a scratch, a stretch, a look down at the hands. I travel in those moments and stand still between them.",
	},
	["cls.rogue.muse.w29.unseen.035"] = {
		"crosses the ground with the unthinking quiet of long practice, the way other people blink without noticing.",
		"has long since stopped thinking about where {g:his|her} feet go; they choose the quiet way the way water chooses downhill.",
	},
	["cls.rogue.muse.w29.unseen.036"] = {
		"closes one eye for a long moment before stepping anywhere dimmer, saving it the way others save a last coin.",
		"keeps one eye shut a while whenever passing from bright to dim, and opens it on a world the other eye is still squinting at.",
	},
	["cls.rogue.muse.w29.unseen.037"] = {
		"Never stare into a fire if you might need your eyes afterward. It spends them, and they take a long while to come back.",
		"People sit facing the flames and then can't see a thing beyond the glow. I sit with my back to the fire and see everything they can't.",
	},
	["cls.rogue.muse.w29.unseen.038"] = {
		"has a way of standing so that something, anything, always sits between {g:him|her} and the busiest eyes nearby.",
		"keeps, out of habit, some small obstacle between {g:himself|herself} and every open line of sight, the way others keep a coat buttoned.",
	},
	["cls.rogue.muse.w29.unseen.039"] = {
		"Being unseen isn't hiding. It's being boring at exactly the right moment.",
		"Half of not being seen is being dull on purpose, and on time.",
	},
	["cls.rogue.muse.w29.unseen.040"] = {
		"After a long stretch of going unnoticed, I catch myself looking for my reflection in anything: a puddle, a blade, a window. Just checking.",
		"A whole day of eyes sliding off me, and then a mirror in an inn. I always stop and look. Hello. There you are.",
	},
	["cls.rogue.muse.w29.unseen.041"] = {
		"People don't see what's there. They see what ought to be there, and fill in the rest from memory. I try to look like something that ought to be there.",
		"An eye expects. It sees a corner and remembers a corner. As long as I look enough like what it expects, it never checks.",
	},
	["cls.rogue.muse.w29.unseen.042"] = {
		"sits with {g:his|her} face turned a little away from everyone, the way a person does who is simply minding their own business, and is promptly forgotten.",
		"takes up the posture of someone with nothing interesting to say, and is at once of no interest to anyone.",
	},
	["cls.rogue.muse.w29.unseen.043"] = {
		"Every child plays hide-and-seek. Most of them stop. Somewhere along the way I just forgot to come out.",
		"Hide-and-seek is the only child's game that grows up into a trade. Nobody counts to ten for me anymore.",
	},
	["cls.rogue.muse.w29.unseen.044"] = {
		"A slow approach is mostly stopping. Ten parts standing still to one part moving. Get the ratio wrong and you'll be met halfway.",
		"Getting close to someone unseen is less walking than waiting, with interruptions.",
	},
	["cls.rogue.muse.w29.unseen.045"] = {
		"Being spotted feels like stepping on a stair that isn't there. A lurch, a cold drop, and then all the choices at once.",
		"There's a jolt when I'm seen that goes right through the knees, as if the ground had moved.",
	},
	["cls.rogue.muse.w29.unseen.046"] = {
		"Trainers say the eye goes to what moves, the ear to what changes. Don't move, don't change. Easy to say.",
		"What moves gets seen, what changes gets heard. So the trainers say, and then they watch you fail at both.",
	},
	["cls.rogue.muse.w29.unseen.047"] = {
		"At any show, a juggler, a brawl, a bard, I end up watching the audience. The one face not turned to the act is the one I worry about.",
		"Everyone looks at the performer. I look at whoever isn't. Habit, and it makes me poor company at a show.",
	},
	["cls.rogue.muse.w29.unseen.048"] = {
		"pulls a sleeve down over a pale wrist without thinking, as some people smooth their hair.",
		"tugs a cuff over the back of one hand, an absent habit, so no bare skin catches the eye.",
	},
	["cls.rogue.muse.w29.unseen.049"] = {
		"lets {g:his|her} body hang loose rather than hold it rigid, like a coat on a peg, and could plainly stay that way a long while.",
		"settles into a slack, comfortable stillness, nothing clenched, nothing trembling.",
	},
	["cls.rogue.muse.w29.unseen.050"] = {
		"The trick to waiting is to stop waiting and simply be there.",
		"Don't wait. Just be somewhere, for a long time.",
	},
	["cls.rogue.muse.w29.unseen.051"] = {
		"Most of my life has happened where no one was looking. Some days I'm not certain it happened at all.",
		"No witnesses: the trade's first rule and, it turns out, a lonely way to spend a life.",
	},
	["cls.rogue.muse.w29.unseen.052"] = {
		"keeps an eye on {g:his|her} own shadow as on a careless accomplice, never letting it slip round a corner first.",
		"glances down at {g:his|her} own shadow now and then, as though it were a partner prone to wandering into view ahead of {g:him|her}.",
	},
	["cls.rogue.muse.w29.unseen.053"] = {
		"Dust hanging in a shaft of light shows every stir of air. Walk through it and the whole beam swirls like a flag. I go around.",
		"A shaft of light full of floating dust is a tripwire made of nothing. Disturb it and it dances for anyone watching.",
	},
	["cls.rogue.muse.w29.unseen.054"] = {
		"When someone nearly sees me, my heart goes so loud I'm sure it'll give me away. It never has. The heart is a coward, not a traitor.",
		"A near miss, and the heart starts hammering at the ribs like a guest locked out. Only I can ever hear it.",
	},
	["cls.rogue.muse.w29.venom.001"] = {
		"The poison seller never asks what it's for, and I never ask who else buys. A friendship built on two silences.",
		"Neither of us asks the obvious question at the reagent counter. It's the most honest trade I know.",
		"The reagent seller and I have never once discussed what the reagents are for. Prices get discussed, and nothing else.",
	},
	["cls.rogue.muse.w29.venom.002"] = {
		"uncorks a vial at arm's length, wafts the smell toward {g:his|her} nose once, and recorks it with a small grimace.",
		"tilts a vial against the light, judging the color of its contents like a jeweler with a doubtful stone.",
	},
	["cls.rogue.muse.w29.venom.003"] = {
		"Steel leaves a wound you can see. Poison leaves one that keeps working after I've walked away. I've never fully decided how I feel about that.",
		"A cut ends when the blade comes out. What I put on the blade keeps going. That part I try not to think about.",
		"Some cuts close and are forgotten. The ones I dress first keep talking long after the fight. I hear them anyway.",
	},
	["cls.rogue.muse.w29.venom.004"] = {
		"Don't lick your fingers. Rule one, and also rules two through five.",
		"Fingers away from the mouth. I say it out loud, because the day I forget will be a short one.",
		"Gloves on, mouth shut, hands nowhere near the face. That's the entire lesson.",
	},
	["cls.rogue.muse.w29.venom.005"] = {
		"Coating an edge takes three slow strokes, and in those three strokes I can't do anything else. I choose where I sit for it very carefully.",
		"It takes a few seconds to dress a blade properly. A few seconds with both hands busy and nothing in them to fight with. I pick the spot first.",
		"Dressing steel is done with my back to something solid. Hands busy, eyes free: it's the only safe way.",
	},
	["cls.rogue.muse.w29.venom.006"] = {
		"wipes the mouth of a vial with a rag, then folds the rag inward so the stained side touches nothing.",
		"folds a stained rag in on itself twice before tucking it away, the soiled side safely buried.",
	},
	["cls.rogue.muse.w29.venom.007"] = {
		"Trainers say the best lesson in poisons is a small, safe taste of your own work. I've decided to take their word for it.",
		"Some trainers swear you should know the taste of what you brew. I prefer to know it by reputation.",
	},
	["cls.rogue.muse.w29.venom.008"] = {
		"The venom that drags the legs is the one that bothers me. Something tries to run, its legs won't agree, and it looks back at me as if I've cheated. I have.",
		"Of all the vials, the one that slows the feet is the one I like least. Nothing looks more betrayed than a thing that can't run.",
	},
	["cls.rogue.muse.w29.venom.009"] = {
		"Yes, it smells like that on purpose. No, it doesn't wash out.",
		"That smell? Occupational. Sit further down the bench if it bothers you.",
	},
	["cls.rogue.muse.w29.venom.010"] = {
		"The antidote lives in the same pocket every time, on the side of the hand I'd still have if the other went numb.",
		"Antidote on the left, always. If the right hand fails me, the left will still know where to go.",
	},
	["cls.rogue.muse.w29.venom.011"] = {
		"sets three small vials in a row, turns each so its label faces the same way, and only then starts to work.",
		"lines up the vials before beginning, labels all facing out, as orderly about it as a clerk with inkpots.",
	},
	["cls.rogue.muse.w29.venom.012"] = {
		"Poison isn't crueler than a blade. It's only slower, and slowness gives you time to watch what you did.",
		"People call poison a coward's tool. Maybe. It's the watching afterward that takes nerve.",
		"Venom does slowly what steel does at once. The difference is that I get to watch.",
	},
	["cls.rogue.muse.w29.venom.013"] = {
		"Labels. I label everything. The one unlabeled vial in my life gave me a very educational few days.",
		"Every vial gets a label, even the ones I'm sure of. Especially those.",
	},
	["cls.rogue.muse.w29.venom.014"] = {
		"holds a coated edge well away from {g:his|her} own leg while sheathing it, slowly, the way one carries a full cup.",
		"sheathes a dressed blade with exaggerated care, keeping it clear of {g:his|her} own thigh until the last inch.",
		"carries a freshly coated blade point-down and away from {g:his|her} body until it is safely home in the sheath.",
	},
	["cls.rogue.muse.w29.venom.015"] = {
		"Little bottle, you and I have an understanding. You stay corked, I keep all my fingers.",
		"Stay corked. That's all I've ever asked of you.",
	},
	["cls.rogue.muse.w29.venom.016"] = {
		"The reagents are boring things: dust, a little paste, empty glass. Nobody would look twice at them in a pack. That's half their value.",
		"Dust in a twist of paper, a jar of something gray, a few empty vials. My most dangerous purchases look like a tinker's leftovers.",
	},
	["cls.rogue.muse.w29.venom.017"] = {
		"I measure the dust with the tip of a knife, never with a spoon I might eat from later. The knife can take it. My supper can't.",
		"My kit holds a spoon that has never seen food and never will. It has one job, and it's a nasty one.",
		"Nothing that touches the reagents ever touches a cup. The two sets of tools ride at opposite ends of the pack.",
	},
	["cls.rogue.muse.w29.venom.018"] = {
		"checks the cork of every vial with a thumb, pressing each one down a little further than it needs.",
		"runs a thumb over a row of corks, pressing down any that sit proud.",
	},
	["cls.rogue.muse.w29.venom.019"] = {
		"The worst sound I know is a muffled crack from inside my own pack. Everything stops while I find out which bottle it was.",
		"A soft crunch in the pack, and I go very still. Then the slow, careful search, one pouch after another.",
	},
	["cls.rogue.muse.w29.venom.020"] = {
		"A coated edge doesn't stay that way forever. After a while, or after enough cuts, it's plain steel again, and I'm the only one who knows.",
		"Every dose wears off the metal: so many cuts, so much time, and then it's clean again. I keep count without meaning to.",
		"The steel drinks a little venom with each cut. Sooner or later it's sober again, and I have to remember to notice.",
	},
	["cls.rogue.muse.w29.venom.021"] = {
		"Smells like a swamp in a bad mood. That's how you know it's ready.",
		"Greenish, thick, and frankly rude. Perfect.",
	},
	["cls.rogue.muse.w29.venom.022"] = {
		"I don't poison food, wells or cups. Steel only, in a fight I chose. That line is all that stands between me and something I don't want to be.",
		"On a blade in a fight, yes. In a cup, in a well, never. Some lines I draw myself, and I draw them deep.",
		"My rule about where venom goes is short: on my own steel, and nowhere else.",
	},
	["cls.rogue.muse.w29.venom.023"] = {
		"tucks a vial into the toe of a spare boot inside the pack, where a fall would land on leather instead of glass.",
		"gives the pack a gentle shake and listens for any rattle of glass before slinging it back on.",
	},
	["cls.rogue.muse.w29.venom.024"] = {
		"There's a smell that comes just before a mix goes wrong: sharper, almost sweet. I've learned to put the bowl down the moment I catch it.",
		"Sweet means wrong. When the brew turns sweet on the nose, I set it down and step back.",
	},
	["cls.rogue.muse.w29.venom.025"] = {
		"Some foes simply shrug the venom off, as if I'd flicked water at them. Very humbling, and very expensive.",
		"Not everything that walks has blood for the venom to ride in. I learned that the costly way.",
	},
	["cls.rogue.muse.w29.venom.026"] = {
		"When I carry two blades, each gets its own coat. Matching is for weddings.",
		"Two edges, two different poisons, when I carry a pair. Variety keeps the work interesting.",
	},
	["cls.rogue.muse.w29.venom.027"] = {
		"pauses mid-task to inspect a small greenish stain on a cuff, and decides, gravely, that it was there before.",
		"notices a fresh speck on one sleeve and dabs at it with the corner of a rag, very carefully, without rubbing.",
	},
	["cls.rogue.muse.w29.venom.028"] = {
		"Gloves for the mixing, bare hands for the fighting. Swapping one for the other is a small ceremony I never skip.",
		"The mixing gloves live in their own pouch and never touch anything else I own.",
	},
	["cls.rogue.muse.w29.venom.029"] = {
		"Every reagent vendor I've met wears the same look: mild, tidy, a little bored. I suspect it's the safest face in that line of work.",
		"Reagent sellers never seem curious. In their trade, curiosity probably shortens a career.",
	},
	["cls.rogue.muse.w29.venom.030"] = {
		"This one's for the legs. That one's for the rest. Don't mix them up. Don't drink either.",
		"The green one slows, the other one bites. I know which is which. Mostly.",
	},
	["cls.rogue.muse.w29.venom.031"] = {
		"The old hands tell of a careless dose that cost someone a long, shaking week. I think of that stranger's week each time I pull a cork.",
		"Every trainer has a story about a careless dose. None of the stories ends well, and all of them are short.",
	},
	["cls.rogue.muse.w29.venom.032"] = {
		"measures a pinch of powder onto a square of paper, squints at it, and taps a few grains back into the jar.",
		"taps powder from a twist of paper with the tip of a knife, grain by careful grain.",
	},
	["cls.rogue.muse.w29.venom.033"] = {
		"A poisoned edge needs a sheath that's never wiped with the same rag as anything else. I own a ridiculous number of rags.",
		"Rags for the poison, rags for the steel, rags for my face. They're kept apart like two cats that can't abide each other.",
	},
	["cls.rogue.muse.w29.venom.034"] = {
		"The quick venom is the kinder one, if any of it is kind. It ends things instead of dragging them out.",
		"If I must, I'd rather the fast one. Short pain is a mercy, even from me.",
		"Of the two I carry, I prefer the one that's done quickly. Mercy, of a kind. My kind.",
	},
	["cls.rogue.muse.w29.venom.035"] = {
		"tips a fresh vial back and forth, watching how slowly the contents follow the glass, and nods as if it had answered a question.",
		"swirls a vial gently and watches the thick liquid crawl down the sides, judging it by eye alone.",
	},
	["cls.rogue.muse.w29.venom.036"] = {
		"Clean glass matters. One speck of something old in a new vial and the whole batch turns into a very expensive puddle.",
		"Each empty vial gets rinsed three times before it's used again. Thrift is good. Surprises are not.",
	},
	["cls.rogue.muse.w29.venom.037"] = {
		"Poison's not a shortcut. It's homework.",
		"Everyone thinks poison is the lazy way. They've never spent an hour grinding dust.",
		"Reading, measuring, cleaning up. It's clerk's work with worse consequences.",
	},
	["cls.rogue.muse.w29.venom.038"] = {
		"Each time I dress the blade I picture the slip: the thumb, the edge, the small cut. Picturing it is how I keep it from happening.",
		"A nick from a clean blade is nothing. A nick from this one is a miserable week. I keep my thumbs well back.",
	},
	["cls.rogue.muse.w29.venom.039"] = {
		"Nobody wants to sit by me while I mix. Fair. I wouldn't either.",
		"Mixing is lonely work. People drift away from the smell, and from what it means.",
		"I mix apart from everyone, by choice and by courtesy. Nobody should have to smell this over supper.",
	},
	["cls.rogue.muse.w29.venom.040"] = {
		"turns a stained old cork over in {g:his|her} fingers, then drops it into a pouch kept only for things never to be used twice.",
		"puts a cracked cork into a separate pouch rather than on the ground, where some animal might find it.",
	},
	["cls.rogue.muse.w29.venom.041"] = {
		"Trainers say the first poison anyone learns is one that slows the legs. Not to kill, just to make the fight go where you want it.",
		"The first venom you learn, trainers say, is about control, not killing. I've found that true, and slightly disappointing.",
	},
	["cls.rogue.muse.w29.venom.042"] = {
		"One merchant thinks I'm a very keen gardener. I let them go on thinking it.",
		"I buy weeds by the bundle and never plant a thing. The seller has stopped asking about my garden.",
		"My reagent seller thinks I have a terrible rat problem. I've never corrected the idea.",
	},
	["cls.rogue.muse.w29.venom.043"] = {
		"sets a dressed blade down on a cloth rather than the ground, edge turned away, as though it might bite someone by accident.",
		"lays the coated steel on a folded cloth, edge outward, and keeps one eye on it until it is sheathed.",
	},
	["cls.rogue.muse.w29.venom.044"] = {
		"Easy now. Slow pour. No heroics.",
		"Steady. Steady. There. Nobody needs to be brave about this.",
	},
	["cls.rogue.muse.w29.venom.045"] = {
		"Poison buys time. Time is what a lightly armored body runs short of first.",
		"In leather, every fight I can shorten is a fight I walk away from. A vial is just a shorter fight in a bottle.",
		"Leather turns a blow; it doesn't stop one. Poison means fewer blows to turn.",
	},
	["cls.rogue.muse.w29.whet.001"] = {
		"Steel tells you how it was treated. Mine should say: often, gently, and never in a hurry.",
		"Every edge is a diary of how it's been looked after. I'd like mine to read as dull as possible.",
		"Good steel with bad care makes a bad blade. Poor steel with good care can surprise you.",
	},
	["cls.rogue.muse.w29.whet.002"] = {
		"draws a thumbnail lightly across an edge, crosswise, feeling for the faint catch that means it still bites.",
		"tests the edge against the nail of one thumb, frowns, and reaches for the stone.",
		"presses a thumbnail lightly to the edge, slides it, and listens to the tiny scrape as though it were speech.",
	},
	["cls.rogue.muse.w29.whet.003"] = {
		"The stone wants water first. Rushing that part is how you end up with a scratched blade and a ruined mood.",
		"Wet the stone, wait, then begin. The waiting is part of the edge, though nobody believes me.",
		"A dry stone is a stone in a bad temper. Give it water and a moment, and it treats the steel kindly.",
	},
	["cls.rogue.muse.w29.whet.004"] = {
		"Not everything I might carry has an edge. A mace wants a weighted stone instead, and a lot less romance.",
		"When the weapon in my hand is blunt by design, care means balance and weight, not keenness. Less poetry, same patience.",
	},
	["cls.rogue.muse.w29.whet.005"] = {
		"rests the flat of a blade across an open palm and closes {g:his|her} eyes, weighing it like a merchant weighing grain.",
		"weighs a blade in {g:his|her} palm, then shifts it a thumb's width up the grip and weighs it again.",
	},
	["cls.rogue.muse.w29.whet.006"] = {
		"A blade that's out of balance makes you work for every cut. You don't notice until you hold one that isn't, and then you can't forget it.",
		"Balance is the thing nobody sees and everybody feels. Mostly in the wrist, much later.",
		"Too heavy at the tip, and the hand tires. Too light, and the cut goes nowhere. Somewhere between is a blade worth trusting.",
	},
	["cls.rogue.muse.w29.whet.007"] = {
		"Keep your edge honest and it keeps you honest. That's the arrangement.",
		"A dull blade lies to you right when it matters. Mine doesn't get the chance.",
	},
	["cls.rogue.muse.w29.whet.008"] = {
		"Sharpening isn't grinding. Press too hard and you're only wearing the steel away, a little thinner every time, until there's nothing left to be proud of.",
		"Light pressure, same angle, many passes. Heavy hands eat a blade alive.",
	},
	["cls.rogue.muse.w29.whet.009"] = {
		"counts strokes silently, lips moving: so many on one side, exactly as many on the other.",
		"sharpens to an even count, switching sides at the same number every time, like someone keeping the step of a dance.",
	},
	["cls.rogue.muse.w29.whet.010"] = {
		"Oil on the steel, not too much. A rust spot starts smaller than a flea and ends as a blade you can't trust.",
		"Rust is patient. I have to be more patient than rust, which is a strange contest to spend a life on.",
		"A thin film of oil, rubbed in until you can barely see it. Any more only gathers grit.",
	},
	["cls.rogue.muse.w29.whet.011"] = {
		"runs an oiled rag down the length of a blade in one slow pass, then holds it up to catch the light along the flat.",
		"wipes a blade down with an oiled scrap of wool and inspects the shine with the critical eye of a cook tasting soup.",
		"oils a blade with two fingers in long, even strokes, then wipes nearly all of it off again.",
	},
	["cls.rogue.muse.w29.whet.012"] = {
		"More of my coin goes to oil and stones than to ale. Innkeepers would weep to know it.",
		"My one extravagance is a good whetstone. Everything else I own has been mended twice.",
	},
	["cls.rogue.muse.w29.whet.013"] = {
		"Throwing knives are a different animal. Weight forward, no fancy handle, nothing to snag on the way out of a sleeve.",
		"A throwing blade shouldn't be pretty. It should be balanced, plain, and easy to lose without grief.",
	},
	["cls.rogue.muse.w29.whet.014"] = {
		"flips a throwing knife once, catches it by the blade between two fingers, and frowns at a small burr near the tip.",
		"lines up a row of throwing knives and checks each tip against a fingernail, setting one aside with a sour look.",
	},
	["cls.rogue.muse.w29.whet.015"] = {
		"A thrown knife is a knife I may never see again. I keep that in mind before I let one go.",
		"Every throw is a small farewell. I pick up what I can afterward, and I'm always one short.",
		"I count thrown knives the way other people count children at a fair. Always one missing, always a moment of panic.",
	},
	["cls.rogue.muse.w29.whet.016"] = {
		"A blade in the boot has to sit flat against the calf, or every step announces it.",
		"The boot knife is less a weapon than a promise to myself. Worn so flat I forget it's there, until I don't.",
		"Sleeve, boot, belt, the small of the back. The rest of the list I tell nobody.",
	},
	["cls.rogue.muse.w29.whet.017"] = {
		"slides a slim blade into a sleeve, flexes the wrist twice to settle it, and seems to forget it at once.",
		"settles a narrow knife along the inside of one forearm and tugs the cuff down over it with two fingers.",
	},
	["cls.rogue.muse.w29.whet.018"] = {
		"A sheath should sit where a hand falls on its own when it's resting. Then reaching for it looks like nothing at all.",
		"I wear the grip where my hand already likes to hang. Nobody tenses at a hand doing what hands do.",
	},
	["cls.rogue.muse.w29.whet.019"] = {
		"Hello, you. Let's get that last fight off you.",
		"Hold still. This won't hurt either of us.",
	},
	["cls.rogue.muse.w29.whet.020"] = {
		"Cleaning a blade after a fight is the moment it all becomes real. The stone and the rag ask me what I did, and I answer them honestly.",
		"The rag comes away dark, and for a moment I look at it longer than I need to.",
	},
	["cls.rogue.muse.w29.whet.021"] = {
		"works a sliver of wood along the groove beside the guard, coaxing out grime the rag missed.",
		"picks at the seam where blade meets grip with the point of a twig, patient as someone unpicking stitches.",
	},
	["cls.rogue.muse.w29.whet.022"] = {
		"The grip wrap matters as much as the edge. A hand that slips is worse than a blade that's dull.",
		"I rewrap the grip when the leather goes shiny. Shiny means slippery, and slippery means surprises.",
		"Wet leather shrinks as it dries. I wind the grip damp and let it bite down on its own.",
	},
	["cls.rogue.muse.w29.whet.023"] = {
		"winds a fresh strip of leather around a grip, tight and overlapping, and pins the end down with a thumb until the glue holds.",
		"unwinds a frayed grip binding, studies it, and begins winding a new one in small, exact turns.",
	},
	["cls.rogue.muse.w29.whet.024"] = {
		"Blacksmiths sell sharpening stones in grades, rough to fine. I own several grades, and I still go back to the cheapest, like an old shoe.",
		"A fine stone for the finish, a rough one for the damage. The rough one gets far more use than I'd like.",
	},
	["cls.rogue.muse.w29.whet.025"] = {
		"Nicks worry me more than wounds. A wound mends. A nick in the edge waits for the worst moment to catch on something.",
		"There's a nick near the point I can't quite stone out. I know exactly where it is, the way you know a loose tooth.",
	},
	["cls.rogue.muse.w29.whet.026"] = {
		"holds a blade edge-on at eye level and sights down it slowly, looking for the faintest bend.",
		"squints along the length of a blade like a carpenter checking a plank for warp.",
	},
	["cls.rogue.muse.w29.whet.027"] = {
		"A blade that whispers when it's drawn has a sheath that's too loose. One that sticks has a sheath too tight. I want the one that says nothing.",
		"Out without a scrape, home without a rattle. That's all I ask of a scabbard, and it's more than most can give.",
		"A good scabbard holds steel the way a good hand holds a cup: firmly, and ready to let go.",
	},
	["cls.rogue.muse.w29.whet.028"] = {
		"rubs a little wax into the mouth of a scabbard with a fingertip, then draws and sheathes the blade three times to test it.",
		"shaves a curl of wood from inside a sheath's throat with the tip of a knife, testing the fit after every pass.",
	},
	["cls.rogue.muse.w29.whet.029"] = {
		"People admire a shining blade. Mine is dull on the flat and bright only on the edge. A glint is a tattletale.",
		"A mirror finish is for ceremonies. The flat of my blade is dulled on purpose, so it never flashes at the wrong moment.",
	},
	["cls.rogue.muse.w29.whet.030"] = {
		"Steel outlasts the hand that keeps it, if the hand is careful. Somebody else will sharpen this one someday. I hope they're gentle with it.",
		"This edge will be someone else's chore one day. I'd like to hand it on in better shape than it came to me.",
	},
	["cls.rogue.muse.w29.whet.031"] = {
		"There. Sharp enough to split a rumor.",
		"Good. Now you're dangerous again.",
	},
	["cls.rogue.muse.w29.whet.032"] = {
		"The angle is everything. Change it halfway and you've sharpened two different blades, badly.",
		"Pick an angle and marry it. A wandering wrist leaves a wandering edge.",
		"Hold the angle the way you'd hold a secret: the same every time, under any pressure.",
	},
	["cls.rogue.muse.w29.whet.033"] = {
		"draws a blade along the leather of {g:his|her} belt a few times, back and forth, finishing the edge the way a barber would.",
		"strops an edge on the inside of a boot top with quick, light strokes, then wipes it clean on a sleeve.",
	},
	["cls.rogue.muse.w29.whet.034"] = {
		"Two blades means twice the care, and the second always gets a little less. I try to swap which one I start with.",
		"The off-hand blade is the neglected sibling. I've started sharpening it first, out of guilt.",
	},
	["cls.rogue.muse.w29.whet.035"] = {
		"Never hide a knife somewhere you'd have to bend to reach. Bending is a sentence everybody can read.",
		"A hidden blade I can't reach while sitting is just a heavy secret.",
		"If I have to pat myself down to find it, it isn't hidden. It's lost.",
	},
	["cls.rogue.muse.w29.whet.036"] = {
		"walks a few steps, stops, adjusts a hidden strap at the small of {g:his|her} back, and walks on, satisfied.",
		"shrugs a cloak forward to cover the hilt riding at {g:his|her} back, and checks the drape over one shoulder.",
	},
	["cls.rogue.muse.w29.whet.037"] = {
		"Wet steel never goes in the sheath. I'd rather walk a mile with it bare and dripping than draw it later covered in orange freckles.",
		"Dry it first, always. A sheath holds damp like a grudge.",
	},
	["cls.rogue.muse.w29.whet.038"] = {
		"Rust. On you. After everything I've done for you.",
		"Look at you, freckled like an old apple. Shameful.",
	},
	["cls.rogue.muse.w29.whet.039"] = {
		"Sharpening is the closest I come to sitting still on purpose. The stone sets the pace, and for once I let something else decide.",
		"The rhythm of the stone is the one rhythm I don't have to watch. Everything else, I'm counting.",
		"Stone, steel, the small steady noise of them together. For a while there's nothing else I answer for.",
	},
	["cls.rogue.muse.w29.whet.040"] = {
		"tests a freshly honed edge on a dangling thread, and nods when the thread parts without a tug.",
		"shaves a few hairs from the back of one forearm with a fresh edge, inspects the patch, and looks pleased with the work.",
	},
	["cls.rogue.muse.w29.whet.041"] = {
		"People ask why I sharpen a blade I haven't used yet. Because the day I need it is a poor day to begin.",
		"Sharpen before, not after. After is too late, and the hands are less steady.",
	},
	["cls.rogue.muse.w29.whet.042"] = {
		"Knives for throwing ride in threes. One to miss, one to make them flinch, one I actually meant.",
		"Throwing knives are cheap for a reason: you lose them. Mine are plain, and I'm fond of them anyway.",
	},
	["cls.rogue.muse.w29.whet.043"] = {
		"picks a fleck of dried mud from the guard with a fingernail and flicks the dust away.",
		"polishes the pommel absently against a sleeve while looking at nothing in particular.",
	},
	["cls.rogue.muse.w29.whet.044"] = {
		"Cheap steel gives itself away on the stone: it crumbles instead of sharpening. I've learned to buy from slow smiths.",
		"A fast smith makes a pretty blade. A slow one makes an edge that holds. On the stone you can tell them apart.",
	},
	["cls.rogue.muse.w29.whet.045"] = {
		"Stay sharp. Somebody around here has to.",
		"You and me, blade. You keep the edge, I'll keep the head.",
	},
	["cls.rogue.muse.w29.wry.001"] = {
		"Any guard will nod at a warrior in plate and then stare at me for a good while. Steel gets a greeting. Leather gets a question.",
		"Guards look past the heavy armor every time and settle on me. Something about soft leather reminds them of their duty.",
	},
	["cls.rogue.muse.w29.wry.002"] = {
		"tries on a trustworthy smile, holds it a moment, and lets it go as a lost cause.",
		"practices an honest expression on nobody in particular, and the expression convinces no one, least of all its wearer.",
	},
	["cls.rogue.muse.w29.wry.003"] = {
		"Standing near a mage is like standing near a bonfire that has opinions. Lovely and warm, and every eye in the place finds you.",
		"Mages love to make a bright little flame over the palm. I love mages too, from a good distance, well outside the glow.",
	},
	["cls.rogue.muse.w29.wry.004"] = {
		"Paladins tell the truth without even checking first whether it's safe. I watch them the way I'd watch someone juggle knives: admiring, and standing well back.",
		"Ask a paladin a question and you get the answer, the whole answer, free of charge. I wouldn't last a single day living like that.",
	},
	["cls.rogue.muse.w29.wry.005"] = {
		"A shaman asks the earth for help and the earth answers. I ask a stuck drawer to open quietly and it shrieks. Everyone has a gift.",
		"Shamans carry totems that hum with the spirits. I carry a bent pin and a hopeful expression. The spirits have never once come calling.",
	},
	["cls.rogue.muse.w29.wry.006"] = {
		"A hunter's pet will find me in any crowd and sit down beside me looking terribly pleased. The hunter never apologizes.",
		"Of all the eyes in a crowd, the ones that pick me out first belong to a hunter's animal. It wags, or purrs, or growls, and everybody turns to see why.",
	},
	["cls.rogue.muse.w29.wry.007"] = {
		"Spend an hour beside a warlock and the demon at their heel, and suddenly I'm the trustworthy one. I could almost get used to the feeling.",
		"Warlocks are the only company that makes me look like the honest choice. People edge away from the demon straight toward me, and I haven't the heart to correct them.",
	},
	["cls.rogue.muse.w29.wry.008"] = {
		"If they ever hang me, I hope at least it's a decent rope. I'd hate to go out on something frayed.",
		"Every thief keeps a joke ready for the gallows. Mine is still being polished. I'd like it to get a laugh.",
	},
	["cls.rogue.muse.w29.wry.009"] = {
		"I've settled on my last words. 'That wasn't me.' Short, familiar, and possibly even true.",
		"Whatever finishes me, I've already picked what I'll say: 'In my defense, it was already open.'",
	},
	["cls.rogue.muse.w29.wry.010"] = {
		"rubs a worn copper between finger and thumb, the one coin {g:he|she} never spends, and puts it back in the very same pocket.",
		"touches the lucky copper sewn into a cuff, a small ritual done so quickly it could pass for scratching an itch.",
	},
	["cls.rogue.muse.w29.wry.011"] = {
		"Never whistle on a job, the old hands say. I've no idea why. I've never whistled on one and never been caught, so who am I to argue?",
		"Whistling at work brings the guards, according to the old hands. Nobody has tested it. Nobody intends to.",
	},
	["cls.rogue.muse.w29.wry.012"] = {
		"Left boot on first, always. I don't believe it matters. I just don't know anyone who started with the right and is still around to say so.",
		"I lace the left boot before the right. Pure superstition. I'd stop, if I could find one reason that felt stronger than the habit.",
	},
	["cls.rogue.muse.w29.wry.013"] = {
		"Dress plainly enough to blend into a crowd and sooner or later someone presses a copper into your hand out of pity. I keep them. Refusing seems rude.",
		"My finest disguise, apparently, is 'soul down on its luck'. Kind strangers sometimes offer me soup. I haven't the heart to say I've just eaten.",
	},
	["cls.rogue.muse.w29.wry.014"] = {
		"All my care, and a cat can still sit and stare at me until I feel obliged to leave.",
		"Cats see everything and tell no one. Of all the creatures in the world, they're the only ones that make me feel like an amateur.",
	},
	["cls.rogue.muse.w29.wry.015"] = {
		"I've read every wanted poster on every board I've passed. Not one of them is me. I tell myself that's skill. A small part of me is offended.",
		"Nobody has ever bothered to draw my face on a poster. Professionally, wonderful. Personally, a little hurtful.",
	},
	["cls.rogue.muse.w29.wry.016"] = {
		"I was buying bread. That's all. This is simply how my feet go.",
		"Bread. I was after bread. Must everyone look at me like that?",
	},
	["cls.rogue.muse.w29.wry.017"] = {
		"Innkeepers take one look and give me the table nearest the door. I'd have picked it anyway, but it stings to be read so fast.",
		"Every innkeeper seats me where they can keep an eye on me. Funny: it's the same seat I'd have chosen to keep an eye on them.",
	},
	["cls.rogue.muse.w29.wry.018"] = {
		"catches a toe on something entirely ordinary, stumbles, and recovers with the brisk dignity of someone who meant to do exactly that.",
		"trips over nothing at all, rights {g:himself|herself} at once, and glances about to see whether the world noticed.",
	},
	["cls.rogue.muse.w29.wry.019"] = {
		"Nearly anything opens for me without a sound. I have also, more than once, shoved hard at a door that had to be pulled. Both are true. Only one gets told.",
		"For all my care, the doors that defeat me are never the locked ones. They're the ones that open the other way.",
	},
	["cls.rogue.muse.w29.wry.020"] = {
		"Nothing ruins a discreet exit like a coin slipping out of a sleeve and ringing its way across the floor. Everyone turns. I bow, a little.",
		"A dropped coin is the loudest thing in the world. When it's mine, I pick it up slowly, as if I'd meant to study the floor.",
	},
	["cls.rogue.muse.w29.wry.021"] = {
		"Which name did I give last time? It was a good one. Very convincing. Gone completely.",
		"I'm sure I said a name. A fine, forgettable name. So forgettable I've lost it myself.",
	},
	["cls.rogue.muse.w29.wry.022"] = {
		"Something goes missing and every head turns to whoever wears soft leather. Usually I'm the one person present who certainly didn't take it.",
		"Lose a ring anywhere near me and I'm the first suspect. It's a compliment, of a sort, and an insult to whoever really has it.",
	},
	["cls.rogue.muse.w29.wry.023"] = {
		"I owe warriors more than they know. Every time one of them bellows and charges, a dozen eyes go that way, and none come mine.",
		"Long live warriors and their shouting. Nothing buys me a quiet minute like someone else being loud with total conviction.",
	},
	["cls.rogue.muse.w29.wry.024"] = {
		"Priests look at me with a gentle, patient sadness, as if they've already started praying for me. I've never asked. I suspect it's working.",
		"When a priest wishes me peace, the tone sounds less like a blessing and more like a hint.",
	},
	["cls.rogue.muse.w29.wry.025"] = {
		"Druids turn into cats and pad about without a sound. It took me an age to learn what they get by changing shape. Unfair doesn't begin to cover it.",
		"A druid in cat shape moves more softly than I do, and isn't even trying. I've decided not to think about it.",
	},
	["cls.rogue.muse.w29.wry.026"] = {
		"Two rogues in one place spend the whole time politely pretending not to see each other, and each knows exactly where the other keeps the knives.",
		"Nod to another rogue and you get nothing back. Ignore one, and you get a tiny, approving smile.",
	},
	["cls.rogue.muse.w29.wry.027"] = {
		"Nobody in this trade talks about growing old. It isn't modesty. The subject simply comes up so rarely.",
		"Rogues retire to the country, people say. Usually under it.",
	},
	["cls.rogue.muse.w29.wry.028"] = {
		"Sometimes a guard catches my eye, winks, and walks on. I'll never know what he knew. It spoils my whole week.",
		"Nothing unsettles me like a guard who smiles. A frown I understand. A smile means he knows something, or thinks he does.",
	},
	["cls.rogue.muse.w29.wry.029"] = {
		"Grown guards look straight through me. A child of six spots me at once and points. I've never found a technique that works on children.",
		"Children aren't fooled by anything. They see me, they point, and they announce it to everyone in earshot with enormous satisfaction.",
	},
	["cls.rogue.muse.w29.wry.030"] = {
		"When someone compliments my boots, I assume they're taking my measurements for a description. I say thank you anyway. Manners cost nothing.",
		"If a stranger tells me I have kind eyes, I spend the rest of the day wondering where I went wrong.",
	},
	["cls.rogue.muse.w29.wry.031"] = {
		"The first coin of any job goes to the first beggar I pass. It isn't kindness. Some in the trade swear luck notices, and I'm not about to find out otherwise.",
		"One coin from every job goes to someone who needs it more. Call it charity. I call it paying luck its share.",
	},
	["cls.rogue.muse.w29.wry.032"] = {
		"Merchants watch my hands the whole time I'm browsing. I've started browsing very slowly, just to give them the exercise.",
		"A merchant who sees me coming moves the small, precious things to the back of the stall. I admire the instinct. I'd do the same.",
	},
	["cls.rogue.muse.w29.wry.033"] = {
		"Look innocent. Innocent. No, that's worse.",
		"Relax the eyebrows. Soften the mouth. There: harmless. Almost.",
	},
	["cls.rogue.muse.w29.wry.034"] = {
		"If anyone asks, I was here the whole time. Which is true. That's what makes it so suspicious.",
		"For the record, I didn't do anything. I'd just like that written down somewhere, for once.",
	},
	["cls.rogue.muse.w29.wry.035"] = {
		"SI:7, they say, keeps a file on everyone worth watching. Some days I'm certain I'm in it. Other days I'm insulted that I'm not.",
		"Rumor has it SI:7 knows the name of every rogue in the kingdom. I'd love to know which one they've got for me.",
	},
	["cls.rogue.muse.w29.wry.036"] = {
		"They say whoever Ravenholdt sends never knocks. I knock on everything, so at least nobody will mistake me for one of theirs.",
		"Ravenholdt's people, the stories go, are never seen arriving. I make a point of being seen arriving now and then, just to avoid any confusion.",
	},
	["cls.rogue.muse.w29.wry.037"] = {
		"Folk in Orgrimmar give the Cleft of Shadow a wide berth, and anyone who comes out of it a long look. I've learned to enjoy the look.",
		"Mention business in the Cleft of Shadow and watch a grunt's eyebrows climb. Even the hardest of them keep a hand on their coin after that.",
	},
	["cls.rogue.muse.w29.wry.038"] = {
		"searches every pocket for a coin {g:he|she} would swear is there, finds a button instead, and puts the button away with dignity.",
		"turns out a pocket in hope, finds only lint, and smooths it back as if this had been the plan all along.",
	},
	["cls.rogue.muse.w29.wry.039"] = {
		"Some in the trade carry a rabbit's foot. I carry spare laces. Luck you can tie your boots with is the only kind I trust.",
		"Charms, tokens, lucky knots: I've seen them all on the belts of people in my line of work. The most reliable charm I know is a pocket with no hole in it.",
	},
	["cls.rogue.muse.w29.wry.040"] = {
		"If I'm ever caught, I plan to be so courteous about it that they feel bad.",
		"Should it ever end in a cell, at least nobody in it will ever have had better manners. The jailer will miss me.",
	},
	["cls.rogue.muse.w29.wry.041"] = {
		"Mages step through a portal and arrive in a capital in an instant. I walk. Every mile, I tell myself it builds character.",
		"Envy is beneath me. Mostly. Then a mage conjures supper out of the air and I remember what a loaf costs.",
	},
	["cls.rogue.muse.w29.wry.042"] = {
		"Healers keep a little extra patience for me. People in my trade tend to need mending in odd places, and to explain them badly.",
		"Ask a healer where rogues get hurt and you'll hear a sigh. Fingers, ankles and pride, mostly in that order.",
	},
	["cls.rogue.muse.w29.wry.043"] = {
		"For someone who studies every way out, I get lost on an open road with astonishing ease.",
		"A hidden door takes me a minute to find. A signpost, an hour. The trade sharpens some senses and leaves the rest to rot.",
	},
	["cls.rogue.muse.w29.wry.044"] = {
		"Walk softly long enough and you become a menace to ordinary people. I make grown cooks drop whole trays just by saying hello.",
		"Half the people I greet jump out of their skins. I've started clearing my throat politely before I speak. It barely helps.",
	},
	["cls.rogue.muse.w29.wry.045"] = {
		"hums a few bars of something, catches {g:himself|herself} at it, and stops with a guilty look.",
		"starts to whistle, thinks better of it, and turns the whistle into a small and very dignified cough.",
	},
	["cls.rogue.muse.w29.wry.046"] = {
		"Nobody in this line of work asks for danger pay. The whole job is danger. The pay is just a rumor.",
		"Risky? Of course. If it weren't, somebody honest would be doing it for half the price.",
	},
	["cls.rogue.muse.w29.wry.047"] = {
		"Now and then I think about honest work. Then I think about the hours, and the boss, and the itchy wool uniform, and the feeling passes.",
		"I could have been a baker. Up before the birds, flour in my ears, paid in copper. No, thank you.",
	},
	["cls.rogue.muse.w29.wry.048"] = {
		"glances over {g:his|her} shoulder out of habit while doing something perfectly innocent, then laughs softly at {g:himself|herself}.",
		"looks guilty for no reason at all, notices, and tries looking innocent instead, which is somehow worse.",
	},
	["cls.rogue.muse.w29.wry.049"] = {
		"sets a coin down face up, never the other way, as if it mattered.",
		"flips a coin to settle something small, dislikes the answer, and keeps flipping until the coin agrees.",
	},
	["cls.rogue.muse.w29.wry.050"] = {
		"Dogs bark at me in every town. Not hostile, exactly. More of a professional comment.",
		"No dog has ever trusted me, and no dog has ever been wrong. I respect them for it, from the far side of the road.",
	},
	["cls.rogue.muse.w29.wry.051"] = {
		"Death and taxes. I've dodged one my whole life. Give me time on the other.",
		"Taxes? Never paid one. Death, I'm working on.",
	},
	["cls.rogue.muse.w29.wry.052"] = {
		"What a splendid day of being completely ignored.",
		"Not one person noticed me. I could weep with pride.",
	},
	["cls.rogue.muse.w29.wry.053"] = {
		"Stand very still in a fine house wearing something plain, and someone will hand you a tray. I've carried more trays than I care to admit.",
		"The simplest disguise in the world is a servant's apron. The trouble is that people then expect you to serve.",
	},
	["cls.rogue.muse.w29.wry.054"] = {
		"Every scar I have has a funny story and a true one. I tell the funny one. The true one usually involves a fence I didn't see.",
		"Ask about a scar and I'll invent something heroic on the spot. Ask twice and you'll get a different hero. The truth involves a stair.",
	},
	["cls.rogue.muse.w29.wry.055"] = {
		"When anyone asks what I do, I say 'this and that'. It's the truest lie I know. Mostly it's that.",
		"'And what is it you do?' 'Oh, odd jobs.' Every job is odd, if you look at it closely enough.",
	},
	["cls.rogue.muse.w29.wry.056"] = {
		"knocks twice on the nearest piece of wood after saying something hopeful, then a third time, to be thorough.",
		"lets slip a hopeful remark, winces at having said it aloud, and quietly taps wood to cancel it out.",
	},
	["cls.rogue.muse.w29.wry.057"] = {
		"rehearses, quietly and to no one, a perfectly innocent explanation for something nobody has asked about.",
		"seems to be preparing an alibi, in silence and in great detail, for no reason anyone could name.",
	},
	["cls.rogue.muse.w29.wry.058"] = {
		"steps back into something that clatters, freezes, and then pretends with enormous conviction that it was someone else.",
		"knocks a small object loose, catches it a finger's width from the ground, and makes the faintest smug sound.",
	},
	["cls.rogue.muse.w29.wry.059"] = {
		"reads an imaginary wanted poster in the air, frowns at the poor likeness, and corrects the nose with one finger.",
		"mimes holding up a wanted notice beside {g:his|her} own face, judges the likeness poor, and lets the joke drop.",
	},
	["cls.rogue.muse.w29.wry.060"] = {
		"Me? A thief? I'm hurt. Accurate, but hurt.",
		"Suspicious? Me? Only partly, I assure you.",
	},
	["cls.rogue.muse.w29.wry.061"] = {
		"Lucky coin, lucky laces, lucky left boot. Good. Nothing can go wrong.",
		"Knock on wood. Once more. There. Now let the world try something.",
	},
	["cls.rogue.muse.w29.wry.062"] = {
		"Nobody saw that. Good. Moving along.",
		"That never happened. Agreed? Agreed.",
	},
	["cls.rogue.muse.w29.wry.063"] = {
		"Trainers have a particular smile for beginners trying to walk softly. I've been seeing a lot of it lately.",
		"My trainers keep telling me I'll get better. They say it very kindly, which is how I know how far I have to go.",
	},
]==])
