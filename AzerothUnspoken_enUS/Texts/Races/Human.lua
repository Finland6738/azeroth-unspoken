-- Base texts in English, ADR 0063: the lines of the human only (a rule that asks exactly this race and no class). One
-- source per pack, context "race:human": built at login only for a character of this race, let go otherwise (LANG-2).
-- The rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("race:human", "enUS", "base_combat", [==[
	["battle.human.01"] = {
		"For every burned field of Elwynn, for every home no one came back to!",
		"For the farms, for the mills, for everyone watching the road tonight!",
	},
	["victory.human.01"] = {
		"One more day our children will not have to fight.",
		"One fewer on the roads home. Someone will sleep easy tonight.",
	},
	["race.human.battle.001"] = {
		"For Stormwind and the Alliance! Stand fast!",
		"For the Lion! Let's be quick about this!",
		"Stormwind never runs! Well, sometimes it marches briskly. Not today!",
	},
	["race.human.battle.002"] = {
		"Breathe. Feet apart, eyes on the hands. Every militia lad in Elwynn learns that much.",
		"My heart is pounding like a smith's hammer. Good. It means it still works.",
		"Not the first fight, and not the last. Just get through this one.",
	},
	["race.human.battle.003"] = {
		"squares {g:his|her} stance like a militia recruit who has finally learned what the drills were for.",
		"sets {g:his|her} jaw with the stubborn calm of farm folk who have seen raiders before.",
		"steps forward without flourish, in the plain way of people who fight because someone has to.",
	},
	["race.human.lowhp.001"] = {
		"Not like this. Not far from home, with nobody to tell them where.",
		"Hold on. There are still fields to walk and tables to sit at. Hold on.",
	},
	["race.human.lowhp.002"] = {
		"I've been hurt worse falling off a hay wagon! ...No, I haven't.",
		"Still standing! Somebody help me keep it that way!",
	},
	["race.human.threat.001"] = {
		"Stormwind has stood through two wars. I can stand through you.",
		"I'd walk away now. The farmers of Westfall weren't the only ones who learned to fight back.",
	},
	["race.human.victory.001"] = {
		"Stormwind stands, and so do I!",
		"That's one more the realm won't have to worry about.",
		"By the Lion of Stormwind! Who's next?",
	},
	["race.human.victory.002"] = {
		"Luck and a bit of training. Mostly luck. Don't tell anyone.",
		"Still breathing. Back home they always said I'd amount to something; nobody ever said what.",
		"Alive. That'll do. The rest can be sorted out later.",
	},
	["race.human.victory.003"] = {
		"lets {g:his|her} guard drop and glances back down the road, as though checking that the way home is still clear.",
		"breathes out and steadies, with the plain relief of someone who has kept trouble off a doorstep.",
	},
	["race.human.battle.w08.001"] = {
		"Stormwind steel and Elwynn stubbornness! Come on!",
		"Elwynn grit! Let's see what you're worth!",
	},
	["race.human.battle.w08.002"] = {
		"glances once over {g:his|her} shoulder, as the people of the realm learned to do after Lordaeron, then faces the fight.",
		"takes the measure of the foe with a quick, wary look, the habit of a people who lost one kingdom and mean to lose no more.",
	},
	["race.human.battle.w08.003"] = {
		"Of course. The one time I'm not looking for trouble, trouble comes looking. Very human of it.",
		"Trouble, again. Somebody in the kingdom must keep a list with my name at the top.",
	},
	["race.human.battle.w08.004"] = {
		"For Elwynn's fields and Stormwind's bells!",
		"For the plowed fields and the ringing bells! Come on!",
		"Bells of Stormwind, this one's for you!",
	},
	["race.human.battle.w08.005"] = {
		"Come on, then! Humans haven't got the time to be afraid!",
		"Short lives, short tempers. Let's have it!",
		"We don't live long enough to dither. Here I come!",
	},
	["race.human.battle.w08.006"] = {
		"Count the breaths. In for two, out for two, the way the Goldshire militia drills it.",
		"Steady breathing first. Every militia sergeant in Elwynn says the same, and they're right.",
	},
	["race.human.battle.w08.007"] = {
		"plants {g:his|her} feet as though the ground beneath were a Westfall field worth keeping.",
		"sets {g:himself|herself} square across the way like a farmer between a wolf and the fold.",
	},
	["race.human.battle.w08.008"] = {
		"I had other plans, you know. Better plans. With chairs.",
		"Oh, wonderful. And I'd almost found somewhere to sit.",
	},
	["race.human.battle.w08.009"] = {
		"You've picked a fight with the most stubborn folk south of Lordaeron!",
		"Wrong human, wrong moment! Stormwind breeds us mulish!",
	},
	["race.human.battle.w08.010"] = {
		"Hands are shaking. Fine. The veterans of the Second War say theirs shook too, and they held.",
		"A tremor in the fingers. The old soldiers in Stormwind swear every hand shakes before the first blow. Let it.",
	},
	["race.human.battle.w08.011"] = {
		"Lordaeron fell because too few stood up! I'm standing!",
		"The north was lost for want of people willing to stand. Here's one!",
	},
	["race.human.battle.w08.012"] = {
		"squares up with the plain, unshowy nerve of a people who raised their city out of its own ashes.",
		"meets the threat without a flourish, the way humans have met most things: stubbornly, and on foot.",
	},
	["race.human.battle.w08.013"] = {
		"Let's be quick. Humans don't live long enough for slow fights.",
		"Make it brisk, would you? Some of us have only the one lifetime.",
	},
	["race.human.battle.w08.014"] = {
		"Stromgarde still holds in the highlands against everything that comes, the soldiers say. I can hold against this.",
		"If Stromgarde can keep its gates shut against trolls and ogres and worse, I can keep my feet against this.",
	},
	["race.human.battle.w08.015"] = {
		"Off the road! The realm's taxes pay for these roads, and you're not on the list!",
		"Out of the way! Good honest folk use this road!",
	},
	["race.human.battle.w08.016"] = {
		"takes a breath and steps in, as practical about the fight as a farmer about a fox in the henhouse.",
		"rolls up to the fight with the brisk, unhappy efficiency of someone clearing a blocked drain.",
	},
	["race.human.battle.w08.017"] = {
		"Light's mercy, here we go!",
		"Light keep the rest of me in one piece! Come on!",
	},
	["race.human.battle.w08.018"] = {
		"Watch the feet, not the eyes. Any brawler from the Trade District knows that much.",
		"Eyes on the shoulders; the shoulders move first. Stormwind's tavern brawlers learn that before their letters.",
	},
	["race.human.battle.w08.019"] = {
		"The orcs burned Stormwind once. We built it back taller. Do your worst!",
		"Humankind has been knocked flat before and always got up. Your turn to learn it!",
	},
	["race.human.battle.w08.020"] = {
		"One short life, and here I am spending a piece of it on this. Well. Make it count.",
		"A human heart only has so many beats in it. A few more for this, then.",
	},
	["race.human.battle.w08.021"] = {
		"sighs like a Westfall farmer finding the fence down again, and gets on with it.",
		"mutters something unrepeatable about the state of the roads these days, and turns to face the trouble.",
	},
	["race.human.battle.w08.022"] = {
		"Redridge held, Westfall's holding, and so will I!",
		"Ask Redridge how humans give ground. They don't!",
	},
	["race.human.battle.w08.023"] = {
		"Somewhere people are going about their lives without a thought for fights like this one. Good. That's the point of them.",
		"Bread baking, children squabbling, some clerk in Stormwind yawning. All of it carries on while I do this. That's why I do it.",
	},
	["race.human.lowhp.w08.001"] = {
		"wipes the blood from {g:his|her} eyes with a sleeve and keeps going, too human to know when to quit.",
		"spits, steadies, and stays upright on nothing but stubbornness and the thought of home.",
	},
	["race.human.lowhp.w08.002"] = {
		"Not yet. The bells haven't been rung for me, and I'd like to keep it that way.",
		"No. Nobody's tolling a bell for me. Not here, not like this.",
	},
	["race.human.lowhp.w08.003"] = {
		"I'll have you know I'm a taxpayer of Stormwind!",
		"This is no way to treat a subject of the realm!",
		"Somebody write to the regent about this!",
	},
	["race.human.lowhp.w08.004"] = {
		"Breathe. A human body is stubborn if it's asked properly. I'm asking.",
		"In and out. This body has carried me this far; it can carry me through one more bad minute.",
	},
	["race.human.lowhp.w08.005"] = {
		"staggers, catches {g:himself|herself}, and keeps on with the bloody-minded patience of farm folk at the end of a bad season.",
		"sways, sets {g:his|her} jaw, and refuses to fall, like an Elwynn fencepost after a storm that took the barn.",
	},
	["race.human.lowhp.w08.006"] = {
		"Light's sake, not now!",
		"Light, give me another minute! Just one!",
	},
	["race.human.lowhp.w08.007"] = {
		"Elwynn is green and far away. I'd like to see it again. So, up.",
		"Goldshire's inn, the Stormwind canals, the bells. I'm not done with any of them. Hold on.",
	},
	["race.human.lowhp.w08.008"] = {
		"Bleeding, yes. Beaten, no. Ask Redridge how stubborn we are.",
		"Bloodied's not beaten! Humans are too pigheaded to know the difference!",
	},
	["race.human.lowhp.w08.009"] = {
		"Too short. A human life is too short to end in a ditch over this. Move.",
		"Seventy years, if you're lucky, and I'm not giving them up for this. Get up.",
	},
	["race.human.threat.w08.001"] = {
		"Walk away. Humans have short lives and shorter tempers.",
		"My life is short, and my patience is shorter. Go.",
		"We humans haven't the years to waste on fools. Off with you.",
	},
	["race.human.threat.w08.002"] = {
		"The orcs burned Stormwind to the ground, and we built it back. You think you frighten me?",
		"Our city has been ashes before. Whatever you are, you're a smaller fire than that.",
	},
	["race.human.victory.w08.001"] = {
		"Ha! Wait till they hear about that in Goldshire.",
		"That one's going in the Lion's Pride story pile.",
		"Somebody remind me to tell that one properly, with the boring parts left out.",
	},
	["race.human.victory.w08.002"] = {
		"Another fight behind me. A human life is a short row of them, and I mean to see the end of the row.",
		"Done. We only get so many years; I'd rather not spend the rest of mine in the ground.",
	},
	["race.human.victory.w08.003"] = {
		"straightens slowly, one hand pressed to the small of {g:his|her} back, as weary as any farmhand after the long field.",
		"lets out a breath and shakes the sting from {g:his|her} hands, plainly glad and plainly tired.",
	},
	["race.human.victory.w08.004"] = {
		"One more for the realm. Stormwind can sleep a little easier.",
		"That's the realm's road kept clear a while longer.",
	},
	["race.human.victory.w08.005"] = {
		"Won. If the clerks of Stormwind ever paid by the foe, I'd be rich and they'd be ruined.",
		"There. Someone ought to pay a bounty for that. Someone never does.",
	},
	["race.human.victory.w08.006"] = {
		"Right. Back to being a law-abiding citizen of the kingdom.",
		"And that's the end of that. Now, where was I?",
	},
	["race.human.victory.w08.007"] = {
		"Winning feels thinner since Lordaeron. A whole kingdom of people won fights like this, and the plague took them anyway.",
		"The north won a thousand small fights and lost the war. I'll take this one, and try not to read too much into it.",
	},
	["race.human.victory.w08.008"] = {
		"stands over the field a moment, the stubborn shape of a people that has been beaten before and never for good.",
		"holds still while the quiet comes back, upright the way humans stand after a near thing: a little shaky, entirely unbowed.",
	},
	["race.human.victory.w08.009"] = {
		"Not bad for a creature with a mere seventy years in it!",
		"Not bad, eh? And the elves think we're in too much of a hurry.",
	},
	["race.human.victory.w08.010"] = {
		"Thank the Light, or luck, or the drillmaster. One of them deserves it.",
		"Somebody up there was on my side. The Cathedral would say the Light; I'll just say thank you.",
	},
	["race.human.victory.w08.011"] = {
		"Next time, less charging, more thinking. Humans learn by doing things wrong first; it's tradition.",
		"That could have gone neater. Humans are a people of second tries; I'll get the next one right.",
	},
	["race.human.victory.w08.012"] = {
		"Down, and staying down! That's how it's done in the kingdom!",
		"Ha! Elwynn-bred and stubborn with it!",
	},
	["race.human.victory.w08.013"] = {
		"glances around for anyone else who might need a hand, a reflex as human as breathing.",
		"looks about to see whether anyone nearby was hurt, before giving a thought to {g:his|her} own scrapes.",
	},
	["race.human.victory.w08.014"] = {
		"Elwynn's woods are a long way off, but every fight like this keeps the road to them open.",
		"A little more of the world is quiet again. Stormwind's walls are only the start of what needs keeping.",
	},
	["race.human.victory.w08.015"] = {
		"All clear! Well, this bit's clear. The rest of the kingdom is somebody else's turn.",
		"That's this patch sorted. Somebody tell the rest of the realm I'm on my way.",
	},
	["race.human.victory.w08.016"] = {
		"My arms feel like I've been hauling stone for the walls of Stormwind. Worth it.",
		"Every muscle aches like after a week of haymaking. Small price.",
	},
	["race.human.victory.w08.017"] = {
		"Look at that. The regent couldn't have managed it better. Probably couldn't have managed it at all.",
		"Somebody tell the court. No, don't; they'd only find a way to tax it.",
	},
	["race.human.victory.w08.018"] = {
		"touches two fingers to {g:his|her} brow, the quick, half-thoughtless gesture of thanks common in the villages of Elwynn.",
		"lowers {g:his|her} head for a heartbeat, in the brief way humans give thanks after a near thing.",
	},
	["race.human.victory.w08.019"] = {
		"The ones who lost Stormwind to the orcs fought every bit as hard as this. Sometimes winning is only luck in a better coat.",
		"Better fighters than me fell at the gates of Stormwind, once. I won't pretend this was all skill.",
	},
	["race.human.victory.w08.020"] = {
		"That's how the kingdom keeps its roads open: one stubborn human after another.",
		"The realm stands on folk who refuse to fall over. This time I refused.",
	},
]==])

