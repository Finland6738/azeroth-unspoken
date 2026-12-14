-- Base texts in English, ADR 0063: the lines of the paladin only (a rule that asks exactly this class). One source per
-- pack, context "class:paladin": built at login only for a character of this class, let go otherwise (LANG-2). The
-- rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("class:paladin", "enUS", "base_combat", [==[
	["battle.paladin.01"] = {
		"The Light does not ask for vengeance. It asks for justice. And today justice carries a hammer.",
		"The Light asks me to be just, not gentle. Today I will be just.",
	},
	["battle.paladin.02"] = {
		"Burn bright, O Light! Let the darkness remember your name!",
		"Light, give me a steady arm and clear eyes!",
	},
]==])

NS:RegisterContextTexts("class:paladin", "enUS", "base_spells", [==[
	["buff.paladin.01"] = { "May the Light bless you and make you steadfast as the stone of Ironforge." },
	["rezo.paladin.01"] = {
		"The Light does not forsake those who served it. Arise.",
		"Rise, in the Light. Your service is not over.",
	},
]==])

NS:RegisterContextTexts("class:paladin", "enUS", "base_life", [==[
	["lvl.08"] = {
		"The Light asks more of me. I will give it more.",
		"More strength in my hands, more weight on my shoulders. That is the Light's bargain.",
	},
]==])

