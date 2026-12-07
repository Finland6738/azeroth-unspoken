-- Base texts in English, ADR 0063: the lines of the warrior only (a rule that asks exactly this class). One source per
-- pack, context "class:warrior": built at login only for a character of this class, let go otherwise (LANG-2). The
-- rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("class:warrior", "enUS", "base_combat", [==[
	["battle.warrior.01"] = {
		"Steel and will. I need nothing more.",
		"Shield up, head down. The arm does the rest.",
	},
	["battle.warrior.02"] = {
		"Behind me! Let them strike me first!",
		"Stay back, I've got them. It's what I'm for.",
	},
	["lowhp.15"] = {
		"Pain keeps me awake. Thank you for the favor.",
		"Still got breath. And while I've breath, I swing.",
	},
]==])

NS:RegisterContextTexts("class:warrior", "enUS", "base_social", [==[
	["jest.warrior.01"] = {
		"My strategy is simple: I hit it until it stops moving.",
		"Tactics? I have a shield. That's the tactic.",
	},
]==])

NS:RegisterContextTexts("class:warrior", "enUS", "base_classes", [==[
	["cls.war.battle.01"] = {
		"I made peace with death long ago. Now it is your turn.",
		"I left my fear on my first battlefield. You brought yours along, I see.",
	},
	["cls.war.battle.02"] = {
		"Shields up! We are the wall!",
		"Shoulder to shoulder! Anyone getting through goes over me first!",
		{ "Close up, everyone. Nobody stands uncovered.", depth = "natural" },
	},
	["cls.war.victory.01"] = {
		"Another notch on the hilt. I am running out of room.",
		"My arm only shakes now, once it's done. Good. It had the sense to wait.",
	},
	["cls.war.lowhp.01"] = {
		"I still have two hands and a blade. More than enough.",
		"I've been written off before. They were wrong then, too.",
	},
	["cls.war.muse.01"] = {
		"A weapon never asks why. That is why it weighs so much.",
		"I sharpen the blade every evening. It's easier than asking myself what for.",
	},
	["cls.war.lvl.01"] = {
		"Stronger arms, calmer rage. That is what war teaches.",
		"The blow lands a heartbeat before the thought now. I can't decide if I'm proud of that.",
		{ "Every scar taught me a word in the tongue of steel. Today I can speak one more.", depth = "elevated" },
	},
	["cls.warrior.attack.001"] = {
		"Here's another. Don't thank me.",
		"And again! I've plenty more!",
		"That one was free. The next one costs extra.",
	},
	["cls.warrior.attack.002"] = {
		"puts {g:his|her} whole weight behind the blow.",
		"turns from the hips and drives the strike home with a grunt.",
	},
	["cls.warrior.attack.003"] = {
		"Rage is no use saved. Spend it, all of it.",
		"The fury's at the brim. Pour it out before it spills on its own.",
	},
	["cls.warrior.battle.001"] = {
		"Here I come! Plant your feet, if you think it'll help!",
		"Out of my way or under my boots: choose fast!",
		"I'm coming through, and I'm not going around!",
	},
	["cls.warrior.battle.002"] = {
		"Ah. Finally, something I'm actually good at.",
		"Good. I was getting bored of walking.",
		"Thank you. My arm was starting to stiffen up.",
	},
	["cls.warrior.battle.003"] = {
		"Let the first blow land. The anger needs something to start with.",
		"Take the hit, feel the heat rise, give it back doubled. Simple arithmetic.",
		"Pain first, then fury. I've never once known the order reversed.",
	},
	["cls.warrior.battle.004"] = {
		"sets {g:his|her} feet wide and lets out a roar from somewhere below the ribs.",
		"lowers {g:his|her} head and closes the distance at a run, armor clattering.",
		"rolls {g:his|her} neck once, settles the grip, and steps in without a word.",
	},
	["cls.warrior.battle.005"] = {
		"Hey! Over here! I'm the one you want!",
		"Look at me! Not them! Me!",
		"Over here, ugly! I'm far more interesting!",
	},
	["cls.warrior.battle.006"] = {
		"I bear you no grudge. I'm just standing where you want to go.",
		"No quarrel between us. But I'm not moving, so one of us will have to.",
	},
	["cls.warrior.battle.007"] = {
		"Stronger than me, are you? Good. The strong ones fall louder.",
		"Tougher than me. Fine: that just means more of you to hit.",
	},
	["cls.warrior.buff.001"] = {
		"A little extra strength in the arms. I don't ask where it comes from; I just use it.",
		"Every advantage counts before a fight. Pride is a poor substitute for preparation.",
		"A shade readier, a shade sturdier. That's all a careful warrior asks.",
	},
	["cls.warrior.buff.002"] = {
		"There. Now let whatever's next come and find me.",
		"Good. I feel about twice as hard to knock over.",
		"Better. Now point me at something.",
	},
	["cls.warrior.heal.001"] = {
		"Tastes like a boot. Works like a charm.",
		"Bitter as a defeat. Which is the point, I suppose.",
		"Down in one. Don't think, just swallow.",
	},
	["cls.warrior.heal.002"] = {
		"The flesh knits. The arm remembers the blow anyway, and that's the useful part.",
		"Mended enough to stand. Standing is all the job asks.",
		"A little strength comes back. I don't waste it on relief; I'll want it in a moment.",
	},
	["cls.warrior.heal.003"] = {
		"draws a long breath as the worst of the hurt eases, and squares {g:his|her} shoulders again.",
		"flexes the injured arm twice, testing it, and grunts something that may be approval.",
		"straightens slowly, the color coming back into {g:his|her} face.",
	},
	["cls.warrior.lowhp.001"] = {
		"Is that all? I've taken worse from a low door frame.",
		"Bleeding, yes. Beaten, not yet.",
		"Down on one knee is still not down.",
	},
	["cls.warrior.lowhp.002"] = {
		"Nothing left but the anger. Lucky, then, that it's what I fight with.",
		"The weaker I get, the hotter it burns. Let's see who gives out first.",
	},
	["cls.warrior.lowhp.003"] = {
		"staggers, catches {g:himself|herself} on the weapon, and stays up out of sheer stubbornness.",
		"spits, wipes {g:his|her} mouth with the back of a hand, and raises {g:his|her} guard again.",
	},
	["cls.warrior.muse.001"] = {
		"Buckles, straps, always the same order. By the last one the tiredness has gone somewhere else.",
		"Armor goes on piece by piece, and somewhere around the gauntlets I turn into someone useful.",
		"The same weight settles on my shoulders whenever I gear up. Walking without it would feel stranger.",
	},
	["cls.warrior.muse.002"] = {
		"Rage comes in with the first blow I take and leaves when the fight does. I've learned not to give it a room of its own.",
		"They think the anger is who I am. It's only fuel: I burn it and walk on.",
		"Every hit I take feeds the fire. Strange trade, being paid in pain.",
	},
	["cls.warrior.muse.003"] = {
		"A whetstone and an oily rag. Half my trade is just keeping things from rusting.",
		"People picture glory. Mostly it's mending straps and hammering dents out of a helmet.",
		"Want the secret of this trade? Look after your gear, and your gear looks after you.",
	},
	["cls.warrior.muse.004"] = {
		"Feet first, then the arm. How you stand decides the fight long before the weapon does.",
		"Everything starts in the stance. Plant yourself badly and the finest steel in the world won't save you.",
		"Whoever teaches you to stand teaches you everything. The rest is detail.",
	},
	["cls.warrior.muse.005"] = {
		"Standing in front is the easy part. The hard part is remembering the times I was a step too slow.",
		"You can hold a line for an hour and still lose someone in a heartbeat. A shield only covers so much.",
		"The blows I took for others I don't even count. It's the ones I failed to take that keep count of me.",
	},
	["cls.warrior.muse.006"] = {
		"rolls {g:his|her} shoulders until a joint cracks, then tests the weapon's edge with a thumbnail.",
		"works a stiff arm in slow circles, the way one warms an old hinge before trusting it.",
		"tightens a strap on {g:his|her} armor, frowns, and lets it out again by exactly one notch.",
	},
	["cls.warrior.muse.007"] = {
		"There's a moment in every charge when the ground stops mattering. I think I live for that moment, and I'm not proud of it.",
		"The run in is the best part. After that it's just work.",
		"Closing the distance: that's the whole of the art. The rest is what happens once you arrive.",
	},
	["cls.warrior.muse.008"] = {
		"Somebody has to be the first thing the enemy hits. I volunteered a long while back.",
		"Put me where it's worst. That isn't courage; it's just where I'm most use.",
		"I'm not brave. I'm simply the one built for standing in the way.",
	},
	["cls.warrior.muse.009"] = {
		"Every bruise has a story. Most of the stories end with 'and then I got up.'",
		"My body keeps a diary in bruises. Yellow for last week, purple for the latest.",
		"I can't remember which fight gave me this ache in the shoulder. There are too many candidates.",
	},
	["cls.warrior.muse.010"] = {
		"Before there were kingdoms there was someone at the gate with a weapon. That's the trade I joined: older than any banner.",
		"Banners change, songs change. The one standing between harm and the hearth stays the same.",
		"The first warrior was no hero. Just someone who didn't run when everyone else did.",
	},
	["cls.warrior.quest_complete.001"] = {
		"Done, as promised. I don't leave things half finished.",
		"There. Finished properly, nothing left standing that shouldn't be.",
		"Said I'd see it through. I did.",
	},
	["cls.warrior.quest_complete.002"] = {
		"They wanted a strong arm and a thick head. For once I matched the description perfectly.",
		"So many tasks handed to a warrior come down to 'go and hit that.' I'm not complaining.",
		"Somebody had a problem that needed dealing with, and dealing is what I do. Simple trade.",
	},
	["cls.warrior.quest_complete.003"] = {
		"nods once, the matter closed, and checks the edge of {g:his|her} weapon out of habit.",
		"tightens a buckle and rolls {g:his|her} shoulders, as if the work were only half over.",
		"lets {g:his|her} shoulders drop a finger's width, the closest {g:he|she} comes to celebrating.",
	},
	["cls.warrior.quest_progress.001"] = {
		"One part done. The rest will fall the same way: straight through it.",
		"That's a piece of it. Keep swinging.",
	},
	["cls.warrior.rezother.001"] = {
		"Up you come. Slowly. The fight can wait for you this once.",
		"Breathe. That's it. Nobody falls on my watch and stays down.",
		"Back on your feet. I kept your place in the line.",
	},
	["cls.warrior.threat.001"] = {
		"Turn around and walk. I don't make speeches; I make examples.",
		"See this arm? It has never lost an argument.",
		"Go now, while your legs still answer to you.",
	},
	["cls.warrior.threat.002"] = {
		"I'm tired, sore, and in a foul mood. Please, give me a reason.",
		"One more word and this stops being a polite conversation.",
	},
	["cls.warrior.victory.001"] = {
		"Right. Next one? No, give me a moment first.",
		"Done. Somebody remind me why I enjoy this.",
		"That's that. Now, where was I headed before it started?",
	},
	["cls.warrior.victory.002"] = {
		"The rage drains away and leaves me with what it was hiding: every blow I took.",
		"Now it ebbs, and the pain comes in behind it like a tide.",
		"While the fury lasts nothing hurts. The bill always arrives afterward.",
	},
	["cls.warrior.victory.003"] = {
		"lowers the weapon slowly, as though not yet ready to trust the quiet.",
		"plants the weapon on the ground and leans on it for one long breath.",
		"wipes the edge with a rag, checks it, and wipes it once more.",
	},
	["cls.warrior.victory.004"] = {
		"Not one step back. That's how it's done.",
		"Held my ground. The ground's still mine.",
		"They came hard. I held harder.",
	},
	["cls.warrior.victory.005"] = {
		"I'm standing and my foe isn't. Both facts true, and only one of them sits easy.",
		"Another one that won't get up. I used to think about that more. I'm not sure that's progress.",
	},
	["cls.warrior.victory.006"] = {
		"Let me count the dents. The armor's first, then mine.",
		"Not a scratch. Well. Not many scratches. Fewer than that fight deserved.",
	},
	["cls.warrior.victory.007"] = {
		"Good fight. Honest, hard, over. There are worse ways to spend my strength.",
		"Something in me sings after a fight like that, and I've stopped telling it to hush.",
		"Hard and fair. I'd take a fight like that over a soft bed any day.",
	},
	["cls.warrior.victory.008"] = {
		"Gear, then wounds, then the road. In that order.",
		"Edge first, straps second, me at the bottom of the list. Old habit.",
		"Clean it before you put it away. That's the first thing they teach you.",
	},
	["cls.warrior.buff.w02.01"] = {
		"rolls {g:his|her} shoulders once, as if settling a new weight onto them, and takes a firmer grip.",
		"shifts {g:his|her} stance a hand's width wider and tests the weapon's balance, readier than a moment ago.",
	},
	["cls.warrior.heal.w02.01"] = {
		"Patched. The new scar can join the others; they've got plenty to talk about.",
		"Good. Now I can go and earn the next one.",
	},
	["cls.warrior.attack.w05.001"] = {
		"There! Feel that in your knees?",
		"That one you'll feel tomorrow. If you have a tomorrow.",
		"Felt that all the way down, didn't you?",
	},
	["cls.warrior.attack.w05.002"] = {
		"Mind the heavy end. No, really, mind it.",
		"That's the heavy end, by the way. You found it.",
	},
	["cls.warrior.attack.w05.003"] = {
		"pivots on the back foot and brings the weapon around in a short, ugly arc.",
		"drives forward half a step and strikes from close, with no room for a backswing.",
		"turns the momentum of the last blow straight into the next, never quite stopping.",
	},
	["cls.warrior.attack.w05.004"] = {
		"Don't admire it. Recover, guard, next.",
		"Strike and reset. The ones who watch their own blows land get hit while they're watching.",
		"Landed. Forget it already. Guard.",
	},
	["cls.warrior.attack.w05.005"] = {
		"Hear that? That's the sound of this fight turning my way!",
		"Loud enough for you? Good. Everyone heard it, you as well.",
	},
	["cls.warrior.attack.w05.006"] = {
		"fills {g:his|her} lungs and lets the shout go, a sound with an edge on it like the weapon's.",
		"throws back {g:his|her} head and shouts, and the cry carries farther than seems possible.",
	},
	["cls.warrior.attack.w05.007"] = {
		"No, no. Me. I'm the one you're cross with.",
		"Eyes over here. Whatever they did, I did worse.",
	},
	["cls.warrior.attack.w05.008"] = {
		"Stop wriggling and take it!",
		"Stay put! This works best if you stay put!",
	},
	["cls.warrior.attack.w05.009"] = {
		"Every blow I land feeds the next one. Keep the chain going.",
		"Hit, and the heat climbs. Hit again, and it climbs higher. Don't let it cool.",
		"Each strike stokes the fire. Don't give it a moment to settle.",
	},
	["cls.warrior.attack.w05.010"] = {
		"That's my answer to most questions.",
		"I'd explain, but this is quicker.",
	},
	["cls.warrior.attack.w05.011"] = {
		"grunts with the effort and puts the next blow exactly where the last one landed.",
		"hammers at the same spot again and again, as if trying to wear a groove in the enemy's guard.",
	},
	["cls.warrior.battle.w05.001"] = {
		"Every buckle's fastened. You'll have to find another way in.",
		"Strapped, laced and buckled. Knock all you like.",
		"I did up every strap twice. Go on, look for the one I missed.",
	},
	["cls.warrior.battle.w05.002"] = {
		"No tricks from me. You'll see every blow coming, and it won't help you.",
		"I don't feint. I don't need to. You'll watch it come and still not stop it.",
		"Nothing hidden here. Straight at you, as plain as I can make it.",
	},
	["cls.warrior.battle.w05.003"] = {
		"Hips, not hands. Whatever moves the hips is what's about to hit me.",
		"Mind the shoulders. A shoulder drops a heartbeat before any swing.",
	},
	["cls.warrior.battle.w05.004"] = {
		"Oh, good. I'd only just finished oiling everything.",
		"Wonderful. Fresh straps, a clean edge, and here you are to ruin both.",
		"Of course. The one day I polished the lot.",
	},
	["cls.warrior.battle.w05.005"] = {
		"drops {g:his|her} weight into {g:his|her} heels, and the armor settles with one dull clink.",
		"sinks a hand's width lower, and every plate and strap on {g:him|her} goes quiet at once.",
	},
	["cls.warrior.battle.w05.006"] = {
		"tugs a glove tight with {g:his|her} teeth and takes up the weapon in a full grip.",
		"spits into {g:his|her} palm, works it into the grip, and comes forward.",
	},
	["cls.warrior.battle.w05.007"] = {
		"I'm the door here. Doors don't open because you ask.",
		"Think of me as a door. Heavy, bolted, and in a foul temper.",
		"You want through? I'm the door, and I'm locked.",
	},
	["cls.warrior.battle.w05.008"] = {
		"My blood's up and I haven't even swung yet. That should worry you.",
		"I'm warming up already. By the third blow you'll wish you'd left me alone.",
	},
	["cls.warrior.battle.w05.009"] = {
		"Cold in the belly before the first blow. It never survives the second.",
		"A chill under the ribs, every single time. The first hard knock always chases it out.",
	},
	["cls.warrior.battle.w05.010"] = {
		"I'm carrying half a smithy on my back. The least you can do is be worth the weight.",
		"All this iron on me, and you're what I get? Try to be worth the hauling.",
	},
	["cls.warrior.battle.w05.011"] = {
		"Good footing. Firm, flat, mine. You can have what's left over.",
		"I like this ground. I'm keeping it. You can try to take it.",
		"Solid underfoot. That's all I ever ask of a place.",
	},
	["cls.warrior.battle.w05.012"] = {
		"Elbow in, chin down, don't drop the guard after a swing. Elbow in. Chin down.",
		"Everything the trainer said, all at once, in the wrong order. Just keep the guard up.",
		"Feet apart. No, wider. The trainer's voice is louder in my head than the fight.",
	},
	["cls.warrior.battle.w05.013"] = {
		"These arms have done this a thousand times. They don't need me to tell them how.",
		"My body knows this fight better than I do. I'll just try to keep up with it.",
	},
	["cls.warrior.battle.w05.014"] = {
		"Let them stare at me. The rest of you do the painful part.",
		"I'll hold their eyes. You hit wherever they aren't looking.",
		"All eyes on me, I'll see to that. Everyone else, make it count.",
	},
	["cls.warrior.battle.w05.015"] = {
		"Stay a pace behind me. If you can see their faces, you're too far forward.",
		"Nobody steps past my shoulder. Behind it you're covered; in front of it you're my problem.",
	},
	["cls.warrior.battle.w05.016"] = {
		"You've already been killed once. I'm only here to make it stick.",
		"Buried and up again. Some folk never learn when to quit.",
	},
	["cls.warrior.battle.w05.017"] = {
		"Teeth against iron. I know which one gives out first.",
		"Bite the armor if you like. It tastes of oil and old sweat.",
	},
	["cls.warrior.battle.w05.018"] = {
		"Someone put that in your hand and taught you to swing it. Did they teach you to keep it?",
		"You've had some training, I can tell. So have I. Mine was meaner.",
	},
	["cls.warrior.battle.w05.019"] = {
		"Nothing in there to bleed or tire. Then I keep hitting until there's nothing in there at all.",
		"It won't flinch and it won't grow weary. Neither will I, if I can help it.",
	},
	["cls.warrior.battle.w05.020"] = {
		"Plates and rivets, same as me. Let's see whose come loose first.",
		"Iron on iron. At least you'll understand what I'm doing to you.",
	},
	["cls.warrior.battle.w05.021"] = {
		"A swing that big leaves a gap just as big. I'll be standing in it.",
		"Huge arms, slow return. I live in the space between your blows.",
	},
	["cls.warrior.battle.w05.022"] = {
		"Scales are armor, and armor I understand better than anyone.",
		"So you wear your plate on the outside too. Let's find the seams.",
	},
	["cls.warrior.battle.w05.023"] = {
		"Whatever fire made you, plain iron still cuts it.",
		"I don't know your name or your master. I only need to know where to hit.",
	},
	["cls.warrior.battle.w05.024"] = {
		"Right, let's be honest with each other: this is going to be loud.",
		"I should warn you, I'm not a quiet worker.",
		"Brace yourself. Not for the blow, for the noise.",
	},
	["cls.warrior.battle.w05.025"] = {
		"There. The noise inside goes still and everything gets simple. I've missed this.",
		"This is the one place where nothing needs explaining. Get close and work.",
	},
	["cls.warrior.battle.w05.026"] = {
		"A firm grip and an empty head. That's how it's supposed to be.",
		"Full weight behind it and no flourishes. Here it comes.",
		"Grip tight, mind clear, nothing fancy. Let's begin.",
	},
	["cls.warrior.battle.w05.027"] = {
		"turns {g:his|her} armored shoulder toward the foe, the way someone does who expects to be hit and has stopped minding.",
		"angles {g:his|her} body so the thickest part of {g:his|her} armor faces the enemy, then takes the first step.",
	},
	["cls.warrior.battle.w05.028"] = {
		"raps the weapon twice against {g:his|her} own armor, a flat ring like a knock at a door.",
		"knocks the weapon against {g:his|her} armor once, hard, and seems to like the sound.",
	},
	["cls.warrior.battle.w05.029"] = {
		"I was told this trade builds character. Let's go and build some.",
		"Somebody swore to me the job was mostly marching. They lied.",
	},
	["cls.warrior.battle.w05.030"] = {
		"Whatever you are, this wasn't in your plans. It wasn't in mine either.",
		"Neither of us chose this road. Only one of us is going to finish walking it.",
	},
	["cls.warrior.battle.w05.031"] = {
		"Give me something to remember. I'm tired of fights that end before they start.",
		"I hope you know your business. The easy ones teach me nothing.",
	},
	["cls.warrior.battle.w05.032"] = {
		"Out of reach, I'm just someone in armor. In reach, I'm the whole problem. Get in reach.",
		"The space between us belongs to nobody. Take it before the other side does.",
	},
	["cls.warrior.battle.w05.033"] = {
		"If there are more of you, crowd in. I've learned what to do with a crowd.",
		"Any more of you back there? Come in close, all of you. I turn quicker than I look.",
	},
	["cls.warrior.battle.w05.034"] = {
		"Wear it down first. The finishing stroke only works on the tired.",
		"Patience. Take the strength out of it, then end it in one stroke when it falters.",
	},
	["cls.warrior.battle.w05.035"] = {
		"I've had a great deal of practice at this. You're about to find out how much.",
		"A lot of roads behind me, and plenty of them ended in a fight like this one.",
	},
	["cls.warrior.battle.w05.036"] = {
		"This one's no stray. Guard high, feet honest, no showing off.",
		"Now that's a proper foe. Nobody gets careless here, least of all me.",
	},
	["cls.warrior.battle.w05.037"] = {
		"You're picking on someone far too big for you, and I'm a heavy one. Last chance to run.",
		"Turn around. This won't be a fair fight, and I won't be the one who pays for it.",
	},
	["cls.warrior.battle.w05.038"] = {
		"{target}. Hold still and this will be quicker for both of us.",
		"{target}, is it? I'll try to remember, for when I tell this later.",
	},
	["cls.warrior.battle.w05.039"] = {
		"Ah, there's the work. I was starting to think I'd sharpened this for nothing.",
		"Good. I'd hate for all that practice to go to waste.",
	},
	["cls.warrior.battle.w05.040"] = {
		"bares {g:his|her} teeth in something that is not quite a smile and shifts the weapon to {g:his|her} stronger hand.",
		"grins, a short hard grin, and squares up as if greeting an old rival.",
	},
	["cls.warrior.battle.w05.041"] = {
		"Heavy feet, light hands. The armor carries itself if I let it.",
		"Let the weight sit in the legs, not the shoulders. Shoulders are for swinging.",
	},
	["cls.warrior.battle.w05.042"] = {
		"One of us has to give ground. I've never been much good at it.",
		"Somebody's going to step back. I can tell you now it won't be me.",
		"Ground has to be given somewhere. Look elsewhere for it.",
	},
	["cls.warrior.battle.w05.043"] = {
		"Get on with it. Either way, my gear wants oiling afterward.",
		"Quick, if you please. Whatever happens, I'll be mending straps after.",
	},
	["cls.warrior.battle.w05.044"] = {
		"Talk all you like. I'll answer with this.",
		"Whatever you're shouting, I don't speak it. I speak this.",
	},
	["cls.warrior.battle.w05.045"] = {
		"checks the set of {g:his|her} feet, shifts one back by a hair, and only then raises the weapon.",
		"settles {g:his|her} stance with the care of someone laying a foundation.",
	},
	["cls.warrior.battle.w05.046"] = {
		"Everyone remember the plan? Good. I go in first, and we'll call that the plan.",
		"Here's the plan: I get hit, you don't. Questions? No time.",
	},
	["cls.warrior.battle.w05.047"] = {
		"Shoulders loose, grip firm, temper short. Let's begin.",
		"Loose arm, tight grip, short fuse. You picked a bad moment.",
	},
	["cls.warrior.battle.w05.048"] = {
		"Every drill in the yard was for this moment. Don't waste a single one.",
		"All those hours swinging at a post. The post never hit back. This will.",
	},
	["cls.warrior.battle.w05.049"] = {
		"I'm slow to start and slower to stop. You'll see.",
		"Hard to get moving, harder to turn aside. You're about to learn both halves.",
	},
	["cls.warrior.battle.w05.050"] = {
		"Any trainer would wince at this grip. Too late to fix it now.",
		"My trainer would have words about this footing. Luckily my trainer isn't here.",
	},
	["cls.warrior.battle.w05.051"] = {
		"Hold your ground if you like. I'll be taking it off you shortly.",
		"Brace yourself properly. It won't help, but it'll look good.",
	},
	["cls.warrior.battle.w05.052"] = {
		"This is the work. No speeches. Let's do it properly.",
		"Plain work, then. I'll do it the way I was taught: thoroughly.",
	},
	["cls.warrior.battle.w05.053"] = {
		"lets out a war cry as short as a bark, more signal than threat, and goes in behind it.",
		"shouts once, a single hard syllable, and is moving before the sound has died.",
	},
	["cls.warrior.battle.w05.054"] = {
		"The heat starts in the hands and climbs. By the time it reaches my head, I'll have stopped thinking. Good.",
		"Warmth in the fingers, then the arms. Soon there's no room left in me for doubt.",
	},
	["cls.warrior.battle.w05.055"] = {
		"Now this is honest work. No ledgers, no gossip, just you and me.",
		"I like this part. Everything's simple: you, me, and whoever's upright at the end.",
	},
	["cls.warrior.buff.w05.001"] = {
		"Something warm runs down the arms and settles in the hands. I'll give it back with interest.",
		"A new heat under the skin. I know exactly where to spend it.",
		"Warmth climbs from the chest into the shoulders. The arms will know what to do with it.",
	},
	["cls.warrior.buff.w05.002"] = {
		"Ooh. Tingles. Good tingles.",
		"That one's got a kick. I like it.",
		"Now that's a fine feeling. Who wants to test it?",
	},
	["cls.warrior.buff.w05.003"] = {
		"breathes in deep and seems to grow a size, the way a banner fills when the wind catches it.",
		"lifts {g:his|her} chin, a new steadiness in the set of {g:his|her} jaw.",
	},
	["cls.warrior.buff.w05.004"] = {
		"I don't know how long it lasts. I'll assume not long, and hurry.",
		"Strength that comes this easily leaves just as easily. Use it, don't admire it.",
	},
	["cls.warrior.buff.w05.005"] = {
		"Now it's a fair fight. For me.",
		"There. Now you're in trouble.",
		"That changes things. Not for you.",
	},
	["cls.warrior.buff.w05.006"] = {
		"The armor feels lighter, though I know it isn't. I won't argue with the feeling.",
		"Same steel, same straps. It just sits better on me now, as if it's decided we're on the same side.",
	},
	["cls.warrior.buff.w05.007"] = {
		"bares {g:his|her} teeth in something that is not quite a smile as the new strength takes hold.",
		"grips {g:his|her} weapon until the knuckles whiten, eager to spend the fresh strength.",
	},
	["cls.warrior.buff.w05.008"] = {
		"Feels good. Don't expect me to say so twice.",
		"Fine. Yes. Helpful. Moving on.",
		"Not bad. Not bad at all. Right, enough of that.",
	},
	["cls.warrior.buff.w05.009"] = {
		"The trainers kept saying it: take every edge you're offered, and thank it only afterward.",
		"The old drill: feel it, trust it, forget it. The body remembers on its own.",
	},
	["cls.warrior.buff.w05.010"] = {
		"Good. Let's find out what this is good for.",
		"Right. Let's not waste it standing here.",
		"That'll do. Let's go use it.",
	},
	["cls.warrior.buff.w05.011"] = {
		"It will fade, like everything that arrives in a hurry. I'd better be quicker than it.",
		"For a while I'm more than I am. Then I'll be myself again, and that has to be enough.",
	},
	["cls.warrior.buff.w05.012"] = {
		"hops once on the balls of {g:his|her} feet, testing the new spring in {g:his|her} legs.",
		"swings {g:his|her} weapon in a lazy arc through the air, just to feel how much easier it has become.",
		"rises onto {g:his|her} toes and back down, grinning at how little effort it takes.",
	},
	["cls.warrior.buff.w05.013"] = {
		"I've got my second wind. Stay behind me, all of you.",
		"Fresh legs, fresh arms. I'll take the front; you watch the sides.",
	},
	["cls.warrior.buff.w05.014"] = {
		"The rage wakes up quicker now. Good. It's been sulking.",
		"There's that spark in the blood. The rage has kindling now.",
		"Blood runs hotter. The anger has somewhere to go now.",
	},
	["cls.warrior.buff.w05.015"] = {
		"If this lasted, I'd never take my armor off.",
		"Can I keep this? No? Worth asking.",
		"I could get used to this. Which is exactly why I won't.",
	},
	["cls.warrior.buff.w05.016"] = {
		"cracks {g:his|her} neck to one side, then the other, every joint suddenly certain of its job.",
		"takes one slow breath, then another, and lets the new strength find its way down into {g:his|her} legs.",
	},
	["cls.warrior.buff.w05.017"] = {
		"A lift like this makes the long road feel shorter. Not short. Shorter.",
		"On its own it's small. On a long march it's the difference between walking and dragging.",
		"A small push. The kind that turns 'nearly' into 'enough'.",
	},
	["cls.warrior.buff.w05.018"] = {
		"Oh, that's better. Hold still, I've got something for you.",
		"Hah! Feel that? No, you wouldn't. I do.",
	},
	["cls.warrior.buff.w05.019"] = {
		"Muscles that were complaining a moment ago have gone quiet and attentive.",
		"My grip tightens without my asking. The hands always know first.",
		"Everything tightens and sharpens, like a strap pulled one hole closer.",
	},
	["cls.warrior.buff.w05.020"] = {
		"Good. Whatever comes, comes through me first.",
		"Ready. My feet are planted and my arms are willing.",
	},
	["cls.warrior.buff.w05.021"] = {
		"grunts approvingly, the way one grunts at a well-made boot.",
		"gives a brief, satisfied nod, as if a tool had been sharpened to {g:his|her} liking.",
		"flexes {g:his|her} wrists, pleased, like someone trying on a glove that finally fits.",
	},
	["cls.warrior.buff.w05.022"] = {
		"My blood's up and my head's clear. That's a rare pairing; I'll make use of it.",
		"Hot in the arms, cold in the head. Exactly how the trainers wanted it.",
	},
	["cls.warrior.farewell.w05.001"] = {
		"Off I go. Keep your guard up.",
		"Farewell. If it comes to a fight, stand behind someone in armor.",
		"I'm away. Mind your footing.",
	},
	["cls.warrior.greet.w05.001"] = {
		"Well met. Mind my elbows; this armor takes up room.",
		"Hail. Don't mind the dents; they're earned.",
	},
	["cls.warrior.greet.w05.002"] = {
		"Greetings. If you need a strong arm, you know where it is.",
		"Hello there. Weapon's down, for now.",
	},
	["cls.warrior.heal.w05.001"] = {
		"The ache goes from sharp to dull. Dull I can carry for hours.",
		"The worst of it backs off. What stays is the kind of hurt I can walk around in.",
		"Sharp pain turns into the ordinary kind. Ordinary I know how to work with.",
	},
	["cls.warrior.heal.w05.002"] = {
		"Good as new. Well. Good as last week.",
		"Not new, but serviceable. Like the rest of my gear.",
		"Fit to be useful again. That's the only grade I care about.",
	},
	["cls.warrior.heal.w05.003"] = {
		"works {g:his|her} fingers open and closed around the grip until they answer properly again.",
		"shifts {g:his|her} weight from foot to foot, testing, and finds nothing that gives way.",
		"rolls a stiff shoulder through a full circle, then another, and nods at the result.",
	},
	["cls.warrior.heal.w05.004"] = {
		"Mended again. The body keeps forgiving me. Someday it won't, and I'll have no complaint to make.",
		"Each time it closes, I think: the body is a patient creditor. Not an endless one.",
	},
	["cls.warrior.heal.w05.005"] = {
		"That's more like it. Now, where were we?",
		"Topped up. Come on, then: round two.",
	},
	["cls.warrior.heal.w05.006"] = {
		"Now that the fight's done, every bruise wants a word. This quiets most of them.",
		"Afterward is when it hurts, always. Afterward is also when it mends, if I let it.",
		"The fight took its due. This gives a little of it back.",
	},
	["cls.warrior.heal.w05.007"] = {
		"Ah. There's the feeling in my toes again.",
		"Lovely. I can lift my arm above my shoulder now. Small joys.",
		"I can breathe through my nose again. Living like royalty.",
	},
	["cls.warrior.heal.w05.008"] = {
		"Under the armor something knits back together. The armor took the blows; now it's my turn to catch up with it.",
		"The steel held and the flesh didn't. Now the flesh is catching up.",
	},
	["cls.warrior.heal.w05.009"] = {
		"rolls {g:his|her} neck until something cracks, and looks considerably less like a casualty.",
		"lets out a breath through {g:his|her} teeth as the pain loosens its hold.",
		"exhales slowly, and the grimace on {g:his|her} face loosens into something closer to a scowl.",
	},
	["cls.warrior.heal.w05.010"] = {
		"I'll take it. I was getting attached to that limp, but I'll take it.",
		"Fine, fine. I'll stop leaning on things now.",
	},
	["cls.warrior.heal.w05.011"] = {
		"Breath comes back into the bottom of my chest. I'd forgotten it lived down there.",
		"The ribs stop arguing with every breath. Good. I need the air for swinging.",
		"Each breath goes all the way down now, with no catch at the bottom.",
	},
	["cls.warrior.heal.w05.012"] = {
		"Right. The arms work, the legs work. Everything else is a detail.",
		"Arms, legs, eyes. All present. Let's carry on.",
		"Knees hold, hands grip, eyes focus. Back to work.",
	},
	["cls.warrior.heal.w05.013"] = {
		"A little further from the edge. I could see it clearly a moment ago. I'd rather not have.",
		"That was closer than I like to admit. The warmth coming back feels like being let off.",
	},
	["cls.warrior.heal.w05.014"] = {
		"Enough mending. The road won't walk itself.",
		"Good enough. Let's go before I stiffen up.",
	},
	["cls.warrior.heal.w05.015"] = {
		"straightens under the fresh strength and steps forward again, as if the last few blows had been someone else's problem.",
		"blinks the haze from {g:his|her} eyes and squares up to the fight once more.",
	},
	["cls.warrior.heal.w05.016"] = {
		"Trainers say to learn what each hurt is telling you, then let it go. This one said: step aside sooner.",
		"Every wound is a lesson with the answer written in. This one says: watch the left side.",
	},
	["cls.warrior.heal.w05.017"] = {
		"Smells like a ditch, goes down like gravel. To my health anyway.",
		"Every flask of this stuff tastes worse than the one before. Must be working.",
		"Whoever brews these hates the people who drink them. Fair enough.",
	},
	["cls.warrior.heal.w05.018"] = {
		"The heart slows from a gallop to a march. That's the pace I fight best at.",
		"My pulse stops hammering in my ears. I can hear the world again, and think.",
	},
	["cls.warrior.heal.w05.019"] = {
		"You'll have to start over. Shame about all that effort.",
		"All that work, undone. Try harder.",
		"Back where I started. You'll need a lot more than that.",
	},
	["cls.warrior.heal.w05.020"] = {
		"loosens a strap, checks the dent beneath it, and tightens it again with a satisfied grunt.",
		"runs a hand over the worst of the bruises beneath the armor and finds them already fading.",
	},
	["cls.warrior.heal.w05.021"] = {
		"Strange how the world looks friendlier once the bleeding stops.",
		"Funny. Nothing around me has changed, but it all seems more reasonable without a hole in me.",
		"The air tastes better with the wounds closed. I wouldn't have guessed that.",
	},
	["cls.warrior.heal.w05.022"] = {
		"Good. I'm back at the front; everyone stay behind me.",
		"Right, I'm fit again. Keep your eyes on me, not on them.",
	},
	["cls.warrior.heal.w05.023"] = {
		"The body is the only tool no smith can replace for me. Worth looking after, now and then.",
		"A blade can be reforged, a shield bought again. This body is the one piece of gear I get once.",
		"The armorer fixes the steel. The flesh I have to wait on, like everyone.",
	},
	["cls.warrior.heal.w05.024"] = {
		"Don't tell anyone how close that was. I have a reputation for being hard to dent.",
		"Let's agree that never happened.",
		"If anyone asks, I was never in trouble.",
	},
	["cls.warrior.heal.w05.025"] = {
		"lifts {g:his|her} weapon a little higher than before, the tremor gone from {g:his|her} arm.",
		"takes the weight of the weapon again without a wince.",
		"rests the weapon on {g:his|her} shoulder, then lowers it into guard, steady now.",
	},
	["cls.warrior.heal.w05.026"] = {
		"There goes the ringing in my ears. I didn't miss it.",
		"My head clears. The world stops tilting. Small mercies, and today a large one.",
		"The haze lifts off my eyes. Good. I like seeing what's about to hit me.",
	},
	["cls.warrior.heal.w05.027"] = {
		"A breather, some mending, and back to it.",
		"That'll hold. Back to the work.",
		"Good. Enough of standing about.",
	},
	["cls.warrior.heal.w05.028"] = {
		"Whole enough again. I wonder, sometimes, how much of me the next fight will want back.",
		"They always heal, these wounds. It's the tiredness under them that stays.",
	},
	["cls.warrior.heal.w05.029"] = {
		"Air in the lungs, weight on the feet. Good.",
		"Steady. Right, back to the front of this.",
		"Footing's good, hands are steady. Carry on.",
	},
	["cls.warrior.heal.w05.030"] = {
		"This one will leave a mark. I'll learn its shape like the others, the way a tongue learns a missing tooth.",
		"Closed, but it'll pull for a while. A reminder in the skin, cheaper than most lessons.",
		"The skin pulls tight over the new place. It'll ache when the weather turns, I expect.",
	},
	["cls.warrior.heal.w05.031"] = {
		"pats {g:his|her} own chest twice, like checking a purse after a crowd, and seems pleased with the count.",
		"checks both arms, both legs, and nods to {g:himself|herself}: everything accounted for.",
	},
	["cls.warrior.levelup.w05.001"] = {
		"My body has learned something my head hasn't caught up with yet. It usually goes that way round.",
		"Another step up. The trainer will have something new to drill into me, I expect.",
	},
	["cls.warrior.levelup.w05.002"] = {
		"Getting better at this. Don't tell the enemy.",
		"Harder to hit, harder to stop. Getting there.",
	},
	["cls.warrior.levelup.w05.003"] = {
		"rolls {g:his|her} shoulders and takes a practice swing that is, unmistakably, a little cleaner than the last.",
		"stands for a moment with the weapon held level, feeling the new steadiness all the way to the elbow.",
	},
	["cls.warrior.lowhp.w05.001"] = {
		"I've got too much left to do to fall here.",
		"You'll need more than that. Stubbornness is my whole trade.",
		"Close. Not close enough.",
	},
	["cls.warrior.lowhp.w05.002"] = {
		"So this is the edge. Strange how calm it is out here.",
		"The world narrows to the next blow. Everything else has gone very quiet.",
		"Everything's slowing down. Good. I can see it coming now.",
	},
	["cls.warrior.lowhp.w05.003"] = {
		"sways like a tree in a gale, but the roots hold.",
		"drags a forearm across {g:his|her} eyes to clear them and finds {g:his|her} footing again.",
	},
	["cls.warrior.lowhp.w05.004"] = {
		"Ouch. Fine. Point taken.",
		"That one I'll feel tomorrow. Assuming.",
		"Hm. That's going to need looking at.",
	},
	["cls.warrior.lowhp.w05.005"] = {
		"Every hit I take is fuel. I'm very well fueled right now.",
		"This fight has handed me plenty to work with. Time to hand it back.",
		"Pain in, rage out. Simple exchange.",
	},
	["cls.warrior.lowhp.w05.006"] = {
		"Come closer. My arm still works, and it's very cross.",
		"That the best you've got? I'm still swinging.",
	},
	["cls.warrior.lowhp.w05.007"] = {
		"The armor's doing more work than I am now. Hold together, both of us.",
		"Every strap feels heavier. I'll carry it anyway; it's carried me.",
		"Every piece of armor weighs like lead. Carry it. Just carry it.",
	},
	["cls.warrior.lowhp.w05.008"] = {
		"roars through clenched teeth, and the sound alone seems to be holding {g:him|her} up.",
		"lets out a hoarse snarl and throws {g:himself|herself} back into the fight as though the wounds belonged to someone else.",
	},
	["cls.warrior.lowhp.w05.009"] = {
		"I'm hurting! Don't scatter; I can still hold them.",
		"Bad shape here. Stay behind me anyway.",
	},
	["cls.warrior.lowhp.w05.010"] = {
		"If this is where it ends, let them find me facing the right way.",
		"If I fall, I fall forward. It's the last thing left to choose.",
	},
	["cls.warrior.lowhp.w05.011"] = {
		"I've had better days. Worse ones too, but I can't remember them right now.",
		"Oh, good. The interesting part.",
		"This is fine. This is a perfectly normal amount of blood.",
	},
	["cls.warrior.lowhp.w05.012"] = {
		"Hands, don't you dare open. Not yet.",
		"Grip. Just keep the grip. The rest will follow.",
		"Fingers, stay shut. That's all I ask of you.",
	},
	["cls.warrior.lowhp.w05.013"] = {
		"bleeds from more places than {g:he|she} can count, and fights on as if counting were beneath {g:him|her}.",
		"shakes blood from {g:his|her} eyes and finds the enemy again by instinct.",
		"fights on with a ruined guard and a face set like stone.",
	},
	["cls.warrior.lowhp.w05.014"] = {
		"Breathe. Swing. Breathe. Swing.",
		"One more. Then one more after that.",
	},
	["cls.warrior.lowhp.w05.015"] = {
		"This is what all those drills were for: fighting when every part of me wants to stop.",
		"Exactly what the drills were for. The arms remember, even when the head goes foggy.",
	},
	["cls.warrior.lowhp.w05.016"] = {
		"Go! I'll hold here as long as I can.",
		"Get clear if it turns. I'll buy you the time.",
	},
	["cls.warrior.lowhp.w05.017"] = {
		"leans into the next blow instead of away from it, as if refusing the ground a single inch.",
		"draws a ragged breath and somehow finds the strength for one more swing, and then another.",
	},
	["cls.warrior.lowhp.w05.018"] = {
		"Death's waited this long. It can wait until I'm finished.",
		"Death can wait its turn. I'm busy.",
	},
	["cls.warrior.muse.w05.001"] = {
		"I eat like two people and get hit like four. The arithmetic still comes out in my favor, somehow.",
		"Nobody tells you how hungry this trade makes you. Half my coin goes on bread, the other half on mending.",
		"Rations for one, appetite for three. The cooks at every inn learn my face quickly.",
	},
	["cls.warrior.muse.w05.002"] = {
		"My palms have taken the shape of the grip. Even holding a cup, my fingers close as if something might try to take it.",
		"The calluses sit exactly where the handle rests. My hands have been rewritten by the work, and they don't ask to go back.",
	},
	["cls.warrior.muse.w05.003"] = {
		"My trainer never once said 'good.' Only 'again.' Some days I still hear it between swings.",
		"Again. Again. Again. That was the whole of what the trainers taught, and it turned out to be enough.",
		"The trainer's favorite word was 'again,' and I hated it for months. Now I'm the one who says it to me.",
	},
	["cls.warrior.muse.w05.004"] = {
		"Between fights the fury drains away, and what's left is slower, quieter, and not always sure what to do with its hands.",
		"Without the anger I'm a heavier, duller thing. I'm still learning to be fond of that one too.",
	},
	["cls.warrior.muse.w05.005"] = {
		"Some carry spellbooks. I carry a lump of sharpened iron and a bad temper, and I sleep just fine.",
		"No scrolls, no incantations, no reagents. Just a heavy thing and the will to swing it. I travel light.",
	},
	["cls.warrior.muse.w05.006"] = {
		"A shield is a door you carry with you. Nothing gets through without knocking first, and I decide who answers.",
		"Think of a shield as a door with someone standing behind it. Doors get knocked on. That's what they're for.",
		"With the shield up I'm a house with the door barred. Let them knock all day.",
	},
	["cls.warrior.muse.w05.007"] = {
		"Axe, sword, mace, the long-hafted ones: they all make the same argument, only in different accents.",
		"Every weapon in the rack says the same thing in the end: weight, moved quickly, in the right direction.",
	},
	["cls.warrior.muse.w05.008"] = {
		"One day my knees will hold a meeting and vote against all this. Not today, though.",
		"My joints already grumble about the job. I've told them they can retire when I do.",
	},
	["cls.warrior.muse.w05.009"] = {
		"Fear never left me. I only learned to walk in front of it, where it can't see my face.",
		"The fear still comes along on every road. I've just stopped letting it pick the direction.",
		"The fear and I have an arrangement: it may shout all it likes, but I'm the one holding the weapon.",
	},
	["cls.warrior.muse.w05.010"] = {
		"People thank the healer. Nobody thanks the wall. The wall understands; it's a wall.",
		"After a hard day the healer gets the gratitude and the warrior gets the bruises. Fair enough. Mostly.",
	},
	["cls.warrior.muse.w05.011"] = {
		"In through the nose on the guard, out through the teeth on the blow. The first drill I learned, and the last I'd forget.",
		"Breathe with the swing, not against it. Simple advice that took a hundred bruises to sink in.",
		"Every swing has its breath. Lose the breath and the next swing comes out lazy.",
	},
	["cls.warrior.muse.w05.012"] = {
		"Wherever I walk, I check the footing without meaning to. Loose stones, wet roots, a slope that would make a bad place to stand.",
		"I can't look at a stretch of ground anymore without judging where I'd plant my feet if something came at me.",
	},
	["cls.warrior.muse.w05.013"] = {
		"Sleeping in mail: you wake up stiff, cold and ill-tempered. But you wake up.",
		"There's no comfortable way to lie down in armor. I've stopped looking for one and started being grateful for any sleep at all.",
	},
	["cls.warrior.muse.w05.014"] = {
		"No tricks in what I do. You see me coming, you know exactly what happens next, and it works anyway.",
		"There's nothing hidden in my craft. I walk up and I hit you. Knowing it in advance helps less than you'd think.",
		"Nothing clever about it. Stand up, step in, hit hard, repeat. Clever people keep losing to it.",
	},
	["cls.warrior.muse.w05.015"] = {
		"A battle shout costs me nothing but breath, and every arm nearby swings a little harder for it. The cheapest gift I give.",
		"I fill my lungs and let it out, and the people around me stand straighter. Strange, that a voice can be armor.",
		"Shouting is half of this trade, it turns out. Nobody mentioned that when I first picked up a weapon.",
	},
	["cls.warrior.muse.w05.016"] = {
		"Strike the ground hard enough and everyone around you slows down to think about it. That's the thunder clap, more or less.",
		"The trainer called it a thunder clap. Really it's just hitting so hard the air goes thick and the enemy loses the beat.",
	},
	["cls.warrior.muse.w05.017"] = {
		"Going for the legs isn't pretty. Neither is a foe running off to fetch three friends.",
		"A blow low on the leg to slow them down. Not noble. But I hate chasing anyone twice.",
	},
	["cls.warrior.muse.w05.018"] = {
		"When a foe is nearly done, I finish it in one stroke. People call that brutal. I call it not dragging things out.",
		"The finishing blow is the one the trainers teach last, and talk about least. I think I understand why.",
	},
	["cls.warrior.muse.w05.019"] = {
		"Covering the distance is easy. Stopping exactly where I meant to: that took a few embarrassing tries.",
		"The first time I charged, I overshot and had to turn around. Nobody saw. I'm almost sure nobody saw.",
	},
	["cls.warrior.muse.w05.020"] = {
		"Taking someone's armor apart, blow by blow, one weak plate after another. Not glorious. Very effective.",
		"Every defense has a seam. Hit the same place enough times and it learns some humility.",
	},
	["cls.warrior.muse.w05.021"] = {
		"In the defensive stance the world shrinks to the guard and the next blow. It's the nearest thing to calm I know.",
		"Weight back, guard high, everything held in. Odd how much peace there is in simply refusing to fall.",
		"Shield forward, chin down, knees bent. Set like that, I could hold a narrow pass for a week.",
	},
	["cls.warrior.muse.w05.022"] = {
		"In the berserker's stance I take more and give more. An honest bargain, if not a safe one.",
		"That stance strips the caution off me like a cloak. I only take it when I know what I'm trading.",
	},
	["cls.warrior.muse.w05.023"] = {
		"Spin with the weapon out and everything in reach regrets standing there. Friends learn to give me room.",
		"A full circle of edge with me at its center. Afterward I'm dizzy, and nobody nearby is complaining. Nobody can.",
	},
	["cls.warrior.muse.w05.024"] = {
		"Behind the shield, set like a gate: for a few breaths nothing in the world can move me. A few breaths are usually enough.",
		"There's a way of bracing the shield that turns a body into a wall for as long as the breath holds. I keep it for the worst moments.",
	},
	["cls.warrior.muse.w05.025"] = {
		"I hurt myself to get angry faster. Said out loud, it sounds mad. Done right, it saves lives.",
		"Some people count to ten to calm down. I do the opposite, and it costs me a little blood.",
	},
	["cls.warrior.muse.w05.026"] = {
		"My most useful skill is a very rude look. It works on things that don't even have eyes.",
		"I can make almost anything angry at me with one glare. The trainer called it a gift. People who know me call it a habit.",
	},
	["cls.warrior.muse.w05.027"] = {
		"Some things you don't fight. You just shout at them until they remember somewhere else to be.",
		"Not every enemy needs beating. Some only need a roar loud enough to send them running.",
	},
	["cls.warrior.muse.w05.028"] = {
		"I still drop my guard after every swing. The trainer says the habit will die the day it costs me enough.",
		"My arm comes down too far after each blow, every time. I know it. Knowing hasn't fixed it yet.",
		"My feet still cross when I step in too fast. The trainer just points at them, silently, every time.",
	},
	["cls.warrior.muse.w05.029"] = {
		"Everything still weighs too much: the mail, the weapon, the long days on the road. The trainers swear it gets lighter. I suspect you just get bigger.",
		"Right now the gear wins most arguments with my shoulders. One day I'll win one back.",
	},
	["cls.warrior.muse.w05.030"] = {
		"There's little left the trainers can show me. What remains, only the fights teach, and they charge more.",
		"The lessons of the training yard ran out a while back. Now every hard fight is the lesson, and the fee is paid in blood.",
	},
	["cls.warrior.muse.w05.031"] = {
		"Plate armor. I clatter like a kitchen falling down the stairs, and I've never felt safer.",
		"Full plate is loud, hot and heavy, and I'd marry it if it asked.",
		"Mail was a coat. Plate is a house I walk around in.",
	},
	["cls.warrior.muse.w05.032"] = {
		"The body complains for the first hour of a march, then gives up complaining. It's learned I don't listen.",
		"First the legs protest, then the back, then nothing. Somewhere on every long road the body stops filing grievances.",
	},
	["cls.warrior.muse.w05.033"] = {
		"Pain is a messenger. I hear it out, I nod, and I send it back where it came from.",
		"I treat pain like a herald at the gate: let it speak, thank it, and keep the gate shut.",
		"Pain says the same three things every time: here, now, careful. I've heard it. It can go.",
	},
	["cls.warrior.muse.w05.034"] = {
		"The foes who stand and fight, I remember. The ones who run, I've forgotten before the day is out.",
		"I keep the faces of the ones who held their ground. The rest blur into one long retreat.",
	},
	["cls.warrior.muse.w05.035"] = {
		"Knowing exactly how hard to hit is also knowing how not to. That second half is the part I'm proudest of.",
		"Any fool can swing with everything. The skill is in the blows you hold back, and why.",
	},
	["cls.warrior.muse.w05.036"] = {
		"Some fight from a safe distance. I like to be close enough to hear what the other side is thinking. Usually it's 'oh no.'",
		"Up close is honest. You see the eyes, you see the doubt, and you see the moment it wins.",
	},
	["cls.warrior.muse.w05.037"] = {
		"Falling back is no shame. Falling back without knowing where to is.",
		"A retreat with a plan is just a longer way of advancing. Running without one is how lines break.",
	},
	["cls.warrior.muse.w05.038"] = {
		"There's a tiredness that only comes from hitting things all day. Clean, honest, and it sleeps like a stone.",
		"A day of hard swinging leaves a special kind of tired: no worries left, just heavy arms and a quiet head.",
	},
	["cls.warrior.muse.w05.039"] = {
		"Now and then I catch my jaw still clenched an hour after a fight. I unclench it on purpose, like setting down a load.",
		"Sometimes the anger lingers after the fight like smoke in a room. I open a window in my head and wait.",
	},
	["cls.warrior.muse.w05.040"] = {
		"Strength isn't cruelty. Some days I have to say it to myself out loud, just to hear it in my own voice.",
		"What I have is strength. Whether it turns into cruelty depends on me, every single day.",
	},
	["cls.warrior.muse.w05.041"] = {
		"unwinds the worn leather from the weapon's grip and wraps on a fresh strip, tight and even, turn by careful turn.",
		"picks at a frayed binding on the weapon's grip, then pulls it snug again with {g:his|her} teeth.",
		"rubs a little oil into the leather of {g:his|her} belt and harness, slowly, the way one might groom a horse.",
	},
	["cls.warrior.muse.w05.042"] = {
		"shifts {g:his|her} weight from one foot to the other, testing the ground as if for a fight that hasn't come yet.",
		"rocks once on {g:his|her} heels and settles, knees soft, ready for nothing in particular.",
	},
	["cls.warrior.muse.w05.043"] = {
		"opens and closes each hand slowly, one finger after another, counting the old aches like coins.",
		"flexes {g:his|her} fingers until the knuckles pop, one after the next, and seems satisfied with the count.",
	},
	["cls.warrior.muse.w05.044"] = {
		"runs through a slow guard in the empty air, each motion unhurried and exact, as though a trainer were watching.",
		"traces a few practice swings at half speed, lips moving slightly, counting the beats of an old drill.",
		"sketches a parry in the air with an empty hand, then another, quicker, then lets the arm fall with a small nod.",
	},
	["cls.warrior.muse.w05.045"] = {
		"glances ahead and measures the distance in strides, out of a habit nobody has ever asked for.",
		"sizes up the space around {g:him|her} with a quick look, the way some people count the exits of a room.",
	},
	["cls.warrior.muse.w05.046"] = {
		"crouches for a moment, forearms on knees, and lets the weight of the gear rest against the ground.",
		"drops onto {g:his|her} heels and stays there a while, armor creaking softly with every breath.",
	},
	["cls.warrior.muse.w05.047"] = {
		"finds a bent buckle on {g:his|her} armor and works it straight with patient fingers, muttering at it.",
		"scrapes a smear of old grime from a joint of the armor with a fingernail, then inspects the result with deep suspicion.",
	},
	["cls.warrior.muse.w05.048"] = {
		"I'm not angry. This is just my face.",
		"No, nothing's wrong. I always look like this. It saves time when something does go wrong.",
		"Relax. When I'm actually angry, you'll know. Things fall over.",
	},
	["cls.warrior.muse.w05.049"] = {
		"Anything that needs lifting, carrying or knocking flat, I'm your warrior.",
		"Heavy things moved, stubborn things persuaded, dangerous things put down. Just ask. I don't charge much.",
		"Doors that won't open, crates that won't move, bandits that won't leave. I'm good with all three.",
	},
	["cls.warrior.muse.w05.050"] = {
		"Never trust a fight that starts too easy. The hard part is just running late.",
		"When the first blow lands too easily, look around. Something else is on its way.",
	},
	["cls.warrior.muse.w05.051"] = {
		"Oil, sweat, old leather and iron. The smell of this trade never quite washes out, and I've stopped wanting it to.",
		"However much I scrub, there's always a trace of whetstone oil and sweat-dark leather on me. The trade's own perfume.",
	},
	["cls.warrior.muse.w05.052"] = {
		"Sometimes I wonder if I'd know how to live without a fight to get ready for. Then I stop wondering, because I'm cleaning the weapon again.",
		"If the fighting ever stopped, what would I do with these hands? I ask it rarely, and never answer.",
	},
	["cls.warrior.muse.w05.053"] = {
		"One fight that goes badly teaches more than ten that go well. I just wish the lessons were cheaper.",
		"The clean wins teach me nothing. It's the ugly ones, the near things, that I take apart afterward piece by piece.",
	},
	["cls.warrior.muse.w05.054"] = {
		"There's a joy in this I won't apologize for: a clean hit, a held line, a good honest sweat.",
		"Let the poets brood. A blow that lands right feels good, and I'm not ashamed to say so.",
		"Some days the work is simply good: hard, clean, done well. I let myself enjoy those.",
	},
	["cls.warrior.muse.w05.055"] = {
		"Farmers, carters, fishers: they don't need heroes. They need someone at the edge of the field when trouble walks out of the trees.",
		"The people I'd most like to protect will never learn my name. That suits me. Names are for songs; I'm for fences.",
	},
	["cls.warrior.muse.w05.056"] = {
		"I don't fight from behind. Not out of virtue: I'm simply too loud for it.",
		"Sneaking was never an option. People hear me coming three hills off, so I might as well arrive properly.",
		"Stealth? In this much iron? I'd be heard before I'd decided to move.",
	},
	["cls.warrior.muse.w05.057"] = {
		"Words were never my strong side. A raised guard says most of what I mean.",
		"I'm poor with speeches. Better to stand where I said I'd stand and let that do the talking.",
	},
	["cls.warrior.muse.w05.058"] = {
		"Songs remember whoever struck the last blow. The one who held for an hour gets a nod, if that. I'll take the nod.",
		"The bards will never sing about holding still under blow after blow. Just as well. It would be a very dull song.",
	},
	["cls.warrior.muse.w05.059"] = {
		"Water, bread, a bit of sleep and a whetstone. Give me those and I'll go anywhere you point.",
		"My needs are short: something to eat, somewhere to lie down, something to hit. Two out of three makes a decent day.",
		"Pack light, they say. I do. It's the armor that doesn't.",
	},
	["cls.warrior.muse.w05.060"] = {
		"You don't win by hitting hardest. You win by still being there when they've run out of ideas.",
		"Strongest arm doesn't decide it. Last one upright does.",
		"Hard hitting wins exchanges. Staying power wins fights.",
	},
	["cls.warrior.muse.w05.061"] = {
		"There is a stillness at the heart of a fight that no one tells you about. I go looking for it every time, and some days I find it.",
		"In the middle of the worst noise there's sometimes a quiet place where every blow is obvious. That's where I'd like to live.",
	},
	["cls.warrior.muse.w05.062"] = {
		"A new weapon feels wrong for a week. Then the old one does.",
		"Every new weapon starts as a stranger in my hand. A few fights later, it's the old one that feels foreign.",
		"I've stopped naming weapons. They change too often, and I get sentimental.",
	},
	["cls.warrior.muse.w05.063"] = {
		"Nobody warns you how much of this trade is paying a smith to undo yesterday.",
		"The armorer sees me coming and smiles. I've paid for half that forge in dents alone.",
	},
	["cls.warrior.muse.w05.064"] = {
		"A cut across the palm reminds me of every grip for a week. Small wounds are the best teachers of patience.",
		"A split knuckle doesn't stop anything. It just comments on everything I hold, for days.",
	},
	["cls.warrior.muse.w05.065"] = {
		"If I fall, I mean to fall forward. Ground taken is ground taken, even at the end.",
		"When it's my turn, let them find me facing the right way. That's the only wish I've bothered to make about it.",
	},
	["cls.warrior.muse.w05.066"] = {
		"First rule: don't drop the weapon. Second rule: if you drop it, punch. There's no third rule; by then it's settled.",
		"Lose the weapon, keep the fight. Fists were the first weapons, and they never need sharpening.",
	},
	["cls.warrior.muse.w05.067"] = {
		"Every mage I meet asks why I don't just learn a spell. I ask why they don't just learn to take a punch.",
		"They tell me to study. I tell them to try getting up after a proper backhand. We both walk away unconvinced.",
	},
	["cls.warrior.muse.w05.068"] = {
		"In any crowd I can pick out the other fighters by the walk: shoulders square, weight low, eyes on the way out.",
		"You can tell someone who's held a line by how they stand in a doorway. Never quite in the middle of it.",
	},
	["cls.warrior.muse.w05.069"] = {
		"Cold mail against the skin before the day has properly started: the least heroic moment there is, and it comes every day.",
		"Nobody sings about pulling on armor that's been cold for hours. They should. It takes real courage.",
	},
	["cls.warrior.muse.w05.070"] = {
		"Stand behind me whenever you like. It's the safest place for a mile, and the view is mostly my back.",
		"If things turn ugly, get behind me. Don't thank me. Just don't wander off.",
		"Stay close. Close is where I can do something about it.",
	},
	["cls.warrior.muse.w05.071"] = {
		"Everyone who fights long enough loses someone beside them. I try not to think about who it will be. I fail at that most days.",
		"The line only holds if every place in it is filled. I think about the day one of those places is empty, and then I stop thinking about it.",
	},
	["cls.warrior.muse.w05.072"] = {
		"stands motionless for a long moment, weapon lowered, like a sentry who has forgotten what the watch was for.",
		"stands quite still, weapon at rest, the way old soldiers stand when there is nothing yet to stand against.",
	},
	["cls.warrior.muse.w05.073"] = {
		"hums a marching rhythm under {g:his|her} breath, tapping it out on {g:his|her} armor with one finger.",
		"drums a short marching beat on {g:his|her} own chest plate, then looks faintly embarrassed about it.",
	},
	["cls.warrior.muse.w05.074"] = {
		"I swore nothing to anyone grand. Just to myself: while I'm standing, nobody behind me gets hurt.",
		"My only vow is a short one: while I'm upright, whoever's behind me stays whole.",
	},
	["cls.warrior.muse.w05.075"] = {
		"Sweat dries, bruises fade, the edge goes dull and gets sharpened again. I like a life that mends.",
		"Everything in this trade wears down and gets mended: blades, straps, me. There's comfort in that.",
	},
	["cls.warrior.muse.w05.076"] = {
		"Stubbornness gets called courage when it works and stupidity when it doesn't. I try to make it work.",
		"Half of bravery is simply not knowing when to quit. The other half is knowing it, and staying anyway.",
	},
	["cls.warrior.muse.w05.077"] = {
		"Give me something to do. Standing about makes my shoulders itch.",
		"I'm no good at waiting. My arms keep asking what the plan is.",
	},
	["cls.warrior.muse.w05.078"] = {
		"My rage is a hound I've trained to come when called and lie down when told. Most days it listens.",
		"The fury isn't wild. I've spent a long time teaching it manners, and it has learned most of them.",
		"I don't let the anger off the leash between fights. It knows its time and waits for it.",
	},
	["cls.warrior.muse.w05.079"] = {
		"I didn't pick this trade for its comforts. It picked me for my thick skull, and it chose well.",
		"Some trades want a quick mind. Mine wanted a hard head and a long patience, and I had both to spare.",
	},
	["cls.warrior.muse.w05.080"] = {
		"Block, then answer. The best moment to strike is the one right after they've failed to hurt me.",
		"There's a sweet half-heartbeat after a blow glances off my guard. That's when I hit back hardest.",
	},
	["cls.warrior.muse.w05.081"] = {
		"When a foe slips aside, I don't curse. I take the gap it leaves and drive straight through it.",
		"A dodge is a promise to be off balance a moment later. I collect on those promises.",
	},
	["cls.warrior.muse.w05.082"] = {
		"Once in a long while I drop every caution at once. Nothing hurts more after, and nothing hits harder during.",
		"Pure recklessness, held for a few breaths: I strike like a falling tree and take blows like an open window.",
	},
	["cls.warrior.muse.w05.083"] = {
		"At some point along the road the weapon stopped being something I carry and became something I am.",
		"There was no single day I became a warrior. Just a slow pile of days until I noticed.",
	},
	["cls.warrior.muse.w05.084"] = {
		"Taking a foe's weapon away is the most polite thing I know how to do in a fight.",
		"A disarmed foe has to think again. Most of them don't like what they think.",
	},
	["cls.warrior.muse.w05.085"] = {
		"A shield's rim to the face interrupts almost anything. Spells, speeches, bad ideas.",
		"Someone starts chanting, I bring the edge of the shield around. Conversation over.",
	},
	["cls.warrior.pray.w05.001"] = {
		"Whoever keeps watch over those who fight: steady my arm, and keep the ones behind me standing.",
		"If anything listens, I don't ask to be spared. Only to fall last, once the others are safe.",
	},
	["cls.warrior.quest_complete.w05.001"] = {
		"A job finished is a weight set down. There's always another, but this one is off my back.",
		"One less thing owed to the world. I'll take the lighter pack.",
		"Set it down, then. The next load can wait until I've straightened up.",
	},
	["cls.warrior.quest_complete.w05.002"] = {
		"That's handled. Next?",
		"Consider it dealt with. Anything else need doing?",
		"There, sorted. I'm still here if you've got more.",
	},
	["cls.warrior.quest_complete.w05.003"] = {
		"accepts what is offered with a short grunt and a nod, already glancing toward the way out.",
		"takes the reward without ceremony, as a soldier takes rations.",
		"pockets whatever is given without counting it, which is its own kind of pride.",
	},
	["cls.warrior.quest_complete.w05.004"] = {
		"Nobody ever writes songs about the walk back. Pity. It's most of the job.",
		"The work itself is the short part. The rest is walking, waiting, and being thanked a bit awkwardly.",
	},
	["cls.warrior.quest_complete.w05.005"] = {
		"If anything else needs lifting, carrying or hitting, you know where to find me.",
		"Heavy lifting's my specialty. Light lifting too; I'm not proud.",
		"Need a door held, a crate moved, a pest removed? Same terms as today.",
	},
	["cls.warrior.quest_complete.w05.006"] = {
		"Every task I see through makes the next one easier to start. That's what the drills were for, I think.",
		"The trainers had me repeat the same strike a hundred times. They were teaching patience for days like this.",
	},
	["cls.warrior.quest_complete.w05.007"] = {
		"shifts the weight of {g:his|her} armor and lets out a breath held since the work began.",
		"brushes the dust of the errand from {g:his|her} armor with the flat of a hand.",
	},
	["cls.warrior.quest_complete.w05.008"] = {
		"My word's good. Tell anyone who asks.",
		"When I take a job, it gets done. That's the whole of my reputation.",
		"You can count on steel and on my word. Both held.",
	},
	["cls.warrior.quest_complete.w05.009"] = {
		"Whatever comes of it, some of it will go to the armorer. It always does.",
		"Half of any reward ends up mending what the work broke. Steel isn't cheap.",
		"Some of this goes to the whetstone, some to bread. The rest disappears, the way it always does.",
	},
	["cls.warrior.quest_complete.w05.010"] = {
		"Glad to help. Try not to need me again too soon.",
		"Done. If it comes back, so do I.",
	},
	["cls.warrior.quest_complete.w05.011"] = {
		"They thank me and go back to their lives. I go back to the road. Fair arrangement, mostly.",
		"A handshake, a few words, and they're already turning to the next worry. So am I.",
	},
	["cls.warrior.quest_complete.w05.012"] = {
		"stands a little straighter as the matter is closed, like a sentry relieved at the end of a long watch.",
		"squares {g:his|her} shoulders once the business is settled, as if reporting back to a commander.",
		"draws {g:himself|herself} up to full height, the closing of the account written plainly on {g:his|her} face.",
	},
	["cls.warrior.quest_complete.w05.013"] = {
		"Good work, if I say so myself. And I do.",
		"Not bad. I'd hire me again.",
		"Clean work. I'm almost impressed with myself.",
	},
	["cls.warrior.quest_complete.w05.014"] = {
		"My legs know exactly how far this one took me. My pride doesn't care.",
		"Sore feet, light heart. I've made worse trades.",
		"My boots carried me through this one. They deserve the reward more than I do.",
	},
	["cls.warrior.quest_complete.w05.015"] = {
		"Some jobs end with thanks, some with silence. Either way I clean the weapon and move on.",
		"I don't always know who I helped, in the end. I know I kept my end.",
	},
	["cls.warrior.quest_complete.w05.016"] = {
		"Another one done. Keep them coming; I don't tire easily.",
		"Is that it? I'd warmed up for something harder.",
		"Done and dusted. Anyone else need a strong arm?",
	},
	["cls.warrior.quest_complete.w05.017"] = {
		"allows {g:himself|herself} a small, crooked grin, then looks around quickly in case anyone noticed.",
		"cracks {g:his|her} knuckles one by one, the sound of a job well finished.",
		"stretches until {g:his|her} armor creaks, then lets out a contented sigh.",
	},
	["cls.warrior.quest_complete.w05.018"] = {
		"Each errand teaches the arms something and the head something else. Today the head learned more.",
		"Not every task needs the blade. I'm getting better at telling which ones do.",
	},
	["cls.warrior.quest_complete.w05.019"] = {
		"Done. Spare me the ceremony.",
		"That's that. Save the thanks for someone who needs them.",
		"Finished. Let's not make a fuss.",
	},
	["cls.warrior.quest_complete.w05.020"] = {
		"Some small corner of the world is a little better than before. That's enough to sleep on.",
		"I can't mend the whole world with a weapon. The piece in front of me, though, I can.",
	},
	["cls.warrior.quest_complete.w05.021"] = {
		"Tell your friends: reliable, sturdy, reasonably polite.",
		"If you're writing references, spell my name right.",
	},
	["cls.warrior.quest_complete.w05.022"] = {
		"wipes {g:his|her} palms on {g:his|her} thighs and lets {g:his|her} hands hang loose for once.",
		"rests a hand on the grip of {g:his|her} weapon, off duty for the space of a breath.",
	},
	["cls.warrior.quest_complete.w05.023"] = {
		"Finished. I'll remember the faces longer than the reward.",
		"The reward I'll spend. The look of whoever saw me come back, I'll keep.",
	},
	["cls.warrior.quest_complete.w05.024"] = {
		"Done and settled. Best two words I know.",
		"Settled. I like the sound of that.",
		"Done. Sweetest word in any language.",
	},
	["cls.warrior.quest_complete.w05.025"] = {
		"gives a short soldier's nod, the kind that means the account is square.",
		"turns away with the unhurried step of someone with nothing left owing.",
	},
	["cls.warrior.quest_progress.w05.001"] = {
		"Part of the way there. Same pace, same grip.",
		"Not finished, but closer. Closer is a direction I like.",
		"Some of it done. The rest won't take care of itself.",
	},
	["cls.warrior.quest_progress.w05.002"] = {
		"That's all of it. Time to report back.",
		"Everything they asked for. Let's go collect.",
		"That settles it. Back to whoever's waiting.",
	},
	["cls.warrior.quest_progress.w05.003"] = {
		"makes a mental tally, finds it short, and gets back to work without complaint.",
		"counts on {g:his|her} fingers, frowns at the number, and squares up to the rest.",
	},
	["cls.warrior.quest_progress.w05.004"] = {
		"That's the last of it. The walk back always feels shorter, though it never is.",
		"Done here. The return is the only stretch I don't mind.",
	},
	["cls.warrior.reputation_change.w05.001"] = {
		"They look at me differently now. Less like hired muscle, more like someone they can count on.",
		"A little more welcome than before. The work spoke for me; it usually does.",
		"Word gets around when you keep showing up. Good word, this time.",
	},
	["cls.warrior.rez.w05.001"] = {
		"The armor's heavier coming back than going down. Or maybe I left something behind.",
		"Up. Gear's all here, only a bit more battered. Death charges a fee, it seems.",
	},
	["cls.warrior.rezother.w05.001"] = {
		"There you are. Nothing good happened while you were gone.",
		"Back again. The view from down there can't have been much.",
		"Ah, back with us. Good. I was getting lonely at the front.",
	},
	["cls.warrior.rezother.w05.002"] = {
		"Take a breath and stay close to me. It won't happen twice.",
		"Stand behind me until your legs come back. I'll do the rest.",
		"Easy. Get your bearings. Nothing reaches you while I'm here.",
	},
	["cls.warrior.rezother.w05.003"] = {
		"I should have been between them and that blow. I'll stand closer next time.",
		"That blow landed while I was two steps away. It won't sit easy for a while.",
	},
	["cls.warrior.rezother.w05.004"] = {
		"offers a hand to the one just risen and hauls them upright without a word.",
		"plants {g:himself|herself} beside the one just returned, weapon ready, until the color comes back into their face.",
	},
	["cls.warrior.rezother.w05.005"] = {
		"Next time, let me take that one. I'm uglier already.",
		"Try to stay upright a bit longer. My nerves aren't made of iron.",
		"Good to have you back. Now stop doing that.",
	},
	["cls.warrior.thanks.w05.001"] = {
		"Thanks. Someday I'll stand in front of you and we'll call it even.",
		"Much obliged. Next fight, the first blow is mine to take for you.",
	},
	["cls.warrior.thanks.w05.002"] = {
		"Thank you. Don't make a habit of it; I'll go soft.",
		"My thanks. Not a word to the trainers.",
	},
	["cls.warrior.threat.w05.001"] = {
		"I'm wearing enough iron to sink a boat. Do you really think you'll get through it before I get through you?",
		"You'd have to cut through all this iron to reach me. I only need to reach you once.",
	},
	["cls.warrior.threat.w05.002"] = {
		"I've had a long day of being hit. I'd quite like to do the hitting for a change.",
		"Being hit is my trade. Hitting back is my pleasure. Pick which one you'd like to see.",
		"Taking blows is the job. Returning them is the part I enjoy. Don't make me enjoy myself.",
	},
	["cls.warrior.threat.w05.003"] = {
		"I don't need to be angry to do this. Don't make me angry anyway.",
		"I'm calm. Right now that's the most dangerous thing about me.",
	},
	["cls.warrior.threat.w05.004"] = {
		"Look at my stance. Now ask yourself if you've ever moved anyone who stood like this.",
		"See how I'm standing? People who stand like this don't get moved. They do the moving.",
		"Weight low, feet set. You'd sooner shift a gatepost.",
	},
	["cls.warrior.threat.w05.005"] = {
		"My whetstone's been bored all week. Don't give it a reason to cheer up.",
		"Everything I carry is freshly sharpened and none of it has been used today. Don't volunteer.",
	},
	["cls.warrior.threat.w05.006"] = {
		"Last warning, and I'm not good at warnings. I'm much better at the other thing.",
		"Words aren't my trade. I'm about to switch to the one that is.",
	},
	["cls.warrior.victory.w05.001"] = {
		"The rage lets go of my jaw last. It always does.",
		"Everything else unclenches first. The teeth take their time.",
		"Arms down, shoulders down, and still my jaw is set like a trap. It'll come round.",
	},
	["cls.warrior.victory.w05.002"] = {
		"pries {g:his|her} fingers off the grip one at a time, as though they belonged to someone else.",
		"opens and closes a cramped hand until the fingers agree to move again.",
	},
	["cls.warrior.victory.w05.003"] = {
		"I'd like a word with whoever designed these buckles. Several words.",
		"If one more buckle works loose mid-swing, I'm fighting in a sack next time.",
		"Every strap I own picked that moment to slip. I'll be having a talk with them.",
	},
	["cls.warrior.victory.w05.004"] = {
		"Odd. The armor weighs nothing while it's needed and twice as much the moment it isn't.",
		"In the fight I never feel the iron. Afterward it remembers every ounce.",
	},
	["cls.warrior.victory.w05.005"] = {
		"settles {g:his|her} shoulders back under the armor, the way one shifts a familiar load before the road.",
		"hitches the armor higher on {g:his|her} shoulders, finds the old balance, and stands easier for it.",
	},
	["cls.warrior.victory.w05.006"] = {
		"Nothing got past. That's the only part I'll be bragging about.",
		"Whatever it wanted, it didn't get it through me. Good.",
		"It came to get by me. It didn't. That's the whole report.",
	},
	["cls.warrior.victory.w05.007"] = {
		"The yard taught me the moves. Fights like that one teach me which ones matter.",
		"Posts and practice blades only go so far. That was the real lesson, and this time I passed it.",
	},
	["cls.warrior.victory.w05.008"] = {
		"Out of the stance. My knees have opinions about it, and they're all loud.",
		"Guard down. The knees are filing their complaints.",
	},
	["cls.warrior.victory.w05.009"] = {
		"finds a strap worked loose in the fight and buckles it one hole tighter than before.",
		"yanks a slipped buckle back into place and gives it a hard tug to make sure it stays.",
	},
	["cls.warrior.victory.w05.010"] = {
		"Settled. I'll take it plainly, the way it was fought.",
		"Done straight, no tricks either way. I'll sleep fine on that.",
	},
	["cls.warrior.victory.w05.011"] = {
		"My arm did that. I trained it to, so I can hardly blame it.",
		"All those hours teaching my body to do this, and it does it so well. I don't always like how well.",
	},
	["cls.warrior.victory.w05.012"] = {
		"That's what all the drills were for. Every last one of them.",
		"There it is. Every sore morning in the yard, paid back in one fight.",
		"Ha! The practice post never gave me a feeling like that.",
	},
	["cls.warrior.victory.w05.013"] = {
		"glances down at a fresh gouge in {g:his|her} armor and grunts, as if noting a debt to collect.",
		"runs a thumb along a new mark in the armor, and the look on {g:his|her} face says it will be remembered.",
	},
	["cls.warrior.victory.w05.014"] = {
		"And not one of my good straps broken. Today's a holiday.",
		"Everything's still attached. Armor, fingers, temper. Mostly temper.",
	},
	["cls.warrior.victory.w05.015"] = {
		"Each hit on the armor is still humming in my bones. It fades slower than the fight did.",
		"The blows I blocked are still buzzing up my arm. That's the part nobody warns you about.",
	},
	["cls.warrior.victory.w05.016"] = {
		"holds the weapon up and sights along its length, frowning at something only {g:he|she} can see.",
		"squints down the weapon with one eye shut, then gives a satisfied grunt.",
	},
	["cls.warrior.victory.w05.017"] = {
		"Did anyone take a blow that should have been mine? Look properly before you call it a win.",
		"The job was to be the one they hit. Check who else got hurt; that's my real score.",
	},
	["cls.warrior.victory.w05.018"] = {
		"All of you still upright? Good. Now, who's got a hand free for this buckle?",
		"Well held, all of you. I'd shake hands, but mine won't open yet.",
	},
	["cls.warrior.victory.w05.019"] = {
		"Good. Next time, give me a moment longer to grab their attention before you start.",
		"Fine work. One thing: let me land the first blow. It keeps their eyes where they belong.",
	},
	["cls.warrior.victory.w05.020"] = {
		"That's twice now you've died. I hope the second one takes.",
		"Whoever raised you can come and do it again. I'll be here.",
	},
	["cls.warrior.victory.w05.021"] = {
		"It only had teeth and hunger. I had iron and training. Not much of a contest, when I think about it.",
		"Fangs on one side, armor on the other. It never had a fair chance, and I'm not proud of it.",
	},
	["cls.warrior.victory.w05.022"] = {
		"Trained, armed, and on the wrong side of me. I'd have liked to know where they learned that parry.",
		"Good footwork, for a while. Some sergeant somewhere would have been proud of them.",
	},
	["cls.warrior.victory.w05.023"] = {
		"Back to whatever it was before something made it angry. I know the feeling.",
		"Just stuff again. Stone, water, whatever it was. Hard to gloat over a puddle.",
	},
	["cls.warrior.victory.w05.024"] = {
		"Scrap. Someone will want the gears; I just want my hearing back.",
		"That's the last of its springs. Somebody bring a broom, or a tinker.",
	},
	["cls.warrior.victory.w05.025"] = {
		"Gone back where it came from, or nowhere at all. Either suits me.",
		"Whatever pit spat it out can have it back. I've no use for the pieces.",
	},
	["cls.warrior.victory.w05.026"] = {
		"Won. Don't ask me to bow; I'm not sure I'd come back up.",
		"I'll take the win and a long sit, in whichever order my legs choose.",
	},
	["cls.warrior.victory.w05.027"] = {
		"Barely a mark on me. The armor did the work; I'll take the credit.",
		"Clean. The iron took everything you had and asked for more.",
	},
	["cls.warrior.victory.w05.028"] = {
		"I did it! I mean, of course I did it. That was entirely expected.",
		"Ha! Just the way they drilled it into me. Well, close enough.",
	},
	["cls.warrior.victory.w05.029"] = {
		"Once that would have taken everything I had. Now it only took most of it. Slow progress is still progress.",
		"The fights don't get easier. I just get harder to finish.",
	},
	["cls.warrior.victory.w05.030"] = {
		"Whatever that was, it'll want a stitch or two. Me, I mean, not it.",
		"Someone's getting a sore arm tomorrow, and it's not the one lying down.",
		"My shoulder will be sending me letters about this for days.",
	},
	["cls.warrior.victory.w05.031"] = {
		"The fury doesn't want to leave. I walk it in a little circle, like a horse after a hard run.",
		"It's still up there, the heat, looking for something else to hit. Easy. Easy. Nothing left.",
	},
	["cls.warrior.victory.w05.032"] = {
		"takes one deliberate step back, then another, before letting the guard drop the last inch.",
		"keeps the weapon up for a count of three after the end, out of a habit drilled too deep to break.",
	},
	["cls.warrior.victory.w05.033"] = {
		"Hard work, done properly. That's all the glory I need.",
		"Not pretty, but sound. Like a good wall.",
		"Built to last, that fight. Nothing fancy in it, nothing wasted.",
	},
	["cls.warrior.victory.w05.034"] = {
		"Somewhere in that fight I made a noise I'd rather nobody heard. I'm choosing to believe nobody did.",
		"I'm fairly sure I shouted something halfway through. I'm fairly sure it wasn't words.",
	},
	["cls.warrior.victory.w05.035"] = {
		"squats on {g:his|her} heels for a moment, weapon across the knees, and lets the heart slow down.",
		"sits down right where the fight ended, weapon across {g:his|her} lap, and gives the heart a moment to slow.",
	},
	["cls.warrior.victory.w05.036"] = {
		"And the armor wins again. Undefeated, that armor.",
		"Remind me to thank the smith. Whoever it was earned it today.",
		"I'd buy the armor a drink if it could hold one.",
	},
	["cls.warrior.victory.w05.037"] = {
		"Plant, swing, don't stop. Simplest lesson in the world, and it works every time.",
		"Ha! Straight through. The only way I know.",
	},
	["cls.warrior.victory.w05.038"] = {
		"raises the weapon in a brief, stiff salute toward the fallen, then turns away without ceremony.",
		"touches the weapon to {g:his|her} brow, a small soldier's courtesy, and lowers it.",
	},
	["cls.warrior.victory.w05.039"] = {
		"Afraid at the start, steady by the end. I'll settle for that ratio.",
		"It always begins with my stomach in knots and ends with my hands steady. I've stopped minding the first half.",
	},
	["cls.warrior.victory.w05.040"] = {
		"Good. Now for the boring bit: oil, rag, and not wincing where anyone can see.",
		"Now the quiet part: finding out what hurts without letting it show.",
	},
	["cls.warrior.victory.w05.041"] = {
		"That's what the armor's for, and that's what I'm for. Both did the job.",
		"Iron held, and so did I. Neither of us was made to do otherwise.",
	},
	["cls.warrior.victory.w05.042"] = {
		"Now the small hurts come out to be counted. A wrist, a shin, something in the back. Fine. Fine.",
		"The little aches wait politely until the end, then all speak at once.",
		"Nothing broken. Plenty of things with complaints to file.",
	},
	["cls.warrior.victory.w05.043"] = {
		"checks the weapon's grip wrapping, finds it slick, and wipes it dry against {g:his|her} thigh.",
		"rewinds the loosened binding on {g:his|her} weapon's grip, tight and neat, before anything else.",
	},
	["cls.warrior.victory.w05.044"] = {
		"Not my finest form. Still counts.",
		"Ugly, but it counts. Nobody pays extra for style.",
		"If anyone was keeping score for elegance, I lost. Luckily nobody was.",
	},
	["cls.warrior.victory.w05.045"] = {
		"For a moment there I was nothing but the next swing. I could get used to that. I probably already have.",
		"No past, no plans, nothing but the next blow. It's the cleanest I ever feel.",
	},
	["cls.warrior.victory.w05.046"] = {
		"Well, that loosened me up. I feel almost limber.",
		"Good exercise, that. Better than an hour at the post.",
		"Warmed up nicely. Shame it's over.",
	},
	["cls.warrior.battle.w28.closing.001"] = {
		"The first second decides who chases and who's chased. Be the one chasing.",
		"Whoever moves first sets the pace. Set it.",
	},
	["cls.warrior.battle.w28.closing.002"] = {
		"covers the ground in one hard straight line and arrives like a dropped anvil.",
		"crosses the distance in a burst and stops it against the foe.",
	},
	["cls.warrior.battle.w28.closing.003"] = {
		"The rush pays for itself. I arrive with a little fury already in hand.",
		"Run in hard and the anger comes along for the ride. Never waste the arrival.",
	},
	["cls.warrior.battle.w28.closing.004"] = {
		"Clear a space! Arriving at speed!",
		"Mind out! I don't stop well!",
	},
	["cls.warrior.battle.w28.closing.005"] = {
		"growls something low and ugly at the foe, and the foe seems to shrink from it a little.",
		"lets out a deep, sour snarl, and the foe's first answer comes weaker for it.",
	},
	["cls.warrior.battle.w28.closing.006"] = {
		"Give me a count of three on it before anyone else joins in.",
		"Mine for three counts. Then it's everyone's.",
	},
	["cls.warrior.battle.w28.closing.007"] = {
		"Whatever goes for the healer, that one's mine.",
		"Anything that runs at the healer meets me halfway.",
	},
	["cls.warrior.battle.w28.closing.008"] = {
		"Watch what I hit first. That's the one we finish.",
		"Follow my first blow. Whatever it lands on, everyone piles on.",
	},
	["cls.warrior.battle.w28.closing.009"] = {
		"steps out ahead of the others so the first thing the foe sees is {g:him|her}.",
		"moves to the front, making sure {g:his|hers} is the first face the foe finds.",
	},
	["cls.warrior.battle.w28.closing.010"] = {
		"picks out the nearest threat to the others and steps across its path before it has chosen anyone.",
		"cuts in front of whatever is heading for the rest, before it can pick.",
	},
	["cls.warrior.battle.w28.closing.011"] = {
		"Everybody hold. Let it come to me, then let it regret coming.",
		"Stay put, all of you. It's coming my way; I'll make it sorry.",
	},
	["cls.warrior.battle.w28.closing.012"] = {
		"Not the biggest. The closest. Every step I don't take is a blow I get to land.",
		"Hit what's near first. Distance is paid for in swings.",
	},
	["cls.warrior.battle.w28.closing.013"] = {
		"If there's more than one, pick one. Everything else is noise until it falls.",
		"One target. The rest can wait their turn and shout meanwhile.",
	},
	["cls.warrior.battle.w28.closing.014"] = {
		"You, the one giving orders. You first.",
		"The loud one. Yes, the one pointing. I'll start there.",
	},
	["cls.warrior.battle.w28.closing.015"] = {
		"Whatever it's muttering, it won't finish if I'm there first.",
		"Hands moving, lips moving. Get there before either stops.",
	},
	["cls.warrior.battle.w28.closing.016"] = {
		"If it shoots, it wants me far off. So: near.",
		"If it fights from afar, close. If it fights close, closer.",
	},
	["cls.warrior.battle.w28.closing.017"] = {
		"closes the last yards in three long strides and lets the third become the blow.",
		"takes three strides in and makes the last of them the strike.",
	},
	["cls.warrior.battle.w28.closing.018"] = {
		"says nothing on the way in and a great deal on arrival.",
		"comes in without a word and arrives with a yell.",
	},
	["cls.warrior.battle.w28.closing.019"] = {
		"takes one look at the foe, one at the ground between, and none at anything else.",
		"glances at the foe, then at the footing between, and sees nothing more.",
	},
	["cls.warrior.battle.w28.closing.020"] = {
		"The ground between is the only map that matters now. Read it fast.",
		"Dip, slope, loose stone. Read the footing in one sweep and go.",
	},
	["cls.warrior.battle.w28.closing.021"] = {
		"kicks something loose out from under {g:his|her} front foot without looking down.",
		"scuffs the footing clear with one boot, eyes never leaving the foe.",
	},
	["cls.warrior.battle.w28.closing.022"] = {
		"No warning, no polite word. This is the polite word.",
		"Consider this your only courtesy.",
	},
	["cls.warrior.battle.w28.closing.023"] = {
		"Ready or not. I stopped asking a long way back.",
		"Ready? Doesn't matter. Here it comes.",
	},
	["cls.warrior.battle.w28.closing.024"] = {
		"No speeches. I left them all at the last inn.",
		"A speech? Sorry, I only brought the weapon.",
	},
	["cls.warrior.battle.w28.closing.025"] = {
		"The quiet before contact gets shorter every time. Or I get quicker. Same thing.",
		"Less and less pause before I swing. I don't know when that happened.",
	},
	["cls.warrior.battle.w28.closing.026"] = {
		"Two meet, and one steps forward. Fights began that way long before anyone kept count.",
		"One comes on, one stands. That's how it has always started.",
	},
	["cls.warrior.battle.w28.closing.027"] = {
		"lowers the weapon to point at the foe for one still moment, the oldest challenge there is, and then comes.",
		"levels the weapon at the foe, holds it there a beat, and comes.",
	},
	["cls.warrior.battle.w28.closing.028"] = {
		"I give you fair warning: I'm coming, and I don't stop.",
		"Warning given. That's all the ceremony you get.",
	},
	["cls.warrior.battle.w28.closing.029"] = {
		"Now. Right now. Not one moment later.",
		"This instant. Not the next one.",
	},
	["cls.warrior.battle.w28.closing.030"] = {
		"goes in with the first blow already half thrown, as if the swing had started several paces back.",
		"starts the swing while still two strides out, timing it to land on arrival.",
	},
	["cls.warrior.battle.w28.closing.031"] = {
		"Rage at nothing, foe at full strength. The worst numbers of the fight, and they're the first ones.",
		"At the start it has everything and I have nothing to burn. Change that quickly.",
	},
	["cls.warrior.battle.w28.closing.032"] = {
		"Oh, you've chosen me. Bold. Wrong, but bold.",
		"Of all the things to pick a fight with. Brave choice.",
	},
	["cls.warrior.battle.w28.closing.033"] = {
		"Face this way! I'm the fight you're having now.",
		"Eyes front. I'm what's happening to you.",
	},
	["cls.warrior.battle.w28.closing.034"] = {
		"plants the front foot with a stamp that is half balance and half announcement.",
		"stamps the lead foot down once, firmly, like a seal on a letter.",
	},
	["cls.warrior.battle.w28.closing.035"] = {
		"Knees soft. Stiff legs are how the opening knock puts you on your back.",
		"Bend a little. A locked knee is a gift to whatever hits it.",
	},
	["cls.warrior.battle.w28.closing.036"] = {
		"rolls the weapon once in {g:his|her} hands to find the balance point, without looking.",
		"turns the weapon a quarter in the grip until it sits right, eyes on the foe.",
	},
	["cls.warrior.battle.w28.closing.037"] = {
		"Oh, good. Company.",
		"Visitors. How nice. I'll see you out.",
	},
	["cls.warrior.battle.w28.closing.038"] = {
		"puts the opening stroke not at the foe but at its guard, to see what it does with it.",
		"aims the opener at the foe's defense rather than the foe, testing.",
	},
	["cls.warrior.battle.w28.closing.039"] = {
		"Close enough to shake hands. Too bad for you.",
		"Arm's length. My favorite distance.",
	},
	["cls.warrior.battle.w28.closing.040"] = {
		"Two strides. Everything else can wait two strides.",
		"The whole day comes down to the next couple of paces.",
	},
	["cls.warrior.battle.w28.closing.041"] = {
		"Too much for me at range, maybe. Up close is a different conversation.",
		"You outmatch me. So I'll not give you room to show it.",
	},
	["cls.warrior.battle.w28.closing.042"] = {
		"Easy, now. A light blow will do, if it's clean.",
		"No need for a big swing here. A clean one will do.",
	},
	["cls.warrior.battle.w28.closing.043"] = {
		"Not one to rush. Walk in. Walk in like you mean to stay.",
		"This one gets the slow approach. Measured steps, guard up the whole way.",
	},
	["cls.warrior.battle.w28.closing.044"] = {
		"It'll come in low and quick. Meet it low.",
		"Low and fast, that kind. Drop the guard down to meet it.",
	},
	["cls.warrior.battle.w28.closing.045"] = {
		"Stiff joints on both sides, then. First one limbered up wins.",
		"You've waited a long while. I won't keep you waiting longer.",
	},
	["cls.warrior.battle.w28.closing.046"] = {
		"Whatever makes it tick, the opener goes into the works.",
		"Gears somewhere in there. Find the loud part and hit it.",
	},
	["cls.warrior.battle.w28.closing.047"] = {
		"shortens {g:his|her} grip on the weapon by a hand's width, ready for close work.",
		"chokes up on the weapon a little, trading reach for control.",
	},
	["cls.warrior.battle.w28.closing.048"] = {
		"lets the weapon hang loose for a stride, then two, and only brings it up on the last pace.",
		"keeps the weapon low and lazy until the final step, then not lazy at all.",
	},
	["cls.warrior.battle.w28.closing.049"] = {
		"comes on at a walk that turns into a jog that turns into something much harder to stop.",
		"walks, then trots, then becomes a problem.",
	},
	["cls.warrior.battle.w28.closing.050"] = {
		"angles the approach a little to one side, so the foe has to turn to meet it.",
		"comes in off the straight line, making the foe turn and set again.",
	},
	["cls.warrior.battle.w28.closing.051"] = {
		"Everything favors one side. Find out which, and come from the other.",
		"Watch which side it guards. Arrive on the one it doesn't.",
	},
	["cls.warrior.battle.w28.closing.052"] = {
		"The last three strides are where it gets a free swing. Make them short ones.",
		"Most of the danger lives in the final few paces. Cross them small and fast.",
	},
	["cls.warrior.battle.w28.closing.053"] = {
		"Mind your front. I'm about to be in it.",
		"Clear your front. I'll be occupying it shortly.",
	},
	["cls.warrior.battle.w28.closing.054"] = {
		"Head down, eyes up. Never the other way round.",
		"Chin low, gaze high, and keep coming.",
	},
	["cls.warrior.battle.w28.closing.055"] = {
		"tucks {g:his|her} chin down behind the collar of the armor and comes on with only the eyes showing above it.",
		"sinks the chin into the armor's collar and advances, eyes just over the rim.",
	},
	["cls.warrior.battle.w28.closing.056"] = {
		"shifts the weapon from carrying to fighting in one turn of the wrist, the way a carter shifts a load.",
		"turns the wrist once, and the weapon goes from luggage to threat.",
	},
	["cls.warrior.battle.w28.closing.057"] = {
		"Choose with the eyes, then forget the eyes. The feet already know where they're going.",
		"Look once. After that, let the legs do the finding.",
	},
	["cls.warrior.battle.w28.closing.058"] = {
		"Stand where you are. I'll come to you; save your legs.",
		"Don't trouble yourself. I'll do the walking.",
	},
	["cls.warrior.battle.w28.closing.059"] = {
		"brings the opening blow down from high, the full length of the arm behind it.",
		"starts with a long overhead stroke and every ounce put into it.",
	},
	["cls.warrior.battle.w28.closing.060"] = {
		"opens not with the edge but with a short jab of the weapon's butt, and only then swings in earnest.",
		"starts with a rude shove of the weapon's end, then the real swing.",
	},
	["cls.warrior.battle.w28.closing.061"] = {
		"First touch tells me everything: how heavy it is, how quick, how much it minds being hit.",
		"One exchange and I know its weight and its speed. The rest is sums.",
	},
	["cls.warrior.battle.w28.closing.062"] = {
		"Here's the opening move. I only know the one.",
		"My whole opening, right here. It isn't subtle.",
	},
	["cls.warrior.battle.w28.foe.001"] = {
		"You don't care about rank or banners. Neither do I, right now.",
		"Nothing personal, I know. You're hungry, or I walked into your patch.",
		"Rank, coin, oaths: none of it means a thing to you. Fair enough.",
	},
	["cls.warrior.battle.w28.foe.002"] = {
		"No bluffing in an animal. Every lunge is the real one.",
		"Watch where it puts its weight. The spring always starts from there.",
		"It hides nothing. When it comes, all of it comes.",
	},
	["cls.warrior.battle.w28.foe.003"] = {
		"lowers the weapon a hand's width, level with the animal's eyes, and waits for it to spring.",
		"drops to the height of the beast's eyes and lets it choose the moment.",
	},
	["cls.warrior.battle.w28.foe.004"] = {
		"Shoo. No? Fine. I did ask.",
		"Last chance to wander off. You won't, will you. They never do.",
		"Go on, off you go. No? Then don't say I didn't offer.",
	},
	["cls.warrior.battle.w28.foe.005"] = {
		"It's only defending the ground it knows. I'm the stranger here, and I'm still not leaving.",
		"I'm the trespasser. That changes nothing about the next minute.",
	},
	["cls.warrior.battle.w28.foe.006"] = {
		"Drop it and run. I'll count to none.",
		"Put that down and walk away. No? You'd have surprised me.",
		"Lay it on the ground and go. I won't look. I'll pretend not to.",
	},
	["cls.warrior.battle.w28.foe.007"] = {
		"Eyes on my feet, not my weapon. Someone taught this one properly.",
		"It's reading my stance the way I'm reading its. Whoever reads faster wins this.",
	},
	["cls.warrior.battle.w28.foe.008"] = {
		"watches the foe's free hand, not the weapon.",
		"keeps one eye on the foe's empty hand, the way one watches for a hidden knife.",
		"pays the weapon little mind and studies the other hand instead, the quiet one.",
	},
	["cls.warrior.battle.w28.foe.009"] = {
		"Call your friends, go on. Saves me finding them later.",
		"Shout for help. I'll wait. No, I won't.",
		"Whistle them up. I've time for a crowd.",
	},
	["cls.warrior.battle.w28.foe.010"] = {
		"Two arms, two legs, a face. They always look more like me than I'd like.",
		"A face, a voice, fear in the eyes. The ones like me are the hardest to begin on.",
	},
	["cls.warrior.battle.w28.foe.011"] = {
		"Yield now and keep your teeth. Later the offer gets worse.",
		"You can still give up. In a moment that stops being true.",
	},
	["cls.warrior.battle.w28.foe.012"] = {
		"Dead eyes give nothing away. Watch the joints instead.",
		"No fear in it. Fear gives a foe away, and this one gives nothing.",
	},
	["cls.warrior.battle.w28.foe.013"] = {
		"wrinkles {g:his|her} nose at the grave-smell and steps into it anyway.",
		"walks into the stale reek of old earth without slowing.",
		"lets the tomb-stink wash over {g:him|her} and does not give it a step.",
	},
	["cls.warrior.battle.w28.foe.014"] = {
		"Lie down. You've had the practice.",
		"Back in the ground with you. You know the way.",
		"Stay down this time. Make an effort.",
	},
	["cls.warrior.battle.w28.foe.015"] = {
		"No pain to slow it. Then I take it apart instead.",
		"It doesn't feel pain, so pain won't stop it. Only breaking will.",
		"Hurting it is pointless. Undo it, piece by piece, until nothing stands.",
	},
	["cls.warrior.battle.w28.foe.016"] = {
		"Back to your pit. I'll see you to the door.",
		"Whatever hole you came from, you're going back in pieces.",
		"Out of whatever dark you crawled from, and straight back into it.",
	},
	["cls.warrior.battle.w28.foe.017"] = {
		"It wants me afraid; that's the meal. I won't serve it.",
		"Don't listen to it. Whatever it says, it says to get into the head first.",
		"Fear is what it feeds on. Then starve it.",
	},
	["cls.warrior.battle.w28.foe.018"] = {
		"spits to one side, as if to clear a taste the demon left in the air.",
		"sets {g:his|her} jaw against the sulfur stink and comes on.",
	},
	["cls.warrior.battle.w28.foe.019"] = {
		"I make no bargains. I've nothing you can buy.",
		"Offer me anything you like. I've only one answer, and it's heavy.",
		"Keep your promises. I've heard better from a merchant.",
	},
	["cls.warrior.battle.w28.foe.020"] = {
		"Go back to being rocks. Or a puddle. I'm not fussy.",
		"Back to what you were: stone, wave, flame. Your pick.",
		"I'll put you back on the ground where you belong. In bits.",
	},
	["cls.warrior.battle.w28.foe.021"] = {
		"squints at the thing's shifting shape, picking a center to aim at.",
		"searches the churning mass for anything like a middle, then commits to one.",
	},
	["cls.warrior.battle.w28.foe.022"] = {
		"No eyes to read, no feet to watch. I'll have to learn it with the edge.",
		"Nothing about it says where it'll go. Then find out the hard way.",
		"It has no face to give it away. Hit it and see what it does.",
	},
	["cls.warrior.battle.w28.foe.023"] = {
		"Whatever you're made of, it splits.",
		"Fire, stone or water: hit anything hard enough and it scatters.",
	},
	["cls.warrior.battle.w28.foe.024"] = {
		"Its knees are at my eye level. Good. Start there.",
		"Everything that matters is out of reach. The legs aren't.",
		"Don't look up. Up is where the trouble comes from. Work low.",
	},
	["cls.warrior.battle.w28.foe.025"] = {
		"Down here! No, lower. Keep looking.",
		"I know, I'm small. Small things get underfoot, and they bite.",
		"Mind your feet. I'm the bit you keep stepping over.",
	},
	["cls.warrior.battle.w28.foe.026"] = {
		"tips {g:his|her} head back to take in the whole height of it, then looks down to the ankles and keeps looking there.",
		"looks up once, all the way up, then fixes on the nearest ankle.",
	},
	["cls.warrior.battle.w28.foe.027"] = {
		"Look down on me all you like. I'm the one coming up.",
		"Proud thing. Pride has a soft spot like everything else.",
		"Scorn me, go on. Scorn never turned an edge.",
	},
	["cls.warrior.battle.w28.foe.028"] = {
		"Watch the head. When it draws back, get beside it, never in front.",
		"The jaws tell me everything. Stay off the line of the mouth.",
		"Never stand where the mouth points. Beside, always beside.",
	},
	["cls.warrior.battle.w28.foe.029"] = {
		"listens for a moment to the grind of the thing's gears, as if counting the beat of its swings.",
		"tilts {g:his|her} head at the clank and whir, timing the machine.",
	},
	["cls.warrior.battle.w28.foe.030"] = {
		"Somebody built you. I'll be the one filing the complaint.",
		"Whoever put you together skipped the part about fear. Shame. It's useful.",
		"Built, not born. So you've a maker to blame. I've only me.",
	},
	["cls.warrior.battle.w28.foe.031"] = {
		"Same swing, same timing. Find the gap in the loop.",
		"It repeats. Machines always repeat. Learn the pattern and step into the hole.",
		"Count its beats. On the gap, step in.",
	},
	["cls.warrior.battle.w28.foe.032"] = {
		"Whatever it is, it's already decided. So have I.",
		"No time to wonder what it is. It's here; that's enough.",
	},
	["cls.warrior.battle.w28.foe.033"] = {
		"You and me, then. I know which way I'm betting.",
		"You or me. I've a preference.",
		"A pair, then. Fine company, for a short while.",
	},
	["cls.warrior.battle.w28.foe.034"] = {
		"studies the foe for the space of a single step, then stops studying.",
		"takes the foe's measure in one long look, top to bottom.",
		"runs a glance over the foe, head to ground, and is done looking.",
	},
	["cls.warrior.battle.w28.foe.035"] = {
		"Everything that fights leans on one strength. Find it. Take it.",
		"Every foe has one thing it's proud of. Find that, and take it away.",
	},
	["cls.warrior.battle.w28.foe.036"] = {
		"I don't need to know what you are. Only where you are.",
		"What you are, I couldn't care less. Where you are is the problem.",
		"Your name, your kind, your reasons: keep them. Just stand still.",
	},
	["cls.warrior.battle.w28.foe.037"] = {
		"It came at me first. Easier, somehow, when it starts it.",
		"It chose this. I only have to finish the job.",
	},
	["cls.warrior.battle.w28.foe.038"] = {
		"goes quiet and still, every sense pointed at the foe.",
		"falls silent, and the whole of {g:his|her} attention narrows onto the thing in front.",
	},
	["cls.warrior.battle.w28.foe.039"] = {
		"A pleasure. A short one.",
		"Hello. Goodbye. Let's skip the middle.",
		"Charmed. Don't get attached.",
	},
	["cls.warrior.battle.w28.foe.040"] = {
		"No hatred. Hatred aims badly.",
		"Hating this foe would only slow me. Hate swings wide and leaves the door open.",
	},
	["cls.warrior.battle.w28.foe.041"] = {
		"Show me your best move first. It's only polite.",
		"Go on, your finest trick. I'll allow you one.",
		"Lead off, then. I'd like to see what I'm answering.",
	},
	["cls.warrior.battle.w28.foe.042"] = {
		"gives the foe one curt nod and raises the weapon.",
		"squares up and nods to the foe, short and civil, as one nods to a stranger on a narrow bridge.",
	},
	["cls.warrior.battle.w28.foe.043"] = {
		"edges sideways, keeping the foe's reach on {g:his|her} armored side.",
		"circles half a step to the left, putting the foe's stronger side where it can do the least harm.",
	},
	["cls.warrior.battle.w28.foe.044"] = {
		"Pick a spot. I'll put you in it.",
		"Choose where you'd like to fall. I'll take you there myself.",
		"Wherever you land, I chose it first.",
	},
	["cls.warrior.battle.w28.foe.045"] = {
		"Trouble, are you? I brought some of my own.",
		"You're trouble. Good. So am I.",
		"More trouble. Lucky I packed extra.",
	},
	["cls.warrior.battle.w28.foe.046"] = {
		"looks the foe over the way a carpenter looks over a beam: where's the grain, where's the knot.",
		"eyes the foe like timber to be split, hunting for the grain.",
	},
	["cls.warrior.battle.w28.foe.047"] = {
		"Everything that fights wants something. This one wants through me.",
		"It wants something: food, ground, my hide. I want it out of the way.",
	},
	["cls.warrior.battle.w28.foe.048"] = {
		"I'm sorry it's you. It was always going to be someone.",
		"Nothing against you. It was your turn, that's all.",
		"Of everything I could have met, it's you. Bad luck for one side.",
	},
	["cls.warrior.battle.w28.foe.049"] = {
		"notes how the foe moves, the weight, the lean, and adjusts the grip to match.",
		"answers the foe's lean with one of {g:his|her} own.",
	},
	["cls.warrior.battle.w28.foe.050"] = {
		"Everything has a blind side. Find this one's.",
		"Whatever its kind, it has a front and a back. I want the back.",
	},
	["cls.warrior.battle.w28.foe.051"] = {
		"Talking's off the table, then. Fine by me.",
		"Let's settle this like reasonable creatures. Badly.",
		"No parley, then. Shame. I'm a terrible talker anyway.",
	},
	["cls.warrior.battle.w28.foe.052"] = {
		"Teeth, claws, iron, fire: bring whatever you fight with.",
		"Come at me with all of it. Hold nothing back for later.",
	},
	["cls.warrior.battle.w28.foe.053"] = {
		"picks out the foe's weak side at once and drifts toward it.",
		"drifts toward whichever side the foe seems to favor least.",
		"finds the side the foe guards worst and slides that way, unhurried.",
	},
	["cls.warrior.battle.w28.foe.054"] = {
		"It knows nothing about me. Spend that quickly.",
		"Whatever it is, it has never seen me fight. That's my one advantage, and it wears off fast.",
	},
	["cls.warrior.battle.w28.foe.055"] = {
		"Nothing personal. Well. A little personal, now.",
		"I had nothing against you a moment ago.",
	},
	["cls.warrior.battle.w28.foe.056"] = {
		"regards the foe with the flat patience of someone queuing at a smithy.",
		"considers the foe without hurry, like the next chore on a long list.",
	},
	["cls.warrior.battle.w28.foe.057"] = {
		"Don't look at the whole of it. Look at the part that will hit you.",
		"Ignore the size. Watch the part that moves first.",
	},
	["cls.warrior.battle.w28.foe.058"] = {
		"You're in a hurry. I'm not. Guess who sets the pace.",
		"Slow down. You'll get here. I'm not going anywhere.",
	},
	["cls.warrior.battle.w28.foe.059"] = {
		"keeps the weapon's line on the foe, whichever way it turns.",
		"tracks the foe with the head of the weapon, never letting it drift off line.",
	},
	["cls.warrior.battle.w28.foe.060"] = {
		"Ugly. To be fair, I'm not at my best either.",
		"Not a pretty sight. Then again, nobody's painting me either.",
	},
	["cls.warrior.battle.w28.foe.061"] = {
		"{target}. Doesn't sound so terrible out loud.",
		"{target}: so that's who I'm dealing with.",
	},
	["cls.warrior.battle.w28.foe.062"] = {
		"{target}. Knowing what to call it doesn't make it smaller.",
		"{target}: a name, not a reason to be afraid.",
	},
	["cls.warrior.battle.w28.hold.001"] = {
		"This patch of ground is spoken for.",
		"I stand here. That's the whole of my argument.",
		"Ground's taken. Find your own.",
	},
	["cls.warrior.battle.w28.hold.002"] = {
		"Weight on the balls of the feet, not the heels. Heels are for walking away.",
		"Off the heels. Nobody ever held anything standing on their heels.",
	},
	["cls.warrior.battle.w28.hold.003"] = {
		"sets the back foot a half-step wider and stops moving altogether.",
		"goes still from the knees down, as though the ground had taken hold of {g:his|her} boots.",
	},
	["cls.warrior.battle.w28.hold.004"] = {
		"Keep me between you and it. That's the only rule.",
		"One rule: I stay in the middle. Arrange yourselves around that.",
	},
	["cls.warrior.battle.w28.hold.005"] = {
		"Don't chase. Let it come to the guard. The guard is where I'm strongest.",
		"Chasing is how lines open up. Stay. Make it come here.",
		"Stay home, feet. Let it come visiting.",
	},
	["cls.warrior.battle.w28.hold.006"] = {
		"steps sideways to close the gap between {g:himself|herself} and the nearest companion, guard up.",
		"moves to stand squarely in front of the others before the first blow lands.",
	},
	["cls.warrior.battle.w28.hold.007"] = {
		"I'm not going anywhere. I paid good coin for these boots.",
		"Move me? People have tried. The boots are still where they were.",
		"These boots stay put. The rest of me agrees.",
	},
	["cls.warrior.battle.w28.hold.008"] = {
		"Everything that gets past me lands on someone softer. So nothing gets past.",
		"Nobody behind me gets touched. I said it; now I keep it.",
	},
	["cls.warrior.battle.w28.hold.009"] = {
		"brings the weapon up to a high guard and holds it there, patient as a boundary stone.",
		"raises the guard and simply waits, the stillest thing in sight.",
	},
	["cls.warrior.battle.w28.hold.010"] = {
		"Stay in my lee. It's the cheapest armor going.",
		"Work from the cover of my back. Step out of it and you're on your own.",
	},
	["cls.warrior.battle.w28.hold.011"] = {
		"Whatever this costs, it costs me first. That's the job.",
		"If something has to break here, let it break on me and not behind me.",
	},
	["cls.warrior.battle.w28.hold.012"] = {
		"keeps {g:his|her} elbows tucked and the guard tight, refusing every opening the foe offers.",
		"ignores a feint without so much as a twitch, guard unmoved.",
	},
	["cls.warrior.battle.w28.hold.013"] = {
		"Go around, if you can find an around.",
		"There's a long way round. It goes through me as well.",
		"Every road past here runs through this spot. I'm the spot.",
	},
	["cls.warrior.battle.w28.hold.014"] = {
		"Mind your flanks; the front is mine.",
		"You watch the sides. The front's taken, by me.",
	},
	["cls.warrior.battle.w28.hold.015"] = {
		"takes the narrowest spot between the foe and the others.",
		"angles toward the foe so that anything coming for the others has to come through {g:him|her} first.",
	},
	["cls.warrior.battle.w28.hold.016"] = {
		"The urge to step back always comes. Notice it. Don't take the step.",
		"The feet want to retreat. Let them want.",
	},
	["cls.warrior.battle.w28.hold.017"] = {
		"I'll be right here. Take your time. Actually, don't.",
		"Come whenever you like. I'm not leaving.",
	},
	["cls.warrior.battle.w28.hold.018"] = {
		"touches the weapon's edge to the ground once before raising it, as if marking a boundary.",
		"scrapes a short line across the ground with the weapon's tip and steps up to it.",
	},
	["cls.warrior.battle.w28.hold.019"] = {
		"Do the clever things. I'll do the standing.",
		"You lot handle the fancy work. I'm on standing-still duty.",
	},
	["cls.warrior.battle.w28.hold.020"] = {
		"Quiet hands. Quiet feet. Let it be the one making noise.",
		"Calm is a guard too. Keep it up.",
	},
	["cls.warrior.battle.w28.hold.021"] = {
		"shifts half a pace to cover a companion's open side without taking {g:his|her} eyes off the foe.",
		"edges back into line beside the others, guard joined to theirs.",
	},
	["cls.warrior.battle.w28.hold.022"] = {
		"I don't need to win. I need to not move. Those are different.",
		"Winning's optional. Staying put isn't.",
		"My job isn't to win. It's to be here when it ends.",
	},
	["cls.warrior.battle.w28.hold.023"] = {
		"It hits harder. Then I hold longer. That's the only sum I can do.",
		"Stronger, yes. Strength runs out. Stubbornness doesn't.",
	},
	["cls.warrior.battle.w28.hold.024"] = {
		"Slow and careful. This one punishes mistakes. Make none.",
		"Big one. No heroics. Just the job, done right.",
	},
	["cls.warrior.battle.w28.hold.025"] = {
		"If anyone here can mend, stay back. I'll keep it busy.",
		"Whoever's patching wounds, stay back and stay dull. I'll be the interesting one.",
	},
	["cls.warrior.battle.w28.hold.026"] = {
		"{target}. You'll have to go through, and through is me.",
		"Listen, {target}: this is where you stop.",
	},
	["cls.warrior.battle.w28.hold.027"] = {
		"Count the blows that land on the guard, not on me. That's the score that matters.",
		"Every hit the guard eats is one I don't. Keep feeding it.",
	},
	["cls.warrior.battle.w28.hold.028"] = {
		"takes a glancing blow on the guard and gives no ground for it, not even a shuffle.",
		"absorbs the first hit without stepping, jaw set, feet exactly where they were.",
	},
	["cls.warrior.battle.w28.hold.029"] = {
		"I've been told I'm hard to shift. Let's test the rumor.",
		"Word is I'm immovable. I'd hate to disappoint anyone.",
	},
	["cls.warrior.battle.w28.hold.030"] = {
		"If it wants them, it'll have to want me more. Make it want me.",
		"Be the loudest, nearest, most annoying thing here.",
	},
	["cls.warrior.battle.w28.hold.031"] = {
		"drops into a low, defensive crouch, weapon held short, inviting a try.",
		"shifts into a guarded stance, weight back, every line of {g:his|her} body saying no.",
	},
	["cls.warrior.battle.w28.hold.032"] = {
		"I hold. You break. That's how this goes.",
		"I'll hold. Something else will have to give.",
		"Something here gives way. It isn't me.",
	},
	["cls.warrior.battle.w28.hold.033"] = {
		"Holding hurts more than hitting. It always has. Hold anyway.",
		"The arm that blocks pays for the arm that strikes. Pay.",
		"Taking it is the work. Giving it back is the pay.",
	},
	["cls.warrior.battle.w28.hold.034"] = {
		"calls a short warning over {g:his|her} shoulder and steps across to take the blow meant for someone else.",
		"reads where the foe is heading and gets there first, guard up.",
	},
	["cls.warrior.battle.w28.hold.035"] = {
		"Here's the line. I don't cross it, and neither do you.",
		"There's a line here. I'm standing on it.",
	},
	["cls.warrior.battle.w28.hold.036"] = {
		"Small guard, small movements. Big trouble for anything that tries it.",
		"The tighter the guard, the less there is to hit.",
	},
	["cls.warrior.battle.w28.hold.037"] = {
		"lets the foe come onto the weapon rather than reaching out for it.",
		"waits with the edge held out, making the foe close the last of the distance.",
	},
	["cls.warrior.battle.w28.hold.038"] = {
		"Hold the line with me. Nobody steps back alone.",
		"Shoulder to shoulder. If one of us gives, we all pay.",
	},
	["cls.warrior.battle.w28.hold.039"] = {
		"Nothing heroic about standing still under blows. Somebody has to.",
		"This is the dull, heavy part of the trade. I'm good at it. I wish I liked it more.",
	},
	["cls.warrior.battle.w28.hold.040"] = {
		"shrugs off the first blow with a grunt of mild complaint and does not budge.",
		"takes the opening blow like a remark {g:he|she} disagrees with, and stays put.",
	},
	["cls.warrior.battle.w28.hold.041"] = {
		"I'm a terrible dance partner. I don't move.",
		"Fancy footwork won't help. I'm not dancing.",
		"Hop about all you like. I'll be here when you land.",
	},
	["cls.warrior.battle.w28.hold.042"] = {
		"Long practice has taught me how much weight this guard can take. Not a grain more.",
		"I know to the ounce what this guard will bear. Don't ask it for more.",
	},
	["cls.warrior.battle.w28.hold.043"] = {
		"goes quiet behind the guard, all of {g:him|her} gathered into the waiting.",
		"draws in behind the weapon until there is almost nothing of {g:him|her} left to strike at.",
	},
	["cls.warrior.battle.w28.hold.044"] = {
		"Anyone who wanders in front of me gets a lecture afterward.",
		"Stay behind, or I'll stop to tell you off mid-fight. Nobody wants that.",
	},
	["cls.warrior.battle.w28.hold.045"] = {
		"Hold the center. Everything else is just edges.",
		"Keep the middle. Whoever owns the middle owns the fight.",
	},
	["cls.warrior.battle.w28.hold.046"] = {
		"glances back once to see where everyone stands, and never again.",
		"checks where the others are with a single turn of the head and sets {g:his|her} feet to match.",
	},
	["cls.warrior.battle.w28.hold.047"] = {
		"Whatever you're after, I'm standing in front of it.",
		"You want past? I'm the toll, and I'm expensive.",
	},
	["cls.warrior.battle.w28.hold.048"] = {
		"Let it spend itself on the guard. Tired things get honest.",
		"Every blow it wastes on the guard is one less later.",
	},
	["cls.warrior.battle.w28.hold.049"] = {
		"settles in behind the guard with the air of someone prepared to be here a while.",
		"gets comfortable behind the weapon, as though the fight were a long queue.",
	},
	["cls.warrior.battle.w28.hold.050"] = {
		"Steady, all of you. Nobody runs, nobody rushes.",
		"Easy. Hold your places. Let it come to us.",
	},
	["cls.warrior.battle.w28.hold.051"] = {
		"Hold the guard. Just hold it. Everything else I can learn later.",
		"Don't run, don't freeze. That's the whole lesson so far.",
	},
	["cls.warrior.battle.w28.hold.052"] = {
		"Push all you like. I'm mostly iron and spite.",
		"Shove away. There's nothing in here but iron and stubbornness.",
	},
	["cls.warrior.battle.w28.hold.053"] = {
		"squares up to the foe and lowers {g:his|her} chin, set for a long exchange.",
		"tucks {g:his|her} chin behind the guard, shoulders square, ready to be leaned on.",
	},
	["cls.warrior.battle.w28.hold.054"] = {
		"Plant, guard, wait. Patience is cheaper than blood.",
		"Waiting costs nothing. Rushing costs teeth.",
	},
	["cls.warrior.battle.w28.hold.055"] = {
		"Close up! Gaps get people hurt.",
		"Tighten in. A gap is an invitation.",
	},
	["cls.warrior.battle.w28.hold.056"] = {
		"holds the guard steady as the first blow jars {g:his|her} arms to the shoulder.",
		"lets the impact run up through {g:his|her} arms and down into the ground, and stays upright.",
	},
	["cls.warrior.battle.w28.hold.057"] = {
		"Feet are the root. Arms are just branches. Look after the root.",
		"Strong legs, loose arms. Hold from the bottom up.",
	},
	["cls.warrior.battle.w28.odds.001"] = {
		"Assume it's better than me. If I'm wrong, I've lost nothing.",
		"Better than me or worse? The first exchange will tell. Until then, assume better.",
	},
	["cls.warrior.battle.w28.odds.002"] = {
		"Somebody's about to be surprised. I hope it's you.",
		"Somebody here is about to get a shock. My coin's on you.",
	},
	["cls.warrior.battle.w28.odds.003"] = {
		"takes the foe's weight by eye and keeps the verdict to {g:himself|herself}.",
		"weighs the foe in a glance, as a miller weighs a sack, giving away nothing.",
	},
	["cls.warrior.battle.w28.odds.004"] = {
		"I'll know what this is worth after the first exchange. Not before.",
		"Big or small, it means nothing until it's hit me once. Then I'll know.",
	},
	["cls.warrior.battle.w28.odds.005"] = {
		"Fast or strong. Most things are one, not both. Learn which.",
		"First question: quick or heavy? The rest comes after.",
		"Speed or weight? It'll show me in a moment. Be ready for either.",
	},
	["cls.warrior.battle.w28.odds.006"] = {
		"Even odds, I reckon. I've always liked even.",
		"A fair match, by the look of it. I prefer those.",
	},
	["cls.warrior.battle.w28.odds.007"] = {
		"Odds are for gamblers. I've only got the next swing.",
		"Never mind the odds. Odds are for the ones watching from the fence.",
	},
	["cls.warrior.battle.w28.odds.008"] = {
		"feints half a step in, just to see how the foe answers.",
		"tests the foe with a half-step forward and watches what it does with the news.",
		"offers the foe a small false start and studies the reply.",
	},
	["cls.warrior.battle.w28.odds.009"] = {
		"Strangers, both sides. Fair start.",
		"I don't know its tricks yet. It doesn't know mine. That's fair.",
	},
	["cls.warrior.battle.w28.odds.010"] = {
		"You look tough. Looks have lied to me before.",
		"Tough-looking. I've been fooled by tough-looking.",
	},
	["cls.warrior.battle.w28.odds.011"] = {
		"Read it, don't fear it. Fear guesses; reading knows.",
		"Fear only guesses. Reading the foe is what tells me something.",
	},
	["cls.warrior.battle.w28.odds.012"] = {
		"takes in the foe's opening move with a small nod, as though it went as expected.",
		"watches the foe's first move closely and nods slightly, as if a guess had been confirmed.",
	},
	["cls.warrior.battle.w28.odds.013"] = {
		"If it looks harmless, look twice.",
		"The harmless-looking ones are the ones I watch hardest.",
	},
	["cls.warrior.battle.w28.odds.014"] = {
		"I don't know how good you are. In a moment, I will.",
		"How good are you? Let's find out the quick way.",
		"Good, are you? I'll have an answer shortly.",
	},
	["cls.warrior.battle.w28.odds.015"] = {
		"measures the foe's reach against {g:his|her} own and takes a quarter-step to fix the difference.",
		"compares the foe's reach with {g:his|her} own and shifts to suit.",
	},
	["cls.warrior.battle.w28.odds.016"] = {
		"I'd bet on me. Then again, I'm biased.",
		"Place your bets. I've put everything on me.",
		"If anyone's wagering, my money's on the one in armor.",
	},
	["cls.warrior.battle.w28.odds.017"] = {
		"It can't use what it can't reach.",
		"Whatever its strength, it has to reach me to use it. Make that hard.",
	},
	["cls.warrior.battle.w28.odds.018"] = {
		"tallies the threat at a glance, limbs and weapons, and seems to file the sum away.",
		"counts what the foe has to hurt with in a single sweep of the eyes.",
	},
	["cls.warrior.battle.w28.odds.019"] = {
		"Whichever way this goes, it won't be dull.",
		"Win or lose, nobody gets bored.",
	},
	["cls.warrior.battle.w28.odds.020"] = {
		"Over-trusting or over-thinking? Most foes lean one way.",
		"Strong things trust their strength and stop thinking. Weak things think too much. Which is this?",
	},
	["cls.warrior.battle.w28.odds.021"] = {
		"Size me up all you like. I've done you already.",
		"Done measuring me? I finished with you a while back.",
	},
	["cls.warrior.battle.w28.odds.022"] = {
		"reads the foe from the ground up: feet, then weight, then the rest.",
		"watches the foe's footing more than its face, judging how well it stands.",
	},
	["cls.warrior.battle.w28.odds.023"] = {
		"Stronger than me. So: no trading blows. Make it miss.",
		"It outclasses me. Fine. Cunning beats strength more often than the songs admit.",
		"Outweighed and outmatched. Then don't stand where it wants me.",
	},
	["cls.warrior.battle.w28.odds.024"] = {
		"Above my weight? I've always liked climbing.",
		"Out of my class, you say? I never could count.",
		"Higher than me? Then I'll reach.",
	},
	["cls.warrior.battle.w28.odds.025"] = {
		"draws the guard in tight and stops wasting motion.",
		"tightens {g:his|her} guard a notch, as one does facing something that has plainly done this longer.",
	},
	["cls.warrior.battle.w28.odds.026"] = {
		"My legs want to go. My hands won't let them.",
		"Every part of me says leave. The part holding the weapon disagrees.",
		"Run, says the body. Stay, says the grip. The grip usually wins.",
	},
	["cls.warrior.battle.w28.odds.027"] = {
		"You'd win nine of ten. Let's see about the tenth.",
		"Better than me, I can see that. I'm staying anyway.",
	},
	["cls.warrior.battle.w28.odds.028"] = {
		"Outmatched. Then eyes open: this is the expensive lesson.",
		"A foe like this teaches more in one minute than a month of drills.",
	},
	["cls.warrior.battle.w28.odds.029"] = {
		"Run. I won't chase you.",
		"Go on, off with you. I've nothing to prove on you.",
		"Turn around and go. Nobody will call it cowardice. I won't.",
	},
	["cls.warrior.battle.w28.odds.030"] = {
		"Weaker than me. That's when I get sloppy. Not this time.",
		"A small foe doesn't make a careless warrior safe.",
	},
	["cls.warrior.battle.w28.odds.031"] = {
		"lowers the weapon a little, almost apologetic, but keeps the guard.",
		"comes on without hurry, as if this fight asks very little of {g:him|her}.",
	},
	["cls.warrior.battle.w28.odds.032"] = {
		"Brave. Wrong, but brave.",
		"Of everyone you could have picked, you picked me? Bold.",
	},
	["cls.warrior.battle.w28.odds.033"] = {
		"No contest. The kindest thing is to be quick.",
		"It never stood a chance. I'll make it fast, at least.",
		"It can't win this. Then don't let it last.",
	},
	["cls.warrior.battle.w28.odds.034"] = {
		"Shouldn't you be picking on someone your own size?",
		"I'll go easy. Easier. Somewhat.",
	},
	["cls.warrior.battle.w28.odds.035"] = {
		"This one's not like the rest. Everything I know, all of it, now.",
		"Nothing lazy, nothing wasted. Every move counts here.",
		"A real one. Forget the easy habits; they'll get me killed.",
	},
	["cls.warrior.battle.w28.odds.036"] = {
		"takes one long look at this foe and stops smiling.",
		"sizes up the foe and, for once, does not hurry.",
	},
	["cls.warrior.battle.w28.odds.037"] = {
		"Ah. You're the reason the others were nervous.",
		"So you're the one keeping the rest in line.",
	},
	["cls.warrior.battle.w28.odds.038"] = {
		"This is the kind that ends careers. Then I'd better be good.",
		"A foe that has likely killed better warriors than me. Fight like it.",
	},
	["cls.warrior.battle.w28.odds.039"] = {
		"All right. You get the whole of me.",
		"There. Now I'm listening properly.",
	},
	["cls.warrior.battle.w28.onset.001"] = {
		"Nothing in me yet. The fury starts at zero every time, and waits to be paid.",
		"Empty. The first exchange has to buy everything after it.",
	},
	["cls.warrior.battle.w28.onset.002"] = {
		"Cold forge. Somebody has to strike something before it's worth working.",
		"No heat yet. One good knock and the coals wake up.",
	},
	["cls.warrior.battle.w28.onset.003"] = {
		"shouts before the first step, and the sound reaches the foe a stride ahead of {g:him|her}.",
		"lets the shout go first and runs in behind it, as if to catch it up.",
	},
	["cls.warrior.battle.w28.onset.004"] = {
		"The shout isn't for the foe. It's for my own arms, to tell them the waiting's done.",
		"Shout first. The arms hear it before anyone else does.",
	},
	["cls.warrior.battle.w28.onset.005"] = {
		"That roar was for you lot. Swing harder for it!",
		"That shout's yours, all of you. Put it in your arms!",
		"Listen to me and hit harder. That's all a shout is for!",
	},
	["cls.warrior.battle.w28.onset.006"] = {
		"Never mind good. The first swing just has to be first.",
		"Forget a clean opener. Be the one who opens.",
	},
	["cls.warrior.battle.w28.onset.007"] = {
		"has the weapon up before the look on {g:his|her} face has caught up.",
		"is armed and turned before {g:his|her} expression has finished changing.",
	},
	["cls.warrior.battle.w28.onset.008"] = {
		"The errand, the sore knee, the price of repairs: gone, all of it, in one blink.",
		"A moment ago I was fretting over a bill. Funny how quickly that went.",
	},
	["cls.warrior.battle.w28.onset.009"] = {
		"Short first step. The long ones belong to people who like falling over.",
		"Keep the first stride small. Big ones are for running away.",
		"Small step in. A long one hands the foe my balance.",
	},
	["cls.warrior.battle.w28.onset.010"] = {
		"lifts the back heel a finger's width off the ground and puts the weight on the ball of the foot.",
		"rises a little onto the front of the feet, heels barely touching.",
	},
	["cls.warrior.battle.w28.onset.011"] = {
		"grits {g:his|her} teeth against a sudden wrench inside, and the fury comes up before a single blow has landed.",
		"clenches against a sharp inner twist, and the anger is there already, unearned.",
	},
	["cls.warrior.battle.w28.onset.012"] = {
		"The first blow's the only one I get to plan. After that it's all improvising.",
		"One planned stroke, then a long improvisation. That's every fight I've had.",
	},
	["cls.warrior.battle.w28.onset.013"] = {
		"Good, you've noticed me. That was the hard part.",
		"Ah, you've seen me. Lovely. That saves me waving.",
	},
	["cls.warrior.battle.w28.onset.014"] = {
		"That look you're giving me? Hold on to it. It's about to change.",
		"Keep that face. You'll want to remember how it looked before.",
	},
	["cls.warrior.battle.w28.onset.015"] = {
		"Hold that thought. Whatever it was.",
		"Sorry, were you busy? Not anymore.",
	},
	["cls.warrior.battle.w28.onset.016"] = {
		"I'm sorry it's you. It's going to be you all the same.",
		"Nothing personal. You just happened to be the one in front.",
	},
	["cls.warrior.battle.w28.onset.017"] = {
		"Whatever it was doing a moment ago is over now. I ended that, before anything else.",
		"A moment ago it had its own business. Now its business is me.",
	},
	["cls.warrior.battle.w28.onset.018"] = {
		"There's a moment before the first blow when I could still walk away. I only notice it once it's gone.",
		"The way back closes with the first swing. I never see it shut.",
	},
	["cls.warrior.battle.w28.onset.019"] = {
		"is already moving when the foe turns, the first step taken before the last thought.",
		"starts forward while the foe is still turning.",
	},
	["cls.warrior.battle.w28.onset.020"] = {
		"No fury for the first few blows. Just the trained arm, doing what it was taught, alone.",
		"Rage is late, as always. The drill will have to cover for it.",
	},
	["cls.warrior.battle.w28.onset.021"] = {
		"Empty, the fury. Good: I start clean, owing this fight nothing.",
		"Nothing carried in from before. Whatever burns here, this fight lit.",
	},
	["cls.warrior.battle.w28.onset.022"] = {
		"takes the first knock on the guard, and something in {g:his|her} stance hardens at once.",
		"absorbs the opening hit, and the set of {g:his|her} jaw changes.",
	},
	["cls.warrior.battle.w28.onset.023"] = {
		"Excuse me. You're standing in the middle of my errand.",
		"Pardon me. You're between me and where I was going.",
	},
	["cls.warrior.battle.w28.onset.024"] = {
		"Don't look so surprised. I've been walking toward you for a while.",
		"Surprised? I wasn't exactly sneaking.",
	},
	["cls.warrior.battle.w28.onset.025"] = {
		"Can I skip the staring part? I'm no good at it.",
		"Enough glaring. I lose every staring match, so let's not.",
	},
	["cls.warrior.battle.w28.onset.026"] = {
		"Hit it while it's still deciding what I am.",
		"Get there before it has made up its mind about me.",
	},
	["cls.warrior.battle.w28.onset.027"] = {
		"Until the first blow it's just two creatures being rude to each other.",
		"Before contact, it's all posture. Rude posture, but still.",
	},
	["cls.warrior.battle.w28.onset.028"] = {
		"Turn and face me. I'd rather meet you front to front.",
		"Look at me, then. I'll give you my front, and you'll give me yours.",
	},
	["cls.warrior.battle.w28.onset.029"] = {
		"Back foot, front foot, grip. If I ever do it in another order, something's wrong.",
		"Heel, toe, hands. The order never changes, and it settles me.",
	},
	["cls.warrior.battle.w28.onset.030"] = {
		"Pick a spot on it. Not the whole thing: one spot. Then hit the spot.",
		"Don't look at all of it. Find one place, and take the edge there.",
	},
	["cls.warrior.battle.w28.onset.031"] = {
		"First blow lands, and something in me that was dozing sits up.",
		"Contact. Somewhere inside me, a sleeper opens one eye.",
	},
	["cls.warrior.battle.w28.onset.032"] = {
		"Let's get the first one over with. They go better after.",
		"First one's always the awkward one. Here it is.",
	},
	["cls.warrior.battle.w28.onset.033"] = {
		"The fear gets one second. It always does. Then the work takes the rest.",
		"A flicker of fright, right at the start. I let it have its moment.",
	},
	["cls.warrior.battle.w28.onset.034"] = {
		"Mark this moment. It's the last one you'll have to yourself.",
		"Remember the quiet just now? That was the last of it.",
	},
	["cls.warrior.battle.w28.onset.035"] = {
		"looks almost pleased, like someone handed a task at last after a long, dull wait.",
		"brightens visibly, the way some people do at the sight of a meal.",
	},
	["cls.warrior.battle.w28.onset.036"] = {
		"Somewhere between seeing it and reaching it, I stop being tired.",
		"The aches go quiet the moment I start forward. They'll be back after.",
	},
	["cls.warrior.battle.w28.onset.037"] = {
		"Have at you!",
		"Have at you, then! Guard yourself!",
	},
	["cls.warrior.battle.w28.onset.038"] = {
		"inclines {g:his|her} head to the foe, barely, a courtesy older than either of them, and then attacks.",
		"gives the foe the smallest of nods before striking.",
	},
	["cls.warrior.battle.w28.onset.039"] = {
		"Ah. You're the reason I wore the heavy boots.",
		"So you're why I bothered putting all this on.",
	},
	["cls.warrior.battle.w28.onset.040"] = {
		"spreads {g:his|her} stance a little wider than usual, the way one braces on a rolling deck.",
		"widens the stance by half a boot, as if the ground might try something.",
	},
	["cls.warrior.battle.w28.onset.041"] = {
		"Don't run. I'm worse at chasing than at fighting, and it makes me cross.",
		"Please don't make me run after you. Stand and get it over with.",
	},
	["cls.warrior.battle.w28.onset.042"] = {
		"Every fight starts the same: me, deciding again that this is worth it.",
		"The first step forward is a small vote. I keep voting the same way.",
	},
	["cls.warrior.battle.w28.onset.043"] = {
		"hesitates for less than a blink, long enough to see the foe as something with its own reasons, and then goes in.",
		"sees the foe for a moment as a thing with reasons, then as a target.",
	},
	["cls.warrior.battle.w28.onset.044"] = {
		"Hold fast and let me see what you're made of!",
		"Show me what you've got before I show you mine.",
	},
	["cls.warrior.battle.w28.onset.045"] = {
		"leans into the first stride as if into a heavy cart that needs starting.",
		"pushes off the back foot as though shoving something stuck.",
	},
	["cls.warrior.battle.w28.onset.046"] = {
		"Is it me you want? Lucky guess.",
		"Me? You picked me? Somebody should have warned you.",
	},
	["cls.warrior.battle.w28.onset.047"] = {
		"goes from standing to striking with nothing in between that the eye can catch.",
		"has struck before the stance has quite finished being a stance.",
	},
	["cls.warrior.battle.w28.onset.048"] = {
		"Fear says wait. The trade says go. Go.",
		"Wait, says a small voice. Too late, says the rest of me.",
	},
	["cls.warrior.battle.w28.onset.049"] = {
		"The others are counting on the first hit being mine. Make it a loud one.",
		"In a group the first blow belongs to me. It's how they know where to look.",
	},
	["cls.warrior.battle.w28.onset.050"] = {
		"bellows once, and everyone in earshot grips a little tighter.",
		"lets out a shout, and somewhere behind {g:him|her} a weapon is raised higher.",
	},
	["cls.warrior.battle.w28.onset.051"] = {
		"blinks once, slowly, and opens {g:his|her} eyes on the fight.",
		"closes {g:his|her} eyes for a single beat and opens them ready.",
	},
	["cls.warrior.battle.w28.onset.052"] = {
		"Ha! There! Now the arms are awake!",
		"Up, arms! Work to do!",
	},
	["cls.warrior.battle.w28.onset.053"] = {
		"shrugs, sets aside whatever {g:he|she} was thinking about, and picks up the fight instead.",
		"shrugs off the errand like a pack and turns to the business in front.",
	},
	["cls.warrior.battle.w28.onset.054"] = {
		"lets a low sound start deep in {g:his|her} chest and climb into a yell as the distance closes.",
		"starts a growl at ten paces and is shouting by the last.",
	},
	["cls.warrior.battle.w28.onset.055"] = {
		"lets out the breath {g:he|she} was holding and is moving before it's finished.",
		"breathes out once, hard, and goes.",
	},
	["cls.warrior.battle.w28.onset.056"] = {
		"The heart thumps once, like a fist on a table, then settles down to work.",
		"One hard knock in the chest, and then the pulse finds its marching pace.",
	},
	["cls.warrior.battle.w28.onset.057"] = {
		"My arm still doesn't trust the first swing. Swing anyway, and let it learn.",
		"First blow still feels like a guess. Guess hard.",
	},
	["cls.warrior.battle.w28.onset.058"] = {
		"Once there'd have been a pause here. Somewhere along the way the pause got trained out of me.",
		"The hesitation used to sit right here. I can't remember when it left.",
	},
	["cls.warrior.battle.w28.press.001"] = {
		"Watch the first exchange, don't win it. Learn its rhythm, then break it.",
		"The first few blows are questions. Ask carefully. Listen to the answers.",
		"Let it show me how it fights. It'll only show me once.",
	},
	["cls.warrior.battle.w28.press.002"] = {
		"Let's see what you do when someone doesn't back off.",
		"Most things stop pushing when they're pushed back. Let's find out if you're most things.",
		"Push me. Go on. I push back for a living.",
	},
	["cls.warrior.battle.w28.press.003"] = {
		"steps in on every blow, never back, giving the foe no room to set itself.",
		"keeps walking forward through the exchange, one short step per strike.",
	},
	["cls.warrior.battle.w28.press.004"] = {
		"Your left side's weaker. I saw it. You know I saw it.",
		"You favor the left. Pity. So do I, now.",
	},
	["cls.warrior.battle.w28.press.005"] = {
		"Nothing in the tank yet. Trade small, earn the anger, then spend it.",
		"Dry to start, as ever. A few honest knocks and there'll be something to work with.",
	},
	["cls.warrior.battle.w28.press.006"] = {
		"circles a single step to the side, watching where the foe puts its weight rather than what it swings.",
		"takes the measure of the foe in one long look, from the ground up.",
	},
	["cls.warrior.battle.w28.press.007"] = {
		"Back. Back. Keep going back. I'll tell you when to stop.",
		"Every step you give me, I keep. Give me another.",
		"That's it, give way. I'll take all you've got.",
	},
	["cls.warrior.battle.w28.press.008"] = {
		"Three things: where it's strong, where it's slow, where it's afraid. Find two and start.",
		"Strong where? Slow where? Two answers are plenty to begin with.",
	},
	["cls.warrior.battle.w28.press.009"] = {
		"drives the foe back a pace with a short shove of the guard, then follows.",
		"jams the guard forward, shoulder behind it, and takes the half-step that opens up.",
	},
	["cls.warrior.battle.w28.press.010"] = {
		"How about skipping the part where you test me? I'm tested. I passed.",
		"No need to feel me out. I'll save you the bother: stubborn, and heavy.",
	},
	["cls.warrior.battle.w28.press.011"] = {
		"Don't give it a moment to think. Pressure is a weapon too.",
		"Stay on it. Pressure does half the cutting.",
	},
	["cls.warrior.battle.w28.press.012"] = {
		"tilts {g:his|her} head at the foe like a smith weighing a poor piece of work.",
		"looks the foe over once, unimpressed, and picks a spot.",
	},
	["cls.warrior.battle.w28.press.013"] = {
		"Short strikes. Recover. Short strikes. The big swing comes when it's earned.",
		"Small and quick until it slips. Then the heavy one.",
	},
	["cls.warrior.battle.w28.press.014"] = {
		"Keep your feet. I want you upright for all of this.",
		"Don't fall over yet. I've barely started on you.",
		"Stay on your feet. Falling early would be rude.",
	},
	["cls.warrior.battle.w28.press.015"] = {
		"presses in close, too close for the foe's best blows, and works from there.",
		"crowds the foe until neither has room to swing properly, which suits {g:him|her} fine.",
	},
	["cls.warrior.battle.w28.press.016"] = {
		"Whatever it does best, don't let it do it. Take that away first.",
		"Find its favorite move and stand where it can't make it.",
	},
	["cls.warrior.battle.w28.press.017"] = {
		"Once I start, I don't stop to see how it's going.",
		"I keep coming. That's the whole method.",
		"I don't slow down to admire anything. Least of all you.",
	},
	["cls.warrior.battle.w28.press.018"] = {
		"falls into a steady rhythm of strike and recover, unhurried, like someone splitting wood.",
		"settles into the work: blow, reset, blow, with no wasted motion between.",
		"works at the foe with the dull patience of a mason dressing stone.",
	},
	["cls.warrior.battle.w28.press.019"] = {
		"You blink first. I don't blink.",
		"Go on, try to make me flinch. I've been hit by better.",
		"Stare all you like. I've a face that doesn't move.",
	},
	["cls.warrior.battle.w28.press.020"] = {
		"Pressure, not panic. Every step forward has to be one I could hold.",
		"Advance only onto ground worth keeping.",
	},
	["cls.warrior.battle.w28.press.021"] = {
		"stays right on top of the stronger foe, denying it the room its strength needs.",
		"keeps so close that the stronger foe can't put its full weight into anything.",
	},
	["cls.warrior.battle.w28.press.022"] = {
		"This won't take long, and I won't make it longer.",
		"Quick and clean. No reason to drag it out.",
	},
	["cls.warrior.battle.w28.press.023"] = {
		"Don't trade blow for blow with this one. Take a little, give a little more.",
		"Long fight. Pace it. The arm has to last to the end.",
	},
	["cls.warrior.battle.w28.press.024"] = {
		"fixes {target} with a level look and starts walking in.",
		"squares up to {target}, measuring the reach between them in one glance.",
	},
	["cls.warrior.battle.w28.press.025"] = {
		"{target}, let's see what you're made of. Slowly, piece by piece.",
		"Show me what you've got, {target}. Then it's my turn.",
	},
	["cls.warrior.battle.w28.press.026"] = {
		"Pace yourself if you like. I won't.",
		"I'll set the pace. Try to keep up.",
		"My pace, my fight. You're just visiting.",
	},
	["cls.warrior.battle.w28.press.027"] = {
		"Plan: hit it until it stops. Backup plan: the same, harder.",
		"Two plans. Both end with it on the ground.",
	},
	["cls.warrior.battle.w28.press.028"] = {
		"answers every blow with one of {g:his|her} own, half a beat later and a little heavier.",
		"returns each strike before the foe has finished recovering from it.",
	},
	["cls.warrior.battle.w28.press.029"] = {
		"I'll turn it round. When you see its back, that's your cue.",
		"Wait for me to turn it. Then it's all yours from behind.",
	},
	["cls.warrior.battle.w28.press.030"] = {
		"Don't swing at what it shows you. Swing at what it hides.",
		"What it covers is what it fears for. Hit there.",
	},
	["cls.warrior.battle.w28.press.031"] = {
		"nudges the foe off balance with the flat of the guard, almost rudely, and steps in.",
		"gives the foe a short, impolite shove, then follows it up with steel.",
	},
	["cls.warrior.battle.w28.press.032"] = {
		"No rest between. You get the next one while you're still feeling the last.",
		"Stop to think and I'll still be hitting.",
		"No gaps. You'll have nowhere to rest.",
	},
	["cls.warrior.battle.w28.press.033"] = {
		"How does it move when it's hurt? Find out early. Use it late.",
		"Watch what the first wound changes. That's the map for the rest.",
	},
	["cls.warrior.battle.w28.press.034"] = {
		"spends a single still moment reading the foe, then moves with the decision already made.",
		"pauses for one look, no longer, and commits.",
	},
	["cls.warrior.battle.w28.press.035"] = {
		"I'll keep hitting. You keep thinking. Let's see which works better.",
		"You think, I'll hit. One of those is quicker.",
	},
	["cls.warrior.battle.w28.press.036"] = {
		"Herd it. Anything with something at its back has fewer answers.",
		"Push it until it runs out of room. Then it runs out of ideas.",
	},
	["cls.warrior.battle.w28.press.037"] = {
		"keeps the guard moving in small circles, never still long enough to be read.",
		"shifts the weapon between high and low guard, giving the foe nothing fixed to aim at.",
	},
	["cls.warrior.battle.w28.press.038"] = {
		"Forward. It's the only direction I ever trained.",
		"I know one way to go, and you're standing in it.",
	},
	["cls.warrior.battle.w28.press.039"] = {
		"Strike the limb it strikes with. Slow the hand, slow the fight.",
		"Go after whatever it hurts me with. Take the sting out of it first.",
	},
	["cls.warrior.battle.w28.press.040"] = {
		"steers the foe with short shoves of the guard, turning it until its back faces the rest.",
		"turns the foe step by step until it stands where the others can reach it.",
	},
	["cls.warrior.battle.w28.press.041"] = {
		"How long can you keep this up? Let's find out together.",
		"One question: how long can you hold this pace? I've got time.",
	},
	["cls.warrior.battle.w28.press.042"] = {
		"Commit to the step, not the swing. A swing can be taken back.",
		"Never put more into a blow than you can pull out of it.",
	},
	["cls.warrior.battle.w28.press.043"] = {
		"watches the foe's weapon hand, not its face, and moves to crowd it.",
		"binds the foe's weapon against {g:his|her} own guard and leans in.",
	},
	["cls.warrior.battle.w28.press.044"] = {
		"Retreat all you like. I walk faster than you back up.",
		"Backing off? I'm a very patient walker.",
	},
	["cls.warrior.battle.w28.press.045"] = {
		"Take the first blow on the guard, the second on the counter. Third, start pushing.",
		"Block, answer, push. Simple order, hard to keep.",
	},
	["cls.warrior.battle.w28.press.046"] = {
		"keeps the strikes coming close and regular, never leaving the foe a gap to work with.",
		"works at the foe like a stubborn knot, picking at it blow after blow.",
	},
	["cls.warrior.battle.w28.press.047"] = {
		"Hit me. Go on. It only makes me better at this.",
		"Every knock you land is one more reason. Keep giving me reasons.",
	},
	["cls.warrior.battle.w28.press.048"] = {
		"Rule one: don't stop. There is no rule two.",
		"Don't stop. Everything else is commentary.",
	},
	["cls.warrior.battle.w28.press.049"] = {
		"moves with the economy of long practice, no step wasted.",
		"fights with the patience of someone who has worn down harder foes, giving nothing away.",
	},
	["cls.warrior.battle.w28.press.050"] = {
		"I've held ground in uglier places than this. I'll hold this too.",
		"Stood in worse spots. Didn't move then either.",
	},
	["cls.warrior.battle.w28.press.051"] = {
		"The quicker I press, the less of this anyone has to suffer. Press.",
		"End it fast. Slow fights are crueler for everyone.",
	},
	["cls.warrior.battle.w28.press.052"] = {
		"Too slow to get away and too stubborn to stop. That's you, by the end.",
		"You'll tire before I do. You just don't know it yet.",
	},
	["cls.warrior.battle.w28.press.053"] = {
		"feints high, and when the foe's guard rises, drives in low and hard.",
		"draws the foe's guard up with a false blow and steps under it.",
	},
	["cls.warrior.battle.w28.press.054"] = {
		"Find the rhythm, then be off by half a beat. Make it guess.",
		"Keep it guessing. A foe that guesses is a foe that's late.",
	},
	["cls.warrior.battle.w28.press.055"] = {
		"I'm not here to trade. I'm here to take.",
		"This isn't an exchange. I'm collecting.",
	},
	["cls.warrior.battle.w28.press.056"] = {
		"advances in small, unglamorous steps, like someone pushing a cart uphill.",
		"grinds forward a hand's width at a go, unhurried and unstoppable.",
	},
	["cls.warrior.muse.w28.armor.001"] = {
		"Mail hangs from the shoulders until you belt it. Cinch the waist and half the weight drops to the hips, where it belongs.",
		"Nobody tells you the belt is part of the armor. Without it the mail drags at the shoulders all day long.",
		"The difference between a long march and a short one is often a belt pulled one hole tighter over the mail.",
	},
	["cls.warrior.muse.w28.armor.002"] = {
		"finds a broken ring in the mail at {g:his|her} side and pinches it shut between two fingernails, without much hope.",
		"worries at a split ring in the mail, twisting it closed, then tests it with a tug and opens it again by accident.",
	},
	["cls.warrior.muse.w28.armor.003"] = {
		"Rust is the one enemy that wins without a fight. Leave the mail damp for a day and it's planting flags.",
		"Every foe I've met had to land a blow first. Rust just waits for me to get lazy.",
	},
	["cls.warrior.muse.w28.armor.004"] = {
		"The iron gets the praise, but the quilted coat underneath does half the work. A blow stopped by mail still has to be swallowed by the padding.",
		"Mail turns an edge. The padding underneath turns the crushing part into something I can walk off. I never skimp on the padding.",
	},
	["cls.warrior.muse.w28.armor.005"] = {
		"holds a mail shirt up by the shoulders and shakes it like a rug, and a little shower of grit and dried mud patters out.",
		"gives the mail a hard shake, and dust and something that might once have been a leaf spill out of the rings.",
	},
	["cls.warrior.muse.w28.armor.006"] = {
		"Good armor is quiet in the right places. A clink at every step means something is hanging where it shouldn't.",
		"I listen to the armor as I walk. A new rattle is a strap gone slack, and it's always the one I can't reach.",
	},
	["cls.warrior.muse.w28.armor.007"] = {
		"One buckle always sits right between the shoulder blades. I fasten it by feel and with the help of a doorframe.",
		"Every armorer alive puts one buckle exactly where no arm can reach. A guild secret, I'm sure of it.",
	},
	["cls.warrior.muse.w28.armor.008"] = {
		"With the armor off something is missing, like a cart that has lost its load somewhere on the road.",
		"Out of the mail, I keep reaching for edges that aren't there. The body feels thin and very loud.",
	},
	["cls.warrior.muse.w28.armor.009"] = {
		"Mail weighs nothing on flat ground and everything on stairs. Each step up is a small argument with the rings.",
		"On level ground I forget the armor. On a steep climb it counts its rings out loud.",
		"Downhill the mail pushes, uphill it pulls. The only honest stretch is the flat.",
	},
	["cls.warrior.muse.w28.armor.010"] = {
		"lays the pieces of {g:his|her} armor out in a row, in the order they go on, and starts at the feet.",
		"sets each piece of the harness down in its proper place before dressing, the way some people set a table.",
	},
	["cls.warrior.muse.w28.armor.011"] = {
		"The smith turns the piece over, whistles through the teeth, and asks what I've been doing. Standing in the way, mostly.",
		"Every smith asks the same thing, holding the dented piece up to the forge: what hit this? I never have a short answer.",
	},
	["cls.warrior.muse.w28.armor.012"] = {
		"Falling in mail is its own skill. Tuck, roll, let the rings take the ground. Throw a hand out and the wrist pays for it.",
		"Armor changes how you fall. You don't catch yourself; you land like a sack of tools and make sure the sack rolls.",
		"Go down in iron with the arms out and something snaps. Go down curled, and the armor does the landing.",
	},
	["cls.warrior.muse.w28.armor.013"] = {
		"There's a dent over the ribs that I touch sometimes without meaning to. Without the iron it would have been a different kind of hole.",
		"Some dents I hammer out. One I keep, the one over the ribs, as a reminder of how thin the margin was.",
	},
	["cls.warrior.muse.w28.armor.014"] = {
		"works a thin stick down the back of {g:his|her} mail to reach an itch, with the grim focus of someone disarming a trap.",
		"twists and strains to reach somewhere under the armor, gives up, and rubs {g:his|her} back against a post instead.",
		"gets two fingers under the edge of the mail at the neck, finds the itch has moved, and glares at nothing.",
	},
	["cls.warrior.muse.w28.armor.015"] = {
		"A helmet makes the world into a slot. I've learned to turn the whole head where once I'd have turned the eyes.",
		"Inside a helm, looking sideways costs a neck's worth of effort. You learn to look less and listen more.",
	},
	["cls.warrior.muse.w28.armor.016"] = {
		"Armor off a bandit never fits right. It was made for somebody shorter and worse at the work.",
		"Never trust looted mail. If it had been any good, its last owner would still be wearing it.",
		"Taken off a corpse, a coat of mail is mostly a list of where its owner got it wrong.",
	},
	["cls.warrior.muse.w28.armor.017"] = {
		"sits very still, and the armor goes on settling around {g:him|her}, ring against ring, like rigging on a moored boat.",
		"keeps quite motionless while the mail finds its rest with little clicks, the way old timbers tick when the day cools.",
	},
	["cls.warrior.muse.w28.armor.018"] = {
		"Buy armor for the fit, never the shine. Shine lasts until the first fight; a bad fit lasts until the last.",
		"The pretty piece and the right piece are hardly ever the same piece. Learning that cost me.",
	},
	["cls.warrior.muse.w28.armor.019"] = {
		"flexes each finger of a gauntlet in turn, working the little joints until they stop catching.",
		"works the knuckle rings of a gauntlet back and forth, coaxing the stiffness out of every hinge.",
	},
	["cls.warrior.muse.w28.armor.020"] = {
		"People who hug a warrior in full kit only do it once. Rings catch hair, buckles catch everything else.",
		"A friendly embrace in mail is a small injury for both parties. I've learned to offer a nod instead.",
	},
	["cls.warrior.muse.w28.armor.021"] = {
		"pulls off {g:his|her} helm and rubs at the groove it has left across {g:his|her} brow.",
		"sets a helm down upside down, like a bowl, and rubs the dent its rim has pressed into {g:his|her} forehead.",
	},
	["cls.warrior.muse.w28.armor.022"] = {
		"Smiths scour mail by rolling it in a barrel of sand. On the road, a sack, some grit and a lot of shaking do nearly as well.",
		"No smith nearby? A sack, a few handfuls of grit, and a hundred shakes. The rings come out nearly bright.",
	},
	["cls.warrior.muse.w28.armor.023"] = {
		"Walking into a smithy feels like a visit to the healer. The smell of hot iron means something of mine is about to be put right.",
		"I like waiting at the forge while the smith works. Few places in the world are so plainly about mending.",
		"Sparks, the hiss of the quench, a hammer finding the dent. I could sit in a smithy for hours and call it rest.",
	},
	["cls.warrior.muse.w28.armor.024"] = {
		"Hammer out the dents, smith. Leave the stories; I've got plenty.",
		"Straighten it, don't polish it. I like armor that looks like it's been to work.",
	},
	["cls.warrior.muse.w28.armor.025"] = {
		"I know the gaps in my own armor better than any foe does: under the arm, behind the knee, the throat when the chin lifts.",
		"Every harness has a few honest holes. Mine are the armpit and the back of the knee, and I fight as if everyone knows it.",
	},
	["cls.warrior.muse.w28.armor.026"] = {
		"presses a thumb hard against the inside of a dented bracer until the metal pops back out with a small tink.",
		"braces a dented piece of armor on {g:his|her} knee and pushes from the inside until the bulge gives way with a click.",
		"squints into a crumpled vambrace, finds the angle, and coaxes the dent out with the heel of {g:his|her} hand.",
	},
	["cls.warrior.muse.w28.armor.027"] = {
		"Armor doesn't win anything. It buys time, blow by blow, and time is what the rest of the work needs.",
		"Mail never ended a fight. It just keeps me in it long enough for the weapon to finish the sentence.",
	},
	["cls.warrior.muse.w28.armor.028"] = {
		"wipes out the inside of a helm with a rag, sniffs it, and sets it down a little farther away.",
		"turns a helm over, peers into the lining, and decides some things are better left unexamined.",
	},
	["cls.warrior.muse.w28.armor.029"] = {
		"Good armor doesn't make me brave. It makes my bravery cheaper, and that's nearly the same thing.",
		"With iron on, the same fear costs less to step through.",
		"The rings don't stop me being afraid. They just shorten the distance between afraid and going anyway.",
	},
	["cls.warrior.muse.w28.armor.030"] = {
		"The armor gets cleaned before I do. It's the one that has to be ready.",
		"Gear before face, every time. A dirty face never let a blade through.",
	},
	["cls.warrior.muse.w28.armor.031"] = {
		"draws a palm slowly down the front of {g:his|her} mail, feeling each ring under the skin like a row of small teeth.",
		"runs a finger along a line of mended rings, newer and brighter than the rest, and stops where the patch ends.",
	},
	["cls.warrior.muse.w28.armor.032"] = {
		"Every layer I add is a trade with my own feet. More iron, slower legs; fewer rings, quicker wounds.",
		"Armor is a bargain struck with the legs. Each piece added is a step lost somewhere further down the road.",
	},
	["cls.warrior.muse.w28.armor.033"] = {
		"Tight enough to stay put, loose enough to move in. That's all a strap has to know.",
		"A strap has two jobs: don't slip, don't strangle. Most manage one.",
	},
	["cls.warrior.muse.w28.armor.034"] = {
		"Worn, mail is heavy. Carried in a bundle, it's impossible. It only makes sense on a body.",
		"Armor weighs half as much on the shoulders as it does in the arms. Never carry it; wear it.",
	},
	["cls.warrior.muse.w28.armor.035"] = {
		"pushes the mail hood back off {g:his|her} head and lets it hang at the neck, ringing faintly against the collar.",
		"tugs the coif of mail down onto {g:his|her} shoulders and runs both hands through flattened hair.",
	},
	["cls.warrior.muse.w28.armor.036"] = {
		"If I ever fall for good, someone will strip off the mail and sell it. I hope they at least haggle well.",
		"Armor outlives the one inside it more often than not. Mine will go to a stranger someday, dents and all.",
	},
	["cls.warrior.muse.w28.armor.037"] = {
		"The first real mail I've owned. It's too long in the sleeve and I keep catching it on things, and I love it.",
		"Mail of my own, at last. It drags and clinks and pinches, and I check it's still on me every few steps.",
		"This coat of rings was made for someone broader. I'll grow into it, or it will grow into me.",
	},
	["cls.warrior.muse.w28.armor.038"] = {
		"I still move as if the armor weren't there, and it reminds me at every corner. Trainers say the body learns its new width.",
		"The armor and I haven't yet agreed on how much room I take up. Doorposts keep settling the question.",
	},
	["cls.warrior.muse.w28.armor.039"] = {
		"Leather straps die first. Rings and plates outlast them easily; it's the stitching that decides when a harness retires.",
		"Iron lasts. The leather holding it together is what fails, always at the worst buckle.",
		"I could wear the same rings for a long time. The straps I replace far more often, whether they like it or not.",
	},
	["cls.warrior.muse.w28.armor.040"] = {
		"punches a new hole in a strap with the point of a knife, frowning, and tries the buckle in it.",
		"cuts a fresh length of leather, threads it through a buckle, and pulls it taut against {g:his|her} knee to stretch it.",
	},
	["cls.warrior.muse.w28.armor.041"] = {
		"A coat of mail is a few thousand small promises, each ring holding hands with four others. I try to be worthy of them.",
		"Every ring in the mail is linked to its neighbors. Break one and the rest close ranks. There's a lesson in that I keep almost learning.",
	},
	["cls.warrior.muse.w28.armor.042"] = {
		"Armor is a weight you stop feeling and start being. Taking it off, I feel like a stone lifted off a stone.",
		"By midway through a march the mail isn't a load anymore; it's simply how heavy I am. Taking it off is a strange kind of shrinking.",
	},
	["cls.warrior.muse.w28.armor.043"] = {
		"hops twice on the spot to settle the mail, then a third time just to hear it.",
		"bounces on {g:his|her} toes until the mail stops sliding, then gives it an approving pat.",
	},
	["cls.warrior.muse.w28.armor.044"] = {
		"Gauntlets make clumsy fingers of everyone. I've learned to tie a knot, open a pouch and pick up a coin through iron.",
		"Through a gauntlet the world has no small things. Coins, laces, a bread crust: all of it a puzzle.",
	},
	["cls.warrior.muse.w28.armor.045"] = {
		"Some fights I only remember because the armor does: a scrape on the greave, a ring missing at the cuff, a buckle bent the wrong way.",
		"The armor keeps a better diary than I do. Every mark is an entry, and I can't read half of them anymore.",
	},
	["cls.warrior.muse.w28.armor.046"] = {
		"checks the straps of {g:his|her} armor one by one with a quick pull, the way a sentry tries each door on the round.",
		"goes over every buckle with two fingers, quick and blind, like someone counting coins by touch alone.",
	},
	["cls.warrior.muse.w28.armor.047"] = {
		"Plate fits like a second skeleton laid over the first. It took weeks before the two of them agreed where the knees were.",
		"In plate, the joints of the armor have to line up with mine, or every step is an argument. A good armorer measures twice for that.",
	},
	["cls.warrior.muse.w28.armor.048"] = {
		"touches a drop of oil to each hinge of {g:his|her} plate with a feather: elbow, knee, elbow, knee, in strict order.",
		"works the elbow joint of {g:his|her} plate back and forth, listening for the squeal, then reaches for the oil.",
	},
	["cls.warrior.muse.w28.armor.049"] = {
		"Getting into plate without help takes as long as a meal and twice the patience. I've stopped pretending I'll ever be quick at it.",
		"Plate goes on in a set order, and skipping a step means starting over from the greaves. Ask me how I know.",
	},
	["cls.warrior.muse.w28.armor.050"] = {
		"In plate, edges stop worrying me. It's the heavy, blunt things I watch now: they don't need to get through, only to arrive.",
		"Plate turns most cuts into noise. What still frightens me is weight. A maul doesn't care what I'm wearing.",
		"The fear changes shape once the plate goes on. Less of the knife, more of the hammer.",
	},
	["cls.warrior.muse.w28.armor.051"] = {
		"lowers {g:himself|herself} onto a bench in full plate, and the bench has something to say about it.",
		"sits down in plate with the slow care of someone backing a loaded cart into a shed, and the seat creaks in protest.",
	},
	["cls.warrior.muse.w28.armor.052"] = {
		"Plate weighs more than mail, yet I tire less in it. The weight sits everywhere instead of hanging from the shoulders.",
		"Strange, but plate is kinder to the back than mail ever was. The load spreads itself over the whole body.",
	},
	["cls.warrior.muse.w28.armor.053"] = {
		"The old mail went for a handful of coin when the plate came. I still miss how quietly it let me sit down.",
		"I sold the mail when I moved up to plate. Some days I miss being able to reach my own back.",
	},
	["cls.warrior.muse.w28.armor.054"] = {
		"In plate, every step is announced. I've given up on surprising anyone.",
		"Nobody's ever been startled by a warrior in plate. Warned, yes, well in advance.",
	},
	["cls.warrior.muse.w28.armor.055"] = {
		"buffs a pauldron with a cloth until a stretched, unflattering face looks back out of it, then stops.",
		"rubs a smear from the curve of a shoulder plate and catches {g:his|her} own warped reflection, unimpressed.",
	},
	["cls.warrior.muse.w28.armor.056"] = {
		"Shut up in plate, I hear my own voice come back at me from inside the helm. It's the most private room I own.",
		"With the visor down, the world is a slot of light and a hollow echo of my own words. A small steel room for one.",
	},
	["cls.warrior.muse.w28.dread.001"] = {
		"The fingers tell me first. A small tremor on the grip, long before my head admits anything.",
		"My hands always know before I do. They go restless on the grip, and that's how I find out I'm afraid.",
	},
	["cls.warrior.muse.w28.dread.002"] = {
		"Fear is a poor measuring stick, but it's the one I carry. It's been wrong about big things and right about small ones.",
		"I used to read my fear as a warning. Now I read it more like a rumor: worth noting, rarely worth turning back for.",
	},
	["cls.warrior.muse.w28.dread.003"] = {
		"flexes {g:his|her} fingers against a faint tremor and waits, without fuss, for it to pass.",
		"presses one hand flat against {g:his|her} thigh until it stops shaking, then lets go as if nothing had happened.",
		"holds out a hand, palm down, and watches it until it stays perfectly still.",
	},
	["cls.warrior.muse.w28.dread.004"] = {
		"The fight itself I can manage. It's the stretch before it, with nothing to hit, that eats at me.",
		"Give me the blow over the waiting for it. The waiting has more teeth.",
	},
	["cls.warrior.muse.w28.dread.005"] = {
		"Dying I've mostly made peace with. What still scares me is being the gap someone else gets hurt through.",
		"My own death doesn't frighten me much. Being the weak spot that lets the harm through does.",
	},
	["cls.warrior.muse.w28.dread.006"] = {
		"Scared? Of course I'm scared. I'm just better than most at standing still about it.",
		"Everyone's afraid. I'm only afraid in heavier boots.",
		"Afraid? All the time. I've just never let it carry anything heavy.",
	},
	["cls.warrior.muse.w28.dread.007"] = {
		"It's never the big ones that scare me. It's the sound of something circling where I can't turn fast enough.",
		"One foe in front I understand. Footsteps I can't place are what make my shoulders go tight.",
	},
	["cls.warrior.muse.w28.dread.008"] = {
		"The longer I last in this trade, the more I know about what can go wrong. Knowledge makes poor company before a fight.",
		"When everything was new I wasn't afraid enough. Now I know too much to be fearless, and just enough to keep going.",
	},
	["cls.warrior.muse.w28.dread.009"] = {
		"Everyone else seems to know where to stand. I keep hoping nobody notices my knees.",
		"I hold the weapon the way I was shown and hope it can't tell how frightened I am.",
	},
	["cls.warrior.muse.w28.dread.010"] = {
		"taps two fingers on the grip in a slow, even count, as if setting a pace for something inside to follow.",
		"counts under {g:his|her} voice, low and steady, up to some number only {g:he|she} knows, then stops.",
	},
	["cls.warrior.muse.w28.dread.011"] = {
		"When the fear climbs, I name what I can see: the grip, my feet, the ground. Small, heavy words. They hold it down.",
		"My cure for the shakes is dull on purpose: count the buckles, test the edge, check the footing. Dull things don't panic.",
		"Fear hates a chore. Give it a strap to mend and it loses half its voice.",
	},
	["cls.warrior.muse.w28.dread.012"] = {
		"Oddly, the fear turns up late. During the fight it has nowhere to stand; afterward it finds me sitting down and takes its chance.",
		"My hands don't shake when it matters. They shake an hour later, over something as simple as a buckle.",
	},
	["cls.warrior.muse.w28.dread.013"] = {
		"If I wait until I'm not afraid, I'll be waiting forever. So: now.",
		"The fear never leaves first. I just have to go before it does.",
	},
	["cls.warrior.muse.w28.dread.014"] = {
		"What frightens me most isn't anything out there. It's how easily I could stop caring where the swinging ends.",
		"I'm less afraid of any foe than of the part of me that enjoys this a little too much.",
	},
	["cls.warrior.muse.w28.dread.015"] = {
		"I've learned to make things afraid of me. A roar, a step, the right look, and they scatter. It works too well to be proud of.",
		"There's a shout that sends foes running every which way. I use it, and every time I remember how it feels from the other side.",
	},
	["cls.warrior.muse.w28.dread.016"] = {
		"There's a fury I can call up that burns the fear right out of me. I'm grateful for it, and a little afraid of how well it works.",
		"When terror gets hold of me, I can turn my temper loose on it and watch it burn off. It has never once failed. That bothers me more than the fear did.",
	},
	["cls.warrior.muse.w28.dread.017"] = {
		"Teeth, claws, fire: fine. Deep water in full mail is the one thing I'll walk an hour out of my way to avoid.",
		"Name the beast and I'll face it. Put deep water between me and it and I'll go the long way round, every time.",
	},
	["cls.warrior.muse.w28.dread.018"] = {
		"Sometimes I'm only brave because someone is watching. I've decided that counts.",
		"Half my courage comes from not wanting to be seen without it. Vanity has saved more lives than anyone admits.",
	},
	["cls.warrior.muse.w28.dread.019"] = {
		"buckles a strap, unbuckles it, and buckles it once more in exactly the same hole.",
		"tests the edge, tests it a second time, and finally sets the weapon down as though it had been the one asking.",
	},
	["cls.warrior.muse.w28.dread.020"] = {
		"Fear strips the boasting off everyone. In the moment before a fight, I find out what I actually believe.",
		"Right before it starts, every pretense drops away. What's left is the truest version of me I ever meet.",
	},
	["cls.warrior.muse.w28.dread.021"] = {
		"Easy. Easy. You're steadier than I am, so you lead.",
		"Steady now. Somebody has to be, and you've no nerves to lose.",
	},
	["cls.warrior.muse.w28.dread.022"] = {
		"There's always someone faster. The day I forget it is the day I meet them.",
		"Somewhere there's a fighter better than me. I don't brood on it; I just train as if the meeting's close.",
		"Better fighters exist. That's not a worry, it's a reason to get up and practice.",
	},
	["cls.warrior.muse.w28.dread.023"] = {
		"What I fear isn't dying. It's lying somewhere unable to stand, listening to the fight go on without me.",
		"The thing I dread isn't the killing blow. It's the one that leaves me down, awake and useless, while it all carries on.",
	},
	["cls.warrior.muse.w28.dread.024"] = {
		"Brave is just scared with the feet pointed the right way.",
		"Courage? It's fear that's been handed something useful to do.",
		"Nobody brave ever felt brave. They just went anyway.",
	},
	["cls.warrior.muse.w28.dread.025"] = {
		"closes {g:his|her} eyes for a moment, opens them, and steps forward a pace as though answering a question.",
		"stands very still, then nods once to no one, the small private nod people give before something unpleasant.",
	},
	["cls.warrior.muse.w28.dread.026"] = {
		"Left boot first, always. I don't believe it helps. I just don't want to find out.",
		"I keep one small ritual before trouble: tighten the left glove first. Nonsense, of course. I'd never skip it.",
	},
	["cls.warrior.muse.w28.dread.027"] = {
		"If the one in front shakes, everyone behind shakes too. So I keep mine inside, where it can't spread.",
		"Fear runs down a line faster than any order. The front has to hold it in, or nobody behind will.",
	},
	["cls.warrior.muse.w28.dread.028"] = {
		"Fighting is the easy courage. The hard kind is walking into a dark tunnel with no idea what lives at the end of it.",
		"Give me a foe I can see. It's the unlit doorway, the bend in the passage, that asks for real nerve.",
	},
	["cls.warrior.muse.w28.dread.029"] = {
		"Fear or good sense? From the inside they wear the same face.",
		"Cowardice and wisdom sound identical in my head. I go with whichever would still let me look people in the eye.",
	},
	["cls.warrior.muse.w28.dread.030"] = {
		"Some fights are lost before they start, and the only courage left is to say so and walk away.",
		"Knowing when a fight can't be won is its own kind of nerve. Plenty of brave fools never found it.",
	},
	["cls.warrior.muse.w28.dread.031"] = {
		"glances back over {g:his|her} shoulder once, briefly, then sets {g:his|her} eyes forward and keeps them there.",
		"looks behind {g:him|her}, as anyone might, and then quite deliberately stops looking.",
	},
	["cls.warrior.muse.w28.dread.032"] = {
		"Things that terrified me early on, I can barely picture now. Fear keeps poor records.",
		"Most of what once frightened me has faded to a vague shape. Fear shouts loudly and remembers badly.",
	},
	["cls.warrior.muse.w28.dread.033"] = {
		"Feet down. Hands shut. Eyes up. That's all it takes.",
		"Feet, grip, eyes. One after the other. Good.",
	},
	["cls.warrior.muse.w28.dread.034"] = {
		"When the fear gets loud I think about who'd be behind me. It doesn't make me braver. It just makes running a lot harder.",
		"I keep a few reasons close for when my nerve wears thin. They aren't grand. They're faces, mostly.",
	},
	["cls.warrior.muse.w28.dread.035"] = {
		"Trainers say fear is the oldest thing in any fighter and courage the youngest. The young one has to be fed every day.",
		"Fear was in me first, long before any training. Courage came later, and it has to be fed like anything young.",
	},
	["cls.warrior.muse.w28.dread.036"] = {
		"I'm not fearless. I just have a terrible memory for how the last one went.",
		"People think I'm fearless. Truth is, I forget to be scared until it's far too late to bother.",
	},
	["cls.warrior.muse.w28.dread.037"] = {
		"Fear rarely finds me in a fight. It waits for moments like this one, when my hands are empty.",
		"It's in the quiet stretches that the doubt slips in. Give me something to do and it has to wait outside.",
	},
	["cls.warrior.muse.w28.dread.038"] = {
		"sets {g:his|her} feet, lifts {g:his|her} chin a fraction, and stares at nothing as if outfacing something.",
		"tips {g:his|her} jaw up a stubborn inch and keeps it set against an opponent nobody else can see.",
	},
	["cls.warrior.muse.w28.dread.039"] = {
		"When fear and anger turn up together, I hand the reins to the anger. It's the worse companion and the better driver.",
		"Fear freezes; anger moves. When I can't be rid of either, I pick the one with legs.",
	},
	["cls.warrior.muse.w28.dread.040"] = {
		"Hello, fear. Sit at the back and keep quiet.",
		"There you are, old fear. Find a seat. You're not steering.",
		"Ah, you. Stay out of my hands and there's no quarrel.",
	},
	["cls.warrior.muse.w28.dread.041"] = {
		"The day I stop being afraid altogether, somebody should take the weapon off me.",
		"A fighter with no fear left is just a hazard with a grip. I hope I never get there.",
	},
	["cls.warrior.muse.w28.dread.042"] = {
		"When I see someone young shaking before a fight, I don't tell them it passes. I tell them it's useful. That one's true.",
		"Telling a frightened recruit not to be afraid is useless. Telling them what to do with their hands works better.",
	},
	["cls.warrior.muse.w28.dread.043"] = {
		"jumps slightly at a sudden noise, scowls at it, and pretends very convincingly that nothing happened.",
		"starts at some small sound, hand halfway to the weapon, then lowers it with an embarrassed grunt.",
	},
	["cls.warrior.muse.w28.dread.044"] = {
		"Turning back only postpones it. I'd meet the same fear later, wearier and ashamed. Better to go through it now.",
		"Whatever I run from waits for me. It's cheaper to pay the fear in full the first time.",
	},
	["cls.warrior.muse.w28.dread.045"] = {
		"walks a few paces, stops, turns back, and walks the same few paces once more, like a sentry with no post.",
		"paces a short, tight line back and forth, wearing a groove of impatience into the ground.",
	},
	["cls.warrior.muse.w28.dread.046"] = {
		"laughs once, quietly, at some thought, and the laugh does not quite reach {g:his|her} eyes.",
		"makes a dry joke to no one, waits as if for an answer, and then lets the silence have the last word.",
	},
	["cls.warrior.muse.w28.dread.047"] = {
		"presses {g:his|her} knuckles to {g:his|her} brow and stays like that a moment, gathering something.",
		"covers {g:his|her} eyes with one hand for the space of a slow count, then lowers it, face composed.",
	},
	["cls.warrior.muse.w28.dread.048"] = {
		"holds a stare at nothing in particular until it turns into a contest, and loses it.",
		"fixes a point in the distance with a hard look, then glances away first and seems annoyed about it.",
	},
	["cls.warrior.muse.w28.dread.049"] = {
		"I'm brave enough for most things and sensible enough for the rest.",
		"Courage covers the big things. Sense covers everything else. I try to carry both.",
	},
	["cls.warrior.muse.w28.drill.001"] = {
		"marks four points on the ground with the toe of a boot and steps from corner to corner, never once looking down.",
		"scuffs a small square into the ground with a heel, then walks its corners in turn, eyes held level the whole time.",
		"steps out an invisible square, front, side, back, side, and starts it the other way round without a pause.",
	},
	["cls.warrior.muse.w28.drill.002"] = {
		"Practice dummies: the most patient teachers alive. Worst footwork, though.",
		"No sparring partner ever forgave me like a straw dummy does. None ever moved so little, either.",
	},
	["cls.warrior.muse.w28.drill.003"] = {
		"A dummy stays where you left it. The first thing anything alive does is take one step to the side, and half the yard goes out of my head.",
		"All that work on a target that never moves. Then something living shifts its weight, and I have to find the drill from scratch.",
		"Posts don't sidestep. That single fact is the whole distance between the yard and the road.",
	},
	["cls.warrior.muse.w28.drill.004"] = {
		"Trainers hand out practice weapons heavier than the real thing. Cruel for a month, and then the real weapon feels like it's helping.",
		"Drill with the weighted wooden one, fight with the real one. The trick is ancient, and it still works on me.",
	},
	["cls.warrior.muse.w28.drill.005"] = {
		"Fifty cuts from the strong side, fifty from the weak. The weak side still loses, but by less each week.",
		"My left and my right are two different students. One learns fast and gets lazy; the other is slow and never forgets.",
		"The weak hand gets the extra hour. It complains the whole time, and it improves the whole time.",
	},
	["cls.warrior.muse.w28.drill.006"] = {
		"sits down on the ground in full gear, then rises without using {g:his|her} hands, slowly, and does it a second time faster.",
		"drops to one knee, comes up, drops to the other knee, comes up, as though rehearsing being knocked down.",
	},
	["cls.warrior.muse.w28.drill.007"] = {
		"Left foot. Left foot. The other left foot.",
		"Feet, I'm begging you. Just once, do what you were taught.",
		"Whose feet are these? They certainly weren't at the lesson.",
	},
	["cls.warrior.muse.w28.drill.008"] = {
		"Drills empty the head better than ale does. Same moves, same count, and for a while there's nothing to decide.",
		"When my thoughts get loud I run the oldest drill I know. By the end my mind has gone quiet and only my arms are still talking.",
	},
	["cls.warrior.muse.w28.drill.009"] = {
		"A move isn't learned when it feels good. It's learned when it feels boring, when I can do it thinking about something else entirely.",
		"The point of a drill is to make a move dull. Dull means it will still be there when everything else is noise.",
		"Boredom is the sign. The day a technique bores me, I can finally trust it.",
	},
	["cls.warrior.muse.w28.drill.010"] = {
		"In the yard you stop when the arm gives out. Out in the world the arm gives out and you keep going, which is the one thing no yard can drill.",
		"Practice has an end: someone calls a halt. A fight never calls a halt for you.",
	},
	["cls.warrior.muse.w28.drill.011"] = {
		"A sparring partner pulls the blow an inch before it lands. Nothing else ever pulls anything, and that inch is where I live.",
		"Blunt practice weapons and partners who hold back. A kind way to learn, and the fights later are never kind about it.",
		"Sparring is a conversation where both sides agree to lie a little. The foe never agreed to anything.",
	},
	["cls.warrior.muse.w28.drill.012"] = {
		"holds the weapon straight out at arm's length and keeps it there, unmoving, long after most arms would have begun to tremble.",
		"lifts the weapon level and simply holds it, watching the far end for the first sign of a waver.",
	},
	["cls.warrior.muse.w28.drill.013"] = {
		"The hardest drill was never strength. It was keeping my eyes open when something came at my face.",
		"A flinch costs a blink. Trainers spend weeks swinging past your nose until you stop paying it.",
		"Eyes open on the hit. Simple to say. It took longer to learn than anything I can lift.",
	},
	["cls.warrior.muse.w28.drill.014"] = {
		"practices stepping backward, short and careful, weight kept forward, as seriously as anyone ever practiced an attack.",
		"retreats three measured steps, never letting a heel drag, then advances the same three, as if both directions mattered equally.",
	},
	["cls.warrior.muse.w28.drill.015"] = {
		"turns sharply on the ball of one foot to face nothing behind {g:him|her}, then turns back, as if checking that the world stayed put.",
		"pivots a half turn, guard rising with the movement, then a half turn back, the armor barely making a sound.",
		"spins to face an empty space, decides it is still empty, and spins back with an air of mild disappointment.",
	},
	["cls.warrior.muse.w28.drill.016"] = {
		"Drills have a rhythm, and rhythms can be read. Somewhere along the way I learned to break my own count on purpose.",
		"One, two, three, every time, and anything with sense learns to wait for three. So now, sometimes, there is no three.",
	},
	["cls.warrior.muse.w28.drill.017"] = {
		"Nobody checks whether I keep up the drills between trainers. That's exactly why it counts.",
		"No trainer watching, nobody to impress. The drill gets done anyway, or I start getting worse without noticing.",
		"Skipping practice never hurts on the day. It sends its bill a month later, in the middle of something.",
	},
	["cls.warrior.muse.w28.drill.018"] = {
		"Once more. Slower, and properly.",
		"Slowly. If it's wrong slow, it's wrong fast.",
		"Half speed. Then I'll see.",
	},
	["cls.warrior.muse.w28.drill.019"] = {
		"brings the weapon up into a guard, lowers it, and brings it up once more, each time stopping it at exactly the same height.",
		"raises the guard and lowers it, raises and lowers, as patient as someone sanding wood.",
	},
	["cls.warrior.muse.w28.drill.020"] = {
		"Why does someone always paint a face on the practice dummy? And why does it always look disappointed in me?",
		"Every straw dummy wears the same painted frown. I'm starting to take it personally.",
	},
	["cls.warrior.muse.w28.drill.021"] = {
		"A practice post hit long enough starts to lean toward the side its fighters favor. Look at a yard's posts and you know what its people forget.",
		"The posts in any training yard lean the same way. That's not the ground; it's everyone's strong arm.",
		"I can read a training yard by its posts: dented high, dented low, leaning left. Every one is a confession.",
	},
	["cls.warrior.muse.w28.drill.022"] = {
		"repeats one step forward until it makes no sound at all, then nods, and repeats it a few more times for good measure.",
		"works a single movement over and over, listening to the armor, adjusting until not one buckle clinks.",
	},
	["cls.warrior.muse.w28.drill.023"] = {
		"draws a cut out so slowly it barely moves, eyes fixed on {g:his|her} own elbow the whole way through.",
		"sends a stroke through the air at a crawl and stops it halfway, frowning at the angle of {g:his|her} wrist.",
		"moves through a single strike at a snail's pace, pausing at each point of it like someone reading a hard page.",
	},
	["cls.warrior.muse.w28.drill.024"] = {
		"Trainers scratch a line behind your heels and dare you to cross it. I still feel that line on bad days, wherever I'm standing.",
		"A mark on the ground behind my boots, and a voice saying not one step past it. The mark is long gone, and I still won't cross it.",
	},
	["cls.warrior.muse.w28.drill.025"] = {
		"Most drills want room. The useful ones work in a corridor: short arcs, elbows in, nothing that needs a backswing.",
		"I practice small on purpose. Not every fight leaves room for a big backswing.",
		"Big drills for the yard, small drills for everywhere else. Most fights happen in everywhere else.",
	},
	["cls.warrior.muse.w28.drill.026"] = {
		"cuts through empty air with full force, on purpose, lets the weight carry {g:him|her} off balance, and studies exactly how that feels.",
		"throws a deliberately overlong stroke, stumbles half a step after it, and nods as if a suspicion had been confirmed.",
	},
	["cls.warrior.muse.w28.drill.027"] = {
		"stands on one foot in full gear, the other knee raised, and stays there wobbling with a fixed and stubborn look.",
		"tests {g:his|her} balance by lifting one boot off the ground, then the other, the armor shifting with each try.",
		"balances on one leg for as long as the armor allows, which is not long, and tries the other leg out of fairness.",
	},
	["cls.warrior.muse.w28.drill.028"] = {
		"spends a long, unhurried while loosening each joint in turn before trying a single real movement.",
		"works through wrists, elbows, shoulders, hips and knees in slow order, as if waking each one by name, before taking up any guard.",
	},
	["cls.warrior.muse.w28.drill.029"] = {
		"On a bad day the drill is still the drill. Feet, guard, cut. At least that part of the day does what I tell it.",
		"Some days nothing goes right but the practice. Then I take the practice, and let it be enough.",
		"When the rest is a mess, the oldest drill still knows its way. I follow it, and it brings me back to myself.",
	},
	["cls.warrior.muse.w28.drill.030"] = {
		"Practice is losing to myself, slowly, until I stop.",
		"Every drill is a fight against me. I'm winning, mostly.",
	},
	["cls.warrior.muse.w28.drill.031"] = {
		"picks the worst footing within reach and runs a short footwork drill across it, deliberately.",
		"steps onto the most uneven patch nearby and works a guard there, as if flat ground were a luxury not worth getting used to.",
	},
	["cls.warrior.muse.w28.drill.032"] = {
		"Every training yard is flat and swept. I've never once fought on anything flat and swept.",
		"The yards teach footwork on smooth ground. Nobody brings mud, roots or stairs to a lesson.",
		"Smooth, level, raked clean: the yard. Name one fight that looked like that.",
	},
	["cls.warrior.muse.w28.drill.033"] = {
		"In drill there's a voice keeping count. In a fight the count is gone, and I find out whether I ever learned it myself.",
		"Drills come with a cadence. Fights come with noise. Learn the cadence well enough to carry it inside.",
	},
	["cls.warrior.muse.w28.drill.034"] = {
		"mutters something about the wrist, turns it a fraction, and tries the same small movement once more.",
		"says 'elbow' quietly, to nobody, and tucks it in.",
		"scolds {g:his|her} own grip in a low voice, resets each finger, and tries the stroke a second time.",
	},
	["cls.warrior.muse.w28.drill.035"] = {
		"Weight on the front foot. Good. Now don't think about it.",
		"Chin down, knees soft. Better. Much better.",
		"Shorter step. There. Keep that one.",
	},
	["cls.warrior.muse.w28.drill.036"] = {
		"Discipline is a dull word for a dull thing: doing the drill on the days it feels useless. Those are most of the days.",
		"Nobody needs discipline for the good days. It's for the ones when the drill feels like it leads nowhere.",
	},
	["cls.warrior.muse.w28.drill.037"] = {
		"practices little jabs with the butt end of the weapon, the sort of blow no one ever boasts about.",
		"rehearses a few quick knocks with the hilt end of the weapon, close in, the kind meant for a foe who is far too near.",
	},
	["cls.warrior.muse.w28.drill.038"] = {
		"One fault a day. I pick it out, drill only that, and leave the rest of my sins for later.",
		"Trying to fix everything at once fixes nothing. This week it's the left hand; the rest can wait in line.",
		"Faults queue up politely if I let them. One at a time at the front, the others sulking behind.",
	},
	["cls.warrior.muse.w28.drill.039"] = {
		"practices a short, sliding step forward, feet never quite leaving the ground, then the same step back.",
		"slides forward a pace without lifting {g:his|her} boots, then back, then forward, the motion small and economical.",
	},
	["cls.warrior.muse.w28.drill.040"] = {
		"closes {g:his|her} eyes, finds the guard by feel alone, then opens them to check. Almost right; {g:he|she} shuts them for another try.",
		"stands with eyes shut and sets the stance by feel, shifting a heel, a shoulder, the angle of the weapon, until something seems to click.",
	},
	["cls.warrior.muse.w28.drill.041"] = {
		"Ninety-eight. Ninety-nine. Lost count. Starting over.",
		"How many was that? Never mind. More.",
		"That's forty. Or fifty. Let's say forty, to be safe.",
	},
	["cls.warrior.muse.w28.drill.042"] = {
		"The real test of a drill is the third hour, when the arms have stopped trying to impress anyone.",
		"Anyone drills well while fresh. What the yard is really after is the shape that survives tiredness.",
	},
	["cls.warrior.muse.w28.dwarf.001"] = {
		"The Mountaineers stand the passes of Khaz Modan with a gun on one shoulder and an axe on the other. Every dwarven warrior gets measured against them, like it or not.",
		"Ask any dwarf what a proper fighter looks like and you'll hear a Mountaineer described: short, square, patient, and never once seen running.",
		"Mountaineers don't boast. They turn up where the trouble is and stay put. That's the mark my people set.",
	},
	["cls.warrior.muse.w28.dwarf.002"] = {
		"Bronzebeard, Wildhammer, Dark Iron: three clans and one old war for a throne. Any dwarf who picks up a weapon picks up a splinter of that quarrel along with it.",
		"The War of the Three Hammers ended long ago and never quite stopped. Dwarven warriors still train with one eye on the deep places where the Dark Iron went.",
	},
	["cls.warrior.muse.w28.dwarf.003"] = {
		"Fighting a Dark Iron is like fighting a cousin raised in the same hall. Same low guard, same drop of the left shoulder before a swing. I hate how well I know it.",
		"The Dark Iron hit like dwarves, because they are. There's no surprise in it, only a long and bitter familiarity.",
		"A Dark Iron fights from the same root as I do. That's what makes it ugly: there's no stranger to hate, only kin gone wrong.",
	},
	["cls.warrior.muse.w28.dwarf.004"] = {
		"taps a dent in the armor with one knuckle and listens to the note the way a smith would, then gives a short nod: the iron is still sound.",
		"knocks twice on a dented piece of armor, head tilted, judging the ring of it with a dwarf's ear for metal.",
	},
	["cls.warrior.muse.w28.dwarf.005"] = {
		"Mining and fighting turn out to be one trade. Find the fault, strike it square, then wait for the whole thing to give. The miners of Ironforge would nod at that.",
		"Stone teaches patience to anyone who digs it. You don't beat a seam in one blow, and you don't beat a foe that way either.",
	},
	["cls.warrior.muse.w28.dwarf.006"] = {
		"Built low and built to last, like the halls of Ironforge.",
		"Low to the ground is where the work gets done. Ask any miner.",
		"Tall folk fall farther. Dwarves just settle.",
	},
	["cls.warrior.muse.w28.dwarf.007"] = {
		"A dwarf doesn't buy a weapon. A dwarf commissions an argument with a smith: two hours on the balance, one on the haft, and ten minutes on the price.",
		"Dwarven smiths will sell a weapon to anyone, but they'll only argue with another dwarf. The arguing is where the good ones come from.",
	},
	["cls.warrior.muse.w28.dwarf.008"] = {
		"Ale after a fight, never before. Every dwarven sergeant says it, and then the Thunderbrew folk argue the order.",
		"For a dwarf there's a mug waiting at the end of every hard day. Not as a reward: as the proper way of setting the day down.",
	},
	["cls.warrior.muse.w28.dwarf.009"] = {
		"Magni Bronzebeard is a king who could still hold a line beside his own guard. I'd find it hard to swing for any ruler who couldn't.",
		"Our king laughs loud and fights well, the old guards of Ironforge say. A dwarven warrior wants exactly that on the throne.",
	},
	["cls.warrior.muse.w28.dwarf.010"] = {
		"A dwarf lives long enough to wear out three pairs of knees. The trick of this trade is getting the first pair past the first century.",
		"Long lives are a mixed gift in my line of work. More years to learn, and more years to feel every lesson in the joints.",
	},
	["cls.warrior.muse.w28.dwarf.011"] = {
		"The Explorers' League swears my people were shaped from stone by titan hands. If that's so, it would explain why taking a blow comes easier to me than ducking one.",
		"Down in Uldaman, they say, lie the answers to where dwarves came from. Stone, most likely. It would explain the stubbornness.",
	},
	["cls.warrior.muse.w28.dwarf.012"] = {
		"sits down on whatever is nearest and draws a whetstone along the edge in long, unhurried strokes, never fast and never stopping, the way dwarven smiths work.",
		"works the edge with a stone and a dwarf's patience, each stroke the same length as the last, as if the steel were being asked rather than told.",
	},
	["cls.warrior.muse.w28.dwarf.013"] = {
		"The Wildhammer left Grim Batol and never went back. Old dwarves say some ground is cursed. A warrior learns the smaller version: some ground isn't worth holding.",
		"Grim Batol was a fortress once, and now no dwarf will set foot in it. My people know better than most that a hall can be lost for good.",
	},
	["cls.warrior.muse.w28.dwarf.014"] = {
		"The Wildhammer fight from gryphon-back and throw their hammers. A Bronzebeard keeps both boots on the stone and the hammer in hand. Neither will ever admit the other has a point.",
		"Fling a hammer and you've thrown your hammer away, a Bronzebeard would say. A Wildhammer would answer that you've only lent it to the other fellow's skull.",
	},
	["cls.warrior.muse.w28.dwarf.015"] = {
		"Troggs came up out of the deep stone and took a whole city from the gnomes. Dwarves fight them without sport and without mercy, and with one eye on the tunnel behind.",
		"There's no talking to a trogg. My people learned that in the tunnels long before Gnomeregan fell.",
	},
	["cls.warrior.muse.w28.dwarf.016"] = {
		"Most dwarves trust a gun to open the conversation and something heavy to close it. I like the order. It's polite.",
		"A shot to say hello, a hammer to say goodbye. The Mountaineers didn't invent the idea, but they perfected it.",
	},
	["cls.warrior.muse.w28.dwarf.017"] = {
		"stamps each boot down in turn, settling {g:his|her} weight like a miner testing whether a tunnel floor will bear it.",
		"plants {g:his|her} feet wide and low, that broad dwarven base that looks as if it would take a cart to shift.",
		"shifts from boot to boot until the footing feels right, as unhurried about it as a mason setting a cornerstone.",
	},
	["cls.warrior.muse.w28.dwarf.018"] = {
		"In the Second War the Horde overran Khaz Modan and dug out its iron for their own forges. Ironforge held. Every dwarf remembers which mines were taken, and that memory keeps an edge on it.",
		"The orcs dug our mountains for their war once, the histories say. Ironforge never fell. That's the ground every dwarven warrior grows up standing on.",
	},
	["cls.warrior.muse.w28.dwarf.019"] = {
		"Dwarves go in shorter and lower than anyone expects. The tall ones keep swinging at where they think my head ought to be.",
		"Every foe taller than me has the same blind spot, and it's roughly my size.",
	},
	["cls.warrior.muse.w28.dwarf.020"] = {
		"If it's stone, I'll lean on it. If it's anything else, I'll have a word with the mason first.",
		"Stone under my boots, iron on my back, a mug somewhere ahead. That's all a dwarf asks.",
	},
	["cls.warrior.muse.w28.dwarf.021"] = {
		"holds the weapon at eye level and sights down the haft for any warp, one eye shut, the way a dwarven craftsman checks a new handle.",
		"turns the weapon slowly, squinting along its length for a bend nobody else would ever see.",
	},
	["cls.warrior.muse.w28.dwarf.022"] = {
		"raises the weapon an inch in a short salute to nobody, the kind dwarven guards trade at a change of post, and lowers it again without comment.",
		"gives the empty air a curt dwarven nod, chin down and back up, as if acknowledging some comrade who isn't there.",
	},
	["cls.warrior.muse.w28.dwarf.023"] = {
		"Khaz Modan's been dug, burned and invaded, and the mountain hasn't moved an inch. Neither will I.",
		"Mountains don't retreat. I was raised among them and picked up the habit.",
	},
	["cls.warrior.muse.w28.dwarf.024"] = {
		"A gnome would put a spring in this. A human would hang a tassel on it. A dwarf just makes it heavier.",
		"Lighter weapons are for folk with somewhere to be. I'm a dwarf. I'm already there.",
	},
	["cls.warrior.muse.w28.forsaken.001"] = {
		"Many of the Forsaken who carry steel carried it for Lordaeron first. The drills came back before the names did.",
		"Whatever this body did before, its hands still know how to hold a guard. The Forsaken keep what the grave forgot to take.",
		"The kingdom that trained these arms is gone. The arms are still here, and they've found new orders to follow: their own.",
	},
	["cls.warrior.muse.w28.forsaken.002"] = {
		"Fear tries to take hold of me and finds nothing to grip. The Lich King held this mind once. Nothing smaller gets to.",
		"Terror, charm, sleep: they slide off a will that broke free of the Lich King. I fight with that freedom like another weapon.",
		"The Lich King himself once tried to own this mind. After him, nothing out in the world has the knack of frightening it.",
	},
	["cls.warrior.muse.w28.forsaken.003"] = {
		"Living fighters flag after an hour. I don't, not in that way. What wears out in me is slower, and it doesn't grow back.",
		"I don't tire like the living. I wear, like leather. Rest does nothing for that; a stitcher does a little.",
	},
	["cls.warrior.muse.w28.forsaken.004"] = {
		"tugs at a line of stitches along {g:his|her} forearm, testing each knot like a strap before a march.",
		"pulls a loose thread from a seam in {g:his|her} own skin, frowns, and ties it off with practiced fingers.",
	},
	["cls.warrior.muse.w28.forsaken.005"] = {
		"The Dark Lady gave us our wills back. The least a Forsaken who fights can do is use one to stand in front of her people.",
		"Sylvanas broke the Lich King's hold and asked loyalty in return. I give it with the weapon, which is the only way I know.",
	},
	["cls.warrior.muse.w28.forsaken.006"] = {
		"The Scarlet Crusade calls us abominations and burns whatever it catches. I give them the chance to say it to my face. Few finish the sentence.",
		"The Crusade keeps a pyre ready for every Forsaken. I've decided they'll have to come and light mine themselves.",
		"Every Crusader I meet thinks fire will save the world from me. The weapon disagrees, briefly.",
	},
	["cls.warrior.muse.w28.forsaken.007"] = {
		"Pain? I remember pain. This is more like a rumor of it.",
		"Cut me if you like. After the grave, this barely counts as news.",
	},
	["cls.warrior.muse.w28.forsaken.008"] = {
		"A living body mends on its own. Mine has to be mended, by needle or by potion, and it keeps a record of every repair.",
		"Wounds don't close on me the way they did. They stay open, politely, until someone sews them shut.",
	},
	["cls.warrior.muse.w28.forsaken.009"] = {
		"flexes a hand where the bones show through, watching the joints work like the parts of a well-kept tool.",
		"rolls a bare-boned shoulder, and something inside clicks into place with a small, dry sound.",
	},
	["cls.warrior.muse.w28.forsaken.010"] = {
		"Arthas gave this kingdom to the Scourge, and I was part of the gift. Now I fight to make sure it was a poor bargain for him.",
		"The prince who ended Lordaeron sits far to the north, they say, on a throne of ice. Every Scourge thing I cut down is a message I mean him to get.",
	},
	["cls.warrior.muse.w28.forsaken.011"] = {
		"Nothing to feed, nothing to bleed, nothing to bury twice. The Horde got a bargain in me.",
		"Doesn't need feeding, doesn't need tucking in, doesn't stay down. Ask any quartermaster: I'm a dream.",
	},
	["cls.warrior.muse.w28.forsaken.012"] = {
		"The Deathguard hold the Glades with dead soldiers who chose to go on soldiering. When I take up the weapon, I'm one of them in spirit if not at a post.",
		"Every Deathguard post in Tirisfal is a dead soldier saying no to the Scourge, every day afresh. I like belonging to that refusal.",
	},
	["cls.warrior.muse.w28.forsaken.013"] = {
		"works {g:his|her} jaw until it sits right again, a small, practiced correction, like straightening a helm.",
		"rests a hand on {g:his|her} ribs and taps once, twice, listening to the hollow sound, then leaves it be.",
	},
	["cls.warrior.muse.w28.forsaken.014"] = {
		"Pain reaches me dull and late, like news from a far town. It means I fight on longer, and that I have to look down to see how bad it is.",
		"The living know they're hurt by how it feels. I check by looking. A Forsaken who fights learns to glance over the body the way one checks a map.",
		"My wounds don't shout at me the way they used to. They mutter. I've learned to listen for the mutter.",
	},
	["cls.warrior.muse.w28.forsaken.015"] = {
		"Free will is a fine thing to have. Better still, it can hold a weapon.",
		"Nobody commands this arm but me now. It took dying to learn what that's worth.",
	},
	["cls.warrior.muse.w28.forsaken.016"] = {
		"The orcs fight beside me and won't meet my eyes. That's fine. I didn't join the Horde to be liked, only to be useful.",
		"Thrall's people tolerate us. Tolerance is a thin shield, but I'm good at standing behind thin things and making them hold.",
	},
	["cls.warrior.muse.w28.forsaken.017"] = {
		"stands without shifting at all, in the perfect, unbothered stillness the living can never quite manage.",
		"waits with no small fidgets, no shifting of weight, as still as a post someone forgot to take down.",
	},
	["cls.warrior.muse.w28.forsaken.018"] = {
		"Dying holds no terror for me now; I've done it. Being made a puppet once more does, and that is what I fight against.",
		"Death I know. It's that icy voice in the head I won't go back to. Better to be cut apart than hear it a second time.",
	},
	["cls.warrior.muse.w28.forsaken.019"] = {
		"Steel rusts, leather rots, and so do I. Between the three of us, upkeep is a full-time trade.",
		"I oil the weapon and I treat my own skin with much the same salve. Neither of us complains.",
	},
	["cls.warrior.muse.w28.forsaken.020"] = {
		"lifts {g:his|her} head, and the faint glow of {g:his|her} eyes settles on nothing in particular for a long, patient moment.",
		"narrows {g:his|her} glowing eyes as if sighting along the weapon, though the weapon is at rest.",
	},
	["cls.warrior.muse.w28.forsaken.021"] = {
		"I don't remember the face I had. I remember the stance. Odd, which things survive.",
		"The name, the house, the faces: mostly gone. How to set my feet against a rush: perfectly kept.",
	},
	["cls.warrior.muse.w28.forsaken.022"] = {
		"Dead. Not finished.",
		"Put in the ground once. Got up. I'll keep getting up.",
	},
	["cls.warrior.muse.w28.forsaken.023"] = {
		"picks a flake of something dry from {g:his|her} knuckles, studies it without much interest, and flicks it away.",
		"tilts {g:his|her} head at an angle no living neck would allow, considering the weapon, then straightens it with a faint creak.",
	},
	["cls.warrior.muse.w28.front.001"] = {
		"Being in front isn't brave. It's a job with a very short description: go first, stay put.",
		"First through every door is a job, not a title. The pay is no better, and the bruises come extra.",
		"The front is the simplest place there is. Nothing to decide, only to hold.",
	},
	["cls.warrior.muse.w28.front.002"] = {
		"If I go down first, at least everyone else gets a warning.",
		"Think of me as the warning. The loud, armored, rather expensive warning.",
		"I'm the early sign that things are going badly. A very sturdy sign.",
	},
	["cls.warrior.muse.w28.front.003"] = {
		"From the front the view never changes: whatever is coming, and nothing in between.",
		"Nobody stands in front of me. That's the whole of the job, and the whole of the fear.",
		"In front, there's nobody to watch and learn from. You find things out first, and you find them out for everyone.",
	},
	["cls.warrior.muse.w28.front.004"] = {
		"drifts, without seeming to notice, to the foremost edge of wherever {g:he|she} happens to be standing.",
		"takes up a place half a step ahead of nothing in particular, out of a habit older than any reason for it.",
	},
	["cls.warrior.muse.w28.front.005"] = {
		"People step behind me without thinking about it. I've come to take that as the highest compliment the trade offers.",
		"Nobody asks to stand behind me. They just do it, the moment something growls. I never mind.",
		"When folk drift behind my shoulder without a word, I know I'm doing the work right.",
	},
	["cls.warrior.muse.w28.front.006"] = {
		"I've made my peace with dying. It's dying stupidly that still worries me: a loose strap, a slick stone, a sneeze.",
		"When it comes, I hope it's quick and catches me in the middle of something useful. Dying in line at the smith's would be an insult.",
		"Death passes me often enough to nod. One day it will stop to talk.",
	},
	["cls.warrior.muse.w28.front.007"] = {
		"Front row has its perks. You never miss the start of anything.",
		"Best seat in the house. Terrible for your health.",
		"First in line for everything. Glory, teeth, all of it.",
	},
	["cls.warrior.muse.w28.front.008"] = {
		"Fear doesn't go away when you're the one in front. It just has nowhere to hide, so it stands beside you and looks too.",
		"Being in front leaves no room to be afraid for long. There's always something to do with the hands.",
		"Up front, the fear sees what I see. It likes the view no better than I do, and it stays anyway.",
	},
	["cls.warrior.muse.w28.front.009"] = {
		"glances back over {g:his|her} shoulder once, counting nothing, then turns to face forward again.",
		"looks behind {g:him|her} out of habit, as if to see who might need covering, and finds only the way already walked.",
	},
	["cls.warrior.muse.w28.front.010"] = {
		"Getting hit is the job. Getting hit well is the craft.",
		"Any fool can take a blow. The trade is taking it where it does least harm, and then taking the next one too.",
		"I'm paid in blows taken. There are worse jobs, though at the moment I can't name one.",
	},
	["cls.warrior.muse.w28.front.011"] = {
		"Hero? No. Furniture. Very sturdy furniture that happens to hit back.",
		"Think of me as a wardrobe with opinions.",
		"I'm less of a hero and more of a heavy cupboard someone put in the doorway.",
	},
	["cls.warrior.muse.w28.front.012"] = {
		"There's a moment, every time I go first, when only I have arrived. It lasts less than a glance, and it's the loneliest place I know.",
		"Going first means arriving alone, every time. Help is always a step behind, and a step can be very long.",
	},
	["cls.warrior.muse.w28.front.013"] = {
		"The ones in front get the bruises; the ones behind get to describe them later, at length.",
		"The front line: where everybody's first idea gets tried out on me.",
		"Plenty of things have bitten me before anyone else. None of them enjoyed it as much as they hoped.",
	},
	["cls.warrior.muse.w28.front.014"] = {
		"steps in front of an empty space, as if someone might come along and need it filled.",
		"rolls {g:his|her} shoulders forward, not to loosen them but to remind them what they're for.",
		"lifts {g:his|her} chin a little, the way people do who are used to being the first thing others see.",
	},
	["cls.warrior.muse.w28.front.015"] = {
		"I'm not in front because I'm the best. I'm in front because I'll mind it least.",
		"Others have quicker hands and sharper minds. I have a thick hide and a stubborn streak, and up front those count for more.",
	},
	["cls.warrior.muse.w28.front.016"] = {
		"If I fall, somebody sell the armor. It owes me.",
		"When my turn comes, bury me without the gear. I've paid for it twice already.",
		"Should I drop, don't waste the armor on a grave. It has more work in it than I do.",
	},
	["cls.warrior.muse.w28.front.017"] = {
		"When something goes wrong, eyes turn to whoever's wearing the most iron. I've stopped pretending not to notice.",
		"People look to the armor first. Not to the face inside it: the armor. I try to deserve it anyway.",
		"There's a look strangers give me when the noise starts: half hope, half 'well, go on, then.'",
	},
	["cls.warrior.muse.w28.front.018"] = {
		"steps half a pace to one side, as if to let someone shelter behind, then notices nobody's there and steps back.",
		"absently puts out an arm to stop someone stepping forward, meets only empty air, and lowers it without comment.",
	},
	["cls.warrior.muse.w28.front.019"] = {
		"The odds of the one in front are not good. I did the sums once and decided never to do them twice.",
		"Whoever goes first gets hit first. I knew it going in, which is either wisdom or its opposite.",
	},
	["cls.warrior.muse.w28.front.020"] = {
		"Last words? I'll think of some once I've stopped being hit.",
		"If they ever carve anything for me, keep it short: 'stood here.'",
		"A short epitaph, please. Something like 'got in the way, on purpose.'",
	},
	["cls.warrior.muse.w28.front.021"] = {
		"In front, I always learn how bad it is before anyone else. A terrible privilege, and I wouldn't give it up.",
		"The one in front reads the trouble before anyone. Most days I'd rather be illiterate.",
	},
	["cls.warrior.muse.w28.front.022"] = {
		"Whoever walks in front spends a life looking at what's coming and never at who follows. I wonder what my back looks like from there.",
		"I know the face of trouble better than the faces behind me. That's the trade, and it's lonelier than it sounds.",
	},
	["cls.warrior.muse.w28.front.023"] = {
		"Wherever the trouble is, that's my side of the room.",
		"First in, last out. Not a motto. Just a habit.",
	},
	["cls.warrior.muse.w28.front.024"] = {
		"I've stopped thinking of myself as someone who fights. Mostly I'm a place: the place trouble stops.",
		"I'm less a weapon than a spot on the ground that won't be crossed.",
	},
	["cls.warrior.muse.w28.front.025"] = {
		"grins at nothing, the short sour grin of someone who has just pictured {g:his|her} own funeral and found it poorly attended.",
		"chuckles quietly at some private joke, the dark kind that only makes sense to people who stand in front.",
	},
	["cls.warrior.muse.w28.front.026"] = {
		"Bruises are receipts. I've been paid in full, it seems, and then some.",
		"Every bruise is a blow that came to me instead of someone softer. I keep them like a ledger in my favor.",
	},
	["cls.warrior.muse.w28.front.027"] = {
		"I open the way so the plan, whatever it is, at least has a beginning.",
		"Somebody has to turn 'maybe' into 'now'. Up front, that's me.",
	},
	["cls.warrior.muse.w28.front.028"] = {
		"Life in the front row isn't long. Luckily, neither is my attention.",
		"Standing in front is a short career. I've decided to make mine a long one out of spite.",
	},
	["cls.warrior.muse.w28.front.029"] = {
		"squares {g:his|her} shoulders toward the most open side, the one trouble would likeliest use, and keeps them there.",
		"turns so that nothing can come from behind, and only then lets {g:his|her} shoulders drop a little.",
	},
	["cls.warrior.muse.w28.front.030"] = {
		"If I die in front, at least nobody will have to look far for me.",
		"The bright side of falling first: the body is easy to find.",
	},
	["cls.warrior.muse.w28.front.031"] = {
		"I'm not afraid of being hit. I'm afraid of the gap beside me, the one I can't cover.",
		"What keeps me awake isn't the blow I'll take. It's the one that slips past.",
	},
	["cls.warrior.muse.w28.front.032"] = {
		"Want some courage? Borrow mine: stand behind me. That's what I'm for.",
		"Courage is mostly a matter of where you stand. Behind me, it comes easy.",
	},
	["cls.warrior.muse.w28.front.033"] = {
		"People ask if it's frightening, being in front. It is. It's also the one place where the view isn't somebody's back.",
		"At least in the front row nobody treads on your heels.",
	},
	["cls.warrior.muse.w28.front.034"] = {
		"pats {g:his|her} own armored chest twice, as if to reassure it that it will be first in line soon enough.",
		"taps a dented pauldron with one knuckle; the dent, as usual, is on the front.",
	},
	["cls.warrior.muse.w28.fury.001"] = {
		"Every fight starts with me empty. For the first few blows I've good intentions and nothing behind them.",
		"At the outset there's nothing in me to spend. The first exchanges run on plain stubbornness, until the heat catches.",
		"No heat at the start, ever. I go in unlit and borrow the spark from the first knocks.",
	},
	["cls.warrior.muse.w28.fury.002"] = {
		"Fury doesn't keep. It's fresh bread, not hard rations: good while it's warm, gone by the next fight.",
		"I can't put any of it by. Whatever heat a fight hands me, the fight takes back when it ends.",
		"Whatever the fight lends, it collects at the close. I walk off with empty pockets every time.",
	},
	["cls.warrior.muse.w28.fury.003"] = {
		"Insults don't feed it. Words bounce off. Only a blow, given or taken, puts anything in the pot.",
		"Shout at me all you like: nothing rises. The fury listens to fists and edges, never to talk.",
		"Taunts are wasted on me. My temper is fed by knocks, not by name-calling.",
	},
	["cls.warrior.muse.w28.fury.004"] = {
		"sits very still after the fight, hands pressed flat on {g:his|her} knees, until they stop wanting to close.",
		"keeps both hands flat on {g:his|her} thighs for a while, as if holding down something that might still get up.",
	},
	["cls.warrior.muse.w28.fury.005"] = {
		"Give me a moment. The angry part of me hasn't heard that it's over.",
		"One moment. Some of me hasn't been told the fight ended.",
		"Hold on. My temper's still running and hasn't noticed the road stopped.",
	},
	["cls.warrior.muse.w28.fury.006"] = {
		"Don't take the tone personally. It's left over from before.",
		"Sorry. That came out louder than I meant. The fight's still in my voice.",
	},
	["cls.warrior.muse.w28.fury.007"] = {
		"The fury never picks the target. I do. That's the whole of the discipline, and the part that comes last.",
		"It brings the strength; I bring the aim. When those two swap places, someone gets hurt who shouldn't.",
		"I let it push. I never let it steer.",
	},
	["cls.warrior.muse.w28.fury.008"] = {
		"It climbs in landings, like stairs. Irritation, then heat, then the red, then a strange clean place at the top where everything is simple.",
		"I know each step of it: the sting, the warmth, the red haze, and above that a cold clarity I don't fully trust.",
		"Four rungs: annoyed, hot, red, and then a stillness at the very top that frightens me a little.",
	},
	["cls.warrior.muse.w28.fury.009"] = {
		"Sometimes when the fury drains, something sadder rushes in to fill the space it leaves. I never know what it is. I wait for it to pass.",
		"The heat goes out and, now and then, a sorrow with no name walks in behind it. It doesn't stay long. It doesn't need to.",
	},
	["cls.warrior.muse.w28.fury.010"] = {
		"A stubbed toe between fights: a flash of the old heat, and nowhere at all to put it. I end up apologizing to the toe.",
		"Knock my head on a low beam in a quiet moment and the fury twitches awake, looks around, finds nothing, and sulks off.",
		"Nothing wakes my temper like a small, stupid hurt with no foe attached to it.",
	},
	["cls.warrior.muse.w28.fury.011"] = {
		"Fury makes everything loud and sharp-edged. After, the world looks washed out, like a tunic left too long in the tub.",
		"In the thick of it every color shouts. Once it ebbs, things go faded and soft, and I squint at them as if they'd changed.",
		"The fury paints everything bright. When it leaves, it takes the paint with it.",
	},
	["cls.warrior.muse.w28.fury.012"] = {
		"laughs, short and too loud, at nothing in particular, then looks faintly surprised at {g:himself|herself}.",
		"lets out a bark of a laugh with no joke behind it, the last of the heat finding a way out.",
		"chuckles for no reason, a rough sound, and shakes {g:his|her} head at it.",
	},
	["cls.warrior.muse.w28.fury.013"] = {
		"Being angry and being strong feel the same from inside. Only one of them is any use the next day.",
		"From the inside, temper and strength wear the same coat. I've learned to check who's in it before I act.",
		"Anger flatters me. It whispers that I'm strong, and sometimes I'm only loud.",
	},
	["cls.warrior.muse.w28.fury.014"] = {
		"Never ask me anything right after. Ask me once I've sat down with some bread.",
		"Questions later. Give me a seat and a heel of bread, and I'll be civil again.",
	},
	["cls.warrior.muse.w28.fury.015"] = {
		"The fury has no memory. Afterward I can't put the blows in order; there's just heat, and then this.",
		"Ask me later how the fight went and I'll shrug. While it burns, nothing gets written down.",
	},
	["cls.warrior.muse.w28.fury.016"] = {
		"It rises exactly as much as I've been hit, no more and no less. Fairer than most grudges.",
		"There's an honesty in it. It measures what the fight gave me, pays it back in full, then forgets.",
		"It never overcharges. A blow in, a blow's worth of heat out.",
	},
	["cls.warrior.muse.w28.fury.017"] = {
		"I've stopped trying to summon it by remembering. Sitting quiet, thinking over old fights: nothing. It only answers to the real thing.",
		"Fury won't come for a memory. I tried it once, out of curiosity. It sent no reply.",
	},
	["cls.warrior.muse.w28.fury.018"] = {
		"unclenches a fist and studies the four small crescents {g:his|her} nails have left in the palm.",
		"opens a hand that has been shut too long and finds the marks of {g:his|her} own fingernails in it.",
	},
	["cls.warrior.muse.w28.fury.019"] = {
		"speaks very softly for a while after the fight, as if paying back the noise from before.",
		"lowers {g:his|her} voice almost to nothing, setting down every word the way one sets down something hot.",
		"goes gentle and low-voiced with every word, as if the shouting earlier had used up all the loud ones.",
	},
	["cls.warrior.muse.w28.fury.020"] = {
		"Tiredness and temper share a door. When small things start to make me angry, it's my body asking for a rest.",
		"If a knot in a lace makes me want to hit something, I'm not angry. I'm worn through.",
	},
	["cls.warrior.muse.w28.fury.021"] = {
		"I have a temper. It just keeps strict working hours.",
		"Yes, I've a temper. It starts work with the first blow and goes home with the last.",
		"Temper? Plenty. I just keep it for the work.",
	},
	["cls.warrior.muse.w28.fury.022"] = {
		"After a hard fight I'm oddly polite. Please, thank you, after you. The fury takes all the rudeness with it when it goes.",
		"Once the heat has gone I catch myself holding doors and saying sorry, as if the anger had used up every rough edge in me.",
		"The rough edges go out with the heat. What's left says please.",
	},
	["cls.warrior.muse.w28.fury.023"] = {
		"Fury makes me careless with my own skin. I find the cuts afterward, one by one, like coins in an old coat.",
		"While it burns I feel nothing. Later I go over myself like a ledger and find entries I never made.",
	},
	["cls.warrior.muse.w28.fury.024"] = {
		"kicks a loose pebble away, hard, then watches it go with an odd mix of satisfaction and shame.",
		"aims a kick at nothing in particular, misses it, and seems calmer for having tried.",
	},
	["cls.warrior.muse.w28.fury.025"] = {
		"Without a fight to feed it, the fury is a fire in a shut stove: all heat, no use, and a smell of something burning.",
		"Anger with nothing to hit just sours. I'd rather walk it off than sit and stew in it.",
		"A temper without a target is a pot boiling with the lid on.",
	},
	["cls.warrior.muse.w28.fury.026"] = {
		"I distrust warriors who are always calm and warriors who are always furious. The good ones are both, in the right order.",
		"Calm first, fury in the middle, calm again after. Get the order wrong and the trade eats you.",
	},
	["cls.warrior.muse.w28.fury.027"] = {
		"Walking away from an argument costs me more than walking into a fight. Nobody hands out bruises for it, but it's the harder work.",
		"Swallowing a sharp word is a drill too. I'm worse at it than at any other.",
	},
	["cls.warrior.muse.w28.fury.028"] = {
		"Stand back a bit. I don't bite. I'm just still humming.",
		"Give me some room for a moment. The heat hasn't quite settled.",
	},
	["cls.warrior.muse.w28.fury.029"] = {
		"A merchant shorts me a coin and there's no fury at all, only plain annoyance. It's weaker than rage, and it lasts far longer.",
		"Battle anger is gone in minutes. Being cheated at a stall can stay with me all down the road.",
		"Rage is quick and clean. Pettiness is slow and has excellent stamina.",
	},
	["cls.warrior.muse.w28.fury.030"] = {
		"stands apart for a while before speaking to anyone, letting whatever is left of the fight cool off at a distance.",
		"keeps to {g:himself|herself} a moment, arms folded, waiting for the temper to leave {g:his|her} shoulders.",
	},
	["cls.warrior.muse.w28.fury.031"] = {
		"At the very top of it I stop hearing words. A name could be called and I'd miss it. That's the part that frightens me.",
		"When it's at full burn, speech turns to noise. I've promised myself to keep one ear open, and I don't always manage.",
	},
	["cls.warrior.muse.w28.fury.032"] = {
		"Early in a fight it's like pushing a cart uphill. Somewhere past the third blow the slope tips, and it starts pushing me.",
		"The first moments are all effort and no lift. Then the heat catches, and I'm running downhill with it.",
		"Late to every fight, the fury, but it never leaves early.",
	},
	["cls.warrior.muse.w28.fury.033"] = {
		"You and I are both cooling off. Don't look at me like that.",
		"There. That's the end of the shouting, for you and me both.",
	},
	["cls.warrior.muse.w28.fury.034"] = {
		"The angriest I get is never in a fight. It's at myself, an hour later, picking over a mistake. That anger has no use and no end.",
		"Fury at a foe burns clean. Fury at my own mistakes smolders for days, and teaches me less than I'd like.",
	},
	["cls.warrior.muse.w28.fury.035"] = {
		"rubs {g:his|her} face hard with both hands, as if scrubbing off an expression {g:he|she} no longer needs.",
		"drags both palms down {g:his|her} face, and the glare that was there seems to come away in {g:his|her} hands.",
	},
	["cls.warrior.muse.w28.fury.036"] = {
		"It doesn't belong to me. It arrives with the fight like a hired hand, works hard, and leaves with the wages.",
		"It visits; it doesn't live here. Turns up at the first knock, leaves at the last, never says goodbye.",
		"Hired help, the fury. Good worker, poor company, never stays for supper.",
	},
	["cls.warrior.muse.w28.fury.037"] = {
		"Someone asked me if I enjoy being angry. I enjoy when it stops.",
		"Do I like the fury? I like the quiet right after it more.",
	},
	["cls.warrior.muse.w28.fury.038"] = {
		"A clean fight leaves no grudge. It's the drawn-out ones, the foe that kept slipping away, that leave a splinter of temper in me for hours.",
		"The quick ones I forget at once. The ones that ran, came on, ran off again: those leave me sour all down the road.",
	},
	["cls.warrior.muse.w28.fury.039"] = {
		"Early on, the fury frightened me. Now it's an old colleague: I know its moods better than my own.",
		"There was a time it scared me, the way it took over. These days I know its habits, and it knows mine.",
	},
	["cls.warrior.muse.w28.fury.040"] = {
		"taps a foot, stops, taps again, the leftover heat of the fight trying to get out through the heel.",
		"can't keep still for a while: shifts, paces, picks things up and puts them down.",
		"drums {g:his|her} fingers on a knee, quick and uneven, until the rhythm slows by itself.",
	},
	["cls.warrior.muse.w28.fury.041"] = {
		"Fury makes me feel taller than I am. It's a lie, but a useful one, as long as I remember it's a lie.",
		"In the heat I'm twice my size. Afterward I shrink to ordinary, and ordinary is who has to walk on.",
	},
	["cls.warrior.muse.w28.fury.042"] = {
		"Rage leaves a taste behind, like a copper coin held on the tongue. It fades slower than the heat does.",
		"Afterward there's a flat metal taste in my mouth, the tang of an old coin, that water never quite rinses out.",
		"The heat goes. The coin taste on the tongue stays a while longer.",
	},
	["cls.warrior.muse.w28.gnome.001"] = {
		"Plate cut for a gnome costs as much as plate cut for a tauren. The smith explains about the extra rivets and the fiddly joints. I explain that I'll be wearing it into the same fights.",
		"Small plate is still plate. Every smith in Ironforge charges me full price and then measures me twice, as if I might have grown.",
	},
	["cls.warrior.muse.w28.gnome.002"] = {
		"Being small means nearly every foe swings downward. A gnome warrior learns to love the space under a blow; there's always more of it than they think.",
		"Most fighters were taught to hit someone their own size. That leaves a gnome plenty of room to work in.",
	},
	["cls.warrior.muse.w28.gnome.003"] = {
		"takes a tiny screwdriver from a belt pouch and adjusts a buckle by a hair, then tests it, then sets it back by half a hair.",
		"fishes a little gnomish wrench out of a pocket and tightens a fitting on the armor that nobody but a gnome would know was there.",
		"squints at a hinge in the armor, mutters a figure, and gives it a quarter-turn with a tool small enough to lose in a palm.",
	},
	["cls.warrior.muse.w28.gnome.004"] = {
		"I fight for a city with troggs in its corridors and poison in its air. Some days that makes the weapon heavier. Some days it's the only thing that makes it light.",
		"Gnomeregan is still down there, full of troggs and foul air. Every gnome warrior carries that address somewhere behind the ribs.",
	},
	["cls.warrior.muse.w28.gnome.005"] = {
		"The poison that drove my people out was let loose on purpose, to stop the troggs. It killed nearly as many gnomes as it saved. A warrior learns from that: the bold stroke and the right one aren't always the same.",
		"Gnomeregan was lost to a desperate plan, not a lazy one. I think about that before I commit to anything all at once.",
	},
	["cls.warrior.muse.w28.gnome.006"] = {
		"Whoever goes down into Gnomeregan knows the one at the bottom of it was a gnome once, and a trusted one. Treachery has a face my size.",
		"Thermaplugg sold out his own city, the survivors say. I don't need to hate troggs to fight them. I save the hating for him.",
	},
	["cls.warrior.muse.w28.gnome.007"] = {
		"Height is a number. Reach is a number. Stubbornness doesn't fit on the scale.",
		"Measure me any way you like. You'll run out of ruler before I run out of nerve.",
		"Small is a size, not a verdict.",
	},
	["cls.warrior.muse.w28.gnome.008"] = {
		"Gnome recruits in Ironforge drill beside dwarves, and the dwarves keep shouting at them to get lower. There is no lower. We've checked.",
		"Dwarven trainers tell everyone to crouch. Telling a gnome is just a dwarven joke that has gone on far too long.",
	},
	["cls.warrior.muse.w28.gnome.009"] = {
		"balances the weapon across one finger to find its center, marks the spot with a stub of chalk, and looks deeply pleased with the number.",
		"lays the weapon over a knuckle, nudges it until it hangs level, and scribbles something on the back of a hand.",
	},
	["cls.warrior.muse.w28.gnome.010"] = {
		"I keep improving the weapon in my head: a counterweight here, a spring in the haft there. I've never built any of it. The designing is what keeps my hands steady.",
		"Every gnome warrior I've met has a better weapon drawn on a scrap of paper somewhere. The real one is just the draft that works.",
	},
	["cls.warrior.muse.w28.gnome.011"] = {
		"Gnomes think fast. In a fight that can be a problem: by the time one blow lands I've designed three better ones.",
		"My head runs ahead of my arms. The trick of the trade, for a gnome, is teaching it to wait for them.",
	},
	["cls.warrior.muse.w28.gnome.012"] = {
		"Aim lower. Everybody always aims too high.",
		"Down here. No, lower. There you go.",
		"Too high. Every single one of them starts too high.",
	},
	["cls.warrior.muse.w28.gnome.013"] = {
		"Troggs don't think, they swarm, and they keep coming long after anything sensible would stop. Gnomes who held the corridors against them still talk about the sound.",
		"Fighting troggs is like bailing a leaking boat. You don't win; you just keep the water down.",
	},
	["cls.warrior.muse.w28.gnome.014"] = {
		"My people live on borrowed floors in Ironforge. A warrior of an exiled people fights a little like a guest: hard, but careful not to break anything of the host's.",
		"The dwarves gave us Tinker Town and never asked for anything back. I suspect that's why so many gnomes take up a weapon. Some debts can only be repaid standing in front.",
	},
	["cls.warrior.muse.w28.gnome.015"] = {
		"steps up onto the nearest raised thing to get a better look around, then hops back down without the least embarrassment.",
		"goes up on tiptoe in all that armor to see past something, settles back with a clank, and pretends that was a stretch.",
	},
	["cls.warrior.muse.w28.gnome.016"] = {
		"A proper helm for a gnome has room for goggles. Dwarven smiths call it vanity. I call it seeing what's about to hit me.",
		"Ask a gnome warrior to choose between a thicker helm and a wider view, and watch the view win every time.",
	},
	["cls.warrior.muse.w28.gnome.017"] = {
		"Everything big has knees, and knees are exactly my height. The world is fairer than it looks.",
		"Ogres, bears, bad-tempered humans: all of them stand on joints that sit right at the end of my reach.",
	},
	["cls.warrior.muse.w28.gnome.018"] = {
		"Yes, it's heavy. Yes, I'm small. No, I don't need help carrying it.",
		"Before you ask: I carry it myself, and no, I won't explain how.",
	},
	["cls.warrior.muse.w28.gnome.019"] = {
		"Some of the gnomes left behind still walk the halls, changed by the poison. A gnome warrior has to be ready to meet a face from home with the weapon raised.",
		"The irradiated ones in Gnomeregan were neighbors once. I'd rather face a hundred troggs than one of them.",
	},
	["cls.warrior.muse.w28.gnome.020"] = {
		"High Tinker Mekkatorque talks of taking Gnomeregan back. I keep my edges keen the way some people drop coins in a jar: against the day.",
		"One day the call will come to march on Gnomeregan. I'd like to be among the gnomes who are ready, not the ones still reading the manual.",
	},
	["cls.warrior.muse.w28.gnome.021"] = {
		"tries a full swing, staggers half a step on the follow-through, and makes a small note about leverage in a pocket book.",
		"swings once, overbalances, catches {g:himself|herself}, and scribbles a correction to {g:his|her} own technique on a scrap of paper.",
	},
	["cls.warrior.muse.w28.gnome.022"] = {
		"produces a little oil can with a long spout and puts exactly one drop into each joint of the armor, counting them off in a whisper.",
		"works a tiny drop of oil into an elbow joint, flexes it, listens, and adds a second drop with the air of someone tuning an instrument.",
	},
	["cls.warrior.muse.w28.gnome.023"] = {
		"unfolds a creased schematic from a pouch, looks at it for a while, and folds it away again along the same old lines.",
		"takes out a worn sheet of gnomish drawings, smooths it flat on one knee, and puts it back without having changed a single line.",
	},
	["cls.warrior.muse.w28.gnome.024"] = {
		"Nobody expects the gnome to stand in front. That's exactly why it works: the foe spends its first swing being surprised.",
		"People see a gnome in armor and look past me for the real warrior. By the time they've found me, I've already started.",
	},
	["cls.warrior.muse.w28.guard.001"] = {
		"Half of carrying a shield is the elbow. Lock it wrong and every blow arrives in the shoulder.",
		"Nobody warns you that the shield arm lives in the elbow. Hold it slack and the shoulder pays for every knock.",
		"Elbow bent, never straight. A straight arm behind a shield is a lever, and the enemy gets to pull it.",
	},
	["cls.warrior.muse.w28.guard.002"] = {
		"slides a forearm through the straps of a shield, closes a fist on the handle, and tugs twice to see what gives.",
		"works an arm into a shield's straps and turns it a quarter, listening for the creak of loose leather.",
	},
	["cls.warrior.muse.w28.guard.003"] = {
		"Carry a shield long enough and you learn to read its rim. Every chip is a blow that went somewhere other than my face.",
		"The edge of a shield collects bites the way a tavern table collects knife marks. Each one is something my face never got.",
	},
	["cls.warrior.muse.w28.guard.004"] = {
		"Strapping on a shield is a promise made to whoever stands behind me: hit this, not them.",
		"When I take up a shield, I'm signing up to be the thing that gets hit. I sign every time.",
		"A shield on the arm says one thing to the room, louder than any boast: aim here.",
	},
	["cls.warrior.muse.w28.guard.005"] = {
		"The force of a stopped blow has to go somewhere. Mostly it goes into the teeth.",
		"A blocked blow doesn't vanish. It climbs the arm, settles in the collarbone, and stays for hours.",
		"Every knock on a shield gets passed along: wrist, elbow, shoulder, jaw. The jaw is where the parcel is delivered.",
	},
	["cls.warrior.muse.w28.guard.006"] = {
		"picks a splinter out of the face of a shield and flicks it away without looking.",
		"runs a thumb across the scored face of a shield, stopping at the deepest gouge as if to ask it something.",
	},
	["cls.warrior.muse.w28.guard.007"] = {
		"A shield covers one body well and two bodies badly. I've had to do that sum in a hurry more often than I'd like.",
		"One shield, one body. Stretch it over two and each of them gets half a wall.",
	},
	["cls.warrior.muse.w28.guard.008"] = {
		"Wood in the middle, iron round the edge, leather on the back, and a stubborn head behind it. That's a shield.",
		"Wood, iron, leather and one obstinate arm. Nobody's improved on the recipe.",
	},
	["cls.warrior.muse.w28.guard.009"] = {
		"Over the rim, never around it. The moment I peek past the edge is the moment something finds the gap.",
		"Eyes just above the rim, chin tucked behind it. Trainers say it a hundred times; the first nick on the cheek says it better.",
	},
	["cls.warrior.muse.w28.guard.010"] = {
		"Slung on the back, a shield catches on every doorframe and low beam. It only behaves when it's in front.",
		"On the march it bangs my legs and snags on every lintel. A shield is only polite when it's working.",
	},
	["cls.warrior.muse.w28.guard.011"] = {
		"sits with a shield propped against one knee, a hand resting on its rim the way someone keeps a hand on a sleeping hound.",
		"leans a shield against {g:his|her} shin and keeps two fingers hooked over the rim, even at rest.",
		"settles down beside a shield laid flat, close enough that one sideways reach would bring it up.",
	},
	["cls.warrior.muse.w28.guard.012"] = {
		"Some days I carry a shield, some days I leave it and take the heavier weapon. Neither choice is braver; they just cost different things.",
		"Shield or no shield is really a question about who pays: me now, or me later.",
	},
	["cls.warrior.muse.w28.guard.013"] = {
		"A flat shield takes the whole blow. Tilt it a little and half of it skids off into the dirt.",
		"Strength holds a shield up. Angle is what makes it work: let the blow slide away instead of stopping it dead.",
		"Never meet a blow square. Turn the face of the shield a touch and let the edge find nothing to bite.",
	},
	["cls.warrior.muse.w28.guard.014"] = {
		"Don't lean on that shield. It's had a hard week, same as me.",
		"Mind the shield, would you? It's been hit enough for one week.",
	},
	["cls.warrior.muse.w28.guard.015"] = {
		"From behind a shield every blow sounds the same: a flat wooden knock, as if someone were building a house on the other side.",
		"Behind the boards, a fight sounds like a carpenter's shop. Knock, knock, a split, a curse that isn't mine.",
	},
	["cls.warrior.muse.w28.guard.016"] = {
		"sights along the edge of a shield like a carpenter judging a plank, and frowns at the warp.",
		"holds a shield out at arm's length, tilts it toward the light, and sighs at a new bow in the boards.",
	},
	["cls.warrior.muse.w28.guard.017"] = {
		"With a shield up, I make a little patch of quiet behind me. Somebody always ends up standing in it.",
		"A raised shield makes a small space where nothing lands. It's never empty for long.",
	},
	["cls.warrior.muse.w28.guard.018"] = {
		"One arm for the weapon, one for the shield, and after enough of this they no longer match. Lopsided, but usefully so.",
		"The arm that carries the shield has grown thicker than the other one. Tailors find this hilarious.",
	},
	["cls.warrior.muse.w28.guard.019"] = {
		"When I've a shield on my arm, it's for whoever stands behind it, not just me.",
		"A shield's too big for one person. That's why, when I carry one, I stand in front of people.",
	},
	["cls.warrior.muse.w28.guard.020"] = {
		"Unstrap a shield after a long day and the arm floats up on its own, as if it's forgotten how light it is.",
		"Take the shield off and the arm keeps holding it for a while, raised a little, guarding nothing.",
		"Once the shield is off, the empty arm hovers in front of me like a dog that won't believe the walk is over.",
	},
	["cls.warrior.muse.w28.guard.021"] = {
		"taps the iron boss at the center of a shield, once, and seems reassured by the dull note.",
		"flicks a fingernail against the boss of a shield and nods at the sound, like a cooper testing a barrel.",
	},
	["cls.warrior.muse.w28.guard.022"] = {
		"A shield makes me wider, and to every archer in sight wider means friendlier.",
		"With a shield up I'm a bigger target, and everybody with a bow takes it personally.",
	},
	["cls.warrior.muse.w28.guard.023"] = {
		"I forget most fights within the week. The shield doesn't. It keeps them all, in wood, where anyone can read them.",
		"Whatever I've forgotten, the face of a shield has kept: a list of blows written in splinters.",
		"My memory is poor for fights. The boards of a shield remember each one, and never in my favor.",
	},
	["cls.warrior.muse.w28.guard.024"] = {
		"A good shield is also a tray, a seat, a cutting board and, on bad days, a sled.",
		"Tray, stool, chopping board. A shield earns its keep long after the fighting stops.",
	},
	["cls.warrior.muse.w28.guard.025"] = {
		"The handle of a shield is held with a fist, never with the fingers. Fingers are exactly what the edge of a blow is hunting.",
		"Close the whole fist on the shield's grip. A finger left outside the leather is a finger lent to the enemy.",
	},
	["cls.warrior.muse.w28.guard.026"] = {
		"hammers a loose nail back into the rim of a shield with the pommel of the weapon, three careful taps.",
		"knocks a lifting rivet flat on the edge of a shield, using the weapon's pommel for a hammer.",
		"turns a shield face down on {g:his|her} knees and drives home a nail that has been working loose, then tests it with a thumb.",
	},
	["cls.warrior.muse.w28.guard.027"] = {
		"The weapon arm is for my own quarrels. The shield arm belongs to whoever needs it.",
		"One hand is mine to use. The other, the one behind the shield, I lend out.",
	},
	["cls.warrior.muse.w28.guard.028"] = {
		"Every merchant raps a shield with a knuckle to prove it's sound. I'd like to see one try with an axe.",
		"The seller always knocks on it and says listen. I'm listening for something else: the noise it'll make when it splits.",
	},
	["cls.warrior.muse.w28.guard.029"] = {
		"Behind a shield I'm allowed to be small for a moment. Nobody sees it, and the moment passes.",
		"There's a kind of fear a shield is good for: it lets me crouch without giving an inch.",
	},
	["cls.warrior.muse.w28.guard.030"] = {
		"swings a shield round onto {g:his|her} back and shakes out the freed arm, fingers spread, as if flicking water off them.",
		"hoists a shield onto {g:his|her} back by its strap and lets the empty arm hang and sway, like a rope once the bucket is off.",
	},
	["cls.warrior.muse.w28.guard.031"] = {
		"At first I flinched behind a shield. Now I watch the blow come all the way in, because I know where it will stop.",
		"Learning to keep the eyes open behind a shield took longer than learning to lift it.",
		"The shield arm learned its work quickly. The eyelids took far longer to stop shutting at every knock.",
	},
	["cls.warrior.muse.w28.guard.032"] = {
		"Trainers like to say the shield came before the wall: a wall you could carry to wherever the trouble was.",
		"The saying in every training yard: a wall waits for trouble, a shield walks out to meet it.",
	},
	["cls.warrior.muse.w28.guard.033"] = {
		"A shield's straps leave their own mark: a band across the forearm, smooth as a bracelet, that never quite goes.",
		"Wear a shield long enough and the strap draws a ring on the forearm that no washing takes off.",
	},
	["cls.warrior.muse.w28.guard.034"] = {
		"rests {g:his|her} chin on the rim of an upright shield and watches nothing in particular for a while.",
		"plants a shield upright and folds both arms over its rim, chin on the backs of {g:his|her} hands.",
		"stands a shield on its edge and leans on it like a farmer on a gate, in no hurry at all.",
	},
	["cls.warrior.muse.w28.guard.035"] = {
		"Meet the blow, don't wait for it. A shield pushed out a hand's width takes half what a waiting one does.",
		"Waiting behind a shield is how the arm gets folded. Step into the blow and it lands before it has its full weight.",
	},
	["cls.warrior.muse.w28.guard.036"] = {
		"Every shield splits eventually. The trick is to be holding the next one when it does.",
		"Wood gives out. It isn't a betrayal, just wear. I try to retire a shield before it retires me.",
		"No shield lasts. The ones that crack in the yard are lucky; the rest crack where it matters.",
	},
	["cls.warrior.muse.w28.honor.001"] = {
		"Honor is mostly small. Paying the smith what I owe. Not stealing the easy kill out of someone else's fight.",
		"Nobody sees most of it: a debt settled on time, a foe left to whoever was fighting it first. That's the bulk of honor.",
	},
	["cls.warrior.muse.w28.honor.002"] = {
		"Killing gets easier. I keep waiting to feel worse about that, and the waiting is the only part that hurts.",
		"The first ones stayed with me for a long while. These days they leave as soon as the edge is clean, and I can't tell which version of me to trust.",
		"Every kill used to cost me something. The price keeps dropping, and I can't decide whether that's a bargain.",
	},
	["cls.warrior.muse.w28.honor.003"] = {
		"looks down at {g:his|her} own hands for a long moment, turning them over as if checking whose they are.",
		"studies the back of one glove, then the palm, with the quiet attention of someone reading a letter twice.",
	},
	["cls.warrior.muse.w28.honor.004"] = {
		"People call me honorable. Mostly I'm just too slow to sneak off without paying.",
		"My reputation for honor rests on one thing: I lie terribly. My face gives everything away.",
	},
	["cls.warrior.muse.w28.honor.005"] = {
		"When a foe drops the weapon and backs off, I let it go. A fight can be over without being finished.",
		"Some foes give up halfway. I've learned to let them. Chasing down someone who has stopped fighting is a different trade.",
		"Mercy costs me a little risk and buys me a quieter head. So far the bargain holds.",
	},
	["cls.warrior.muse.w28.honor.006"] = {
		"Strangers have started stepping aside when I pass. I'd like to think it's respect. It may just be the dents.",
		"People make room for me these days. Respect, or the dents in the armor? I've never asked which.",
	},
	["cls.warrior.muse.w28.honor.007"] = {
		"I don't fight because I enjoy it. I fight because when I don't, someone smaller usually pays for it.",
		"Ask why I do this and I'll give a different answer every time. The true one is plain: somebody weaker was standing in the path of something worse.",
	},
	["cls.warrior.muse.w28.honor.008"] = {
		"Coin, pride, a reason to get up. I could dress it in nobler words, but I'd know.",
		"Part of it's the pay and part of it's the pride. The rest I'm still finding out.",
	},
	["cls.warrior.muse.w28.honor.009"] = {
		"Small promises first. Whoever breaks those has no business swearing big ones.",
		"My word is short and I keep it. Longer promises are for people with better knees.",
	},
	["cls.warrior.muse.w28.honor.010"] = {
		"Courage is a loan. Each time I spend it, something comes to collect: a knee that won't bend right, a flinch that wasn't there before.",
		"Nobody tells you bravery sends a bill. It comes later, in small amounts, and it never stops arriving.",
	},
	["cls.warrior.muse.w28.honor.011"] = {
		"pauses beside nothing in particular and bows {g:his|her} head briefly, as though passing a grave only {g:he|she} can see.",
		"lowers {g:his|her} head for a moment, lips shaping a few words meant for no one living.",
	},
	["cls.warrior.muse.w28.honor.012"] = {
		"Once people decide you're brave, they stop asking whether you'd like to go first.",
		"The trouble with a name for courage: every door with something nasty behind it, somebody holds it open for me.",
		"Get known for nerve and you'll never again be asked to wait at the back. I miss the back.",
	},
	["cls.warrior.muse.w28.honor.013"] = {
		"Was that a foe, or just something frightened that came at me? I'll never know, and the edge doesn't care.",
		"Some of what I've cut down was only guarding a den. I try to remember that before I let myself feel proud.",
	},
	["cls.warrior.muse.w28.honor.014"] = {
		"Being in front means nobody's there to tell me it's fine. So I tell myself, out loud if needed.",
		"The front is a lonely spot with the best view. I've made my peace with both.",
	},
	["cls.warrior.muse.w28.honor.015"] = {
		"Trainers teach the low blows along with the clean ones. They leave the choosing to me, and that's the harder lesson.",
		"Every dirty trick works. That was never the question. The question is what I'd be afterward.",
	},
	["cls.warrior.muse.w28.honor.016"] = {
		"straightens a little, as if someone important were watching, though no one is.",
		"squares {g:his|her} shoulders out of habit, the way one does under the eye of a stern sergeant.",
		"brushes the dust from one sleeve and stands at a kind of attention, before no one at all.",
	},
	["cls.warrior.muse.w28.honor.017"] = {
		"The part of killing nobody mentions is the hush right after. Everything that was shouting simply stops.",
		"What stays with me isn't the blow. It's how still everything goes once it's done.",
	},
	["cls.warrior.muse.w28.honor.018"] = {
		"Fair fights are a fine idea. I've yet to meet a wolf who's heard of them.",
		"I fight fair. The other side rarely gets the message, and I've stopped sending it.",
		"Fair play is a lovely custom. Bandits and boars never signed up for it.",
	},
	["cls.warrior.muse.w28.honor.019"] = {
		"Strength that sits unused goes sour. I'd rather spend mine on something that needed it.",
		"Whatever these arms are for, it isn't hanging at my sides. Better to spend them where somebody else can't.",
	},
	["cls.warrior.muse.w28.honor.020"] = {
		"A sparring bout with nothing at stake still has rules. Break them there, and nothing's left to stop me when it counts.",
		"I spar the way I'd fight for real: by the rules I'd want kept. Practice is where the habits are made.",
	},
	["cls.warrior.muse.w28.honor.021"] = {
		"lowers the weapon a hand's width, then a little more, as if listening for a reason to keep it raised.",
		"lets the weapon hang loose at {g:his|her} side and stands there with the look of someone weighing a choice already made.",
	},
	["cls.warrior.muse.w28.honor.022"] = {
		"Stories about fighters grow in the telling: twice the foes, half the wounds. If one ever grows around me, I'll let it. It'll be the better version.",
		"Tales double the foes and halve the wounds. Fine by me. Nobody wants to hear about the limping.",
	},
	["cls.warrior.muse.w28.honor.023"] = {
		"Every fight files a little off me. I hope what's left at the end is still someone I'd have liked.",
		"The trade sands me down, fight after fight. Now and then I check that the shape underneath is still mine.",
	},
	["cls.warrior.muse.w28.honor.024"] = {
		"Often the work is culling: so many pelts, so many claws, coin on delivery. Honor doesn't come into it, and I'm careful not to pretend it does.",
		"Not every kill is a battle. Plenty are just a job with a count attached, and I try to keep those honest at least: quick and clean.",
	},
	["cls.warrior.muse.w28.honor.025"] = {
		"When a fight goes badly, I tell it the way it went. Every rounded-off story is a lie someone else might trust with their life.",
		"I won't polish a bad fight in the telling. Somebody could plan the next one on my word.",
	},
	["cls.warrior.muse.w28.honor.026"] = {
		"Every foe I spare might come back with friends. I know the arithmetic. I keep getting it wrong on purpose.",
		"Letting one go is a gamble, and the stake is my own hide. Some gambles are worth losing.",
		"Sparing a foe is never safe. It's just the kind of unsafe I can live with.",
	},
	["cls.warrior.muse.w28.honor.027"] = {
		"Watch the grizzled ones in any barracks: they never boast. I used to take it for modesty. Now I think they're tired of the sound.",
		"Real veterans don't brag. Whatever they did, they've stopped needing anyone to know.",
	},
	["cls.warrior.muse.w28.honor.028"] = {
		"Wanting to be remembered is a fine way to get killed early. I keep the wish, but on a short chain.",
		"A name in a song is worth very little to whoever lies buried under it.",
	},
	["cls.warrior.muse.w28.honor.029"] = {
		"I search the fallen like anyone in this trade. I just mutter an apology first. Habit.",
		"Coin taken off a body still spends. I say sorry anyway, and I mean it about half the time.",
	},
	["cls.warrior.muse.w28.honor.030"] = {
		"Whoever stands across from me probably has reasons as good as mine. I can believe that and still not give an inch.",
		"I don't need my foes to be wicked. They only need to be in the way of something I've promised to keep.",
	},
	["cls.warrior.muse.w28.honor.031"] = {
		"stays at rest a moment longer than needed, as if waiting to be dismissed by someone who isn't there.",
		"holds a soldier's stillness for a count of ten, then breaks it with a small shrug, as though remembering there is no one to report to.",
	},
	["cls.warrior.muse.w28.honor.032"] = {
		"Thanks embarrass me more than wounds do. A wound at least knows what to say.",
		"When someone thanks me I never know where to put my hands. Bruises are simpler; I know where those go.",
	},
	["cls.warrior.muse.w28.honor.033"] = {
		"Honor is the heaviest thing I carry, and the only piece I'd never sell to the smith.",
		"I've sold old gear and traded away good boots. My word I've kept. Nobody offers coin for that, and it's what I'd miss most.",
	},
	["cls.warrior.muse.w28.honor.034"] = {
		"Honor says stand. Sense says the thing is three times my size. Most fights, I let them argue while my feet decide.",
		"Pride and sense rarely agree on when to leave. I've learned to side with whichever is limping less.",
	},
	["cls.warrior.muse.w28.honor.035"] = {
		"Some of what I cut down walked as people once. I try to swing as if they still were: cleanly, and without contempt.",
		"When the dead come at me, I remember they had names. It doesn't slow the blow. It only changes what I think while I make it.",
	},
	["cls.warrior.muse.w28.honor.036"] = {
		"Not for glory. For whoever can't do this themselves.",
		"Glory can find its own way. I'm here for the ones who couldn't come.",
		"Let somebody else chase the songs. I'm here so others don't have to be.",
	},
	["cls.warrior.muse.w28.honor.037"] = {
		"A name for courage takes a hundred fights to build and one bad step back to spend.",
		"People remember the one time you flinched far longer than the dozen times you didn't. Unfair. Also true.",
	},
	["cls.warrior.muse.w28.honor.038"] = {
		"Nobody is born honorable. It's a habit, kept or dropped, one small choice after another.",
		"Honor isn't something I have. It's something I keep doing, or stop doing, every time it's inconvenient.",
	},
	["cls.warrior.muse.w28.honor.039"] = {
		"catches {g:his|her} reflection in a polished bit of armor and arranges {g:his|her} face into something more heroic, then gives up.",
		"tries out a stern, noble look, holds it for a moment, and lets it slide back into {g:his|her} usual expression.",
	},
	["cls.warrior.muse.w28.honor.040"] = {
		"Now and then I wonder whether the ones who send me know what they're asking. I go anyway. Doubt doesn't excuse me from the work.",
		"I don't always believe in the cause. I believe in finishing what I agreed to, and that has to be enough.",
	},
	["cls.warrior.muse.w28.honor.041"] = {
		"sets a few coins aside in a separate pouch, carefully, as if they belonged to someone else.",
		"counts out a small sum twice and ties it off on its own, a debt by the look of it, kept apart from the rest.",
		"sets one coin apart from the others and turns it over a few times before tucking it somewhere safer.",
	},
	["cls.warrior.muse.w28.honor.042"] = {
		"rubs at a dark stain on {g:his|her} glove that has long since stopped coming off.",
		"notices an old stain on {g:his|her} cuff, scrubs at it with a thumb, and gives up with a grim little nod.",
	},
	["cls.warrior.muse.w28.honor.043"] = {
		"lays the weapon flat across both palms and bows over it slightly, a small private courtesy with no audience.",
		"touches the flat of the weapon to {g:his|her} chest, briefly, the way one seals a promise.",
	},
	["cls.warrior.muse.w28.honor.044"] = {
		"looks long at the weapon in {g:his|her} hands, as though weighing it against something that isn't steel.",
		"turns the weapon slowly, not inspecting the edge but something harder to see.",
	},
	["cls.warrior.muse.w28.honor.045"] = {
		"Pay what you owe, finish what you start, leave the beaten alone. That's all the code I've got.",
		"My rules fit on a thumbnail: debts paid, jobs finished, the yielded left to walk away.",
	},
	["cls.warrior.muse.w28.honor.046"] = {
		"If anyone asks, it was magnificent. If anyone was there, it was adequate.",
		"Ask me and I'll say it went fine. Ask anyone who saw it, and brace yourself.",
		"I'll tell it modestly. I'll also tell it often.",
	},
	["cls.warrior.muse.w28.human.001"] = {
		"A dwarf has two centuries to perfect a guard. A human gets thirty good years out of the knees, if that. So we learn fast, badly at first, then less badly.",
		"Humans aren't given long to master anything. Maybe that's why Stormwind's trainers shout: there's no time to say it twice.",
		"Short lives make quick learners. A human warrior has to be good by thirty, or never.",
	},
	["cls.warrior.muse.w28.human.002"] = {
		"stands at ease the way the Stormwind guard does at a post: feet a shoulder's width apart, both hands resting on the weapon, eyes on nothing in particular.",
		"settles into the plain, square posture of a Stormwind sentry, weight even, hands folded over the grip, as if someone were due to take over the post at any moment.",
		"plants both feet and lets {g:his|her} shoulders drop into the patient stance of a city guard, the one that can last a whole watch without a shift.",
	},
	["cls.warrior.muse.w28.human.003"] = {
		"Lothar led the people out of burning Stormwind in the First War, the histories say. The kingdom remembers him for who he carried out, not for what he cut down. If I'm remembered at all, I'd like it that way.",
		"The Lion of Azeroth turns up in every human tavern song, and not one of them counts his kills. They count the refugees. That tells you what my people think a warrior is for.",
	},
	["cls.warrior.muse.w28.human.004"] = {
		"The old soldiers still call any warrior 'footman', a word left over from the Second War. It means someone who walks to the fight and stays there. I've been called worse.",
		"Footmen: that's what the Alliance of Lordaeron called the likes of me, the veterans in the taverns say. No horse, no banner of your own. Just your feet and whoever marches beside you.",
	},
	["cls.warrior.muse.w28.human.005"] = {
		"Shoulder to shoulder, step on the drum. Humans have won wars by being dull together.",
		"No secret technique, I'm afraid. Humans just drill until we're boring, then drill some more.",
		"Stormwind's great fighting secret? Practice, and plenty of us. Sorry to disappoint.",
	},
	["cls.warrior.muse.w28.human.006"] = {
		"Some of the toughest fighters in the kingdom never saw a proper trainer: Westfall farmers in borrowed mail who formed a militia when the crown sent nobody.",
		"When my gear seems poor to me, I think of the People's Militia in Westfall, drilling with pitchforks and rusted helms. They hold their ground regardless.",
	},
	["cls.warrior.muse.w28.human.007"] = {
		"I leave the Light to the priests of my people. When they speak of it I bow my head, the way humans do, and then I go and check my straps. Both feel a little like prayer.",
		"The cathedral bells ring for the Light, and I listen like any human of Stormwind. But a warrior's devotion is plainer: an oiled edge, a mended buckle, a promise kept.",
	},
	["cls.warrior.muse.w28.human.008"] = {
		"After the Second War the kingdom kept the beaten orcs in camps, the histories say. Those same orcs have a city and a Warchief now. I try to remember that before I call any fight finished.",
		"Humans guarded the internment camps once. The prisoners walked out and built a nation. A lesson for anyone in my trade who thinks a defeated foe stays defeated.",
	},
	["cls.warrior.muse.w28.human.009"] = {
		"Some of the dead who march with the Horde once drilled from the same manuals as Stormwind's footmen. If one of them ever squares up to me, I wonder whose stance I'll recognize.",
		"Lordaeron's soldiers learned their guard the way humans everywhere did. Now some of them are Forsaken. It's a hard thing, to face a body that was taught what I was taught.",
	},
	["cls.warrior.muse.w28.human.010"] = {
		"checks the rivets along one arm of the armor, counting them off in a low mutter with the clipped cadence of a Stormwind drill sergeant.",
		"goes down the buckles one by one with a muttered 'one, two, sound', a parade-ground rhythm more human than anything else about the moment.",
		"tugs each strap in turn, left to right, top to bottom, in exactly the order a Stormwind sergeant would bark, and frowns at one that gave.",
	},
	["cls.warrior.muse.w28.human.011"] = {
		"Highlord Bolvar Fordragon keeps the city for a missing king and never takes the throne for himself. That's the warrior I'd want to be: the one who holds the place and doesn't claim it.",
		"Bolvar Fordragon stands beside an empty throne every day and leaves it empty. My people have known greedy lords. A loyal one in armor is worth remarking on.",
	},
	["cls.warrior.muse.w28.human.012"] = {
		"Humans have no clan rites, no ancestors whispering, no ten thousand years of memory. We have drill, and stubbornness, and each other. It has carried us through three wars.",
		"Other peoples fight with something ancient behind them. Mine fights with a manual, a sergeant and a habit of rebuilding. I've come to think that's no small inheritance.",
		"No elder ever told a human how to stand. Some sergeant did, and wrote it down, and the next one copied it. That's our whole tradition, and it works.",
	},
	["cls.warrior.muse.w28.human.013"] = {
		"Plain steel and a straight back. My people never had much more than that, and it was usually enough.",
		"Straight back, plain steel. That's what a human brings to a fight.",
		"Human steel, human mending, and I'm on my feet. Don't look so surprised.",
	},
	["cls.warrior.muse.w28.human.014"] = {
		"Stormwind builds a wall, loses the wall, builds it back taller. I come from very stubborn masonry.",
		"Burn it down and we'll put it back up in white stone. That's how my people answer most things.",
	},
	["cls.warrior.muse.w28.human.015"] = {
		"Westfall's bandits were stonemasons once, never paid by the crown. The guards say they swing a cudgel like a mallet, from the shoulder. Worth knowing before meeting one.",
		"The Defias learned their trade on scaffolding, not in a yard. Every blow they throw is a builder's blow: heavy, straight down, and slow to come back.",
	},
	["cls.warrior.muse.w28.human.016"] = {
		"Northshire Abbey trains priests and warriors in the same yard. One kind learns to mend; the other learns to bring them something to mend.",
		"In Northshire the warriors drill within earshot of the abbey's prayers. Humans learn early that steel and faith can share a courtyard and keep out of each other's way.",
	},
	["cls.warrior.muse.w28.human.017"] = {
		"rubs a thumb over the lion worked into a buckle, polishing it without seeming to notice, the way some people touch a coin from home.",
		"pauses over a lion stamped into one of the straps, the old sign of Stormwind, and then pulls the strap tight across it.",
	},
	["cls.warrior.muse.w28.human.018"] = {
		"The road has been long enough now that I understand the old soldiers in Stormwind's taverns. They drink to names, never to victories. The victories were never the part that stayed.",
		"I used to wonder why the veterans of the kingdom's wars raise their cups to the dead and not to the battles. I've walked far enough to stop wondering.",
	},
	["cls.warrior.muse.w28.human.019"] = {
		"When the Alliance was first forged, the dwarves brought their guns and the elves their bows. Humans brought the most feet, and the habit of marching on them. Someone had to.",
		"Every people of the Alliance has its gift. Ours, I think, is turning up in great numbers and refusing to go home.",
	},
	["cls.warrior.muse.w28.human.020"] = {
		"Around Lakeshire the folk have had Blackrock orcs in the hills for longer than anyone likes. Their guards drill with whatever the lake town can spare. Humans make soldiers out of what's lying about.",
		"Lakeshire keeps its watch with too few guards and borrowed steel, the travelers say, and the Blackrock still haven't taken it. That's the human way of war: never enough, and never leaving.",
	},
	["cls.warrior.muse.w28.human.021"] = {
		"drills a short sequence in the air: step, thrust, recover, step. Nothing fancy, the kind of thing any militia in the human kingdoms could learn in a single lesson.",
		"goes through a plain footman's drill at half speed, the same four movements over and over, as square and dependable as a field wall.",
	},
	["cls.warrior.muse.w28.human.022"] = {
		"wipes both palms on {g:his|her} knees before taking up the weapon, the way a farmhand does before a long stretch of work with a scythe.",
		"lifts the weapon with both hands and a small grunt, in the unhurried manner of a plowman picking up a tool, no ceremony to it at all.",
	},
	["cls.warrior.muse.w28.human.023"] = {
		"For the kingdom, then. Whatever's left of it, and wherever it's gone.",
		"Stormwind sends its warriors out with a lion on the chest and no promise of coming back. I'll take the lion.",
	},
	["cls.warrior.muse.w28.kaldorei.001"] = {
		"The Sentinels have kept watch over the forests of my people for ten thousand years. Any kaldorei who takes up a weapon steps into a very long shift.",
		"Ten thousand years of Sentinels, and not one of them was ever relieved for good. Oddly, I find that comforting.",
	},
	["cls.warrior.muse.w28.kaldorei.002"] = {
		"Since Hyjal my people can grow old. Every wound now means a little more than it would have to the elders, once. Knowing it, I fight with more care.",
		"The World Tree was given up at Mount Hyjal, and the endless years with it. A kaldorei warrior has to learn what the other peoples always knew: the body keeps the account.",
	},
	["cls.warrior.muse.w28.kaldorei.003"] = {
		"The elders say the forest wins every fight by waiting. I try to fight that way. My hands are younger than the saying.",
		"Kaldorei patience, the elders call it: let the foe spend its strength on bark. Mine wears thin sooner than theirs, but it holds.",
	},
	["cls.warrior.muse.w28.kaldorei.004"] = {
		"stands so still for so long that the gear stops making any sound at all, the kind of stillness a Sentinel keeps at a post.",
		"goes motionless in the way of the kaldorei, not resting exactly, simply no longer moving, as if waiting were a thing to be done well.",
		"becomes still all at once, weight balanced, eyes half-lidded, like a kaldorei sentry who can hold a post without seeming to be there at all.",
	},
	["cls.warrior.muse.w28.kaldorei.005"] = {
		"In the War of the Ancients my people fought the Burning Legion with the sorcery of their nobles behind them, and afterward gave that sorcery up. What remained was steel and resolve. It was enough to start over.",
		"We set the magic down after the Well was destroyed, the elders say. What the kaldorei kept was the weapon in the hand. I hold it like an inheritance.",
	},
	["cls.warrior.muse.w28.kaldorei.006"] = {
		"I ask Elune for nothing when I fight. The priestesses say she watches anyway. That has always seemed enough to me.",
		"A warrior's prayer to Elune is short: let me be where I'm needed. The rest I can do myself.",
	},
	["cls.warrior.muse.w28.kaldorei.007"] = {
		"Orc axes in Ashenvale, and the old trees coming down to feed their lumber camps. When I drill, it's those stumps I see.",
		"The Warsong cut into Ashenvale as if trees were only timber. Every kaldorei warrior I know keeps that grief sharpened.",
	},
	["cls.warrior.muse.w28.kaldorei.008"] = {
		"Orcs killed Cenarius, and orcs stood beside my people at Hyjal. A warrior has to decide which memory to carry into a fight. I carry both, and they're heavy.",
		"Some kaldorei will never forgive the death of Cenarius. Others remember the orcs who held the line at Hyjal. I haven't yet decided where I stand.",
	},
	["cls.warrior.muse.w28.kaldorei.009"] = {
		"Ten thousand years of memory, and still nobody's found a better way to hold a line than standing in it.",
		"My people have remembered everything since the War of the Ancients. Mostly what we remember is: stand firm.",
	},
	["cls.warrior.muse.w28.kaldorei.010"] = {
		"Sentinels fight quietly; the first sound they make is the blow itself, the elders say. A warrior's shout still feels borrowed in a kaldorei mouth.",
		"Among my people, silence is prized in a fight. My trade wants a roar. I've learned to give it one, but it never sounds quite like mine.",
	},
	["cls.warrior.muse.w28.kaldorei.011"] = {
		"moves through a slow practice form without a single clink of gear, as if every joint of the armor were bound in cloth, soft-footed as a hunting cat.",
		"steps through a guard and a turn so quietly that the only sound is the weapon's edge parting the air.",
	},
	["cls.warrior.muse.w28.kaldorei.012"] = {
		"Sentinels throw their curved glaives; I carry what a warrior carries. Still, the arc of a glaive's flight turns up in the way I swing, as if the forest had taught it to me first.",
		"Kaldorei weapons were made to curve, the smiths of Darnassus say: blades bent like a crescent, glaives that spin like falling leaves. Whatever I hold, I swing it in an arc.",
	},
	["cls.warrior.muse.w28.kaldorei.013"] = {
		"The druids sleep for years in the Emerald Dream and wake to a changed world. A warrior is allowed no such patience: whatever comes, it comes now.",
		"Malfurion walks in the Dream, the druids say, and has for a very long while. Someone has to stay awake and armed. That falls to the likes of me.",
	},
	["cls.warrior.muse.w28.kaldorei.014"] = {
		"Teldrassil was grown without the dragons' blessing, some whisper in Darnassus. That's no business of mine; it's druids' business. I keep watch either way.",
		"There are murmurs about the new World Tree: planted in haste, and without consent. A warrior stays out of druid quarrels, and keeps watch meanwhile.",
	},
	["cls.warrior.muse.w28.kaldorei.015"] = {
		"touches two fingers to the flat of the weapon and then to {g:his|her} brow, a small, precise gesture that looks a good deal older than the weapon.",
		"lays a palm on the weapon a moment, head bowed, in a quiet kaldorei manner that asks for nothing and promises nothing aloud.",
	},
	["cls.warrior.muse.w28.kaldorei.016"] = {
		"The satyrs were nobles of my own people once, before they gave themselves to the Legion. Fighting them is ugly in a way no beast ever is.",
		"A satyr was kaldorei, a long time ago. If I have to cut one down, I won't let that slow the arm. I'll let it make the blow cleaner.",
	},
	["cls.warrior.muse.w28.kaldorei.017"] = {
		"Elders who stood by the Well of Eternity remember what pride cost my people. A kaldorei warrior is taught to fear arrogance before any foe.",
		"A whole continent was lost to kaldorei vanity once. In every fight I watch myself for the first sign of it.",
	},
	["cls.warrior.muse.w28.kaldorei.018"] = {
		"Patience is a weapon too. It just takes longer to swing.",
		"I can wait longer than you. My people have had practice.",
	},
	["cls.warrior.muse.w28.kaldorei.019"] = {
		"The furbolgs were friends to my people once. Now many of them rave in the poisoned woods of Felwood. If it comes to the weapon with them, I take no pleasure in it.",
		"A corrupted furbolg is still somebody's old ally. Kaldorei warriors don't sing about those fights.",
	},
	["cls.warrior.muse.w28.kaldorei.020"] = {
		"Shandris Feathermoon holds a stronghold in Feralas with Sentinels who do not bend. When my arms tire, I borrow a little of their stubbornness.",
		"Out in Feralas the Sentinels of Feathermoon keep their post far from any help. A kaldorei warrior measures endurance against them.",
	},
	["cls.warrior.muse.w28.kaldorei.021"] = {
		"shifts weight from heel to toe without a sound, even in heavy gear, with the soft-footed care kaldorei seem to bring everywhere.",
		"walks a few slow paces and back, placing each foot as though the ground were asleep and not worth waking.",
	},
	["cls.warrior.muse.w28.kaldorei.022"] = {
		"tilts one long ear toward some small sound, holds the pose a moment, then lets the weapon settle again.",
		"goes still with both long ears turned back, listening past the gear for something only a kaldorei would bother to hear.",
	},
	["cls.warrior.muse.w28.kaldorei.023"] = {
		"For the forests, and for those who sleep under them.",
		"Darnassus keeps its gardens tended. I keep the edge tended. Same work, different tools.",
	},
	["cls.warrior.muse.w28.kaldorei.024"] = {
		"Hurry? My people only learned the word quite recently.",
		"Young, for a kaldorei. Which still means older than most things I'll ever fight.",
	},
	["cls.warrior.muse.w28.kaldorei.025"] = {
		"The Warrior's Terrace in Darnassus must be the quietest training ground anywhere. Steel on steel, and between the blows, leaves.",
		"Darnassus trains its warriors on a terrace among the trees, and even the drill there has a hush to it. Other peoples' yards would take it for a shrine.",
	},
	["cls.warrior.muse.w28.lesson.001"] = {
		"Every visit to the trainer turns the whole craft over. I walk in knowing one way to fight and walk out knowing two, both badly.",
		"Each new lesson undoes a little of the last one. Right now my fighting is a heap of half-learned things leaning on each other.",
		"Lessons come so quickly at this stage that the old ones haven't settled before the new ones land on top.",
	},
	["cls.warrior.muse.w28.lesson.002"] = {
		"Watching recruits at the posts is like hearing my old mistakes read aloud. The dropped elbow. The long step. The proud face after a lucky hit.",
		"Recruits all make the same three mistakes. I know, because it took me years to stop making two of them.",
	},
	["cls.warrior.muse.w28.lesson.003"] = {
		"Every warrior I pass in a training yard is a free lesson. I watch the feet, steal what works, and leave the rest.",
		"I've learned more from strangers at the practice posts than I'd ever admit to a trainer.",
		"Nobody minds being watched in a yard. That's lucky, because I can't stop doing it.",
	},
	["cls.warrior.muse.w28.lesson.004"] = {
		"Between trainers, my teacher is the last fight. I walk through it in my head, slowly, and look for the moment I wasted.",
		"With no trainer near, memory has to do: one fight wound back step by step, until the clumsy part shows itself.",
	},
	["cls.warrior.muse.w28.lesson.005"] = {
		"A trainer shows a move once, at full speed, and then folds their arms. The rest of the lesson is me failing in front of them.",
		"They demonstrate it once, perfectly, as if it were nothing. Then I spend an hour finding out how much it was.",
		"The demonstration takes a moment. The lesson is everything that comes after, while they watch and say little.",
	},
	["cls.warrior.muse.w28.lesson.006"] = {
		"Trainers talk in corrections. 'Lower.' 'Shorter.' 'No.' Whole lessons of those three words.",
		"A trainer's whole vocabulary: lower, shorter, wrong. Usually in that order.",
	},
	["cls.warrior.muse.w28.lesson.007"] = {
		"Every new lesson costs coin. I've gone without a decent bed to pay a trainer, and never once regretted it by the next fight.",
		"Trainers want coin for every rank. I grumble at the price and pay it, because the alternative is learning it from the foe, for free.",
		"Coin spent on a trainer is the only coin that comes back to me in every fight.",
	},
	["cls.warrior.muse.w28.lesson.008"] = {
		"The trainer calls it the same strike I already know, only with more behind it. It feels like a stranger wearing an old friend's coat.",
		"A new rank of an old technique: same shape, more weight. My arm has to learn it all over, as if the shape were new.",
	},
	["cls.warrior.muse.w28.lesson.009"] = {
		"Every city's trainers teach the same cut, and each one swears theirs is the original. Can't all be right. Can all be useful.",
		"Trainers everywhere hold the guard a finger higher or lower, and every one of them says the rest have it wrong.",
	},
	["cls.warrior.muse.w28.lesson.010"] = {
		"A trainer never asks what I've been doing. One look at how I'm standing and they already know.",
		"They read my feet before my face. Whatever bad habit I've picked up lately, the stance has already told on me.",
		"I could lie to a trainer about my road. My knees can't.",
	},
	["cls.warrior.muse.w28.lesson.011"] = {
		"Trainers correct with two fingers: a tap on the elbow, a push at the hip. I can still feel where those taps landed.",
		"A good trainer barely talks. A knuckle against the wrist says more than a speech, and the wrist remembers.",
		"Some corrections never needed words. A nudge at the shoulder, and the shoulder has sat right ever since.",
	},
	["cls.warrior.muse.w28.lesson.012"] = {
		"The worst lesson is the one that starts 'forget what you were doing.' Unlearning costs twice: once to stop, once to start over.",
		"Some lessons aren't new moves at all. They're old habits pried out, one finger after another.",
	},
	["cls.warrior.muse.w28.lesson.013"] = {
		"Bad habits are the ones that worked once. No trainer has any patience for 'but it worked.'",
		"I picked up a lazy guard out in the world because it saved me once. It has been trying to get me killed ever since.",
		"Every sloppy trick I keep has a lucky escape behind it. Luck is a poor trainer.",
	},
	["cls.warrior.muse.w28.lesson.014"] = {
		"A trainer can teach the move. Nobody can teach the moment to use it. That part comes later, and it comes dear.",
		"The yard hands you the how. The when, you find on your own, usually a beat too late.",
	},
	["cls.warrior.muse.w28.lesson.015"] = {
		"I paid for that technique, drilled it for days, and forgot it existed for the first three fights. On the fourth it came out all by itself.",
		"Every new move spends a while hiding. It's in me somewhere; it just won't come when called until it's ready.",
	},
	["cls.warrior.muse.w28.lesson.016"] = {
		"There's a point where the body outgrows its lessons, like a boot gone tight. That's when I know it's time to find a trainer.",
		"When the old moves start to feel small in my hands, I go looking for a trainer. They always seem to have expected me.",
	},
	["cls.warrior.muse.w28.lesson.017"] = {
		"Some lessons a trainer won't give in the yard. They send you out with a task and tell you the stance will make sense once it's done.",
		"Not every technique is taught with a wooden weapon. Some the trainer sends you out to earn, and only explains afterward.",
	},
	["cls.warrior.muse.w28.lesson.018"] = {
		"Trainers teach the wide cut on two posts set side by side: hit both. The first tries usually hit neither.",
		"A blow that carries through one foe into the next gets drilled on two posts at once. By the second day the posts start to suffer.",
		"Two posts, one stroke, and a trainer who says nothing until both of them ring.",
	},
	["cls.warrior.muse.w28.lesson.019"] = {
		"One of the heavier strokes wants me to stand still for it, a full moment, in the middle of everything. The lesson was mostly about nerve.",
		"There's a slow, crushing blow that only lands if I stop moving first. Trusting that stillness took longer than learning the stroke.",
	},
	["cls.warrior.muse.w28.lesson.020"] = {
		"Late in the training the lessons get smaller and meaner: a quick jab with the hilt to cut off someone's chanting. Not grand, just useful.",
		"The later lessons are short. A knock with the pommel, exactly as a voice starts to rise. Learned in an hour, used every week.",
	},
	["cls.warrior.muse.w28.lesson.021"] = {
		"Not every shout the trainers teach is a rally. One of them is a bellow aimed at the foe's spirit, to take the spring out of their arms.",
		"There's a roar on the trainer's list that does nothing for me at all. It's for the other side, and it takes a little of their nerve away.",
	},
	["cls.warrior.muse.w28.lesson.022"] = {
		"The first lessons are cheap and come quickly. The trainers say that changes, and from the way they smile I believe them.",
		"For now there's something new to learn almost every step of the way. I'm told it slows down. I'm in no hurry for that.",
	},
	["cls.warrior.muse.w28.lesson.023"] = {
		"Most of what I know, I learned in a yard. Most of what I use, I worked out alone, somewhere between one trainer and the next.",
		"The trainers give the frame. The rest of the craft I've had to build onto it myself, plank by plank.",
	},
	["cls.warrior.muse.w28.lesson.024"] = {
		"Every trainer I meet says the one before taught me wrong. By now I must be wrong in fascinating ways.",
		"New trainer, same speech: who taught you to stand like that? A trainer, I tell them. They're never surprised.",
		"Trainers agree on one thing only: whoever taught me last was a fool.",
	},
	["cls.warrior.muse.w28.lesson.025"] = {
		"Best coin I ever spent: a lesson in falling over properly.",
		"I paid a trainer to knock me down until I landed right. Worth every copper.",
		"Learning to fall cost me a purse and a week of bruises. Cheapest thing I own.",
	},
	["cls.warrior.muse.w28.lesson.026"] = {
		"I can explain every part of a good guard. Explaining it has never once stopped a blow.",
		"Knowing a lesson and owning it are different things. One lives in the head, the other in the knees.",
		"A lesson I can recite is only half mine. The other half is still out there, waiting to be used.",
	},
	["cls.warrior.muse.w28.lesson.027"] = {
		"Try to explain a move to someone and you find out where you never understood it. I've tripped over my own lessons that way.",
		"Whenever someone asks how a cut works, I end up halfway through and realize I've been doing it out of pure habit.",
	},
	["cls.warrior.muse.w28.lesson.028"] = {
		"Half of any lesson is pointing and grunting. Works in every language I know.",
		"Trainers of every people teach the same way: a word I don't know, then a push in the right place. The push translates.",
	},
	["cls.warrior.muse.w28.lesson.029"] = {
		"Trainers say: slow until it's right, right until it's quick. I spent a long time stuck in the slow part, and I'm still grateful for it.",
		"Speed comes last, the trainers insist. Every time I've tried to bring it first, it has brought a bruise along.",
	},
	["cls.warrior.muse.w28.lesson.030"] = {
		"goes over a newly learned movement in the air, once, twice, then pauses with the faintly offended look of someone whose body isn't cooperating.",
		"tries the newest technique at half strength, stops, and starts over from the feet.",
		"attempts something clearly fresh from a trainer, gets it half right, and repeats the half that worked as if to bribe the rest.",
	},
	["cls.warrior.muse.w28.lesson.031"] = {
		"squares up in a guard so textbook-perfect it looks borrowed, then loosens it into something that actually fits.",
		"takes up the guard exactly as trainers show it, holds it a moment, then lets it settle into a shape of {g:his|her} own.",
	},
	["cls.warrior.muse.w28.lesson.032"] = {
		"counts something off on {g:his|her} fingers, lips moving, as if listing every technique learned so far and checking none has gone missing.",
		"runs through a list of strikes in order, a small motion of the hand for each, like a merchant checking stock.",
	},
	["cls.warrior.muse.w28.lesson.033"] = {
		"tries a showy spin with the weapon, catches it badly, and goes back to the plain guard with a grunt of agreement.",
		"starts a flourish, thinks better of it halfway, and finishes with the plain, square movement the trainers teach.",
		"twirls the weapon once, nearly drops it, and settles into a dull, sensible guard as though nothing had happened.",
	},
	["cls.warrior.muse.w28.lesson.034"] = {
		"Some trainers explain. Others put you on the ground and wait to see if you work it out. I learned faster from the second kind, and liked them less.",
		"The lessons that left me flat on my back are the ones I never needed twice.",
	},
	["cls.warrior.muse.w28.lesson.035"] = {
		"Trainers love to talk while you hold a guard. The lesson isn't in the talk.",
		"The longest lessons were the ones where I held the stance and the trainer simply kept talking. I didn't hear a word. That was the point.",
		"Hold it, says the trainer, and starts a story. The story is never the lesson; the holding is.",
	},
	["cls.warrior.muse.w28.lesson.036"] = {
		"I can't see my own back foot. That's what trainers are for: a second pair of eyes with no reason to be kind.",
		"Alone, I drill my mistakes as carefully as my strengths. Only a trainer's eye tells them apart.",
	},
	["cls.warrior.muse.w28.lesson.037"] = {
		"New move, old feet. It'll come.",
		"Learned it. Now to stop making that face while I do it.",
		"Paid for it, drilled it, almost have it. Almost.",
	},
	["cls.warrior.muse.w28.lesson.038"] = {
		"There's one technique I've paid for and drilled and still can't do cleanly. I keep it anyway, like a pebble in a boot I've grown fond of.",
		"Every warrior has one lesson that never quite took. Mine sits at the back of the craft, waiting for me to try one more time.",
	},
	["cls.warrior.muse.w28.lesson.039"] = {
		"However far I've come, I still walk into a trainer's yard and stand like a student. The habit costs nothing and keeps me honest.",
		"Strong enough now to frighten most people, and a trainer can still make me feel like a recruit with one raised eyebrow.",
	},
	["cls.warrior.muse.w28.lesson.040"] = {
		"Half the lessons are about not doing something: not chasing, not overreaching, not looking at the wound. The other half are about hitting.",
		"The trainers spend more words on what to leave out than on what to put in.",
		"Most of what I was taught is a list of refusals. Don't lunge. Don't follow. Don't watch it land.",
	},
	["cls.warrior.muse.w28.lesson.041"] = {
		"Some advice from the yard made no sense for ages. Then, mid-stroke, it clicked, and I wanted to go and apologize.",
		"I nodded at a lot of lessons I didn't understand. They waited for me, patiently, and turned up exactly when needed.",
	},
	["cls.warrior.muse.w28.lesson.042"] = {
		"stops mid-step and frowns at {g:his|her} own feet as if they had said something rude, then starts the pattern over.",
		"breaks off a drill, studies the placement of one boot, shifts it a thumb's width, and nods at the improvement.",
	},
	["cls.warrior.muse.w28.lesson.043"] = {
		"Every rank adds a tool to the belt. The hard lesson now isn't how to use them. It's which one, and quickly.",
		"The more the trainers give me, the more I have to choose between in a single moment. Nobody drills choosing.",
	},
	["cls.warrior.muse.w28.lesson.044"] = {
		"You and I will practice that until it's right. My money's on you.",
		"From the start, you and me. You're doing fine; it's my feet.",
	},
	["cls.warrior.muse.w28.mend.001"] = {
		"Bandaging is a craft like any other. Cloth the width of a palm, a turn and a cross, firm but never tight enough to numb the fingers.",
		"A good bandage goes on in a figure of eight, snug over the wound and easy at the edges. The first-aid trainers teach it like a knot.",
		"Bind from the far end toward the body, overlap each turn by half, and tuck the tail where it can't catch. Dull rules, and they work.",
	},
	["cls.warrior.muse.w28.mend.002"] = {
		"Between bandages the body wants a full minute. It won't be argued with, and believe me, I've tried.",
		"Two bandages too close together and the second does nothing. As if the flesh had a rule: one, and then you wait.",
	},
	["cls.warrior.muse.w28.mend.003"] = {
		"Linen, wool, a bit of silk when I'm lucky: half my bandages were somebody's shirt before they picked a fight with me.",
		"I wrap my wounds in the cloth my foes were wearing. There's a justice in it, if not much cleanliness.",
		"Every bandage on me started life on someone who tried to stop me. Waste nothing.",
	},
	["cls.warrior.muse.w28.mend.004"] = {
		"A bandage only works in quiet. One knock and the cloth goes slack, and I have to start the winding over.",
		"Mending needs stillness. The moment something comes at me, the bandage is just a rag.",
	},
	["cls.warrior.muse.w28.mend.005"] = {
		"Healing potions taste like a copper coin left in vinegar. I take them the way I take a blow: quickly, and without looking.",
		"The red ones work fast and taste of rust and regret. Nobody drinks them for pleasure, and the alchemists know it.",
		"Every potion I've drunk tasted as if it resented being drunk. I resent it back and swallow anyway.",
	},
	["cls.warrior.muse.w28.mend.006"] = {
		"A potion works once, then the body won't take another for a good while. So the one I drink had better be the one that matters.",
		"There's a long wait between one potion and the next, and no hurrying it. I've learned to drink late rather than early.",
	},
	["cls.warrior.muse.w28.mend.007"] = {
		"pulls the cork from a small vial with {g:his|her} teeth, grimaces before drinking, and grimaces again after.",
		"eyes a potion vial with open distrust, drinks it down in one swallow, and shudders from the shoulders down.",
	},
	["cls.warrior.muse.w28.mend.008"] = {
		"sits down heavily, unwraps something to eat, and lets the hurts settle a little with every mouthful.",
		"settles wherever there's room with a heel of bread and chews slowly, the stiffness easing as the food goes down.",
	},
	["cls.warrior.muse.w28.mend.009"] = {
		"Food and a long sit: the slowest medicine there is, and the one I trust most.",
		"Potions are quick and dear. Bread and rest are slow and cheap, and they've never once let me down.",
		"Nothing mends like sitting down with something to eat and nowhere to be.",
	},
	["cls.warrior.muse.w28.mend.010"] = {
		"Potions mend the cut. Only rest reaches the deeper tiredness, the kind that lives in the joints and won't be bought off.",
		"Some hurts don't answer to anything in a bottle. They wait for a long rest and nothing less.",
	},
	["cls.warrior.muse.w28.mend.011"] = {
		"Hold still, they tell me. My whole training was in not holding still.",
		"Holding still is the one skill no trainer ever taught me. Bandaging asks for nothing else.",
	},
	["cls.warrior.muse.w28.mend.012"] = {
		"holds one end of a strip of linen in {g:his|her} teeth and winds the rest around {g:his|her} forearm one-handed.",
		"ties off a bandage with teeth and one hand, then tugs the knot to see whether it will hold.",
	},
	["cls.warrior.muse.w28.mend.013"] = {
		"First aid is the most useful thing I ever learned that has nothing to do with hitting.",
		"Of everything I've picked up along the way, the bandage may have done the most for me. Not a single blow involved.",
	},
	["cls.warrior.muse.w28.mend.014"] = {
		"First-aid trainers talk about bandages the way smiths talk about rivets. Same care, same contempt for sloppy work.",
		"Whoever teaches first aid has the patience of a smith and the temper of a drill sergeant. I respect both.",
	},
	["cls.warrior.muse.w28.mend.015"] = {
		"Potions cost coin, bandages cost cloth, rest costs time. I'm always short of exactly one of the three.",
		"Mending has three prices: coin for the vial, cloth for the wrap, hours for the rest. Pick whichever you can afford that day.",
	},
	["cls.warrior.muse.w28.mend.016"] = {
		"Tie a bandage like you mean it. A loose one is just a scarf for the wound.",
		"Pull it tight. Tighter. A slack bandage only decorates the problem.",
		"Snug, not strangling. If the fingers go numb, start over.",
	},
	["cls.warrior.muse.w28.mend.017"] = {
		"The knot I tie on a wound in a hurry is always the hardest thing to undo later. Harder than the wound, some days.",
		"Field knots: easy to tie, a misery to pick apart afterward with stiff fingers.",
	},
	["cls.warrior.muse.w28.mend.018"] = {
		"winds a fresh strip of cloth around {g:his|her} forearm, tucks the end under, and tests it by closing the fist.",
		"rewraps an old bandage a little tighter, smoothing each turn flat with the heel of {g:his|her} hand.",
	},
	["cls.warrior.muse.w28.mend.019"] = {
		"peels back a corner of an old bandage, studies what lies beneath, and presses it down again for another day.",
		"lifts the edge of a dressing, looks, winces a little, and decides it can stay as it is.",
	},
	["cls.warrior.muse.w28.mend.020"] = {
		"The itch of a closing wound is the best bad feeling there is. It means the body is doing its share.",
		"When a cut starts to itch, I leave it be and smile. Itching is the flesh getting on with the job.",
	},
	["cls.warrior.muse.w28.mend.021"] = {
		"A cracked rib teaches you to turn the whole body instead of twisting. It also teaches you that laughing is a luxury.",
		"Ribs mend slowly and laughter sets them back. Until further notice, I'm avoiding anything funny.",
	},
	["cls.warrior.muse.w28.mend.022"] = {
		"I'm fine. This much bandage is purely decorative.",
		"Don't mind the wrappings. I'm trying a new look.",
		"All this linen? Fashion. Everyone's wearing it this year.",
	},
	["cls.warrior.muse.w28.mend.023"] = {
		"Pass the salve. No, the other one. The one that stings is the one that works.",
		"Not that jar, the green one. If it doesn't sting, it isn't doing anything.",
	},
	["cls.warrior.muse.w28.mend.024"] = {
		"The best medicine is not getting hit. The second best is a bandage. Pride comes a distant third, and works least of all.",
		"Avoiding the blow beats any cure. After that comes linen. Gritting my teeth and pretending ranks last, though I reach for it first.",
	},
	["cls.warrior.muse.w28.mend.025"] = {
		"By now I could bandage a forearm with my eyes shut. Some days I very nearly do.",
		"My hands know the turns of a dressing so well they start before I've decided to.",
	},
	["cls.warrior.muse.w28.mend.026"] = {
		"A potion drunk at full strength is coin poured into the dirt. I wait until it will actually buy something.",
		"Never drink a potion out of nerves. Drink it when the next blow would be the one that counts.",
	},
	["cls.warrior.muse.w28.mend.027"] = {
		"Getting up after a rest is the worst of it. Everything set stiff while I sat, like glue left to dry.",
		"Sit for a while and the body locks into that shape. The first few steps after are an argument with every joint.",
	},
	["cls.warrior.muse.w28.mend.028"] = {
		"A wound I ignore just talks louder later. A wound I tend goes quiet. I keep forgetting which is less trouble.",
		"Neglect a cut and it sulks for a week. Clean and bind it and it forgets you. The choice should be easy.",
		"Tend it now or tend it later, when it shouts. The wound will have its hour either way.",
	},
	["cls.warrior.muse.w28.mend.029"] = {
		"If anyone asks, I walked into something. Several times. With great force.",
		"Tell them I fell over. Repeatedly. Onto somebody's axe.",
	},
	["cls.warrior.muse.w28.mend.030"] = {
		"The body mends in its own order. The deep thing heals last, though it was the first to hurt.",
		"Skin closes first, then the muscle under it, and the ache at the bottom goes last of all. No use asking it to hurry.",
	},
	["cls.warrior.muse.w28.mend.031"] = {
		"There's no glory in mending, and that's why I like it. Nobody stays to watch someone change a bandage.",
		"Nobody sings about the hour after: the rag, the basin, the slow knot. It's my favorite part of the trade, and the quietest.",
	},
	["cls.warrior.muse.w28.mend.032"] = {
		"Wounds close on me quicker than on most. Others stare at a cut that's half gone by the time they've found a bandage.",
		"Troll flesh mends fast, one of the few things the others envy us. I try not to look smug about it, and mostly fail.",
	},
	["cls.warrior.muse.w28.mend.033"] = {
		"I can't close a wound with a word. I close it with linen and patience, and it stays closed just the same.",
		"Some folk mend themselves with a murmur and a glow. I mend with cloth, a sharp knife for the ends, and a long sit.",
	},
	["cls.warrior.muse.w28.mend.034"] = {
		"About once a day I envy anyone who heals with a word. Usually while I'm fumbling a knot one-handed.",
		"Casters close their cuts with a gesture. I close mine with my fingers and a strip of wool, and complain the whole while.",
	},
	["cls.warrior.muse.w28.mend.035"] = {
		"holds an empty vial up to eye level, considers the last red drop at the bottom, and pockets the glass anyway.",
		"shakes an empty potion bottle beside {g:his|her} ear, as though more might be hiding inside.",
	},
	["cls.warrior.muse.w28.mend.036"] = {
		"A limp hidden carefully is still a limp. The leg doesn't care who's watching, so I've stopped performing for anyone.",
		"I used to walk off a hurt leg as if nothing were wrong. Now I let it limp. Pretending costs more than the wound.",
	},
	["cls.warrior.muse.w28.mend.037"] = {
		"Stitching up my own arm, I discover I have strong opinions about thread.",
		"Nothing makes me respect a tailor like sewing my own skin. Small stitches. Even. A curse between each.",
	},
	["cls.warrior.muse.w28.mend.038"] = {
		"A turned ankle wants binding over the boot, not under it. Take the boot off and it may never go back on.",
		"Twist an ankle on the road and leave the boot alone. Wrap the cloth over the leather and walk. Unlace it, and it won't go back on.",
	},
	["cls.warrior.muse.w28.mend.039"] = {
		"Hand me that. The bottle, not the cup. It's for the cut, and no, I'm not sharing.",
		"That strong stuff? Pour a drop on here. It hurts worse than the wound and works better than wishing.",
	},
	["cls.warrior.muse.w28.mend.040"] = {
		"The body has learned to work around its old hurts, the way a tree grows around a nail. Not straight, but sound.",
		"Every badly mended thing in me has been folded into how I move. A stranger would call it my style.",
	},
	["cls.warrior.muse.w28.mend.041"] = {
		"A bad wound leaves you afraid of the wrong things. Not of the edge that made it: of the next three days of mending.",
		"What I dread after a deep cut isn't the cut. It's the slow week of favoring one side and changing the dressing every day.",
	},
	["cls.warrior.muse.w28.mend.042"] = {
		"Resting is a skill, and I'm bad at it. Ten minutes in, I'm checking straps that don't need checking.",
		"I sit down to mend and within moments my hands are looking for something to fix. Rest has to be practiced like a guard.",
		"Rest is a fight I keep losing. I sit, I mend, and I'm up before the mending's done.",
	},
	["cls.warrior.muse.w28.mend.043"] = {
		"lowers {g:himself|herself} into the nearest place to sit one joint after another, like someone folding a stiff map.",
		"sits with great care, the way one sets down a crate full of something that might break.",
	},
	["cls.warrior.muse.w28.mend.044"] = {
		"Binding a cut on my own back is the most humbling work in this trade. Some wounds seem placed by someone who knew I'd have no help.",
		"There's a spot between the shoulder blades no arm can reach. Foes always seem to find it; my own hands never do.",
	},
	["cls.warrior.muse.w28.mend.045"] = {
		"Moving on half-mended is how a small wound turns into a long one. I wait until the hurt stops arguing, then go.",
		"Patience after a fight is part of the fight. Leave too soon and the next one starts with me already a step behind.",
	},
	["cls.warrior.muse.w28.mend.046"] = {
		"Give me a moment. It's nothing serious, I'm just being sensible about it.",
		"One minute. Sitting down isn't giving up; it's how you get up properly later.",
	},
	["cls.warrior.muse.w28.mend.047"] = {
		"checks each bandage in turn, tightening one, retying another, and leaving the third alone with a wary look.",
		"counts the dressings on {g:his|her} arms and legs with small nods, the way a quartermaster tallies crates.",
	},
	["cls.warrior.muse.w28.mend.048"] = {
		"My body heals on bread and stubbornness. I'm well supplied with the second.",
		"Half of healing is eating. The other half is refusing to be dramatic about it.",
	},
	["cls.warrior.muse.w28.mend.049"] = {
		"This body doesn't knit on its own anymore. Mending means thread, a steady hand, and an apothecary who doesn't flinch.",
		"The living wait for a wound to close. I bring it a needle. We both call it healing, and only one of us is fooling anyone.",
	},
	["cls.warrior.muse.w28.mend.050"] = {
		"pats a pouch to make sure the bandages are still there, then pats it again, just to be thorough.",
		"rummages through {g:his|her} pack, counts the bandages left, and frowns at the total.",
	},
	["cls.warrior.muse.w28.mend.051"] = {
		"Quiet hours go into cutting cloth into strips and rolling them tight. Dull work. It has saved me more often than any guard.",
		"Rolling bandages is the duty no one talks about. Cut, fold, roll, stack. A small pile against a bad day.",
	},
	["cls.warrior.muse.w28.mend.052"] = {
		"A cut that won't stop bleeding wants pressure first, cloth second, and a calm head above both.",
		"Press first, wrap second, panic never. With a bleeding cut the order matters more than the cloth.",
	},
	["cls.warrior.muse.w28.mend.053"] = {
		"Mending is slow, but it only ever goes one way. I can't say that of anything else in this trade.",
		"Fights go back and forth. Healing only goes forward, a little each hour, if I let it.",
	},
	["cls.warrior.muse.w28.mend.054"] = {
		"Bandage, bread, a long sit. Cheapest healer I know, and it never lectures me.",
		"No healer about? Fine. Linen and bread don't scold.",
	},
	["cls.warrior.muse.w28.orc.001"] = {
		"The camps took the fight out of a whole people. Every time I lift the weapon, I take a little of it back.",
		"Behind the camp walls, orcs forgot how to stand up straight. I learned it, and I don't intend to unlearn it.",
		"There were orcs who sat in the camps until the fire went out of them. I carry the weapon partly for them.",
	},
	["cls.warrior.muse.w28.orc.002"] = {
		"The fury I feel in a fight is mine. Grom Hellscream paid for that with his life, when he broke the demon's hold on our blood.",
		"Before Grom died, orc anger belonged to a demon. Now it answers to me alone, and I try to be worthy of that.",
		"Grom's last fight bought back the temper of every orc alive. I spend mine carefully; it was expensive.",
	},
	["cls.warrior.muse.w28.orc.003"] = {
		"Lok'tar ogar. Victory or death. I find it helps to say it before deciding which.",
		"Victory or death, Lok'tar ogar. Old words that still sit in the mouth as if cut to fit it.",
	},
	["cls.warrior.muse.w28.orc.004"] = {
		"stands the way grunts stand at a post: feet set, weight even, as if this patch of ground had been given to {g:him|her} to keep.",
		"settles into the first stance every grunt is taught, square and heavy, and holds it for no reason but habit.",
	},
	["cls.warrior.muse.w28.orc.005"] = {
		"A grunt's honor is a plain thing: be where you were told, do what you said, and don't shame your Warchief.",
		"Thrall asks little of a grunt, they say. Stand firm, strike true, spare the ones who won't fight. I can carry that.",
		"Orc honor isn't loud. It's showing up, holding, and not lying afterward about how it went.",
	},
	["cls.warrior.muse.w28.orc.006"] = {
		"The Warchief learned to fight in a human's arena, they say, for other people's coin. Every orc who holds a weapon freely now owes that arena something.",
		"Thrall was taught to fight as a slave, for a crowd. What he made of the lesson is why I fight for no crowd at all.",
		"The finest orc warrior of the age was trained by his captors. He took their lessons and turned them on their own walls.",
	},
	["cls.warrior.muse.w28.orc.007"] = {
		"stamps a heel twice and pauses, then twice more: the opening of an old clan drum call, kept in the feet rather than the hands.",
		"nods along to a drumbeat nobody else can hear, the slow one the clans used to march out on.",
	},
	["cls.warrior.muse.w28.orc.008"] = {
		"Durotar is named for a chieftain who died for his son. A hard land with a tender reason behind the name. Orcs fight well for both.",
		"Red earth, little water, a name that remembers Durotan. Some say the Warchief chose it on purpose: nothing there lets a fighter go soft.",
	},
	["cls.warrior.muse.w28.orc.009"] = {
		"Humans still expect an orc to come running in screaming. I like to walk up slowly and watch them reconsider.",
		"They expect a howl and a wild rush. I give them a slow walk and a level look. It frightens them more.",
		"A howling orc is what they've been taught to fear. A quiet one, they don't know what to do with.",
	},
	["cls.warrior.muse.w28.orc.010"] = {
		"The shamans speak with the elements again. I speak with steel. To get back on their feet, the clans needed both.",
		"Once the clans were free, some orcs found their way to the spirits. I found mine to the training ground. The Horde needed both.",
	},
	["cls.warrior.muse.w28.orc.011"] = {
		"runs a thumb along one tusk, slowly, like someone testing the edge of a tool.",
		"looks down at {g:his|her} own green, heavy-knuckled hands as if they were tools borrowed from someone sturdier.",
	},
	["cls.warrior.muse.w28.orc.012"] = {
		"Sometimes the fury rises too fast, and I wonder if this is how it felt when the demon's blood was in us. Then I lower the weapon, because I can.",
		"The test of a free orc: rage up to the eyes, and the hand still obeys. I practice that more than any strike.",
	},
	["cls.warrior.muse.w28.orc.013"] = {
		"Orcs and axes. Everyone assumes. I let them assume, and carry whatever suits the work in front of me.",
		"Everyone expects an orc to carry an axe. I carry whatever does the job, and let them be surprised.",
		"An axe is expected of me. Expectations are a poor reason to carry anything.",
	},
	["cls.warrior.muse.w28.orc.014"] = {
		"Not every orc is free. In Blackrock Mountain, orcs still serve the old cruelty. I'd rather fight anyone than them, and I'd fight them first.",
		"Some orcs never left the old Horde. They hold Blackrock Mountain under a Blackhand's banner. Facing them will be the hardest work I ever do.",
		"There are orcs still serving the old darkness, deep in Blackrock Mountain. If I ever face them, I'll be facing the orc I refuse to be.",
	},
	["cls.warrior.muse.w28.orc.015"] = {
		"mutters something in Orcish to the weapon, low, as one might to a mount that has carried a long way.",
		"says a single rough word in Orcish, quietly, and sets the weapon down beside {g:him|her} like a companion.",
	},
	["cls.warrior.muse.w28.orc.016"] = {
		"The trolls and tauren took our word when no one else would. A weapon raised beside them is the simplest way I know to keep it.",
		"Cairne gave the Warchief his friendship, and the Darkspear gave him their spears. An orc who fights pays that back each time the weapon comes up.",
		"Orc, troll, tauren, side by side. Nobody thought it could work, and it does. I'd like to keep it working.",
	},
	["cls.warrior.muse.w28.orc.017"] = {
		"Peon or grunt, it's the same work in the end: carry the heavy thing, put it where it's needed, and don't grumble where the boss can hear.",
		"A grunt is a peon who was handed something sharp. I say it with respect for both.",
	},
	["cls.warrior.muse.w28.orc.018"] = {
		"An orc who dies fighting is remembered in songs. One who dies in a camp is only counted. I know which I'd rather be.",
		"The clans never feared a death with a weapon in hand. It's the slow deaths, behind walls, that they still don't speak of.",
	},
	["cls.warrior.muse.w28.orc.019"] = {
		"Humans still remember the old Horde burning their homes. I can't argue with the memory. I can only make sure they never see me do the same.",
		"The old Horde earned every drop of the fear in human eyes. The new one has to earn something else, and it begins with how I use this weapon.",
	},
	["cls.warrior.muse.w28.orc.020"] = {
		"Our skin still carries the green of the old corruption. The curse is gone; the color stayed, like a scar a whole people wears.",
		"The demon's mark left our blood but not our skin. I've decided to wear the green as a reminder, not a shame.",
	},
	["cls.warrior.muse.w28.orc.021"] = {
		"Young orcs now grow up with no master but their own will. When I fight, I like to think I'm helping keep it that way.",
		"Somewhere a young orc is learning to hold a weapon with nobody's chain on the wrist. Every bruise I collect is a coin toward that.",
	},
	["cls.warrior.muse.w28.orc.022"] = {
		"grips one wrist with the other hand and twists it slowly, until the thick tendons stand out under the green skin.",
		"turns {g:his|her} head toward a distant sound and holds still, one tusk a little bared, then lets the lip fall when nothing follows.",
	},
	["cls.warrior.muse.w28.road.001"] = {
		"I count coin the way other folk count sheep: the repair bill first, then whatever's left, then the bill once more in case it grew.",
		"Every purse I've owned had the same hole in it, and the hole was shaped like a smith.",
		"Coin comes in by the handful and leaves by the dent.",
	},
	["cls.warrior.muse.w28.road.002"] = {
		"tips a few coins into {g:his|her} palm, looks at the dents in {g:his|her} armor, and slowly puts the coins back.",
		"weighs the purse in one hand and a battered vambrace in the other, as if the two might settle the matter between them.",
		"jingles the purse once, listens to how little it says, and tucks it away without comment.",
	},
	["cls.warrior.muse.w28.road.003"] = {
		"Repairs go in a strict order: whatever keeps the head on, then whatever keeps the arms working, then, if any coin is left, vanity.",
		"Helm before boots, boots before the pretty trim. Nobody ever lost a fight for want of a polished buckle.",
		"When the purse is thin, the trim waits. The parts that stop a blow never do.",
	},
	["cls.warrior.muse.w28.road.004"] = {
		"Getting hit is free. Getting the dent out is where they get you.",
		"The fight costs nothing. The mending afterward eats a week of suppers.",
		"Cheapest part of this trade is the danger. Everything else has a price.",
	},
	["cls.warrior.muse.w28.road.005"] = {
		"I can check every buckle without looking now. The fingers go down the straps like a list learned by heart.",
		"Shoulder, elbow, wrist, belt, knee, ankle. The hands do the rounds on their own while the head thinks of something else.",
	},
	["cls.warrior.muse.w28.road.006"] = {
		"runs a thumb along each rivet of a gauntlet, stops at one that has worked loose, and presses it with a scowl.",
		"turns a boot over to study the sole, pokes at a thin patch, and makes a face that suggests money.",
		"lifts each piece of gear in turn, gives it a small shake, and listens for anything that rattles where it shouldn't.",
	},
	["cls.warrior.muse.w28.road.007"] = {
		"Food is just another piece of gear. You pack it, you carry it, and if you forget it you pay at the worst moment.",
		"I don't eat for pleasure. I eat the way a smith feeds a forge: steadily, and more than looks reasonable.",
		"Bread, cheese, whatever's in the pack. I've stopped asking what it is and started asking how much there is.",
	},
	["cls.warrior.muse.w28.road.008"] = {
		"eats standing up, without hurry, never once letting a hand stray far from the weapon.",
		"tears off a hunk of bread, chews it with great seriousness, and keeps one eye on nothing in particular.",
		"finishes the last crust, brushes the crumbs from {g:his|her} armor, and checks the pack as if more might have appeared.",
	},
	["cls.warrior.muse.w28.road.009"] = {
		"Eat when there's food, rest when there's quiet. A fighter who waits for a proper table eats very seldom.",
		"Never pass up a meal. The next one might be three fights away.",
		"A meal skipped is a debt, and the body always collects it in the middle of something important.",
	},
	["cls.warrior.muse.w28.road.010"] = {
		"I sleep the way a guard dog does: one ear up, the rest of me only pretending.",
		"Some part of me never quite lies down. It sits on the doorstep of sleep and listens.",
		"A creak, a scuff, a change in the quiet, and a hand is on the grip before I know why.",
	},
	["cls.warrior.muse.w28.road.011"] = {
		"settles down to rest with the weapon laid within reach, then moves it a hand closer.",
		"lies back with {g:his|her} boots still laced, like someone who has learned that boots take too long.",
		"rests on one elbow rather than flat, the way people do who expect to be getting up quickly.",
	},
	["cls.warrior.muse.w28.road.012"] = {
		"Most of this trade is waiting, and nobody trains you for that. There's no practice dummy for standing about.",
		"Waiting is its own drill. Easy stance, loose hands, and never let the mind wander off without the body.",
		"The waiting wears me down more than any fight. At least a fight tells you when it's over.",
	},
	["cls.warrior.muse.w28.road.013"] = {
		"taps two fingers on the weapon's grip, slow and even, keeping time for a wait with no end in sight.",
		"leans on nothing, waits for nothing, and somehow makes both look like a duty.",
		"counts the rivets on a vambrace, loses count, and starts over without the least sign of annoyance.",
	},
	["cls.warrior.muse.w28.road.014"] = {
		"I can stand still for an hour. It's the not hitting anything that's hard.",
		"Patience is easy. It's just a fight where nobody shows up.",
		"Waiting is the only foe that never gets tired of me.",
	},
	["cls.warrior.muse.w28.road.015"] = {
		"Wake, stretch, check the gear, eat, walk. The routine isn't exciting. That's the point of it.",
		"On the bad stretches it's the small habits that hold me together: the same strap first, the same knot, the same order.",
		"I trust routine more than courage. Courage comes and goes. The routine is there whenever I reach for it.",
	},
	["cls.warrior.muse.w28.road.016"] = {
		"goes through the small ritual of a halt: weapon checked, straps eased, gloves off and laid side by side.",
		"lays out each piece of gear in the same order as always, a row so neat it could pass an inspection.",
	},
	["cls.warrior.muse.w28.road.017"] = {
		"Taking the armor off is the best part of any day. I'd tell nobody that, and I'd never wear less.",
		"When the last strap comes loose, the body remembers it has a shape of its own.",
		"Unbuckled, I feel taller and far too light, as if a good push would carry me off.",
	},
	["cls.warrior.muse.w28.road.018"] = {
		"Plate costs more to fix than mail ever did, and it dents in more imaginative places.",
		"Every smith's face lights up at the sight of plate. Mine doesn't.",
	},
	["cls.warrior.muse.w28.road.019"] = {
		"I can stitch a strap, rivet a buckle and hammer out a small dent on a flat stone. Anything worse goes to someone with a proper anvil.",
		"Half the repairs I do myself, badly. The other half I pay for, gratefully.",
		"A needle, a rivet and a flat stone cover most of the damage. The rest needs a forge and a fee.",
	},
	["cls.warrior.muse.w28.road.020"] = {
		"sews up a split in a leather strap with thick, uneven stitches, and admires the result more than it deserves.",
		"bites off a length of thread, squints at the eye of a needle, and twice loses a short, silent battle with it.",
	},
	["cls.warrior.muse.w28.road.021"] = {
		"Boots matter more than steel. A warrior with ruined feet is just a heavy thing standing in the wrong place.",
		"Look after the feet. Everything else I own rides on them.",
		"A blister has ended more marches than any foe I've met.",
	},
	["cls.warrior.muse.w28.road.022"] = {
		"Every mile in mail is two miles somewhere in the knees.",
		"Armor turns every distance into a longer one. I've stopped arguing with the map about it.",
		"Distances are measured for people who walk in cloth. Add half again for iron.",
	},
	["cls.warrior.muse.w28.road.023"] = {
		"People pay me to stand between them and trouble. Then they look at the bill as if I'd sold them the trouble too.",
		"My fee is fair. It just includes the dents.",
		"Coin for the work, coin for the mending, a little for a meal. That's the whole economy of this trade.",
	},
	["cls.warrior.muse.w28.road.024"] = {
		"A light purse and a heavy pack. Some days I'd swap the weights.",
		"There's an odd comfort in being poor in a trade like this: nothing in the purse to lose, and everything worth having strapped to the body.",
	},
	["cls.warrior.muse.w28.road.025"] = {
		"tightens the pack straps, settles the weight high between {g:his|her} shoulder blades, and takes two experimental steps.",
		"repacks everything with grim care: heavy things low, food on top, the bandages where a hand can find them blind.",
	},
	["cls.warrior.muse.w28.road.026"] = {
		"Fill the waterskin at every chance. An empty one never feels lighter, only heavier on the mind.",
		"I've learned to check the waterskin the way I check the straps: by habit, and before it's needed.",
	},
	["cls.warrior.muse.w28.road.027"] = {
		"Everything I own, I can carry. Most of it, I'm wearing.",
		"A warrior's whole estate fits on one body and a mule's load of pack. Mine fits without the mule.",
	},
	["cls.warrior.muse.w28.road.028"] = {
		"pulls off a boot, shakes out a single tiny pebble, and glares at it as though it had been sent on purpose.",
		"upends a boot and taps the heel until a stubborn grain of grit falls out, then pulls it on with the air of a feud settled.",
	},
	["cls.warrior.muse.w28.road.029"] = {
		"Rust is the enemy that never comes at me. It just waits in every seam until I stop paying attention.",
		"Every fight I win, the rust wins a little too. I just notice it later.",
		"I've lost more gear to damp and neglect than to any foe.",
	},
	["cls.warrior.muse.w28.road.030"] = {
		"Every merchant looks at me and sees a dent that hasn't happened yet.",
		"Merchants size me up the way I size up a foe: where's the weak spot, and how much will it give?",
	},
	["cls.warrior.muse.w28.road.031"] = {
		"I've learned to haggle with smiths the way I fight: patiently, and never in a hurry to give ground.",
		"Every coin I don't spend on comfort, I spend on staying in one piece. It isn't thrift. It's bookkeeping.",
	},
	["cls.warrior.muse.w28.road.032"] = {
		"nurses a mug of something, more for having a thing to hold than for what's in it.",
		"takes a long pull from a flask, wipes {g:his|her} mouth on a gauntlet, and at once regrets the gauntlet.",
	},
	["cls.warrior.muse.w28.road.033"] = {
		"Any bed is a good bed. I've slept on worse things than straw, and some of them were moving.",
		"A roof, a wall at my back, and nobody expecting anything of me till I wake. In this trade, that's luxury.",
	},
	["cls.warrior.muse.w28.road.034"] = {
		"I keep a list in my head: what's worn, what's loose, what's next to go. It's never empty. It's not meant to be.",
		"There's always one more thing to fix. The day the list runs out, I'll know I've stopped looking properly.",
	},
	["cls.warrior.muse.w28.road.035"] = {
		"Food is the only thing in this trade I never complain about. My mouth is always too full.",
		"Some carry a lucky charm. I carry a second loaf.",
	},
	["cls.warrior.muse.w28.road.036"] = {
		"I've learned to rest standing. Not sleep: just switch half of me off while the other half keeps watch.",
		"A short rest, eyes shut, ears open. Worth more than a long one with nothing on guard.",
	},
	["cls.warrior.muse.w28.road.037"] = {
		"lets {g:his|her} eyes close for a moment, and the hand on the weapon does not loosen at all.",
		"dozes with {g:his|her} back straight and head tipped forward, and still somehow manages to look on duty.",
	},
	["cls.warrior.muse.w28.road.038"] = {
		"My idea of a holiday is a day when nothing needs mending. I've had two.",
		"A day with no fight, no repair and no march? I'd spend it checking the straps, most likely.",
	},
	["cls.warrior.muse.w28.road.039"] = {
		"Each thing in the pack has earned its place. The day something stops earning it, it gets left on a stone for whoever wants it.",
		"I pack the way I fight: nothing extra, nothing I can't explain.",
		"A spare strap, a needle, rags, food. The rest I wear.",
	},
	["cls.warrior.muse.w28.road.040"] = {
		"tests each buckle with a sharp tug before moving off, like someone knocking on doors to learn which are locked.",
		"stamps each foot twice into {g:his|her} boots, shrugs the armor into place, and decides with a grunt that it will do.",
	},
	["cls.warrior.muse.w28.road.041"] = {
		"Dry socks. There are warriors who'd trade a good weapon for dry socks, and I understand them perfectly.",
		"The small comforts are the ones that matter: a clean rag, a dry pair of socks, a strap that doesn't pinch.",
	},
	["cls.warrior.muse.w28.road.042"] = {
		"The smith's going to be sad when I die. Losing a regular.",
		"My smith would mourn me. Not for long, and mostly for the income.",
	},
	["cls.warrior.muse.w28.road.043"] = {
		"Two weapons means two edges to keep, two grips to rewrap, and twice the bill. Nobody mentions that part.",
		"A weapon in each hand doubles the upkeep and halves the patience.",
	},
	["cls.warrior.muse.w28.road.044"] = {
		"First the straps, then the edge, then food. I did it the other way round once. The straps sulked.",
		"Gear first, comfort second. Comfort complains louder, but the gear holds a grudge.",
	},
	["cls.warrior.muse.w28.road.045"] = {
		"There's a peace in mending that fighting never gives. Needle, thread, the slow pull, and nothing at all to decide.",
		"Upkeep is the closest thing to quiet I have. The hands busy, the head allowed to wander for once.",
	},
	["cls.warrior.muse.w28.road.046"] = {
		"stacks a few coins into a short tower, knocks it over with a finger, and stacks them once more, apparently hoping for a different total.",
		"sorts a handful of coins into two piles, the larger one plainly meant for a smith, and pushes the smaller aside with a grunt.",
	},
	["cls.warrior.muse.w28.road.047"] = {
		"Resting isn't laziness. A tired arm lets the guard drop, and a dropped guard gets someone hurt.",
		"I rest for the same reason I sharpen: skipping it costs more later.",
	},
	["cls.warrior.muse.w28.road.048"] = {
		"If waiting were a fight, I'd have won every round so far. Bored to tears, but unbeaten.",
		"Hurry up and wait: the oldest drill in the trade, and the one nobody ever gets good at.",
		"I'd rather face three of anything than wait for one.",
	},
	["cls.warrior.muse.w28.road.049"] = {
		"The first repair bill was a shock. Nobody at training said the armor sends you a bill after every fight.",
		"Still learning which dents need a smith and which just need ignoring. So far I've paid for both.",
	},
	["cls.warrior.muse.w28.road.050"] = {
		"By now I can guess a smith's price from the sound a dent makes going in.",
		"I've paid for enough repairs to know the smiths' tricks. They know mine. It's a friendly war.",
	},
	["cls.warrior.muse.w28.road.051"] = {
		"finishes the last stitch, holds the strap up to the eye, and tugs it hard, as if daring it to fail.",
		"ties off the final knot, bites the loose end, and sets the mended piece aside with a nod of grudging approval.",
	},
	["cls.warrior.muse.w28.road.052"] = {
		"The fights are the loud part. The rest is a long quiet walk on heavy feet, and that's nearly all of it.",
		"Add up the hours and this trade is mostly walking in heavy boots and thinking about the next meal.",
	},
	["cls.warrior.muse.w28.road.053"] = {
		"Freshly mended gear has a feel to it: tight, quiet, ready. Like a promise made to the next fight.",
		"Nothing rattles, nothing pinches, nothing gapes. On days like that I could walk forever.",
	},
	["cls.warrior.muse.w28.scar.001"] = {
		"The scars I carry sit where the armor isn't: under the arm, behind the knee, along the neck. A map of every gap I ever left open.",
		"Read my scars and you've read the armor's weak points. Not one of them is where the iron was thick.",
		"Wherever the iron stops, a scar starts. I could draw the outline of the armor from my skin alone.",
	},
	["cls.warrior.muse.w28.scar.002"] = {
		"No one earns a scar from a blow they stopped. Every mark on me is a guard that came up a moment late.",
		"The blocks that worked left nothing behind. The scars are the list of the ones that didn't.",
		"A clean block costs nothing. The ones I was slow on, I'm still wearing.",
	},
	["cls.warrior.muse.w28.scar.003"] = {
		"runs a thumb along an old scar on {g:his|her} wrist, absently, the way some people turn a ring.",
		"traces the pale line of a healed cut with one fingertip, thinking of something else entirely.",
		"rubs at a scar on the back of {g:his|her} hand as if it might come off with enough patience.",
	},
	["cls.warrior.muse.w28.scar.004"] = {
		"This one? A boar. Don't laugh. It was a very large boar, and I was very sure of myself.",
		"Every scar I've got has a grand story and a true one. The true one usually has a boar in it.",
	},
	["cls.warrior.muse.w28.scar.005"] = {
		"The worst scars never come from the big fights. They come from a slipped strap, a wet step, a careless moment with a whetstone.",
		"Strange how the deepest mark on me came from nothing worth telling. A loose buckle and a bad step.",
		"The scar I show least came from climbing a fence. No foe at all, just a nail and my own hurry.",
	},
	["cls.warrior.muse.w28.scar.006"] = {
		"Scar tissue doesn't stretch. The left shoulder stops a hand short of where it used to, so the blow starts a hand later.",
		"A scar pulls tight across the shoulder when I reach too far. I've changed the stroke to suit it, the way you plane a door that sticks.",
	},
	["cls.warrior.muse.w28.scar.007"] = {
		"The body flinches before the head knows why. Something moves fast near the old wound and the shoulder is already up.",
		"I forget which fight it was. The shoulder doesn't: it rises on its own whenever anything comes quick on that side.",
		"Scars fade. The flinch that came with them stays as sharp as the hour I earned it.",
	},
	["cls.warrior.muse.w28.scar.008"] = {
		"rolls a stiff wrist until it clicks, the same click it has made ever since it knit a little crooked.",
		"works a crooked finger straight, lets it go, and watches it settle back into its old bend.",
	},
	["cls.warrior.muse.w28.scar.009"] = {
		"Ask me about a scar and you'll get a lie. The truth is always more embarrassing.",
		"Don't ask about that one. The story is short and I come out of it badly.",
		"Scars come with two stories: the one I tell and the one that happened. You won't hear the second.",
	},
	["cls.warrior.muse.w28.scar.010"] = {
		"No scars worth showing yet. Part of me wants one. That part of me is an idiot, and I'm trying not to listen to it.",
		"Only a few nicks so far, nothing anyone would notice. I catch myself hoping for a better one, which is a foolish thing to hope for.",
	},
	["cls.warrior.muse.w28.scar.011"] = {
		"The first real wound surprised me most by how ordinary it looked. I stared at it far longer than I spent tending it.",
		"A first proper wound is a strange thing to look at. It seemed to belong to someone else, and only after a while did I think of a bandage.",
	},
	["cls.warrior.muse.w28.scar.012"] = {
		"I stopped counting scars a long while back. Now I count the stretches of skin without one, and there are fewer each year.",
		"There was a time I could name every mark on me and where it came from. Now there are too many, and they've begun to blur into one long story.",
	},
	["cls.warrior.muse.w28.scar.013"] = {
		"A scar is proof the mending worked. Odd, to be prouder of the healing than of the wound.",
		"Every scar is a wound that closed. That's the half of the story I'd rather boast about.",
		"The wound was the fight's doing. The scar is mine: proof I saw the thing through.",
	},
	["cls.warrior.muse.w28.scar.014"] = {
		"Some scars I'd give back. Not for the pain. For what else was happening the day I got them.",
		"A few of these marks I'd return gladly, and the hurt has nothing to do with it. It's the company they keep in my memory.",
	},
	["cls.warrior.muse.w28.scar.015"] = {
		"compares two scars on {g:his|her} forearms with a frown, as if one of them had been showing off.",
		"holds both arms out side by side, studying their old marks like a merchant comparing two bolts of cloth.",
		"turns a forearm this way and that, inspecting an old scar with the critical eye of someone judging a stranger's stitching.",
	},
	["cls.warrior.muse.w28.scar.016"] = {
		"Everyone's got a scar story. Mine all end the same way: I looked away for a moment.",
		"All my scar stories share a moral: it's always the second foe you didn't see. I keep relearning it the hard way.",
	},
	["cls.warrior.muse.w28.scar.017"] = {
		"Don't touch that one. It doesn't hurt. I just don't like it touched.",
		"Leave that scar alone, please. No reason. It's simply mine.",
		"That one's private. Ask about the others.",
	},
	["cls.warrior.muse.w28.scar.018"] = {
		"Old scars itch when nothing at all is wrong. As if they get bored and want to be remembered.",
		"An old scar starts itching for no reason, right in the middle of something else. Sulking, I think, at being forgotten.",
	},
	["cls.warrior.muse.w28.scar.019"] = {
		"Veterans swear their scars ache before a storm. Mine ache before stairs, which is less useful but far more reliable.",
		"Some fighters claim their old wounds can tell when the weather will turn. Mine only ever tell me I sat too long.",
	},
	["cls.warrior.muse.w28.scar.020"] = {
		"Not every mark on me came from a fight. Some are only where the straps rub every day, the slow scars of wearing iron.",
		"Half my marks are the armor's doing: rubbed raw where a strap sits, hardened where the mail chafes. Scars of the carrying, not the fighting.",
		"The straps leave their own marks, the ones nobody asks about: a hard band across the shoulder, a pale line at the hip.",
	},
	["cls.warrior.muse.w28.scar.021"] = {
		"The bad knee goes second on every stair. The good one leads, the bad one follows, and nobody watching would ever guess.",
		"I take steps with one leg first, always the same one. An old wound taught me the order and never let me forget it.",
		"Down a slope I lean a little to the left. Not a limp. An old agreement with a knee.",
	},
	["cls.warrior.muse.w28.scar.022"] = {
		"People think scars make you hard. Mostly they make you careful, which keeps you alive longer than hard ever did.",
		"Scars don't toughen the skin so much as the habits. Each one moved my guard a finger's width somewhere better.",
		"Every scar is a correction. The trade writes it in wherever the drills didn't take.",
	},
	["cls.warrior.muse.w28.scar.023"] = {
		"Dents get hammered out for coin. Scars stay for free. The body strikes a worse bargain and keeps a better record.",
		"The smith takes my dents away for a price. The body keeps its own for nothing, and never loses the receipt.",
		"The smith's work hides the damage. The body's work shows it off, seam and all.",
	},
	["cls.warrior.muse.w28.scar.024"] = {
		"The worst cuts are the ones I find afterward, unlacing a glove or pulling off a boot. No memory of getting them at all.",
		"Funny how a fight hides its own damage. Only when the gear comes off do I learn what it cost.",
		"Afterward is when the body sends the bill, itemized: a gash here, a scrape there, something I can't even find.",
	},
	["cls.warrior.muse.w28.scar.025"] = {
		"finds a dark stain inside a glove, turns {g:his|her} hand over, and goes looking for where it came from.",
		"pulls off a glove, frowns at a cut {g:he|she} doesn't remember getting, and flexes the fingers around it.",
	},
	["cls.warrior.muse.w28.scar.026"] = {
		"The near ones teach the most. A finger's width to one side, and there'd be nobody here to think about it.",
		"Some marks came close enough to the places that matter that I don't joke about them. Those I keep to myself.",
	},
	["cls.warrior.muse.w28.scar.027"] = {
		"I lie to myself about how close some fights were. The body never does. It wrote each one down in its own hand.",
		"Memory sands the edges off a bad fight. The scar keeps them sharp.",
		"My account of a fight improves with every telling. The scar's account never changes a word.",
	},
	["cls.warrior.muse.w28.scar.028"] = {
		"Yes, it's a scar. No, it's not interesting. Yes, it was a kobold.",
		"It's a scar, not a medal. And if you must know, there was a kobold involved.",
		"Scar. Old. Kobold. That's all you're getting.",
	},
	["cls.warrior.muse.w28.scar.029"] = {
		"My scars stopped the day I died. Whatever has happened to this body since is needle and thread work.",
		"The living get scars. I get stitches, and stitches never fade into anything.",
	},
	["cls.warrior.muse.w28.scar.030"] = {
		"A wound asks questions: how deep, how long, how bad. A scar has finished answering.",
		"Fresh wounds nag. Old scars only state the facts.",
	},
	["cls.warrior.muse.w28.scar.031"] = {
		"pushes up a sleeve and looks at an old healed cut for a moment, as if checking that it is still there.",
		"glances at the faded mark along {g:his|her} forearm, then rolls the sleeve back down over it.",
	},
	["cls.warrior.muse.w28.scar.032"] = {
		"The guard arm collects the scars. The other one gets to keep its looks.",
		"One forearm is a patchwork, the other nearly clean. You can tell which side I put toward trouble.",
		"Guess which arm I raise first. The scars will tell you before I do.",
	},
	["cls.warrior.muse.w28.scar.033"] = {
		"Enough scars by now that a new one hardly gets a look. That should worry me more than it does.",
		"A fresh mark used to fill my thoughts for days. Now I glance at it, bind it, and forget when it came.",
	},
	["cls.warrior.muse.w28.scar.034"] = {
		"Some wounds I remember less for what made them than for whoever was there to bind them.",
		"The cut is long forgotten. The hands that tied the cloth over it are not.",
	},
	["cls.warrior.muse.w28.scar.035"] = {
		"That one still pulls when I reach. Give it a moment, it'll stop sulking.",
		"Hang on. Old wound. It likes to be asked before I lift anything.",
	},
	["cls.warrior.muse.w28.scar.036"] = {
		"stretches a stiff leg out slowly, testing how far it will go before the old injury in it objects.",
		"bends one knee, then the other, listening to each the way a smith listens to the ring of a blade.",
	},
	["cls.warrior.muse.w28.scar.037"] = {
		"A new scar stays pink and tender for weeks, then it whitens and stops being news. I'm somewhere in the middle with this one.",
		"Healing skin goes from angry to pale in its own time. There's no hurrying it, however hard I glare.",
	},
	["cls.warrior.muse.w28.stance.001"] = {
		"The battle stance is where every warrior starts, and plenty never feel the need to leave it. Knees soft, weight forward, ready to go either way.",
		"First stance anyone learns, and the one I fall into without thinking: a little forward, shoulders gathered, as if the next thing might need hitting.",
		"Battle stance: the plain one, the first one, the one the body goes back to when it stops thinking.",
	},
	["cls.warrior.muse.w28.stance.002"] = {
		"sets {g:his|her} feet a shoulder's width apart without being asked, the front one turned a little in, as trainers drill it from the first day.",
		"stands, out of plain habit, with one foot a half-pace ahead of the other and the weight split between them, as if a fight might walk up at any moment.",
	},
	["cls.warrior.muse.w28.stance.003"] = {
		"Stand badly and you'll fight badly. That's the whole lecture.",
		"Good feet, good fight. Bad feet, short fight.",
		"The ground's free. Use it properly.",
	},
	["cls.warrior.muse.w28.stance.004"] = {
		"Never lock the knees. A straight leg is a pillar, and pillars come down all at once.",
		"Soft knees. Trainers repeat it until it's dull, and then one day a stiff leg buckles under a blow and it stops being dull.",
		"Knees bent a little, always. A rigid leg is the first part of me to turn traitor.",
	},
	["cls.warrior.muse.w28.stance.005"] = {
		"On a slope I keep the downhill foot forward and lean into it. Uphill, the other way round. The ground always gets a vote.",
		"Wet planks, loose gravel, a stair: every surface asks for a slightly different stance, and the fight never waits while I work it out.",
	},
	["cls.warrior.muse.w28.stance.006"] = {
		"rises onto the balls of {g:his|her} feet, sinks back to the heels, and rises once more, hunting for the point where the weight wants to live.",
		"shuffles {g:his|her} boots a finger's width apart, then another, until the stance stops feeling borrowed.",
	},
	["cls.warrior.muse.w28.stance.007"] = {
		"Hands full of parcels or a cup, I still catch myself standing as if the next thing through the door might want a fight.",
		"Even at a counter, waiting to pay, my feet arrange themselves for trouble. I've given up correcting them.",
	},
	["cls.warrior.muse.w28.stance.008"] = {
		"A stance is a decision made before anything happens. Choose it well and half the fight is already answered.",
		"Every stance is a guess about what's coming. The good fighters guess early and change their minds quickly.",
		"Before the fight there's the stance, and before the stance there's a guess. Make it a good one.",
	},
	["cls.warrior.muse.w28.stance.009"] = {
		"I'm not slouching. This is a stance. Very advanced.",
		"It's called a ready position. That it looks like leaning on things is pure coincidence.",
		"This isn't idling. This is readiness at rest. Completely different.",
	},
	["cls.warrior.muse.w28.stance.010"] = {
		"In the defensive stance every blow I give comes out lighter. I've made peace with it: the job there isn't to win quickly, it's to be the last thing still in the way.",
		"Closed up in the defensive stance, I hit like someone holding back. That's exactly what I'm doing, and it's why it works.",
	},
	["cls.warrior.muse.w28.stance.011"] = {
		"shifts the weight back onto the rear foot and pulls the elbows in, the closed, patient shape of the defensive stance, then lets it go with a shrug.",
		"practices the step from one stance into the other a few times, open and forward, then low and closed, until the change takes no thought at all.",
	},
	["cls.warrior.muse.w28.stance.012"] = {
		"Something about the defensive stance makes every foe in reach decide I'm the problem. Good. That was the idea.",
		"The low stance doesn't only protect me. It makes me the loudest thing in the fight without my saying a word.",
	},
	["cls.warrior.muse.w28.stance.013"] = {
		"Changing stance mid-fight costs me most of the anger I've built. So I choose before the first blow, and change only when it's worth starting over.",
		"Every switch of stance throws away the heat I've gathered. A good reason to think first and move second.",
		"Switch stance and the fury drains down to the boots. I've learned to pay that price once a fight, at most.",
	},
	["cls.warrior.muse.w28.stance.014"] = {
		"Some of what I know only works from one stance. It's like keeping tools in different rooms: I have to remember which door to open first.",
		"The trainers teach each trick with its stance attached. Try it from the wrong one and the body simply refuses.",
	},
	["cls.warrior.muse.w28.stance.015"] = {
		"In the berserker stance I see every opening, and I'm one myself. It's a stance for when the fight has to end quickly, one way or the other.",
		"The berserker's crouch drops half my guard on the floor and picks up twice the bite. I only stand that way when speed matters more than skin.",
	},
	["cls.warrior.muse.w28.stance.016"] = {
		"drops into a forward crouch, weight on the toes, guard low and loose, and holds it a moment: the hungry shape of the berserker stance.",
		"sinks into the berserker stance for a short count, then straightens with a look that says it is not a shape to wear for long.",
	},
	["cls.warrior.muse.w28.stance.017"] = {
		"The berserker stance has one rule: there's no such thing as too close.",
		"People ask what the hunched stance is for. Mostly for finishing things before they finish me.",
	},
	["cls.warrior.muse.w28.stance.018"] = {
		"Three stances, three tempers: one balanced, one patient, one in a hurry. Knowing which I need is most of what no trainer can teach.",
		"Open, closed, hungry. Three ways to stand, and the hard part was never learning them: it's choosing in the half-moment before the first blow.",
	},
	["cls.warrior.muse.w28.stance.019"] = {
		"Only one stance to my name so far. Trainers say others come with time. For now there's nothing to choose, which is almost restful.",
		"Older hands talk about switching stances as if it were nothing. I have the one, and I'm still learning to stand in it properly.",
	},
	["cls.warrior.muse.w28.stance.020"] = {
		"A high guard tires the shoulders and protects the head. A low guard rests the arms and invites the first blow. There's no free choice.",
		"Every guard trades one gap for another. Pick the gap you'd rather defend.",
		"Guard high for the tall ones, low for the quick ones. Nothing covers both.",
	},
	["cls.warrior.muse.w28.stance.021"] = {
		"pivots on the front foot, a quarter turn and back, then a half turn, keeping the hips level the whole way round.",
		"turns slowly on one heel and then the other, checking that {g:his|her} weight never leaves the space between {g:his|her} feet.",
	},
	["cls.warrior.muse.w28.stance.022"] = {
		"If I end up on the ground, the stance was wrong before the blow ever landed. The floor is a very honest critic.",
		"Every fall I've taken started in the feet. The hit only finished the sentence.",
		"The ground explains my mistakes every time I meet it. Rudely, but accurately.",
	},
	["cls.warrior.muse.w28.stance.023"] = {
		"Wider. No, not that wide; you're not a table.",
		"Stance too narrow, you tip. Too wide, you're stuck. Somewhere between lives a warrior.",
		"Feet under the shoulders. Not under the hips, not under a bench. Shoulders.",
	},
	["cls.warrior.muse.w28.stance.024"] = {
		"Long legs or short ones, the idea of a stance doesn't change: keep the weight where the body can still catch it.",
		"Tall or stout, every warrior learns the same lesson at a different height: the middle has to stay over the feet.",
	},
	["cls.warrior.muse.w28.stance.025"] = {
		"catches {g:himself|herself} leaning on one hip and corrects it at once, weight back between both feet, as though someone had coughed a warning.",
		"stands with {g:his|her} weight evenly shared, never quite resting on either leg, the way people stand who have learned what leaning costs.",
	},
	["cls.warrior.muse.w28.stance.026"] = {
		"Whatever I'm holding, the stance comes first and the weapon fits into it. Change the weapon and the feet are the first thing I change.",
		"A long haft wants the feet further apart; a short weapon wants them closer and quicker. I learned to listen to the steel through the boots.",
		"New weapon, new feet. The steel always gets the last word on how I stand.",
	},
	["cls.warrior.muse.w28.stance.027"] = {
		"takes up a stance, frowns, and moves the back foot a hand's width outward, like someone straightening a crooked picture.",
		"settles into a ready stance, holds it for a slow count of ten, and steps out of it looking faintly pleased.",
	},
	["cls.warrior.muse.w28.stance.028"] = {
		"In a narrow passage the stance has to fold up small: feet in line, shoulder forward, nothing sticking out for a wall to catch.",
		"Tight spaces teach a different way of standing. Side-on, elbows in, the weapon held short.",
	},
	["cls.warrior.muse.w28.stance.029"] = {
		"I've been told I stand as though I expect the floor to start something. It might. Floors have surprised me before.",
		"Someone once asked if I ever relax. This is me relaxing. You should see the other stance.",
		"I look tense because I am tense. It's a professional tension. Very soothing, really.",
	},
	["cls.warrior.muse.w28.stance.030"] = {
		"I read stances the way clerks read ledgers. That one leans on the heels; whatever happens, they'll go backward first.",
		"A glance at someone's feet tells me more than their face does. Weight on the toes, weight on the heels: half a story either way.",
		"Everyone has a stance, even people who've never held a weapon. Most of them lean toward the exit.",
	},
	["cls.warrior.muse.w28.stance.031"] = {
		"works {g:his|her} hips in slow circles, then sinks into a deep stance and rises out of it, three times, unhurried.",
		"lowers {g:himself|herself} into a wide, deep stance until the thighs complain, holds it, and comes up without using {g:his|her} hands.",
	},
	["cls.warrior.muse.w28.stance.032"] = {
		"A good stance is cheap to hold. Bones stacked right, the weight goes down into the ground and the muscles get to rest.",
		"A bad stance makes the legs burn in a minute. A good one I could hold through a long wait, which is most of what guarding is.",
		"Stacked right, the body holds itself up. Stacked wrong, it fights itself before anyone else gets the chance.",
	},
	["cls.warrior.muse.w28.stance.033"] = {
		"Stand right and the weapon does half the work. Stand wrong and it does none.",
		"A good stance is free armor. Nobody believes that until they fall over.",
		"Feet settled, then steel. Never the other way.",
	},
	["cls.warrior.muse.w28.stance.034"] = {
		"scuffs a mark with one boot heel, sets the front foot against it, and measures the gap to the back foot with a glance.",
		"places {g:his|her} feet, looks down at them critically, and nudges the back one a little wider, the way a mason nudges a stone into line.",
	},
	["cls.warrior.muse.w28.steel.001"] = {
		"A long weapon buys me a step of distance. A step is a lot: it's the difference between seeing a blow and wearing it.",
		"Reach is the cheapest protection there is. Every inch of haft is an inch the other side has to cross.",
		"Reach is time. Every hand's width of it gives me another instant to decide.",
	},
	["cls.warrior.muse.w28.steel.002"] = {
		"The trouble with reach is the space inside it. Once something gets past the head of a long weapon, all that haft is just a stick in the way.",
		"Short weapons have a secret: up close, they don't care how long yours is.",
	},
	["cls.warrior.muse.w28.steel.003"] = {
		"balances the weapon across two fingers, sliding it until it hangs level, and marks the spot with a thumb.",
		"lays the weapon across an outstretched finger and frowns when it tips toward the head, as if it had said something rude.",
	},
	["cls.warrior.muse.w28.steel.004"] = {
		"A weapon heavy at the head hits like a dropped anvil and comes back like a sulking mule. Light at the hand, it's quick, and it forgives.",
		"Where a weapon keeps its weight decides how it moves. Forward weight wants momentum; weight near the grip wants wrists.",
		"Find where the weight lives and you know the weapon. Everything else is the smith showing off.",
	},
	["cls.warrior.muse.w28.steel.005"] = {
		"A two-handed weapon asks for everything at once. Both hands, the hips, the back. In return it ends arguments in one sentence.",
		"There's no half measure with a great two-hander. Once the blow starts it's going to finish, and I'd better be ready for where it lands.",
		"With a two-hander there's no hand left over for anything else. Not for a guard, not for doubt.",
	},
	["cls.warrior.muse.w28.steel.006"] = {
		"One hand on the weapon and a shield on the other arm, when I carry one: slower to kill, quicker to stay alive. Some days that's the better trade.",
		"A one-handed weapon and something to block with. Nobody writes songs about it, but the work gets done and the worker gets through it.",
		"Weapon in one hand, a guard on the other arm: the choice of someone who means to be upright at the end, not first to finish.",
	},
	["cls.warrior.muse.w28.steel.007"] = {
		"Two weapons is a different conversation altogether: no guard to hide behind, just a second answer always on its way before the first is finished.",
		"With a weapon in each hand, the off hand never quite keeps up. Trainers say it never fully will. It still lands often enough to matter.",
	},
	["cls.warrior.muse.w28.steel.008"] = {
		"turns a weapon in each hand, slowly, one a beat behind the other, trying to teach the slower hand to stop apologizing.",
		"crosses two weapons in front of {g:him|her}, uncrosses them, and repeats it until the weaker hand stops hesitating.",
	},
	["cls.warrior.muse.w28.steel.009"] = {
		"Why two weapons? I kept finding I had a hand left over.",
		"Two in hand means two to clean. Nobody mentions that part.",
	},
	["cls.warrior.muse.w28.steel.010"] = {
		"Pick up a kind of weapon I've never used and I miss like a beginner, whatever else I know. The hands have to learn it hit by hit.",
		"Skill with one weapon doesn't carry over to another. Every new kind has to be earned again, on whatever is foolish enough to stand in front of it.",
		"Whatever I know with one kind of weapon, a new kind starts me near the bottom. The hands are proud and slow to admit it.",
	},
	["cls.warrior.muse.w28.steel.011"] = {
		"turns an unfamiliar weapon over in {g:his|her} hands, tries the grip in three places, and settles on none of them.",
		"hefts the new weapon, grimaces at how foreign it feels, and begins the slow work of making it feel ordinary.",
	},
	["cls.warrior.muse.w28.steel.012"] = {
		"Each miss with a new weapon is tuition. I've been paying a great deal of it lately.",
		"The new weapon and I are still being introduced. It keeps missing the point, and so, apparently, do I.",
		"Missed once more. The new weapon's fault, I tell myself. The new weapon says nothing, which is suspicious.",
	},
	["cls.warrior.muse.w28.steel.013"] = {
		"A weapon master can show me how to hold something new in a minute, for a fee. The hundred fights it takes to hold it well, nobody sells.",
		"Paying to be taught a new weapon only buys the right to use it badly. Getting good is still my own work.",
	},
	["cls.warrior.muse.w28.steel.014"] = {
		"Same angle every stroke, both sides, no rushing. A careless honing does more harm than a hard fight.",
		"Sharpening is mostly patience: one angle, held steady, a few dozen times. Hurry it and the edge goes wavy as a coastline.",
		"Slow strokes on the hone, the same count on each side. Rushing is how good edges die.",
	},
	["cls.warrior.muse.w28.steel.015"] = {
		"draws a scrap of cloth slowly along the edge, stopping wherever it snags, and marks each snag with a small nod.",
		"listens to the edge as {g:he|she} draws it along the hone, adjusting the angle whenever the sound turns rough.",
	},
	["cls.warrior.muse.w28.steel.016"] = {
		"A fresh nick in the edge: I hit something harder than I meant to. A buckle, a rock, someone's helmet. That's half an hour with the hone, later.",
		"Nicks don't fix themselves. Every one I leave becomes a place where the edge tears instead of cutting.",
		"Every nick I find, I grind out before I rest. Leave one and the next fight makes it two.",
	},
	["cls.warrior.muse.w28.steel.017"] = {
		"A mace has no edge to fuss over, which fools people into thinking it needs no care. Then the head works loose on the haft at the worst moment.",
		"Blunt weapons want looking after too: wedges tapped tight, the haft checked for splits, rust kept off the flanges.",
	},
	["cls.warrior.muse.w28.steel.018"] = {
		"taps the head of the weapon against the ground twice and listens, the way a cooper listens to a barrel.",
		"turns the weapon slowly, pressing a thumb along the haft, feeling for the hairline split that always comes before a break.",
	},
	["cls.warrior.muse.w28.steel.019"] = {
		"Leave steel wet one time and it holds a grudge for a month.",
		"Rust is patient. I have to be more patient.",
		"A spot of rust is a small thing until it isn't.",
	},
	["cls.warrior.muse.w28.steel.020"] = {
		"Half the weapons I've carried came off somebody who had stopped needing them. I clean the old grip-marks away and try not to wonder.",
		"A weapon picked up from a fallen foe carries someone else's habits: a worn spot here, a notch there. It takes a while to make it mine.",
	},
	["cls.warrior.muse.w28.steel.021"] = {
		"Some weapons come with grand names. They hit exactly as hard as the plain ones with the same heft.",
		"The merchant called it something long and noble. I call it the heavy one, and it answers to that just as well.",
		"It has a name three words long and a history nobody can check. It also has a good edge, which is the part I paid for.",
	},
	["cls.warrior.muse.w28.steel.022"] = {
		"Too short, too light, too pretty. That one. The ugly one at the back.",
		"Don't show me the polished ones. Show me the one that came back for being too heavy.",
		"Not that one, it's all handle. Not that one, it's all shine. Give me the plain one with the scuffs.",
	},
	["cls.warrior.muse.w28.steel.023"] = {
		"A slow, heavy weapon strikes seldom and means every blow. A quick light one talks all the time. I've come to prefer the ones that choose their words.",
		"Fast weapons nibble. Slow ones bite. The totals come out closer than people think; the feeling of it doesn't.",
		"A slow weapon teaches patience: every blow counts, so every blow gets chosen.",
	},
	["cls.warrior.muse.w28.steel.024"] = {
		"hefts the weapon in one hand, then the other, as though weighing a decision rather than a length of steel.",
		"holds the weapon out at arm's length until the shoulder starts to tremble, then lowers it and nods: heavy enough, and no heavier.",
	},
	["cls.warrior.muse.w28.steel.025"] = {
		"Whatever I carry for throwing or shooting isn't for fighting. It's for knocking politely, so the fight comes to me instead of the other way round.",
		"The ranged weapon, whatever it happens to be, is an invitation. One shot to say 'over here,' and the real work walks up on its own legs.",
	},
	["cls.warrior.muse.w28.steel.026"] = {
		"My aim with a thrown weapon is terrible. Luckily it only has to be insulting.",
		"I don't throw things to hurt. I throw them to start the conversation.",
		"If the throw lands, that's a gift. If it misses, they still come over to complain.",
	},
	["cls.warrior.muse.w28.steel.027"] = {
		"Good steel rings when it's struck; poor steel thuds. I listen to a weapon before I trust it.",
		"Tap a weapon with a knuckle and listen. A clean note means a clean forging. A dull one means a crack somewhere I can't see yet.",
		"I can hear a bad forging before I can see it: a flat sound when it's tapped, like a cracked bell.",
	},
	["cls.warrior.muse.w28.steel.028"] = {
		"Warriors get odd looks with a staff. It's a long, heavy stick, and long heavy sticks were settling arguments before anyone forged an edge.",
		"A polearm feels like a fence I carry around. Nobody gets close without first deciding they really want to.",
	},
	["cls.warrior.muse.w28.steel.029"] = {
		"slings the weapon across {g:his|her} back, shifts it twice so the haft stops knocking a shoulder blade, and walks a few steps to test it.",
		"moves the weapon from back to hip and back again, as if the right place to carry it were a question with a new answer every hour.",
	},
	["cls.warrior.muse.w28.steel.030"] = {
		"It matters how quickly the weapon comes to hand. At the hip it's fast and a nuisance on a long walk; across the back it's comfortable and a moment slower. Every carry is a bet.",
		"The finest weapon anywhere is useless strapped where I can't reach it in time.",
	},
	["cls.warrior.muse.w28.steel.031"] = {
		"An axe bites deep and sometimes wants to stay. The trick is the little twist on the way out, which nobody can teach in words.",
		"Axes are honest about what they want: in, and then, with some persuasion, out.",
	},
	["cls.warrior.muse.w28.steel.032"] = {
		"Against something in heavy armor, an edge skates and a heavy head doesn't. Dents travel inward.",
		"Edges argue with armor. Hammers and maces ignore it and talk directly to whoever is inside.",
	},
	["cls.warrior.muse.w28.steel.033"] = {
		"There you are. Same heft as ever. Good.",
		"Steady now. You and I have work coming.",
	},
	["cls.warrior.muse.w28.steel.034"] = {
		"When I'm alone, the big two-hander makes sense: end things fast and give the foe less time to hurt me. With people to protect, a shield arm starts to look wiser.",
		"The weapon I pick depends on who's behind me. Nobody: something heavy. Somebody: something I can hide them behind.",
	},
	["cls.warrior.muse.w28.steel.035"] = {
		"spreads a thin film of oil along the steel with two fingers, then wipes almost all of it off again, which seems to be the point.",
		"polishes a dull patch on the steel with a rag until it matches the rest, then, oddly pleased, polishes the rest.",
	},
	["cls.warrior.muse.w28.steel.036"] = {
		"An edge honed too fine chips on the first buckle it meets. For this work I want it sharp enough, and tough before it's sharp.",
		"Razor-sharp is for barbers. A fighting edge wants a little more meat behind it.",
		"Sharp is good. Sharp and brittle is a lie told by a pretty edge.",
	},
	["cls.warrior.muse.w28.steel.037"] = {
		"The merchant swore this one would change my life. It's changed my coin purse, at least.",
		"Better steel helps. It helps a lot less than practice, and costs a lot more.",
		"A better weapon raises the ceiling. Practice is what gets me anywhere near it.",
	},
	["cls.warrior.muse.w28.steel.038"] = {
		"Selling an old weapon for a few coins always feels wrong. It kept me alive for a long stretch, and now it's change on a counter.",
		"Every weapon I outgrow ends up with a merchant or on a rack somewhere. It feels a little like leaving a friend at a crossroads.",
	},
	["cls.warrior.muse.w28.steel.039"] = {
		"Through a good haft I can feel what I've hit: the give of leather, the jar of bone, the dead stop of stone. The weapon reports back.",
		"Steel tells the hands everything. Where it bit, where it glanced, whether to strike again in the same place.",
	},
	["cls.warrior.muse.w28.steel.040"] = {
		"sets the weapon down within easy reach, grip toward {g:his|her} hand, and only then lets the shoulders drop.",
		"rests the weapon against the nearest solid thing, steps away, then steps back to turn the grip so it faces {g:him|her}.",
	},
	["cls.warrior.muse.w28.steel.041"] = {
		"Trainers say to hold a weapon like a live bird: firm enough that it can't fly off, soft enough not to crush it. The squeeze comes only when the blow lands.",
		"A white-knuckled grip tires the forearm in minutes and slows every turn. Loose fingers, firm at the end of the stroke. It took me ages to believe it.",
		"Loose hands, quick hands. The squeeze comes last, right at the moment of contact.",
	},
	["cls.warrior.muse.w28.steel.042"] = {
		"You've developed a wobble. That conversation can wait for later, and a hammer.",
		"Don't look at me like that. The rust was your idea.",
	},
	["cls.warrior.muse.w28.steel.043"] = {
		"Some weapons I can lift but not yet use. The difference is a few hundred honest blows, and there's no shortcut through them.",
		"Lifting a weapon and fighting with it are two separate feats. The second one arrives later, and quietly.",
	},
	["cls.warrior.muse.w28.steel.044"] = {
		"The weapon isn't only for hitting. Half its work is turning aside what's coming: a haft across the forearm, the flat of the edge, the guard catching a stroke.",
		"People forget the weapon defends too. A good one sits between me and harm as often as it reaches out.",
	},
	["cls.warrior.muse.w28.steel.045"] = {
		"works the point of a small knife into the seam where the head meets the haft, prising out dirt that has no business being there.",
		"wipes the steel down in long strokes from grip to tip, never back the other way, as though there were a rule about it.",
	},
	["cls.warrior.muse.w28.steel.046"] = {
		"I don't love the weapon. I respect it, the way one respects a cliff edge: it does exactly what it is, and never anything else.",
		"Steel doesn't care who holds it. That's why it has to be held by someone who does.",
	},
	["cls.warrior.muse.w28.steel.047"] = {
		"What counts as a two-hander depends on who's holding it. Something one warrior swings like a walking stick, another has to brace a whole body behind.",
		"Size changes everything about a weapon except the edge. The edge doesn't care who's tall.",
	},
	["cls.warrior.muse.w28.steel.048"] = {
		"Clean, dry, oiled, sheathed. Every time, no exceptions.",
		"Wipe it, dry it, oil it. Then you're allowed to sit down.",
	},
	["cls.warrior.muse.w28.steel.049"] = {
		"A damp scabbard rusts a clean edge from the inside. I'd rather carry the weapon bare than slide it into wet leather.",
		"The sheath gets less care than the steel, and it shouldn't. Grit in the throat of it scours the edge every time I draw.",
	},
	["cls.warrior.muse.w28.steel.050"] = {
		"Every weapon is the wrong choice against something. The trick is to carry the one that's wrong least often.",
		"There's no perfect weapon, only the one that fails less often in the places I go.",
		"I don't carry the best weapon. I carry the one that lets me down least.",
	},
	["cls.warrior.muse.w28.steel.051"] = {
		"Engraving adds weight and nothing else. Leave it plain.",
		"If it's got jewels on the pommel, it's for hanging on a wall. I need one for hanging on to.",
	},
	["cls.warrior.muse.w28.steel.052"] = {
		"Too close to swing, there's still the pommel, the haft, the rim of the guard. Every part of a weapon is a weapon once the distance closes.",
		"There is more than one business end on a weapon. When the head has no room, the butt of the haft remembers what it's for.",
	},
	["cls.warrior.muse.w28.steel.053"] = {
		"Some warriors keep carrying a weapon long after better ones come along, for reasons they never explain. I understand them more than I admit.",
		"There's always someone at an inn with an old, outclassed weapon they won't part with. Nobody asks. Everybody knows.",
	},
	["cls.warrior.muse.w28.tauren.001"] = {
		"A tauren doesn't need to hurry. When something that size finally moves, it's already too late to be in the way.",
		"The braves teach patience before strength. Strength we're born with; patience is what keeps it from breaking things.",
		"Hurry is for small creatures. A tauren arrives when it arrives, and then it stays.",
	},
	["cls.warrior.muse.w28.tauren.002"] = {
		"The Earth Mother gave life to everything I fight. I never forget to thank her for what I'm forced to take back.",
		"Every creature I strike down was the Earth Mother's first. I say so quietly, every time, even when it was a thing that wanted me dead.",
		"The shamans speak to the Earth Mother for the tribe. I only try to be a warrior she wouldn't be ashamed of.",
	},
	["cls.warrior.muse.w28.tauren.003"] = {
		"For generations the centaur drove the tauren from one dry plain to the next. Every tauren who fights carries that flight somewhere, and refuses to run any farther.",
		"The centaur kept the tribes moving, never letting them settle. Now there is Mulgore, and a warrior's first duty is that no one moves us off it.",
	},
	["cls.warrior.muse.w28.tauren.004"] = {
		"Cairne Bloodhoof was a great warrior long before he was a chieftain, they say. He still carries himself like one who'd rather not fight, and could.",
		"High Chieftain Cairne gave the tribes a home and an ally in the Warchief. I fight so his word never turns out to have been unwise.",
		"Cairne fought the centaur for most of a very long life and still speaks of peace first. That's the kind of warrior I'd like to grow into.",
	},
	["cls.warrior.muse.w28.tauren.005"] = {
		"ducks {g:his|her} horns out of habit, though nothing hangs low overhead, and straightens with a faint snort.",
		"shifts {g:his|her} great weight from one hoof to the other, slowly, and the ground seems to take note.",
	},
	["cls.warrior.muse.w28.tauren.006"] = {
		"A tauren warrior is a hunter first. You learn to respect the thing in front of you before you learn to strike it.",
		"The hunt taught the tribes everything a fighter needs: patience, respect, and when to stop.",
		"The tribes teach that a hunter thanks the beast before skinning it. Whoever fights learns the same courtesy toward anything worth facing.",
	},
	["cls.warrior.muse.w28.tauren.007"] = {
		"Yes, I'm big. No, I can't hide behind anything. That's why they put me in front.",
		"People keep asking whether it's hard to be this large. Only in doorways.",
	},
	["cls.warrior.muse.w28.tauren.008"] = {
		"The Grimtotem want the tauren apart from the Horde, and some would take Thunder Bluff to get it. Anyone who fights for the tribes keeps one eye open near them.",
		"Magatha's Grimtotem smile in Thunder Bluff and sharpen their weapons elsewhere. A tauren in arms learns to watch the smiles.",
	},
	["cls.warrior.muse.w28.tauren.009"] = {
		"kneels for a moment and lays a broad hand flat on the ground, as if listening, then rises without a word.",
		"rests both hands on the haft of the weapon, head bowed between the horns, quiet as a standing stone.",
	},
	["cls.warrior.muse.w28.tauren.010"] = {
		"When a tauren stamps, the ground answers. The young warriors learn to put a whole body's weight into one hoof, and anything close stumbles.",
		"There's a stamp the elders teach that makes the earth jump. I keep it for when too many come at once.",
	},
	["cls.warrior.muse.w28.tauren.011"] = {
		"Tauren tire slowly. It isn't strength so much as stubbornness spread over a very large body.",
		"Tauren carry more than most and complain about it less. The elders call it endurance. I call it being too proud to sit down first.",
		"Other races tire. Tauren just get heavier, and keep going.",
	},
	["cls.warrior.muse.w28.tauren.012"] = {
		"Earth Mother, keep me patient. Strength I already have.",
		"Earth Mother, steady hooves and a slow temper. The rest I'll see to.",
	},
	["cls.warrior.muse.w28.tauren.013"] = {
		"Every tauren tribe keeps a list of names lost to the centaur. I don't mean to add mine; I mean to close the list.",
		"The Kolkar still raid the edges of the Barrens, it's said. Meanwhile some young brave is learning to stand against them, the way the tribes always have.",
	},
	["cls.warrior.muse.w28.tauren.014"] = {
		"rubs at the base of a horn with the heel of {g:his|her} hand, the way one eases an old ache.",
		"lowers {g:his|her} head a little, horns forward, in a slow movement halfway between a bow and a warning.",
	},
	["cls.warrior.muse.w28.tauren.015"] = {
		"Thunder Bluff stands on heights no army could climb easily. Still the tribes keep warriors at the lifts. Safe places stay safe because someone watches.",
		"Mulgore is green and quiet because tauren warriors keep it so. The grass doesn't know that. It doesn't need to.",
		"From the top of Thunder Bluff the tribes see trouble coming a long way off. A warrior's job is to be already waiting when it arrives.",
	},
	["cls.warrior.muse.w28.tauren.016"] = {
		"The orcs helped the tribes reach Mulgore when the centaur pressed hardest. A tauren repays that kind of help for a whole life.",
		"When Thrall's people stood with Cairne against the centaur, the tribes gained more than land. They gained a reason to carry weapons far from home.",
	},
	["cls.warrior.muse.w28.tauren.017"] = {
		"Horns aren't for show. Ask anything that has stood too close in front of me.",
		"No tauren is ever quite out of weapons. There are always the horns.",
	},
	["cls.warrior.muse.w28.tauren.018"] = {
		"When a tauren falls, the body goes back to the Earth Mother. That doesn't frighten me. Falling before the work is done does.",
		"The earth will have me eventually; the shamans say it takes everything back gently. I'd like to give it a worn-out body, not a young one.",
	},
	["cls.warrior.muse.w28.tauren.019"] = {
		"scrapes one hoof slowly across the ground, back and forth, like someone smoothing out a place to stand.",
		"plants both hooves wide and stays that way, unmoving, as patient as a mesa.",
	},
	["cls.warrior.muse.w28.tauren.020"] = {
		"The elders say that on the old marches the strongest walked at the back, so the slow were never left behind. I still look over my shoulder before anything else.",
		"Among the tribes, a day is measured by who was kept safe, not by what was killed. The old braves were firm about that, they say.",
	},
	["cls.warrior.muse.w28.tauren.021"] = {
		"People always stare at the size first. By the time their eyes reach the weapon, staring is the least of their problems.",
		"Small folk look up at me with the same face every time. Then they notice the weapon, and the face changes.",
	},
	["cls.warrior.muse.w28.tauren.022"] = {
		"The tribes once walked beside the kodos for whole lifetimes. A tauren learns from them how a heavy thing keeps going.",
		"Watch a kodo bull push through a herd: no hurry, no doubt, no stopping. The elders say a tauren warrior should move the same way.",
	},
	["cls.warrior.muse.w28.tauren.023"] = {
		"lowers {g:his|her} great frame to the ground with the slow care of something very heavy, and the gear settles with a long creak.",
		"snorts softly through broad nostrils and shakes {g:his|her} mane once, like a kodo shaking off flies.",
	},
	["cls.warrior.muse.w28.troll.001"] = {
		"The Darkspear were driven out, hunted from island to island, nearly finished. Thrall pulled us out of that. A troll does not forget a debt like that.",
		"Sen'jin died so the tribe could reach Durotar. Every Darkspear who fights for the Horde keeps his last hope alive.",
		"When the orcs came ashore, we were few and hunted. Few still. But no longer hunted, and that's worth fighting for.",
	},
	["cls.warrior.muse.w28.troll.002"] = {
		"Darkspear berserkers fight with a joy the other races find unsettling. I'm still learning how much of that joy to let out.",
		"There's a laugh that comes up in a troll when the fight gets hot. The berserkers of the tribe let it out. I keep a hand on it.",
		"The berserker's laugh frightens foes more than any weapon. It has also buried more than a few trolls who couldn't stop laughing.",
	},
	["cls.warrior.muse.w28.troll.003"] = {
		"stretches one long arm out to its full length and turns the wrist slowly, as if checking how far the reach goes.",
		"sits hunched, long forearms across {g:his|her} knees, tusks catching a little of whatever light there is.",
	},
	["cls.warrior.muse.w28.troll.004"] = {
		"Troll flesh closes faster than most. The elders call it a gift. I treat it like a loan, and try not to borrow too often.",
		"A cut that would keep a human in bed for a week, I'm walking on in a day. That doesn't mean I like being cut.",
	},
	["cls.warrior.muse.w28.troll.005"] = {
		"Tusks and a grin. Half the argument is over before the weapon comes up.",
		"The trick with tusks is to smile wide. Most things decide to be somewhere else.",
	},
	["cls.warrior.muse.w28.troll.006"] = {
		"The elders say the loa respect a troll who asks nothing before a fight, and afterward asks only for the dead. I try to be that troll.",
		"The loa watch those who fight, the elders say. I don't perform for them. I just try not to bore them.",
		"Whatever loa is watching, let it see a troll who doesn't run. That's the only offering I know how to make.",
	},
	["cls.warrior.muse.w28.troll.007"] = {
		"The shadow hunters deal with spirits and hexes. I leave that to them. My part of the tribe's work is simpler: stand in front and hit.",
		"Voodoo is the witch doctors' business. A warrior's business is whatever walks out of the smoke once they're done.",
	},
	["cls.warrior.muse.w28.troll.008"] = {
		"Trolls once ruled empires, the elders say, with stone cities in the jungle. Now the Darkspear have a few huts and a pact with the Horde. I prefer the pact.",
		"The great troll empires fell long ago. What's left of their pride in us, I put into the weapon instead of into old stones.",
	},
	["cls.warrior.muse.w28.troll.009"] = {
		"The Bloodscalps and Skullsplitters are trolls too. When I fight them, I fight what the Darkspear might have become.",
		"Not every troll took the hand the Warchief offered. Some still take scalps for blood gods. Facing them is like looking into a cracked mirror.",
		"Same tusks, same reach, other gods. That's all that stands between me and the trolls I fight, and it's everything.",
	},
	["cls.warrior.muse.w28.troll.010"] = {
		"Arms this long, and still people stop just inside the reach. I've given up warning them.",
		"Everyone misjudges how far a troll reaches. I could tell them. Where would be the fun in that?",
	},
	["cls.warrior.muse.w28.troll.011"] = {
		"Vol'jin leads the Darkspear with a cool head and a long memory. I try to fight the same way: cold, and never forgetting a face.",
		"Vol'jin never wanted trolls to be anyone's beasts of war. When I fight, I fight as a troll who chose to.",
		"Vol'jin listens before he speaks and strikes after both. Not a bad order of things for anyone who fights, either.",
	},
	["cls.warrior.muse.w28.troll.012"] = {
		"crouches low and still, weight on the balls of the feet, like a troll waiting in ambush, and only stands when the moment has passed.",
		"drops into a deep, loose crouch that few other races seem to find comfortable, and waits there with no trouble at all.",
	},
	["cls.warrior.muse.w28.troll.013"] = {
		"The tribe lives across the water from the Echo Isles now, at Sen'jin, with its eyes on them. One day the isles will be ours again, and clean. Until then, I train.",
		"From Sen'jin the Echo Isles look close enough to wade to. Something dark holds them for now. Whoever fights for the tribe keeps that in mind.",
	},
	["cls.warrior.muse.w28.troll.014"] = {
		"Troll skin knits fast. Troll grudges don't.",
		"A troll forgives a wound in a day and an insult never. A sensible arrangement.",
	},
	["cls.warrior.muse.w28.troll.015"] = {
		"rolls {g:his|her} long neck slowly, tusks tracing a half circle, until something along the spine settles.",
		"flexes the long fingers of one hand, spreading them wide like a fishing net, and closes them again.",
	},
	["cls.warrior.muse.w28.troll.016"] = {
		"There are so few Darkspear that every one of us who falls leaves a gap the tribe feels. I fight carefully for that reason, not out of fear.",
		"A big tribe can spend warriors. Ours can't. So I take risks the way one spends the last coins in a purse: deliberately.",
		"Each Darkspear warrior is a tusk the tribe can't grow back. I think of that before every reckless idea.",
	},
	["cls.warrior.muse.w28.troll.017"] = {
		"The witch of the deep water drove the tribe from its islands with naga and murlocs and worse, the elders tell. After that, nothing on dry land ever seemed quite as frightening.",
		"A troll raised on tales of the witch from the deep doesn't scare easily ashore. Water is where the real horrors live.",
	},
	["cls.warrior.muse.w28.troll.018"] = {
		"Darkspear don't kneel. Not to masters, not to blood gods, not to anything holding a whip.",
		"No troll of my tribe bends the knee to a blood god. We stand, and we fight whatever tells us to kneel.",
	},
	["cls.warrior.muse.w28.troll.019"] = {
		"straightens up to {g:his|her} full height for once, unfolding from the usual troll stoop, and seems surprised by the view.",
		"comes slowly out of a hunch, one vertebra after another, and looks down on everything from a height few others reach.",
	},
	["cls.warrior.muse.w28.troll.020"] = {
		"The tribe says a warrior's spirit walks to the loa of the dead. I hope mine gets there with a good story and both tusks.",
		"When a Darkspear falls, so the elders tell it, the tribe sings them on their way. I'd like a short song. I never had patience for long ones.",
	},
	["cls.warrior.muse.w28.troll.021"] = {
		"Healing quickly has its downside. By the time I've found the bandages, there's nothing left to wrap.",
		"Troll wounds close so fast that nobody believes the story afterward. No mark, no proof.",
	},
	["cls.warrior.muse.w28.troll.022"] = {
		"bounces lightly on the balls of {g:his|her} feet, long arms loose and dangling, as if a fight were a dance someone forgot to start.",
		"hums a low, rolling tune through {g:his|her} teeth and taps one big two-toed foot to it, unhurried.",
	},
	["cls.warrior.muse.w28.troll.023"] = {
		"folds {g:his|her} long body down until the chin almost rests on the knees, and watches the world from there, eyes half shut.",
		"sniffs the air in short, sharp pulls, head tilted, like a hunter of the tribe reading what is near.",
	},
	["cls.warrior.muse.w28.weary.001"] = {
		"lowers {g:himself|herself} onto a seat in three careful stages, the armor complaining at each one.",
		"sits down the way a cart is unloaded: slowly, in parts, with some grumbling.",
		"settles onto the ground with a sound like a sack of tools being put down.",
	},
	["cls.warrior.muse.w28.weary.002"] = {
		"Getting down is easy. It's getting up that has to be negotiated, joint by joint, and the hips drive a hard bargain.",
		"Sitting in armor is a decision. Standing again is a treaty.",
		"Down: one move. Up again: a short campaign.",
	},
	["cls.warrior.muse.w28.weary.003"] = {
		"pulls off a boot, flexes {g:his|her} toes, and closes {g:his|her} eyes in plain relief.",
		"works {g:his|her} boots off one at a time and sets both feet flat on the ground with a long, low sound.",
	},
	["cls.warrior.muse.w28.weary.004"] = {
		"The ache never arrives the same day. It's polite that way: it waits until I've a moment free.",
		"Soreness keeps its distance while I'm busy. It's only when I stop that it comes and sits beside me.",
		"Pain is patient. It lets me finish, then asks for a word.",
	},
	["cls.warrior.muse.w28.weary.005"] = {
		"Muscles I didn't know I owned report for duty the day after a long fight. One down the left side of my ribs has a great deal to say.",
		"Every hard fight introduces me to a new ache somewhere odd: under a shoulder blade, behind a knee, in the arch of a foot.",
		"Each long fight teaches me a new piece of my own anatomy, mostly by complaint.",
	},
	["cls.warrior.muse.w28.weary.006"] = {
		"sets both hands on {g:his|her} hips and bends backward until something low in the spine answers with a click.",
		"plants a fist against the base of {g:his|her} spine and arches, slowly, until something in there gives.",
		"leans back against both fists, eyes closed, until the spine agrees to straighten.",
	},
	["cls.warrior.muse.w28.weary.007"] = {
		"Is there food? There's always food somewhere. Point me at it.",
		"Whatever's in the pot, I'll have twice of it.",
	},
	["cls.warrior.muse.w28.weary.008"] = {
		"eats with slow, steady purpose, and pays no attention at all to the bread crumbs collecting on {g:his|her} armor.",
		"works through a heel of bread as though it were a task set by a trainer, without hurry and without stopping.",
	},
	["cls.warrior.muse.w28.weary.009"] = {
		"Tired food is the best food. The plainest stew after a long fight tastes like a feast.",
		"Worn out, I've eaten things I'd refuse fresh, and thanked whoever made them.",
	},
	["cls.warrior.muse.w28.weary.010"] = {
		"nods off for a moment where {g:he|she} sits, chin dipping, then jerks upright with a hand already reaching for the weapon.",
		"dozes sitting up and wakes at some small sound, a hand halfway to the grip before the eyes are open.",
	},
	["cls.warrior.muse.w28.weary.011"] = {
		"Sleep in this trade comes in pieces. I've learned to take whatever piece is offered and not ask for the rest.",
		"I sleep like a sentry: in short stretches, one ear always half awake.",
	},
	["cls.warrior.muse.w28.weary.012"] = {
		"Everything hurts, but in a very orderly way. Left to right, top to bottom.",
		"I ache in alphabetical order.",
		"Everything aches, and it's taking turns, which is courteous of it.",
	},
	["cls.warrior.muse.w28.weary.013"] = {
		"The fight isn't what tires me. It's the walking to it and the walking from it, and the waiting in between.",
		"Ten minutes of swinging, two hours of marching to get there. Guess which one my legs remember.",
		"It's never the blows. It's hauling all this iron to the place where the blows happen.",
	},
	["cls.warrior.muse.w28.weary.014"] = {
		"Tiredness lies. It says hurry, finish it quick, the next one will go easier. That's when the mistakes come.",
		"The worn-out version of me wants everything over fast. I've learned not to take its advice.",
		"When I'm spent, my head starts offering shortcuts. Every one of them is a trap.",
	},
	["cls.warrior.muse.w28.weary.015"] = {
		"I can feel exactly how much I've lost since the start: the guard comes back a hair late, the feet a step behind the thought.",
		"Late in a long stretch, my body answers like a messenger who stopped for a drink on the way.",
	},
	["cls.warrior.muse.w28.weary.016"] = {
		"Sitting is a trap. Sit too long and the stiffness sets like mortar. Better to walk a little first, even when everything in me wants the ground.",
		"Stop all at once and the joints lock. I keep moving a while, slow, letting the body down gently like a lowered load.",
	},
	["cls.warrior.muse.w28.weary.017"] = {
		"The first steps after a rest are the worst. Knees like gates nobody has opened in a season.",
		"Getting going: ten paces of creaking, then the body remembers what it's for.",
		"Up and creaking. The first hundred paces are a toll the body charges.",
	},
	["cls.warrior.muse.w28.weary.018"] = {
		"rolls one ankle, then the other, slowly, listening to each with a frown.",
		"turns each foot in a careful circle, the way one tests a wheel before a long haul.",
	},
	["cls.warrior.muse.w28.weary.019"] = {
		"rubs at the red lines the armor straps have pressed into {g:his|her} wrists, then at the ones on {g:his|her} shoulders.",
		"loosens an armor strap for the first time in hours and lets out a small, private groan at what it has left behind.",
	},
	["cls.warrior.muse.w28.weary.020"] = {
		"Five minutes. After that I'm a warrior again. Right now I'm furniture.",
		"Leave me here a moment. I've become part of the scenery.",
	},
	["cls.warrior.muse.w28.weary.021"] = {
		"lies flat on {g:his|her} back with arms spread wide and does not move at all for a long moment.",
		"stretches out full length on the ground, armor and all, and stares straight up at nothing.",
		"sprawls out and lets the ground take the whole weight, for once.",
	},
	["cls.warrior.muse.w28.weary.022"] = {
		"leans against the nearest solid thing and lets {g:his|her} eyes fall half shut.",
		"finds something sturdy to prop a shoulder on and sags against it, eyes heavy.",
	},
	["cls.warrior.muse.w28.weary.023"] = {
		"digs a thumb into a knot in {g:his|her} calf, wincing, and keeps digging until it gives.",
		"kneads a cramped calf with both hands, jaw set, as though it owed {g:him|her} money.",
		"works at a stubborn knot in one leg with the heel of a hand, slow and merciless.",
	},
	["cls.warrior.muse.w28.weary.024"] = {
		"Aches keep a timetable. The hands first, then the lower back, and last of all the old ones, the ones I'd forgotten I had.",
		"Pain has an order of service: fresh cuts sting first, then the bruises wake, and the old hurts arrive last, like distant relatives.",
	},
	["cls.warrior.muse.w28.weary.025"] = {
		"Worn out, the fury comes slower. There's less in me for it to light.",
		"On the tired days the heat takes longer to catch, like damp kindling.",
	},
	["cls.warrior.muse.w28.weary.026"] = {
		"Shaking hands after a fight never shake on the weapon. They save it for the cup, where everyone can see.",
		"My hands hold steady through the worst of it, then tremble lifting a mug of water. They have a sense of humor.",
		"Steady hands on the weapon, shaky hands on a spoon. The body keeps strange priorities.",
	},
	["cls.warrior.muse.w28.weary.027"] = {
		"After a loud fight my ears ring for a while, a thin high note that fades the way a struck bell does.",
		"There's a whine in my ears after the worst clashes. I wait it out; it always leaves, eventually.",
	},
	["cls.warrior.muse.w28.weary.028"] = {
		"Tiredness has a sound in me: the armor stops clinking and starts clanking.",
		"I can hear when I'm spent. My steps go from a march to a scuff.",
	},
	["cls.warrior.muse.w28.weary.029"] = {
		"Water first, then food, then sitting down, then everything else. Get the order wrong and I'm useless for an hour.",
		"The order matters: drink, eat, sit. Sit first and I won't get up for the other two.",
	},
	["cls.warrior.muse.w28.weary.030"] = {
		"My body hasn't caught up with the trade yet. Things hurt that the trainers say will stop hurting, eventually.",
		"Everything still aches the way new boots pinch. I'm promised it wears in.",
	},
	["cls.warrior.muse.w28.weary.031"] = {
		"Many fights in, the body doesn't tire any less. It just complains in a voice I've learned to talk over.",
		"Experience, they call it. What it means is that I know exactly which aches are lying.",
	},
	["cls.warrior.muse.w28.weary.032"] = {
		"This isn't laziness. It's conserving. There's a difference, and I'm too tired to explain it.",
		"Not idling. Preparing. It just happens to look a lot like lying down.",
	},
	["cls.warrior.muse.w28.weary.033"] = {
		"Rest is a skill too. The good fighters can rest anywhere, fast, the way others take a sip of water.",
		"I'm learning to rest the way I learned to guard: on purpose, quickly, without fuss.",
		"Rest fast, rest anywhere. That's a drill nobody teaches and everybody needs.",
	},
	["cls.warrior.muse.w28.weary.034"] = {
		"stretches both arms overhead until the joints pop like kindling, then lets them drop.",
		"reaches high, fingers laced, and holds the stretch until {g:his|her} whole frame gives a long, grateful creak.",
	},
	["cls.warrior.muse.w28.weary.035"] = {
		"There's a tired past tired, where my arms feel borrowed. I know it well enough now to stop before I reach it.",
		"Past a certain point my limbs feel like they belong to a stranger who is doing me a favor. That's the point to sit down.",
	},
	["cls.warrior.muse.w28.weary.036"] = {
		"Heavy legs at the end of a long road are a kind of honesty. They tell me exactly how far I've come.",
		"My legs keep the only accurate count of the road. By the last stretch they're reading it out loud.",
	},
	["cls.warrior.muse.w28.weary.037"] = {
		"When I'm this tired I make the small mistakes: a strap left loose, a step misjudged. It's rarely the big fights that kill a warrior. It's the tired little ones.",
		"Fatigue doesn't announce itself. It hides in small slips: the wrong foot, a guard held a finger low. That's how the worn-out ones fall.",
	},
	["cls.warrior.muse.w28.weary.038"] = {
		"yawns so widely that {g:his|her} jaw clicks, and looks around as if daring anyone to comment.",
		"tries to stifle a yawn, fails completely, and gives in to it with good grace.",
	},
	["cls.warrior.muse.w28.weary.039"] = {
		"Sore all over, I find I'm kinder to stairs, to doors, to anyone slow. Pain teaches a certain sympathy.",
		"Aching like this, I stop rushing people. Everyone is carrying something; I just happen to feel mine right now.",
	},
	["cls.warrior.muse.w28.weary.040"] = {
		"If anyone needs me, I'll be over here, putting myself back together very slowly.",
		"Don't mind the noises. That's just me unfolding.",
	},
	["cls.warrior.muse.w28.weary.041"] = {
		"A full belly and a quiet moment beat me faster than any foe. I've nodded off halfway through a sentence.",
		"Feed me and sit me down, and I'm defeated. No enemy has ever managed it so cleanly.",
	},
	["cls.warrior.muse.w28.weary.042"] = {
		"Some fights come when I'm already spent. Those are the ones that show me what's left at the bottom of the barrel.",
		"Fresh, anyone can fight well. Tired, I find out what I'm actually made of.",
	},
	["cls.warrior.muse.w28.weary.043"] = {
		"drinks a long draught of water and sits a while with the empty cup in both hands.",
		"empties a skin of water in long pulls and then just stares at it, saying nothing.",
	},
	["cls.warrior.muse.w28.weary.044"] = {
		"The slow body has its own wisdom. It won't let me run where walking will do.",
		"Tired, I waste nothing: no extra step, no flourish. Some days I fight best when I've nothing left to show off with.",
	},
	["cls.warrior.battle.w31.cry.001"] = {
		"Raaagh! Sorry. It comes out whether I want it or not.",
		"Hraaah! Pardon the noise. It's part of the service.",
	},
	["cls.warrior.battle.w31.cry.002"] = {
		"No words, sorry. Words take too long, and you're not listening anyway.",
		"Hraaah! That's all you get. Words are for later, over a drink.",
	},
	["cls.warrior.battle.w31.cry.003"] = {
		"lets out a cry that cracks halfway, and goes in anyway, as if the crack were part of it.",
		"shouts, the voice splits in the middle, and the feet don't care.",
	},
	["cls.warrior.battle.w31.cry.004"] = {
		"Some cries sound like songs. Mine sounds like a door being kicked in. So be it.",
		"There are fighters who shout like they're singing. I sound like a cupboard falling down the stairs.",
	},
	["cls.warrior.battle.w31.cry.005"] = {
		"Haaa! Never practiced that one. It shows, doesn't it?",
		"Yaaargh! Not my finest. I'll warm into it.",
	},
	["cls.warrior.battle.w31.cry.006"] = {
		"Trainers say the cry is for the belly, not the foe: it tightens everything that has to hold.",
		"Shout from the gut, the yards teach. It sets the middle like a buckle.",
	},
	["cls.warrior.battle.w31.cry.007"] = {
		"times the cry to land with the first blow, so the foe can't tell which of the two hit it.",
		"yells and strikes in the same instant: one sound, one blow.",
	},
	["cls.warrior.battle.w31.cry.008"] = {
		"Hah! To it!",
		"Hrrah! To it, then! To it!",
		"Hup! In I go!",
	},
	["cls.warrior.battle.w31.cry.009"] = {
		"Old soldiers say armies shout so the frightened can hide inside the noise. It works for an army of one.",
		"The shout is a place to tuck the nerves away. Big enough for one.",
	},
	["cls.warrior.battle.w31.cry.010"] = {
		"roars, and somewhere close by something small decides to be elsewhere.",
		"lets out a yell that sends every small living thing within earshot scurrying off.",
	},
	["cls.warrior.battle.w31.cry.011"] = {
		"The cry is the only free thing in the trade. Repairs, trainers, whetstones: the voice costs nothing.",
		"Everything in this work has a price but the shout. So I shout properly.",
	},
	["cls.warrior.battle.w31.cry.012"] = {
		"Low, from the chest. A high cry sounds like fright, and the foe hears the difference.",
		"Pitch it low. High shouts sound like someone calling for help.",
	},
	["cls.warrior.battle.w31.cry.013"] = {
		"Raaah! My voice will make me pay for that later.",
		"Hrraaagh! There goes my voice for the rest of the walk.",
		"Yaaah! That'll be a hoarse one afterward.",
	},
	["cls.warrior.battle.w31.cry.014"] = {
		"starts a word and lets it come apart into a roar on the way out.",
		"begins to shout something and loses the word halfway into plain noise.",
	},
	["cls.warrior.battle.w31.cry.015"] = {
		"Never the same cry twice. Whatever comes out is what the fight sounds like from in here.",
		"It's never the same sound. The fight picks it, not me.",
	},
	["cls.warrior.battle.w31.cry.016"] = {
		"Hyaaah! Stay right there and have it!",
		"Hraah! Stand where you are and take it!",
		"Yaah! Don't move, I'm nearly there!",
	},
	["cls.warrior.battle.w31.cry.017"] = {
		"gives the kind of cry that has no words in it, the one every fighter seems to know without being taught.",
		"raises the wordless cry that fighters of every tongue somehow share.",
	},
	["cls.warrior.battle.w31.cry.018"] = {
		"Shouting earns no fury; only blows do. The cry is for everything else in me.",
		"The yell puts nothing in the rage. It goes to the arms instead.",
	},
	["cls.warrior.battle.w31.cry.019"] = {
		"The first scrap of fury that comes in goes straight back out, as a shout. Worth it.",
		"First bit of rage earned, first bit spent: on the voice.",
	},
	["cls.warrior.battle.w31.cry.020"] = {
		"spends the first of {g:his|her} anger on a battle shout, and the arms seem to grow heavier in the right way.",
		"gives the battle shout, and the shoulders square as though weight had been added to every blow to come.",
		"shouts, and the shout settles into the arms like iron.",
	},
	["cls.warrior.battle.w31.cry.021"] = {
		"There's the shout. Now the arms owe me something.",
		"Shouted it. Now let's see the arms pay up.",
	},
	["cls.warrior.battle.w31.cry.022"] = {
		"The shout's strength lasts a while, not forever. Shout early, so it goes to the fight and not to the wait.",
		"Shout at the start. Shouted late, half its good is wasted.",
	},
	["cls.warrior.battle.w31.cry.023"] = {
		"Close in, all of you! The shout only reaches so far!",
		"In close, where you can hear me! It's no good to you out there!",
	},
	["cls.warrior.battle.w31.cry.024"] = {
		"shouts, and someone behind {g:him|her} flinches and loses the thread of whatever they were muttering.",
		"bellows the battle shout, and at least one companion jumps.",
	},
	["cls.warrior.battle.w31.cry.025"] = {
		"The shout puts strength in arms. Any mage back there gets nothing from it but a headache.",
		"Lends muscle to anyone in earshot. Word-workers just get the noise.",
	},
	["cls.warrior.battle.w31.cry.026"] = {
		"Sorry about the ears. It's good for your arms, I promise.",
		"Cover your ears if you like. Your arms will thank me.",
	},
	["cls.warrior.battle.w31.cry.027"] = {
		"gives a short, flat yell, all business, the way a drover calls to a herd.",
		"yells once, without heat, as plainly as a ferryman calling the next crossing.",
	},
	["cls.warrior.battle.w31.cry.028"] = {
		"I don't decide to shout anymore. The mouth opens when the feet do.",
		"Somewhere along the way the shout stopped being a choice. It comes with the first step.",
	},
	["cls.warrior.battle.w31.cry.029"] = {
		"Oi! You! Yes, you! Hrraaah!",
		"Oi! Hrraah! There, that got your attention.",
	},
	["cls.warrior.battle.w31.cry.030"] = {
		"lets out a yell that surprises even the one who made it, and makes good use of the surprise.",
		"shouts louder than intended, seems briefly pleased about it, and gets to work.",
	},
	["cls.warrior.battle.w31.cry.031"] = {
		"For one second I'm all noise and no manners. The trade allows it, once a fight.",
		"The shout is the one moment I'm allowed to be an animal. Then back to craft.",
	},
	["cls.warrior.battle.w31.cry.032"] = {
		"Hraah! Your turn! Shout back, if you've the voice for it!",
		"There's mine! Let's hear yours!",
	},
	["cls.warrior.battle.w31.cry.033"] = {
		"Trainees copy the trainer's cry. The ones who can't manage it end up with their own. Hence this.",
		"Never could do the trainer's cry. So this is the one I've got.",
	},
	["cls.warrior.battle.w31.cry.034"] = {
		"gives the full cry, start to finish, as if even this foe deserved to hear it done properly.",
		"shouts it whole, with no corners cut.",
	},
	["cls.warrior.battle.w31.cry.035"] = {
		"Haaa! Bigger than me, fine. Louder, never!",
		"Hrraah! You've got the height. I've got the voice.",
	},
	["cls.warrior.battle.w31.cry.036"] = {
		"Beasts understand a shout better than any word. It's the one language I share with them.",
		"Yell at an animal and it knows exactly what you mean.",
	},
	["cls.warrior.battle.w31.cry.037"] = {
		"pushes the cry out through clenched teeth, more snarl than shout.",
		"yells with the jaw half shut, a sound like a saw biting into wet wood.",
	},
	["cls.warrior.battle.w31.cry.038"] = {
		"Under a helm, my own shout sounds like a bear in a barrel.",
		"Inside a helmet, a war cry mostly deafens whoever made it.",
	},
	["cls.warrior.battle.w31.cry.039"] = {
		"meets whatever sound the foe makes with a louder one, as if the fight were first a contest of noise.",
		"outshouts the foe before trying to outfight it.",
	},
	["cls.warrior.battle.w31.cry.040"] = {
		"That yell told everyone within earshot where the fight is. Friend or foe, they know now.",
		"Whoever's in earshot knows where I am. Can't be helped.",
	},
	["cls.warrior.battle.w31.cry.041"] = {
		"gives one clean cry, struck once like a bell, and lets it hang before stepping in.",
		"shouts once, clear as a bell, and goes in under its ring.",
	},
	["cls.warrior.battle.w31.cry.042"] = {
		"Trainers like to say armies shouted long before anyone could afford a drum. Some habits come cheaper than drums.",
		"A shout is the oldest drum there is, or so the yards claim.",
	},
	["cls.warrior.battle.w31.cry.043"] = {
		"Go in quiet? Not me. I'd feel I'd left my boots behind.",
		"Some fighters start silent. I'd feel half dressed. Hraaah!",
	},
	["cls.warrior.battle.w31.cry.044"] = {
		"shouts, and halfway the shout turns into a laugh, which is somehow worse to hear.",
		"yells, laughs at the tail of the yell, and comes on.",
	},
	["cls.warrior.battle.w31.cry.045"] = {
		"The cry puts a full stop after the quiet. Whatever came before is a closed sentence.",
		"Shout, and the hush is over. Punctuation, nothing more.",
	},
	["cls.warrior.battle.w31.cry.046"] = {
		"Rrraaah! You'll be hearing that in your sleep!",
		"Haaah! Remember that noise. It comes back with the edge.",
		"Yaaargh! Keep that sound in mind. The steel follows it.",
	},
	["cls.warrior.battle.w31.cry.047"] = {
		"No slogans from me. Just this: hrraaah!",
		"Mottoes are for banners. Here, have a noise instead!",
	},
	["cls.warrior.battle.w31.cry.048"] = {
		"Hrraah! Hup! Hup!",
		"Haa-yah! Coming, coming!",
	},
	["cls.warrior.battle.w31.grip.001"] = {
		"The grip was cold leather a moment ago. Now it's part of the hand.",
		"First contact, and the haft stops being a thing I carry.",
	},
	["cls.warrior.battle.w31.grip.002"] = {
		"feels the first impact run up through the grip into the elbow, and tightens the hand on it.",
		"takes the jolt of first contact in the wrist and closes the fist a little harder.",
		"takes the first jolt in the wrist and grips harder.",
	},
	["cls.warrior.battle.w31.grip.003"] = {
		"Heavier than it was on the march. Funny how weight changes once it has a job.",
		"Carried, the weapon is a burden. Raised, it's a balance. Same iron.",
	},
	["cls.warrior.battle.w31.grip.004"] = {
		"Wake up, iron. Company's here.",
		"There you are, heavy thing. I knew you'd come round.",
	},
	["cls.warrior.battle.w31.grip.005"] = {
		"lets the weapon's weight settle into the forearm before the first blow, as if asking it a question.",
		"hefts the weapon a single time, short and testing, and seems satisfied with the answer.",
		"sinks the weight into the forearm, then lifts.",
	},
	["cls.warrior.battle.w31.grip.006"] = {
		"Thumb along the grip, not around it. Small things, first second, every time.",
		"Thumb laid flat on the grip. A habit I can't explain and won't break.",
	},
	["cls.warrior.battle.w31.grip.007"] = {
		"The first knock rings up the haft and into my teeth. That's the bell. Work starts.",
		"Contact. The shiver of it goes straight to the teeth, and I'm awake.",
	},
	["cls.warrior.battle.w31.grip.008"] = {
		"opens {g:his|her} fingers on the grip and closes them again, one by one, the little finger first.",
		"re-closes the hand on the grip finger by finger, smallest first.",
	},
	["cls.warrior.battle.w31.grip.009"] = {
		"Funny. It's never this light on the march.",
		"The weapon's lighter already. You must be inspiring.",
	},
	["cls.warrior.battle.w31.grip.010"] = {
		"Every weapon leans a little. Know which way this one leans before it lands.",
		"No weapon is perfectly true. Feel the lean and aim around it.",
	},
	["cls.warrior.battle.w31.grip.011"] = {
		"feels the leather wrapping of the grip shift a hair under the hand and pins it with the thumb.",
		"notices the grip's wrapping has worked loose and holds it in place with a thumb.",
	},
	["cls.warrior.battle.w31.grip.012"] = {
		"The grip wakes up before I do. It always was the keener of the two.",
		"My hands are in this fight already. The head is still lacing its boots.",
	},
	["cls.warrior.battle.w31.grip.013"] = {
		"Feel that? That's the weight of it. Every ounce is for you.",
		"All this iron, and every pound of it has your name on.",
	},
	["cls.warrior.battle.w31.grip.014"] = {
		"Iron meets iron, and the forearm learns more than the eyes did. Listen to it.",
		"Iron on iron, and the shock declares its weight. Now the arm knows.",
	},
	["cls.warrior.battle.w31.grip.015"] = {
		"nearly drops the weapon reaching for it in a hurry, catches it by the haft, and makes it look intended.",
		"fumbles the grip for an instant, recovers, and glares as if nobody saw.",
	},
	["cls.warrior.battle.w31.grip.016"] = {
		"Loose fingers, firm palm. A strangled grip shakes; a held one doesn't.",
		"Hold it like a bird: firm enough to keep, soft enough not to crush.",
	},
	["cls.warrior.battle.w31.grip.017"] = {
		"Careful. I've only just got the grip right. Don't make me redo it.",
		"Took me a while to settle this grip. Do me the courtesy of being worth it.",
	},
	["cls.warrior.battle.w31.grip.018"] = {
		"Every time I sit down, something decides it's a good moment. Every single time.",
		"Sit down, and the world sends a foe. Like clockwork.",
	},
	["cls.warrior.battle.w31.grip.019"] = {
		"A long way in the legs already. They'll have to find a few more yards, and a fight.",
		"The march is still in my legs. Fine. It can come along.",
	},
	["cls.warrior.battle.w31.grip.020"] = {
		"shrugs the pack off one shoulder in a single motion and lets it fall where it will.",
		"lets the pack slide to the ground behind {g:him|her} without a glance.",
	},
	["cls.warrior.battle.w31.grip.021"] = {
		"I've walked all this way and you're the welcome? Poor hospitality.",
		"All that road, and this is the greeting. I'll remember it.",
	},
	["cls.warrior.battle.w31.grip.022"] = {
		"Tired legs fight just as well. That's what I tell them, anyway.",
		"My feet were planning a rest. They'll have to plan a fight instead.",
	},
	["cls.warrior.battle.w31.grip.023"] = {
		"goes from a trudge to a fighting stance in a single step, the tiredness left behind like a dropped cloak.",
		"turns the weariness of the march into a stance between one step and the next.",
	},
	["cls.warrior.battle.w31.grip.024"] = {
		"A quiet stretch, and then this. The quiet always had a fight at the end of it.",
		"Peaceful for a while. Peace is mostly the space between these.",
	},
	["cls.warrior.battle.w31.grip.025"] = {
		"turns toward the foe with the resigned air of someone called back to work on a day off.",
		"faces the fight like a tired clerk facing one more ledger.",
	},
	["cls.warrior.battle.w31.grip.026"] = {
		"Boots still dirty from the last one. They'll get dirtier.",
		"The last fight's dirt is still on these boots. Add this one's.",
	},
	["cls.warrior.battle.w31.grip.027"] = {
		"touches the grip to {g:his|her} brow for the space of a blink before the first blow.",
		"presses the back of the weapon hand to {g:his|her} lips, quick as a habit, then strikes.",
		"brings the grip to {g:his|her} brow, quickly, then strikes.",
	},
	["cls.warrior.battle.w31.grip.028"] = {
		"Knuckles against the thigh, twice. It does nothing. I do it anyway.",
		"Two taps on the thigh, the same two every time. Nobody needs to know why.",
	},
	["cls.warrior.battle.w31.grip.029"] = {
		"mutters the same three words {g:he|she} always mutters, too low for anyone to make out.",
		"murmurs a private word to the weapon, as some warriors do, and lifts it.",
	},
	["cls.warrior.battle.w31.grip.030"] = {
		"Left foot first. Always the left. Superstition, and I'm keeping it.",
		"Lead with the left. No reason. A warrior's allowed one silly rule.",
	},
	["cls.warrior.battle.w31.grip.031"] = {
		"knocks a knuckle on the armor over the heart, once, a small gesture some warriors share.",
		"raps a knuckle on the armor at {g:his|her} chest, a private little knock for luck.",
		"taps the armor over the heart, once.",
	},
	["cls.warrior.battle.w31.grip.032"] = {
		"Count to one. That's the whole ritual. One, and go.",
		"Some warriors count to three. I count to one. It saves time.",
	},
	["cls.warrior.battle.w31.grip.033"] = {
		"hitches the belt up a notch with one thumb, the same small gesture as always, and goes in.",
		"gives the belt one tug with a thumb before stepping in, as ever.",
	},
	["cls.warrior.battle.w31.grip.034"] = {
		"Hold on, I have a thing I do first. There. Done. Now it's a fight.",
		"One moment: lucky habit. Finished. Your turn to regret this.",
	},
	["cls.warrior.battle.w31.grip.035"] = {
		"Some say fighters of long ago gave the first instant to their dead. I give mine to the footing.",
		"Soldiers' talk says the first instant belongs to the fallen. Mine belongs to the grip.",
		"Some give the first instant to the dead. I give it to the feet.",
	},
	["cls.warrior.battle.w31.grip.036"] = {
		"I've worn holes in these boots getting here. Be worth them.",
		"Long walk to meet you. Don't waste it.",
	},
	["cls.warrior.battle.w31.grip.037"] = {
		"Hear that? The haft just creaked. It's eager.",
		"The leather creaks when it's keen. Listen.",
	},
	["cls.warrior.battle.w31.grip.038"] = {
		"closes the hand on the grip harder than any weapon needs, as if holding the nerve in as well.",
		"grips harder than the weapon asks, knuckles standing out.",
	},
	["cls.warrior.battle.w31.nerve.001"] = {
		"Fear arrives on time, like a tax collector. I sign for it and get to work.",
		"There's the fear, punctual as ever. Noted. Now move.",
	},
	["cls.warrior.battle.w31.nerve.002"] = {
		"Yes, I'm scared. I'm also coming. Those were never opposites.",
		"Scared? Certainly. Stopping? No.",
	},
	["cls.warrior.battle.w31.nerve.003"] = {
		"Courage isn't a feeling. It's a habit of the feet, and mine have it.",
		"The feet go forward because they always have. Bravery is mostly that: repetition.",
		"Brave is just the feet, trained.",
	},
	["cls.warrior.battle.w31.nerve.004"] = {
		"flexes the fingers of the free hand, as if shaking something off them, and steps in.",
		"shakes out the free hand once, like flicking off water, and steps up.",
	},
	["cls.warrior.battle.w31.nerve.005"] = {
		"If I ever stop being afraid at the start, I'll know something in me has broken.",
		"The fright is a tool. Whoever loses it walks straight onto every point.",
	},
	["cls.warrior.battle.w31.nerve.006"] = {
		"My knees are shaking, and they're shaking toward you.",
		"Trembling, yes. In your direction.",
		"Watch the knees knock. Watch them keep coming.",
	},
	["cls.warrior.battle.w31.nerve.007"] = {
		"Every time, a small voice offers me the way out. Every time, I'm rude to it.",
		"The little voice that wants to leave gets a hearing. Never a vote.",
	},
	["cls.warrior.battle.w31.nerve.008"] = {
		"lets the fear show on {g:his|her} face for exactly one stride, then sets the jaw.",
		"wears the fear openly for a single pace, then puts it away like a cloak folded into a pack.",
		"shows the fear for one step, then hides it.",
	},
	["cls.warrior.battle.w31.nerve.009"] = {
		"I'm told the fear wears off with practice. I'm still waiting.",
		"They promised the fright would fade with practice. Liars. And here I am regardless.",
	},
	["cls.warrior.battle.w31.nerve.010"] = {
		"Nobody in the thick of it feels brave. Brave is how it looks from a safe distance.",
		"Bravery is a word for spectators. From in here it's just footwork.",
	},
	["cls.warrior.battle.w31.nerve.011"] = {
		"Steady. Steady. That one was for me, not you.",
		"Easy now. I'm talking to myself; pay it no mind.",
	},
	["cls.warrior.battle.w31.nerve.012"] = {
		"mutters something reassuring to {g:himself|herself} and goes in before it can be argued with.",
		"tells {g:himself|herself}, out loud, that it'll be fine, and doesn't wait for an answer.",
		"talks {g:himself|herself} calm in four words and goes in.",
	},
	["cls.warrior.battle.w31.nerve.013"] = {
		"Unsteady hands, loud thoughts, sure feet. One out of three is enough to start.",
		"Shaky hands, noisy head, steady feet. I'll begin with the feet.",
	},
	["cls.warrior.battle.w31.nerve.014"] = {
		"Scared of you? A bit. Scared of running? Much more.",
		"You frighten me less than the thought of turning my back.",
	},
	["cls.warrior.battle.w31.nerve.015"] = {
		"Fear and habit race each other for the feet. Train the habit and it wins.",
		"Habit gets to the legs before fear does. That's the whole reason to keep it fed.",
	},
	["cls.warrior.battle.w31.nerve.016"] = {
		"goes forward with the stiff, careful dignity of someone hiding a tremor.",
		"advances very upright, the way people walk when they won't let a tremble show.",
	},
	["cls.warrior.battle.w31.nerve.017"] = {
		"Oh, I don't like the look of you at all. Here I come.",
		"Everything in me says no. Everything in me has been outvoted.",
	},
	["cls.warrior.battle.w31.nerve.018"] = {
		"Too much for me, maybe. The fear's right to say so. I'm going in all the same.",
		"This one could finish me. Good to know it. Knowing keeps the guard honest.",
	},
	["cls.warrior.battle.w31.nerve.019"] = {
		"Every fight begins with a small lie: I'm fine. By the second blow it's true.",
		"I tell myself I'm not afraid. A few blows in, I stop needing to say it.",
	},
	["cls.warrior.battle.w31.nerve.020"] = {
		"goes strangely calm, the flat calm that sometimes sits on top of fear like a lid.",
		"turns oddly quiet, a lid of calm pressed down over whatever lies underneath.",
		"goes flat calm, a lid set on the fear.",
	},
	["cls.warrior.battle.w31.nerve.021"] = {
		"Excellent. My nerves needed the exercise.",
		"Ah. Just what my nerves were asking for.",
	},
	["cls.warrior.battle.w31.nerve.022"] = {
		"My nerve's in one piece. Let's see about yours.",
		"Steady hands, steady head. How are yours holding?",
	},
	["cls.warrior.battle.w31.nerve.023"] = {
		"presses the tongue hard against the teeth, an odd small trick to steady the nerves, and closes in.",
		"clamps the jaw down on nothing and lets that hold the nerve in place.",
	},
	["cls.warrior.battle.w31.nerve.024"] = {
		"Name the fear, quick and silent. Once it has a name, it sits down.",
		"Give the fright a name and it stops shouting. I call mine Nuisance.",
	},
	["cls.warrior.battle.w31.nerve.025"] = {
		"If my hands shake, ignore them. They always shake before they work.",
		"Nobody mention the shaking. It stops at first contact.",
	},
	["cls.warrior.battle.w31.nerve.026"] = {
		"Being afraid in company is a different animal. Lighter. Their fear holds mine up.",
		"The others are tense too. Strange how much that helps.",
	},
	["cls.warrior.battle.w31.nerve.027"] = {
		"Whoever's nervous, stay close to me. I'm nervous too, and I'm still in front.",
		"Scared? Then you're in good company. Follow the scared one at the front.",
	},
	["cls.warrior.battle.w31.nerve.028"] = {
		"There's nothing in it that could fear me back. That's the unnerving part.",
		"It can't be frightened. Somehow that frightens me more.",
	},
	["cls.warrior.battle.w31.nerve.029"] = {
		"Yes, I'm afraid of you. Size does that. Bend down and I'll show you what else I am.",
		"You scare me. Well done. Now kneel; I can't reach.",
	},
	["cls.warrior.battle.w31.nerve.030"] = {
		"You've no nerves to lose. I've plenty. Let's see whose count.",
		"No fear in you, only gears. Mine at least makes me quick.",
	},
	["cls.warrior.battle.w31.nerve.031"] = {
		"The back complains at the first move, as it has for years. It'll hush by the third blow.",
		"Years of this, and the lower back still files its protest first.",
	},
	["cls.warrior.battle.w31.nerve.032"] = {
		"creaks into motion, every joint reporting in, one after another, then all of them together.",
		"starts forward with a small private wince, gone by the second step.",
	},
	["cls.warrior.battle.w31.nerve.033"] = {
		"Give me a moment, my knees are older than you. There. Done.",
		"Wait while the joints come to an agreement. Good. Let's begin.",
	},
	["cls.warrior.battle.w31.nerve.034"] = {
		"Cold muscles. The first exchange is the warm-up whether I like it or not.",
		"Nothing loosened yet. The foe gets to watch me limber up.",
	},
	["cls.warrior.battle.w31.nerve.035"] = {
		"comes up out of a low guard slower than {g:he|she} once did, and lands the first blow just as hard.",
		"rises a little slower than in years past, and hits no softer for it.",
	},
	["cls.warrior.battle.w31.nerve.036"] = {
		"There's an old wound that wakes before I do, every fight. It's earned its say.",
		"The old scar speaks first. I let it finish, then I overrule it.",
	},
	["cls.warrior.battle.w31.nerve.037"] = {
		"Hold on, I've a crick in my neck. No, don't wait. Fine.",
		"Ow. Neck. Never mind, come here.",
	},
	["cls.warrior.battle.w31.nerve.038"] = {
		"starts in with a slight hitch in the stride, some leftover stiffness, and by the third pace it's gone.",
		"limps for one step, then forgets to.",
	},
	["cls.warrior.battle.w31.nerve.039"] = {
		"Younger, I'd be halfway there by now. Older, I'll arrive with a plan.",
		"I'm slower off the mark than I used to be. Harder to surprise, too. Fair trade.",
	},
	["cls.warrior.battle.w31.nerve.040"] = {
		"These bones have been through worse fights than you. They still turn up.",
		"Old bones, old habits. Both still work.",
	},
	["cls.warrior.battle.w31.nerve.041"] = {
		"Years of this and the hands still go cold at the start. Don't tell anyone.",
		"Long service, cold hands at every opening. Some things never retire.",
	},
	["cls.warrior.battle.w31.nerve.042"] = {
		"So many first seconds behind me. None got easier. All of them got done.",
		"I've lost count of these openings. Never lost the flinch. I only stopped obeying it.",
	},
	["cls.warrior.battle.w31.nerve.043"] = {
		"You stand like someone who knows the work. I'll honor that by holding nothing back.",
		"Good stance. You've earned my best, and you'll get it.",
	},
	["cls.warrior.battle.w31.nerve.044"] = {
		"There's a sort of kinship in this. Two things that both refused to back down.",
		"This foe and I share one thing: neither had the sense to walk away.",
	},
	["cls.warrior.battle.w31.nerve.045"] = {
		"At last, someone worth the trouble. I mean that kindly.",
		"You're the real thing. I'm honored. Now guard yourself.",
	},
	["cls.warrior.battle.w31.nerve.046"] = {
		"touches two fingers to the brow, a soldier's salute meant for the foe alone, and comes on.",
		"flicks a quick salute at the foe, half mockery, half meant.",
	},
	["cls.warrior.battle.w31.nerve.047"] = {
		"It's bigger in the teeth and shorter in the patience. I'll take those odds.",
		"It has the teeth. I have the patience. One of those will matter more.",
	},
	["cls.warrior.battle.w31.nerve.048"] = {
		"Nice grip. Who trained you? Never mind, tell me after.",
		"Decent footwork. Pity you're about to need all of it.",
	},
	["cls.warrior.battle.w31.nerve.049"] = {
		"Somewhere a trainer drilled this one as hard as any warrior gets drilled. Respect that, then beat it.",
		"Same yard, different trainer, by the look of it. Respect it and get past it.",
	},
	["cls.warrior.battle.w31.nerve.050"] = {
		"You've won more fights than I have, I'd guess. This one starts level.",
		"Better record than mine, no doubt. The record doesn't fight.",
	},
	["cls.warrior.battle.w31.nerve.051"] = {
		"meets the foe's stare and holds it, the way two rivals do across a crowded room.",
		"returns the foe's glare without blinking, giving back exactly what it got.",
	},
	["cls.warrior.battle.w31.nerve.052"] = {
		"It didn't ask to meet me either. That's the only thing it and I agree on.",
		"Neither side wanted this meeting. A strange place to find common ground.",
	},
	["cls.warrior.battle.w31.nerve.053"] = {
		"Fight me well and I'll remember you. That's all the reward I have to give.",
		"Make it a good one. I keep the good ones.",
	},
	["cls.warrior.battle.w31.nerve.054"] = {
		"Small, and coming on anyway. I can respect that and still end it.",
		"Hardly a match, and it knows. It came on regardless. Fair play to it.",
	},
	["cls.warrior.battle.w31.nerve.055"] = {
		"You look about as keen on this as I am. Shall I start?",
		"Neither side wanted this. After you. No, after me.",
	},
	["cls.warrior.battle.w31.nerve.056"] = {
		"meets the animal's snarl with a low sound of {g:his|her} own, one predator answering another.",
		"snarls back at the beast, and for a moment neither is sure who started it.",
	},
	["cls.warrior.battle.w31.nerve.057"] = {
		"Magnificent, honestly. I'll admire it properly once it's down.",
		"Beautiful thing. Terrible, but beautiful. Respect it, then work.",
	},
	["cls.warrior.battle.w31.nerve.058"] = {
		"says a name aloud, {target}, once, as one does with a rival worth remembering.",
		"repeats quietly: {target}. As if to keep it for afterward.",
	},
	["cls.warrior.battle.w31.nerve.059"] = {
		"If this goes badly, somebody tell the armorer to stop expecting me.",
		"Should this go wrong, my armorer loses a steady customer. Think of the armorer.",
	},
	["cls.warrior.battle.w31.nerve.060"] = {
		"Worst case, I'll be very well rested afterward.",
		"If it all goes dark, at least the aching stops. Small mercies.",
	},
	["cls.warrior.battle.w31.nerve.061"] = {
		"Do try not to kill me. I've got plans. Vague ones, but plans.",
		"Please don't kill me. I owe somebody money. It would be awkward.",
	},
	["cls.warrior.battle.w31.nerve.062"] = {
		"Going down here would at least mean facing the right way.",
		"Should I fall, let it be forward. Saves anyone turning me over.",
	},
	["cls.warrior.battle.w31.nerve.063"] = {
		"grins the crooked grin of someone who has just remembered how much this is going to hurt.",
		"laughs once, short and humorless, at nothing anyone else can see, and goes in.",
	},
	["cls.warrior.battle.w31.nerve.064"] = {
		"Don't bother raising me if I fall. I'm hard enough to work with as it is.",
		"Whatever happens, I'm not joining your ranks. I hate marching in step.",
	},
	["cls.warrior.battle.w31.nerve.065"] = {
		"Every fight, the same promise: if I live, I'll take up a gentler trade. Every fight, a lie.",
		"Survive this and I'll become a baker. I say that a lot. No bread so far.",
	},
	["cls.warrior.battle.w31.nerve.066"] = {
		"If I fall, the rest of you split my boots fairly. They're good boots.",
		"Should I go down, nobody touches my boots. I'll know.",
	},
	["cls.warrior.battle.w31.nerve.067"] = {
		"cracks a quick, crooked joke to no one, the kind meant to keep the dark at arm's length.",
		"tells {g:himself|herself} a joke under the din and smiles at it grimly.",
	},
	["cls.warrior.battle.w31.nerve.068"] = {
		"Make it quick, either way. I hate long goodbyes.",
		"This is about to be a very bad moment for one side. I'd rather it was yours.",
	},
	["cls.warrior.battle.w31.nerve.069"] = {
		"Don't mind the face I'm making. It's how I look when I'm being brave.",
		"This grimace? That's my courage. It isn't pretty.",
	},
	["cls.warrior.battle.w31.nerve.070"] = {
		"I've heard of things like you. Let's see if the stories were kind to you.",
		"They tell stories about your sort. Let's find out which ones are true.",
	},
	["cls.warrior.battle.w31.nerve.071"] = {
		"takes one step back without meaning to, notices, and takes two forward to cancel it.",
		"gives half a pace, then wins it back with interest.",
	},
	["cls.warrior.battle.w31.nerve.072"] = {
		"turns an ankle in a small circle to wake it, then plants it and goes.",
		"works a stiff ankle once, twice, and decides to trust it.",
	},
	["cls.warrior.battle.w31.rank.001"] = {
		"Battle stance. Trainers say it the way one says 'standing': the shape the body keeps when nothing else is asked of it.",
		"Battle stance, the plain one. Every other shape in the trade starts from here.",
	},
	["cls.warrior.battle.w31.rank.002"] = {
		"settles into battle stance the way a smith settles at the anvil: no thought, only the shape.",
		"drops into battle stance, weight forward, as easily as sitting down.",
	},
	["cls.warrior.battle.w31.rank.003"] = {
		"Change stance now, while the fury's empty. Switching later throws away whatever I've built.",
		"Pick the stance before the first blow. Later, a change costs the rage.",
	},
	["cls.warrior.battle.w31.rank.004"] = {
		"Defensive stance. Trainers' words for 'I intend to be hit a great deal.'",
		"Defensive stance: the polite way of saying come and do your worst.",
	},
	["cls.warrior.battle.w31.rank.005"] = {
		"turns the hips a quarter away from the foe and tucks everything vital behind the guard: the defensive stance, done by the book.",
		"takes the defensive stance, by the book, nothing left hanging out.",
	},
	["cls.warrior.battle.w31.rank.006"] = {
		"Berserker stance. The guard comes down and the trade admits it out loud: this is about hitting first.",
		"Berserker stance: more blows taken, more given. An honest bargain.",
	},
	["cls.warrior.battle.w31.rank.007"] = {
		"lets the guard fall open into berserker stance, inviting blows the way a merchant invites custom.",
		"opens up into berserker stance, guard low, all edge and no wall.",
	},
	["cls.warrior.battle.w31.rank.008"] = {
		"Berserker stance. Yes, it means what it sounds like.",
		"Guard's down on purpose. Don't get excited.",
	},
	["cls.warrior.battle.w31.rank.009"] = {
		"A stance isn't a mood. It's a tool picked from the bag before the job, the way a smith chooses tongs.",
		"Stances are tools, not tempers. Choose the one this job wants.",
	},
	["cls.warrior.battle.w31.rank.010"] = {
		"One, and two, and guard. The yard's count runs under every fight like a drum nobody else hears.",
		"The drill count starts up by itself: one, and two, guard.",
	},
	["cls.warrior.battle.w31.rank.011"] = {
		"sets {g:his|her} feet as if on chalk marks only {g:he|she} can see, the old lines of a training yard.",
		"puts the feet down on invisible marks, exactly a yard's drill apart.",
	},
	["cls.warrior.battle.w31.rank.012"] = {
		"Drill is a loan I made to myself in the yard. This is where it gets paid back.",
		"The yard was the saving. This is the spending.",
	},
	["cls.warrior.battle.w31.rank.013"] = {
		"When the weapon's new, the drill hasn't heard. The hands swing for the old one's weight until the first blow corrects them.",
		"A drill learned on one weight lies about the next. The first swing corrects it.",
	},
	["cls.warrior.battle.w31.rank.014"] = {
		"Elbow! Elbow. Yes. Thank you.",
		"Feet! No, the other... there. Good.",
	},
	["cls.warrior.battle.w31.rank.015"] = {
		"opens with the first cut every trainer teaches, so clean it could be painted on a wall for apprentices.",
		"throws the opener every yard teaches first, plain and exact.",
	},
	["cls.warrior.battle.w31.rank.016"] = {
		"Trainers say this part is decided weeks before, in the yard. Let's see what I decided.",
		"This was settled at practice. Now you and I find out.",
	},
	["cls.warrior.battle.w31.rank.017"] = {
		"Measure. Line. Bind. The trade has a word for every inch of this, and none for the fear.",
		"Distance, angle, contact. The whole opening fits in three trade words.",
	},
	["cls.warrior.battle.w31.rank.018"] = {
		"You've got the reach. I've got the line. Let's see which matters.",
		"Your measure, my line. Settle it.",
	},
	["cls.warrior.battle.w31.rank.019"] = {
		"sees the foe's guard come up the way some yard taught it, and nods, one tradesman to another.",
		"recognizes drilled feet in the foe and gives them a craftsman's respect.",
	},
	["cls.warrior.battle.w31.rank.020"] = {
		"Nice guard. Somebody's yard did right by you.",
		"Good feet. Your trainer earned the fee.",
	},
	["cls.warrior.battle.w31.rank.021"] = {
		"Every trade has its first motion. The baker kneads, the mason taps. Here's mine.",
		"A tanner starts with the knife, a cook with the fire. I start with this step.",
	},
	["cls.warrior.battle.w31.rank.022"] = {
		"Mages get a word, hunters a string. I get to walk up and be rude. Hello.",
		"Other trades start from far off. Mine starts with a handshake. A very hard one.",
	},
	["cls.warrior.battle.w31.rank.023"] = {
		"rolls the shoulders like a joiner about to plane a board, and begins.",
		"goes to the foe the way a thatcher goes up a ladder: no ceremony, a job to do.",
	},
	["cls.warrior.battle.w31.rank.024"] = {
		"Nothing grand about this. It's a trade, and I'll do it like one.",
		"No glory in it. Just the work, done properly.",
	},
	["cls.warrior.battle.w31.rank.025"] = {
		"To work, then.",
		"Tools out. Get on with it.",
		"Sleeves up. To work.",
	},
	["cls.warrior.battle.w31.rank.026"] = {
		"A hum starting up behind me: if that's a mage at work, give the fire somewhere to land.",
		"Whoever's murmuring behind me needs the foe still. Keep it still.",
	},
	["cls.warrior.battle.w31.rank.027"] = {
		"Whoever pulled it, well done. I'll take it from here.",
		"Nice pull. Mine now.",
		"Good pull! Leave the rest of it to me!",
	},
	["cls.warrior.battle.w31.rank.028"] = {
		"meets the pulled foe halfway, so whoever drew it never has to see it up close.",
		"steps across the line of the pull and catches the foe before it reaches the one who called it.",
	},
	["cls.warrior.battle.w31.rank.029"] = {
		"Paces between the foe and the healer: that's the number I watch. Make it bigger.",
		"The healer's distance from the fight is my score. Push it up.",
	},
	["cls.warrior.battle.w31.rank.030"] = {
		"Anyone back there throwing fire, give me two blows first, or it's yours to deal with!",
		"Fire-throwers, wait a beat! Let it get to know me first!",
	},
	["cls.warrior.battle.w31.rank.031"] = {
		"listens for the others getting to work behind {g:him|her}, then steps in front of whatever they're aiming at.",
		"waits for the first sounds of the others at work, then goes in ahead of them.",
	},
	["cls.warrior.battle.w31.rank.032"] = {
		"Everyone to their trade! Menders back, sharp ends with me!",
		"Each to their craft! Mending at the back, hitting at the front!",
	},
	["cls.warrior.battle.w31.rank.033"] = {
		"A group's opening is like a mill: my part is the stone that takes the weight. The rest turn around it.",
		"Everyone has a part in the first second. Mine's the heavy one.",
	},
	["cls.warrior.battle.w31.rank.034"] = {
		"If someone's brought an animal, it'll get there first. Let it. I arrive heavier.",
		"A hunter's animal, if there is one, always wins the race. I win the arrival.",
	},
	["cls.warrior.battle.w31.rank.035"] = {
		"If there's a rogue among us, they're already somewhere clever. Everyone else, with me!",
		"Whoever's hiding to strike from behind: I'll give you a back to aim at!",
	},
	["cls.warrior.battle.w31.rank.036"] = {
		"A string drawn, a murmur, boots shifting behind me. Every trade in a group makes its own first noise. Mine is the loud one.",
		"Each trade has its opening sound. Mine drowns out the others.",
	},
	["cls.warrior.battle.w31.rank.037"] = {
		"Habits are drills nobody meant to teach. The bad ones turn up in the first second as well.",
		"The first second shows everything I practiced, the practiced mistakes included.",
	},
	["cls.warrior.battle.w31.rank.038"] = {
		"goes through the opening with the bored exactness of someone who could teach it in their sleep.",
		"opens with a master's boredom: every motion right, none of them hurried.",
	},
	["cls.warrior.battle.w31.rank.039"] = {
		"By the book. Page one.",
		"Page one of the drill. Here it comes.",
	},
	["cls.warrior.battle.w31.rank.040"] = {
		"I paid good coin for these lessons. You're about to see where it went.",
		"Every coin I gave a trainer is coming your way. All at once.",
	},
	["cls.warrior.battle.w31.rank.041"] = {
		"Plow guard. A farmer's name, and you're the field.",
		"Ox guard, some trainers call this. Ever been butted by an ox?",
	},
	["cls.warrior.battle.w31.rank.042"] = {
		"This bit they teach on the first day. I was listening, luckily for me.",
		"The opener's the first thing they teach. Still the best thing I know.",
	},
	["cls.warrior.battle.w31.rank.043"] = {
		"has guard, feet and grip in place before the foe has finished turning, like a bench laid out before work.",
		"has every part ready at once, the way good tools sit on a bench.",
	},
	["cls.warrior.battle.w31.rank.044"] = {
		"Apprentice or master, everyone in this trade starts with the same step. Only the speed tells them apart.",
		"The opening step belongs to the whole trade. What follows is one's own.",
	},
	["cls.warrior.battle.w31.rank.045"] = {
		"I learned this in a yard. You get to learn it here.",
		"Somebody drilled this into me. Now it's your lesson.",
	},
	["cls.warrior.battle.w31.rank.046"] = {
		"mouths a silent count as the first blows go out, like someone following a recipe.",
		"moves {g:his|her} lips on a soundless count through the opening blows.",
	},
	["cls.warrior.battle.w31.rank.047"] = {
		"Thinking arrives late to the first second. Drill is always on time.",
		"In the first second only the drilled things turn up. Thought comes after, late as ever.",
	},
	["cls.warrior.battle.w31.rank.048"] = {
		"Yard rules said no kicking. This isn't the yard.",
		"In the yard there were rules. Pity for you, there's no yard here.",
	},
	["cls.warrior.battle.w31.rank.049"] = {
		"steps in along the triangle drawn on so many training floors: forward, aside, and in.",
		"takes the drill-floor triangle step and arrives at an angle.",
	},
	["cls.warrior.battle.w31.rank.050"] = {
		"Guard, step, strike. Watch closely; it goes quick.",
		"Three words of the trade, coming at you in order.",
		"Hup! Guard! In!",
	},
	["cls.warrior.battle.w31.rank.051"] = {
		"Trainers teach the feet before they hand over steel. The feet still go first.",
		"Feet before weapon. The yard had it right.",
	},
	["cls.warrior.battle.w31.rank.052"] = {
		"is in battle stance before anyone could say the words, which is rather the point of drilling.",
		"falls into battle stance so promptly it looks rehearsed. It is.",
	},
	["cls.warrior.battle.w31.rank.053"] = {
		"Defensive stance isn't about safety. It's about being worth looking at, so nothing looks elsewhere.",
		"This stance makes me the one it wants. That's what it's for.",
	},
	["cls.warrior.battle.w31.rank.054"] = {
		"One moment, I'm changing how I stand. There, done.",
		"Wait, wrong stance. There. Now it can start.",
	},
	["cls.warrior.battle.w31.rank.055"] = {
		"shifts stance twice on the way in, trying each against the foe like keys in a lock.",
		"changes stance mid-stride, as calmly as changing grip.",
	},
	["cls.warrior.battle.w31.rank.056"] = {
		"Can you tell my trade from how I stand? Good. Saves explaining.",
		"One look at the stance and you know what I do. No need for introductions.",
	},
	["cls.warrior.battle.w31.rank.057"] = {
		"Nothing fancy coming. Strictly yard-issue.",
		"Standard drill, this. You're getting the regulation version.",
	},
	["cls.warrior.battle.w31.rank.058"] = {
		"Somebody taught my trainers, and somebody taught them. This stance is older than anyone who's held it.",
		"A long line of teachers stands inside this one stance.",
	},
	["cls.warrior.battle.w31.rank.059"] = {
		"Smiths and cobblers fix things by hitting them. So do I.",
		"Some trades mend by hammering. Mine's one of them. Hold still.",
	},
	["cls.warrior.battle.w31.rank.060"] = {
		"Feet? Present. Grip? Present. Nerve? Mostly present.",
		"Roll call: feet, hands, temper. All here.",
	},
	["cls.warrior.battle.w31.rank.061"] = {
		"pivots onto the foe's line on the ball of the lead foot, a turn drilled until it needs no thought.",
		"turns square to the foe in one drilled pivot, no wasted shuffle.",
	},
	["cls.warrior.battle.w31.rank.062"] = {
		"Take a good look. This is how the trade stands.",
		"Look at the stance. That's the whole introduction.",
	},
	["cls.warrior.battle.w31.rank.063"] = {
		"From the top, like in the yard. One!",
		"Like the yard, then. First count!",
	},
	["cls.warrior.buff.w31.bellow.001"] = {
		"Gather in! Take some of that with you!",
		"Everyone in earshot, that's yours. Spend it well.",
		"Close up and listen! Good. Now you're all a little meaner.",
	},
	["cls.warrior.buff.w31.bellow.002"] = {
		"bellows, and whoever stands closest flinches first and then, grudgingly, stands taller.",
		"roars into the middle of the group, loud enough that someone covers an ear.",
	},
	["cls.warrior.buff.w31.bellow.003"] = {
		"Yes, you at the back too. It carries.",
		"Even the ones hiding behind me get some. It's a generous shout.",
	},
	["cls.warrior.buff.w31.bellow.004"] = {
		"The shout only reaches those close enough to hear it. A good argument for staying near me.",
		"Range of a shout: about as far as an insult carries. I want them all inside it.",
	},
	["cls.warrior.buff.w31.bellow.005"] = {
		"Shout's on everyone. Don't let it wear off standing around.",
		"Paid for. Let's use it before it runs out.",
	},
	["cls.warrior.buff.w31.bellow.006"] = {
		"shouts, and somebody in the group mutters that they were standing right there.",
		"lets out a roar beside the others and earns a weary look from whoever was closest.",
		"shouts, and someone in the group pointedly steps half a pace further off.",
	},
	["cls.warrior.buff.w31.bellow.007"] = {
		"I can't mend anyone. I can make them hit harder for a couple of minutes. It's what I have to give.",
		"Some give healing, some give fire. I give noise, and the noise makes them stronger. Fair trade.",
		"My one gift to the group, and it comes out as a yell. Suits me.",
	},
	["cls.warrior.buff.w31.bellow.008"] = {
		"On me! Hear that? That's your arms getting stronger!",
		"Listen up! That's the sound of the next fight going our way.",
	},
	["cls.warrior.buff.w31.bellow.009"] = {
		"glances round to count heads, then shouts, making sure every one of them is inside the sound.",
		"waits until the stragglers catch up before bellowing, so nobody misses out.",
	},
	["cls.warrior.buff.w31.bellow.010"] = {
		"They all wince at it. Then, before the next pull, someone always asks if I've shouted yet.",
		"Nobody thanks the shout. Everybody notices when I forget it.",
	},
	["cls.warrior.buff.w31.shout.001"] = {
		"Haaah! ...Arms, that one was for you. Wake up.",
		"Hah! Up, the both of you!",
	},
	["cls.warrior.buff.w31.shout.002"] = {
		"bellows at no one in particular, then waits a moment, as if expecting an answer that does not come.",
		"roars at the empty air and cocks {g:his|her} head, half listening for a reply.",
		"roars once, then stands with {g:his|her} head tilted, like someone who has knocked and is waiting at the door.",
	},
	["cls.warrior.buff.w31.shout.003"] = {
		"Nobody to rally but myself. I rallied. It worked, embarrassingly well.",
		"A rallying cry with no one to rally. It still counts: my arms took it personally.",
		"One listener, and I'm it. Fine audience. Never heckles.",
	},
	["cls.warrior.buff.w31.shout.004"] = {
		"The throat pays for that one. A rasp at the back of it, like gravel in a boot.",
		"Shouted too hard. My voice sounds like someone else's now, someone older and crosser.",
		"That one scraped on the way out. I'll sound like a rusty hinge for a while.",
	},
	["cls.warrior.buff.w31.shout.005"] = {
		"Last of the temper, before it cools. Waste not.",
		"Some anger left over. Better shouted than sulked.",
		"A little fury still rattling around in here. Out you go.",
	},
	["cls.warrior.buff.w31.shout.006"] = {
		"turns away from the finished fight and shouts once more, spending the anger that is left before it can leak away.",
		"lets out one last hard shout over the quiet, as if wringing out whatever anger remains.",
	},
	["cls.warrior.buff.w31.shout.007"] = {
		"I didn't decide to shout. The shout decided, the way a foot finds a stair it has climbed a hundred times.",
		"Habit. The mouth opens and the noise comes out before the thought has its boots on.",
		"Fight over, mouth open, shout out. The order never changes.",
	},
	["cls.warrior.buff.w31.shout.008"] = {
		"Shout first, then go and find something to spend it on.",
		"Done. Now I only need someone who deserves it.",
	},
	["cls.warrior.buff.w31.shout.009"] = {
		"shouts, then clears {g:his|her} throat with some dignity, as though the first noise had been somebody else's.",
		"roars, then works {g:his|her} jaw from side to side, as if checking it is still attached.",
	},
	["cls.warrior.buff.w31.shout.010"] = {
		"Not much, what a shout lends. A finger's width more behind every blow. Fights turn on finger's widths.",
		"It lends a little. A hair more push in the shoulders. A little is what most fights come down to.",
		"Small gift. But I've seen fights decided by less than this.",
	},
	["cls.warrior.buff.w31.shout.011"] = {
		"Up! Up and hard! Let the next one come and hear me!",
		"Hrah! Shoulders, wake! Fists, close!",
		"Rrraaah! Arms ready, legs ready, mouth already done!",
	},
	["cls.warrior.buff.w31.shout.012"] = {
		"plants {g:his|her} feet and lets go a roar that starts low in the chest and leaves through clenched teeth.",
		"drives {g:his|her} head forward and bellows, the cords of {g:his|her} neck standing out like rope.",
		"roars from the gut, fists shaking, the sound dragged up from somewhere well below the throat.",
	},
	["cls.warrior.buff.w31.shout.013"] = {
		"Of everything I carry, the voice is the one piece nobody has ever charged me to repair.",
		"No smith fixes a hoarse throat. Luckily it mends on its own, and for free.",
	},
	["cls.warrior.buff.w31.shout.014"] = {
		"If anyone heard that, it was meant to impress. If not, it was practice.",
		"Anyone listening? No? Then that was a rehearsal.",
		"That face I just made? Nobody saw it. Agreed?",
	},
	["cls.warrior.buff.w31.shout.015"] = {
		"shouts with {g:his|her} fists at {g:his|her} sides and chin tucked, like someone shoving a door open with the voice alone.",
		"bends a little at the knees and shouts upward, the way one heaves a sack onto a cart.",
	},
	["cls.warrior.buff.w31.shout.016"] = {
		"The shout's strength sits in the arms a couple of minutes, then slips off like a borrowed cloak.",
		"A couple of minutes, that's the loan. No interest, no extensions.",
		"It won't last. It never lasts long enough to get attached to it.",
	},
	["cls.warrior.buff.w31.shout.017"] = {
		"Sorry. That wasn't aimed at anyone. Mostly at my arms.",
		"Don't mind me. Just raising my voice at my own shoulders.",
		"That noise? Just me. Carry on.",
	},
	["cls.warrior.buff.w31.shout.018"] = {
		"lets out a war cry far too large for the moment, then busies {g:himself|herself} with a strap as if nothing happened.",
		"bellows, and in the hush after it looks faintly surprised at {g:his|her} own volume.",
	},
	["cls.warrior.buff.w31.shout.019"] = {
		"Shout here, close the distance after. The strength rides with me the whole way across.",
		"I shout before I go in, so the arms arrive already awake.",
	},
	["cls.warrior.buff.w31.shout.020"] = {
		"Let anything within earshot know it: I'm ready, and I'm loud about it.",
		"Whatever's out there, that was your warning.",
		"Fair notice, to anything listening. I'm coming.",
	},
	["cls.warrior.buff.w31.shout.021"] = {
		"Trainers teach the shout early. Nobody teaches when to stop. Ask anyone who has shared a table with a warrior.",
		"The shout is learned at the first lesson. Keeping it out of polite company takes much longer.",
	},
	["cls.warrior.buff.w31.shout.022"] = {
		"finishes the shout and holds still a moment, letting the sound settle into the shoulders like a pack strapped tight.",
		"lets the last of the shout die away and stands a little squarer, as if the noise had left something behind in the bones.",
	},
	["cls.warrior.buff.w31.shout.023"] = {
		"Loud enough? The arms say yes. The throat files a complaint.",
		"Was that loud enough? Felt loud enough. My ears agree.",
		"Too loud? No such thing. Ask my arms.",
	},
	["cls.warrior.buff.w31.shout.024"] = {
		"Sometimes the shout is the first thing I've said aloud in a long while. Strange greeting to give the world.",
		"Long stretches with no one to talk to, and then this. My own voice, at full volume, saying nothing at all.",
	},
	["cls.warrior.buff.w31.shout.025"] = {
		"rubs the front of {g:his|her} throat with two fingers after the shout, the way one rubs a sore knuckle.",
		"swallows a couple of times after the roar, testing whether the voice survived it.",
	},
	["cls.warrior.buff.w31.shout.026"] = {
		"Years of this have worn the voice down to something low and gravelly. It still does the job.",
		"The shout used to crack. Too many fights since for it to crack now; it just grinds.",
	},
	["cls.warrior.buff.w31.shout.027"] = {
		"Louder than whatever comes next. That's most of the plan.",
		"Be louder than the trouble. Trainers' first rule, and the simplest.",
	},
	["cls.warrior.buff.w31.shout.028"] = {
		"shouts, and the quiet that comes back afterward seems to sit a little closer than before.",
		"lets the shout go and listens to it thin out, until nothing is left of it but stronger arms.",
	},
	["cls.warrior.heal.w31.draught.001"] = {
		"It goes down thick and settles low, and for a moment the whole body waits to see what it will do.",
		"A slow, heavy swallow. Then the pause, the strange little pause, before the hurt starts to give.",
	},
	["cls.warrior.heal.w31.draught.002"] = {
		"works the stopper loose with a gloved thumb, which takes longer than it should, and drinks.",
		"fights the little stopper with fingers made clumsy by the glove, wins, and drinks it off.",
		"pulls off one glove with {g:his|her} teeth to get at the stopper, drinks, and tugs the glove back on.",
	},
	["cls.warrior.heal.w31.draught.003"] = {
		"Dying costs more at the anvil than this costs at the counter. I've done the sums, in my way.",
		"The armorer charges for every time I fall. The alchemist charges for every time I don't. The second bill is smaller.",
		"Every fall comes out of the armor's life. Every bottle comes out of the purse. The purse heals faster.",
	},
	["cls.warrior.heal.w31.draught.004"] = {
		"Someone I'll never meet ground the roots and watched the pot. My life just went through their hands.",
		"A stranger's careful work, sealed in glass. I trust it the way I trust a smith I've never seen: by the result.",
	},
	["cls.warrior.heal.w31.draught.005"] = {
		"Tastes like the inside of a helmet. I'd know.",
		"Like licking the lining of a helm after a long march. Fine. Fine.",
		"Whatever's in that, it's met the inside of a helmet before.",
	},
	["cls.warrior.heal.w31.draught.006"] = {
		"Not now. Hold. There: the foe is gathering itself for the big one. Drink while it's busy.",
		"Pick the beat when the foe pulls back to strike hard. That's the beat with room for a swallow.",
		"Wait for the wide strike, the one that takes the foe a moment to gather. That moment is mine.",
	},
	["cls.warrior.heal.w31.draught.007"] = {
		"gives half a step of ground, just enough, and empties the vial before taking the step back.",
		"tips the vial up with the off hand and keeps the weapon hand exactly where it was.",
	},
	["cls.warrior.heal.w31.draught.008"] = {
		"It doesn't win anything. It buys the time to win it, and that's all I ever ask of glass.",
		"A potion never ended a fight. It only moves the end further off, where I can reach it first.",
		"Glass doesn't fight. It just keeps me in the fight long enough to finish it.",
	},
	["cls.warrior.heal.w31.draught.009"] = {
		"Whoever stirred this: thank you. Next time, a little honey.",
		"My compliments to the alchemist. My complaints too.",
		"Thanks to whoever brewed it. Pity they never had to taste it.",
	},
	["cls.warrior.heal.w31.draught.010"] = {
		"holds the little bottle up and squints at its color, as if it might have changed its mind, then drinks.",
		"gives the vial a short shake, watches the red settle, and only then pulls the stopper.",
	},
	["cls.warrior.heal.w31.draught.011"] = {
		"The dead flesh takes it the way dry leather takes oil: slowly, and without a word of thanks.",
		"No warmth, of course. Only a tightening, here and there, as if loose stitches were being drawn snug.",
		"It pools somewhere I no longer have a name for, and the ruined places close up around it.",
	},
	["cls.warrior.heal.w31.draught.012"] = {
		"Warm in the belly first, then down the arms, then out to the fingers, like a house being lit room by room.",
		"The heat finds the worst bruise before it finds anything else. Clever stuff, or lucky.",
	},
	["cls.warrior.heal.w31.draught.013"] = {
		"Cheapest armor I carry, and it fits in a belt pouch.",
		"Glass and red. Cheaper than a new breastplate, and quicker to put on.",
		"The only thing in my kit that mends me instead of the other way around.",
	},
	["cls.warrior.heal.w31.draught.014"] = {
		"I could sit and eat and wait it out. I'm paying the alchemist so I don't have to sit.",
		"Food would do it for nothing, given time. Time is the one thing I'd rather not spend here.",
	},
	["cls.warrior.heal.w31.draught.015"] = {
		"drinks in three careful swallows, the way one drinks something too hot, though it isn't.",
		"takes the potion in small, wary sips, like a soldier handed a cup by a stranger.",
	},
	["cls.warrior.heal.w31.draught.016"] = {
		"That's my one for a while. The body only takes so much of this before it stops listening.",
		"Drunk. And now the clock starts: another too soon and it would do nothing but churn.",
	},
	["cls.warrior.heal.w31.draught.017"] = {
		"Hold that thought. I'm having a drink.",
		"One moment. Manners, please.",
		"Wait your turn. I'm busy.",
	},
	["cls.warrior.heal.w31.draught.018"] = {
		"At the counter it looked like robbery. Halfway through a fight, it looked like a bargain.",
		"I grumbled at the price when I bought it. Funny how the grumble's gone.",
		"Pricey on the shelf, cheap in the moment. Odd how that works.",
	},
	["cls.warrior.heal.w31.draught.019"] = {
		"drinks while the blows keep landing, and each one only feeds the anger burning in {g:him|her}.",
		"swallows through gritted teeth as the foe keeps striking, angrier with every hit {g:he|she} takes.",
	},
	["cls.warrior.heal.w31.draught.020"] = {
		"Each one rides in a twist of rag so it won't crack against the armor. I'm gentler with glass than with anything else I own.",
		"I hear them chime in the pack when I walk. One fewer chime, now.",
	},
	["cls.warrior.heal.w31.draught.021"] = {
		"Blue for the ones who throw fire. Red for the ones who get hit. Guess which I am.",
		"The casters get the blue bottles. My trade gets the red ones, and the bruises to go with them.",
	},
	["cls.warrior.heal.w31.draught.022"] = {
		"There's a fight I'd have lost without one of these. I won't ever know which, and that's the strange part.",
		"Every bottle I've emptied is a fall that didn't happen. I can't count those; nobody can.",
	},
	["cls.warrior.heal.w31.draught.023"] = {
		"drinks, and {g:his|her} whole face folds in on itself for a moment before it remembers to be stern.",
		"empties the vial and shudders once, head to heel, then carries on as if it never happened.",
	},
	["cls.warrior.heal.w31.draught.024"] = {
		"Trainers say drink at half, not at the edge. Trainers aren't the ones getting hit, but they're not wrong.",
		"Drink while you still have the hands for it, the trainers say. My hands agree.",
		"Early is better than late, the drill sergeants say. Late has no second try.",
	},
	["cls.warrior.heal.w31.draught.025"] = {
		"Give me a moment, I'm drinking. Keep them busy.",
		"Potion. A moment, that's all. Keep them off me.",
		"If anyone's healing, save it for the others. I've got a bottle.",
	},
	["cls.warrior.heal.w31.draught.026"] = {
		"Help I carried in myself, corked and waiting. The best kind, when no one else is near.",
		"Often enough the only healer around is the one in my belt pouch. It never argues.",
	},
	["cls.warrior.heal.w31.draught.027"] = {
		"sits on the nearest thing that will hold {g:his|her} weight and drinks slowly, the fight already behind {g:him|her}.",
		"drinks after the fight is done, unhurried, turning the empty vial over in {g:his|her} fingers.",
	},
	["cls.warrior.heal.w31.draught.028"] = {
		"There's a label. It's smudged. I've drunk worse on the word of less.",
		"The seal's unbroken and the color's right. That's as much checking as a fight allows.",
		"The cork smells right. That's about as far as my alchemy goes.",
	},
	["cls.warrior.heal.w31.draught.029"] = {
		"Needed that more than I'd like to say. So I won't.",
		"Don't look at me like that. Everyone drinks one sometimes.",
		"Yes, I drank one. No, that's the end of the subject.",
	},
	["cls.warrior.heal.w31.draught.030"] = {
		"I've drunk enough of these over the years to know the good batches by the first drop. This one's middling.",
		"Years of red bottles. My tongue can grade an alchemist faster than any guild could.",
	},
	["cls.warrior.heal.w31.draught.031"] = {
		"drinks fast and is moving forward again before the taste has had time to catch up.",
		"throws the potion back in one motion and closes the distance before the foe has finished its strike.",
	},
	["cls.warrior.heal.w31.draught.032"] = {
		"The tremor in the off hand stops first. I always notice that before the pain goes.",
		"First the hand stops shaking. Then the knee. The ache is always the last to leave.",
	},
	["cls.warrior.heal.w31.draught.033"] = {
		"To whoever's paying for the next one. Me, probably.",
		"A toast to the alchemist's rent.",
	},
	["cls.warrior.heal.w31.draught.034"] = {
		"Now I can afford one more mistake. Not two.",
		"That buys me room for one bad blow. I'll try not to spend it.",
		"One error's worth of slack, bought and drunk. Better not use it.",
	},
	["cls.warrior.heal.w31.flask.001"] = {
		"breaks the wax at the neck with a thumbnail and drinks, flicking the crumbs of seal from {g:his|her} fingers.",
		"scrapes the wax seal off against the edge of a belt buckle and drinks.",
	},
	["cls.warrior.heal.w31.flask.002"] = {
		"Down it goes, and now the worst part: the moment before it takes, when the next blow could still come first.",
		"Drunk. Now it's a race between the potion and the foe, and I've no say in who wins.",
	},
	["cls.warrior.heal.w31.flask.003"] = {
		"This isn't a retreat. It's a pause with a cork in it.",
		"Not giving ground. Just giving my throat something to do.",
		"Call it a short rest with glass in it.",
	},
	["cls.warrior.heal.w31.flask.004"] = {
		"Repairs first, then potions, then food. In that order, every time I'm near a vendor. This is why.",
		"I never leave a town without a few of them. Moments like this one are the whole reason.",
	},
	["cls.warrior.heal.w31.flask.005"] = {
		"looks for a moment at the empty glass, as if weighing what it was really worth.",
		"stares a moment at the empty vial, a little red still clinging to the bottom, and puts it away without a word.",
	},
	["cls.warrior.heal.w31.flask.006"] = {
		"Brewed for the living, by the living. My body takes it anyway, like a guest who eats what's served.",
		"The apothecaries of Undercity would sneer at this. They aren't the ones with a hole through the ribs.",
	},
	["cls.warrior.heal.w31.flask.007"] = {
		"Doesn't taste of anything. Nothing does. Saves me the complaining.",
		"Pour it in and see what holds. Same as always.",
	},
	["cls.warrior.heal.w31.flask.008"] = {
		"Every cut I'd stopped noticing starts to itch as it closes. Now I know where they all were.",
		"It finds hurts I'd forgotten about. A nick on the wrist, a bruise on the shin. A full inventory.",
		"The small wounds speak up as they close, one by one, like a roll call I didn't know I'd ordered.",
	},
	["cls.warrior.heal.w31.flask.009"] = {
		"reaches for the belt without looking, finds the vial on the first try, and drinks.",
		"has the potion out and open in a single practiced motion, the hand knowing the way on its own.",
	},
	["cls.warrior.heal.w31.flask.010"] = {
		"Like waking up in the middle of the fight with fresh legs and the same foe. I'll take that trade.",
		"It's half a new beginning. The foe still remembers what it did to me; my body has started to forget.",
	},
	["cls.warrior.heal.w31.flask.011"] = {
		"Yes, I'm drinking. No, it won't help you.",
		"Watched me drink, did you? You should have used the time.",
	},
	["cls.warrior.heal.w31.flask.012"] = {
		"The mistake that cost me this is still a mistake. The potion just stops me from paying for it in full.",
		"A misstep, a hole, a bottle. The bottle doesn't erase the misstep; I'll keep that one.",
	},
	["cls.warrior.heal.w31.flask.013"] = {
		"holds {g:his|her} nose with two fingers like a child at medicine and drinks it down.",
		"drinks, then spends a moment working {g:his|her} tongue around {g:his|her} teeth as if trying to get rid of the evidence.",
		"screws up {g:his|her} eyes against the taste before it has even arrived.",
	},
	["cls.warrior.heal.w31.flask.014"] = {
		"Their trade is patience over a pot. Mine is the opposite. Good that the two trades meet somewhere, even only in a bottle.",
		"Some people spend a whole day over a cauldron so that I can spend a moment not dying. A fair division of labor.",
	},
	["cls.warrior.heal.w31.flask.015"] = {
		"Worth every coin. Don't tell the merchant I said so.",
		"Overpriced, and worth it. Both things.",
		"Good coin, well spent. Rare enough to say aloud.",
	},
	["cls.warrior.heal.w31.flask.016"] = {
		"takes the next blow on the armor on purpose, trading it for the second it needs to drink.",
		"turns a shoulder into the foe's strike instead of stepping clear, and drinks behind it.",
	},
	["cls.warrior.heal.w31.flask.017"] = {
		"With the potion working there's nothing to do but stand still and feel the small repairs, one after another.",
		"A still moment, for once. I can feel the mending going on, like someone tidying a room I'm standing in.",
	},
	["cls.warrior.heal.w31.flask.018"] = {
		"Who seals these things? A fight's easier to open than this stopper.",
		"Been through worse than a stopper. Barely.",
	},
	["cls.warrior.heal.w31.flask.019"] = {
		"Half of this went to mending things that would have mended on their own. The other half earned the price twice.",
		"Too early, maybe. Better a potion wasted on a scratch than a scratch that grows while I wait.",
	},
	["cls.warrior.heal.w31.flask.020"] = {
		"taps the vial once against the armor, a small habit of a toast with no one, before drinking.",
		"raises the vial an inch toward nothing in particular, a soldier's courtesy, then drinks it off.",
	},
	["cls.warrior.heal.w31.flask.021"] = {
		"It works slower than it used to. Or the hurts are deeper now. After this many years, hard to say which.",
		"The same red, the same price, and an older body taking it in. The bottle hasn't changed; I have.",
	},
	["cls.warrior.heal.w31.flask.022"] = {
		"That's the hurt seen to. Let's not waste what it cost.",
		"Mended and paid for. Moving on.",
	},
	["cls.warrior.heal.w31.flask.023"] = {
		"Every time, a small doubt with the first swallow: what if this batch is wrong? It never has been. The doubt comes anyway.",
		"I drink and wait to find out whether a stranger was careful. So far they always have been.",
	},
	["cls.warrior.heal.w31.flask.024"] = {
		"presses a palm flat over the worst of the wounds and holds it there, feeling it draw closed beneath the hand.",
		"keeps two fingers on the gash at {g:his|her} side as the potion works, like someone checking a seam.",
	},
	["cls.warrior.heal.w31.flask.025"] = {
		"Drink, brace, hit back.",
		"Swallow, set the feet, carry on.",
	},
	["cls.warrior.heal.w31.flask.026"] = {
		"My stomach has opinions about this. My wounds have louder ones. The wounds win.",
		"The gut complains for a moment. It always does. Then it gets on with things like the rest of me.",
		"My insides take a vote on this every time. The vote is always close.",
	},
	["cls.warrior.heal.w31.flask.027"] = {
		"leans on the weapon while the potion goes down, and then, quite suddenly, doesn't need to.",
		"drinks propped on the weapon, and straightens off it a moment later as if the leaning had been only a habit.",
	},
	["cls.warrior.heal.w31.flask.028"] = {
		"The merchant smiled when I bought a whole row of these. Merchants know who's going to get hurt.",
		"Whoever sells these can read a warrior at a glance: the dents, the walk, the empty belt.",
	},
	["cls.warrior.heal.w31.flask.029"] = {
		"You did your part. Now I do mine.",
		"Good work, little bottle. My turn.",
	},
	["cls.warrior.heal.w31.flask.030"] = {
		"No time to taste it. It'll catch up with my tongue once the fight is over.",
		"I'll find out what it tasted like afterward. Right now it's just wet and in the way.",
	},
	["cls.warrior.heal.w31.flask.031"] = {
		"lets {g:his|her} arms hang loose while the potion works, the weapon resting against a leg, and waits.",
		"stands quite still after drinking, head bowed, giving the mending the quiet it seems to want.",
	},
	["cls.warrior.heal.w31.flask.032"] = {
		"It mends the meat and leaves the anger exactly where it was. Good: I still need that.",
		"The fury doesn't drink. It just waits, hot and patient, for the body to catch up with it.",
	},
	["cls.warrior.heal.w31.flask.033"] = {
		"Three swallows. That's all a life costs, apparently, at the right counter.",
		"Hardly a mouthful, and it closes a gash. I've had meals do less.",
	},
	["cls.warrior.heal.w31.flask.034"] = {
		"A thin wall of glass and a stranger's recipe. Some fights, that's all there is between me and the dirt.",
		"Strange to owe the next hour to something that fits in a fist.",
		"So much of staying alive is small, breakable and corked.",
	},
	["cls.warrior.heal.w31.flask.035"] = {
		"drinks with {g:his|her} eyes shut, as though the potion worked better unwatched.",
		"closes {g:his|her} eyes for the length of the swallow and opens them looking a little less hunted.",
	},
	["cls.warrior.heal.w31.flask.036"] = {
		"Alchemists never see the moment their work matters. Pity. This would make one proud.",
		"If the one who brewed this could see where it ended up, I think they'd raise their prices.",
	},
	["cls.warrior.heal.w31.flask.037"] = {
		"Ugh. Worth it. Probably.",
		"Foul. Effective. Foul.",
	},
	["cls.warrior.heal.w31.flask.038"] = {
		"A pouch of red glass at the hip. If anyone asked what my trade was, that would answer half of it.",
		"Some carry books, some carry herbs. My kind carries potions and the scars that made them necessary.",
	},
	["cls.warrior.heal.w31.flask.039"] = {
		"The taste will still be on my tongue at the next fight. A reminder, whether I like it or not.",
		"It lingers. Long after the wound has closed, the mouth is still arguing with the flavor.",
	},
	["cls.warrior.heal.w31.flask.040"] = {
		"lifts the vial the way one lifts a cup at a feast, gravely, and drains it to the last drop.",
		"drains the vial in one long pull, chin high, with a solemnity the taste does not deserve.",
	},
	["cls.warrior.heal.w31.knot.001"] = {
		"ties off the bandage on the outside of the arm, away from where the grip would grind against it.",
		"sets the knot on the back of the forearm, clear of the grip, and flattens it with a thumb.",
		"turns the arm to tie the knot on its outer face, where no strap or grip will find it.",
	},
	["cls.warrior.heal.w31.knot.002"] = {
		"Knot where nothing rubs it: not under a strap, not where the grip sits. The trainers make it sound petty. It isn't.",
		"Put the knot where it'll be forgotten. A knot you can feel is a knot that will work loose.",
	},
	["cls.warrior.heal.w31.knot.003"] = {
		"makes the knot, studies it, unpicks it, and makes it again flatter, with the frown of someone who cares far too much.",
		"ties, frowns, unties, ties once more, and only then gives a short nod to a knot nobody else will ever see.",
	},
	["cls.warrior.heal.w31.knot.004"] = {
		"Gauntlet off for the knot. The fingers come out stiff and stupid, then all at once remember they're fingers.",
		"Bare hands for the last turn. Numb fingers fumble twice, then find the knot as if they'd never lost it.",
	},
	["cls.warrior.heal.w31.knot.005"] = {
		"tears the end of the strip lengthwise into two tails, winds them opposite ways, and ties the tails to each other.",
		"splits the last hand's length of cloth down the middle and knots the halves together around the limb.",
	},
	["cls.warrior.heal.w31.knot.006"] = {
		"Split the tail, cross it, tie it. No pin, no clasp, nothing to drop and hunt for.",
		"The split-tail tie is the first thing First Aid trainers teach and the last thing anyone forgets. It needs nothing but the cloth itself.",
	},
	["cls.warrior.heal.w31.knot.007"] = {
		"has the first turns of cloth barely on when a blow lands, and the half-tied strip flaps loose from {g:his|her} arm.",
		"is cut short mid-wrap by a hit, and the bandage hangs off {g:him|her}, useless, as {g:he|she} rises to meet it.",
	},
	["cls.warrior.heal.w31.knot.008"] = {
		"Two turns of cloth and a fist in the ribs. Fine. The knot can wait for a quieter foe.",
		"Bandaging with something still trying to hit me was ambitious. Noted. Cloth later.",
	},
	["cls.warrior.heal.w31.knot.009"] = {
		"roars the foe into a cowering, witless heap, then drops to one knee and gets the bandage on before it remembers itself.",
		"bellows until the foe cowers, and spends the stolen seconds on a fast, tight wrap.",
	},
	["cls.warrior.heal.w31.knot.010"] = {
		"Cower a while. I've a bandage to tie.",
		"Stay frightened. This won't take long.",
	},
	["cls.warrior.heal.w31.knot.011"] = {
		"The knot is how I measure the shaking after a fight. First try, and all is calm. Three tries, and I should sit longer.",
		"If the knot takes several tries, the hands are telling me what my face won't.",
	},
	["cls.warrior.heal.w31.knot.012"] = {
		"Is it straight? Don't answer. It holds. That's straight enough.",
		"Crooked, yes. So am I, and I hold too.",
		"Ugly knot. Honest knot.",
	},
	["cls.warrior.heal.w31.knot.013"] = {
		"The knot always ends up right on the bruise. Cloth has a nose for it.",
		"Wherever I tie it, the knot finds the sorest spot and sits there, content.",
		"It lands on the sore place every single time. I've stopped taking it personally.",
	},
	["cls.warrior.heal.w31.knot.014"] = {
		"One hand ties, the other holds the end. When both are hurt, the knee joins in, and the knot gets creative.",
		"Tying a knot with the hurt arm is a lesson in humility. The good hand does the work and the bad one tries to help.",
	},
	["cls.warrior.heal.w31.knot.015"] = {
		"flexes the elbow under the fresh wrap, hunting for the one turn that pinches, and eases it with a finger.",
		"bends and straightens the bandaged joint a few times, then hooks a finger under a turn that bites too deep.",
	},
	["cls.warrior.heal.w31.knot.016"] = {
		"Knots are the one thing I tie with care. Ask my bootlaces.",
		"Best knot I'll tie for a while. My boots are jealous.",
		"Look at that knot. A First Aid trainer would weep. With joy, probably.",
	},
	["cls.warrior.heal.w31.knot.017"] = {
		"There's a small, private satisfaction in a good knot. Nobody will see it under the armor. I'll know it's there.",
		"A good knot is a secret pride. It goes under the armor and nobody ever praises it.",
	},
	["cls.warrior.heal.w31.knot.018"] = {
		"knots the bandage, then notices sticky fingers and wipes them, with some dignity, on the inside of a boot.",
		"finishes the knot and looks for something to wipe {g:his|her} fingers on, settling, after some thought, on a boot.",
	},
	["cls.warrior.heal.w31.knot.019"] = {
		"Dead flesh doesn't swell. I can pull the wrap as tight as I like and nothing below will complain. One mercy of the grave.",
		"No swelling to allow for, no tingling fingers to warn me. On a Forsaken arm the bandage is as tight as I choose to make it.",
	},
	["cls.warrior.heal.w31.knot.020"] = {
		"winds the bandage over an old line of stitches with great care, as if afraid to pull a thread loose.",
		"binds the wound beside a seam of black thread, keeping the cloth clear of the stitches.",
	},
	["cls.warrior.heal.w31.knot.021"] = {
		"It doesn't hurt. It's the principle. What comes undone gets tied.",
		"Pain's got nothing to do with it. Loose things get tied, that's all.",
	},
	["cls.warrior.heal.w31.knot.022"] = {
		"The apothecaries tie their own knots on us, tidy little things. Mine are field knots. The flesh can't tell the difference, and neither can I.",
		"Linen over stitches over cold flesh: three layers of mending, and only the top one is mine.",
	},
	["cls.warrior.heal.w31.knot.023"] = {
		"Tauren hands were made for a haft, not a knot. The First Aid trainers in Thunder Bluff say there's no such thing as hands made wrong, and are very patient about it.",
		"A knot is small work for tauren fingers. Small work done slowly is still done.",
	},
	["cls.warrior.heal.w31.knot.024"] = {
		"A bandage is a machine with one moving part, the knot. Treat it like one: even tension, no slack, test before use.",
		"Wrap, tension, lock. Every good gnomish device works the same way, and this one heals.",
	},
	["cls.warrior.heal.w31.knot.025"] = {
		"Wool, say the dwarven menders, never linen: wool keeps a cut warm, and warm mends. Ironforge has never quite trusted linen.",
		"Dwarves bandage in wool and swear by it. The menders in Ironforge say linen is for people who don't plan to get hurt twice.",
	},
	["cls.warrior.heal.w31.knot.026"] = {
		"finishes the knot without seeming to think about it, the fingers doing the work while the eyes are elsewhere.",
		"ties off without a glance down, hands working on their own, the way hands do once a gesture has been drilled enough.",
	},
	["cls.warrior.heal.w31.knot.027"] = {
		"sits on until the bandage has given all it has, then a moment longer, as if out of courtesy to the cloth.",
		"waits out the wrap to the very end and lingers a little past it before rising.",
	},
	["cls.warrior.heal.w31.knot.028"] = {
		"Some cuts a bandage closes. Some it only hides until the next healer. I know which this is, and I tie it the same.",
		"Linen can close a cut. It can't argue with a deep one. I tie it neatly regardless, out of respect.",
	},
	["cls.warrior.heal.w31.knot.029"] = {
		"Tied. Good. Up.",
		"Knot's in. On my feet.",
		"That'll stay put. Moving.",
	},
	["cls.warrior.heal.w31.knot.030"] = {
		"gives the finished knot a sharp tug, then another, as though it owed money.",
		"yanks on the knot twice, suspicious, the way one tests a stranger's handshake.",
		"tests the knot with a tug sharp enough to make {g:him|her} wince, and nods as if the wince were the proof.",
	},
	["cls.warrior.heal.w31.knot.031"] = {
		"Pulling the knot tight is the moment I decide the fight is truly over. Before it, I'm still listening for footsteps.",
		"I don't believe a fight has ended until the knot is tied. Then my shoulders believe it too.",
	},
	["cls.warrior.heal.w31.knot.032"] = {
		"There. Neatest thing about me, and it's holding the rest together.",
		"Tidy knot. The only tidy thing about me right now.",
	},
	["cls.warrior.heal.w31.knot.033"] = {
		"works the knot with practiced, blunt fingers, nothing elegant in it, everything sure.",
		"ties off with short, square movements, a craftsman's hands on a small job.",
	},
	["cls.warrior.heal.w31.knot.034"] = {
		"Strange trade, mine: half of it is learning to open others, the other half learning to close myself.",
		"I've been taught to make wounds and taught to bind them. The second lesson was shorter, and more useful.",
	},
	["cls.warrior.heal.w31.knot.035"] = {
		"unknots an old, stiff bandage, drops it, and ties a fresh one in its place without any fuss.",
		"cuts away a soiled wrap, lets it fall, and binds the place anew in clean cloth.",
	},
	["cls.warrior.heal.w31.knot.036"] = {
		"A loose end flapping from a bandage is how I'll be remembered, I suspect. Tuck it in. Have some pride.",
		"Tuck the tail. A warrior trailing linen like a kite string inspires nobody.",
	},
	["cls.warrior.heal.w31.knot.037"] = {
		"holds the bandage's end down with a chin, an elbow and considerable willpower while the other hand ties.",
		"pins the loose end with an elbow, ties one-handed, and lets out a small noise of triumph, only slightly undignified.",
	},
	["cls.warrior.heal.w31.knot.038"] = {
		"Right over left, then left over right. The trainers drill it until it sounds like a marching cadence, and it holds like one.",
		"Cross one way, then the other, or the knot slips. Trainers have a hundred rules; this is the one I never break.",
	},
	["cls.warrior.heal.w31.linen.001"] = {
		"The First Aid trainer never asked about my fights. Only watched my hands, and said: tighter, and lower.",
		"First Aid trainers don't care who you've beaten. They care whether the wrap starts below the cut.",
	},
	["cls.warrior.heal.w31.linen.002"] = {
		"settles with {g:his|her} back to something solid before the first turn of cloth goes on, and keeps an eye on the open side.",
		"picks a spot with a wall behind it, sits, and only then unrolls the bandage.",
		"chooses where to sit as carefully as where to stand in a fight, then starts on the wrap.",
	},
	["cls.warrior.heal.w31.linen.003"] = {
		"Sit. Stay. Good warrior.",
		"Down. Stay down. Nobody gets a treat for fidgeting.",
		"Nobody stand up. That especially means me.",
	},
	["cls.warrior.heal.w31.linen.004"] = {
		"For a few seconds the weapon lies untouched beside me and my hands have softer work. It feels like borrowing someone else's life.",
		"The hands that held the grip are winding cloth now. Same hands. They seem almost relieved.",
	},
	["cls.warrior.heal.w31.linen.005"] = {
		"Wool itches, linen slips. Somewhere there's a perfect bandage cloth, and someone's wearing it to a ball.",
		"Linen slides, wool scratches. I've given up on comfort and settled for closed.",
		"Linen for the small cuts, wool for the bad ones, and for the scratching of wool, nothing helps at all.",
	},
	["cls.warrior.heal.w31.linen.006"] = {
		"The mending comes in small pieces while the cloth does its work. Stand up early and the last pieces are lost.",
		"A bandage pays out slowly, a little each second. Get up before it's finished and the rest stays in the cloth.",
		"Rush the end and I lose the end. A bandage only gives its last part to whoever waits for it.",
	},
	["cls.warrior.heal.w31.linen.007"] = {
		"kneels on one knee to wrap a shin, the other knee raised to rest the roll on.",
		"drops to one knee, props the roll of cloth on the other, and binds the lower leg in quick, flat turns.",
	},
	["cls.warrior.heal.w31.linen.008"] = {
		"The wound decides how I sit. An arm lets me kneel. A thigh puts me on the ground like a child at a fair.",
		"Where the cut is decides the posture. Forearm: dignified. Calf: down in the dirt with my boots out in front.",
	},
	["cls.warrior.heal.w31.linen.009"] = {
		"Ask me in a few seconds. Right now I'm furniture.",
		"Don't talk to me. I'm a bandage with a warrior attached.",
		"Give me a moment. I'm being sensible, and it takes concentration.",
	},
	["cls.warrior.heal.w31.linen.010"] = {
		"First Aid has no war stories in it. Its trainers talk about where the big vessels run and how deep is too deep. Nothing a fighter learns is more useful.",
		"Nobody tells heroic tales about First Aid. The lessons are about pressure, clean cloth, and the places where a cut turns serious.",
	},
	["cls.warrior.heal.w31.linen.011"] = {
		"looks almost peaceful for the length of a bandage: seated, head bent, hands busy with plain cloth.",
		"goes quiet while the wrap works, bent over it like someone mending a sleeve by a fire.",
	},
	["cls.warrior.heal.w31.linen.012"] = {
		"Clean the edges, then the cloth. The trainer's order. My hands keep it even when the cut is shouting for the cloth first.",
		"Wipe it, look at it, then cover it. Covering first means never knowing what's under there.",
		"Dirt first, cloth after. Bind dirt in and it stays in, the trainers say, and comes back with friends.",
	},
	["cls.warrior.heal.w31.linen.013"] = {
		"Give me a few seconds of cover. I'm tying up.",
		"Watch my side a moment. Wrapping.",
		"Nobody pull anything. I'm on the cloth.",
	},
	["cls.warrior.heal.w31.linen.014"] = {
		"The healer has better things to spend on than a cut I can wrap myself. Linen's cheap. Their attention isn't.",
		"A healer's time goes to the wounds that need it. This one needs cloth and a short sit, and I can manage both.",
	},
	["cls.warrior.heal.w31.linen.015"] = {
		"turns half away from the others to wrap the cut, as if mending in company were faintly improper.",
		"sits a little apart from the group to bandage, and waves off anyone who drifts closer.",
	},
	["cls.warrior.heal.w31.linen.016"] = {
		"Silk lies flatter than wool and doesn't bunch at the elbow. Strange, the things I've come to have opinions about.",
		"A silk bandage bends with the joint instead of fighting it. I never thought I'd care. I care.",
	},
	["cls.warrior.heal.w31.linen.017"] = {
		"A tailor would wince to see silk cut into strips for this. The tailor isn't the one with the hole in the arm.",
		"Silk on a cut. Somewhere a cloth merchant feels a chill and doesn't know why.",
	},
	["cls.warrior.heal.w31.linen.018"] = {
		"Silk. Fancy. The cut's moving up in the world.",
		"Look at that: silk. Best-dressed wound I've had.",
	},
	["cls.warrior.heal.w31.linen.019"] = {
		"lays a pad of mageweave over the cut, folded twice, and winds the rest over it with an economy that only comes of long habit.",
		"folds a square of mageweave, presses it in place with a thumb, and binds it down without wasting a turn.",
	},
	["cls.warrior.heal.w31.linen.020"] = {
		"Mageweave folds smaller than wool and holds a knot better. That's all the magic I ask of it.",
		"There's nothing arcane about a mageweave bandage, whatever the name says. It's just cloth that keeps its shape.",
	},
	["cls.warrior.heal.w31.linen.021"] = {
		"My bandages have climbed the ranks of cloth alongside me, from linen up to this. The cuts, sadly, have kept pace.",
		"Over the years the cloth in my pack got finer. The wounds it covers got worse at exactly the same rate.",
	},
	["cls.warrior.heal.w31.linen.022"] = {
		"Runecloth, cut into strips. Every tailor I know would have me hanged.",
		"Runecloth on a scratch. Don't tell the tailors.",
	},
	["cls.warrior.heal.w31.linen.023"] = {
		"Runecloth: thick and soft as nothing else I own. Strange luxury, to put the finest cloth I've touched on the ugliest part of me.",
		"The best cloth I carry goes on wounds, not on my back. A warrior's idea of finery.",
	},
	["cls.warrior.heal.w31.linen.024"] = {
		"binds the wound in runecloth, the heavy weave going on in a few broad turns where linen would have needed a dozen.",
		"winds thick runecloth over the hurt in three wide turns and tucks the end under without a knot.",
	},
	["cls.warrior.heal.w31.linen.025"] = {
		"Sitting down in the open to wrap a cut looks weak from a distance. Up close it's just good bookkeeping.",
		"From afar it looks like I've given up. I've only sat down to balance the books.",
	},
	["cls.warrior.heal.w31.linen.026"] = {
		"These seconds of sitting still are the closest my day comes to quiet. A wound bought them. I take them anyway.",
		"Strange that the quietest moments I get come wrapped around a cut.",
	},
	["cls.warrior.heal.w31.linen.027"] = {
		"measures the bandage along {g:his|her} thigh, folds back what it won't need, and begins at the far side of the cut.",
		"unrolls a length of cloth, judges it against the wound by eye, and tears it off a hand's width too long, the way the trainers advise.",
	},
	["cls.warrior.heal.w31.linen.028"] = {
		"What a bandage gives back is a slow trickle. The wish to be up and moving is a flood. Only one of them is on my side.",
		"Every part of me wants to stand. The cloth wants a handful of seconds. The cloth wins, because it's right.",
		"The knees want up. The cloth wants a little longer. I side with the cloth, grudgingly.",
	},
	["cls.warrior.heal.w31.linen.029"] = {
		"sits on the ground with a bandage half wound, glaring at nothing in particular, as if daring the world to interrupt.",
		"glowers over the half-finished wrap at everything in sight, a clear warning to the whole world not to start anything.",
	},
	["cls.warrior.heal.w31.linen.030"] = {
		"A tailor made the cloth, I made the bandage, the bandage makes me fit to stand. A short chain of trades, every link honest.",
		"Someone wove this, I cut and folded it, and now it holds me together. I like how few hands are involved.",
	},
	["cls.warrior.heal.w31.linen.031"] = {
		"One wrap, a short sit, then on.",
		"Cloth on, seconds counted, up. That's the drill.",
	},
	["cls.warrior.heal.w31.linen.032"] = {
		"A bandage is an admission written in cloth: I was hit hard enough to stop for. I don't mind admitting it to cloth.",
		"Nobody sees the wrap but me. It's the one place I'm allowed to say: that one hurt.",
	},
	["cls.warrior.heal.w31.linen.033"] = {
		"loosens a buckle to work the bandage under the armor, then has to wrestle the buckle shut over the extra cloth.",
		"slides the wrap beneath a strap of armor, and the strap, refastened, needs one hole further out than before.",
	},
	["cls.warrior.heal.w31.linen.034"] = {
		"Bandage under the armor, never over it. Over it, it's a sash, and nobody ever healed from a sash.",
		"Cloth goes against the skin, armor over it. The other way round only looks brave.",
	},
	["cls.warrior.heal.w31.linen.035"] = {
		"My fingers are quicker with the cloth than they used to be. They learned while the rest of me was busy with the weapon.",
		"Somewhere along the way the hands got good at this without telling me.",
	},
	["cls.warrior.heal.w31.linen.036"] = {
		"Nobody's going to write a ballad about this part. Good. I'd hate the rhymes for 'bandage.'",
		"Heroes in songs never sit down to wrap a cut. Heroes in songs must have very short careers.",
	},
	["cls.warrior.heal.w31.linen.037"] = {
		"tears linen from the roll with a short, ripping sound that seems loud in the quiet.",
		"rips a strip free of the roll, and for a moment the sound of tearing cloth is the loudest thing there is.",
	},
	["cls.warrior.heal.w31.linen.038"] = {
		"The cloth presses, the ache answers, then the ache gets quieter with each turn. An argument I always win, slowly.",
		"Each turn of linen talks the hurt down a little further. It never shouts back as loud.",
	},
	["cls.warrior.heal.w31.linen.039"] = {
		"Linen. Cheap, ugly, and never once let me down.",
		"Good old linen. Nobody's favorite, everybody's lifesaver.",
		"Plain cloth, plain knot, plain luck. I'll take all three.",
	},
	["cls.warrior.heal.w31.linen.040"] = {
		"Wool comes after linen, in First Aid as in tailoring: thicker turns, fewer of them, and a longer sit for a bigger mend.",
		"The trainers move you from linen to wool once your hands stop wasting cloth. Wool forgives less and gives more.",
	},
	["cls.warrior.lowhp.w31.brink.001"] = {
		"Ribs on the left: complaining. Right arm: answering. Legs: present. Carry on.",
		"Quick tally. Arms work, legs work, the rest can file its grievances later.",
		"Inventory. Two arms that answer, two legs that hold. That's a fighting body.",
	},
	["cls.warrior.lowhp.w31.brink.002"] = {
		"Something just tore. Not the armor. Hm.",
		"That was a rib. I'll miss it later.",
		"I heard that one crack. So did you, I expect.",
	},
	["cls.warrior.lowhp.w31.brink.003"] = {
		"tests the weight on the hurt leg, finds that it holds, and plants the foot there.",
		"shifts {g:his|her} stance off the injured side without giving up a single step.",
	},
	["cls.warrior.lowhp.w31.brink.004"] = {
		"The red flask sits on the belt, right where the hand knows to find it. Soon.",
		"A healing potion would be welcome about now. First I need a gap long enough to drink it.",
		"The potion is there. What isn't there yet is a moment to reach for it.",
	},
	["cls.warrior.lowhp.w31.brink.005"] = {
		"A bandage wants stillness, and this one won't give me any. Afterward, then.",
		"Clean linen in the pack. No use at all until something stops hitting me.",
	},
	["cls.warrior.lowhp.w31.brink.006"] = {
		"takes the blow on a shoulder guard that bends, buckles, and does not give.",
		"turns so the next hit lands on armor rather than on what the armor has left to keep.",
		"lets a dented pauldron catch the strike it was made for, one more time.",
	},
	["cls.warrior.lowhp.w31.brink.007"] = {
		"Arm's numb. Arm's still mine. Good enough.",
		"Can't feel the left hand. It's holding on anyway, bless it.",
	},
	["cls.warrior.lowhp.w31.brink.008"] = {
		"No blood to lose, only stitches to pull. Count them afterward.",
		"The dead don't faint. I go down only if the joints fail, and the joints are holding.",
	},
	["cls.warrior.lowhp.w31.brink.009"] = {
		"loses a strip of dead skin to the blow and does not so much as glance at it.",
		"feels a seam in {g:his|her} own flesh split, and keeps fighting through the gap.",
		"leaves a scrap of {g:himself|herself} on the foe's weapon and steps in anyway.",
	},
	["cls.warrior.lowhp.w31.brink.010"] = {
		"Something came loose. I'll pick it up afterward.",
		"Hit me there again and the whole arm comes off. Don't get ideas.",
	},
	["cls.warrior.lowhp.w31.brink.011"] = {
		"Toes inside the boots. I can feel them. Then I can still stand on them.",
		"The feet are still mine. Everything above them is open to negotiation.",
		"Heels down, weight forward. The feet know their work even if the rest forgets.",
	},
	["cls.warrior.lowhp.w31.brink.012"] = {
		"flexes the fingers of the off hand one by one, as if counting them back in.",
		"works a stiff shoulder in a small circle between blows; it moves, grudgingly.",
	},
	["cls.warrior.lowhp.w31.brink.013"] = {
		"Pain reports in from three places at once. Heard. Wait your turn.",
		"Everything's sending word at the same moment. Noted, all of it. Now hush.",
		"Hip, wrist, the side. Three messengers, one message. I've read it.",
	},
	["cls.warrior.lowhp.w31.brink.014"] = {
		"Ow. That one had my name on it. Misspelled, luckily.",
		"Ow. Yes. Ow. Carry on, then.",
		"Oof. I'll be finding that one for a week.",
	},
	["cls.warrior.lowhp.w31.brink.015"] = {
		"squints past a battered eye and keeps the foe on the good side.",
		"turns {g:his|her} head a little, so the eye that still works does the watching.",
	},
	["cls.warrior.lowhp.w31.brink.016"] = {
		"A buckle went somewhere. The strap is hanging. The piece is still on. That will do.",
		"The padding's crushed flat on the hurt side. It still sits between me and the next one.",
		"One strap left on that piece. One is enough to keep it where it matters.",
	},
	["cls.warrior.lowhp.w31.brink.017"] = {
		"My legs want a word. Later, legs.",
		"Legs, I hear you. Not now.",
	},
	["cls.warrior.lowhp.w31.brink.018"] = {
		"Drinking mid-fight means a hand off the weapon. Pick the moment, or the moment picks you.",
		"The flask is there if it comes to that. It hasn't. Nearly has.",
		"A potion costs a second I don't have. When the foe steps back, that's the second.",
	},
	["cls.warrior.lowhp.w31.brink.019"] = {
		"hears the chest plate ring flat and ugly under the blow, and stays inside it.",
		"feels a rivet give under the strike; the rest of the plate closes ranks around the gap.",
		"keeps fighting in plate gone crooked on one side, the steel doing its last honest work.",
	},
	["cls.warrior.lowhp.w31.brink.020"] = {
		"Bit my tongue. Of everything, that's what stings.",
		"Bit my own tongue. The rest hurts less, somehow.",
	},
	["cls.warrior.lowhp.w31.brink.021"] = {
		"Lying down would be easier. Easier isn't on offer.",
		"The ground is right there, and it's patient. So am I, standing up.",
		"Down there is rest. Up here is the fight. I'm needed up here.",
	},
	["cls.warrior.lowhp.w31.brink.022"] = {
		"feels a tooth loosen and clamps {g:his|her} jaw shut on it.",
		"works {g:his|her} jaw once, as if to check it still opens, and closes it hard.",
	},
	["cls.warrior.lowhp.w31.brink.023"] = {
		"The left side is going stiff. Fight from the right, then. Small adjustments.",
		"Half of me is slowing. The other half will have to be quick enough for two.",
		"Lean on the good side. Every body has one, even this one, even now.",
	},
	["cls.warrior.lowhp.w31.brink.024"] = {
		"Hurt, yes. Finished, no. Those are different words.",
		"Wounded isn't the same as done. Learn the difference.",
	},
	["cls.warrior.lowhp.w31.brink.025"] = {
		"blinks away a red film and finds the foe exactly where {g:he|she} left it.",
		"lets the blood run off {g:his|her} chin and does not lift a hand to it.",
	},
	["cls.warrior.lowhp.w31.brink.026"] = {
		"I'll be one large bruise afterward. Afterward is the important word.",
		"Tomorrow's stiffness is already booked. I intend to be there for it.",
	},
	["cls.warrior.lowhp.w31.brink.027"] = {
		"Mind the armor. I'm still paying for the last repair.",
		"Careful! That piece cost more than you're worth.",
		"Do you know what a smith charges for that dent?",
	},
	["cls.warrior.lowhp.w31.brink.028"] = {
		"locks the injured arm against {g:his|her} side and fights one-handed, without fuss.",
		"tucks the bad arm in close and carries the whole weapon on the good one.",
	},
	["cls.warrior.lowhp.w31.brink.029"] = {
		"The edges are going soft. Not my eyes; my thinking. Keep it simple, then.",
		"Thoughts are coming slow and heavy. Fine. Fighting needs very few of them.",
		"My head's full of wool. Good thing the hands never needed it.",
	},
	["cls.warrior.lowhp.w31.brink.030"] = {
		"I can still lift it. That's the only question that matters.",
		"Heavy. Lifting it anyway.",
	},
	["cls.warrior.lowhp.w31.brink.031"] = {
		"moves more slowly now, but every movement lands where {g:he|she} meant it.",
		"spends less effort on each step, and wastes none of it.",
	},
	["cls.warrior.lowhp.w31.brink.032"] = {
		"This body stopped hurting the ordinary way long ago. Now it only tells me what has broken.",
		"Pain is a living thing's complaint. Mine is a list. A short one, so far.",
	},
	["cls.warrior.lowhp.w31.brink.033"] = {
		"The grip's gone slick and loose. Reset it. Thumb over, palm flat, close.",
		"Hand's sliding on the haft. Choke up an inch and stop it.",
	},
	["cls.warrior.lowhp.w31.brink.034"] = {
		"You've opened me up a little. Don't expect a thank you.",
		"Fine work. Terrible manners.",
	},
	["cls.warrior.lowhp.w31.brink.035"] = {
		"fights on with a vambrace split down the middle, the halves still clinging by a strap.",
		"lets a loosened gauntlet fall away and closes a bare hand on the grip.",
	},
	["cls.warrior.lowhp.w31.brink.036"] = {
		"Step back to drink and it steps in. The potion waits on its feet, not mine.",
		"Not the flask yet. The flask is for when there's nothing else. There's still something else.",
	},
	["cls.warrior.lowhp.w31.brink.037"] = {
		"Standing's my job. I'm doing it.",
		"I stay up. That's the whole plan, and I like it.",
	},
	["cls.warrior.lowhp.w31.brink.038"] = {
		"sways, corrects, sways less, and settles back into guard.",
		"drifts a half step to one side, notices, and drifts back.",
	},
	["cls.warrior.lowhp.w31.brink.039"] = {
		"Every part of me has its own opinion about stopping. None of them get a vote.",
		"Knees, back, shoulders: a whole council of complaint. The council is adjourned.",
	},
	["cls.warrior.lowhp.w31.brink.040"] = {
		"I'm leaking a bit. Ignore it. I am.",
		"That'll want stitching. Remind me if I forget.",
	},
	["cls.warrior.lowhp.w31.brink.041"] = {
		"moves as old wounds teach: nothing wide, nothing wasted, nothing pretty.",
		"fights with the economy of a body that has been hurt this badly many times before.",
	},
	["cls.warrior.lowhp.w31.brink.042"] = {
		"Old wounds waking up to see what the new ones are up to. Back to sleep.",
		"Every scar I own picked this moment to ache. Years of them. Noisy lot.",
	},
	["cls.warrior.lowhp.w31.brink.043"] = {
		"Still answering, this body. Ask it something harder.",
		"Everything I need still moves. The rest is decoration.",
	},
	["cls.warrior.lowhp.w31.brink.044"] = {
		"wraps a second hand on the grip; one no longer holds it straight.",
		"brings the off hand up to steady the weapon's weight, and the point stops wavering.",
	},
	["cls.warrior.lowhp.w31.brink.045"] = {
		"The armor took the worst of that. Thank the smith, later, properly.",
		"That would have gone through skin. It met steel instead. Good steel.",
	},
	["cls.warrior.lowhp.w31.brink.046"] = {
		"I've been stitched by better than you. Literally.",
		"My healers have names for this kind of mess. Rude ones.",
	},
	["cls.warrior.lowhp.w31.brink.047"] = {
		"drops lower, a smaller and harder thing to finish.",
		"sinks into a crouch with the weapon held across, a wall that has decided to keep standing.",
	},
	["cls.warrior.lowhp.w31.brink.048"] = {
		"This is close. Close is a place I can fight from.",
		"So this is how near it gets. Near isn't arrived.",
	},
	["cls.warrior.lowhp.w31.brink.049"] = {
		"feels the heat leave {g:his|her} hands and grips harder to make up for it.",
		"goes pale under the grime, and the guard does not drop by a finger's width.",
	},
	["cls.warrior.lowhp.w31.brink.050"] = {
		"Three cracked, one bent, rest working. Good enough.",
		"Arm fine, leg fine, side terrible. Two out of three.",
		"Rough count: more working than not. On with it.",
	},
	["cls.warrior.lowhp.w31.brink.051"] = {
		"Give me one clear moment and I'll show you what a potion's for.",
		"Back off a step, would you? I'd like a drink.",
		"I've a flask with your defeat in it. I just need a moment.",
	},
	["cls.warrior.lowhp.w31.brink.052"] = {
		"Hold together, armor. A while longer.",
		"Buckles, hold. Earn your keep.",
		"Whoever riveted this, I owe you a drink.",
	},
	["cls.warrior.lowhp.w31.brink.053"] = {
		"No. I'm staying up.",
		"Sorry. Falling doesn't suit me just now.",
		"I'll sit down after. Not before.",
	},
	["cls.warrior.lowhp.w31.brink.054"] = {
		"Go on, cut. There's nothing in here that bleeds.",
		"I've been dead longer than you've been trying. Keep at it.",
		"The stitches are going. The spite isn't.",
	},
	["cls.warrior.lowhp.w31.brink.055"] = {
		"Legs still work. Bad news for you.",
		"Both hands still close. You should worry about that.",
		"I can still lift this and drop it on you. So I will.",
	},
	["cls.warrior.lowhp.w31.brink.056"] = {
		"Losing blood. Losing patience faster.",
		"Plenty more blood where that came from. Mostly.",
		"I'm bleeding on your feet. Sorry. No, I'm not.",
	},
	["cls.warrior.lowhp.w31.brink.057"] = {
		"Nobody's got time to bandage anything. Fight first.",
		"I'll wrap this properly later. First, you.",
		"Linen later. You now.",
	},
	["cls.warrior.lowhp.w31.brink.058"] = {
		"My joints have seen too many fights to quit on this one.",
		"Old bones, old armor, old temper. All three still hold.",
		"Every ache I own is older than you. They don't scare.",
	},
	["cls.warrior.lowhp.w31.edge.001"] = {
		"There it is, the fear. Cold in the stomach, as expected. Fine. It can watch.",
		"Fear's arrived. I know its face by now; it doesn't get a chair.",
		"Afraid. Good to name it. Named things are smaller.",
	},
	["cls.warrior.lowhp.w31.edge.002"] = {
		"One voice says back off, find room. The other says stay in reach. Both of them want me alive.",
		"Run, says one part. Stay, says the other. Neither one is lying.",
		"Two voices: go, stay. Both on my side.",
	},
	["cls.warrior.lowhp.w31.edge.003"] = {
		"Honor costs nothing to carry. Good, since I can't carry much else just now.",
		"Of all I've got left, honor weighs the least. I'll keep it.",
		"Honor's light. I can still lift it.",
	},
	["cls.warrior.lowhp.w31.edge.004"] = {
		"No tricks from me, even now. You'll get a straight fight to the end.",
		"I could fight dirty. I won't. It's about the last clean thing I own.",
	},
	["cls.warrior.lowhp.w31.edge.005"] = {
		"holds the foe's gaze at arm's length, as if the staring were part of the fight.",
		"keeps {g:his|her} eyes on the foe's eyes, close enough now to see nothing else.",
	},
	["cls.warrior.lowhp.w31.edge.006"] = {
		"This close, its eyes are just an animal's eyes. Hungry, not cruel. Somehow that's worse.",
		"Up close it's only a hungry thing. No malice in it. Hard to hate, easy to fear.",
		"Animal eyes, close up. Nothing in them but want.",
	},
	["cls.warrior.lowhp.w31.edge.007"] = {
		"You've got nothing behind the eyes. I've got everything to lose. Guess who fights harder.",
		"Nothing behind those eyes. Plenty behind mine.",
		"You've nothing to lose. That's your weakness, corpse.",
	},
	["cls.warrior.lowhp.w31.edge.008"] = {
		"This close, I can see the other one's afraid too. That evens things.",
		"There's fright in that face as well. Two scared people with weapons. Mine has to be the steadier one.",
	},
	["cls.warrior.lowhp.w31.edge.009"] = {
		"Fear makes the eyes quick. Let it keep them quick and nothing more.",
		"Fright sharpens the sight. I'll take the sight and hand the rest back.",
		"Let the fear look for openings, not for exits.",
	},
	["cls.warrior.lowhp.w31.edge.010"] = {
		"sets {g:his|her} jaw so hard it clicks, and keeps the feet moving in small, careful steps.",
		"shows no fear on the face. The hands give a little of it away, and then steady.",
	},
	["cls.warrior.lowhp.w31.edge.011"] = {
		"Part of me's looking for the exit. The rest of me is busy with you.",
		"I've half a mind to leave. The other half is the one holding the weapon.",
		"Leaving is tempting. You're nearer.",
	},
	["cls.warrior.lowhp.w31.edge.012"] = {
		"Backing off isn't shameful. Backing off blind is. Look first, then choose.",
		"If I go, I go on purpose. If I stay, the same. Panic doesn't get a vote.",
	},
	["cls.warrior.lowhp.w31.edge.013"] = {
		"glances once toward open ground, then back at the foe, and the moment of choosing passes without a word.",
		"weighs the open ground behind with one look, and the foe in front with another.",
		"looks toward open ground once, then back at the foe.",
	},
	["cls.warrior.lowhp.w31.edge.014"] = {
		"Watched or not, fight as if every eye were on me. That's all honor ever was.",
		"Whether anyone sees how this goes or not, do it properly. That's what properly is for.",
	},
	["cls.warrior.lowhp.w31.edge.015"] = {
		"You fight well. I'll say it now, in case there's no after.",
		"Good work, that. Credit where it's due, even when it's my hide paying.",
	},
	["cls.warrior.lowhp.w31.edge.016"] = {
		"Near enough to see where its guard is thin. That's the only face that matters.",
		"This close, the foe isn't a shape anymore. It's a set of openings. Find one.",
		"Up close, a foe is only gaps. Find the widest.",
	},
	["cls.warrior.lowhp.w31.edge.017"] = {
		"You're stronger. Fine. Strong is not the same as finished with me.",
		"Bigger arms than mine. Doesn't mean you're the one who walks off.",
		"Strength isn't the whole fight. Ask me after.",
	},
	["cls.warrior.lowhp.w31.edge.018"] = {
		"Outmatched. Plain fact. Outmatched fighters live by being clever and quick, so be both.",
		"It's stronger than me and it knows it. Knowing makes it careless. Wait for careless.",
		"Weaker, so smarter. Those are the terms.",
	},
	["cls.warrior.lowhp.w31.edge.019"] = {
		"watches the stronger foe's shoulders, not its weapon, and moves an instant before each blow.",
		"reads the bigger foe's every swing in its shoulders, the way a sailor reads the sky.",
		"reads each of the stronger foe's blows in its shoulders.",
	},
	["cls.warrior.lowhp.w31.edge.020"] = {
		"Of course it's the big one. It's always the big one when I'm tired.",
		"Whoever sent this one at me owes me an apology.",
		"Why is it never the small ones?",
	},
	["cls.warrior.lowhp.w31.edge.021"] = {
		"No common foe, this. My hands knew it before my head did. Listen to the hands.",
		"Something this strong rarely makes mistakes. It only has to make one. I only have to see it.",
		"Rare foe, this. It errs once. Be there for it.",
	},
	["cls.warrior.lowhp.w31.edge.022"] = {
		"steps in close against the foe's terrible strength, where its blows have less room to build.",
		"takes a blow from the great foe on the guard, feels it all the way to the teeth, and does not let go of the weapon.",
		"crowds the great foe, too close for its full swing.",
	},
	["cls.warrior.lowhp.w31.edge.023"] = {
		"Stronger than me, sure. Smarter? Let's find out.",
		"You hit harder. I'll have to hit better.",
	},
	["cls.warrior.lowhp.w31.edge.024"] = {
		"It outclasses me and part of me wants to bolt. That part isn't wrong. It just doesn't give the orders.",
		"The part of me that wants to bolt has a point. It doesn't hold the weapon, though.",
		"Bolting's an option. Not the one holding the weapon.",
	},
	["cls.warrior.lowhp.w31.edge.025"] = {
		"fights the stronger foe like someone patching a leak: patiently, one small fix and then the next.",
		"gives the stronger foe nothing big to hit: small moves, smaller openings.",
	},
	["cls.warrior.lowhp.w31.edge.026"] = {
		"Outweighed, outreached, outmatched. And yet the match is still open.",
		"You've got every advantage but one: I don't know when to stop.",
		"Every edge is yours. Except the stubborn one.",
	},
	["cls.warrior.lowhp.w31.edge.027"] = {
		"It wants me afraid. It feeds on that sort of thing, they say. Then starve, demon.",
		"It's grinning at my fear. Let it grin; it won't get a crumb more.",
	},
	["cls.warrior.lowhp.w31.edge.028"] = {
		"All these years and the fear still comes to every bad fight. Never once useful, never once absent.",
		"Years in, fear still turns up at bad fights. I've stopped minding. Mostly.",
	},
	["cls.warrior.lowhp.w31.edge.029"] = {
		"Seen this corner before. Got out of it, too. Remember how.",
		"Familiar spot, this. Last time the way out was not panicking. Do that.",
	},
	["cls.warrior.lowhp.w31.edge.030"] = {
		"I'm scared, and I'm swinging. Turns out you can do both.",
		"Frightened and fighting. Same as everyone who ever got through one of these.",
		"Afraid, yes. Swinging, also yes.",
	},
	["cls.warrior.lowhp.w31.edge.031"] = {
		"Don't think about after. After is a room I can't get into yet.",
		"Plans can wait outside the door. Only this fight gets in.",
	},
	["cls.warrior.lowhp.w31.edge.032"] = {
		"mutters something low and steady to {g:himself|herself}, the way one talks to a nervous animal.",
		"talks to {g:himself|herself} in short, flat words, coaxing the panic down.",
	},
	["cls.warrior.lowhp.w31.edge.033"] = {
		"Stay. Not because it's brave. Because turning away from this thing is slower than fighting it.",
		"Running only works if I'm faster. Right now I'm not. The choice makes itself.",
		"Turning my back is slower than this. Stay.",
	},
	["cls.warrior.lowhp.w31.edge.034"] = {
		"No shame in living. If there's a way out, the way out is a kind of winning too.",
		"Getting away whole counts. Ask anyone who didn't.",
	},
	["cls.warrior.lowhp.w31.edge.035"] = {
		"Nobody ever said honor meant winning. Lucky, just now.",
		"Honor was never about how this ends. It's about how I'm doing it. Badly, but straight.",
	},
	["cls.warrior.lowhp.w31.edge.036"] = {
		"keeps fighting clean even now, no low blows, no dirt in the eyes, as if someone were keeping score.",
		"fights on squarely, without the cheap tricks a cornered fighter might reach for.",
		"fights clean, even here.",
	},
	["cls.warrior.lowhp.w31.edge.037"] = {
		"You're uglier from here. That's not an insult, just a report.",
		"Up close you're no prettier. I'd hoped.",
		"Closer isn't kinder to you, is it?",
	},
	["cls.warrior.lowhp.w31.edge.038"] = {
		"It's tired too. I can see it in how it sets itself. Tired things make mistakes.",
		"Look at it. It's hurting as well. The fight goes to whoever forgets that last.",
	},
	["cls.warrior.lowhp.w31.edge.039"] = {
		"Not running. Thinking about it. Not running.",
		"I could go. I could. I'm not.",
		"Feet say go. Hands say no.",
	},
	["cls.warrior.lowhp.w31.edge.040"] = {
		"is close enough now to hear every sound the foe makes, and answers each with one of {g:his|her} own.",
		"fights so close to the foe that there's room for nothing but cramped, dirty work.",
		"trades sound for sound with the foe, close enough to touch.",
	},
	["cls.warrior.lowhp.w31.edge.041"] = {
		"Don't hate it. Hate makes the swing wide. Just answer it.",
		"Anger's fine. Hate's too heavy to swing. Leave it on the ground.",
	},
	["cls.warrior.lowhp.w31.edge.042"] = {
		"Strange. I'm less afraid of falling than of falling for something stupid. Careful, then, not brave.",
		"What scares me isn't the fall. It's the dumb mistake before it. Watch for that.",
		"Fear the dumb mistake, not the fall.",
	},
	["cls.warrior.lowhp.w31.edge.043"] = {
		"I get a say in how this ends. A small one, but loud.",
		"This isn't over until I've had my word.",
		"Last word's mine. I'm still composing it.",
	},
	["cls.warrior.lowhp.w31.edge.044"] = {
		"looks the foe up and down once, coolly, as if taking its measure for the first time.",
		"takes the foe's measure again, slower now, the way one tests a bridge before trusting it.",
		"measures the foe again, coolly, from close.",
	},
	["cls.warrior.lowhp.w31.edge.045"] = {
		"If this is the last fight, I'd like it to have been a decent one. So far it is.",
		"Should it end here, let it end on a good fight. This one's good.",
	},
	["cls.warrior.lowhp.w31.edge.046"] = {
		"Think. A hurt body can't win this, so the head will have to.",
		"Muscle's running out. Wits haven't. Use what's left.",
	},
	["cls.warrior.lowhp.w31.edge.047"] = {
		"flinches once at a feint, catches the flinch, and turns it into a step to the side.",
		"gives a small start at the foe's feint, then makes the start look deliberate.",
	},
	["cls.warrior.lowhp.w31.edge.048"] = {
		"searches the foe's face at close quarters, as if it might hold some answer.",
		"meets the foe eye to eye, so close that the fight is almost a conversation.",
	},
	["cls.warrior.lowhp.w31.ember.001"] = {
		"Every blow it lands on me goes straight into the next one I give back.",
		"It's been paying me all fight long, one wound at a time. Time to spend it.",
		"Hurt me again. Each time you do, the answer gets heavier.",
	},
	["cls.warrior.lowhp.w31.ember.002"] = {
		"comes out of the blow faster than {g:he|she} went in, hurt turned to speed.",
		"answers the wound with a shove that has the whole fight's anger packed behind it.",
	},
	["cls.warrior.lowhp.w31.ember.003"] = {
		"Thank you. I was running cold.",
		"Oh, now you've done it. Now I'm properly angry.",
		"Keep cutting. You're only feeding it.",
	},
	["cls.warrior.lowhp.w31.ember.004"] = {
		"The anger is the only part of me getting stronger. Lean on it.",
		"Everything else is running down. The fury is running up. Follow the one going up.",
	},
	["cls.warrior.lowhp.w31.ember.005"] = {
		"makes a sound half pain and half something far worse for the foe.",
		"bares {g:his|her} teeth at the wound as if it were a second enemy, and the lesser one.",
	},
	["cls.warrior.lowhp.w31.ember.006"] = {
		"Every hit you land, I get louder. Think about that.",
		"Hit me. Please. It helps.",
	},
	["cls.warrior.lowhp.w31.ember.007"] = {
		"Coals raked up white. Don't let them sit. Use the heat before it goes.",
		"It's hottest now, with the least of me left to carry it. Pour it out quick.",
	},
	["cls.warrior.lowhp.w31.ember.008"] = {
		"strikes harder now than at the start, as though the wounds had come with interest.",
		"hits back with a weight the fight did not have a moment ago.",
	},
	["cls.warrior.lowhp.w31.ember.009"] = {
		"You've woken the fury. Too bad for you.",
		"Too late to stop now. You've wound me all the way up.",
	},
	["cls.warrior.lowhp.w31.ember.010"] = {
		"Rage this high wants to go wide. Keep it narrow. One target, one line.",
		"So much anger it shakes the hands. Aim it, or it aims itself.",
		"Hot head, cold hands. The heat goes into the blow, not into the footwork.",
	},
	["cls.warrior.lowhp.w31.ember.011"] = {
		"shakes off the blow like a dog shaking off water.",
		"takes the hit, sways, and comes up with something new and dangerous in {g:his|her} face.",
	},
	["cls.warrior.lowhp.w31.ember.012"] = {
		"Lovely. Now I've got plenty to work with.",
		"Generous of you. I'll pay it all back.",
		"Keep the change. I'm returning the rest.",
	},
	["cls.warrior.lowhp.w31.ember.013"] = {
		"Strange trade, this. The worse it goes, the better armed I am.",
		"No other trade works like this one: losing is what pays for the comeback.",
	},
	["cls.warrior.lowhp.w31.ember.014"] = {
		"lets out a short bark of a laugh at the wound and swings into the answer.",
		"laughs once, an ugly sound, and drives straight back in.",
	},
	["cls.warrior.lowhp.w31.ember.015"] = {
		"Not falling. Not discussing it.",
		"I'm not going down. That isn't up for a vote.",
	},
	["cls.warrior.lowhp.w31.ember.016"] = {
		"Pain says stop. Anger says no, louder, and it's holding the weapon.",
		"The hurt and the fury are arguing. Let the fury win the argument and the hurt win later.",
	},
	["cls.warrior.lowhp.w31.ember.017"] = {
		"fights with a terrible brightness now, like a fire just before the last log falls in.",
		"burns hottest at the very edge, every movement sharp with it.",
	},
	["cls.warrior.lowhp.w31.ember.018"] = {
		"Ah. Now it's a fight.",
		"There it is. Now I'm paying attention.",
	},
	["cls.warrior.lowhp.w31.ember.019"] = {
		"No grand words. Next blow, guard up, feet under me. Then the one after.",
		"Nothing clever left. Just the blow, the guard, the feet. Do those well.",
	},
	["cls.warrior.lowhp.w31.ember.020"] = {
		"refuses the ground without a word, simply staying where {g:he|she} is.",
		"does not fall, and makes no speech about it either.",
	},
	["cls.warrior.lowhp.w31.ember.021"] = {
		"You should've finished it. Now you've got me angry.",
		"Half a job. You'll regret the other half.",
	},
	["cls.warrior.lowhp.w31.ember.022"] = {
		"Years of this, always the same: lowest point, highest fury. I trust the swap.",
		"I know this feeling from many fights. The body empties and the anger fills the space.",
	},
	["cls.warrior.lowhp.w31.ember.023"] = {
		"meets the next blow in a red mood that fills the whole stance.",
		"goes from guarded to savage in one step, the anger finally outweighing the pain.",
	},
	["cls.warrior.lowhp.w31.ember.024"] = {
		"{target}, you've made a mess of me. Let me return the favor.",
		"That's twice you've hurt me. Count them; I am.",
	},
	["cls.warrior.lowhp.w31.ember.025"] = {
		"{target} thinks I'm nearly done. Good. Let it think so.",
		"It thinks the hard part is over. It isn't, and it's about to find out.",
	},
	["cls.warrior.lowhp.w31.ember.026"] = {
		"sets {g:his|her} jaw, says nothing at all, and goes on doing the work.",
		"goes very quiet, and very steady, which is somehow worse.",
	},
	["cls.warrior.lowhp.w31.ember.027"] = {
		"Down's not happening. Up's tiring. Up it is.",
		"I'll fall when I decide to. I haven't.",
	},
	["cls.warrior.lowhp.w31.ember.028"] = {
		"A quiet voice says lie down. Not a coward's voice, a tired one. Not listening.",
		"There's a soft voice under the noise asking me to rest. I'll answer it when this is over.",
	},
	["cls.warrior.lowhp.w31.ember.029"] = {
		"meets the beast's next lunge with a roar as wild as its own.",
		"snarls back at the animal, and for an instant the two of them sound alike.",
	},
	["cls.warrior.lowhp.w31.ember.030"] = {
		"You fight dirty. Good. So do I, when I'm this cross.",
		"Smile while you can. You've made me furious.",
	},
	["cls.warrior.lowhp.w31.ember.031"] = {
		"You can't anger a thing like this. Fine. I'm angry enough for two.",
		"It feels nothing. I feel everything. That's my edge, not its.",
	},
	["cls.warrior.lowhp.w31.ember.032"] = {
		"You're dead and I'm only nearly. I like my odds.",
		"Bones against fury. I know which I'd bet on.",
	},
	["cls.warrior.lowhp.w31.ember.033"] = {
		"grins with split lips and comes in close, where the foe least wants {g:him|her}.",
		"closes the distance instead of opening it, wounded and grinning about it.",
	},
	["cls.warrior.lowhp.w31.ember.034"] = {
		"Strongest right now, of course. My body has awful timing.",
		"Funny. I'm at my angriest exactly when I'm least able to stand. Fine, then. Angry it is.",
	},
	["cls.warrior.lowhp.w31.ember.035"] = {
		"Big, aren't you. Doesn't change anything. I'm staying.",
		"You hit like a wall falling. I'm still here to complain about it.",
	},
	["cls.warrior.lowhp.w31.ember.036"] = {
		"gives ground to the stronger foe by exactly nothing, the anger filling every gap the strength cannot.",
		"faces the bigger enemy with fury where the strength ran out.",
	},
	["cls.warrior.lowhp.w31.ember.037"] = {
		"That's it. Now I'm warm.",
		"You've lit the fire now. Can you feel it from there?",
		"Every cut you give me, I'm keeping. You'll get them all back.",
	},
	["cls.warrior.lowhp.w31.ember.038"] = {
		"Ngh. Good. That one woke me up.",
		"Ha! Keep doing that. I'm almost grateful.",
		"That's the one. That's the one that makes me dangerous.",
	},
	["cls.warrior.lowhp.w31.ember.039"] = {
		"I'd like to lodge a complaint. With your face.",
		"Someone write this down: I'm annoyed.",
		"If I'd known, I'd have worn the other armor. I don't own other armor.",
	},
	["cls.warrior.lowhp.w31.marrow.001"] = {
		"If I fall over, somebody write down that I was winning.",
		"Should I go down, the official story is I tripped.",
		"Witnesses, if any: I was ahead.",
	},
	["cls.warrior.lowhp.w31.marrow.002"] = {
		"This is the part where I'm supposed to look heroic. Give me a moment.",
		"Heroic stand, coming right up. Bit wobbly, but coming.",
	},
	["cls.warrior.lowhp.w31.marrow.003"] = {
		"Funny. The less of me there is, the clearer everything gets. Shame it never happens when I'm whole.",
		"Never think this clearly when I'm healthy. There's a lesson there I don't like.",
	},
	["cls.warrior.lowhp.w31.marrow.004"] = {
		"I had plans for later. Small ones. Don't ruin them.",
		"Look, I've got a meal waiting somewhere. Let's not drag this out.",
	},
	["cls.warrior.lowhp.w31.marrow.005"] = {
		"Worst case, I never have to hear a trainer's opinion of this fight. Silver linings.",
		"If nothing else, nobody will ever ask me to explain this footwork.",
	},
	["cls.warrior.lowhp.w31.marrow.006"] = {
		"grins at nothing in particular, the way people grin at a joke told at a funeral, and keeps working.",
		"wears a crooked, unamused smile, the face of someone hearing a bad joke at the worst moment.",
		"smiles crookedly at the whole mess.",
	},
	["cls.warrior.lowhp.w31.marrow.007"] = {
		"Trainers drill it into everyone: when you're losing, shorten everything. Shorter swings, shorter steps.",
		"Every trainer says the same: tired arms swing wide. Keep them close. Keep them small.",
		"Losing? Shorten everything. Trainers' first rule.",
	},
	["cls.warrior.lowhp.w31.marrow.008"] = {
		"Trainers say pain shouts and lies in the same voice. Hear it. Don't believe it.",
		"Pain is loud, the trainers say, and loud is not the same as right.",
	},
	["cls.warrior.lowhp.w31.marrow.009"] = {
		"Feet under shoulders. Feet under shoulders. Any trainer would be shouting it.",
		"Guard up, chin down. Every trainer's first words, and the last to go.",
		"Chin down. Guard up. Feet wide. Like the yard.",
	},
	["cls.warrior.lowhp.w31.marrow.010"] = {
		"drops into the plain, low guard every trainer teaches on the first day, as if the basics were a place to hide.",
		"falls back on the simplest footwork there is, the kind taught to anyone who ever picked up a weapon.",
		"goes back to the basics, as plain as a first lesson.",
	},
	["cls.warrior.lowhp.w31.marrow.011"] = {
		"Trainers say the ones who last are the ones who got scared often and lived through it. Half done.",
		"Scared often, survived often: the trick, say trainers. Halfway.",
	},
	["cls.warrior.lowhp.w31.marrow.012"] = {
		"Trainers say a hurt fighter wants to end it quickly and ends up ending it badly. Patience, then.",
		"Hurt fighters rush, the yard teaches. Rushing is how the hurt gets worse. Slow down.",
		"Hurry hurts more. Every trainer knows it. Slow.",
	},
	["cls.warrior.lowhp.w31.marrow.013"] = {
		"counts the foe's rhythm half aloud, one-two, one-two, like a pupil in a training yard.",
		"moves to a beat only {g:he|she} can hear, the plain count of the training yard.",
		"keeps time under the noise: one-two, one-two.",
	},
	["cls.warrior.lowhp.w31.marrow.014"] = {
		"Tell whoever finds me I had a plan. I didn't. Tell them anyway.",
		"I had a plan. It's gone a bit sideways.",
	},
	["cls.warrior.lowhp.w31.marrow.015"] = {
		"At this rate I'll need a new face. This one's had a hard time of it.",
		"Note to self: this was a bad idea. File under 'obviously.'",
	},
	["cls.warrior.lowhp.w31.marrow.016"] = {
		"Hold still while I think of something clever.",
		"One moment. I'm sure I had a better idea than this.",
		"Give me a moment. I'm being brilliant.",
	},
	["cls.warrior.lowhp.w31.marrow.017"] = {
		"snorts, as if the whole mess were a bad joke told at a tavern table.",
		"shakes {g:his|her} head at the sheer cheek of the situation and gets back to work.",
	},
	["cls.warrior.lowhp.w31.marrow.018"] = {
		"Fine. Now I'm interested.",
		"You wanted me serious? Here's serious.",
	},
	["cls.warrior.lowhp.w31.marrow.019"] = {
		"Easy. Easy. Nobody panic, least of all me.",
		"Calm. Calm, I said. That was for me.",
		"No panicking. The armed one especially.",
	},
	["cls.warrior.lowhp.w31.marrow.020"] = {
		"Whoever's healing: now would be lovely!",
		"If anyone can mend, I'm the one coming apart!",
	},
	["cls.warrior.lowhp.w31.marrow.021"] = {
		"I'm low! If it turns on you, run first and blame me later!",
		"Mind yourselves, I won't hold it much longer!",
	},
	["cls.warrior.lowhp.w31.marrow.022"] = {
		"Finish it now, all of you! Everything you've got, on it!",
		"Hit it hard, everyone, while it's busy with me!",
	},
	["cls.warrior.lowhp.w31.marrow.023"] = {
		"If I drop, the ones behind me get the full weight of it. That's the reason to stay up. Not pride.",
		"Fall here and it goes straight for whoever's behind me. So: don't fall.",
	},
	["cls.warrior.lowhp.w31.marrow.024"] = {
		"Don't look at me, look at it! I'm fine. Mostly.",
		"Eyes on the foe, not on me! I'll keep.",
		"Stop worrying about me and hit it!",
	},
	["cls.warrior.lowhp.w31.marrow.025"] = {
		"Not going to lie to you lot: this is bad. Help would be nice.",
		"Honest report: I'm close to done. Anyone with a hand free?",
	},
	["cls.warrior.lowhp.w31.marrow.026"] = {
		"barks a warning over {g:his|her} shoulder without taking {g:his|her} eyes off the foe.",
		"calls out to the others in a voice gone rough: short words, none wasted.",
	},
	["cls.warrior.lowhp.w31.marrow.027"] = {
		"Pride says don't call for help. Pride is an idiot. Call.",
		"Asking for help isn't weakness. Going down quietly to avoid asking: that's stupidity.",
	},
	["cls.warrior.lowhp.w31.marrow.028"] = {
		"When I say go, you go! Don't argue with me, not now!",
		"On my word, pull back! Everyone, on my word!",
	},
	["cls.warrior.lowhp.w31.marrow.029"] = {
		"If you're healing, heal from back there! Don't come close!",
		"Anyone mending me, keep your distance! It swings wide!",
	},
	["cls.warrior.lowhp.w31.marrow.030"] = {
		"Can't let them hear it in my voice. The others fight better when the front sounds calm.",
		"Keep the voice level. They take their nerve from the one in front.",
	},
	["cls.warrior.lowhp.w31.marrow.031"] = {
		"Somebody's getting a strongly worded talk after this. Possibly me.",
		"We'll discuss this pull later. Loudly.",
	},
	["cls.warrior.lowhp.w31.marrow.032"] = {
		"shifts to keep the foe turned away from the others, though it means taking another blow.",
		"steps across the foe's path so its attention stays on {g:him|her} and not on the rest.",
		"draws the foe's eye and keeps it off the rest.",
	},
	["cls.warrior.lowhp.w31.marrow.033"] = {
		"Someone else take a turn being hit! I've had plenty!",
		"Happy to share this one! Anybody?",
	},
	["cls.warrior.lowhp.w31.marrow.034"] = {
		"Trust them. They see things from back there I can't see from in here.",
		"Whatever they're doing behind me, let them do it. My job is to be on my feet when it lands.",
	},
	["cls.warrior.lowhp.w31.marrow.035"] = {
		"Big trouble, little health! Plan, anyone?",
		"Ideas? Now's the time for ideas!",
	},
	["cls.warrior.lowhp.w31.marrow.036"] = {
		"Don't wait on me, finish yours and come lend a hand!",
		"Clear your own and then mine! I'm running short!",
	},
	["cls.warrior.lowhp.w31.marrow.037"] = {
		"spares one glance for the rest of the fight, counts who's up, and turns back to {g:his|her} own.",
		"checks the others with a quick look, as if their footing mattered more than {g:his|her} own.",
		"looks to the others for an instant, then back.",
	},
	["cls.warrior.lowhp.w31.marrow.038"] = {
		"You're the reason people are told to bring friends.",
		"I've heard about things like you. The stories were polite.",
	},
	["cls.warrior.lowhp.w31.marrow.039"] = {
		"This is the kind of foe trainers warn about. The warning didn't say what to do once you're in it.",
		"Trainers warn about foes like this. They go quiet on what to do once you've met one.",
		"Trainers warned about this sort. Shame they stopped there.",
	},
	["cls.warrior.lowhp.w31.marrow.040"] = {
		"keeps moving around the great foe in a tight circle, never once where it expects.",
		"circles the formidable foe, refusing it a still target.",
	},
	["cls.warrior.lowhp.w31.marrow.041"] = {
		"Dangerous sort, are you? Noted. I'm not done.",
		"Fine, you're the hard one. Understood.",
	},
	["cls.warrior.lowhp.w31.marrow.042"] = {
		"You nearly had me, {target}. Nearly's a big word.",
		"Almost. And almost is a long way from done.",
	},
	["cls.warrior.lowhp.w31.marrow.043"] = {
		"{target}. I'll remember the name, whichever way this goes.",
		"Learn its name and its habits. Whatever happens next, I'll want both.",
	},
	["cls.warrior.lowhp.w31.marrow.044"] = {
		"Is this how {target} wins? Not with me watching.",
		"That's how you win? Not while I'm looking.",
	},
	["cls.warrior.lowhp.w31.marrow.045"] = {
		"mouths a dry remark at no one, and the remark seems to help.",
		"says something wry under the noise, too low for anyone to hear, and squares up.",
	},
	["cls.warrior.quest_complete.w31.bounty.001"] = {
		"Three on the table and one's a robe? Then it was always two. No offense.",
		"Anything stitched for a mage I'll leave to someone who can use it, if that's all the same.",
		"Don't mind me skipping the embroidered one. It wouldn't suit the armor.",
	},
	["cls.warrior.quest_complete.w31.bounty.002"] = {
		"When a ring's on offer, I take the ring. It won't dent, won't need mending, and the smith never sees a coin of it.",
		"Given the choice, a ring every time. Rings never break, and that's a small win over the anvil.",
		"Rings ask nothing of a smith. That alone makes them the best reward going.",
	},
	["cls.warrior.quest_complete.w31.bounty.003"] = {
		"Sometimes the only reward offered was made for a mage. Then it's worth exactly what a merchant pays for it, and no more.",
		"When the only reward hums with magic I'll never use, I take it anyway. Some merchant will love it at half price.",
	},
	["cls.warrior.quest_complete.w31.bounty.004"] = {
		"Generous of you. Don't take it wrong if I sell whatever's meant for a wizard.",
		"I'm grateful. If any of this was made for a mage, it'll find one by way of a shop.",
	},
	["cls.warrior.quest_complete.w31.bounty.005"] = {
		"looks over whatever is offered the way a smith looks over new steel: weight first, shine never.",
		"studies the reward with narrowed eyes, judging it by what it would stop and nothing else.",
		"turns the reward over once, testing it with a thumb for the only quality that matters: would it hold.",
	},
	["cls.warrior.quest_complete.w31.bounty.006"] = {
		"Trainers say a warrior wants the slow, heavy weapon over the quick pretty one. Every reward I pick, I hear them say it.",
		"Between a slow weapon and a quick one, I take the slow. Trainers swear a big, heavy stroke feeds the fury better, and they've been right before.",
	},
	["cls.warrior.quest_complete.w31.bounty.007"] = {
		"Leather or mail? Mail, every time. Heavier, louder, and made for me.",
		"Keep the leather for someone who expects not to be hit. I expect the opposite.",
		"Mail if there's mail. Leather's for folk who plan on dodging.",
	},
	["cls.warrior.quest_complete.w31.bounty.008"] = {
		"If there's a heavier choice back there, I'll take that one. I'm not here for comfort.",
		"Whatever's heaviest. The light stuff never seems to last me.",
	},
	["cls.warrior.quest_complete.w31.bounty.009"] = {
		"balances the offered weapon across two fingers, finds where it wants to tip, and nods at what that says.",
		"gives a rewarded weapon a short, slow turn in the air to feel where its weight sits, then nods at the answer.",
	},
	["cls.warrior.quest_complete.w31.bounty.010"] = {
		"Whenever there's a choice, the shiny one tempts me for a moment. Then I take the one with thicker straps.",
		"Shine is for the parade ground. Among rewards I look at the straps, the stitching and the weight, in that order.",
	},
	["cls.warrior.quest_complete.w31.bounty.011"] = {
		"Sometimes the prize is worse than what I already wear. Then it's just coin in a strange shape.",
		"Not every reward is an improvement. Half of them are only merchandise on its way to a counter.",
		"If it's worse than what I'm wearing, it's still worth something. A vendor's counter sees no difference between pride and copper.",
	},
	["cls.warrior.quest_complete.w31.bounty.012"] = {
		"Generous. Whatever of it I can wear, I'll wear right away; whatever I can't, I'll put to good use.",
		"Thanks. Anything here that fits goes on before I leave. Saves carrying it.",
	},
	["cls.warrior.quest_complete.w31.bounty.013"] = {
		"However it's cut, a reward always seems to fit. Somewhere there's a buckle-maker who deserves a statue.",
		"I never ask how gear handed over like this fits every frame it meets. Good straps, I suppose, and no questions.",
	},
	["cls.warrior.quest_complete.w31.bounty.014"] = {
		"pulls on a newly given piece of armor at once, flexing and rolling the shoulder beneath it to learn how it moves.",
		"straps on part of the reward there and then, testing each buckle with a short tug before trusting it.",
	},
	["cls.warrior.quest_complete.w31.bounty.015"] = {
		"When the new piece goes on, the old one goes to a merchant who'll never know what it stopped.",
		"Swapping out worn gear always feels a little ungrateful. That old piece took blows meant for me, and now it's only stock.",
	},
	["cls.warrior.quest_complete.w31.bounty.016"] = {
		"If I get to pick, give me the piece that stops a blow. Pretty can come later.",
		"A choice? Whatever takes a hit best. Honestly, that's my only measure.",
	},
	["cls.warrior.quest_complete.w31.bounty.017"] = {
		"Anything that promises to make me wiser, I sell. Anything that promises to keep me upright, I wear.",
		"Strength and a sturdier body, those I'll wear. A promise of insight I'll sell to someone who needs it more.",
	},
	["cls.warrior.quest_complete.w31.bounty.018"] = {
		"A weapon I never trained with is half a reward. The other half is a weapon master's fee and a lot of clumsy strokes.",
		"If the prize is a kind of weapon my hands don't know, it isn't a prize yet. It's homework.",
	},
	["cls.warrior.quest_complete.w31.bounty.019"] = {
		"Thank you kindly. Whatever I can't wear, I'll turn into something I can eat.",
		"Much obliged. What doesn't fit the arm will fit the stomach, once a merchant's done with it.",
	},
	["cls.warrior.quest_complete.w31.bounty.020"] = {
		"Anything that dangles goes under the collar. Foes love a handle.",
		"Pendants go inside the gorget. I won't be pulled off balance by my own reward.",
	},
	["cls.warrior.quest_complete.w31.bounty.021"] = {
		"works a rewarded ring down over a scarred knuckle and pulls the gauntlet back on over it, out of sight.",
		"slides a ring onto a callused finger, frowns at how it looks there, and hides it under the glove.",
	},
	["cls.warrior.quest_complete.w31.bounty.022"] = {
		"A cloak's the worst armor and the best blanket. I'll never turn one down.",
		"Cloaks stop almost nothing in a fight and almost everything on hard ground by a small fire.",
	},
	["cls.warrior.quest_complete.w31.bounty.023"] = {
		"Coin or gear, I've no preference. Steel's easier to carry than gratitude, though.",
		"I'll take whatever you're offering. Something that holds an edge would be nice, but I make no demands.",
	},
	["cls.warrior.quest_complete.w31.bounty.024"] = {
		"I choose rewards for the worst fight I can imagine, not the last one I had. The last one's already paid for.",
		"The trick with a choice of rewards: pick for the fight that hasn't happened. That's the one that'll test it.",
	},
	["cls.warrior.quest_complete.w31.bounty.025"] = {
		"Some of these rewards have a faint sheen on them, as if a mage had leaned close and whispered. I don't trust it, but I'll wear it.",
		"Gear handed out like this often has a little something worked into it. I don't ask what. I just notice I hit harder.",
	},
	["cls.warrior.quest_complete.w31.bounty.026"] = {
		"lingers a moment too long over the reward not chosen, then turns away from it with visible effort.",
		"gives the other offered rewards one last, regretful look before letting them go back where they came from.",
	},
	["cls.warrior.quest_complete.w31.bounty.027"] = {
		"Most of what I take, I'll wear through or replace. Gear is the next few fights, rented.",
		"Little of what I'm handed as a reward stays long. The trade wears through gear faster than any smith can sell it.",
	},
	["cls.warrior.quest_complete.w31.bounty.028"] = {
		"Something for the head would have been nice, but I'm not one to complain. Much.",
		"Kind of you. I'd hoped for a helm, but my skull's thick enough to wait.",
	},
	["cls.warrior.quest_complete.w31.bounty.029"] = {
		"notices an old repair on a rewarded piece, someone else's careful stitching, and runs a thumb over it before putting it on.",
		"finds another hand's patchwork inside the reward's lining and studies it a moment, as if reading a short letter.",
	},
	["cls.warrior.quest_complete.w31.bounty.030"] = {
		"Since I learned to fight with a weapon in each hand, a one-handed reward is never a spare. It's a partner.",
		"A light weapon among the rewards used to be a curiosity. Now the second hand wants arming too.",
	},
	["cls.warrior.quest_complete.w31.bounty.031"] = {
		"lays the new weapon beside the old one and compares them a long moment, length against length, nicked edge against clean.",
		"holds old and new weapons one in each hand, weighing them, and does not look sure which to put away.",
	},
	["cls.warrior.quest_complete.w31.bounty.032"] = {
		"puts away the pay and pats the weapon at {g:his|her} side, a quiet apology for not replacing it yet.",
		"pockets the reward and gives the worn grip of {g:his|her} weapon a reassuring squeeze, as if it had worried about being replaced.",
	},
	["cls.warrior.quest_complete.w31.bounty.033"] = {
		"Now and then a reward is simply food. Those are the ones I never have to think about.",
		"Some tasks pay in bread and cheese, and I like those best. No merchant, no smith, straight to the point.",
	},
	["cls.warrior.quest_complete.w31.bounty.034"] = {
		"The ugliest reward is often the sturdiest. Pretty work usually means someone ran out of steel and made up for it with polish.",
		"I've come to trust plain gear. Rivets you can see, straps you can mend, nothing that glitters to hide thin metal.",
	},
	["cls.warrior.quest_complete.w31.bounty.035"] = {
		"Mail rewards go straight to the merchant now. Plate or nothing, and the purse groans at both.",
		"Since plate, half of what's offered is a step backward. I take it anyway and sell it to someone still in mail.",
	},
	["cls.warrior.quest_complete.w31.bounty.036"] = {
		"I've stopped getting excited about rewards. The good ones are rare, the bad ones sell, and the smith takes a cut of both.",
		"After enough tasks handed in, rewards stop being gifts and start being inventory. I miss the gifts.",
	},
	["cls.warrior.quest_complete.w31.bounty.037"] = {
		"This'll take a few blows that would've been mine. Thank you, and I mean it.",
		"Anything that stands between me and a blow is a gift, whatever it cost you.",
	},
	["cls.warrior.quest_complete.w31.bounty.038"] = {
		"Truth be told, the job was worth less than this. My armor disagrees, so I'll keep quiet.",
		"Overpaid, I'd say. My gauntlets would argue, and they did more of the work.",
	},
	["cls.warrior.quest_complete.w31.bounty.039"] = {
		"Two hands on one big weapon, or one hand and something to hide behind. Every reward choice reopens that old argument.",
		"Big weapon or a guard on the arm: the trainers argue it, and so do I, whenever a reward lets me choose.",
	},
	["cls.warrior.quest_complete.w31.bounty.040"] = {
		"flexes a newly given boot a few times in {g:his|her} hands, softening the leather before it ever meets a road.",
		"works the stiffness out of a fresh glove's knuckles, finger by finger, before pulling it on.",
	},
	["cls.warrior.quest_complete.w31.bounty.041"] = {
		"Give me a moment. Choosing gear is the only slow thing I do.",
		"Hold on, let me look. Rushing this is how a warrior ends up in a robe.",
	},
	["cls.warrior.quest_complete.w31.bounty.042"] = {
		"The best reward is the one I never think about in a fight. Gear you notice is gear that's failing.",
		"Good gear disappears on the body. Bad gear spends every fight reminding me it's there.",
	},
	["cls.warrior.quest_complete.w31.dwarf.001"] = {
		"Finished to a dwarven standard: it'll outlast the pair of us.",
		"Mended for good, the way a dwarf mends things. You'll not need me back for this one.",
		"I don't do half work. Ironforge would hear of it, and I'd never live it down.",
	},
	["cls.warrior.quest_complete.w31.dwarf.002"] = {
		"In the taverns of Kharanos a finished job earns a drink and a grumble about how it should've been done. I'll take both. The grumble's the dwarven part of the praise.",
		"Dwarves don't praise a job, they argue about it over ale. If nobody argues, it wasn't worth doing. I hope someone argues about this.",
	},
	["cls.warrior.quest_complete.w31.dwarf.003"] = {
		"slaps the weapon's haft twice with an open palm, as if signing off on a finished piece at the forge.",
		"plants both boots wide and gives a deep, satisfied grunt that seems to come up out of the floor.",
		"folds {g:his|her} arms across the breastplate and nods slowly, the way a mason looks at a wall that won't need a second look.",
	},
	["cls.warrior.quest_complete.w31.dwarf.004"] = {
		"The Explorers' League digs up things my people did ages ago and reads them like letters. I wonder what they'd make of this one, dug up in a thousand years. 'Competent,' I hope.",
		"Old dwarven work turns up in ruins all over Khaz Modan, still sound. Mine's smaller, but I'd like it to keep that habit.",
	},
	["cls.warrior.quest_complete.w31.dwarf.005"] = {
		"Shake on it, then; that's how it closes among my folk. A drink would seal it better, but I'll not push.",
		"Give us your hand. A dwarf likes a deal closed with a grip you can feel.",
		"A handshake, then. Dwarves trust a grip before a signature.",
	},
	["cls.warrior.quest_complete.w31.dwarf.006"] = {
		"The priests in the Mystic Ward would call this a small honest deed in the Light. I'll let them. I'd only call it done right.",
		"Dwarves came to the Light later than the humans, the priests say, and kept it the way we keep everything: firmly. I keep my word the same way.",
	},
	["cls.warrior.quest_complete.w31.dwarf.007"] = {
		"Took longer than it should. Every dwarf says that about every job, so don't take it hard.",
		"Is there an inn near? A dwarf's work ends at a bar, the way a road ends at a door.",
		"Only a bit over the time I promised. That counts as early, where I come from.",
	},
	["cls.warrior.quest_complete.w31.dwarf.008"] = {
		"knocks the toe of each boot against the nearest hard thing to clear the grit, one-two, one-two, with a miner's thoroughness.",
		"pats down every pouch and strap in a fixed order, top to bottom, and only then looks content.",
	},
	["cls.warrior.quest_complete.w31.dwarf.009"] = {
		"A dwarf remembers a debt for two hundred years, both the owing and the owed. This one's square, so I can forget it early.",
		"My people keep accounts in their heads that outlive kings. Nice to close one off clean and free up the room.",
		"Square, then. In Ironforge they'd say the ledger's balanced and the grudge can sleep.",
	},
	["cls.warrior.quest_complete.w31.dwarf.010"] = {
		"For Ironforge and the Bronzebeard name. Not that they asked, but I like saying it.",
		"That's one for Khaz Modan. Mark it in stone if you've a chisel.",
	},
	["cls.warrior.quest_complete.w31.errand.001"] = {
		"Somewhere along the way, every errand grows teeth. Even the ones that begin with a basket.",
		"You're asked to carry a parcel, and halfway there it's a brawl. Errands mostly go that way.",
	},
	["cls.warrior.quest_complete.w31.errand.002"] = {
		"When a task asks for no blow at all, my arms feel cheated and my knees feel grateful.",
		"Some tasks never need steel drawn. The hand strays to the grip all the same, like a tongue to a missing tooth.",
		"A job without a fight leaves the fists confused. They keep waiting for their turn.",
	},
	["cls.warrior.quest_complete.w31.errand.003"] = {
		"Next time, just say you need muscle. I'd have loosened my shoulders first.",
		"You could have written 'large person wanted' and saved the long explanation.",
		"Hire a warrior, get a warrior. No surprises on my side of the bargain.",
	},
	["cls.warrior.quest_complete.w31.errand.004"] = {
		"flexes a hand that did most of the talking on this job, then tucks it out of sight.",
		"rubs the scuffed knuckles of one hand with the thumb of the other, as though settling a separate account.",
	},
	["cls.warrior.quest_complete.w31.errand.005"] = {
		"Clear the path, guard the cart, find what went missing. Phrase it how you like; it ends with me in the middle of something angry.",
		"Nine tasks in ten, whatever the wording, come down to standing between a problem and the person who has it.",
		"The wording changes from asker to asker. The middle part, where I stand in front of the trouble, hardly ever does.",
	},
	["cls.warrior.quest_complete.w31.errand.006"] = {
		"The asker sees the task finished. I saw what it left lying behind me, and someone will have to step around it.",
		"Tidy enough here. Out there it's anything but, and most of the untidiness is mine.",
	},
	["cls.warrior.quest_complete.w31.errand.007"] = {
		"is already reading the face of whoever stands nearby, in case it holds a second problem.",
		"listens politely to the thanks while one eye drifts toward the next anxious-looking face.",
		"has the look of someone counting how many troubled people are within shouting distance.",
	},
	["cls.warrior.quest_complete.w31.errand.008"] = {
		"That one's closed. Whatever's worrying you next, tell me while my boots are still laced.",
		"Finished. If there's a second thing on your mind, now is cheaper than later.",
		"Settled. Got another worry? Out with it before I've unbuckled anything.",
	},
	["cls.warrior.quest_complete.w31.errand.009"] = {
		"There's no shame in fetching. The trainers never said which muscles a warrior gets to be proud of.",
		"Carrying something a long way for a stranger is honest work. My back would just like it noted.",
	},
	["cls.warrior.quest_complete.w31.errand.010"] = {
		"re-ties a boot lace while the business is concluded, as if the next road were already underfoot.",
		"hitches the pack higher on {g:his|her} shoulders and squints off toward wherever the next errand waits.",
	},
	["cls.warrior.quest_complete.w31.errand.011"] = {
		"There's a ledger somewhere that lists me under 'tools, heavy'. Fine by me, as long as the tool gets fed.",
		"Hired for the arms, not the conversation. Suits me; the arms are better company.",
		"Nobody ever hired me for my opinions. The arms, on the other hand, are much in demand.",
	},
	["cls.warrior.quest_complete.w31.errand.012"] = {
		"The way you asked, I expected a war. It was a chore with a temper.",
		"I'd braced for worse, hearing you. Not that I'm complaining, mind.",
	},
	["cls.warrior.quest_complete.w31.errand.013"] = {
		"glances down at {g:his|her} boots, at what they carried in from the job, and quietly scrapes them on the nearest edge.",
		"picks something unidentifiable off a sleeve and flicks it away before anyone can ask.",
		"notices a smear of the work still on one wrist and rubs at it, with no great success.",
	},
	["cls.warrior.quest_complete.w31.errand.014"] = {
		"Errands are how a warrior learns the country: every fence, every ford, every shortcut that wasn't.",
		"Run enough errands and you learn the land by its bad shortcuts.",
	},
	["cls.warrior.quest_complete.w31.errand.015"] = {
		"One request for next time: tell me early what's allowed to break.",
		"Worked out fine. A list of things not to smash would have helped, mind.",
	},
	["cls.warrior.quest_complete.w31.errand.016"] = {
		"Taught to stand at the front of a line, and half the time the job is looking under bushes. Fair enough. Someone has to.",
		"The drills never covered searching for lost things. Shame; it comes up far more often than a charge does.",
	},
	["cls.warrior.quest_complete.w31.errand.017"] = {
		"waits to be dismissed, the way hired steel learns to, and does not fidget.",
		"stands at ease until the business is truly over, a hireling's patience worn like a second coat.",
	},
	["cls.warrior.quest_complete.w31.errand.018"] = {
		"Nobody asks who tidies up once the problem is solved. Mostly nobody does. Mostly it's left to time.",
		"The task said deal with it. It never says what to do with what's left once it's dealt with.",
		"Every request ends at the handing-in. None of them mentions the clearing-up.",
	},
	["cls.warrior.quest_complete.w31.errand.019"] = {
		"It's finished. I wouldn't send anyone tender out that way for a little while.",
		"All seen to, though I'd give the place a few days before anyone goes admiring it.",
	},
	["cls.warrior.quest_complete.w31.errand.020"] = {
		"Every finished task leaves a loose thread hanging, and some stranger always seems to be holding the other end.",
		"Tasks come in chains. Close one link and you can already feel the tug of the next.",
		"Nothing ends clean in this trade. Each task hands me, on its way out, the corner of another.",
	},
	["cls.warrior.quest_complete.w31.errand.021"] = {
		"pats the weapon once; whether in thanks or in apology is hard to tell.",
		"rests a palm on the weapon a moment, like a hand on a dog's head after a long walk.",
	},
	["cls.warrior.quest_complete.w31.errand.022"] = {
		"Problems are mostly bigger in the telling than out in the world. Someone has to walk up and check; that's me.",
		"Fear makes every problem tall. My part of the job is walking up close and taking its measure.",
	},
	["cls.warrior.quest_complete.w31.errand.023"] = {
		"Arms for hire, and the arms delivered. A pleasure.",
		"You wanted it handled by someone who doesn't flinch. It's handled.",
		"Strong back, short temper, job finished. That's the whole offer.",
	},
	["cls.warrior.quest_complete.w31.errand.024"] = {
		"Whenever the job is carrying, the trouble is never the weight. It's arriving without breaking it.",
		"Hauling is easy. Hauling without denting anything takes a gentleness the drills never taught.",
	},
	["cls.warrior.quest_complete.w31.errand.025"] = {
		"handles the small business of the handing-in with fingers better suited to a haft, and manages it anyway.",
		"fumbles a moment with the small courtesies of closing a deal, steadier on a grip than in a handshake.",
		"deals with the fiddly last part of the task as carefully as big hands allow, which is not very.",
	},
	["cls.warrior.quest_complete.w31.errand.026"] = {
		"Keep my description handy. Problems like yours tend to have cousins.",
		"Don't forget my name. Trouble of that kind rarely travels alone.",
		"Remember where to find me. Whatever bothered you has relatives, usually.",
	},
	["cls.warrior.quest_complete.w31.errand.027"] = {
		"When an asker says 'have a word with them', they know full well what a warrior's word sounds like.",
		"Polite askers say 'persuade'. They mean what everyone means when they ask someone in armor.",
	},
	["cls.warrior.quest_complete.w31.errand.028"] = {
		"looks back the way {g:he|she} came for a long moment, at whatever the task left out there, before turning to the thanks.",
		"lingers on the thought of what was left lying out there, then lets the voice of the one thanking pull {g:him|her} round.",
	},
	["cls.warrior.quest_complete.w31.errand.029"] = {
		"They hire the arms and never ask after them. Mine would like to lodge a complaint.",
		"The asker wants to know how it went. Nobody asks the shoulders.",
	},
	["cls.warrior.quest_complete.w31.errand.030"] = {
		"You said it would be simple. It was, right up until it wasn't.",
		"Simple job, you said. It had opinions.",
		"Simple, you told me. Nobody told the job.",
	},
	["cls.warrior.quest_complete.w31.errand.031"] = {
		"The space between one task and the next is the only time I'm nobody's hired arm. It's short, and I notice it.",
		"For a few steps after a handing-in I belong to no one's problem. I walk those steps slowly.",
	},
	["cls.warrior.quest_complete.w31.errand.032"] = {
		"glances ahead with the expression of someone running down a list only {g:he|she} can see.",
		"seems already elsewhere, eyes on the next thing, the thanks landing somewhere behind {g:him|her}.",
	},
	["cls.warrior.quest_complete.w31.errand.033"] = {
		"Whenever it's a fetching job, the thing wanted turns out smaller than the trouble of getting it.",
		"Fetching errands are a lesson in proportion: a tiny thing, a long way, and the whole bulk of a warrior in between.",
	},
	["cls.warrior.quest_complete.w31.errand.034"] = {
		"It's finished. Watch your footing out that way for a while; I wasn't tidy.",
		"Finished, not pretty. Anyone going that way should look where they tread.",
	},
	["cls.warrior.quest_complete.w31.errand.035"] = {
		"You learn what a place is afraid of by what it hires a warrior for.",
		"Every task is a small map of somebody's fears. I've just walked one end to end.",
		"Ask what people pay a warrior to do and you'll know what keeps them awake.",
	},
	["cls.warrior.quest_complete.w31.errand.036"] = {
		"stands like a hired wall that has just been told it may sit down.",
		"loosens by a single degree: the stance of muscle off the clock.",
	},
	["cls.warrior.quest_complete.w31.errand.037"] = {
		"One task finished means three people have heard there's a warrior about. Brace.",
		"Word gets around faster than I walk. The next asker is probably rehearsing already.",
	},
	["cls.warrior.quest_complete.w31.errand.038"] = {
		"If it ever needs carrying again, I'll do it. I'll just complain a bit more on the way.",
		"Happy to haul for you some other time. The grumbling comes free.",
	},
	["cls.warrior.quest_complete.w31.errand.039"] = {
		"The task asked for an ending, and endings are what I'm for. I'd still like to know whether a gentler way existed.",
		"A warrior is the answer people reach for when the gentler ones run out. Sometimes I wonder how hard they looked.",
	},
	["cls.warrior.quest_complete.w31.errand.040"] = {
		"For the record, the muscle has a head on it. It counted every step of that.",
		"Hired muscle, yes, but muscle with a memory. I'll remember who sends me where.",
	},
	["cls.warrior.quest_complete.w31.errand.041"] = {
		"Somewhere close by, another person is working up the nerve to ask me something. I can almost hear it.",
		"There's always someone hovering at the edge of a handing-in, waiting their turn to have a problem.",
	},
	["cls.warrior.quest_complete.w31.errand.042"] = {
		"You needed someone who'd go where you wouldn't. That's the job, and it's done.",
		"Some go so others don't have to. Glad it was me, this time.",
	},
	["cls.warrior.quest_complete.w31.errand.043"] = {
		"'A small favor,' they always call it. I've yet to meet a small favor that didn't come with a long walk.",
		"Small favors are the heaviest kind. The big jobs, at least, give fair warning.",
	},
	["cls.warrior.quest_complete.w31.errand.044"] = {
		"counts something off on {g:his|her} fingers, mutters, and folds one finger down for good.",
		"taps a thumb against one knuckle, a private tally of jobs done that nobody else is shown.",
	},
	["cls.warrior.quest_complete.w31.errand.045"] = {
		"The ones who hire muscle always stand a step further off once it's done. I don't take it personally. Much.",
		"People like a warrior best when the warrior is facing away from them.",
	},
	["cls.warrior.quest_complete.w31.errand.046"] = {
		"Before I go: is there a second job hiding behind that one? There usually is.",
		"I'll wait a moment, in case the real request comes next.",
	},
	["cls.warrior.quest_complete.w31.errand.047"] = {
		"So many tasks come with a number attached. Never 'some'. A number, and always one more than I'd like.",
		"Whoever sets these tasks loves a tally. I've counted things lately I never knew needed counting.",
	},
	["cls.warrior.quest_complete.w31.errand.048"] = {
		"arches {g:his|her} back until something in it gives a small pop of agreement.",
		"twists at the waist until the spine settles, like a mule finally rid of its packs.",
	},
	["cls.warrior.quest_complete.w31.errand.049"] = {
		"There's an honesty to being hired for strength. Nobody pretends they wanted my opinions on anything.",
		"Muscle is the most honest thing I have to offer. It does exactly what it says.",
	},
	["cls.warrior.quest_complete.w31.errand.050"] = {
		"If you go and look, bring a strong stomach.",
		"You can check on it, but I'd go on an empty stomach.",
	},
	["cls.warrior.quest_complete.w31.errand.051"] = {
		"Years of tasks like this, and I still can't tell from the asking which ones will turn ugly.",
		"Long years of hired work have taught me one thing: pack extra for the polite requests.",
		"So many jobs by now that they blur. The askers don't; each of them looked at me with the same hope.",
	},
	["cls.warrior.quest_complete.w31.errand.052"] = {
		"Whatever needed doing out there, it's been done by someone who doesn't mind getting dirty.",
		"Next time the job has a messy middle, you know whose hands to send.",
	},
	["cls.warrior.quest_complete.w31.forsaken.001"] = {
		"Under the Lich King I finished every task I was given, because there was no choosing. This one I finished because I said I would. Same hands. Different owner.",
		"Once, tasks were done through me. Now I do them. The difference is so small to watch and so large to feel.",
		"The Scourge never thanked anyone. Neither did I, back then. Being thanked now is an odd thing to stand inside.",
	},
	["cls.warrior.quest_complete.w31.forsaken.002"] = {
		"For the Dark Lady, then. She'll never hear of it, and that's as it should be.",
		"Mark it as done in Sylvanas's name. She doesn't need to know; I do.",
		"Victory for Sylvanas, in a small way. Small ways are how the dead win.",
	},
	["cls.warrior.quest_complete.w31.forsaken.003"] = {
		"shrugs, and something in one shoulder settles back into place with a small, dry click.",
		"inclines {g:his|her} head, the neck answering a moment late with a faint creak.",
		"folds {g:his|her} hands in front of the belt, perfectly patient, like someone waiting for a sum to be read out.",
	},
	["cls.warrior.quest_complete.w31.forsaken.004"] = {
		"Finished. I'd tell you my bones ache, but honestly they've ached since the grave.",
		"Yes, I'm dead. The work's alive and well, though. Look it over.",
	},
	["cls.warrior.quest_complete.w31.forsaken.005"] = {
		"Undercity's guards grumble that the city trusts nothing it hasn't written down twice. I kept my word with no ink at all. Let that stand.",
		"A Forsaken's promise is worth very little to the living, I know. That is exactly why I keep mine with such care.",
	},
	["cls.warrior.quest_complete.w31.forsaken.006"] = {
		"Whenever one of the living hands me a task, there's a strange thing in it: trust, given to a corpse. I don't spend it carelessly.",
		"The living sometimes trust a dead thing to finish their work. Lordaeron never saw the like, and I'd hate to make it a mistake.",
	},
	["cls.warrior.quest_complete.w31.forsaken.007"] = {
		"The Horde gave the Forsaken a place when no one else would. I pay rent like this.",
		"Tell the rest of the Horde the dead pull their weight.",
		"Count it to the Horde's credit. The Forsaken keep accounts, and we don't forget a line.",
	},
	["cls.warrior.quest_complete.w31.forsaken.008"] = {
		"walks off at a pace that never varies, the gait of a body with nothing left in it to tire.",
		"settles the armor over a hollow place where flesh used to be, tugging the straps snug against bone.",
	},
	["cls.warrior.quest_complete.w31.forsaken.009"] = {
		"The dead have time, if nothing else. I didn't rush it. The living mistake thoroughness for slowness; let them.",
		"No hurry in me anymore. I finished it at the pace a thing ought to be finished, and nothing in me complained.",
	},
	["cls.warrior.quest_complete.w31.forsaken.010"] = {
		"Your trouble is buried. I know a little about that.",
		"Buried, so to speak. I'd know.",
		"It's finished. Thank me or not; I have nowhere I need to be.",
	},
	["cls.warrior.quest_complete.w31.gnome.001"] = {
		"Task complete, no explosions. For a gnome, that's a perfect score.",
		"Finished, and nothing caught fire. My people would call that elegant.",
		"Zero detonations from start to end. Write that down; it's a record somewhere.",
	},
	["cls.warrior.quest_complete.w31.gnome.002"] = {
		"Estimated effort against actual effort: off by a fair margin, as always. Gnomes never stop estimating, and the world never stops correcting us.",
		"I'd planned this in tidy steps. The steps came out in a different order, with extras. A gnome learns to love the revision more than the plan.",
	},
	["cls.warrior.quest_complete.w31.gnome.003"] = {
		"ticks off items on {g:his|her} fingers one by one, mouthing each, then folds the hand shut on the last as if filing it away.",
		"bounces once on {g:his|her} toes and claps, a single quick clap, then remembers to look serious.",
		"squints up at whoever stands nearest, does some quick sum behind the eyes, and nods at the answer.",
	},
	["cls.warrior.quest_complete.w31.gnome.004"] = {
		"Tinker Town never stops humming, all those gnomes building their way back home. My part isn't a machine. It's a pile of small jobs, each one finished. Same engine, different gear.",
		"Every gnome in Ironforge is working on the way home, the tinkers say, even the ones who don't know it. My workshop just happens to be the road.",
	},
	["cls.warrior.quest_complete.w31.gnome.005"] = {
		"All set! Any feedback on the process? Gnomes love feedback. Mostly.",
		"Finished. If you have notes, I'll take them. Gnomes collect notes the way dwarves collect grudges.",
		"All done. I timed it, by the way, but you don't want the number. Neither do I.",
	},
	["cls.warrior.quest_complete.w31.gnome.006"] = {
		"Most gnomes solve a problem by building something. I solved this one by hitting it and refusing to leave. The tinkers would call it crude. It ran first time.",
		"A gnome warrior is a strange machine: all the cleverness of my people pointed down a very short, very blunt path. This one ran first time.",
	},
	["cls.warrior.quest_complete.w31.gnome.007"] = {
		"Mekkatorque likes a report with figures. Mine: one task, one gnome, zero excuses.",
		"Tell Mekkatorque, if you ever meet him, that a gnome got it done without a single gadget.",
	},
	["cls.warrior.quest_complete.w31.gnome.008"] = {
		"dusts off both small hands with a brisk, efficient rub, like someone who has just finished soldering.",
		"rearranges the straps of {g:his|her} gear in a new, slightly better order, and visibly approves of the improvement.",
		"polishes a smudge from one gauntlet with a sleeve, holds it up to the eye, and polishes it some more.",
	},
	["cls.warrior.quest_complete.w31.gnome.009"] = {
		"The dwarves opened Ironforge to my people when Gnomeregan fell. I can't pay that back to them alone, so I pay it out to whoever asks. This is one more installment.",
		"Gnomes live on a dwarven kindness these days. The least a gnome with a weapon can do is be kind back, loudly and with good aim.",
	},
	["cls.warrior.quest_complete.w31.gnome.010"] = {
		"Small gnome, big task, clean result. The ratio is the whole point.",
		"Proportionally, that was the hardest job anyone's done for you.",
		"Pound for pound, you won't hire better help.",
	},
	["cls.warrior.quest_complete.w31.human.001"] = {
		"Task complete, nothing lost but some leather. That's the report.",
		"Report's simple: it's finished, I'm whole, and the gear will live.",
		"Reporting back, the way Stormwind's sergeants drill it into every recruit: task complete, no losses worth the name.",
	},
	["cls.warrior.quest_complete.w31.human.002"] = {
		"Stormwind has a boy on the throne and a regent beside him, while the king himself is missing. A soldier of that kingdom learns to finish work no matter who's watching from the top.",
		"Nobody knows where King Varian went. The kingdom carries on with a child crowned and Bolvar at his side. I carry on too, one finished task after the other.",
	},
	["cls.warrior.quest_complete.w31.human.003"] = {
		"draws {g:his|her} heels together without thinking, a parade-ground reflex, then lets them drift apart.",
		"rolls {g:his|her} neck, cracks a knuckle, and looks around for the nearest bench, in that order.",
		"hooks both thumbs into {g:his|her} belt and rocks back on {g:his|her} heels, looking like any soldier off duty in a Goldshire tavern.",
	},
	["cls.warrior.quest_complete.w31.human.004"] = {
		"The priests of my people would say the Light guided this. I'd say my feet did, but I won't argue at an altar.",
		"Humans thank the Light for what goes well. I add a word for good boots, quietly, in case the Light doesn't do footwear.",
		"The Light gets the credit, as it should among my people. I'll keep the blisters; those are mine.",
	},
	["cls.warrior.quest_complete.w31.human.005"] = {
		"Consider it settled. The sergeants say a job isn't over until someone says so out loud. I'm saying so.",
		"For Stormwind, and for whoever's left holding the work. It's over.",
	},
	["cls.warrior.quest_complete.w31.human.006"] = {
		"In Stormwind this would need a clerk, a seal and three signatures. A nod does the same job and doesn't smudge.",
		"Stormwind closes its business with ink and wax. A warrior closes it with a nod. Ours is quicker and nobody loses the paperwork.",
	},
	["cls.warrior.quest_complete.w31.human.007"] = {
		"A dwarf would say I took too long, an elf that I rushed. Humans live in between. It's finished.",
		"Too quick for an elf's taste and too slow for a gnome's. Humans finish at the human pace.",
		"Humans finish things halfway between an elf's patience and a dwarf's stubbornness. Seems to work.",
	},
	["cls.warrior.quest_complete.w31.human.008"] = {
		"unbuckles a vambrace, shakes something out of it, and buckles it back with quick, practiced fingers.",
		"stamps the road off {g:his|her} boots, one and then the other, like a soldier coming in from a long patrol.",
		"sets the weapon down long enough to rub feeling back into one hand, then picks it up as if it had never left.",
	},
	["cls.warrior.quest_complete.w31.human.009"] = {
		"In the Lion's Pride they'd tell this twice, the second time with a dragon in it. I'll keep it its real size.",
		"Human taverns have a rule: every deed grows a little each time it's told. This one starts small, which leaves it room.",
	},
	["cls.warrior.quest_complete.w31.human.010"] = {
		"On my honor, it's finished. And humans take that phrase more seriously than they let on.",
		"My word on it. Humans swear by that more than by anything with a crown on it.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.001"] = {
		"Ishnu-alah. May fortune go with you as it went with me.",
		"Ande'thoras-ethil: may your troubles be fewer. I've just made a start on it.",
		"A good word to part on, then: ishnu-alah. I mean all of it.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.002"] = {
		"The elders of Darnassus weigh a deed by what it spared, not what it broke. Measured that way, this one comes out well.",
		"Judge a task by what it left standing, the elders say. Mostly, this one left things standing. I can live with that.",
		"Darnassus counts what a fighter spares as carefully as what a fighter strikes, the elders say. I spared what I could.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.003"] = {
		"presses a palm flat over {g:his|her} heart and inclines {g:his|her} head, a slow, formal courtesy with something of the temple in it.",
		"lowers {g:his|her} eyes a moment, and when they lift again the faint silver in them seems calmer.",
		"loosens the grip on the weapon one finger after another, unhurried, like someone releasing a bird.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.004"] = {
		"If Elune watches as the priestesses say, she saw more walking than fighting on this one. I hope the goddess has patience for walking.",
		"Elune keeps her eye on small things too, the priestesses of the temple teach. This one was small. I like to think it caught her eye all the same.",
		"The temple teaches that Elune does not need my thanks. I give a little anyway; it does me good to.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.005"] = {
		"Nothing broken that didn't need breaking. My people prefer a task closed gently.",
		"Finished with care, the kaldorei way: the work complete and the place left whole.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.006"] = {
		"Shan'do, my people say for a teacher honored above all others. The trainers on the Terrace never ask for the title. They'd rather see the work finished.",
		"A kaldorei honors a teacher by finishing what the teaching was for. Every task closed is a small bow to whoever trained these arms.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.007"] = {
		"Elune-adore. May her watch over you be as kind as it was over me.",
		"As we say in Darnassus: Elune-adore. The work's finished; the blessing's free.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.008"] = {
		"draws one long breath and lets it go so slowly it seems to last a while, as if the task were leaving {g:him|her} by degrees.",
		"settles the weapon at {g:his|her} back with a single fluid motion and the faint whisper of leather.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.009"] = {
		"Malfurion sleeps in the Dream, and the kaldorei wait for him to wake. Waiting goes easier with something finished behind you. Now there's one more thing.",
		"My people are waiting for an archdruid to wake. Long waits ask for small finished things to stand on. Here's one.",
		"While the archdruid sleeps, the rest of us mind the waking world. I've minded one small corner of it.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.010"] = {
		"Being tall, I saw the whole job from the start. Sadly, seeing it didn't make it shorter.",
		"From up here the task looked small. Elves are poor judges of small things; we look down on everything.",
	},
	["cls.warrior.quest_complete.w31.oath.001"] = {
		"A promise is only a noise until the work catches up with it. Caught up.",
		"Words are cheap until you have to walk them all the way. This one's walked.",
		"I gave you a sentence. Now it has the deed underneath it.",
	},
	["cls.warrior.quest_complete.w31.oath.002"] = {
		"Thanks always lands on me like a gift I brought nothing in return for. I never know where to put my hands.",
		"Gratitude is harder to take than a hit. For a hit, at least, I know how to plant my feet.",
		"I'd sooner take a blow than a heartfelt thank-you. The blow I can brace against.",
	},
	["cls.warrior.quest_complete.w31.oath.003"] = {
		"Please, stop. Any more thanks and I'll have to find somewhere to hide.",
		"That's plenty of gratitude. I'll be tripping over it all the way out.",
	},
	["cls.warrior.quest_complete.w31.oath.004"] = {
		"receives the thanks the way {g:he|she} would take a blow: feet set, eyes down, waiting for it to pass.",
		"studies a spot on the ground with great interest until the gratitude runs out.",
		"scratches the back of {g:his|her} neck, plainly more used to being shouted at than thanked.",
	},
	["cls.warrior.quest_complete.w31.oath.005"] = {
		"I did what was asked. Whether it should have been asked is a question I'll carry a while.",
		"The task is finished. I'm less sure it was the right one, and nobody pays for that kind of doubt.",
	},
	["cls.warrior.quest_complete.w31.oath.006"] = {
		"Hired arms rarely get the reasons, only the directions. I'll take this one's purpose on trust.",
		"Nobody owes the why to the one carrying the weapon. Most askers keep it, and I let them.",
		"Directions, yes. Reasons, seldom. That's how it goes for whoever holds the steel.",
	},
	["cls.warrior.quest_complete.w31.oath.007"] = {
		"My word was given and my word is kept. Count it among the things you can lean on.",
		"You had my word. Now you have the proof of it.",
	},
	["cls.warrior.quest_complete.w31.oath.008"] = {
		"A small job to me. To the one who asked, it may have been the worst thing in the week. Worth keeping in mind.",
		"What's an hour's bother for me can be someone's whole trouble. I try to remember which side of that I stand on.",
		"Small is a word for the one doing the job, never for the one who needed it done.",
	},
	["cls.warrior.quest_complete.w31.oath.009"] = {
		"dips {g:his|her} chin once, slowly, like someone crossing a line off a list kept inside.",
		"inclines {g:his|her} head with a gravity the small occasion barely calls for, as though a vow had been discharged.",
	},
	["cls.warrior.quest_complete.w31.oath.010"] = {
		"I hope that was as important as your face said it was.",
		"Your face made it sound vital when you asked. I'll go on trusting your face.",
	},
	["cls.warrior.quest_complete.w31.oath.011"] = {
		"Keeping my word cost more than giving it. That's the usual exchange, and I keep paying it.",
		"Promises are light to make and heavy to deliver. My shoulders know which part I just finished.",
	},
	["cls.warrior.quest_complete.w31.oath.012"] = {
		"waves the thanks away with one broad hand, which only makes the asker try harder.",
		"brushes the gratitude aside the way one shoos a gnat, only gentler.",
	},
	["cls.warrior.quest_complete.w31.oath.013"] = {
		"If the task had a far side, someone on it had reasons too. Nobody pays me to hear them.",
		"Every job has a far side, and someone standing on it with reasons of their own.",
	},
	["cls.warrior.quest_complete.w31.oath.014"] = {
		"Said and done. Nothing left dangling.",
		"As agreed. To the letter.",
		"A bargain's a bargain. Mine's kept.",
	},
	["cls.warrior.quest_complete.w31.oath.015"] = {
		"Nobody will remember this one by the end of the month. The asker might. That's the right number of people.",
		"No song will come of it. One person has a worry fewer, which is a smaller and better thing.",
	},
	["cls.warrior.quest_complete.w31.oath.016"] = {
		"offers a hand on it, and if it's taken, grips a fraction too hard, out of the habit of holding things that fight back.",
		"clasps any hand offered only briefly, careful with a grip trained on hafts.",
	},
	["cls.warrior.quest_complete.w31.oath.017"] = {
		"The reward goes in the pack. The kept word goes somewhere further in, where the few things I'm sure of live.",
		"What I'm owed fits in a pouch. What keeping my word gives me doesn't fit anywhere, and doesn't need to.",
	},
	["cls.warrior.quest_complete.w31.oath.018"] = {
		"It's done, as you wanted. I hope wanting it was wise.",
		"Finished. Whether it was a kindness, time will say.",
		"There, the thing you asked for. Let's both hope it was the right thing to ask.",
	},
	["cls.warrior.quest_complete.w31.oath.019"] = {
		"Thanked as if I'd held back a flood. I'd done rather less. A puddle, maybe.",
		"Overpaid in thanks, as usual. I'll be embarrassed about it for a good mile.",
	},
	["cls.warrior.quest_complete.w31.oath.020"] = {
		"pauses, as if measuring the finished task against the trouble it cost, and comes out somewhere in the middle.",
		"turns the finished business over in {g:his|her} head, visibly, like a pebble found in a boot.",
	},
	["cls.warrior.quest_complete.w31.oath.021"] = {
		"If you ever need it done twice, ask. Same word, kept the same way.",
		"Call on me another time. The promise comes with the arms, no added fee.",
	},
	["cls.warrior.quest_complete.w31.oath.022"] = {
		"Nobody would have known if I'd stopped halfway. That's exactly why I didn't.",
		"The best part of a kept word is that nobody was watching me keep it.",
	},
	["cls.warrior.quest_complete.w31.oath.023"] = {
		"Some askers want help. Some want a weapon they don't have to carry home. I'm never quite sure which I've just been.",
		"Help, or a borrowed weapon? With most askers I'd guess both, and it bothers me less than it should.",
	},
	["cls.warrior.quest_complete.w31.oath.024"] = {
		"accepts a kind word of thanks and visibly has no idea what to do with it.",
		"stiffens a little under the gratitude, a fortress with no gate built for compliments.",
	},
	["cls.warrior.quest_complete.w31.oath.025"] = {
		"The trade isn't only fighting well. It's choosing whose problems to make yours. I think I chose fairly here.",
		"A warrior's real choice comes before any fight: whose trouble to take on. This one I'd take on twice.",
	},
	["cls.warrior.quest_complete.w31.oath.026"] = {
		"Tell them a warrior gave a word and carried it through whatever stood in the way.",
		"Whatever stood between my word and its keeping, it lost.",
	},
	["cls.warrior.quest_complete.w31.oath.027"] = {
		"Your thanks are... received. Kindly. I'm no good at this part.",
		"Thank you for the thanks. There, that's as graceful as I get.",
	},
	["cls.warrior.quest_complete.w31.oath.028"] = {
		"hesitates over the handing-in for the length of a held-back thought, then lets it go through.",
		"seems, for a moment, about to ask something about the task, and then thinks better of it.",
	},
	["cls.warrior.quest_complete.w31.oath.029"] = {
		"Strange how one thank-you can turn hired steel back into a person for a moment.",
		"Thanked, I'm someone. Hired, I'm something. Both fit; the first fits better.",
	},
	["cls.warrior.quest_complete.w31.oath.030"] = {
		"Worth doing. Not every task is, so I say it when one is.",
		"That one was worth my time. I don't say that to everyone.",
		"Some jobs are just work. That one meant something, and I'd like you to know I noticed.",
	},
	["cls.warrior.quest_complete.w31.oath.031"] = {
		"A word given to a stranger is the cleanest kind. Nothing binds me to them except the word itself.",
		"Keeping a promise to someone I may never see twice: that's the test of whether it was ever a promise.",
	},
	["cls.warrior.quest_complete.w31.oath.032"] = {
		"lifts {g:his|her} chin a little, with the plain dignity of someone who did exactly what {g:he|she} said.",
		"stands quiet a moment, feet square, letting the kept word speak for itself.",
	},
	["cls.warrior.quest_complete.w31.oath.033"] = {
		"I'll never know whether the story I was told was the whole one. I did my part of it honestly; that much is mine.",
		"Half-truths come with most requests. My half, at least, was true.",
	},
	["cls.warrior.quest_complete.w31.oath.034"] = {
		"No, thank you. A task worth doing is a small kindness to the one who does it, too.",
		"Don't thank me too hard. I needed something to give these hands to do.",
	},
	["cls.warrior.quest_complete.w31.oath.035"] = {
		"Every task has a moment where quitting looks reasonable. A given word is what makes it look less so.",
		"Halfway through most jobs, giving up starts to make sense. That's when a promise earns its keep.",
	},
	["cls.warrior.quest_complete.w31.oath.036"] = {
		"seems to tuck the moment away somewhere behind the eyes, the way some people pocket a smooth pebble.",
		"stays silent a little longer than the business needs, as if its worth were still being added up.",
	},
	["cls.warrior.quest_complete.w31.oath.037"] = {
		"takes the thanks with the ease of long practice, which is not the same as being comfortable with it.",
		"has heard this sort of thanks so often that the face does the right thing on its own.",
	},
	["cls.warrior.quest_complete.w31.orc.001"] = {
		"The grunts say a promise should come home with whoever gave it. This one did.",
		"My word walked out with me, and it walked back. That's all an orc's honor asks.",
		"Promised, carried, returned. An orc keeps the count short.",
	},
	["cls.warrior.quest_complete.w31.orc.002"] = {
		"Orcs wear their debts in the open, like scars. This one's paid off, and I feel the place it sat go quiet.",
		"Owing someone sits badly with an orc. Being owed sits worse. This ends with neither, and that's the cleanest finish there is.",
	},
	["cls.warrior.quest_complete.w31.orc.003"] = {
		"strikes a fist once against {g:his|her} chest, the grunt's salute, and lets the arm drop.",
		"brings a closed fist to {g:his|her} heart in the orcish way, holding it there a beat longer than courtesy needs.",
		"thumps {g:his|her} chest with the side of a fist, short and loud, like a grunt closing a report.",
	},
	["cls.warrior.quest_complete.w31.orc.004"] = {
		"Zug zug, as the peons say. Work's done; no shame in a peon's word for it.",
		"In Orgrimmar even the peons know the right answer: zug zug. Finished, then.",
		"No speeches needed. Zug zug, and I'm off.",
	},
	["cls.warrior.quest_complete.w31.orc.005"] = {
		"Doomhammer handed his armor and his hammer to Thrall and left him the work. Orcs learn from that: a task passed to you is owed in full.",
		"The Warchief finished what Doomhammer started. Next to that, finishing someone else's errand is small. The habit is the same.",
	},
	["cls.warrior.quest_complete.w31.orc.006"] = {
		"If anyone doubts this was done right, send them to me. Orcs settle doubts face to face.",
		"Doubts about the work? Have them come and tell me. An orc prefers a complaint delivered in person.",
		"If the job looks wrong to anyone, I'm easy to find. Orcs don't hide from a complaint.",
	},
	["cls.warrior.quest_complete.w31.orc.007"] = {
		"Shamans say the ancestors watch every orc at work. I hope they stayed for the dull parts. There were plenty of those.",
		"If the ancestors watch, as the shamans tell, they've seen me sweat over something small. Good. They should know I don't pick and choose.",
		"An honest job is an offering to the spirits, the shamans say. Mine is a sore back and a finished task; they'll have to take it as it comes.",
	},
	["cls.warrior.quest_complete.w31.orc.008"] = {
		"plants the butt of the weapon on the ground and leans on it, chin high, like a grunt waiting to be dismissed.",
		"waits, weight square on both feet, until it is plain that nothing more is wanted, and only then turns away like a grunt who has heard the dismissal.",
		"spits to one side, wipes {g:his|her} mouth on the back of a gauntlet, and nods once: that's that.",
	},
	["cls.warrior.quest_complete.w31.orc.009"] = {
		"The Horde can cross that one off its list.",
		"Mark it down for the Horde. Small marks add up.",
	},
	["cls.warrior.quest_complete.w31.orc.010"] = {
		"The elders say an orc with no task goes sour, like milk left out. I'll take the next one before I curdle.",
		"Idle orcs pick fights, the elders say. Better to have work in my hands. This one's finished; I'll want more soon.",
	},
	["cls.warrior.quest_complete.w31.purse.001"] = {
		"Every dent I took for this job has a price, and the smith knows it to the copper. Better than I do.",
		"The smith will read this job off my armor like a bill: every scrape a line, every dent a total.",
		"Each scrape on this armor is a coin I've already spent. The reward just makes it official.",
	},
	["cls.warrior.quest_complete.w31.purse.002"] = {
		"Had I fallen out there, the armor would have come back worse and the smith would have charged me for the privilege.",
		"A fall costs more at the anvil than on the field. Glad this job ended upright, if only for the purse.",
	},
	["cls.warrior.quest_complete.w31.purse.003"] = {
		"Kind of you. My armorer thanks you too, though you two will never meet.",
		"Much obliged. Somewhere an anvil just heard its name.",
		"Appreciated. Half of it's already promised to a hammer.",
	},
	["cls.warrior.quest_complete.w31.purse.004"] = {
		"weighs the purse in one hand and glances at {g:his|her} scuffed greaves, plainly doing a sum that does not come out well.",
		"looks from the reward to the split leather at {g:his|her} elbow and back, and the arithmetic shows on {g:his|her} face.",
		"puts the pay away, then runs a thumb along a crumpled vambrace as if pricing it.",
	},
	["cls.warrior.quest_complete.w31.purse.005"] = {
		"Armor worn to nothing stops nothing. So the first stop is the anvil, and the reward goes where the dents are.",
		"There's a point where a chest piece is just a weight with straps. Mine's close. This pays to pull it back.",
		"Worn armor is a lie told to the next foe. Coin like this is how I stop lying.",
	},
	["cls.warrior.quest_complete.w31.purse.006"] = {
		"Thanks. Now, where's the nearest anvil with someone standing behind it?",
		"Appreciated. Point me at whoever mends armor around here, and I'll hand most of it straight over.",
		"Grand. Who's the nearest person with a hammer and a fair price?",
	},
	["cls.warrior.quest_complete.w31.purse.007"] = {
		"A cloth robe costs next to nothing to mend. Mail costs plenty. Nobody warned me the trade had a tax on being hit.",
		"The mages I've met pay pennies at the anvil. Then again, they pay in other ways when something reaches them.",
	},
	["cls.warrior.quest_complete.w31.purse.008"] = {
		"The trainer doesn't teach for thanks. Whatever this pays, part of it is already a lesson I haven't learned yet.",
		"Coin in, new move out. Trainers are the one shop where I never haggle.",
		"A share of this belongs to the trainer already. Paying to be shouted at by an expert is still the best bargain going.",
	},
	["cls.warrior.quest_complete.w31.purse.009"] = {
		"Good timing. There's a trainer who'll want most of this, and a lesson I'm late for.",
		"Just in time. Lessons cost, and I've got one waiting.",
		"Perfect. A trainer somewhere has just become slightly richer, and doesn't know it yet.",
	},
	["cls.warrior.quest_complete.w31.purse.010"] = {
		"divides the reward between two pouches without hesitating, one plainly kept apart for a trainer's fee.",
		"slides part of the pay into an inner pocket before the rest can be tempted, the portion owed to a trainer.",
		"keeps one coin in a closed fist a moment longer than the rest, the first of a lesson's price.",
	},
	["cls.warrior.quest_complete.w31.purse.011"] = {
		"The higher the lesson, the higher the fee. Trainers price a warrior the way smiths price steel: by how much it's survived.",
		"Lessons cost more each time I come back. I suppose that's the trainers' way of saying I'm worth teaching.",
	},
	["cls.warrior.quest_complete.w31.purse.012"] = {
		"Mages spend half their pay on water. Me? Bread. The fury comes free.",
		"Nothing for me to buy back between fights but a loaf and some cheese. Cheap trade, mine.",
		"One mercy of being a warrior: no water bill. A bit of food and I'm ready.",
	},
	["cls.warrior.quest_complete.w31.purse.013"] = {
		"Lovely. That's a hot meal and a mug, and maybe the bench nearest the fire.",
		"Thank you. This turns into a hot meal the moment I find a cook.",
		"Wonderful. I already know what this smells like: stew.",
	},
	["cls.warrior.quest_complete.w31.purse.014"] = {
		"tucks the reward away and lifts {g:his|her} head a little, as if already searching the air for a cookfire.",
		"pockets the pay and pats {g:his|her} stomach once, a plain statement of where the first of it is going.",
	},
	["cls.warrior.quest_complete.w31.purse.015"] = {
		"One mug, paid for with work I can still feel in my shoulders. It'll taste better than the free ones ever did.",
		"Ale bought with a reward has a particular flavor. Mostly the flavor of ale, but I enjoy telling myself otherwise.",
	},
	["cls.warrior.quest_complete.w31.purse.016"] = {
		"Food, repairs, lessons, in that order. Anything left over can be vanity.",
		"First the stomach, then the armor, then the trainer. Whatever survives all three can buy something foolish.",
		"My list of what coin is for runs from the belly to the anvil. Short list.",
	},
	["cls.warrior.quest_complete.w31.purse.017"] = {
		"I've learned to price things by what they do when a blow lands. By that measure, most of what merchants sell weighs nothing.",
		"A good pair of boots is worth three rings with stones in them. Rings don't march.",
		"A thing is worth what it stops. Merchants never like hearing that.",
	},
	["cls.warrior.quest_complete.w31.purse.018"] = {
		"Pay's pay. I won't pretend I did it for nothing, and you don't pretend it's more than it is.",
		"Fair pay for fair work. No speeches needed on either side.",
		"Square, then. Coin for work, and nobody owes a speech.",
	},
	["cls.warrior.quest_complete.w31.purse.019"] = {
		"I won't haggle with someone who just paid me. Bad manners, and worse luck.",
		"Whatever you think it's worth. I don't bargain over a job already finished.",
		"No haggling over finished work. That's how the trade keeps its good name.",
	},
	["cls.warrior.quest_complete.w31.purse.020"] = {
		"hangs the purse on the side away from {g:his|her} weapon hand, where a swift draw will never catch it.",
		"moves the purse to the off side of the belt, clear of the weapon, the way the trade teaches.",
		"tucks the purse behind the hip, the one place a full swing never reaches.",
	},
	["cls.warrior.quest_complete.w31.purse.021"] = {
		"Some of this goes on ammunition, for pulling. A thrown stone looks brave for about a second.",
		"First stop, ammunition. Opening a fight with nothing to throw is a story I'd rather not hear told.",
	},
	["cls.warrior.quest_complete.w31.purse.022"] = {
		"sets a share of the pay apart with some care, the share that will become a healing potion or two.",
		"glances at the empty loop on {g:his|her} belt where a potion usually hangs, and seems to measure the reward against it.",
	},
	["cls.warrior.quest_complete.w31.purse.023"] = {
		"Much appreciated. My purse and I have been on poor terms lately. This should help.",
		"My purse has been sulking for a while. You've just cheered it right up.",
	},
	["cls.warrior.quest_complete.w31.purse.024"] = {
		"Between this and the junk rattling in my pack, the vendor and I will have a very warm conversation.",
		"The reward, plus a pack of scraps only a merchant could love. Some days I'm more peddler than fighter.",
		"Half of what I carry back is worth a coin or two to someone with a counter. The trade feeds itself, a little.",
	},
	["cls.warrior.quest_complete.w31.purse.025"] = {
		"accepts the pay and immediately checks the stitching on the purse, which has failed before at worse moments.",
		"tests the seam of {g:his|her} purse with two fingers before trusting it with the new weight.",
	},
	["cls.warrior.quest_complete.w31.purse.026"] = {
		"eyes {g:his|her} bulging pack, then the reward, and seems to decide that a bigger bag comes first.",
		"tries to fit the reward into a pack already stuffed to the buckles, and gives up with a grunt that sounds like a shopping list.",
	},
	["cls.warrior.quest_complete.w31.purse.027"] = {
		"Coin and thanks both? You're spoiling me.",
		"Paid and thanked in one go. I'd better leave before I get used to it.",
		"Paid and praised? Careful, or you'll see me back soon.",
	},
	["cls.warrior.quest_complete.w31.purse.028"] = {
		"hesitates over the pay, plainly seeing how little the giver had to spare, and then takes it with both hands.",
		"takes the modest reward carefully, as one takes something that cost the giver more than it would cost a merchant.",
	},
	["cls.warrior.quest_complete.w31.purse.029"] = {
		"Plate is a fine thing to wear and a ruinous thing to mend. Every reward from here on is half a repair.",
		"The day I put on plate, my purse started losing every argument with the anvil.",
	},
	["cls.warrior.quest_complete.w31.purse.030"] = {
		"Into the savings it goes. A mount of my own is a long way off, and it comes closer by rewards like this one.",
		"Put this toward the riding lessons. My feet have earned retirement more than I have.",
	},
	["cls.warrior.quest_complete.w31.purse.031"] = {
		"drops the pay into the pouch and tilts an ear to the clink, as though the sound alone gave the sum.",
		"lets the reward fall into {g:his|her} purse and judges it by the sound it makes landing.",
	},
	["cls.warrior.quest_complete.w31.purse.032"] = {
		"Kind words. The coin's kind too, and it's the one my gauntlets understand.",
		"Thank you for both. The words I'll remember; the pay goes to the smith.",
	},
	["cls.warrior.quest_complete.w31.purse.033"] = {
		"I always do the sum on the way back: what it paid, minus what it cost the armor. This one came out ahead. Barely.",
		"Pay less dents. On my reckoning this job left me a little richer, which is more than the last few managed.",
		"Every job has two prices: what it pays, and what it does to the gear. I only celebrate when the first wins.",
	},
	["cls.warrior.quest_complete.w31.purse.034"] = {
		"A coin to use the grindstone at a forge. Cheapest care the edge will ever get, and the best.",
		"Part of it buys a turn at a smith's wheel. The edge has earned a proper grinding, not a touch-up by the roadside.",
	},
	["cls.warrior.quest_complete.w31.purse.035"] = {
		"takes the pay with a small frown, not an unhappy one: the look of someone already cutting it into portions.",
		"accepts the reward and goes quiet a moment, plainly sharing it out in {g:his|her} head among smith, cook and trainer.",
	},
	["cls.warrior.quest_complete.w31.purse.036"] = {
		"I could have asked for more. Some work you take at whatever it pays, because leaving it undone would cost somebody else.",
		"Not much, for what it was. Some jobs are priced by what the asker has, not by what they're worth.",
	},
	["cls.warrior.quest_complete.w31.purse.037"] = {
		"Is it rude to ask where the cheapest smith is? I'm asking anyway.",
		"One more thing: who mends armor cheapest around here? Asking for my purse.",
	},
	["cls.warrior.quest_complete.w31.purse.038"] = {
		"Rich for exactly as long as it takes to reach an anvil. Never been rich longer.",
		"For a short walk I'm a person of means. Then I meet the smith.",
	},
	["cls.warrior.quest_complete.w31.purse.039"] = {
		"touches a frayed strap at {g:his|her} shoulder, then the new weight in {g:his|her} purse, and nods as if the two had agreed.",
		"glances at a split rivet on {g:his|her} pauldron and gives the purse a short pat, the problem already paid for.",
	},
	["cls.warrior.quest_complete.w31.purse.040"] = {
		"There's a weapon master who'll teach a new kind of weapon for a fee. This might cover the lesson, if I eat lightly.",
		"Saving toward a new weapon skill. The masters ask a fee for it, and they're right to: half a lesson is a dangerous thing.",
	},
	["cls.warrior.quest_complete.w31.purse.041"] = {
		"Before any gear, something hot in my belly. Fighting on an empty stomach is a mistake I make only once a week.",
		"The reward can wait. I'm hungry enough to eat the reward.",
	},
	["cls.warrior.quest_complete.w31.purse.042"] = {
		"Merchants buy cheap and sell dear, and I've stopped minding. A fair trade is something I only expect from steel.",
		"Whatever I sell this for will be an insult. I'll take the insult. It still buys bread.",
	},
	["cls.warrior.quest_complete.w31.purse.043"] = {
		"I pay the smith before the innkeeper. A soft bed won't help if the armor gives out in the next fight.",
		"Smith first, bed second. I can sleep in a ditch; I can't fight in a broken chest piece.",
	},
	["cls.warrior.quest_complete.w31.purse.044"] = {
		"Coin's welcome. If there's a hot bowl going spare, though, I'd not say no to that either.",
		"My thanks. You wouldn't have a crust of something to go with it? Fighting gives a body an appetite.",
	},
	["cls.warrior.quest_complete.w31.purse.045"] = {
		"murmurs a short list to {g:himself|herself} as the pay changes hands: a strap, a rivet, a loaf, a lesson.",
		"ticks off on gloved fingers not coins but needs: the boots, the belt, the trainer, a meal.",
	},
	["cls.warrior.quest_complete.w31.purse.046"] = {
		"Some pay I'd hand back if I could make the fight go differently. This isn't that kind. Good.",
		"There's coin that sits heavy and coin that sits light. This sits light, and I'm glad of it.",
	},
	["cls.warrior.quest_complete.w31.tauren.001"] = {
		"The elders say a deed stays the tribe's until it's told aloud at a fire. This one I'll leave with the tribe; it's not worth a telling.",
		"Tauren tell their deeds at the fire, the elders say, so the tribe can weigh them. This one would barely tip the scale. I'll let it go untold.",
	},
	["cls.warrior.quest_complete.w31.tauren.002"] = {
		"The Earth Mother keep your path smooth. Mine was rough, but it got me here.",
		"Walk gently. The Earth Mother notices how we tread, they say on the plains.",
		"May the Earth Mother see your work go well, as she saw mine.",
	},
	["cls.warrior.quest_complete.w31.tauren.003"] = {
		"bows {g:his|her} great head until the horns dip low, a slow courtesy that takes a moment to finish.",
		"straightens a braid in {g:his|her} mane with two thick fingers, as though tidying up after the work.",
		"lets out a long breath through wide nostrils, and the sound is something between a sigh and a laugh.",
	},
	["cls.warrior.quest_complete.w31.tauren.004"] = {
		"A tauren hunter leaves nothing of the kill to rot; the hide, the bone, the meat all go somewhere. I try to finish a task the same way, with nothing left lying about.",
		"Use the whole of the kill, the hunters of Mulgore teach. Use the whole of the work, then: every scrap of it finished, nothing wasted on the ground.",
	},
	["cls.warrior.quest_complete.w31.tauren.005"] = {
		"Thunder Bluff teaches that strength is for lending. Consider mine lent.",
		"On the bluffs they say a strong back belongs partly to whoever needs it. You needed it.",
	},
	["cls.warrior.quest_complete.w31.tauren.006"] = {
		"The braves on Hunter Rise say a job ends when the tools are back in their place, not before. Let me set mine right first; then it's finished.",
		"Not finished until the weapon's put up, the braves of Hunter Rise say. There. Now it is.",
	},
	["cls.warrior.quest_complete.w31.tauren.007"] = {
		"You kept your side and I kept mine. The elders in Mulgore would call that a clean trade.",
		"Both ends kept. On the plains that's how a bargain earns its name.",
		"Fair on both sides. A tauren asks no more than that of any deal.",
	},
	["cls.warrior.quest_complete.w31.tauren.008"] = {
		"rests the weapon across {g:his|her} broad shoulders, both wrists hooked over it, and stands like that awhile, unhurried.",
		"sets the weapon down against {g:his|her} leg and claps two great hands together once, a sound like a log splitting.",
		"works a stiff shoulder in a slow circle, the great joint grinding faintly like a millstone.",
	},
	["cls.warrior.quest_complete.w31.tauren.009"] = {
		"Earth Mother, this was small, but it was done in your sight. I hope that's the part you count.",
		"The Earth Mother sees small work as clearly as great, the elders teach. I'd like that to be true; most of mine is small.",
		"If the Earth Mother weighs deeds, this one is a pebble. Still, a plain is made of pebbles, the elders say.",
	},
	["cls.warrior.quest_complete.w31.tauren.010"] = {
		"If anyone asks who did it, say a tauren. My people don't need it to be more than that.",
		"No need to remember my name. Remember the tribes; they're who taught me to finish things.",
	},
	["cls.warrior.quest_complete.w31.troll.001"] = {
		"Good mojo on this one. Ask the loa if you don't believe me.",
		"The loa were watching, I think. They like a job with no shortcuts.",
		"Clean work. The spirits will have nothing to laugh at.",
	},
	["cls.warrior.quest_complete.w31.troll.002"] = {
		"Witch doctors say a troll owes the loa a little something when a job goes right. I have half a crust and a good grin. They can have the grin.",
		"Something for the loa, then, the way the witch doctors tell it. I'll spare a moment of quiet. It costs me more than coin would.",
	},
	["cls.warrior.quest_complete.w31.troll.003"] = {
		"grins wide enough to bare both tusks, and lets the grin do the thanking.",
		"laughs once, low and pleased, a sound that starts somewhere deep in the long frame.",
		"drums two fingers against a tusk, a small dry tapping, and seems satisfied with the tune.",
	},
	["cls.warrior.quest_complete.w31.troll.004"] = {
		"Sen'jin saw a green-skinned stranger in a vision, the elders say, and the tribe followed it into the Horde. Every errand I close is a small proof the vision was right.",
		"The tribe came this far on one old witch doctor's vision. Tasks like this are how the rest of us keep up our end of it.",
	},
	["cls.warrior.quest_complete.w31.troll.005"] = {
		"Done the Darkspear way: no fuss, no tricks, and a smile at the end.",
		"That's a Darkspear job. Quick, quiet, and nobody had to ask twice.",
	},
	["cls.warrior.quest_complete.w31.troll.006"] = {
		"Zalazane sits on the Echo Isles with his witchery and his puppets. A task finished out here is one more thing he'll never get his hands on.",
		"On the Echo Isles the mad witch doctor is still counting his slaves. I'm counting finished jobs. I like my count better.",
		"Zalazane's puppets don't finish anything; they just shamble. A free troll finishes the work and walks off laughing. That's the difference I keep.",
	},
	["cls.warrior.quest_complete.w31.troll.007"] = {
		"Keep the thanks. A troll remembers who dealt fair, and you did. That's worth more.",
		"No need for thanks. I'll remember you dealt straight with me. Trolls keep that kind of list.",
	},
	["cls.warrior.quest_complete.w31.troll.008"] = {
		"spins the weapon a half turn in one long hand, catches it without a glance, and slings it back into place.",
		"scratches behind one long ear with the haft of the weapon, eyes half closed in plain contentment.",
		"lets the weapon hang loose from a long arm, nearly to the ground, and sways it gently like a fishing line.",
	},
	["cls.warrior.quest_complete.w31.troll.009"] = {
		"A troll who can't laugh once the work is over is still doing it in the head, the elders say. So I laugh a little, and put it down.",
		"Laugh when it's finished, the elders say, or the work follows you home. I give it a short one, just enough.",
		"Trolls laugh at the end of a job, the old ones in Sen'jin say, so the job knows it's over. Mine was a quiet laugh. It'll do.",
	},
	["cls.warrior.quest_complete.w31.troll.010"] = {
		"The Darkspear pay their way in the Horde. Here's a bit of mine paid.",
		"Vol'jin's people earn their place. Count this toward it.",
	},
	["cls.warrior.victory.w31.company.001"] = {
		"Whoever was throwing things past my ear: good aim. Keep it exactly that good.",
		"Lovely work at the back. Next time, a hand's width further from my head.",
		"Good aim back there. Keep it off my ears.",
	},
	["cls.warrior.victory.w31.company.002"] = {
		"The healer hasn't said a word since it ended. That's how I know it was close.",
		"Look at whoever kept us standing, not at the foe. Their face tells the truth about a fight.",
		"The healer's gone quiet. That tells me more than any wound.",
	},
	["cls.warrior.victory.w31.company.003"] = {
		"Ah, there you are. Lovely of you to turn up for the last bit.",
		"And out of nowhere, our friend from the shadows. Good view from there?",
		"Late, but present. I'll count it.",
	},
	["cls.warrior.victory.w31.company.004"] = {
		"We were a wall full of gaps, and nobody let the gaps show. That's all a line ever is.",
		"Nobody sure of anyone, and still it held. Lines are odd that way.",
		"A line is only people deciding not to step back.",
	},
	["cls.warrior.victory.w31.company.005"] = {
		"stays on {g:his|her} feet while the casters sit down to drink, facing the way the next trouble would come.",
		"stands between the resting casters and the open ground, weapon low.",
	},
	["cls.warrior.victory.w31.company.006"] = {
		"My rage drains in moments and comes back with the next fight. The casters have to sit for theirs. Odd trade, mine.",
		"Empty already, and ready. The back row needs a long sit first.",
	},
	["cls.warrior.victory.w31.company.007"] = {
		"Good. All of you. I mean it, and I won't say it twice.",
		"Well done, every one of you. Remember I said so; it's rare.",
		"Good work, the lot of you. Truly.",
	},
	["cls.warrior.victory.w31.company.008"] = {
		"Next time someone starts before my signal, they can hold the thing up too.",
		"Whoever went early: lovely enthusiasm. Wait for me anyway.",
	},
	["cls.warrior.victory.w31.company.009"] = {
		"holds a hand out to whoever ended up on the ground, and pulls hard.",
		"helps a fallen companion back up, then acts as though nothing happened.",
		"drags a companion upright by the wrist and steadies them a moment.",
	},
	["cls.warrior.victory.w31.company.010"] = {
		"Whatever reached the back row got there through me. That's the only way I know to read a group fight.",
		"If anything touched the healer, it passed me first. That's my tally.",
	},
	["cls.warrior.victory.w31.company.011"] = {
		"If that beast belongs to one of you, tell it from me: well fought.",
		"If anyone brought an animal along, it held better than some people I've grouped with.",
	},
	["cls.warrior.victory.w31.company.012"] = {
		"raises a fist toward the back of the group, a plain and silent thanks.",
		"gives the back row a slow nod, the kind the front line keeps for the ones it never sees working.",
		"lifts the weapon toward the back row, a short thanks.",
	},
	["cls.warrior.victory.w31.company.013"] = {
		"You fight well. Don't let it go to your head; I fight better.",
		"Not bad, for someone standing next to me. Next one, try to keep up.",
		"Fine fighting. Mine was better, but fine.",
	},
	["cls.warrior.victory.w31.company.014"] = {
		"My flank stayed clear and I never looked to see who kept it. I'll ask.",
		"There was a weapon working at my shoulder, and I trusted it without looking. Strange gift, that.",
	},
	["cls.warrior.victory.w31.company.015"] = {
		"Sit, drink, do whatever it is you do. I'll stand here looking dangerous.",
		"Go on, rest. Somebody has to stand about looking fierce, and I've the face for it.",
		"Take your time. I'm the only one here who doesn't need to sit.",
	},
	["cls.warrior.victory.w31.company.016"] = {
		"If there's a mage among us: next time, warn me about the sheep. I nearly hit it twice.",
		"Whoever turned one into a sheep: it looked so harmless I almost apologized to it.",
		"Mage, if we have one: mind the sheep. I nearly swung at it.",
	},
	["cls.warrior.victory.w31.company.017"] = {
		"In a group I'm the door, not the bolt. Somebody else does the locking. Suits me.",
		"My work was being hit and staying interesting. The finishing went to others, and that's how it should go.",
		"I'm the door. Someone else bolts it. Fair enough.",
	},
	["cls.warrior.victory.w31.company.018"] = {
		"Back row, are you whole? Speak up. Don't just wave.",
		"You at the back: in one piece? Words, please, not a thumb.",
		"Rear, report. Anyone hurt?",
	},
	["cls.warrior.victory.w31.company.019"] = {
		"walks back to the rear of the group, and only there lets the weapon hang loose.",
		"goes to stand among the ones who were behind, as if the front were a place one has to leave on purpose.",
	},
	["cls.warrior.victory.w31.company.020"] = {
		"The front of a group is lonely work done in a crowd. You never see the ones saving you.",
		"Out in front I can't see a single one of them. Afterward is the first time I get to look at who I fought with.",
		"Up front, I never see who's saving me. Now I look.",
	},
	["cls.warrior.victory.w31.company.021"] = {
		"Next time something starts burning on the ground, step out of it. All of you. Me included.",
		"A rule for the next one: if the floor glows, leave it.",
	},
	["cls.warrior.victory.w31.company.022"] = {
		"If there's another warrior in this group, I was counting their blows too. I'm not proud of that.",
		"Two fighters up front, and some small part of me kept score the whole time.",
		"If another fighter stood with me, some petty part of me counted.",
	},
	["cls.warrior.victory.w31.company.023"] = {
		"A warrior's thanks, for all of you: I'll go in first next time too.",
		"My thanks, such as they are: the next one hits me before it hits you.",
	},
	["cls.warrior.victory.w31.company.024"] = {
		"knocks the flat of the weapon against a companion's, a short clatter of thanks between fighters.",
		"taps steel to a companion's steel and moves on without a word.",
	},
	["cls.warrior.victory.w31.company.025"] = {
		"Let them talk about whoever healed and whoever burned and whoever struck last. Front work isn't meant to be talked about.",
		"Nobody tells stories about the one who stood still and got hit. Good. Less to live up to.",
		"Stories go to the back row. The front gets the bruises.",
	},
	["cls.warrior.victory.w31.company.026"] = {
		"Who's hurt worst? Not me. I asked first.",
		"Right, injuries. Show me yours and I'll pretend I don't have any.",
		"Wounds, everyone. Mine don't count.",
	},
	["cls.warrior.victory.w31.company.027"] = {
		"points the weapon at a companion's torn sleeve until they look down and find the cut.",
		"nudges a companion's elbow and nods at the blood they hadn't noticed yet.",
		"taps a companion's arm and points at the cut they missed.",
	},
	["cls.warrior.victory.w31.company.028"] = {
		"keeps the weapon up until every companion has moved, at least a little.",
		"does not lower the guard until each of the others has stirred, one shoulder, one hand, anything.",
	},
	["cls.warrior.victory.w31.company.029"] = {
		"In most groups the last blow goes to someone else and the dents go to me. I've made peace with the split.",
		"Somebody else always gets the final word in a fight. I get the bruises that paid for it.",
		"The last blow is theirs, the dents mine. I signed up for that.",
	},
	["cls.warrior.victory.w31.company.030"] = {
		"To whoever was keeping us up: sorry for running ahead. I'd promise not to, but you'd laugh.",
		"Healer, sorry about the running. I'd swear it won't happen again, but we both know me.",
		"Sorry for rushing off. I'd promise better, but you'd laugh.",
	},
	["cls.warrior.victory.w31.company.031"] = {
		"Every piece held. That's all any plan ever asks.",
		"Each of you stood where you were needed. That's the whole secret, and nobody believes it.",
		"Each part did its job. That's the trick.",
	},
	["cls.warrior.victory.w31.company.032"] = {
		"pretends not to notice a companion's shaking hands, and stands just so, blocking the view.",
		"steps in front of a companion who needs a moment, broad enough to hide it.",
		"stands just so, hiding a companion's shaking hands from view.",
	},
	["cls.warrior.victory.w31.company.033"] = {
		"Well fought. There. I said it. Let's not make a habit of it.",
		"Fine, that was good work. Don't look at me like that; it slipped out.",
	},
	["cls.warrior.victory.w31.company.034"] = {
		"Somebody told me 'well held' and I didn't know what to do with my face.",
		"Praise from the group. I nodded like a post. I'll practice that, apparently.",
	},
	["cls.warrior.victory.w31.company.035"] = {
		"Next time, don't wake the ones sleeping off to the side. I've only the two arms.",
		"Let's keep the next one to a single invitation. I can't host the whole crowd.",
	},
	["cls.warrior.victory.w31.company.036"] = {
		"Strangers, some of them, and still I'd have stepped in front of any blow meant for them. Groups are strange.",
		"Half of you I hardly know. I'd stand in front of all of you anyway.",
	},
	["cls.warrior.victory.w31.company.037"] = {
		"trades a tired look with another fighter of the group, the look of two people who did the same ugly job.",
		"exchanges a nod with whoever else fought up close, short as a receipt.",
	},
	["cls.warrior.victory.w31.company.038"] = {
		"If anyone was giving orders, I didn't hear a word. Seems it worked anyway.",
		"Whoever was calling it out: I caught none of it and did fine. Keep calling, though.",
		"Orders? Didn't hear one. Worked anyway, apparently.",
	},
	["cls.warrior.victory.w31.company.039"] = {
		"When the ones at the back sit down, I stand a little straighter. That's the arrangement. I like it.",
		"They sit, I stand. Nobody ever agreed to it out loud.",
	},
	["cls.warrior.victory.w31.company.040"] = {
		"Good front. Good back. Good everything in between.",
		"Front, back and middle, all of it sound. Nicely done.",
		"No weak spot anywhere. Lovely.",
	},
	["cls.warrior.victory.w31.company.041"] = {
		"rolls {g:his|her} shoulders and steps back to the head of the group, as if the order had never been broken.",
		"takes up the lead again without being asked.",
	},
	["cls.warrior.victory.w31.company.042"] = {
		"Everyone in that fight was cleverer than me. I was only harder to move. Some fights, that's the clever part.",
		"The clever work happened behind me. Mine was being furniture nobody could shift.",
		"They were the clever ones. I was the one who wouldn't move.",
	},
	["cls.warrior.victory.w31.company.043"] = {
		"You count yours, I'll count mine. Loser carries the spare gear.",
		"Tallies, please. Whoever comes up short buys the first round.",
	},
	["cls.warrior.victory.w31.company.044"] = {
		"Every glance back at the casters costs me a little up front. I'd pay it again.",
		"I kept checking over my shoulder. A bad habit in a fight. The best one I have, in a group.",
		"Looking back at the casters costs me up front. Worth it.",
	},
	["cls.warrior.victory.w31.company.045"] = {
		"sets the weapon's point to the ground and waits there until the whole group has gathered close.",
		"rests the weapon point down and waits for the others to come to it.",
	},
	["cls.warrior.victory.w31.company.046"] = {
		"Stay behind me. I mean in general, not only in fights.",
		"Same arrangement next time: me in front, you alive.",
	},
	["cls.warrior.victory.w31.company.047"] = {
		"The fury's already gone and the others are still talking fast. I'm always the first to go quiet.",
		"They're buzzing. I'm empty. Rage leaves faster than whatever keeps them going.",
		"Everyone's still loud. My fury left first, as usual.",
	},
	["cls.warrior.victory.w31.company.048"] = {
		"Whoever kept us patched: drink, sit, complain about me. You've earned all three.",
		"Healer, sit down. I'll stand guard over your complaining.",
	},
	["cls.warrior.victory.w31.company.049"] = {
		"tugs a companion's slipped strap back into place without asking, the way one fixes a friend's collar.",
		"fixes a companion's twisted buckle in passing, without a word.",
	},
	["cls.warrior.victory.w31.company.050"] = {
		"If one of us is down, the win can wait. All of it can wait.",
		"Before I call it won, I need every one of them on their feet. Until then it's only over.",
	},
	["cls.warrior.victory.w31.company.051"] = {
		"I took most of the hits and none of the credit. As agreed. Lovely arrangement.",
		"Don't thank me all at once. Actually, do. I could use the noise.",
	},
	["cls.warrior.victory.w31.company.052"] = {
		"With people behind me, I'm braver than I have any right to be. Alone I'd have stepped back twice.",
		"Courage is easier with a crowd to guard. I'm not ashamed to say so, inside my own head.",
		"I'm braver with people behind me. I won't say it aloud.",
	},
	["cls.warrior.victory.w31.company.053"] = {
		"grins at the nearest companion, the wide, foolish grin of someone who just got away with something.",
		"catches a companion's eye and laughs once, short and surprised.",
		"grins at the nearest companion like someone who got away with it.",
	},
	["cls.warrior.victory.w31.company.054"] = {
		"That's what a line looks like when nobody breaks it. Remember the feeling.",
		"Nobody gave way. Hold on to that; it's rarer than you'd think.",
		"Nobody broke. Keep that.",
	},
	["cls.warrior.victory.w31.company.055"] = {
		"I'm never afraid for myself in a group. Only for the ones I can't see behind me. It doesn't go away when it's over.",
		"The fear in a group fight isn't mine. It belongs to the back row, and I carry it for them.",
		"My fear in a group is for the ones behind me. Never for me.",
	},
	["cls.warrior.victory.w31.company.056"] = {
		"Before anyone starts picking through things: I want the dull bits. The straps, the buckles. Nobody fights me for those.",
		"Divide it however you like. Just leave me anything that buckles.",
	},
	["cls.warrior.victory.w31.company.057"] = {
		"turns {g:his|her} back to the group and faces outward, as if the fight had only moved somewhere else.",
		"keeps watching the way the foes came while the others catch up on each other.",
		"faces outward, away from the group, still on watch.",
	},
	["cls.warrior.victory.w31.company.058"] = {
		"Somebody kept something off my back I never saw coming. I'll buy them a drink without telling them why.",
		"A debt I can't name to someone I didn't see. Best kind. I'll pay it in the next fight.",
		"Someone covered my back. I'll repay it without asking who.",
	},
	["cls.warrior.victory.w31.company.059"] = {
		"Well stood, all. I'd fight beside this lot again.",
		"I'd take this company into worse than that. Gladly.",
		"Proud of this company. Don't tell anyone.",
	},
	["cls.warrior.victory.w31.company.060"] = {
		"The casters will want to talk about it. I want to sit on something that isn't a foe.",
		"Everyone's comparing notes. My notes say: ouch, then more ouch.",
	},
	["cls.warrior.victory.w31.company.061"] = {
		"leans close to the healer and says something too low to carry. Whatever it is, it earns a tired smile.",
		"crouches beside the one who kept the group standing and waits, saying nothing, until they're ready.",
		"says something quiet to the healer that earns a tired smile.",
	},
	["cls.warrior.victory.w31.company.062"] = {
		"Somebody walk me through what the clever ones did back there. From the front, it looked like a tavern brawl with lights.",
		"From where I stood, the back row was flashes and noise. Was there a plan?",
	},
	["cls.warrior.victory.w31.company.063"] = {
		"I learn a group by its first fight. This one leans left and trusts too easily. I can work with that.",
		"Now I know how they move. Next time I'll stand half a step closer to the quiet one.",
		"One fight in, and I know how this group leans. Useful.",
	},
	["cls.warrior.victory.w31.company.064"] = {
		"Ha! Did you feel that? That's a group that knows its business.",
		"That, all of you, is how it's meant to sound.",
		"Hear that quiet? We made it.",
	},
	["cls.warrior.victory.w31.company.065"] = {
		"shoots a look at whichever companion started the fight early, and holds it a little too long.",
		"fixes a long, flat stare on the one who pulled, then sighs and lets it go.",
		"gives the early starter a long, flat look.",
	},
	["cls.warrior.victory.w31.company.066"] = {
		"The quiet one at the back did more than anyone. They'll never say so. I'll say it for them, later, to someone.",
		"The one who talks least did the most. I've seen it happen in every group I've stood in front of.",
		"The quiet ones always do the most. This group's no different.",
	},
	["cls.warrior.victory.w31.company.067"] = {
		"Nobody lean on me for a moment. I'm holding up more than it looks.",
		"Give me room. If anyone pats my shoulder I'll fold like a tent.",
	},
	["cls.warrior.victory.w31.company.068"] = {
		"thumps a companion on the back, hard enough to rattle armor, which among fighters means well done.",
		"claps the nearest fighter on the shoulder guard, once, loud.",
	},
	["cls.warrior.victory.w31.company.069"] = {
		"Nobody died, nobody blamed me, and someone said my name in a nice tone. Best group I've had.",
		"No one shouting at me afterward. In some groups that counts as love.",
	},
	["cls.warrior.victory.w31.company.070"] = {
		"Rest up. When you're ready, I'll go first. I'm ready now.",
		"Tell me when. I'll be out front before you've stood up.",
		"Sit. I'll lead off when you're up.",
	},
	["cls.warrior.victory.w31.fallen.001"] = {
		"rests a hand on the still flank a moment, then rises.",
		"crouches beside the fallen animal and keeps a hand on its flank until the last twitching stops.",
	},
	["cls.warrior.victory.w31.fallen.002"] = {
		"I walked into its ground. It did what anything would.",
		"It wasn't hunting me. I was simply where it lived, and it said so the only way it knew.",
		"Territory, nothing more. It drew a line and I crossed it, and it paid for being right about where the line ran.",
	},
	["cls.warrior.victory.w31.fallen.003"] = {
		"Its gear is patched in places. Somebody once took the time.",
		"Mended straps, a knot tied twice for luck. It had habits, like me. Had.",
	},
	["cls.warrior.victory.w31.fallen.004"] = {
		"glances over the fallen foe's kit with a craftsman's frown.",
		"studies the fallen foe's gear the way a smith might, judging the work.",
		"looks over what the fallen foe carried, buckle by buckle, as if reading a letter in a hand {g:he|she} half knows.",
	},
	["cls.warrior.victory.w31.fallen.005"] = {
		"Under the rot there's a person's shape. I try not to go looking.",
		"Somebody's neighbor, once, before whatever raised it. The rot leaves just enough to guess at.",
	},
	["cls.warrior.victory.w31.fallen.006"] = {
		"Lie down for good this time.",
		"Lie still. Nobody gets to pull you up again, not while I'm near.",
		"Back down you go. Stay there, and let the ground keep you.",
	},
	["cls.warrior.victory.w31.fallen.007"] = {
		"scatters the remains with a boot, so nothing can gather them up.",
		"scrapes a gray, clinging dust off {g:his|her} gloves, the kind only the long dead leave behind.",
	},
	["cls.warrior.victory.w31.fallen.008"] = {
		"A sour stink hangs where it fell. That's all a demon leaves.",
		"The air still tastes wrong where it went down. I'll stand somewhere else.",
	},
	["cls.warrior.victory.w31.fallen.009"] = {
		"nudges what's left of the elemental with a boot, half expecting it to rise.",
		"watches the last of the elemental settle into stillness, and waits a while longer to be sure it means it.",
	},
	["cls.warrior.victory.w31.fallen.010"] = {
		"measures the fallen giant with a long look, end to end.",
		"walks the length of the fallen giant once, slowly, the way one paces off a field before buying it.",
	},
	["cls.warrior.victory.w31.fallen.011"] = {
		"pockets a loose scale without quite deciding to.",
		"picks a shed scale off {g:his|her} armor and turns it over, as though it might say something.",
	},
	["cls.warrior.victory.w31.fallen.012"] = {
		"listens to the machine's last ticking until it stops.",
		"waits beside the broken machine while something inside it whirs, slows and finally gives up.",
	},
	["cls.warrior.victory.w31.fallen.013"] = {
		"stands over the fallen champion a long moment, unsmiling.",
		"looks down at the great foe for a long while, as if fixing its size in memory before it shrinks in the telling.",
	},
	["cls.warrior.victory.w31.fallen.014"] = {
		"stares at the fallen foe like a sum that came out wrong.",
		"looks from the fallen foe to {g:his|her} own hands and back, as though neither quite explains the other.",
	},
	["cls.warrior.victory.w31.fallen.015"] = {
		"Won, and it cost nearly everything. Nearly.",
		"It took most of me with it. I'm keeping the rest, thank you.",
		"The price was steep. I paid it standing, at least.",
	},
	["cls.warrior.victory.w31.fallen.016"] = {
		"You nearly had me. Tell no one.",
		"A close thing. Closer than I'd admit to anyone who asked.",
		"That was nearer than I like. Well done, you. Badly done, me.",
	},
	["cls.warrior.victory.w31.fallen.017"] = {
		"stays upright over the fallen foe through sheer refusal.",
		"looks down at the fallen foe and then at {g:his|her} own wounds, as if comparing two tellings of the same story.",
	},
	["cls.warrior.victory.w31.fallen.018"] = {
		"turns toward {target} and fixes its shape in memory.",
		"takes one last look at {target}, the way one reads a name off a stone before walking on.",
	},
	["cls.warrior.victory.w31.fallen.019"] = {
		"Someone may wonder where {target} went.",
		"Somebody, somewhere, will miss {target}. I hope they never learn who to blame.",
	},
	["cls.warrior.victory.w31.fallen.020"] = {
		"It looks smaller now. They always do, once nothing is holding them up.",
		"Lying there, it's just a shape on the ground. A moment ago it was the whole world.",
	},
	["cls.warrior.victory.w31.fallen.021"] = {
		"Where was it going before it met me? Nobody will ever know now, least of all me.",
		"It had somewhere to be, I suppose. Everything does. It never got there.",
	},
	["cls.warrior.victory.w31.fallen.022"] = {
		"looks at what lies there for a while, without any expression at all.",
		"stands looking down at the fallen foe, face closed, as though waiting to feel something that hasn't arrived.",
		"lets the silence settle over what lies there before moving at all.",
	},
	["cls.warrior.victory.w31.fallen.023"] = {
		"Alive and angry a moment ago. Now it's just in the way.",
		"A moment ago it was the most important thing in my life. Now I'll step over it.",
	},
	["cls.warrior.victory.w31.fallen.024"] = {
		"I wonder what I looked like to it. Something terrible, I hope.",
		"From where it stood I must have been a wall of iron and noise. Good. That's the idea.",
	},
	["cls.warrior.victory.w31.fallen.025"] = {
		"Lie easy. The quarrel's done.",
		"No more quarrel between you and me. Lie there in peace.",
		"Be still now. You've nothing left to prove to me.",
	},
	["cls.warrior.victory.w31.fallen.026"] = {
		"prods the fallen foe with the weapon's tip, twice, to be thorough.",
		"nudges the fallen foe with a boot and watches for the smallest stir before turning away.",
	},
	["cls.warrior.victory.w31.fallen.027"] = {
		"Someday something will look down at me like this. I hope it takes a moment.",
		"One day it'll be me lying there and some stranger standing. Let them be as quiet as I am now.",
	},
	["cls.warrior.victory.w31.fallen.028"] = {
		"murmurs something over the fallen foe, too low for anyone to catch.",
		"says a few quiet words over what lies there, whatever words a warrior keeps for this.",
	},
	["cls.warrior.victory.w31.fallen.029"] = {
		"It made a low sound the whole fight. I only notice it now that it's stopped.",
		"Odd, what you hear afterward. The foe's last noise keeps ringing after the foe has quit.",
	},
	["cls.warrior.victory.w31.fallen.030"] = {
		"crouches for a closer look at the fallen foe, now that it can be done safely.",
		"kneels by the fallen foe and studies it at last, without the hurry of the fight.",
	},
	["cls.warrior.victory.w31.fallen.031"] = {
		"It was doing what it was made to do. So was I. That's the sad part.",
		"Made to fight, that one, and I was trained to. Neither had much say in where that led.",
	},
	["cls.warrior.victory.w31.fallen.032"] = {
		"turns a slow circle over the fallen foe, making sure it came alone.",
		"scans the ground around the fallen foe for others of its kind, weapon low but ready.",
	},
	["cls.warrior.victory.w31.fallen.033"] = {
		"Whatever takes you now, I hope it's kind.",
		"Go wherever your sort goes. I'll not be following for a while.",
	},
	["cls.warrior.victory.w31.fallen.034"] = {
		"Sorry it came to this. It usually does.",
		"I'd have let you be, if you'd let me. Too late for either now.",
		"Never wanted this one. Not that it matters now.",
	},
	["cls.warrior.victory.w31.fallen.035"] = {
		"It never knew my name, and I never knew its. Fair trade.",
		"Two strangers, one fight, no introductions. That's how most of them go.",
	},
	["cls.warrior.victory.w31.fallen.036"] = {
		"straightens the fallen foe into some kind of order, briskly, then stands.",
		"takes a moment to lay the fallen foe out less awkwardly, a rough decency done quickly and without fuss.",
	},
	["cls.warrior.victory.w31.fallen.037"] = {
		"Something that fought so hard shouldn't go so still.",
		"It's the stillness I never get used to. All that fury, and then a thing that doesn't move.",
	},
	["cls.warrior.victory.w31.fallen.038"] = {
		"Someone will find it later. I hope it's no one who loved it.",
		"Whatever finds it next, a scavenger or its own kin, I'd rather not be here to see.",
	},
	["cls.warrior.victory.w31.fallen.039"] = {
		"addresses a few dry words to the fallen foe, as if finishing an argument.",
		"mutters something unkind at the fallen foe, then something kinder, then shrugs and leaves it there.",
	},
	["cls.warrior.victory.w31.fallen.040"] = {
		"It fought like something with a reason. I'd give a lot to know what it was.",
		"There was purpose in how it fought, more than hunger or orders. It took that reason down with it.",
	},
	["cls.warrior.victory.w31.fallen.041"] = {
		"Easy. It's over. Nothing hurts where you've gone.",
		"Hush, now. Whatever pain you had stays here with me.",
		"Shh. All done. Nothing more to fight.",
	},
	["cls.warrior.victory.w31.fallen.042"] = {
		"rests a boot on the fallen foe, then thinks better of it.",
		"plants a foot on the fallen foe like a hunter in an old painting, holds it there a moment, and steps off looking faintly embarrassed.",
	},
	["cls.warrior.victory.w31.fallen.043"] = {
		"I'll forget this one by the next fight. It deserved better, maybe.",
		"In a few days it'll blur into all the others. I'm sorry for that, a little.",
	},
	["cls.warrior.victory.w31.fallen.044"] = {
		"lets a pinch of dust fall over the fallen foe, a burial made small.",
		"scoops a little grit from the ground and sprinkles it over what lies there, the smallest burial anyone could give.",
	},
	["cls.warrior.victory.w31.fallen.045"] = {
		"Somebody ought to tidy this up. Not me, mind.",
		"I'll leave the tidying to whoever's paid to do it.",
		"The mess is yours to keep. I'm only passing through.",
	},
	["cls.warrior.victory.w31.fallen.046"] = {
		"It leaves so little: a scuff on the ground, an ache in my arm, a story nobody asked for.",
		"When it's over, a foe comes down to so little. A scuff, an ache, a tale.",
	},
	["cls.warrior.victory.w31.fallen.047"] = {
		"takes in the fallen foe with one slow look, as if writing it in a ledger.",
		"studies the fallen foe the way a clerk reads a column, then nods once and moves on.",
	},
	["cls.warrior.victory.w31.fallen.048"] = {
		"Go on. You don't have to fight anymore.",
		"Nothing left to guard, nothing left to hunt. Go easy.",
	},
	["cls.warrior.victory.w31.kit.001"] = {
		"runs a thumb along the edge, not across it, and stops at a nick that was not there before.",
		"finds a fresh nick by touch alone and presses a thumbnail into it.",
	},
	["cls.warrior.victory.w31.kit.002"] = {
		"A nick deep enough to catch a fingernail. The whetstone can take that out; anything deeper is a smith's job.",
		"It catches the nail. Whetstone work, not smith work. Fine.",
	},
	["cls.warrior.victory.w31.kit.003"] = {
		"turns the weapon slowly, bending close to the haft to look for the hairline crack {g:he|she} always fears.",
		"knocks the haft twice with a knuckle and listens, the way a cooper listens to a barrel.",
		"bends the haft gently across a knee, feeling for give that should not be there.",
	},
	["cls.warrior.victory.w31.kit.004"] = {
		"The weapon head's still snug. Lovely. Something went right.",
		"No wobble in the head. Whoever fitted it, I owe them a kind word.",
	},
	["cls.warrior.victory.w31.kit.005"] = {
		"balances the weapon across two fingers at the guard, waiting to feel whether the fight has shifted its weight.",
		"rests the weapon on an open palm and waits to see where it settles.",
	},
	["cls.warrior.victory.w31.kit.006"] = {
		"It sits wrong in the hand. Not by much. Enough to miss by that much next time, if I leave it.",
		"The balance moved a finger's width. I can feel it even if I can't see it.",
		"Something shifted in the weapon. The hand knows before the eye does.",
	},
	["cls.warrior.victory.w31.kit.007"] = {
		"gives the pommel a firm quarter turn, testing whether it has worked loose.",
		"wiggles the guard between finger and thumb, and grunts when it does not move.",
	},
	["cls.warrior.victory.w31.kit.008"] = {
		"Strap's gone clean through. A knot will hold it till a leatherworker sees it and laughs at me.",
		"Snapped strap. I'll tie it. It'll be ugly and it'll hold, which is a warrior's whole style.",
		"Torn through. Knotted. Ugly. Good enough to walk in.",
	},
	["cls.warrior.victory.w31.kit.009"] = {
		"fishes a length of cord from a pouch and lashes a torn strap back to its buckle, pulling the knot tight with {g:his|her} teeth.",
		"binds a severed strap with a scrap of cord: a quick, ugly, practiced knot.",
	},
	["cls.warrior.victory.w31.kit.010"] = {
		"A rivet gone from the shoulder piece. The rest will carry it, grumbling.",
		"Lost a rivet somewhere back there. I won't find it, and I'll spend a minute looking anyway.",
	},
	["cls.warrior.victory.w31.kit.011"] = {
		"crouches to pick a small bright rivet out of the dust, studies it, and pockets it like a coin.",
		"pats the ground where the fight was, hunting for something small that fell.",
	},
	["cls.warrior.victory.w31.kit.012"] = {
		"A dent in the chest piece is pressing on a rib. It'll have to be beaten out, and so will I, a little.",
		"A dent in the chest piece pokes me every time I twist.",
	},
	["cls.warrior.victory.w31.kit.013"] = {
		"The smith will whistle at this one. That long, slow whistle that means coin.",
		"Somewhere, a smith just felt a little richer and doesn't know why.",
	},
	["cls.warrior.victory.w31.kit.014"] = {
		"tugs the collar of {g:his|her} armor straight where the fight twisted it round.",
		"shrugs and twists until the armor sits square on the body again.",
	},
	["cls.warrior.victory.w31.kit.015"] = {
		"The padding under the armor is soaked. I'll smell of this fight for days.",
		"The quilting under the iron is wet through, and it'll stay that way until I can strip it off.",
	},
	["cls.warrior.victory.w31.kit.016"] = {
		"Boot lace snapped. Of course it did. The one piece of kit that cost the least.",
		"Boot lace broke. Every fight takes a tax, and this one picked the cheapest thing I own.",
	},
	["cls.warrior.victory.w31.kit.017"] = {
		"kneels to knot a broken lace together, leaving the boot laced one hole short.",
		"reties a snapped lace with a stubby knot and tests the boot with a stamp.",
	},
	["cls.warrior.victory.w31.kit.018"] = {
		"The pouch on my belt came open. Half my small things are somewhere back in the fight, and I mean to find every one.",
		"My belt pouch emptied itself while I had my hands full. Generous of it.",
	},
	["cls.warrior.victory.w31.kit.019"] = {
		"goes round the spot picking up the small things that fell: a buckle tongue, a coin, a chip of whetstone.",
		"gathers the odds and ends the fight shook loose and counts them into a pouch.",
	},
	["cls.warrior.victory.w31.kit.020"] = {
		"A tap on a stone and listen. A clean note, a sound weapon. A dull one, a long talk with a smith.",
		"It still rings true when I tap it. That's the sound I wanted.",
	},
	["cls.warrior.victory.w31.kit.021"] = {
		"You held, and not a crack in you. Good work, old iron.",
		"Still in one piece, this weapon and I. That's a partnership.",
		"Not a crack, not a wobble. I'll look after you properly at the next stop.",
	},
	["cls.warrior.victory.w31.kit.022"] = {
		"The weapon weighs what it weighed at the start. My arm disagrees, but my arm is lying.",
		"Funny: a haft doesn't put on weight in a fight, yet I'd swear this one has.",
	},
	["cls.warrior.victory.w31.kit.023"] = {
		"studies a set of parallel scratches raked across the armor, and counts the claws by them.",
		"traces the claw marks on the armor with a fingertip, groove by groove.",
	},
	["cls.warrior.victory.w31.kit.024"] = {
		"Scorched, soaked or pelted with pebbles, depending. My armor has a fuller life than most.",
		"That thing left its mark on the armor. I'll scrub it off and tell nobody.",
	},
	["cls.warrior.victory.w31.kit.025"] = {
		"scrapes something gray and clinging from the armor with the back of a knife, face set against the smell.",
		"wipes the grave dust off {g:his|her} gloves with slow, thorough distaste.",
	},
	["cls.warrior.victory.w31.kit.026"] = {
		"It bled oil all over my boots. Machines are rude even in defeat.",
		"Gear grease on everything I own. I'll be shining for days.",
	},
	["cls.warrior.victory.w31.kit.027"] = {
		"A seam has opened under the arm. Not the armor's fault; I asked it to stretch further than it was ever sewn for.",
		"Split seam under the arm. I reached too far, and the armor said so.",
	},
	["cls.warrior.victory.w31.kit.028"] = {
		"One finger of the glove is bent the wrong way, and I'm not sure the finger inside agrees.",
		"The glove's thumb is torn open. My thumb is fine. I'll take that trade.",
	},
	["cls.warrior.victory.w31.kit.029"] = {
		"loosens one arm guard to look at the skin underneath, then buckles it back without comment.",
		"lifts the rim of a bracer, peers under it, and straps it down again.",
	},
	["cls.warrior.victory.w31.kit.030"] = {
		"I smell like a smithy that's been in a brawl. Which is close enough to the truth.",
		"Leather, oil, iron and fight. As a perfume, nobody would buy it.",
	},
	["cls.warrior.victory.w31.kit.031"] = {
		"makes sure the weapon rides loose in its loop, then walks on.",
		"walks on with one hand resting on the weapon at {g:his|her} side, the way a traveler keeps a hand on a purse.",
	},
	["cls.warrior.victory.w31.kit.032"] = {
		"Edge sound, straps tight, boots laced. The kit's ready. I'll catch it up.",
		"Kit's fit to walk. The one wearing it will follow shortly.",
		"Buckled, knotted, laced. Now the legs.",
	},
	["cls.warrior.victory.w31.kit.033"] = {
		"New scratches on the haft. Give it a few more fights and I won't know which made which.",
		"Fresh marks in the wood. The weapon keeps a diary; I just can't read it.",
	},
	["cls.warrior.victory.w31.kit.034"] = {
		"picks a splinter out of the palm and another out of the grip, unsure which of the two is more annoying.",
		"plucks a splinter from the wooden grip with two fingernails and flicks it away.",
	},
	["cls.warrior.victory.w31.kit.035"] = {
		"gives the worst nick seven slow strokes of the whetstone, no more.",
		"touches up one nick with a few strokes of the whetstone, saving the proper work for a fire and a seat.",
	},
	["cls.warrior.victory.w31.kit.036"] = {
		"pulls off a glove, shakes the grit out of it, and works the fingers back in, careful as threading a needle.",
		"tips a glove upside down, knocks it against a knee, and puts it back on.",
	},
	["cls.warrior.victory.w31.kit.037"] = {
		"Iron held, leather held, and the knots held. I've nothing to hold against any of them.",
		"Every buckle did its duty. I can't say fairer than that of anyone.",
	},
	["cls.warrior.victory.w31.kit.038"] = {
		"works each plate joint of the arm through its full bend, listening for the scrape that means a plate has bent.",
		"flexes an armored elbow until the plates slide over each other cleanly again.",
	},
	["cls.warrior.victory.w31.kit.039"] = {
		"The plate pinched the inside of my elbow every time I struck. I'll have a neat little row of marks to show for it.",
		"Plate takes a bite of the elbow every fight. Small price. Still a price.",
	},
	["cls.warrior.victory.w31.kit.040"] = {
		"Something's rattling when I move. Either it's the armor or it's me, and I'd rather it was the armor.",
		"There's a new rattle somewhere in my kit. I'll hunt it down at the next sit.",
	},
	["cls.warrior.victory.w31.kit.041"] = {
		"tries to hang the weapon back in its loop, finds the leather torn, and carries it in hand for now.",
		"finds the weapon's carrying loop torn and settles for holding it.",
	},
	["cls.warrior.victory.w31.kit.042"] = {
		"Anything wet on the armor will be rust by the next stop if I leave it there.",
		"Rust is never in a hurry. It only waits for me to forget it.",
	},
	["cls.warrior.victory.w31.kit.043"] = {
		"I left that strap a hole loose when I put the armor on. The fight noticed before I did.",
		"Loose strap. Mine to blame: I rushed the dressing.",
	},
	["cls.warrior.victory.w31.kit.044"] = {
		"leans the weapon against the nearest solid thing, then, carefully, leans against the same thing.",
		"sets the weapon down with more care than {g:he|she} uses to sit down.",
	},
	["cls.warrior.victory.w31.kit.045"] = {
		"The weapon will likely outlast me. Some other hand will find these nicks one day and wonder.",
		"Iron keeps longer than arms do. I'm only borrowing it.",
	},
	["cls.warrior.victory.w31.kit.046"] = {
		"My boot sole has started to talk. It flaps at every step, as if it wants to tell everyone about the fight.",
		"Sole's coming off the boot. I'll be slapping down the road like a duck.",
	},
	["cls.warrior.victory.w31.kit.047"] = {
		"Whatever I carry for pulling, bow or gun or throwing axe, came through it uncracked.",
		"The thing I pull with is still whole. Good. I'll need it for the next one.",
	},
	["cls.warrior.victory.w31.kit.048"] = {
		"With a weapon in each hand, there's twice the mending after. Nobody mentions that part.",
		"Two weapons, two lots of nicks. Greedy things, the pair of them.",
	},
	["cls.warrior.victory.w31.kit.049"] = {
		"Hold still, buckle. Hold still. There.",
		"Now the real fight starts: me against this buckle.",
	},
	["cls.warrior.victory.w31.kit.050"] = {
		"Let me feel for cracks before I trust you with the next one.",
		"Hold on. You get looked over before I take a step.",
	},
	["cls.warrior.victory.w31.kit.051"] = {
		"Repairs. The word every warrior learns before \"victory\".",
		"There goes the purse, one dent after another.",
	},
	["cls.warrior.victory.w31.kit.052"] = {
		"Hm. That dent's new. And that one. That one I'm saying was there before.",
		"Fresh dents. I'll name them later, when I have the patience.",
	},
	["cls.warrior.victory.w31.kit.053"] = {
		"Whoever made this grip knew the trade. Not one slip, the whole fight.",
		"Good grip. It never moved in my hand. I'll think kindly of the maker.",
	},
	["cls.warrior.victory.w31.kit.054"] = {
		"Half my kit is crooked and the other half is missing. A proper win, then.",
		"Everything I wear needs a stitch, a strap or a smith.",
	},
	["cls.warrior.victory.w31.quarry.001"] = {
		"No hard feelings. You'd have eaten me, after all.",
		"Sorry about that. Mind, you started with the biting.",
		"You'd have made a meal of me. Call it even, then, and lie quiet.",
	},
	["cls.warrior.victory.w31.quarry.002"] = {
		"Keep your weapon. You used it well enough to keep it.",
		"I'll not take your steel. It's yours; you earned it fighting.",
	},
	["cls.warrior.victory.w31.quarry.003"] = {
		"Whoever trained you owes you a refund.",
		"Somebody taught you to hold that weapon, and they ought to be ashamed.",
		"You held that weapon like it owed you money. Badly, I mean.",
	},
	["cls.warrior.victory.w31.quarry.004"] = {
		"You came a long way to lose. Go home, if you can.",
		"All that menace, and you burn out like cheap tallow.",
		"Whatever summoned you wasted the effort.",
	},
	["cls.warrior.victory.w31.quarry.005"] = {
		"spits on the spot where the demon fell, and turns away.",
		"grinds a heel into the place where the demon went down, as if stamping out the last of a fire.",
	},
	["cls.warrior.victory.w31.quarry.006"] = {
		"No face to read, no eyes to watch. I fought it by the sound.",
		"I never knew where it was looking. Hard to respect a foe without a front, but I'll manage.",
	},
	["cls.warrior.victory.w31.quarry.007"] = {
		"I'll not bow to a heap. Even a heap that fought well.",
		"Back to being part of the world, then. Stay that way.",
		"Settle down. Whatever stirred you up has lost interest.",
	},
	["cls.warrior.victory.w31.quarry.008"] = {
		"I had to look up the whole fight. My neck is the sorest part of me.",
		"It fought from somewhere above my head. Now it lies at my feet, and it still takes up the view.",
	},
	["cls.warrior.victory.w31.quarry.009"] = {
		"Down like an oak. Slower than an oak, mind.",
		"Took a while to fall, didn't you? I could have sat down and watched.",
		"I'll need a ladder to tell that one properly.",
	},
	["cls.warrior.victory.w31.quarry.010"] = {
		"Even a small dragon fights like the world is owed to it.",
		"Whatever its size, it looked at me as though I were beneath it. It was wrong about that, at least.",
	},
	["cls.warrior.victory.w31.quarry.011"] = {
		"A dragon, and down. That one needs no polish in the telling.",
		"Scales and spite, all the way to the end. I'll not dress that one up.",
		"Dragon-blooded or not, it went the way of everything else.",
	},
	["cls.warrior.victory.w31.quarry.012"] = {
		"Nobody to blame, nobody to hate. Just bad work by a tinker somewhere.",
		"I've no quarrel with it. My quarrel's with whoever wound it up and left it running.",
	},
	["cls.warrior.victory.w31.quarry.013"] = {
		"Respect to the builder. None to the thing itself.",
		"Fine work, that. Shame it was aimed at me.",
		"Somebody's going to miss this contraption. Not me.",
	},
	["cls.warrior.victory.w31.quarry.014"] = {
		"That one had a reputation. I could feel it in every blow.",
		"Some foes are just foes. That one was a wall I had to take apart stone by stone.",
	},
	["cls.warrior.victory.w31.quarry.015"] = {
		"Big, mean and down. Somebody write that down.",
		"That was the one everyone warns about. Well. They can warn about something else now.",
		"They'll want proof. Tell them to come and look.",
	},
	["cls.warrior.victory.w31.quarry.016"] = {
		"I was afraid of that one. I'll keep that part to myself.",
		"Nobody needs to know how close that felt. It's down. Let that be the story.",
		"My hands are steady now. They weren't when it started, and that stays between me and them.",
	},
	["cls.warrior.victory.w31.quarry.017"] = {
		"Whoever raised that one so big has some explaining to do.",
		"Built like a gatehouse. Fell like one, too: slowly, and then all at once.",
	},
	["cls.warrior.victory.w31.quarry.018"] = {
		"Better than me, it was. I lasted longer. Those aren't the same thing.",
		"Stronger, faster, surer. And now it's on the ground, because none of those is the same as stubborn.",
	},
	["cls.warrior.victory.w31.quarry.019"] = {
		"You had me outclassed. Shame you couldn't make it stick.",
		"By rights that should have gone the other way. Lucky for me, rights don't fight.",
		"Better trained, better armed, and beaten. Odd day for you.",
	},
	["cls.warrior.victory.w31.quarry.020"] = {
		"Out of my weight, and I wore it down. Keep that. Use it later.",
		"It hit harder than anything should. I'll remember how I stayed under it, not how much it hurt.",
	},
	["cls.warrior.victory.w31.quarry.021"] = {
		"Above me, were you? Not from down there.",
		"You stood a head above me in every way but one. That one mattered.",
		"Look who's looking up now.",
	},
	["cls.warrior.victory.w31.quarry.022"] = {
		"It almost won. I'll hold it in better regard for that.",
		"A foe that nearly finishes you deserves to be remembered. I'll remember this one.",
	},
	["cls.warrior.victory.w31.quarry.023"] = {
		"Took enough out of me to fill a ditch. Wasn't enough.",
		"You wore me down to the last of it, and still you're the one lying there.",
	},
	["cls.warrior.victory.w31.quarry.024"] = {
		"{target}. That name stays with me.",
		"Rest easy, {target}. You gave me a proper fight.",
		"I'll carry the name {target} a while. You earned that.",
	},
	["cls.warrior.victory.w31.quarry.025"] = {
		"{target}. Was, anyway.",
		"So that was {target}. Bigger in the name than in the fight.",
	},
	["cls.warrior.victory.w31.quarry.026"] = {
		"So much for {target}.",
		"I expected more from something called {target}.",
	},
	["cls.warrior.victory.w31.quarry.027"] = {
		"It made me work for every inch. I won't pretend otherwise, not even in private.",
		"That one earned the fight it got. Some don't.",
		"Hard to the last. I'll think well of it, which is more than most get from me.",
	},
	["cls.warrior.victory.w31.quarry.028"] = {
		"You fought well. Someone should say so, and it falls to me.",
		"Well fought, whatever you were. I mean that.",
		"Hard fought. Rest knowing that.",
	},
	["cls.warrior.victory.w31.quarry.029"] = {
		"gives the fallen foe a short nod, as between equals.",
		"stays where the foe went down, weapon point turned to the ground, and gives it a short, level nod.",
		"turns the weapon's point toward the earth before the fallen foe, a small courtesy kept for the ones who fought hard.",
	},
	["cls.warrior.victory.w31.quarry.030"] = {
		"You started it. You might at least have finished it properly.",
		"Picked the fight, lost the fight. Short story, badly told.",
	},
	["cls.warrior.victory.w31.quarry.031"] = {
		"Low blows and a dirty trick. Didn't save you, did it?",
		"All that going for my knees. Fighting fair would have served you better.",
		"Dirty to the end. It didn't buy you a thing.",
	},
	["cls.warrior.victory.w31.quarry.032"] = {
		"It had no reason left to keep fighting, and it kept fighting. I know that kind.",
		"Past the point of sense, it kept at me. I'd like to think I'd do the same.",
		"No sense left in it, only stubbornness. I'd be a liar if I said I didn't admire it.",
	},
	["cls.warrior.victory.w31.quarry.033"] = {
		"Gone, one way or the other. Either way, not my problem now.",
		"Dead or fled, it's off my hands. I'm not fussy which.",
		"Fallen, fled or finished by someone else. The fight's over; that's the part I care about.",
	},
	["cls.warrior.victory.w31.quarry.034"] = {
		"Near the end it hesitated, just once. That was the whole fight, really.",
		"The other side always knows a moment before you do. I saw it know.",
	},
	["cls.warrior.victory.w31.quarry.035"] = {
		"Worth every bruise. I don't say that often.",
		"Now that was a fight. You'll get no complaint from me.",
		"Good foe. I'll not find many like that.",
	},
	["cls.warrior.victory.w31.quarry.036"] = {
		"You weren't worth the effort. I gave it anyway. Habit.",
		"Cheap tricks and a cheap ending. You chose both.",
	},
	["cls.warrior.victory.w31.quarry.037"] = {
		"walks past the fallen foe without looking down.",
		"gives the fallen foe a glance, then a shrug, and gets on with things.",
	},
	["cls.warrior.victory.w31.quarry.038"] = {
		"It found every gap in my guard. I'll close them, thanks to it.",
		"Every opening I left, it tried. A good teacher, in its way, and it'll never know.",
	},
	["cls.warrior.victory.w31.quarry.039"] = {
		"No offense meant. Well, some offense.",
		"Nothing personal. All right, a little personal, near the end.",
	},
	["cls.warrior.victory.w31.quarry.040"] = {
		"Paid in full. You owed me for the trouble.",
		"Call it settled. You brought the trouble; I sent it back.",
		"That's the debt cleared. Don't bother with interest.",
	},
	["cls.warrior.victory.w31.quarry.041"] = {
		"You'll do for a story. A short one, but honest.",
		"I'll tell this one straight. You fought too well to need lies.",
		"A good one to tell, that. I'll keep the boasting out of it.",
	},
	["cls.warrior.victory.w31.quarry.042"] = {
		"It took me for the easy part of its day. It was wrong.",
		"It sized me up and liked its chances. I'd have liked them too, from over there.",
	},
	["cls.warrior.victory.w31.quarry.043"] = {
		"A word of advice, for your next life: pick on someone smaller.",
		"If you get another go at all this, start with someone softer than me.",
		"Next time, look before you pick a quarrel.",
	},
	["cls.warrior.victory.w31.quarry.044"] = {
		"One more for the list of things that meant to break me.",
		"It meant to break me. So did all the others on that list, and the list keeps growing.",
	},
	["cls.warrior.victory.w31.quarry.045"] = {
		"steps around the fallen foe like a crate left in a doorway.",
		"skirts the fallen foe without a downward glance, the way one passes a stranger's luggage.",
	},
	["cls.warrior.victory.w31.quarry.046"] = {
		"No tricks, no running. It came straight on, and I liked it for that.",
		"It never once tried to slip away. Whatever else it was, it wasn't a coward.",
	},
	["cls.warrior.victory.w31.quarry.047"] = {
		"snorts at the fallen foe, short and dismissive.",
		"gives the fallen foe a long, flat look, the kind kept for a cheat at cards.",
	},
	["cls.warrior.victory.w31.quarry.048"] = {
		"Halfway in, I learned its rhythm. Then it was a matter of patience.",
		"Every foe has a beat to it. This one's was quick, then slow, then quick. I caught it on a slow.",
	},
	["cls.warrior.victory.w31.quarry.049"] = {
		"Please stay down. I've no wish to argue the point twice.",
		"Don't get up. I mean it kindly; I mean it firmly.",
		"Down, and stay down. I'm asking nicely, for now.",
	},
	["cls.warrior.victory.w31.quarry.050"] = {
		"Fair fight. Thank you for that much.",
		"You fought me square. Not everyone does. My thanks, oddly.",
		"Clean and hard. I'll take that over a cheap win.",
	},
	["cls.warrior.victory.w31.quarry.051"] = {
		"I'd rather beat a hard one than three soft ones. This one was hard.",
		"Give me a foe that pushes back. This one pushed back the whole way, and I'm the better fighter now.",
		"Soft foes teach nothing. That one was a whole lesson.",
	},
	["cls.warrior.victory.w31.quarry.052"] = {
		"All that noise, and for what?",
		"So much shrieking. You might have put the voice into the fighting.",
	},
	["cls.warrior.victory.w31.quarry.053"] = {
		"knocks a fist once against {g:his|her} chest, facing the fallen foe.",
		"faces the fallen foe and strikes {g:his|her} own chest once with a closed fist, a fighter's acknowledgment and nothing more.",
	},
	["cls.warrior.victory.w31.quarry.054"] = {
		"Someone mark this spot. A real fighter fell here.",
		"Remember the place. Not for me; for what I had to beat to stand in it.",
		"Let it be known: that one fought like a champion.",
	},
	["cls.warrior.victory.w31.quarry.055"] = {
		"One less grudge loose in the world.",
		"There goes one fewer danger for the next traveler through.",
	},
	["cls.warrior.victory.w31.quarry.056"] = {
		"You hit like you meant it. I'll give you that.",
		"Credit where due: you hit like someone was paying you by the bruise.",
		"Heavy hands, you had. My arm will tell me about you for a while.",
	},
	["cls.warrior.victory.w31.quarry.057"] = {
		"Whatever started it, I finished it. That's the order I prefer.",
		"Who began it hardly matters now. I'm the one who ended it.",
	},
	["cls.warrior.victory.w31.quarry.058"] = {
		"Mine or not, I'll count it.",
		"Not sure whose blow finished it. I'm putting it on my tally regardless.",
		"Whose was the last blow? Doesn't matter. It's over.",
	},
	["cls.warrior.victory.w31.quarry.059"] = {
		"It fought ugly, so I fought uglier. Nobody's writing that one up.",
		"No grace on either side. Just two stubborn things, and one of them stretched out.",
	},
	["cls.warrior.victory.w31.quarry.060"] = {
		"It left me a mark to remember it by. Fair. I left it rather more.",
		"You gave me a scar for my trouble. I gave you the rest of the bargain.",
		"A scar to remember you by. Not that I asked.",
	},
	["cls.warrior.victory.w31.quarry.061"] = {
		"Tell your betters to send someone better.",
		"If that was your best, I pity your worst.",
		"Go and tell whoever made you to try harder.",
	},
	["cls.warrior.victory.w31.rival.001"] = {
		"Somewhere another warrior just won a fight like this one, faster. I hope they ache worse.",
		"Some warrior out there did that cleaner. Fine. Let them limp for it.",
		"Someone, somewhere, was quicker. I hope it cost them.",
	},
	["cls.warrior.victory.w31.rival.002"] = {
		"This trade has no applause. The most you get is another warrior's nod, and there's nobody to nod here.",
		"No cheering in the warrior's craft. Only a nod from another fighter. None here, so I'll do without.",
		"No applause in this trade. Just a nod, and nobody here to give it.",
	},
	["cls.warrior.victory.w31.rival.003"] = {
		"Nobody else to say it, so: decent work. Not great. Decent.",
		"Fair marks for that. I'm a harsh judge, and the only one present.",
	},
	["cls.warrior.victory.w31.rival.004"] = {
		"The best fighters I've watched would have done that in half the steps. I've stopped resenting it and started copying.",
		"Someone better would have used fewer steps. I'll steal their steps.",
	},
	["cls.warrior.victory.w31.rival.005"] = {
		"Fighting with nobody at my back to guard is simpler. Duller too, though I'd not say so to a healer.",
		"Alone, there's only me to keep alive. Easier sums, colder ones.",
		"Nobody to guard but me. Simpler. Lonelier.",
	},
	["cls.warrior.victory.w31.rival.006"] = {
		"A mage would have ended that from twenty paces. I needed every one of them up close.",
		"From afar, that's a mage's job. Up close, it's mine. I know which I'd rather explain at a tavern.",
		"A mage does that from afar. I do it close. Each to the trade.",
	},
	["cls.warrior.victory.w31.rival.007"] = {
		"A rogue would be gone already, a hunter scratching a beast's ears. I just stand here holding steel, the way warriors always do.",
		"Other trades have something to do after. Mine has standing about.",
	},
	["cls.warrior.victory.w31.rival.008"] = {
		"I keep a rival in my head, faceless, a little better than me. That one, the rival lost a step.",
		"The warrior I'm chasing doesn't exist. Still gained on them just then.",
	},
	["cls.warrior.victory.w31.rival.009"] = {
		"Any warrior watching would have notes. I'd have notes for them too.",
		"If another fighter saw that, they'd wince at the footwork. I'd wince right back at theirs.",
		"Any warrior would find fault. I'd find more in theirs.",
	},
	["cls.warrior.victory.w31.rival.010"] = {
		"touches two fingers to the brow toward no one in particular, a fighters' habit kept even alone.",
		"gives a small nod to the empty space around, as if a sparring partner stood there to call the point.",
		"salutes the empty space around with two fingers, out of habit.",
	},
	["cls.warrior.victory.w31.rival.011"] = {
		"The sparring-ground crowd would score that low. They score everything low. It's how you know they're warriors.",
		"Any yard full of warriors would grade that harshly. It's the only kind of grading they do.",
		"Warriors grade harshly. I'd give that a grudging pass.",
	},
	["cls.warrior.victory.w31.rival.012"] = {
		"Nobody to hand the credit to, so I'll keep it. Just this once.",
		"All the credit, and nobody to share it with. I'll manage.",
	},
	["cls.warrior.victory.w31.rival.013"] = {
		"Every warrior learns the same handful of moves. What's a fighter's own is the order they come in. Mine held up.",
		"Same lessons as every fighter, my own order. It worked.",
	},
	["cls.warrior.victory.w31.rival.014"] = {
		"Let any sellsword claim they'd have done it cleaner. Let them come and show me.",
		"Somebody will say they'd have done better. Bring them here.",
	},
	["cls.warrior.victory.w31.rival.015"] = {
		"half turns as if to share a look with a companion, then remembers there's no one, and shrugs.",
		"glances sideways for a fellow fighter's reaction and finds only empty air.",
	},
	["cls.warrior.victory.w31.rival.016"] = {
		"The trade has no ranks that matter. Only who's on their feet at the end, and what they learned getting there.",
		"Titles are for other trades. Ours only asks who got up.",
	},
	["cls.warrior.victory.w31.rival.017"] = {
		"If anyone's keeping score among warriors, put me down for one more.",
		"Mark it on the warriors' board, wherever it is. One more for me.",
	},
	["cls.warrior.victory.w31.rival.018"] = {
		"Somewhere a paladin is telling everyone their fight was holy. Mine was only loud.",
		"Other fighters get to call their wins righteous. I'll call mine done, and sore.",
		"A paladin would call it holy. I call it loud.",
	},
	["cls.warrior.victory.w31.rival.019"] = {
		"Hunters have a beast to talk to after. I have the weapon, and it never answers back.",
		"No companion to turn to. The weapon listens well, at least.",
	},
	["cls.warrior.victory.w31.rival.020"] = {
		"Any fighter worth the name would call that a fair win. That's the only court I answer to.",
		"Fair, by any warrior's measure. No other measure interests me.",
	},
	["cls.warrior.victory.w31.rival.021"] = {
		"Do I fight better alone or in company? Depends who I ask, and I only ever ask me.",
		"Better alone? Better with others? I'll argue both, with myself, all the way down the road.",
		"Better alone, or with company? I argue it with myself and always lose.",
	},
	["cls.warrior.victory.w31.rival.022"] = {
		"straightens up as if a rival fighter were watching from somewhere, and squares {g:his|her} shoulders for them.",
		"stands a little taller for an audience of nobody, out of professional pride.",
		"stands taller for a rival who isn't there.",
	},
	["cls.warrior.victory.w31.rival.023"] = {
		"Every warrior I've seen go down was better than someone who's still up. The trade isn't fair, only honest.",
		"Better fighters than me have lost to less. I don't forget it, even winning.",
		"Better fighters have lost to less. I keep that in mind.",
	},
	["cls.warrior.victory.w31.rival.024"] = {
		"Tell the other warriors about this, would you? Oh. Nobody's here. Never mind.",
		"Somebody spread the word. Anybody. No? I'll do it myself, loudly, later.",
	},
	["cls.warrior.victory.w31.rival.025"] = {
		"Lok'tar ogar. The first word came true. The second can wait.",
		"Lok'tar. Victory, then. The other half of the cry stays in my throat for now.",
	},
	["cls.warrior.victory.w31.rival.026"] = {
		"strikes a fist twice against {g:his|her} chest, the way the grunts of Orgrimmar greet a won fight.",
		"thumps the chest twice with a closed fist, a grunt's salute to a fight survived.",
	},
	["cls.warrior.victory.w31.rival.027"] = {
		"Da loa be watchin', mon. Hope dey enjoyed da show.",
		"Somewhere a loa be laughin' at dat. Good. Dey like it messy.",
	},
	["cls.warrior.victory.w31.rival.028"] = {
		"Cairne asks his braves for honor before victory. I think I brought him both, just about.",
		"Honor first, then the win: Cairne's order. I kept to it.",
	},
	["cls.warrior.victory.w31.rival.029"] = {
		"Victory for Sylvanas. And a little, a very little, for me.",
		"For the Dark Lady. What's left over, I'll keep.",
	},
	["cls.warrior.victory.w31.rival.030"] = {
		"raps the weapon twice against a gauntlet, the way the Stormwind barracks mark a fight done.",
		"knocks steel on steel twice, a footman's habit from the city barracks.",
	},
	["cls.warrior.victory.w31.rival.031"] = {
		"That's one for the tables in Ironforge. I'll owe the round to tell it.",
		"A tale for the Stonefire, that. Someone else can buy the ale.",
	},
	["cls.warrior.victory.w31.rival.032"] = {
		"Gnomish tinkers say any success is just a failure that ran out of time. I'll take the early finish.",
		"Tinkers in Ironforge would want a full report. Summary: it worked, nothing exploded, mostly.",
		"Tinkers would want a report. Short version: it worked.",
	},
	["cls.warrior.victory.w31.rival.033"] = {
		"Elune-adore. Softly, the way the Sentinels close a watch.",
		"Ishnu-alah. Peace again, for as long as it lasts.",
	},
	["cls.warrior.victory.w31.spent.001"] = {
		"The tremor waits until I try something small, like pulling a cork. Then my hands remember everything.",
		"Fine for the fighting. It's the little jobs afterward that the shaking ruins.",
		"Steady through all of it, and now I can't thread a strap through its keeper.",
	},
	["cls.warrior.victory.w31.spent.002"] = {
		"starts on a lace, gives up halfway, and waits for the hands to stop shaking.",
		"fumbles a simple knot twice, then holds both hands out flat and waits for the tremor to pass.",
	},
	["cls.warrior.victory.w31.spent.003"] = {
		"Ha. Hear that? My voice is wobbling. Now. Not during, now.",
		"Some muscle in my calf has started to twitch. It kept perfectly quiet the whole fight.",
	},
	["cls.warrior.victory.w31.spent.004"] = {
		"The body knew how close it was before I did. That's what the shaking is: the news arriving late.",
		"My hands are only now hearing how near that came.",
		"The shakes are just the body reading the report I skipped.",
	},
	["cls.warrior.victory.w31.spent.005"] = {
		"straightens out of the wide stance by degrees, the legs slow to believe they may close again.",
		"brings {g:his|her} feet back together, which takes longer than it should.",
	},
	["cls.warrior.victory.w31.spent.006"] = {
		"Something caught me on the side of the head. Everything I hear now has a small bell behind it.",
		"Ears ringing. I'll know how hard that knock was when the ringing stops.",
	},
	["cls.warrior.victory.w31.spent.007"] = {
		"Ears, come back. The fight's over; you can stop listening for it.",
		"There's a hum in my left ear that wasn't there before. I'll call it a keepsake.",
		"Speak up, world. One of my ears hasn't come back yet.",
	},
	["cls.warrior.victory.w31.spent.008"] = {
		"First the ringing, then my own boots, then the little noises of wherever I am. The world coming back in the right order.",
		"Sound returns in pieces. My boots first. The rest when it's ready.",
	},
	["cls.warrior.victory.w31.spent.009"] = {
		"blinks hard, twice, to clear something out of one eye, and only then looks around properly.",
		"rubs grit from the corner of an eye with the back of a wrist.",
	},
	["cls.warrior.victory.w31.spent.010"] = {
		"Bit the inside of my cheek somewhere in all that. Of all the wounds to come away with.",
		"Bit my own tongue. The foe never got that close, and I managed it anyway.",
	},
	["cls.warrior.victory.w31.spent.011"] = {
		"Ankles, knees, hips, back, neck. I go up the list like a quartermaster, and everyone answers present.",
		"Roll call, from the feet up. Nobody missing. A few late.",
	},
	["cls.warrior.victory.w31.spent.012"] = {
		"tips {g:his|her} head to one side until something in the neck gives a dull click, then to the other.",
		"rolls {g:his|her} neck slowly, listening for the one joint that always complains.",
		"cranes the neck left and right, testing how far it will go.",
	},
	["cls.warrior.victory.w31.spent.013"] = {
		"Every old wound has something to say after a fight now. The one in my side always talks longest.",
		"Years of this, and the old scars have started counting the new ones.",
	},
	["cls.warrior.victory.w31.spent.014"] = {
		"I used to bounce up after these. Now I unfold, in stages, like a camp table.",
		"The fighting's fine. It's the straightening up after that's grown harder over the years.",
		"Up, in three movements. Used to be one.",
	},
	["cls.warrior.victory.w31.spent.015"] = {
		"In the fight I'm whatever age the fight needs. Afterward my real age catches up and sits down beside me.",
		"The fight is ageless. The minute after it is not.",
	},
	["cls.warrior.victory.w31.spent.016"] = {
		"presses a fist into the small of {g:his|her} back and leans into it, the way old soldiers do.",
		"digs two knuckles into the base of the spine, patient with an old ache.",
	},
	["cls.warrior.victory.w31.spent.017"] = {
		"A fresh cut on the forearm. In a month it'll be a pale line, and I'll have forgotten which fight gave it.",
		"This one will scar. I can tell by how it stings.",
	},
	["cls.warrior.victory.w31.spent.018"] = {
		"A new one for the collection. Not my best work, but it shows promise.",
		"A cut across the knuckles. Those never look heroic, however you tell it.",
		"Here's a scar in the making. Ugly little thing. I'll keep it.",
	},
	["cls.warrior.victory.w31.spent.019"] = {
		"Odd how the old scars itch after a hard fight, as if they want to hear how this one went.",
		"Every scar I own wakes up afterward and itches. Jealous, maybe.",
	},
	["cls.warrior.victory.w31.spent.020"] = {
		"looks down at a hand still curled to the shape of the grip, though the grip is no longer in it.",
		"flexes a hand that stays half closed, molded around a haft it no longer holds.",
	},
	["cls.warrior.victory.w31.spent.021"] = {
		"The wrapping has printed itself into my palm, a neat crosshatch. My hand's been reading the grip all fight.",
		"The grip's pattern is pressed into my palm. It'll fade before long.",
	},
	["cls.warrior.victory.w31.spent.022"] = {
		"Skin rubbed raw, right where the thumb meets the grip. The foe didn't do that. I did.",
		"Raw thumb. The most loyal wound there is: it only ever comes from my own work.",
	},
	["cls.warrior.victory.w31.spent.023"] = {
		"shakes out a hand whose two smallest fingers have gone numb, and frowns at them until they tingle back.",
		"pinches the numb tip of one finger, waiting for the feeling to return.",
	},
	["cls.warrior.victory.w31.spent.024"] = {
		"Throat like old leather. Water first; everything else can queue.",
		"I'd trade the whole win for a mouthful of water right now.",
		"Thirst. The fight's last trick, and the cheapest.",
	},
	["cls.warrior.victory.w31.spent.025"] = {
		"Fighting always makes me hungry. Something should be done about that.",
		"My stomach wants to know where the food is. It was very brave just now; it thinks it earned a meal.",
	},
	["cls.warrior.victory.w31.spent.026"] = {
		"My throat's raw. I must have been roaring the whole way through and never heard myself.",
		"Hoarse. I don't remember shouting, but my throat does.",
	},
	["cls.warrior.victory.w31.spent.027"] = {
		"clears {g:his|her} throat, tries a word, and settles for a grunt instead.",
		"coughs once into a fist, as if to find out whether the voice still works.",
	},
	["cls.warrior.victory.w31.spent.028"] = {
		"I didn't feel that cut when it landed. I'd like to know what else I didn't feel.",
		"A gash I never noticed. The fight hides things from me, and I find them afterward like stones in a boot.",
	},
	["cls.warrior.victory.w31.spent.029"] = {
		"touches the hairline, looks at the fingertips, and wipes them on a sleeve without a word.",
		"runs a hand over {g:his|her} head and checks the palm. Nothing. That will do.",
	},
	["cls.warrior.victory.w31.spent.030"] = {
		"Arms answer. Legs answer. The head's on straight, more or less. Enough to walk on.",
		"Everything bends where it should and nowhere else. I'll take that.",
	},
	["cls.warrior.victory.w31.spent.031"] = {
		"Standing still is the mistake. The stiffness sets in like mortar if I let it.",
		"Keep moving. Stop now and every joint sets like glue.",
		"Walk it off while it's still soft. In a while it'll be stone.",
	},
	["cls.warrior.victory.w31.spent.032"] = {
		"sets off again with a stiff first few steps, then finds the rhythm of the road somewhere around the tenth.",
		"starts walking, limping a little, and walks the limp out by degrees.",
	},
	["cls.warrior.victory.w31.spent.033"] = {
		"The legs fought; now they must walk. They don't see why both are their job.",
		"My feet did all the fighting and they'll do all the walking. Someone should split the work fairer.",
	},
	["cls.warrior.victory.w31.spent.034"] = {
		"Up. Walk. Complain later, with a chair under me.",
		"Feet, you were splendid. Now carry me somewhere with a roof.",
	},
	["cls.warrior.victory.w31.spent.035"] = {
		"presses the split knuckles of one hand into the palm of the other, as if holding them shut.",
		"flexes a row of skinned knuckles, one stiff finger after another.",
	},
	["cls.warrior.victory.w31.spent.036"] = {
		"My shoulder clicks when I lift it. It didn't at the start of the fight. Noted.",
		"Something in the shoulder grinds when I raise it. Let it grind; it still raises.",
	},
	["cls.warrior.victory.w31.spent.037"] = {
		"My elbow bent a way elbows don't. It's back now, and I'm not speaking to it.",
		"Elbow went the wrong way for a moment back there. It found its way home, at least.",
		"That elbow and I need a long talk about where it goes.",
	},
	["cls.warrior.victory.w31.spent.038"] = {
		"This body is the only gear no smith can replace. I should keep that in mind more often.",
		"Armor can be bought again. Elbows can't.",
	},
	["cls.warrior.victory.w31.spent.039"] = {
		"eyes a forearm where a bruise is already darkening, as though reading the next few days in it.",
		"prods a swelling bruise on the forearm and nods, as if it had been expected.",
	},
	["cls.warrior.victory.w31.spent.040"] = {
		"If I sit down now, getting up becomes a whole second fight. Better lean on something.",
		"Sitting is tempting. Standing up again afterward is the part I don't trust.",
	},
	["cls.warrior.victory.w31.spent.041"] = {
		"Hear that? That was my back, putting itself in order.",
		"Ah, there it goes. Spine's lined up again.",
		"One crack, two cracks. The back is open for business.",
	},
	["cls.warrior.victory.w31.spent.042"] = {
		"makes a point of standing up straight, shoulders back, as if posture were the last drill of the fight.",
		"squares {g:his|her} shoulders, a soldier's habit kept for no one.",
	},
	["cls.warrior.victory.w31.spent.043"] = {
		"Upright, which is the most I can say for this body right now. It'll be days before it forgives me.",
		"Everything hurts in its own voice. A choir, nearly.",
		"So many hurts at once that none of them can make itself heard.",
	},
	["cls.warrior.victory.w31.spent.044"] = {
		"goes down to one knee, not in salute, simply because the other knee had decided for both.",
		"sinks onto one knee with great care, like setting down something cracked.",
	},
	["cls.warrior.victory.w31.spent.045"] = {
		"Give me a moment. Parts of me are still catching up with the news.",
		"Won. Remind me later which of these holes are new.",
	},
	["cls.warrior.victory.w31.spent.046"] = {
		"Everyone praises the weapon hand. The other one did half the work and gets none of the thanks.",
		"My off hand aches as much as the other. It never gets the credit.",
	},
	["cls.warrior.victory.w31.spent.047"] = {
		"The muscles go on fighting a little after I stop: small jumps under the skin. Phantom blows.",
		"Something under the skin keeps twitching, finishing a move already made.",
	},
	["cls.warrior.victory.w31.spent.048"] = {
		"Somebody stepped on my foot in there. Possibly me.",
		"A foot down there wants a word. I'll listen once the boot is off.",
	},
	["cls.warrior.victory.w31.spent.049"] = {
		"Plate hangs from the shoulders and the hips. After a fight I could tell you exactly where each pound has been leaning.",
		"Two grooves on the collarbones from the plate. They'll outlast the memory.",
	},
	["cls.warrior.victory.w31.spent.050"] = {
		"Shoulders did fine. Arms did fine. Back, you can stop sulking now.",
		"Credit where it's owed: the legs carried that whole fight.",
	},
	["cls.warrior.victory.w31.spent.051"] = {
		"I try to make a fist and get about two thirds of one. The rest will come back in its own time.",
		"Half a fist. That's all the hand will give me for now.",
		"The fingers close, slowly, and stop short of the palm.",
	},
	["cls.warrior.victory.w31.spent.052"] = {
		"It takes me longer to come down from a fight than it did. The arms stay ready long after the head knows.",
		"The arms stay on guard long after the head calls it. Worse with the years.",
	},
	["cls.warrior.victory.w31.spent.053"] = {
		"Young bones shrug these things off. Mine have started keeping souvenirs.",
		"Every year the body takes the fight a little more personally.",
	},
	["cls.warrior.victory.w31.spent.054"] = {
		"sits on whatever is nearest, with the care of someone who knows exactly which joint will protest.",
		"sits down in two careful stages, the second slower than the first.",
	},
	["cls.warrior.victory.w31.spent.055"] = {
		"I tuck my hands under my arms until they quiet down. Nobody needs to see them dance.",
		"Hands under the armpits. Let them shake in private.",
	},
	["cls.warrior.victory.w31.spent.056"] = {
		"braces a hand on the nearest solid thing as a fine tremor runs down both legs and out through the heels.",
		"stands very still while a tremor works its way down the legs and leaves.",
	},
	["cls.warrior.victory.w31.spent.057"] = {
		"And now, of course, an itch right between the shoulder blades, under all of it. No foe in the world is worse.",
		"An itch under the armor, out of reach. The real enemy shows itself.",
		"Survived the fight. The itch may finish me.",
	},
	["cls.warrior.victory.w31.spent.058"] = {
		"Everything on me is crooked: armor, belt, nose. I'll straighten what I can.",
		"Belt's round the wrong way and I've no idea how. Fights are mysterious things.",
	},
	["cls.warrior.victory.w31.spent.059"] = {
		"Quiet now. Only the creak of leather when I shift, and a dull ache keeping time.",
		"Nothing to hear but my own straps creaking. That's what peace sounds like, for my sort.",
	},
	["cls.warrior.victory.w31.spent.060"] = {
		"Ow. There. I've said it, it's said, and nobody need mention it.",
		"Ow. Just the once, for the record. Now back to being impressive.",
	},
	["cls.warrior.victory.w31.spent.061"] = {
		"Bruised, not broken. In my trade that's a fair wage.",
		"Dented, scraped, whole. I'll sign for that.",
	},
	["cls.warrior.victory.w31.spent.062"] = {
		"Let me have a look at myself. Hm. I've seen worse in a mirror.",
		"Quick look over. Nothing missing that I'd notice.",
	},
	["cls.warrior.victory.w31.spent.063"] = {
		"Is my nose where I left it? Feels a bit to the left.",
		"Something hit my nose. It's still there. Opinionated, but there.",
	},
	["cls.warrior.victory.w31.spent.064"] = {
		"I'll feel this one for days. Good. It should be kept somewhere.",
		"The body keeps the records. It'll tell me about this for a while.",
	},
	["cls.warrior.victory.w31.spent.065"] = {
		"Everything's stiffening. Somebody fetch a smith; I need oiling.",
		"I creak, the armor creaks. A matched pair.",
	},
	["cls.warrior.victory.w31.spent.066"] = {
		"Easy now. Arms down. Let the body learn it's over.",
		"Down, shoulders. You can come down now.",
	},
	["cls.warrior.victory.w31.verdict.001"] = {
		"Funny. The spot where it happened scares me more now than it did while I stood on it.",
		"The fear waits until I have time for it. Courteous, in its way.",
	},
	["cls.warrior.victory.w31.verdict.002"] = {
		"Nobody is brave in the middle of it. In the middle you're busy. Brave is a word for afterward.",
		"Brave? I was busy. Others can choose the word later.",
	},
	["cls.warrior.victory.w31.verdict.003"] = {
		"Courage is a habit like any other. Do it often enough and it stops asking permission.",
		"I never decided to stay. Staying is simply what my feet do now.",
	},
	["cls.warrior.victory.w31.verdict.004"] = {
		"Afraid for exactly as long as my hands had nothing to do. Then they had something.",
		"Fear lives in the gaps. Fill them with work and it has nowhere to stand.",
	},
	["cls.warrior.victory.w31.verdict.005"] = {
		"glances once over {g:his|her} shoulder at nothing, the way one checks a door already bolted.",
		"looks behind {g:him|her}, finds no one, and checks a second time anyway.",
	},
	["cls.warrior.victory.w31.verdict.006"] = {
		"My mind is going back over the bad moment, slowly, as though it missed something the first time.",
		"There's always one second I'll keep replaying. This time it's the one where I nearly lost my footing.",
		"The head keeps rewinding to the worst part. Let it. It learns that way.",
	},
	["cls.warrior.victory.w31.verdict.007"] = {
		"Scared? Of course. Scared and here. That's the job.",
		"Afraid the whole time. Did it anyway. That's all courage ever was.",
	},
	["cls.warrior.victory.w31.verdict.008"] = {
		"The fear's gone back to wherever it waits between fights. I know its address by now.",
		"Off it goes, the fear, until the next time it's needed. Faithful thing.",
	},
	["cls.warrior.victory.w31.verdict.009"] = {
		"The worst moment wasn't the hardest blow. It was the half-second I didn't know where it was.",
		"What frightened me was losing sight of it, not its strength. File that.",
	},
	["cls.warrior.victory.w31.verdict.010"] = {
		"I don't win because I'm fearless. I win because I've had so much practice being afraid on my feet.",
		"Afraid and upright. With enough practice, those two stop quarreling.",
	},
	["cls.warrior.victory.w31.verdict.011"] = {
		"My heart is still running a fight that ended. Let it finish the lap.",
		"The heart hasn't heard yet that it's over. It'll get the news.",
	},
	["cls.warrior.victory.w31.verdict.012"] = {
		"Easy. It's over. Nothing left to be ready for.",
		"Stand down. Nothing more is coming. Probably.",
	},
	["cls.warrior.victory.w31.verdict.013"] = {
		"Steady now. It's done, and I can stop being brave.",
		"Done. I can put the brave face down for a bit.",
	},
	["cls.warrior.victory.w31.verdict.014"] = {
		"Afraid of that? I was. I'd be a fool not to be.",
		"Frightened? Yes. Only a fool wouldn't have been, and fools don't last.",
	},
	["cls.warrior.victory.w31.verdict.015"] = {
		"That's me done being afraid. For the moment.",
		"Fear's had its turn. My turn now, and I'm sitting down.",
	},
	["cls.warrior.victory.w31.verdict.016"] = {
		"They wanted to go on living as much as I did. Only one wish was granted.",
		"Same want on both sides. The fight decided who'd keep it.",
	},
	["cls.warrior.victory.w31.verdict.017"] = {
		"It's work. I tell myself that, and most times it's even true.",
		"A job. Say it plainly and it sits better. Most days.",
	},
	["cls.warrior.victory.w31.verdict.018"] = {
		"The pleasure is in doing it well. Not in the ending. I keep those two apart on purpose, and it takes work.",
		"I'm allowed to like the craft. The other part I just carry.",
	},
	["cls.warrior.victory.w31.verdict.019"] = {
		"The trade asks me to finish what I start. It never asked me to feel nothing about it.",
		"Finish the work, says the trade. Nobody said finish the feeling too.",
	},
	["cls.warrior.victory.w31.verdict.020"] = {
		"stands over the end of it a moment longer than the work requires, then turns to the next thing.",
		"lingers a moment past the end, saying nothing, before moving on.",
	},
	["cls.warrior.victory.w31.verdict.021"] = {
		"I keep no count. A count makes it a game, and it isn't one.",
		"Some fighters count. I won't. Numbers make it too light.",
	},
	["cls.warrior.victory.w31.verdict.022"] = {
		"Somebody had to. I'd rather it was someone who minds.",
		"Needed doing. Better done by one who still feels it.",
	},
	["cls.warrior.victory.w31.verdict.023"] = {
		"So many endings by my hand by now. I don't know their number and I've decided not to learn it.",
		"By now I've stopped asking if it gets lighter. Asking was the heavy part.",
	},
	["cls.warrior.victory.w31.verdict.024"] = {
		"They had hands and a voice, and somewhere a reason. That's the part I carry away.",
		"A person, with their reasons. I won't pretend otherwise.",
	},
	["cls.warrior.victory.w31.verdict.025"] = {
		"It was only doing what its kind does. So was I.",
		"It followed its nature, I followed my trade. No villain in that.",
	},
	["cls.warrior.victory.w31.verdict.026"] = {
		"Ending something that was already ended. The trade has strange corners.",
		"Hard to say what I took from it. Not a life, exactly.",
	},
	["cls.warrior.victory.w31.verdict.027"] = {
		"says nothing for a while, jaw working, as if chewing something that won't go down.",
		"is silent a moment, and whatever passes behind those eyes stays there.",
	},
	["cls.warrior.victory.w31.verdict.028"] = {
		"murmurs a few words too low to carry, the kind a soldier says without expecting an answer.",
		"says something brief and low, meant for nobody still standing.",
	},
	["cls.warrior.victory.w31.verdict.029"] = {
		"Not proud. Not sorry. Just done.",
		"Neither glad nor sorry. Finished, is all.",
		"No song, no regret. Only the next thing.",
	},
	["cls.warrior.victory.w31.verdict.030"] = {
		"That's a thing I'll think about later. Not now. Later.",
		"Put it away. Look at it when there's time.",
	},
	["cls.warrior.victory.w31.verdict.031"] = {
		"Pleased? A little. A little is the right size for it.",
		"I'll allow myself some satisfaction. A thimbleful. More would spill.",
	},
	["cls.warrior.victory.w31.verdict.032"] = {
		"allows {g:himself|herself} one short nod, and not a second one.",
		"gives a single small nod, as if signing off on work well done, and leaves it there.",
	},
	["cls.warrior.victory.w31.verdict.033"] = {
		"Pride is fine in small coin. Spend it big and the next fight takes back the change.",
		"Proud of that? Ask me after the next one. It may correct the record.",
	},
	["cls.warrior.victory.w31.verdict.034"] = {
		"If nobody saw that, good. Pride grows fastest with an audience.",
		"Better unwatched. A win keeps its proper size without witnesses.",
	},
	["cls.warrior.victory.w31.verdict.035"] = {
		"Good work is something you do, not something you wear.",
		"Done right. That's enough. No need to hang it around my neck.",
	},
	["cls.warrior.victory.w31.verdict.036"] = {
		"Nothing was given. That's the only kind of win I trust.",
		"Hard-earned, every bit. The cheap ones only teach me carelessness.",
	},
	["cls.warrior.victory.w31.verdict.037"] = {
		"permits {g:himself|herself} the ghost of a smile, then puts it away like something borrowed.",
		"smiles, briefly, and seems to think better of it.",
	},
	["cls.warrior.victory.w31.verdict.038"] = {
		"I'd rather be lucky than good. That one took both.",
		"Some skill, some luck. I'll not argue over the shares.",
	},
	["cls.warrior.victory.w31.verdict.039"] = {
		"Somewhere in my head a trainer is nodding. Not smiling. Trainers don't smile. Nodding.",
		"I can hear a trainer's silence in my head. From them, silence is praise.",
	},
	["cls.warrior.victory.w31.verdict.040"] = {
		"Trainers' voices come in the quiet, never during. Clever of them. During, I wouldn't listen.",
		"The lecture starts once it's over. The trainers in my head have timing.",
	},
	["cls.warrior.victory.w31.verdict.041"] = {
		"Trainers all wear the same face when you get it right: as if they'd expected it, and a bit more.",
		"Get it right and a trainer looks let down: one less thing to shout.",
	},
	["cls.warrior.victory.w31.verdict.042"] = {
		"Low guard, short steps, finish the motion. They were right, the trainers. Annoyingly right.",
		"The trainers were right. I hate it when they're right.",
	},
	["cls.warrior.victory.w31.verdict.043"] = {
		"rolls {g:his|her} eyes at something only {g:he|she} can hear, perhaps a trainer's remembered voice.",
		"mutters 'yes, yes, I know' to no one visible.",
	},
	["cls.warrior.victory.w31.verdict.044"] = {
		"murmurs a short correction to {g:himself|herself}, the kind trainers bark across a practice ground.",
		"fixes {g:his|her} grip with an impatient tug, as if told to.",
	},
	["cls.warrior.victory.w31.verdict.045"] = {
		"I didn't decide to step aside. My feet did, the way they did it on the practice ground until it bored them.",
		"The step came before the thought. Drill is the body answering first.",
	},
	["cls.warrior.victory.w31.verdict.046"] = {
		"That turn of the wrist: I never learned it. The wrist did, for me.",
		"Half of what I just did I couldn't explain to anyone. That's the point of drilling it.",
	},
	["cls.warrior.victory.w31.verdict.047"] = {
		"repeats a small motion of the wrist in the empty air, slowly, as if checking a lesson against what just happened.",
		"traces the last exchange in the air with an empty hand, at half speed.",
	},
	["cls.warrior.victory.w31.verdict.048"] = {
		"The guard came back up before I thought of it. The one friend that never needs reminding.",
		"Guard up again without my asking. Drill is a loyal servant.",
	},
	["cls.warrior.victory.w31.verdict.049"] = {
		"falls back into a ready stance without seeming to notice, then has to remind {g:himself|herself} to stand down.",
		"slips back into guard from habit, notices, and shakes {g:his|her} head.",
	},
	["cls.warrior.victory.w31.verdict.050"] = {
		"Dropped the guard after the third exchange. Saw it, got away with it. Won't get away twice.",
		"Lazy guard in the middle there. Noted. Paid for next time if I don't fix it.",
	},
	["cls.warrior.victory.w31.verdict.051"] = {
		"I let it set the pace far too long. Next time the pace is mine from the first moment.",
		"It chose the rhythm, I followed, I won. That's how bad habits live on.",
	},
	["cls.warrior.victory.w31.verdict.052"] = {
		"frowns at {g:his|her} own feet, moves them half a step, and nods, as though correcting the record.",
		"looks down at where {g:his|her} feet were planted and shifts one, frowning.",
	},
	["cls.warrior.victory.w31.verdict.053"] = {
		"The win goes in the pack. The mistake goes somewhere I'll actually look at it.",
		"Keep the win for the road, the error for the yard.",
	},
	["cls.warrior.victory.w31.verdict.054"] = {
		"Too wide on the second step. Felt it the moment I did it.",
		"Overreached once there. Got lucky. Luck is not a technique.",
	},
	["cls.warrior.victory.w31.verdict.055"] = {
		"counts off something on {g:his|her} fingers, lips moving, the way one tallies faults after a drill.",
		"mutters a short list to {g:himself|herself}, folding a finger for each item.",
	},
	["cls.warrior.victory.w31.verdict.056"] = {
		"Slower next time. I was fast and sloppy, and only one of those was useful.",
		"Rushed it. Won anyway. Next time, slower.",
	},
	["cls.warrior.victory.w31.verdict.057"] = {
		"Each fight shows me one small thing. This time: I watch what it waves at me, not where its weight goes.",
		"Lesson of the moment: watch the weight, not the weapon.",
	},
	["cls.warrior.victory.w31.verdict.058"] = {
		"Won. Now the honest question: did I win, or did it lose? Only one of those teaches anything.",
		"Did I win that, or did it lose it? Worth knowing which.",
	},
	["cls.warrior.victory.w31.verdict.059"] = {
		"Learned something there. Can't say what yet. It'll surface.",
		"There was a lesson in that. I'll find it once I've sat down.",
	},
	["cls.warrior.victory.w31.verdict.060"] = {
		"Good lesson. Hard teacher.",
		"Hard teacher, that one. I paid attention.",
	},
	["cls.warrior.victory.w31.verdict.061"] = {
		"taps two fingers against {g:his|her} temple, as if filing something away.",
		"touches a knuckle to {g:his|her} brow, the gesture of someone making a note.",
	},
	["cls.warrior.victory.w31.verdict.062"] = {
		"grimaces, not from pain but at something remembered from the middle of the fight.",
		"winces at a memory a few seconds old.",
	},
	["cls.warrior.victory.w31.verdict.063"] = {
		"shakes out {g:his|her} arms and at once falls to studying the ground where the footwork happened.",
		"walks back over where the fight turned, eyes down, reading it like a page.",
	},
	["cls.warrior.victory.w31.verdict.064"] = {
		"shakes {g:his|her} head slowly at nothing, the way one does after a narrow miss on the road.",
		"gives a small, rueful shake of the head, as at a joke on {g:himself|herself}.",
	},
	["cls.warrior.victory.w31.verdict.065"] = {
		"lets out a long, low sound that isn't quite a word and isn't quite a laugh.",
		"gives a short, dry laugh at nothing, then falls silent.",
	},
	["cls.warrior.victory.w31.verdict.066"] = {
		"The quiet is loud for a moment afterward. Then it's only quiet.",
		"For a few seconds the silence rings. Then it settles and becomes ordinary.",
	},
	["cls.warrior.victory.w31.verdict.067"] = {
		"stands in the sudden quiet and listens to it, the way one listens for a step on the stair.",
		"tilts {g:his|her} head at the silence, as if someone had just asked a question.",
	},
	["cls.warrior.victory.w31.verdict.068"] = {
		"All that noise, and now only a faint ringing, like a bell left to finish on its own.",
		"The quiet comes back in pieces. First the ringing, then nothing.",
	},
	["cls.warrior.victory.w31.verdict.069"] = {
		"lets the silence settle around {g:him|her} without moving, as though not to disturb it.",
		"waits, motionless, while the last of the noise dies away.",
	},
	["cls.warrior.victory.w31.verdict.070"] = {
		"A strange tidy quiet when it's over. The world simply carries on, unbothered.",
		"Over. And everything else just carries on, as if nothing had happened at all.",
	},
	["cls.warrior.victory.w31.verdict.071"] = {
		"stays perfectly still, as if waiting to be sure the quiet means it.",
		"holds still a moment more, giving the silence time to prove itself.",
	},
	["cls.warrior.victory.w31.verdict.072"] = {
		"stands a moment with {g:his|her} eyes closed, as if listening for a voice that isn't there.",
		"closes {g:his|her} eyes briefly, and opens them already looking ahead.",
	},
	["cls.warrior.victory.w31.verdict.073"] = {
		"says nothing at all, which from a warrior after a fight is a verdict of its own.",
		"keeps whatever {g:he|she} thinks of it to {g:himself|herself}.",
	},
	["cls.warrior.victory.w31.verdict.074"] = {
		"Some fights I'll talk about. This one I'll keep exactly as I saw it.",
		"Not one for the telling. That one stays mine.",
	},
	["cls.warrior.victory.w31.verdict.075"] = {
		"It's over, and I'll mark it with nothing but a moment's stillness. That's a warrior's whole ceremony.",
		"My only rite for a won fight: stand still until I mean to move.",
	},
	["cls.warrior.victory.w31.verdict.076"] = {
		"Already reckoning what's left in me for the next one. Not much. Not nothing.",
		"What's left in the arms? Enough for one more. I think.",
	},
	["cls.warrior.victory.w31.verdict.077"] = {
		"is already looking past the end of it, toward whatever waits farther along.",
		"turns {g:his|her} eyes from the fight to what lies ahead before the dust of it has settled.",
	},
	["cls.warrior.victory.w31.verdict.078"] = {
		"That one's finished. The next is out there somewhere, sharpening something.",
		"Somewhere ahead, the next one is already waiting. I don't mind. I'd mind more if it weren't.",
	},
	["cls.warrior.victory.w31.verdict.079"] = {
		"Each fight I win is a rehearsal for the one I'll really need it for.",
		"Practice for the big one, whenever that comes.",
	},
	["cls.warrior.victory.w31.verdict.080"] = {
		"Good. Now think about the next one while the arms still remember this one.",
		"Keep this one warm in the hands. The next one will want it.",
	},
	["cls.warrior.victory.w31.verdict.081"] = {
		"glances ahead before glancing down, the order of a fighter who expects more.",
		"checks what's coming before checking what's hurt.",
	},
	["cls.warrior.victory.w31.verdict.082"] = {
		"Back to work. The rest of it won't do itself.",
		"That part's done. Plenty of the job left.",
	},
	["cls.warrior.victory.w31.verdict.083"] = {
		"Finished, and finished well. Nothing more to add.",
		"Fought properly, ended properly. Enough said.",
	},
	["cls.warrior.victory.w31.verdict.084"] = {
		"Clean finish. No loose ends for whoever comes after.",
		"Finished properly. Nobody has to come back and complete it.",
	},
	["cls.warrior.victory.w31.verdict.085"] = {
		"I'd do it the same way. That's the only verdict that matters.",
		"Same choices, if it came again. That's how I know it was right.",
	},
	["cls.warrior.victory.w31.verdict.086"] = {
		"By any honest measure that one was more than me. I'll work out how later. For now I'll let it be true.",
		"Bigger than me, that one. I won't understand how it went until later.",
	},
	["cls.warrior.victory.w31.verdict.087"] = {
		"Stronger than me. Fine. Strength is only one of the things a fight weighs.",
		"It had more strength. I had more stubbornness. Turns out that's a currency too.",
	},
	["cls.warrior.victory.w31.verdict.088"] = {
		"Stronger isn't the same as winning. Good to have that confirmed.",
		"Note to self: strength loses to patience more often than it admits.",
	},
	["cls.warrior.victory.w31.verdict.089"] = {
		"I've seen plenty of fighters better than me fall. Skill isn't all of it. I try not to think about what the rest is.",
		"Better fighters than me have fallen. Luck counts too.",
	},
	["cls.warrior.victory.w31.verdict.090"] = {
		"looks at the place where the fight was, then at {g:his|her} own hands, as if comparing two accounts.",
		"studies {g:his|her} free hand for a moment with something like suspicion.",
	},
	["cls.warrior.victory.w31.verdict.091"] = {
		"keeps the weapon low and the eyes moving, as if the fight had only stepped out for a moment.",
		"lowers the weapon, but not the attention.",
	},
	["cls.warrior.victory.w31.verdict.092"] = {
		"draws a short line on the ground with a boot heel, then scuffs it out.",
		"marks the ground once with a heel, and as quickly rubs the mark away.",
	},
	["cls.warrior.victory.w31.verdict.093"] = {
		"mouths a single word that might be a curse aimed at {g:himself|herself}, then lets it go.",
		"says one sharp word to {g:himself|herself}, a trainer's word.",
	},
	["cls.warrior.victory.w31.verdict.094"] = {
		"rolls {g:his|her} shoulders and squints ahead, already measuring the distance to whatever comes next.",
		"squints ahead as if trouble could be seen coming from far off.",
	},
	["cls.warrior.victory.w31.wry.001"] = {
		"Not bad. Don't repeat that; it'll go to my head.",
		"Decent. That's the highest praise I give, and this time I'm giving it to me.",
		"Passable. Nobody tell me otherwise, and nobody tell me better.",
	},
	["cls.warrior.victory.w31.wry.002"] = {
		"A little voice wants a song about that. I've told it nobody would sit through the chorus.",
		"No ballads for that one. Too short, and the hero kept tripping.",
		"Some bard, somewhere, is not writing about this. Fair.",
	},
	["cls.warrior.victory.w31.wry.003"] = {
		"Applause can be sent on ahead. I'll catch up with it.",
		"No cheering? Fine. I'll do my own, quietly, later.",
	},
	["cls.warrior.victory.w31.wry.004"] = {
		"If I keep winning like this, I'll get insufferable. Someone stop me.",
		"Careful. Two more like that and I'll start believing my own legend.",
	},
	["cls.warrior.victory.w31.wry.005"] = {
		"Trainers bill you for the lessons. Fights bill you for the review.",
		"The yard takes its fee up front. The fight sends its notes afterward, in bruises.",
	},
	["cls.warrior.victory.w31.wry.006"] = {
		"Yes, yes. Feet under the shoulders. I heard you the first hundred times.",
		"I know, I know. Elbow in. I kept it in, didn't I? Mostly.",
	},
	["cls.warrior.victory.w31.wry.007"] = {
		"Trainers say you'll hear them for as long as you fight. They didn't mention how smug they'd sound.",
		"The trainer in my head never took a hit for me. Still talks, though.",
	},
	["cls.warrior.victory.w31.wry.008"] = {
		"If a trainer saw any of that, I was never here.",
		"Don't let the trainers hear how that went. They'd deny ever teaching me.",
	},
	["cls.warrior.victory.w31.wry.009"] = {
		"Boring, the drills. Boring right up until they aren't.",
		"Repetition: dull right up to the moment it saves your neck.",
	},
	["cls.warrior.victory.w31.wry.010"] = {
		"That opening I gave it: I'd love to say it was a feint. It was not a feint.",
		"A clever feint, that gap in my guard. Or so I'll tell anyone who asks.",
	},
	["cls.warrior.victory.w31.wry.011"] = {
		"Note for later: don't do the thing I did in the middle.",
		"Whatever I did halfway through, let's never do that.",
	},
	["cls.warrior.victory.w31.wry.012"] = {
		"Remind me never to do that. Then remind me when I do it anyway.",
		"I've decided that was a good idea. Retroactively.",
	},
	["cls.warrior.victory.w31.wry.013"] = {
		"That counted as practice. Expensive practice.",
		"Lesson bought. I'd have liked it cheaper.",
	},
	["cls.warrior.victory.w31.wry.014"] = {
		"Alive. That was the entire plan, and it went beautifully.",
		"Plan: don't die. Result: as planned. Flawless.",
	},
	["cls.warrior.victory.w31.wry.015"] = {
		"My last words were nearly 'oh, not that one.' I should prepare better ones.",
		"Nearly needed last words there. Must think of some good ones.",
	},
	["cls.warrior.victory.w31.wry.016"] = {
		"Some gravedigger nearly got a day's work out of me. Not this time, friend.",
		"Sorry, gravedigger. Put the shovel back.",
	},
	["cls.warrior.victory.w31.wry.017"] = {
		"Death came by, had a good look, and decided it wasn't the moment. Picky, death.",
		"Death was close enough to read my buckles. Then it lost interest. Rude.",
	},
	["cls.warrior.victory.w31.wry.018"] = {
		"If that had gone the other way, I'd have been furious.",
		"Close. If I'd lost that one, I'd be so annoyed. Briefly.",
	},
	["cls.warrior.victory.w31.wry.019"] = {
		"One day I'll lose one of these, and somebody will have to tell it in a tavern. I hope they make it sound better than it was.",
		"Whoever tells the story of my last fight had better improve it.",
	},
	["cls.warrior.victory.w31.wry.020"] = {
		"Died once. Didn't care for it. Not keen on a second helping.",
		"Been dead already. It's overrated. I'll pass, thanks.",
	},
	["cls.warrior.victory.w31.wry.021"] = {
		"They'll have to work harder than that to kill something already dead.",
		"The dead don't die easily the second time. Small comfort, but mine.",
	},
	["cls.warrior.victory.w31.wry.022"] = {
		"I'll die in a fight one day. Just not one as badly organized as that.",
		"When I go, it'll be to something with better manners.",
	},
	["cls.warrior.victory.w31.wry.023"] = {
		"Close calls: I've stopped counting them. Counting them would make me nervous.",
		"One more close call for the list I refuse to keep.",
	},
	["cls.warrior.victory.w31.wry.024"] = {
		"Put 'stubborn' on my stone, when it's time. Large letters.",
		"When it's my turn, write on the stone that it took them a good while.",
	},
	["cls.warrior.victory.w31.wry.025"] = {
		"Not dead. Taking notes on how to keep it that way.",
		"Among the living. Let's call that a habit worth keeping.",
	},
	["cls.warrior.victory.w31.wry.026"] = {
		"Some part of my mind spent that whole fight composing a complaint about my boots. Priorities.",
		"Halfway through I was thinking of a hot meal. The mind wanders at odd times.",
	},
	["cls.warrior.victory.w31.wry.027"] = {
		"For the record, I meant to do all of that.",
		"All according to plan. Which plan, I'll decide later.",
	},
	["cls.warrior.victory.w31.wry.028"] = {
		"Somebody write down what I just did. I'd like to know too.",
		"How did that work? Honest question.",
	},
	["cls.warrior.victory.w31.wry.029"] = {
		"I'm told warriors don't need to think. I'd like that in writing.",
		"Thinking's overrated in a fight. Afterward it's mandatory.",
	},
	["cls.warrior.victory.w31.wry.030"] = {
		"I'd like to thank my legs for staying under me. And my head, for mostly staying out of the way.",
		"Credit where it's due: the feet. The head contributed nothing.",
	},
	["cls.warrior.victory.w31.wry.031"] = {
		"Hear that? Nothing. Best sound of the whole fight.",
		"Listen. Silence. My favorite part.",
	},
	["cls.warrior.victory.w31.wry.032"] = {
		"Who's after... no. Sit down first. Trouble can queue.",
		"Where's the... no. Stop. Two minutes. Then look for trouble.",
	},
	["cls.warrior.victory.w31.wry.033"] = {
		"Note for whoever finds me someday: I went down arguing.",
		"Whenever it ends, it won't be quietly. Fair warning.",
	},
]==])