NS:RegisterContextTexts("race:human", "enUS", "base_spells", [==[
	["race.human.attack.001"] = {
		"For the realm, and every road it keeps!",
		"Here's a lesson they teach in Stormwind!",
		"Taste the stubbornness of humankind!",
	},
	["race.human.buff.001"] = {
		"There, {target}. A little help never shamed anyone.",
		"Go on, head up. We look after each other; it's the only way we've lasted.",
	},
	["race.human.heal.001"] = {
		"Easy, {target}. I've stitched worse at harvest time, and they all walked off on their own legs.",
		"There you go, mended. Don't make me do it twice.",
	},
	["race.human.heal.w06.001"] = {
		"Back home they say a wound you can laugh at is half healed already. Someone start laughing.",
		"Folk in Stormwind like to say pain is just the body sending a bill. Paid, then.",
	},
	["race.human.heal.w06.002"] = {
		"Bottled courage, the old soldiers call it. Mostly it tastes of tin.",
		"Stoppered, sealed, and priced like a week of bread. At least it works.",
	},
	["race.human.heal.w07.001"] = {
		"Farmers in Elwynn say you mend a fence the day it breaks, not the day the cows find the gap. Mended, then.",
		"Mend the fence before the herd finds the gap: every Elwynn farmhand knows that much. Done.",
	},
	["race.human.attack.w08.001"] = {
		"Compliments of Stormwind!",
		"With the realm's regards!",
		"Elwynn sends its best!",
	},
	["race.human.attack.w08.002"] = {
		"That's for Lordaeron!",
		"For the north, and everyone it lost!",
	},
	["race.human.attack.w08.003"] = {
		"No flourish. Humans haven't the years to waste on flourish.",
		"Plain and quick. Fancy is for those who live a thousand years.",
	},
	["race.human.attack.w08.004"] = {
		"presses the attack with the brisk economy of someone who has better places to be.",
		"goes at it without ceremony, all plain human hurry and stubborn aim.",
	},
	["race.human.attack.w08.005"] = {
		"For Westfall's empty farms!",
		"That one's for every barn burned in Redridge!",
	},
	["race.human.buff.w08.001"] = {
		"Ready, like a Goldshire militiaman buckling up at the first clang of the alarm bell.",
		"Set. The militia in Elwynn can be dressed and out the door before the alarm bell stops; I'm no slower.",
	},
	["race.human.buff.w08.002"] = {
		"Right. Set. Whatever's next on the road can come.",
		"That's me ready. The road can do its worst now.",
		"Prepared. Humans don't wait for trouble to knock.",
	},
	["race.human.buff.w08.003"] = {
		"settles {g:his|her} shoulders as if something has just fitted into place.",
		"draws a slow breath, and stands a little straighter, like someone who has checked every buckle twice.",
	},
	["race.human.buff.w08.004"] = {
		"The drill sergeants in Stormwind say a minute of preparing saves a healer an hour. The healers would agree.",
		"A little readiness now, fewer bandages later. Every sergeant in the kingdom says so, and for once they're right.",
	},
	["race.human.buff.w08.005"] = {
		"There, {target}. That'll see you a good way down the road.",
		"Go on, then. You're better set for the road than you were.",
	},
	["race.human.buff.w08.006"] = {
		"Every hand made a little stronger is one more chance someone gets home. That's how the Alliance was built.",
		"A little more strength for someone on our side. Kingdoms have been kept with less.",
	},
	["race.human.heal.w08.001"] = {
		"Back together, more or less. A human hasn't the years to spend nursing a wound, so it'll have to mend on the move.",
		"Closed enough. No time to lie about; we only get the one short run, and I'm using mine.",
	},
	["race.human.heal.w08.002"] = {
		"Good enough. The Goldshire militia would call that fit for duty.",
		"There. Any sergeant in Elwynn would pass me fit to march.",
	},
	["race.human.heal.w08.003"] = {
		"tests the mended hurt with a cautious flex, like a farmer trying a repaired plow handle.",
		"flexes carefully where the wound was, frowning at it the way a carter frowns at a newly fixed wheel.",
	},
	["race.human.heal.w08.004"] = {
		"Short lives mend quickly or not at all. This one's mending.",
		"Humans heal fast because we have to. Nobody gave us the time to do it slowly.",
	},
	["race.human.heal.w08.005"] = {
		"Better. Don't tell the Cathedral healers I saw to it myself; they'll want their fee anyway.",
		"Patched up, and not a copper to the Cathedral. Don't spread it around.",
	},
	["race.human.heal.w08.006"] = {
		"Westfall farmers work through worse than this at harvest. Up, then.",
		"In Westfall they'd tie a rag round worse and go back to the threshing. Up.",
	},
	["race.human.heal.w08.007"] = {
		"A scrape like this in Elwynn would earn a warm cup by the hearth and a lecture. I'd settle for just the cup.",
		"Back home a hurt like this gets you a stool by the fire and a scolding. I'd take the stool and skip the scolding.",
	},
	["race.human.heal.w08.008"] = {
		"Closed. Back to it before trouble notices I stopped.",
		"That'll hold. No sense giving the world time to catch up.",
	},
	["race.human.heal.w08.009"] = {
		"Lesson noted. The scar will remind me if I forget.",
		"Humans learn by bruises. This one's written down now, in the skin.",
	},
	["race.human.heal.w08.010"] = {
		"breathes out slowly as the pain loosens its grip, shoulders coming down from around {g:his|her} ears.",
		"lets the hurt ebb with a long, careful breath, and some of the stiffness leaves {g:his|her} face.",
	},
	["race.human.heal.w08.011"] = {
		"The elves would let this heal over a century. I'd like it done by supper.",
		"A dwarf would call this a scratch, an elf would call it a lesson. I call it sorted, and quickly.",
	},
	["race.human.heal.w08.012"] = {
		"The soldiers who came back from the north say the ones who mended fastest lived longest. I believe them.",
		"Veterans of Lordaeron's last days say you heal on your feet or you don't heal. On my feet, then.",
	},
	["race.human.heal.w08.013"] = {
		"Every Elwynn cottage keeps clean linen in a chest for days like this. I keep mine in the pack.",
		"Tight turns, a firm knot. Half the grandmothers in Elwynn could do it better, and they'd tell me so.",
	},
	["race.human.heal.w08.014"] = {
		"Tastes like a Stormwind alchemist's idea of a joke. Works, though.",
		"Mage Quarter brewing: smells of cabbage, works like a charm.",
	},
	["race.human.heal.w08.015"] = {
		"Good Stormwind folk cross the street to avoid the people who make these stones. And here I am, grateful for one.",
		"The Cathedral frowns on whatever goes into a stone like this. My wound doesn't seem to mind.",
	},
	["race.human.heal.w08.016"] = {
		"Hold still, {target}. The Light keeps no one waiting long, and I won't either.",
		"Easy now. Let the Light do its work; it's in no hurry, and neither am I.",
	},
	["race.human.heal.w08.017"] = {
		"In Lordaeron they ran out of healers before they ran out of wounded. Not this time.",
		"The north lost its healers first, and then everyone else. I won't let it start here.",
	},
	["race.human.heal.w08.018"] = {
		"lays a palm flat over the hurt, steady as an Elwynn farmer gentling a frightened calf.",
		"keeps a calm hand on the wounded one, the way country folk calm a horse caught in wire.",
	},
	["race.human.heal.w08.019"] = {
		"Up you get, {target}. The realm can't spare you, and I can't carry you.",
		"On your feet. Nobody's carrying anybody back to Stormwind today.",
	},
	["race.human.heal.w08.020"] = {
		"Whoever they are, wherever they come from, they're one of ours. That's the Alliance, in one small act.",
		"Human, dwarf, gnome, elf: the wound looks the same on all of them, and so does the mending.",
	},
	["race.human.heal.w08.021"] = {
		"By the Light, {target}, be whole.",
		"Light, mend what was broken here.",
		"Be whole again, by the grace of the Light.",
	},
	["race.human.heal.w08.022"] = {
		"You're bleeding on my boots, {target}. Hold still and let me put a stop to it.",
		"Stop dripping on me and keep still. There. Better for both of us.",
	},
	["race.human.heal.w08.023"] = {
		"Everyone gets one short life. I'm not letting {target} spend the rest of it here.",
		"One life each, and short ones at that. This one isn't ending on my watch.",
	},
	["race.human.heal.w08.024"] = {
		"There, {target}. Now you owe me an ale, and I'll collect.",
		"Mended. The price is one ale at the next inn, and I never forget a debt.",
	},
	["race.human.heal.w08.025"] = {
		"bows {g:his|her} head over the wounded one, and a warm glow, like the windows of the Cathedral, settles on the hurt.",
		"murmurs a few words in the old manner of Northshire, and the hurt beneath {g:his|her} hands begins to close.",
	},
	["race.human.heal.w08.026"] = {
		"Back in, {target}! Stormwind teaches nobody to sit down halfway!",
		"Up and at them! Nobody quits halfway, not while I'm here!",
	},
	["race.human.heal.w08.027"] = {
		"Hold it together long enough and the body remembers how. Every novice at Northshire learns that first.",
		"Close the worst first, then the rest. The healers of the Cathedral teach it that way, and they've had practice.",
	},
	["race.human.rezother.w08.001"] = {
		"Back on your feet. Life's too short to spend it lying there.",
		"Up you come. A life is short enough without wasting any of it dead.",
	},
	["race.human.rezother.w08.002"] = {
		"The bells of Stormwind ring for the dead. Not for this one. Not yet.",
		"No bell tolls for this one. I won't have it.",
		"Somewhere a bell would have rung. It can stay silent; we're not finished.",
	},
	["race.human.rezother.w08.003"] = {
		"kneels and works without hurry, as Elwynn folk tend a newborn lamb that will not stir, until breath comes again.",
		"stays bent over the fallen with a farmer's stubborn patience, waiting for the first breath like the first green of spring.",
	},
	["race.human.travel.w08.001"] = {
		"The stone warms in my hand and the inn starts to pull. Humans always knew the way to the nearest tavern; now we've made a charm of it.",
		"Every human carries a little piece of some inn in a pocket. Mine is calling me toward a bed and a bowl of something hot.",
		"Hearthstone in hand. An innkeeper is about to see a familiar face and reach for the ledger.",
	},
	["race.human.buff.w38.top.001"] = {
		"Ready, or as near to it as anyone in my family ever got.",
		"That's the sensible part done. Now for the rest of the plan, which I'm still working on.",
	},
]==])