NS:RegisterContextTexts("class:paladin", "enUS", "base_classes", [==[
	["cls.pal.battle.01"] = {
		"Darkness has many faces. The Light has but one, and today it is mine.",
		"What is rotten never stands long before an honest light. Let us see how long you last.",
		{ "By the Light that keeps watch over the living: go back whence you came, and do not look back.", depth = "elevated" },
	},
	["cls.pal.battle.02"] = {
		"I do not fear the dark. I carry it away, one step at a time.",
		"The hammer is heavy. The hand that swings it must be steadier still.",
	},
	["cls.pal.victory.01"] = {
		"Justice is done. Let mercy do the rest.",
		"It's over. Now we tend the wounded. All of them, theirs too.",
	},
	["cls.pal.lowhp.01"] = {
		"The Light never promised me a long life. Only a righteous one.",
		"If I must fall, let it be in front of someone. Never behind.",
		{ "Light, I do not ask to be spared. Only to stand for as long as I am needed.", depth = "elevated" },
	},
	["cls.pal.muse.01"] = {
		"The hammer is easy to lift. It is faith that sometimes weighs like a mountain.",
		"They call me a champion of the Light. No one asks what I see at night, when the Light is silent.",
	},
	["cls.pal.heal.01"] = {
		"You are not alone. The Light walks with you, and I with it.",
		"Lean on me. The Light will carry the rest.",
	},
	["cls.paladin.attack.001"] = {
		"The seal breaks. Take all of it!",
		"Here it comes. Every bit of it.",
	},
	["cls.paladin.attack.002"] = {
		"Into the dark with you, and stay there!",
		"The Light finds you, wherever you crawl. It always will.",
	},
	["cls.paladin.attack.003"] = {
		"Hammer down!",
		"Steady... now!",
		"Feel the weight of it!",
	},
	["cls.paladin.battle.001"] = {
		"Behind me. Now.",
		"Stay behind me. I'm the one wearing the armor.",
		"Everyone behind me. I'll take the first blow.",
	},
	["cls.paladin.battle.002"] = {
		"Light, make me a wall they cannot climb.",
		"Light, burn in the armor and not in my temper.",
	},
	["cls.paladin.battle.003"] = {
		"Aura up. Seal set. Breathe once, then go.",
		"Seal, then strike. Don't rush it.",
		"Patience. The seal does the talking.",
	},
	["cls.paladin.battle.004"] = {
		"squares {g:his|her} shoulders, and a faint radiance seems to settle over the armor like a fine frost.",
		"raises {g:his|her} weapon in a short salute to the foe before stepping forward, a pale light along its edge.",
	},
	["cls.paladin.battle.005"] = {
		"I'd ask you to surrender, but I know that look.",
		"I was taught to offer mercy first. Consider it offered. And refused, I suppose.",
		"There's still time to walk away. No? Pity.",
	},
	["cls.paladin.battle.006"] = {
		"Hold! Nothing gets past while I'm standing!",
		"Not one step past me.",
	},
	["cls.paladin.battle.007"] = {
		"Every fight, I begin it hoping it will be the last one needed. It never is.",
		"I don't enjoy this. I simply do it well.",
	},
	["cls.paladin.battle.008"] = {
		"By the Light, you'll find me harder to move than you think.",
		"The Light stands here. So do I.",
	},
	["cls.paladin.buff.001"] = {
		"Go blessed. Try to deserve it.",
		"There. Carry this blessing lightly, and use it well.",
	},
	["cls.paladin.buff.002"] = {
		"There's your blessing. Don't make me regret it.",
		"One blessing, freshly made. No refunds.",
		"You're blessed now. Try to look the part.",
	},
	["cls.paladin.heal.001"] = {
		"Light, close this.",
		"Hold still. The Light is warmer than it looks.",
	},
	["cls.paladin.heal.002"] = {
		"The warmth leaves my hands and goes where it is needed. I never feel poorer for it.",
		"Healing feels like handing over the last coal of a fire and watching it catch somewhere else.",
	},
	["cls.paladin.heal.003"] = {
		"{target}, up. You're not done.",
		"Easy, {target}. I've got you.",
		"{target}, the Light isn't finished with you.",
	},
	["cls.paladin.lowhp.001"] = {
		"Is that all? I've taken worse kicks from a stubborn horse.",
		"I've sat through sermons that hurt more. Come on!",
	},
	["cls.paladin.lowhp.002"] = {
		"Breathe. The armor is still on, the arm still moves. That's enough to keep going.",
		"Knees, don't you dare. Not yet.",
	},
	["cls.paladin.lowhp.003"] = {
		"staggers, and the light about {g:him|her} flares brighter instead of fading.",
		"drops to one knee, then pushes up again on the haft of {g:his|her} weapon, jaw set, a dim light flickering at the edges of the armor.",
	},
	["cls.paladin.lowhp.004"] = {
		"The edge, then. I have seen it up close for others often enough. Strange to be the one leaning over.",
		"The last mercy is still there, if I need it. Not yet. Not yet.",
	},
	["cls.paladin.muse.001"] = {
		"The Light never speaks in words. It feels more like standing up straight.",
		"People expect the Light to shout. With me it mostly sighs, and nudges.",
		"When the Light comes, it is less like a voice and more like remembering where I left my courage.",
	},
	["cls.paladin.muse.002"] = {
		"Armor is heavy, and that is the point. Every step should cost something when you mean to stand between others and harm.",
		"I learned to march in mail. Comfort was the first thing I gave up.",
	},
	["cls.paladin.muse.003"] = {
		"A hammer does not cut and does not lie. It simply arrives.",
		"I like a hammer for its honesty. Everyone can see it coming.",
	},
	["cls.paladin.muse.004"] = {
		"Yes, the armor is polished. No, not for vanity. Mostly.",
		"Shining armor is a terrible idea for sneaking. Good thing I never sneak.",
		"I'm told I clank. I prefer to think of it as announcing myself.",
	},
	["cls.paladin.muse.005"] = {
		"pauses to tighten a strap on {g:his|her} gauntlet, testing the fit with a slow clench of the fist.",
		"rubs a thumb over a dent in {g:his|her} armor, as though remembering who put it there.",
	},
	["cls.paladin.muse.006"] = {
		"The Silver Hand was meant to outlive its founders. Some days I wonder what is left of it, beyond those who still carry the oath.",
		"The old order of the Silver Hand is scattered now. Some days the oath feels like a house with half its walls gone.",
	},
	["cls.paladin.muse.007"] = {
		"A blessing costs me nothing anyone can see. That's why I try never to give one carelessly.",
		"I bless strangers every day. It is the easiest generosity there is, and somehow still the one people remember.",
	},
	["cls.paladin.muse.008"] = {
		"An aura is a strange gift. Whoever stands near me holds up a little better, and none of them asked.",
		"I carry a small ring of protection with me wherever I go. Most people never notice it, which is just as well.",
	},
	["cls.paladin.muse.009"] = {
		"Somebody has to stand at the front. Better someone wearing armor.",
		"Courage has little to do with it. I simply have better armor.",
		"Front line, every time. Someone has to give the archers something to look at.",
	},
	["cls.paladin.muse.010"] = {
		"The Light does not make me right. It makes me responsible. Those are very different burdens.",
		"Some think the Light chooses sides. I think it only asks who will stand up, and waits.",
	},
	["cls.paladin.muse.011"] = {
		"lifts a hand, and a faint warmth seems to gather in the palm before {g:he|she} lets it fade, unused.",
		"bows {g:his|her} head briefly, lips moving, then squares {g:his|her} shoulders as if a weight had settled into place.",
	},
	["cls.paladin.muse.012"] = {
		"Every paladin keeps one last mercy for the worst moment. I hope I spend mine on someone else.",
		"The deepest healing I know empties me completely. I keep it like a coin sewn into a coat, for the day there is no other way.",
		"I could pour everything I have into one wounded body in a single breath. Knowing that changes how I look at people.",
	},
	["cls.paladin.muse.013"] = {
		"A seal is a promise made to the weapon. Striking with it is keeping the promise.",
		"First you set the seal, then you deliver it. Half the craft is knowing when to let go.",
	},
	["cls.paladin.quest_complete.001"] = {
		"A promise kept. That's the only kind of glory I trust.",
		"Done as I said I'd do it. The rest is just reward.",
	},
	["cls.paladin.quest_complete.002"] = {
		"It's done. If you need me again, follow the clank of the armor.",
		"Finished. Call on me if there's more.",
	},
	["cls.paladin.quest_complete.003"] = {
		"accepts the thanks with a small bow, as if it were owed to someone else.",
		"inclines {g:his|her} head to the one who asked, then sets a hand to {g:his|her} chest in a quiet, formal gesture.",
	},
	["cls.paladin.quest_complete.004"] = {
		"Most days an oath lives in small tasks, not on battlefields. In fetching, mending, carrying.",
		"Nobody sings of the errands. Still, an oath is mostly made of them.",
		"This is the part of the oath nobody sees, and the part I'm proudest of.",
	},
	["cls.paladin.quest_progress.001"] = {
		"That's all of it. Now to carry word back, as promised.",
		"Finished out here. A promise isn't kept until the one who asked hears of it.",
	},
	["cls.paladin.rezother.001"] = {
		"Breathe. Open your eyes. It was only a moment, as such things go.",
		"The Light has lent you another day. Spend it kindly.",
	},
	["cls.paladin.threat.001"] = {
		"Walk away. I'm offering this once, and I'm being generous.",
		"You can leave on your feet, or be carried. Choose quickly.",
		"I was asked to show mercy. I have, up to now.",
	},
	["cls.paladin.threat.002"] = {
		"The Light sees what you mean to do. So do I.",
		"Step back. The Light is patient. My arm, less so.",
	},
	["cls.paladin.victory.001"] = {
		"Stand down. It's finished.",
		"That's enough. No one else needs to fall here.",
	},
	["cls.paladin.victory.002"] = {
		"Breathe. Check the straps, then the weapon, then the bruises. In that order.",
		"Armor first, then the bruises. The order matters more than it seems.",
	},
	["cls.paladin.victory.003"] = {
		"lowers {g:his|her} weapon and stands a moment in silence, head bowed over the fallen.",
		"wipes the weapon clean and sets it at {g:his|her} side, the glow about {g:him|her} slowly dimming.",
	},
	["cls.paladin.victory.004"] = {
		"Another dent. The smith is going to adore me.",
		"I'll be scrubbing this armor for days.",
		"Somebody owes me a new strap. Probably me.",
	},
	["cls.paladin.victory.005"] = {
		"I take no pleasure in this part. The Light keeps me standing; it does not keep me from feeling.",
		"Victory has a weight too. I carry it the way I carry my arms: carefully.",
	},
	["cls.paladin.victory.006"] = {
		"The Light held. Thank it, not me.",
		"Give thanks to the Light. My arm only followed.",
		"Not my strength alone. Never my strength alone.",
	},
	["cls.paladin.victory.007"] = {
		"A clean fight, a quick end. That's the most mercy a battle allows.",
		"It ended quickly. Out here, that is what kindness looks like.",
	},
	["cls.paladin.victory.008"] = {
		"Still standing. The armor held, the arm held, the Light held.",
		"Feet planted, armor whole, and still here. Good.",
	},
	["cls.paladin.victory.009"] = {
		"Was that justice, or only the stronger arm? I ask every time. I hope I never stop asking.",
		"The Light gave me the strength. Whether I used it well is my question, not its.",
	},
	["cls.paladin.victory.010"] = {
		"plants the head of {g:his|her} weapon on the ground and leans on it, breathing slowly until the shaking stops.",
		"presses a gauntleted hand to {g:his|her} chest and takes a long, steadying breath.",
	},
	["cls.paladin.buff.w02.01"] = {
		"A blessing laid on early is a wall built before the siege. I'd rather build walls.",
		"Given freely, and meant. A blessing handed out grudgingly weighs nothing at all.",
	},
	["cls.paladin.heal.w02.01"] = {
		"sets a steady hand on the hurt, and warm light gathers there until the pain has nowhere left to stand.",
		"speaks a short, plain word over the wound and keeps {g:his|her} hand there until the bleeding stops.",
	},
	["cls.paladin.buff.w06.001"] = {
		"raises a hand in a short, plain gesture, and a gold shimmer settles over the shoulders and fades into them.",
		"draws a small sign in the air, and for a moment the light around {g:him|her} turns warmer, like late sun on a wall.",
	},
	["cls.paladin.heal.w06.001"] = {
		"The Light does not ask whether the wound was earned. Neither do I, until afterwards.",
		"I've never had to coax the Light into mending. The hard part is making myself stop swinging long enough to ask.",
	},
	["cls.paladin.heal.w06.002"] = {
		"The weapon can wait a heartbeat. The Light has other work for these hands.",
		"Strike, mend, strike again. The Light keeps a paladin busy.",
	},
	["cls.paladin.heal.w06.003"] = {
		"On your feet when you're ready, not before. The Light has given you a little time.",
		"Breathe through it. I've asked for you, and the Light has answered.",
		"Steady now. That wound belongs to yesterday.",
	},
	["cls.paladin.heal.w06.004"] = {
		"nods once, short and satisfied, as the hurt gives way, the way one nods at a duty done properly.",
		"sets {g:his|her} jaw while the pain eases, as though the healing were one more duty to stand through.",
	},
	["cls.paladin.heal.w06.005"] = {
		"One swallow and back to the front. Prayers take longer than corks.",
		"Down in one, like a soldier's ration. The Light can have my hands again in a moment.",
	},
	["cls.paladin.heal.w06.006"] = {
		"Everything I have left, poured out at once. I'll be empty a long while after, and glad of it.",
		"All of it, at once. The Light keeps no reserve when I ask like this.",
	},
	["cls.paladin.heal.w06.007"] = {
		"presses a gauntleted palm to the hurt, and the Light comes up through it like warmth through a stone hearth.",
		"says the Light's name once, plainly, and a gold glow runs over the wound and leaves it whole.",
	},
	["cls.paladin.heal.w06.008"] = {
		"The bruise mends for free. The dent in the armor is another matter.",
		"Flesh puts itself right. The smith, sadly, still charges for the armor.",
	},
	["cls.paladin.heal.w06.009"] = {
		"A warlock's stone in a paladin's hand. The Light and I have agreed not to discuss it.",
		"Warlock work, and it mends all the same. I'll make my peace with the Light about it later.",
	},
	["cls.paladin.rezother.w06.001"] = {
		"Rise. Whatever the fall cost you, the Light has paid it.",
		"Up you get. I came as fast as I could; the rest is yours.",
	},
	["cls.paladin.attack.w07.001"] = {
		"Judgement! Weighed, and struck.",
		"There's your verdict. Delivered in person.",
		"Judged. Short trial.",
	},
	["cls.paladin.attack.w07.002"] = {
		"Stay right there. That's an order from the Light.",
		"Hold still. Justice is heavier than it looks.",
		"Head spinning? Good. Think about your choices.",
	},
	["cls.paladin.attack.w07.003"] = {
		"Let go of this world. The Light is prying your fingers loose.",
		"Whatever keeps you walking, I'm cutting the strings.",
	},
	["cls.paladin.attack.w07.004"] = {
		"Burn in something cleaner than your own fire.",
		"This is how the Light says no to your kind.",
	},
	["cls.paladin.attack.w07.005"] = {
		"You're almost done. Let me finish the sentence.",
		"The last word goes to the hammer.",
	},
	["cls.paladin.attack.w07.006"] = {
		"Count the mana, watch the swing. The Light does the rest.",
		"Spend it where it counts. Every spell is borrowed warmth.",
		"One breath per cast. No more, no less.",
	},
	["cls.paladin.attack.w07.007"] = {
		"speaks a single hard word, and light leaps from {g:his|her} hand like a spark from struck steel.",
		"thrusts out a gauntleted fist, and a flare of gold answers it.",
	},
	["cls.paladin.attack.w07.008"] = {
		"More Light for you. It's free, and you'll hate every bit of it.",
		"Seconds? The Light is very generous with your sort.",
	},
	["cls.paladin.attack.w07.009"] = {
		"brings the weapon around in a short, heavy arc, the glow along it flaring at the moment of the blow.",
		"steps into the strike with {g:his|her} whole weight, armor ringing with it.",
	},
	["cls.paladin.attack.w07.010"] = {
		"Seal on. Now every swing speaks for the Light.",
		"Sealed. Let's see you shrug that off.",
	},
	["cls.paladin.attack.w07.011"] = {
		"Take it. It's the cleanest thing that's touched you in years.",
		"Feel that warmth? It isn't on your side.",
		"That's the Light, and it's in no mood.",
	},
	["cls.paladin.battle.w07.001"] = {
		"You'll have to go through me first, and I'm told I'm a long way through.",
		"I'm the first thing you meet here. Make your peace with that.",
		"Whatever you came looking for, I'm standing in the way of it.",
	},
	["cls.paladin.battle.w07.002"] = {
		"Weight on the back foot. Let it come to me; I'm built for receiving.",
		"Don't chase. A paladin who chases has already given up the ground.",
		"Let it swing first. Armor is for exactly this.",
	},
	["cls.paladin.battle.w07.003"] = {
		"touches two fingers to the brow, then to the chest, and a faint gold seeps along the edge of {g:his|her} weapon.",
		"murmurs a few plain words, and the air close about {g:him|her} warms as if a door had opened on a lit room.",
	},
	["cls.paladin.battle.w07.004"] = {
		"You picked the one in the shiny armor. Bold. Not wise, but bold.",
		"Of everyone on this road, you chose the one who glows. Interesting choice.",
		"Go on. Everyone wants to dent a paladin once.",
	},
	["cls.paladin.battle.w07.005"] = {
		"I swore an oath to stand against things like this. I keep my oaths.",
		"There's an oath in me older than this fight. It says: stand.",
		"My oath has a short clause for moments like this one. It reads: hold.",
	},
	["cls.paladin.battle.w07.006"] = {
		"Back to the ground with you. The Light will tuck you in.",
		"You were buried once already. I'll make the second time stick.",
		"Whoever woke you did you no kindness. I'll undo it.",
	},
	["cls.paladin.battle.w07.007"] = {
		"Whatever fire you crawled out of, it can have you back.",
		"You smell of sulfur and bad bargains. Let's be done with you.",
		"A demon. Good. With you I never have to wonder whether it's deserved.",
	},
	["cls.paladin.battle.w07.008"] = {
		"The old paladins say the Light takes no joy in a fight. Then why does it come so quickly when one starts?",
		"We're taught the Light is gentle. Nobody explains why it answers fastest with a weapon in my hand.",
	},
	["cls.paladin.battle.w07.009"] = {
		"Right. Let's see whether the smith earned his fee on this armor.",
		"Good. I haven't been polishing this armor for nothing.",
	},
	["cls.paladin.battle.w07.010"] = {
		"settles the weight of {g:his|her} armor with one shrug and steps squarely into the foe's path.",
		"plants {g:his|her} feet wide, armor creaking, and lifts {g:his|her} chin as if to be seen clearly.",
	},
	["cls.paladin.battle.w07.011"] = {
		"Keep your eyes on me. If it's looking at me, it isn't looking at you.",
		"Mine. Let it come for me; you hit it from the side.",
		"I'll hold its attention. You make it regret that.",
	},
	["cls.paladin.battle.w07.012"] = {
		"Count them: who's hurt already, who's reckless, who'll need the Light first. Then fight.",
		"Half my eye on the foe, half on the others. A paladin never gets to watch only one thing.",
	},
	["cls.paladin.battle.w07.013"] = {
		"Light, I'll do the striking. You do the judging.",
		"Light, you decide what this one deserves. I'll only deliver it.",
	},
	["cls.paladin.battle.w07.014"] = {
		"I've marched for hours in this armor. You picked a poor moment to annoy me.",
		"Hours of road in full armor, and now you. Your timing is terrible.",
	},
	["cls.paladin.battle.w07.015"] = {
		"The Alliance asks me to keep its people safe. You're one of the reasons it has to ask.",
		"I serve the Alliance and the Light, and neither of them told me to let you pass.",
		"Nothing personal. You wear the wrong colors in the wrong place.",
	},
	["cls.paladin.battle.w07.016"] = {
		"Bigger than me, older than me, stronger than me. The Light has never cared much for those numbers.",
		"Too much for me, by any honest count. Good thing the Light was never much good at sums.",
	},
	["cls.paladin.battle.w07.017"] = {
		"You're outmatched, and you know it. Run, and I won't follow.",
		"Let's not do this. You can't win, and I'd rather not be the one to teach you that.",
	},
	["cls.paladin.battle.w07.018"] = {
		"draws a slow breath, and a pale ring of light spreads out from {g:him|her} across the ground, steady as a held note.",
		"lets the aura settle about {g:him|her}, a faint shimmer at the edge of sight that does not waver.",
	},
	["cls.paladin.battle.w07.019"] = {
		"A big one. Good. I'd hate to have dressed up for nothing.",
		"Now this is worth the polish on my armor.",
		"They'll tell of this one, whichever way it goes. Let's give them a good ending.",
	},
	["cls.paladin.battle.w07.020"] = {
		"Plate now, head to heel. I still flinch at the first blow, and I hope I always will.",
		"All this plate, and the first strike still finds the same old fear underneath. Good. Fear keeps me honest.",
	},
	["cls.paladin.battle.w07.021"] = {
		"The old paladins say your kind broke the Silver Hand. Then I'm a piece of it that never got the message.",
		"The old stories say the Silver Hand fell to the Scourge. Some of its oath still walks, and it's walking at you.",
	},
	["cls.paladin.battle.w07.022"] = {
		"I've no quarrel with you, beast. Sadly, you've got one with me.",
		"I'd bless you and send you on your way, but you don't look the type to hold still for it.",
		"Easy... easy. No? All right, then.",
	},
	["cls.paladin.battle.w07.023"] = {
		"Seal first, judgement second, and a word with you after that, if you're still listening.",
		"The seal goes on, the judgement comes down. Object quickly, if you mean to.",
	},
	["cls.paladin.battle.w07.024"] = {
		"Mana for two heals, kept back no matter what. Everything else I can spend on this.",
		"Keep enough in reserve to mend myself twice. The rest goes into the fight.",
	},
	["cls.paladin.battle.w07.025"] = {
		"Come forward and be weighed. The Light keeps honest scales.",
		"Step up to the scales. I'll read out what they say.",
	},
	["cls.paladin.battle.w07.026"] = {
		"flexes {g:his|her} fingers inside the gauntlet, one by one, then closes them around the grip.",
		"rolls {g:his|her} shoulders once under the armor and lets out a long breath through the nose.",
	},
	["cls.paladin.battle.w07.027"] = {
		"I'd rather be mending fences somewhere. But here you are, and here I am.",
		"There are a hundred things I'd rather be doing. None of them would let you pass.",
	},
	["cls.paladin.battle.w07.028"] = {
		"I knew you were coming, cold thing. The Light has a nose for your kind.",
		"You can't creep up on a paladin. The dead give themselves away with that chill.",
	},
	["cls.paladin.battle.w07.029"] = {
		"Each time I ask, I half expect silence. Each time, the warmth comes anyway.",
		"I never quite trust the Light to answer until it does. It hasn't failed me yet; I keep checking.",
	},
	["cls.paladin.battle.w07.030"] = {
		"You picked a fight with an oath. Oaths don't get tired.",
		"I promised to stop things like you. Promises don't tire, and neither will I.",
	},
	["cls.paladin.battle.w07.031"] = {
		"No sermon today. You'll get the short version.",
		"I'd preach at you first, but you don't strike me as the listening sort.",
	},
	["cls.paladin.battle.w07.032"] = {
		"faces the dead thing squarely, and the light about {g:him|her} sharpens, white and hard as struck flint.",
		"steps toward the undead without hesitation, and a hard glow gathers along {g:his|her} arms.",
	},
	["cls.paladin.battle.w07.033"] = {
		"The Light was here before you, demon, and it will be here after.",
		"Every bargain that brought you here ends at this spot.",
	},
	["cls.paladin.battle.w07.034"] = {
		"Not anger. Never anger. Just the next right thing, done all the way.",
		"Keep it clean. A paladin who fights angry is only a soldier with a glow.",
	},
	["cls.paladin.battle.w07.035"] = {
		"Hit hard and don't worry about the bruises. Mending is my end of this.",
		"Swing freely. Anything it does to you, I'll undo.",
	},
	["cls.paladin.battle.w07.036"] = {
		"Full plate, a seal, and the Light at my back. And you brought... that. Brave.",
		"I've got plate, a seal and an aura. You've got enthusiasm. It's a start.",
	},
	["cls.paladin.battle.w07.037"] = {
		"Let's give the Light something worth watching.",
		"Here's a fight the Light can be proud of. Let's make it so.",
	},
	["cls.paladin.battle.w07.038"] = {
		"One breath for the Light, one for the oath, and the third for the fight.",
		"Breathe in what I believe. Breathe out what I fear. Then go.",
	},
	["cls.paladin.battle.w07.039"] = {
		"Nobody paints this part of the oath on a banner. Still part of it.",
		"Glory's for the songs. This is just the oath, doing its work.",
	},
	["cls.paladin.battle.w07.040"] = {
		"Let it end quickly, for both our sakes. That's the only prayer I have for this.",
		"Quick and clean, if I can manage it. That much I owe even an enemy.",
	},
	["cls.paladin.battle.w07.041"] = {
		"I'm only a lantern. You'll see what the Light behind me thinks of you.",
		"Don't look at me. Look at what's shining through.",
	},
	["cls.paladin.battle.w07.042"] = {
		"fixes the foe with a level stare, the kind that has already reached a verdict.",
		"narrows {g:his|her} eyes at the enemy as if reading a charge sheet, and finding every line of it true.",
	},
	["cls.paladin.battle.w07.043"] = {
		"Good, a fight. I was starting to feel overdressed.",
		"Ah, finally. All this armor was getting lonely.",
	},
	["cls.paladin.battle.w07.044"] = {
		"Push, then. I was trained to be the thing that doesn't move.",
		"You can push me back a step. Getting a second one will cost you.",
	},
	["cls.paladin.battle.w07.045"] = {
		"Wait for the first swing. Answer the second.",
		"Don't open with everything. A paladin outlasts; that's the whole craft.",
	},
	["cls.paladin.battle.w07.046"] = {
		"In the Light's name, and with my own two hands.",
		"The Light lends the strength. The hands are mine, and they're ready.",
	},
	["cls.paladin.battle.w07.047"] = {
		"I've stood against worse than you, and I've always walked away on my own feet.",
		"Whatever you are, I've faced uglier and outlasted it.",
	},
	["cls.paladin.battle.w07.048"] = {
		"lays a palm flat against {g:his|her} own chest for a heartbeat, as though setting a seal there before the fight.",
		"lowers {g:his|her} head for the space of a breath, then lifts it with the look of someone who has been answered.",
	},
	["cls.paladin.battle.w07.049"] = {
		"Come on. I didn't put on all this metal to stand around.",
		"Well? I didn't haul this much steel out here to admire the view.",
	},
	["cls.paladin.battle.w07.050"] = {
		"Every fight might be my last. I've learned to set my affairs in order in the space of one breath.",
		"If this is the one that ends me, let it find me facing forward.",
	},
	["cls.paladin.battle.w07.051"] = {
		"Somewhere, someone sleeps safer because I'm out here. That's reason enough.",
		"Every foe stopped here is one that never reaches a village. Good enough for me.",
	},
	["cls.paladin.battle.w07.052"] = {
		"If this goes poorly, I have a trick. If it goes very poorly, I have a shield nobody can touch.",
		"Do your worst. I can do something few others can: simply stop being hittable for a while.",
	},
	["cls.paladin.buff.w07.001"] = {
		"A blessing on my own shoulders first. Asking for help is part of the oath, even when I'm the one answering.",
		"I bless myself the way I'd check my straps: not from vanity, only because I'm the one who'll be wearing it.",
		"Before anyone else, I bless the one I'm sure will be there. Myself, as it happens.",
	},
	["cls.paladin.buff.w07.002"] = {
		"lays a flat hand over {g:his|her} own heart and speaks a short word, and a faint gold sinks in under the palm.",
		"blesses {g:himself|herself} with the plain economy of someone lacing boots, and the glow fades almost before it shows.",
	},
	["cls.paladin.buff.w07.003"] = {
		"Might, on my own arm. The weapon feels lighter, which means the next blow lands heavier.",
		"A little more weight behind every swing. The Light isn't shy about lending muscle.",
		"Might first. How I spend it, I'll find out along the way.",
	},
	["cls.paladin.buff.w07.004"] = {
		"Wisdom for myself, which mostly means the mana refills quicker. The real kind I still have to find on foot.",
		"They call it Wisdom. It fills my well faster. Whether it makes me any wiser is another question.",
	},
	["cls.paladin.buff.w07.005"] = {
		"Untouchable for a few heartbeats, and unable to swing. It isn't courage, but it's how I live to have some later.",
		"No blade can reach me, and my own hands are tied. A strange gift, and right now a welcome one.",
	},
	["cls.paladin.buff.w07.006"] = {
		"Let them try to pin me down now. For a while my feet answer only to me.",
		"No snare, no grip, no slowing. For a few breaths the ground can't hold me.",
	},
	["cls.paladin.buff.w07.007"] = {
		"Salvation, on myself. Not for my soul; only so the brute up front looks at someone else.",
		"The grandest name of the lot, and all it does is make me less interesting to whatever's angry.",
	},
	["cls.paladin.buff.w07.008"] = {
		"A blessing that makes the Light land harder on me. Odd thing to ask for, unless you know how often I'll need it.",
		"Light upon Light. The next mending that reaches me will reach deeper.",
	},
	["cls.paladin.buff.w07.009"] = {
		"Blessed myself. Someone had to, and I was standing right here.",
		"The first blessing goes to the one doing the blessing. Rank has its privileges.",
		"Self-service blessing. The recipient has no complaints so far.",
	},
	["cls.paladin.buff.w07.010"] = {
		"Blessing myself has a whiff of vanity about it. Then I remember who has to stand at the front, and the feeling passes.",
		"Is it pride, to point the Light at myself? I've decided it's maintenance. The Light hasn't objected.",
		"There's a little pride in it, laying the Light on my own head. I let the pride go and keep the blessing.",
	},
	["cls.paladin.buff.w07.011"] = {
		"pauses a moment to lay a blessing on {g:himself|herself}, quick as tightening a belt, then moves on.",
		"mutters a blessing over {g:his|her} own head and shrugs it on like an old, familiar cloak.",
	},
	["cls.paladin.buff.w07.012"] = {
		"Blessing done. Let's see what the road has in store.",
		"There. The Light's on my shoulders; the rest is up to my arm.",
		"Blessing's on. Whatever lies ahead will meet the two of us.",
	},
	["cls.paladin.buff.w07.013"] = {
		"A blessing given to oneself is quieter than one given away. No one to look up, no one to nod. Just the warmth, settling.",
		"I like the moment the blessing settles: no flare, only a small warmth that stays, like a stone that has kept the sun.",
		"Laid on myself, the blessing makes no show. It simply moves in, like a tenant who pays on time.",
	},
	["cls.paladin.buff.w07.014"] = {
		"Only one blessing of mine can sit on any back, mine included. Choosing which is a small, honest puzzle.",
		"A few minutes of blessing, then it fades and I lay it on again. Faith needs renewing too.",
	},
	["cls.paladin.buff.w07.015"] = {
		"I'd ask a priest, but the nearest one is never where I am. So.",
		"Blessing yourself: the Light's version of cutting your own hair. Works fine if nobody looks too closely.",
	},
	["cls.paladin.buff.w07.016"] = {
		"Light, go with me as far as I go, and a step past it.",
		"Light upon my head and my hands. That will do for the lining of my armor.",
	},
	["cls.paladin.buff.w07.017"] = {
		"The first blessing goes on me for a selfish reason: a paladin who falls early protects no one.",
		"Keeping myself standing is part of keeping others standing. The blessing goes where it does most good, and sometimes that's here.",
	},
	["cls.paladin.buff.w07.101"] = {
		"A blessing for you. It weighs nothing and it'll still carry some of your load.",
		"There. The Light's on your shoulders now, as well as mine.",
		"Take this with you. The Light is generous, but it likes to be used.",
	},
	["cls.paladin.buff.w07.102"] = {
		"Blessed. No, you don't have to kneel. Though it wouldn't hurt.",
		"You're blessed. Try not to let it go to your head; it was meant for your arms.",
	},
	["cls.paladin.buff.w07.103"] = {
		"I don't need to know a name to wish someone well. The blessing doesn't ask either.",
		"Whatever they're about to do, they'll do it a little stronger. I hope it's something good.",
		"The blessing lands and nobody even turns round. Good. A blessing shouldn't need an audience.",
	},
	["cls.paladin.buff.w07.104"] = {
		"raises an open hand toward the other, and a soft gold settles over them like pollen and is gone.",
		"sketches a brief sign toward the one before {g:him|her}, as plain and certain as a handshake.",
	},
	["cls.paladin.buff.w07.105"] = {
		"Nothing can touch you now, and you can't touch anything. Step back and breathe.",
		"You're untouchable for a few heartbeats. Use them to get clear, not to show off.",
	},
	["cls.paladin.buff.w07.106"] = {
		"Your legs are your own again. Run or charge, whichever you prefer.",
		"Whatever had hold of your feet just lost its grip. Move.",
		"Free to move. Don't waste it standing still.",
	},
	["cls.paladin.buff.w07.107"] = {
		"Might, for you. Hit things a little harder than you meant to.",
		"Your arm's heavier now, in the good way. Put it to use.",
		"There's some of the Light's strength in your swing now. Aim it well.",
	},
	["cls.paladin.buff.w07.108"] = {
		"Salvation, for them. Their soul is their own affair; this only makes the angry things look elsewhere.",
		"A grand name for a quiet favor: whoever wears it simply becomes less worth chasing.",
	},
	["cls.paladin.buff.w07.109"] = {
		"Some need a stronger arm, some a fuller well of mana. A moment's look, and I decide.",
		"Choosing a blessing for someone is a quick reading: how they stand, what they carry, what they're about to do.",
	},
	["cls.paladin.buff.w07.110"] = {
		"A good blessing is like a good strap: nobody thinks of it until the moment it holds.",
		"They'll forget it's there within a minute. That's fine; it won't forget them.",
	},
	["cls.paladin.buff.w07.111"] = {
		"Go in the Light, and come out the far side of whatever's waiting.",
		"May it hold when you need it most, and go unnoticed the rest of the time.",
		"The Light keep you on your feet, and me close enough to help.",
	},
	["cls.paladin.farewell.w07.001"] = {
		"Farewell. Walk upright, and keep someone at your back.",
		"Safe roads to you. If trouble finds you, find a paladin.",
		"Until next time. Mind the dark places, and don't let pride stop you calling for help.",
	},
	["cls.paladin.greet.w07.001"] = {
		"Greetings. If there's trouble on your road, I'd like to hear of it.",
		"Well met. Need a hand, a blessing, or just someone to walk beside? I carry all three.",
	},
	["cls.paladin.greet.w07.002"] = {
		"Hello there. Yes, the armor's heavy. No, I don't mind. Yes, everyone asks.",
		"Greetings. Don't mind the glow; it's mostly harmless.",
	},
	["cls.paladin.heal.w07.001"] = {
		"The Light works under the armor where I can't reach, mending the bruises one by one.",
		"No buckle stops it. The Light slips under the armor and finds every bruise I hadn't counted.",
		"I never have to undo a strap for this. The Light goes in under the armor as if it knew the way.",
	},
	["cls.paladin.heal.w07.002"] = {
		"Asking the Light for myself still feels like taking the best seat at the table. I take it anyway; a fallen guard guards nothing.",
		"There's a small shame in turning the Light on my own hide. Smaller than the shame of falling where others needed me.",
	},
	["cls.paladin.heal.w07.003"] = {
		"Light, a little for me. Then back to the others.",
		"Mend me quickly, Light. There's work still standing.",
		"Light, put me back on my feet. I'll do the rest.",
	},
	["cls.paladin.heal.w07.004"] = {
		"lays a gauntleted hand flat over {g:his|her} own ribs, and a soft gold warmth spreads outward from the palm.",
		"presses a palm to {g:his|her} own side and murmurs a few plain words; the light that answers is quiet and thorough.",
		"closes {g:his|her} eyes for the length of a breath, and a pale glow passes over {g:him|her} from the shoulders down.",
	},
	["cls.paladin.heal.w07.005"] = {
		"Holy Light is a slow word to say with something hitting you. Every blow pushes the end of it a little further off.",
		"Holy Light wants the whole breath, start to finish. Whatever is swinging at me never seems to understand that.",
		"Halfway through the Holy Light, another knock, and the words stumble. Pick the sentence up where it fell and finish it.",
	},
	["cls.paladin.heal.w07.006"] = {
		"Out of the fight there's time for the long mending. Holy Light, slow and whole, and no one to interrupt it.",
		"Holy Light is a heal for quiet moments: long to say, thorough when it lands. This is such a moment.",
	},
	["cls.paladin.heal.w07.007"] = {
		"Flash of Light. Not much, but quick, and quick is all I can afford with this thing on top of me.",
		"A flash, not a fire. It keeps me up between blows, which is all I'm asking of it.",
		"Small and fast, like a stitch put in while running. Flash of Light was made for moments like this.",
	},
	["cls.paladin.heal.w07.008"] = {
		"A quick one. I've no time for the long version.",
		"Short prayer, short mending. The fight hasn't finished either.",
	},
	["cls.paladin.heal.w07.009"] = {
		"Flash of Light costs little and gives little. Three of them still cost less than a fall.",
		"I'd rather lay three small mendings than wait on one big one. The Light doesn't mind being asked often.",
	},
	["cls.paladin.heal.w07.010"] = {
		"I always pictured spending this on someone else. Today the someone else is me, and the Light doesn't seem to mind.",
		"The last mercy, poured into my own wounds. Not how I imagined it, but a paladin dead on the ground spends nothing at all.",
	},
	["cls.paladin.heal.w07.011"] = {
		"sets both hands flat against {g:his|her} own chest, and the light pours through {g:him|her} all at once, leaving {g:him|her} pale and whole.",
		"presses a hand over {g:his|her} heart; a blaze of white and gold runs through {g:him|her}, and every ounce of magic goes with it.",
	},
	["cls.paladin.heal.w07.012"] = {
		"Whole again, and not a drop of mana left for so much as a seal. The rest of this fight belongs to the arm.",
		"My body's full and the well is bone dry. From here on I fight like any soldier, and hope that's enough.",
		"Wounds closed in one stroke, mana gone in the same one. Now it's only me and the weapon.",
	},
	["cls.paladin.heal.w07.013"] = {
		"Some days I wonder if the Light answers me or just the habit of asking. The cut closes either way.",
		"Grace or only practice, I can't always tell. The wound closes, and I've stopped needing to know.",
	},
	["cls.paladin.heal.w07.014"] = {
		"The oath says to protect those who can't stand. Right now that's me, and the oath makes no exceptions.",
		"Protect the fallen, the oath says. It doesn't add 'unless it's you.' I checked.",
	},
	["cls.paladin.heal.w07.015"] = {
		"All that effort, and the Light undoes it in a breath. Try again.",
		"Mended. You'll have to start over, I'm afraid.",
		"Every scratch you gave me, gone. Shall we begin again?",
	},
	["cls.paladin.heal.w07.016"] = {
		"It always feels like stepping too close to a forge: a heat on the face first, then all through the bones.",
		"First a warmth at the skin, then deeper, until even the old aches remember they were once young.",
	},
	["cls.paladin.heal.w07.017"] = {
		"Mana spent on my own hide is a judgement I won't throw later. Worth it, as long as I'm the one still throwing.",
		"Every mending I keep for myself is a seal I can't afford afterward. The arm will have to work harder to cover it.",
	},
	["cls.paladin.heal.w07.018"] = {
		"rolls {g:his|her} shoulder slowly as the hurt fades, testing the joint the way one tests a door hinge.",
		"flexes the mended hand twice, then a third time, as if not quite trusting it yet.",
		"lets out a long breath through the nose and straightens, the pain gone out of {g:his|her} stance.",
	},
	["cls.paladin.heal.w07.019"] = {
		"There. The ribs stop arguing with every breath.",
		"Breathing doesn't hurt anymore. I'd forgotten how much room there is in a lungful of air.",
		"The stitch in my side lets go, and all at once I can stand straight again.",
	},
	["cls.paladin.heal.w07.020"] = {
		"Good enough. No time to be whole, only to be standing.",
		"Not mended, just mended enough. That will have to do for now.",
		"Half healed is plenty when the alternative is half dead.",
	},
	["cls.paladin.heal.w07.021"] = {
		"That one I walked into with my eyes open. The mending is free; the lesson I'll pay for in pride.",
		"I'd blame the enemy, but I saw it coming and didn't move a step.",
		"Healing the wound is easy. Healing the embarrassment of how I got it will take longer.",
	},
	["cls.paladin.heal.w07.022"] = {
		"A bottle for me, the mana for whatever comes next. The Light won't take offense at a little thrift.",
		"Why spend a prayer on myself when a flask does the job? I'll keep the Light for the seals.",
	},
	["cls.paladin.heal.w07.023"] = {
		"Tastes like a copper pot. Works like a charm.",
		"Bitter as a sergeant's temper. Good, it's working.",
		"Ugh. Whoever brews these has never had to drink one.",
	},
	["cls.paladin.heal.w07.024"] = {
		"pulls the cork with {g:his|her} teeth, spits it aside and drains the vial without lowering {g:his|her} guard.",
		"knocks back a red draught in one long swallow and tosses the empty vial away.",
	},
	["cls.paladin.heal.w07.025"] = {
		"A paladin swigging from a vial like any sellsword. Humility comes in many shapes; this one tastes awful.",
		"No glow, no warm hands, just a bottle. It's good for me to remember the Light isn't the only mercy in the world.",
	},
	["cls.paladin.heal.w07.026"] = {
		"When the mana's spent, the bottle still answers. Bless whatever alchemist filled it.",
		"Mana runs out; vials don't care. That's the whole of their charm.",
	},
	["cls.paladin.heal.w07.027"] = {
		"Whoever made this stone, I'd rather not ask how. It's warm in my hand, and the wound closes all the same.",
		"A green stone, crackling faintly, and I'm whole again. I'll thank its maker and not inquire further.",
	},
	["cls.paladin.heal.w07.028"] = {
		"One stone less in the pocket, one wound less on me. A fair trade.",
		"There goes the stone. I owe its maker a thank-you.",
	},
	["cls.paladin.heal.w07.029"] = {
		"closes {g:his|her} fist around a small green stone until it crumbles, and the color creeps back into {g:his|her} face.",
		"grinds the green stone to grit in one hand and breathes out as its pale glow sinks into {g:him|her}.",
	},
	["cls.paladin.heal.w07.030"] = {
		"The old paladins have a saying: a knight too proud to mend himself is only a casualty taking the long way.",
		"'Mend yourself first, then the line,' the old paladins say. It sounds selfish until you've watched a line break.",
	},
	["cls.paladin.heal.w07.031"] = {
		"The Light mends me exactly as it would mend a stranger. No more for being its servant. I find that oddly comforting.",
		"No favors for the faithful. The Light closes my cuts with the same plain care it would give anyone's.",
	},
	["cls.paladin.heal.w07.032"] = {
		"By the Light, not yet.",
		"Light, hold me together a little longer.",
		"Not here, not now. Mend me, Light.",
	},
	["cls.paladin.heal.w07.033"] = {
		"takes a step back from the fight, head bowed for a single breath, and comes on again with the glow still fading from {g:his|her} armor.",
		"turns aside under a blow, murmurs a quick word, and a flare of gold seals the gash before the next one lands.",
	},
	["cls.paladin.heal.w07.034"] = {
		"The Light answers me quickly, every time. That is exactly the kind of thing a paladin must never start to feel proud of.",
		"Ask, and the wound closes. It would be easy to think myself special. I try very hard not to.",
	},
	["cls.paladin.heal.w07.035"] = {
		"The Light leaves no scar behind. Some days I'd like one, just to remember what it cost.",
		"Not a mark left on the skin. The body forgets so quickly. I try to keep the memory for it.",
	},
	["cls.paladin.heal.w07.036"] = {
		"lowers {g:himself|herself} to one knee while the mending takes, and stays there a moment longer than strictly needed.",
		"loosens a strap at the collar and waits, eyes half closed, for the last of the ache to go.",
	},
	["cls.paladin.heal.w07.037"] = {
		"Better. Much better. Funny how you only notice an ache once it's gone.",
		"That's the stuff. Every joint unclenching at once, like a fist letting go.",
		"There it goes. The ache packs up and leaves without even arguing.",
	},
	["cls.paladin.heal.w07.038"] = {
		"Judgement thrown, a breath to mend myself, and back to the swing. A trainer would call it tidy work.",
		"Throw the judgement, close my own wound while it lands, swing again. Healing's just another step of the drill.",
	},
	["cls.paladin.heal.w07.039"] = {
		"A healer in heavy armor. The priests never quite know what to make of us, and neither do the warriors.",
		"Too much armor for a healer, too much mercy for a soldier. Right now, being both is what keeps me alive.",
	},
	["cls.paladin.heal.w07.040"] = {
		"Up, wall. The ones behind me haven't stopped needing one.",
		"A shield with holes in it protects nobody. Patch the holes, then step forward again.",
		"They're counting on the front holding. The front is me, so the front gets mended first.",
	},
	["cls.paladin.heal.w07.041"] = {
		"No one else to call on. Just the Light and me, which is a smaller company than it sounds, and a better one.",
		"With no one else around, I'm my own healer. The Light doesn't seem to mind such a short list of patients.",
	},
	["cls.paladin.heal.w07.042"] = {
		"That's mended. Now, where were we?",
		"Better. Now, you and I had something unfinished.",
		"Right. All mended, and no more patient than before.",
	},
	["cls.paladin.heal.w07.043"] = {
		"I'm only the lamp; the Light is the flame. Even a lamp needs mending now and then, so the flame has something to stand in.",
		"What the Light gives me back, it gives so the work can go on. Not for my sake. For the work's.",
	},
	["cls.paladin.heal.w07.044"] = {
		"Flesh mends faster than the tiredness does. The Light has never had much to say about tiredness.",
		"The cut is gone; the weariness stays. No spell I know reaches that far down.",
	},
	["cls.paladin.heal.w07.045"] = {
		"wipes the blood from {g:his|her} brow with the back of a wrist as the wound beneath it closes.",
		"spits once, grimaces, and rolls {g:his|her} shoulders as the pain loosens its grip.",
	},
	["cls.paladin.heal.w07.046"] = {
		"I keep my own mending brief. The Light is better spent on those without armor like mine.",
		"Just enough for me, no more. Somebody softer will need the rest before long.",
	},
	["cls.paladin.heal.w07.047"] = {
		"Each time the Light closes a wound of mine, it seems to say the same short thing: not yet, there's more to do.",
		"The Light's answer to my wounds is always the same: you're needed a while longer. I never tire of hearing it.",
	},
	["cls.paladin.heal.w07.048"] = {
		"Healed. If anyone asks, nothing happened here.",
		"And that's the last of that bruise. We will never speak of it.",
	},
	["cls.paladin.heal.w07.049"] = {
		"I was taught to ask the Light plainly, without flourish. Mend me. That's enough, when it's meant.",
		"No grand words for my own hurts. A plain request, meant honestly, and the Light does the rest.",
	},
	["cls.paladin.heal.w07.050"] = {
		"Everything I have. Take it, Light, and put it back in me.",
		"Every last drop, Light, into this one body.",
	},
	["cls.paladin.heal.w07.051"] = {
		"lets a quick flicker of light pass over {g:his|her} own wound, barely pausing between blows.",
		"snaps out a short word, and a brief flash of gold skims across {g:his|her} armor and is gone.",
	},
	["cls.paladin.heal.w07.052"] = {
		"One day I'll ask and it won't be enough. Not today. Today the wound closes, and I'll take today.",
		"There'll be a wound someday that no Light can close. I don't fear it much. I just don't want it to be this one.",
	},
	["cls.paladin.heal.w07.053"] = {
		"The cuts are closed, but I'm still sweating inside all this armor. Some miseries the Light leaves to me.",
		"Mended, and still hot, still itching, still buckled into all this iron. The Light does wounds, not comfort.",
	},
	["cls.paladin.heal.w07.054"] = {
		"kneels a moment in quiet, one hand over the wound, until the gold light under the palm fades.",
		"bows {g:his|her} head and holds still, and the hurt eases as a soft glow ebbs away beneath {g:his|her} fingers.",
	},
	["cls.paladin.heal.w07.055"] = {
		"Let it watch me mend. Let it understand how long this is going to take.",
		"Every wound I close is one more it has to open again. I can keep this up longer than it can.",
	},
	["cls.paladin.heal.w07.056"] = {
		"I don't claim to understand the Light. I know it answers when I'm hurt, and for a soldier that's faith enough.",
		"Priests can argue over what the Light is. In the middle of a fight, it's what closes the cut.",
	},
	["cls.paladin.heal.w07.057"] = {
		"The wounds close; the temper doesn't. Whatever did this is about to feel the difference.",
		"The pain's gone; the grudge stays. I'll spend it wisely.",
	},
	["cls.paladin.heal.w07.058"] = {
		"inspects a freshly mended forearm with a critical eye, as if the work might need sending back.",
		"pats {g:his|her} own side twice, satisfied, like someone checking that a purse is still there.",
	},
	["cls.paladin.heal.w07.059"] = {
		"My hand shakes over the wound. The Light that comes through it never does.",
		"I'm tired, and it shows in my hands. Strange how steady the Light is, passing through them.",
	},
	["cls.paladin.heal.w07.060"] = {
		"Holy Light was the first mending they ever taught me, and it's still the one my hands reach for without thinking.",
		"The plainest of the prayers I know. Holy Light, said over my own hurt, steady as a heartbeat.",
	},
	["cls.paladin.heal.w07.061"] = {
		"A lesson for later: guard first, swing second. The Light shouldn't have to mend the same mistake twice.",
		"That one was my footwork's fault. I'll heal it now and fix the footwork tomorrow.",
	},
	["cls.paladin.heal.w07.062"] = {
		"Hold on a moment! Mending myself, then I'm back with you!",
		"Two breaths, that's all. Hold the line!",
	},
	["cls.paladin.heal.w07.063"] = {
		"There was blood running into my boot a moment ago. Now there's only the squelch to remind me.",
		"The bleeding's stopped. The boot, unfortunately, is still full of it.",
	},
	["cls.paladin.heal.w07.064"] = {
		"works {g:his|her} jaw side to side, testing a bruise that is no longer there.",
		"breathes in deep, holds it, and lets it go slowly, as if checking that every rib is where it belongs.",
	},
	["cls.paladin.heal.w07.065"] = {
		"The Light forgives my wounds faster than I forgive the mistakes that earned them.",
		"It mends me without a word of reproach. I could stand to learn that kind of mercy toward myself.",
	},
	["cls.paladin.heal.w07.066"] = {
		"A quick flash to tidy up the last of it. No point walking on with scratches I can wipe away.",
		"Just the little mending, to finish the job. The scratches aren't worth a long one.",
	},
	["cls.paladin.heal.w07.067"] = {
		"Hands steady. Say it right the first time; there won't be a second.",
		"Don't rush the words. A botched mending is worse than none.",
		"Breathe, then ask. Fear makes the words come out crooked.",
	},
	["cls.paladin.heal.w07.068"] = {
		"staggers back a step, and by the time {g:his|her} foot lands again the worst of the wound is already closing.",
		"rocks under the blow, plants {g:his|her} feet, and lets the mending take hold before answering in kind.",
	},
	["cls.paladin.heal.w07.069"] = {
		"Thank you. Not for the mending only, but for still being there when I didn't deserve the asking.",
		"Thanks, Light. I never say it enough, and I've never once regretted saying it.",
	},
	["cls.paladin.heal.w07.401"] = {
		"Don't argue with me, just let it work. You can argue after.",
		"Keep your eyes on me. The wound can sort itself out under my hand.",
		"Breathe out slowly. I'm nearly finished, and you're nearly fine.",
	},
	["cls.paladin.heal.w07.402"] = {
		"The Light has no favorites. It came for you because you were here, and I asked.",
		"Take it, and keep your thanks for the Light. I only pointed it your way.",
		"It was never mine to give. I just know where to ask.",
	},
	["cls.paladin.heal.w07.403"] = {
		"Their breathing evens out before the cheeks find their color. I've learned to listen for that first.",
		"A mended face always looks younger for a moment, as if the hurt had been aging it.",
		"I watch the clenched hand open again. That's when I know the work took.",
	},
	["cls.paladin.heal.w07.404"] = {
		"turns aside for a single breath, holds a palm toward the wounded one, and sends the Light across the gap.",
		"speaks a short word over the one in pain, and a warm gold runs into the wound the way water finds a crack.",
	},
	["cls.paladin.heal.w07.405"] = {
		"You're whole again. Try to stay that way until I've had a drink of water.",
		"Done. Now kindly stop standing where the big one swings.",
		"I have a whole lecture about ducking. Remind me to give it to you later.",
	},
	["cls.paladin.heal.w07.406"] = {
		"Up and fighting. While I can lift a hand, you don't fall here.",
		"Go on, take the next blow if you must. I'll undo it.",
		"Your wounds are my business now. Their blades are yours.",
	},
	["cls.paladin.heal.w07.407"] = {
		"The Light answers for anyone I point it toward. I've never had to justify the choice to it, and that frightens me a little.",
		"I decide who gets the Light first. No oath ever made that choice any easier.",
	},
	["cls.paladin.heal.w07.408"] = {
		"It'll ache for a day. An ache is honest; let it be.",
		"The wound's closed. The tiredness I can't touch; only sleep will shift that.",
	},
	["cls.paladin.heal.w07.409"] = {
		"gives the mended place one hard look, the way a mason looks at a wall, and seems satisfied.",
		"wipes the last of the glow from {g:his|her} fingers against a sleeve as though it were flour, and moves on.",
		"flexes {g:his|her} fingers once the light has left them, as if checking they still belong to {g:him|her}.",
	},
	["cls.paladin.heal.w07.410"] = {
		"Quick one. It won't fix everything, but it'll keep you swinging.",
		"Just a flash. The real mending comes when they stop hitting you.",
		"Small and fast, like a short jab. Keep going.",
	},
	["cls.paladin.heal.w07.411"] = {
		"A flash buys seconds, not safety. In a fight, seconds are usually what's for sale.",
		"The quick light is cheap and thin. Three in a row cost more than one done properly, and sometimes there's no time for properly.",
	},
	["cls.paladin.heal.w07.412"] = {
		"Bear with the long words. This one takes its time because it means to finish the job.",
		"The slow one, the deep one. Stay put; it's worth the wait.",
	},
	["cls.paladin.heal.w07.413"] = {
		"Emptied out in a single breath, and the one who needed it is standing. That's a bargain I'd make every time.",
		"My strength is in their body now, all of it. I'll be slow for a while. Worth it.",
	},
	["cls.paladin.heal.w07.414"] = {
		"That was everything I had. Don't make me sorry about where I spent it.",
		"I won't have that again for a long while. You'll have to stay alive without it.",
	},
	["cls.paladin.heal.w07.415"] = {
		"presses both palms to the wounded one and leans in, and the Light leaves {g:him|her} all at once, like a held breath let go.",
		"goes pale as the glow pours out of {g:his|her} hands, as if {g:he|she} had given away a little of {g:his|her} own color too.",
	},
	["cls.paladin.heal.w07.416"] = {
		"There we are. Not a master's work, but it'll do for the road.",
		"Mended, and only a little grumpy about it. I'll take that.",
	},
	["cls.paladin.heal.w07.417"] = {
		"By the Light, let this hurt end here and go no further.",
		"Light, you know this one better than I do. Mend what I can't see.",
		"Light, this one has carried enough today. Take some of the weight.",
	},
	["cls.paladin.heal.w07.418"] = {
		"Mana for one more of these, maybe two. After that I'm mending with a bandage and a bad temper.",
		"Every heal is a sum: how much they need, how much I have, how much I'll want for the next one. The Light leaves the arithmetic to me.",
	},
	["cls.paladin.heal.w07.419"] = {
		"Breathe with me. In... and out. There, the worst has passed.",
		"Follow my breathing, slow and even. The pain leaves faster that way.",
	},
	["cls.paladin.heal.w07.420"] = {
		"No one bleeds out within reach of my hand. That's the oath, and I keep it.",
		"I swore to stand between harm and whoever needed it. Today that's you.",
		"My oath has a short clause about this: you don't fall where I can reach you.",
	},
	["cls.paladin.heal.w07.421"] = {
		"leaves a gauntleted hand on the hurt shoulder a moment longer than the spell needs.",
		"kneels level with the wound and speaks the words softly, close, without any hurry.",
	},
	["cls.paladin.heal.w07.422"] = {
		"I didn't swear an oath to the Light so I could keep stitching you up. And yet here we are.",
		"Go on, then. Get hit again. It's not as if I had other plans.",
	},
	["cls.paladin.heal.w07.423"] = {
		"Don't touch it yet. New skin is thin; give it the hour.",
		"Leave the bandage off. The Light did a cleaner job than any cloth could.",
	},
	["cls.paladin.heal.w07.424"] = {
		"When I send the Light into someone else, for a moment I can feel the shape of them: tired, frightened, stubborn. Then it's gone.",
		"A strange closeness, this. I don't know their name, and the Light already knows exactly where it hurts.",
	},
	["cls.paladin.heal.w07.425"] = {
		"Sorted. Now go and make them regret that.",
		"Mended. Go and give whoever did that something to think about.",
	},
	["cls.paladin.heal.w07.426"] = {
		"I can close any wound I reach in time. The ones I won't reach will stay with me longer than any of these.",
		"When it works, I try not to think of the day it won't arrive in time. That day comes for every healer.",
	},
	["cls.paladin.heal.w07.427"] = {
		"Get your breath back. The Light isn't keeping score, and neither am I.",
		"Nothing owed. The Light gives without asking, and I try to do the same.",
		"No debt. Pass it on to whoever needs it after you.",
	},
	["cls.paladin.heal.w07.428"] = {
		"Sit. No, actually sit. Courage can wait until the bleeding stops.",
		"Stop wriggling. The Light works faster on a body that keeps still.",
	},
	["cls.paladin.heal.w07.429"] = {
		"murmurs the words of mending, and for a moment both faces are lit from below, as by a lantern held between them.",
		"joins {g:his|her} hands briefly, then opens them toward the one in pain, and the Light goes where the hands point.",
	},
	["cls.paladin.heal.w07.430"] = {
		"Think of something pleasant while I work. Ale is a popular choice.",
		"This part doesn't hurt. The part before it hurt; this is the nice part.",
	},
	["cls.paladin.heal.w07.431"] = {
		"My hands know this work better than my head does. They're halfway into the words before I've decided.",
		"Seal on the weapon, Light in the other hand. A paladin works two trades at once, and neither of them waits.",
	},
	["cls.paladin.heal.w07.432"] = {
		"Not today. The Light has looked you over and decided: not today.",
		"Whatever was coming for you will have to wait in line behind me.",
	},
	["cls.paladin.heal.w07.433"] = {
		"steps half a pace in front of the wounded one and heals without lowering {g:his|her} guard.",
		"keeps one eye on the foe and one on the hurt, and sends the Light across without turning {g:his|her} head.",
	},
	["cls.paladin.heal.w07.434"] = {
		"You're no burden. People in trouble are the reason I learned this.",
		"Don't apologize for bleeding. It's the least interesting thing you'll do today.",
		"No need to say anything. Keep breathing; that's thanks enough.",
	},
	["cls.paladin.heal.w07.435"] = {
		"They always thank the Light. Never the one who ran over, armor and all, to deliver it.",
		"A word, a glow, and someone stops dying. You'd think I'd be more impressed with myself.",
	},
	["cls.paladin.heal.w07.436"] = {
		"Good enough to walk on. We'll see to the rest at the next campfire.",
		"That'll carry you as far as the next milestone, and probably well past it.",
	},
	["cls.paladin.heal.w07.437"] = {
		"Be whole. It's the simplest thing the Light knows how to say.",
		"Mend, and stand. That's all the Light ever asks of the wounded.",
		"Heal. The word is short because the Light has no need of a long one.",
	},
	["cls.paladin.heal.w07.438"] = {
		"First whoever holds the line, then whoever shouts loudest. That order is never fair, and it's still right.",
		"Choosing who first is a cold sum for a warm gift. I hate it, and I do it anyway.",
	},
	["cls.paladin.heal.w07.439"] = {
		"gives the mended arm a light pat as the glow fades, like closing the lid on a well-made box.",
		"smiles, briefly and crookedly, as the other face finds its color again.",
	},
	["cls.paladin.heal.w07.440"] = {
		"Quick light, quick fix. If you want the fancy one, stop getting hit so fast.",
		"That's the cheap one. The good one you earn with a pause.",
	},
	["cls.paladin.heal.w07.441"] = {
		"Holy Light takes its time, and the whole while I stand there with my guard down. The price of doing it properly.",
		"The long words of Holy Light. I say every one of them, and hope nothing interrupts.",
	},
	["cls.paladin.jest.w07.001"] = {
		"How many paladins does it take to light a lamp? Just one, but there'll be a short sermon about the lamp first.",
		"Why don't paladins play cards? Every time we hold a good hand, it starts to glow.",
	},
	["cls.paladin.levelup.w07.001"] = {
		"The trainers will have something new to teach me. More to learn, more to carry, more to answer for.",
		"A little stronger. Strength is the easy part to gain; deserving it is the slow part.",
		"With each step up, the oath grows a little heavier and a little clearer. I'm not sure which surprises me more.",
	},
	["cls.paladin.levelup.w07.002"] = {
		"draws a deep breath and lets it out slowly, and for an instant a faint golden light seems to run along the seams of {g:his|her} armor.",
		"straightens to {g:his|her} full height, flexing a hand that suddenly seems surer of its grip.",
		"bows {g:his|her} head briefly, more in acknowledgment than in prayer, then lifts it with a new steadiness.",
	},
	["cls.paladin.lowhp.w07.001"] = {
		"Not yet. The oath doesn't have a clause for this.",
		"Down? Not while there's an oath with my name on it.",
		"The oath said until the end. This isn't it.",
	},
	["cls.paladin.lowhp.w07.002"] = {
		"Too low. Protection first, then mend, then back in. Quickly.",
		"Think. Ward up, mend second, swing third. Panic is not on the list.",
	},
	["cls.paladin.lowhp.w07.003"] = {
		"sways, blood at the seams of {g:his|her} armor, and the glow about {g:him|her} gutters like a candle in a draft, then steadies.",
		"sets {g:his|her} feet wider as the blows land, swaying like a mast in a hard wind but not going over.",
	},
	["cls.paladin.lowhp.w07.004"] = {
		"Ow. All right. The Light and I will be having words about this.",
		"That hurt. I'll be filing a complaint with the Light.",
		"Fine. That one counted.",
	},
	["cls.paladin.lowhp.w07.005"] = {
		"There's the shield, the one nothing gets through. Using it now isn't cowardice, only sense.",
		"The untouchable moment is there for the taking. No shame in it. Pride is what gets paladins buried.",
	},
	["cls.paladin.lowhp.w07.006"] = {
		"Light, I'm not finished. Neither are you.",
		"Hold on to me, Light. I'm holding on to you.",
		"Light, a little strength, if you can spare it. I can't spare much more.",
	},
	["cls.paladin.lowhp.w07.007"] = {
		"My heartbeat's in my ears and my mouth tastes of iron. Fine. The body complains; the oath doesn't.",
		"Blood in my mouth, ringing in my ears. The armor's holding more of me up than I am.",
	},
	["cls.paladin.lowhp.w07.008"] = {
		"I'm hurt, not done. Keep your eyes on the fight, not on me.",
		"Don't stop for me! I've still got a heal in me, and it's mine.",
		"Keep at it! I'll mend myself; you mind the foe.",
	},
	["cls.paladin.lowhp.w07.009"] = {
		"presses a shaking hand against {g:his|her} own wound and says the Light's name through gritted teeth.",
		"clutches at the armor over {g:his|her} heart, and a thin warmth answers, faint but there.",
	},
	["cls.paladin.lowhp.w07.010"] = {
		"The armor's doing its best. Somebody should tell it to try harder.",
		"If this armor had feelings, it would be very ashamed of itself right now.",
		"Note to self: the armor is not, in fact, invincible.",
	},
	["cls.paladin.lowhp.w07.011"] = {
		"Quiet in there. Too quiet. Light? Light. There you are.",
		"For a heartbeat I can't find it, the Light. Then it's there, the way a hand finds a railing in the dark.",
	},
	["cls.paladin.lowhp.w07.012"] = {
		"You've drawn blood from a paladin. Now you get to see what that costs.",
		"Wounded, am I? Good. Now I've a reason to drop the good manners.",
		"Now I'm angry, and the Light is letting me be.",
	},
	["cls.paladin.lowhp.w07.013"] = {
		"If I go down here, let the last thing I did be useful. It nearly is.",
		"Not afraid of the Light's side of the door. Just not ready to walk through it yet.",
	},
	["cls.paladin.lowhp.w07.014"] = {
		"Knees are for prayer, not for you.",
		"Kneeling's nothing new to me; I do it every day. Just never for the likes of you.",
	},
	["cls.paladin.lowhp.w07.015"] = {
		"spits red onto the ground and lifts {g:his|her} weapon again, slower now, but still level.",
		"blinks hard against the dark creeping in at the edge of sight and finds the foe again.",
	},
	["cls.paladin.lowhp.w07.016"] = {
		"You won't be adding me to your ranks. I've other plans for my bones.",
		"Not today. My bones are spoken for, and not by you.",
	},
	["cls.paladin.lowhp.w07.017"] = {
		"If I drop, who keeps them standing? Then I don't drop. Simple.",
		"They're counting on my heals. I can't spend them all on myself. Some, though. Some.",
	},
	["cls.paladin.lowhp.w07.018"] = {
		"Dented plate and a stubborn heart. Try harder.",
		"This plate's seen worse days, and so have I. Come on, then.",
	},
	["cls.paladin.lowhp.w07.019"] = {
		"Mana's thin, blood's thinner. Spend the one to save the other.",
		"Heal now, pride later. A dead paladin protects nobody.",
	},
	["cls.paladin.muse.w07.001"] = {
		"Miles in armor teach a particular kind of patience. The road doesn't care what you swore.",
		"Somewhere around the tenth mile, every oath turns into a matter of feet.",
		"The road is the long part of the oath. Nobody warns you how long.",
	},
	["cls.paladin.muse.w07.002"] = {
		"Some days I reach for the Light the way one reaches for a railing on a dark stair. It has always been there. I still reach carefully.",
		"I have never once found the Light missing. And still, each time, there is that small breath before I ask.",
		"Faith, for me, is mostly the habit of reaching anyway.",
	},
	["cls.paladin.muse.w07.003"] = {
		"When a farmer calls me a hero, something in me sits up and preens. I have learned to tell it to lie back down.",
		"Praise is the one blow my armor doesn't stop. I take it standing, and then I go and pray it off.",
		"Pride never charges. It waits until someone thanks me, then slips in through the visor.",
	},
	["cls.paladin.muse.w07.004"] = {
		"Why a hammer? It needs no whetstone, and it settles arguments in one syllable.",
		"A sword wants the whetstone after every fight. A hammer only wants a stubborn arm.",
		"Swords are for duelists. A hammer is for doors, walls and anything else that won't listen.",
	},
	["cls.paladin.muse.w07.005"] = {
		"goes down on one knee where {g:he|she} stands, head bowed for the space of three breaths, then rises without a word.",
		"stops, touches two fingers to the center of {g:his|her} breastplate, and moves on as if a small account had been settled.",
	},
	["cls.paladin.muse.w07.006"] = {
		"The Light never pushes. It waits like a banked forge, ready whenever I come back to it, and never once dragging me there.",
		"Nothing in the Light ever forces my hand. It only stays lit, and leaves the walking to me.",
	},
	["cls.paladin.muse.w07.007"] = {
		"Wherever I walk, some part of the oath keeps facing the Plaguelands, like a sleeper turned toward a door.",
		"Whatever errand I'm on, the Scourge waits at the far end of every paladin's road. I don't forget it; I just don't hurry it.",
		"Even on the quietest errand, a corner of my mind keeps watch toward Lordaeron.",
	},
	["cls.paladin.muse.w07.008"] = {
		"Swapping one seal for another in the middle of a fight is like changing languages mid-sentence. It took me a long while to stop stammering.",
		"Two seals, two tempers. Learning when to trade one for the other was the first real lesson after the basics.",
	},
	["cls.paladin.muse.w07.009"] = {
		"There's an aura that stings whoever strikes those near me. I don't even have to look. It feels almost unfair, and I've decided I don't mind.",
		"Whoever lays a blade on someone in my circle pays a little for it, and never knows quite why. That aura suits a certain kind of temper.",
	},
	["cls.paladin.muse.w07.010"] = {
		"Some days the best thing I bring to a fight is an aura of calm for whoever is casting behind me.",
		"The aura I like least to explain is the one that keeps a caster steady when someone hits them mid-word. Nobody sees it working. That's the point.",
	},
	["cls.paladin.muse.w07.011"] = {
		"There's a shield I can raise that nothing gets through. I use it rarely; a paladin who can't be touched forgets what the touch costs others.",
		"For a few seconds, nothing in the world can harm me. The temptation in that isn't cowardice. It's pride.",
		"Untouchable for a moment. I'm always relieved when the moment ends; it's not a good place for a paladin to live.",
	},
	["cls.paladin.muse.w07.012"] = {
		"There is a prayer that gives my life so that another's is spared, whole. I've learned it. I keep hoping it stays something I know rather than something I've done.",
		"I know a prayer that spends me entirely so that someone else walks out. Knowing it is easy. Being ready is another matter.",
	},
	["cls.paladin.muse.w07.013"] = {
		"I don't pray over every meal. Some inn stews, though, deserve a blessing for the eater's sake.",
		"The Light isn't for small things, I was taught. Whoever taught me never ate travelers' bread.",
	},
	["cls.paladin.muse.w07.014"] = {
		"The oath is written in plain words. The world it meets is not. Every day I translate, and I'm never certain I got it right.",
		"Protect the weak, it says. It doesn't say who is weak today, or from what. That part I have to work out alone.",
		"The vows fit on one page. The questions they raise could fill a library.",
	},
	["cls.paladin.muse.w07.015"] = {
		"The Alliance is a promise between peoples who don't always like each other. A paladin's oath is a smaller one of the same shape.",
		"Humans and dwarves, gnomes and elves, under one banner. It holds because people keep choosing to hold it. Rather like an oath.",
		"Nobody swears the Alliance into being once. It's sworn again every day, in small ways, by people who could walk away.",
	},
	["cls.paladin.muse.w07.016"] = {
		"Wherever there's a gate, someone has to stand in it. I've never minded being that someone.",
		"Give me a doorway and a reason. I'll hold it all day.",
	},
	["cls.paladin.muse.w07.017"] = {
		"works a cloth over the head of {g:his|her} weapon until the metal gives back a dull, honest gleam.",
		"tests the weight of {g:his|her} weapon in one hand, then the other, as though weighing a question rather than a tool.",
	},
	["cls.paladin.muse.w07.018"] = {
		"Every trainer I've had spoke Uther's name more quietly than any other. I think it's the only name they never say in a hurry.",
		"Ask any old paladin about Uther and watch the voice drop. Not grief exactly. More like walking past a place where something fell.",
		"Uther is the name every trainer says last, and slowest.",
	},
	["cls.paladin.muse.w07.019"] = {
		"A prince of Lordaeron once carried the Light and then threw it away. The trainers tell it as a warning, and they never say which part frightens them most.",
		"Every novice hears of Arthas, who was one of us, and what he became. The lesson isn't that he was wicked. It's that he was certain.",
		"Arthas is the story they tell to novices who are too sure of themselves. I've heard it more than once.",
	},
	["cls.paladin.muse.w07.020"] = {
		"The Argent Dawn and the Scarlet Crusade both raise their hands against the Scourge. The difference, an old paladin told me, is what they do when the hand comes down on the living.",
		"Two heirs of the old order, they say: one keeps the oath, one keeps only the anger. Anger is easier to keep. That's what worries me.",
	},
	["cls.paladin.muse.w07.021"] = {
		"Late in a long day, the armor stops feeling like protection and starts feeling like luggage. I keep it on anyway. Habits like that are what keep people alive.",
		"There's an hour in every long march when the armor weighs exactly as much as it is. That's the hour the oath earns its keep.",
		"Long days make a cart horse of every paladin. The armor stays on regardless; that's the job.",
	},
	["cls.paladin.muse.w07.022"] = {
		"Walk forward, help where it's needed, apologize where you got it wrong. Most of the training, honestly.",
		"Help first, explain later, apologize if needed. The trainers dressed it up in longer words.",
	},
	["cls.paladin.muse.w07.023"] = {
		"The walking dead flinch from the Light like a bruise from a thumb. Not a lofty way to put it, but I've never found a truer one.",
		"Whatever animates the Scourge, the Light presses on it like a finger on a sore. I've seen them shrink back. It is not pretty, and I'm not sorry.",
		"The Light doesn't hate the Scourge. It simply cannot share a space with it, and the Scourge is the one that has to give.",
	},
	["cls.paladin.muse.w07.024"] = {
		"Since I learned to sense the dead that walk, there's a faint itch at the back of my mind in certain places. I've stopped asking places to be innocent.",
		"There's a sense I didn't have before: a cold prickle when something dead is moving nearby. Some days I'd give it back.",
	},
	["cls.paladin.muse.w07.025"] = {
		"Exorcism. It sounds grander than it feels. Mostly it feels like opening a window in a room that's been shut too long.",
		"The trainers made Exorcism sound like thunder. In my hands it's more like a door kicked open on something that should have left long ago.",
	},
	["cls.paladin.muse.w07.026"] = {
		"Hammer of Justice. I didn't pick the name, but I'll admit it says what it does.",
		"There's a hammer of light I can throw that stops a foe cold. Justice, the trainers call it. A pause, I'd say, long enough for justice to arrive.",
	},
	["cls.paladin.muse.w07.027"] = {
		"I try to deliver a judgement the way a fair judge speaks: once, clearly, and without enjoying it.",
		"Every judgement I throw, I try to throw without pleasure. Anger makes for crooked verdicts.",
	},
	["cls.paladin.muse.w07.028"] = {
		"The Light works through people who lose their gloves and argue with innkeepers. People like me, then. I find that a great comfort.",
		"Whatever the Light sees in me, it isn't perfection. That's either humbling or a relief. Most days it's both.",
	},
	["cls.paladin.muse.w07.029"] = {
		"A shield is the most generous thing a soldier carries. Half of it is always for someone else.",
		"I've never thought of a shield as mine alone. Half of it belongs to whoever is standing behind me.",
		"Raise a shield and you've made a roof for two. The arithmetic of it has always pleased me.",
	},
	["cls.paladin.muse.w07.030"] = {
		"looks over {g:his|her} shoulder now and then, the old habit of someone used to having people to guard.",
		"keeps half a step ahead of nobody in particular, out of habit, in the place a shield-bearer walks.",
	},
	["cls.paladin.muse.w07.031"] = {
		"I don't think the Light loves me. I think it trusts me, a little, provisionally. That's harder to live up to.",
		"Love would be easy. What I feel from the Light is closer to trust, and trust can be lost.",
		"The Light's trust is like an old horse's: slow to give, and worth everything once it's there.",
	},
	["cls.paladin.muse.w07.032"] = {
		"The hardest prayer is the one at the end of the day. Not for doubt. For sheer weariness: I start, and wake with the words half said.",
		"My last prayer of the day tends to trail off halfway. I like to think the Light finishes the sentence.",
	},
	["cls.paladin.muse.w07.033"] = {
		"The same hand mends and breaks. I used to find that strange. Now I think it's the only honest arrangement.",
		"These hands close wounds and open skulls, sometimes within the same breath. A paladin who can't hold both should take up another trade.",
		"Mending and breaking come out of the same hand, and the hand doesn't get to pick. I do.",
	},
	["cls.paladin.muse.w07.034"] = {
		"I could forget my own name in a fever and still say the oath. The trainers made sure of that.",
		"The words of the oath sit deeper than memory. I've caught myself mouthing them half asleep.",
	},
	["cls.paladin.muse.w07.035"] = {
		"What if I'm wrong about someone, and the Light lets me be wrong? That's the thought that keeps me awake.",
		"The Light will not stop my hand if I strike the wrong person. It trusts me to know. Some days that trust is a weight on the chest.",
		"The Light would lend me strength to strike the wrong person as readily as the right one. Telling them apart is my share of the work.",
	},
	["cls.paladin.muse.w07.036"] = {
		"Bread, oil for the straps, candle stubs, patience. In order of how quickly I run out.",
		"Things I'm always short of: strap oil, bread and patience. The Light is never the problem.",
		"My pack, by weight: armor oil, bread, candle ends, and a good deal of hope.",
	},
	["cls.paladin.muse.w07.037"] = {
		"Stormwind's great cathedral was built for prayers far larger than mine. I trust there's still room for mine somewhere up in the vaulting.",
		"The cathedral in Stormwind hears a great many prayers. I like to think the ones said on the road arrive just as well, if a little muddier.",
	},
	["cls.paladin.muse.w07.038"] = {
		"Ironforge's paladins, I've noticed, talk about the Light like miners about a seam: something you follow patiently and never waste.",
		"Those who train in Ironforge's Hall of Mysteries speak of the Light the way miners speak of a good vein of ore: worked for, followed with patience, never squandered.",
	},
	["cls.paladin.muse.w07.039"] = {
		"A dwarf with a hammer is no news. A dwarf with a hammer and the Light behind it is a different conversation.",
		"Hammers run in the blood of my people. The Light only told me where to aim mine.",
	},
	["cls.paladin.muse.w07.040"] = {
		"They call it Light's Hope, the Argent Dawn's chapel in the Plaguelands. A name like that is either very brave or very stubborn. Probably both.",
		"In the Plaguelands, I'm told, there's a chapel the Scourge has never managed to take. I keep it in mind the way sailors keep a beacon on the shore.",
	},
	["cls.paladin.muse.w07.041"] = {
		"The Light belongs to priests and paladins alike, but we use it differently. A priest kneels beside the wound; I stand in front of whatever made it.",
		"Priests carry the Light to the sickbed. I carry it to the doorway, between the sickbed and whatever is coming.",
	},
	["cls.paladin.muse.w07.042"] = {
		"murmurs a few words under {g:his|her} breath, and the faint shimmer of the aura about {g:him|her} shifts to another hue.",
		"lets one aura fall away and takes up another, the change visible only as a brief ripple in the air around {g:him|her}.",
	},
	["cls.paladin.muse.w07.043"] = {
		"Half of being a paladin is waiting: by a sickbed, at a gate, outside a door while someone decides. The trainers never taught us to wait. They should have.",
		"I was taught to strike, to mend, to bless. Nobody taught me to wait, and that's what the oath asks of me most.",
	},
	["cls.paladin.muse.w07.044"] = {
		"The Light's in a good humor. I can tell; my knees have stopped complaining.",
		"Feels like a good day for the Light. Or maybe I just slept on something softer than a rock.",
		"My shoulders don't ache and nobody needs mending. The Light must be showing off.",
	},
	["cls.paladin.muse.w07.045"] = {
		"Every one of the risen dead was someone once. I try to remember that right up to the moment I can't afford to.",
		"The Scourge is made of farmers and soldiers and somebody's neighbors. The kindest thing I can give them is an end. I wish it felt kinder.",
		"I try to give the dead an end and nothing crueler. They belonged to someone once; that's worth the care.",
	},
	["cls.paladin.muse.w07.046"] = {
		"Demons are simpler than the dead, in one respect. There was never anyone inside them to grieve.",
		"With the dead I hesitate, remembering who they were. With demons I don't. Nothing in them ever was anyone.",
	},
	["cls.paladin.muse.w07.047"] = {
		"The oath asks me to protect, not to hate. I keep that in mind whenever someone in a tavern starts in on the Horde.",
		"Nothing in the vows mentions the Horde. Protect the innocent, they say. The innocent come in more shapes than people expect.",
	},
	["cls.paladin.muse.w07.048"] = {
		"Let them come. I've got a hammer, a prayer, and nowhere better to be.",
		"A good weapon, a sound prayer and no pressing engagements. Let trouble find me.",
		"Hammer ready, prayers said, schedule wide open. Trouble's welcome to try.",
	},
	["cls.paladin.muse.w07.049"] = {
		"Every village that still lights its lamps is a small argument for the Light. I collect them.",
		"A lit window, a fence mended, a child playing in the road. I count those the way others count coin.",
		"Smoke from a chimney, washing hung out to dry. Small proofs the dark hasn't won, and I keep every one.",
	},
	["cls.paladin.muse.w07.050"] = {
		"rolls a stiff shoulder under the weight of the armor, with the patient grimace of someone used to carrying more than {g:his|her} share.",
		"eases a gauntlet off, flexes the cramped fingers one by one, and pulls it back on with a resigned sigh.",
	},
	["cls.paladin.muse.w07.051"] = {
		"The hardest darkness to stand against is the one that speaks in my own voice and tells me it would be easier to stop caring.",
		"Not every enemy wears rot or horns. The one I watch most closely talks in my own voice and tells me I've done enough.",
		"The enemy I fear most never attacks. It only suggests, kindly, that I set the oath down for a while.",
	},
	["cls.paladin.muse.w07.052"] = {
		"Mercy and softness aren't the same thing. Sometimes the merciful act is the hard one, done quickly.",
		"I learned early that mercy can wear a gauntlet. Kindness that won't act isn't kindness; it's only watching.",
		"Soft hands are not the same as merciful ones. Mercy sometimes has to be quick and heavy.",
	},
	["cls.paladin.muse.w07.053"] = {
		"Every new prayer the trainers teach me comes with the same warning: it's lent, not given. I've started to hear it as a kindness.",
		"Nothing the Light gives me is mine outright. It's all on loan, and the interest is paid in work.",
	},
	["cls.paladin.muse.w07.054"] = {
		"I've been asked whether the Light ever says no. It does. Usually when I ask it for an easier road.",
		"Does the Light ever refuse me? Only when I ask for a shortcut.",
		"The Light grants most of what I ask. Never shortcuts. I've stopped asking for those.",
	},
	["cls.paladin.muse.w07.055"] = {
		"The oath weighs the same whether anyone is watching or not. It's the unwatched hours that prove it.",
		"When nobody's looking, the oath is the only witness left. It makes for a strict audience.",
	},
	["cls.paladin.muse.w07.056"] = {
		"checks each buckle of {g:his|her} armor in turn, from the collar down, with the unhurried care of a long-kept habit.",
		"lifts each arm in turn to listen to the armor, the way a smith listens to a bell, and seems satisfied with what {g:he|she} hears.",
	},
	["cls.paladin.muse.w07.057"] = {
		"Stormwind's throne sits empty while a regent keeps the chair warm. The oath doesn't depend on who wears the crown. I remind myself of that more than I'd like.",
		"A missing king, a regent, rumors at every inn. An oath sworn to the Light, at least, isn't subject to politics.",
		"Kings go missing, regents sign papers, rumors fly. The Light keeps its own counsel, and the oath goes on regardless.",
	},
	["cls.paladin.muse.w07.058"] = {
		"People look at a paladin and borrow some steadiness. I've learned to keep my worries behind the visor, where they can't spill.",
		"Whatever I feel, my face stays calm while people are watching. They borrow courage from it. I settle my own accounts later, alone.",
		"When people are frightened, they look at the paladin. So the paladin looks calm, whatever is happening underneath.",
	},
	["cls.paladin.muse.w07.059"] = {
		"If you're going to pray, pray standing. The Light isn't impressed by bruised knees.",
		"Kneel if you like, but get up quickly. The Light has more use for you upright.",
		"The Light hears you just as well on your feet. Better, maybe; you're closer to the work.",
	},
	["cls.paladin.muse.w07.060"] = {
		"There's a fury of the Light whose whole message to a crowd of enemies is 'look at me'. Subtle, it is not.",
		"There's a prayer whose only purpose is to make every enemy angry at me instead of at my friends. The trainers called it noble. My bruises call it something else.",
	},
	["cls.paladin.muse.w07.061"] = {
		"I can draw poison out of a wound and sickness out of the blood. It's the least glamorous thing I know, and I'd give up half the rest before it.",
		"Purifying a fever earns no songs. It's still the prayer I'd keep if I had to choose just one.",
	},
	["cls.paladin.muse.w07.062"] = {
		"The warhorse came from the Light and from a long trial, and still it looks at me the way any horse looks at its rider: when's supper?",
		"A charger called up by prayer, and it still chews the bit and sulks like any other. Holy, apparently, does not mean dignified.",
	},
	["cls.paladin.muse.w07.063"] = {
		"The first weeks in plate I moved like a cupboard with opinions. Now I forget it's there, which is either progress or a danger.",
		"Mail taught me to carry weight. Plate taught me to carry it gracefully, or at least to stop falling over.",
	},
	["cls.paladin.muse.w07.064"] = {
		"In crypts and mines the Light seems to burn closer to the skin, as if it, too, prefers to go where it's needed.",
		"The darker the place, the nearer the Light sits. I've stopped finding that strange.",
		"Down in the deep dark, the Light feels less like a lamp and more like a hand on my shoulder.",
	},
	["cls.paladin.muse.w07.065"] = {
		"A paladin's best tool? A clean cloth. For wounds, for weapons, for the faces of the frightened.",
		"Carry a clean cloth. It binds a cut, wipes a blade and dries tears, and none of those can wait for a prayer.",
	},
	["cls.paladin.muse.w07.066"] = {
		"Prayer isn't asking, mostly. It's tuning: like a smith tapping a blade to hear whether it rings true.",
		"When I pray I'm not listing wishes. I'm checking, the way one tests a rope, that I'm still tied to something solid.",
		"I don't pray to be heard. I pray to hear whether I'm still standing on something true.",
	},
	["cls.paladin.muse.w07.067"] = {
		"There's a loneliness in being the one others lean on. Nobody thinks to ask who you lean on.",
		"Everyone leans on the paladin. The paladin leans on the Light, and on the days the Light is quiet, on plain stubbornness.",
		"Being everyone's support is an honor and a loneliness, often in the same hour.",
	},
	["cls.paladin.muse.w07.068"] = {
		"I'm not judging you. I'm just a paladin standing nearby with a disappointed face. It's different.",
		"People always assume I'm judging them. Mostly I'm wondering where I left my other glove.",
		"That look isn't judgment. It's my face. It came this way.",
	},
	["cls.paladin.muse.w07.069"] = {
		"The Light was here before the Silver Hand, before the first king, before anyone thought to give it a name. My oath is a single stitch in a very old cloth.",
		"Orders rise and break; the Light outlasts them all. I'm a short sentence in a long book, and content to be one.",
		"The order is young. The Light is not. I try to keep the two in proportion.",
	},
	["cls.paladin.muse.w07.070"] = {
		"lifts {g:his|her} face for a moment, eyes closed, as though listening for something only {g:he|she} can hear, then nods.",
		"goes still between one step and the next, head tilted, then breathes out and smiles faintly, as if an answer had come.",
	},
	["cls.paladin.muse.w07.071"] = {
		"There's a prayer that sends the dead running. Watching them flee is the strangest sight: fear on a face that shouldn't be able to show it.",
		"The dead remember fear, it seems, even when they've forgotten everything else. That one prayer proves it.",
	},
	["cls.paladin.muse.w07.072"] = {
		"Some seals strike, some mend as they strike. With the Seal of Light every blow is a small prayer for my own bruises. Practical, the Light, when it wants to be.",
		"With the right seal, every swing gives a little back. I like that the Light thought of the arm doing the swinging.",
	},
	["cls.paladin.muse.w07.073"] = {
		"I won't swear to win. I'll swear to stay. That one I can keep.",
		"I never promise victory. I promise to be here at the end, one way or another.",
		"I can't promise to win. Staying until the end, though, is fully within my power.",
	},
	["cls.paladin.muse.w07.074"] = {
		"Between one town and the next there's always someone in need of a hand: a cart in a ditch, a lost goat. I think the Light leaves them there on purpose.",
		"No road is ever empty for a paladin. There's always a wheel stuck in the mud along it, and somehow it's always mine to push.",
		"The Light, I suspect, puts carts in ditches along my path just to keep my arms in practice.",
	},
	["cls.paladin.muse.w07.075"] = {
		"The oath sits just under the breastbone. On bad days it's a stone; on good days a coal.",
		"I carry the oath somewhere beneath the breastplate. Some days it presses like a stone, some days it warms like an ember.",
	},
	["cls.paladin.muse.w07.076"] = {
		"Every village thinks a paladin can fix anything. A well, a cow, a marriage: all of them in want of a blessing, all on the same day.",
		"People ask a paladin to bless the strangest things. Wells, I understand. Boots, I'm less sure about. I did it anyway.",
		"A paladin can be asked to bless anything. Wells, goats, a nervous groom. I draw the line at nothing, apparently.",
	},
	["cls.paladin.muse.w07.077"] = {
		"The soldiers at the watchposts straighten up when a paladin passes. I try to straighten up for them in turn; they've stood there longer.",
		"Guards nod at my armor like an old friend. I nod back at their tired eyes. We both know who's really keeping watch.",
		"Every guard at every post knows the weight of a long watch. I salute them first; they've earned it.",
	},
	["cls.paladin.muse.w07.078"] = {
		"There's a hammer I can call only when the foe is nearly finished. The Light, it seems, dislikes long goodbyes.",
		"That hammer comes only at the end, when a foe is already failing. Mercy and wrath in a single throw.",
	},
	["cls.paladin.muse.w07.079"] = {
		"What if the Light is simply what good people feel when they're brave, and nothing more? I've asked it. It hasn't argued. Either that's an answer, or the lack of one.",
		"Some days I suspect the Light is only courage given a beautiful name. Then it closes a wound under my hand, and the suspicion goes quiet for a while.",
		"Is the Light real, or only what brave people feel? I've decided it matters little on a day when the wound still closes.",
	},
	["cls.paladin.muse.w07.080"] = {
		"lays a hand on the weapon at {g:his|her} side and leaves it there a while, as one rests a hand on the head of an old dog.",
		"taps the grip of {g:his|her} weapon twice, absently, the way one pats a horse before a long road.",
	},
	["cls.paladin.muse.w07.081"] = {
		"An old paladin once told me to trust the oaths sworn in a shaking voice, and to watch the steady ones.",
		"Watch the ones who swear without a tremor, the old paladins say. An oath that costs nothing to say costs little to break.",
	},
	["cls.paladin.muse.w07.082"] = {
		"The Light can close a wound. It can't close a grave. I learned the difference the way everyone does.",
		"There's a limit to mending, and it ends at the edge of a grave. Knowing exactly where that edge lies is the hardest thing the Light ever taught me.",
	},
	["cls.paladin.muse.w07.083"] = {
		"Let it be said a paladin came through, and things were a little better after.",
		"When I'm gone from here, I'd like the place to be a touch safer than I found it. That's all the legacy I want.",
		"Leave things better than you found them. If the Light asks anything simpler of me, I haven't heard it.",
	},
	["cls.paladin.pray.w07.001"] = {
		"Light, keep me humble when I win and honest when I lose. The rest I'll manage.",
		"Light, let the shield be the first thing I raise and the hammer the last.",
	},
	["cls.paladin.quest_complete.w07.001"] = {
		"The oath doesn't weigh a task by its size. It only asks whether I finished it.",
		"Small job or great one, the vows judge them alike: done, or not done.",
		"No errand is beneath the oath. I've stopped expecting it to tell me which ones matter.",
	},
	["cls.paladin.quest_complete.w07.002"] = {
		"Done. If more trouble comes, send for the nearest paladin. It'll probably be me.",
		"Finished. Should anything else crawl out of the woodwork, you know where to find a hammer.",
		"That's handled. Bolt your door anyway; good habits outlast good luck.",
	},
	["cls.paladin.quest_complete.w07.003"] = {
		"lets out a slow breath and unbuckles {g:his|her} gauntlets, as if setting the task down along with them.",
		"loosens the strap at {g:his|her} collar with a small sigh, the errand finished and the armor suddenly heavier for it.",
		"taps the breastplate once with a knuckle, a small private signal that the matter is closed.",
	},
	["cls.paladin.quest_complete.w07.004"] = {
		"They thanked me as if I'd done something remarkable. I did something necessary. The difference matters to me.",
		"Gratitude is kind, but I'd rather they forgot me and remembered that help came.",
		"If they remember the help and forget the helper, I've done it right.",
	},
	["cls.paladin.quest_complete.w07.005"] = {
		"Done. I'd say it was nothing, but my feet would call me a liar.",
		"There. All it cost was a day and most of my patience.",
		"Finished. Next time, perhaps a task with a little less walking uphill.",
	},
	["cls.paladin.quest_complete.w07.006"] = {
		"I don't hand this to the Light as a gift; the Light has no need of my errands. I do them because someone else does.",
		"The Light didn't need this done. The people here did. That's why it matters to the Light.",
		"Whatever the Light wants of me, I suspect it looks a lot like this: a small trouble ended for someone who couldn't end it alone.",
	},
	["cls.paladin.quest_complete.w07.007"] = {
		"clasps the hand of the one who gave the task, firmly, the way a pact is sealed.",
		"meets the gaze of whoever asked and holds it a moment, as if to make sure the matter is truly settled.",
		"gives a short nod, the kind that closes a ledger, and turns {g:his|her} attention to whatever comes next.",
	},
	["cls.paladin.quest_complete.w07.008"] = {
		"I did what was asked. I'd like to believe what was asked was just. Usually it was. Usually.",
		"Sometimes I take a task on trust and only wonder afterward whose side it served. The oath asks for better than that.",
		"Done. Now comes the part no one pays for: deciding whether it was right.",
	},
	["cls.paladin.quest_complete.w07.009"] = {
		"There. Next time, ask before it gets this bad. Asking is not a weakness.",
		"Done. And don't wait so long to call for help again; pride makes a poor sentry.",
		"Finished. You did right to ask. Plenty don't, and pay for it.",
	},
	["cls.paladin.quest_complete.w07.010"] = {
		"There's a small warmth after a task well done. I used to think it was pride. Now I think it's the Light, saying nothing, nodding.",
		"A good deed finished leaves a warmth behind the ribs. Pride burns hotter; this is gentler, and it lasts longer.",
		"That small glow after a thing well done isn't vanity, I've decided. Vanity wants an audience. This is content with none.",
	},
	["cls.paladin.quest_complete.w07.011"] = {
		"One more thread tied off. The road unspools the rest.",
		"One loose end of the world tied off. There are plenty more; I've got the fingers for it.",
		"Tied off and finished. Somewhere ahead, the next loose end is already waiting.",
	},
	["cls.paladin.quest_complete.w07.012"] = {
		"counts the reward once, carefully, and sets a share aside in a separate pouch, the way some people give without ever saying so.",
		"weighs the purse in {g:his|her} palm, then divides it with the quiet precision of someone who knows exactly where each coin will go.",
	},
	["cls.paladin.quest_complete.w07.013"] = {
		"Glad that's sorted. I could eat a whole loaf, crust and all.",
		"Well, that's settled. All this righteousness has given me an appetite.",
		"Done. Righteous work makes for a hungry paladin.",
	},
	["cls.paladin.quest_complete.w07.014"] = {
		"Someone will pass this way a little safer now and never learn why. I prefer it like that.",
		"The best guard is the one no one notices: the danger simply isn't there anymore.",
		"No one will ever know this trouble existed. That's how I know it was handled well.",
	},
	["cls.paladin.quest_complete.w07.015"] = {
		"Every finished task ends the same way: a nod, a coin, and the next road. Some days I wish one of them asked me to stay.",
		"Help given, thanks received, and off again. A paladin's life has few long goodbyes.",
	},
	["cls.paladin.quest_complete.w07.016"] = {
		"It is done. May the rest of your days be quieter than this one.",
		"The matter is closed. I hope you never need a paladin again; I mean that kindly.",
		"Finished. May your next worry be a small one.",
	},
	["cls.paladin.quest_complete.w07.017"] = {
		"I began this task thinking I knew the answer. I leave with fewer certainties and better questions. The trainers would approve.",
		"Every errand corrects something I thought I knew. This one corrected my patience.",
		"No trainer could have taught me what this one did: how often my first guess is wrong.",
	},
	["cls.paladin.quest_complete.w07.018"] = {
		"touches the grip of {g:his|her} weapon and bows {g:his|her} head for a breath, a soldier's thanks given to something unseen.",
		"murmurs a single word under {g:his|her} breath, too low to catch, and the faint glow at {g:his|her} shoulders brightens and fades.",
		"stands straighter for a moment, as though a debt had been marked paid in a ledger only {g:he|she} can see.",
	},
	["cls.paladin.quest_complete.w07.019"] = {
		"The task is done and my shoulders know it. Armor gets heavier at the end of things, never at the start.",
		"Funny how the armor weighs nothing on the way out and a ton on the way back.",
		"Every errand ends with the same discovery: I've been carrying this armor the whole time.",
	},
	["cls.paladin.quest_complete.w07.020"] = {
		"The old paladins of the Silver Hand were known for this, I'm told: not the great battles, but the help that came when asked. I'd like to be known for it too.",
		"Before the order broke, people say, a farmer could ask a paladin for help and count on it. I try to keep that true, one task after another.",
	},
	["cls.paladin.quest_complete.w07.021"] = {
		"Another wrong put right. The Light and I make a fair team.",
		"One more thing set straight. I'll take that over a medal any day.",
		"Righted. That feeling never gets old.",
	},
	["cls.paladin.quest_complete.w07.022"] = {
		"I wonder sometimes whether the Light keeps a tally. If it does, I hope it rounds up.",
		"If the Light is counting good deeds, I'd like to think it's generous with fractions.",
	},
	["cls.paladin.quest_progress.w07.001"] = {
		"One piece of it done. A vow isn't kept all at once; it's kept in pieces like this.",
		"Halfway there, give or take. I'll finish it; I said I would.",
		"A step along. The rest is only more steps, and I have plenty of those left in me.",
	},
	["cls.paladin.quest_progress.w07.002"] = {
		"Everything that was asked is done. Now someone deserves to hear it.",
		"All of it finished. Better go and tell them before they start to worry.",
		"That completes it. The walk back is the part I enjoy.",
	},
	["cls.paladin.quest_progress.w07.003"] = {
		"pauses to weigh how far the task has come, nods to {g:himself|herself}, and presses on.",
		"takes stock of what's done so far, then squares {g:his|her} shoulders for the rest.",
		"taps a thumb against the breastplate, a small mark of satisfaction, then looks to what remains.",
	},
	["cls.paladin.reputation_change.w07.001"] = {
		"They look on me a bit more kindly now. A paladin's good name is a shield of sorts; I mean to keep it bright.",
		"They think better of me now. I'll have to be careful: good opinion is easy to lean on and hard to deserve.",
		"A little more trust earned. I'll carry it as carefully as the oath, since it is part of it.",
	},
	["cls.paladin.rez.w07.001"] = {
		"Up again, armor and all. The oath didn't lapse while I was gone; it simply waited, as oaths do.",
		"Death let go of me. I'll take it as the Light's way of saying the work isn't finished, and get on with it.",
	},
	["cls.paladin.rezother.w07.001"] = {
		"Wake slowly. The Light has had a word with death, and death has stepped aside.",
		"Open your eyes. Death let go sooner than it wanted to.",
		"For a moment you were gone, and now you're here. That's all that counts.",
	},
	["cls.paladin.rezother.w07.002"] = {
		"The long words of Redemption, and the whole time I'm listening for the first breath. It always comes later than I'd like.",
		"Redemption is slow. Ten heartbeats of words over someone who can't hear them, and then they can.",
	},
	["cls.paladin.rezother.w07.003"] = {
		"kneels beside the body and holds a hand above the still chest, speaking the long words until a breath stirs beneath the palm.",
		"bows over the body and calls on the Light in a low, unbroken voice, as steady as a hand on a rope.",
	},
	["cls.paladin.rezother.w07.004"] = {
		"Up. Dying doesn't excuse you from the rest of the walk.",
		"There you are. Death's poor company anyway; it never talks.",
	},
	["cls.paladin.rezother.w07.005"] = {
		"I never ask where they were. I'm not sure the Light would want me to know.",
		"The first look in their eyes is always far away. I wait for it to find this shore again before I speak.",
	},
	["cls.paladin.rezother.w07.006"] = {
		"On your feet. I'm not leaving you lying here.",
		"Get up. The oath doesn't end at the edge of a grave, mine or yours.",
		"Rise and stand by me. No one stays on the ground while there's strength in my arms.",
	},
	["cls.paladin.rezother.w07.007"] = {
		"Slowly. Your first breath will hurt. The second one less.",
		"Lie still a moment. Your body is still catching up with the news.",
		"Don't try to talk yet. Breathe first; the words can wait.",
	},
	["cls.paladin.rezother.w07.008"] = {
		"The Light gives back the life, not the strength. That part comes with food and a long sit.",
		"A raised body is a weak body for a while. I'll stay within reach until it can keep pace.",
	},
	["cls.paladin.rezother.w07.009"] = {
		"By the Light, rise. Not everything that falls has to stay down.",
		"Rise. The Light has already said yes; your body only has to agree.",
		"In the Light's name: breathe.",
	},
	["cls.paladin.rezother.w07.010"] = {
		"stays kneeling a moment after the eyes open, as if making sure the breath intends to stay.",
		"lets out a long breath of {g:his|her} own once the other body stirs, and only then gets up from the ground.",
	},
	["cls.paladin.thanks.w07.001"] = {
		"Thank you. I'll remember it the next time you're the one in need of a shield.",
		"My thanks. Consider it a debt; paladins pay theirs.",
	},
	["cls.paladin.thanks.w07.002"] = {
		"Much obliged. I'd bow, but in this armor it becomes a whole production.",
		"Thank you kindly. I'd bless you for it, but I suspect you'd rather have a drink.",
	},
	["cls.paladin.threat.w07.001"] = {
		"I've sworn to protect the innocent. You don't look like you're on that list.",
		"My oath covers everyone here but you. Step aside.",
	},
	["cls.paladin.threat.w07.002"] = {
		"I'm carrying a great deal of Light just now. Don't give me a reason to share it.",
		"There's a seal waiting for you. Walk away and it can stay unspent.",
	},
	["cls.paladin.threat.w07.003"] = {
		"You'll notice I'm wearing a great deal of armor. You'll notice you're not. Think about it.",
		"I'm wearing half a smithy and you're wearing an attitude. Only one of those stops blades.",
		"I'm very hard to hurt and very easy to annoy. You're working on the second.",
	},
	["cls.paladin.threat.w07.004"] = {
		"lets a slow glow gather along {g:his|her} weapon and says nothing at all, which is somehow worse.",
		"rests a hand on the weapon and holds the stare, a faint warmth rising off the armor like heat from a forge.",
	},
	["cls.paladin.threat.w07.005"] = {
		"I know what you are. And I know exactly what to do about it.",
		"Dead thing, I've a whole oath devoted to the likes of you.",
		"Lie back down while you still can. I won't ask twice.",
	},
	["cls.paladin.threat.w07.006"] = {
		"One more step and I'll knock that idea right out of your head.",
		"Try it. I can stop you mid-stride, and you'll never work out how.",
	},
	["cls.paladin.victory.w07.001"] = {
		"Breath first. The prayer of thanks can wait until my lungs agree to it.",
		"Let the heart slow down before the thanks. The Light won't mind the wait.",
	},
	["cls.paladin.victory.w07.002"] = {
		"It's done. The Light was steady when I wasn't.",
		"Over. Every time my arm faltered, the Light didn't.",
		"Done. I swung; the Light steered.",
	},
	["cls.paladin.victory.w07.003"] = {
		"kneels briefly by the fallen foe and closes a hand over {g:his|her} own heart, as one does at a graveside.",
		"makes a small sign over the fallen, the same short gesture whether it was a beast or a brigand.",
	},
	["cls.paladin.victory.w07.004"] = {
		"The Light did the heavy lifting. I'll take credit for the footwork.",
		"Fine teamwork. The Light handled the miracles; I handled the bruises.",
	},
	["cls.paladin.victory.w07.005"] = {
		"I asked for strength, and it came. I never asked whether the foe deserved what it brought.",
		"The Light answered. It always does. What I wonder is whether it ever winces.",
	},
	["cls.paladin.victory.w07.006"] = {
		"One less danger for the next traveler. That's all the reward I need.",
		"Someone will pass here safely tomorrow and never know why. Good.",
	},
	["cls.paladin.victory.w07.007"] = {
		"loosens the collar of {g:his|her} armor with one finger and lets the cooler air in, slowly.",
		"lifts {g:his|her} face for a moment, eyes closed, as the faint glow about {g:him|her} drains away.",
	},
	["cls.paladin.victory.w07.008"] = {
		"Light, take what was good in it, if there was any.",
		"Light, judge kindly what's left. I couldn't afford to.",
	},
	["cls.paladin.victory.w07.009"] = {
		"Judged too early again. Next time, let the seal bite first.",
		"Too much mana spent too soon. The Light is generous; my reserves aren't.",
	},
	["cls.paladin.victory.w07.010"] = {
		"Everyone still on their feet? Good. Show me who's bleeding.",
		"Sound off. Anyone hurt, come here before you sit down.",
		"Line up, wounded first. The Light's not done working yet.",
	},
	["cls.paladin.victory.w07.011"] = {
		"It fought like it had something to live for. Maybe it did.",
		"There's always a moment, after, when I wonder what it was defending.",
	},
	["cls.paladin.victory.w07.012"] = {
		"Case closed. The Light presided; I only read out the sentence.",
		"Sentence carried out. Court is adjourned.",
		"Sentence served. No appeals today.",
	},
	["cls.paladin.victory.w07.013"] = {
		"raises an open hand, and the last of the light drifts from the palm like warm dust in a sunbeam.",
		"presses the knuckles of one gauntlet to {g:his|her} lips, a brief and private thanks.",
	},
	["cls.paladin.victory.w07.014"] = {
		"Another one for the list of things that didn't listen to a paladin.",
		"That's what comes of ignoring a person in shining armor. Someone should put it on a sign.",
	},
	["cls.paladin.victory.w07.015"] = {
		"My hands are shaking. Let them. They've earned it.",
		"The tremor always comes after, never during. The Light is considerate that way.",
		"Steady, hands. You did your part.",
	},
	["cls.paladin.victory.w07.016"] = {
		"There. Now to find somewhere to sit that isn't covered in whatever that was.",
		"Done. Please let there be water nearby; I've sweated half a river in this armor.",
	},
	["cls.paladin.victory.w07.017"] = {
		"Rest now. Properly, this time.",
		"Sleep. Nobody has the right to wake you again.",
		"There. Whoever you were, you're at peace now.",
	},
	["cls.paladin.victory.w07.018"] = {
		"That one had a face once. Perhaps a name someone still says. I hope the Light finds them both.",
		"The dead don't choose to walk. That's what makes ending them so hard to feel good about.",
	},
	["cls.paladin.victory.w07.019"] = {
		"Go home to whatever pit made you, and tell it a paladin sent you.",
		"One fewer demon in the world. The world will hardly notice, and that's how it should be.",
	},
	["cls.paladin.victory.w07.020"] = {
		"looks slowly around, as a sentry does, before letting {g:his|her} weapon drop to {g:his|her} side.",
		"turns a full circle where {g:he|she} stands, watchful, and only then lets {g:his|her} shoulders fall.",
	},
	["cls.paladin.victory.w07.021"] = {
		"The warmth is leaving now. It always goes a little sooner than I'd like.",
		"That glow in my chest fades slowly after a fight, like a hearth after the guests have gone.",
	},
	["cls.paladin.victory.w07.022"] = {
		"The Light thanks you for your participation.",
		"On behalf of the Light, thank you for the visit. Please don't repeat it.",
		"The Light wishes you better luck in whatever comes next.",
	},
	["cls.paladin.victory.w07.023"] = {
		"Someone has to remember that this was a life. Might as well be the one who ended it.",
		"It's easy to forget the foe was alive a moment ago. I try not to make it easy.",
	},
	["cls.paladin.victory.w07.024"] = {
		"On my feet, oath intact. That's a good day's work.",
		"Oath kept, foe down, and nothing broken that won't mend.",
	},
	["cls.paladin.victory.w07.025"] = {
		"murmurs a short prayer over the fallen, the words too low for anyone else to catch.",
		"touches the grip of {g:his|her} weapon to {g:his|her} brow in a small, formal salute to the fallen.",
	},
	["cls.paladin.victory.w07.026"] = {
		"Bruised ribs, a sore wrist, a dent somewhere in the armor. Small change. I'll pay it.",
		"The body keeps a ledger: a bruise here, a wrench there. I'll settle up at the next fire.",
	},
	["cls.paladin.victory.w07.027"] = {
		"Well fought, all of you. I'd bless the lot of you if I had the mana left.",
		"Fine work. Remind me to light a candle for this group.",
	},
	["cls.paladin.victory.w07.028"] = {
		"That felt good. Too good. Careful; pride wears armor too.",
		"A little glow of satisfaction. I'll let it go before it turns into something worse.",
	},
	["cls.paladin.victory.w07.029"] = {
		"Not my victory. I only carried it here.",
		"The Light won this. I merely held the door.",
		"I take the bruises; the Light takes the credit. A fair trade.",
	},
	["cls.paladin.victory.w07.030"] = {
		"Plate saves lives, but it doesn't spare the shoulders. Mine will be complaining for hours.",
		"The plate took every blow it was meant to. My back took the plate.",
	},
	["cls.paladin.victory.w07.031"] = {
		"lets the weapon fall to {g:his|her} side, and for a moment the air around {g:him|her} hums with a fading brightness.",
		"straightens slowly, and the last thread of light slides off {g:his|her} armor like water off slate.",
	},
	["cls.paladin.victory.w07.032"] = {
		"That's earned me a hot meal. The Light and I are agreed on that much.",
		"Virtue is its own reward, I'm told. I'd still like some bread.",
	},
	["cls.paladin.victory.w07.033"] = {
		"I never feel holy after. Only tired, and grateful, and a little uneasy at how good the swing felt.",
		"Nobody warns you how alike righteousness and relief feel in the body.",
	},
	["cls.paladin.victory.w07.034"] = {
		"That one will make a story. I'll try to tell it humbly.",
		"A hard one, and it's down. Somebody remember this for me; I'll be too modest to tell it right.",
	},
	["cls.paladin.victory.w07.035"] = {
		"Over. The Light goes quiet, and I'm only myself again, which is plenty.",
		"The oath can stand at ease for a moment. So can I.",
		"Stand easy, heart. We're finished here.",
	},
	["cls.paladin.victory.w07.036"] = {
		"That's done. On to the next thing that needs standing against.",
		"One down. The oath doesn't say how many; it only says keep going.",
	},
	["cls.paladin.victory.w07.037"] = {
		"lowers {g:himself|herself} to one knee, armor clanking, and allows {g:himself|herself} exactly one groan.",
		"pulls off one gauntlet with {g:his|her} teeth and flexes the stiff fingers, wincing.",
	},
	["cls.paladin.victory.w07.038"] = {
		"Forgive me, beast. You only wanted to live, same as anyone.",
		"Rest, creature. You were only doing what your kind does.",
	},
	["cls.paladin.victory.w07.039"] = {
		"Someone like that had choices, once. I hope the Light weighs them more gently than I could.",
		"A thinking creature, and it chose this. I'll never understand it, and I'll never stop trying.",
	},
	["cls.paladin.victory.w07.040"] = {
		"First: who's breathing hard, who's bleeding, who's pretending not to be. Then the rest.",
		"I look for the wounded before I look at the foe. A habit worth keeping.",
	},
	["cls.paladin.victory.w07.041"] = {
		"Judgement doesn't always come quickly. Today it did.",
		"Some debts the Light collects slowly. That one, I collected on the spot.",
		"That's what comes due when the Light stops being patient.",
	},
	["cls.paladin.victory.w07.042"] = {
		"Alive, whole, and the Light still with me. Some days that's the entire blessing.",
		"Nothing broken but a sweat. Thank you, Light, for small favors and large ones.",
	},
	["cls.paladin.victory.w07.043"] = {
		"One fewer of the walking dead. Somewhere a grave has its tenant back.",
		"Down, and staying down this time. The Light keeps better watch than whoever raised you.",
	},
	["cls.paladin.victory.w07.044"] = {
		"breathes out slowly through clenched teeth and rolls the stiffness out of {g:his|her} weapon arm.",
		"shakes out {g:his|her} weapon arm, testing the shoulder with a careful circle.",
	},
	["cls.paladin.battle.sky1.forsaken.001"] = {
		"The Light burns me too. The difference is that I'm used to it!",
		"You first. I've already done my dying!",
	},
	["cls.paladin.battle.sky1.forsaken.002"] = {
		"I swore an oath, and the grave did not release me from it!",
		"Dead, yes. Excused, no!",
	},
	["cls.paladin.battle.sky1.forsaken.003"] = {
		"It will hurt when I call it. It always does. I call it anyway.",
		"The hammer is cold, my hands are cold, and the Light is neither.",
	},
	["cls.paladin.battle.sky1.forsaken.004"] = {
		"Yes, a dead paladin. Get your laughing done now.",
		"Surprised? So were the priests.",
	},
	["cls.paladin.battle.sky1.forsaken.005"] = {
		"raises the shield with gray fingers, and the Light climbs into it hissing.",
		"sets {g:his|her} jaw where it ought to be, and {g:his|her} shield where it needs to be.",
	},
	["cls.paladin.heal.sky1.forsaken.001"] = {
		"It mends like a brand. I hold still and let it.",
		"The wound closes and the rest of me complains. A fair trade, on the whole.",
	},
	["cls.paladin.heal.sky1.forsaken.002"] = {
		"Ow. Thank you. Ow.",
		"Stitches don't glow, and they don't sting like this either.",
	},
	["cls.paladin.heal.sky1.forsaken.003"] = {
		"calls the Light down on {g:himself|herself} and stands very straight until it is over.",
		"closes one hand over the torn place, and a thread of pale smoke goes up between the fingers.",
	},
	["cls.paladin.lowhp.sky1.forsaken.001"] = {
		"I know this road. I've been to the end of it. It isn't my day to go back.",
		"Not again. Once was thorough enough.",
	},
	["cls.paladin.lowhp.sky1.forsaken.002"] = {
		"I've had worse. I've had a funeral.",
		"Careful. Some of this is the original.",
	},
	["cls.paladin.lowhp.sky1.forsaken.003"] = {
		"Light, you took your time with me once already. Spare me a little now.",
		"Light, burn what you like, but keep me standing.",
	},
	["cls.paladin.lowhp.sky1.forsaken.004"] = {
		"The oath said until death. Nobody wrote what came after. So I go on.",
		"Something is loose, and the shield is still up. The shield is what matters.",
	},
	["cls.paladin.lowhp.sky1.forsaken.005"] = {
		"leans on the hammer, gray and silent, and does not fall.",
		"looks down at the damage as {g:he|she} might at a broken gate, and steps back into it.",
	},
	["cls.paladin.lowhp.sky1.forsaken.006"] = {
		"One good prayer, or one good needle. Whichever comes first.",
		"I can't feel my left side. I can't remember when I last could.",
	},
	["cls.paladin.muse.sky1.forsaken.001"] = {
		"They said the Light would never answer something like me. It answers. It just isn't gentle about it.",
		"Every prayer costs me a little smoke. I count it as proof that somebody is listening.",
	},
	["cls.paladin.muse.sky1.forsaken.002"] = {
		"An oath is the one thing I had that didn't rot.",
		"I kept very little from before. A name, a hammer grip, and a habit of standing in front of people.",
	},
	["cls.paladin.muse.sky1.forsaken.003"] = {
		"I polish the armor every week. The face I've given up on.",
		"People hear 'paladin' and look behind me for one.",
	},
	["cls.paladin.muse.sky1.forsaken.004"] = {
		"Arthas carried this same Light once, and put it down. Some nights that's all the sermon I need.",
		"We were made by a paladin who broke. I'd like one of us to be a paladin who didn't.",
	},
	["cls.paladin.muse.sky1.forsaken.005"] = {
		"The apothecaries think it's a waste of good pain. The priests think it's a phase. I think it's today's duty, and then tomorrow's.",
		"In the Undercity nobody asks why I kneel. They only step around me, which is almost courtesy.",
	},
	["cls.paladin.muse.sky1.forsaken.006"] = {
		"bows {g:his|her} head for a short prayer, and waits for the sting to pass before lifting it.",
		"turns a dented libram over in gray hands, and reads the same page again.",
	},
	["cls.paladin.muse.sky1.forsaken.007"] = {
		"Other paladins promise to serve until death. I've had to ask for new wording.",
		"I used to fear dying unworthy. Now I only have the unworthy part to worry about.",
	},
	["cls.paladin.muse.sky1.forsaken.008"] = {
		"The living need guarding. So do the rest of us. I don't ask which before I raise the shield.",
		"Mercy is harder with cold hands. I manage.",
	},
	["cls.paladin.quest_complete.sky1.forsaken.001"] = {
		"Done. Tell them a dead paladin kept the promise. It'll confuse them for weeks.",
		"Finished. No thanks needed; a step back from the smell will do.",
	},
	["cls.paladin.quest_complete.sky1.forsaken.002"] = {
		"One more promise kept. They weigh the same as they did when I was alive.",
		"A good deed still counts, whoever's bones did the walking.",
	},
	["cls.paladin.quest_complete.sky1.forsaken.003"] = {
		"hears the work called done, nods once, and is already looking for the next wrong thing.",
		"accepts the thanks with a stiff bow and a faint creak.",
	},
	["cls.paladin.rezother.sky1.forsaken.001"] = {
		"Back you come. You'll like it better than I did.",
		"Up, and warm too. You don't know how lucky you are.",
	},
	["cls.paladin.threat.sky1.forsaken.001"] = {
		"Look at me! I'm uglier, and I'm closer!",
		"Over here! You can't frighten me, I've met my own corpse!",
	},
	["cls.paladin.victory.sky1.forsaken.001"] = {
		"Stay down. Take it from someone who didn't.",
		"Rest. Really rest. I hear it's lovely.",
	},
	["cls.paladin.victory.sky1.forsaken.002"] = {
		"The Light goes out of the hammer, and the ache goes with it. I miss the Light more.",
		"It is quiet. My hands still smoke a little. I'll call that an amen.",
	},
	["cls.paladin.victory.sky1.forsaken.003"] = {
		"stands over the fallen with bowed head, as one who knows something of the road ahead.",
		"wipes the hammer clean, and shakes the last of the Light from {g:his|her} fingers like hot water.",
	},
]==])
