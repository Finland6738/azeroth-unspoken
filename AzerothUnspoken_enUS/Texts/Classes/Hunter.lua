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
]==])