NS:RegisterContextTexts("race:human", "enUS", "base_life", [==[
	["death.human.01"] = {
		"I wanted to see Elwynn again... in summer...",
		"The mill by the river... I wonder if it still turns...",
	},
	["race.human.levelup.w08.001"] = {
		"Stronger. Humans don't get centuries to grow into themselves; we have to do it at a run.",
		"A step further. Elves grow over ages; a human has to grow up between one fight and the next.",
	},
	["race.human.levelup.w08.002"] = {
		"Another notch! A human life is short; might as well make it a full one.",
		"Better than I was! Not bad for a creature with seventy years, give or take.",
	},
]==])

NS:RegisterContextTexts("race:human", "enUS", "base_exploration", [==[
	["muse.human.01"] = {
		"We always rebuild. Walls, homes, kingdoms. Sooner or later we'll learn not to tear them down.",
		"Every village has its bell tower and its old woman who knows everyone's business. I miss them both.",
	},
	["race.human.muse.001"] = {
		"King Varian set out for a meeting of peace and vanished on the way. Every rumor about him is a little worse than the last.",
		"A kingdom with an empty throne and a young prince waiting beside it. I wonder whether Anduin sleeps well.",
		"The king is alive somewhere, or he isn't. Either way, Stormwind has learned to hold its breath.",
	},
	["race.human.muse.002"] = {
		"Wheat in the wind, a cart on the road, a dog barking at nothing. That's the whole of a good life, and it's rarer than gold.",
		"I never thought I'd miss the smell of a hayloft. Then again, I never thought I'd end up this far from one.",
		"Somebody is always plowing in Elwynn. It's a comfort, knowing the furrows keep coming whether I'm there or not.",
	},
	["race.human.muse.003"] = {
		"Lordaeron was the brightest of the human kingdoms. Now its fields grow nothing but the restless dead.",
		"The old soldiers speak of Lordaeron's capital as a city of white stone and bells. I will never see it as they did.",
		"The north fell to the plague faster than anyone believed a kingdom could fall. People still lower their voices when they say 'Lordaeron'.",
	},
	["race.human.muse.004"] = {
		"Stormwind's walls were raised by honest masons who never got paid. Now look at Westfall. Pay your builders: that's all my politics.",
		"They rebuilt Stormwind in white stone and forgot the bill. The Defias remember it for them.",
		"A city of fine walls and unpaid wages. You'd think the nobles had never heard of interest.",
	},
	["race.human.muse.005"] = {
		"The Light was in every village I knew: a chapel, a candle in a window, an old priest's tired voice. Whatever I believe now, I carry that much.",
		"Some days I'm not sure what I believe. Then I think of the hush inside Northshire Abbey, and something in me stands up straighter.",
		"Humans light candles against everything: grief, cold, fear, the dark. It's not much. It has never been nothing.",
	},
	["race.human.muse.006"] = {
		"glances at the horizon the way farmers do, reading the sky for tomorrow's work.",
		"squints at the clouds out of an old habit of Elwynn: will it hold, or won't it?",
		"rubs the back of {g:his|her} neck and stares into the distance, like someone working out how many furrows are left before supper.",
	},
	["race.human.muse.007"] = {
		"Elves have centuries, dwarves have their mountain. We humans get about sixty good years, so we tend to hurry.",
		"Short lives, big plans. That's humans for you.",
		"We don't get much time, so we build things that outlast us. Walls, roads, stories for the children.",
	},
	["race.human.muse.008"] = {
		"Bolvar Fordragon holds the realm together with both hands and no crown. I don't envy him a single hour of it.",
		"A regent does a king's work with none of a king's thanks. Lord Fordragon looks more tired every year.",
		"Stormwind is ruled by borrowed authority and a great deal of hope. So far, it's holding.",
	},
	["race.human.muse.009"] = {
		"Our elders remember the Horde burning Stormwind the first time. I only know the stories, but the stories are enough to keep me watchful.",
		"Twice the orcs came, and twice we rebuilt. People still argue about what that ought to teach us.",
		"Some call the internment camps a mercy, some call them a mistake. Everyone agrees they settled nothing.",
	},
	["race.human.muse.010"] = {
		"What I'd give for a bowl of stew at the Lion's Pride and a long evening of bad gossip.",
		"Everything I know about people, I learned in the common room of a village inn.",
		"Some Goldshire innkeeper is telling the same old joke right now. I'd laugh at it, too.",
	},
	["race.human.subzone_enter.001"] = {
		"{subzone}. Somebody lived here once, or someday will. Humans leave a mark wherever they stop long enough.",
		"{subzone}. I wonder who named it, and whether they'd still know the place.",
		"{subzone}. In Stormwind there's a map with this name on it, and a clerk who's never seen the place.",
	},
	["race.human.landmark.w02.01"] = {
		"{landmark}. Somebody named this place and meant it to last. Humans do that wherever they stop; it's half our history.",
		"{landmark}. I try to picture who walked here first, and who gave it the name. A habit of my people: wanting to know whose a place is.",
	},
	["race.human.subzone_enter.w02.01"] = {
		"slows on entering {subzone}, looking about for a signpost, a farmhouse, anything that says people mean to stay here.",
		"steps into {subzone} and squares {g:his|her} shoulders, the way a traveler does before knocking on a stranger's door.",
	},
	["race.human.landmark.w08.001"] = {
		"{landmark}. First question, as always: who looks after it? A place with a name is a place somebody answers for.",
		"{landmark}. I catch myself checking the state of things: fences, paths, walls. Humans judge a place by how well it's kept.",
		"{landmark}. Whoever answers for this place, I'd like to meet them. People who keep such places usually know everything worth knowing about the road.",
	},
	["race.human.landmark.w08.002"] = {
		"stops at {landmark} and takes it in with a human's practical eye: who built it, what it cost, and who is paying now.",
		"looks {landmark} over the way a human sizes up a neighbor's barn: with interest, a little envy and a quick estimate of the cost.",
		"gives {landmark} a long look, as if adding up the work and the coin it took to make it, and the hands.",
	},
	["race.human.muse.w08.001"] = {
		"Lady Katrana Prestor has the ear of every noble at court, and nobody can quite say where her family's lands are. In Stormwind that counts as a small mystery and a large career.",
		"At court they say Lady Prestor is wise beyond her years. I've never trusted anyone the whole court agrees about.",
		"The regent rules, Lady Prestor advises, and the nobles nod along. A farmer would want to know who's really holding the plow.",
	},
	["race.human.muse.w08.002"] = {
		"Stromgarde still holds out in the Arathi Highlands, with ogres and brigands camped in its own streets. Humans don't know when to give up on a city, and I'm glad of it.",
		"Half of Stromgarde is rubble and the other half is held by soldiers who refuse to call it lost. That's a very human kind of arithmetic.",
		"Stromgarde's soldiers still walk walls with more holes than stones. Call it folly if you like; I call it keeping a promise to the dead.",
	},
	["race.human.muse.w08.003"] = {
		"Lady Proudmoore led her people across the whole sea and built Theramore in a marsh. Humans will plant a flag anywhere a boat can land.",
		"Theramore: a human city on the far side of the ocean, in a swamp, next door to the Horde. Somehow it works. Jaina Proudmoore must be very stubborn or very wise.",
		"When the north fell, some ran south and some ran east. Jaina Proudmoore went west, across an ocean, and took a city's worth of people with her.",
	},
	["race.human.muse.w08.004"] = {
		"Gilneas raised its great wall and shut the gate on the rest of us. Whatever is happening behind it, they decided long ago it was none of our business.",
		"Past Silverpine there's a whole human kingdom closed behind a wall, and not a word out of it in years. I can't decide whether that's wisdom or fear.",
		"Gilneas wanted no part of our wars or our refugees, so it built a wall. Humans can be generous to strangers or shut tight against them; Gilneas chose the second.",
	},
	["race.human.muse.w08.005"] = {
		"Westfall fed Stormwind once: wheat to the horizon, barns full by autumn. Now the fields belong to brigands, and the harvest golems work for them.",
		"A field left unplowed for one season is a pity. Westfall has been left for years, and you can watch the weeds winning from the road.",
		"The windmills of Westfall still turn, with nobody grinding anything. No farmer can look at that without wincing.",
	},
	["race.human.muse.w08.006"] = {
		"In Westfall the farmers formed their own militia when the crown didn't come. Pitchforks and old swords against the Defias. I'd stand with them sooner than with half the nobles.",
		"The People's Militia is a farmer's answer to a kingdom that stopped listening: if nobody guards the fields, we guard them ourselves.",
		"The Militia gathers at Sentinel Hill with whatever weapons it could scrape together. The most honest army in the kingdom.",
	},
	["race.human.muse.w08.007"] = {
		"In Redridge they fish the lake with one eye on the water and one on the hills. Orcs come down from the mountains every few seasons, and Lakeshire mends its roofs and waits.",
		"Lakeshire is a pretty town with a lake, a bridge and a great deal of trouble in the hills behind it. Most human towns are like that, if you look closely.",
		"Redridge has red stone, a clear lake and gnolls in the hills. A human would settle there anyway; we always do.",
	},
	["race.human.muse.w08.008"] = {
		"Duskwood was called Brightwood once, people say. Then something darkened it, and now Darkshire keeps a watch of farmers with lanterns and old swords.",
		"In Darkshire they lock their doors early and keep the lanterns lit, and nobody calls it superstition. Not out loud.",
		"A human forest gone dark: that's Duskwood. We don't have many places like it, and we don't talk about the ones we have.",
	},
	["race.human.muse.w08.009"] = {
		"Stormwind's canals carry everything: barges, fishing lines, gossip, and whatever somebody dropped off a bridge last week.",
		"Children fish off the canal walls in Stormwind with bent pins and enormous patience. It's the most hopeful sight in the city.",
		"A city of canals is a city of bridges, and every bridge in Stormwind has somebody leaning on it, watching the water and putting off work.",
	},
	["race.human.muse.w08.010"] = {
		"In the Trade District a smile costs nothing and everything else costs double. I love the place.",
		"Haggling is a human art. Dwarves bargain like they're mining, gnomes like they're calculating. We bargain like it's a play and everyone has a part.",
		"A Stormwind merchant can tell what you'll pay before you've finished saying hello. I admire it, from a distance, with my purse shut.",
	},
	["race.human.muse.w08.011"] = {
		"The cathedral bells of Stormwind ring the hours for half the city. Away from them I keep time by hunger instead.",
		"Every human town measures out its day with a bell. Far from one, my stomach does the job, and it's less punctual.",
	},
	["race.human.muse.w08.012"] = {
		"In Elwynn they plant pear trees that won't bear for ten years. A short-lived people planting for strangers: I think that's the best thing about us.",
		"Humans plant trees whose shade they'll never sit in. Elves would call it foolish. Elves have the time to wait for their own.",
		"Every orchard in Elwynn is a letter to people not yet born. Humans write a lot of those.",
	},
	["race.human.muse.w08.013"] = {
		"Every shopkeeper in Stormwind hands you your change with a 'Light be with you', whether or not they've set foot in the Cathedral this year. It's less a prayer than a habit, and habits hold a people together.",
		"'Light keep you.' Bakers say it, guards say it, cutpurses say it. Among humans the Light is a word for goodbye as much as for anything holy.",
		"Even the ones who never pray say 'Light keep you' at a parting. It costs nothing, and it's warmer than a plain farewell.",
	},
	["race.human.muse.w08.014"] = {
		"Not every human kneels when the bells call. Plenty of us keep our heads down, pay what's owed and trust our own two hands.",
		"The priests promise the Light will provide. As far as I can tell, the Light provides best to people who also carry a purse.",
		"Some humans find the Light in the Cathedral, some in a bottle, some nowhere at all. Stormwind makes room for all three, more or less.",
	},
	["race.human.muse.w08.015"] = {
		"The night elves joined the Alliance only lately, and they look at us the way we look at a candle: pretty, brief, a little alarming to leave unattended.",
		"The night elves remember things that happened before there was a single human city. It's hard to win an argument with someone who was there.",
		"To a night elf, a human friendship must be like a summer: lovely, and over before they've unpacked.",
	},
	["race.human.muse.w08.016"] = {
		"Gnomes built a cart that runs under the sea from Stormwind to Ironforge. I ride it and think very hard about anything but the water overhead.",
		"The Deeprun Tram is a marvel, everyone says so. Marvels are best enjoyed by people who don't know how deep they go.",
		"Fish swim somewhere above the tram tunnel. I prefer not to know exactly how far above.",
	},
	["race.human.muse.w08.017"] = {
		"Ironforge is warm, loud and smells of coal. Every human who visits leaves with a cough and a few dwarven friends, and only the cough goes away.",
		"A dwarf will drink to your health, then to his own, then to the health of the barrel. Humans just aren't built for that kind of loyalty.",
		"Humans and dwarves have bled side by side in more than one war. It's why a dwarf will still pour for a human stranger.",
	},
	["race.human.muse.w08.018"] = {
		"The veterans still raise a cup to Anduin Lothar, the Lion of Azeroth. When the city burned he led what was left of Stormwind north, and never got to lead it home.",
		"Old soldiers speak Lothar's name the way priests speak a blessing. A man who saved a kingdom by leaving it.",
	},
	["race.human.muse.w08.019"] = {
		"In the north the plague came in the grain. That's the part a farming people can't get past: the bread itself turned on them.",
		"They say Stratholme's grain carried the plague, sack by sack, into every kitchen. I can't look at a loaf the same way since I heard it.",
		"Bread is sacred to a human in the plainest way: you don't waste it, you share it. In Lordaeron the plague made it a weapon, and that wound hasn't closed.",
	},
	["race.human.muse.w08.020"] = {
		"The Scarlet Crusade are humans too: grief with a banner and nobody left to stop it. That's what frightens me about them.",
		"Hearthglen, Tyr's Hand, the monastery: all held by people who lost everything to the plague and decided to burn the rest. I understand them a little, and that's the worst part.",
		"Every human who lost someone to the plague has felt the Scarlet temptation for a moment: burn it all, trust no one. Most of us put it down again.",
	},
	["race.human.muse.w08.021"] = {
		"Most of the Forsaken were Lordaeron's own people once: bakers, guards, farmers. I can't decide whether to pity them or fear them, so I do a little of both.",
		"In Undercity walks someone who once kept a shop in Lordaeron, and maybe sold bread to people whose grandchildren live in Stormwind now.",
	},
	["race.human.muse.w08.022"] = {
		"Give me bread, a wedge of cheese and a mug of something cheap, and I'll follow you into any dungeon you like. Humans are easy to provision.",
		"Elves eat leaves, dwarves eat biscuits hard as rock, and humans eat whatever's in the pot and ask for seconds. We're simple, and it's served us well.",
		"A human can march all day on a heel of bread and the promise of a hot supper. Mostly on the promise.",
	},
	["race.human.muse.w08.023"] = {
		"Westfall stew: whatever the field gave, whatever the pot holds, and a long slow simmer. Every human kitchen has a version, and every cook swears theirs is right.",
		"Ask ten human cooks how to make a proper stew and you'll get eleven answers and one fistfight.",
	},
	["race.human.muse.w08.024"] = {
		"Stormwind built a prison and the prisoners took it over. I'd bet a clerk is still filing the report.",
		"The Stockade is so full of rioting prisoners that the guards ask passing adventurers to go in and tidy up. That's Stormwind: even the jail is short-staffed.",
		"The Stockade: Stormwind's proof that you can lock trouble up, but you can't lock it up quietly.",
	},
	["race.human.muse.w08.025"] = {
		"Stormwind's orphanage is never short of children. Two wars and a plague will do that to a kingdom, and the matron never seems to sleep.",
		"Every war leaves its bill, and in Stormwind a good part of it is paid by the children in the orphanage. A coin left there isn't enough. It isn't nothing, either.",
	},
	["race.human.muse.w08.026"] = {
		"Humans aren't the strongest people in the Alliance, or the oldest, or the cleverest. We're the ones who keep turning up anyway.",
		"Ask what humans are good at and you'll get a shrug. Then look around: we built half the roads you walked to get here.",
	},
	["race.human.muse.w08.027"] = {
		"Stormwind's historians say every human kingdom began as one: Arathor, raised by Thoradin to hold back the trolls. We've been splitting the inheritance ever since.",
		"There was a single human empire once, Arathor, and seven kingdoms grew out of it like branches from one trunk. Some branches are dead now. The trunk lies somewhere under the Arathi grass.",
	},
	["race.human.muse.w08.028"] = {
		"The high elves taught a hundred humans to work magic, back when the trolls threatened them both. Every mage in Stormwind descends, in a way, from that one bargain.",
		"Our first spellcasters learned at elven hands, in a war against the trolls. Humans took to it quickly, the stories say. Too quickly, some elves still think.",
	},
	["race.human.muse.w08.029"] = {
		"Dalaran has opened its violet dome in the hills of Alterac, and there was a city under it after all, half mended. Everyone I know says nothing and still walks around it.",
		"For years Dalaran looked like a soap bubble the size of a city. Now it's open. Whether the dome kept danger out or in, nobody I trust will say.",
	},
	["race.human.muse.w08.030"] = {
		"In Kul Tiras they think anyone who can't swim is half-dead. They may be right; it's a big world and most of it is wet.",
		"The sailors at Menethil Harbor drink as if the sea meant to steal their thirst next.",
		"Kul Tiran sailors walk the docks of Menethil as if the land were rocking under them, and complain that it isn't.",
	},
	["race.human.muse.w08.031"] = {
		"Southshore and Tarren Mill sit a few hills apart: one human village alive, one human village dead and wearing Forsaken colors. The road between them has seen more blood than any road should.",
		"In Hillsbrad the living and the dead claim the same farms. The apples don't care who picks them.",
	},
	["race.human.muse.w08.032"] = {
		"Every child in Elwynn grows up hearing about the kobolds in the mines. They steal candles. Nobody knows why, and nobody's brave enough to ask.",
		"Kobolds: small, smelly and deadly serious about candles. Elwynn's oldest nuisance, and somehow still a mystery.",
	},
	["race.human.muse.w08.033"] = {
		"Humans gray fast. A few hard years on the road and the mirror starts telling the truth. I've decided not to argue with it.",
		"By the time an elf has learned a person's name, that person has gone gray. We're a hurried people, and it shows on our faces first.",
		"Night elves don't wrinkle, and dwarves just grow more beard. Humans get lines on the face, one for every bad winter.",
	},
	["race.human.muse.w08.034"] = {
		"Humans bury their dead close, behind the chapel, under a stone with a name. We want to be able to visit. In Duskwood, at Raven Hill, the dead have started visiting back.",
		"We lay our dead in rows near the chapel so the living can find them. It's a gentle custom. Duskwood has made it a good deal less gentle.",
	},
	["race.human.muse.w08.035"] = {
		"The Light asks very little: kindness, courage, a hand where one is needed. Humans keep falling short of it and keep coming back to try. That's faith enough for me.",
		"I don't know whether the Light listens. I know what people do when they believe it does: they open doors, share bread, stand watch for strangers.",
	},
	["race.human.muse.w08.036"] = {
		"counts the coins in {g:his|her} purse twice, with the care of a people who have always paid for their own bread.",
		"weighs {g:his|her} purse in one hand and frowns, working through a small human sum of meals, repairs and whatever is left.",
		"tallies something on {g:his|her} fingers, lips moving: debts, distances, days. Humans are always counting.",
	},
	["race.human.muse.w08.037"] = {
		"hums a few bars of some tavern tune under {g:his|her} breath, then stops, a little embarrassed, and looks around to see who heard.",
		"whistles the opening of a song every village common room seems to know, and loses the tune halfway through.",
	},
	["race.human.muse.w08.038"] = {
		"brushes the dust off {g:his|her} sleeves and straightens {g:his|her} collar, as if someone important might come around the next corner.",
		"tugs {g:his|her} clothes straight, out of that very human habit of looking presentable for nobody in particular.",
	},
	["race.human.muse.w08.039"] = {
		"squares {g:his|her} shoulders and sets off at the brisk step of someone whose people never have enough time.",
		"quickens {g:his|her} pace without meaning to, the hurry of a short-lived people settling into {g:his|her} legs.",
	},
	["race.human.muse.w08.040"] = {
		"leans back and watches the world go by, like an old villager on the bench outside the tavern with nothing pressing to do.",
		"lets the noise of the world wash past for a moment, with the patience of someone sitting on a village doorstep after the harvest.",
	},
	["race.human.muse.w08.041"] = {
		"stops to tighten a strap and check every buckle twice, with the thoroughness of a people who learned the hard way that small things fail first.",
		"goes over buckles and laces one by one, a soldier's habit that half of humankind seems to share.",
	},
	["race.human.muse.w08.042"] = {
		"looks back the way {g:he|she} came, then ahead, and gives the small sigh of someone with too many errands and one short life.",
		"rubs {g:his|her} eyes and mutters the list of things still to do, the oldest human prayer there is.",
	},
	["race.human.muse.w08.043"] = {
		"A human trusts a horse before a gryphon, and a gryphon before a gnome's machine. Call it the wisdom of the stable.",
		"Give a human a horse and a road, and we'll be in the next kingdom by spring. Give us a mechanostrider and we'll be asking for the horse back.",
	},
	["race.human.muse.w08.044"] = {
		"Humans write everything down: debts, treaties, recipes, grudges. We don't live long enough to remember, so we let the ink do it for us.",
		"Stormwind runs on paper. In the Keep there's a ledger for every sack of grain since the city was rebuilt.",
	},
	["race.human.muse.w08.045"] = {
		"A human village will throw a feast for anything: a harvest, a wedding, a calf born with two colors. We know how quickly the good days go.",
		"Humans don't wait for a reason to celebrate. A full barn, a mended roof, a neighbor's child walking: out come the benches and the cheap wine.",
		"We know how few good days a life holds, so we don't let one pass without a dance.",
	},
	["race.human.muse.w08.046"] = {
		"In a human town news runs faster than any courier, and arrives improved.",
		"Tell one human a secret and by supper the whole street will have a better version of it.",
		"In a human village every stranger arrives twice: once on foot, and once, earlier, in the gossip.",
	},
	["race.human.muse.w08.047"] = {
		"The Alliance was a human idea first: Terenas calling the kingdoms together against the Horde. Lordaeron is gone now, and the idea is still standing.",
		"Kings called it, dwarves and elves answered, and the Alliance held. Every time it frays, someone remembers what it cost to sew it together.",
	},
	["race.human.muse.w08.048"] = {
		"We lost one kingdom to the dead and misplaced a king, and come spring there are still seeds going into the ground. Call it stubbornness; I call it human.",
		"Hope is a farmer's habit more than a virtue. You plant, you wait, you plant again after the hail.",
		"Humans have had every reason to give up on tomorrow. We keep setting the table for it anyway.",
	},
	["race.human.muse.w08.049"] = {
		"Ask a Stormwind guard the way and you'll get a salute, a smile and directions to somewhere nearby.",
		"The city watch of Stormwind would die for you without a second thought. Giving clear directions is another matter.",
		"Stormwind's guards are polite, well armed and always slightly tired. Like the kingdom, really.",
	},
	["race.human.muse.w08.050"] = {
		"An elf can afford to wait a century for the right moment. I'd rather make a wrong move today than a perfect one when I'm in the ground.",
		"Patience is a fine thing for those who live a thousand years. The rest of us have to be brave on a schedule.",
		"A human life is too short for long grudges and long sulks. Mostly.",
	},
	["race.human.muse.w08.051"] = {
		"In Stormwind a noble's son and a mason's daughter can end up in the same regiment. The regiment doesn't care; the nobility does.",
		"Titles mean a great deal in the Keep and nothing at all in a ditch with a gnoll coming. I find that comforting.",
	},
	["race.human.muse.w08.052"] = {
		"Every human road seems to run through a Goldshire: an inn, a forge, a well, and people arguing over the price of everything.",
		"Humans can't see a crossroads without putting an inn on it and a smithy beside it. Give us a century and every crossroads in Azeroth will have its Goldshire.",
	},
	["race.human.muse.w08.053"] = {
		"It was one of our own, Medivh, who opened the way for the orcs. Every human with a little power ought to remember it.",
		"The Guardian of Tirisfal was one of us, and he let the Horde into this world. Humans reach for power faster than any other people, and sometimes we grab the wrong end.",
	},
	["race.human.muse.w08.054"] = {
		"Human children play at soldiers and knights before they can spell either word.",
		"In every human village there's a child with a stick sword defending a woodpile from imaginary orcs.",
		"A farm child is knighting a goat with a broom handle right now, I'd wager. Humans start their ambitions early.",
	},
	["race.human.muse.w08.055"] = {
		"Orcs in camps, orcs in armies, and now orcs with a nation of their own across the sea. Humans have needed a new opinion of them every ten years.",
		"Thrall's Horde holds a land of its own across the sea now. Stormwind hasn't decided whether that's a peace or a pause, and neither have I.",
	},
	["race.human.muse.w08.056"] = {
		"The gnomes lost Gnomeregan and moved in with the dwarves without a word of complaint. Humans would have written a hundred letters to the king.",
		"The gnomes lost a whole city and still tinker away cheerfully in Ironforge. Humans in their place would still be holding an inquiry.",
	},
	["race.human.muse.w08.057"] = {
		"Elwynn's oaks and birches are kind trees: tall enough to shade a road, not so thick that you lose it.",
		"Most forests in this world want something from you. Elwynn only wants you to keep to the path and wave at the woodcutters.",
		"Elwynn has wolves, kobolds and the odd bandit, and it's still the gentlest forest I know of. That says something about the rest of the world.",
	},
	["race.human.muse.w08.058"] = {
		"Humans were never the strongest one by one. Shoulder to shoulder, a shield on every arm, we've held back worse than anything this road can send.",
		"Alone, a human is a small thing with a short life. In a line of others, holding, a human is a wall.",
	},
	["race.human.muse.w08.059"] = {
		"A human tavern is a parliament with ale: every table has a plan for the kingdom, and no two of them agree.",
		"Put three humans at a tavern table and you'll have four political parties by the second round.",
	},
	["race.human.muse.w08.060"] = {
		"Stormwind is home: white stone, blue roofs, the smell of bread and canal water. Wherever I am, that's what the word means.",
		"When I say home, I mean blue roofs over white walls and a crowd that never quite goes quiet. Stormwind, for all its faults.",
		"Stormwind: the gate, the bridge with its great stone guardians, and then the noise of a crowd that never ends. Home, in other words.",
	},
	["race.human.muse.w08.061"] = {
		"All through the north there are human ruins: a chapel, a farmhouse, a wall around nothing. We built a great deal for people who no longer exist.",
		"Half the ruins in the Eastern Kingdoms were human once. We build fast, and the world takes us apart just as fast.",
		"Humans build in a hurry and the world unbuilds us at leisure. Between the two, there's always a mason with work.",
	},
	["race.human.muse.w08.062"] = {
		"Humans live by the seasons: sow, mend, reap, wait. Even far from any field, part of me knows the month by what the farmers would be doing.",
		"On the road I still count the year in farm work: now they'd be sowing, now mending fences, now praying the harvest holds.",
	},
	["race.human.muse.w08.063"] = {
		"Every human is one good deed away from a title, or thinks so. It's what gets half of us out of bed.",
		"A farmer's child can become a knight in Stormwind, given courage, luck and great patience with paperwork.",
	},
	["race.human.muse.w08.064"] = {
		"Somewhere in the ruins of Lordaeron's capital is the throne room where King Terenas died at his own son's hand. Humans don't tell that story to children.",
		"A prince came home victorious, the city threw flowers, and he killed his father in the throne room. Every human knows how Lordaeron ended, and nobody likes to say the prince's name.",
	},
	["race.human.muse.w08.065"] = {
		"Uther died defending what was left of Lordaeron from its own prince. Every human knows the story, and nobody tells it the same way twice.",
		"The Silver Hand was born in Lordaeron, the pride of the human kingdoms. Its knights are scattered now, and they carry the order with them like a coal in a pot.",
	},
	["race.human.muse.w08.066"] = {
		"Every fisherman between Westfall and Elwynn has a murloc story, and every one of them ends with a lost net.",
		"Murlocs: the only creatures in Azeroth that can make a human fisherman swear in three dialects.",
		"A murloc's cry carries a long way over water. Ask anyone from Westfall: they'll do the noise for you, badly.",
	},
	["race.human.muse.w08.067"] = {
		"Humans don't do well alone. Even on the road I catch myself talking to the sky, the path, the nearest tree.",
		"We're a crowding people: we like a neighbor's smoke on the horizon. Too long without one and I start narrating my own day under my breath.",
	},
	["race.human.muse.w08.068"] = {
		"Menethil Harbor is where humans go when they want to leave the continent: a dock, a tavern and a keep with its feet in the swamp.",
		"Every ship west leaves from Menethil, a damp little port where the boards smell of tar and every sailor has an opinion about the tide.",
	},
	["race.human.muse.w08.069"] = {
		"Stormwind keeps a cellar full of spies, SI:7, and pretends it doesn't. Every kingdom has its knives; ours just has better manners about them.",
		"For every paladin in Stormwind's parades there's someone in a dark coat in Old Town keeping the parade safe. Humans like their heroes bright and their protectors quiet.",
	},
	["race.human.muse.w08.070"] = {
		"Under the Slaughtered Lamb, in the Mage Quarter, people study things the Cathedral would rather not hear about. Stormwind keeps both doors open and watches them carefully.",
		"A cathedral at one end of the city and a cellar full of summoning circles at the other. Humans have always wanted every kind of power within walking distance.",
	},
	["race.human.muse.w08.071"] = {
		"Copper for bread, silver for a bed, gold for a sword worth having. A human learns the whole economy before learning to read.",
		"Every human carries a rough price list in their head: bread, boots, a room, a healer. It changes in every town, and it's always a little too high.",
	},
	["race.human.muse.w08.072"] = {
		"First the orcs, then the orcs again, then the plague and the dead. Three wars in one lifetime have taught humans to keep the walls patched and a bag by the door.",
		"Ask any human town where its children would run if the bells rang the alarm. They'll know. Three wars have taught us that much.",
	},
	["race.human.muse.w08.073"] = {
		"A road is a promise between two towns. Humans make a great many promises.",
		"Wherever humans settle, a road follows within the year: first a footpath, then a cart track, then somebody charging a toll.",
		"Humans measure distance in inns more than in miles: how many nights between here and there, and how good the stew is at each.",
	},
	["race.human.muse.w08.074"] = {
		"Humans dream small: a roof, a field, a name that outlasts them by a generation or two. It isn't much to ask. The world keeps refusing it anyway.",
		"A roof that doesn't leak, a field that pays, children who outlive the wars. That's the whole of the human dream, and we keep having to fight for it.",
	},
	["race.human.muse.w08.075"] = {
		"If the Light wanted humans patient, it should have given us longer lives.",
		"Short lives make for quick tempers and quick forgiveness. I'll take the bargain.",
	},
	["race.human.muse.w08.076"] = {
		"The Argent Dawn holds Light's Hope Chapel in the middle of the Plaguelands. Humans, mostly, refusing to give the north up to the dead.",
		"In the Plaguelands the Argent Dawn keeps a chapel lit among the ruins. That's the best of us: a light left on in the worst place.",
	},
	["race.human.muse.w08.077"] = {
		"Stormwind taxes everything it can count. I'm only surprised nobody has found a way to tax adventuring yet.",
		"Humans grumble about taxes the way dwarves grumble about the cold: constantly, and with a certain affection.",
	},
	["race.human.subzone_enter.w08.001"] = {
		"{subzone}. Before anything else I'm judging the soil, the slope and where the water runs. A human can't help wondering what would grow.",
		"{subzone}. The farmer every human carries inside is already asking: would wheat take here, or only potatoes and patience?",
		"I take in {subzone} the way my people take in any land: what would grow here, and who would have to be paid for it?",
	},
	["race.human.subzone_enter.w08.002"] = {
		"{subzone}. Whose is it, I wonder? Somebody always owns the land, even when nobody's living on it.",
		"{subzone}. Who holds this, and who pays them taxes? A human question, but somebody always does.",
		"{subzone}. There's a deed for this ground in somebody's drawer. I'd bet on it.",
	},
	["race.human.subzone_enter.w08.003"] = {
		"{subzone}. First thing: where's the nearest roof, and would they let a stranger under it?",
		"{subzone}. My eye goes to anything that could keep the sky off my head for a while. Humans are a sheltering kind.",
		"{subzone}. Shelter first, opinions later. That's the human order of things.",
	},
	["race.human.subzone_enter.w08.004"] = {
		"{subzone}. Nice enough. I wonder what a room costs, and whether there's a room at all.",
		"{subzone}. I can already hear some local explaining that bread costs more here because of the road.",
		"{subzone}. Pretty. A human always wants to know the price of pretty.",
	},
	["race.human.subzone_enter.w08.005"] = {
		"{subzone}. I look for the way out before I've finished coming in. Humans like to know which direction home is.",
		"{subzone}. Where do the tracks go? Follow the cart ruts and you find the people; it's the oldest human map there is.",
		"{subzone}. A road worn by carts means trade; a path worn by feet means somebody lives near. I read them both.",
	},
	["race.human.subzone_enter.w08.006"] = {
		"takes in {subzone} with the quick, practical look of someone pricing a farm on market day.",
		"slows in {subzone} and listens, half expecting a bell, a dog, a voice: the sounds humans call company.",
		"squints around {subzone} as if working out how many families it could feed.",
	},
	["race.human.subzone_enter.w08.007"] = {
		"{subzone}. Could you raise children here? I ask it of every place. Most places answer 'not yet'.",
		"{subzone}. I measure every place by one human question: could a family live here without a sword beside the door?",
		"{subzone}. Safe enough for a farm? Safe enough for a market? Humans grade every place on that scale.",
	},
	["race.human.subzone_enter.w08.008"] = {
		"{subzone}. If humans ever lived here there'll be a chapel or a well to show for it. If not, I'll soon learn who did.",
		"{subzone}. I look for a human mark: a cut stone, a fence post, a shrine to the Light. Sometimes there is one. Often there isn't, and that tells me something too.",
		"{subzone}. I look for our marks the way a traveler looks for a familiar face in a crowd.",
	},
	["race.human.subzone_enter.w08.009"] = {
		"{subzone}! Somebody ought to put an inn here. Sooner or later somebody always does.",
		"{subzone}. Leave it to humans for ten years and there'd be a market here on the first of every month.",
		"{subzone}. Somebody find me the tavern. If there isn't one, somebody will have to build it.",
	},
	["race.human.subzone_enter.w08.010"] = {
		"{subzone}. Somebody will tell me how it was before the wars. In this world there's always a before.",
		"{subzone}. I wonder how it looked when there was nothing here to fear. Humans ask that of everywhere.",
		"{subzone}. Most places have a story that starts 'before the war'. I listen for it.",
	},
	["race.human.subzone_enter.w39.city.001"] = {
		"{subzone}. My people will name anything they've stopped at twice. I'd like to have met whoever stopped here first.",
		"For so long a name on a map, and then here it is, with me in it. {subzone}. I always expect somebody to ask what I want.",
	},
]==])

