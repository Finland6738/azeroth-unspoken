-- Base texts in English, ADR 0063: the lines of the hunter only (a rule that asks exactly this class). One source per
-- pack, context "class:hunter": built at login only for a character of this class, let go otherwise (LANG-2). The rules
-- are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("class:hunter", "enUS", "base_combat", [==[
	["battle.hunter.01"] = {
		"I have tracked you over three hills. There is no wood left to hide in.",
		"I've been reading your tracks since dawn. These are the last you'll leave.",
	},
	["victory.hunter.01"] = {
		"A clean hunt. May your flesh feed those who come after.",
		"Clean shot, no suffering. That's how you hunt.",
	},
]==])

NS:RegisterContextTexts("class:hunter", "enUS", "base_spells", [==[
	["atk.phys.04"] = {
		"Breathe. Aim. Let go.",
		"Wind's dropping. Now.",
	},
]==])

NS:RegisterContextTexts("class:hunter", "enUS", "base_exploration", [==[
	["muse.hunter.01"] = {
		"The wild teaches you one thing only: whoever hurries, dies.",
		"Tracks don't lie. People who misread them do.",
	},
]==])

NS:RegisterContextTexts("class:hunter", "enUS", "base_social", [==[
	["jest.hunter.01"] = {
		"My pet is better loved than I am. And honestly, people are right.",
		"My pet eats better than I do. Sleeps more, too.",
	},
]==])

NS:RegisterContextTexts("class:hunter", "enUS", "base_classes", [==[
	["cls.hun.battle.01"] = {
		"I respect you, beast. That is why I will not miss.",
		"Fine animal. I promise you a clean shot, nothing more and nothing less.",
	},
	["cls.hun.battle.02"] = {
		"He bites, I shoot. We have an arrangement.",
		"You keep it busy. I'll pick the spot.",
	},
	["cls.hun.victory.01"] = {
		"Good work, friend. Tonight the best cut is yours.",
		"You did all the work, I know. We'll tell it differently at the inn.",
	},
	["cls.hun.lowhp.01"] = {
		"Fall back, friend! Hold them, I'll cover the retreat!",
		"Go, friend, go! Meet me at the water, same as always!",
	},
	["cls.hun.muse.01"] = {
		"Tracks tell more truth than kings. You only have to read them.",
		"A snapped twig, a tuft of fur on a bramble. The woods write small, but they never lie.",
		{ "Before words there were tracks. Learn to read them and you hear the oldest tongue in the world.", depth = "elevated" },
	},
	["cls.hun.zone.01"] = {
		"Game, water, shelter. And something large that does not wish to be seen.",
		"Wind from the west, smell of wet fur. Something here hunts better than I do. For now.",
	},
	["cls.hunter.attack.001"] = {
		"There. Right where I wanted it.",
		"Got you. And again.",
		"Straight and true. Another?",
	},
	["cls.hunter.attack.002"] = {
		"adjusts for the movement by a hair and lets fly.",
		"fires, and is already readying the next before the first has landed.",
	},
	["cls.hunter.battle.001"] = {
		"I have you in my sights. Running only makes it a better story.",
		"Seen, sighted, done. You just haven't fallen yet.",
		"You're already in range. You just don't know it yet.",
	},
	["cls.hunter.battle.002"] = {
		"Space. Get space first, and everything else is easy.",
		"Keep it far, keep it slow, keep it guessing. That's the whole plan.",
		"Too close is where my kind of fight goes wrong. Step back, then begin.",
	},
	["cls.hunter.battle.003"] = {
		"Go on, then. You've been itching for this.",
		"Off you go. Save me a piece.",
		"Go on. I'll be right behind you. Well, a good way behind you.",
	},
	["cls.hunter.battle.004"] = {
		"backs off three quick paces to open the range, weapon already rising.",
		"settles into a half crouch, one eye narrowed, utterly still.",
		"brings the weapon up, breathes out, and holds the aim as though time had agreed to wait.",
	},
	["cls.hunter.battle.005"] = {
		"I've tracked cleverer prey than you, and it had four legs.",
		"Two legs, one weapon, no sense of smell. You're the easiest quarry I've seen in a long while.",
		"People always think they're harder to hunt than deer. They never are.",
	},
	["cls.hunter.battle.006"] = {
		"There was a perfect spot for a trap back there. Naturally, I think of it now.",
		"Next time, traps first and introductions after. I keep promising myself that.",
		"A good hunter readies the ground before the fight. I'll be a good hunter next time.",
	},
	["cls.hunter.battle.007"] = {
		"Leave the runners to me. Nothing outruns what I shoot.",
		"You take the close work. Anything that tries to flee is mine.",
		"I've got the long end. If it bolts, it falls.",
	},
	["cls.hunter.buff.001"] = {
		"A little keener than a moment ago. Before a hunt, that's worth more than a full belly.",
		"Ready, and readier than I was. Small edges win long hunts.",
		"Something tightens in me, like a string drawn back. Now we start.",
	},
	["cls.hunter.buff.002"] = {
		"Right. Now let's see what's waiting for us.",
		"Set. Whatever comes, I'll see it first.",
		"Good. Now we go looking.",
	},
	["cls.hunter.heal.001"] = {
		"Tastes like a swamp. Smells like one too. Still, I'm standing.",
		"Not the worst thing I've swallowed on the road. Close, though.",
		"Down it goes. Remind me to buy the better kind.",
	},
	["cls.hunter.heal.002"] = {
		"A wounded animal goes to ground and heals. I've no burrow, so this will have to do.",
		"Mend, and move. A lingering hurt makes a slow hunter, and slow hunters go hungry.",
		"The pain loosens its grip. Now I can hear the world again over my own heartbeat.",
	},
	["cls.hunter.heal.003"] = {
		"flexes the fingers of {g:his|her} aiming hand one by one, making sure each still answers.",
		"lets out a breath and shifts {g:his|her} footing, steadier now.",
		"rubs a sore shoulder, tests the weight of the weapon, and nods.",
	},
	["cls.hunter.levelup.001"] = {
		"My eye's a little steadier, my hand a little quicker. The wild will notice before anyone else does.",
		"Sharper sight, surer aim. Something, somewhere, just became a little easier to catch.",
	},
	["cls.hunter.lowhp.001"] = {
		"I need room. Room, and one clear breath!",
		"Distance, give me distance! One clean shot is all I ask!",
		"Not like this. Back off, find the range, finish it properly.",
	},
	["cls.hunter.lowhp.002"] = {
		"So this is how the quarry feels. I'll remember it, if I get the chance.",
		"Hunted, for once. My heart's going like a hare's.",
		"Funny. All those chases, and only now do I know what running feels like from the other side.",
	},
	["cls.hunter.lowhp.003"] = {
		"stumbles back, the aim wavering for the first time, jaw set against the pain.",
		"drops to one knee, still shooting, because it is the only thing left to do.",
		"breathes in short, ragged pulls, the weapon held up by will more than by strength.",
	},
	["cls.hunter.muse.001"] = {
		"Fletching, powder, string, sight: whatever I shoot with gets looked after before I do.",
		"I clean the weapon before I eat. Hungry hunters live; careless ones don't.",
		"A ranged weapon is a promise kept at a distance. I keep mine oiled so it keeps its word.",
	},
	["cls.hunter.muse.002"] = {
		"When the small birds go quiet all at once, something larger has arrived. I learned to look up before I learned to aim.",
		"Silence in the wild is never empty. It means somebody is holding their breath, and it may be whatever is watching me.",
		"The wild warns you, if you know its voice: a sudden hush, a scatter of wings, a smell that doesn't belong.",
	},
	["cls.hunter.muse.003"] = {
		"Animals are honest. Hungry, scared or curious, and they show you which. People take longer to read.",
		"Give me a cornered boar over a smiling merchant. At least the boar tells you what it wants.",
		"I understand beasts. People I'm still working on.",
	},
	["cls.hunter.muse.004"] = {
		"Every aspect I take is borrowed from some creature. I wear it a while, and give it back a little more like them.",
		"Calling on a beast's nature is a loan, not a theft. I try to be a good borrower.",
		"You don't command a creature's nature. You ask to stand in it for a while, and you say thank you.",
	},
	["cls.hunter.muse.005"] = {
		"Days on a trail and I forget the sound of my own voice. It isn't loneliness, exactly. It's quiet with company in it.",
		"I talk less every year. The wild has no need of my opinions, and I've stopped offering them.",
		"On the trail no one needs me to explain myself. It's the closest thing to rest I know.",
	},
	["cls.hunter.muse.006"] = {
		"wets a finger and holds it up, reading the air before going on.",
		"stops mid-stride, head tilted, listening to something only {g:he|she} seems to hear.",
		"scans the surroundings in slow sweeps, the way someone else might reread a letter.",
	},
	["cls.hunter.muse.007"] = {
		"Hide, sinew, meat, bone. Take a life and you owe it the use of everything. Waste is the one thing I can't forgive.",
		"Nothing left to rot if I can help it. The animal gave all it had; the least I give back is care.",
		"A hunter who wastes the kill has learned only half the trade, and the uglier half.",
	},
	["cls.hunter.muse.008"] = {
		"I count my shots the way a miser counts coins. Run dry once far from any town and you never forget it.",
		"My ammunition goes faster than my money, and that's saying something.",
		"Rule one of this trade: buy more ammunition. Rule two: see rule one.",
	},
	["cls.hunter.muse.009"] = {
		"I like a little distance between me and the trouble. It gives me time to think, and the trouble less of it.",
		"Some people fight close so they can see the eyes. I'd rather see the whole field.",
	},
	["cls.hunter.muse.010"] = {
		"Predator and prey, and I'm both, depending on the moment. The wild keeps no permanent seats.",
		"I hunt, and something, somewhere, is hunting me. The wild is fair in that way, if in no other.",
	},
	["cls.hunter.pet_call.001"] = {
		"{pet} comes back to my side and looks me over, as if I'm the one who went missing.",
		"Here's {pet} again, checking me head to toe for whatever trouble I found without help.",
	},
	["cls.hunter.pet_call.002"] = {
		"{pet} takes its place without fuss. Some partnerships need no words, only a shared direction.",
		"With {pet} at my heel, the road stops being something I face alone.",
	},
	["cls.hunter.pet_dismiss.001"] = {
		"Off you go, {pet}. Rest where I can't see you; I'll find you when it matters.",
		"{pet} goes without looking back, and I choose to read that as trust.",
	},
	["cls.hunter.pet_mood.001"] = {
		"{pet} is content enough: not delighted, not sulking. Much like me, most days.",
		"{pet} has settled into a steady sort of mood. On that, we understand each other.",
	},
	["cls.hunter.quest_complete.001"] = {
		"Done. Patience and a good eye; that's all it ever takes.",
		"Finished. Mostly it was waiting for the right moment, as usual.",
		"There. Nothing to it but patience, and a little aim.",
	},
	["cls.hunter.quest_complete.002"] = {
		"Paid and sent on my way. The trail is waiting, and it never asks what I've been doing.",
		"That's that. My feet are already pointing back toward open ground.",
		"Finished. Back to where nobody needs a speech from me.",
	},
	["cls.hunter.quest_complete.003"] = {
		"nods once and is already checking {g:his|her} ammunition for whatever comes next.",
		"gives a short nod, eyes drifting toward the way out, restless to be moving.",
		"shifts {g:his|her} weight from foot to foot, like an animal that has stood still too long.",
	},
	["cls.hunter.quest_progress.001"] = {
		"One mark made. The trail goes on, and so do I.",
		"A step closer. I've followed thinner leads than this to the end.",
	},
	["cls.hunter.rezother.001"] = {
		"Come back. Breathe. We've still got roads to walk, you and I.",
		"Easy now, easy. I've got you. Breathe, and open your eyes.",
		"Not yet. I'm not done needing you. Breathe.",
	},
	["cls.hunter.threat.001"] = {
		"I can put a shot through a ring at a hundred paces. Your eye is bigger than a ring.",
		"Run if you like. I've caught faster things than you.",
		"Leave now. I'd hate to waste the ammunition, but I will.",
	},
	["cls.hunter.threat.002"] = {
		"My companion hasn't eaten yet. Keep talking.",
		"See the beast at my side? It's only waiting for me to say one word.",
	},
	["cls.hunter.victory.001"] = {
		"Good. Good! That's how we do it, you and I.",
		"Look at that swagger. You earned it.",
		"Not bad, partner. Not bad at all.",
	},
	["cls.hunter.victory.002"] = {
		"Quiet again. I wait and listen anyway; the second one is always the one you didn't see.",
		"Done. I don't lower the weapon yet. The wild has a habit of sending company.",
		"Still. Count to ten, ears open, then believe it's over.",
	},
	["cls.hunter.victory.003"] = {
		"lowers the weapon and lets out a long, slow breath through the nose.",
		"lets the aim fall at last and rolls the tension out of {g:his|her} shoulders.",
		"eases the weapon down and stands a moment, simply breathing.",
	},
	["cls.hunter.victory.004"] = {
		"Too many shots for that one. I'm getting sloppy.",
		"Should have ended with the first. I'll do better.",
		"Messy. A clean hunt needs fewer shots than that.",
	},
	["cls.hunter.victory.005"] = {
		"It fought for its life as hard as I fight for mine. I won't forget that, whatever ends up in the pot.",
		"Brave animal. I'll remember the way it stood its ground.",
		"It didn't run. I respect that more than I can say aloud.",
	},
	["cls.hunter.victory.006"] = {
		"And they said I couldn't hit the broad side of a barn.",
		"Not bad for someone who stands at the back.",
		"Still got it. Never doubted it. Well, briefly.",
	},
	["cls.hunter.victory.007"] = {
		"The birds start up again, one after another. That's how I know it's truly over.",
		"Little by little the wild finds its voice again. That's the real end of a fight.",
	},
	["cls.hunter.buff.w02.01"] = {
		"narrows {g:his|her} eyes toward the horizon, as if the world had just come a little more sharply into focus.",
		"draws a slow breath through the nose, testing the air like a hound at the start of the chase.",
	},
	["cls.hunter.heal.w02.01"] = {
		"Better. A limping hunter is just bait that brought its own weapon.",
		"Good enough. Stiff legs, sharp eyes; I've hunted with worse.",
	},
	["cls.hunter.pet_call.w02.01"] = {
		"{pet} shakes itself out and falls in beside me, already sniffing at whatever I missed.",
		"There's {pet}, ears up, nose busy. The day just gained a sharper set of senses.",
	},
	["cls.hunter.attack.w06.001"] = {
		"Feel that? Plenty more where it came from.",
		"That's for making me work for it.",
		"Another, and another. I can keep this up for as long as it takes.",
	},
	["cls.hunter.attack.w06.002"] = {
		"Again. Same as before. Don't get clever.",
		"Good. Now the next one, just like that.",
		"Don't admire it. Ready the next.",
	},
	["cls.hunter.attack.w06.003"] = {
		"moves without a wasted motion, each strike flowing out of the one before.",
		"works with a hunter's economy, nothing spent that doesn't need spending.",
		"shifts a half step to the side and strikes again, never quite where the foe expects.",
	},
	["cls.hunter.attack.w06.004"] = {
		"Did that sting? It was meant to.",
		"Keep still. That one had your name on it.",
		"Oh, you felt that one. Good. I meant you to.",
	},
	["cls.hunter.attack.w06.005"] = {
		"Together now! Hit it with me!",
		"Now, while it's watching you!",
		"Go for it while I strike!",
	},
	["cls.hunter.attack.w06.006"] = {
		"If I keep this up, I might even impress myself.",
		"Not bad. Not bad at all. Concentrate anyway.",
		"Careful. The moment I feel pleased is the moment I miss.",
	},
	["cls.hunter.attack.w06.007"] = {
		"The ground's mine now. Every step you take, I've already measured.",
		"I've got your measure. Now it's just repetition.",
		"I know how you move now. That's the end of you, slowly.",
	},
	["cls.hunter.attack.w06.008"] = {
		"strikes and gives ground in one smooth motion, never letting the foe settle.",
		"hits, slips back, hits again, as patient as water on stone.",
	},
	["cls.hunter.attack.w06.009"] = {
		"Ha! That's the one I've been waiting for.",
		"Now that one I'll remember.",
	},
	["cls.hunter.battle.w06.001"] = {
		"Hold a moment. I want my mark on you before this starts.",
		"A mark first, so I never lose you, however you twist.",
		"First the mark. After that, there's nowhere you can stand that I can't find.",
	},
	["cls.hunter.battle.w06.002"] = {
		"Too close for the shot, too far for a clean strike. That gap is where hunters get hurt. Stay out of it.",
		"Watch the gap. Not close enough to cut, not far enough to shoot: that's the worst ground there is.",
		"There's a dead stretch between my reach and my range. The whole fight is keeping the foe out of it.",
	},
	["cls.hunter.battle.w06.003"] = {
		"reaches for the ammunition without looking, the hand finding it by long habit.",
		"loads by feel alone, eyes never leaving the foe.",
		"has the weapon readied before the foe has finished turning.",
	},
	["cls.hunter.battle.w06.004"] = {
		"I counted my ammunition before setting out. Let's see how much of it you're worth.",
		"Every round I spend on you comes out of my own purse. Try to fall quickly.",
		"Ammunition isn't free, you know. Go down early and we both save something.",
	},
	["cls.hunter.battle.w06.005"] = {
		"Come on, then. Every step you take toward me is a step through my sights.",
		"Charge if you like. That's a long way to run with me shooting.",
		"Come closer. I've already counted how many shots that walk will cost you.",
	},
	["cls.hunter.battle.w06.006"] = {
		"Watch the feet, not the weapon. The feet always tell you first.",
		"Where it puts its weight, that's where it's going. Read that and shoot ahead of it.",
		"Every foe leaves tracks, even in a fight. A shifted foot, a dropped shoulder. Read them.",
	},
	["cls.hunter.battle.w06.007"] = {
		"Let's see how fast you are with your legs clipped.",
		"Bit of a limp coming your way. Then we'll talk about distance.",
		"One clip to slow you, then I take my steps back. Simple dance.",
	},
	["cls.hunter.battle.w06.008"] = {
		"wets a finger and lifts it, quick as a blink, before raising the weapon.",
		"tilts {g:his|her} head at the air for half a heartbeat, reading which way it moves, then takes aim.",
	},
	["cls.hunter.battle.w06.009"] = {
		"I've waited longer than this for a single shot. You don't frighten my patience.",
		"Take your time. Waiting is the half of hunting nobody sings about.",
		"Rush me all you like. Patience is the one weapon I never run out of.",
	},
	["cls.hunter.battle.w06.010"] = {
		"Easy. I know your kind. I know where you'll lunge before you do.",
		"I've read a hundred tracks like yours. I know how this goes.",
		"Teeth and claws I understand. You'll get no surprises from me, and I'll get none from you.",
	},
	["cls.hunter.battle.w06.011"] = {
		"You've got a grudge. I've got range. Let's find out which reaches first.",
		"You brought anger. I brought distance. One of those is better at keeping people alive.",
	},
	["cls.hunter.battle.w06.012"] = {
		"You don't flinch at the shot. Good. Neither do I.",
		"No breath to hold, no heart to aim for. I'll just aim for the pieces.",
		"You won't flinch, you won't tire and you won't stop. Fine. I won't either.",
	},
	["cls.hunter.battle.w06.013"] = {
		"No scent, no tracks, no heartbeat. Hunting you is like hunting a gust of air.",
		"Nothing about you leaves a trail. Doesn't matter. You're right there.",
	},
	["cls.hunter.battle.w06.014"] = {
		"I've followed the trails of foul things before. None of them reeked like yours.",
		"Whatever pit you climbed out of, you're in my range now.",
	},
	["cls.hunter.battle.w06.015"] = {
		"Shoot whatever our front line is holding, not whatever looks interesting. Discipline.",
		"Let the front line take the first blows. My work starts a heartbeat after theirs.",
		"Wait until the one in front has it. Then the shots.",
	},
	["cls.hunter.battle.w06.016"] = {
		"Here they come. Anything that breaks off, I'll put down before it reaches the back line.",
		"However this started, I'm already shooting. Keep up.",
	},
	["cls.hunter.battle.w06.017"] = {
		"sights along the weapon, and the rest of the world seems to step aside.",
		"goes quiet all over, as if the whole body had become part of the aim.",
		"lets out half a breath and holds the rest, the aim settling like dust.",
	},
	["cls.hunter.battle.w06.018"] = {
		"Rule one: never fight with the cheetah's aspect on. One hit and I'm reeling like a drunk.",
		"Is the cheetah still on me? It's always still on me. Change it, quickly.",
	},
	["cls.hunter.battle.w06.019"] = {
		"First I slow you. Then I take my time.",
		"A shot to make your legs heavy, and the rest is patience.",
	},
	["cls.hunter.battle.w06.020"] = {
		"This one burns going in and keeps burning. Run, and it runs with you.",
		"A little venom to start. It works while I work.",
		"I don't need to hit you twice. The sting will remind you for me.",
	},
	["cls.hunter.battle.w06.021"] = {
		"You're of another size. Then I'll spend more time on you. That's all it means.",
		"Big one. Fine. Every shot counts double now, so none of them misses.",
	},
	["cls.hunter.battle.w06.022"] = {
		"That one's well above me. Keep the distance, keep moving, and don't get greedy.",
		"Stronger than me, and it knows it. Then I'll be cleverer, and it won't know that.",
	},
	["cls.hunter.battle.w06.023"] = {
		"Hold it there for me. I'll do the rest from here.",
		"Get in front of it and stay there. I'll be shooting past your ear.",
		"Keep its eyes on you. Mine are already on it.",
	},
	["cls.hunter.battle.w06.024"] = {
		"Teeth up front, shots from behind. Whoever planned this fight knew the trade. That was me.",
		"One of us growls, the other aims. Guess which one you should be watching.",
	},
	["cls.hunter.battle.w06.025"] = {
		"gives a short whistle, and the companion is already moving before the note ends.",
		"sends the beast in with one low word and steps the other way, opening the range.",
	},
	["cls.hunter.battle.w06.026"] = {
		"Find it, fix it in the sights, finish it. Same as every hunt.",
		"Three steps to any hunt. I've done the first two.",
		"Found you. Got you in the sights. Now comes the finishing.",
	},
	["cls.hunter.battle.w06.027"] = {
		"glances behind before anything else, measuring the ground there is to back into.",
		"checks the footing behind {g:him|her} with a quick look over the shoulder, then turns to the foe.",
		"takes stock of the open ground at {g:his|her} back first, as any hunter worth the name would.",
	},
	["cls.hunter.battle.w06.028"] = {
		"Hunter and hunted. The oldest bargain in the wild, and I know which side I signed.",
		"Before towns and walls there was this: one who chases and one who runs. I know my part.",
	},
	["cls.hunter.battle.w06.029"] = {
		"The first shot sets the whole fight. Take the extra heartbeat.",
		"Never hurry the opening. Everything after it leans on the first shot.",
		"One more heartbeat on the aim. The opening shot is the one I'll live with.",
	},
	["cls.hunter.battle.w06.030"] = {
		"Stand still. It's better for both of us.",
		"Hold still and this is quick. Dance about and it isn't.",
		"Keep still, and I'll make it clean. You have my word.",
	},
	["cls.hunter.battle.w06.031"] = {
		"Clip, step, step, shoot. Clip, step, step, shoot. Don't lose the count.",
		"If it reaches me: hobble its legs, three paces back, and start over. The rhythm keeps me whole.",
	},
	["cls.hunter.battle.w06.032"] = {
		"Full pouch, steady hands, clear line. You picked the wrong hunter.",
		"My ammunition's fresh and so am I. Bad timing on your part.",
		"Pouch full, aim true. Somebody's having a bad moment, and it isn't me.",
	},
	["cls.hunter.battle.w06.033"] = {
		"Fight me or flee me. Either way, I have the better view of it.",
		"Turn and run, or stand and charge. I'm ready for both, and I'll enjoy one more.",
		"Stand or run, it's all the same to my aim.",
	},
	["cls.hunter.battle.w06.034"] = {
		"All those hours putting shots into straw. Let's see what they were for.",
		"Straw targets never shot back. Let's see if the lessons hold anyway.",
		"Practice is over. This one moves, and it answers back.",
	},
	["cls.hunter.battle.w06.035"] = {
		"There it is, that tightening in the chest. The hunt's begun, and every part of me knows it.",
		"Everything goes sharp at the edges. Sounds, smells, the distance. I love this part, a little too much.",
	},
	["cls.hunter.battle.w06.036"] = {
		"Far off, you'll take my shots. Up close, you'll wish you'd kept your distance.",
		"Far, I shoot. Near, I strike. There's no safe distance for you here.",
		"Every distance is mine. You'll see.",
	},
	["cls.hunter.battle.w06.037"] = {
		"lets the opening shot go with no sign of hurry, as if the decision had been made long ago.",
		"opens the fight with a single unhurried shot, then shifts weight onto the back foot.",
	},
	["cls.hunter.battle.w06.038"] = {
		"Ah, a moving target. Things were getting dull.",
		"Something worth aiming at, at last.",
		"Good. I was starting to forget what the weapon was for.",
	},
	["cls.hunter.battle.w06.039"] = {
		"Exhale on the aim, inhale on the step. Keep that rhythm and the rest follows.",
		"Slow hands are quick enough. Fast hands miss.",
		"Don't chase the shot. Let it come to the aim.",
	},
	["cls.hunter.battle.w06.040"] = {
		"I don't have to touch you to finish you. That's the beauty of it.",
		"You'll never get near enough to hit me. That's rather the point.",
		"Arm's length? I prefer forty paces.",
	},
	["cls.hunter.battle.w06.041"] = {
		"brings the weapon into position and lets everything else in the world fall away.",
		"tightens {g:his|her} grip once, then eases it to just firm enough.",
	},
	["cls.hunter.battle.w06.042"] = {
		"Every trail ends somewhere. This is where yours does.",
		"Whatever trail you came by, it stops at my feet.",
		"This is the last stretch of your trail. I'll make it short.",
	},
	["cls.hunter.battle.w06.043"] = {
		"If the first one misses, nobody needs to know. Probably.",
		"Please let the first shot land. I'd hate an audience for the second try.",
	},
	["cls.hunter.battle.w06.044"] = {
		"I've read the ground, the air and you. Now I just have to let go.",
		"Ground, air, distance, foe. All read. Only the shooting's left.",
	},
	["cls.hunter.buff.w06.001"] = {
		"I take on a little of the wild before I need it. Better to be ready than to be quick about getting ready.",
		"One breath to settle into it. The body knows the shape before the mind names it.",
		"Shoulders loose, weight forward. Now I'm something that belongs among the beasts.",
	},
	["cls.hunter.buff.w06.002"] = {
		"There. Now I'm properly dressed for the wild.",
		"Right, that's me sorted. The rest of the day can begin.",
	},
	["cls.hunter.buff.w06.003"] = {
		"moves {g:his|her} shoulders once and goes very still, the way an animal does before it decides which way to run.",
		"shifts onto the balls of the feet and lets the stillness settle all the way down to the heels.",
	},
	["cls.hunter.buff.w06.004"] = {
		"The aspects are borrowed. Every hunter learns that early: you wear the beast's way of moving, you never own it.",
		"A borrowed gait, a borrowed eye. I give them back every time, and every time they're lent again.",
	},
	["cls.hunter.buff.w06.005"] = {
		"Feels a bit more animal than a minute ago. That's the whole idea.",
		"Less person, more creature. Just for a while.",
	},
	["cls.hunter.buff.w06.006"] = {
		"Long road, light feet. Let's eat some distance.",
		"Right. Now the road had better keep up with me.",
		"One knock and I'd be stumbling all over the path, so: no knocks.",
	},
	["cls.hunter.buff.w06.007"] = {
		"Quick legs and no guard at all. A fine way to travel, and a terrible way to be found.",
		"Speed, paid for with my guard. A fair price, as long as nothing's waiting along the path.",
	},
	["cls.hunter.buff.w06.008"] = {
		"The hawk's way of seeing: everything far off is suddenly near enough to matter.",
		"My eye narrows to a point. Further on, something hasn't noticed me yet. Good.",
	},
	["cls.hunter.buff.w06.009"] = {
		"Eyes of a hawk. Let's find something worth looking at.",
		"Sharp sight, steady hand. Now show me a target.",
	},
	["cls.hunter.buff.w06.010"] = {
		"Nimble feet. Let them swing at the air all they like.",
		"Duck, sidestep, grin. The monkey's whole philosophy, and not a bad one.",
	},
	["cls.hunter.buff.w06.011"] = {
		"The pack's pace, for whoever walks with me. Even if today that's only me.",
		"Swift feet for anyone near. A long road shortens when nobody lags behind.",
	},
	["cls.hunter.buff.w06.012"] = {
		"lifts the chin and breathes in, and for a moment something wilder looks out of {g:his|her} eyes.",
		"goes quiet, and the whole stance changes: lower, readier, less like a traveler and more like a hunter.",
	},
	["cls.hunter.buff.w06.013"] = {
		"Learned slowly, called in an instant. That's what practice buys.",
		"The first time, it felt like a coat in the wrong size. Now I hardly notice putting it on.",
	},
	["cls.hunter.buff.w06.014"] = {
		"Good. Whatever's next, I'm already in it.",
		"That'll do. Lead on, road, let's see what you've got.",
	},
	["cls.hunter.buff.w06.015"] = {
		"A scholar would call it attunement. I call it remembering that I'm an animal too.",
		"Nothing to read, nothing to recite. Just a way of standing that the wild taught first.",
	},
	["cls.hunter.buff.w06.016"] = {
		"checks the ammunition, then the straps of the pack, and nods to no one in particular.",
		"shifts the ranged weapon on {g:his|her} back until it sits just right.",
	},
	["cls.hunter.buff.w06.017"] = {
		"Quiet before the work. If I could keep only one part of the hunt, I'd keep this one.",
		"No hurry yet. Just the body tuning itself, string by string.",
	},
	["cls.hunter.buff.w06.018"] = {
		"Feels good. Like stretching after a long sleep, only sharper.",
		"Ah, that's better. Every sense standing to attention.",
		"There it is. The world gets a little louder and a little clearer.",
	},
	["cls.hunter.buff.w06.019"] = {
		"sets off at a sudden loping pace, faster than walking has any right to be.",
		"breaks into an easy, eager stride, the ground starting to slip by quicker.",
	},
	["cls.hunter.farewell.w06.001"] = {
		"I'm off. Watch the tree line, and keep downwind of trouble.",
		"Farewell. If you hear nothing at all behind you on the road, that might be me.",
		"Time I went. Walk softly, and the wild might let you pass.",
	},
	["cls.hunter.greet.w06.001"] = {
		"Hello. You came up quieter than most; I noticed.",
		"Well met. Don't mind me checking the wind; it's a habit.",
	},
	["cls.hunter.greet.w06.002"] = {
		"Hello there. If my eyes keep wandering, don't take it personally. They're always on the move.",
		"Greetings. Forgive me if I don't stand too close; I'm in the habit of keeping some range.",
	},
	["cls.hunter.heal.w06.001"] = {
		"winds the linen tight around the wound, pulls the knot with {g:his|her} teeth, and tests the arm.",
		"binds the cut one-handed, with the speed of someone used to cleaning game.",
	},
	["cls.hunter.heal.w06.002"] = {
		"Clean it, wrap it, forget it. A hunter can't afford a wound that wants attention all day.",
		"A hurt animal bites the hand that binds it. I'm luckier: the only one I have to put up with is me.",
	},
	["cls.hunter.heal.w06.003"] = {
		"Hold still, me. One more turn. There.",
		"Not pretty. It'll hold till I find something better than linen.",
		"First aid, they call it. Last resort, I'd say.",
	},
	["cls.hunter.heal.w06.004"] = {
		"Sitting with a bandage is the only time the wild lets me be slow.",
		"Wrapping the wound, I can hear everything again: the small sounds around me, my heartbeat slowing down.",
	},
	["cls.hunter.heal.w06.005"] = {
		"Bottoms up. Here's to legs that work.",
		"Cheers, me. Now back to it.",
		"One swallow and the ache backs off. Good.",
	},
	["cls.hunter.heal.w06.006"] = {
		"Some alchemist got richer and I got my skin back. Fair trade.",
		"Red, sweet, and gone in a gulp. The best things on the road usually are.",
	},
	["cls.hunter.heal.w06.007"] = {
		"A warlock's stone, cracked open in my fist. I don't ask how it was made. It works, and that's the whole conversation.",
		"Green, faintly warm, faintly wrong. It still puts me back on my feet.",
		"Somebody else's dark craft, and my mended hide. I've made odder bargains with the wild.",
	},
	["cls.hunter.heal.w06.008"] = {
		"Never thought I'd thank a warlock. Not out loud, anyway.",
		"Smells of sulfur. Works like a charm.",
	},
	["cls.hunter.heal.w06.009"] = {
		"takes a moment to mend, eyes never quite leaving the way ahead.",
		"sits back on {g:his|her} heels while the hurt eases, already looking for the next sign.",
	},
	["cls.hunter.heal.w06.010"] = {
		"Wounds slow the feet first, then the eye. I won't let this one get as far as the eye.",
		"Patch the hunter, and the hunt goes on. That's all mending is for.",
		"The trick is to mend before the hurt becomes a habit.",
	},
	["cls.hunter.heal.w06.011"] = {
		"The beast at my side sniffs at the wound, then at me, and seems to decide I'll live.",
		"My companion keeps watch while I mend. One of us has to.",
	},
	["cls.hunter.levelup.w06.001"] = {
		"My breathing settles faster now before a shot. That's not nothing; at range, that's everything.",
		"The aim holds a heartbeat longer than it used to. A heartbeat is a long time, out there.",
	},
	["cls.hunter.levelup.w06.002"] = {
		"A little sharper than before. The quarry hasn't heard the news yet.",
		"Keener than an hour ago. Spread the word. Actually, don't.",
	},
	["cls.hunter.levelup.w06.003"] = {
		"draws a slow breath and sights down the weapon at a distant point, holding the aim a little longer than before, just to feel it.",
		"narrows {g:his|her} eyes at something far off, as if the distance had come a few paces closer.",
	},
	["cls.hunter.lowhp.w06.001"] = {
		"If it stays this close, I can't shoot. Strike, step, strike. Anything for room.",
		"Too close is no place for me. Make room, or make peace.",
		"The worst place a hunter can be: in reach, out of range.",
	},
	["cls.hunter.lowhp.w06.002"] = {
		"Time to play dead. I've been practicing the face.",
		"If I drop, don't believe it. Not right away, anyway.",
		"Down I go, very convincingly. Let's hope it's only acting.",
	},
	["cls.hunter.lowhp.w06.003"] = {
		"Fall, go limp, stop breathing. Let it lose interest. It's an old trick because it works.",
		"Lie still and let it think it won. Then get up and prove it wrong.",
		"Drop, and be nothing for a moment. The foe moves on; the hunter gets up.",
	},
	["cls.hunter.lowhp.w06.004"] = {
		"backpedals with blood on {g:his|her} sleeve, still firing, every step back paid for with a shot.",
		"gives ground a pace at a time, wounded but still choosing where each foot lands.",
		"retreats in short, stubborn steps, bleeding, the weapon never once dropping below the foe's chest.",
	},
	["cls.hunter.lowhp.w06.005"] = {
		"Get it off me! Now, now!",
		"On it, on it! Pull it away from me!",
		"Help me here! Sink your teeth in, quickly!",
	},
	["cls.hunter.lowhp.w06.006"] = {
		"If I fall, it fights on without me. Hold on. Hold on, if only for that.",
		"We're both taking a beating. One of us has to think of something, and it won't be the one with the teeth.",
	},
	["cls.hunter.lowhp.w06.007"] = {
		"Monkey's aspect, quickly. Let it swing at air for a while.",
		"Duck, weave, dodge. The monkey knows this game better than I do.",
		"Time to be slippery. Whatever it swings at, let it be where I was.",
	},
	["cls.hunter.lowhp.w06.008"] = {
		"My aim's going. Whatever's left in the pouch has to count.",
		"Hands shaking now. Fewer shots, then, but better ones.",
		"Blurred edges on everything. Pick the biggest shape and trust it.",
	},
	["cls.hunter.lowhp.w06.009"] = {
		"You've hurt me. Now I've got nothing left to be careful with.",
		"Fine. You drew blood. Now watch what a cornered hunter does.",
		"Wounded and cornered. You've no idea what you've woken up.",
	},
	["cls.hunter.lowhp.w06.010"] = {
		"grits {g:his|her} teeth until the aim stops shaking, and fires anyway.",
		"blinks hard to clear {g:his|her} sight, draws one long breath, and puts the next shot exactly where it belongs.",
		"sways, finds {g:his|her} feet, and lines up the shot as calmly as if nothing hurt at all.",
	},
	["cls.hunter.lowhp.w06.011"] = {
		"Running won't work. The cheetah gives way the moment I'm struck. Fight it out.",
		"No outrunning this one. One blow and the cheetah's speed is gone. Stand and shoot.",
	},
	["cls.hunter.lowhp.w06.012"] = {
		"Not yet. I've still got ammunition, and that means I've still got a say.",
		"While there's a shot left in the pouch, this isn't over.",
		"Hurt, yes. Out of ammunition? Not yet. Your problem, then.",
	},
	["cls.hunter.lowhp.w06.013"] = {
		"I'm badly hurt here! Someone pull it off me, I can't shoot it this close!",
		"Help! It's on me and I'm in no shape for close work!",
	},
	["cls.hunter.lowhp.w06.014"] = {
		"drops low and scrambles sideways, trying to put something, anything, between {g:himself|herself} and the foe.",
		"lurches back out of reach, bleeding and breathing hard, eyes hunting for open ground.",
		"stumbles clear, one hand pressed to the wound, already measuring the distance back to a decent shot.",
	},
	["cls.hunter.lowhp.w06.015"] = {
		"Right. That's quite enough of being hit.",
		"I've had my share of your blows. Here's the rest of my ammunition.",
		"Enough. I came here to do the hunting, not to be the trophy.",
	},
	["cls.hunter.muse.w06.001"] = {
		"The quarry chooses the moment. All I choose is to still be there when it comes.",
		"Waiting is most of the trade. The shot is the short part at the end, the bit people tell stories about.",
		"Anyone can take a shot. Staying put through the hour before it is what makes the shot worth taking.",
	},
	["cls.hunter.muse.w06.002"] = {
		"The shot is decided long before it leaves. The last part is only letting go of what I already know.",
		"By the time my finger moves, the shot is already finished in my head. The rest is the world catching up.",
		"Aim is a question, and the hand answers it. When the answer is right, I feel it before I see it.",
	},
	["cls.hunter.muse.w06.003"] = {
		"Even under a roof I catch myself checking which way the air moves. The habit long outlived any need for it.",
		"In a tavern, in a bank queue, wherever: some part of me is still working out who's downwind of whom.",
		"I could be sitting at a feast and I'd still know where the draft comes from. Nobody else at the table cares.",
	},
	["cls.hunter.muse.w06.004"] = {
		"I sleep the way the wild does: deep enough to rest, never so deep that a snapped twig goes unheard.",
		"One ear stays awake when the rest of me sleeps. I don't remember teaching it that.",
	},
	["cls.hunter.muse.w06.005"] = {
		"The fingers that do the shooting have gone hard as horn. I can't feel a fine cloth with them anymore, and I don't miss it.",
		"Calluses where the weapon rests, calluses where it kicks or pulls. My hands keep a record of every hour of practice.",
		"Soft hands never hit anything. Mine gave up being soft a long way back, and they've been more use since.",
	},
	["cls.hunter.muse.w06.006"] = {
		"Most of hunting is staying still while every part of you begs to move. The body never quite agrees; it only gives in.",
		"Hold. Hold a little longer. The hard thing was never the aim. It was the waiting with an itch on my nose.",
		"Stillness is a muscle. Mine aches by the end of a good stalk, and that's how I know it worked.",
	},
	["cls.hunter.muse.w06.007"] = {
		"A hit tells me I was right or lucky, and never which. A miss tells me exactly what I got wrong.",
		"I learn nothing from the shots that land. The ones that go wide are the real teachers, and they're never gentle.",
	},
	["cls.hunter.muse.w06.008"] = {
		"I read my own trail as often as anyone else's. Whatever follows me is reading it too.",
		"Every step I take writes something on the ground. I try to write as little as I can, and nothing worth reading.",
		"The ground keeps a diary of everyone who crosses it. I'd rather my page stayed nearly blank.",
	},
	["cls.hunter.muse.w06.009"] = {
		"Meat I brought down myself tastes of the whole day it cost: the stalk, the cold, the waiting. Bought meat tastes of nothing.",
		"A plain cut I tracked, took and carried myself beats any dish from a kitchen. The difference is the hours in it.",
	},
	["cls.hunter.muse.w06.010"] = {
		"Never stand upwind of what you're hunting. Your smell walks ahead of you and announces you.",
		"Mind where the air comes from before you settle anywhere. Every nose for a mile around can read you.",
		"First thing on any hunt: find out where the wind is going. Then go somewhere else.",
	},
	["cls.hunter.muse.w06.011"] = {
		"I watch people's feet before their faces. Faces lie. Feet point where they mean to go.",
		"Feet first, then hands, then the face. Most people read each other the wrong way round.",
		"A smile tells me what someone wants me to think. Their weight, and which foot carries it, tells me what they'll do.",
	},
	["cls.hunter.muse.w06.012"] = {
		"I can't look at anything without finding where it's weakest: a fence, a door, the way someone stands. It's a hard habit to set down.",
		"Every creature I see, I see the opening first. Even the friendly ones. Some days, especially the friendly ones.",
	},
	["cls.hunter.muse.w06.013"] = {
		"Give me a roof and four walls for more than a day and I start pacing like something in a cage.",
		"Towns are fine for a stopover. By the second day I'm counting the doors and eyeing the road out.",
		"Walls are useful. They keep the weather off and the world out, and that second part is exactly my complaint.",
	},
	["cls.hunter.muse.w06.014"] = {
		"Two hunters can share a whole day and ten words, and both will call it good company.",
		"Among my own trade, silence isn't rudeness. It's the highest sort of manners.",
		"Hunters greet each other with a nod across a clearing, and that nod holds a whole conversation.",
	},
	["cls.hunter.muse.w06.015"] = {
		"Hunger makes you shoot early. Eat first, then hunt: the oldest advice in the trade, and the most ignored.",
		"An empty belly has no patience, and patience is the whole job. So I eat, even when I'd rather be moving.",
		"I've watched a growling stomach wreck a perfect stalk. Mine stays fed, whatever else goes short.",
	},
	["cls.hunter.muse.w06.016"] = {
		"From far off it's only a mark, a shape to put a shot through. It's walking up afterward that turns it back into a life.",
		"Distance makes it easy. Then I walk the distance, and it isn't easy anymore.",
		"At range there's no face, only the mark. The face is waiting for me at the end of the walk, every time.",
	},
	["cls.hunter.muse.w06.017"] = {
		"There's quarry I never caught. I think of it more fondly than of anything I did bring down.",
		"Some trails went cold on me and stayed cold. I like to think whatever left them is still out there, getting older and wiser.",
		"The ones that slipped away are the only ones I talk about. Something in me is glad they did.",
	},
	["cls.hunter.muse.w06.018"] = {
		"Before I aim, I mind my feet. A shot is only as steady as the ground under my heel.",
		"Bad footing ruins more shots than bad eyes. I settle my stance first, and the aim follows.",
	},
	["cls.hunter.muse.w06.019"] = {
		"A good trap is patience I leave behind me, doing the waiting while I'm elsewhere.",
		"I like traps. They're the only part of me that can be in two places at once.",
		"Set it, hide it, walk away. A trap is the one hunting partner that never gets bored.",
	},
	["cls.hunter.muse.w06.020"] = {
		"Lying flat and letting them think me dead. The wild taught that trick long ago; my pride took a while longer to learn it.",
		"Playing dead is the oldest escape there is. It costs nothing but dignity, and dignity heals faster than a wound.",
	},
	["cls.hunter.muse.w06.021"] = {
		"Sometimes I send my sight far past where my feet could go. The world doesn't get smaller that way. Only quieter.",
		"Seeing a long way off is a strange gift. Everything out there is sharp and close, and none of it knows I'm looking.",
	},
	["cls.hunter.muse.w06.022"] = {
		"Everybody's a fine hunter right up until the quarry turns around.",
		"Easy to talk about the hunt. Less easy when the hunt starts looking back at you.",
		"Funny how brave people get about hunting when nothing's looking back at them.",
	},
	["cls.hunter.muse.w06.023"] = {
		"The ammunition seller knows me by name now. I can't decide if that's friendship or a warning.",
		"Every merchant who sells shot greets me like an old friend. I wonder why.",
		"I'm the one customer the ammunition merchant always waves off with a big smile. Make of that what you will.",
	},
	["cls.hunter.muse.w06.024"] = {
		"Bow or gun, gun or bow. Hunters argue about it for hours, and the quarry never once had an opinion.",
		"People ask what's better, string or powder. Whichever you know best, I tell them. Nobody likes that answer.",
		"String folk and powder folk will never agree. Meanwhile, the quarry gets on with its day.",
	},
	["cls.hunter.muse.w06.025"] = {
		"My knees remember every hour I've spent crouched behind a rock. They bring it up whenever I stand.",
		"Half this trade is crouching. The other half is standing up again afterward, slowly, with noises.",
	},
	["cls.hunter.muse.w06.026"] = {
		"Scented soap is for people who want to be found. I wash with plain water and smell of nothing much, which is the point.",
		"Perfume, pipe smoke, fresh leather: anything with a smell stays behind when I go after something with a nose.",
		"The wild can smell a town on you for days. I try to scrub it off before I go looking for anything shy.",
	},
	["cls.hunter.muse.w06.027"] = {
		"I don't get lost. I get briefly uncertain, and then a stream or a slope puts me right.",
		"Lost is a strong word. I simply take the long way round while the land explains itself.",
		"I've never once been lost. I have, now and then, been very thoroughly somewhere unexpected.",
	},
	["cls.hunter.muse.w06.028"] = {
		"A wounded creature that gets away haunts a hunter longer than any fight. It was owed a clean end.",
		"The shot that only wounds is the one a hunter carries. Something suffers, out there, because a hand wasn't steady.",
	},
	["cls.hunter.muse.w06.029"] = {
		"I keep the year by what the animals are doing: shedding, pairing, fattening, hiding. The calendar on the wall is someone else's.",
		"Townsfolk count days. I count seasons by the wild: when the young appear, when the herds move, when everything starts eating as if winter were coming.",
		"A season changes in the animals before it changes in the air. They know first; I learn from them.",
	},
	["cls.hunter.muse.w06.030"] = {
		"Find the water and you've found everything that lives. Every trail in the wild bends toward it sooner or later.",
		"Water first. Whatever I'm after has to drink, and it will, and I'll be there.",
	},
	["cls.hunter.muse.w06.031"] = {
		"Every creature has a place where it feels safe. Find that and you understand it. People are no different.",
		"Learn where something goes when it's frightened, and you'll know more about it than it knows itself.",
		"Ask where a creature runs when it's scared and you've asked the only question that matters about it.",
	},
	["cls.hunter.muse.w06.032"] = {
		"Someday something out there will be quicker than me, or smarter, or just luckier. I hope it's clean about it. I always tried to be.",
		"Every hunter ends as somebody's quarry, if only the years'. I'd like to go the way I hunted: without fuss and without waste.",
	},
	["cls.hunter.muse.w06.033"] = {
		"The moment it leaves me, the shot belongs to the world. Distance and luck get their say, and I just watch.",
		"Once it's flying, nothing I want matters anymore. That's the honest part of the trade: you can't take it back.",
		"A shot in the air is no longer mine. I've done my part, and now the world does its own.",
	},
	["cls.hunter.muse.w06.034"] = {
		"My eye goes to movement first, then to color, then to shape. Most people do it backwards and see nothing until it's on them.",
		"Stop looking for the thing. Look for whatever moves wrong. That's the first lesson, and I'm still learning it.",
		"A shape can hide. A color can blend. Movement gives everything away, sooner or later, and my eye waits for it.",
	},
	["cls.hunter.muse.w06.035"] = {
		"The wild doesn't owe me a thing. Every meal I take from it is a favor, and I try to remember to be grateful.",
		"Nothing out there was put there for my sake. Whatever I take, I take from something that had its own plans for it.",
	},
	["cls.hunter.muse.w06.036"] = {
		"It isn't the kill I go out for. It's the hour before, when the whole world shrinks to one patch of ground and one breath.",
		"On a good stalk everything else falls away: debts, aches, plans. There's only the next step and the thing at the end of it.",
		"Somewhere in a long stalk the world goes narrow and bright, and I am nothing but eyes and breath. I'd walk a long way for that.",
	},
	["cls.hunter.muse.w06.037"] = {
		"The best hunters I've met were the quietest people in any room. The loud ones I only met once.",
		"Talkers don't last in this trade. Whoever keeps their mouth shut keeps their ears open, and lives.",
	},
	["cls.hunter.muse.w06.038"] = {
		"Want to see the wild? Sit down and stop talking. It'll come to you.",
		"Stop chasing it. Stay quiet long enough and the wild walks right up to see what you are.",
		"The wild isn't shy. It's only waiting for you to stop making a fuss.",
	},
	["cls.hunter.muse.w06.039"] = {
		"Heavy feet are a bell around your neck. Every creature for a hundred paces hears you coming.",
		"Walk as if the ground were asleep and you'd rather not wake it.",
	},
	["cls.hunter.muse.w06.040"] = {
		"People ask if I miss town life out there. I ask which part: the smell or the noise.",
		"Towns are fine places. They just have far too many people in them, all talking at once.",
		"I like towns. I like them best from a hilltop, a long way off.",
	},
	["cls.hunter.muse.w06.041"] = {
		"I can follow a trail for a whole day across bare rock, and I still can't find my other glove.",
		"Give me a cold trail and I'll find the end of it. Give me my own pack and I'm hopeless.",
	},
	["cls.hunter.muse.w06.042"] = {
		"Patience costs less than ammunition and lasts longer. Spend it first.",
		"Before you waste a shot, waste a little time. Time's free, and it often does the job.",
	},
	["cls.hunter.muse.w06.043"] = {
		"I don't hate what I hunt. Hate shakes the hand, and a shaking hand misses.",
		"Anger is for people who fight up close. At range, only a cool head hits anything.",
		"Keep your temper for the tavern. On a hunt it only spoils your aim.",
	},
	["cls.hunter.muse.w06.044"] = {
		"checks the ammunition with a quick hand, weighs what's left, and seems to settle a sum in {g:his|her} head.",
		"counts what remains of the ammunition by touch alone, without once looking down.",
		"runs a thumb over the ammunition, frowns at some private reckoning, and lets it go.",
	},
	["cls.hunter.muse.w06.045"] = {
		"crouches to study a patch of ground, touches it lightly, and rises with a small nod, as if it had answered a question.",
		"drops to one knee, brushes a fingertip across the dirt, and frowns at whatever it says.",
		"bends low over a scuff in the earth, reads it for a long moment, and straightens up without a word.",
	},
	["cls.hunter.muse.w06.046"] = {
		"goes suddenly and completely still, listening, then lets the tension go as whatever it was passes.",
		"holds up a hand for a silence nobody asked for, waits the length of a long breath, then lowers it again.",
	},
	["cls.hunter.muse.w06.047"] = {
		"sniffs the air, frowns, and drifts a few steps sideways for no reason anyone else could name.",
		"tests the air with a long sniff and quietly moves to stand on the other side of everyone.",
	},
	["cls.hunter.muse.w06.048"] = {
		"checks the weapon from end to end with quick, habitual touches, the way someone else might pat their pockets.",
		"sights along the weapon at nothing in particular, lowers it, and nods to {g:himself|herself}.",
		"turns the weapon over in {g:his|her} hands, looking for a fault that isn't there, and seems glad not to find it.",
	},
	["cls.hunter.muse.w06.049"] = {
		"reaches out without looking and finds the companion beast exactly where it ought to be.",
		"glances at the companion beast the way one checks that a door is still bolted, and looks away again.",
	},
	["cls.hunter.muse.w06.050"] = {
		"My companion hears trouble a long breath before I do. I've learned to watch it instead of the trees.",
		"When the beast at my side goes still, I go still. It hasn't been wrong yet, which is more than I can say for me.",
		"Its senses are better than mine in every way that matters. I bring the aim; it brings the warning.",
	},
	["cls.hunter.muse.w06.051"] = {
		"The beast eats before I do. Not out of kindness: a well-fed companion guards my sleep, a hungry one guards its own stomach.",
		"First share to the beast. People take it for sentiment. It's plain sense: it keeps watch while I rest.",
	},
	["cls.hunter.muse.w06.052"] = {
		"My companion doesn't care what anyone in town thinks of me, what I owe, or what I've done. Only whether I come back.",
		"To the beast I'm not a name or a reputation. I'm simply the one who comes back. That's a simpler thing to live up to.",
	},
	["cls.hunter.muse.w06.053"] = {
		"Nothing keeps it with me but its own choice. Every day it stays, I take as an answer.",
		"No chain, no cage. It could walk off whenever it liked, and it doesn't. I try to deserve that.",
		"Taming was never breaking. It was two creatures deciding, warily, to walk the same way for a while.",
	},
	["cls.hunter.muse.w06.054"] = {
		"It's not following me. We just agree on where we're going, most days.",
		"Don't mind the beast. It's decided you're probably not a threat. Probably.",
	},
	["cls.hunter.muse.w06.055"] = {
		"For food, for coin, for whoever asks. Never for the pleasure of it, I tell myself. Some days I'm less sure.",
		"I'd like to say I hunt only from need. But there's a quickening at the start of a trail that has nothing to do with need.",
	},
	["cls.hunter.muse.w06.056"] = {
		"Past the last fence and the last chimney, something in my chest unknots. I've never managed to explain it to anyone who lives inside walls.",
		"There's a point on every road out of town where my shoulders drop. I couldn't tell you where it is. My shoulders always know.",
		"Some people feel at home behind a locked door. Mine has no door; it starts where the road gives out.",
	},
	["cls.hunter.muse.w06.057"] = {
		"Out in the wild I can tell a dozen sounds apart with my eyes closed. In a market, someone shouts my name and I miss it entirely.",
		"I hear a twig shift at fifty paces. A friend calling me across a busy square, never.",
	},
	["cls.hunter.muse.w06.058"] = {
		"Sharp edges, fresh. Crumbling edges, a day old. Water standing in the print, older still. The ground keeps better time than any clock.",
		"A print tells you when as well as who. The sharper the rim, the closer the one who made it.",
		"Leaves pressed into a print came after it; a print over the leaves came after them. The order of things is written right there.",
	},
	["cls.hunter.muse.w06.059"] = {
		"When I feel watched I don't spin around; that's what quarry does. I think where I'd stand if I were the watcher, and look there.",
		"Turning to look is the prey's mistake. I ask myself where the best vantage is, and that's where the eyes will be.",
	},
	["cls.hunter.muse.w06.060"] = {
		"Before there were towns or kings or coin, there was someone crouched in the grass, waiting. I like belonging to something that came before everything else.",
		"Every people of this world hunted before it did anything else. When I take up the weapon, I'm standing at the end of a very long line.",
	},
	["cls.hunter.muse.w06.061"] = {
		"The trainers say to shoot between heartbeats. It sounds like a riddle until the day you feel the gap.",
		"There's a small quiet between one heartbeat and the next. That's where the shot goes.",
	},
	["cls.hunter.muse.w06.062"] = {
		"I have more respect for the predators out there than for most people with weapons. They take what they need and stop.",
		"A predator never kills for the story it'll tell later. I try to remember that when I'm tempted to boast.",
		"The wild's hunters don't waste and don't brag. On my good days I manage one of the two.",
	},
	["cls.hunter.muse.w06.063"] = {
		"When I leave a place I try to leave it as I found it. The next one to pass should have to look hard to know I was there.",
		"Bury the ashes, scatter the bedding, smooth the ground. A camp should vanish behind me like a held breath let go.",
	},
	["cls.hunter.muse.w06.064"] = {
		"Standing at the back of a fight teaches you people. You see who flinches, who charges, and who keeps glancing round to check on the others.",
		"From my place in a scrap, behind everyone, I learn more about the people in front of me than they'd ever tell me.",
		"Whoever fights up front sees the enemy. Whoever shoots from behind sees everybody.",
	},
	["cls.hunter.muse.w06.065"] = {
		"I keep no trophies. What was worth remembering, I remember, and the rest would only gather dust on a wall.",
		"Some hunters hang heads on walls. I'd rather carry the day itself around with me, and it weighs nothing.",
		"A trophy only proves that it went well once. The skill doesn't hang on a wall.",
	},
	["cls.hunter.muse.w06.066"] = {
		"picks a spiny seed off {g:his|her} sleeve, studies it, and glances off in the direction it must have come from.",
		"notices a smear of mud on {g:his|her} boot, frowns at it as if it had told an interesting lie, and scrapes it off.",
	},
	["cls.hunter.muse.w06.067"] = {
		"picks a spot with something solid at {g:his|her} back and a clear view ahead before settling, out of a habit older than thought.",
		"takes in every way into and out of the place with one unhurried glance.",
		"shifts a pace to the left for a better line of sight, and only then seems able to relax.",
	},
	["cls.hunter.muse.w06.068"] = {
		"I measure everything in paces without meaning to: a hall, a market, the distance to the nearest cover.",
		"Thirty paces, forty, sixty. My head turns every room and road into a range, whether I ask it to or not.",
	},
	["cls.hunter.muse.w06.069"] = {
		"However quietly a shot is taken, the world hears it. Everything for a long way around goes still afterward, and remembers.",
		"One shot and the whole hillside learns there's a hunter on it. That's the real cost of a miss: not the ammunition, the warning.",
	},
	["cls.hunter.muse.w06.070"] = {
		"Even idle, I'm picking targets: a knot in a post, a sign over a door, a pebble on a wall. In my head they've all been hit a hundred times.",
		"My eyes keep practicing while my hands are busy with something else. Every mark I pass, I've already taken.",
	},
	["cls.hunter.muse.w06.071"] = {
		"Anyone walking with me learns the rules fast. No humming, no rattling, and no asking if we're nearly there.",
		"Company's welcome. Noise isn't. Those are the only terms.",
	},
	["cls.hunter.muse.w06.072"] = {
		"Weapon oil, waxed cord, the faint bite of powder: those smells settle me the way a hearth settles other people.",
		"Some people unwind with a pipe or a song. I sit and tend my weapon, and the smell of the oil does the rest.",
	},
	["cls.hunter.muse.w06.073"] = {
		"Hunters go out and some don't come back. Nobody makes songs about it. The wild has no use for songs.",
		"A trail goes out, and sometimes no one walks it home. The wild keeps what it takes and tells no one.",
	},
	["cls.hunter.muse.w06.074"] = {
		"I can make ready in the dark, by feel alone. I practiced until my hands stopped needing my eyes.",
		"Loading or nocking, it's all in the fingers now. My eyes stay free for the only thing that matters: where the shot will go.",
		"Hands that need watching are slow hands. Mine learned to work on their own, so my eyes can stay on the quarry.",
	},
	["cls.hunter.pet_bond.w06.001"] = {
		"{pet} has learned my step from everyone else's. I've only just noticed, and it pleases me more than it should.",
		"{pet} waits at the fork now to see which way I'll take. A small thing. Not small.",
		"We have habits now, {pet} and I. Habits are where a bond starts.",
	},
	["cls.hunter.pet_call.w06.001"] = {
		"{pet} arrives at a trot and bumps my hand. Fine, fine, I'm glad too.",
		"{pet} is here, and the day already looks less like work.",
	},
	["cls.hunter.pet_call.w06.002"] = {
		"Two of us again. The count I prefer.",
		"{pet} beside me, and the odds look kinder.",
	},
	["cls.hunter.pet_call.w06.003"] = {
		"{pet} checks the air, checks the ground, checks my pockets. In that order, at least.",
		"{pet} arrives and goes straight for my belt pouch, looking for something to chew. Priorities.",
	},
	["cls.hunter.pet_call.w06.004"] = {
		"With {pet} out, I have eyes behind me. That changes how I walk.",
		"{pet} takes the ground up close. I take the distance. That's how we work.",
	},
	["cls.hunter.pet_call.w06.005"] = {
		"With no one around, I talk to myself. With {pet} here, at least someone pretends to listen.",
		"The silence had gone on long enough. {pet} breaks it just by breathing beside me.",
	},
	["cls.hunter.pet_call.w06.006"] = {
		"{pet} still flinches when I move too fast. We'll get there.",
		"{pet} keeps a careful step away from me. Trust is a trail, not a door.",
	},
	["cls.hunter.pet_call.w06.007"] = {
		"{pet} has started choosing the same side of me every time. The left. I've stopped arguing.",
		"{pet} answers the call now, nearly always. Nearly is a good word for where we are.",
	},
	["cls.hunter.pet_call.w06.008"] = {
		"I don't need to look to know where {pet} is. I hear the steps, and they're the right ones.",
		"{pet} and I have hunted enough to share the pauses as well as the chases.",
	},
	["cls.hunter.pet_call.w06.009"] = {
		"{pet}. I'd know that weight against my knee with my eyes shut.",
		"Together again. Whatever the road was without {pet}, it was only half a road.",
	},
	["cls.hunter.pet_call.w06.010"] = {
		"{pet} drags itself over like a hired hand who hasn't been paid. Fair. I'll fix that.",
		"{pet} sits down at a distance and waits for me to make amends.",
	},
	["cls.hunter.pet_call.w06.011"] = {
		"{pet} bounds in so pleased with itself that I wonder what it got up to while it was away.",
		"{pet} has energy to spare today. I'll try not to fall behind.",
	},
	["cls.hunter.pet_call.w06.012"] = {
		"Hunter and beast, the oldest partnership there is. {pet} seems to know it better than any book.",
		"Before there were cities, there was this: someone with a weapon and an animal at their side. {pet} and I keep the custom.",
	},
	["cls.hunter.pet_call.w06.013"] = {
		"{pet} stretches, yawns, and makes it very clear it was in the middle of something.",
		"I interrupt whatever beasts do when I'm not looking, and {pet} forgives me. Mostly.",
	},
	["cls.hunter.pet_call.w06.014"] = {
		"My job is to keep {pet} fed and whole. Its job is everything else. I think I got the easy half.",
		"{pet} is my responsibility as much as the weapon I carry. More, some days.",
	},
	["cls.hunter.pet_call.w06.015"] = {
		"Somehow {pet} always arrives looking as if it were the one who called me.",
		"{pet} makes an entrance. I only opened the door.",
	},
	["cls.hunter.pet_call.w06.016"] = {
		"The rest is over and {pet} is here. It has done its part; now for mine.",
		"{pet} ready, me ready. The rest is just walking.",
	},
	["cls.hunter.pet_call.w06.017"] = {
		"Stay close, {pet}. Wander off and I'll come find you, and neither of us will enjoy it.",
		"Heel, {pet}. We do this together or not at all.",
	},
	["cls.hunter.pet_dismiss.w06.001"] = {
		"Go and do whatever you do, {pet}. Chase something small for me.",
		"Take the time off, {pet}. You've earned a stretch without me.",
	},
	["cls.hunter.pet_dismiss.w06.002"] = {
		"Without {pet}, the sounds around me rearrange themselves. I'm the loudest thing nearby again.",
		"One set of footsteps now. My ears take a while to believe it.",
	},
	["cls.hunter.pet_dismiss.w06.003"] = {
		"{pet} goes. Both eyes open now: no one is watching my back but me.",
		"Back to doing the listening myself. {pet} made it easy to forget how.",
	},
	["cls.hunter.pet_dismiss.w06.004"] = {
		"{pet} leaves with dignity, which is more than I manage most days.",
		"{pet} doesn't argue. A rare quality in any companion.",
	},
	["cls.hunter.pet_dismiss.w06.005"] = {
		"Off you go, {pet}. Next time we'll know each other a little better.",
		"Rest, {pet}. We're still strangers, but less than before.",
	},
	["cls.hunter.pet_dismiss.w06.006"] = {
		"I let {pet} go, and my hand reaches for its head anyway, out of habit.",
		"Odd, how quickly I start missing {pet}. A few steps, and there it is.",
	},
	["cls.hunter.pet_dismiss.w06.007"] = {
		"Rest up, {pet}. The next fight is coming whether we like it or not.",
		"Go lick your wounds, {pet}, if you've got any. I'll see to mine.",
	},
	["cls.hunter.pet_grief.w06.001"] = {
		"I keep my hand on {pet} longer than there's any reason to.",
		"{pet} fought for me to the end. I'll carry that, with the rest.",
		"Easy, {pet}. I'm here.",
	},
	["cls.hunter.pet_grief.w06.002"] = {
		"Between me and the blow there was {pet}. It always chose that place, and it chose it again.",
		"The hunter's oldest debt: the beast that takes the hurt meant for its keeper. I owe you, {pet}.",
	},
	["cls.hunter.pet_mood.w06.001"] = {
		"{pet} is practically prancing. Whatever I did right, I'd like to remember it.",
		"There's a spring in the step of {pet}. Good food, good hunting: it doesn't take much.",
	},
	["cls.hunter.pet_mood.w06.002"] = {
		"{pet} is neither hungry nor fussing. That's the mood I like best on a long road.",
		"A calm has come over {pet}. Good: that's a beast that trusts its next meal.",
	},
	["cls.hunter.pet_mood.w06.003"] = {
		"{pet} won't meet my eye. I've let things slide, and it has every right to sulk.",
		"A sour look from {pet}. Feed first, hunt later; the order matters.",
	},
	["cls.hunter.pet_mood.w06.004"] = {
		"{pet} growls at me, or does whatever counts as growling for its kind. Message received.",
		"If {pet} could file a complaint, I'd be reading it now.",
	},
	["cls.hunter.pet_mood.w06.005"] = {
		"{pet} looks well. That's my work too, and I'm quietly proud of it.",
		"A happy beast hunts better. {pet} is about to prove it.",
	},
	["cls.hunter.pray.w06.001"] = {
		"Whatever watches over the wild: keep my aim true and my hunger honest, and let nothing I take go to waste.",
		"Spirits of the wild, or whatever answers to that name: a clean shot when it matters, and the sense to hold it when it doesn't.",
	},
	["cls.hunter.quest_complete.w06.001"] = {
		"That's settled. Now, where's the nearest place that sells ammunition?",
		"Whatever this brings in goes straight to ammunition, same as always.",
		"Good. That should keep me in ammunition a little longer.",
	},
	["cls.hunter.quest_complete.w06.002"] = {
		"Thanks, a nod, and then the open road again. It's the road I was waiting for.",
		"Grateful faces are nice. The open ground afterward is nicer.",
		"Kind words, and I mean to keep them. But my eyes are already on the way out to the wild.",
	},
	["cls.hunter.quest_complete.w06.003"] = {
		"They never ask how long I waited. Just whether it's done. That's fair; the waiting was my part.",
		"Nobody wants to hear about the hours of patience behind it. They want the result, and now they have it.",
		"The result is what they see. The patience behind it stays with me, where it belongs.",
	},
	["cls.hunter.quest_complete.w06.004"] = {
		"listens politely to the thanks, but one ear stays pricked toward the world outside.",
		"stows the reward with the care of someone who knows exactly what it will be spent on.",
		"rolls {g:his|her} shoulders like someone setting down a weight that was never on the back.",
	},
	["cls.hunter.quest_complete.w06.005"] = {
		"Easier than tracking, this part. The people who ask are a lot easier to find.",
		"Handed in. Next time, give me something with a bit more running in it.",
		"That one never even tried to get away. I almost miss the chase.",
	},
	["cls.hunter.quest_complete.w06.006"] = {
		"That's one less person waiting on me. I travel lighter owing nothing.",
		"One more thing off my mind. A clear head shoots straighter.",
		"Nothing left hanging. Loose ends snag on everything, out on the trail.",
	},
	["cls.hunter.quest_complete.w06.007"] = {
		"My companion waited through all of it without a single complaint. Better behaved than I was.",
		"The beast is already looking toward the road. On this, as on most things, we agree.",
		"The job's over, and the beast knows it before I say a word. It always does.",
	},
	["cls.hunter.quest_complete.w06.008"] = {
		"People reward me for doing what the wild does every day for free: find, follow, finish. Strange world.",
		"In the wild nobody hands out rewards for a job done well. Here, somebody does. I'll never quite get used to it.",
	},
	["cls.hunter.quest_complete.w06.009"] = {
		"There. Next time you need something found, you know who to ask.",
		"That's taken care of, then. If anything else needs tracking down, I'm not hard to find.",
		"Anything else gone missing, send for me. Finding things is what I do.",
	},
	["cls.hunter.quest_complete.w06.010"] = {
		"Every task teaches me the land a little better: a path I hadn't walked, a stream I hadn't seen. That's the part they don't pay for.",
		"Whatever they wanted, I learned the ground on the way. That I keep, whatever becomes of the reward.",
	},
	["cls.hunter.quest_complete.w06.011"] = {
		"Asked and answered. Point me at the next one.",
		"That's that. If there's more to hunt, I'm listening.",
		"Over and done. What else is out there?",
	},
	["cls.hunter.quest_complete.w06.012"] = {
		"glances at {g:his|her} hands as if surprised they spent so long on something other than the weapon.",
		"unclenches {g:his|her} jaw at last, as near to a sigh of relief as that face ever gets.",
		"tugs a glove straight, finger by finger, the way some people close a book.",
	},
	["cls.hunter.quest_complete.w06.013"] = {
		"Somebody's day is a little easier now. I won't see it, I'll be long gone, but it's a good thought to walk with.",
		"Whatever it was, it mattered to someone. I don't need to understand why to know it was worth the walk.",
		"Small things, mostly, these errands. But a small thing set right can let someone sleep.",
	},
	["cls.hunter.quest_complete.w06.014"] = {
		"They always say it'll be simple. They're never the ones out there doing it.",
		"'A simple job' is what everyone calls work they'd rather not do themselves.",
		"Simple, they called it. Everything's simple from behind a counter.",
	},
	["cls.hunter.quest_complete.w06.015"] = {
		"Promise made, promise kept. The wild doesn't care about either, but I do.",
		"I said I would, and I did. That's most of what I have to offer anyone.",
		"My word went out ahead of me, and now I've caught up with it. A good feeling, that.",
	},
	["cls.hunter.quest_complete.w06.016"] = {
		"Good. Now if you'll excuse me, the wild doesn't wait, and neither do I.",
		"Lovely. Don't take it personally if I leave rather quickly.",
		"Glad to help. Now I'll go back to being hard to find, if that's all right.",
	},
	["cls.hunter.quest_complete.w06.017"] = {
		"Another task finished, another bit of trust earned. Trust is worth more than any reward they put in my hand.",
		"They'll know my face now. In this world, that opens more doors than coin does.",
	},
	["cls.hunter.quest_complete.w06.018"] = {
		"rests a hand on the companion beast for a moment, sharing the end of the job the only way it understands.",
		"trades a look with the companion beast that says, plainly, 'let's go'.",
	},
	["cls.hunter.quest_complete.w06.019"] = {
		"My legs know better than I do how far this one took me. They'll be telling me about it for a while.",
		"However long it took, my feet kept count. Time to rest them, and then more road.",
		"That one cost me some boot leather. Worth it, I suppose. My heels may disagree.",
	},
	["cls.hunter.quest_complete.w06.020"] = {
		"Good. That earns me a proper meal and a rest. Well, a meal.",
		"That'll do nicely. Something hot to eat, somewhere dry to sleep, and I'm off again.",
	},
	["cls.hunter.quest_complete.w06.021"] = {
		"Whoever asked will forget my name by next season. The ground I crossed won't remember me either. That suits me.",
		"Nobody will tell this one by the fire. Most of the work worth doing goes unsung.",
		"No songs for errands like this. Just a job done and a hunter walking off. I've made my peace with that.",
	},
	["cls.hunter.quest_complete.w06.022"] = {
		"accepts the thanks with patience, the same patience {g:he|she} would spend waiting by a waterhole.",
		"is already tightening a strap and settling the weapon on {g:his|her} back before the last word of thanks is out.",
	},
	["cls.hunter.quest_complete.w06.023"] = {
		"I don't need the praise. I need to know it's really finished, and it is. That's enough.",
		"No loose threads. A hunt left half-done follows you around; this one won't.",
	},
	["cls.hunter.quest_progress.w06.001"] = {
		"Part of it. The rest is out there somewhere, leaving signs for anyone who bothers to look.",
		"Not all of it yet. Fine; the trail hasn't gone cold.",
		"One piece found. Whatever's left can't be far; things that belong together rarely are.",
	},
	["cls.hunter.quest_progress.w06.002"] = {
		"makes a small mark of progress in {g:his|her} head and turns back to the search without a pause.",
		"nods to {g:himself|herself}, counts what's still missing, and carries on.",
	},
	["cls.hunter.quest_progress.w06.003"] = {
		"That's everything. Now the easy part: walking back without tripping over my own pride.",
		"All of it, at last. The way back is a trail I already know.",
		"Complete. Time to carry it to whoever's waiting.",
	},
	["cls.hunter.quest_progress.w06.004"] = {
		"Halfway, or near enough. Patience. I've waited longer for less.",
		"Some of it. The rest is hiding. It won't hide forever.",
	},
	["cls.hunter.reputation_change.w06.001"] = {
		"They're starting to trust me. Like a wary animal, trust creeps closer in small, careful steps.",
		"They greet me a shade warmer now. Earning the trust of shy creatures is half my trade; people aren't so different.",
		"They've stopped watching me sideways. Patience works on people too, given long enough.",
	},
	["cls.hunter.rez.w06.001"] = {
		"The wild didn't pause for my death, not for a moment. It never does. Time I caught up with it.",
		"Cold to the bone and stiff as old leather. Whatever put me down will be surprised to see me. Good.",
	},
	["cls.hunter.rezother.w06.001"] = {
		"Up. On your feet. You don't get to leave before me.",
		"Come on, get up. I'm not done walking with you.",
		"Back from the dark, then. Shake it off, we've got ground to cover.",
	},
	["cls.hunter.rezother.w06.002"] = {
		"My hand on the still flank until I feel a stir. Only then do I let myself breathe.",
		"It moves under my hand, and the knot in my chest comes loose.",
	},
	["cls.hunter.thanks.w06.001"] = {
		"Thank you. I'll repay it the way I know how: with a good shot when you need one.",
		"My thanks. If anything ever stalks you, send for me. Hunting the hunters is something I'm good at.",
	},
	["cls.hunter.thanks.w06.002"] = {
		"Thanks. I'm better with beasts than with words, so that'll have to do.",
		"Much obliged. That's most of the talking I'll manage today.",
	},
	["cls.hunter.threat.w06.001"] = {
		"Walk away. I can hit you long before you can reach me, and I won't miss twice.",
		"Every step closer is one more chance for me to stop you. You'll run out of steps.",
		"Turn back the way you came. My aim reaches further than you'd think.",
	},
	["cls.hunter.threat.w06.002"] = {
		"I've tracked bigger and meaner than you. Don't make me add you to the list.",
		"I know how to follow a trail for days. Think about that before you start something.",
		"Run, and I'll follow your tracks. Hide, and I'll read where you went to ground.",
	},
	["cls.hunter.threat.w06.003"] = {
		"One more word, and I stop holding my companion back.",
		"My friend here has been patient. I'm not sure how much longer that will last.",
	},
	["cls.hunter.threat.w06.004"] = {
		"You'd make a lovely target. Don't take that as a compliment.",
		"From here you're just about the size of a good shot. Just saying.",
		"You're standing exactly where I'd want you. Maybe move?",
	},
	["cls.hunter.threat.w06.005"] = {
		"readies a shot without once breaking eye contact.",
		"lets the weapon rise an inch, no more, and waits to see whether that is enough.",
	},
	["cls.hunter.victory.w06.001"] = {
		"runs a thumb over the ammunition left, counting without seeming to.",
		"checks how much ammunition remains, and pulls a face at the answer.",
		"tallies the shots spent with a glance at the pouch, lips moving silently.",
	},
	["cls.hunter.victory.w06.002"] = {
		"That one cost me more ammunition than it was worth.",
		"Expensive, that. Next time I'll ask the price first.",
		"There goes a handful of ammunition I'll never see again.",
	},
	["cls.hunter.victory.w06.003"] = {
		"Each fight teaches me the distance a little better. That one had a lesson in it too.",
		"There's a lesson about range hidden in that fight. I'll dig it out on the walk.",
		"Range, timing, footing. I'll go over all three later, slowly, while it's still fresh.",
	},
	["cls.hunter.victory.w06.004"] = {
		"Someone should have seen that last shot. Pity.",
		"Clean through. I ought to be keeping a tally of these.",
		"That last one was a beauty. I'd frame it if I could.",
	},
	["cls.hunter.victory.w06.005"] = {
		"crouches where the foe fell and studies the marks left in the ground, as if reading a last letter.",
		"kneels a moment by the fallen foe, reading the scuffs and prints of the fight as if they might teach something.",
	},
	["cls.hunter.victory.w06.006"] = {
		"You'd have done better to run when you first saw me.",
		"Running would've been smarter. I'd still have caught you, but smarter.",
		"Next time, bolt the moment you spot me. It won't help, but it's better form.",
	},
	["cls.hunter.victory.w06.007"] = {
		"There's a den or a nest somewhere this one won't go back to. I try not to think about it, and I do.",
		"It had a range and a trail of its own, the same as me. Now there's one fewer out there.",
	},
	["cls.hunter.victory.w06.008"] = {
		"Good animal. I'll see none of it goes to waste.",
		"A fine creature. If there had been another way, I'd have taken it.",
	},
	["cls.hunter.victory.w06.009"] = {
		"You fought the way you walk: loud and easy to read.",
		"Heavy feet, loud breathing, wide swings. You were never going to surprise me.",
	},
	["cls.hunter.victory.w06.010"] = {
		"drops a hand onto the companion's back for a moment, a silent word of thanks.",
		"gives the beast a pat and a low word, and for a while they simply get their breath back together.",
		"crouches to look the companion over for wounds before so much as glancing at the fallen foe.",
	},
	["cls.hunter.victory.w06.011"] = {
		"You held that one perfectly. Half the shots were yours, really.",
		"All right, show-off. Yes, you did very well.",
		"You kept it off me the whole time. Don't think I didn't notice.",
	},
	["cls.hunter.victory.w06.012"] = {
		"It took a few blows meant for me. Food for it first, then for me.",
		"First thing: see how it's doing. It always takes the hits that were mine.",
	},
	["cls.hunter.victory.w06.013"] = {
		"Your share's coming, don't look at me like that.",
		"Yes, yes, you'll get fed. Let me catch my breath first.",
	},
	["cls.hunter.victory.w06.014"] = {
		"Before anyone asks: no, I don't need every weapon that drops. Just most of them.",
		"If it dropped something sharp, I'll only look. I swear it on my aim.",
	},
	["cls.hunter.victory.w06.015"] = {
		"Good holding up front. All I had to do was not miss.",
		"You kept it busy, I kept the shots coming. Fair split.",
	},
	["cls.hunter.victory.w06.016"] = {
		"slings the weapon back into place with a practiced roll of the shoulder.",
		"lets the weapon hang loose at {g:his|her} side and flexes the fingers that held it.",
		"settles the weapon across {g:his|her} back and stretches until something in the shoulder pops.",
	},
	["cls.hunter.victory.w06.017"] = {
		"My hands are steadier during the fight than after. Funny how that works.",
		"Now the shaking comes. Never while aiming, always once it's done.",
		"Steady as a post through every shot, and now my fingers won't keep still.",
	},
	["cls.hunter.victory.w06.018"] = {
		"That's done. The next trail won't follow itself.",
		"Done here. There's always another set of tracks.",
		"Finished. Somewhere ahead, something else is leaving prints for me.",
	},
	["cls.hunter.victory.w06.019"] = {
		"I hesitated once in there. Only once, but I felt it.",
		"One shot came late. I know which one. Fix it before the next hunt.",
		"My feet were wrong for a moment in the middle. A small thing. Small things get hunters killed.",
	},
	["cls.hunter.victory.w06.020"] = {
		"That's what happens when you step into my sights.",
		"Getting into my aim is easy. Getting out of it, never.",
		"You wandered into my line of sight. That was the whole mistake.",
	},
	["cls.hunter.victory.w06.021"] = {
		"wipes a sleeve across {g:his|her} brow and squints into the distance, already looking for the next sign.",
		"draws the back of a wrist across {g:his|her} forehead and turns to look for tracks.",
		"straightens up, rolls {g:his|her} neck once, and starts reading the ground for what comes next.",
	},
	["cls.hunter.victory.w06.022"] = {
		"It's work. Good work, honest work. I tell myself that every time, and most times I believe it.",
		"A hunter kills to eat, or to keep others safe. I'm fairly sure this was one of those.",
		"Needful. That's the word I use. It sits better some days than others.",
	},
	["cls.hunter.victory.w06.023"] = {
		"Not a scratch on me. Well. Not a big one.",
		"I'll call that a good hunt. Nobody needs to hear about the near miss.",
		"Clean work, if you don't count the bit where I nearly tripped.",
	},
	["cls.hunter.victory.w06.024"] = {
		"The kill is the smallest part of a hunt. The waiting before and the quiet after are most of it.",
		"Most of hunting is patience. The end comes quick, and then it's patience again.",
		"A long wait, a short moment, a long quiet. Every hunt has the same shape.",
	},
	["cls.hunter.victory.w06.025"] = {
		"Whatever's next, I'd like it at a civil distance. Forty paces would do.",
		"Next time, a polite distance, please. That's all I ask of anything.",
		"A fight at forty paces is a conversation. Any closer is just rude.",
	},
	["cls.hunter.victory.w06.026"] = {
		"turns the weapon over in {g:his|her} hands, checking it for any harm the fight might have done.",
		"runs a careful eye along the weapon, the way some people look a friend over for wounds.",
		"sights down the weapon at nothing in particular, making sure it still shoots where it looks.",
	},
	["cls.hunter.victory.w06.027"] = {
		"That was a big one. I'm allowed to be a little pleased.",
		"Took its time falling, that one. Worth every shot.",
	},
	["cls.hunter.victory.w06.028"] = {
		"It was stronger than me. Distance and patience made up the difference. Remember that.",
		"By rights that one outmatched me. Rights count for little against a good line of fire.",
	},
	["cls.hunter.victory.w06.029"] = {
		"Stay down this time. Whoever raised you can do their own hunting.",
		"Back into the earth with you. It's where you belong.",
	},
	["cls.hunter.victory.w06.030"] = {
		"Quick and clean. I owe that much to anything I hunt.",
		"Never more pain than the hunt needs. That rule I don't bend.",
		"Swift, and no crueler than it had to be. That's the only way I'll do this.",
	},
	["cls.hunter.victory.w06.031"] = {
		"Nobody to tell. The wild saw it, and the wild doesn't gossip.",
		"Only me to know how well that went. That's enough.",
	},
	["cls.hunter.victory.w06.032"] = {
		"lifts {g:his|her} face to the air and breathes in slowly, reading what else might be close.",
		"tests the air with a long breath, as if the next danger could be smelled before it was seen.",
		"stands with nostrils flared a moment, sorting the smells the fight stirred up from the ones that were there before.",
	},
	["cls.hunter.victory.w06.033"] = {
		"My heart's still racing. That's the part I'd never admit to enjoying.",
		"Still buzzing all the way to the fingertips. A good hunt does that.",
		"Every sense still wide open. It takes a while to close them again, and I'm in no hurry.",
	},
	["cls.hunter.victory.w06.034"] = {
		"Down. Good. Now, which way was I going?",
		"There. Back to the tracking.",
		"Right. Where was I? Ah, yes. Following something.",
	},
	["cls.hunter.victory.w06.035"] = {
		"Shoulders down. Jaw loose. It's over; let the body hear it.",
		"Unclench. Every bit of me is still braced for the next shot.",
		"I'm still holding my breath. Let it go. There.",
	},
	["cls.hunter.victory.w06.036"] = {
		"I'd like to thank my weapon, my eye, and that one lucky shot.",
		"Credit goes to steady hands and a forgiving target.",
		"Honestly? Half skill, half the foe being terrible at dodging.",
	},
	["cls.hunter.battle.w32.close.001"] = {
		"Which side do you favor? No, don't tell me. Show me.",
		"Everybody has a better side. Show me yours, and I'll go and stand by the other one.",
	},
	["cls.hunter.battle.w32.close.002"] = {
		"I carry a knife for callers who come too near.",
		"Closer? By all means. There's a whole other side of my belt you haven't met.",
		"Come and lean on me if you like. I've got something at the hip for that.",
	},
	["cls.hunter.battle.w32.close.003"] = {
		"What is it you're after, me or the pack? The pack is heavier.",
		"If it's the dried meat you want, you could have asked. It isn't even good.",
	},
	["cls.hunter.battle.w32.close.004"] = {
		"Too close to aim? Then I'll stop aiming and start hitting.",
		"Crowd me, and I put the good manners away along with the sights.",
	},
	["cls.hunter.battle.w32.close.005"] = {
		"Go ahead and feint. I'd like to see how bad it is.",
		"A feint is a lie told with the shoulders. Try one on me.",
		"If you mean to fool me with the first move, make it a pretty one.",
	},
	["cls.hunter.battle.w32.close.006"] = {
		"There's one good swing in me for anyone who walks right up. Who wants it?",
		"I keep a single heavy swing for close visitors. You're welcome to it.",
	},
	["cls.hunter.battle.w32.close.007"] = {
		"I'd offer you a hand, but both of mine are busy.",
		"No handshake, I'm afraid. My hands have other plans for you.",
	},
	["cls.hunter.battle.w32.close.008"] = {
		"This is no duel. I kick.",
		"Nobody's keeping score here, so I'll warn you once: I use my knees.",
		"If you came for a tidy bout with rules, you came to the wrong person.",
	},
	["cls.hunter.battle.w32.close.009"] = {
		"Keep looking over there. Yes, exactly there.",
		"Don't mind this hand. The other one is far more interesting.",
	},
	["cls.hunter.battle.w32.close.010"] = {
		"Push as hard as you please. I don't intend to be there when it lands.",
		"Put all your weight behind it. I'll step aside and let you keep it.",
	},
	["cls.hunter.battle.w32.close.011"] = {
		"Straight on, or round the side? Choose. I'm only guarding two of the three.",
		"I can cover my front and one flank. Guess which flank, and make it interesting.",
	},
	["cls.hunter.battle.w32.close.012"] = {
		"Whatever that was going to be, do it slower.",
		"Could you do that half as fast? I'd like to see where it's best to hit you.",
	},
	["cls.hunter.battle.w32.close.013"] = {
		"Show me how you turn. Everything is slow on the turn.",
		"Come round me, then. It's the turning I want to see.",
	},
	["cls.hunter.battle.w32.close.014"] = {
		"Near misses still count as misses. I'm very strict about it.",
		"Miss me by a hair or by a furlong, I'll thank you just the same.",
	},
	["cls.hunter.battle.w32.close.015"] = {
		"This edge has opened a lot of leather. It isn't proud.",
		"The knife's for skinning and for cheese. Don't make me add you to the list.",
	},
	["cls.hunter.battle.w32.close.016"] = {
		"Stay off my toes and I'll stay off yours, if you've brought any.",
		"Mind where you tread. These feet are the only pair I have.",
	},
	["cls.hunter.battle.w32.close.017"] = {
		"Closer is closer for me too. Remember that.",
		"Every bit you gain on me, I gain on you. Think it over.",
	},
	["cls.hunter.battle.w32.close.018"] = {
		"One low cut, and you'll move like a table with three legs.",
		"I'm going to spoil your stride first. The rest can take all the time it needs.",
	},
	["cls.hunter.battle.w32.close.019"] = {
		"Swing and miss, please. I answer a miss very quickly.",
		"The best thing you can do for me is strike where I was standing.",
	},
	["cls.hunter.battle.w32.close.020"] = {
		"If you see me drop, do be convinced. It helps.",
		"Should I suddenly fall over, kindly go and bother somebody else.",
	},
	["cls.hunter.battle.w32.close.021"] = {
		"What does it keep covered? Start there.",
		"Everyone guards something without meaning to. Find the part it keeps away from me.",
		"One side of it always hangs back a little. I want to know what that side is hiding.",
	},
	["cls.hunter.battle.w32.close.022"] = {
		"Does it want me dead, or only gone? Those are two different fights.",
		"Find out what it wants. My ground, my skin, or just the last word?",
	},
	["cls.hunter.battle.w32.close.023"] = {
		"There's a small hitch before anything commits itself. Wait for the hitch.",
		"Look for the gathering, the little sinking down. Then don't be there.",
	},
	["cls.hunter.battle.w32.close.024"] = {
		"If it comes straight, go slantwise.",
		"A straight rush wants a straight retreat. Give it a corner to deal with.",
	},
	["cls.hunter.battle.w32.close.025"] = {
		"Don't block. Be somewhere else. It's cheaper.",
		"Catching a blow on the arm is a way of paying for it. Move the arm.",
	},
	["cls.hunter.battle.w32.close.026"] = {
		"The weapon would make a decent club. I'd apologize to it afterward.",
		"If I have to, I'll hit it with the wrong end of everything I own.",
	},
	["cls.hunter.battle.w32.close.027"] = {
		"Elbow, knee, shoulder, hip. Count those as weapons too.",
		"When the hands are busy there are still two elbows, and nobody ever watches elbows.",
	},
	["cls.hunter.battle.w32.close.028"] = {
		"Once is chance. If it does the same thing twice, that's a habit, and I can use it.",
		"Wait for it to repeat itself. Everything does.",
		"Two of anything makes a pattern. I only need the second one to go past me.",
	},
	["cls.hunter.battle.w32.close.029"] = {
		"And what am I showing it? Which way am I leaning?",
		"I look at a spot just before I step there. It may have noticed. Look elsewhere.",
		"Reading works both ways. Give it a page with nothing on it.",
	},
	["cls.hunter.battle.w32.close.030"] = {
		"Does it know how to fight, or only how to win quickly?",
		"Plenty of things are good at the beginning. See what it's like in the middle.",
	},
	["cls.hunter.battle.w32.close.031"] = {
		"After the swing, not during it. That's when there's room.",
		"A blow has to be taken back before it can be given twice. That's my moment.",
	},
	["cls.hunter.battle.w32.close.032"] = {
		"Stay at its side, if it has sides. Fronts are where things happen to people.",
		"Whatever the front of it is, I don't want to be standing there.",
	},
	["cls.hunter.battle.w32.close.033"] = {
		"The close weapon feels like someone else's shoes. Wear them anyway.",
		"I like it less, up close. Nobody asked what I like.",
	},
	["cls.hunter.battle.w32.close.034"] = {
		"Let it miss, then bite back at once. The gap closes faster than it opens.",
		"Dodge and strike in one movement. If I stop to admire the dodge, I've wasted it.",
	},
	["cls.hunter.battle.w32.close.035"] = {
		"tilts {g:his|her} head, reading the foe from the bottom of the page upward.",
		"looks the foe over the way a buyer looks over a mule, sparing nothing and saying nothing.",
	},
	["cls.hunter.battle.w32.close.036"] = {
		"slips one shoulder out of line while the feet stay where they were.",
		"turns side-on, leaving as little of {g:himself|herself} to hit as can be managed.",
	},
	["cls.hunter.battle.w32.close.037"] = {
		"eases the knife a thumb's width out of the sheath and leaves it there, waiting.",
		"loosens the knife with a thumb, just enough that it won't stick if it's wanted.",
	},
	["cls.hunter.battle.w32.close.038"] = {
		"answers the foe's smallest movement with one just like it, half a beat late.",
		"copies the foe's last shift of weight, nodding a little, like someone learning a dance.",
	},
	["cls.hunter.battle.w32.close.039"] = {
		"turns the weapon about, weighing how it would serve as a club.",
		"shifts the grip until the heaviest part of the weapon is the part that points at the foe.",
	},
	["cls.hunter.battle.w32.close.040"] = {
		"goes round in a slow curve, and the same shoulder leads all the way.",
		"circles the foe without ever crossing one foot over the other.",
	},
	["cls.hunter.battle.w32.close.041"] = {
		"watches for something, finds it, and lets one corner of the mouth move.",
		"notices something about the foe, and by the look of it, it's good news.",
	},
	["cls.hunter.battle.w32.close.042"] = {
		"raises an elbow on guard while the other hand is already busy lower down.",
		"lifts one forearm as a fence and gets on with things behind it.",
	},
	["cls.hunter.battle.w32.close.043"] = {
		"swings the close weapon once through empty air to remember what it weighs.",
		"gives whatever will serve at arm's length one short trial swing, then another, shorter.",
	},
	["cls.hunter.battle.w32.close.044"] = {
		"tucks in chin and elbows, making a smaller parcel of {g:himself|herself}.",
		"draws in everything that sticks out, as one does in a crowded doorway.",
	},
	["cls.hunter.battle.w32.close.045"] = {
		"shows the foe one empty hand, and is in no hurry to show the other.",
		"holds an open palm out to one side, where it will be looked at.",
	},
	["cls.hunter.battle.w32.close.046"] = {
		"sways back from the waist, finding out how far back there is.",
		"bends away a little, then a little less, trying how small a dodge might do.",
		"leans out of a blow that may or may not be coming, and comes up straight.",
	},
	["cls.hunter.battle.w32.close.047"] = {
		"glances low, at whatever the foe stands on, and chooses where the first cut goes.",
		"lowers the close weapon to about shin height, looking entirely innocent.",
	},
	["cls.hunter.battle.w32.close.048"] = {
		"feints to the left, seems to think better of it, and feints to the right.",
		"starts one way, stops, and goes the other, with the air of having been undecided on purpose.",
	},
	["cls.hunter.battle.w32.close.049"] = {
		"You've already made up your mind, haven't you? It shows.",
		"There. You decided something just now. Would you like to tell me, or shall I guess?",
	},
	["cls.hunter.battle.w32.close.050"] = {
		"I shouldn't tell you, but you leave one side open.",
		"Some free advice: guard the other side. No, the other other side.",
	},
	["cls.hunter.battle.w32.close.051"] = {
		"You'd like me to back away. I'd like to see you earn it.",
		"Don't count on me giving ground every single time.",
	},
	["cls.hunter.battle.w32.close.052"] = {
		"Lay a hand on this pack and I'll charge you for storage.",
		"Hands off the pack. I know where everything is in there, more or less.",
	},
	["cls.hunter.battle.w32.close.053"] = {
		"Was that the whole swing, or is there more behind it?",
		"If that's how you open, I'm curious how you plan to finish.",
	},
	["cls.hunter.battle.w32.close.054"] = {
		"Let it have the sleeve. Sleeves can be mended.",
		"Give up cloth before skin, skin before bone. In that order, and grudgingly.",
	},
	["cls.hunter.battle.w32.close.055"] = {
		"Something in it always moves first. Find out which part.",
		"With most it's the chin, or a shoulder. With this one I'll have to learn the sign.",
	},
	["cls.hunter.battle.w32.close.056"] = {
		"A handful of dirt is a weapon too, if there's any dirt.",
		"Anything within reach is a tool. A belt, a pan, whatever's lying on the floor.",
		"What have I got that isn't a weapon and would hurt anyway?",
	},
	["cls.hunter.battle.w32.close.057"] = {
		"It expects me to run. I was rather planning to. Walk, then.",
		"Running is what it would like. Do it sideways, at least.",
	},
	["cls.hunter.battle.w32.close.058"] = {
		"Let it watch the weapon. I'll be busy with my feet.",
		"As long as the weapon is all it minds, the rest of me can get on with things.",
	},
	["cls.hunter.battle.w32.close.059"] = {
		"If it gets inside my guard, go further in. There's no room to swing in there.",
		"Nearer than it likes. Sometimes that's the safest spot.",
	},
	["cls.hunter.battle.w32.close.060"] = {
		"I'm good at a distance. This may be over before I get one.",
		"What if there's no getting away from it? Then I've got two hands and a bad temper.",
	},
	["cls.hunter.battle.w32.close.061"] = {
		"Small steps now. Big steps are for after.",
		"Both soles near the floor. Anyone in mid-leap has already chosen where to land.",
	},
	["cls.hunter.battle.w32.close.062"] = {
		"looks at the foe as one looks at a stranger who has sat down at the wrong table.",
		"gives the foe a long stare, the kind kept for guests who arrive early.",
	},
	["cls.hunter.battle.w32.close.063"] = {
		"plants a forearm across {g:his|her} chest and dares the first blow to find a way round it.",
		"shifts the weapon crosswise, a thin sort of gate, but shut.",
	},
	["cls.hunter.battle.w32.close.064"] = {
		"Near is fine. I've got something for near.",
		"Come in close and find out what else I take hunting besides patience.",
	},
	["cls.hunter.battle.w32.close.065"] = {
		"Round and round, then. Tell me when you're dizzy.",
		"I circle, you turn. One or the other will tire of it, and I rather like walking.",
	},
	["cls.hunter.battle.w32.close.066"] = {
		"Don't look so pleased with yourself. All you've got so far is my attention.",
		"You have my full attention. People have regretted less.",
	},
	["cls.hunter.battle.w32.close.067"] = {
		"Only want to get past me? Go. I'll even step aside.",
		"Is it me you want, or just the way out? I can move over.",
	},
	["cls.hunter.battle.w32.close.068"] = {
		"Maybe it wants nothing but room. Maybe. Keep a hand on the knife.",
		"Does it want this fight, or did it just find itself in one? So did I, if so.",
	},
	["cls.hunter.battle.w32.close.069"] = {
		"Elbows out, is it? Two can be rude.",
		"As a rule I make room for people. For you, an exception.",
		"Shove if you must. I shove back, and I have bony elbows.",
	},
	["cls.hunter.battle.w32.close.070"] = {
		"Interesting. Do that once more.",
		"Now where did you pick up that trick? It's wasted on you.",
		"I can't tell if that's done very badly or very well. Show me.",
	},
	["cls.hunter.battle.w32.close.071"] = {
		"This much room is mine. Step into it and you pay for it.",
		"There's a circle round me as wide as my arm. Visitors get hurt in it.",
	},
	["cls.hunter.battle.w32.close.072"] = {
		"studies how the foe holds together, as one studies a knot before picking at it.",
		"lets the foe's first movement go unanswered, only marking how it was made.",
	},
	["cls.hunter.battle.w32.close.073"] = {
		"leans in where anyone sensible would lean away.",
		"takes a half step closer, for reasons best known to {g:himself|herself}.",
	},
	["cls.hunter.battle.w32.close.074"] = {
		"Quick to start, slow to stop? Or the other way round? That's all I need to know.",
		"How long does it take to change its mind? Let's offer it something false and count.",
	},
	["cls.hunter.battle.w32.footing.001"] = {
		"My feet first. Then you.",
		"Give me a moment to find where to put my feet. You'll regret it.",
		"Feet settled, head clear, you in front. That's the order, and I'm on the first part.",
	},
	["cls.hunter.battle.w32.footing.002"] = {
		"I'd pay good coin for a low wall just now.",
		"Should there be no cover, you'll see how I manage without it.",
	},
	["cls.hunter.battle.w32.footing.003"] = {
		"I've already picked my way out. Have you?",
		"One of these sides is my way out. I'm not telling you which.",
		"Exits first, pleasantries second.",
	},
	["cls.hunter.battle.w32.footing.004"] = {
		"Watch where you're going. I'm certainly watching where I am.",
		"Careful. Somebody here is going to trip, and I've practiced falling.",
	},
	["cls.hunter.battle.w32.footing.005"] = {
		"I'll take the bad footing. It's bad for you too.",
		"You can have the good ground. I'll have the awkward bit, where nobody likes to follow.",
	},
	["cls.hunter.battle.w32.footing.006"] = {
		"Aim where I am and you'll hit where I was.",
		"Keep to one place? Me? Put that out of your mind.",
		"I'm not where you last looked. Get used to it.",
	},
	["cls.hunter.battle.w32.footing.007"] = {
		"You over there, me over here. Simple as that.",
		"Stay on that side and nobody trips over anybody.",
	},
	["cls.hunter.battle.w32.footing.008"] = {
		"As long as you're in front of me, I'm well placed.",
		"I can do without a wall at my back. I only need you not to be there.",
	},
	["cls.hunter.battle.w32.footing.009"] = {
		"A little ground I'll give you. The rest you'll have to earn.",
		"I give ground the way an innkeeper gives change: to the copper, and grudgingly.",
	},
	["cls.hunter.battle.w32.footing.010"] = {
		"Somewhere to stand and something to shoot. I don't ask much.",
		"An even place for two feet, that's all I want from the world.",
		"Room to turn around in. Is that so much to ask?",
	},
	["cls.hunter.battle.w32.footing.011"] = {
		"Round and round, if you like. I can keep this up.",
		"I'll keep circling you until somebody gets dizzy.",
	},
	["cls.hunter.battle.w32.footing.012"] = {
		"Follow me, by all means. I'm choosing where.",
		"Go ahead and chase. The road is mine to pick.",
		"If you're coming along, keep up. I'm quicker backward than I look.",
	},
	["cls.hunter.battle.w32.footing.013"] = {
		"If I fall over, that was on purpose.",
		"Should I trip, kindly look the other way.",
		"Any stumbling you see from now on is strategy.",
	},
	["cls.hunter.battle.w32.footing.014"] = {
		"Don't get between me and the way out. My manners end there.",
		"Leave my way back clear. I'm asking once.",
	},
	["cls.hunter.battle.w32.footing.015"] = {
		"This will do. It isn't pretty, but it will do.",
		"I've stood in worse spots. None come to mind, but I have.",
		"Fine. Here, then. Being choosy takes time.",
	},
	["cls.hunter.battle.w32.footing.016"] = {
		"This spot is mine. For now, at least.",
		"Here. Decided. I don't budge from here until I change my mind.",
	},
	["cls.hunter.battle.w32.footing.017"] = {
		"Corner me? You'd need more corners.",
		"I look into corners so I don't end up in them.",
	},
	["cls.hunter.battle.w32.footing.018"] = {
		"The retreat's all planned, so now I can be bold.",
		"I work out how to leave first. It makes me so much braver.",
	},
	["cls.hunter.battle.w32.footing.019"] = {
		"I'd rather be up on something. A rock, a table, your nerves.",
		"Something to climb would be nice. I'll make do with what's under me.",
	},
	["cls.hunter.battle.w32.footing.020"] = {
		"I'm going left. You're welcome to guess when.",
		"Left, I think. No, your left. Never mind, just watch.",
	},
	["cls.hunter.battle.w32.footing.021"] = {
		"I stand where I choose. You'll stand where I let you.",
		"Where I plant my feet is my business. Where you end up is my business too.",
		"This is my place. If you object, come and argue.",
	},
	["cls.hunter.battle.w32.footing.022"] = {
		"Take the ground, if you want it. I'm not made of it.",
		"Push me back ten paces and you've won ten paces. Nothing else.",
	},
	["cls.hunter.battle.w32.footing.023"] = {
		"Seeing me drop is no reason to come and look. Or do, I won't mind.",
		"When I go down, count to ten before you celebrate.",
	},
	["cls.hunter.battle.w32.footing.024"] = {
		"Feet, you know the work. Get on with it.",
		"Off this spot, you lazy feet. Move.",
	},
	["cls.hunter.battle.w32.footing.025"] = {
		"Is there anything about that's thicker than I am? Look for that first.",
		"Cover. A post, a crate, a slow acquaintance. Anything.",
		"Something to get behind. And if there's nothing, then quick feet.",
	},
	["cls.hunter.battle.w32.footing.026"] = {
		"Behind cover I'm safe and no use at all. Lean out.",
		"Cover hides me from trouble and trouble from me. Better not to grow fond of it.",
	},
	["cls.hunter.battle.w32.footing.027"] = {
		"What's behind me? I should have wondered a little sooner.",
		"Back is a direction too. Check it.",
	},
	["cls.hunter.battle.w32.footing.028"] = {
		"Two ways out are better than one. One is better than hope.",
		"Find the exit before I need it. Once I need it, I'll be busy.",
		"Getting in took no thought at all. Getting out deserves some.",
	},
	["cls.hunter.battle.w32.footing.029"] = {
		"Off the heels. Nobody ever dodged from the heels.",
		"Weight forward. Heels are for conversation.",
		"Lean in a little. Falling back takes no skill.",
	},
	["cls.hunter.battle.w32.footing.030"] = {
		"Out of the middle. In the middle, things arrive from every side.",
		"The center belongs to everyone. An edge could be just mine.",
	},
	["cls.hunter.battle.w32.footing.031"] = {
		"Stepping back is free until there's something behind the heel.",
		"Backward is fine. Backward without looking is how people end up sitting down in a fight.",
	},
	["cls.hunter.battle.w32.footing.032"] = {
		"Sideways. Everyone expects forward or back.",
		"Try slipping off to the side. It's the one direction nobody plans for.",
	},
	["cls.hunter.battle.w32.footing.033"] = {
		"If I have to run, where to? Away is not a place.",
		"Choose where the running ends before it starts.",
		"Running is easy. Arriving is the part that needs a plan.",
	},
	["cls.hunter.battle.w32.footing.034"] = {
		"Poor choice of spot. It's mine now.",
		"I picked this place in the blink of an eye, and now I have to live in it.",
	},
	["cls.hunter.battle.w32.footing.035"] = {
		"A good position is one I can leave.",
		"Lovely position. Could I get out of it in a hurry? No? Then it's a cage.",
	},
	["cls.hunter.battle.w32.footing.036"] = {
		"Flat, slick or loose? Let the soles answer.",
		"What's underfoot? That decides how brave I'm allowed to be.",
		"Ask the ground first. It has ruined better plans than mine.",
	},
	["cls.hunter.battle.w32.footing.037"] = {
		"Never cross the feet. Everything else I can improvise.",
		"Feet apart, toes out of each other's way. The rest is allowed to be a mess.",
	},
	["cls.hunter.battle.w32.footing.038"] = {
		"There's always one thing on the ground waiting for my ankle. Where is it?",
		"Something down there means to trip me. I'd like to meet it first.",
	},
	["cls.hunter.battle.w32.footing.039"] = {
		"Everybody wants the high place. Everybody looks there, too.",
		"High up is good. Low down and forgotten is sometimes better.",
	},
	["cls.hunter.battle.w32.footing.040"] = {
		"My good side is the other one. Turn, turn.",
		"Let it come around to my better side. I can spare two steps for that.",
	},
	["cls.hunter.battle.w32.footing.041"] = {
		"Retreat in a curve. Straight lines run out.",
		"Never back away in a straight line. Bend it, and the room lasts longer.",
	},
	["cls.hunter.battle.w32.footing.042"] = {
		"sends one foot out to try the ground and lets the other wait for news.",
		"presses a sole down, shifts it a little, and only then leans on it.",
		"taps the ground twice with a toe, the way one knocks at a door.",
	},
	["cls.hunter.battle.w32.footing.043"] = {
		"looks left and right for anything to stand behind.",
		"casts about for cover with quick turns of the head, already making do without.",
	},
	["cls.hunter.battle.w32.footing.044"] = {
		"drags a heel across the ground in front: a line, more or less.",
		"makes a small mark with the toe, as if to say that this is far enough.",
	},
	["cls.hunter.battle.w32.footing.045"] = {
		"sinks an inch at the knees and stays there.",
		"bends the knees slightly, and all at once looks much harder to push.",
	},
	["cls.hunter.battle.w32.footing.046"] = {
		"feels backward with one heel and remembers whatever it finds.",
		"sweeps one foot behind, clearing away whatever might have been there.",
	},
	["cls.hunter.battle.w32.footing.047"] = {
		"shifts from one foot to the other until the weight sits right.",
		"rocks twice from heel to toe, looking for the middle.",
	},
	["cls.hunter.battle.w32.footing.048"] = {
		"checks where {g:he|she} could run to, and then doesn't run.",
		"glances at the way out, then at the foe, then once more at the way out.",
		"learns the way out by heart in a single look.",
	},
	["cls.hunter.battle.w32.footing.049"] = {
		"goes sideways, like a crab with a purpose.",
		"moves at a slant, never quite toward and never quite away.",
	},
	["cls.hunter.battle.w32.footing.050"] = {
		"takes two short steps where one long one would have done.",
		"moves in small steps, so that neither foot is ever far from the other.",
	},
	["cls.hunter.battle.w32.footing.051"] = {
		"wedges the back foot down the way one props a door.",
		"sets the rear foot at an angle and leans on it until it holds.",
	},
	["cls.hunter.battle.w32.footing.052"] = {
		"tucks in both elbows and takes up less of the world.",
		"draws in shoulders and elbows until there's rather less of {g:him|her} about.",
	},
	["cls.hunter.battle.w32.footing.053"] = {
		"steps off the spot as though it had grown hot.",
		"changes places with the air of someone getting out of a bad bargain.",
	},
	["cls.hunter.battle.w32.footing.054"] = {
		"keeps to the outside of the curve and leaves the turning to the foe.",
		"walks a slow half circle, weapon level, in no haste to close it.",
	},
	["cls.hunter.battle.w32.footing.055"] = {
		"gives way one step, exactly one, and stops.",
		"yields a single pace and looks as if a debt had been paid.",
		"moves back once, on purpose, and makes the purpose plain.",
	},
	["cls.hunter.battle.w32.footing.056"] = {
		"swings the weapon a little left and right, learning how much room there is.",
		"spreads both elbows for an instant, then nods at what they didn't touch.",
	},
	["cls.hunter.battle.w32.footing.057"] = {
		"straightens from the ground up: feet, hips, shoulders, weapon.",
		"lines up back foot, shoulder and aim, and checks each one in turn.",
	},
	["cls.hunter.battle.w32.footing.058"] = {
		"chooses the next place to stand before leaving this one.",
		"picks out a spot a few paces off and nods to it, as if making an appointment.",
	},
	["cls.hunter.battle.w32.footing.059"] = {
		"plants both feet, considers them, and moves the left one.",
		"is almost happy with {g:his|her} stance. Almost.",
		"adjusts one foot, then the other, then the first one after all.",
	},
	["cls.hunter.battle.w32.footing.060"] = {
		"moves first and aims after, in no doubt about the order.",
		"gets into place before so much as glancing along the weapon.",
	},
	["cls.hunter.battle.w32.footing.061"] = {
		"hurries the feet and keeps the head level, like someone carrying soup.",
		"moves fast from the waist down and not at all from the waist up.",
	},
	["cls.hunter.battle.w32.footing.062"] = {
		"edges away by inches, too politely to call it a retreat.",
		"opens a little space, then a little more, like a guest drifting toward the door.",
	},
	["cls.hunter.battle.w32.nerve.001"] = {
		"My stomach votes against this. It's been outvoted.",
		"There goes the stomach, lodging its complaint. Noted, and filed at the bottom of the drawer.",
	},
	["cls.hunter.battle.w32.nerve.002"] = {
		"Fear tastes of old coins. There it is, under the tongue.",
		"A taste of metal in the mouth. So I'm afraid. Good to know, and now to work.",
	},
	["cls.hunter.battle.w32.nerve.003"] = {
		"Yes, I'm afraid. You'd be surprised how well I work that way.",
		"Afraid? A little. It keeps my sums honest.",
		"Scared, since you didn't ask. It won't help you any.",
	},
	["cls.hunter.battle.w32.nerve.004"] = {
		"flexes the fingers one after the other, unhurried, like someone counting out a debt.",
		"opens and closes one hand, twice, then leaves it alone.",
	},
	["cls.hunter.battle.w32.nerve.005"] = {
		"There's the hunger that has nothing to do with supper. I know it a little too well.",
		"Part of me just sat up and licked its lips. I'd rather not look at it closely.",
	},
	["cls.hunter.battle.w32.nerve.006"] = {
		"I'd have been perfectly happy with nothing happening at all.",
		"A small part of me was hoping this would come to nothing. Small parts get disappointed.",
	},
	["cls.hunter.battle.w32.nerve.007"] = {
		"I had other plans for the next few minutes. Very dull ones. I miss them already.",
		"I'd rather not. There, it's said. Now let's do it properly.",
	},
	["cls.hunter.battle.w32.nerve.008"] = {
		"Pride says one shot. Sense says bring plenty.",
		"My pride has asked for something elegant. My good sense has asked to see the way out.",
	},
	["cls.hunter.battle.w32.nerve.009"] = {
		"swallows once, visibly, and squares up as if nothing had gone down.",
		"goes a shade too still, the way people do when something inside is moving fast.",
	},
	["cls.hunter.battle.w32.nerve.010"] = {
		"Why does this feel like coming indoors? It shouldn't.",
		"This is when I'm most at ease. I ought to worry about that, some other time.",
	},
	["cls.hunter.battle.w32.nerve.011"] = {
		"I take no joy in this. Some interest, perhaps.",
		"Don't mistake it for pleasure. It's nearer to curiosity, if that's any comfort.",
	},
	["cls.hunter.battle.w32.nerve.012"] = {
		"Careful. I'm enjoying myself, and that's when I get sloppy.",
		"That's a grin. Put it away. Grins aim badly.",
	},
	["cls.hunter.battle.w32.nerve.013"] = {
		"Doubt, you may stay. But you sit at the back and you don't talk.",
		"Every doubt gets one sentence. That was it. Next.",
	},
	["cls.hunter.battle.w32.nerve.014"] = {
		"Is this dread or appetite? From in here they knock the same way.",
		"Call it nerves, call it eagerness. The knees can't tell them apart.",
	},
	["cls.hunter.battle.w32.nerve.015"] = {
		"I'm told I go very quiet just before. This is me going quiet.",
		"People say I stop talking when it matters. Give me a moment to prove it.",
	},
	["cls.hunter.battle.w32.nerve.016"] = {
		"mutters half a sentence and leaves it there; the jaw sets instead.",
		"starts to say something, thinks better of it, and narrows {g:his|her} eyes along the aim.",
	},
	["cls.hunter.battle.w32.nerve.017"] = {
		"Nobody's asking for brave. Just accurate.",
		"Brave can wait its turn. Careful goes first.",
	},
	["cls.hunter.battle.w32.nerve.018"] = {
		"The hands have started without me. I'd better catch up.",
		"Look at that, my hands know what to do. The rest of me is still reading the question.",
	},
	["cls.hunter.battle.w32.nerve.019"] = {
		"If my voice shakes, that's the voice's business. The aim has its own orders.",
		"Shaky voice, steady aim. Better that way round.",
	},
	["cls.hunter.battle.w32.nerve.020"] = {
		"I could wish you'd been somewhere else. I could wish I had.",
		"Sorry first, then certain. I can't manage the two together.",
	},
	["cls.hunter.battle.w32.nerve.021"] = {
		"If I looked sorry just then, I was. It won't change my aim.",
		"There's some pity in this, if you care to know. It stands behind the weapon.",
	},
	["cls.hunter.battle.w32.nerve.022"] = {
		"Something in me has slipped its leash. To the end of the yard, then, and no further.",
		"Easy, appetite. You'll be fed, but you'll wait for the plate.",
	},
	["cls.hunter.battle.w32.nerve.023"] = {
		"lets a smile get halfway out, then calls it back.",
		"shows the edge of a grin, gone before anyone could swear to it.",
	},
	["cls.hunter.battle.w32.nerve.024"] = {
		"Heart, you're early. Nobody's running yet.",
		"The pulse is galloping. Let it gallop; I'm the one who aims.",
	},
	["cls.hunter.battle.w32.nerve.025"] = {
		"I'd like this one to look easy. Kindly don't embarrass me.",
		"My good name is riding on this. It's a small one, so be gentle with it.",
	},
	["cls.hunter.battle.w32.nerve.026"] = {
		"No showing off. I'm the only one keeping score, and I cheat.",
		"The fancy shot is for people who can afford to look silly. Take the plain one.",
	},
	["cls.hunter.battle.w32.nerve.027"] = {
		"Fear can't judge sizes. Halve whatever it tells me.",
		"My nerves say huge, quick and furious. My nerves said that about a hedge once.",
	},
	["cls.hunter.battle.w32.nerve.028"] = {
		"My hands are steady. I checked twice. Don't ask why twice.",
		"Steady hands. I looked. Then I looked a second time, just for company.",
	},
	["cls.hunter.battle.w32.nerve.029"] = {
		"If this ends well, I'll finally mend that strap. I mean it this time.",
		"Bargaining with luck already? What have I got left that luck would want?",
	},
	["cls.hunter.battle.w32.nerve.030"] = {
		"I've thought about leaving, thoroughly. That's why I can stay.",
		"Leaving is allowed. I checked, and I'm choosing the other thing.",
	},
	["cls.hunter.battle.w32.nerve.031"] = {
		"puffs out both cheeks, gives a rueful shake of the head, and gets to it.",
		"lets out a short puff of air, the sort that comes before lifting something heavy.",
	},
	["cls.hunter.battle.w32.nerve.032"] = {
		"It worries me, how good I am at this bit.",
		"Whoever I am at supper has stepped out. Someone colder is minding the shop.",
		"One of these days I'll ask myself where all this ease comes from.",
	},
	["cls.hunter.battle.w32.nerve.033"] = {
		"Bad moment for this. I was just getting calm.",
		"I had one good mood to spend. Now it's going on you.",
	},
	["cls.hunter.battle.w32.nerve.034"] = {
		"Anger wants the weapon. Anger can hold my cloak.",
		"Keep the temper banked low. A cook doesn't put the whole fire under one egg.",
	},
	["cls.hunter.battle.w32.nerve.035"] = {
		"Look bored. Nothing unsettles people like a good yawn.",
		"The face says I planned this. The face is a marvelous liar.",
	},
	["cls.hunter.battle.w32.nerve.036"] = {
		"Good, I'd begun to feel sensible. That never lasts.",
		"There goes my quiet life. It was lovely for a while.",
	},
	["cls.hunter.battle.w32.nerve.037"] = {
		"One thing to be afraid of, instead of twenty. It's almost a relief.",
		"Worry had no face a moment ago. Now it has, and I can aim at it.",
	},
	["cls.hunter.battle.w32.nerve.038"] = {
		"wears, for a moment, the look of someone called to table after a long fast.",
		"licks dry lips, and the gaze sharpens as if the meal had been announced.",
	},
	["cls.hunter.battle.w32.nerve.039"] = {
		"I envy people who roar. I'd only cough.",
		"A war cry would be nice here. I can think of three, all of them silly.",
	},
	["cls.hunter.battle.w32.nerve.040"] = {
		"Don't look so pleased. I'm frightened of geese, too.",
		"You scare me. So do ladders, and I climb those.",
		"You frighten me somewhat less than cheap stew. Only somewhat.",
	},
	["cls.hunter.battle.w32.nerve.041"] = {
		"I've already had the argument with myself. You're late for it.",
		"I asked myself whether to walk away. The answer is standing in front of you.",
	},
	["cls.hunter.battle.w32.nerve.042"] = {
		"I'll remember this longer than you will. That's the heavier half.",
		"Somebody will carry this moment away. I mean it to be me, weight and all.",
	},
	["cls.hunter.battle.w32.nerve.043"] = {
		"I was saving that courage for something else. Never mind. Here.",
		"That's my last good nerve you're standing on.",
		"I had one calm hour planned. One. Look at it now.",
	},
	["cls.hunter.battle.w32.nerve.044"] = {
		"There's a part of me that likes this. I'm sorry you get to meet it.",
		"I keep something hungry well out of sight. You've just heard it stir.",
	},
	["cls.hunter.battle.w32.nerve.045"] = {
		"I owe people money. I can't possibly lose here.",
		"Too many unfinished things on my list. You'll have to be the finished one.",
	},
	["cls.hunter.battle.w32.nerve.046"] = {
		"Say the word and I'll lower this. I'd be grateful, honestly.",
		"I keep hoping someone will call it off. It may as well be you.",
	},
	["cls.hunter.battle.w32.nerve.047"] = {
		"lifts {g:his|her} chin by a finger's width, and the doubt seems to slide off.",
		"shakes the stiffness out of both wrists, like someone about to play an instrument.",
	},
	["cls.hunter.battle.w32.nerve.048"] = {
		"wipes a damp palm down one thigh and looks around to see if it was noticed.",
		"dries both palms on {g:his|her} clothes, first one, then the other, with great dignity.",
	},
	["cls.hunter.battle.w32.nerve.049"] = {
		"stops blinking altogether, and something patient and unkind looks out.",
		"lowers {g:his|her} head a little, and the whole face seems to gather toward the eyes.",
	},
	["cls.hunter.battle.w32.nerve.050"] = {
		"closes {g:his|her} eyes for the length of one word, then opens them colder.",
		"dips {g:his|her} head the least bit, a courtesy that may also be an apology.",
	},
	["cls.hunter.battle.w32.nerve.051"] = {
		"gives a small shrug, as if someone had asked whether this was wise.",
		"rolls {g:his|her} eyes upward, in the manner of someone who had just sat down.",
	},
	["cls.hunter.battle.w32.nerve.052"] = {
		"bites the inside of one cheek, and the hurry goes out of every gesture.",
		"breathes hard through the nose, twice, until the anger has been put to work.",
	},
	["cls.hunter.battle.w32.nerve.053"] = {
		"shifts as if to leave, weighs it, and plants {g:himself|herself} instead.",
		"glances once toward wherever the way out might be, politely, as one nods to an acquaintance.",
	},
	["cls.hunter.battle.w32.nerve.054"] = {
		"Panic, wait outside. I'll call you if you're needed.",
		"A small voice says run. It has excellent diction.",
	},
	["cls.hunter.battle.w32.nerve.055"] = {
		"Something older than my name has just opened one eye.",
		"This eagerness was here before I was. I only lend it a pair of hands.",
	},
	["cls.hunter.battle.w32.nerve.056"] = {
		"What if it's only frightened too? Aim anyway. Wonder about it later.",
		"It must have had plans. So had I. No use comparing them now.",
	},
	["cls.hunter.battle.w32.nerve.057"] = {
		"Pretend it's the second fight. The first one always makes me fussy.",
		"What would a braver person do? Much the same, with worse judgment.",
	},
	["cls.hunter.battle.w32.nerve.058"] = {
		"I said yes to this. The knees weren't consulted, but the yes stands.",
		"A yes given calmly has to be kept nervously. Here is the second half.",
	},
	["cls.hunter.battle.w32.nerve.059"] = {
		"Was that my teeth? No matter. Where were you planning to fall?",
		"Ignore the trembling. It's enthusiasm, most of it.",
	},
	["cls.hunter.battle.w32.nerve.060"] = {
		"I don't promise to be fearless. I promise to be here.",
		"Brave or not, I'm the one you've got to get past.",
		"You can have my fear. You can't have my place.",
	},
	["cls.hunter.battle.w32.nerve.061"] = {
		"If I die, the last thing I'll have thought is something about soup.",
		"Please, no noble last thoughts. I'd only spoil them by surviving.",
	},
	["cls.hunter.battle.w32.nerve.062"] = {
		"Forgive the scowl. It's how I concentrate.",
		"This is my friendly face. It gets worse when I'm thinking.",
	},
	["cls.hunter.battle.w32.nerve.063"] = {
		"All these years at it, and the stomach drops just the same.",
		"You'd think the years would cure the nerves. They've only taught them manners.",
	},
	["cls.hunter.battle.w32.nerve.064"] = {
		"Worst case, I lie down and look dead. I've a certain talent for it.",
		"If it goes badly I'll die on purpose and sulk about it later.",
	},
	["cls.hunter.battle.w32.nerve.065"] = {
		"My better judgment has left. You'll be dealing with me.",
		"Good sense came this far and turned around. I didn't.",
		"I talked myself into this. I can be very persuasive.",
	},
	["cls.hunter.battle.w32.nerve.066"] = {
		"I don't hate you. I did try, it would have been simpler.",
		"It would help if I disliked you more. Do something rude.",
	},
	["cls.hunter.battle.w32.nerve.067"] = {
		"Make this worth the trembling.",
		"I've gone to the trouble of being nervous. Don't waste it.",
		"I only get this jumpy over things that matter. Consider it praise.",
	},
	["cls.hunter.battle.w32.nerve.068"] = {
		"Whatever I find out about myself here, you'll be the first to know.",
		"Let's both see what I'm made of. I've been wondering.",
	},
	["cls.hunter.battle.w32.nerve.069"] = {
		"If you hear laughing, that's nerves. Mostly mine.",
		"Pardon the giggle. It shows up at funerals as well.",
	},
	["cls.hunter.battle.w32.nerve.070"] = {
		"mutters a short list of better places to be, and crosses them off one by one.",
		"mouths a word that would get {g:him|her} thrown out of most taverns.",
	},
	["cls.hunter.battle.w32.nerve.071"] = {
		"shows a tremor in one hand; the other closes over it, and it stops.",
		"sets {g:his|her} teeth, and the trembling moves somewhere it can't be seen.",
		"tightens {g:his|her} jaw until the fear has nowhere to come out.",
	},
	["cls.hunter.battle.w32.nerve.072"] = {
		"looks, briefly, like someone closing up a house before a long absence.",
		"draws a hand down {g:his|her} face, and the face left behind is a harder one.",
	},
	["cls.hunter.battle.w32.nerve.073"] = {
		"gives one small bounce at the knees, then pretends to be testing the floor.",
		"hums one bright note, catches it, and turns it into a cough.",
		"rubs {g:his|her} palms together like someone sitting down to cards.",
	},
	["cls.hunter.battle.w32.nerve.074"] = {
		"forgets to breathe, then remembers with a start.",
		"catches {g:himself|herself} holding {g:his|her} breath, and lets it go in installments.",
	},
	["cls.hunter.battle.w32.nerve.075"] = {
		"Fear and I arrived together. Only I'm staying.",
		"I brought my fear along. It likes to watch.",
		"My fear sits on this shoulder. Speak up, it's hard of hearing.",
	},
	["cls.hunter.battle.w32.nerve.076"] = {
		"Somebody felt this flutter in front of the first cave. It must have gone well enough.",
		"This flutter is older than roofs. Let it flutter.",
		"However many hands have trembled like this, some of them hit the mark.",
	},
	["cls.hunter.battle.w32.nerve.077"] = {
		"opens {g:his|her} mouth to object, finds nobody to object to, and shrugs.",
		"sighs the sigh of someone handed a chore on a day of rest.",
	},
	["cls.hunter.battle.w32.parley.001"] = {
		"Here's my offer: you go left, I go right, and each tells it later as a victory.",
		"Leave, and in every tavern I'll swear you were terrifying.",
	},
	["cls.hunter.battle.w32.parley.002"] = {
		"My first offer was peace. The second is worse, and you won't like the third.",
		"That was my best price. It only goes down from here.",
		"I don't haggle. Take the peace or leave it.",
	},
	["cls.hunter.battle.w32.parley.003"] = {
		"You can still walk off whole, and so can I. Let's do that.",
		"Turn around. I won't follow, and I won't boast of it.",
		"Nobody has to win this. Go.",
	},
	["cls.hunter.battle.w32.parley.004"] = {
		"I have no quarrel with you. You'll have to lend me yours.",
		"Remind me what this is about? No? Then I'll make something up.",
	},
	["cls.hunter.battle.w32.parley.005"] = {
		"I give you fair notice: what comes next is between you and me, and I'll answer for my half.",
		"You've been warned, plainly and aloud. My part is done.",
	},
	["cls.hunter.battle.w32.parley.006"] = {
		"If somebody sent you, they should have come in person.",
		"Whoever sent you, go back and say nobody was in.",
	},
	["cls.hunter.battle.w32.parley.007"] = {
		"I take no joy in this. I'll take care in it, and that's all I can offer you.",
		"I'm sorry for this. I'll still do it properly.",
	},
	["cls.hunter.battle.w32.parley.008"] = {
		"Don't make me learn your habits. I get fond of things.",
		"I won't ask who you are. I'd only think of it afterward.",
	},
	["cls.hunter.battle.w32.parley.009"] = {
		"If this is about money, I haven't any. If it's about the noise, that was me.",
		"Is there a toll? There's always some kind of toll.",
		"If you're after the last of my cheese, I fear it has to be war.",
	},
	["cls.hunter.battle.w32.parley.010"] = {
		"Let the record show that I asked nicely.",
		"I said please. Nobody can tell me I didn't say please.",
	},
	["cls.hunter.battle.w32.parley.011"] = {
		"I owed you nothing and you owed me nothing. Pity to open an account.",
		"That goes on your bill.",
	},
	["cls.hunter.battle.w32.parley.012"] = {
		"Would it help if I went back the way I came? No? It was worth asking.",
		"Is there a version of this where nobody falls over? I'd like that one.",
	},
	["cls.hunter.battle.w32.parley.013"] = {
		"No hard feelings. A few medium ones, perhaps.",
		"Nothing personal. If it becomes personal, I'll let you know.",
	},
	["cls.hunter.battle.w32.parley.014"] = {
		"Consider yourself greeted. The rest is business.",
		"Allow me to introduce myself. Actually, no, let's save the time.",
	},
	["cls.hunter.battle.w32.parley.015"] = {
		"Lie down whenever you like. I won't think less of you.",
		"There's no shame in stopping. I'd tell you if there were.",
	},
	["cls.hunter.battle.w32.parley.016"] = {
		"What would it cost me to make you somebody else's problem?",
		"I know a fellow who'd love to fight you. Shall I fetch him?",
	},
	["cls.hunter.battle.w32.parley.017"] = {
		"Going once. Going twice. Nobody wants to leave? Then it's settled.",
		"Last call for anyone who'd rather be elsewhere. I include myself.",
	},
	["cls.hunter.battle.w32.parley.018"] = {
		"In all my years, not one of you has said yes to the first offer.",
		"I've made this offer for years. I keep making it. Call it manners.",
	},
	["cls.hunter.battle.w32.parley.019"] = {
		"Three choices: leave, yield, or the one I'm holding.",
		"Pick one. Go, or don't. I'll work with either.",
		"You may still choose. After that, I choose.",
	},
	["cls.hunter.battle.w32.parley.020"] = {
		"Let it be quick, let it be fair, and let it be finished.",
		"May the better of the two walk home. I'd like that to be me.",
		"Whatever this is about, let it end here and follow nobody.",
	},
	["cls.hunter.battle.w32.parley.021"] = {
		"Between you and me, I don't care for this at all.",
		"I'd hoped to be elsewhere. I can still hope.",
		"If you stop, I'll stop. I'm asking in earnest.",
	},
	["cls.hunter.battle.w32.parley.022"] = {
		"Somebody had to talk sense here. It was a short talk.",
		"I tried words. Put that in the story, if anyone tells it.",
		"Talking's done, then. It never had much of a chance.",
	},
	["cls.hunter.battle.w32.parley.023"] = {
		"You should have knocked.",
		"Visits are by appointment. You've no appointment.",
		"I'm not at home. Try somebody else's temper.",
	},
	["cls.hunter.battle.w32.parley.024"] = {
		"You have my word: no tricks past the ones I need.",
		"I'll fight you fairly. I'd rather not explain what I mean by that.",
	},
	["cls.hunter.battle.w32.parley.025"] = {
		"I could swear I just said sorry to it. Out of habit.",
		"Why do I say please? It has never once worked.",
	},
	["cls.hunter.battle.w32.parley.026"] = {
		"Make the offer first. Later I'll want to have made it.",
		"Offer it a way out, even if it's only for my own sake.",
		"Ask once. It costs a word, and I can spare a word.",
	},
	["cls.hunter.battle.w32.parley.027"] = {
		"Old trackers claim you should never give a foe your name. I nearly did.",
		"Some say a name spoken in a fight stays in it. I'll keep mine to myself.",
	},
	["cls.hunter.battle.w32.parley.028"] = {
		"Don't promise anything out loud. Then it would have to be true.",
		"No grand vows. I'd only have to live up to them.",
	},
	["cls.hunter.battle.w32.parley.029"] = {
		"Does it follow a word of this? Doesn't matter. The tone's for me.",
		"I'm reasoning with it. Out loud. With examples.",
	},
	["cls.hunter.battle.w32.parley.030"] = {
		"I offered peace and half hoped. Put the hope down and pick up the weapon.",
		"One more word might do it. It's always one more word, and it never does.",
	},
	["cls.hunter.battle.w32.parley.031"] = {
		"I've given my verdict. Now I have to be the one who carries it out.",
		"Judge, witness and hangman. That's a lot of work for one person.",
	},
	["cls.hunter.battle.w32.parley.032"] = {
		"clears {g:his|her} throat, as if about to propose a toast.",
		"begins with a cough, very correct, and then says nothing at all.",
	},
	["cls.hunter.battle.w32.parley.033"] = {
		"nods at the foe the way one nods at a creditor who has come on the right day.",
		"shakes {g:his|her} head slowly, like a merchant hearing a first offer.",
		"gives the foe the look a clerk gives a blot on the page.",
	},
	["cls.hunter.battle.w32.parley.034"] = {
		"holds up one finger, as if there were just one more thing to see to first.",
		"raises a palm toward the foe, politely, like someone finishing a sentence.",
	},
	["cls.hunter.battle.w32.parley.035"] = {
		"eyes the foe like a tailor without a tape, murmuring figures.",
		"tilts {g:his|her} head with mild interest, as if the foe were a price too good to be true.",
	},
	["cls.hunter.battle.w32.parley.036"] = {
		"states {g:his|her} terms in a flat voice, like someone reading out a list of prices.",
		"counts off the choices on {g:his|her} fingers, and folds them down one by one.",
	},
	["cls.hunter.battle.w32.parley.037"] = {
		"says sorry to the foe, barely moving {g:his|her} lips.",
		"murmurs a few words that sound like a goodbye said early.",
	},
	["cls.hunter.battle.w32.parley.038"] = {
		"sweeps a hand to one side, offering the foe the road out.",
		"steps half aside, like someone holding a door, and waits a moment.",
	},
	["cls.hunter.battle.w32.parley.039"] = {
		"touches two fingers to {g:his|her} brow, a salute with no warmth in it.",
		"dips {g:his|her} head, very slightly, and never looks away from the foe.",
		"greets the foe with grave courtesy, as one would an opponent at cards.",
	},
	["cls.hunter.battle.w32.parley.040"] = {
		"asks the foe a question, waits for the answer, and looks let down.",
		"leaves the foe a polite pause to reply in, and it goes unused.",
		"talks the matter over with the foe and does both voices.",
	},
	["cls.hunter.battle.w32.parley.041"] = {
		"looks at the foe for a moment as if about to ask it to reconsider.",
		"rubs {g:his|her} forehead, says something tired, and raises the weapon anyway.",
	},
	["cls.hunter.battle.w32.parley.042"] = {
		"Is it my turn to speak? Nobody ever agrees on the turns.",
		"All that talk, and I forgot to say why.",
		"Half of what I shout in a fight, I'd deny under oath.",
	},
	["cls.hunter.battle.w32.range.001"] = {
		"Let's agree on a distance. I'll choose it, and you'll hate it.",
		"There's a right distance for this sort of thing, and I mean to be fussy about it.",
		"Somewhere between too near and too far is my place. Excuse me while I fetch it.",
	},
	["cls.hunter.battle.w32.range.002"] = {
		"That spot you're in? I was hoping to keep it empty.",
		"You're in the one place where I'd planned to have nobody.",
	},
	["cls.hunter.battle.w32.range.003"] = {
		"I had a plan in four parts. Let's see how many you leave me.",
		"Four parts to this plan, and you're already spoiling the second.",
		"My plan has four points. In the fourth, you've stopped bothering me.",
	},
	["cls.hunter.battle.w32.range.004"] = {
		"One shot to learn you, one to use what I learned.",
		"The first one is a question. I'll want the answer before I send the second.",
		"I'll shoot once just to see what you do about it.",
	},
	["cls.hunter.battle.w32.range.005"] = {
		"Straight at me, please. The clever ones zigzag.",
		"If you're coming, come in a straight line. It saves me a good deal of arithmetic.",
		"No twists, no turns. Move as if supper were getting cold.",
	},
	["cls.hunter.battle.w32.range.006"] = {
		"I'm not retreating. I'm correcting the distance.",
		"Don't cheer if I step back. I'm only fixing the measurements.",
	},
	["cls.hunter.battle.w32.range.007"] = {
		"I could spend ten shots on you. I've set aside three.",
		"Three shots. Nobody said you were worth a fourth.",
		"I've put you down for three. Don't run up the bill.",
	},
	["cls.hunter.battle.w32.range.008"] = {
		"If this goes badly I have a second plan. It's the first one, faster.",
		"The spare plan is the same as the first, with more swearing.",
		"There's a second plan. I'd be obliged if you didn't make me remember it.",
	},
	["cls.hunter.battle.w32.range.009"] = {
		"No fancy shots for you. I save those for people who clap.",
		"Plain work first. Pretty work is for fairs.",
	},
	["cls.hunter.battle.w32.range.010"] = {
		"Wait there while I find a better angle. No? Fair enough.",
		"I'd ask you to turn a little to the left, but you don't look obliging.",
	},
	["cls.hunter.battle.w32.range.011"] = {
		"You get the middle. I'll take everything around the edge.",
		"Keep the center, I work better from the margins.",
	},
	["cls.hunter.battle.w32.range.012"] = {
		"I'm still choosing between quick and tidy. Don't hurry me.",
		"Quick or tidy? Ask me in a moment.",
	},
	["cls.hunter.battle.w32.range.013"] = {
		"Change of plan. In the old one you were somewhere else.",
		"Forget what I had in mind. You've ruined it, and this is better.",
		"New plan. Don't ask what it is, I'm only just hearing of it myself.",
	},
	["cls.hunter.battle.w32.range.014"] = {
		"You want to come close? Pay for it by the pace.",
		"The space between me and you is for sale, and I set the price.",
		"There's a toll on the way to me. Nobody's ever liked it.",
	},
	["cls.hunter.battle.w32.range.015"] = {
		"I keep one shot back. Always. I never say what for.",
		"The last one stays with me. Call it superstition.",
	},
	["cls.hunter.battle.w32.range.016"] = {
		"First your room to turn. Then your way out. I'll get to you last.",
		"I start with the space around you and work inward.",
	},
	["cls.hunter.battle.w32.range.017"] = {
		"This can go three ways. I've prepared for two.",
		"I've thought of everything except whatever you're about to do.",
	},
	["cls.hunter.battle.w32.range.018"] = {
		"I'm taking the hurry out of you. Everything else can wait.",
		"First something for your speed, then something for the rest of you.",
	},
	["cls.hunter.battle.w32.range.019"] = {
		"There may be a trap between me and you. If there isn't, there will be.",
		"Mind the floor. I have a habit of leaving things on it.",
	},
	["cls.hunter.battle.w32.range.020"] = {
		"Get too close and I'll slip out of the conversation. I know how.",
		"I can leave a fight halfway and come back to it better placed.",
	},
	["cls.hunter.battle.w32.range.021"] = {
		"Slow now. The quick part comes later, all at once.",
		"I'm keeping my fastest shooting for the middle. The start only has to be accurate.",
	},
	["cls.hunter.battle.w32.range.022"] = {
		"One shot, one reason. I keep tidy accounts.",
		"I never shoot without an excuse. You've given me several.",
	},
	["cls.hunter.battle.w32.range.023"] = {
		"I was going to start on the other side. Very well, this side.",
		"Wrong side for me. I'll manage until I can swap.",
	},
	["cls.hunter.battle.w32.range.024"] = {
		"Slow start, quick finish. That's how I like them.",
		"I begin gently. It doesn't stay that way.",
	},
	["cls.hunter.battle.w32.range.025"] = {
		"Where do I want to be when this is half over? Go there now.",
		"No use standing where the fight is. Stand where it's heading.",
		"The good spot ten heartbeats from now looks like nothing yet. Get there early.",
	},
	["cls.hunter.battle.w32.range.026"] = {
		"What first, what second? The order matters less than having one.",
		"First what hurts, or first what hinders? Choose, and stop admiring the question.",
		"In order: pick, aim, commit. Regret comes fourth.",
	},
	["cls.hunter.battle.w32.range.027"] = {
		"The worst place to shoot from is halfway between two plans.",
		"One plan. Two halves don't add up to a whole here.",
	},
	["cls.hunter.battle.w32.range.028"] = {
		"Same shot, same result. After the third, think of something else.",
		"If the first three don't settle it, change something. A fourth with the same idea is only stubbornness.",
	},
	["cls.hunter.battle.w32.range.029"] = {
		"How near is too near? Decide now, while it's only a number.",
		"Set the limit early. If it's crossed, the whole plan changes.",
		"At which pace do I stop shooting and start moving? The fifth? The fifth.",
	},
	["cls.hunter.battle.w32.range.030"] = {
		"Save the beautiful shot. Open with the honest one.",
		"What I want at the start is the sure one, however dull.",
	},
	["cls.hunter.battle.w32.range.031"] = {
		"Three shots ahead. Any further and I'm telling myself stories.",
		"Past the third shot, every plan is a fairy tale.",
	},
	["cls.hunter.battle.w32.range.032"] = {
		"Shoot, look. Shoot, look. The looking is the half I skip.",
		"Leave a gap between one shot and the next. That's where I find out what's going on.",
	},
	["cls.hunter.battle.w32.range.033"] = {
		"The plan was good when I made it. That was two breaths ago.",
		"Fine plan. It lasted nearly as long as it took to think up.",
		"So much for that idea. Next one, please.",
	},
	["cls.hunter.battle.w32.range.034"] = {
		"Nearer is surer. Farther is safer. I'd like both, thank you.",
		"Every pace trades a little aim for a little skin.",
		"The best distance is whatever I have left.",
	},
	["cls.hunter.battle.w32.range.035"] = {
		"Don't chase it about with the aim. Pick a place it has to pass.",
		"Choose the spot and let the target bring itself there.",
		"The aim arrives first and waits. That's the arrangement.",
	},
	["cls.hunter.battle.w32.range.036"] = {
		"An angle. Any angle. Head-on is for people in plate.",
		"A slant would be ideal. Failing that, a surprise. Failing that, bad manners.",
		"Never square on, if there's any other way to stand.",
	},
	["cls.hunter.battle.w32.range.037"] = {
		"Nobody pays extra for distance.",
		"The long shot is for pride. The middling one is for supper.",
	},
	["cls.hunter.battle.w32.range.038"] = {
		"Worst case first: it's on me at once. Then what? Then elbows.",
		"Suppose it reaches me straight away. There, supposed. Now the rest looks easy.",
		"A plan is for bad beginnings. The good ones look after themselves.",
	},
	["cls.hunter.battle.w32.range.039"] = {
		"Two, then move. The third is the one that gets people caught.",
		"Two good ones from any one place. After that the place has gone stale.",
	},
	["cls.hunter.battle.w32.range.040"] = {
		"If I were over there, where would I go? Watch that place first.",
		"I know what I'd do to me. Better see to that.",
	},
	["cls.hunter.battle.w32.range.041"] = {
		"Half now. The other half for when I turn out to be wrong.",
		"Hold something back. Spend it all at the start and the middle finds you empty-handed.",
	},
	["cls.hunter.battle.w32.range.042"] = {
		"Speed first. A slow problem is half a problem.",
		"Slow it, then sting it, then aim properly. In order, for once.",
	},
	["cls.hunter.battle.w32.range.043"] = {
		"Trap at my own feet, then walk away from it. It feels wrong every time.",
		"I set it down where I'm standing, I leave, and somebody else finds it.",
	},
	["cls.hunter.battle.w32.range.044"] = {
		"narrows one eye, judges, and takes half a pace back.",
		"measures something in the air with a tight look, then shuffles a little to correct it.",
		"weighs near against far and moves by the width of a hand.",
	},
	["cls.hunter.battle.w32.range.045"] = {
		"counts something in a low murmur and seems to like the total.",
		"mouths a short sum, reaches three, and stops as if three were plenty.",
		"ticks off three things on three fingers, then folds the fingers away.",
	},
	["cls.hunter.battle.w32.range.046"] = {
		"begins to move left, thinks better of it, and goes right.",
		"starts one way, stops, and sets off the other way without a trace of embarrassment.",
		"turns one step into a different step halfway through.",
	},
	["cls.hunter.battle.w32.range.047"] = {
		"gives the foe a wide berth, the weapon always on the inner side of the turn.",
		"takes the long way around instead of the short way in.",
	},
	["cls.hunter.battle.w32.range.048"] = {
		"has the aim and doesn't take it: the angle is wrong.",
		"lets one chance go by, then a second, waiting for something cleaner.",
	},
	["cls.hunter.battle.w32.range.049"] = {
		"lifts the weapon, lowers it a finger's width, and leaves it there.",
		"brings the aim up too high, notices, and corrects it without fuss.",
	},
	["cls.hunter.battle.w32.range.050"] = {
		"spends one glance on the foe and three on everything around it.",
		"looks at the foe, then at the space beside the foe, and studies the space for longer.",
	},
	["cls.hunter.battle.w32.range.051"] = {
		"thumbs one shot apart from the rest and leaves it there for later.",
		"sets a single piece of ammunition aside before giving the rest a thought.",
	},
	["cls.hunter.battle.w32.range.052"] = {
		"does nothing for a moment, very deliberately.",
		"gives the opening moment entirely to looking, and seems to count it as a move.",
		"lets the first instant go to waste, or so it appears.",
	},
	["cls.hunter.battle.w32.range.053"] = {
		"nods at two or three points in turn, as if numbering them.",
		"points with {g:his|her} chin at one spot, then at the next, settling an order.",
	},
	["cls.hunter.battle.w32.range.054"] = {
		"gives up a perfectly good position for a slightly better one.",
		"abandons the place {g:he|she} had chosen without a second look.",
	},
	["cls.hunter.battle.w32.range.055"] = {
		"mutters a number, doubles it, and sighs.",
		"works out how many shots this will take and looks mildly offended by the answer.",
	},
	["cls.hunter.battle.w32.range.056"] = {
		"turns side-on, offering as little as possible to hit.",
		"swivels until there's not much more than a shoulder to aim at.",
	},
	["cls.hunter.battle.w32.range.057"] = {
		"changes {g:his|her} mind with the hand already halfway there.",
		"reaches for one thing, leaves it, and takes another in the same motion.",
	},
	["cls.hunter.battle.w32.range.058"] = {
		"gauges the distance against a raised thumb.",
		"holds a thumb out at arm's length to size things up, then hurries to put it back to use.",
	},
	["cls.hunter.battle.w32.snag.001"] = {
		"tugs at a strap that has picked this very moment to slip.",
		"hitches up a slipping strap with one shoulder, twice, and gives it a dark look.",
	},
	["cls.hunter.battle.w32.snag.002"] = {
		"fumbles, catches it, and carries on as though that had been the plan.",
		"nearly drops the weapon, doesn't, and looks round to see who noticed.",
	},
	["cls.hunter.battle.w32.snag.003"] = {
		"lets a piece of ammunition slip, hears it fall, and reaches for the next.",
		"drops what was meant for the first shot and decides, visibly, not to bend down for it.",
	},
	["cls.hunter.battle.w32.snag.004"] = {
		"hops once, stamping a heel back down into its boot.",
		"stamps twice to settle a boot that isn't quite on, never quite looking away from the foe.",
	},
	["cls.hunter.battle.w32.snag.005"] = {
		"shoves the pack round behind one hip with an elbow.",
		"swings the pack out of the way; something inside it clanks in protest.",
	},
	["cls.hunter.battle.w32.snag.006"] = {
		"wipes one palm down {g:his|her} side, then the other, and takes a fresh grip.",
		"dries both hands on whatever cloth is nearest and grips the weapon harder than before.",
	},
	["cls.hunter.battle.w32.snag.007"] = {
		"mutters something short and unkind to a buckle.",
		"has a brief disagreement with a buckle, and loses.",
		"gives up on the buckle and ties the belt off in a knot that will be regretted later.",
	},
	["cls.hunter.battle.w32.snag.008"] = {
		"blinks hard, twice, to be rid of a speck.",
		"rubs one eye with the back of a wrist and fights on with the other for the moment.",
	},
	["cls.hunter.battle.w32.snag.009"] = {
		"snatches at the pouch and comes away with a fistful of flap.",
		"digs in the pouch, brings out a button, stares at it, and digs deeper.",
	},
	["cls.hunter.battle.w32.snag.010"] = {
		"reaches for the knife, finds it a hand's breadth from where it should be.",
		"pats the belt on one side, then on the other, where the knife turns out to live.",
	},
	["cls.hunter.battle.w32.snag.011"] = {
		"stumbles half a step and turns it into something like a curtsy.",
		"trips on nothing at all, recovers, and glares at the nothing.",
	},
	["cls.hunter.battle.w32.snag.012"] = {
		"bites through a loose thread at the cuff and spits it aside.",
		"catches a trailing lace with two fingers and stuffs it out of the way.",
	},
	["cls.hunter.battle.w32.snag.013"] = {
		"lets the pack slide off one shoulder, thinks of what's in it, and shrugs it back on.",
		"half drops the pack, then doesn't.",
	},
	["cls.hunter.battle.w32.snag.014"] = {
		"sneezes, aims, and apologizes to nobody in particular.",
		"holds back a sneeze with a finger under the nose and the weapon under one arm.",
	},
	["cls.hunter.battle.w32.snag.015"] = {
		"leaves the loose strap hanging. It can wait its turn.",
		"glances at a tear in {g:his|her} sleeve, files it away for later, and looks up.",
	},
	["cls.hunter.battle.w32.snag.016"] = {
		"stops something from rattling by simply leaning an arm on it.",
		"presses a hand flat over a jingling pouch, too late for it to matter.",
	},
	["cls.hunter.battle.w32.snag.017"] = {
		"knocks twice on the nearest piece of the weapon, for luck.",
		"touches something in a pocket, quickly, the way one touches a charm or a spare key.",
	},
	["cls.hunter.battle.w32.snag.018"] = {
		"shakes the stiffness out of one hand and lets its neighbor do the work.",
		"swaps hands, frowns, swaps back.",
	},
	["cls.hunter.battle.w32.snag.019"] = {
		"frees an elbow from a strap that had gone round it in a way nobody could explain.",
		"turns, and the pack turns a little later.",
	},
	["cls.hunter.battle.w32.snag.020"] = {
		"Nobody saw that.",
		"If anyone asks, I did that on purpose.",
		"That was a warning. I give them by accident.",
	},
	["cls.hunter.battle.w32.snag.021"] = {
		"One moment, my strap... No? No waiting? Fine.",
		"Might this begin once I've got my arm out of here? No, I thought not.",
	},
	["cls.hunter.battle.w32.snag.022"] = {
		"The buckle goes now. Of course it goes now.",
		"This buckle behaves for everyone, and saves itself for you.",
	},
	["cls.hunter.battle.w32.snag.023"] = {
		"So much for the plan. I never liked it anyway.",
		"There was a plan. You're standing on it.",
		"I had this all worked out. Give me a moment to work it out differently.",
	},
	["cls.hunter.battle.w32.snag.024"] = {
		"Luck, stand on my side for once.",
		"If luck is anywhere about, I'm over here. Same as always.",
	},
	["cls.hunter.battle.w32.snag.025"] = {
		"Mind the sleeve. It's the good one.",
		"Tear this and I'll have you mend it. Those stitches cost me a great many pricked fingers.",
	},
	["cls.hunter.battle.w32.snag.026"] = {
		"Who packed this? Ah. I did.",
		"Everything I need is at the bottom. Who does that? I do that.",
	},
	["cls.hunter.battle.w32.snag.027"] = {
		"If something falls out of this pack, I'm coming back for it.",
		"Whatever I drop in the next little while is still mine. Is that clear?",
	},
	["cls.hunter.battle.w32.snag.028"] = {
		"Dropped it. Never mind. I've brought others.",
		"That one was for you, but it would rather lie on the floor.",
	},
	["cls.hunter.battle.w32.snag.029"] = {
		"Who's standing on my strap? Ah. I am.",
		"Something's holding me back, and I think it's my own belt.",
	},
	["cls.hunter.battle.w32.snag.030"] = {
		"If I sneeze, the next one doesn't count.",
		"Hold on, I'm going to... no. It's gone. Where was I?",
	},
	["cls.hunter.battle.w32.snag.031"] = {
		"Something's rattling. I'm fairly sure it's me.",
		"You can hear me coming a long way off, I know. Blame the spoon.",
	},
	["cls.hunter.battle.w32.snag.032"] = {
		"Wrong hand. Let me swap over and try that properly.",
		"I can do this left-handed. I've just never asked my left hand.",
	},
	["cls.hunter.battle.w32.snag.033"] = {
		"A pebble. In the boot. Now.",
		"You, I can deal with. The stone in my boot is what worries me.",
	},
	["cls.hunter.battle.w32.snag.034"] = {
		"A coin says this goes better than it looks.",
		"I'm owed some luck. Quite a lot, if anybody's been keeping the books.",
	},
	["cls.hunter.battle.w32.snag.035"] = {
		"Whatever breaks, I'll use the pieces.",
		"Strap gone, plan gone. I've still got both hands.",
	},
	["cls.hunter.battle.w32.snag.036"] = {
		"That strap. I noticed it earlier, and I said later. This is later.",
		"Every small job I put off has come along to watch.",
	},
	["cls.hunter.battle.w32.snag.037"] = {
		"My hands have forgotten which of them does what.",
		"Every finger I own has turned into a spoon.",
	},
	["cls.hunter.battle.w32.snag.038"] = {
		"Damp palms. Wipe, grip, swear, in that order.",
		"Why do hands sweat exactly when they need to hold on? Who arranged that?",
	},
	["cls.hunter.battle.w32.snag.039"] = {
		"The knee just clicked. I'd swear it echoed.",
		"Every joint I own has something to say, and has chosen now to say it.",
	},
	["cls.hunter.battle.w32.snag.040"] = {
		"Don't trip. Of all the ways for this to end, not that one.",
		"Losing to its strength I could explain. Losing to my own bootlace, never.",
	},
	["cls.hunter.battle.w32.snag.041"] = {
		"Luck's about somewhere. Don't look straight at it.",
		"Gamblers say luck hates to be thanked early. I'll keep my mouth shut, then.",
	},
	["cls.hunter.battle.w32.snag.042"] = {
		"If it grabs the pack, let the pack go. Except the cheese.",
		"Leave it the pack, keep the skin. There are more packs in the world.",
	},
	["cls.hunter.battle.w32.snag.043"] = {
		"One thing has gone wrong already. Good, that's out of the way.",
		"No fight goes to plan. Better that it slips here, at the start, where there's time to mend it.",
	},
	["cls.hunter.battle.w32.snag.044"] = {
		"I've hung the knife on the wrong side of the belt. How far round is it?",
		"Right hand, left hip. Who wears a knife like this? Somebody in a hurry, this time me.",
	},
	["cls.hunter.battle.w32.snag.045"] = {
		"Use what's left. There's always something left.",
		"So that doesn't work. What does? Quickly: what does?",
	},
	["cls.hunter.battle.w32.snag.046"] = {
		"Something in my eye. Fine. One was always doing most of the work.",
		"A speck the size of nothing, and half the fight has gone blurry.",
	},
	["cls.hunter.battle.w32.snag.047"] = {
		"Why is there a fishhook in this pouch?",
		"Wrong pouch. Wrong pouch. Crumbs. Wrong pouch.",
		"Button, twine, half a biscuit. The ammunition has to be in here somewhere.",
	},
	["cls.hunter.battle.w32.snag.048"] = {
		"A mistake only costs me if I stop to look at it.",
		"Fumbled. Leave it on the floor and deal with what's in front.",
	},
	["cls.hunter.battle.w32.snag.049"] = {
		"Too many layers. Too few layers. Never the right number for this.",
		"I dressed for walking. Nobody told me there'd be ducking.",
	},
	["cls.hunter.battle.w32.snag.050"] = {
		"pulls at a jammed clasp with {g:his|her} teeth and makes a face at the taste.",
		"holds one end of a strap in {g:his|her} teeth, the weapon in both hands, and a great deal unsaid.",
	},
	["cls.hunter.battle.w32.snag.051"] = {
		"picks up the first thing to hand, weighs it, and looks at the foe with new interest.",
		"makes a sling of a loose strap, tries it, and shakes {g:his|her} head.",
		"wraps a spare strap twice round one forearm and seems to think it will do.",
	},
	["cls.hunter.battle.w32.snag.052"] = {
		"aims, frowns, turns something the right way up, and aims afresh.",
		"notices which way round the weapon is, and puts it right without comment.",
	},
	["cls.hunter.battle.w32.snag.053"] = {
		"Does this look straight to you? No, I suppose you'd say yes.",
		"Something's bent. The sights, or you. I'll correct for both.",
	},
	["cls.hunter.battle.w32.snag.054"] = {
		"Would you mind? I had something in my mouth.",
		"Let me swallow first. Nobody fights well with a cheek full of bread.",
	},
	["cls.hunter.battle.w32.snag.055"] = {
		"My lucky charm is in the other pocket. You'll have to take me without it.",
		"My lucky button has come off. Make of that what you like.",
	},
	["cls.hunter.battle.w32.snag.056"] = {
		"My leg's asleep. The rest of me is wide awake, I promise you.",
		"Cramp. Give it a moment. You can hit the leg that's gone numb, if you like.",
	},
	["cls.hunter.battle.w32.snag.057"] = {
		"Knots hold until they're needed. Somebody should look into that.",
		"What would hold this together? Cord, wax, spit, good intentions?",
		"I know eleven knots, and I've used the one that slips.",
	},
	["cls.hunter.battle.w32.still.001"] = {
		"Somewhere behind my ribs a door has shut. I'm on the quiet side.",
		"That click inside is the latch. Everything loud stays out there now.",
	},
	["cls.hunter.battle.w32.still.002"] = {
		"Do fish sleep? Of all the moments to want to know.",
		"How do fish sleep with no lids to close? No. Later. Aim.",
		"Somebody must know about fish and sleep. I'll ask, if there's an afterward.",
	},
	["cls.hunter.battle.w32.still.003"] = {
		"Did I close the pack? Splendid time to ask.",
		"The pack. Did I buckle the pack? No, wait. Foe first, buckles second.",
	},
	["cls.hunter.battle.w32.still.004"] = {
		"Juniper! That was the word I was after. Wonderful timing, head.",
		"The name I'd lost has just come back to me. Naturally. Now.",
	},
	["cls.hunter.battle.w32.still.005"] = {
		"touches thumb to each fingertip in turn, lips moving on a count of {g:his|her} own.",
		"taps two fingers on {g:his|her} chest, once, as one knocks before going in.",
		"presses a knuckle to {g:his|her} brow, briefly, and lets the hand drop.",
	},
	["cls.hunter.battle.w32.still.006"] = {
		"First the word. Just one, said low, and which one is my own affair.",
		"Same word as always, under the breath. If anybody knew it, it would stop working.",
	},
	["cls.hunter.battle.w32.still.007"] = {
		"Give me a moment. I always say something to myself first. There. Done.",
		"Excuse me, I have a small habit to get through. There. Where were you?",
	},
	["cls.hunter.battle.w32.still.008"] = {
		"Trappers say a yawn before a fight is good luck. Mine won't come.",
		"There's a belief among skinners: yawn first, win after. Try yawning with your pulse like this.",
	},
	["cls.hunter.battle.w32.still.009"] = {
		"Between deciding and doing there's a flat little island. I'm standing on it.",
		"Everything's been chosen and nothing's been done. I could live in this gap.",
		"Nobody can rush me in here. It's only half a moment wide, but it's mine.",
	},
	["cls.hunter.battle.w32.still.010"] = {
		"So quiet in here that I can hear my own blood running its errands.",
		"There's a hum in my head like an empty jar. Good. Empty is what I wanted.",
	},
	["cls.hunter.battle.w32.still.011"] = {
		"I'm calm. That's the part that worries me.",
		"Where did the fear go? I had it a moment ago. I don't like losing things.",
	},
	["cls.hunter.battle.w32.still.012"] = {
		"Hush. I'm listening to something, and it's me.",
		"Quiet, please. I'm trying to hear myself not think.",
	},
	["cls.hunter.battle.w32.still.013"] = {
		"lets {g:his|her} shoulders come down by an inch, and everything else comes down with them.",
		"seems to sink a little, like a stone finding the bottom, and stays there.",
	},
	["cls.hunter.battle.w32.still.014"] = {
		"was humming something; the tune stops mid-phrase and isn't missed.",
		"lets a hummed note trail off, as if someone had put a hand over it.",
	},
	["cls.hunter.battle.w32.still.015"] = {
		"blinks once, slowly, the way one closes a book.",
		"empties {g:his|her} face of everything except attention.",
		"looks at the foe the way a mason looks at a wall that has to come down.",
	},
	["cls.hunter.battle.w32.still.016"] = {
		"licks a thumb and rubs it along a worn place on the weapon.",
		"rests two fingers on the weapon for a moment, as if asking its leave.",
		"gives the weapon a light double tap, like a neighbor's door.",
	},
	["cls.hunter.battle.w32.still.017"] = {
		"stops, frowns, seems to remember something unrelated, and puts it aside for later.",
		"wears for a moment the look of someone who has left a pot on the fire.",
	},
	["cls.hunter.battle.w32.still.018"] = {
		"Sorry, my mind was on soup. You have me now.",
		"I've just remembered what I went to the market for. Never mind. You first.",
	},
	["cls.hunter.battle.w32.still.019"] = {
		"I'm not angry. You may find that harder to deal with.",
		"No shouting from me. I find it gets into the aim.",
		"You'll notice I haven't raised my voice. I won't be needing it.",
	},
	["cls.hunter.battle.w32.still.020"] = {
		"Eyes, hands, feet. All present. Nerve? Nerve. Good.",
		"Roll call. Hands, here. Feet, here. Courage, running late but on its way.",
	},
	["cls.hunter.battle.w32.still.021"] = {
		"Five, four... no, that'll do.",
		"I was going to count to ten. Three seems like plenty.",
	},
	["cls.hunter.battle.w32.still.022"] = {
		"Like carrying a full bowl across a room. Nothing else exists until it's set down.",
		"Full to the brim, this moment. Walk softly with it.",
	},
	["cls.hunter.battle.w32.still.023"] = {
		"That tavern song, now? The one with the goat? Out, out.",
		"A tune has got stuck in my head, and it's far too cheerful for this.",
		"Fine, I'll shoot in time to the silly song. It won't leave anyway.",
	},
	["cls.hunter.battle.w32.still.024"] = {
		"breathes in through the nose, slowly, like someone smelling bread through a wall.",
		"lets one long breath go out, and does not seem to hurry the next.",
	},
	["cls.hunter.battle.w32.still.025"] = {
		"A moment of quiet for whoever loses. There. Now I can begin.",
		"I keep one breath of silence before a fight. You may share it, if you like.",
	},
	["cls.hunter.battle.w32.still.026"] = {
		"Everything's too clear. I could count the scratches on my own nails.",
		"Odd, what gets bright now: a seam, a button, a crumb on my sleeve.",
	},
	["cls.hunter.battle.w32.still.027"] = {
		"The worrying's done. What's left is only work.",
		"I did my trembling early, to have it out of the way.",
	},
	["cls.hunter.battle.w32.still.028"] = {
		"goes quiet with the whole body, not only the mouth.",
		"turns {g:his|her} whole attention on the foe, and it arrives almost like a weight.",
	},
	["cls.hunter.battle.w32.still.029"] = {
		"Cheese. I had cheese, wrapped in a cloth. Where is that cheese?",
		"How long does cheese last in a pack? I have a feeling I'm about to find out.",
	},
	["cls.hunter.battle.w32.still.030"] = {
		"Strange courtesy, this pause. As if the end had been asked to wait outside.",
		"Nothing has been lost yet. I always notice that, and it never helps.",
	},
	["cls.hunter.battle.w32.still.031"] = {
		"tilts {g:his|her} head, as though the fight were a sentence with a word missing.",
		"regards the foe with the mild interest of someone reading a notice on a door.",
		"squints a little, like a tailor guessing a size.",
	},
	["cls.hunter.battle.w32.still.032"] = {
		"whispers something short, and it sounds more like a habit than a prayer.",
		"moves {g:his|her} lips without a sound, and seems satisfied with the answer.",
		"murmurs a word downward, to the ground or to {g:his|her} own feet.",
	},
	["cls.hunter.battle.w32.still.033"] = {
		"makes no gesture that isn't needed, and few that are.",
		"moves as if the air had been poured around {g:him|her} and shouldn't be spilled.",
		"slows down, oddly, just when most people would hurry.",
	},
	["cls.hunter.battle.w32.still.034"] = {
		"flicks a speck off one sleeve, with great care, before turning to the matter at hand.",
		"straightens a cuff, as if somebody were going to inspect it later.",
		"smooths a crease that nobody else would have noticed, and then looks up.",
	},
	["cls.hunter.battle.w32.still.035"] = {
		"gazes past the foe for a heartbeat, at nothing, and comes back from a long way off.",
		"has the faraway look of someone adding up figures, and then it is gone.",
	},
	["cls.hunter.battle.w32.still.036"] = {
		"yawns, of all things, and then goes perfectly attentive.",
		"rolls {g:his|her} neck slowly to one side, then the other, and the quiet settles.",
	},
	["cls.hunter.battle.w32.still.037"] = {
		"waits through one whole breath that could have been used for something else.",
		"gives a single nod, to no one, the way a bargain is closed.",
	},
	["cls.hunter.battle.w32.still.038"] = {
		"I'd offer you a seat, but I think better standing.",
		"No hurry on my side. I was only going to be nervous, and I've finished.",
		"Let's be calm about this. I'll go first. There, I'm calm.",
	},
	["cls.hunter.battle.w32.still.039"] = {
		"It's very quiet where I'm standing. You might try it.",
		"All the noise here is yours. I left mine at the door.",
		"You'd like it in my head just now. Plenty of room.",
	},
	["cls.hunter.battle.w32.still.040"] = {
		"Quick question before it gets loud. Where do spoons go?",
		"What rhymes with turnip? No? Then you're no help at all.",
		"Remind me afterward to buy needles. If you're able, of course.",
	},
	["cls.hunter.battle.w32.still.041"] = {
		"One knock on the weapon for luck. One for manners. Ready.",
		"I always touch the weapon twice first. Don't laugh, I'm here, aren't I?",
		"Old hunters say you should thank the fight before it starts. So, thanks.",
	},
	["cls.hunter.battle.w32.still.042"] = {
		"There. That was the last thing I had on my mind but you.",
		"My whole attention. Very few get it. Nobody enjoys it.",
		"I've stopped thinking about supper. You should take that seriously.",
	},
	["cls.hunter.battle.w32.still.043"] = {
		"There's always a moment when it needn't happen. That was it.",
		"Did you feel that pause? That was a choice, and it was offered to both sides.",
	},
	["cls.hunter.battle.w32.still.044"] = {
		"There was a wise thing to say here. It's gone. Let's just begin.",
		"Wait, I'd prepared a line for this. No. Lost it.",
	},
	["cls.hunter.battle.w32.still.045"] = {
		"Less. Less grip, less frown, less me. There.",
		"Loosen the tongue, the toes, the forehead. Odd places to hide a fight in.",
	},
	["cls.hunter.battle.w32.still.046"] = {
		"A thought is knocking. Whoever it is can leave a note.",
		"Every idea I couldn't find all week has come to watch. Sit down, the lot of you.",
	},
	["cls.hunter.battle.w32.still.047"] = {
		"counts something under {g:his|her} breath, loses the count, and starts anyway.",
		"shuts out the last stray sound with a small frown, like someone closing a shutter.",
		"hesitates, and makes the hesitation look like politeness.",
	},
	["cls.hunter.battle.w32.still.048"] = {
		"Don't rush me, I'm nearly not afraid.",
		"Almost calm. Almost. There, that's as good as it gets.",
	},
	["cls.hunter.battle.w32.taunt.001"] = {
		"I'm told it's rude to shoot someone who's talking. So, by all means, talk.",
		"Go on, say something. I'd hate to interrupt.",
	},
	["cls.hunter.battle.w32.taunt.002"] = {
		"I had a speech ready. A good one. Now you've made me lose the middle.",
		"There was going to be a speech. Count yourself lucky.",
	},
	["cls.hunter.battle.w32.taunt.003"] = {
		"I won't raise my voice for this. I won't need to.",
		"Listen well, because I say it softly and I say it once.",
	},
	["cls.hunter.battle.w32.taunt.004"] = {
		"I've been chased by geese. You have a great deal to live up to.",
		"Frightening? A goose is frightening. You're merely in the way.",
	},
	["cls.hunter.battle.w32.taunt.005"] = {
		"Mind the pack when you fall. There are eggs in it.",
		"Fall if you must, but fall that way. My things are on this side.",
		"Not on the bedroll! Anywhere but on the bedroll.",
	},
	["cls.hunter.battle.w32.taunt.006"] = {
		"A wager, then. I say you don't last until I've thought of a name for you.",
		"I'd bet money on this, but you look like a bad payer.",
	},
	["cls.hunter.battle.w32.taunt.007"] = {
		"You have until the end of this sentence.",
		"I was going to give you a head start. That was it.",
	},
	["cls.hunter.battle.w32.taunt.008"] = {
		"Louder! If this is the last noise you make, make it a good one.",
		"Show me the whole of it: the rush, the racket, all you've got.",
		"Is that all the noise there is? I was promised an uproar.",
	},
	["cls.hunter.battle.w32.taunt.009"] = {
		"Is it something I said? I hadn't said anything yet.",
		"Most people need to know me better before they take it this badly.",
	},
	["cls.hunter.battle.w32.taunt.010"] = {
		"I was having a perfectly good thought, and now it's gone. That's on you.",
		"One quiet hour. That was all I asked for.",
		"Tell me this is a mistake, and I'll gladly believe it.",
	},
	["cls.hunter.battle.w32.taunt.011"] = {
		"You're mine, and I was never any good at sharing.",
		"Every other trouble can get in line. This one's mine.",
	},
	["cls.hunter.battle.w32.taunt.012"] = {
		"Do you want it explained or shown?",
		"I could explain why this is a bad idea, but I'm better with examples.",
		"Let me put it in words you can feel.",
	},
	["cls.hunter.battle.w32.taunt.013"] = {
		"Say when. No? Then I'll say it.",
		"On three. I won't be counting out loud.",
	},
	["cls.hunter.battle.w32.taunt.014"] = {
		"The answer's no. I don't care what the question was.",
		"No. And no to whatever comes after that.",
	},
	["cls.hunter.battle.w32.taunt.015"] = {
		"If you know any good tricks, now's their moment.",
		"Show me something new. I collect bad ideas.",
		"Whatever you were saving for the end, I'd use it now.",
	},
	["cls.hunter.battle.w32.taunt.016"] = {
		"I sleep badly when I leave things half done. I mean to sleep well.",
		"I finish what I start. Right now, that's you.",
	},
	["cls.hunter.battle.w32.taunt.017"] = {
		"Every story needs a fool. Let's find out which of the two got the part.",
		"One of the two here has made a mistake. I do hope it isn't me.",
	},
	["cls.hunter.battle.w32.taunt.018"] = {
		"Further than this you don't go. I've decided it, and I'm stubborn.",
		"You can stop there, or I can stop you there.",
	},
	["cls.hunter.battle.w32.taunt.019"] = {
		"Hold your insults until the end. I like to hear them all together.",
		"Insult me later. I'm busy, and I'd hate to miss the best bits.",
	},
	["cls.hunter.battle.w32.taunt.020"] = {
		"You stand between me and my supper. Nothing lasts long in that spot.",
		"I haven't eaten yet. Take that as a warning.",
		"Make it quick. There's a pie with my name on it.",
	},
	["cls.hunter.battle.w32.taunt.021"] = {
		"Whoever told you I'd be easy work owes you an apology.",
		"Did somebody send you to me as a joke? It's a good one.",
	},
	["cls.hunter.battle.w32.taunt.022"] = {
		"Trackers have a rule: who starts it, ends it. You started it, or I did. No matter.",
		"There's an old trail rule for this. It's short, and it isn't kind.",
	},
	["cls.hunter.battle.w32.taunt.023"] = {
		"Take your best try. I'd like to know what I beat.",
		"Do it properly. I got dressed for this.",
	},
	["cls.hunter.battle.w32.taunt.024"] = {
		"You look as if you need directions. Down is that way.",
		"The way out is right behind you. It's behind you whichever way you turn, isn't that handy?",
	},
	["cls.hunter.battle.w32.taunt.025"] = {
		"I talk when I'm nervous. Notice how much I'm talking.",
		"Don't mind the chatter. It helps me, and it annoys you. Everybody gains.",
	},
	["cls.hunter.battle.w32.taunt.026"] = {
		"Pay attention. One of the two is about to learn something.",
		"This is a lesson. I'll know afterward which of the two it was for.",
	},
	["cls.hunter.battle.w32.taunt.027"] = {
		"I'll remember you for as long as it takes to wash my hands.",
		"Nobody's going to ask me about you. Think about that, then go.",
	},
	["cls.hunter.battle.w32.taunt.028"] = {
		"That's your opinion of me. Now hear mine of you.",
		"I see you've heard of me. Only the bad parts, by the look of it.",
	},
	["cls.hunter.battle.w32.taunt.029"] = {
		"Does this need both hands? I was so comfortable.",
		"Fine. But I'm going to complain the whole way through.",
	},
	["cls.hunter.battle.w32.taunt.030"] = {
		"It ought to itch. If it doesn't, I'll think of something else.",
		"There's a small sting in this one. I'm lying about the small.",
	},
	["cls.hunter.battle.w32.taunt.031"] = {
		"This one works on its own. I can think about where to stand.",
		"The sting is meant to stay with you. I'm not.",
	},
	["cls.hunter.battle.w32.taunt.032"] = {
		"I put my mark on what I don't mean to lose. My bread, my boots, you.",
		"There. Now you're the easiest thing in the world to point at.",
	},
	["cls.hunter.battle.w32.taunt.033"] = {
		"Slow down, what's the hurry? No, really. I'm going to slow you down.",
		"If you were planning to hurry, I've something for that.",
	},
	["cls.hunter.battle.w32.taunt.034"] = {
		"Mind where you step. I say it to everyone. To some, I mean it.",
		"I'd tell you where not to step, but I've put some work into it.",
	},
	["cls.hunter.battle.w32.taunt.035"] = {
		"If I drop flat on the ground, don't flatter yourself.",
		"Should I fall over dead, do me a kindness and don't check.",
	},
	["cls.hunter.battle.w32.taunt.036"] = {
		"You won't have time to count them.",
		"Remember the first one well. The rest will run together.",
	},
	["cls.hunter.battle.w32.taunt.037"] = {
		"Good. I was looking for somewhere to put this temper.",
		"Wrong moment, wrong face, wrong mood. All three are mine.",
		"I've been polite all week. You get what's left over.",
	},
	["cls.hunter.battle.w32.taunt.038"] = {
		"Somebody will ask me how this went. Help me keep the story short.",
		"I'm going to tell this one at supper. Try to give me a good ending.",
		"In the version I tell later, you're taller.",
	},
	["cls.hunter.battle.w32.taunt.039"] = {
		"You may have the last word. Choose a short one.",
		"Nobody has to have last words. Most come out badly.",
		"Take your time with the last words. Not that much time.",
	},
	["cls.hunter.battle.w32.taunt.040"] = {
		"I said no further. I can say it other ways.",
		"That was the warning. This is the other thing.",
		"I don't repeat myself. I aim.",
	},
	["cls.hunter.battle.w32.taunt.041"] = {
		"Do I know you? No matter. You'd be just as much trouble.",
		"Remind me, have I annoyed you before, or is this fresh?",
		"I forget faces. I doubt I'll need yours.",
	},
	["cls.hunter.battle.w32.taunt.042"] = {
		"Go on, do the frightening part. I'm watching.",
		"Is all this for me? You shouldn't have.",
		"Very impressive. Does it do anything?",
	},
	["cls.hunter.battle.w32.taunt.043"] = {
		"Closer, or gone. I won't stand for halfway.",
		"No circling. Say it with your whole weight or don't say it.",
		"Make up your mind before I make it up for you.",
	},
	["cls.hunter.battle.w32.taunt.044"] = {
		"I'll try to make you look good. I can't promise.",
		"Ten in gold says you've never seen this done well.",
		"Watch this. No, really, you'll want to watch this.",
	},
	["cls.hunter.battle.w32.taunt.045"] = {
		"I can be reasonable. It's a short road, and you're at the end of it.",
		"My good side? You were on it a moment ago.",
		"I'm known for my good temper. Not widely known.",
	},
	["cls.hunter.battle.w32.taunt.046"] = {
		"One of the two sleeps badly after this. The other just sleeps.",
		"There's a grave waiting for each of the two. Mine can wait longer.",
		"Nobody's keeping count but me, and I don't enjoy the sum.",
	},
	["cls.hunter.battle.w32.taunt.047"] = {
		"I'd set this time aside for doing nothing. Look at it now.",
		"I had plans. Small ones, but they were mine.",
		"My list was short: mend a strap, eat, sit down. Now you're on it.",
	},
	["cls.hunter.battle.w32.taunt.048"] = {
		"Hear that? That was me, deciding.",
		"Enough. I've said enough, and you've had enough of my time.",
	},
	["cls.hunter.battle.w32.taunt.049"] = {
		"The perfect thing to say will come to me in an hour. It always does.",
		"Think of something clever. No. Think of something, at least.",
		"Say something fierce. Not that. Why did I say that?",
	},
	["cls.hunter.battle.w32.taunt.050"] = {
		"That threat went up at the end, like a question. Say it lower.",
		"My voice came out thin. Never mind. It wasn't a concert.",
	},
	["cls.hunter.battle.w32.taunt.051"] = {
		"Keep talking. While I'm talking, I'm not holding my breath.",
		"A low voice steadies whoever's using it. So: low.",
	},
	["cls.hunter.battle.w32.taunt.052"] = {
		"Who am I being witty for, exactly?",
		"Good line. Wasted, but good.",
	},
	["cls.hunter.battle.w32.taunt.053"] = {
		"No speeches. Say what it is: that one, and now.",
		"It gets simpler when I say it out loud. That one. Now.",
	},
	["cls.hunter.battle.w32.taunt.054"] = {
		"Smile. Nobody ever knows what to do about a smile.",
		"A grin, then. It's cheap, and it may even convince me.",
	},
	["cls.hunter.battle.w32.taunt.055"] = {
		"Who said that, so calm and sure? Me? Good. Let that one do the talking.",
		"I sound braver than I am. Let's not correct it.",
	},
	["cls.hunter.battle.w32.taunt.056"] = {
		"I shouldn't have said that so loud. I meant it, though.",
		"There's a shout in me somewhere. Keep it for the right moment.",
	},
	["cls.hunter.battle.w32.taunt.057"] = {
		"I've one decent insult. Save it for the middle, when things get dull.",
		"Nothing rhymes with what I want to call it.",
	},
	["cls.hunter.battle.w32.taunt.058"] = {
		"Did I use that same threat last time? It sounded familiar.",
		"I need new threats. These have gone soft with use.",
	},
	["cls.hunter.battle.w32.taunt.059"] = {
		"says one word to the foe, too low for anyone else to catch.",
		"mutters something at the foe that was clearly not a blessing.",
	},
	["cls.hunter.battle.w32.taunt.060"] = {
		"points at the foe, then at the ground in front of it, and leaves it there.",
		"lifts {g:his|her} chin at the foe. It's a whole sentence, and not a polite one.",
	},
	["cls.hunter.battle.w32.taunt.061"] = {
		"begins a long threat, loses the thread of it, and shrugs.",
		"opens {g:his|her} mouth to say something terrible, and thinks of nothing.",
	},
	["cls.hunter.battle.w32.taunt.062"] = {
		"laughs once, short and dry, without opening {g:his|her} mouth.",
		"lets out a short snort, which seems to be the whole reply.",
	},
	["cls.hunter.battle.w32.taunt.063"] = {
		"beckons with two fingers, unsmiling.",
		"crooks a finger at the foe, and then, after some thought, the whole hand.",
	},
	["cls.hunter.battle.w32.taunt.064"] = {
		"calls the foe something that would not survive translation.",
		"tries two insults under {g:his|her} breath, and goes with the second.",
		"swears at length, quietly, and with surprising grammar.",
	},
	["cls.hunter.battle.w32.taunt.065"] = {
		"clicks {g:his|her} tongue once, the way one does at a bad piece of work.",
		"looks the foe over from top to bottom, and seems to find a mistake in it.",
	},
	["cls.hunter.battle.w32.taunt.066"] = {
		"bares {g:his|her} teeth in something that could, from far off, pass for a smile.",
		"smiles with one side of the mouth. The other side isn't joking.",
	},
	["cls.hunter.battle.w32.taunt.067"] = {
		"spits to one side and gives the foe a short nod.",
		"grunts, which appears to settle the matter.",
	},
	["cls.hunter.battle.w32.taunt.068"] = {
		"answers the foe with a wink.",
		"wags a finger at the foe, as one does at a goat in the cabbages.",
		"sticks out {g:his|her} tongue at the foe, then looks stern, as if it never happened.",
	},
	["cls.hunter.battle.w32.taunt.069"] = {
		"stares at the foe without blinking, well past the point of good manners.",
		"keeps looking at the foe a little longer than anyone would find comfortable.",
	},
	["cls.hunter.battle.w32.taunt.070"] = {
		"hums two notes of something, stops, and shakes {g:his|her} head: wrong tune.",
		"sings under {g:his|her} breath, something cheerful, and badly.",
	},
	["cls.hunter.battle.w32.taunt.071"] = {
		"starts a warning, hears {g:his|her} own voice crack, and starts over an octave lower.",
		"squeaks, coughs, and delivers the threat properly the second time.",
	},
	["cls.hunter.battle.w32.taunt.072"] = {
		"shouts one clear warning, with nothing in it but the word no.",
		"calls out to the foe in a voice meant to be heard three rooms away.",
	},
	["cls.hunter.battle.w32.taunt.073"] = {
		"keeps up a low stream of complaints, none of them addressed to the foe.",
		"sighs like someone handed a second basket of washing.",
		"grumbles about {g:his|her} back, the pay and the foe, in that order.",
	},
	["cls.hunter.battle.w32.taunt.074"] = {
		"lowers {g:his|her} voice until it's nearly pleasant.",
		"speaks to the foe softly, the way one talks to a door that won't open.",
		"talks in an even tone, and it isn't clear whether it's a threat or a lullaby.",
	},
	["cls.hunter.battle.w32.taunt.075"] = {
		"squares up to the foe and says {g:his|her} own name, once, like a door closing.",
		"gives the foe {g:his|her} name and asks for nothing back.",
	},
	["cls.hunter.battle.w32.taunt.076"] = {
		"counts down on {g:his|her} fingers for the foe's benefit, and skips a number.",
		"waves at the foe, small and cheerful, then gets to work.",
		"draws a line in the air with one finger and shakes {g:his|her} head at the foe.",
	},
	["cls.hunter.battle.w32.taunt.077"] = {
		"growls at the foe, low, and seems to mean every syllable.",
		"barks a single word, sharp as a slap.",
	},
	["cls.hunter.battle.w32.taunt.078"] = {
		"says good, to nobody in particular, in the tone other people keep for bad news.",
		"says no to the foe, calmly, as if it had asked for a loan.",
		"tells the foe to go away, in the voice one uses on salesmen.",
	},
	["cls.hunter.muse.w32.bond.001"] = {
		"An animal makes up its mind about you in three breaths. All you can do afterward is prove it right.",
		"Beasts judge quickly. I've spent whole hours living up to an opinion some goat formed at a glance.",
	},
	["cls.hunter.muse.w32.bond.002"] = {
		"lets one hand hang open and low, where a wary nose could reach it, and looks faintly puzzled when no nose comes.",
		"offers the knuckles to the empty air at knee height, as politely as if something shy were thinking it over.",
	},
	["cls.hunter.muse.w32.bond.003"] = {
		"A cat will always sit on the one person in the room who can't stand cats. I call that strategy.",
		"Ignore a cat and you've got a friend. Court it and you've got scratches.",
		"Cats don't come when called. They come when you've given up and it suits them.",
	},
	["cls.hunter.muse.w32.bond.004"] = {
		"What must a deer make of people? Tall things that sleep in sacks and light a fire so everybody knows where they are.",
		"Seen from a burrow, people must be very odd: they take their skins off to wash, then put the same ones back on.",
	},
	["cls.hunter.muse.w32.bond.005"] = {
		"Some hunters will tell you how they tamed their beast. I'd love to hear the beast tell it. Possibly it took in a stray.",
		"Who picked whom? Ask a hunter with an animal and you'll get one half of the story, the half that talks.",
		"There's the one who says I tamed it, and there's the one who eats first and sleeps in the warm spot. Draw your own conclusions.",
	},
	["cls.hunter.muse.w32.bond.006"] = {
		"Food brings a wild thing close. The real answer comes later, when its belly is full and it hasn't left.",
		"Anyone can be interesting with meat in hand. I'd want to know who stays once the hand is empty.",
	},
	["cls.hunter.muse.w32.bond.007"] = {
		"Call a mule stubborn if you like. It has looked at the bridge, and you were looking at the mule.",
		"When a mule refuses a path, I go and see why before I raise my voice. So far the mule leads on points.",
	},
	["cls.hunter.muse.w32.bond.008"] = {
		"A horse knows you're scared before you do. Tactless of it, but handy.",
		"Never lie to a horse about how brave you feel. It's got your knees for evidence.",
	},
	["cls.hunter.muse.w32.bond.009"] = {
		"Give a hen a name and you'll be dining on turnips.",
		"Rule of the farmyard: name it or eat it. Try both and supper gets very quiet.",
	},
	["cls.hunter.muse.w32.bond.010"] = {
		"Listen to how someone speaks to a dog when they think they're alone. I trust that voice over any oath.",
		"Hard faces go soft in stables. I've overheard brutes wishing a pony sweet dreams, and I've never let on.",
	},
	["cls.hunter.muse.w32.bond.011"] = {
		"talks to a stubborn buckle in the low, coaxing voice most people keep for frightened colts.",
		"tells a tangled strap that everything is all right, nobody is going to hurt it, and works it loose.",
	},
	["cls.hunter.muse.w32.bond.012"] = {
		"A dog asks more with one sniff than a gate guard with ten questions, and the answers are better.",
		"What I ate, where I've slept, who I shook hands with: to a nose, I'm an open letter. At least dogs don't read it out loud.",
	},
	["cls.hunter.muse.w32.bond.013"] = {
		"Tread on a dog's paw and the dog comes to apologize. I don't know what anyone did to deserve dogs.",
		"There are beasts that forgive faster than you can say sorry. It leaves you standing there with the word in your mouth.",
	},
	["cls.hunter.muse.w32.bond.014"] = {
		"answers nobody with a soft two-note call, good enough to fool a thrush, then coughs as if it had been nothing.",
		"tries a birdcall under {g:his|her} breath, shakes {g:his|her} head at the last note, and tries that one over.",
	},
	["cls.hunter.muse.w32.bond.015"] = {
		"With beasts, looking away is good manners. With people it gets you suspected of something.",
		"Stare at a strange dog and you've challenged it. Study the wall for a while and you've been introduced.",
		"I look past the animal, never at it. It's the same courtesy as not reading over someone's shoulder.",
	},
	["cls.hunter.muse.w32.bond.016"] = {
		"When a big cat looks you over, you feel priced. Weight, effort, trouble, and then, if you're lucky, a yawn.",
		"Merchants size you up, and so do lions. The lions are less interested in your boots.",
	},
	["cls.hunter.muse.w32.bond.017"] = {
		"A wild animal that lowers its head to eat while I'm in view has just said something kind about me.",
		"When a creature turns its back to you and goes on washing, take it as a letter of recommendation.",
		"Best compliment I could hope for: a wren taking me for a stump.",
	},
	["cls.hunter.muse.w32.bond.018"] = {
		"One shout. That's all it takes to send a wary animal back to where it stood a month of bread ago.",
		"I think about the raised hand more than the bite. The bite heals, and the dog goes on flinching at every hand.",
	},
	["cls.hunter.muse.w32.bond.019"] = {
		"cocks {g:his|her} head to one side and then the other, quick as a robin, and stops on noticing it.",
		"peers at a small thing with one eye, then with the other, the way hens examine a doubtful grain.",
	},
	["cls.hunter.muse.w32.bond.020"] = {
		"shakes {g:himself|herself} from the shoulders down, the way dogs get rid of a bad moment, and looks looser for it.",
		"stretches one arm, then the other, spine arched, in no more hurry than a cat on a warm wall.",
		"rolls a shoulder in one sharp twitch, exactly as cattle do to a fly.",
	},
	["cls.hunter.muse.w32.bond.021"] = {
		"Dogs shake off a fright, nose to tail, and go back to their business. I carry mine about for a week.",
		"I'd like to learn that trick of shuddering once, all over, and being finished with it. Beasts make it look so easy.",
		"Fear goes through a hare like water through a sieve. It runs, it stops, it eats clover. How?",
	},
	["cls.hunter.muse.w32.bond.022"] = {
		"If I'd been born a beast, which one? I want to say wolf. Everyone wants to say wolf. Badger, probably.",
		"Ask a tavern full of people what animal they'd be and you'll count nine wolves, two eagles and nobody who admits to pigeon.",
		"Something with a burrow, regular meals and a bad temper. I've given this more thought than I should have.",
	},
	["cls.hunter.muse.w32.bond.023"] = {
		"Talk to your horse by all means. Worry when you start leaving gaps for its answers.",
		"I talk to animals. They've never once interrupted to tell me about a cousin.",
	},
	["cls.hunter.muse.w32.bond.024"] = {
		"The boar has never heard of kingdoms. It roots up both sides of the border stone and then scratches itself on the stone.",
		"Somewhere a treaty says whose field that is. The hares haven't signed.",
		"What would a map drawn by a bear show? Honey, honey, bad smell, honey, people.",
	},
	["cls.hunter.muse.w32.bond.025"] = {
		"You can't explain yourself to a rabbit. It has seen your shape, and your shape has said everything.",
		"Things run from me that I'd never lay a finger on. I'd like to call after them. And say what?",
		"There's a distance at which every small creature stops chewing. I've wondered what it would be like to live without carrying that around me.",
	},
	["cls.hunter.muse.w32.bond.026"] = {
		"steps aside for a beetle, as one does for a cart.",
		"stops with one boot in the air, waits for something tiny to finish crossing, and puts the boot down.",
		"glances at the ground before shifting {g:his|her} feet, on the chance that somebody very small is using it.",
	},
	["cls.hunter.muse.w32.bond.027"] = {
		"shakes a few crumbs out of a pocket and nudges them out of the way, where something small will be glad of them.",
		"breaks the hard edge off an old crust and leaves it low down, out of the way, without a word about it.",
	},
	["cls.hunter.muse.w32.bond.028"] = {
		"Leave the mice a crust and they'll leave your pack alone. That's the theory. The mice haven't read it.",
		"I pay the mice a small tax. Cheaper than mending the bag.",
	},
	["cls.hunter.muse.w32.bond.029"] = {
		"A wild thing will stretch its whole neck toward an open palm and leave its feet behind, ready to run. All of trust is in those feet.",
		"The nose comes first. Then, if nothing terrible happens, one foot. I can't think of a longer journey.",
		"Palm up, eyes elsewhere, and a warm puff of air on the fingers. Nothing else has ever made me hold so still.",
	},
	["cls.hunter.muse.w32.bond.030"] = {
		"looks low first, at the height of mice, and only afterward at the height of people.",
		"gives a glance to the low, tucked-away spots, the ones anything small would choose to sit in.",
	},
	["cls.hunter.muse.w32.bond.031"] = {
		"rubs the place between the brows with one knuckle, the exact spot that sends most horses to sleep.",
		"scratches slowly behind one ear and shuts both eyes for a moment, with no dignity whatsoever.",
		"kneads the back of {g:his|her} neck with a firm hand, as a groom would for a tired mare.",
	},
	["cls.hunter.muse.w32.bond.032"] = {
		"grins, then closes {g:his|her} lips over it, as people do around creatures that take teeth for a threat.",
		"smiles with the mouth firmly shut, a habit picked up from talking to things that bite.",
	},
	["cls.hunter.muse.w32.bond.033"] = {
		"yawns on purpose, slow and wide, the way one tells a nervous animal that nothing is the matter.",
		"lets out a long, loud, horsey breath through slack lips, and {g:his|her} shoulders come down with it.",
	},
	["cls.hunter.muse.w32.bond.034"] = {
		"blinks very slowly at nobody in particular, which is how one says good day to a cat.",
		"half closes both eyes, holds it, opens them: a whole polite sentence, in cat.",
	},
	["cls.hunter.muse.w32.bond.035"] = {
		"hums on one low note, the dull, steady sort that keeps cattle from bunching.",
		"murmurs a run of soft nonsense, half clucking, half counting, as drovers do to keep a herd easy.",
		"keeps up a drone so low it's barely there, and breaks off looking almost embarrassed.",
	},
	["cls.hunter.muse.w32.bond.036"] = {
		"pats the nearest solid thing twice, flat-handed, as one thanks a horse at the end of a road.",
		"gives {g:his|her} own pack a friendly slap on the flank and tells it that it's done well.",
		"checks {g:his|her} own boot soles the way a smith checks hooves, one after the other, with a grunt for each.",
	},
	["cls.hunter.muse.w32.bond.037"] = {
		"clicks {g:his|her} tongue twice, softly, the universal word for come along, and seems to mean it for {g:himself|herself}.",
		"makes the small kissing sound that brings goats running, and looks relieved when none do.",
		"says something under {g:his|her} breath in the tone that means good, steady, good, whatever the words are.",
	},
	["cls.hunter.muse.w32.bond.038"] = {
		"sinks down to about the height of a dog, has a good look at everything from there, and gets up thoughtful.",
		"tilts {g:his|her} chin up and looks at the nearest tall thing as a mouse might, with grave concern.",
		"squats, sniffs, studies the world from knee level, and rises with the air of having read a different book.",
	},
	["cls.hunter.muse.w32.bond.039"] = {
		"Never walk straight up to a nervous horse. Come in on a curve, as if you had business elsewhere. Works on creditors too.",
		"Sideways, slowly, and looking bored. That's how you get near anything worth getting near.",
		"Want it to come to you? Sit down and be busy with a bootlace. Nothing alive can resist a bootlace.",
	},
	["cls.hunter.muse.w32.bond.040"] = {
		"Taming is mostly standing there with your hands empty while something with claws makes up its mind.",
		"Nobody tells you how long it is, that stretch when the beast could still say no, and says it, with its whole weight.",
		"At some point the growl changes. It doesn't stop. It just starts to sound like a question.",
	},
	["cls.hunter.muse.w32.bond.041"] = {
		"If one beast could answer me one question, I'd ask a cat what it sees in the empty corner. Then I'd regret it.",
		"I'd ask the crocolisk what it thinks about, lying there. I suspect it's a single thought, and a very old one.",
		"What would a horse ask me, given the chance? Where are you going all the time, most likely. I'd have to make something up.",
	},
	["cls.hunter.muse.w32.bond.042"] = {
		"Every town has a dog that belongs to nobody and eats at every door. Judge the town by how fat the dog is.",
		"First thing I look for among houses: the stray. If it trots up to strangers, I sleep well there. If it slinks, I keep my boots on.",
		"Who feeds the street dogs? There's always someone, and they always deny it.",
	},
	["cls.hunter.muse.w32.bond.043"] = {
		"A caged bear takes the same five steps and turns on the same board. People pay to see that. I look at the board, worn hollow.",
		"I can face most animals. What I can't face is one that dances because somebody once heated the floor.",
		"You open the cage, and it goes on walking the length of the cage. I don't know a sadder walk.",
	},
	["cls.hunter.muse.w32.bond.044"] = {
		"Stable hands swear you should let an animal sleep on your old shirt before you ever meet it. That way you've been in its dreams.",
		"There are drovers who breathe into a horse's nose by way of introduction. It looks foolish, and the horse breathes back.",
	},
	["cls.hunter.muse.w32.boots.001"] = {
		"New boots and I are strangers forced to travel together. Around the third blister the conversation begins.",
		"It takes a boot a week to learn my foot. The foot does all the teaching, and pays for the lessons too.",
	},
	["cls.hunter.muse.w32.boots.002"] = {
		"Turn a boot over and read the sole: who drags a heel, who hurries, who has been favoring one side and won't admit it.",
		"Heels worn at the back, a careless walker. Worn on one edge, an old hurt. Soles can't keep anything to themselves.",
	},
	["cls.hunter.muse.w32.boots.003"] = {
		"Grease your boots before they need it. Afterward you're only seasoning wet leather.",
		"Fat on the seams, every week. Once the water's in, the fat has nothing left to say.",
	},
	["cls.hunter.muse.w32.boots.004"] = {
		"balances on one foot to inspect the sole of the other, and frowns at a stitch that has begun to give.",
		"lifts one boot, presses a thumb into the sole, and makes a small unhappy sound.",
	},
	["cls.hunter.muse.w32.boots.005"] = {
		"Campaigns have been lost over wet socks, I'm sure of it. The chroniclers just wrote down something grander.",
		"Everything that matters on a long march is decided in the socks.",
	},
	["cls.hunter.muse.w32.boots.006"] = {
		"I'd sooner lend you money than my spare bootlace.",
		"You can have my last copper. The spare lace stays with me.",
	},
	["cls.hunter.muse.w32.boots.007"] = {
		"undoes a perfectly good bootlace and ties it over, a little tighter on the left.",
		"tugs at each bootlace in turn, as if putting the same question to both.",
	},
	["cls.hunter.muse.w32.boots.008"] = {
		"Nailed soles last twice as long and announce you twice as far. Soft ones whisper, and die young.",
		"Hard soles talk, soft soles wear through. I'm still looking for the cobbler who'll sell me only the good halves.",
	},
	["cls.hunter.muse.w32.boots.009"] = {
		"I can't throw out old boots. They know too much about where I've been.",
		"Worn-out boots turn into straps, then patches, then the hinge on somebody's box. They just walk more slowly from there on.",
	},
	["cls.hunter.muse.w32.boots.010"] = {
		"Boots off and numb feet, or boots on and a squelch for miles. Every ford asks the same rude question.",
		"To cross barefoot and curse the stones, or to cross shod and curse until supper? I've never met a ford I could answer.",
	},
	["cls.hunter.muse.w32.boots.011"] = {
		"turns a boot upside down and taps it. One pebble falls out, far smaller than it must have felt.",
		"shakes out a boot and searches the ground for the boulder that surely came out of it.",
	},
	["cls.hunter.muse.w32.boots.012"] = {
		"The smaller the pebble in my boot, the longer I refuse to stop for it.",
		"Stop for the pebble now, or for the blister later. I always pick later. Don't copy me.",
	},
	["cls.hunter.muse.w32.boots.013"] = {
		"Something with more legs than me may have found the boot first. I always knock.",
		"Shake them out before putting them on. Deserts and cellars disagree on everything except that.",
	},
	["cls.hunter.muse.w32.boots.014"] = {
		"There are trackers who won't put on a dead man's boots. The feet, they claim, keep trying to go back.",
		"Peddlers have a belief about boots taken from a grave: they pull a little to one side, always the same side.",
	},
	["cls.hunter.muse.w32.boots.015"] = {
		"Cheap hat, cheap coat, good boots. Nobody ever turned back because of a hat.",
		"If the purse is thin, the boots get it all. The shirt can wait, and so can my dignity.",
	},
	["cls.hunter.muse.w32.boots.016"] = {
		"You want one secret of the trade? Boots. You want two? The other boot.",
		"My whole advice on the great outdoors is boots. The rest is conversation.",
	},
	["cls.hunter.muse.w32.boots.017"] = {
		"Floorboards creak in the middle. I walk along the walls, and people assume I'm shy.",
		"On any wooden floor I keep near the nails, where the boards don't complain. It alarms innkeepers.",
	},
	["cls.hunter.muse.w32.boots.018"] = {
		"rocks from heel to toe and back, hunting for the creak, and corners it in the left boot.",
		"takes two steps, stops, takes two more, and glares down at the boot that gave {g:him|her} away.",
	},
	["cls.hunter.muse.w32.boots.019"] = {
		"scuffs one sole on purpose, the way others clear their throat, as if remembering that people dislike surprises.",
		"puts a heel down harder than needed, out of courtesy to anyone who might be startled.",
	},
	["cls.hunter.muse.w32.boots.020"] = {
		"Barefoot you learn the ground. You also learn thistles.",
		"Some days I want to walk without soles and let the ground speak plainly. Then I remember the ground has a temper.",
	},
	["cls.hunter.muse.w32.boots.021"] = {
		"People who ask you to leave your boots at the door mean well. All I hear is that I won't be able to leave in a hurry.",
		"I can face most things in this world, but not in my socks.",
	},
	["cls.hunter.muse.w32.boots.022"] = {
		"I use my boots for a pillow. Nobody steals what I'm drooling on.",
		"Sleep with your head on your boots. No comfort at all, but you'll wake up with boots.",
	},
	["cls.hunter.muse.w32.boots.023"] = {
		"I don't lie to cobblers. They've got my soles in their hands; they know already.",
		"A good cobbler picks up the boot, looks underneath, and says nothing. I find that silence very personal.",
	},
	["cls.hunter.muse.w32.boots.024"] = {
		"Red clay, black peat, pale dust. A boot picks up a map that nobody could follow, not even me.",
		"Scrape a boot sole slowly and you go backward: the last road first, then the one before it, down to bare leather.",
	},
	["cls.hunter.muse.w32.boots.025"] = {
		"People with spotless boots worry me. What are they walking on?",
		"I never met a spotless boot that had anything interesting to say.",
	},
	["cls.hunter.muse.w32.boots.026"] = {
		"A crooked patch on one sole, and my tracks have a signature. It's the last thing I wanted to own.",
		"A nail missing from a heel is as good as a name, to anyone who can read it. I ought to see to mine.",
	},
	["cls.hunter.muse.w32.boots.027"] = {
		"rubs a little tallow into a boot with two fingers, slowly, going back over the seam.",
		"works grease along the side of one boot, then wipes the rest on the other so as not to play favorites.",
	},
	["cls.hunter.muse.w32.boots.028"] = {
		"Walk a mile in my boots before you judge me. Careful, the left one bites.",
		"You want to walk in my boots? Please do. They need breaking in.",
	},
	["cls.hunter.muse.w32.boots.029"] = {
		"Both boots gone is theft. One boot gone is a mystery, and a great deal worse.",
		"Of all the bad dreams a person can have, mine is waking a long way from anywhere with one boot.",
	},
	["cls.hunter.muse.w32.boots.030"] = {
		"flexes one foot inside its boot, winces at the place the leather hasn't learned, and flexes it there on purpose.",
		"presses a thumb into the stiff ankle of a boot, patiently, like someone wearing down a bargain.",
	},
	["cls.hunter.muse.w32.boots.031"] = {
		"knocks one heel against the other, and a cake of dried mud drops off with the sole printed neatly on it.",
		"scrapes the side of a boot clean, then studies the scrapings before brushing them aside.",
	},
	["cls.hunter.muse.w32.brag.001"] = {
		"A boaster spreads his hands to show you how big it was. Watch the hands. They drift apart while he's talking.",
		"That boar put on weight with every mug. By the last round it had needed two doors to get in.",
		"Meat shrinks in the pan and grows in the telling.",
	},
	["cls.hunter.muse.w32.brag.002"] = {
		"I never call a braggart a liar. I ask which foot the creature favored. The ones who were there always know.",
		"What did it smell like, I ask, when the tale gets too fine. Anyone who truly stood that close makes a face before he answers.",
	},
	["cls.hunter.muse.w32.brag.003"] = {
		"One shot, he says. Nobody ever needs two in a tavern.",
		"Every hunter at the bar hit it on the first try. I must be the only one who's ever missed. Somebody should put up a plaque.",
	},
	["cls.hunter.muse.w32.brag.004"] = {
		"I tell it well, the one about the river. In the telling I was calm. I notice I've stopped remembering it any other way.",
		"There's a story I tell where I duck just in time. I did duck. I was also tying my boot. I leave the boot out.",
		"My worst habit at a table: the miss gets a little closer each time I mention it. Soon it'll be a hit and I'll have to find a pelt.",
	},
	["cls.hunter.muse.w32.brag.005"] = {
		"spreads {g:his|her} hands to show the size of something, looks at the gap, and honestly brings them closer together.",
		"measures out an invisible fish between two palms, hesitates, and adds a finger's width when nobody objects.",
	},
	["cls.hunter.muse.w32.brag.006"] = {
		"I'm the most modest hunter you'll ever meet. Ask anyone. I've told them all.",
		"I don't like to boast. I just like to be asked, and then asked a second time.",
	},
	["cls.hunter.muse.w32.brag.007"] = {
		"A stranger once told me, at great length, a thing I had done. He'd done it better. I bought him a drink and asked how it ended.",
		"Deeds go wandering. I've heard one of mine told by a man who'd never left the bar, and he had the weather right and everything.",
	},
	["cls.hunter.muse.w32.brag.008"] = {
		"They call him the Bear. I asked why. It's the snoring.",
		"Never trust a hunter's nickname. The only Hawkeye I ever met walked into a door.",
	},
	["cls.hunter.muse.w32.brag.009"] = {
		"Let a braggart run on long enough and he'll tell you where he really found it. Third mug, as a rule. I bring the mugs.",
		"Loud people are useful. While the whole table watches him wrestle the bear, I can watch the table.",
	},
	["cls.hunter.muse.w32.brag.010"] = {
		"Some boast because nobody asked what happened to the second hunter. I've learned to ask it late, and quietly.",
		"The loudest story at the table sometimes has a name missing from it. You can hear the place where he steps around it.",
	},
	["cls.hunter.muse.w32.brag.011"] = {
		"dips {g:his|her} head to applause only {g:he|she} can hear, and straightens quickly, pretending to look for something on the floor.",
		"mouths the end of a story, pauses where the laughter would go, and gives the pause a satisfied nod.",
	},
	["cls.hunter.muse.w32.brag.012"] = {
		"lifts one finger, meaning one shot, and after a short struggle with {g:himself|herself} lifts a second.",
		"mimes a leap, a dodge and a narrow escape using two fingers on a forearm, and lets the fingers win.",
		"polishes {g:his|her} nails on {g:his|her} chest, admires them, and finds dirt under every one.",
	},
	["cls.hunter.muse.w32.brag.013"] = {
		"whispers the beginning of a tale, gets the beast to the size of a horse, and quietly takes it back down to a pony.",
		"tells the air a figure, winces, halves it, and looks more at peace with the world.",
	},
	["cls.hunter.muse.w32.brag.014"] = {
		"Fishermen are the masters. A hunter must at least bring back a tail. A fisherman needs only his arms and an honest face.",
		"I envy fishermen their evidence. It sank, it swam off, it was this long. My lies have to have fur on them.",
		"Two sorts of people never meet a small one: fishermen, and me after the second ale.",
	},
	["cls.hunter.muse.w32.brag.015"] = {
		"Do a trick shot, they say. Hit the weathervane. I've a better one: I walk past, and the weathervane still works.",
		"At fairs they'll have you shoot a wooden duck for a ham. I know hunters who've lost to that duck.",
	},
	["cls.hunter.muse.w32.brag.016"] = {
		"Somebody praised my aim once and I said it was nothing. It was not nothing. I've been annoyed about that answer ever since.",
		"I claim not to care what they say at the next table. I could repeat it, though, word for word, with the pauses.",
		"Praise makes me look at my boots. They're fine boots. I've had time to study them, but not as much as I'd like.",
	},
	["cls.hunter.muse.w32.brag.017"] = {
		"listens to nobody in particular with one eyebrow raised, the face of a person being told about a very large bear.",
		"opens {g:his|her} mouth to correct somebody who isn't there, thinks of the length of the argument, and shuts it.",
	},
	["cls.hunter.muse.w32.creed.001"] = {
		"Never the one in front. The rest have followed her to water since they could walk, and none of them bothered to learn the way.",
		"Take the lead animal and you've taken more than one. The ford, the salt, the good grass: all that was in her head.",
	},
	["cls.hunter.muse.w32.creed.002"] = {
		"I pick the number before setting out, while I'm still sensible. Halfway through, with the aim running sweetly, is no time to ask me.",
		"Two, I say, and at two I stop. Number three always turns up then, side on, chewing.",
		"Stopping is easy on a bad day. The test is to stop when everything's going right.",
	},
	["cls.hunter.muse.w32.creed.003"] = {
		"My mercy is broad and generous, and it ends at ticks.",
		"Fawns, nests, spiders: I spare the lot. Mosquitoes know what they did.",
	},
	["cls.hunter.muse.w32.creed.004"] = {
		"I could call a mother in with the cry of a lost calf. It always works. That sound stays behind my teeth.",
		"There are calls that say food, and calls that say rival. The one that says help, I don't make.",
	},
	["cls.hunter.muse.w32.creed.005"] = {
		"Out in the open, anything goes. Once it's down its hole, it's indoors, and I don't barge into houses.",
		"Smoke down a burrow: quick, cheap, certain. I know some burglars who'd be proud of it.",
	},
	["cls.hunter.muse.w32.creed.006"] = {
		"Some days I lower the weapon and tell myself the thing was too thin. It is almost never too thin.",
		"My excuses for not shooting: bad angle, poor hide, a cramp. The real one I don't even tell myself.",
		"Sparing it takes a moment. Inventing a decent reason afterward takes me the whole walk.",
	},
	["cls.hunter.muse.w32.creed.007"] = {
		"I've got seven rules. Four I've broken. The other three haven't come up.",
		"Ask me about my principles after supper. Before supper there are fewer of them.",
	},
	["cls.hunter.muse.w32.creed.008"] = {
		"There's a belief among trappers that a hunter who owes money shoots to the left. I settle up before leaving. It's cheaper than finding out.",
		"An unpaid bill pulls the aim aside, trappers claim. It would explain a good deal about certain people.",
	},
	["cls.hunter.muse.w32.creed.009"] = {
		"looks about for a bit of wood to touch, finds none to {g:his|her} liking, and raps a knuckle on {g:his|her} own head.",
		"mutters something hopeful, then knocks twice on wood in case anything was listening.",
	},
	["cls.hunter.muse.w32.creed.010"] = {
		"says a number under {g:his|her} breath, shakes {g:his|her} head, and says a smaller one.",
		"counts something off on {g:his|her} fingers, stops well short of running out of them, and closes the hand.",
	},
	["cls.hunter.muse.w32.creed.011"] = {
		"I won't shoot a sleeping animal. Why? It would be the kindest shot of all. I've turned it over many times and I still won't.",
		"Asleep doesn't count. Don't ask me for the reasoning; there isn't any, only a hand that stays down.",
	},
	["cls.hunter.muse.w32.creed.012"] = {
		"Skinners say whoever kills a white stag buries a friend within the year. Also, the hide shows every stain. I leave them be on both counts.",
		"A white doe is bad luck, if you believe the skinners. I don't, much. She still gets the right of way.",
	},
	["cls.hunter.muse.w32.creed.013"] = {
		"The worst shots I ever consider are the ones I'd only take because somebody's watching.",
		"If I wouldn't try it with nobody there to cheer, it's pride doing the aiming, and pride has poor eyesight.",
	},
	["cls.hunter.muse.w32.creed.014"] = {
		"Everyone admires the long shot. Nobody admires the fellow who crawled closer and didn't need it.",
		"If I can halve the distance, I owe it that much. My elbows can take the crawling.",
	},
	["cls.hunter.muse.w32.creed.015"] = {
		"Some hunters like to give the quarry a sporting chance. I doubt the quarry has noticed the sport.",
		"Fair? There's nothing fair in it. I can be quick, though, and quick is worth more to a deer than fair.",
	},
	["cls.hunter.muse.w32.creed.016"] = {
		"One wolf takes a lamb, and the farmer wants twelve wolves. I always ask which of the twelve was hungry.",
		"They want the whole pack punished for one missing sheep. Try that rule in a tavern when a spoon goes missing.",
	},
	["cls.hunter.muse.w32.creed.017"] = {
		"Never wish a hunter good luck. It's bad luck. Wish me sore feet and an empty pot, and I'll thank you for it.",
		"Good luck, they call after me, and every superstitious bone I've got groans. Say something rude instead.",
	},
	["cls.hunter.muse.w32.creed.018"] = {
		"A wolf will run hard, then stop dead and trot home as if the whole thing had bored it. No sulking. I'd pay to learn that.",
		"Lynxes miss more often than they eat, and not one of them lies about it.",
	},
	["cls.hunter.muse.w32.creed.019"] = {
		"Half a deer tucked under a heap of leaves means somebody is coming back for it. I've been hungry beside one of those, and left it.",
		"Whatever a big cat has buried is a larder with an owner. I walk around it, politely and rather fast.",
	},
	["cls.hunter.muse.w32.creed.020"] = {
		"It made me jump: most times that's the whole of the crime. I've seen snakes die for less.",
		"Being startled isn't a reason. Step around the snake, let the heart settle, and never mention the squeal.",
	},
	["cls.hunter.muse.w32.creed.021"] = {
		"When I'm paid to find somebody, I ask first who's waiting for them. Some people are lost on purpose.",
		"Following a person is easy. Deciding whether to say I've found them takes me longer.",
	},
	["cls.hunter.muse.w32.creed.022"] = {
		"Food, hides, coin, safety, somebody asked. Five good reasons to hunt. I'm a little suspicious of how fast I can list them.",
		"Nobody ever asks a baker why. I'd like to see one put on the spot, flour to the elbows.",
	},
	["cls.hunter.muse.w32.creed.023"] = {
		"For practice there are stumps. A stump doesn't have anywhere to be.",
		"Want to try out your aim? Pick a fence post. And wait until the crow has left it.",
	},
	["cls.hunter.muse.w32.creed.024"] = {
		"It didn't dodge to insult me. I have to repeat that now and then, usually through my teeth.",
		"When I miss, the hare is suddenly sly, spiteful and badly brought up. When I hit, it was only a hare.",
	},
	["cls.hunter.muse.w32.creed.025"] = {
		"holds both hands apart to show the size of something, studies the gap, and brings them closer together.",
		"opens {g:his|her} mouth with a boast all over {g:his|her} face, then shuts it and scratches {g:his|her} chin instead.",
		"begins to count off great deeds on one hand, gets to the second, and puts the hand in a pocket.",
	},
	["cls.hunter.muse.w32.creed.026"] = {
		"follows a passing fly along one pointed finger, has it cold, and lowers the finger like a judge granting pardon.",
		"shuts one eye, takes careful aim at something that hasn't earned it, and lets it off with a warning.",
	},
	["cls.hunter.muse.w32.creed.027"] = {
		"hums two notes, stops short, and looks guilty, as if there were some rule against the third.",
		"starts to say a name, thinks better of saying it aloud, and points with {g:his|her} chin instead.",
	},
	["cls.hunter.muse.w32.creed.028"] = {
		"walks the long way around {g:his|her} own pack rather than step over it, as certain superstitious hunters will.",
		"is about to step over the gear on the ground, checks {g:himself|herself}, and goes around.",
	},
	["cls.hunter.muse.w32.creed.029"] = {
		"marks a short line with the toe of one boot, considers it, and stays on {g:his|her} own side.",
		"stops for no visible reason, as though at a fence only {g:he|she} can see, and turns a different way.",
	},
	["cls.hunter.muse.w32.creed.030"] = {
		"shuffles {g:his|her} feet to make certain the left one goes first, and hopes nobody saw.",
		"corrects {g:his|her} step in the middle of nothing, left foot first, with great seriousness.",
	},
	["cls.hunter.muse.w32.creed.031"] = {
		"throws a pinch of salt over one shoulder, then checks whom it might have hit.",
		"spills a few grains of salt, stares at them, and throws three more after them to be on the safe side.",
	},
	["cls.hunter.muse.w32.creed.032"] = {
		"nods slowly, like someone conceding a point to an opponent with more legs.",
		"moves {g:his|her} lips through both halves of an argument and, by the look of it, loses.",
		"wrinkles {g:his|her} nose at some private verdict, then shrugs as though it had been upheld.",
	},
	["cls.hunter.muse.w32.creed.033"] = {
		"hunts down the last crumb at the bottom of a pocket and eats it with due ceremony.",
		"finds a stub of dried meat in a fold of the gear, blows off the lint, and will clearly not hear of throwing it away.",
	},
	["cls.hunter.muse.w32.creed.034"] = {
		"sets the weapon a little farther off than habit would like, and looks at it from there.",
		"lets go of the weapon, flexes the empty hand, and seems curious to find out what else it might do.",
	},
	["cls.hunter.muse.w32.creed.035"] = {
		"touches the weapon, then the knife, then {g:his|her} own brow, in an order that plainly matters.",
		"goes through a small set of gestures, misses one out, and starts over from the beginning.",
	},
	["cls.hunter.muse.w32.creed.036"] = {
		"tracks a drifting bit of fluff with {g:his|her} whole head, like a cat at a window, and then calls {g:himself|herself} to order.",
		"goes very still over something that moved, sees that it was nothing to eat, and lets {g:his|her} shoulders down.",
	},
	["cls.hunter.muse.w32.creed.037"] = {
		"More often than I admit, I follow something for half a day, have a good look at it, and go away.",
		"You can hunt a thing and only want to know how it lives. It just doesn't put much in the pot.",
		"The finish was never the part that interested me most. I like finding out. I like being right about the next bend.",
	},
	["cls.hunter.muse.w32.creed.038"] = {
		"A trap can't tell a fox from a farmer's dog. Whoever set it has to do the telling.",
		"Leave no trap behind you that you wouldn't care to step in yourself. And go back for them, even in a hurry.",
	},
	["cls.hunter.muse.w32.creed.039"] = {
		"Half of what comes at me only wants me gone. A good fright, and both parties keep their skins.",
		"A scare costs less than a burial. I offer it first, when there's time.",
	},
	["cls.hunter.muse.w32.creed.040"] = {
		"It takes fewer good hunters than you'd think to empty a valley. Three, with a cart and a buyer, will do.",
		"Nobody ever shot the last one knowing it. They all thought there were more behind the hill.",
	},
	["cls.hunter.muse.w32.creed.041"] = {
		"Even the ones that eat travelers get it quick and clean. That isn't for their sake. I have to carry the hand that does it.",
		"The more a thing deserves it, the more carefully I aim. Anger would like me to take my time about it.",
	},
	["cls.hunter.muse.w32.creed.042"] = {
		"That old lame one at the back of the herd: is it mercy to choose it, or only laziness with good manners?",
		"Wolves take the slowest and nobody calls them kind. I do it and expect to be thanked.",
	},
	["cls.hunter.muse.w32.creed.043"] = {
		"People tell me predators never kill for sport. Those people have never met a cat with a mouse.",
		"Don't hang all your morals on the big cats. They'll spend an hour on one vole, and they enjoy it.",
	},
	["cls.hunter.muse.w32.creed.044"] = {
		"When two hunters of different kinds meet on one path, both do the same sum. I've been very glad of good arithmetic.",
		"A big cat and I can pass each other at thirty paces, each pretending there's something interesting on the other side.",
	},
	["cls.hunter.muse.w32.creed.045"] = {
		"Superstitious? No. Left boot first, that's all. The right one knows why.",
		"I don't believe in omens. I only go home when I see three of them.",
	},
	["cls.hunter.muse.w32.creed.046"] = {
		"Some hunters carry one shot they swear they'll never use, for luck. Dead weight, I say, and check that mine's still there.",
		"The lucky one stays at the bottom. It has never done a thing for me, and I'm not about to ask it why.",
	},
	["cls.hunter.muse.w32.creed.047"] = {
		"Trapper's law: the first wound owns the hide, the last one gets a supper out of it. Quarrels are for people who shot at the same time.",
		"If somebody's already following it, it isn't mine, however slow they are. I've bitten my tongue behind some very slow people.",
	},
	["cls.hunter.muse.w32.creed.048"] = {
		"Have the doubts before, or have them after. In the middle they only turn a quick end into a slow one.",
		"If I'm going to change my mind, let it be while the weapon's still down.",
	},
	["cls.hunter.muse.w32.creed.049"] = {
		"I'm good at it. Lately that strikes me as a thin reason for something to die.",
		"Would I still go out if I were bad at it? Nobody loves the trade that much. Perhaps the hungry.",
	},
	["cls.hunter.muse.w32.creed.050"] = {
		"I put out food, hide, and wait for someone to trust it. In any tavern that would get me thrown out.",
		"Bait is a lie that smells good. I'm scrupulous about everything else, I tell myself, rubbing on the fish oil.",
	},
	["cls.hunter.muse.w32.creed.051"] = {
		"Rules cost nothing while the pot's full. I'd like to know which of mine would last a week of boiled bark.",
		"I don't judge a starving trapper. I hope I'm never in a position to find out why.",
	},
	["cls.hunter.muse.w32.creed.052"] = {
		"reaches for the weapon at some small noise, stops halfway, and turns the gesture into a stretch.",
		"lets a half-raised hand sink back down, finger by finger, as if each of them had needed persuading.",
	},
	["cls.hunter.muse.w32.creed.053"] = {
		"Nothing is yours until it's in the sack, say the mushroom pickers, and hunters stole the saying. I won't even discuss supper out loud.",
		"Name the dish before the hunt and you'll dine on porridge. I don't believe that. I've merely noticed a lot of porridge.",
	},
	["cls.hunter.muse.w32.debt.001"] = {
		"The notice asks for eight tails. What becomes of the other end of eight animals, it doesn't say.",
		"Somebody wants ten paws. Ten. I'd like a word with whoever did that sum.",
	},
	["cls.hunter.muse.w32.debt.002"] = {
		"When it falls, I count to sixty before walking up. Nobody should have to spend the last of their time on a stranger's boots.",
		"I stay back a while and let it have the grass and the quiet to itself. Whatever hurry there is belongs to me.",
	},
	["cls.hunter.muse.w32.debt.003"] = {
		"I say thanks for the venison at supper. The turnips want to know why they're never mentioned.",
		"If you say a word over the meat, say one over the onion. It's the only thing on the plate that fought back.",
	},
	["cls.hunter.muse.w32.debt.004"] = {
		"Hunters will lower their voices over a stag and then club a trout in the middle of a joke. Nobody has explained the difference to me.",
		"Is a life smaller because it's wet? The fish and I have left the matter open.",
	},
	["cls.hunter.muse.w32.debt.005"] = {
		"waits with one foot in the air until a beetle has decided where it's going.",
		"moves a boot half a hand to the side so that something very small can go by.",
	},
	["cls.hunter.muse.w32.debt.006"] = {
		"shuts a fly in {g:his|her} fist, holds a short trial, and opens the hand.",
		"snatches a fly out of the air, studies the closed fist, and gives the prisoner back.",
	},
	["cls.hunter.muse.w32.debt.007"] = {
		"hunches a little and holds there, as though trying on what it is to be hunted, then straightens up.",
		"touches the back of {g:his|her} neck, just where something bigger would take hold.",
	},
	["cls.hunter.muse.w32.debt.008"] = {
		"smooths the hide on a strap with the grain, never against it, as if it might still mind.",
		"rests a palm on a piece of old hide among the gear, just long enough to be called a greeting.",
	},
	["cls.hunter.muse.w32.debt.009"] = {
		"Most never know. Now and then one lifts its head and looks straight at me first. Those I could draw from memory, every one.",
		"If it looks at me, I look back. It's the least comfortable rule I have, so I suppose it's a good one.",
	},
	["cls.hunter.muse.w32.debt.010"] = {
		"Some trappers drop the first bite on the ground before they eat. I asked one who it was for. Whoever's short, he said.",
		"First mouthful to the ground: an old trappers' custom. The ants are firm believers.",
	},
	["cls.hunter.muse.w32.debt.011"] = {
		"If I were hunting me, I'd wait by the food. I wouldn't even have to wait long.",
		"Same seat, same side of the bed, same boot first. A patient enemy could set their supper by me.",
		"What gives me away? I've tried to think like whatever might be after me, and the list came out embarrassingly long.",
	},
	["cls.hunter.muse.w32.debt.012"] = {
		"Every creature has its bait. Mine's a warm loaf. Please don't spread that around.",
		"Put a hot pie on a stump and you'd have me by the ankle in no time.",
	},
	["cls.hunter.muse.w32.debt.013"] = {
		"Say it all came due at once, every hide and every supper. In what coin does one pay a boar?",
		"I say I owe them, and it sounds handsome. Nobody has ever seen me pay.",
	},
	["cls.hunter.muse.w32.debt.014"] = {
		"The shabbiest thing in the trade? Sparing ammunition on the second shot.",
		"If it needs a second one, it gets it at once. Do your sulking about the first one later.",
	},
	["cls.hunter.muse.w32.debt.015"] = {
		"A hurt one gets followed until it's done. Through the bog, past supper, into the next valley if that's where it goes.",
		"No starting on a second animal while the first is still out there limping. It's a short rule. The walks it costs are long.",
	},
	["cls.hunter.muse.w32.debt.016"] = {
		"I don't joke while my hands are red. Wash first, then be funny.",
		"You can hear laughter over a carcass from a long way off. I've turned around and taken a different path on account of it.",
	},
	["cls.hunter.muse.w32.debt.017"] = {
		"Took. Dropped. Brought down. A hunter has a dozen words for it and walks around the plain one every time.",
		"It fell, I say, as if it had tripped on something.",
	},
	["cls.hunter.muse.w32.debt.018"] = {
		"I tell it at its true size. It's the last thing I can do for the animal, and it ruins the story.",
		"A boar grows two hands every time it's told. Leave it enough room to have been just a boar.",
	},
	["cls.hunter.muse.w32.debt.019"] = {
		"The rest of the herd scatters, stops, looks back, and in a little while they're grazing. I'm the one still standing there.",
		"How long does a herd mourn? I've counted. It's shorter than lacing a boot, and I can't decide if that's wisdom.",
	},
	["cls.hunter.muse.w32.debt.020"] = {
		"Some hides fetch less than the ale I'll drink after selling them. I've noticed that. I still drink the ale.",
		"A whole life, scraped, stretched and dried: four coppers, and the buyer sighs as if he's doing me a kindness.",
	},
	["cls.hunter.muse.w32.debt.021"] = {
		"People who buy their chops owe as much as I do. They just pay someone else to remember it.",
		"Nobody at the butcher's counter looks sorry. I don't hold it against them. I only wish they'd look hungry.",
	},
	["cls.hunter.muse.w32.debt.022"] = {
		"I leave the ravens their cut. It isn't kindness; they were here first, and they know where I sleep.",
		"Call the ravens' share a toll. I've never seen anybody argue with a toll that flies.",
	},
	["cls.hunter.muse.w32.debt.023"] = {
		"Some fishers give the bones back to the river, so the river knows how to make another. I can't say it works. There are always fish.",
		"Bones in running water, skull upstream: a fishers' custom. Nobody could tell me the reason, and nobody skipped it.",
	},
	["cls.hunter.muse.w32.debt.024"] = {
		"I keep hearing that the quarry offers itself to a worthy hunter. I've yet to meet one that looked like offering.",
		"If animals gave themselves up gladly, they'd run in the other direction. Somebody made that up to sleep better.",
	},
	["cls.hunter.muse.w32.debt.025"] = {
		"Among old skinners there's a belief that what you killed walks behind you for three days. It must get a bit crowded back there.",
		"For three days it follows you, the skinners swear, to see what you do with it. I've caught myself tidying up.",
	},
	["cls.hunter.muse.w32.debt.026"] = {
		"A trapper's tale has them all waiting at the end, every creature you took, with one question each. I'd want to know the question now.",
		"Suppose they do get to ask me something, at the end. What did you need it for? I'd have an answer for most. Most.",
	},
	["cls.hunter.muse.w32.debt.027"] = {
		"glances over {g:his|her} shoulder, not alarmed, just the way people do when they walk past a shop where they owe money.",
		"looks behind {g:him|her} with the air of somebody expecting a bill.",
	},
	["cls.hunter.muse.w32.debt.028"] = {
		"turns out a pocket and leaves the crumbs where something small is bound to find them.",
		"breaks a corner off a dry biscuit, sets it down out of the way of boots, and says nothing about it.",
	},
	["cls.hunter.muse.w32.debt.029"] = {
		"dips {g:his|her} head to nobody in sight, briefly, as one does to a creditor who has been patient.",
		"murmurs a few words of the sort said over a plate or over a grave, too low to tell which.",
	},
	["cls.hunter.muse.w32.debt.030"] = {
		"holds out both palms, level, like the pans of a scale, and frowns when one of them seems to sink.",
		"looks from one hand to the other as though they'd given different accounts of the same event.",
	},
	["cls.hunter.muse.w32.debt.031"] = {
		"runs a knotted cord through {g:his|her} fingers, slower at some knots than at others.",
		"takes out a bit of cord, ties one knot in it, weighs the thing in {g:his|her} palm, and puts it away.",
		"finds an old knot in a thong and picks at it, then seems to remember what it's for and pulls it tight.",
	},
	["cls.hunter.muse.w32.debt.032"] = {
		"scrubs at a thumbnail that is already clean.",
		"wipes {g:his|her} palms down {g:his|her} sides, looks at them, and wipes them once more, though there's nothing there.",
	},
	["cls.hunter.muse.w32.debt.033"] = {
		"starts for the usual side, thinks better of it, and takes the other, like something that has noticed its own trail.",
		"changes places for no reason a bystander could name, apparently just to be where {g:he|she} wouldn't be expected.",
	},
	["cls.hunter.muse.w32.debt.034"] = {
		"raises a hand to swat something on {g:his|her} wrist, hesitates over the justice of it, and swats.",
		"blows something tiny off the back of {g:his|her} hand, with a look that says there won't be a second warning.",
	},
	["cls.hunter.muse.w32.debt.035"] = {
		"Why hunt? Because I like to know what supper cost, and who paid.",
		"Somebody does the killing for every stew in the world. With mine, at least, I know who to ask.",
	},
	["cls.hunter.muse.w32.debt.036"] = {
		"If something ever runs me down, it'll have to come through brambles. I know where I'd least like to follow.",
		"From hares I've learned to turn when it's stupid to turn. I'm saving that for when I'm the hare.",
	},
	["cls.hunter.muse.w32.debt.037"] = {
		"The sting works slowly. Whatever I start with it, I'm bound to finish with something quicker.",
		"Venom does its work while I stand about. I've never liked how well that suits me.",
	},
	["cls.hunter.muse.w32.debt.038"] = {
		"After this many years I expected the walk up to it to get shorter. It's the same length it always was.",
		"Years of this, and I still go quiet afterward. The day I don't, I should find other work.",
		"They ask how many, after so many years. I stopped counting on purpose, and I know roughly when.",
	},
	["cls.hunter.muse.w32.debt.039"] = {
		"What do you owe a thing that's already dead and walking anyway? A shorter second ending than the first, I suppose.",
		"No hide, no meat, no use to anyone, and still I'd sooner lay bones down than scatter them.",
	},
	["cls.hunter.muse.w32.debt.040"] = {
		"I caught myself thanking a machine once it stopped moving. It had gone quicker than most, and left me some very good screws.",
		"Nobody owes a machine anything. Still, I take my hood off. It's the habit.",
	},
	["cls.hunter.muse.w32.debt.041"] = {
		"I let the young ones grow up. Very noble, until you notice who means to eat next year.",
		"My kindness has a belly. I try not to look straight at it.",
		"Call it mercy, call it keeping the larder stocked. The fawn doesn't mind which.",
	},
	["cls.hunter.muse.w32.debt.042"] = {
		"Lift it, don't drag it. Yes, it's heavier. It's supposed to be.",
		"Nobody drags a guest through the mud by one leg. A deer is owed the same.",
	},
	["cls.hunter.muse.w32.debt.043"] = {
		"Sometimes the wrong one falls. No rule says what comes next. You do the same work, with clumsier hands.",
		"A mistake gets skinned, salted and carried like the rest. It only weighs differently.",
	},
	["cls.hunter.muse.w32.debt.044"] = {
		"If a deer walks through your dream without running, trappers say, you're forgiven. Mine graze at the far end and won't look up.",
		"In dreams I never have the weapon with me. They come right up, then, the lot of them, and ask nothing.",
	},
	["cls.hunter.muse.w32.debt.045"] = {
		"pinches {g:his|her} own forearm, thoughtfully, as if judging what sort of meal it would make.",
		"prods {g:himself|herself} in the ribs the way a cook would, and looks mildly offended by the result.",
	},
	["cls.hunter.muse.w32.debt.046"] = {
		"Somebody else makes a cleaner end of it than I would have, and I feel robbed. The deer, I imagine, sees it otherwise.",
		"Envy over a good shot is an ugly little animal. I feed it nothing and it lives on regardless.",
	},
	["cls.hunter.muse.w32.ear.001"] = {
		"Sound comes in layers, like an onion. Peel off the near noise, then the middle one, and underneath there's a thin far one that was going on the whole time.",
		"First I hear what's beside me. Then what's behind that. The third layer takes a while, and it's usually the one I wanted.",
	},
	["cls.hunter.muse.w32.ear.002"] = {
		"In a truly quiet place the loudest thing is me: pulse, spit, the creak of a collar. I'd never noticed what a racket I am.",
		"Get far enough from any noise and my own blood starts drumming in my ears. Dreadful neighbor. Never takes a rest, luckily.",
	},
	["cls.hunter.muse.w32.ear.003"] = {
		"Don't whisper. Whispers carry. Mumble, like a decent person.",
		"If you must talk, talk low and flat. All that hissing can be heard from one end of a field to the other.",
	},
	["cls.hunter.muse.w32.ear.004"] = {
		"An echo is a liar with good manners: it repeats every word and gives you the wrong address.",
		"Between two walls a sound arrives twice, and the second time from the wrong side. I trust the first and turn my back on the other.",
		"Stone throws noise around like a juggler. By the time it reaches me, I know what it was and have no idea where.",
	},
	["cls.hunter.muse.w32.ear.005"] = {
		"cups a hand behind one ear, then behind the other, and appears to compare the two accounts.",
		"parts {g:his|her} lips a little, as people do who want to hear better, and stays that way for several slow breaths.",
	},
	["cls.hunter.muse.w32.ear.006"] = {
		"A smell can hand me back a whole afternoon and forget to say which one, or who was there.",
		"Sometimes a whiff of something, smoke, wet wool, crushed mint, and I'm elsewhere for a moment. The nose keeps its memories without labels.",
	},
	["cls.hunter.muse.w32.ear.007"] = {
		"The nose stops reporting whatever it smells all the time. So I've no idea what I smell like. I could ask, but people are polite, or they aren't.",
		"Strange thing: the one scent I can never pick up is mine. Everything with a snout knows it by heart, and I have to take their word.",
	},
	["cls.hunter.muse.w32.ear.008"] = {
		"lifts a sleeve to {g:his|her} nose, considers the matter with great seriousness, and lowers it without sharing the verdict.",
		"sniffs at {g:his|her} own collar, pauses, sniffs once more, and pulls a face that could mean anything.",
	},
	["cls.hunter.muse.w32.ear.009"] = {
		"The corner of the eye is quick but stupid. It shouts that something moved and can't tell me whether it was a stag or a curtain.",
		"At the edge of my sight there are no colors and no names, only stirrings. Then I look straight at them, and half the time they've become a rag on a nail.",
	},
	["cls.hunter.muse.w32.ear.010"] = {
		"Faint things vanish if I stare at them. I look a little to the left, as if I didn't care, and back they come.",
		"In poor light, never look straight at what you want to see. Aim the eye just beside it and let it come in by the side door.",
	},
	["cls.hunter.muse.w32.ear.011"] = {
		"My eyes find faces everywhere: in a knot of wood, in a stain, in a pile of rocks. Some of them look disappointed in me.",
		"Two dark spots and a crack, and I'd swear something was looking back. I've been stared down by a turnip before now.",
		"Once a face has turned up in the grain of a plank, it never goes back to being a plank.",
	},
	["cls.hunter.muse.w32.ear.012"] = {
		"lets {g:his|her} gaze go wide and soft, resting on nothing in particular and missing very little.",
		"stops looking at things one by one and, for a while, seems simply to keep both eyes open.",
	},
	["cls.hunter.muse.w32.ear.013"] = {
		"Over water everything looks nearer than it is. Uphill, farther. Through a gap between two things, anybody's guess. I correct the eye before I believe it.",
		"Things seen across a flat empty stretch seem close enough to touch. They aren't. I add a third and I'm usually still short.",
		"Bright things crowd forward, dull ones hang back, and they may be standing side by side. The eye guesses distance by how much it likes the view.",
	},
	["cls.hunter.muse.w32.ear.014"] = {
		"holds up a thumb at arm's length, shuts one eye, then the other, and watches the thumb hop from side to side.",
		"squints past an upright finger at something far off, moves {g:his|her} lips as if doing a sum, and looks unconvinced by the answer.",
	},
	["cls.hunter.muse.w32.ear.015"] = {
		"It was this big. I was frightened at the time, so take off a third.",
		"Never trust a size somebody saw while running. Mine included. Mine especially.",
	},
	["cls.hunter.muse.w32.ear.016"] = {
		"Fear sharpens the ears and ruins the judgment. I hear everything, and all of it is coming for me.",
		"One false alarm makes the next one easier. After the third, a falling crumb has me on my feet.",
		"After a good scare, every cloak on a peg is somebody.",
	},
	["cls.hunter.muse.w32.ear.017"] = {
		"If I don't answer, it's because I'm listening. Just not to you.",
		"I hear every word people say. I also hear hinges, spoons and bad teeth, and it takes me a moment to sort them out.",
	},
	["cls.hunter.muse.w32.ear.018"] = {
		"Steps have handwriting. This one drags a heel, that one is carrying something heavy on the left, and the quick soft ones always owe money.",
		"Give me a wooden floor and a thin wall, and I'll tell you who's tired, who's in a hurry, and who is pretending to be neither.",
		"Everybody who carries keys believes it's a secret.",
	},
	["cls.hunter.muse.w32.ear.019"] = {
		"You don't notice a steady sound until it quits. Then the quiet has a hole in it, exactly the shape of whatever was there.",
		"Anyone can sleep beside a mill wheel, and everyone wakes the moment it stops. The ear keeps count of things without mentioning it.",
	},
	["cls.hunter.muse.w32.ear.020"] = {
		"Attention is like a hand. Open, it feels a little of everything. Closed, it holds one thing hard. I've never managed both.",
		"The more tightly I watch one spot, the more the rest of the world could be dancing behind me.",
		"There's only so much noticing in a person. Spend it all on the ears and you walk into a doorpost.",
	},
	["cls.hunter.muse.w32.ear.021"] = {
		"I was paying attention. Then I was admiring how well I was paying attention. That's where I lost it.",
		"How long was I gone just then? My eyes were open and nobody was behind them. Anything could have strolled past with a band.",
	},
	["cls.hunter.muse.w32.ear.022"] = {
		"Any sound with enough gaps in it will say my name sooner or later: water in a pipe, a bad wheel, a crowd. I no longer answer.",
		"I could have sworn somebody called me. Nobody did. The ear gets lonely before the rest of me does.",
	},
	["cls.hunter.muse.w32.ear.023"] = {
		"Hush. No, it's nothing. I like to check.",
		"Did you hear that? Good. Neither did I, and I wanted to be sure.",
	},
	["cls.hunter.muse.w32.ear.024"] = {
		"lays a palm flat against the nearest solid thing and keeps it there, as if feeling for a tremor.",
		"rests {g:his|her} fingertips on a hard surface, light as a fly, and waits for it to say something.",
	},
	["cls.hunter.muse.w32.ear.025"] = {
		"clicks {g:his|her} tongue once and listens to how the sound comes back.",
		"hums a single low note, stops short, and attends to what the place does with it.",
		"snaps {g:his|her} fingers softly by one ear, then by the other, and seems satisfied that both are at work.",
	},
	["cls.hunter.muse.w32.ear.026"] = {
		"Air has a taste if you let it sit on the tongue: iron, dust, something green. I do this with my mouth shut afterward, so nobody asks.",
		"Breathe in through the mouth as well as the nose. Half of what people call smelling happens on the tongue, and the tongue gets no credit.",
	},
	["cls.hunter.muse.w32.ear.027"] = {
		"The times I've been most wrong, I was looking straight at the thing, with a lamp beside it.",
		"When eyes and ears disagree, I ask the nose. When all three agree at once, I start to worry.",
	},
	["cls.hunter.muse.w32.ear.028"] = {
		"Water in one ear after a wash, and I'm half a hunter. The left side of the world has gone under a blanket.",
		"Hop on one leg, tilt the head, thump the temple. All that dignity spent on one drop of water in an ear.",
	},
	["cls.hunter.muse.w32.ear.029"] = {
		"Stare at a stump long enough and it breathes. I give it three looks with a rest between them. If it's still breathing, it's no stump.",
		"A fixed stare tires, and a tired eye makes things creep. Look away, count, look back. What truly moved will have moved.",
	},
	["cls.hunter.muse.w32.ear.030"] = {
		"When I call up the sense for tracking beasts, I simply know: one there, two there. I've never worked out which part of me does the knowing.",
		"No sound, no scent, no sight, and yet there it is, a warm certainty off to one side. I can point to the animal. I can't point to the sense.",
	},
	["cls.hunter.muse.w32.ear.031"] = {
		"The strange part of sending my sight far off is coming back. For a breath or two my own hands look enormous.",
		"After looking from that far away, I return to my own two eyes as if to a small room with low beams. I always duck.",
	},
	["cls.hunter.muse.w32.ear.032"] = {
		"Since you never asked: yes, I can always hear you chewing.",
		"There are quiet eaters and there are people who sit next to me.",
	},
	["cls.hunter.muse.w32.ear.033"] = {
		"Old hunters claim fear has a smell. I've sniffed around plenty of it, my own included, and all I ever got was sweat.",
		"Some swear they can smell a lie. If that were true, markets would be unbearable.",
	},
	["cls.hunter.muse.w32.ear.034"] = {
		"blinks hard a few times, finds the farthest thing in view, and rests {g:his|her} eyes on it as on a cushion.",
		"presses the heels of both hands against {g:his|her} eyelids, waits, and looks at the same spot all over.",
		"pinches the bridge of {g:his|her} nose and lets {g:his|her} eyes stay closed two breaths longer than a blink.",
	},
	["cls.hunter.muse.w32.ear.035"] = {
		"closes both eyes and turns {g:his|her} face by small degrees, stopping at each one, as a key feels for its lock.",
		"listens with {g:his|her} chin down and {g:his|her} eyes shut, frowning faintly whenever something overlaps.",
	},
	["cls.hunter.muse.w32.ear.036"] = {
		"counts something off on {g:his|her} fingers, one for each sound, and pauses a long while before the last.",
		"raises one finger, then a second, listening all the while, and never gets to the third.",
	},
	["cls.hunter.muse.w32.ear.037"] = {
		"stops with one hand halfway to {g:his|her} face, listens, and then finishes scratching as if nothing had interrupted it.",
		"breaks off in the middle of a yawn, all ears, then goes back and collects the other half.",
	},
	["cls.hunter.muse.w32.ear.038"] = {
		"rubs thumb and forefinger together, sniffs them, and rubs them together once more, slower.",
		"touches a fingertip to {g:his|her} tongue, thinks it over, and wipes the finger on {g:his|her} sleeve.",
	},
	["cls.hunter.muse.w32.ear.039"] = {
		"Stand on my left, would you? The right ear's the good one, and I'm saving it.",
		"If I turn my head away while you talk, it's a compliment. I'm giving you the better ear.",
	},
	["cls.hunter.muse.w32.ear.040"] = {
		"If I say I smell old iron, it may be soup. My nose has its off days.",
		"Trust my nose. It's been wrong about fish, cellars and one duchess, and right about the rest.",
	},
	["cls.hunter.muse.w32.ear.041"] = {
		"Point at something far off. Now shut one eye. Did your finger jump? Then that's the eye that's been doing all the work.",
		"Everyone has a master eye and a lazy one. Find out which before you bet money on anything.",
	},
	["cls.hunter.muse.w32.ear.042"] = {
		"Don't turn round. Tell me what's behind you. No? Nobody ever can.",
		"Shut your eyes and tell me how many doors you've passed. See? You've got eyes, you just never ask them anything.",
		"People look all day long. Ask them what they saw, and it's mostly their own feet.",
	},
	["cls.hunter.muse.w32.ear.043"] = {
		"When a lamp burns low, red is the first color to leave. Blue stays to the end, like the guest who helps with the dishes.",
		"In the half dark a red cloth goes black while a pale blue one still glows. Worth remembering before choosing a scarf.",
	},
	["cls.hunter.muse.w32.ear.044"] = {
		"A game for dull hours: find five sounds. Three come at once. The fourth has to be coaxed. The fifth is usually my own nose.",
		"I hunt for one more sound than I think there is. It's always been there, waiting to be introduced.",
		"Name every sound, then drop the names. What's left is one broad murmur with a dent in it, and the dent is worth a look.",
	},
	["cls.hunter.muse.w32.ear.045"] = {
		"After so many years of squinting, small print wants a longer arm and far ridges have never been clearer. My eyes have made their choice.",
		"Years of aiming have folded one side of my face more deeply than the other. Strangers think I'm doubting them. Often I am.",
	},
	["cls.hunter.muse.w32.folk.001"] = {
		"Hide merchants hold a pelt up against a lamp and sigh before they've found the hole. The sigh is part of the price.",
		"A dealer who looks heartbroken over my pelts is about to offer me half. The happier I make him, the sadder he gets.",
		"If hides were as bad as the people buying them claim, nobody in the world would own a pair of boots.",
	},
	["cls.hunter.muse.w32.folk.002"] = {
		"In a haggle, whoever glances at the door first has lost. I look at the ceiling. Ceilings give nothing away.",
		"The buyer says his last price. I admire the ceiling. He finds another last price behind the first one.",
	},
	["cls.hunter.muse.w32.folk.003"] = {
		"Three scales in one market, three weights for the same hide. Either it's been eating or somebody's thumb is heavy.",
		"Watch the thumb, never the scale. I've seen thumbs add a pound to a rabbit.",
	},
	["cls.hunter.muse.w32.folk.004"] = {
		"A fair offer at the first try unsettles me more than a thief does. I check the hide again, wondering what I've missed.",
		"When a trader simply pays what a thing is worth, I walk away looking for the catch. It says little good about markets, or about me.",
	},
	["cls.hunter.muse.w32.folk.005"] = {
		"holds up two fingers to nobody, considers them, and adds a third: a price being rehearsed.",
		"mutters a sum, shakes {g:his|her} head the way a buyer would, and mutters a slightly lower one.",
	},
	["cls.hunter.muse.w32.folk.006"] = {
		"Genuine dragon hide, he swore. I know that dragon. It gives milk.",
		"If it's dyed red and costs a fortune, it's dragon hide. Scratch it, and it's a cow with ambitions.",
		"The stall sold dragon scales by the dozen. I've eaten fish that wore better ones.",
	},
	["cls.hunter.muse.w32.folk.007"] = {
		"The master of the shop haggles. The apprentice, bored and honest, tells you what such a hide sells for. Always talk to the apprentice.",
		"If I want the true price of anything, I wait until the owner goes into the back room and ask whoever is sweeping.",
	},
	["cls.hunter.muse.w32.folk.008"] = {
		"Folk who hire a guide ask three things: how far, how dangerous, and whether there'll be somewhere to sit.",
		"How far is it, they ask the guide. However you answer, they ask it once more at the first bend.",
		"Someone who wants a guide should be asked to carry their own bag across the yard first. It saves everybody a long walk.",
	},
	["cls.hunter.muse.w32.folk.009"] = {
		"Hire me as a guide and there's one rule. The guide goes in front. You'd be surprised how few manage it.",
		"Some people pay for a guide and then take the lead. I follow along. I'm paid either way.",
	},
	["cls.hunter.muse.w32.folk.010"] = {
		"I grew up in the country, says the client, and you know at once who'll be sitting in nettles before the first rest.",
		"Beware the traveler who has read a book about the wilds. He'll want to show you which mushrooms are safe.",
	},
	["cls.hunter.muse.w32.folk.011"] = {
		"Whoever walks behind a guide should set the pace without knowing it. I listen for the first short breath, and stop to fix a boot that needs no fixing.",
		"A good guide gets tired on purpose. It spares the slowest one from having to say it.",
	},
	["cls.hunter.muse.w32.folk.012"] = {
		"traces a route across {g:his|her} palm with one finger, stops halfway, and goes back as if explaining it to someone slow.",
		"points left, then right, then left once more, giving directions to a traveler who isn't there.",
	},
	["cls.hunter.muse.w32.folk.013"] = {
		"Guards stand where they're put and look at the same road until it stops meaning anything. I couldn't do it. I think about that whenever one is curt with me.",
		"A gate guard sees more faces in a week than I'd choose to see in my life, and has to ask each one its business.",
	},
	["cls.hunter.muse.w32.folk.014"] = {
		"Guards always ask what's in the sack. They only ever ask once.",
		"What's in the sack, says the guard. I tell him. Then he wants to see it, and then he wants to not have seen it.",
		"My sack and I get through any gate quickly. It's the smell. Guards have a great respect for it.",
	},
	["cls.hunter.muse.w32.folk.015"] = {
		"straightens up and arranges {g:his|her} face into that of someone with nothing to declare, then lets it drop, unused.",
		"tries on an innocent look, the kind kept for guards and toll collectors, and puts it away for later.",
	},
	["cls.hunter.muse.w32.folk.016"] = {
		"Children ask the good questions. Does a fish know it's wet? I've been turning that one over ever since.",
		"Do wolves have a favorite? Do snakes get bored? Grown people ask me what pelts fetch. I prefer the children.",
		"A child asked whether spiders are proud of their webs. I said I'd look into it, and I meant it.",
	},
	["cls.hunter.muse.w32.folk.017"] = {
		"Children want to know the most dangerous animal there is. A goose, I tell them. They laugh. They've never met the goose.",
		"What's the worst beast of all? A cow with a calf. Nobody ever believes it until they're up a tree.",
	},
	["cls.hunter.muse.w32.folk.018"] = {
		"Nobody stalks like a small child after a cat. Bad plan, too much noise, and no doubt whatsoever about the outcome.",
		"The child tiptoeing behind me in a market thinks I haven't noticed. I slow down a little. It would be rude to lose such a tracker.",
	},
	["cls.hunter.muse.w32.folk.019"] = {
		"Did it hurt, a child will ask, pointing at the pelt. Parents cough. I answer, because it's the one question that deserves it.",
		"Grown people ask how I got it. Children ask if it was sad. I have an answer ready for the first lot only.",
	},
	["cls.hunter.muse.w32.folk.020"] = {
		"Invite a hunter to dinner and somebody will hand over the carving knife. I came to sit down, like everyone else.",
		"At table they give me the roast to carve, as if I'd been introduced to it.",
		"There's a moment in every dinner when all heads turn from the roast to me. I've learned to arrive after the carving.",
	},
	["cls.hunter.muse.w32.folk.021"] = {
		"They ask for a hunting story before the soup, and they ask me to stop before the meat.",
		"Tell them a hunting story, they say, and leave out nothing. I leave out nothing. Then there's more stew for me.",
	},
	["cls.hunter.muse.w32.folk.022"] = {
		"There's always one seat with its back to the door, and hosts always keep it for the guest. I sit there and enjoy nothing.",
		"I've swapped chairs with whole tables of strangers just to face the door. I say it's the draft.",
	},
	["cls.hunter.muse.w32.folk.023"] = {
		"practices a smile for company, checks it with two fingers, and seems to find it one size too large.",
		"bares {g:his|her} teeth in a sociable way, thinks better of it, and settles for a nod.",
	},
	["cls.hunter.muse.w32.folk.024"] = {
		"Four forks beside one plate. I could name every bone in the bird, but nobody at table asks about the bird.",
		"Fine tables have rules about which spoon goes first. I watch the hostess and stay half a breath behind her. Stalking has its uses.",
	},
	["cls.hunter.muse.w32.folk.025"] = {
		"The menu says rabbit. I've looked at the bones. I'd keep an eye on the cat, if there still is one.",
		"Innkeepers stop saying rabbit when I ask to see the paws.",
	},
	["cls.hunter.muse.w32.folk.026"] = {
		"Someone with a fox around her neck once told me hunting was cruel. The fox had no comment.",
		"The ones who call it a brutal trade usually say so through a mouthful of pie. I nod. Then I ask what kind of pie.",
	},
	["cls.hunter.muse.w32.folk.027"] = {
		"Cooks are the one sort of people who pick up a dead hare properly: a hand under it, as if it still mattered. I get along with cooks.",
		"A good cook turns the meat over once, presses it with a thumb, and knows what it ate. I've known trackers who read less.",
	},
	["cls.hunter.muse.w32.folk.028"] = {
		"moves {g:his|her} lips through both halves of a polite conversation, and loses the thread somewhere in the second half.",
		"murmurs a greeting, then the reply to it, then shrugs, as if that covered the whole visit.",
	},
	["cls.hunter.muse.w32.folk.029"] = {
		"Just over there, says the farmer, and waves an arm. Just over there is half a day and a river.",
		"Directions from villagers: turn where the mill used to be, go on to where the dog used to lie. You need to have lived there to find them.",
		"Ask three locals the way and you get four roads, one of them flooded. Still, they come out to the gate to tell you, and I like that.",
	},
	["cls.hunter.muse.w32.folk.030"] = {
		"Every fox that robs a henhouse is the size of a calf, according to the farmer. I've never been shown a small thief.",
		"By the farmer's account it was a wolf, huge, with burning eyes. By the prints it was his neighbor's dog, and it wiped its feet.",
	},
	["cls.hunter.muse.w32.folk.031"] = {
		"First the farmers want every wolf gone. Two springs later they want somebody to do something about the rabbits.",
		"Nobody misses the fox until the mice find the granary. Then they ask, very politely, whether I know of any foxes.",
	},
	["cls.hunter.muse.w32.folk.032"] = {
		"Farmers pay in eggs. Try tracking anything with two dozen eggs in your pack.",
		"Chase off a boar and you're paid in turnips. I've been rich in turnips more than once.",
		"Coin jingles, cheese smells, eggs break. Nobody has yet found a quiet way to thank a hunter.",
	},
	["cls.hunter.muse.w32.folk.033"] = {
		"I know a little about a great deal of country. A farmer knows everything about one field: where it floods, where it sulks, which corner ate his father's plow.",
		"There are people who have walked the same forty furrows all their lives and still find something new to complain about. That's knowledge too. Deeper than mine, maybe.",
	},
	["cls.hunter.muse.w32.folk.034"] = {
		"There are two sorts of poacher, and the cooking pot tells them apart. One takes a hare for the children. The other takes forty for the tails.",
		"If a thin man with a thin rabbit runs at the sight of me, I look the other way until he's done running.",
		"A baron's deer, a widow's pot. I've been asked to find out who did it. I looked very hard in the wrong direction.",
	},
	["cls.hunter.muse.w32.folk.035"] = {
		"It was dead when I found it, says the poacher. It's a sickness that strikes deer wherever he goes.",
		"Every poacher alive is out looking for a lost cow. I've never once met the cow.",
	},
	["cls.hunter.muse.w32.folk.036"] = {
		"Mages make bread out of nothing, and it tastes of where it came from. Even so, I've never turned down a loaf.",
		"A mage can be in the next kingdom before I've laced one boot. Then he asks me how I stay so calm. I walk, I tell him.",
	},
	["cls.hunter.muse.w32.folk.037"] = {
		"Ask a mage to light a small fire. Just once. Stand well back, and say goodbye to the kettle.",
		"A mage in the woods is easy to follow. Look for the hem of the robe. It's on every third bramble.",
	},
	["cls.hunter.muse.w32.folk.038"] = {
		"I asked a warrior to go quietly. He took off his helmet, and dropped it.",
		"A warrior sneaking sounds like a kitchen falling down a flight of stairs, very slowly, out of consideration.",
		"Warriors whisper too. You can hear them do it from the far side of a lake.",
	},
	["cls.hunter.muse.w32.folk.039"] = {
		"I make fun of warriors. Then I remember that their whole plan is to stand where I'd never stand, and stay there.",
		"It takes a certain mind to see something with teeth and walk toward it. I keep my jokes about warriors for when they're sitting down, and I pay for the ale.",
	},
	["cls.hunter.muse.w32.folk.040"] = {
		"Two quiet people in one corridor: a rogue and me. One fright each, then a nod, as between colleagues.",
		"Rogues and I admire each other's feet. I also count my purse afterward, and I believe they take that as a compliment.",
	},
	["cls.hunter.muse.w32.folk.041"] = {
		"Take a priest into the wild and he blesses everything. The spring, the mule, the wasps. The wasps weren't moved.",
		"I like eating with priests. They thank somebody for the venison, and sometimes it's even me.",
	},
	["cls.hunter.muse.w32.folk.042"] = {
		"A healer asks how it happened, and you could lie and say a panther. They've all heard panther. They write down fence.",
		"Priests see people at their worst and still ask after their mothers. I see animals at their best and can't remember a neighbor's name. Something to think about.",
	},
	["cls.hunter.muse.w32.folk.043"] = {
		"Before aiming at any bear, I say good day. If it answers, it's a druid, and nobody has to be embarrassed.",
		"Druids should wear a ribbon. I'm only saying it would spare a few awkward apologies.",
		"I once saw a stag roll its eyes. Ever since, I've been polite to stags.",
	},
	["cls.hunter.muse.w32.folk.044"] = {
		"A druid never says anything about my leathers. He just looks at them a moment too long, as if he'd known the owner.",
		"Talk to a druid about a hunt and he'll agree with every word, sadly. I've never lost an argument so gently.",
	},
	["cls.hunter.muse.w32.folk.045"] = {
		"Dogs cross the street when a warlock goes by. Horses look at the wall. I don't know much about dark arts, but I take advice from horses.",
		"Warlocks are often charming at table. I watch the innkeeper's cat. If the cat leaves, so do I.",
	},
	["cls.hunter.muse.w32.folk.046"] = {
		"Polished armor is a fine thing. They can admire it three valleys off, and then they come and tell you so.",
		"Knights shine their breastplates every day. I suppose it's honest: nobody can say they weren't warned.",
	},
	["cls.hunter.muse.w32.folk.047"] = {
		"Everyone with a calling asks how I can bear mine. The mage couldn't stand the mud, the priest the killing, the warrior the waiting. I ask about theirs and feel much the same.",
		"Show the same footprint to a priest, a thief and a soldier. One wonders who it is, one whether he's rich, one how many more there are. I'd wonder about the left heel.",
	},
	["cls.hunter.muse.w32.folk.048"] = {
		"sets down one foot with enormous care, then the other with a great clank of the tongue: somebody in armor, imitated rather well.",
		"wiggles {g:his|her} fingers in the grand manner of a mage, waits for something to happen, and looks relieved when it doesn't.",
	},
	["cls.hunter.muse.w32.folk.049"] = {
		"Crowds at a narrow door behave like sheep at a gap. Everyone waits, one goes, and then everybody has always been going.",
		"In any crowd someone stops dead in the middle to think. A herd would have trampled him. People say excuse me.",
		"A crowd parts for three things: a cart, a guard, and whoever is carrying something that drips.",
	},
	["cls.hunter.muse.w32.folk.050"] = {
		"I can follow one stranger through a full square by the set of the shoulders. What I can't do is ask that stranger's name.",
		"Tracking people and tracking beasts use the same part of the head. Only with people do I feel I should apologize.",
	},
	["cls.hunter.muse.w32.folk.051"] = {
		"How are you, people say, and keep walking. I used to work out the answer. It was ready about the time they reached the corner.",
		"Ask me about the weather and I'll tell you about the weather. It took me a while to see that nobody had wanted to know.",
		"Small talk has a trail like anything else: the weather, the prices, somebody's knee. After the knee you may leave.",
	},
	["cls.hunter.muse.w32.folk.052"] = {
		"When a hunter tells you there's nothing in that valley, remember the name of the valley.",
		"Ask a hunter for a favorite spot and watch the face close like a purse. I do it too. I say something about the north.",
		"Trappers have a saying: lie to your friend about the marsh, and tell him the truth about the ice.",
	},
	["cls.hunter.muse.w32.folk.053"] = {
		"Four hunters in one tavern, one corner table. It's the only fight I've seen fought entirely by arriving early.",
		"You can tell a hunters' gathering by the chairs. They're all against the wall, and nobody can hear a word.",
	},
	["cls.hunter.muse.w32.folk.054"] = {
		"Put two hunters by a fire and they won't compare kills. They'll compare blunders: the branch, the sneeze, the wrong boot. That's how you know they're friends.",
		"What I like in another hunter is a good mistake, plainly told. Anybody can have a good day.",
	},
	["cls.hunter.muse.w32.folk.055"] = {
		"A noble hunt: forty riders, six horns, a cold lunch in baskets. The stag is the only one who came alone and the only one who'd rather not be seen.",
		"The duke shot it himself, they say. Somebody found it, somebody drove it, somebody held his hat. Then the duke, himself.",
	},
	["cls.hunter.muse.w32.folk.056"] = {
		"A rich man wanted to buy a stuffed bear and the story to go with it. I sold him the bear. Stories are extra.",
		"Some folk want the head for the wall, only without the walk. I charge for the walk.",
		"He asked if I could get him a wolf that looked surprised. They all look surprised, sir.",
	},
	["cls.hunter.muse.w32.folk.057"] = {
		"The best watcher in any village is an old woman at a window with her knitting. She knows who limps, who owes, and who came home by the back lane.",
		"Need to know who passed? Skip the guard. Ask whoever has been shelling peas on the same step since breakfast.",
	},
	["cls.hunter.muse.w32.folk.058"] = {
		"Scout ahead, says the officer. It's a polite way of finding out what eats hunters.",
		"I report three camps and a ravine. Splendid, says the captain, and marches everyone into the ravine.",
	},
	["cls.hunter.muse.w32.folk.059"] = {
		"The clerk who pays bounties wants proof, counted and bagged, and then won't touch the bag. I've offered to count it out on his desk.",
		"Six boars, I tell the clerk. He writes down six, then asks how he can be sure. I open the sack. He's sure.",
	},
	["cls.hunter.muse.w32.folk.060"] = {
		"To most people I'm the hunter. Ask the hunter, pay the hunter. I answer to it. Now and then I say my own name under my breath, to keep it supple.",
		"Somebody in a crowd used my name the other week, my real one, and it took me three steps to turn around.",
	},
	["cls.hunter.muse.w32.folk.061"] = {
		"I can lie so still that wolves walk past. It works on wolves. It has never worked on a guest who wants to tell me about his cousin.",
		"Dropping to the floor as if dead fools most things that want to kill me. At dinner parties it only brings the healer.",
	},
	["cls.hunter.muse.w32.folk.062"] = {
		"After enough years on the road, every town has a child who has become the guard. He asks what's in the sack, and I remember him asking what's a badger.",
		"I've known some innkeepers through three signs and two wives. Not once in all those years have they asked me anything but how many nights.",
	},
	["cls.hunter.muse.w32.folk.063"] = {
		"presses a hand to {g:his|her} chest and heaves the sigh of a merchant being robbed, with real feeling, to nobody.",
		"pinches {g:his|her} own sleeve, squints along it, and clicks {g:his|her} tongue like a buyer who has found a flaw.",
		"takes on the pained look of someone selling at a loss, holds it a moment, and nods as if it might do.",
	},
	["cls.hunter.muse.w32.folk.064"] = {
		"counts names off on {g:his|her} fingers, folds one finger down with a frown, and leaves it folded: someone who still owes.",
		"goes over a list half aloud, two of this for the tailor, one of that for the cook, and loses count at the tailor.",
	},
	["cls.hunter.muse.w32.folk.065"] = {
		"nods slowly, waits, and nods once more, at the exact pace of someone trapped by a very long story.",
		"raises {g:his|her} eyebrows at nothing, says a soft fancy that, and looks vaguely ashamed of how easily it came.",
		"stifles a yawn with the jaw shut and the eyes politely wide, a skill picked up at other people's tables.",
	},
	["cls.hunter.muse.w32.folk.066"] = {
		"steps aside for someone who isn't there, with a small courteous tilt of the head, and walks on through the gap.",
		"tries a handshake on the empty air: too hard, too soft, and then about right for a stranger.",
	},
	["cls.hunter.muse.w32.folk.067"] = {
		"bites a coin, inspects the tooth mark, and looks almost sorry that it's good.",
		"tips a few coins into one palm, sets the clipped ones apart with a thumb, and gives them the look due to bad neighbors.",
		"rubs a coin until the face on it shows, studies the face, and turns it the other way.",
	},
	["cls.hunter.muse.w32.folk.068"] = {
		"crouches to about the height of a child, tries an answer in a low voice, shakes {g:his|her} head, and tries a simpler one.",
		"wiggles two raised fingers like a hare's ears, very briefly, and folds them away as if nothing had happened.",
	},
	["cls.hunter.muse.w32.folk.069"] = {
		"snorts suddenly at a joke that must have been told a long while ago and has only now arrived.",
		"begins a name, gets as far as the first sound, and snaps {g:his|her} fingers softly after the rest of it.",
		"stares hard at nothing, the way people do when a face has come back without its name.",
	},
	["cls.hunter.muse.w32.folk.070"] = {
		"plants both feet, chin up, eyes on the far distance, in the manner of a sentry, and lasts about four breaths.",
		"stamps once, squares {g:his|her} shoulders like a guard at a gate, and slouches out of it with obvious relief.",
	},
	["cls.hunter.muse.w32.folk.071"] = {
		"rehearses an apology about a fence, word by word, and cuts the part where the fence was at fault.",
		"tries sorry in three voices, humble, hearty and brisk, and shakes {g:his|her} head at all three.",
	},
	["cls.hunter.muse.w32.folk.072"] = {
		"smooths a collar, tugs a cuff straight, finds a stain, and turns the cuff under, as if expected at somebody's table.",
		"wipes both hands down {g:his|her} front, inspects them, and hides the worse one, like a guest about to be introduced.",
		"smooths both eyebrows with a damp thumb, to no visible effect, and squares up as if for a hostess.",
	},
	["cls.hunter.muse.w32.folk.073"] = {
		"shapes a few words large and slow without a sound, the way one talks to a smith who has spent too long at the anvil.",
		"points at something, mimes hammering, holds up two fingers: a whole order placed with a blacksmith, and not one shout.",
	},
	["cls.hunter.muse.w32.folk.074"] = {
		"pats {g:his|her} stomach and waves off a second helping that nobody has offered, then seems to regret it.",
		"lifts a palm in polite refusal, lets it waver, and turns it over to accept the imaginary pie.",
	},
	["cls.hunter.muse.w32.forage.001"] = {
		"Ants carry their eggs uphill before anyone else has a worry. When they move house, I move my blanket.",
		"At the far end of a line of ants there's something sweet or something dead. It's worth knowing which.",
	},
	["cls.hunter.muse.w32.forage.002"] = {
		"A laden bee flies home in a straight line. Follow it and you'll find the tree, the honey, and a great many objections.",
		"Honey gatherers say you walk behind the bees on the way there and well ahead of them on the way back.",
	},
	["cls.hunter.muse.w32.forage.003"] = {
		"If a mushroom's pretty, leave it. If it's ugly, leave it too. I don't get along with mushrooms.",
		"I know two mushrooms well, and I'd rather not widen the circle.",
	},
	["cls.hunter.muse.w32.forage.004"] = {
		"Small birds have one shout for danger on the ground and another for danger overhead. When I hear the first, I wonder if it means me.",
		"A thin high call says hawk. A scolding chatter says cat, snake, or somebody in boots.",
	},
	["cls.hunter.muse.w32.forage.005"] = {
		"A jay will follow you for half a mile, telling everyone what you are. The worst of it is, it doesn't exaggerate.",
		"There's no lookout as thorough as a magpie with nothing else to do.",
		"Crows discuss everyone who walks under them. I've decided not to learn the language.",
	},
	["cls.hunter.muse.w32.forage.006"] = {
		"High nests fear foxes and hidden nests fear hawks. A nest out on bare ground fears nothing, or hasn't thought it through.",
		"A wren will nest in a boot, a skull or a helmet, and improve all three.",
	},
	["cls.hunter.muse.w32.forage.007"] = {
		"rolls a dried seed head between two fingers and parts the seed from the chaff with great seriousness.",
		"shakes a few seeds out of a cuff into one palm, counts them, and saves them in a twist of cloth.",
	},
	["cls.hunter.muse.w32.forage.008"] = {
		"holds a small feather by its quill and tilts it until the color changes.",
		"turns a striped feather over, once, twice, and says the name of a bird too low to catch.",
	},
	["cls.hunter.muse.w32.forage.009"] = {
		"A herd has a lookout even when nobody appointed one. It's whoever is chewing slowest.",
		"With a herd, count the heads that are up. When they're all up, the herd has been counting too.",
	},
	["cls.hunter.muse.w32.forage.010"] = {
		"The big mouths take the tall grass, the small ones take what was under it, and the birds take whatever got kicked up. No kitchen runs as well.",
		"Behind every kodo walks a crowd of birds who consider it a very slow plow.",
	},
	["cls.hunter.muse.w32.forage.011"] = {
		"A cobweb across a burrow means nobody's in, or nobody who goes out much.",
		"Loose soil, a gnawed root, a well-used doorstep: burrows tell you plenty about the housekeeping.",
		"The front hole is for show. Look for the small one behind the brambles: somebody in there has been chased before.",
	},
	["cls.hunter.muse.w32.forage.012"] = {
		"Dug by a rabbit, widened by a badger, stolen by a fox. Every hole has a history.",
		"A fox moves into your burrow, fouls the place and waits for you to leave. Innkeepers know the type.",
	},
	["cls.hunter.muse.w32.forage.013"] = {
		"Some weeds only thrive where they get stepped on. Find them growing in a line and you've found a path, whoever denies it.",
		"There's a flat little weed that loves being trampled. Odd taste, but it marks every footpath worth knowing.",
	},
	["cls.hunter.muse.w32.forage.014"] = {
		"When every bush is trimmed to the same height, don't thank a gardener. Something stands there with its neck stretched.",
		"How high a branch was bitten gives you the size of the mouth, and roughly how politely to leave.",
	},
	["cls.hunter.muse.w32.forage.015"] = {
		"chews on a stalk of dried mint, slowly, with the look of someone reading.",
		"takes a dried leaf from a pouch, crumbles one corner of it, breathes it in, and puts the rest away.",
	},
	["cls.hunter.muse.w32.forage.016"] = {
		"Herbalists know what a plant cures. Me, I know who'll be along to eat it.",
		"You see a flower. I see somebody's supper, and behind it somebody else's.",
	},
	["cls.hunter.muse.w32.forage.017"] = {
		"Some autumns the oaks drop so many acorns that the whole wood gets fat: the mice, the jays, the boar, and whoever dines on them.",
		"A poor year for acorns reaches the wolves last. It does reach them.",
	},
	["cls.hunter.muse.w32.forage.018"] = {
		"Telling one dropping from another is a real skill. It's just hard to bring up at supper.",
		"Show me the droppings and I'll tell you who, when, and what was on the menu. People change seats.",
		"No, I can't look at raisins the way you do. Blame the hares.",
	},
	["cls.hunter.muse.w32.forage.019"] = {
		"One vulture circling is asking a question. Ten of them landing is the answer.",
		"Ravens follow wolves, hunters and armies, and I doubt they trouble to tell the three apart.",
	},
	["cls.hunter.muse.w32.forage.020"] = {
		"The first one down a path clears the cobwebs with their face. The second calls it a pleasant walk.",
		"Cobwebs across the path? Good news: nobody's come through. Bad news: you're about to.",
	},
	["cls.hunter.muse.w32.forage.021"] = {
		"Frogs are sentries that work backwards: all's well for as long as they're shouting.",
		"Walk up to a pond and the frogs hush, nearest first. You can hear exactly where you are.",
	},
	["cls.hunter.muse.w32.forage.022"] = {
		"At a river crossing the herd spends an hour deciding who goes first. Crocolisks are very fond of committees.",
		"Nobody in a herd wants to be first into the water, and nobody wants to be last. Everything with teeth has noticed.",
	},
	["cls.hunter.muse.w32.forage.023"] = {
		"For a few weeks each year, every mother in the country is twice her usual size. I give them all the room they want.",
		"The season of the young is the season of wide detours.",
	},
	["cls.hunter.muse.w32.forage.024"] = {
		"In the rut even a clever stag turns stupid for a month. It's hard to watch, and harder not to sympathize.",
		"A stag will hide for most of a year, then climb a rise and shout for company. Love makes terrible cover.",
	},
	["cls.hunter.muse.w32.forage.025"] = {
		"When the salmon run, every quarrel on the river waits. The bears fish a few paces apart and pretend their neighbors are rocks.",
		"The salmon carry the sea up into the mountains, the bears drag it under the trees, and the trees grow fat on it.",
	},
	["cls.hunter.muse.w32.forage.026"] = {
		"hums three low notes of some bird's call, gets the third one wrong, and goes back to the first.",
		"clicks {g:his|her} tongue in a quick dry rattle, like a bird with a complaint, then looks innocent.",
	},
	["cls.hunter.muse.w32.forage.027"] = {
		"steps carefully around something very small that is going about its business.",
		"watches something tiny cross the floor, all the way to its crack, and nods as it goes in.",
	},
	["cls.hunter.muse.w32.forage.028"] = {
		"Nettles sting you, and then they make soup. Few things that sting can say as much.",
		"The leaf for the sting grows right next to the nettle. Somebody had a thought there.",
	},
	["cls.hunter.muse.w32.forage.029"] = {
		"A thorn bush is the safest inn in the country, for anyone small enough to get a room.",
		"Brambles keep out foxes, cows and me. The wrens inside have no complaints.",
	},
	["cls.hunter.muse.w32.forage.030"] = {
		"A dead tree has more lodgers than a live one: beetles, then woodpeckers for the beetles, then owls in the woodpeckers' old rooms.",
		"Nobody in a forest is busier than a fallen trunk.",
		"People clear dead wood to make a forest tidy, and then wonder where the owls went.",
	},
	["cls.hunter.muse.w32.forage.031"] = {
		"A meadow is a way of turning grass into mice, and mice into something with better posture.",
		"Nobody respects the field mouse, and the whole countryside dines on it.",
	},
	["cls.hunter.muse.w32.forage.032"] = {
		"Good fishing and no fishermen? Then I know who lives there, and I know the noise they make.",
		"If a lovely stretch of shore is empty, there's a reason. Usually the reason gurgles.",
	},
	["cls.hunter.muse.w32.forage.033"] = {
		"Goats will eat a rope, a hat and the gatepost. Whatever a goat leaves standing deserves respect.",
		"One tall plant in a field grazed to the roots has a secret, and I'm in no hurry to learn it with my teeth.",
	},
	["cls.hunter.muse.w32.forage.034"] = {
		"Two warblers will feed a chick three times their size and never do the sums. It seems unkind to point it out.",
		"The cuckoo leaves an egg and no address.",
	},
	["cls.hunter.muse.w32.forage.035"] = {
		"Long legs, open country. Short legs, thick brush. A body is a fair map of where it lives.",
		"Fur, feather, scale, shell: every coat out there is the answer to a question somebody had to ask.",
	},
	["cls.hunter.muse.w32.forage.036"] = {
		"works a crumb of red clay out of a seam with a fingernail and considers it like an old address.",
		"rubs a pinch of dried earth between finger and thumb, sniffs it, and seems to place it.",
	},
	["cls.hunter.muse.w32.forage.037"] = {
		"counts something off on {g:his|her} fingers, hare, fox, owl, and goes back to the hare.",
		"sketches three quick hoofprints on a scrap of paper, then a fourth, turned outward, and taps that one.",
		"draws an animal with no tail, adds a tail, crosses it out, and draws it shorter.",
	},
	["cls.hunter.muse.w32.forage.038"] = {
		"Scholars write that herons nest alone. The herons haven't read it.",
		"You can tell which books on beasts were written indoors. The beasts behave.",
	},
	["cls.hunter.muse.w32.forage.039"] = {
		"lays a flat leaf between the pages of a little book, beside others long since gone brown.",
		"leafs through pressed plants in a small book, stops at a flower, and smells it without much hope.",
	},
	["cls.hunter.muse.w32.forage.040"] = {
		"checks the high corners first, where the small things live, before looking anywhere else.",
		"peers into a crack, waits, and leaves it alone with the air of someone who has found the house occupied.",
	},
	["cls.hunter.muse.w32.forage.041"] = {
		"says the name of a plant, then its other name, then the one that isn't used at table.",
		"mutters the three names of some weed and seems to prefer the rudest.",
	},
	["cls.hunter.muse.w32.forage.042"] = {
		"lines up three nutshells by the way each was opened: one split, one gnawed, one drilled.",
		"squints at a neat round hole in a nutshell and nods, as if at familiar handwriting.",
	},
	["cls.hunter.muse.w32.forage.043"] = {
		"empties a pocket: two acorns, a snail shell, a pebble, and a tooth that invites no questions.",
		"finds an acorn in a pocket, looks surprised, then finds six more and stops looking surprised.",
	},
	["cls.hunter.muse.w32.forage.044"] = {
		"writes three words in a small notebook, draws a leaf beside them, and corrects the leaf.",
		"reads over some notes about ducks, frowning, as if the ducks had been badly quoted.",
	},
	["cls.hunter.muse.w32.forage.045"] = {
		"sorts a handful of dry berries into two heaps, hesitates over the last one, and throws that one away.",
		"holds a shriveled berry up to eye level, turns it by the stalk, and decides against it.",
	},
	["cls.hunter.muse.w32.forage.046"] = {
		"Grazers will cross a whole valley for a mouthful of salty stone. Find the stone and you've found the guest list.",
		"A rock licked smooth at one height and rough everywhere else is the busiest table for miles.",
	},
	["cls.hunter.muse.w32.hide.001"] = {
		"Taking a hide off is the short part. The scraping is where people discover they were meant for another trade.",
		"Nobody sings about the scraper. After an hour of using one, nobody sings at all.",
	},
	["cls.hunter.muse.w32.hide.002"] = {
		"Tanners swear every animal carries just enough brains to tan its own hide. I've met people who'd run out halfway.",
		"Enough brains to cure your own skin: tanners claim no beast is born without them. About people, they won't commit themselves.",
	},
	["cls.hunter.muse.w32.hide.003"] = {
		"Tanneries are always past the last house, on the side nobody strolls. Everyone wants the boots. No one wants the smell.",
		"You can find the tanner in any town with your eyes shut. Once you're there, you'll want to shut something else.",
	},
	["cls.hunter.muse.w32.hide.004"] = {
		"Oak bark turns a hide red-brown, willow leaves it paler. Show me a strap and I'll guess at the tree.",
		"Every bark leaves its own color in the leather. There are belts with a whole oak in them, and the wearer has no idea.",
	},
	["cls.hunter.muse.w32.hide.005"] = {
		"rubs a fold of leather between finger and thumb, the way a baker tests dough.",
		"pinches the edge of one sleeve, bends it back, and watches how slowly it recovers.",
	},
	["cls.hunter.muse.w32.hide.006"] = {
		"New leather squeaks for a week. After that it learns to keep a secret.",
		"If it still squeaks, don't hunt in it. Wear it to dinner until it learns.",
	},
	["cls.hunter.muse.w32.hide.007"] = {
		"Metal buttons wink at everybody. Horn buttons mind their own business.",
		"I trust a button made of horn. It kept quiet on the animal, too.",
	},
	["cls.hunter.muse.w32.hide.008"] = {
		"There's more patch than jacket by now. I still call it the jacket, out of respect.",
		"Piece by piece I've replaced most of this jacket. At what point am I supposed to introduce myself?",
		"The patches have started wearing through, so now I patch the patches. Somewhere under there is a jacket with no idea what's going on.",
	},
	["cls.hunter.muse.w32.hide.009"] = {
		"Can't sew? Then those clothes aren't yours. The next bramble is only letting you borrow them.",
		"Learn to sew, or the brambles will choose your wardrobe for you.",
	},
	["cls.hunter.muse.w32.hide.010"] = {
		"works a burr loose from one cuff, wins, and finds it clinging to the other.",
		"picks at a stubborn burr, pricks a finger on it, and regards it with new respect.",
	},
	["cls.hunter.muse.w32.hide.011"] = {
		"Every burr on my sleeve is a plant that found a free way to travel. I've carried whole meadows and never charged a copper.",
		"Burrs don't care who I am or what I'm after. I'm going somewhere, and that's good enough for them.",
	},
	["cls.hunter.muse.w32.hide.012"] = {
		"Look at the elbows of a coat. Clerks wear them out on desks, drunks on counters, hunters on the bare ground.",
		"Fine coat, ragged cuffs: wants to be taken for rich. Ragged coat, fine boots: walks for a living. I trust the second.",
	},
	["cls.hunter.muse.w32.hide.013"] = {
		"A perfect green cloak looks exactly like a perfect green cloak. It's the stains that do the hiding.",
		"Nothing that grows is all one color. A bad dye job beats a good one, if you'd rather not be noticed.",
	},
	["cls.hunter.muse.w32.hide.014"] = {
		"Leave that stain alone. It's the only part of the coat that knows how to hide.",
		"This isn't dirt. It took me weeks to look this much like nothing.",
	},
	["cls.hunter.muse.w32.hide.015"] = {
		"Split a feather, draw it once through your fingers, and it closes up whole. Nothing I've sewn ever had such manners.",
		"A ruffled feather mends itself if you stroke it the right way. I keep hoping sleeves will learn.",
	},
	["cls.hunter.muse.w32.hide.016"] = {
		"smooths a crooked feather between two fingers until every thread of it lies flat, then tucks it away.",
		"finds a feather at the bottom of a pocket, turns it over twice, and puts it back as carefully as money.",
	},
	["cls.hunter.muse.w32.hide.017"] = {
		"Antler falls off every year, horn stays for life. Call one by the other's name and a carver will correct you for an hour.",
		"Antler is bone, horn is closer to a fingernail. I say so at tables, and that's how I end up eating in peace.",
	},
	["cls.hunter.muse.w32.hide.018"] = {
		"A toggle, a needle, an awl, all of them bone. Strange, to be held together by what once held up someone else.",
		"There's a bone toggle that does its work at my collar without complaint. Once it did its work inside a leg that ran.",
	},
	["cls.hunter.muse.w32.hide.019"] = {
		"Gloves keep the hand warm and blindfold the fingers. I'm forever taking off the one I've just put on.",
		"A glove is a house with five small rooms, and my fingers never could stand being indoors.",
	},
	["cls.hunter.muse.w32.hide.020"] = {
		"Cut the tip off one finger of the glove. You'll know which finger.",
		"Buy good gloves, then take a knife to them. One finger has to see what it's doing.",
	},
	["cls.hunter.muse.w32.hide.021"] = {
		"works the fingers of a stiff glove one by one until they remember how to bend.",
		"blows into an empty glove to plump out the fingers, then looks into it as though expecting a reply.",
	},
	["cls.hunter.muse.w32.hide.022"] = {
		"A hood hides my face, and half the world along with it. I'm never sure I got the better of that trade.",
		"Hood up, I hear cloth. Hood down, I hear everything else, including opinions about my face.",
	},
	["cls.hunter.muse.w32.hide.023"] = {
		"A hood makes you mysterious right up to the first doorframe.",
		"Everybody looks dangerous under a hood, until they miss the step.",
	},
	["cls.hunter.muse.w32.hide.024"] = {
		"A hide is thick at the neck and thin along the flank. The animal was dressed for the bites it expected.",
		"Skin grows heaviest where trouble used to land. I put my padding on the shoulders for much the same reason.",
	},
	["cls.hunter.muse.w32.hide.025"] = {
		"Buyers call a scarred hide spoiled. To me it's the only kind with something written on it: a thorn, a rival, a bad jump.",
		"An old bite, a healed tear, a line where a thorn went in. Merchants knock the price down for exactly the parts I'd keep.",
	},
	["cls.hunter.muse.w32.hide.026"] = {
		"A hide, and to hide. Whoever gave both the same word had done some hunting.",
		"Same word for the skin and for not being seen. No other trade fits both its lessons in one breath.",
	},
	["cls.hunter.muse.w32.hide.027"] = {
		"Smoke a hide and it stays soft after a soaking. Skip the smoke and you own a plank with sleeves.",
		"It's the smoke that finishes buckskin. Without it, one good wetting and the shirt goes back to being raw skin.",
	},
	["cls.hunter.muse.w32.hide.028"] = {
		"A hide in the bark pit asks for the better part of a year. I've seen friendships that had less put into them.",
		"Bark tanning can't be hurried. You can stand at the edge of the pit and shout, and the hide will take exactly as long.",
	},
	["cls.hunter.muse.w32.hide.029"] = {
		"rubs at an old brown stain on one thumb, gives up, and seems to be on good terms with it.",
		"holds out both hands to compare their stains, and looks mildly proud of the left.",
	},
	["cls.hunter.muse.w32.hide.030"] = {
		"Fur side in for warmth, fur side out for looks. One glance tells you who's cold and who's vain.",
		"Turn the pelt inward and it warms you. Turn it outward and people step aside. No coat does both.",
	},
	["cls.hunter.muse.w32.hide.031"] = {
		"A wolfskin cloak fools everybody except wolves.",
		"Wear a wolf's skin and people stare. Meet a wolf while you're in it, and he stares longer.",
	},
	["cls.hunter.muse.w32.hide.032"] = {
		"Half of what I wear used to run. On a long road I like to think it still helps.",
		"There's a great deal of running stored up in good leather. I've only ever used the slow part.",
	},
	["cls.hunter.muse.w32.hide.033"] = {
		"Skinners believe that if you mend a coat while wearing it, you stitch up your wits. I take mine off first. It costs nothing.",
		"Never sew what's on your back, trappers warn, or you'll sew your good sense shut. Judging by my stitches, it's too late.",
	},
	["cls.hunter.muse.w32.hide.034"] = {
		"Sinew thread swells when it's wet and plugs its own hole. Flax just gives up, politely.",
		"For a seam that has to hold, I want sinew. It shrinks as it dries and grips like a grudge.",
	},
	["cls.hunter.muse.w32.hide.035"] = {
		"My stitches hold. Nobody ever claimed they were straight.",
		"Small stitches for a shirt, double ones for a strap, and bad language for both.",
		"I sew the way some people sing: badly, seriously, and all the way to the end.",
	},
	["cls.hunter.muse.w32.hide.036"] = {
		"gives a mended seam a sharp tug, waits, and gives it a second one, just to be fair.",
		"pulls at a seam with both hands, clearly hoping to lose.",
	},
	["cls.hunter.muse.w32.hide.037"] = {
		"I jump once on the spot and listen. Whatever rattles gets wrapped, tied, or left behind.",
		"A scrap of leather under every buckle. One clink can undo an hour of good manners.",
	},
	["cls.hunter.muse.w32.hide.038"] = {
		"hops once on the spot, listens, and goes looking for the buckle that clinked.",
		"tucks a loose buckle under its strap, shakes the arm, and nods at the result.",
	},
	["cls.hunter.muse.w32.hide.039"] = {
		"Found in my pockets: a button from no garment I own, two seeds, some lint, half a plan.",
		"My pockets hold what I can't explain. A snail shell, a bent nail, a tooth I'm fairly sure isn't mine.",
	},
	["cls.hunter.muse.w32.hide.040"] = {
		"Wool forgives a soaking. Linen holds it against you.",
		"Wet wool still keeps you warm, and smells of sheep to make sure you remember the favor.",
	},
	["cls.hunter.muse.w32.hide.041"] = {
		"Never dry leather by the fire. It curls up like someone insulted, and nothing you say afterward will help.",
		"Leather wants to dry slowly, in the shade, out of everyone's way. I understand it perfectly.",
	},
	["cls.hunter.muse.w32.hide.042"] = {
		"The blade only opens the door. After that it's the fist that parts hide from meat, pushing, the way you'd turn a sleeve.",
		"Follow a hide and it comes away clean; argue, and it comes away full of holes. It has places where it wants to let go.",
	},
	["cls.hunter.muse.w32.hide.043"] = {
		"One careless nick, and on the frame it opens to the size of a coin. The frame never hides a mistake for anyone.",
		"A slip of the knife looks like nothing until the hide is laced up and stretched. Then it stares at you for a week.",
	},
	["cls.hunter.muse.w32.hide.044"] = {
		"Put on a pelt and it's cold, like anything else. Then it warms, and for a moment I remember it was warm before me.",
		"The coat is warmest exactly where the animal was. I notice it, and then I do up the buttons.",
	},
	["cls.hunter.muse.w32.hide.045"] = {
		"Tailors change the cut every season. Thorns have liked the same one since the beginning.",
		"Somewhere a tailor is deciding what sleeves will look like. Mine were decided by a hedge.",
	},
	["cls.hunter.muse.w32.hide.046"] = {
		"Call it ragged if you like. No branch has ever caught hold of me twice in the same place.",
		"Torn? That's just where the pocket was always meant to be.",
	},
	["cls.hunter.muse.w32.hide.047"] = {
		"When I dress for company, I take the leaves out of my collar.",
		"This is my good shirt. You can tell by the number of sleeves.",
	},
	["cls.hunter.muse.w32.hide.048"] = {
		"pulls a dry leaf from inside {g:his|her} collar, looks at it without the least surprise, and lets it drop.",
		"turns back a cuff and finds a seed, a blade of grass and a very small beetle, and lets the beetle go first.",
	},
	["cls.hunter.muse.w32.hide.049"] = {
		"My belt remembers every size I've been. There are holes for the fat seasons and holes for the lean ones.",
		"Count the holes someone has punched in a belt, and you'll know how the eating went.",
	},
	["cls.hunter.muse.w32.hide.050"] = {
		"Take the knife out of an old sheath, and the sheath goes on holding it.",
		"A sheath learns one knife and then refuses every other. Loyalty or stubbornness, in leather it's hard to tell.",
	},
	["cls.hunter.muse.w32.hide.051"] = {
		"Some hunters wear a feather for luck, some for rank, and most because the bird was handsome and they were jealous.",
		"Ask why there's a feather in someone's hat and you'll hear about omens. Wait a little, and you'll hear that it looked nice.",
	},
	["cls.hunter.muse.w32.hide.052"] = {
		"A claw on a cord is supposed to be lucky. Its first owner had a whole set.",
		"People hang teeth round their necks for luck. It didn't work for the last mouth they were in.",
	},
	["cls.hunter.muse.w32.hide.053"] = {
		"Heat a piece of horn and it bends to your will. A spoon, a comb, a pane for a lantern: it only needs asking while it's hot.",
		"A horn spoon never burns your lip and never rings on the bowl. Whoever first made one of metal was showing off.",
	},
	["cls.hunter.muse.w32.hide.054"] = {
		"I like mending. The trouble is the size of a coin, and it stays where it is while I deal with it.",
		"A hole, a thread, no hole. Very little else I do has such a tidy ending.",
		"With a needle in my hand I stop planning. There's the next stitch, and behind it a short row of things already settled.",
	},
	["cls.hunter.muse.w32.hide.055"] = {
		"threads a needle on the first try and looks around to see whether anyone noticed.",
		"misses the needle's eye twice, wets the thread, and glares at the needle as if it had moved.",
	},
	["cls.hunter.muse.w32.hide.056"] = {
		"My coat smells of smoke, tallow and everything it's ever brushed against. I've stopped noticing, which is the worrying part.",
		"Other people hang their coats up. I think mine could stand by itself, and possibly take a message.",
	},
	["cls.hunter.muse.w32.hide.057"] = {
		"A secondhand coat comes with a stranger's elbows. For a week I bend where he used to bend.",
		"Wear a stranger's jacket and the right shoulder sags for no reason. Somebody carried something there, for a long time.",
	},
	["cls.hunter.muse.w32.hide.058"] = {
		"Mail turns more blades than leather does, and tells everyone about it.",
		"After so long in leather, mail feels like wearing someone else's opinion. A heavy one, loudly held.",
	},
	["cls.hunter.muse.w32.hide.059"] = {
		"After enough years the leather goes soft where I bend and hard where I don't. I suspect it copied me.",
		"Years of wear, and I couldn't tell you which creases are the jacket's and which are mine.",
	},
	["cls.hunter.muse.w32.hide.060"] = {
		"Dark back, pale belly: brightness above and shade below cancel out, and the animal goes flat. No painter thought of that.",
		"Spots on the fawn, stripes on the cat, and every pattern shaped by someone's bad eyesight. Hunger is a careful tailor.",
	},
	["cls.hunter.muse.w32.hide.061"] = {
		"To keep water out you need tallow, wax and time. Ducks manage it with their beaks.",
		"Want to see a coat that truly keeps water out? Look at a duck. Then go and wax yours.",
	},
	["cls.hunter.muse.w32.hide.062"] = {
		"A soldier's mending is ugly and strong. A thief's is neat, because he can't afford to look poor.",
		"People who pretend to travel drape the cloak. People who travel fold it, with the dirty side in.",
	},
	["cls.hunter.muse.w32.hide.063"] = {
		"Pelts have a season, like fruit. Out of season they shed, and you'll be picking hair out of your soup.",
		"Buy a pelt taken in the wrong month and it'll molt all over you. Forever. With great dedication.",
	},
	["cls.hunter.muse.w32.hide.064"] = {
		"notices {g:his|her} cloak is on inside out and leaves it so, with the face of someone who meant it.",
		"finds the cloak's lining on the outside, weighs the effort, and simply raises {g:his|her} chin.",
	},
	["cls.hunter.muse.w32.hide.065"] = {
		"runs a thumbnail down a seam, stitch by stitch, lips moving as if reading.",
		"follows a seam with one fingertip from shoulder to wrist, and stops exactly where the thread has frayed.",
	},
	["cls.hunter.muse.w32.hide.066"] = {
		"pokes a finger through a new hole in one sleeve and wiggles it, more amused than annoyed.",
		"reaches into a pocket and keeps reaching, well past where the pocket ought to end.",
	},
	["cls.hunter.muse.w32.hide.067"] = {
		"bends a strip of leather close to one ear, listening for the creak.",
		"rubs two scraps of leather together, head tilted, and keeps the quieter one.",
	},
	["cls.hunter.muse.w32.hide.068"] = {
		"counts the buttons down {g:his|her} front with one hand and arrives, without surprise, one short.",
		"feels for a button that hasn't been there in some time, and closes the gap with great dignity.",
	},
	["cls.hunter.muse.w32.hide.069"] = {
		"scrapes at a sliver of horn, blows the dust off, and tries it against a buttonhole.",
		"holds up a bit of polished horn and squints at the brown lines running through it.",
	},
	["cls.hunter.muse.w32.hide.070"] = {
		"pulls the hood up, listens, and pushes it back with the air of someone reopening a window.",
		"tries the hood up, then down, then leaves it halfway, where it suits nobody.",
	},
	["cls.hunter.muse.w32.hide.071"] = {
		"tugs each finger of a glove snug, little finger first, then starts on the other hand in the same order.",
		"pulls on the left glove, stops, takes it off, begins with the right one instead, and looks easier for it.",
	},
	["cls.hunter.muse.w32.hush.001"] = {
		"After a few days alone, the first word comes out like a hinge. I've learned to try one on a fence post before I try it on a person.",
		"Before I walk in among people I rehearse a sentence. Something simple. Good day, how much is the bread. Then they answer, and I haven't rehearsed that part.",
		"My voice goes rusty first and polite last.",
	},
	["cls.hunter.muse.w32.hush.002"] = {
		"I talk to myself, and it mostly goes well. One of me is a terrible listener.",
		"When I say something out loud to nobody, I always wait a moment after. Manners, I suppose. Or hope.",
		"I can put up with talking to myself. What worries me is being asked to repeat it.",
	},
	["cls.hunter.muse.w32.hush.003"] = {
		"I've thanked a kettle. I've apologized to a boot. Nobody saw, so it was only courtesy.",
		"Leave me without company and I start being civil to objects. Good pot. Sorry, spoon.",
	},
	["cls.hunter.muse.w32.hush.004"] = {
		"Memory doesn't come when called. It turns up in the middle of an empty hour, with the smell of a staircase I couldn't place on any map.",
		"Why that, of all things? A cracked blue cup, whole and bright in my head, and not a trace of whoever was holding it.",
		"Give the mind enough quiet and it starts handing things back, in no order and with no explanation.",
	},
	["cls.hunter.muse.w32.hush.005"] = {
		"The perfect reply has just arrived. The insult it belongs to is long gone, and so is the man who made it.",
		"I'm quick with a weapon and slow with a comeback. Mine ripen over several days, alone, where they're wasted.",
	},
	["cls.hunter.muse.w32.hush.006"] = {
		"There's one foolish thing I said to someone who has surely forgotten it. Every long silence brings it back, polished.",
		"Quiet has a cruel taste in memories. It skips the good days and goes straight to the time I waved at a stranger who was waving at somebody else.",
		"I could forgive myself more easily if my head didn't keep such tidy records.",
	},
	["cls.hunter.muse.w32.hush.007"] = {
		"Silences differ. An empty room has one kind. A room where people stopped talking as I came in has quite another, and it has corners.",
		"I know the silence after a question, the silence before bad news, and the one between two people who have both decided not to mention it. Open country has none of those.",
	},
	["cls.hunter.muse.w32.hush.008"] = {
		"What I've been avoiding always finds me in a quiet hour. It doesn't even hurry. It knows I've got nowhere to be.",
		"Noise is useful, I'll admit it. As long as something's rattling, I don't have to hear what I think.",
		"Sit still long enough and you end up meeting yourself. I'd have tidied up a bit, had I known.",
	},
	["cls.hunter.muse.w32.hush.009"] = {
		"Coming back among people, I laugh late. The joke has to walk a fair distance to reach me.",
		"The first hour among people after a long time without them, everyone seems to be talking at a gallop. I hold on and nod.",
		"When I've been off on my own too long, I forget that people expect an answer while they're still standing there.",
	},
	["cls.hunter.muse.w32.hush.010"] = {
		"Go off alone for a while and everybody has news for you. Who quarreled, who made it up, the price of onions. It turns out I missed the onions most.",
		"I come back and the great scandal is already over. People tell it to me anyway, kindly, like leftovers.",
	},
	["cls.hunter.muse.w32.hush.011"] = {
		"Loneliness never comes when I expect it. Dark hours, hard going, nothing. Then I see something funny, turn to share it, and there it is.",
		"Some sights are too good for one pair of eyes. I look twice, to be fair to whoever should have been there.",
		"It's the small jokes that go to waste when you're alone. The big sorrows manage perfectly well.",
	},
	["cls.hunter.muse.w32.hush.012"] = {
		"I write fine letters in my head. They begin well, they say everything, and they've never cost me a drop of wax.",
		"Dear so-and-so, I begin, in the quiet. I never get past the part where I'd have to explain why it took so long.",
	},
	["cls.hunter.muse.w32.hush.013"] = {
		"Does anyone count the days I'm gone? Somebody must. The one I owe money to, at the very least.",
		"I wonder sometimes how long it would take before someone said: odd, I haven't seen that one lately.",
	},
	["cls.hunter.muse.w32.hush.014"] = {
		"Alone with a small noise, I can make a very large creature out of it. Teeth first, then the rest.",
		"My imagination is lazy in company and works like a smith the moment I'm alone.",
		"Three harmless sounds in a row and my head has already written the sad song about me.",
	},
	["cls.hunter.muse.w32.hush.015"] = {
		"The promises I make in a long cold hour are magnificent. I'll write more, I'll eat better, I'll be kinder to innkeepers. Then I get warm.",
		"I become a far better person around the fifth hour of sitting still. It wears off when I stand up.",
		"Halfway through a hard wait I swear off three bad habits. They're all there to greet me at the end of it.",
	},
	["cls.hunter.muse.w32.hush.016"] = {
		"I'm very fond of people when they're two days away. All their good points carry, and none of the chewing.",
		"Forgiving someone is easier with a few miles in between. Up close they keep adding to the bill.",
		"Out of earshot, nearly everyone improves.",
	},
	["cls.hunter.muse.w32.hush.017"] = {
		"A grudge is good company for about an hour. After that it starts telling the same story.",
		"I've kept an old anger warm through many an empty stretch. It asks for a lot of fuel and it doesn't cook anything.",
	},
	["cls.hunter.muse.w32.hush.018"] = {
		"There's the solitude I pick, and it fits like an old coat. Then there's the kind that picks me, and that one has no pockets.",
		"Being alone because I left is one thing. Being alone because everyone else did: same empty chair, different weight.",
		"I like my own company best when I know I could have had another.",
	},
	["cls.hunter.muse.w32.hush.019"] = {
		"If the one I was a few summers ago sat down here, would there be anything to say? I'd warn about the knees, probably.",
		"Now and then I ask advice of whoever I'll be in thirty winters. No answer so far. I choose to take that as discretion.",
	},
	["cls.hunter.muse.w32.hush.020"] = {
		"Sorry. Did I say that out loud?",
		"That last bit was meant to stay in my head. How much of it got out?",
		"Pay no attention. I was talking to somebody who knows me better.",
	},
	["cls.hunter.muse.w32.hush.021"] = {
		"I've already had this conversation with you, in my head. You were very reasonable.",
		"Funny, I'd settled all this with you days ago. You just weren't there.",
		"You took it much better when I practiced.",
	},
	["cls.hunter.muse.w32.hush.022"] = {
		"You needn't fill the quiet. It doesn't leak.",
		"No one's talking, and nothing has collapsed. Remarkable, isn't it?",
		"I'm not angry. This is just what my face does when nobody's using it.",
	},
	["cls.hunter.muse.w32.hush.023"] = {
		"Give me a moment. I've been alone with my thoughts, and they're slow to let go of a sleeve.",
		"One thing, then the next. I'm used to fewer voices.",
	},
	["cls.hunter.muse.w32.hush.024"] = {
		"I talk to myself because I like to know who's interrupting me.",
		"Of course I talk to myself. Somebody has to keep me informed.",
		"When I argue with myself, at least the loser has the decency to keep quiet.",
	},
	["cls.hunter.muse.w32.hush.025"] = {
		"Ask me later. The answer's on its way, but it's coming on foot.",
		"I heard you. I'm thinking. It looks the same as ignoring you, I know.",
		"You'll have my answer. I don't use many words, so I like to choose them.",
	},
	["cls.hunter.muse.w32.hush.026"] = {
		"Go a week without talking and see what's left worth saying. It's about four things.",
		"I was saving my voice. Nobody told me what for.",
	},
	["cls.hunter.muse.w32.hush.027"] = {
		"Stay, if you like. You don't have to say anything. I'd count it as a visit.",
		"I don't mind company. I only forget to show it.",
		"Sit down a while. I'm better at being quiet with someone than people expect.",
	},
	["cls.hunter.muse.w32.hush.028"] = {
		"What was I about to say? It was good, too. I'd been working on it for days.",
		"I had a name for you a moment ago. It'll come back as soon as you've gone.",
	},
	["cls.hunter.muse.w32.hush.029"] = {
		"Lonely? Sometimes. So is everyone in a full tavern, and they have to shout.",
		"Do I get lonely? Ask me when there's nobody around.",
		"Being alone's easy. It's coming back that takes some practice.",
	},
	["cls.hunter.muse.w32.hush.030"] = {
		"opens {g:his|her} mouth to speak, weighs it up, and closes it, apparently satisfied with the saving.",
		"draws breath for a remark, looks at it from a couple of sides, and puts it away unused.",
	},
	["cls.hunter.muse.w32.hush.031"] = {
		"nods slowly, as if in answer to a question, though nobody has asked one.",
		"says yes, quite distinctly, to no one at all.",
		"murmurs something that has the rhythm of a reply.",
	},
	["cls.hunter.muse.w32.hush.032"] = {
		"smiles all of a sudden at something that must have been funny a long way back.",
		"laughs once, through the nose, several days behind whatever the joke was.",
		"loses a small private struggle with a grin.",
	},
	["cls.hunter.muse.w32.hush.033"] = {
		"is caught in the middle of a sentence addressed to nobody, and turns the rest of it into a cough.",
		"mutters on for a while, stops dead, and checks from the corner of one eye whether anyone heard.",
	},
	["cls.hunter.muse.w32.hush.034"] = {
		"clears {g:his|her} throat with care, the way one tries a door that hasn't been opened for a while.",
		"tries {g:his|her} voice on a single low word, finds it in working order, and says nothing further.",
	},
	["cls.hunter.muse.w32.hush.035"] = {
		"shapes a name with {g:his|her} lips, and lets it go by without giving it any sound.",
		"seems about to call to someone, then remembers, and only straightens a cuff.",
		"turns to share something with someone who isn't there, and turns back.",
	},
	["cls.hunter.muse.w32.hush.036"] = {
		"lets a silence run on well past the point where most people would start on the price of things.",
		"lets the quiet go on and on, as comfortable in it as others are in a warm bath.",
		"seems to have no plans to say anything, and no worry about it either.",
	},
	["cls.hunter.muse.w32.hush.037"] = {
		"blinks twice, like someone just back from a long way off and not yet sure of the furniture.",
		"returns from some far thought by stages: the eyes, then the hands, then a small surprised breath.",
		"had gone somewhere, clearly, and comes back without a word about where.",
	},
	["cls.hunter.muse.w32.hush.038"] = {
		"raises one finger to make a point, finds that the point has gone, and scratches an eyebrow with it.",
		"starts to explain something to the empty air, loses heart at the second gesture, and folds {g:his|her} arms.",
	},
	["cls.hunter.muse.w32.hush.039"] = {
		"leaves a little more room on every side than is strictly needed, and looks easier for it.",
		"edges half a pace out of things, not far, only to where the edges begin.",
	},
	["cls.hunter.muse.w32.hush.040"] = {
		"looks down at {g:his|her} empty hands for a while, as though there had been something in them at last count.",
		"closes one hand slowly around nothing, and opens it, and looks mildly surprised.",
		"stays with one thought long enough for it to leave a mark between the brows.",
	},
	["cls.hunter.muse.w32.hush.041"] = {
		"addresses a few stern words to a buckle, and seems to feel it has understood.",
		"begs the pardon of something {g:he|she} has just bumped with an elbow, quite sincerely, though it is not alive.",
	},
	["cls.hunter.muse.w32.hush.042"] = {
		"goes quiet in a particular way, and it takes a moment to see that {g:he|she} is merely remembering where something was left.",
		"stares hard at nothing, gets the answer from it, and goes back to what {g:he|she} was doing.",
	},
	["cls.hunter.muse.w32.hush.043"] = {
		"argues some old matter through behind {g:his|her} eyes, and from the set of the mouth it has ended in a draw.",
		"breathes out through the nose, long and level, like someone closing an account that still doesn't balance.",
	},
	["cls.hunter.muse.w32.hush.044"] = {
		"listens to some talk nearby, or to the memory of it, and gives one slow nod that could mean anything.",
		"wears the look of someone practicing a greeting, and adjusts it twice.",
	},
	["cls.hunter.muse.w32.idle.001"] = {
		"I count to five hundred to pass the time, and I always lose the number somewhere past three hundred. I'm starting to think something lives there.",
		"Two hundred and eleven, two hundred and twelve... and then I think about cheese, and it's back to one.",
	},
	["cls.hunter.muse.w32.idle.002"] = {
		"Leave me alone with a beetle for an hour and it ends up with a name, a trade and an unhappy marriage.",
		"I watched an ant carry a crumb once around a stone and then once more. I had opinions. I nearly gave it directions.",
		"Long waits turn me into a gossip about insects. I know who shoves, who cheats, and who pretends to be carrying something.",
	},
	["cls.hunter.muse.w32.idle.003"] = {
		"There's a tune stuck in my head, and I only know half of it. So it goes round and round, looking for the other half.",
		"Of all the songs in the world, the one that moves in and stays is always one I can't stand.",
		"My head picks its own songs when I keep quiet for long. It has terrible taste, and it never gets past the second line.",
	},
	["cls.hunter.muse.w32.idle.004"] = {
		"I win every bargain I argue in my head. The merchant in there is a reasonable soul, easily moved. I'd like to meet him.",
		"Give me an idle hour and I'll haggle the whole market down to nothing. Then I get to the real stall and pay what's asked.",
		"In rehearsal I'm ruthless: I sneer, I walk off, I get called back. Face to face with the goods, I say thank you and overpay.",
	},
	["cls.hunter.muse.w32.idle.005"] = {
		"An animal for every letter, in order, no repeating. I get as far as X and then I invent something with a lot of legs.",
		"My game for empty hours: one creature per letter. The rules are strict until I start losing.",
		"When the animals run out I move on to cheeses, then to insults. I have yet to run out of insults.",
	},
	["cls.hunter.muse.w32.idle.006"] = {
		"Give me long enough and I'll build a plan with three floors, a cellar and a balcony. It usually falls down at the front step.",
		"The first plan is simple. By the fourth hour it has grown seven exceptions, and I can't remember what it was for.",
	},
	["cls.hunter.muse.w32.idle.007"] = {
		"Left, I say at a fork, and I say it firmly. Hours later the right-hand path is still getting lovelier in my head.",
		"What bothers me afterward is how sure I sounded. A choice made in one breath, and I can chew on it for half a day.",
		"No path looks as good as the one I turned down. It has had hours to improve itself, and nobody on it to complain.",
	},
	["cls.hunter.muse.w32.idle.008"] = {
		"I've waited at the wrong spot, perfectly still, with flawless discipline, for most of a day. I'd still call it fine work.",
		"It's possible to do everything right for six hours and have it be six hours in the wrong place.",
	},
	["cls.hunter.muse.w32.idle.009"] = {
		"When a long wait finally ends, I feel interrupted. As if someone had walked in while I was reading.",
		"Odd, that small disappointment when the thing I was waiting for turns up. I had just got comfortable without it.",
	},
	["cls.hunter.muse.w32.idle.010"] = {
		"Hours of nothing, and then everything asked of me inside one breath. Nobody can stay ready that long. I just try to come back from wherever I've drifted in time.",
		"The worst moment of a wait is the last one, when it's over and half of me hasn't been told.",
		"After long stillness the order goes out to the legs, and the legs ask who's speaking.",
	},
	["cls.hunter.muse.w32.idle.011"] = {
		"Boredom comes in three rooms. In the first you fidget, in the second you complain, and in the third it turns out there are windows.",
		"First I'm bored. Then I'm bored with being bored. After that something opens, and I start noticing the grain in a plank of wood as if it were news.",
	},
	["cls.hunter.muse.w32.idle.012"] = {
		"I make bets with myself to stay awake. By now I owe myself a horse and two barrels of ale, and I know I won't pay.",
		"Heads it comes from the left, tails from the right. I've lost a fortune this way, all of it to me.",
	},
	["cls.hunter.muse.w32.idle.013"] = {
		"Does a heron get bored? It stands in the shallows half a day with one idea in its head. I'd give a lot to know how it keeps hold of it.",
		"I envy the heron. One leg, one thought, and apparently no urge to wonder whether it left something on the fire.",
	},
	["cls.hunter.muse.w32.idle.014"] = {
		"I've no use for clocks while I wait. I go by cramps: one in the calf is early, one in the neck means I should have eaten.",
		"Time on a long wait goes by stiff neck, numb foot, growling belly. Three hands, and the clock is never wrong.",
	},
	["cls.hunter.muse.w32.idle.015"] = {
		"A little longer, I tell myself. It's good advice about half the time, and it sounds exactly the same the other half.",
		"When do you stop waiting? Leave too soon and you're a fool. Stay too long and you're a fool with a sore back.",
		"I settle on a limit before I begin: so long and no longer. Then I reach it, and I start negotiating.",
	},
	["cls.hunter.muse.w32.idle.016"] = {
		"Things invented during long waits: a hat that folds into a stool, a spoon with a lid, boots for geese. None of them will trouble the world.",
		"My best ideas come when there's nothing to write with. By the time I find a scrap of paper, they've turned back into nonsense.",
	},
	["cls.hunter.muse.w32.idle.017"] = {
		"I tell myself old stories to fill the hours, and I change the endings. The fool gets home. The king says sorry. Nobody's there to object.",
		"Some tales I've mended so often, waiting, that I couldn't say anymore how they're supposed to end.",
	},
	["cls.hunter.muse.w32.idle.018"] = {
		"I can sit half a day for something with antlers. Make me wait for soup and I become unbearable.",
		"Strange kind of patience, mine. It covers marshes, thickets and cold rocks, and runs out completely in a queue.",
		"Nothing tests me like a kitchen that says it'll only be a moment.",
	},
	["cls.hunter.muse.w32.idle.019"] = {
		"If I laid all my waiting end to end, how long would it be? Longer than my meals, I think. Longer than my conversations, for certain.",
		"There must be whole days of my life with nothing in them but looking at one gap between two stones. I don't regret them. I do wonder.",
	},
	["cls.hunter.muse.w32.idle.020"] = {
		"What I've thought about lately, in order: a debt, whether fish sleep, a better knot, soup, the debt.",
		"Here's all an empty hour gives me: one good idea, one old shame, and eleven thoughts about lunch.",
	},
	["cls.hunter.muse.w32.idle.021"] = {
		"There's a kind of sleep that keeps its eyes open. I only notice it when I come out the other side and find my soup gone cold.",
		"I was looking straight at it the whole time, and for a good part of that time I wasn't there at all.",
	},
	["cls.hunter.muse.w32.idle.022"] = {
		"To kill an hour I pick a stranger and guess the trade. Baker, I say. Then he takes off his hat and he's bald and I've no idea what that tells me.",
		"Flour on the sleeve, ink on the thumb, a limp on stairs only. I build whole lives for people who merely walked past.",
	},
	["cls.hunter.muse.w32.idle.023"] = {
		"Did I put out that fire? I did. I saw myself do it. I could describe it to a judge. Did I, though?",
		"The doubt never comes while I can still go back and check. It's very considerate that way: it waits until I'm four hours off.",
		"Every long wait, the same question turns up sooner or later, sits down beside me and asks if I tied the thing I know I tied.",
	},
	["cls.hunter.muse.w32.idle.024"] = {
		"Have I been quiet long? It felt short from in here.",
		"How long was I staring? No, don't tell me. I had a better number in mind.",
	},
	["cls.hunter.muse.w32.idle.025"] = {
		"Don't mind me, I'm waiting. No, for nothing in particular. I like to keep in practice.",
		"What am I doing? Nothing. And doing it rather well, until you asked.",
		"I'm busy. I know it looks the same as not being busy. I get told so a lot.",
	},
	["cls.hunter.muse.w32.idle.026"] = {
		"I can do nothing for six hours straight. It's a real skill. Nobody has ever offered to pay for it.",
		"Sitting still looks easy. Try it without sighing.",
	},
	["cls.hunter.muse.w32.idle.027"] = {
		"Who put that tune in my head? I'd like a word. I'll have it for a week.",
		"If you must hum, hum something with an ending. I'm the one who'll be carrying it about.",
		"Whoever wrote that chorus owes me several days of peace.",
	},
	["cls.hunter.muse.w32.idle.028"] = {
		"Bored? Count something. Still bored? Count it backward.",
		"Nothing to do? Pick a corner and look at it until it surprises you. It takes about an hour.",
	},
	["cls.hunter.muse.w32.idle.029"] = {
		"I decided this hours ago, so it's far too late to start thinking about it.",
		"Ask me if I'm sure. Go on. No, better not.",
	},
	["cls.hunter.muse.w32.idle.030"] = {
		"Boredom never hurt me. The things I did to get away from it, though, I've got a list.",
		"Let yourself be bored a while. It passes, and it's cheaper than most cures.",
	},
	["cls.hunter.muse.w32.idle.031"] = {
		"moves {g:his|her} lips through a silent count, falters, frowns, and evidently starts over from one.",
		"is counting something under {g:his|her} breath, and from the look of it the sum has just come out different.",
	},
	["cls.hunter.muse.w32.idle.032"] = {
		"hums three notes of something, notices, and shuts {g:his|her} mouth on the fourth.",
		"taps out a tune with one finger, always the same short piece, always stopping at the same place.",
		"nods along to music nobody else can hear, with the expression of someone who'd rather not.",
	},
	["cls.hunter.muse.w32.idle.033"] = {
		"fishes a small smooth stone out of a pocket, walks it across {g:his|her} knuckles, drops it, and starts from the first finger.",
		"rolls a pebble between finger and thumb, over and over, as though it might wear down to an answer.",
	},
	["cls.hunter.muse.w32.idle.034"] = {
		"fights a yawn with great dignity, and loses.",
		"tries to swallow a yawn, which escapes through the nose.",
		"yawns until {g:his|her} jaw clicks, then looks about sternly, as if somebody else had done it.",
	},
	["cls.hunter.muse.w32.idle.035"] = {
		"has not moved for so long that {g:he|she} might have been delivered here and never unpacked.",
		"keeps so still that a fly settles on {g:his|her} sleeve, looks around, and seems to think of staying.",
	},
	["cls.hunter.muse.w32.idle.036"] = {
		"appears to be winning an argument with no one: a raised finger, a pause, a small satisfied nod.",
		"shakes {g:his|her} head, spreads one hand, shrugs. Whoever the other party is, they're being unreasonable.",
	},
	["cls.hunter.muse.w32.idle.037"] = {
		"draws a few lines in the air with a fingertip, considers them, and rubs out the last with the flat of {g:his|her} hand.",
		"sketches some route or other on {g:his|her} own palm, stops halfway, and goes back to try it by way of another finger.",
	},
	["cls.hunter.muse.w32.idle.038"] = {
		"half turns, as if to go back and change something, then seems to judge it hours too late.",
		"stops with the look of someone who has just remembered a better idea, long after the worse one was put to use.",
	},
	["cls.hunter.muse.w32.idle.039"] = {
		"lines up three crumbs from the bottom of a pocket, studies the formation, and moves the middle one forward.",
		"picks at a loose thread with the concentration of a jeweler, until there is rather more loose thread than before.",
	},
	["cls.hunter.muse.w32.idle.040"] = {
		"comes awake all at once from some long idleness, shoulders first, as if a word had been spoken behind {g:him|her}.",
		"is slack and absent one instant and wholly present the next, with nothing in between to show the change.",
	},
	["cls.hunter.muse.w32.idle.041"] = {
		"lets out a sigh of such length and quality that it must have been saved up for some time.",
		"puffs out both cheeks, holds the air a while for want of anything better, and lets it go in small installments.",
	},
	["cls.hunter.muse.w32.kindred.001"] = {
		"Crows remember a face and point it out to their young. There may be a whole rookery somewhere that's been warned about me.",
		"Offend one crow and you've offended its grandchildren. No feud between great houses was ever kept up so carefully.",
		"Was I rude to a crow once? One of them looked at me as if I owed it something. With interest.",
	},
	["cls.hunter.muse.w32.kindred.002"] = {
		"You can talk to me about courage once you've been chased across a farmyard by a goose.",
		"Wolves can be reasoned with. A goose has already decided.",
	},
	["cls.hunter.muse.w32.kindred.003"] = {
		"In a pack, notice who starts the games. Often it's the lowest of them all, and without that one they'd be at each other's necks.",
		"Everybody asks about the wolf at the top. I'm curious about the clown at the bottom, who gets nipped, rolls over and has them all playing.",
	},
	["cls.hunter.muse.w32.kindred.004"] = {
		"Ravens slide down a slope on their backs, then walk up and do it over. Nobody has found the use of it. I hope nobody does.",
		"There are ravens who'll drop a stick in midair just to catch it. Try explaining that by hunger.",
	},
	["cls.hunter.muse.w32.kindred.005"] = {
		"A rat tastes a new dish, one crumb, then waits to see if it dies. Half the inns I know couldn't survive guests like that.",
		"Watch what the rats leave on the plate. They're the only honest judges a kitchen gets.",
	},
	["cls.hunter.muse.w32.kindred.006"] = {
		"lets a small spider walk from one hand to the other, always giving it somewhere to go, then sets it down where nobody steps.",
		"finds a spider on one sleeve, considers it, and carries it at arm's length to a quieter spot, like a guest shown to a room.",
	},
	["cls.hunter.muse.w32.kindred.007"] = {
		"The toad sits where it likes, eats what passes and looks let down by everyone. There are worse ways to grow old.",
		"I have a soft spot for toads. Not one of them has ever tried to be charming.",
	},
	["cls.hunter.muse.w32.kindred.008"] = {
		"Ears on a horse, tail on a cat, the whole spine on a bear. Every creature wears its mood somewhere; the knack is knowing where to look.",
		"Beasts sulk, you know. A dog does it with its back, a horse with its hip, and a parrot with a whole vocabulary.",
		"They have good days and foul ones, the same as anybody. Nobody writes it down, so each new stable hand finds out by being kicked.",
	},
	["cls.hunter.muse.w32.kindred.009"] = {
		"A kodo remembers who packed it too heavy. It says nothing for months, and then, one fine day, it takes a step back.",
		"Beware the grudge of anything that large and that slow. It's got all the time it needs, and it only needs to lean.",
	},
	["cls.hunter.muse.w32.kindred.010"] = {
		"Sparrows bicker from one end of the day to the other and then squeeze up on the same branch. I know families that can't manage it.",
		"Forty sparrows in a hedge, all shouting, none leaving. If that's a quarrel, it's a happy one.",
	},
	["cls.hunter.muse.w32.kindred.011"] = {
		"Say what you like about fleas, they never ask who your father was. King, beggar, dog: all supper.",
		"The flea is the only creature that treats a king and his dog exactly alike.",
	},
	["cls.hunter.muse.w32.kindred.012"] = {
		"For a mouse, crossing a kitchen floor is a campaign. No banner, no songs, and it goes out for the next crumb regardless.",
		"Consider the mouse: everything that lives would like to eat it, and it still finds time to wash its whiskers.",
	},
	["cls.hunter.muse.w32.kindred.013"] = {
		"Swallows cross half the world and find the same beam over the same stable door. I've missed an inn from across the street.",
		"A swallow weighs less than a spoon and carries a whole map in there somewhere, down to the right nail in the right beam.",
	},
	["cls.hunter.muse.w32.kindred.014"] = {
		"Every great cat starts out by losing a fight to its own tail.",
		"A panther cub stalks a leaf, pounces, misses the leaf and falls off the log. And looks round at once to see who's watching.",
		"The terror of the jungle, at two months old, sneezes and frightens itself. I find that a great comfort.",
	},
	["cls.hunter.muse.w32.kindred.015"] = {
		"I've looked for the captain in a column of ants. There isn't one. Nobody tell the captains.",
		"An ant meets another, they touch, they part. Whatever news takes so little telling, I'd like to hear it.",
	},
	["cls.hunter.muse.w32.kindred.016"] = {
		"Pigs are cleverer than dogs, and they know it. Look one in the face if you doubt me.",
		"I never discuss plans in front of a pig. Call it a precaution.",
	},
	["cls.hunter.muse.w32.kindred.017"] = {
		"The owl owes its whole reputation to its eyebrows. Watch one try to swallow something too big for it.",
		"Wise as an owl, people say. I've seen an owl get stuck facing backward and pretend it was deliberate.",
	},
	["cls.hunter.muse.w32.kindred.018"] = {
		"Nobody toasts the buzzard. Bald, hunched, late to every feast, and without it the whole plain would stink.",
		"Buzzards: ugly manners, honest work. Worse creatures have made it into my good opinion.",
	},
	["cls.hunter.muse.w32.kindred.019"] = {
		"People hear hyenas and think something's funny. Most of that laughing is nerves, the low ones asking the high ones not to bite.",
		"I've met hyena laughter at fine tables. Somebody important makes a joke, and down the bench they all start.",
	},
	["cls.hunter.muse.w32.kindred.020"] = {
		"finds a wisp of down caught in a seam, lets it go, and watches it all the way to the ground.",
		"picks a bit of down off one sleeve and blows it upward, keeping it aloft for three breaths before losing interest.",
		"holds a speck of down between two fingers, seems to wonder which bird is missing it, and tucks it away.",
	},
	["cls.hunter.muse.w32.kindred.021"] = {
		"lets an insect cross the back of one hand, and keeps the rest of {g:himself|herself} still until the journey's over.",
		"turns one hand over slowly so that the insect on it never has to walk upside down.",
	},
	["cls.hunter.muse.w32.kindred.022"] = {
		"Geese pair for life. When one is gone, the other goes on leaving a gap beside it in the flock, and the flock lets it.",
		"They say a widowed swan will still build the nest. I wish I hadn't been told that.",
	},
	["cls.hunter.muse.w32.kindred.023"] = {
		"Hens have a first, a last, and a long dispute in between. Put in one new hen and the whole question is reopened.",
		"I spent a while watching a henhouse at feeding. It explained the court of every king I've heard of.",
		"Who pecks whom: that's all the law there is in a coop, and not one of them has ever asked to see it written.",
	},
	["cls.hunter.muse.w32.kindred.024"] = {
		"An old wolf with worn teeth, still fat. Somebody in that pack is leaving the soft pieces. I'd give a lot to know who.",
		"Frail things don't live long alone. When you come across a lame old beast with a glossy coat, it has friends.",
	},
	["cls.hunter.muse.w32.kindred.025"] = {
		"Trouble comes, and the turtle goes indoors. People laugh at that, and then pay good coin for a door with a lock.",
		"A turtle is never away from home and never gets a visitor. There are days when that sounds like wisdom.",
	},
	["cls.hunter.muse.w32.kindred.026"] = {
		"Ask the gull and it never stole your supper. You were holding it up in the air. What was it meant to think?",
		"Nothing on land or sea looks as innocent as a gull with your bread in it.",
		"Never turn your back on a gull. It's got nothing to lose and no shame to slow it down.",
	},
	["cls.hunter.muse.w32.kindred.027"] = {
		"Raptors learn a latch by watching you open it. What else they've learned by watching, I'd sooner not know.",
		"If a raptor tilts its head at you, it's taking notes. Change your habits.",
	},
	["cls.hunter.muse.w32.kindred.028"] = {
		"A bear with its back against rough bark and its eyes shut. No king on any throne has looked that pleased.",
		"To be a bear, with an itch, and to have found the right tree. I could hardly improve on it.",
	},
	["cls.hunter.muse.w32.kindred.029"] = {
		"The plover drags a perfectly good wing to lead you off its eggs. Best liar I know of, with the best reason.",
		"So small a bird, and it will limp right past a fox's nose, shamming, to save four eggs. Who thinks of such a thing first?",
	},
	["cls.hunter.muse.w32.kindred.030"] = {
		"Half the oaks standing owe their lives to a squirrel with a bad memory.",
		"Squirrels bury more than they ever find. I've got pockets like that.",
	},
	["cls.hunter.muse.w32.kindred.031"] = {
		"drums two fingers in small, quick beats, like the wings of something that can't decide whether to fly.",
		"hooks both thumbs together, spreads the hands into a bird, gives it two flaps and puts it away.",
		"sketches the line of a wing in the air with one finger, corrects the tip, and lets it go.",
	},
	["cls.hunter.muse.w32.kindred.032"] = {
		"gives a low rumble at nobody in particular, like a bear turned over in its sleep.",
		"makes a small, offended snort, the kind a pony keeps for puddles.",
		"grumbles something without words in it, which any badger would have understood.",
	},
	["cls.hunter.muse.w32.kindred.033"] = {
		"presses a fingertip down four times and adds a pad below, a neat little paw print, then wipes it out with a sleeve.",
		"walks two fingers along one forearm with a limp, stops, and tries the limp on the other side.",
		"taps out a gait with the fingertips, walk, trot, something lame, and frowns until the lame one comes out right.",
	},
	["cls.hunter.muse.w32.kindred.034"] = {
		"hunches down into the collar and fluffs up like a sparrow on a cold perch, all but the beak.",
		"settles in three small shuffles, turning a little each time, as a hen does before she's satisfied.",
	},
	["cls.hunter.muse.w32.kindred.035"] = {
		"Folk bar the door when wolves howl. Mostly it's a roll call: who's here, who's late, who's brought nothing.",
		"I've listened hard to a pack singing. There's always one that comes in off the note, and they never throw that one out.",
	},
	["cls.hunter.muse.w32.kindred.036"] = {
		"Sailors tell of a parrot that went on swearing in its dead master's voice. The crew cursed back at it, they say, and kept it fed.",
		"There's a tale in every port of a parrot that asks for someone who's drowned. I never know whether to laugh at that one.",
	},
	["cls.hunter.muse.w32.kindred.037"] = {
		"A goat tests a fence the way a merchant tests a price: every day, all along the line, with a pleasant face.",
		"If the goat is where you left it, count the goats.",
		"Build a fence that holds water and it might hold a goat, the herders say.",
	},
	["cls.hunter.muse.w32.kindred.038"] = {
		"Beekeepers say you have to tell the bees: births, weddings, a death in the house. Leave them out and they take offense and go.",
		"There's a custom of knocking on the hive before giving it bad news. I find that better mannered than most heralds.",
	},
	["cls.hunter.muse.w32.kindred.039"] = {
		"I've tried to find something kind to say about wasps. They're punctual at meals.",
		"Bees have a cause. Wasps just have the sting and the spare time.",
	},
	["cls.hunter.muse.w32.kindred.040"] = {
		"Ever looked a fish in the face? It's just been told the price of something.",
		"Trout hold grudges. I can't prove it, but there's one that would back me up.",
	},
	["cls.hunter.muse.w32.kindred.041"] = {
		"When every throne in this world has gone to dust, a cockroach will walk across the dust and look for crumbs.",
		"Everyone stamps on the cockroach and nobody asks how it manages.",
	},
	["cls.hunter.muse.w32.kindred.042"] = {
		"Don't take it personally. The ram greets everybody like that.",
		"Rams settle things with one good knock of the heads, then go back to the same patch of grass. Councils take longer.",
	},
	["cls.hunter.muse.w32.kindred.043"] = {
		"Dogs run in their sleep, paws going, chasing something. I'd like to know if they ever catch it.",
		"A sleeping dog whimpers and you want to wake it, and you want to leave it be. What if it was winning?",
		"Do hares dream of the fox? Do foxes dream of the hare, and do they ever meet in there?",
	},
	["cls.hunter.muse.w32.kindred.044"] = {
		"Cowherds say a cow has a best friend, and gives less milk when the two are parted. I haven't looked at a cow the same way since.",
		"Two horses in a field, head to tail, each keeping the flies off the other's face. Somebody ought to put that on a banner.",
	},
	["cls.hunter.muse.w32.larder.001"] = {
		"Salt buys time. A fistful of it turns three days of meat into three weeks.",
		"I'll haggle over boots, over soap, over a bed. Over salt I only pretend to, and the seller can tell.",
	},
	["cls.hunter.muse.w32.larder.002"] = {
		"Fruitwood makes sweet smoke, oak makes honest smoke, and pine makes supper taste like a roof repair.",
		"Never smoke meat over anything that weeps resin. It keeps well enough, and then nobody wants to eat it.",
	},
	["cls.hunter.muse.w32.larder.003"] = {
		"Bend the strip. If it folds, wait. If it snaps, too late. If it cracks and holds, pack it.",
		"Dried meat should crack like old leather and hang on by a few threads. Short of that it's only meat going bad slowly.",
		"How dry is dry? My fingers know. My mouth has never managed to put it in words.",
	},
	["cls.hunter.muse.w32.larder.004"] = {
		"Dried meat isn't tough, it's loyal. One bite will stay with you for miles.",
		"You don't eat dried meat so much as argue with it, and the meat usually wins.",
	},
	["cls.hunter.muse.w32.larder.005"] = {
		"gnaws at the corner of something dry and salted, in no hurry to learn which animal it was.",
		"tucks a scrap of dried meat into one cheek and leaves it there to soften.",
	},
	["cls.hunter.muse.w32.larder.006"] = {
		"A new waterskin makes everything taste of goat. Give it a month and everything tastes of waterskin.",
		"Goat, then pitch, then goat: so goes the first week with a new skin. After that the tongue gives up complaining.",
	},
	["cls.hunter.muse.w32.larder.007"] = {
		"Half-full skins slosh. I squeeze the air out before I stop them, and the water travels with its mouth shut.",
		"Water talks if there's room in the skin to talk in. So: fill it, press it flat, then the stopper.",
	},
	["cls.hunter.muse.w32.larder.008"] = {
		"Drink when there's plenty, not when there's need. A belly is the one waterskin that never chafes the shoulder.",
		"The cheapest way to carry water is to have drunk it already.",
	},
	["cls.hunter.muse.w32.larder.009"] = {
		"weighs the waterskin in one hand, listens to it, and gives it a small approving shake.",
		"runs a thumb along the seam of the waterskin and looks to see if the thumb came away damp.",
		"presses the stopper of the waterskin home with the heel of one hand, then checks it anyway.",
	},
	["cls.hunter.muse.w32.larder.010"] = {
		"Dry sticks no thicker than a finger. That's a fire that cooks a meal and tells nobody about it.",
		"For a fire that keeps its mouth shut: small wood, dead wood, bark off. Bark is where the smoke lives.",
	},
	["cls.hunter.muse.w32.larder.011"] = {
		"Two holes and a tunnel between: the fire sits in one and breathes through the other. From ten paces it's a warm smell and no more.",
		"Put a fire in a pit and give it a second pit to breathe from. It burns hot, eats little and keeps its head down.",
	},
	["cls.hunter.muse.w32.larder.012"] = {
		"A big fire cooks your face and leaves your supper raw.",
		"You want to be seen from the next valley? Then by all means, put more wood on.",
		"Small fire, close pot. Big fire, sad story.",
	},
	["cls.hunter.muse.w32.larder.013"] = {
		"Smoke gives you away to anything with eyes, frying onions to everything else. Cold suppers are dull and very discreet.",
		"I've a soft spot for onions, and onions have no sense of discretion. Where it matters, I eat cold.",
	},
	["cls.hunter.muse.w32.larder.014"] = {
		"Liver first, it won't travel. Then the soft cuts. The haunch can wait for the salt, it's a patient sort of meat.",
		"Meat has an order to it: what spoils soonest gets eaten soonest. The best cut often has to stand in line.",
	},
	["cls.hunter.muse.w32.larder.015"] = {
		"Crack the bones, simmer them, skim, forget about them. The best of an animal is inside what most cooks throw to the dogs.",
		"Marrow on hard bread: that's what rich people think they're eating when they pay for butter.",
	},
	["cls.hunter.muse.w32.larder.016"] = {
		"Anybody swapping bread for dried venison? Even the hard heel of the loaf. I have plans for it.",
		"Bread for meat? I'm long on one and I dream about the other.",
	},
	["cls.hunter.muse.w32.larder.017"] = {
		"What I miss is crust. Everything I carry bends, chews or crumbles. Nothing in my pack goes crunch.",
		"Fresh bread doesn't keep, doesn't pack and doesn't forgive being sat on. I think about it more than is decent.",
		"Some long for company, or a feather bed. My weakness is a warm loaf and somebody else having kneaded it.",
	},
	["cls.hunter.muse.w32.larder.018"] = {
		"I know four dishes. Three of them are stew, and the fourth is what happens when I forget the stew.",
		"My cooking has two flavors: salted, and I forgot the salt.",
	},
	["cls.hunter.muse.w32.larder.019"] = {
		"My stew? Don't ask it questions and it won't give you answers.",
		"What goes in my pot? Whatever's about to spoil. That's called a recipe.",
		"If it floats, eat it. If it sinks, it's meat, so eat that too.",
	},
	["cls.hunter.muse.w32.larder.020"] = {
		"sniffs at a wrapped bundle from the pack, considers, sniffs once more and puts it at the top of the pile to be eaten soon.",
		"unwraps a corner of cheese, pares off something green with great care, and wraps up the rest.",
	},
	["cls.hunter.muse.w32.larder.021"] = {
		"Mold on cheese, cut it off. Mold on bread, let the bread go. Mold on meat, let go of the cloth it came in, too.",
		"Cheese forgives a little green. Bread doesn't, because the rot runs through it before it ever shows.",
	},
	["cls.hunter.muse.w32.larder.022"] = {
		"Weevils in the flour. Cooks call it a disaster. Trappers call it flour that brought its own meat.",
		"There's a saying among trappers about weevils: shut your eyes and it's a raisin. The trappers have never met a raisin, I think.",
	},
	["cls.hunter.muse.w32.larder.023"] = {
		"Smoking meat is slow work and you can't push it. More fire only cooks the outside and lies to you about the middle.",
		"A smoke rack wants a low, sulky fire, the kind you'd be ashamed of anywhere else.",
	},
	["cls.hunter.muse.w32.larder.024"] = {
		"Enough salt in the brine and an egg floats. Sailors swear by the egg. Carrying an egg around to prove it is another matter.",
		"When an egg will float in the brine, sailors say, you've salted enough. They never say what to do when you've eaten the egg.",
	},
	["cls.hunter.muse.w32.larder.025"] = {
		"You throw fat away? That's your boots greased, your lamp lit and your breakfast fried.",
		"Anyone about to pour good grease on the ground, see me first. I have a jar.",
	},
	["cls.hunter.muse.w32.larder.026"] = {
		"Meat I let spoil is the worst sort of debt. Nobody comes to collect it, and I keep turning out my pockets all the same.",
		"Some throw away a spoiled joint and think of the coin. I think of it walking about.",
	},
	["cls.hunter.muse.w32.larder.027"] = {
		"Flint, steel, a scrap of charred cloth in a tin. I'd sooner lose my purse than that tin.",
		"Tinder has its own pocket, close to the skin, where it stays dry. Money gets whatever pocket is left.",
	},
	["cls.hunter.muse.w32.larder.028"] = {
		"takes out a small tinderbox, opens it, finds everything in its place and shuts it with a click.",
		"turns a worn bit of flint between two fingers, the way another might worry at a coin.",
	},
	["cls.hunter.muse.w32.larder.029"] = {
		"Pounded dried meat, melted fat, a few berries. It looks like a mistake and it keeps for a year.",
		"Trail cake: meat beaten to dust, bound with fat. Ugly, heavy, nearly immortal. I know people like that.",
	},
	["cls.hunter.muse.w32.larder.030"] = {
		"Cooking for one is mostly washing. You make the meal, you eat the meal, and the pot waits there looking at you.",
		"One spoon, one bowl, no one to blame for the taste. There are worse arrangements.",
		"I eat straight from the pot. A plate is something you carry so that somebody else will think well of you.",
	},
	["cls.hunter.muse.w32.larder.031"] = {
		"shakes the crumbs out of a cloth into one palm and eats them with complete seriousness.",
		"finds one last crumb in a fold of {g:his|her} sleeve, looks around, and makes it disappear.",
	},
	["cls.hunter.muse.w32.larder.032"] = {
		"licks a fingertip, touches it to the salt pouch, tastes, and ties the pouch twice.",
		"pats the place where the salt is kept, drier and better wrapped than anything else {g:he|she} owns.",
	},
	["cls.hunter.muse.w32.larder.033"] = {
		"Hard bread has three uses: food, hammer, and something to sit on. Soak it for the first.",
		"They bake hard bread to last a siege. I sometimes think it's the siege that ought to worry.",
	},
	["cls.hunter.muse.w32.larder.034"] = {
		"Beans need half a day of soaking, so I soak them while I walk. Supper gets ready in there without any help from me.",
		"A jar of beans and water, lid tight, riding in the pack. By the time I stop, half the cooking is done.",
	},
	["cls.hunter.muse.w32.larder.035"] = {
		"I'll cook or I'll wash. Whoever wants both from me can eat raw turnips.",
		"One rule at my pot: complain about the salt and the next meal is yours to cook.",
		"I always cook enough for two, if one of the two isn't very hungry.",
	},
	["cls.hunter.muse.w32.larder.036"] = {
		"Flies know about a kill before its neighbors do. Pepper on the cut side, a cloth over it, and quick about it.",
		"The war over fresh meat isn't with wolves. It's with flies, and I have pepper and smoke and they have all day.",
	},
	["cls.hunter.muse.w32.larder.037"] = {
		"Every inn has its own idea of soup, and each of them will tell you the rest have it wrong. I try not to take sides with my mouth full.",
		"You learn a place by its soup. Thin means a hard year; thick with one thing means there's too much of that thing.",
	},
	["cls.hunter.muse.w32.larder.038"] = {
		"Alone, I'm a careful cook. Let one person watch me and I burn it.",
		"Nothing burns a supper like someone saying how good it smells.",
	},
	["cls.hunter.muse.w32.larder.039"] = {
		"When you buy flour by the pound, don't watch the scale. Watch the thumb.",
		"I carry what I buy, so I know what a pound feels like. It's surprising how many scales don't.",
		"A merchant who won't let me pick up the sack has already told me what it weighs.",
	},
	["cls.hunter.muse.w32.larder.040"] = {
		"Coin won't buy supper from somebody three days out from a shop. A twist of salt will, or a spare needle, or dry socks.",
		"For trading on the road I carry small things everybody runs out of. Nobody ever ran out of gold buttons.",
		"Out of reach of shops the money changes: salt is silver, dry tinder is gold.",
	},
	["cls.hunter.muse.w32.larder.041"] = {
		"There's a moment when fat starts to hiss and the whole day sits down. I'd eat badly for the sake of that sound.",
		"Give me the hiss of a pan. The eating, after that, is almost a formality.",
	},
	["cls.hunter.muse.w32.larder.042"] = {
		"scratches at a black spot of burnt supper on the cooking pot with a thumbnail, and loses.",
		"tilts the little cooking pot, finds a dent that may or may not be new, and presses it with a knuckle.",
	},
	["cls.hunter.muse.w32.larder.043"] = {
		"Hunger is a liar with good manners. The first hour it asks, the second it pleads, and after that it starts telling me bark is food.",
		"I can tell real hunger from the bored kind. The bored kind wants cheese. The real one would eat the rind, and the cloth.",
	},
	["cls.hunter.muse.w32.larder.044"] = {
		"My emergency ration is sealed with wax, and I've sworn not to touch it. I check on it far too often for somebody who's sworn.",
		"At the very bottom there's a wrapped honey cake for the worst day of all. I keep asking myself if this one qualifies.",
	},
	["cls.hunter.muse.w32.larder.045"] = {
		"Mice can smell cheese through leather, cloth, wax and my good opinion of myself.",
		"I respect the mouse. It carries nothing, plans nothing, and eats my biscuits.",
		"Hang the food high and the squirrels have it. Bury it and something digs. I've settled on sharing unwillingly.",
	},
	["cls.hunter.muse.w32.larder.046"] = {
		"breaks a biscuit in two, compares the halves, and puts the larger one away for later.",
		"knocks a piece of hard bread against a knuckle, listens to it, and decides it can keep a while longer.",
		"turns a wrinkled apple round and round, looking for the good side.",
	},
	["cls.hunter.muse.w32.larder.047"] = {
		"My cooking tastes better shared. Alone, I notice what's in it.",
		"Eat before you decide anything. Half the bad plans I've heard were only hunger talking.",
	},
	["cls.hunter.muse.w32.larder.048"] = {
		"breathes in over an empty spice tin, eyes half closed, and puts the lid back on quickly.",
		"lifts {g:his|her} nose toward some smell of cooking, real or remembered, and swallows.",
	},
	["cls.hunter.muse.w32.larder.049"] = {
		"Pepper costs more than my hat. I count the grains out, and then I sneeze and that's a week's wages.",
		"Spices are how merchants get paid for a smell. And I pay, every time, because plain boar is very plain.",
		"What does saffron taste of? Being poor, mostly.",
	},
	["cls.hunter.muse.w32.larder.050"] = {
		"Never trust a wet stone near a fire. It sulks, then it bursts, and there goes the soup.",
		"Keep the stones from the riverbed out of your fire. They hold water, and they hold it against you.",
	},
	["cls.hunter.muse.w32.larder.051"] = {
		"wipes a spoon on one sleeve, inspects both the spoon and the sleeve, and wipes the spoon on the other.",
		"scours an already clean bowl with one corner of {g:his|her} cloak, mind plainly elsewhere.",
		"rinses {g:his|her} mouth with one small sip and swallows it, careful not to lose a drop.",
	},
	["cls.hunter.muse.w32.larder.052"] = {
		"One big animal and one small appetite: that's the sum that never comes out. So I salt, I trade, I give away, and I walk slower.",
		"When there's more meat than mouths, somebody nearby is always hungrier than I am. It only takes asking.",
	},
	["cls.hunter.muse.w32.larder.053"] = {
		"chews slowly, stops, and removes from between {g:his|her} teeth something that is definitely not meat.",
		"picks at {g:his|her} teeth with a splinter of bone and gives the matter full attention.",
	},
	["cls.hunter.muse.w32.larder.054"] = {
		"Boar every day? Not at all. Some days it's boar with an onion.",
		"Roast boar, boar stew, cold boar. One day I'll open an inn and nobody will come.",
		"If I ever get rich, I'll only eat things that never chased me.",
	},
	["cls.hunter.muse.w32.larder.055"] = {
		"presses a wrapped piece of meat between finger and thumb, and seems to read in it how many more days it has.",
		"frees one long crystal of salt from a seam and lets it melt on {g:his|her} tongue.",
		"murmurs a recipe under {g:his|her} breath, then crosses out most of it with one finger in the air.",
	},
	["cls.hunter.muse.w32.larder.056"] = {
		"What do people put in their stew? I mean it. I keep throwing in the same three things.",
		"Whoever bakes good bread ought to be told so more often. I'd do it, but I'd sound hungry.",
	},
	["cls.hunter.muse.w32.larder.057"] = {
		"smells {g:his|her} own sleeve, finds old smoke in it, and doesn't seem to mind.",
		"rubs a greasy fingertip along the back of one hand until the skin shines, wasting none of it.",
	},
	["cls.hunter.muse.w32.lore.001"] = {
		"Where the trees thin out and the grass begins, everybody has business: shelter on one side, supper on the other.",
		"Give me the seam between two kinds of ground over the middle of either. The middle is mostly scenery.",
	},
	["cls.hunter.muse.w32.lore.002"] = {
		"Whoever draws a map with a straight river has never got their feet wet in one.",
		"I trust a map more when it has a stain on it. At least somebody took it outdoors.",
		"On paper, a marsh is six little tufts of ink. Nobody ever lost a boot in six tufts of ink.",
	},
	["cls.hunter.muse.w32.lore.003"] = {
		"When a ford is named after a broken leg, I go and look for the other ford.",
		"Pretty place names come from people selling land. The ugly ones come from whoever fell in.",
	},
	["cls.hunter.muse.w32.lore.004"] = {
		"Two villages on either side of a hill will give it two names, and each will swear the other has it wrong.",
		"The same river can change its name three times before the sea and never seem to notice.",
		"Ask for a hill by the name they use in the next valley, and people look at you as if you'd insulted the soup.",
	},
	["cls.hunter.muse.w32.lore.005"] = {
		"Deer lay better roads than engineers do. They have no grand design to defend, only tired legs.",
		"A path beaten by hooves goes around the hill. A path thought up by a clever person goes over it, and gets used once.",
	},
	["cls.hunter.muse.w32.lore.006"] = {
		"Every trail is two trails. I turn around now and then to learn the face of the second one.",
		"Going out, it pays to look over your shoulder often. The way back wears other clothes.",
		"The turning that was plain as a door on the way out is a wall of bushes on the way back. So I memorize its back, too.",
	},
	["cls.hunter.muse.w32.lore.007"] = {
		"First rule when you're lost: sit down. Walking faster only gets you lost somewhere worse.",
		"Lost the way? Go back to the last place you were sure of. It hasn't moved.",
	},
	["cls.hunter.muse.w32.lore.008"] = {
		"In the lean months you can see the bones of a valley: every ditch, every old wall. Learn it then, and no leaf can fool you later.",
		"A valley in full leaf and the same valley bare are two places that happen to share a river.",
	},
	["cls.hunter.muse.w32.lore.009"] = {
		"Dead grass caught in a branch, well above your head, tells you how tall the river gets when it's angry.",
		"Never mind how meek the stream looks. Find the line of dried weed on the bank, and sleep higher than that.",
	},
	["cls.hunter.muse.w32.lore.010"] = {
		"Water can't keep a secret. One green line across brown country and it's given itself away.",
		"In dry country I look for whatever's a little too green. Something down there is drinking.",
	},
	["cls.hunter.muse.w32.lore.011"] = {
		"A clear pool without a single print around it worries me more than a muddy one trampled flat.",
		"If nothing drinks there, neither do I. On the subject of wells, four-legged customers are rarely wrong.",
		"Pretty water, clean banks, not one footprint. Somebody knows something about that kind of pool, and I'd like to be told.",
	},
	["cls.hunter.muse.w32.lore.012"] = {
		"draws a crooked river across one palm with a fingertip, gives it two streams, and rubs the whole thing out.",
		"lays out a bit of country on the nearest flat surface: two pebbles for the hills, a thumbnail for the pass.",
	},
	["cls.hunter.muse.w32.lore.013"] = {
		"opens a creased map, turns it one way, then the other, and shuts it with a small snort.",
		"loses a brief and silent struggle with a map that won't go back into its folds.",
		"holds a map at arm's length, then very close, and finally turns it over in case the back knows more.",
	},
	["cls.hunter.muse.w32.lore.014"] = {
		"strikes out a line on a map, writes something tiny beside it, and looks rather pleased.",
		"adds a small cross at the edge of a map, just where the mapmaker had settled for a sea monster.",
	},
	["cls.hunter.muse.w32.lore.015"] = {
		"A blank space on a map means the mapmaker got hungry and turned back.",
		"I like the empty bits on maps. It's the only part nobody got wrong.",
	},
	["cls.hunter.muse.w32.lore.016"] = {
		"runs a thumb along the grain of a piece of wood, slowly, as one might follow a valley on a map.",
		"follows a crack in the nearest surface with {g:his|her} eyes, all its bends and branches, as if hunting for the ford.",
	},
	["cls.hunter.muse.w32.lore.017"] = {
		"murmurs a list of fords under {g:his|her} breath, gets stuck on the fourth, and starts over.",
		"recites place names in a low voice, one after the next, like beads sliding along a cord.",
		"says the name of some far-off village aloud, tries it with the weight on the other end, and shrugs at both.",
	},
	["cls.hunter.muse.w32.lore.018"] = {
		"To learn a country, ask whoever goes looking for the lost goats. No king has seen as much of his own kingdom.",
		"The goatherd, the midwife, the one who carries the letters: those three know every shortcut there is, and which ones flood.",
	},
	["cls.hunter.muse.w32.lore.019"] = {
		"A shortcut is a long road that hasn't introduced itself.",
		"If it really were a shortcut, it would have wheel ruts in it.",
		"Every shortcut I hear about ends with the words: and then you climb a bit.",
	},
	["cls.hunter.muse.w32.lore.020"] = {
		"Nettles in a neat square, an apple tree that belongs to nobody: there was a house there once.",
		"People leave; their herbs stay. Where mint runs wild in the middle of nowhere, somebody used to have a kitchen.",
	},
	["cls.hunter.muse.w32.lore.021"] = {
		"An abandoned road never dies entirely. The grass grows shorter over it, and hares take it where the carts used to go.",
		"Some roads outlive the town they led to, and go on delivering travelers to nobody.",
	},
	["cls.hunter.muse.w32.lore.022"] = {
		"Who was the first to look at a perfectly respectable hill and decide it was a sleeping pig?",
		"Half the peaks on any map are named after noses. Somebody climbs all that way and thinks of an uncle.",
	},
	["cls.hunter.muse.w32.lore.023"] = {
		"Years of walking, and I still collect valleys the way other people collect spoons.",
		"After all these years I know more fords than faces, and I'm better at greeting the fords.",
	},
	["cls.hunter.muse.w32.lore.024"] = {
		"Moss only grows on the north side, they say. Moss grows where it likes.",
		"Anyone who steers by moss deserves wherever the moss sends them.",
		"Go and check a mossy boulder. You'll find it has north all the way around.",
	},
	["cls.hunter.muse.w32.lore.025"] = {
		"I'd rather walk just below a ridge than along the top. Up there you see everything, and everything returns the favor.",
		"Keep off the skyline, scouts say, unless you've come to be admired.",
	},
	["cls.hunter.muse.w32.lore.026"] = {
		"Cross where the river's wide and chattering. Narrow and quiet means deep.",
		"Noisy water is shallow water. Same as people, only wetter.",
	},
	["cls.hunter.muse.w32.lore.027"] = {
		"Just over the hill, they tell you. Nobody who lives in hills ever says which hill.",
		"Every country has its own mile. The friendlier the people, the longer it gets.",
	},
	["cls.hunter.muse.w32.lore.028"] = {
		"takes a pebble from a pocket, considers its color, and puts it back like a coin from some distant realm.",
		"weighs two small stones in one palm, a smooth one and a sharp one, and keeps the smooth.",
	},
	["cls.hunter.muse.w32.lore.029"] = {
		"points at nothing with a steady finger, mutters a direction, and makes a quarter turn to check it.",
		"shuts both eyes, turns slowly on the spot, then looks to see whether the guess was right.",
	},
	["cls.hunter.muse.w32.lore.030"] = {
		"Rushes mean wet to the ankle, cattails wet to the knee, and a smooth little lawn means goodbye.",
		"In a swamp, the flattest and prettiest green is the part with no bottom.",
	},
	["cls.hunter.muse.w32.lore.031"] = {
		"Burned land looks finished. Then come the shoots, then the hares, then everyone with a taste for hare.",
		"One season after a fire, half the grazers in the country are out eating on the black ground.",
	},
	["cls.hunter.muse.w32.lore.032"] = {
		"The day the grain is cut, a whole town of mice loses its roof. Owls know the date better than the farmer does.",
		"Harvest is a feast or an eviction. It depends how tall you are.",
	},
	["cls.hunter.muse.w32.lore.033"] = {
		"Don't ask me how far. Ask me how steep.",
		"Miles mean nothing uphill. Count in rests and swear words.",
	},
	["cls.hunter.muse.w32.lore.034"] = {
		"Never take a cow for a landmark. It sounds obvious, until the turning is there and the cow isn't.",
		"A good landmark is ugly, alone, and too heavy to steal.",
		"Turn left at the big oak, people tell you, and it's an oak wood. They're very trusting about oaks.",
	},
	["cls.hunter.muse.w32.lore.035"] = {
		"Somebody stacks three stones at a fork and walks on. Strangers trust them for generations, and there's no name on it.",
		"A little heap of stones at a crossroads is about the politest thing one stranger can say to the next.",
	},
	["cls.hunter.muse.w32.lore.036"] = {
		"Beavers stop a brook, and soon there's a pond, then ducks, then somebody who came for the ducks. All of it done with teeth.",
		"Two beavers can ruin a map faster than any mapmaker can draw one.",
	},
	["cls.hunter.muse.w32.lore.037"] = {
		"makes a fist and counts the knuckles like peaks, stopping at the gap between the first and the second.",
		"raises a loose fist to eye level and studies its ridges, valley by valley.",
	},
	["cls.hunter.muse.w32.lore.038"] = {
		"I keep places better than people. I could draw you the bend of a river, but not the face of the ferryman.",
		"My head is full of gullies. No wonder names fall into them.",
	},
	["cls.hunter.muse.w32.lore.039"] = {
		"Show me the wolf that ever stopped at a border. And it's such a nice thick line on the map.",
		"Kings draw borders. Geese fly over them and leave their opinion.",
	},
	["cls.hunter.muse.w32.lore.040"] = {
		"Some herders claim every valley has one spot where all the animals keep the peace. They never agree on where, which is probably wise.",
		"There are tales of a spring where wolf and lamb drink side by side. The tales never say who arrives thirsty and who arrives hungry.",
	},
	["cls.hunter.muse.w32.lore.041"] = {
		"I'd like to follow a river from its first trickle to the sea, with no reason to give and nobody expecting me.",
		"It must be strange to be the spring of some great river: all that noise downstream, and you a wet patch under a stone.",
		"One for the list of things to do with no excuse: find out where a big river starts, and step over it.",
	},
	["cls.hunter.muse.w32.lore.042"] = {
		"slides a knotted cord through {g:his|her} fingers, pausing at each knot as if it were a stop on a road.",
		"ties a small knot in a bit of cord, says the name of a bridge, and tests that the knot, at least, will hold.",
	},
	["cls.hunter.muse.w32.lore.043"] = {
		"studies where the ground is most worn, and seems to learn who passes there and which way they turn.",
		"looks down before looking around, following the paths other feet have made.",
	},
	["cls.hunter.muse.w32.lore.044"] = {
		"describes a valley in the air with both hands, one slope steep and one gentle, for nobody in particular.",
		"shapes a hill with one hand and sends two fingers of the other walking around it, the long way.",
		"tilts a flat hand until the slope looks right, then winces as if the legs had been asked to climb it.",
	},
	["cls.hunter.muse.w32.lore.045"] = {
		"spills a few drops of water and watches which way they choose to run.",
		"follows a trickle of spilled water with one fingertip until it finds the low corner, as water will.",
	},
	["cls.hunter.muse.w32.lore.046"] = {
		"New country? Find out three things: where it floods, who's in charge, and what bites.",
		"In strange country, eat what you brought, touch nothing, and be nice to the ferryman.",
	},
	["cls.hunter.muse.w32.lore.047"] = {
		"There are two kinds of swamp: the ones that smell, and the ones you're in too deep to notice.",
		"A swamp is a lake that couldn't make up its mind.",
		"Nobody passes through a swamp on the way to somewhere. People just end up in one.",
	},
	["cls.hunter.muse.w32.lore.048"] = {
		"walks two fingers along one forearm as if along a river road, and stops short of the elbow, where the bridge must be out.",
		"marks a spot on the back of one hand with a fingernail, considers it, and moves it a little to the left.",
	},
	["cls.hunter.muse.w32.lore.049"] = {
		"If willows grow along a dry ditch, dig there. If a goblin tells you to dig there, dig somewhere else.",
		"Willows know where the water is. Well-diggers know where the money is.",
	},
	["cls.hunter.muse.w32.mark.001"] = {
		"Two stones, one on top of the other, can be an accident. Three is somebody talking.",
		"Nature drops stones in heaps, but it never sorts them by size. That's how I tell a marker from a mess.",
	},
	["cls.hunter.muse.w32.mark.002"] = {
		"Cut the mark at eye level, they tell you. Whose? A gnome and a tauren could follow one trail and never agree it was there.",
		"One mark at knee height for short folk, one up high for the tall. Everyone between can bend or stretch.",
	},
	["cls.hunter.muse.w32.mark.003"] = {
		"The cleverest sign I ever left was so clever that nobody found it, me included.",
		"A mark that no one understands is decoration.",
		"Whoever reads it will be cold, lost and in a hurry. Make the mark a little stupid.",
	},
	["cls.hunter.muse.w32.mark.004"] = {
		"A mark goes on speaking long after it has stopped being true. When the path closes, somebody ought to go and cross it out.",
		"How many old signs are still sending thirsty people to a well gone dry? Everyone makes marks. Who unmakes them?",
	},
	["cls.hunter.muse.w32.mark.005"] = {
		"Now and then I come across marks I can't read. The hand was careful, though, and that's already half a message.",
		"Every band has its own signs. A circle means camp to one and run to the next. I treat circles with respect.",
	},
	["cls.hunter.muse.w32.mark.006"] = {
		"If you set a snare, leave a sign for people. Rabbits can't read, so it costs you nothing.",
		"Tie a rag near the snare. The hare won't care, and somebody's ankle will thank you.",
	},
	["cls.hunter.muse.w32.mark.007"] = {
		"Chalk for an hour, a notch for a season, a heap of stones for whoever comes after that.",
		"I choose a mark by how long it has to last. Most of what I have to say is worth chalk.",
	},
	["cls.hunter.muse.w32.mark.008"] = {
		"I practice what I'm already good at, because it's pleasant. I should call it what it is: visiting friends.",
		"Whatever I've been avoiding is what I ought to practice. I know precisely what it is. I'm very busy.",
	},
	["cls.hunter.muse.w32.mark.009"] = {
		"Stop while the hands still want one more. Tired hands learn too, and what they learn is how to do it tired.",
		"Ten good tries, then put it down. The eleventh is vanity, and the twelfth is a bad habit being born.",
	},
	["cls.hunter.muse.w32.mark.010"] = {
		"Alone I manage it nine times in ten. With one person looking, six. With a child looking, don't ask.",
		"Skill is shy. Invite people to see it and it hides behind you.",
		"Somebody says: show me. And my thumbs forget whose they are.",
	},
	["cls.hunter.muse.w32.mark.011"] = {
		"One miss to the left is a mistake. Ten misses to the left are information.",
		"Misses scattered all about mean the hand is at fault. Misses all in one spot mean I'm wrong about something, and very consistent.",
	},
	["cls.hunter.muse.w32.mark.012"] = {
		"Bad light, soft ground, a gnat. I keep a list of excuses, sorted by how often they've worked.",
		"I never miss. Now and then I hit something nobody asked about.",
		"Bad workers blame their tools. Good ones do too, but quietly.",
	},
	["cls.hunter.muse.w32.mark.013"] = {
		"Steadiness lives in the elbows. Everybody stares at the hands.",
		"My hands tremble a little, as hands do. The craft is in trembling the same way each time.",
	},
	["cls.hunter.muse.w32.mark.014"] = {
		"Explain a thing you do without thinking, and watch it fall apart in your fingers.",
		"To find the hole in what you know, teach it to someone who asks why.",
		"Why that way? Because. A poor answer, and I'm still looking for the better one.",
	},
	["cls.hunter.muse.w32.mark.015"] = {
		"Show it once, slowly. Then shut up. The shutting up is the hard bit.",
		"Never tell a learner it's easy. If they fail, you've called them stupid. If they manage, you've called it nothing.",
	},
	["cls.hunter.muse.w32.mark.016"] = {
		"When somebody hits the mark for the first time, they look round to see who did it. I never tire of that face.",
		"There's a grin people make at their first clean hit, just before they remember to look modest.",
	},
	["cls.hunter.muse.w32.mark.017"] = {
		"A bad habit learned in a week takes a season to dig out, and it leaves the hole.",
		"My thumb does something it shouldn't. I know it, the thumb knows it, and so far the thumb is winning.",
	},
	["cls.hunter.muse.w32.mark.018"] = {
		"A strip of wet leather, knotted once. As it dries it pulls tighter than I ever could.",
		"That mend was only meant to last until the next town. I've stopped mentioning towns in front of it.",
		"Nothing lasts like a temporary repair. The proper ones know they're good and get lazy.",
	},
	["cls.hunter.muse.w32.mark.019"] = {
		"It's not pretty, and it won't fall off. I only promised one of those.",
		"Mended means it works. Handsome is a different price.",
	},
	["cls.hunter.muse.w32.mark.020"] = {
		"Cord, wax, awl, time. When one runs short, I use more of the next.",
		"First find what broke. Then find what broke it. Skip the second part and you'll mend the same thing every week.",
	},
	["cls.hunter.muse.w32.mark.021"] = {
		"Lock the elbow. Never lock the elbow. I've had both from excellent shots, on the same bench.",
		"Ask three craftsmen how to hold a knife and you'll get four grips and a quarrel.",
	},
	["cls.hunter.muse.w32.mark.022"] = {
		"Three small notches on the handle, so I'd know it in any heap. Nobody has ever tried to steal it. I'm slightly offended.",
		"I mark what's mine where a thief wouldn't look. The trouble is that afterward I don't look there either.",
	},
	["cls.hunter.muse.w32.mark.023"] = {
		"scratches a tiny sign with a thumbnail into the edge of a strap, studies it, and rubs it flat.",
		"draws three short lines on {g:his|her} own palm with a fingertip, as though rehearsing a message.",
	},
	["cls.hunter.muse.w32.mark.024"] = {
		"holds one hand out flat, watches the fingertips for a slow count of five, and closes it into a loose fist.",
		"opens and shuts each hand in turn, finger by finger, like someone checking the hinges of a gate.",
	},
	["cls.hunter.muse.w32.mark.025"] = {
		"goes through the motions of some small task with empty hands, gets one wrong, and starts from the top.",
		"rehearses a movement in the air, very slowly, then a shade less slowly.",
	},
	["cls.hunter.muse.w32.mark.026"] = {
		"One hand does all the work and the other holds things. I've begun giving the lazy one a turn. It sulks.",
		"What would I do if I hurt the good hand? I ask myself that over soup, with the spoon in the bad one. The soup suffers.",
	},
	["cls.hunter.muse.w32.mark.027"] = {
		"Never melt wax too near the fire. Everybody does it once. Some do it twice, and I won't say who.",
		"Every little burn on my fingers starts with the same words: I thought it was cold.",
	},
	["cls.hunter.muse.w32.mark.028"] = {
		"The first thing most snares catch is whoever made them. Sleeve, boot, pride, in that order.",
		"I have stood on one leg, held fast by a snare of my own making, and admired the workmanship.",
	},
	["cls.hunter.muse.w32.mark.029"] = {
		"Trick shots? No. Ask me for the same dull one fifty times.",
		"Anyone can do it once. Call me over when it's the fifth.",
	},
	["cls.hunter.muse.w32.mark.030"] = {
		"I practice from close up, closer than pride likes, and step back only when it gets dull.",
		"Start so near the mark that you can't fail. Then one pace back, and take back what you said about it being easy.",
	},
	["cls.hunter.muse.w32.mark.031"] = {
		"Good work goes unnoticed. People only ask who made it once it breaks.",
		"The highest praise I've heard in this trade is: huh.",
	},
	["cls.hunter.muse.w32.mark.032"] = {
		"Some hunters cut a notch for every kill. I'd sooner notch my blunders, but no handle is that long.",
		"I once found a stick full of notches. Days, debts or deer? The stick wasn't saying.",
	},
	["cls.hunter.muse.w32.mark.033"] = {
		"I leave signs for myself, too. The one who reads them is always more tired than the one who made them.",
		"There's a knot in my cord, put there to remind me of something. It's an excellent knot. I have no idea what it's for.",
	},
	["cls.hunter.muse.w32.mark.034"] = {
		"Following a stranger's marks is a kind of friendship. I'll never meet them, and I'm walking where they say.",
		"When a mark tells me to turn left, I think of whoever took off a glove to cut it. Then I turn left, and say thank you out loud.",
	},
	["cls.hunter.muse.w32.mark.035"] = {
		"Anyone who can leave a mark can leave a false one. I look at how it was cut before I look at what it says.",
		"Does the sign point toward something, or away from it? It's a question I tend to ask with one foot in the air.",
	},
	["cls.hunter.muse.w32.mark.036"] = {
		"lines up two small objects by eye, nudges one a hair to the left, and lets them be.",
		"squints past an upright thumb at something across the way, with one eye and then the other.",
	},
	["cls.hunter.muse.w32.mark.037"] = {
		"Do it slowly until you're bored. Then slower. After that, you may ask me about fast.",
		"Faster? It was wrong at that speed. Why would it be right at double?",
	},
	["cls.hunter.muse.w32.mark.038"] = {
		"After a heavy sack, no fine work for a while. The fingers are still carrying it.",
		"Nobody's hands are steady all day long. The thing to learn is which hour they keep for themselves.",
	},
	["cls.hunter.muse.w32.mark.039"] = {
		"Nobody knows as much about snares as someone who has set exactly one.",
		"Learn a little and you give advice. Learn more and you develop a cough whenever someone asks.",
	},
	["cls.hunter.muse.w32.mark.040"] = {
		"After all these years I still tie the first knot badly. The second one has the experience.",
		"Years of doing this, and my hands keep finding new ways to get it wrong. I've stopped taking it personally.",
	},
	["cls.hunter.muse.w32.mark.041"] = {
		"mutters the steps of some task, gets as far as the fourth, and frowns as if the fifth had moved.",
		"ticks off a list in a murmur: wax, thread, the small file. There's a long pause after the file.",
	},
	["cls.hunter.muse.w32.mark.042"] = {
		"explains something to nobody with two fingers and a thumb, then shakes {g:his|her} head at the explanation.",
		"demonstrates a knot to the empty air, using a cord that isn't there, and seems to find the pupil slow.",
	},
	["cls.hunter.muse.w32.mark.043"] = {
		"props an elbow against {g:his|her} ribs, shifts it by a finger's width, and tries how still the hand will go.",
		"puts weight on one foot, then the other, hunting for the stance that doesn't sway.",
	},
	["cls.hunter.muse.w32.mark.044"] = {
		"lines up three pebbles from a pouch on one palm, the largest pointing left, and tips them back in.",
		"traces a sign in the dust on one sleeve, reads it upside down, and brushes it away.",
	},
	["cls.hunter.muse.w32.pack.001"] = {
		"Every pack is packed three times: once with what I want, once with what I need, once with what I can lift.",
		"First I lay out everything. Then I put half of it back on the shelf. Then I sit on it, because half was still too much.",
	},
	["cls.hunter.muse.w32.pack.002"] = {
		"Heavy things high and against the spine. Put the pot at the bottom and it spends the whole road trying to sit you down.",
		"A badly balanced pack is like a drunk on your back: it leans where you don't want to go.",
		"Weight between the shoulder blades, soft things below, and nothing with corners anywhere near a kidney.",
	},
	["cls.hunter.muse.w32.pack.003"] = {
		"hitches the pack a finger's width higher and stands a little straighter for it.",
		"works a thumb under one strap, lets the shoulder breathe, then settles the load back where it was.",
		"shifts a strap off a sore spot and onto what will soon be the next one.",
	},
	["cls.hunter.muse.w32.pack.004"] = {
		"Two spoons. Why do I have two spoons? I'm one person. And yet the spoon I leave behind is the one I'd miss.",
		"I carry a spare of everything except the thing that breaks.",
	},
	["cls.hunter.muse.w32.pack.005"] = {
		"The list is short: edge, fire, water, salt, needle, dry shirt. Everything after that is comfort, and comfort weighs the most.",
		"If I had to run with six things, they'd be a knife, a flint, a skin of water, salt, a needle and a shirt. I've thought about the shirt a lot.",
	},
	["cls.hunter.muse.w32.pack.006"] = {
		"I make a list before I leave. It's an excellent list. It's always on the table when I need it.",
		"Never forget the list, people say. I don't forget it. I forget where I put it.",
	},
	["cls.hunter.muse.w32.pack.007"] = {
		"counts something off on {g:his|her} fingers, reaches the fourth, stops, and goes back to the thumb with a frown.",
		"murmurs a list under {g:his|her} breath, touching a pocket for every word, and comes out one pocket short.",
	},
	["cls.hunter.muse.w32.pack.008"] = {
		"The load changes over a journey. I set out carrying food and come back carrying hides, and somewhere in the middle comes one light day.",
		"For one day in every trip the food is nearly gone and the pack's nearly empty. That's the day I find out what my own back weighs.",
	},
	["cls.hunter.muse.w32.pack.009"] = {
		"A buckle that clinks gets a scrap of cloth around it. A second clink and it gets thrown out.",
		"Jump once before leaving. Whatever rattles gets wrapped, whatever still rattles gets left.",
		"Everything metal in my pack wears a rag. It looks like a small hospital in there.",
	},
	["cls.hunter.muse.w32.pack.010"] = {
		"gives the pack a short shake beside one ear, catches a faint clink, and starts looking for the culprit.",
		"bounces once on {g:his|her} heels, listens to what the straps have to say, and tucks one loose end away.",
	},
	["cls.hunter.muse.w32.pack.011"] = {
		"Things sink. Whatever I want lives at the bottom, and whatever I wanted last trip has floated to the top.",
		"There's some current inside a pack. The candle stub goes down, the one boot nail comes up, and no hand ever did it.",
		"How does sand get into a pouch that was never opened? I've stopped asking. I just empty it.",
	},
	["cls.hunter.muse.w32.pack.012"] = {
		"is in up to the elbow in {g:his|her} pack, gazing at nothing, feeling about for something that keeps moving.",
		"pulls out of the pack, in order, a rag, a spoon, a different rag, and gives up with dignity.",
		"finds in a side pocket a thing {g:he|she} had plainly stopped looking for, and puts it back where it will be lost.",
	},
	["cls.hunter.muse.w32.pack.013"] = {
		"Yes, it's heavy. No, you can't help. Last time somebody helped, I lost a frying pan.",
		"Want to carry it? Lift it first. Good. Now you see why I don't laugh much on hills.",
	},
	["cls.hunter.muse.w32.pack.014"] = {
		"There's a thing at the bottom that has no use at all. I've left it out a dozen times, and a dozen times I've gone back for it.",
		"Everyone carries one useless object, and it's the last one they'd sell. I won't say what mine is.",
	},
	["cls.hunter.muse.w32.pack.015"] = {
		"Show me what someone left out of their pack and I'll tell you how often they've been thirsty.",
		"New boots, a silk pillow, no water: that's a traveler who'll be borrowing by the second day.",
	},
	["cls.hunter.muse.w32.pack.016"] = {
		"Pack it, carry it up one flight of stairs, then unpack half. Stairs are honest that way.",
		"You won't need that. You won't need that either. That, you'll need, and you've only brought one.",
	},
	["cls.hunter.muse.w32.pack.017"] = {
		"tugs at each strap in turn, top to bottom, and seems to trust only the last of them.",
		"bends a worn strap double, studies the cracks along the fold, and rubs a little grease into it with one thumb.",
		"moves a buckle one hole over, thinks about it, and moves it back.",
	},
	["cls.hunter.muse.w32.pack.018"] = {
		"A strap warns you. First it squeaks, then it stretches, then one hole tears into the next. It breaks on the fourth sign, always on a climb.",
		"Straps die at the buckle. I look there first, and I look there last, and they still get me in the middle.",
	},
	["cls.hunter.muse.w32.pack.019"] = {
		"reaches over one shoulder to scratch, finds the pack in the way, and makes do with rolling both shoulders against it.",
		"rubs at the groove a strap has pressed into {g:his|her} shoulder and lets out a long breath through the nose.",
	},
	["cls.hunter.muse.w32.pack.020"] = {
		"Who packed this? Never mind. I know who packed this.",
		"Somewhere in here there's a lid. There's a pot, so there must be a lid.",
		"I had it a moment ago. That's what I said the last time, and it took me a week.",
	},
	["cls.hunter.muse.w32.pack.021"] = {
		"The pack makes a decent pillow once the pot's out of it. With the pot in, it makes a decent lesson.",
		"I sleep with my head on my provisions. It's partly for comfort, and mostly because of mice.",
	},
	["cls.hunter.muse.w32.pack.022"] = {
		"spreads out a square of cloth, lines up a needle, a twist of salt and a candle stub, then rolls the lot up tighter than before.",
		"folds a blanket into a shape that cannot possibly fit, leans on it, and makes it fit.",
		"winds a loose cord around one hand into a neat little bundle and finds it a corner.",
	},
	["cls.hunter.muse.w32.pack.023"] = {
		"Everything in its own place, so a hand can find it blind. That works until the hand puts something back.",
		"Left pocket, fire. Right pocket, thread and needle. Top, food. It's a fine order and it lasts until noon.",
	},
	["cls.hunter.muse.w32.pack.024"] = {
		"lifts the pack, winces, sets it down, takes out one spoon, and lifts it as though that had settled the matter.",
		"considers the size of the thing to be packed, then the size of the pack, then the thing with deep reproach.",
	},
	["cls.hunter.muse.w32.pack.025"] = {
		"I've left behind good pots, good rope and one very good chair. I don't regret the chair. I think about the pot.",
		"Leaving things behind gets easier, and then one wet stretch of road makes you miss a particular blanket by name.",
	},
	["cls.hunter.muse.w32.pack.026"] = {
		"Everything in a shop is a bargain until you have to carry it.",
		"Merchants show me such lovely lamps. I always ask if they can walk.",
		"I'd buy a lot more if the price came with somebody to haul it.",
	},
	["cls.hunter.muse.w32.pack.027"] = {
		"How many shirts? One on my back, one drying, one that I swear is dry. Anything past that is vanity.",
		"Wet things ride outside, dry things ride deep, and there's a shirt in there that has never met a puddle.",
	},
	["cls.hunter.muse.w32.pack.028"] = {
		"finds a small hole in the corner of a pouch, pokes a finger through it, and looks at the finger with dismay.",
		"turns a pouch inside out, shakes loose a little dust and a dried pea, and puts the pea back.",
		"sniffs the inside of an empty sack, makes a face, and hangs it open from {g:his|her} belt to air.",
	},
	["cls.hunter.muse.w32.pack.029"] = {
		"Borrow the knife, fine. Borrow the pot, fine. Nobody borrows my dry blanket.",
		"I'll lend you the needle if you swear to it. I've lost more needles to friends than to haystacks.",
		"Bring it back clean. Not cleaner than that, I'd get suspicious.",
	},
	["cls.hunter.muse.w32.pack.030"] = {
		"rests one hand on top of the pack for a moment, the way one might on a good table.",
		"pats the pack twice, firmly, as if it had just agreed to something.",
	},
	["cls.hunter.muse.w32.pack.031"] = {
		"seems to be weighing a frying pan against a second blanket, all in {g:his|her} head, and by the look of it the pan is winning.",
		"holds a candle stub up, judges how long it would burn, and tucks it away beside two others just as short.",
	},
	["cls.hunter.muse.w32.pack.032"] = {
		"After all these years one shoulder sits lower than the other. Tailors remark on it. The pack never apologized.",
		"Years of straps have left me crooked by a finger's width. I've packed to the left ever since, to even things out.",
	},
	["cls.hunter.muse.w32.pack.033"] = {
		"Give me as long as it takes to buckle three straps, and I'm gone.",
		"I can be packed before you've found your hat. Finding mine is another story.",
		"Salt, water, blanket. Say the word and I'm on the road.",
	},
	["cls.hunter.muse.w32.sinew.001"] = {
		"Where does a sneeze go when you hold it in? Somewhere behind the eyes, I think. It sulks there and comes back with friends.",
		"I've kept down a sneeze until my ears popped. Whoever calls this a graceful trade has never watched one do it.",
	},
	["cls.hunter.muse.w32.sinew.002"] = {
		"I sneeze in threes. Anything still there after the third is deaf, or dinner.",
		"One sneeze, and a whole afternoon of sitting still goes out through the nose.",
	},
	["cls.hunter.muse.w32.sinew.003"] = {
		"goes rigid with a finger pressed under {g:his|her} nose, waits out the sneeze, and looks faintly cheated when it doesn't come.",
		"screws up {g:his|her} whole face against a sneeze, wins, and sniffs with quiet dignity.",
	},
	["cls.hunter.muse.w32.sinew.004"] = {
		"A foot that's fallen asleep gives no warning. You find out when you stand up on it, usually because something has started running.",
		"Sometimes a leg goes so numb I only know it's mine because it's attached. Then it forgives me, with needles.",
		"Change the leg you kneel on before it complains. Once it complains, it's too late, and it complains loudly.",
	},
	["cls.hunter.muse.w32.sinew.005"] = {
		"shakes one foot, discreetly, the way a cat does after stepping in something.",
		"puts weight on one leg as if unsure it will answer, winces at the pins and needles, and waits for them to finish.",
	},
	["cls.hunter.muse.w32.sinew.006"] = {
		"One shoulder has ended up lower than the other. The trade pulls a body toward the side it uses, and no tailor has ever mentioned it to my face.",
		"My two sides don't match anymore. One does the fine work, one does the holding, and each thinks the other has the easy job.",
	},
	["cls.hunter.muse.w32.sinew.007"] = {
		"rolls one shoulder slowly until something clicks, and nods, as if that were the answer expected.",
		"reaches an arm across {g:his|her} chest, pulls the elbow in, and holds the stretch with {g:his|her} eyes half shut.",
		"digs a thumb into the knot at the base of {g:his|her} neck and leans into it, grumbling under {g:his|her} breath.",
	},
	["cls.hunter.muse.w32.sinew.008"] = {
		"My jaw tightens long before the rest of me. If I catch my teeth pressing together, I know I was trying too hard three breaths ago.",
		"Whenever an aim goes sour, I find the trouble far from the hands. The jaw, mostly. Sometimes a curled toe.",
	},
	["cls.hunter.muse.w32.sinew.009"] = {
		"My hands don't know how to rest. Leave them alone and they find a loose thread, a crumb, the edge of a table, and start improving it.",
		"Idle fingers are like young goats. Look away for a moment and they've eaten something.",
	},
	["cls.hunter.muse.w32.sinew.010"] = {
		"notices {g:his|her} own fingers drumming and lays the other hand over them, firmly, as one quiets a child.",
		"touches thumb to fingertip, one after the other and back along the row, without seeming to know it.",
	},
	["cls.hunter.muse.w32.sinew.011"] = {
		"I never doze. I rest my eyes, one and then the other.",
		"If my eyes are shut, I'm listening. If I'm snoring, I'm listening very hard.",
		"I don't snore. I keep large animals away.",
	},
	["cls.hunter.muse.w32.sinew.012"] = {
		"Stiff isn't still. A stiff body hums like a plucked wire. I try for the stillness of a sack of grain.",
		"Keeping still goes better if I stop holding and start resting: weight down into the bones, and let the bones have the bother.",
		"The trick is to leave a little slack everywhere. Whoever freezes solid will crack first.",
	},
	["cls.hunter.muse.w32.sinew.013"] = {
		"My body mutinies in a fixed order. First the small of the back, then an eyelid, then one thumb that has no business complaining.",
		"Hold a pose long enough and the parts start sending delegates. The back wants terms. The neck wants a word. The left thumb just wants attention.",
	},
	["cls.hunter.muse.w32.sinew.014"] = {
		"The moment I notice I'm blinking, the job is mine. Blink. Blink. Who was doing this before?",
		"Never think about your tongue. There's no comfortable place for it, and you'd managed not to know that all your life.",
	},
	["cls.hunter.muse.w32.sinew.015"] = {
		"How do I keep still? I number the itches. Then I scratch them in order, when it's over.",
		"You want to learn stillness? Start with the eyebrows. They're the worst gossips on your face.",
		"Keeping still is easy. Keeping still and looking as if you meant to, that takes work.",
	},
	["cls.hunter.muse.w32.sinew.016"] = {
		"Cold hands lie. They tell me they've got hold of a thing, and then it's on the floor.",
		"When the fingers go numb I put them under my arms and think of nothing. Ten breaths there are worth an hour of blowing on them.",
	},
	["cls.hunter.muse.w32.sinew.017"] = {
		"opens and closes {g:his|her} hands, inspecting each finger like a sergeant who suspects somebody of slacking.",
		"holds a hand out flat, watches it for the least tremble, and takes it back with a short grunt.",
		"wiggles {g:his|her} fingers, one hand and then the other, like someone trying on gloves nobody else can see.",
	},
	["cls.hunter.muse.w32.sinew.018"] = {
		"A splinter the size of an eyelash, and the entire body moves into that fingertip to complain.",
		"I can walk all day on a sore leg and not mention it. One splinter, and I'm composing laments.",
	},
	["cls.hunter.muse.w32.sinew.019"] = {
		"One of my nostrils whistles. Only the one, only when it matters. I've had words with it.",
		"Hiccups. Everyone warns you about claws and cliffs, and nobody ever says a word about hiccups.",
	},
	["cls.hunter.muse.w32.sinew.020"] = {
		"My elbow foretells the weather. It's right about half the time. So is a coin, but the coin doesn't ache.",
		"I've a neck that cracks so loudly people duck.",
	},
	["cls.hunter.muse.w32.sinew.021"] = {
		"straightens up by degrees, as if setting one bone carefully on top of another.",
		"tips {g:his|her} head to one shoulder, then to the other, and something in between gives a dry little crack.",
	},
	["cls.hunter.muse.w32.sinew.022"] = {
		"lifts one foot a little, stays balanced on the other, moves {g:his|her} lips through a count, and sets it down without a sound.",
		"sways a hair forward, a hair back, and comes to rest where the weight seems to want to be.",
		"tries the ground with the ball of one foot before trusting it with the rest.",
	},
	["cls.hunter.muse.w32.sinew.023"] = {
		"Balance lives in the ankles. The head only takes the credit, and gets the bump.",
		"I can cross a wet log without a thought. The moment I do have a thought, I'm in the water with it.",
		"A beam, a ledge, a row of stepping stones: the feet manage beautifully until I start giving them advice.",
	},
	["cls.hunter.muse.w32.sinew.024"] = {
		"My feet stop before I do. The rest of me arrives a moment later and wants to know why.",
		"Sometimes the hand is already on the weapon and the reason is still on its way. I've learned not to laugh at the hand.",
	},
	["cls.hunter.muse.w32.sinew.025"] = {
		"stands so still for a while that it becomes noticeable, then spoils it by scratching {g:his|her} chin.",
		"comes to rest all at once, every part of {g:him|her}, like a chest of drawers being set down.",
	},
	["cls.hunter.muse.w32.sinew.026"] = {
		"Don't yawn. I'll catch it, and then I'll have to blame you.",
		"A yawn can cross a room faster than bad news. Cover your mouth.",
	},
	["cls.hunter.muse.w32.sinew.027"] = {
		"On waking, I open my eyes last. First I go round the place by ear, and only then do I let on that I'm awake.",
		"The first moments after sleep belong to the nose and the ears. Eyes are for confirming.",
		"Waking, I lie there and breathe as I did asleep. Whatever is standing over me, if anything is, shouldn't be the first to know.",
	},
	["cls.hunter.muse.w32.sinew.028"] = {
		"sets two fingers against {g:his|her} wrist and stands there, counting, until the number seems to suit.",
		"lets a breath out in three parts, with a stop on each landing, and starts the next from the bottom.",
	},
	["cls.hunter.muse.w32.sinew.029"] = {
		"works {g:his|her} jaw from side to side as if chewing on a word that won't go down.",
		"lets {g:his|her} shoulders drop, finds they had farther to go, and lets them drop the rest of the way.",
		"leans to the left until something in {g:his|her} ribs gives way with a tiny pop, then evens it up on the right.",
	},
	["cls.hunter.muse.w32.sinew.030"] = {
		"ignores an itch for as long as pride allows, and then attends to it with an expression of perfect bliss.",
		"reaches for a spot between {g:his|her} shoulder blades that no arm was ever meant to reach, and takes it as a challenge.",
	},
	["cls.hunter.muse.w32.sinew.031"] = {
		"yawns with {g:his|her} mouth shut, which fools nobody, and wipes the water from one eye.",
		"nods forward by the width of a finger, catches it, and looks around to see whether that counted.",
	},
	["cls.hunter.muse.w32.sinew.032"] = {
		"crouches, rises, crouches once more, and seems to be asking each joint for its opinion.",
		"moves from stillness into a step so slowly that it's hard to say when the foot left the ground.",
		"holds one arm straight out to the side, and goes on holding it, with the face of someone thinking about something else.",
	},
	["cls.hunter.muse.w32.sinew.033"] = {
		"slides a thumb under a strap, frees the fold of cloth beneath it, and breathes as if a door had been opened.",
		"shrugs against a weight that isn't there, then smooths the cloth over that shoulder.",
	},
	["cls.hunter.muse.w32.sinew.034"] = {
		"tries a few steps on the outer edges of {g:his|her} feet, then a few on the heels, and goes back to the ordinary way.",
		"walks three paces without a sound, then three more as noisily as possible, and looks pleased to know the difference.",
	},
	["cls.hunter.muse.w32.sinew.035"] = {
		"Crawling? Best thing in the world for the back. Murder on the shirt.",
		"Walk upright and you see the country. Crawl, and you meet everybody who lives in it.",
	},
	["cls.hunter.muse.w32.sinew.036"] = {
		"A tickle in the throat always knows when you need to be quiet. Always. I'd like to know who tells it.",
		"You can talk a sneeze down. A cough, you can only apologize for.",
	},
	["cls.hunter.muse.w32.sinew.037"] = {
		"Sit up straight? Do you know how long it took me to learn to look like a bush?",
		"Good posture is for people who'd like to be noticed.",
	},
	["cls.hunter.muse.w32.sinew.038"] = {
		"When your fists clench, leave them be. Drop your shoulders, and the hands will follow.",
		"Tired? Lie down flat and let the floor do some of the work. Nobody ever lets the floor help.",
		"If you can't sleep, don't chase it. Count your toes from the inside.",
	},
	["cls.hunter.muse.w32.sinew.039"] = {
		"Head and shoulders: that's the shape every creature knows and dreads. I stand a little crooked and turn into somebody else's problem.",
		"Nothing in nature is as straight as a person standing to attention. Bend something. An elbow will do.",
		"A slouch and a lopsided hat have saved more hunters than courage ever did.",
	},
	["cls.hunter.muse.w32.sinew.040"] = {
		"There's a tiredness of the legs, and it's a good companion at supper. The one behind the eyes is another thing, and sleep alone won't pay it.",
		"Tired feet make me slow. Tired ears make me stupid. I'd rather have the feet.",
	},
	["cls.hunter.muse.w32.sinew.041"] = {
		"There's always one bruise I can't account for. I ask it what happened, and it only goes yellow.",
		"I find scrapes on me with no story attached. Something out there must be telling it without me.",
	},
	["cls.hunter.muse.w32.sinew.042"] = {
		"My other hand is an idiot. Willing, good-hearted, an idiot. I make it button things so it will grow up.",
		"The clever hand does everything and the other holds its hat. One day the clever one will be hurt, so I let the other practice.",
		"I tried eating with the wrong hand, to teach it. The hand learned nothing, and my chin had supper.",
	},
	["cls.hunter.muse.w32.sinew.043"] = {
		"Is there any fall as long as the last stair that isn't there?",
		"The leg decides how tall a step is before it arrives. When the step disagrees, the whole spine hears about it.",
	},
	["cls.hunter.muse.w32.sinew.044"] = {
		"I could pick a stranger out of a crowd by the walk alone. My own walk, I wouldn't recognize if it passed me on a bridge.",
		"How do I look from behind? Everything that ever followed me knows, and I'll never find out.",
	},
	["cls.hunter.muse.w32.sinew.045"] = {
		"Running with the cheetah's swiftness, I reach the corner and my wits come round it a moment later, out of breath.",
		"The borrowed speed is easy. It's the stopping that stays entirely my own.",
	},
	["cls.hunter.muse.w32.sinew.046"] = {
		"A soft bed is a trick. I sink, I sweat, I dream of bogs, and at some point I'm on the floor and perfectly happy.",
		"Feather mattresses have no manners. They let you down in the middle and crowd you at the sides.",
		"My back has opinions about beds. It votes for planks.",
	},
	["cls.hunter.muse.w32.tool.001"] = {
		"Lend out a knife and it comes back duller, with a story about how that happened.",
		"Careful people borrow my knife and liars bring it back. Same people.",
	},
	["cls.hunter.muse.w32.tool.002"] = {
		"The stone tells me when the edge is ready: the rasp thins out until it's nearly a whisper.",
		"I sharpen by ear. Halfway along the blade the note changes, and that's where the trouble is.",
	},
	["cls.hunter.muse.w32.tool.003"] = {
		"Any fool can tie a knot that holds. I want the one that holds for a week and comes loose when I ask.",
		"A good knot has two virtues: it stays, and it leaves. Most people only ever check the first.",
		"If I need my teeth to undo it, I tied it badly.",
	},
	["cls.hunter.muse.w32.tool.004"] = {
		"Cut my rope and you owe me a rope. Untie it and you owe me nothing.",
		"Put the knife away. It's a knot, it has a way out.",
	},
	["cls.hunter.muse.w32.tool.005"] = {
		"Needles never break on the first stitch. They wait until the seam is nearly done and hope is high.",
		"Three needles in the case. By some law nobody has explained to me, it's always the good one that snaps.",
	},
	["cls.hunter.muse.w32.tool.006"] = {
		"One drop of oil, spread until it's nearly gone. Use two, and every speck of dust for a mile comes to live there.",
		"Too much oil does more harm than none. You find that out picking grit from a hinge with a pin.",
	},
	["cls.hunter.muse.w32.tool.007"] = {
		"Waxed thread squeaks when it's pulled tight. I trust a seam that complains.",
		"A lump of wax weighs nothing and mends half of what goes wrong. The other half is people.",
	},
	["cls.hunter.muse.w32.tool.008"] = {
		"Four fishhooks to my name. So far they've caught three sleeves, one thumb and, when all went well, supper.",
		"There's no safe place to keep a loose fishhook. It will find you. It was made to.",
	},
	["cls.hunter.muse.w32.tool.009"] = {
		"A small bell on a line, at ankle height. It sleeps lighter than I do and never asks for a share of supper.",
		"I stuff a scrap of rag into the bell before walking anywhere. It has no idea when to keep its mouth shut.",
	},
	["cls.hunter.muse.w32.tool.010"] = {
		"A fist above the ground for a hare, more for a fox. Guess at the height, and all a snare teaches is how to step over it.",
		"The loop matters less than the two sticks beside it. They're what persuades the hare it chose that way by itself.",
	},
	["cls.hunter.muse.w32.tool.011"] = {
		"A sprung snare with nothing in it is a letter. Somebody came, somebody was clever, and this is how.",
		"Better a snare sprung and empty than one never touched. At least I had the right address.",
	},
	["cls.hunter.muse.w32.tool.012"] = {
		"Handles wear down on one side only, the side of whoever uses them. Lend yours and watch people hold it wrong.",
		"A new handle is a stranger's handshake. It takes a season of use before the grip stops being polite.",
	},
	["cls.hunter.muse.w32.tool.013"] = {
		"Knife on the right, cord on the left, needle in the lining. I'd sooner lose the tool than the habit of where it lives.",
		"Everything I carry has one place. Once I have to search for it, it's luggage.",
	},
	["cls.hunter.muse.w32.tool.014"] = {
		"Which knot? The one that holds. They've all got names, and nobody agrees on a single one.",
		"I know eleven knots and use three. The rest are for showing off.",
	},
	["cls.hunter.muse.w32.tool.015"] = {
		"Every hand ties its own way. Show me a knot and I'll tell you if its owner was left-handed, hurried or frightened.",
		"I undo strangers' knots slowly. There's a person in there, pulling the wrong way.",
	},
	["cls.hunter.muse.w32.tool.016"] = {
		"loops a bit of cord around two fingers, ties it, shakes it loose, and ties it another way.",
		"works a knot open with one thumbnail, looking somewhere else entirely.",
		"makes a small knot one-handed, considers it, and pulls it out with a faint snort.",
	},
	["cls.hunter.muse.w32.tool.017"] = {
		"tries the knife's edge on a thumbnail, watches where it bites and where it slides, and puts it away with a small frown.",
		"tilts a blade this way and that, hunting for the one bright speck that means a nick.",
	},
	["cls.hunter.muse.w32.tool.018"] = {
		"draws a length of cord through {g:his|her} fingers, inch by inch, stopping twice where it feels thin.",
		"coils a cord between palm and elbow in even turns, then tucks the tail under where it can't escape.",
	},
	["cls.hunter.muse.w32.tool.019"] = {
		"Rope dies from the ends inward. Bind the ends and it may outlast whoever bought it.",
		"Frayed rope gives notice. Few things are so polite before they fail.",
	},
	["cls.hunter.muse.w32.tool.020"] = {
		"Cheap knife, expensive bandages. Ask me how I know.",
		"I bought the cheap one. Then I bought a second cheap one. Then I bought the good one.",
	},
	["cls.hunter.muse.w32.tool.021"] = {
		"I've seen a knife for sale with a spoon, a saw and an awl in it. It did everything except cut.",
		"Anything sold as good for ten jobs is bad at all ten. I'll take the thing that does one.",
	},
	["cls.hunter.muse.w32.tool.022"] = {
		"Rust starts where fingers have been. Every tool is slowly trying to remember somebody's hands.",
		"Rust the size of a seed costs a minute. Rust the size of a coin costs a knife.",
	},
	["cls.hunter.muse.w32.tool.023"] = {
		"Nothing is as loud as an empty sheath.",
		"My hand goes to my belt, finds the knife, and returns to its business. It does this twenty times a day and never reports to me.",
	},
	["cls.hunter.muse.w32.tool.024"] = {
		"pats {g:his|her} belt in three places, left, back, right, and seems to find everything at home.",
		"counts a few small tools by feel, lips moving, and starts over when the sum comes out one short.",
	},
	["cls.hunter.muse.w32.tool.025"] = {
		"Somebody, once, looked at a thorn and thought of a fish. I'd have liked to share a supper with that person.",
		"Hook, needle, knot: nobody knows who thought of them first, and no one has come up with anything better since.",
	},
	["cls.hunter.muse.w32.tool.026"] = {
		"The awl makes the hole, and the needle gets the credit.",
		"Push a needle through thick leather without an awl and the leather wins. It has all the time it needs, and no thumbs.",
	},
	["cls.hunter.muse.w32.tool.027"] = {
		"A bent nail, a ring off a broken strap, a finger of wire. I can't throw them away, and one time in ten I'm right.",
		"What is it for? No idea. It stays in the pouch. The moment I get rid of it, I'll know.",
	},
	["cls.hunter.muse.w32.tool.028"] = {
		"Pine pitch sticks to hide, wood, stone and fingers. Only three of those were the idea.",
		"Hide glue stinks like a punishment. Then it dries, and the crack is the strongest part of the handle.",
	},
	["cls.hunter.muse.w32.tool.029"] = {
		"No, my knife doesn't have a name. I know enough things that don't answer when I call.",
		"People name swords. Nobody names a needle, and guess which one has kept more people alive.",
	},
	["cls.hunter.muse.w32.tool.030"] = {
		"Ropemakers say a cord remembers every weight it ever held. Just in case, I hang nothing I love from an old one.",
		"There's a belief among cordmakers that new rope must be stretched hard, so it learns who's in charge. Half of that is sound advice.",
	},
	["cls.hunter.muse.w32.tool.031"] = {
		"Some trappers won't hand you a knife: they set it down and let you pick it up. The quarrel, they say, stays on the table.",
		"It's said among skinners that a knife given for free cuts the friendship. So you pay a copper for it. A bargain, for a friend.",
	},
	["cls.hunter.muse.w32.tool.032"] = {
		"Set a snare and you owe it a visit. Left alone, it's only cruelty with a knot in it.",
		"Five snares set, five snares to remember. If I can name only four, I have some walking to do before supper.",
	},
	["cls.hunter.muse.w32.tool.033"] = {
		"rubs wax along a thread between finger and thumb until it squeaks, then stops, as if that had been the question.",
		"shakes a small oil tin next to one ear, hears very little, and closes it with great care.",
	},
	["cls.hunter.muse.w32.tool.034"] = {
		"First rule of setting traps: count them. Second rule: count your fingers.",
		"A trap doesn't care who set it. I have a boot that can confirm this.",
	},
	["cls.hunter.muse.w32.tool.035"] = {
		"Most of a trap is the ground around it. The workings are the easy part; the long part is making nothing look touched.",
		"Once a trap is set I step back and try to see it the way something hungry and in a hurry would.",
	},
	["cls.hunter.muse.w32.tool.036"] = {
		"Engraved handles look splendid on a wall. Wet, they slide. Give me ugly wood with a bit of cord around it.",
		"The finest knife in any shop is the one nobody will ever get dirty. I feel a little sorry for it.",
	},
	["cls.hunter.muse.w32.tool.037"] = {
		"runs the tip of a finger along a seam, stops at one loose stitch, and gives it a hard look.",
		"discovers a loose thread, weighs pulling it against leaving it, and bites it off.",
	},
	["cls.hunter.muse.w32.tool.038"] = {
		"Each thing at my belt has its own rattle. I've hushed them all with rag and wax, except one, and I can't work out which.",
		"Two bits of metal side by side will talk. I put leather between them, like a wise host with two bad guests.",
	},
	["cls.hunter.muse.w32.tool.039"] = {
		"Sharpen it before you need it. After that, it's called regret.",
		"Light hand on the stone. The edge wants sharpening, and you're giving it a beating.",
	},
	["cls.hunter.muse.w32.tool.040"] = {
		"The best awl I ever held was made for cobblers. Every trade steals from the next one over, and nobody minds.",
		"Sailmakers have the finest needles, healers the finest thread. I shop among people who can't afford a bad stitch.",
	},
	["cls.hunter.muse.w32.tool.041"] = {
		"Two of everything small: one to use, and one to lose.",
		"Bring a spare and the first never breaks. That's the whole use of a spare.",
	},
	["cls.hunter.muse.w32.tool.042"] = {
		"breathes on a small metal ring, rubs it against a sleeve, and checks whether it made any difference.",
		"scrapes a fleck of rust off a buckle with a fingernail, then inspects the fingernail.",
	},
	["cls.hunter.muse.w32.tool.043"] = {
		"draws a curved needle out of {g:his|her} collar, looks at it as one looks at an unexpected guest, and puts it back.",
		"holds a needle up, shuts one eye, and misses the hole with the thread once, twice, and a third time with feeling.",
	},
	["cls.hunter.muse.w32.tool.044"] = {
		"wraps a scrap of rag around something that rattles, shakes it next to one ear, and nods.",
		"gives {g:his|her} belt a gentle shake, listens for a clink, and shifts one pouch by a finger's width.",
	},
	["cls.hunter.muse.w32.tool.045"] = {
		"makes a running loop in a bit of cord, lets it fall open, and measures it against a closed fist.",
		"pokes two fingers through a loop of cord and pulls it shut on them, slowly, then fast, then slowly.",
	},
	["cls.hunter.muse.w32.tool.046"] = {
		"wipes a blade on one side, turns it, and wipes the other, though neither looked dirty.",
		"slides the knife an inch out of its sheath and home, twice, listening to the sound it makes.",
	},
	["cls.hunter.muse.w32.tool.047"] = {
		"flicks open a pouch, stirs the contents with a finger, and closes it before anyone could ask.",
		"empties a small pouch into one palm: a nail, a hook, a bit of wire. Everything goes back but the lint.",
	},
	["cls.hunter.muse.w32.tool.048"] = {
		"sucks a pricked fingertip and gives a needle a dark look.",
		"goes after a splinter in {g:his|her} thumb with the tip of a knife, muttering to it as one mutters to a stubborn mule.",
	},
	["cls.hunter.muse.w32.tool.049"] = {
		"tugs at a knot, tugs harder, and leaves it alone with a sort of respect.",
		"tests a lashing with a sharp pull, then with a sharper one, then with a look of suspicion.",
	},
	["cls.hunter.muse.w32.tool.050"] = {
		"picks dried wax from under a fingernail with the care of a jeweler.",
		"rolls a crumb of wax between finger and thumb until it's perfectly round, then can't seem to find a use for it.",
	},
	["cls.hunter.muse.w32.tool.051"] = {
		"strokes a whetstone with one thumb, following the hollow worn into the middle.",
		"spits on a whetstone, seems to recall that manners exist, and wipes it with a cloth.",
	},
	["cls.hunter.muse.w32.tool.052"] = {
		"notices a badly tied knot on {g:his|her} own pack and wears, briefly, the face of a baker caught buying bread.",
		"finds a knot slipping on {g:his|her} pack and reties it at speed, one eye out for witnesses.",
	},
	["cls.hunter.muse.w32.tool.053"] = {
		"lays a knife across one finger, finds the point where it balances, and lets it sway there.",
		"turns a knife once over {g:his|her} knuckles, catches it by the handle, and lets out a small breath.",
	},
	["cls.hunter.muse.w32.tool.054"] = {
		"frees a fishhook from {g:his|her} cuff very slowly, without breathing.",
		"turns one sleeve inside out to find what has been pricking, and comes up with a hook and a thoughtful expression.",
	},
	["cls.hunter.muse.w32.tool.055"] = {
		"One knife for food and one for everything else. I keep meaning to mark which is which.",
		"If the bread tastes of tar, somebody used the wrong knife. I'm the only suspect.",
	},
	["cls.hunter.muse.w32.tool.056"] = {
		"unpicks a length of braided cord, strand by strand, and lays the strands side by side.",
		"twists three threads into one against {g:his|her} thigh, tugs the result, and seems to approve of it.",
	},
]==])