NS:RegisterContextTexts("race:human", "enUS", "base_social", [==[
	["greet.human.01"] = {
		"Light be with you, friend.",
		"May the Light keep your hand steady and your table full.",
	},
	["race.human.farewell.w08.001"] = {
		"Take care of yourself. Lives are short enough without the road shortening them.",
		"Go safely, and come back. Every human has someone who didn't; don't be mine.",
		"Until our roads cross again. May it come sooner than these times usually allow.",
	},
	["race.human.farewell.w08.002"] = {
		"Off you go. If you pass the Lion's Pride, tell them I've paid my tab. They won't believe it, but tell them.",
		"Farewell! Mind the wolves in the forest and the nobles in the city, in that order. Or the other.",
		"Until next time. I'd say 'Light keep you', but you look like you can keep yourself.",
	},
	["race.human.greet.w08.001"] = {
		"Hello there! Any news from the road? Humans can't help asking; we've had too much of it lately.",
		"Hello! Where are you off to? Wherever it is, I've probably lost something on the way there.",
	},
	["race.human.greet.w08.002"] = {
		"Peace on you. Come, sit a while; the world can spare us for the length of a cup.",
		"Well met. Any friend of the road is a friend at my fire.",
	},
	["race.human.jest.w08.001"] = {
		"Stormwind has a regent, a lady at court, a missing king and a council. Somewhere in there is a person who decides things.",
		"Ask three nobles in Stormwind who's in charge and you'll get four answers and a bill.",
	},
	["race.human.jest.w08.002"] = {
		"Westfall farmers swear they grow the best bread in the kingdom. They say the same of turnips, so weigh it accordingly.",
		"Dwarves get two hundred years, elves ten thousand, and humans spend most of ours queuing in Stormwind.",
	},
	["race.human.pray.w08.001"] = {
		"Light, keep the fields green and the roads open, and bring the lost of Lordaeron somewhere warm.",
		"To whatever hears a human's prayer: we're not here long. Let what we build last a little longer than we do.",
		"Light above, let the bells ring for weddings this year and not for alarms.",
	},
	["race.human.thanks.w08.001"] = {
		"Thank you. Kindness like that is how villages get through bad winters, and people through bad years.",
		"Thanks. I owe you a hot meal at the first inn we both stumble into.",
		"Thank you, truly. My people haven't had many easy decades; we remember every hand held out.",
	},
	["race.human.thanks.w08.002"] = {
		"Thanks! If Stormwind ever pays its debts, I'll pay mine to you first.",
		"Much obliged. I'd knight you, but I'm told that's the king's job, and he isn't around.",
	},
	["race.human.toast.w08.001"] = {
		"To short lives and long friendships! We humans have to drink faster to fit it all in.",
		"Raise a cup: to the king's return, the regent's patience, and whoever's paying for this round!",
	},
]==])

NS:RegisterContextTexts("race:human", "enUS", "base_memory", [==[
	["mem.ret.human.w08.001"] = {
		"{zone}, once more. I catch myself noticing what's changed: a fence mended, a roof gone. Humans keep the ledger of a place without meaning to.",
		"Back in {zone}. My eye goes straight to the small things: who fixed what, what fell down, who's still here. A short-lived people keeps close accounts.",
		"I know {zone}, and now I'm checking it over like a village left long ago: the same well, the same faces? Humans always want to know who's still around.",
	},
]==])

NS:RegisterContextTexts("race:human", "enUS", "base_relations", [==[
	["race.human.relation_player.001"] = {
		"{other}! A friendly face, like a lit window on a long road.",
		"There's {other}. Some people make any town feel like a village where you know everyone.",
		"{other}. Good. The day just got a little more like home.",
	},
	["race.human.thanks.001"] = {
		"Thank you. Where I come from, we'd have you over for supper for that.",
		"Thank you, truly. That's a kindness I'll pass along to the next one who needs it.",
	},
	["race.human.relation_player.w02.01"] = {
		"{other}. I still owe that one, and I mean to pay it properly, not with a nod in passing.",
		"There's {other}. Some debts you're glad to carry, because they remind you someone stopped for you.",
	},
	["race.human.relation_npc.w08.001"] = {
		"A friend in this place. Humans get so few years; the ones spent among friends are the ones we count.",
		"That face makes any town feel like a village where the bell rings for you too.",
		"A friend. My people live short and remember kindness long. This kindness I'll remember.",
	},
	["race.human.relation_player.w08.001"] = {
		"{other}. In the villages you'd leave the door on the latch for someone like that. I still would.",
		"There's {other}. I'd leave my purse, my pack and my back in those hands, in that order of worry.",
		"{other}. Good. I can stop counting the exits.",
	},
	["race.human.relation_player.w08.002"] = {
		"{other}! If we were in Goldshire I'd already have two mugs in my hands. Consider them poured.",
		"There's {other}. Life's short, my people say, so you keep the good ones close. That one I keep close.",
	},
	["race.human.relation_player.w08.003"] = {
		"{other}. The priests say forgiveness is a road you walk a little each day. I've barely left the gate.",
		"There's {other}. Humans don't live long enough to nurse a grudge properly. I'm doing my best anyway.",
		"{other}. Forgiveness can wait.",
	},
	["race.human.relation_player.w08.004"] = {
		"{other}. Charming, quick with a smile. So were half the Defias before the masks came out.",
		"There's {other}. Stormwind teaches you to keep one hand on your purse and the other ready to wave. I'm doing both.",
		"{other}. Eyes open.",
	},
	["race.human.relation_player.w08.005"] = {
		"{other}. I haven't the centuries an elf would spend on a rivalry, so I'll have to win this one quickly.",
		"There's {other}. Nothing sharpens a human like someone a step ahead. Not for long, mind.",
	},
	["race.human.relation_player.w08.006"] = {
		"{other}. We've fought in the same knot of people, back to back. The old soldiers from Lordaeron say that makes you kin. I believe them.",
		"There's {other}. One fight together and a human remembers you for life. It isn't a long life; it's a firm memory.",
	},
	["race.human.relation_player.w08.007"] = {
		"{other}! A few weeks, is it? For a human that's a season's worth of news. Where to start?",
		"There's {other}, some weeks on. Long enough to have missed a wedding, a funeral and a war, the way things go.",
	},
	["race.human.relation_player.w08.008"] = {
		"{other}, after so long. Every time humans part, I half wonder if it's the last. Not this time. Good.",
		"There's {other}. A month and more without a word. Long enough to start rehearsing the worst; I'm glad to forget my lines.",
	},
	["race.human.relation_player.w08.009"] = {
		"{other}. We've dueled before. I still tell it as a draw, and I'll go on telling it that way.",
		"There's {other}. The duel was fair, and so were the bruises. A human remembers who fights clean.",
	},
	["race.human.relation_player.w08.010"] = {
		"{other}. Life's too short to hate anyone, my people say. They hadn't met this one.",
		"There's {other}. I'll pass in silence. Humans have spilled enough blood over old quarrels; I won't be first to spill it here.",
		"{other}. Not today.",
	},
	["race.human.relation_player.w08.011"] = {
		"{other}, my chosen ally. Kingdoms make alliances on one parchment and break them on the next. Ours is better kept.",
		"There's {other}. An ally I picked myself. The Alliance could learn a thing or two from how we shook on it.",
	},
]==])

NS:RegisterContextTexts("race:human", "enUS", "base_context", [==[
	["ctx.greet.human"] = {
		"Well met. A face from home, so far from home.",
		"Hail! I'd know that accent in the loudest market square.",
	},
	["race.human.npc_meet.001"] = {
		"A guard in good order. It still eases something in me, after the years of the Defias on the roads.",
		"A watchful eye and a well-kept post. Whoever pays this guard, I hope they pay on time.",
	},
	["race.human.npc_meet.002"] = {
		"An innkeeper. Every human village I've known was held together by one of these and a big pot of something.",
		"Inns are where my people do their real governing: over stew, with the door open.",
	},
	["race.human.other_action.001"] = {
		"A fair trade, then. Back home, the market square decided more than the council ever did.",
		"Let's trade, and let's each walk away thinking we got the better of it. That's a good bargain.",
	},
	["race.human.npc_meet.w02.01"] = {
		"That look: someone with a problem, hoping I'm the answer. Humans have built whole kingdoms on less.",
		"Another errand on offer. Back home they'd call it neighborliness, and expect a pie in return.",
		"Someone needs a hand. Fine. I never did learn to walk past trouble without stopping.",
	},
	["race.human.other_action.w02.01"] = {
		"A duel, is it? All right. Loser buys the next round, and I'm thirsty already.",
		"A duel? Fair enough. Steel up, and may the better hand win.",
	},
	["race.human.npc_meet.w08.001"] = {
		"Stew, bread and a seat near the fire. If the bread's from a proper oven, I'll put in a good word for you in Goldshire.",
		"Whatever's hot, and plenty of it. And if there's a pie hiding in the kitchen, I won't tell a soul.",
		"A bowl of something, a heel of bread, a corner to sit in. Just like any village inn in Elwynn, and that's a compliment.",
	},
	["race.human.npc_meet.w08.002"] = {
		"Every inn I walk into, I listen for the bell of a village square. There's never one, and I listen anyway.",
		"Someone else's hearth, someone else's soup. Humans are good at turning strangers into neighbors; it's how we've lasted.",
	},
	["race.human.npc_meet.w08.003"] = {
		"A dwarf behind the bar. Ask for anything lighter than stout and watch the eyebrows climb.",
		"A dwarven house, dwarven pours. One mug of this and I'll be walking home along both sides of the street.",
		"When the dwarves run the inn, the ale is honest and the beds are short. A fair trade.",
	},
	["race.human.npc_meet.w08.004"] = {
		"Humans haggle in their sleep, you know. Start with the real price and we'll both get home sooner.",
		"Every market day in the kingdom starts with a shout and ends with a handshake. Let's skip to the handshake.",
	},
	["race.human.npc_meet.w08.005"] = {
		"Goods from everywhere, and nothing from Lordaeron. Nobody trades with a kingdom of the dead.",
		"I always look for northern wares on a merchant's table. Lordaeron cloth, Stromgarde steel. There's less of it every year.",
	},
	["race.human.npc_meet.w08.006"] = {
		"Dwarven work? Then I won't argue the price. I'll just weep quietly while I pay it.",
		"If a dwarf made it, it'll outlive me. Given how long humans last, that's a low bar for them and a steep price for me.",
	},
	["race.human.npc_meet.w08.007"] = {
		"Lesson time. Humans haven't got centuries to learn things; we have to learn them now and hold on hard.",
		"Another lesson. My people never had elven patience or dwarven years, only stubbornness and short lives. It's been enough so far.",
		"Learn it today, use it tomorrow. That's the human way, and the world hasn't left us much choice.",
	},
	["race.human.npc_meet.w08.008"] = {
		"Barked orders and no praise, like every drill yard in Stormwind. I'm listening.",
		"Go on. Westfall farmers shout worse at their mules, and the mules turn out fine.",
	},
	["race.human.npc_meet.w08.009"] = {
		"Most humans who ever lived never saw their own land from above. I get to, for a few coins. Strange times.",
		"Fields, roads, rooftops, all of it small enough to hide behind a thumb. From up there the kingdom looks like something you could mend.",
		"A flight costs less than a week on foot and gives that week back. For a human, that's a bargain worth every copper.",
	},
	["race.human.npc_meet.w08.010"] = {
		"You dwarves trust these gryphons with your lives. I'll trust you, and keep my eyes shut.",
		"Gryphon folk from Ironforge way? Then tell me honestly: does the beast like humans, or just put up with us?",
	},
	["race.human.npc_meet.w08.011"] = {
		"The masons who rebuilt Stormwind never saw their wages, people say. I count my deposit twice and keep the receipt.",
		"A bank. Somewhere a noble is borrowing against my savings. That's how kingdoms work, I'm told.",
		"Coin in the vault, coin in the purse. Humans spread their luck around; we've learned not to keep it all in one city.",
	},
	["race.human.npc_meet.w08.012"] = {
		"Trouble? Tell me. There's always a farm that needs mending before the harvest, and it may as well be me who mends it.",
		"Humans don't walk past a neighbor stuck in the mud. Tell me where the mud is.",
		"Say what you need. We're a short-lived lot, my people; we'd rather spend the time helping than wondering whether to.",
	},
	["race.human.npc_meet.w08.013"] = {
		"One of ours, with the tired look I know from every village with too few hands. Of course I'll listen.",
		"A human face asking for help. It could be any farmer, any widow, any reeve back home. That's why I always stop.",
	},
	["race.human.npc_meet.w08.014"] = {
		"Even the elves ask humans for help. They've lived ten of my lifetimes and still need someone to fetch things. Oddly comforting.",
		"Elves measure their troubles in centuries. Mine get measured in weeks. Let's see which kind this is.",
	},
	["race.human.npc_meet.w08.015"] = {
		"A sour face behind the counter. Every human town has one, and every human town would riot if it ever retired.",
		"A scowl, a grunt, a key slid across the counter. Funny how that tastes of home.",
	},
	["race.human.npc_meet.w08.016"] = {
		"You sound like every fair day in Goldshire rolled into one. All right, show me what you've got.",
		"That much cheer usually means a high price. I'm human; I know the trick. I've used it.",
	},
	["race.human.npc_meet.w08.017"] = {
		"A teacher from home. Good. Teach me the way they do in Stormwind: briskly, with a sermon at the end.",
		"One of our own teaching. Then you'll understand when I say I haven't the years to learn this slowly.",
	},
	["race.human.npc_meet.w08.018"] = {
		"rubs {g:his|her} hands at the hearth and asks after the stew, as if every inn on the road were a farmhouse kitchen.",
		"sets a few coins on the counter and asks for the news first and the room second, the way human travelers do.",
	},
	["race.human.npc_meet.w08.019"] = {
		"All this ceremony. They talk like a courtier at Bolvar's table, and I'd wager the job is still a sack of wolf pelts.",
		"Such careful words. In Stormwind, people only talk like that when they want something they can't pay for.",
	},
	["race.human.npc_meet.w08.020"] = {
		"Dwarves minding the vaults. My coin has never been safer, or more thoroughly judged.",
		"Dwarven bankers count the way they mine: down to the last flake. I almost feel rich.",
	},
	["race.human.npc_meet.w08.021"] = {
		"You've the look of someone holding a line with nobody beside them. Humans hold lines; it's what we do. Let me take a share.",
		"Duty weighs more when nobody's watching. I know the weight. Tell me what needs doing.",
		"Stormwind was rebuilt, they say, by people who kept working after the pay stopped. I can manage one errand for someone like you.",
	},
	["race.human.npc_meet.w08.022"] = {
		"Kindness at an inn always catches me off guard. Humans have had a hard few decades; we forget how it sounds.",
		"A warm word, freely given. Lordaeron's refugees would have wept for less. I nearly do.",
	},
	["race.human.npc_meet.w08.023"] = {
		"Put it somewhere safe. Safer than Westfall, anyway, which isn't asking much these days.",
		"Mind it well. A human saves for a farm, a roof and a quiet old age. Mostly the roof.",
	},
	["race.human.other_action.w08.001"] = {
		"A company? I'm in. Humans built a kingdom by saying yes to strangers on the road.",
		"Count me in. I've only the one life; may as well spend some of it in good company.",
		"Gladly. Nobody should turn down a spare pair of hands, or the chance to be one.",
	},
	["race.human.other_action.w08.002"] = {
		"A small gesture from a passerby. Like a nod across the square on market day: it costs nothing and settles something.",
		"Somebody spared me a gesture. After years of refugees and bad news, the kingdom's people learned to treasure small courtesies.",
		"A greeting out of nowhere. Humans need these more than we let on.",
	},
	["race.human.other_action.w08.003"] = {
		"Another promise made. A human life is mostly made of these, kept or broken. I'd like mine kept.",
		"One more task. Behind it there's a farm, a family, a frightened village. There usually is.",
		"Taken. My people don't get long; I'd rather be remembered for the errands I finished than the ones I meant to.",
	},
	["race.human.other_action.w08.004"] = {
		"Finally. Let's settle it properly, the way they did at the old tourneys of Lordaeron.",
		"Accepted. I've been looking forward to this for longer than I'd ever tell you.",
		"At last. No hard feelings, and no mercy either.",
	},
	["race.human.other_action.w08.005"] = {
		"A dwarf wants me along? Then I'm in, and afterward I'll try to keep up with the drinking. Try.",
		"Gladly. With a dwarf in front, I'll finally know what it's like to have a wall that talks back.",
	},
]==])

NS:RegisterContextTexts("race:human", "enUS", "base_world", [==[
	["race.human.journey.001"] = {
		"Feet on the ground. Humans were made to walk; I'm sure of it now.",
		"Down at last. I'll leave the sky to the birds and to braver folk.",
		"Solid earth. I could kiss it, if nobody were watching.",
	},
	["race.human.quest_complete.001"] = {
		"A job done and a promise kept. In the villages, that's how you earn your name.",
		"Word given, word kept. Where I come from, that's worth more than any reward.",
		"Done. Somebody out there can stop worrying about one thing, at least.",
	},
	["race.human.quest_complete.002"] = {
		"Done, and without filling a single form in triplicate. Stormwind's clerks would faint.",
		"Finished! If only the Stormwind treasury paid this promptly.",
		"There. If anyone wants it in writing, I know a clerk who'll lose it.",
	},
	["race.human.quest_complete.003"] = {
		"straightens and lets out a long breath, shoulders easing like a farmhand's at the end of harvest.",
		"wipes {g:his|her} palms on {g:his|her} clothes, a plain gesture from a land of plain work.",
		"allows {g:himself|herself} a small, tired smile, the kind kept for jobs nobody else wanted.",
	},
	["race.human.quest_progress.001"] = {
		"That's all of it. Now the walk back, and a word with whoever asked.",
		"Done, near enough. Better go and say so before something comes undone.",
	},
	["race.human.journey.w02.01"] = {
		"Up and off. The land below turns into a map, and I keep looking for the little roads that lead home.",
		"The ground drops away, and every small worry with it. They'll be waiting when I land, but for now they're far below.",
	},
	["race.human.journey.w08.001"] = {
		"Up we go. My people learned to plow, to build, to sail. Nobody ever taught us to sit calmly on a flying animal.",
		"Off the ground. Humans took centuries to learn to stay on a horse, and a few moments in this saddle make a beginner of me.",
		"Up. I grip the harness the way a plowman grips the handles in stony soil, and try not to watch the fields shrink.",
	},
	["race.human.journey.w08.002"] = {
		"From up here the fields have no fences. Every quarrel over a boundary stone looks very small from the saddle.",
		"The ground falls away and takes the property lines with it. A human could turn philosophical up here, if the drop below were less distracting.",
	},
	["race.human.journey.w08.003"] = {
		"Off we go! A day's walk saved for a handful of silver. Best bargain a short life can buy.",
		"Up and away. Whatever this cost, it's cheaper than the boots I'd have worn through.",
	},
	["race.human.journey.w08.004"] = {
		"settles into the saddle with both hands firmly on the harness, wearing the polite, fixed smile of someone who would rather be on a horse.",
		"grips the harness as the ground drops away, and looks very deliberately at the horizon instead of at {g:his|her} own feet.",
		"hunches against the rush of air, knuckles pale on the straps, and pretends to admire the view.",
	},
	["race.human.journey.w08.005"] = {
		"Villages from up here look like toys someone left out: a few roofs, a well, a path. Every one of them is somebody's whole world.",
		"Farms slide past below, one after another. I can't help guessing at each: good soil, poor soil, a household doing fine, a household that isn't.",
		"Someone down there is probably staring up at me and wondering what a ride costs. Keep your silver, friend; your feet are cheaper.",
	},
	["race.human.journey.w08.006"] = {
		"Down, and still in one piece. Somebody point me to the nearest inn; my legs have opinions.",
		"Landed. First a drink, then a bench, then I'll think about courage.",
		"Ground. Now, where does a weary traveler find a hot meal around here?",
	},
	["race.human.journey.w08.007"] = {
		"slides from the saddle and stamps both feet on the ground, the way sailors greet a dock.",
		"climbs down stiffly, rubs the small of {g:his|her} back and gives the beast a grateful pat, the way one thanks a good horse after a long road.",
	},
	["race.human.journey.w08.008"] = {
		"Down. A day's road done in an hour. Humans never have enough time; for once I've stolen some of it back.",
		"The flight's over, and the time it saved is mine to spend. I'll try to spend it better than usual.",
	},
	["race.human.journey.w08.009"] = {
		"The ground. Wonderful, dull, unmoving ground. I promise to stop complaining about mud. For a day, at least.",
		"Earth that doesn't sway. Humans never value it until they've spent an hour without it.",
	},
	["race.human.journey.w08.010"] = {
		"Down. Whoever first saddled a winged beast was either very brave or very human, which is to say impatient.",
		"Only a short-lived people would climb onto a flying animal to save half a day. And here I am, proving it.",
	},
	["race.human.quest_complete.w08.001"] = {
		"A day's work, as the Elwynn farmers would call it, and nobody thanks the plow. Fine. Supper will be my thanks.",
		"Work finished, the way it finishes in any farmyard in Elwynn: no songs, no speeches, just bread earned.",
		"Plain work, plainly done. In Elwynn that buys you a loaf and a nod, and both are worth having.",
	},
	["race.human.quest_complete.w08.002"] = {
		"Somebody ring a bell. No? Fine, I'll hum.",
		"In Goldshire they'd ring the bell for less. Go on, somebody ring something.",
		"No bells? A human likes a bell when a job's done. I'll whistle instead.",
	},
	["race.human.quest_complete.w08.003"] = {
		"rolls {g:his|her} shoulders like a stonemason who has just set the last block of a long wall.",
		"rubs the back of {g:his|her} neck and nods, plain satisfaction on a plain human face.",
	},
	["race.human.quest_complete.w08.004"] = {
		"We don't get the centuries the elves get. So a thing finished now is worth more to us. That's the arithmetic of being human.",
		"Elves can afford to put a task off for a hundred years. A human finishes it, because there may be no later.",
	},
	["race.human.quest_complete.w08.005"] = {
		"That's one more tale for the Lion's Pride. By the third telling I'll be twice as tall.",
		"Done! Somebody at the Lion's Pride will want to hear this one, and I'll want a seat by the fire to tell it.",
	},
	["race.human.quest_complete.w08.006"] = {
		"Stormwind was burned to the ground once and built again. Every job like this puts another stone back in its place.",
		"The orcs left Stormwind a ruin, and we raised it again. That's what humans are best at, and this was more of the same.",
		"Because of this, some door stays unbarred a little longer. Rebuilding is the one craft every human knows.",
	},
	["race.human.quest_complete.w08.007"] = {
		"For the realm, then. The regent will never hear of it, and the realm is better for it all the same.",
		"Bolvar Fordragon won't hear about this one. The kingdom's a little sounder for it anyway.",
	},
	["race.human.quest_complete.w08.008"] = {
		"Done, and well before supper. Humans are always in a hurry; now and then it pays.",
		"Quick work. A dwarf would have taken a week and carved a plaque about it. We just get on with things.",
	},
	["race.human.quest_complete.w08.009"] = {
		"In Elwynn, folk thank the Light for a full barn. Whoever deserves the thanks for this one, they have mine.",
		"Elwynn's farmers give thanks to the Light at every harvest. I'll send a little thanks up as well, to whoever is listening.",
	},
	["race.human.quest_complete.w08.010"] = {
		"Tell them it's sorted. And tell them a human did it, in case anyone's keeping score.",
		"It's handled. If anybody's keeping a tally by race, put one down for the humans.",
	},
	["race.human.quest_complete.w08.011"] = {
		"Lordaeron was full of people who did jobs like this, once. Then the plague came. Some of us still do them, partly for them.",
		"Up in Lordaeron there were folk who'd have seen to this before breakfast. The Scourge has them now. Somebody has to keep doing the work.",
		"Every task finished is one the dead of Lordaeron can't finish. I try to do them properly, as if they were watching.",
	},
	["race.human.quest_complete.w08.012"] = {
		"tucks the matter away with a brisk nod, the way a Stormwind clerk closes a ledger.",
		"dusts off {g:his|her} hands, as tidy about an ending as a Trade District merchant shutting up shop.",
	},
	["race.human.quest_complete.w08.013"] = {
		"At Northshire they tell every recruit to finish what was started. Of all their lessons, it's the one nobody forgets.",
		"Finish what you start: the brothers of Northshire Abbey drill it into every new arrival. They'd nod at this one.",
	},
	["race.human.quest_complete.w08.014"] = {
		"Settled, fair and square, on both sides. The stonemasons of Westfall would say that's rarer than gold.",
		"A bargain kept by everyone involved. Ask the masons who rebuilt Stormwind how often that happens.",
	},
	["race.human.quest_complete.w08.015"] = {
		"Somewhere a farmhouse lamp is lit that might not have been. I like to think so, anyway.",
		"A kettle on a hearth, people at a table, a little safer than before. That's the picture I keep.",
		"There's a hearth out there with someone sitting beside it a bit easier now. Humans need very little more than that.",
	},
	["race.human.quest_complete.w08.016"] = {
		"Mark it down, Stormwind. One more name the realm can count on.",
		"Let the heralds add a line to the realm's long list. Mine.",
	},
	["race.human.quest_complete.w08.017"] = {
		"Feet ache, back aches, job's done. A human body is built for a short hard life, and it likes to remind me.",
		"Finished, and every joint is filing a complaint. We're not made of stone like the dwarves, more's the pity.",
	},
	["race.human.quest_complete.w08.018"] = {
		"lingers a moment, as if picturing the farm or the family this was for, then lets the thought go.",
		"glances back the way {g:he|she} came, with the quiet look of someone counting who will rest easier now.",
	},
	["race.human.quest_complete.w08.019"] = {
		"That's done. First round's on me, as long as nobody orders the dwarven stuff.",
		"Finished! I'll stand a round. A human-sized round, mind you.",
		"All wrapped up. Drinks are on me, within reason, and reason is short.",
	},
	["race.human.quest_complete.w08.020"] = {
		"The wars taught humankind to mend what it can and hold what it can't. This was mending.",
		"The people who rebuilt after the First War did it with small jobs like this one, one after another, until there was a city again.",
	},
	["race.human.quest_complete.w08.021"] = {
		"Done. Nobody at court will ever hear of it, which suits me fine.",
		"There. Not the sort of deed anyone discusses at court in Stormwind, and I'm glad of it.",
	},
	["race.human.quest_complete.w08.022"] = {
		"Redridge, Westfall, Duskwood: everywhere the same story, folk who need a hand and the hands spread thin. This time mine were enough.",
		"The realm is short of soldiers and long on trouble. One more piece of trouble put away, then.",
		"Too few guards, too many roads. Every human who finishes a job like this is one more guard, in a way.",
	},
	["race.human.quest_complete.w08.023"] = {
		"hums a few bars of some tavern tune from Elwynn, badly, and seems not to care who hears.",
		"whistles something half remembered from a Goldshire taproom, off key and entirely pleased.",
	},
	["race.human.quest_complete.w08.024"] = {
		"A human life is short enough that nobody remembers the small deeds. That doesn't make them small to the people they were for.",
		"No one will recall this in fifty years. The people it helped will have had fifty better years, though. Fair trade.",
	},
	["race.human.quest_complete.w08.025"] = {
		"Next! The kingdom never runs out of chores.",
		"Right, that's one. Humans have a lot of kingdom and not much time; what's next?",
	},
	["race.human.quest_complete.w08.026"] = {
		"Stromgarde holds out in the highlands, Theramore across the sea, Stormwind behind its walls. Scattered as we are, we get things done.",
		"The human kingdoms are scattered now: Stromgarde, Theramore, Stormwind, and the north lost. Scattered or not, this got done.",
	},
	["race.human.quest_complete.w08.027"] = {
		"Job done. A human's word is worth something, and I mean to keep mine worth it.",
		"Said I would, and I did. That's all the reputation a human needs.",
	},
	["race.human.quest_complete.w08.028"] = {
		"folds the matter away like a letter that can finally be sent, and is already looking for the next one.",
		"nods once, the satisfied nod of a farmer looking down a straight furrow.",
		"squints toward the horizon the way farmers squint at the sky, already weighing the next job.",
	},
	["race.human.quest_progress.w08.001"] = {
		"Halfway. Elwynn farmers say the second half of the field is always the longer one.",
		"Part done. Any plowman will tell you the far end of the furrow is the hard end.",
	},
	["race.human.quest_progress.w08.002"] = {
		"That's the lot. Back to whoever's waiting; humans hate to be kept waiting, me included.",
		"All of it, done. Let's not keep anyone waiting; life's too short for that.",
		"Finished out here. Time to go and give somebody good news.",
	},
	["race.human.quest_progress.w08.003"] = {
		"Bit by bit, the way Stormwind was rebuilt. One more stone set.",
		"A piece in place. The city went back up stone on stone, and so does this.",
		"Not done, but further. Humans built a whole capital out of 'further'.",
	},
	["race.human.quest_progress.w08.004"] = {
		"ticks off the last of it with a satisfied grunt, like a carter counting the final sack onto the wagon.",
		"finishes the last of the errand and turns for the walk back, brisk as a Stormwind courier.",
	},
	["race.human.reputation_change.w08.001"] = {
		"Humans keep accounts of everything, goodwill included. Mine just went up a line.",
		"A little more trust in the ledger. In Stormwind a good name spends almost as well as gold.",
		"Somebody's opinion of me just improved. Back in the Trade District they'd call that capital.",
	},
	["race.human.rest_enter.w08.001"] = {
		"Rest. Somewhere with guards and bread, where the worst danger is the bill. Humans built whole cities for moments like this.",
		"A place where nobody needs me to be brave for an hour or two. Humans invented towns for exactly this.",
		"Safe walls and a full belly within reach. A human doesn't need much more than that to call a place good.",
	},
	["race.human.rest_enter.w08.002"] = {
		"A bench, a fire and the smell of somebody else's cooking. The finest thing humans ever built is a common room.",
		"Inside at last. Hang up the cloak, find a stool near the fire, and let the gossip of the room wash over me.",
	},
	["race.human.rest_enter.w08.003"] = {
		"loosens a buckle or two and lets {g:his|her} shoulders drop, with the plain relief of a human who has found walls and neighbors.",
		"slows down at last, and lets the safe noise of other people's business settle around {g:him|her}.",
		"rolls {g:his|her} shoulders and breathes out, the way a farmhand does when the last cart is under cover.",
	},
]==])

NS:RegisterContextTexts("race:human", "enUS", "base_dialogues", [==[
	["race.human.npcd_flightmaster_bye.w08.001"] = {
		"Enjoy the ride. It saves you days of walking, and humans never have days to waste.",
		"Grip the saddle. Humans always look like they're adding up the hours they've just saved.",
	},
	["race.human.npcd_flightmaster_open.w08.001"] = {
		"In a hurry, I take it? Every human who climbs up to me is. On you get; the beast is quicker than any horse.",
		"Somewhere to be, and soon, I'd guess. Your people always have. Up you get.",
	},
	["race.human.npcd_flightmaster_route.w08.001"] = {
		"Fast, windy, and over before you've finished worrying. Most humans talk the whole way; the beast doesn't mind.",
		"Quick, if a little loud. Your people usually chatter from takeoff to landing; talk away, nobody up there will hear.",
	},
	["race.human.npcd_guard_bye.w08.001"] = {
		"On your way. And get some sleep somewhere; you humans run yourselves ragged.",
		"Safe road. Rest when you can; you humans always leave it till you drop.",
	},
	["race.human.npcd_guard_danger.w08.001"] = {
		"The danger I see most with your people is the rush. Slow down, before the road slows you down for good.",
		"Humans get hurt out there mostly by hurrying. Take the extra hour; it's cheaper than a grave.",
	},
	["race.human.npcd_guard_directions.w08.001"] = {
		"Do as you'd do in any human town: find the tallest roof and the busiest door, and the rest falls into place between them.",
		"Look for whatever stands highest and whatever smells of fresh bread. Your people build around both, and most others do too.",
		"Mark the tallest roof you can see, then follow your nose to the nearest kitchen. Every road your people ever laid runs between those two.",
	},
	["race.human.npcd_guard_open.w08.001"] = {
		"Out with it. Your people never waste a guard's time with pleasantries, and I'm grateful for it.",
		"Speak plainly, as humans do. I've a long watch and short patience, and you seem the sort to understand.",
		"Go ahead. I like dealing with humans: straight to the point, and gone again.",
	},
	["race.human.npcd_innkeeper_bye.w08.001"] = {
		"Be off, then, and don't spend every year you've got on the road; your people haven't many to spare.",
		"Come back while there's still time to sit; humans always think there'll be more of it later.",
		"Go on, then. But stop somewhere now and again; a human life goes by quick, and the road never thanks anyone.",
	},
	["race.human.npcd_innkeeper_news.w08.001"] = {
		"Still no word of the king, from what travelers say. The regent keeps the throne warm, and folk at my tables argue over who really gives the orders.",
		"The talk is the same as ever: the king's still missing, and half your people trust the court while the other half trust nobody.",
		"Everybody who passes has an opinion on Stormwind's empty throne. I'd ask for yours, but I've heard enough to fill a barrel.",
	},
	["race.human.npcd_innkeeper_open.w08.001"] = {
		"Come in and sit before you fall down. Your lot always look like you've three errands left and half a day to do them.",
		"Sit, eat, then run off again. I know your people; you never stop long, so let's make it count.",
	},
	["race.human.npcd_innkeeper_open.w08.002"] = {
		"A human. Bread and stew, I'd wager, and something to drink that won't take your head off.",
		"Let me guess: something hot, a heel of bread, and a mug of the plain stuff. Your folk never ask for anything stranger.",
	},
	["race.human.npcd_innkeeper_rest.w08.001"] = {
		"A proper bed, clean sheets, a door with a bolt. Sleep your fill for once; humans always get up too early.",
		"Take the room upstairs and don't wake at the first bell. Your people never rest as long as they need.",
	},
	["race.human.npcd_innkeeper_sit.w08.001"] = {
		"Sit, and really sit; don't perch on the edge as if you're about to leave. Humans always do.",
		"Good. Lean back, stretch your legs. Your people sit as if the chair might be called away any moment.",
	},
	["race.human.npcd_innkeeper_thanks.w08.001"] = {
		"You're welcome. You humans thank everyone for everything; I've grown fond of it.",
		"No need, but I'll take it. Your people say thank you the way other folk breathe.",
	},
	["race.human.npcd_merchant_bye.w08.001"] = {
		"Good trading. Tell your friends; your people talk more than any I know, and that's the best sign I could hang.",
		"Farewell. If anyone asks where you found it, say my name loud; humans spread word faster than a town crier.",
		"A pleased human tells ten others before supper, and I'm counting on you. Farewell!",
	},
	["race.human.npcd_merchant_news.w08.001"] = {
		"Carters say the roads through Westfall are worse than ever for bandits. Bad news for your people, and for anyone who sells to them.",
		"Goods from the human farmlands are dearer again; masked thieves on the Westfall roads, I hear. Nobody's happy about it.",
	},
	["race.human.npcd_merchant_open.w08.001"] = {
		"Looking for a bargain, I'd guess. Your people can smell a discount through a stone wall.",
		"Ah, a human; you'll want to haggle. Go on, then, but I warn you, I've had plenty of practice with your sort.",
	},
	["race.human.npcd_merchant_open.w08.002"] = {
		"Quick, are you? Most humans are. Tell me what you need and I'll have it wrapped before you change your mind.",
		"In a hurry, I can tell. Humans always are. Name it, and I won't keep you.",
	},
	["race.human.npcd_merchant_thanks.w08.001"] = {
		"Thank you, too. Humans make good customers: quick to decide and quicker to come back.",
		"And thanks to you. Your people buy fast, pay fair and return; I couldn't ask for better.",
	},
	["race.human.npcd_merchant_wares.w08.001"] = {
		"A bit of everything, which is what your people want: something for the road, something for the pot, something for later.",
		"Rope, bread, thread, a decent knife. Humans buy a little of everything and never quite what they came in for.",
	},
	["race.human.npcd_trainer_open.w08.001"] = {
		"Humans learn fast; it's the keeping that's hard. Let's make this one stick.",
		"You'll pick this up quickly; humans always do. My job is to see you don't drop it just as quickly.",
	},
]==])
