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
	["cls.hunter.buff.w36.aspect.001"] = {
		"A monkey eats the ripe half and throws the rest at somebody. I do see the appeal.",
		"Eat the fruit, throw the peel.",
	},
	["cls.hunter.buff.w36.aspect.002"] = {
		"reaches up for a branch nobody put there, and ends up scratching {g:his|her} neck.",
		"lets one arm dangle, loose as a wet sleeve on a line.",
	},
	["cls.hunter.buff.w36.aspect.003"] = {
		"Yes, I know how this looks. An axe in the hip looks worse.",
		"Laugh. Laughing doesn't leave bruises.",
	},
	["cls.hunter.buff.w36.aspect.004"] = {
		"Monkeys steal hats, spoons and lunches. All I get from them is the getaway.",
		"No stealing, just the getaway.",
		"Thief's hands, and not one pocket.",
	},
	["cls.hunter.buff.w36.aspect.005"] = {
		"Does a monkey get frightened, or only louder?",
		"What scares a monkey? A quiet one.",
	},
	["cls.hunter.buff.w36.aspect.006"] = {
		"If I start throwing things, that's technique.",
		"Nobody hand me anything I could throw.",
	},
	["cls.hunter.buff.w36.aspect.007"] = {
		"Monkeys quarrel over a fig with their whole faces, then pick each other's fleas.",
		"All that shrieking, and five minutes later they're asleep in a heap.",
		"Half of any quarrel is theater.",
	},
	["cls.hunter.buff.w36.aspect.008"] = {
		"Monkeys shout insults at leopards. They climb first. People forget that part.",
		"Climb, then insult. In that order.",
		"Rudeness needs a good high branch under it, or it's only a short speech.",
	},
	["cls.hunter.buff.w36.aspect.009"] = {
		"A hawk regards whatever is close by the way a duchess regards soup on her sleeve.",
		"All that disdain in so little bird.",
	},
	["cls.hunter.buff.w36.aspect.010"] = {
		"Mostly, hawks sit. No banner shows it.",
		"Whole hours on a fence post, doing nothing with enormous care.",
		"They paint it diving. They should paint it sitting on a post in the drizzle, thinking about voles.",
	},
	["cls.hunter.buff.w36.aspect.011"] = {
		"There's an instant when the bird has already decided and only the air hasn't been told.",
		"First it is still. Then it's elsewhere.",
	},
	["cls.hunter.buff.w36.aspect.012"] = {
		"Hawks miss far more often than they catch. They simply never bring it up.",
		"Miss, land, look bored. Hawk's wisdom.",
		"It misses too, you know. The trick is all in how it preens afterward.",
	},
	["cls.hunter.buff.w36.aspect.013"] = {
		"Proudest thing in the air, and two angry sparrows can move it along.",
		"Swallows bully hawks. Cheers me up.",
	},
	["cls.hunter.buff.w36.aspect.014"] = {
		"What does a hawk make of hands? Feet that never learned a trade, probably.",
		"I wonder what it'd say of my sitting still. Six out of ten?",
		"Would a hawk have any use for me at all? As a post, maybe.",
	},
	["cls.hunter.buff.w36.aspect.015"] = {
		"holds a hand out at arm's length, frowns at it, and looks past it.",
		"finds {g:his|her} own sleeve with some difficulty, having aimed the look much too far.",
	},
	["cls.hunter.buff.w36.aspect.016"] = {
		"A cheetah sprints, then lies on its side and pants. I only get the first half.",
		"Nothing's faster. Nothing's sooner tired.",
		"It's over before an onion's peeled.",
	},
	["cls.hunter.buff.w36.aspect.017"] = {
		"looks down at {g:his|her} knees, which seem to have had an idea.",
		"bounces on {g:his|her} heels.",
		"cannot find one way to stand that the feet will agree to.",
	},
	["cls.hunter.buff.w36.aspect.018"] = {
		"Even the flies give up.",
		"A fly will follow a tired ox for miles. It won't follow this.",
		"My regards to the mosquitoes. They'll want someone slower.",
	},
	["cls.hunter.buff.w36.aspect.019"] = {
		"It can't roar, you know. Fastest thing on four legs, and it chirps like a chick.",
		"A cheetah chirps. Nobody believes me.",
		"All that cat, and the voice of a sparrow with a cold.",
	},
	["cls.hunter.buff.w36.aspect.020"] = {
		"Look closely and it's mostly ribs and worry. It gave up everything else to be quick.",
		"Speed is what stays when you put down all the armor.",
		"A thin animal, and one good knock from disaster. So am I, now.",
	},
	["cls.hunter.buff.w36.aspect.021"] = {
		"leans forward over one knee, like a racer watching for the cloth to drop.",
		"draws one foot back.",
	},
	["cls.hunter.buff.w36.aspect.022"] = {
		"takes the breath of someone about to dive, and dives into nothing yet.",
		"fidgets like a colt at a gate.",
	},
	["cls.hunter.buff.w36.aspect.023"] = {
		"looks at the ground behind {g:him|her}, which has very little to say.",
		"lifts one boot, inspects the place where it was, and sets it down there.",
		"sweeps a heel over nothing.",
	},
	["cls.hunter.buff.w36.aspect.024"] = {
		"Monkey, hawk: those have names. But which beast is this one? Nobody ever says.",
		"Which beast, though?",
		"Ask what animal it is and people change the subject. I've stopped asking.",
	},
	["cls.hunter.buff.w36.aspect.025"] = {
		"Every village has a thing nobody's quite seen, big as a barn. I suspect it's only careful.",
		"Big as a barn, they swear. Seen it? Well, no.",
		"What does the unseen thing behind the sheepfold do all day? Keeps tidy, I expect.",
	},
	["cls.hunter.buff.w36.aspect.026"] = {
		"Trackers, tax collectors, people with questions: good day to you all.",
		"Tell the tax collector I'm a rumor.",
	},
	["cls.hunter.buff.w36.aspect.027"] = {
		"sets each foot down on its outer edge, quietly, and then the rest of it.",
		"stands like a stone that has always been there.",
		"goes unremarkable.",
	},
	["cls.hunter.buff.w36.aspect.028"] = {
		"Foxes double back to lose you. I can skip the trouble.",
		"No streams to wade. Lazy, but dry.",
	},
	["cls.hunter.buff.w36.aspect.029"] = {
		"Herders say the lame one sets the pace for all the rest. Now the lame one is quick.",
		"The slowest decides. Quicken that one.",
		"Any pack is as fast as its sorest foot. Happily, that foot just got a helping hand.",
	},
	["cls.hunter.buff.w36.aspect.030"] = {
		"steps a little to one side, leaving room for whoever might want it.",
		"beats time on {g:his|her} thigh, two fingers, short and even.",
		"sets a rhythm with one heel.",
	},
	["cls.hunter.buff.w36.aspect.031"] = {
		"Wolves cross deep snow in one another's prints. Six of them pass, and it reads as one.",
		"Many feet, one line of prints.",
		"The second wolf has it easier than the first. That's most of what a pack is for.",
	},
	["cls.hunter.buff.w36.aspect.032"] = {
		"Running alone, in company. My favorite kind.",
		"Run beside me if you like. Just don't talk.",
	},
	["cls.hunter.buff.w36.aspect.033"] = {
		"Geese do this too, only with more complaining.",
		"Same as geese, minus the honking.",
		"If anybody honks, I'm leaving.",
	},
	["cls.hunter.buff.w36.aspect.034"] = {
		"A pack never stands in a doorway arguing who goes first.",
		"There's always one who stops to tie a boot. With a pack of one, I know who it is.",
		"No animal ever said: go on, I'll catch up.",
	},
	["cls.hunter.buff.w36.aspect.035"] = {
		"checks left, then right, as if a line were forming up.",
		"looks round for stragglers.",
	},
	["cls.hunter.buff.w36.aspect.036"] = {
		"Nature's the relative who picks fights at table. You don't win. You sit further down.",
		"Dear old nature. Always somebody crying.",
		"It loves you, it stings you, it wants to know why you never visit.",
	},
	["cls.hunter.buff.w36.aspect.037"] = {
		"Pulled, burned, trodden on, and back by the next rain. I could learn from a weed.",
		"Ask a dandelion how it's done.",
		"Nobody waters the thistle. Nobody needs to.",
	},
	["cls.hunter.buff.w36.aspect.038"] = {
		"A mushroom's whole argument is a puff of dust. For once, I've an answer ready.",
		"Mushrooms are polite until stepped on.",
	},
	["cls.hunter.buff.w36.aspect.039"] = {
		"Scorpions, bees, anything with a grudge at one end: not so close, thank you.",
		"Sting somebody who's frightened of you.",
	},
	["cls.hunter.buff.w36.aspect.040"] = {
		"wrinkles {g:his|her} nose, as if warning the air to mind its manners.",
		"gives an invisible thunderhead a long, unimpressed look.",
	},
	["cls.hunter.buff.w36.aspect.041"] = {
		"The rest are animals. This one's the entire household: thorn, toadstool and thunder.",
		"No single creature in it. Roots, mostly.",
	},
	["cls.hunter.buff.w36.aspect.042"] = {
		"hunches down, blinks, and looks as settled as a toad in bad weather.",
		"squats like a toad, and looks as bored as one.",
	},
	["cls.hunter.buff.w36.borrow.001"] = {
		"Mind my elbows. They've stopped asking permission.",
		"Elbows! Sorry. Elbows.",
		"Give me an arm's width all round, unless you like being poked in the ribs.",
	},
	["cls.hunter.buff.w36.borrow.002"] = {
		"Every blow has to land somewhere. It's welcome to the somewhere.",
		"Let the blow have the spot.",
		"All this comes down to one habit: leaving a place slightly before it gets hit.",
	},
	["cls.hunter.buff.w36.borrow.003"] = {
		"scratches {g:his|her} ribs, gravely.",
		"bobs on bent knees, leaning left, then right, then both at once, which nearly works.",
		"hops sideways. There was nothing there. Now there's even less.",
	},
	["cls.hunter.buff.w36.borrow.004"] = {
		"Up close I'm usually furniture. Today I'm furniture that moves.",
		"I was a stool at close range. Was.",
	},
	["cls.hunter.buff.w36.borrow.005"] = {
		"Good iron stops a blow. Being elsewhere weighs less and needs no oiling.",
		"Cheapest armor: one step to the left.",
	},
	["cls.hunter.buff.w36.borrow.006"] = {
		"shows every tooth to nothing at all, then puts them away.",
		"pulls a face that would get {g:him|her} thrown out of any decent supper.",
	},
	["cls.hunter.buff.w36.borrow.007"] = {
		"Ask me about the far end of things. Don't ask me where I put my knife.",
		"My knife? Not on that hill, anyway.",
		"Far things, gladly. For near ones, ask at the next stall.",
	},
	["cls.hunter.buff.w36.borrow.008"] = {
		"Distance is written small: an open gate, a gap in a wall, one stone too pale.",
		"Read the edges. Something moves there.",
		"The horizon has its footnotes too.",
	},
	["cls.hunter.buff.w36.borrow.009"] = {
		"keeps {g:his|her} head perfectly level while the rest of the body settles underneath it.",
		"turns the whole head where a glance would do.",
	},
	["cls.hunter.buff.w36.borrow.010"] = {
		"Kindly stay out of the middle distance. I'm using it.",
		"Anything under ten paces bores me now.",
	},
	["cls.hunter.buff.w36.borrow.011"] = {
		"blinks, slowly, and goes on looking.",
		"stares at something very far off, or else at nothing, with the same attention.",
		"stops blinking for longer than is comfortable to watch.",
	},
	["cls.hunter.buff.w36.borrow.012"] = {
		"A liking for distance, yes. The flying it keeps for itself.",
		"No wings included. I did check.",
		"I'd trade the long aim for one good glide down to supper. Nobody's offering.",
	},
	["cls.hunter.buff.w36.borrow.013"] = {
		"I'm at my best from a long way off. People keep telling me so.",
		"Stand further back. No, further. Lovely.",
	},
	["cls.hunter.buff.w36.borrow.014"] = {
		"Nobody bump into me. I'd go over like a broom.",
		"One slap and I walk like a new calf.",
	},
	["cls.hunter.buff.w36.borrow.015"] = {
		"The trouble with arriving early is having to stand about and talk to people.",
		"Too early, as usual. Now what?",
		"I'll get wherever it is before I've thought what to say there.",
	},
	["cls.hunter.buff.w36.borrow.016"] = {
		"Somewhere below the knee there's more leg than I packed.",
		"Whose legs are these, and where are they going?",
	},
	["cls.hunter.buff.w36.borrow.017"] = {
		"If I can't stop, I'll wave.",
		"Doors open, please, wherever I'm headed!",
	},
	["cls.hunter.buff.w36.borrow.018"] = {
		"At a run you miss the mushrooms. I always mind that a little.",
		"Fast feet, and half the world unread.",
	},
	["cls.hunter.buff.w36.borrow.019"] = {
		"ties down everything that dangles, then jumps once to hear what's left.",
		"pulls the straps tight, one hole further than usual.",
	},
	["cls.hunter.buff.w36.borrow.020"] = {
		"Sorry, boots. You signed on for walking.",
		"My supper's going to hate this.",
		"Whatever I've forgotten, I'll be too far off to fetch it by the time I remember.",
	},
	["cls.hunter.buff.w36.borrow.021"] = {
		"Quick, while nothing's hitting me!",
		"Fast is easy. Upright is the craft.",
		"First sign of trouble, this comes off. I run badly with stars round my head.",
	},
	["cls.hunter.buff.w36.borrow.022"] = {
		"For a while I'm nobody in particular. It's more restful than it sounds.",
		"No name, no errand, no hurry.",
	},
	["cls.hunter.buff.w36.borrow.023"] = {
		"If somebody's after me, my apologies. Your work just got dull.",
		"Find me, then. Bring lunch.",
		"Whoever's behind me is now behind nobody.",
	},
	["cls.hunter.buff.w36.borrow.024"] = {
		"A decent tracker could lose a good afternoon to this. I'd owe that stranger a drink.",
		"Sorry, colleague, whoever you are.",
		"I know that curse, the one you mutter at bare ground. Someone may be muttering it at me.",
	},
	["cls.hunter.buff.w36.borrow.025"] = {
		"Not a print, not a crumb. I'd make a fine guest.",
		"Was I here? Prove it.",
	},
	["cls.hunter.buff.w36.borrow.026"] = {
		"Soap and onions give away more people than footprints. Neither will give me away now.",
		"Not even my laundry will talk.",
		"Broken stems, bent grass, warm ash, chatter: I know the whole list. I'm leaving none of it.",
	},
	["cls.hunter.buff.w36.borrow.027"] = {
		"draws {g:his|her} elbows in and becomes, somehow, harder to describe.",
		"wears the face of a person one forgets to mention.",
	},
	["cls.hunter.buff.w36.borrow.028"] = {
		"The drawback: should I get lost, I can't even follow my own steps home.",
		"Lost, I'd be thoroughly lost.",
		"Hard to find suits me, up to about suppertime.",
	},
	["cls.hunter.buff.w36.borrow.029"] = {
		"Anyone near me: longer strides. It's allowed.",
		"Keep close, if you're there. It only works close.",
		"Stay within a shout of me and your feet will thank you.",
	},
	["cls.hunter.buff.w36.borrow.030"] = {
		"A pace fit for a whole pack. If it's only me, I'll be very well organized.",
		"A pack of one still counts. I counted.",
		"I'll take the front, the rear, and both flanks. Somebody has to.",
	},
	["cls.hunter.buff.w36.borrow.031"] = {
		"Nobody get hit. That's an order, mostly for me.",
		"One kick and the whole line trips.",
	},
	["cls.hunter.buff.w36.borrow.032"] = {
		"It's the one way I know of hurrying people without raising my voice.",
		"Hurry up, said politely, through the feet.",
	},
	["cls.hunter.buff.w36.borrow.033"] = {
		"shortens the stride, then lengthens it, trying for one that would suit anybody.",
		"listens for other footsteps, and leaves them their place whether they come or not.",
	},
	["cls.hunter.buff.w36.borrow.034"] = {
		"Is anybody there? You're faster now. You're welcome.",
		"Free legs, for whoever's near!",
		"You needn't know me. You need only be close by.",
	},
	["cls.hunter.buff.w36.borrow.035"] = {
		"Lightning, be reasonable. Pick someone taller.",
		"If it must strike, let it strike like it's sorry.",
	},
	["cls.hunter.buff.w36.borrow.036"] = {
		"rubs both forearms slowly, as though working in a salve that isn't there.",
		"knocks on {g:his|her} own arm, like wood.",
		"pats {g:his|her} sleeves down against a storm nobody's announced.",
	},
	["cls.hunter.buff.w36.borrow.037"] = {
		"Swamp, keep your vapors to yourself.",
		"Bad air, stand over there. Further.",
		"I've nothing against swamps. I'd just like them not to come in.",
	},
	["cls.hunter.buff.w36.borrow.038"] = {
		"It helps with nettles. It's no reason to go and sit in them.",
		"Helps, mind. Not forbids.",
		"It turns some of the harm aside. The rest still arrives, so I'll stay polite to wasps.",
	},
	["cls.hunter.buff.w36.borrow.039"] = {
		"My skin's gone to bark. Nobody carve anything.",
		"If I sprout, water me.",
	},
	["cls.hunter.buff.w36.borrow.040"] = {
		"plants both heels and stands like an oak that has been struck before and kept the acorns coming.",
		"sinks a little lower on {g:his|her} feet, as if they'd found something to hold.",
		"stands rooted.",
	},
	["cls.hunter.buff.w36.poise.001"] = {
		"If something copied me this closely, I'd want a word with it.",
		"How would I like it, a stranger going around doing me?",
		"Do they know? I'd rather they didn't.",
	},
	["cls.hunter.buff.w36.poise.002"] = {
		"My apologies to the original.",
		"If the original can see: I mean well.",
		"It's meant as praise. Clumsy praise.",
	},
	["cls.hunter.buff.w36.poise.003"] = {
		"Some creature does this far better than I do, and no one has ever told it so.",
		"The real one does it thinking of food.",
		"The real one has no idea it's good.",
	},
	["cls.hunter.buff.w36.poise.004"] = {
		"dips {g:his|her} head to some creature that isn't there.",
		"mouths an apology, and not to anything that walks on two legs.",
		"begs pardon of something absent.",
	},
	["cls.hunter.buff.w36.poise.005"] = {
		"A crow would dine out on this for days.",
		"Best not to ask a crow about it.",
		"Do animals find people funny? Some must.",
	},
	["cls.hunter.buff.w36.poise.006"] = {
		"From outside, it must look like a cramp.",
		"A person stops, twitches and looks pleased. I'd cross the street too.",
		"Odd to do. Odder to watch, I imagine.",
	},
	["cls.hunter.buff.w36.poise.007"] = {
		"does something with neck and shoulders that would empty a bench at any inn.",
		"twitches all over, in a way that makes parents call their children in.",
		"moves in a way that would worry a horse.",
	},
	["cls.hunter.buff.w36.poise.008"] = {
		"Look all you like. Just don't throw me anything to eat.",
		"Yes, it's supposed to look like this.",
		"This is how it looks when it goes well.",
	},
	["cls.hunter.buff.w36.poise.009"] = {
		"has changed by very little, and any chicken would know it.",
		"looks much the same, though a horse would want to think it over.",
	},
	["cls.hunter.buff.w36.poise.010"] = {
		"Let no one be looking. Only for this bit.",
		"I'd sooner sing in front of a full tavern than do this with people watching.",
		"Look elsewhere, world. Just a moment.",
	},
	["cls.hunter.buff.w36.poise.011"] = {
		"takes one step, finds it was the wrong sort, and does it over.",
		"walks as though legs were a recent idea.",
		"tries one elbow, then the other, with some distrust.",
	},
	["cls.hunter.buff.w36.poise.012"] = {
		"Give me a moment. I'm all corners.",
		"Nobody talk to me until my knees agree with each other.",
		"Wait. Almost. One shoulder's late.",
	},
	["cls.hunter.buff.w36.poise.013"] = {
		"For the first few breaths I'm an animal drawn by a child.",
		"It starts like standing up in a stranger's attic: mind the beams.",
	},
	["cls.hunter.buff.w36.poise.014"] = {
		"No rushing this part. This is when people walk into doors.",
		"Slowly. Doorposts love a hurry.",
		"The door first. Dignity after.",
	},
	["cls.hunter.buff.w36.poise.015"] = {
		"puts down one foot, then the other, as if they had just been introduced.",
		"stands with toes turned in, corrects it, and corrects it too far.",
	},
	["cls.hunter.buff.w36.poise.016"] = {
		"A clerk puts on a hat and turns important. I skip the hat.",
		"Give a timid fellow a helmet and watch his neck grow. It's the same thing.",
		"Other people manage it with hats.",
	},
	["cls.hunter.buff.w36.poise.017"] = {
		"Some keep a good coat for occasions. I keep this.",
		"Dressed. You just can't see the buttons.",
		"This is me in my good coat.",
	},
	["cls.hunter.buff.w36.poise.018"] = {
		"draws {g:himself|herself} up like a doorman newly buttoned into his coat.",
		"puts on a whole new bearing, with not a stitch to show for it.",
	},
	["cls.hunter.buff.w36.poise.019"] = {
		"People change shape for their landlords. I only go a bit further.",
		"Everyone has a face for market day. Some of mine don't have chins.",
	},
	["cls.hunter.buff.w36.poise.020"] = {
		"straightens a collar nobody can see.",
		"gets into it like an actor behind a curtain, lips moving.",
		"composes {g:himself|herself} like a crier about to be very loud.",
	},
	["cls.hunter.buff.w36.poise.021"] = {
		"Alone, I do it with all the faces. In company, I blame my stomach.",
		"Alone, I make the noise as well.",
	},
	["cls.hunter.buff.w36.poise.022"] = {
		"Anyone watching? No? What a waste, that was a fine one.",
		"With an audience I do it faster, and worse.",
	},
	["cls.hunter.buff.w36.poise.023"] = {
		"looks left, looks right, and only then makes the face that goes with it.",
		"does it quickly and sideways, like someone scratching during a speech.",
		"turns half away, as people do to count coins.",
	},
	["cls.hunter.buff.w36.poise.024"] = {
		"hunches around it, as people do around the last of the soup.",
		"makes a corner out of {g:his|her} own shoulder and changes in there.",
	},
	["cls.hunter.buff.w36.poise.025"] = {
		"sways forward, sways back, and picks a spot somewhere between.",
		"finds a new middle for {g:his|her} weight, a hand lower than the last.",
		"leans unwisely far, and stays up.",
	},
	["cls.hunter.buff.w36.poise.026"] = {
		"My middle has moved. It was behind the belt buckle, I'd swear.",
		"Where's my weight gone? Ah. Down there.",
	},
	["cls.hunter.buff.w36.poise.027"] = {
		"If I tip over, that's part of it.",
		"Who put the floor at that angle?",
	},
	["cls.hunter.buff.w36.poise.028"] = {
		"Two feet is a daring number, when you think about it.",
		"To anything on four legs, just standing here must look like a circus trick.",
		"People keep the heaviest part at the very top. Whose idea was that?",
	},
	["cls.hunter.buff.w36.poise.029"] = {
		"seems to have a longer back than before, and stronger views on chairs.",
		"straightens from the bottom up, bone by bone, like a chain being lifted.",
		"lets {g:his|her} neck disappear for a while.",
	},
	["cls.hunter.buff.w36.poise.030"] = {
		"The spine acts as if it still had a bit left over at the end.",
		"My back likes this. It never cared for chairs.",
		"Backs came first. Chairs came much later.",
	},
	["cls.hunter.buff.w36.poise.031"] = {
		"Stand up straight, people say. Straight like what?",
		"Ah. There's a bone I'd forgotten.",
	},
	["cls.hunter.buff.w36.poise.032"] = {
		"carries {g:his|her} head level, as if there were a full bowl on it.",
		"lets the arms hang heavier, and the hands forget their business.",
	},
	["cls.hunter.buff.w36.poise.033"] = {
		"Nothing slouches like a person. Animals lie down or they don't.",
		"Slouching came in with benches.",
	},
	["cls.hunter.buff.w36.poise.034"] = {
		"Children do this under the table, and more honestly: they bite.",
		"Any child can do it with an old sack and a roar.",
	},
	["cls.hunter.buff.w36.poise.035"] = {
		"Yes, children play at this. Then they get called in to wash.",
		"Too old for this? Show me where it's written.",
		"Grr. No? Fine, no noises.",
	},
	["cls.hunter.buff.w36.poise.036"] = {
		"crooks {g:his|her} fingers like a child playing at bears, then straightens them.",
		"looks, for a blink, about six and very fierce.",
	},
	["cls.hunter.buff.w36.poise.037"] = {
		"How do I look? Don't answer that.",
		"I do this rather well, if I say so myself. And I do.",
	},
	["cls.hunter.buff.w36.poise.038"] = {
		"It suits me. No one's holding up a mirror, so who's to argue?",
		"Is it vain to hope that it shows?",
		"I'd pay to see myself from the back just now.",
	},
	["cls.hunter.buff.w36.poise.039"] = {
		"turns a little, offering the better side to whoever may care.",
		"keeps the pose long after it's needed.",
		"looks {g:himself|herself} over for improvements.",
	},
	["cls.hunter.buff.w36.poise.040"] = {
		"Some grunt and strain over it. I have style. A little style.",
		"No one gives prizes for doing this gracefully. Pity. I'd come third.",
	},
	["cls.hunter.buff.w36.shift.001"] = {
		"An aspect comes off like a wet shirt: one arm free, the other arguing.",
		"They never leave in one piece.",
		"Sleeves. It's always the sleeves.",
	},
	["cls.hunter.buff.w36.shift.002"] = {
		"gives a small shudder from neck to heels, like someone climbing out of a sack.",
		"wriggles, as if persuading a pair of sleeves to leave.",
		"shrugs off something only {g:he|she} can feel.",
	},
	["cls.hunter.buff.w36.shift.003"] = {
		"One goes on, one comes off. Two would fight.",
		"I only wear the one. I'm not a coat stand.",
		"No, they don't go on in layers.",
	},
	["cls.hunter.buff.w36.shift.004"] = {
		"Where do they go when I drop them? There must be a heap of them somewhere.",
		"Once it's off, where does it go?",
		"I picture a cupboard full of shed shapes. Badly folded.",
	},
	["cls.hunter.buff.w36.shift.005"] = {
		"Was I wearing one already? Never mind. Now I'm wearing this.",
		"Did I have one on? Too late to ask.",
		"Did that one go on, or come off?",
	},
	["cls.hunter.buff.w36.shift.006"] = {
		"Let me make sure that the one I took is the one I meant.",
		"This is the one I wanted. I'm nearly certain.",
		"Which one is this? Give it a moment, it'll introduce itself.",
	},
	["cls.hunter.buff.w36.shift.007"] = {
		"studies both hands, front and back, like guests whose names have slipped away.",
		"pats {g:himself|herself} down from shoulders to knees, looking for an answer.",
	},
	["cls.hunter.buff.w36.shift.008"] = {
		"Don't ask me which one. I'm finding out.",
		"Ask me in a minute which one this is. It'll have told me by then.",
		"Which one? Good question.",
	},
	["cls.hunter.buff.w36.shift.009"] = {
		"mutters one word twice, the second time with better manners.",
		"says something short to {g:his|her} own collarbone and waits for it to work.",
		"has a quiet word with the ribs.",
	},
	["cls.hunter.buff.w36.shift.010"] = {
		"There's no proper word for it, so I say hup. Hup has never failed me.",
		"Hup does nothing at all. I won't do it without.",
		"Was that out loud? I fear it was.",
	},
	["cls.hunter.buff.w36.shift.011"] = {
		"In you go. Mind the ribs.",
		"Settle down. You've room enough.",
		"Hup. Like that. Now stay.",
	},
	["cls.hunter.buff.w36.shift.012"] = {
		"clicks {g:his|her} tongue, the way one talks a mule through a gate.",
		"hums low in the chest until something in the stance gives way.",
		"whispers something with no vowels in it.",
	},
	["cls.hunter.buff.w36.shift.013"] = {
		"Afterwards I catch myself circling a chair before I sit in it.",
		"It comes off, and I still wake up curled in a ring.",
	},
	["cls.hunter.buff.w36.shift.014"] = {
		"If I stare at your plate later on, say something.",
		"Stop me if I start burying the bread.",
		"No, I wasn't going to lick it.",
	},
	["cls.hunter.buff.w36.shift.015"] = {
		"yawns far wider than a person needs to, and shuts it quickly.",
		"shows {g:his|her} teeth for no reason, notices, and puts them away.",
	},
	["cls.hunter.buff.w36.shift.016"] = {
		"The stance goes at once. The wish to sit under tables takes longer.",
		"It goes, and I'm still cross with brooms for an hour.",
		"The useful part never stays behind.",
	},
	["cls.hunter.buff.w36.shift.017"] = {
		"turns all the way round on the spot before coming to rest.",
		"eyes the floor as if it might do for curling up.",
	},
	["cls.hunter.buff.w36.shift.018"] = {
		"May I? Silence. That usually means yes.",
		"By leave of whoever's in charge.",
		"Does anyone mind? No one minds.",
	},
	["cls.hunter.buff.w36.shift.019"] = {
		"I always ask. I've never worked out whom.",
		"Ask first, even if nobody's at the counter. It's only manners.",
		"To whom does one apply for this sort of thing?",
	},
	["cls.hunter.buff.w36.shift.020"] = {
		"pauses as if at a stranger's door, then goes in without moving.",
		"knocks softly on {g:his|her} own breastbone and waits.",
		"asks leave of nobody, politely.",
	},
	["cls.hunter.buff.w36.shift.021"] = {
		"It goes back as I found it. Perhaps a little creased.",
		"I'll give it back clean. Cleaner, if anything.",
	},
	["cls.hunter.buff.w36.shift.022"] = {
		"It itches between the shoulder blades, right where I stop.",
		"It starts where no hand can scratch.",
	},
	["cls.hunter.buff.w36.shift.023"] = {
		"squirms like someone in new wool on a feast day.",
		"twitches skin that most people can't.",
		"scratches one arm, then the other, then stops being discreet about it.",
	},
	["cls.hunter.buff.w36.shift.024"] = {
		"It's not fleas. I'd know.",
		"Don't scratch. Don't scratch. Oh, hang it.",
		"It only itches until it fits.",
	},
	["cls.hunter.buff.w36.shift.025"] = {
		"stands like washing on a line until the prickling stops.",
		"holds both arms away from {g:his|her} body while the skin makes up its mind.",
	},
	["cls.hunter.buff.w36.shift.026"] = {
		"Half of me wants to sit quietly. The other half wants to sit quietly and stare.",
		"Two of me, and only one pair of knees.",
	},
	["cls.hunter.buff.w36.shift.027"] = {
		"A table for one and a half, please.",
		"There's a bit more of me than you can see. Leave room.",
	},
	["cls.hunter.buff.w36.shift.028"] = {
		"Which of the two is thinking this?",
		"It gets the body for a while, I keep the worries. A poor bargain, mine.",
		"Whose idea was that? Mine, I think.",
	},
	["cls.hunter.buff.w36.shift.029"] = {
		"wears two expressions at once, and the older one isn't {g:his|hers}.",
		"wavers between two ways of standing and keeps some of each.",
	},
	["cls.hunter.buff.w36.shift.030"] = {
		"already pays it no more mind than a pair of old slippers.",
		"has already stopped noticing it.",
	},
	["cls.hunter.buff.w36.shift.031"] = {
		"If I'm still like this at supper, tell me.",
		"I'll forget it's on. I always do. Say something if I get strange.",
	},
	["cls.hunter.buff.w36.shift.032"] = {
		"Like spectacles: lost, and on the nose.",
		"Soon I'll be wondering why I feel odd. It'll be this.",
	},
	["cls.hunter.buff.w36.shift.033"] = {
		"stops, frowning, like someone who went to fetch a thing and is now in the pantry.",
		"checks {g:his|her} chest for buttons.",
	},
	["cls.hunter.buff.w36.shift.034"] = {
		"It's like knives on a wall: the hand reaches and already knows which.",
		"The wrong one works too, only badly.",
	},
	["cls.hunter.buff.w36.shift.035"] = {
		"The rest can stay on the hook. This is the one I need.",
		"This one. It'll do until it doesn't.",
		"Pick one, put it on, stop dithering.",
	},
	["cls.hunter.buff.w36.shift.036"] = {
		"What if I've picked wrong? Then I change. Try doing that with boots.",
		"Wrong one? I'm allowed to swap.",
	},
	["cls.hunter.buff.w36.shift.037"] = {
		"closes one hand, the way one picks a key off a ring.",
		"looks like someone who has found the right key before the neighbors woke.",
	},
	["cls.hunter.buff.w36.shift.038"] = {
		"What would a creature borrow from me? Thumbs, I suppose.",
		"Thumbs. They'd all come for the thumbs.",
	},
	["cls.hunter.buff.w36.shift.039"] = {
		"Maybe some animal is in a field now, doing me: sighing, patting its pockets.",
		"I picture a badger wearing my worries. They don't suit him.",
	},
	["cls.hunter.buff.w36.shift.040"] = {
		"It can have my bad knee in exchange. Fair's fair.",
		"Take what you like. It's mostly buckles.",
	},
	["cls.hunter.buff.w36.shift.041"] = {
		"Fretting about next week: no creature would take that off my hands.",
		"Who'd want my habit of getting up to check the door?",
		"Nothing sensible would borrow worrying.",
	},
	["cls.hunter.buff.w36.shift.042"] = {
		"looks {g:himself|herself} over for something worth lending, and stops at the thumbs.",
		"holds out an empty hand, the way one shows a horse there's no trick.",
	},
	["cls.hunter.heal.w36.salve.001"] = {
		"Easy. Easy now. It's only me.",
		"No sudden moves. I startle.",
		"Shh. It's a small thing. Shh.",
	},
	["cls.hunter.heal.w36.salve.002"] = {
		"talks to {g:his|her} own arm in the low voice one keeps for skittish horses.",
		"murmurs nonsense to the sore place while the first turn goes on.",
		"starts winding, slowly, hands where the patient can see them.",
	},
	["cls.hunter.heal.w36.salve.003"] = {
		"A hurt fox sleeps, drinks, and sees nobody. Sounds lovely.",
		"What does a lame fox do all day? Lies up, licks it, and puts off the rest.",
		"No fox limps to work to make a point.",
	},
	["cls.hunter.heal.w36.salve.004"] = {
		"pins the loose end under {g:his|her} chin and glares at it down {g:his|her} nose.",
		"winds one-handed, steering by chin.",
	},
	["cls.hunter.heal.w36.salve.005"] = {
		"I'm pressing. I'm not looking.",
		"Looks fine from over here.",
		"Think of ducks. Ducks, ducks, ducks.",
	},
	["cls.hunter.heal.w36.salve.006"] = {
		"I can mend a harness in the dark. Skin has no buckle holes.",
		"Leather is simpler. Leather doesn't flinch.",
	},
	["cls.hunter.heal.w36.salve.007"] = {
		"Stop wriggling. Who's wriggling? I am.",
		"What a dreadful patient. Bites, too.",
		"If I were a ram, I'd have kicked me by now.",
	},
	["cls.hunter.heal.w36.salve.008"] = {
		"Cobwebs and spit, the woodcutters say. I have a bandage and no regrets.",
		"Some trappers trust birch bark and a stern look. I'm starting with the bandage.",
	},
	["cls.hunter.heal.w36.salve.009"] = {
		"winds slowly, pausing whenever the rustle of the cloth covers some other sound.",
		"trusts the hands with the bandage and sends the ears out for a stroll.",
		"wraps by feel, listening elsewhere.",
	},
	["cls.hunter.heal.w36.salve.010"] = {
		"Each turn covers half the last one, the way thatch is laid.",
		"Half over half, like roof shingles.",
		"Feathers do it best: every one hides the root of its neighbor.",
	},
	["cls.hunter.heal.w36.salve.011"] = {
		"Who packed this next to the dried fish?",
		"This has been living with the jerky.",
	},
	["cls.hunter.heal.w36.salve.012"] = {
		"First thing any dog does is chew it off. I understand the dog.",
		"One turn on, and I want it gone. Dogs are right about bandages.",
		"Do not chew the bandage. That means me.",
	},
	["cls.hunter.heal.w36.salve.013"] = {
		"I'm winding an arm, not building a nest.",
		"Neater. A wren would be ashamed.",
	},
	["cls.hunter.heal.w36.salve.014"] = {
		"winces, and doesn't bother hiding it.",
		"pulls a face at the first turn that would curdle milk.",
		"hisses like a goose, and goes on winding.",
	},
	["cls.hunter.heal.w36.salve.015"] = {
		"Two turns in, and my head's already left without me. Come back, head.",
		"Skin keeps its own time. So do oaks, and nobody scolds an oak.",
	},
	["cls.hunter.heal.w36.salve.016"] = {
		"I could ask for help. I could also take up the harp.",
		"I can manage. I can. Nearly.",
	},
	["cls.hunter.heal.w36.salve.017"] = {
		"Which knot, when I get there? One that cold fingers can undo.",
		"Snug, I said. It's a bandage, not a snare.",
		"A finger should fit under it, as with a saddle girth.",
	},
	["cls.hunter.heal.w36.salve.018"] = {
		"This will leave a note in the margin. Probably: duck.",
		"If it scars, I know what it says: stand farther back.",
		"My skin takes notes. I never reread them.",
	},
	["cls.hunter.heal.w36.salve.019"] = {
		"I told you to keep your distance. And you said yes, yes.",
		"I've had words with myself. Short ones.",
		"What was the plan? And what did I do instead?",
	},
	["cls.hunter.heal.w36.salve.020"] = {
		"tries one deep breath and listens to it for rattles.",
		"keeps very still, so as not to frighten the relief away.",
	},
	["cls.hunter.heal.w36.salve.021"] = {
		"A lame horse gets a blanket and a week off. I get a scolding.",
		"I'd never drive an animal this hard. Only me.",
	},
	["cls.hunter.heal.w36.salve.022"] = {
		"I didn't yelp. That was a bird call.",
		"You heard a heron. They sound like that.",
		"Ow: the common call of my species.",
	},
	["cls.hunter.heal.w36.salve.023"] = {
		"The hurt is leaving by inches, like a cat that hasn't decided anything.",
		"It's backing off. Don't follow it.",
		"The ache has found the way out. Hush. Let it go.",
	},
	["cls.hunter.heal.w36.salve.024"] = {
		"scratches {g:his|her} back on the nearest solid thing, the way bears do.",
		"stretches like a cat, gets halfway, and settles for half.",
	},
	["cls.hunter.heal.w36.salve.025"] = {
		"Animals mend without making plans. I'd like to learn that.",
		"Hurt creatures don't ask why. They lie down and wait to find out.",
	},
	["cls.hunter.heal.w36.salve.026"] = {
		"It's slow. So is a tortoise, and look, it owns a house.",
		"Slow. But snails do arrive.",
		"Working. At a pace I'd call mossy.",
	},
	["cls.hunter.heal.w36.salve.027"] = {
		"looks the sore place over like a farrier with a doubtful hoof.",
		"inspects the damage with a farrier's sigh.",
		"squints at the sore place and haggles with it in a mutter.",
	},
	["cls.hunter.heal.w36.salve.028"] = {
		"I need nothing. A kind word, maybe. Not too loud.",
		"No fuss. A small one, if it's quick.",
	},
	["cls.hunter.heal.w36.salve.029"] = {
		"Smells are coming back. I'd have liked the knees first.",
		"I can smell again. Mostly me.",
		"My nose is working. It says: bath.",
	},
	["cls.hunter.heal.w36.salve.030"] = {
		"holds one hand out flat and waits for it to stop being interesting.",
		"holds out a hand and watches the tremble thin.",
	},
	["cls.hunter.heal.w36.swig.001"] = {
		"So much for moving quietly.",
		"That burp could be heard in the next valley.",
		"Pardon me. A bullfrog got in.",
	},
	["cls.hunter.heal.w36.swig.002"] = {
		"corks the empty bottle with great care, so that nothing can spill.",
		"pushes the stopper home in an empty bottle, firmly, out of habit.",
	},
	["cls.hunter.heal.w36.swig.003"] = {
		"Empties are useful. This one will hold lamp oil, or beetles.",
		"Rinse it well and it'll do for pine tar.",
		"Keep the glass. Glass is hard to whittle.",
	},
	["cls.hunter.heal.w36.swig.004"] = {
		"Put that in a dish and the rats would move out.",
		"A boar would leave that in the trough.",
	},
	["cls.hunter.heal.w36.swig.005"] = {
		"Nothing. Nothing. Is it asleep in there?",
		"Down, and nothing. Like knocking at a den and waiting to see who's in.",
		"Give it a moment. It's never been in there before.",
	},
	["cls.hunter.heal.w36.swig.006"] = {
		"drinks the way deer do: a swallow, a look around, a swallow.",
		"stops halfway down the bottle to listen, cheeks full.",
		"drinks, and listens between swallows.",
	},
	["cls.hunter.heal.w36.swig.007"] = {
		"Trappers swear by badger fat and raw onion. I went with the bottle.",
		"There are trappers who'd have handed me a toad to hold. I prefer this, narrowly.",
	},
	["cls.hunter.heal.w36.swig.008"] = {
		"Open wide. Good. Nobody bit anybody.",
		"Head up, swallow, no spitting. Same as dosing a horse.",
		"All of it. No hiding it in your cheek.",
	},
	["cls.hunter.heal.w36.swig.009"] = {
		"It's reached the left hand. The right is still waiting for news.",
		"Warm knees, cold elbows. It isn't going in order.",
		"Warmth, but down one side only, like sitting crooked by a campfire.",
	},
	["cls.hunter.heal.w36.swig.010"] = {
		"That cork squeaks like a stepped-on mouse.",
		"Whoever corked this never had to open one quietly.",
	},
	["cls.hunter.heal.w36.swig.011"] = {
		"Now my breath will arrive an hour before I do.",
		"Sage. I now smell like a feast-day roast.",
		"Herbs on my breath. I could be found from a mile off.",
	},
	["cls.hunter.heal.w36.swig.012"] = {
		"I barely needed that. I drank it so it wouldn't spoil.",
		"It was drink it or carry it.",
		"Just making the pack lighter.",
	},
	["cls.hunter.heal.w36.swig.013"] = {
		"shudders so hard that every buckle has something to say.",
		"takes the last swallow and gives one enormous shudder.",
	},
	["cls.hunter.heal.w36.swig.014"] = {
		"Sorrel? No. Something that grows on the wrong side of a log.",
		"I know half the plants in this. The other half I'd have walked around.",
		"Roots, mostly. Unwashed.",
	},
	["cls.hunter.heal.w36.swig.015"] = {
		"To whoever drank the very first one, not knowing.",
		"Some brave fool had to taste these before me. My respects.",
	},
	["cls.hunter.heal.w36.swig.016"] = {
		"I always pack it at the bottom. Under the rope, the socks, and the other socks.",
		"From now on it rides on top of the pack.",
		"It had crawled into a spare sock. Naturally.",
	},
	["cls.hunter.heal.w36.swig.017"] = {
		"I know how that sounded. I gulp.",
		"Forgive the noise. I drink like a bear at a bucket.",
	},
	["cls.hunter.heal.w36.swig.018"] = {
		"All the stones I've ever sat on, and not one did this.",
		"Stones usually end up under my back, not on my side.",
	},
	["cls.hunter.heal.w36.swig.019"] = {
		"I don't like it. I like it working.",
		"The hair on my arms is standing up. So am I.",
		"Warlock work. My skin's crawling, but in the right direction.",
	},
	["cls.hunter.heal.w36.swig.020"] = {
		"keeps the hand that held the stone well away from the rest of {g:him|her}.",
		"uses the stone, then wipes {g:his|her} palm clean. Then wipes it once more.",
	},
	["cls.hunter.lowhp.w36.brink.001"] = {
		"takes aim, and the aim goes for a little walk.",
		"aims at one thing and visits three others on the way.",
		"lets the aim swing past once, twice, and catches it on the way back.",
	},
	["cls.hunter.lowhp.w36.brink.002"] = {
		"My aim is drawing circles. Smaller ones, please.",
		"Circles. All right: put the foe in the middle and stop complaining.",
		"Round and round. Pick a moment.",
	},
	["cls.hunter.lowhp.w36.brink.003"] = {
		"A kestrel hangs in the air and its head never stirs. Do the kestrel.",
		"Head still. Let the rest flap, kestrel style.",
		"Only the head has to be steady. Any kestrel knows that.",
	},
	["cls.hunter.lowhp.w36.brink.004"] = {
		"picks the gap between two tremors and uses it.",
		"waits for the still spot in the middle of the shaking. There is one. It is small.",
		"shakes, stops, acts, shakes.",
	},
	["cls.hunter.lowhp.w36.brink.005"] = {
		"The good eye's tired. Wake the lazy one.",
		"So far the right eye has done all the work. Up you get, left.",
		"Lazy eye, your turn.",
	},
	["cls.hunter.lowhp.w36.brink.006"] = {
		"ignores everything that stays put and follows only what moves.",
		"lets {g:his|her} gaze jump from movement to movement, the way hares do.",
		"looks for the moving thing.",
	},
	["cls.hunter.lowhp.w36.brink.007"] = {
		"opens {g:his|her} eyes very wide, owl fashion, and lets in whatever light there is.",
		"stares, round-eyed as an owl on a beam.",
	},
	["cls.hunter.lowhp.w36.brink.008"] = {
		"Eyelids like barn doors, and the hinges want oiling.",
		"Blink later. Things always happen during a blink.",
		"Don't blink. Don't. Blinked.",
	},
	["cls.hunter.lowhp.w36.brink.009"] = {
		"Count breaths and leave the clock to others. In, one. Out, still one.",
		"How many breaths does this take? Say four. Find four.",
		"That was one. Where's two?",
	},
	["cls.hunter.lowhp.w36.brink.010"] = {
		"Breath going like a bellows with a hole in it. Pinch the hole.",
		"Short breaths, all high up. Send them lower.",
		"In by the nose. Down to the belt. Out.",
	},
	["cls.hunter.lowhp.w36.brink.011"] = {
		"This hand's gone cold as a trout.",
		"My left hand! It's like carrying a fish about!",
		"Cold fingers. They'll have to work cold.",
	},
	["cls.hunter.lowhp.w36.brink.012"] = {
		"shivers all over, just once, like a horse ridding itself of a fly.",
		"shivers from the scalp down.",
		"has a shiver that starts at the neck and takes its time.",
	},
	["cls.hunter.lowhp.w36.brink.013"] = {
		"The sweat's gone cold. So that's how far along this is.",
		"Cold sweat. It doesn't even smell like the honest kind.",
		"Cold, down the back. One drop.",
	},
	["cls.hunter.lowhp.w36.brink.014"] = {
		"lifts the weapon as far as the shoulder allows, which is not far.",
		"brings an arm up by stages, with a rest at every landing.",
		"raises an elbow and lets the arm follow when it can.",
	},
	["cls.hunter.lowhp.w36.brink.015"] = {
		"The shoulder stops about here. Very well, the aim has moved house.",
		"If the arm won't come up, go down to it. Bend until they meet.",
		"Low, then. Everything low.",
	},
	["cls.hunter.lowhp.w36.brink.016"] = {
		"My mouth tastes as if I'd been keeping nails in it.",
		"Nails. I'm tasting nails.",
	},
	["cls.hunter.lowhp.w36.brink.017"] = {
		"Every noise reaches me from across a lake.",
		"I can hear it all, only from the wrong bank.",
		"Such a din, over there beyond the water. Row back.",
	},
	["cls.hunter.lowhp.w36.brink.018"] = {
		"cups a hand behind one ear, in the very thick of it.",
		"turns {g:his|her} whole face toward a sound, the way deer do.",
		"listens. Frowns. Listens harder.",
	},
	["cls.hunter.lowhp.w36.brink.019"] = {
		"I can hear my own buckles and nothing else.",
		"Only the small sounds are left: leather, a buckle, me.",
	},
	["cls.hunter.lowhp.w36.brink.020"] = {
		"One rib objects. On every breath, too. You can't say it lacks character.",
		"The third rib down has complaints. The rest only murmur.",
		"Objection noted, rib.",
	},
	["cls.hunter.lowhp.w36.brink.021"] = {
		"hauls {g:his|her} belt one hole tighter, to keep the ribs in agreement.",
		"pulls in the belt the way a cooper pulls in a hoop.",
		"tightens the belt. It helps a little.",
	},
	["cls.hunter.lowhp.w36.brink.022"] = {
		"puts a heel down, and the heel has other plans.",
		"slides, windmills, recovers, and is very dignified about it.",
		"skids half a pace and keeps the weapon level throughout.",
	},
	["cls.hunter.lowhp.w36.brink.023"] = {
		"Heels slide, toes grip. Ask any cat.",
		"Weight on the toes. The heels can't be trusted just now.",
		"Toes. Toes!",
	},
	["cls.hunter.lowhp.w36.brink.024"] = {
		"Who's been feeding this weapon? It weighed half as much before!",
		"The weapon has put on weight. Or I've lost some.",
		"Heavy. When did you get heavy?",
	},
	["cls.hunter.lowhp.w36.brink.025"] = {
		"holds the weapon up as one holds up a gate that has lost a hinge.",
		"lets the weapon dip, and goes down to fetch it back.",
		"props an elbow on a hip, and the weapon on the elbow.",
	},
	["cls.hunter.lowhp.w36.brink.026"] = {
		"Salt in the good eye. Naturally, the good one.",
		"Sweat has a whole face to run down, and it chooses the eye.",
	},
	["cls.hunter.lowhp.w36.brink.027"] = {
		"I'm holding on so tight that I can feel the stitching.",
		"Loosen the grip a little. Nothing works well half strangled.",
		"Grip: too tight. Good. Too tight still counts.",
	},
	["cls.hunter.lowhp.w36.brink.028"] = {
		"Move along, mule. I know. You've said.",
		"This body's a mule, and shouting never moved a mule. Push.",
		"Hup, mule.",
	},
	["cls.hunter.lowhp.w36.brink.029"] = {
		"An old dog gets up in three parts: front, back, sigh.",
		"Front end first, then the back. Dogs have it worked out.",
		"Front. Back. Sigh.",
	},
	["cls.hunter.lowhp.w36.brink.030"] = {
		"The spine's a tent pole. Everything else may flap.",
		"Keep the pole up. Without it a tent is a blanket.",
		"Pole up. Flap away, the rest of you.",
	},
	["cls.hunter.lowhp.w36.brink.031"] = {
		"leans into it, as one leans on a door that somebody is pushing from the far side.",
		"leans forward until falling and advancing are much the same thing.",
		"leans in.",
	},
	["cls.hunter.lowhp.w36.brink.032"] = {
		"My stomach wants to leave. It may. I need the rest.",
		"Bad moment to recall the last meal!",
	},
	["cls.hunter.lowhp.w36.brink.033"] = {
		"Sideways. There's half as much of me from the side.",
		"Edge on, like a plank. Flat on, you catch everything.",
		"Be a plank.",
	},
	["cls.hunter.lowhp.w36.brink.034"] = {
		"Feet, breath, eye, hand. In line, please. No pushing.",
		"Feet to begin. Then breath. The eye is third, and the hand comes when it's called.",
		"Feet. Breath. Eye. Hand.",
	},
	["cls.hunter.lowhp.w36.brink.035"] = {
		"finds that a strap has slipped, and shrugs it back with the wrong shoulder.",
		"pins a loose strap down with {g:his|her} chin.",
	},
	["cls.hunter.lowhp.w36.brink.036"] = {
		"Heart like hooves on a wooden bridge. Let them cross.",
		"That drumming? Only the heart, running for the rest of me.",
		"Fewer hooves, heart.",
	},
	["cls.hunter.lowhp.w36.brink.037"] = {
		"has gooseflesh to the elbows, every hair up to see what is going on.",
		"stands like a cat on a wet roof.",
	},
	["cls.hunter.lowhp.w36.brink.038"] = {
		"If I found an animal in this state, I'd speak softly to it. Softly, then.",
		"This body is a frightened animal, and it's listening. Mind the tone.",
		"Easy, body. I'm not the one hurting you.",
	},
	["cls.hunter.lowhp.w36.corner.001"] = {
		"Ever tried to pull a badger out of its hole? It's like that, only I also swear.",
		"Think of me as a badger woken up early.",
		"Go on, reach in. Meet the badger.",
	},
	["cls.hunter.lowhp.w36.corner.002"] = {
		"A lizard would leave you its tail and be gone. The best I can do is a sleeve.",
		"Here, have a sleeve! It works for lizards.",
		"Would you settle for a sleeve?",
	},
	["cls.hunter.lowhp.w36.corner.003"] = {
		"A wren weighs less than a coin and shouts down a whole wood. I'm taking lessons.",
		"Wrens see off cats with nothing but language. My turn.",
		"Small, loud, staying.",
	},
	["cls.hunter.lowhp.w36.corner.004"] = {
		"I've something terrible ready. It's behind my back. Don't look.",
		"Wait until you see what I do next. I can't wait either.",
		"Fear my left hand.",
	},
	["cls.hunter.lowhp.w36.corner.005"] = {
		"looks past the foe and smiles, as though help had just walked up.",
		"smiles at something behind the foe. There may be nothing behind the foe.",
		"waves to someone back there. Possibly.",
	},
	["cls.hunter.lowhp.w36.corner.006"] = {
		"There's a trap right there. Or one pace over. I forget.",
		"Mind the trap! Which trap? Exactly.",
		"Trap! Somewhere!",
	},
	["cls.hunter.lowhp.w36.corner.007"] = {
		"Here's a trade: you go away, and I tell you where the fish are biting.",
		"Leave, and my best fishing spot is yours. That isn't nothing!",
		"Do you like fish?",
	},
	["cls.hunter.lowhp.w36.corner.008"] = {
		"Has no foe ever taken a biscuit and gone home? It'd be the cheapest peace going.",
		"Biscuit? No? They're only a bit hard.",
	},
	["cls.hunter.lowhp.w36.corner.009"] = {
		"holds out an open hand, as one offers crumbs to a crow, and takes it back unpecked.",
		"offers a truce with one raised palm. It lasts as long as the palm does.",
	},
	["cls.hunter.lowhp.w36.corner.010"] = {
		"Half my supper! All right, all of it! Don't you even want to know what it is?",
		"My supper for your absence. Final price. Nearly final.",
		"Go, and supper's yours.",
	},
	["cls.hunter.lowhp.w36.corner.011"] = {
		"mutters a list of what is left. It fits between two blows.",
		"takes stock: one item, a swear word.",
	},
	["cls.hunter.lowhp.w36.corner.012"] = {
		"Things I can't stand: damp socks, town bells, and now you.",
		"You've just moved ahead of wet socks. Nobody ever has.",
		"You rank below mildew.",
	},
	["cls.hunter.lowhp.w36.corner.013"] = {
		"That was a mule driver's word. Ask one what it means, and stand well back.",
		"You don't know that word? Mules do.",
		"And that goes for your mule!",
	},
	["cls.hunter.lowhp.w36.corner.014"] = {
		"says a word that would curdle milk at forty paces.",
		"uses language fit only for mules and wet knots.",
		"swears, briefly and from the heart.",
	},
	["cls.hunter.lowhp.w36.corner.015"] = {
		"Egg thief! Puddle drinker! And I'm only warming up!",
		"You... you turnip rooter! No, that was weak.",
		"Crow's leftovers! Better.",
	},
	["cls.hunter.lowhp.w36.corner.016"] = {
		"How far off would I like you? Twice that. And then a river.",
		"Farther! How much? Just keep going!",
	},
	["cls.hunter.lowhp.w36.corner.017"] = {
		"I make it six to two for you. Care to stop there?",
		"By my count you're winning. I count badly, so make the most of it and leave.",
		"You're ahead. Go and celebrate.",
	},
	["cls.hunter.lowhp.w36.corner.018"] = {
		"Nobody falls before supper. It's a rule. I made it just now.",
		"Lie down? For someone who never even introduced themselves?",
		"No. Matter of principle.",
	},
	["cls.hunter.lowhp.w36.corner.019"] = {
		"I walk softly, I bury my ashes, I shut gates. And this is what I get!",
		"Me, who shuts every gate! Treated like this!",
		"I call that an insult.",
	},
	["cls.hunter.lowhp.w36.corner.020"] = {
		"looks as insulted as a heron that has slipped.",
		"takes it personally, and visibly so.",
	},
	["cls.hunter.lowhp.w36.corner.021"] = {
		"Bees hum before they sting. They were properly brought up.",
		"A viper would at least have hissed first.",
		"Manners! Heard of them?",
	},
	["cls.hunter.lowhp.w36.corner.022"] = {
		"frowns at something that has nothing to do with the fight, and hurries back to it.",
		"recalls an errand, of all things.",
	},
	["cls.hunter.lowhp.w36.corner.023"] = {
		"Funny, I've stopped being in a rush. You carry on.",
		"I've gone calm. Any old forester would tell you that's the time to leave.",
		"Shh. The fright's worn off.",
	},
	["cls.hunter.lowhp.w36.corner.024"] = {
		"I could dry two pairs of socks on this temper. Come and feel!",
		"You could fry an egg on my temper. Bring an egg.",
		"Feel that heat? I'm cross.",
	},
	["cls.hunter.lowhp.w36.corner.025"] = {
		"Steady, steady... not you. I'm talking to the part of me that's bolting.",
		"Whoa! No, you carry on. That was for my nerves.",
	},
	["cls.hunter.lowhp.w36.corner.026"] = {
		"Here's the plan! It's short and you won't like it. I don't either.",
		"I do have a plan. It starts with you looking over there.",
		"The plan! Where did I put the plan?",
	},
	["cls.hunter.lowhp.w36.corner.027"] = {
		"I'm luring you somewhere. I'll tell you where as soon as I know.",
		"That's bait you're hitting. Yes, the bait is me. Yes, on purpose.",
		"It's called luring!",
	},
	["cls.hunter.lowhp.w36.corner.028"] = {
		"reels, then strolls the last half step to make it look chosen.",
		"tidies the stagger into something like a decision.",
		"limps on purpose, or wants it thought.",
	},
	["cls.hunter.lowhp.w36.corner.029"] = {
		"If you're doing this for the boots, they leak!",
		"These boots? They pinch. You'd hate them. Stop it.",
		"Not the boots!",
	},
	["cls.hunter.lowhp.w36.corner.030"] = {
		"My knife to whoever's hungry, my blanket to whoever's cold, my debts to whoever's slow!",
		"I've promised my whetstone to nobody. So I can't go.",
	},
	["cls.hunter.lowhp.w36.corner.031"] = {
		"Bury me with my spoon! No, wait. I need the spoon.",
		"I haven't settled who gets the tent. You'll have to wait.",
	},
	["cls.hunter.lowhp.w36.corner.032"] = {
		"Ever seen anybody beat a tortoise by knocking on it?",
		"Slow, ugly, hard to open. I'd bet on the tortoise.",
		"All my money on the tortoise!",
	},
	["cls.hunter.lowhp.w36.corner.033"] = {
		"Luck! You're late! I've been holding your place, and they hit people in this line!",
		"Luck, if you're coming, come at a run!",
		"Luck! This way! No, THIS way!",
	},
	["cls.hunter.lowhp.w36.corner.034"] = {
		"gives the empty air a sour look, as if luck were standing there with folded arms.",
		"touches a pocket for luck, unconvinced.",
	},
	["cls.hunter.lowhp.w36.corner.035"] = {
		"I AM VERY DANGEROUS! There. How did that sound?",
		"I can get louder than this! It's most of what I've got!",
		"RAAH! Anything? No?",
	},
	["cls.hunter.lowhp.w36.corner.036"] = {
		"shouts as one shouts at a bear in the larder: arms wide, no facts.",
		"makes plenty of noise for one person.",
	},
	["cls.hunter.lowhp.w36.corner.037"] = {
		"I'll... I'll do something! Something awful! With consequences!",
		"You'll be sorry! I can't say when!",
	},
	["cls.hunter.lowhp.w36.corner.038"] = {
		"If you've got an idea, beast, this time I'll listen!",
		"You think of something, beast! I did the last one!",
		"Any ideas, beast? I'm out!",
	},
	["cls.hunter.lowhp.w36.corner.039"] = {
		"says two rough words to the beast: an order, perhaps, or an apology.",
		"speaks to the beast, and the voice is steadier than the hands.",
	},
	["cls.hunter.lowhp.w36.corner.040"] = {
		"I'm half of a pair, and I got all the manners!",
		"If I were you, I'd think less about me and more about my beast.",
		"I'm the gentle one of the two!",
	},
	["cls.hunter.lowhp.w36.corner.041"] = {
		"If this goes badly, beast, you never met me!",
		"When I say go, beast, you go! I haven't said it!",
		"If I drop, beast, you go!",
	},
	["cls.hunter.lowhp.w36.corner.042"] = {
		"grins like a fox with a hen and no idea where the door went.",
		"grins, and it isn't clear at what.",
	},
	["cls.hunter.lowhp.w36.corner.043"] = {
		"scolds the foe as one scolds crows in the barley, and about as usefully.",
		"shakes a fist, like a farmer at crows.",
	},
	["cls.hunter.lowhp.w36.stagger.001"] = {
		"Hold still, will you? I clearly can't.",
		"I'm not missing. I'm going around.",
	},
	["cls.hunter.lowhp.w36.stagger.002"] = {
		"If it sways left every time, call it a habit. A habit can be allowed for.",
		"Always to the left. Then aim right.",
		"It drifts the same way each time. How thoughtful of it.",
	},
	["cls.hunter.lowhp.w36.stagger.003"] = {
		"shuts one eye, then the other, and keeps the one that argues less.",
		"closes the wrong eye first.",
	},
	["cls.hunter.lowhp.w36.stagger.004"] = {
		"My left eye's the lazy one, and even that one has had enough of you.",
		"Don't flatter yourself. I squint at everybody.",
		"Yes, I'm squinting. At you.",
	},
	["cls.hunter.lowhp.w36.stagger.005"] = {
		"breathes out, finds the little pause at the bottom, and works inside it.",
		"works on the out-breath only.",
	},
	["cls.hunter.lowhp.w36.stagger.006"] = {
		"A breath! A whole one, with both ends!",
		"Who's been using my breath? There was plenty.",
		"Wait. Breathing.",
	},
	["cls.hunter.lowhp.w36.stagger.007"] = {
		"pants like a dog at haymaking, and aims between pants.",
		"breathes through an open mouth, quick and shallow, like a small bird held in the hand.",
		"gulps, holds it, gulps.",
	},
	["cls.hunter.lowhp.w36.stagger.008"] = {
		"breathes on {g:his|her} fingers between one move and the next.",
		"tucks two cold fingers into a cuff and hauls them out at once.",
	},
	["cls.hunter.lowhp.w36.stagger.009"] = {
		"It's only a shiver. Dogs get them by a warm fire.",
		"Shivering? I'm shaking you off.",
		"Brr. Don't read anything into it.",
	},
	["cls.hunter.lowhp.w36.stagger.010"] = {
		"Fingers, you can tie knots in the dark. This is only closing.",
		"Just close, fingers. It's the easy half of the trade.",
	},
	["cls.hunter.lowhp.w36.stagger.011"] = {
		"Shoulder, you've had your say. Up!",
		"Up, arm! A pigeon could lift this!",
	},
	["cls.hunter.lowhp.w36.stagger.012"] = {
		"moves the weight to the other shoulder, as porters do with a trunk.",
		"changes sides, and finds the second shoulder no keener than the first.",
		"shrugs. Regrets it.",
	},
	["cls.hunter.lowhp.w36.stagger.013"] = {
		"moves a shoulder that grinds like a millstone with a nail in it.",
		"lowers one arm slowly, so that the shoulder makes no fuss about it.",
	},
	["cls.hunter.lowhp.w36.stagger.014"] = {
		"spits to be rid of a taste of horseshoe. It stays.",
		"swallows, and pulls the face of a child given medicine.",
		"spits. Horseshoe.",
	},
	["cls.hunter.lowhp.w36.stagger.015"] = {
		"Who put a spoon in my mouth? No? Then that's me I'm tasting.",
		"Ugh. Pewter.",
		"Dry mouth. My spit has changed sides.",
	},
	["cls.hunter.lowhp.w36.stagger.016"] = {
		"Louder! I stopped hearing you around the second thump.",
		"If you said something, I was listening to my heart.",
		"What? No, the other ear.",
	},
	["cls.hunter.lowhp.w36.stagger.017"] = {
		"The ears are gone. Listen with the soles, then. Moles do all right.",
		"Soles down. Listen the way moles do.",
	},
	["cls.hunter.lowhp.w36.stagger.018"] = {
		"moves around one rib as one moves around a sleeping cat.",
		"breathes on one side only.",
	},
	["cls.hunter.lowhp.w36.stagger.019"] = {
		"Mind the rib! It's one of my favorites!",
		"All those ribs to choose from, and you pick that one.",
		"Ow! Rib!",
	},
	["cls.hunter.lowhp.w36.stagger.020"] = {
		"Small steps. A heron never rushes its feet, and it eats well.",
		"Smaller steps. Beetle steps.",
		"Walk like a heron: lift, think, put down.",
	},
	["cls.hunter.lowhp.w36.stagger.021"] = {
		"shuffles, the soles barely lifting, as people cross a frozen pond.",
		"tests every step before trusting it.",
	},
	["cls.hunter.lowhp.w36.stagger.022"] = {
		"Don't mind my feet. They're having a separate fight.",
		"Feet! One of you left, one right. It was simple!",
		"Whose foot was that? Mine? Sorry, foot.",
	},
	["cls.hunter.lowhp.w36.stagger.023"] = {
		"drifts off {g:his|her} own line and corrects it, like a ferryman in a current.",
		"crosses {g:his|her} feet, uncrosses them, and scowls at the pair.",
	},
	["cls.hunter.lowhp.w36.stagger.024"] = {
		"Let the bones hold it. Muscle tires, bone only waits.",
		"Stop carrying the weapon. Balance it, like a pail on a yoke.",
		"Balance. Don't clutch.",
	},
	["cls.hunter.lowhp.w36.stagger.025"] = {
		"Nobody told me this thing would get heavier!",
		"It's heavy. Come and find out how heavy.",
	},
	["cls.hunter.lowhp.w36.stagger.026"] = {
		"blows upward at a drop hanging from {g:his|her} brow.",
		"wipes {g:his|her} forehead on a shoulder without lowering the weapon.",
		"blinks out the salt and goes on looking.",
	},
	["cls.hunter.lowhp.w36.stagger.027"] = {
		"That's sweat! I never cry until later.",
		"It's only salt water. I'm full of it.",
	},
	["cls.hunter.lowhp.w36.stagger.028"] = {
		"Roll on, you rickety cart! Both wheels!",
		"The axle's cracked and the wheels turn. Good enough for a cart!",
	},
	["cls.hunter.lowhp.w36.stagger.029"] = {
		"clicks {g:his|her} tongue at {g:his|her} own legs, as one does with a mule.",
		"mutters a quiet hup, and the legs obey.",
	},
	["cls.hunter.lowhp.w36.stagger.030"] = {
		"Lame horses still find the stable. Something in the bones knows the way.",
		"Stop steering. The legs know more than I do.",
		"Loose reins. Let the legs pick.",
	},
	["cls.hunter.lowhp.w36.stagger.031"] = {
		"goes on like a moth with a torn wing: crookedly, and with great conviction.",
		"moves like a beetle that has just missed being stepped on.",
	},
	["cls.hunter.lowhp.w36.stagger.032"] = {
		"Lean into it. Fence posts last longer when they lean a little.",
		"Straight things snap. Bent ones, less.",
	},
	["cls.hunter.lowhp.w36.stagger.033"] = {
		"straightens {g:his|her} back bone after bone, and mislays two on the way.",
		"sags like a tent with a peg gone.",
	},
	["cls.hunter.lowhp.w36.stagger.034"] = {
		"Falling? I'm leaning at you.",
		"It's called leaning. Looks like falling, hurts less.",
		"I meant to tilt.",
	},
	["cls.hunter.lowhp.w36.stagger.035"] = {
		"presses a fist under {g:his|her} ribs and tells the stomach to wait.",
		"hiccups. The aim hiccups too.",
	},
	["cls.hunter.lowhp.w36.stagger.036"] = {
		"That noise was my stomach. It doesn't like you either.",
		"Down, stew! Stay down!",
	},
	["cls.hunter.lowhp.w36.stagger.037"] = {
		"holds {g:his|her} breath until the stomach has finished its remarks.",
		"swallows, and the stomach is told no.",
	},
	["cls.hunter.lowhp.w36.stagger.038"] = {
		"turns side-on, chin behind a shoulder, and becomes a much narrower problem.",
		"stands sideways, taking up as little of the world as {g:he|she} can.",
		"folds in behind one shoulder.",
	},
	["cls.hunter.lowhp.w36.stagger.039"] = {
		"curls around everything soft, hedgehog fashion, and presents the rest.",
		"tucks in whatever is soft and shows whatever is hard.",
	},
	["cls.hunter.lowhp.w36.stagger.040"] = {
		"From the side I'm hardly worth the trouble. Look.",
		"A poor target, me. Crooked, and never in the same place.",
	},
	["cls.hunter.lowhp.w36.stagger.041"] = {
		"starts over from the feet: one, the other, then a breath, then the eyes.",
		"puts {g:himself|herself} back in order from the ground up.",
	},
	["cls.hunter.lowhp.w36.stagger.042"] = {
		"The hand went before the eye. That's how one hits walls.",
		"Hand too early, eye too late. Swap.",
	},
	["cls.hunter.lowhp.w36.stagger.043"] = {
		"mutters a short list: feet, breath, eye. The hand is not mentioned.",
		"whispers feet, breath, eye, like someone counting stairs in the dark.",
	},
	["cls.hunter.lowhp.w36.stagger.044"] = {
		"Wait your turn, hand! The eye's not finished!",
		"They're all shouting at once in here. Feet, you speak.",
	},
	["cls.hunter.lowhp.w36.stagger.045"] = {
		"Every buckle I own has found a bruise to sit on!",
		"Whoever put a buckle there was never hit there.",
	},
	["cls.hunter.lowhp.w36.stagger.046"] = {
		"Look at that sleeve! The arm too, yes, but the sleeve!",
		"That seam was sound before you came along!",
	},
	["cls.hunter.lowhp.w36.stagger.047"] = {
		"fits every move between two heartbeats, where there is hardly space for it.",
		"waits, moves, waits, to a private beat.",
	},
	["cls.hunter.lowhp.w36.stagger.048"] = {
		"Even my hair hurts! How did you manage the hair?",
		"My eyebrows ache. Eyebrows!",
		"Ow. My hair.",
	},
	["cls.hunter.lowhp.w36.stagger.049"] = {
		"tries to shout, and produces something a crow would disown.",
		"says something fierce in a very small voice.",
	},
	["cls.hunter.lowhp.w36.stagger.050"] = {
		"Thank you, left hip! The only one still turning up for work!",
		"No one ever thanks the hips, and the hips are doing everything!",
		"Fine work, hips!",
	},
	["cls.hunter.lowhp.w36.wits.001"] = {
		"A hare never runs straight. It can't afford courage, so it takes corners.",
		"Be a hare about this: crooked, sudden and rude.",
		"Zig. Then the other one.",
	},
	["cls.hunter.lowhp.w36.wits.002"] = {
		"What does an old boar do when it's losing? The same as before. It hasn't been told.",
		"Nobody ever explained losing to a boar.",
		"Be a boar that nobody told.",
	},
	["cls.hunter.lowhp.w36.wits.003"] = {
		"swells like a toad in front of a snake: all air, and plenty of it.",
		"puffs up to twice {g:his|her} real courage.",
		"puffs up. Air is cheap.",
	},
	["cls.hunter.lowhp.w36.wits.004"] = {
		"A plover drags one wing to look helpless. I'm limping already. I may as well limp with cunning.",
		"Limping, then? Let it be half a lie, like the plover's.",
		"Limp, but slyly.",
	},
	["cls.hunter.lowhp.w36.wits.005"] = {
		"Half of what a bear does is theater. I only need that half.",
		"Bears charge, stop short and go home with their pride. Which of the two stops short here?",
		"Bluff like a bear.",
	},
	["cls.hunter.lowhp.w36.wits.006"] = {
		"Cats stand sideways to look bigger. Sideways, then.",
		"Back up, side on: as big as two cats, free of charge.",
		"Look bigger. Somehow.",
	},
	["cls.hunter.lowhp.w36.wits.007"] = {
		"I promise that after this I'll sleep indoors. With neighbors. No, let's not be reckless.",
		"Get me out of this and I'll go to a wedding. A whole one, dancing included.",
		"I'll even talk to people. A few.",
	},
	["cls.hunter.lowhp.w36.wits.008"] = {
		"Things going well: the left boot is laced. End of list.",
		"The good news first. That was quick.",
	},
	["cls.hunter.lowhp.w36.wits.009"] = {
		"I've been saving one word for a great occasion. Is this it? I'd hate to waste it.",
		"One swear word left. For whom?",
	},
	["cls.hunter.lowhp.w36.wits.010"] = {
		"Say ten breaths. Two for moving, one for swearing, seven for you.",
		"How many breaths go on aiming, and how many on being scared? Cut the second lot.",
		"Few breaths. Waste none.",
	},
	["cls.hunter.lowhp.w36.wits.011"] = {
		"measures the gap by eye, dislikes it, and measures again in hope.",
		"walks through the fight in {g:his|her} head and comes out two paces short.",
	},
	["cls.hunter.lowhp.w36.wits.012"] = {
		"I'm fussy about where I lie down. Dry, level, and nobody hitting me.",
		"I wouldn't camp here, never mind fall.",
	},
	["cls.hunter.lowhp.w36.wits.013"] = {
		"declines to fall, the way a cat declines a bath.",
		"leans, eyes the ground, turns it down.",
	},
	["cls.hunter.lowhp.w36.wits.014"] = {
		"Everything is nudging me toward lying down. That's how a snare works. No.",
		"Dropping would be the obvious thing. I don't trust obvious; people hang snares there.",
	},
	["cls.hunter.lowhp.w36.wits.015"] = {
		"I always supposed it would be a lynx. Something with a bit of style.",
		"What stings is who's doing it. I'd hoped for a lynx, at the very least.",
		"This? Really? This?",
	},
	["cls.hunter.lowhp.w36.wits.016"] = {
		"I owe the cobbler for two heels. If I drop, the whole market will hear of it.",
		"Two heels and a patch, unpaid. The cobbler will dance on my grave, and in good shoes.",
		"The cobbler! I never paid him.",
	},
	["cls.hunter.lowhp.w36.wits.017"] = {
		"There's half a stew in my head that only I know how to finish. It wanted thyme.",
		"Thyme! Of course. Why now, though?",
	},
	["cls.hunter.lowhp.w36.wits.018"] = {
		"Did I shut the door? What door? I sleep under a blanket and a hat.",
		"A door left open. Whose door?",
	},
	["cls.hunter.lowhp.w36.wits.019"] = {
		"If a snare of mine is still lying out somewhere, I have to live long enough to lift it.",
		"That last snare. Please let me have taken it up.",
		"The snare. Did I lift the snare?",
	},
	["cls.hunter.lowhp.w36.wits.020"] = {
		"Why do cows all face the same way? No. Later. But why?",
		"What do moths see in candles? Later!",
	},
	["cls.hunter.lowhp.w36.wits.021"] = {
		"Oh. It's gone quiet in me, like a pond once the ducks have left.",
		"Somebody has put a lid on the noise. I can hear myself aim.",
		"How calm. How odd.",
	},
	["cls.hunter.lowhp.w36.wits.022"] = {
		"stops hurrying all at once, as water does when it reaches the lake.",
		"grows calm in the thick of it, as a deer will sometimes simply stand and look.",
		"goes calm, which is rather alarming.",
	},
	["cls.hunter.lowhp.w36.wits.023"] = {
		"I was cold. Now I'm furious, and it's like sitting down by a stove.",
		"My temper's lit. Put the kettle on it.",
		"Angry. Warm. Nice.",
	},
	["cls.hunter.lowhp.w36.wits.024"] = {
		"heats up by degrees, like a stone set beside a campfire.",
		"feeds the fire one more grudge.",
	},
	["cls.hunter.lowhp.w36.wits.025"] = {
		"Whoa, fear. It's only a sack on a fence. A large, angry sack.",
		"There now. Nobody's selling you. Stand.",
		"Whoa. Whoa, I said.",
	},
	["cls.hunter.lowhp.w36.wits.026"] = {
		"mutters low and even, as one talks to a colt with a bad idea.",
		"clicks {g:his|her} tongue softly, and something inside seems to stop kicking.",
		"says whoa, and not to the foe.",
	},
	["cls.hunter.lowhp.w36.wits.027"] = {
		"You can't outpull a frightened horse. You give it a small job. So, fear: watch the left.",
		"Fear needs a job. Here, mind the left side.",
	},
	["cls.hunter.lowhp.w36.wits.028"] = {
		"There's one plan left. It's the one I threw out first.",
		"The last plan in the sack is the one with the hole. Use it before it empties.",
		"Bad plan. Only plan. Go.",
	},
	["cls.hunter.lowhp.w36.wits.029"] = {
		"has the face of someone about to cross a river on the worse of two logs.",
		"settles on a plan and plainly wishes it were somebody else's.",
	},
	["cls.hunter.lowhp.w36.wits.030"] = {
		"I'll say I was studying how it fights. Findings so far: it does.",
		"This is study. I'm learning a lot.",
	},
	["cls.hunter.lowhp.w36.wits.031"] = {
		"Who gets my boots? Nobody I know has feet this stubborn.",
		"Whoever gets the boots, beware of the left one. It likes to lead.",
		"Nobody's having my boots.",
	},
	["cls.hunter.lowhp.w36.wits.032"] = {
		"I bet myself the crusty end of the loaf that I can take one more hit. I want that crust.",
		"Loser scrubs the pot. I loathe that pot.",
	},
	["cls.hunter.lowhp.w36.wits.033"] = {
		"Luck is a stray cat. Call it, and it sits down one pace out of reach. So I'm not calling.",
		"Never stare at luck, it shies. Put down a saucer and look away.",
	},
	["cls.hunter.lowhp.w36.wits.034"] = {
		"If I drop, who'll put up with the beast? It has habits. I never wrote them down.",
		"Only I know the beast's bad habits. Stay and explain them.",
	},
	["cls.hunter.lowhp.w36.wits.035"] = {
		"I'd hate the beast to get a low opinion of me. Lower.",
		"The beast must have views on all this. I'd like to live to learn them.",
	},
	["cls.hunter.lowhp.w36.wits.036"] = {
		"The beast has never heard of bad odds. I'd like a spoonful of that.",
		"No beast ever did sums in a fight. Copy the beast.",
	},
	["cls.hunter.lowhp.w36.wits.037"] = {
		"I still owe the beast a supper. A proper one. I can't go leaving debts like that.",
		"Whose turn is it to eat first? I say mine. Stay up and argue it.",
	},
	["cls.hunter.lowhp.w36.wits.038"] = {
		"looks for the beast first, and for the way out second.",
		"worries about the beast first, and about {g:his|her} own ribs second.",
	},
	["cls.hunter.lowhp.w36.wits.039"] = {
		"Two heads and one plan. I hope the beast has it.",
		"One of the pair has to be sensible. I'd counted on the beast.",
		"Beast, you be the clever one.",
	},
	["cls.hunter.lowhp.w36.wits.040"] = {
		"blinks at the foe like an owl woken up to be asked a favor.",
		"stares the way a woken owl stares: no threat in it, only blame.",
		"gives the foe an owl's look.",
	},
	["cls.hunter.lowhp.w36.wits.041"] = {
		"argues in whispers, loses, and stays all the same.",
		"quarrels with {g:himself|herself}, both sides short of breath.",
	},
	["cls.hunter.lowhp.w36.wits.042"] = {
		"looks left, looks right, and picks a third thing.",
		"darts looks about, like a mouse while the barn is being emptied.",
		"feels for a gap, as water does.",
	},
	["cls.hunter.lowhp.w36.wits.043"] = {
		"gives a hoarse laugh that startles nobody but {g:himself|herself}.",
		"laughs, hears it, and stops.",
	},
	["cls.hunter.lowhp.w36.wits.044"] = {
		"holds on like a limpet that has felt the knife.",
		"hangs on like a tick, and looks about as charming.",
		"stays. It seems to annoy everyone.",
	},
	["cls.hunter.lowhp.w36.wits.045"] = {
		"recites the names of knots, one after another, until the breath falls into step.",
		"whispers reef, bowline, clove, as others whisper prayers.",
	},
	["cls.hunter.pet_call.w36.come.001"] = {
		"We look at each other. I blink first, which settles a good deal.",
		"First one to look away carries the pack. Ah. Me, then.",
		"A staring match, apparently. It won.",
	},
	["cls.hunter.pet_call.w36.come.002"] = {
		"Half the dirt of the region came with it, and the better half is now on me.",
		"Dirt on it. Dirt on me. We match.",
		"Its dust is my dust now.",
	},
	["cls.hunter.pet_call.w36.come.003"] = {
		"I had just cleaned this sleeve. One lean, and it lists every place that animal has been.",
		"Clean clothes: a short story.",
	},
	["cls.hunter.pet_call.w36.come.004"] = {
		"There's a seed stuck to it. Some plant has just hired my beast as a carter.",
		"It carries seeds about for free. I charge for that sort of thing.",
		"One seed aboard. No fare paid.",
	},
	["cls.hunter.pet_call.w36.come.005"] = {
		"Fish. It smells of fish. I have questions; it has nothing to say.",
		"Old fish, wet rope, something sweet. I was happier before I made the list.",
		"That smell. No, explain it from there.",
	},
	["cls.hunter.pet_call.w36.come.006"] = {
		"With that smell beside me, anyone with a nose knows I'm coming. So much for surprises.",
		"Anyone with a nose has been warned.",
	},
	["cls.hunter.pet_call.w36.come.007"] = {
		"Bad moment. It's always a bad moment. That's how I know the beast is mine.",
		"Was there no worse moment? Don't answer.",
		"What timing. Dreadful, but what timing.",
	},
	["cls.hunter.pet_call.w36.come.008"] = {
		"{pet} has a gift for turning up exactly when I'm scratching myself.",
		"Mid-scratch, {pet}. You saw nothing.",
	},
	["cls.hunter.pet_call.w36.come.009"] = {
		"A pause, a slow turn, one long look at nothing. It has studied with actors.",
		"All that was missing was a curtain.",
	},
	["cls.hunter.pet_call.w36.come.010"] = {
		"I hear it before I see it, and I know that noise: something being knocked over.",
		"Noise first, beast second, bill third.",
		"Something fell over. So it's here.",
	},
	["cls.hunter.pet_call.w36.come.011"] = {
		"A scrape, a thump, then a very sly silence. I can hear you being sly.",
		"Nothing is as loud as that animal trying to be quiet.",
		"Stop creeping. I can hear it.",
	},
	["cls.hunter.pet_call.w36.come.012"] = {
		"It has a sound for arriving. I've tried making it myself, with nobody about. Just as well.",
		"I'd know that noise in a full market.",
	},
	["cls.hunter.pet_call.w36.come.013"] = {
		"One look around, and not a kind verdict.",
		"You don't like it here? Neither do I. I'm just not allowed to show it the way you do.",
		"Don't make that noise. Somebody may be fond of this place.",
	},
	["cls.hunter.pet_call.w36.come.014"] = {
		"{pet} studies the spot I picked and moves two steps off. It's better there. That's what stings.",
		"Two steps over, says {pet}. It's right.",
	},
	["cls.hunter.pet_call.w36.come.015"] = {
		"It goes round the edges first, slowly, the way I'd check a rented room.",
		"First the place. Then, maybe, me.",
	},
	["cls.hunter.pet_call.w36.come.016"] = {
		"You're chewing. What are you chewing? I haven't given you anything.",
		"It arrived chewing. I've counted my straps, and I'm one short.",
		"Swallow it or drop it. Not in my hand.",
	},
	["cls.hunter.pet_call.w36.come.017"] = {
		"It has put something in front of me. A present, I think. It used to be alive, or a hat.",
		"For me? How kind. What is it?",
		"It's a gift. Best not ask of what.",
	},
	["cls.hunter.pet_call.w36.come.018"] = {
		"That was a buckle. I know, because I know whose.",
		"There goes the good strap. A short life, but a useful one.",
		"It ate the buckle. Of course it did.",
	},
	["cls.hunter.pet_call.w36.come.019"] = {
		"All according to plan. I'd only like to have been told the plan.",
		"Of course it was meant to come out right there. Once a thing has happened, I always wanted it.",
		"My idea. All of it. Even the crash.",
	},
	["cls.hunter.pet_call.w36.come.020"] = {
		"I raise one hand like a great commander, and the beast appears. I was only swatting a fly.",
		"Such a gesture. It was only for a fly.",
	},
	["cls.hunter.pet_call.w36.come.021"] = {
		"There was space here a moment ago. I distinctly remember space.",
		"How can one animal be on every side of me?",
		"Move over. Further. I need somewhere too.",
	},
	["cls.hunter.pet_call.w36.come.022"] = {
		"Somehow I've ended up on the outer edge of my own spot.",
		"I was here first. You wouldn't guess it.",
	},
	["cls.hunter.pet_call.w36.come.023"] = {
		"People see something that might eat them. I see something that's afraid of buckets.",
		"Travelers make way for it. If they only knew about the bucket.",
		"Terror of all roads. Fears buckets.",
	},
	["cls.hunter.pet_call.w36.come.024"] = {
		"Does it bite? people always ask. Everything bites. Ask whether it wants to.",
		"They'll ask me if it bites. I'll say that depends on their manners.",
		"Does it bite? No. It considers.",
	},
	["cls.hunter.pet_call.w36.come.025"] = {
		"A mother would pull her child away. The child would want to come closer. I'm with the child.",
		"Children understand it at once. Grown folk measure the mouth.",
	},
	["cls.hunter.pet_call.w36.come.026"] = {
		"So much for the short way. The short way has a ladder in it.",
		"New plan: no ladders, no very small boats, no inns that value their quiet.",
		"Strike the ladder from the plan.",
	},
	["cls.hunter.pet_call.w36.come.027"] = {
		"Two suppers to find. Mine comes second.",
		"Everything I'd planned must now be done with something leaning on me.",
	},
	["cls.hunter.pet_call.w36.come.028"] = {
		"I had a route. Now it has stops in it.",
		"We'll stop wherever something smells interesting. Everywhere, in other words.",
	},
	["cls.hunter.pet_call.w36.come.029"] = {
		"Strange how straight I stand now. Nothing about me has changed except who's watching.",
		"I'd walk up to a giant just now. That's exactly the trouble.",
		"Careful. Brave lives next door to stupid.",
	},
	["cls.hunter.pet_call.w36.come.030"] = {
		"A minute ago I'd have tried the bad ledge. Now there's somebody who would follow me onto it.",
		"It copies me. Worst ideas first.",
	},
	["cls.hunter.pet_call.w36.come.031"] = {
		"{pet}! Oh, good. I was down to the last of my bad ideas.",
		"Whatever was worrying me, {pet}, can start worrying about you.",
		"{pet}. And my stomach unknots, the coward.",
	},
	["cls.hunter.pet_call.w36.come.032"] = {
		"{pet} comes slowly, looking at the satchel, then at me, so I'll see the connection.",
		"I know, {pet}. Food, then apologies.",
	},
	["cls.hunter.pet_call.w36.come.033"] = {
		"{pet} arrives as if there were music.",
		"Whatever you're so pleased about, {pet}, save some for later.",
		"Mind the enthusiasm, {pet}. I've only the one pair of knees.",
	},
	["cls.hunter.pet_call.w36.come.034"] = {
		"An animal decides to stand next to me. I still find that odd, and I keep quiet about it.",
		"It could be anywhere at all. It's here.",
		"I never worked out why it stays. I never ask, either.",
	},
	["cls.hunter.pet_call.w36.come.035"] = {
		"Trappers say a beast greets you with the face of the last thing it saw. This one saw a rock.",
		"Going by its face, the last thing it looked at was a rock.",
	},
	["cls.hunter.pet_call.w36.come.036"] = {
		"I had its attention for a whole instant. Then a moth went by.",
		"It greeted me, then a moth, then the spot where the moth had been.",
		"Hello. Oh. You've seen a moth.",
	},
	["cls.hunter.pet_call.w36.greet.001"] = {
		"What does it see when it looks at me? The one who brings dinner, I hope, and not dinner.",
		"I'd give a silver piece to know what I am in that head.",
		"Leader, larder, or thing with a bag?",
	},
	["cls.hunter.pet_call.w36.greet.002"] = {
		"Never stare straight at a beast. Look a little to one side, like a polite guest. So. Now we've met.",
		"A sidelong look each. Manners observed.",
	},
	["cls.hunter.pet_call.w36.greet.003"] = {
		"{pet} keeps looking from my hands to my face, checking that they agree.",
		"Hands open, {pet}. Nothing in them. Look as long as you like.",
		"My hands are empty. You may check.",
	},
	["cls.hunter.pet_call.w36.greet.004"] = {
		"I smell of it already. In any tavern they'll leave me a whole bench.",
		"We smell the same. One worry fewer: I've stopped noticing.",
		"Which of us is it? Hard to say.",
	},
	["cls.hunter.pet_call.w36.greet.005"] = {
		"It leans on me the way one leans on a fence.",
		"To my beast I'm a post: useful, upright, good for leaning on.",
		"It needed a wall. I got the job.",
	},
	["cls.hunter.pet_call.w36.greet.006"] = {
		"No greeting. It looks past me as it would past a coat on a peg.",
		"I've been greeted more warmly by doors.",
	},
	["cls.hunter.pet_call.w36.greet.007"] = {
		"It has settled on my foot. Not beside it. On it. The foot is a cushion now, it seems.",
		"That's my foot. No, stay. I have two.",
	},
	["cls.hunter.pet_call.w36.greet.008"] = {
		"First order: stay. And it stays, in the sense that it's still in the world.",
		"I said stay. It heard a suggestion.",
		"Stay. No. Stay. That's following. Stay.",
	},
	["cls.hunter.pet_call.w36.greet.009"] = {
		"I point. It looks at my finger with great interest. To be fair, it's a good finger.",
		"Over there. No, not the finger. Where the finger goes.",
		"The finger isn't the order.",
	},
	["cls.hunter.pet_call.w36.greet.010"] = {
		"I was going to start with: sit. Then I took a good look at who I was asking, and said: wait.",
		"Can it sit? Does it bend that way?",
	},
	["cls.hunter.pet_call.w36.greet.011"] = {
		"I give an order; it does what it was about to do anyway. Both sides are satisfied.",
		"The trick is to order what it's already doing. Breathe! Perfect.",
		"Do exactly that. See? Obedience.",
	},
	["cls.hunter.pet_call.w36.greet.012"] = {
		"Front, back, sides, underneath if it lets me. It doesn't let me.",
		"Hold still. This isn't petting. I'm looking for holes.",
		"Turn round. All the way. Is that new?",
	},
	["cls.hunter.pet_call.w36.greet.013"] = {
		"I check it over for scrapes and find two. On my own knuckles.",
		"Beast: whole. Me: splinters.",
	},
	["cls.hunter.pet_call.w36.greet.014"] = {
		"I count the parts. The sum comes out right, though one of them objected to being counted.",
		"All parts present. One of them swatted me.",
	},
	["cls.hunter.pet_call.w36.greet.015"] = {
		"Stop smiling. You're supposed to look dangerous.",
		"I can feel my face doing something. Serious, now. Serious.",
		"My stern face. It lasted until just now.",
	},
	["cls.hunter.pet_call.w36.greet.016"] = {
		"I didn't know I was frowning until that animal came along and the frown had nowhere to sit.",
		"So that was a frown. It's gone now.",
	},
	["cls.hunter.pet_call.w36.greet.017"] = {
		"There's a word I only use for {pet}. It isn't a real word. I'd deny it under oath.",
		"What I just called {pet} stays between the two of us.",
		"Hello, you horrible dumpling.",
	},
	["cls.hunter.pet_call.w36.greet.018"] = {
		"My voice climbs when I talk to it. I hear it happen and can't find the way down.",
		"Who's talking like a nursemaid? Oh. Me.",
	},
	["cls.hunter.pet_call.w36.greet.019"] = {
		"With people I say three words and regret two. With it I can't seem to stop.",
		"Listen to me chatter. Put a person there and I'd be studying my boots.",
	},
	["cls.hunter.pet_call.w36.greet.020"] = {
		"Not a handsome animal, I'm told. I look and look, and I can't see what they mean.",
		"Handsome thing. I won't hear otherwise.",
	},
	["cls.hunter.pet_call.w36.greet.021"] = {
		"Rules. No eating my customers. No eating my lunch. No eating anything that can still argue.",
		"Rule one: don't chase what's faster. Rule two: don't chase what's bigger. Rule three I forget, but obey it.",
		"Those were the rules. You saw a beetle.",
	},
	["cls.hunter.pet_call.w36.greet.022"] = {
		"If I say run, run. Don't stop to see whether I'm running. I'll be running.",
		"Whoever runs first, runs. No manners.",
	},
	["cls.hunter.pet_call.w36.greet.023"] = {
		"{pet}, to begin with: I feed you, and you don't feed on me. The rest we'll work out.",
		"Don't eat me, {pet}. Don't get eaten.",
	},
	["cls.hunter.pet_call.w36.greet.024"] = {
		"My hands slow down when it's near. Sudden moves are for other people.",
		"Slow hands, low voice. A better me.",
	},
	["cls.hunter.pet_call.w36.greet.025"] = {
		"If there's trouble about, {pet}, go and introduce yourself.",
		"Should anything come at me, {pet}, be rude to it.",
		"{pet}, be large.",
	},
	["cls.hunter.pet_call.w36.greet.026"] = {
		"{pet} looks well. Good weight, slow breath, nothing to ask me for. I feel dismissed.",
		"{pet} needs nothing. I offer anyway.",
	},
	["cls.hunter.pet_call.w36.greet.027"] = {
		"Allow me. {pet}, who has the good sense. And I, who have the weapon.",
		"Introductions, in order of importance. {pet}. Then me.",
	},
	["cls.hunter.pet_call.w36.greet.028"] = {
		"I say {pet} out loud once, just to see what turns.",
		"{pet}. Good name. One of these days it may even answer to it.",
		"It knows its name. It also knows when not to.",
	},
	["cls.hunter.pet_call.w36.greet.029"] = {
		"No greetings between {pet} and me. One greets guests.",
		"I don't look up, and {pet} doesn't hurry.",
		"{pet}? Mm. Yes. Just stand there.",
	},
	["cls.hunter.pet_call.w36.greet.030"] = {
		"Some would look at it and reckon what the parts would fetch. I can do that sum. I'd rather not.",
		"It's breathing. So it isn't for sale.",
	},
	["cls.hunter.pet_call.w36.greet.031"] = {
		"Now I have an audience, and it always looks very hard at the place I missed.",
		"Please don't watch me aim. Then I have to explain myself.",
		"An audience. Good. I will miss by less.",
	},
	["cls.hunter.pet_call.w36.habit.001"] = {
		"Try explaining a door to a beast: a wall that changes its mind if you own the key.",
		"People shut doors, then stand there knocking on them. To a beast we must seem unwell.",
		"Doors, {pet}. They baffle me too.",
	},
	["cls.hunter.pet_call.w36.habit.002"] = {
		"I hand over little metal disks and people give me food. To a beast that must be the best trick I know.",
		"Coins can't be eaten. Any beast works that out before we do.",
	},
	["cls.hunter.pet_call.w36.habit.003"] = {
		"Thirty people, one counter, and nobody bites anybody. To a beast, a queue must be pure mystery.",
		"How do I explain queues to you, {pet}?",
		"To a beast, whoever waits in line simply isn't hungry enough.",
	},
	["cls.hunter.pet_call.w36.habit.004"] = {
		"Who goes in front? Whoever knows the way. Which settles nothing.",
		"After you. No, please, after you. We'll grow roots here.",
		"You first, then. You'd only insist.",
	},
	["cls.hunter.pet_call.w36.habit.005"] = {
		"You can tell a beast anything at all, and the beauty of it is that no advice comes back.",
		"I'm not talking to myself. I'm talking to you. There's a difference.",
		"The best listener there is. Or not listening.",
	},
	["cls.hunter.pet_call.w36.habit.006"] = {
		"I cook, I mend, I carry, I pay. The beast turns up, and gets all the admiration.",
		"The chores are shared out. I do them.",
	},
	["cls.hunter.pet_call.w36.habit.007"] = {
		"Two opinions and a single road. Somebody is going to have to pretend.",
		"You want that way. I wanted the other. Wanted, you'll notice.",
	},
	["cls.hunter.pet_call.w36.habit.008"] = {
		"Start scolding a beast and before long you're the one apologizing. Surely it isn't only me.",
		"I had a whole scolding ready. Then you looked at me.",
		"Stern. I'm being stern. It's no use.",
	},
	["cls.hunter.pet_call.w36.habit.009"] = {
		"What must it make of boots? I shut my feet in two boxes and then complain about my feet.",
		"Buckles, laces, buttons. It was born dressed.",
	},
	["cls.hunter.pet_call.w36.habit.010"] = {
		"I did raise the matter of who carries the pack. One look, and I put it back on my own shoulders.",
		"Don't trouble yourself about the pack.",
	},
	["cls.hunter.pet_call.w36.habit.011"] = {
		"House rules: no begging, no stealing, no staring. The last one goes for me as well.",
		"One rule: what I drop is yours. Even if I drop it on purpose.",
	},
	["cls.hunter.pet_call.w36.habit.012"] = {
		"I don't have your words down. That sound means yes, or hungry, or keep off my things.",
		"Was that a yes? I'll say it was.",
		"One sound means hungry. I know that one.",
	},
	["cls.hunter.pet_call.w36.habit.013"] = {
		"I put the food down and move away. The beast pretends to have seen neither the food nor me.",
		"Eat. I'm looking somewhere else.",
		"I won't stare. I'd hate it too.",
	},
	["cls.hunter.pet_call.w36.habit.014"] = {
		"Sleeping arrangements, for now: you over there, me over here, and neither really asleep.",
		"Sleep over there. I'll lie here and listen to you not sleeping.",
		"For now, nobody turns a back to sleep.",
	},
	["cls.hunter.pet_call.w36.habit.015"] = {
		"For sleeping, the system is simple: the beast gets the warm side, I get what's left.",
		"My blanket. Our blanket. Your blanket.",
	},
	["cls.hunter.pet_call.w36.habit.016"] = {
		"It knows come, stay and leave that alone. It regards them as three opinions.",
		"It knows all my orders, and which ones I'll forget.",
		"You heard, {pet}. I know you heard.",
	},
	["cls.hunter.pet_call.w36.habit.017"] = {
		"It eats things I wouldn't step over, then gets to my cooking and hesitates.",
		"When the beast turns down my stew, I take the hint and eat bread.",
		"Not even you want my stew?",
	},
	["cls.hunter.pet_call.w36.habit.018"] = {
		"I point. {pet} looks where I'm pointing, then at me, with some pity. I point somewhere else.",
		"It corrects me. Politely, so far.",
		"When the beast won't budge, the first thing I check is my own idea.",
	},
	["cls.hunter.pet_call.w36.habit.019"] = {
		"We never agree on where to stop. I like a view. What the beast likes, I couldn't tell you.",
		"Same argument, same ending: we stop where you say.",
		"Fine, we rest where you like. As ever.",
	},
	["cls.hunter.pet_call.w36.habit.020"] = {
		"I used to explain the whole plan to the beast. Now I just say the part with food in it.",
		"The whole plan, {pet}, or only the food?",
	},
	["cls.hunter.pet_call.w36.habit.021"] = {
		"I go stock-still to listen, right in the middle of a sentence. I know exactly who I got that from.",
		"I eat faster than I used to. Guess why.",
		"I stare at people who talk now. That's you.",
	},
	["cls.hunter.pet_call.w36.habit.022"] = {
		"It learned to wait for my shot. I learned to look where it was standing. One of those was urgent.",
		"We used to get in each other's way. Now it's a technique.",
		"Still underfoot, you and I. But skillfully.",
	},
	["cls.hunter.pet_call.w36.habit.023"] = {
		"I know its sulks by name: the dinner one, the bath one, the one where I was wrong.",
		"I could tell your sulks apart in the dark.",
		"{pet} has three silences. I've earned them all.",
	},
	["cls.hunter.pet_call.w36.habit.024"] = {
		"I know what I'm like after one missed meal. And I'm the one who's meant to remember.",
		"I had exactly one duty: dinner.",
	},
	["cls.hunter.pet_call.w36.habit.025"] = {
		"I'd give an order, but on that stomach I wouldn't listen to me either.",
		"Sulk all you like. You have a case.",
		"I won't ask for a thing until that bowl is empty.",
	},
	["cls.hunter.pet_call.w36.habit.026"] = {
		"No quarrels, no begging, no grudges. We're like two neighbors with a good hedge between them.",
		"Peace, {pet}. Let's see how long I can keep it.",
	},
	["cls.hunter.pet_call.w36.habit.027"] = {
		"It eats until it's had enough, and then it stops. I've never managed that at any table.",
		"Full, and it stops. I'd have had seconds.",
	},
	["cls.hunter.pet_call.w36.habit.028"] = {
		"This beast is doing better than I am, and on my money.",
		"One of us lives well, {pet}, and one of us pays.",
		"Your good mood ate my dinner. Worth it.",
	},
	["cls.hunter.pet_call.w36.habit.029"] = {
		"Cheerful and well behaved. I'll bring this up when I have to explain the other times.",
		"Do exactly this when people are watching.",
		"Perfect manners. It won't last. I'll enjoy it.",
	},
	["cls.hunter.pet_call.w36.tie.001"] = {
		"On paper I'm the one in charge. It can't read, so it hasn't heard.",
		"I give orders. It gives them thought.",
		"Which of us is in charge? Don't answer.",
	},
	["cls.hunter.pet_call.w36.tie.002"] = {
		"I bring the food, I clean up, and I never see a tip. That's not a master. That's an innkeeper.",
		"Its master? I'm the kitchen.",
	},
	["cls.hunter.pet_call.w36.tie.003"] = {
		"Fair shares: half for you, half for me, and then whatever I'm too slow to finish.",
		"Equal shares, {pet}. Pick the bigger.",
	},
	["cls.hunter.pet_call.w36.tie.004"] = {
		"Buy food for a beast and every grocer asks how many you are at home.",
		"It costs more to feed than I do. It's also more use.",
		"Saves on clothes. Eats the savings.",
	},
	["cls.hunter.pet_call.w36.tie.005"] = {
		"How do you say sorry to a beast? Slowly, a little sideways, and with something to eat.",
		"Sorry. It'd sound better with food.",
		"An apology it can't eat is no apology.",
	},
	["cls.hunter.pet_call.w36.tie.006"] = {
		"I owe a beast three things: food, fair warning, and never being the first to run.",
		"My word on it, {pet}: I won't run first.",
		"It never asks for a promise. Have one.",
	},
	["cls.hunter.pet_call.w36.tie.007"] = {
		"People bring up its manners. It has never once brought up theirs.",
		"Of the two of us, I'm the rude one.",
	},
	["cls.hunter.pet_call.w36.tie.008"] = {
		"A mule carries the bags. A hen pays in eggs. I had to go and make my life interesting.",
		"Some people keep a canary. It sings, it eats seeds, it fits on a shelf. I try not to think about it.",
		"Hen keepers don't know their luck.",
	},
	["cls.hunter.pet_call.w36.tie.009"] = {
		"A beast can't open a jar. I can't feel trouble coming. Put together, we make one capable creature.",
		"Buttons are mine. The dark is yours.",
		"What I do badly, you do half asleep.",
	},
	["cls.hunter.pet_call.w36.tie.010"] = {
		"How this could end is a thing I don't think about. I did it once, and once was plenty.",
		"Don't you dare go before I do. There, I've thought it. Enough.",
		"I won't finish that thought. Come here.",
	},
	["cls.hunter.pet_call.w36.tie.011"] = {
		"When it behaves, it's with me. When it doesn't, I'm only passing through.",
		"Good? I trained it. Bad? Whose is that?",
	},
	["cls.hunter.pet_call.w36.tie.012"] = {
		"To a beast I'm probably a smell with a voice attached. I've been called worse.",
		"What do I smell of, to you? No, keep it.",
	},
	["cls.hunter.pet_call.w36.tie.013"] = {
		"It has a name from me. I must have one from it, and I doubt it's flattering.",
		"And what do you call me, {pet}?",
	},
	["cls.hunter.pet_call.w36.tie.014"] = {
		"If trouble wants one of us, let it be me. I only hope the beast isn't thinking the same.",
		"No heroics. Foolishness is my half of the work.",
	},
	["cls.hunter.pet_call.w36.tie.015"] = {
		"There's no rope between me and the beast. Sometimes I look at it, the nothing that holds us together.",
		"No rope, no chain. And look who's here.",
	},
	["cls.hunter.pet_call.w36.tie.016"] = {
		"There are people who'd pay to watch a beast fight for show. They can keep the money and the show.",
		"No wagers, no tricks, no dancing. You have my word.",
	},
	["cls.hunter.pet_call.w36.tie.017"] = {
		"With a beast you never lie awake wondering what it meant by that.",
		"No hints, no gossip, no small talk. Bliss.",
	},
	["cls.hunter.pet_call.w36.tie.018"] = {
		"If I take a wrong turn now, two of us are lost, and one of the two was trusting the other.",
		"With you, my wrong turns count double.",
	},
	["cls.hunter.pet_call.w36.tie.019"] = {
		"What's that look for? Have I done something, or am I about to?",
		"The truth, {pet}. Is it my face?",
	},
	["cls.hunter.pet_call.w36.tie.020"] = {
		"It frightens me a little. About the right amount, I think, and I think it knows the dose.",
		"A little fear keeps us both polite.",
	},
	["cls.hunter.pet_call.w36.tie.021"] = {
		"I own a weapon, a pack and a spoon. The beast I'm merely allowed to stand beside.",
		"I own one spoon. I don't own you.",
	},
	["cls.hunter.pet_call.w36.tie.022"] = {
		"My bad ideas go better when there's somebody to disapprove of them.",
		"If it fails, {pet}, it was your idea.",
	},
	["cls.hunter.pet_call.w36.tie.023"] = {
		"We're still being careful with each other. It can't last, and I hope it doesn't.",
		"You're polite, I'm polite. Exhausting.",
		"{pet} and I still mind our manners.",
	},
	["cls.hunter.pet_call.w36.tie.024"] = {
		"There must be a lot of things that worry a beast. I'm trying to find out which of them are me.",
		"What is it, {pet}? The boots, the voice, the hands?",
	},
	["cls.hunter.pet_call.w36.tie.025"] = {
		"I've told it what sort of person I am. It's waiting to see.",
		"Never mind what I say. Watch what I do. It's usually better.",
	},
	["cls.hunter.pet_call.w36.tie.026"] = {
		"It remembers when I was so sure of the way. It doesn't reproach me. It just slows down a little.",
		"You still think about that shortcut of mine. It shows.",
		"One bad shortcut, {pet}. One. Let it go.",
	},
	["cls.hunter.pet_call.w36.tie.027"] = {
		"Neither of us keeps score. Just as well, I'd be a long way behind.",
		"I owe you one. Several. Never mind.",
		"We're even, {pet}. No? No, I thought not.",
	},
	["cls.hunter.pet_call.w36.tie.028"] = {
		"It knows where I keep the good food, which pocket is a lie, and how I sound when I'm scared.",
		"You know too much, {pet}. Lucky you don't talk.",
	},
	["cls.hunter.pet_call.w36.tie.029"] = {
		"I catch myself wondering how long beasts live. Then I quickly find something that needs mending.",
		"Sooner or later. No. That can stay outside.",
		"How long do we have? Enough. Eat.",
	},
	["cls.hunter.pet_call.w36.tie.030"] = {
		"If I vanished, the beast would manage. If it did, I'd be left standing there with two dinners.",
		"I cook for two now without noticing.",
		"Without you, who would I complain to?",
	},
	["cls.hunter.pet_call.w36.tie.031"] = {
		"What has this beast cost me? I start the sum now and then, and lose interest at the good part.",
		"Sell you? I'd sell my own knees first.",
	},
	["cls.hunter.pet_call.w36.tie.032"] = {
		"They say keeper and beast grow alike. I had a good look at {pet}. I've had worse news.",
		"If we're growing alike, {pet}, I'm the one gaining.",
		"Told we look alike, I say thank you.",
	},
	["cls.hunter.pet_call.w36.tie.033"] = {
		"That's hunger looking at me, and I know exactly who it's blaming.",
		"You're hungry and I'm ashamed. Yours first.",
		"I know. Food. I know.",
	},
	["cls.hunter.pet_call.w36.tie.034"] = {
		"It could leave. All that keeps it here is a good opinion of me, and that's wearing thin.",
		"If you left, {pet}, I'd have to agree with you.",
		"It stays. Lately I haven't earned that.",
	},
	["cls.hunter.pet_call.w36.tie.035"] = {
		"The beast is fed, calm, and wants nothing from me. I hardly know where to put my hands.",
		"No complaints? None whatever?",
		"You're at peace. I'll try not to spoil it.",
	},
	["cls.hunter.pet_call.w36.tie.036"] = {
		"Some people need to be adored. I'm happy with a beast that puts up with me.",
		"You can stand me, {pet}. High praise.",
		"It tolerates me. That's plenty.",
	},
	["cls.hunter.pet_call.w36.tie.037"] = {
		"In a mood like that, I could ask the beast for anything. I'd better make it something sensible.",
		"You'd follow me anywhere. Go easy on that.",
		"All that trust, {pet}. I'd better deserve it.",
	},
	["cls.hunter.pet_call.w36.tie.038"] = {
		"I'd like to be glad the way a beast is glad: all over, and never mind who's looking.",
		"Teach me that. Being so pleased, I mean.",
	},
	["cls.hunter.quest_complete.w36.fee.001"] = {
		"I've nothing against eggs as wages. It's the change that worries me. What does one give back from a duck egg?",
		"Eggs are honest wages. Nobody spends them twice, and if you've been cheated the smell will tell you.",
		"The trouble with eggs as pay is that sooner or later you have to walk past a fox.",
	},
	["cls.hunter.quest_complete.w36.fee.002"] = {
		"I take coin, candles, dried meat and decent socks.",
		"No coin? Smoked fish will do. Everyone understands smoked fish.",
		"Pay me in soup, by all means. But I choose the bowl.",
	},
	["cls.hunter.quest_complete.w36.fee.003"] = {
		"shakes a purse that isn't there close to one ear, and seems to hear mostly onions.",
		"holds an invisible egg up to the light, turns it once, and finds it acceptable.",
	},
	["cls.hunter.quest_complete.w36.fee.004"] = {
		"A farmer's favor is worth a dry hayloft. A rich man's favor is worth a fine story about a favor.",
		"I'd sooner be owed a hayloft than a purse. No one can rob me of a hayloft on the way home.",
	},
	["cls.hunter.quest_complete.w36.fee.005"] = {
		"Free once is kindness. Free twice, and it's the going rate.",
		"Feed one gull and you've opened an inn. Free work goes the same way.",
		"Do a thing for nothing and you find out how many cousins people have.",
	},
	["cls.hunter.quest_complete.w36.fee.006"] = {
		"pats each pocket in turn, like someone going round a henhouse counting hens.",
		"cups both hands carefully around nothing at all, as if wages might still hatch.",
	},
	["cls.hunter.quest_complete.w36.fee.007"] = {
		"My fee? What you'd give to have a fence mended, and a bit more, because fences don't bite.",
		"I charge like a fence-mender, plus whatever the thing has in the way of teeth.",
		"There's one price for finding it, and another if it's cross when found.",
	},
	["cls.hunter.quest_complete.w36.fee.008"] = {
		"I haggle the way a deer crosses a road: I stop halfway and stare.",
		"Silence works for me everywhere except over money. There, the first thing to give way is my tongue.",
		"I can keep still for half a day. I can't keep a straight face over two coppers.",
	},
	["cls.hunter.quest_complete.w36.fee.009"] = {
		"Five. No? Three, then, and my apologies.",
		"I always ask for less than they were about to offer. I can see it on their faces, afterward.",
		"My final offer? Why, what was yours?",
	},
	["cls.hunter.quest_complete.w36.fee.010"] = {
		"A good haggler pretends to leave. I pretend to leave and then, out of habit, I've left.",
		"The trick is to walk off and be called back. I walk off too well. By the time they call, I'm over the hill.",
	},
	["cls.hunter.quest_complete.w36.fee.011"] = {
		"tries out a hard face for some future bargain, and keeps it up until a fly lands on it.",
		"names a price to the empty air, and lowers it when the air says nothing.",
		"lifts {g:his|her} chin like a person about to ask for more, and asks for nothing.",
	},
	["cls.hunter.quest_complete.w36.fee.012"] = {
		"A lame ewe at the bottom of a ravine, I can find. A customer who owes me three silver, in a room with one door, no.",
		"Nothing alive hides as well as someone who'll pay you next week.",
		"'Next market day,' they say. There's a whole species that lives only on next market day.",
	},
	["cls.hunter.quest_complete.w36.fee.013"] = {
		"Late payers forget one detail: finding people is part of my trade.",
		"Owe me, if you like. I'm very good at sitting outside a door.",
	},
	["cls.hunter.quest_complete.w36.fee.014"] = {
		"Those with little pay on the spot, in small coins, already counted. It's the big houses that have to look for the key.",
		"The bigger the gate, the longer you stand at it with your hand out.",
	},
	["cls.hunter.quest_complete.w36.fee.015"] = {
		"spreads {g:his|her} weight evenly over both feet, like someone who could outwait the slowest purse in the world.",
		"looks down at one open palm, allows it a reasonable amount of time, and closes it.",
	},
	["cls.hunter.quest_complete.w36.fee.016"] = {
		"Hits are charged. Misses I throw in for nothing.",
		"The price includes one miss. Two, if there's an audience.",
	},
	["cls.hunter.quest_complete.w36.hire.001"] = {
		"Half the trade is cats. Nobody warns you about the cats.",
		"People picture me facing lions. Mostly they ask about something tabby that didn't come in for supper.",
		"A cat never gets lost. It knows exactly where it is, and it heard you calling.",
	},
	["cls.hunter.quest_complete.w36.hire.002"] = {
		"crouches, says 'puss, puss' to nothing at all, and gets up with great professional dignity.",
		"holds two fingers low, as one does for a cat that is making up its mind, and waits.",
	},
	["cls.hunter.quest_complete.w36.hire.003"] = {
		"A noise in the wall? Mice. A noise that stops when you knock? Clever mice.",
		"If it scratches, it's alive. If it drips, call for a different trade.",
		"Nine strange noises in ten are a shutter. The tenth is worth getting up for.",
	},
	["cls.hunter.quest_complete.w36.hire.004"] = {
		"They want a shortcut. I show them one. Nobody has ever asked me for a second.",
		"Everybody believes I know a secret way through. I know the way they know. I just complain less about the thorns.",
		"Everyone is after the short way. The short way is after their ankles.",
	},
	["cls.hunter.quest_complete.w36.hire.005"] = {
		"mutters 'strange noises' in an undertone, the way a baker might say 'burnt, all of it'.",
		"murmurs a short list of animals that might fit some old complaint, and crosses out 'bear'.",
	},
	["cls.hunter.quest_complete.w36.hire.006"] = {
		"People bring me droppings in a handkerchief and ask what it was. Then they want the handkerchief back.",
		"What other trade gets handed dung in a napkin and asked for an opinion?",
	},
	["cls.hunter.quest_complete.w36.hire.007"] = {
		"My mouth says yes while the ears are still on their way to hear the rest.",
		"Say 'there's an animal in it' and I've agreed. Best if that doesn't get about.",
		"At the first word I'm off like a hare, only toward the trouble.",
	},
	["cls.hunter.quest_complete.w36.hire.008"] = {
		"'Oh, and I nearly forgot.' There it is, that's the job. The rest was wrapping.",
		"I tend to say yes at 'could you'. It's early, I know.",
		"Next time I'll wait for the 'but' before I agree. It always turns up.",
	},
	["cls.hunter.quest_complete.w36.hire.009"] = {
		"practices saying 'let me think about it' in a low voice, and does not sound convincing.",
		"chews on the words 'I'll have to see', like a mule given a suspicious carrot.",
	},
	["cls.hunter.quest_complete.w36.hire.010"] = {
		"I say yes quickly because a long conversation frightens me more than a bear does.",
		"A quick yes gets me out of the door. That's all the reasoning there is, and it costs me a great deal of walking.",
		"Agreeing is the shortest way out of a room full of people.",
	},
	["cls.hunter.quest_complete.w36.hire.011"] = {
		"Jobs are like puppies. Before you say how sweet, look at the size of the feet.",
		"Every small errand has a mother somewhere. You meet her later.",
		"It's the cub they tell you about. Nobody mentions how big the den is.",
	},
	["cls.hunter.quest_complete.w36.hire.012"] = {
		"'While you're out there.' Four words, and the hair stands up on my neck.",
		"A small errand? How many teeth has it got?",
		"A little job is like a little bear. Ask how many months old it is.",
	},
	["cls.hunter.quest_complete.w36.hire.013"] = {
		"'Quick' means eat before you leave. 'Little' means take a blanket. 'Nothing, really' means tell someone where you've gone.",
		"When a task is described with a wave of the hand, I pack for three days.",
	},
	["cls.hunter.quest_complete.w36.hire.014"] = {
		"measures something small between finger and thumb, then lets the two drift a good deal farther apart.",
		"shows with both hands the size of a thing as told, and then the size such things have when found.",
	},
	["cls.hunter.quest_complete.w36.hire.015"] = {
		"Never trust directions from someone with clean boots.",
		"They point with great confidence. What they point at is generally a wall.",
		"Ask the way of whoever keeps geese. They've had to go and fetch them back from everywhere.",
	},
	["cls.hunter.quest_complete.w36.hire.016"] = {
		"'You can't miss it.' Oh, but I can. It only takes someone saying so.",
		"Left at the big rock, they say. Have you any idea how many big rocks there are?",
		"Follow the stream, they say. Which way? A stream has two ends.",
	},
	["cls.hunter.quest_complete.w36.hire.017"] = {
		"The best directions go by smell: past the tanner, left at the bakery, stop when you start to miss the bakery.",
		"Half the directions I'm given depend on an ox. 'Turn where the ox stands.' And if the ox has plans of its own?",
	},
	["cls.hunter.quest_complete.w36.hire.018"] = {
		"nods along to some remembered directions as far as the third 'and then', where the nodding stops.",
		"turns an imaginary map the other way up, and it seems to make a good deal more sense.",
		"mouths 'left, left, left at the well', and frowns, having apparently come back to the well.",
	},
	["cls.hunter.quest_complete.w36.hire.019"] = {
		"Maps drawn from hearsay always have a river on them. Nobody can tell me who put the river there.",
		"On some maps the gravy stain is the only honest mark. Somebody was really there for the gravy.",
		"Homemade map: three landmarks, and one of them is a cow.",
	},
	["cls.hunter.quest_complete.w36.hire.020"] = {
		"'Nearby' is a word for people sitting down.",
		"An old man calls it far, his grandson calls it close. I pack according to the old man.",
		"A stone's throw, they say. Whose arm?",
	},
	["cls.hunter.quest_complete.w36.hire.021"] = {
		"Over there, just over there, and just over there past the hill. Those are three different prices.",
		"It's close as the crow flies. Fine. Send a crow, and pay the crow.",
		"'A little way' is what people say when they aren't coming.",
	},
	["cls.hunter.quest_complete.w36.hire.022"] = {
		"measures a stretch of empty air at arm's length, as though somebody had dared to call it 'close'.",
		"holds up a thumb, shuts one eye, and appears to disagree with someone about a distance.",
	},
	["cls.hunter.quest_complete.w36.hire.023"] = {
		"The good customer is shy and seldom seen. It says what, it says where, and it doesn't follow you.",
		"Field notes on the good customer: short call, keeps its distance, pays on sight.",
		"You know a good customer by this: it tells you the bad part first.",
	},
	["cls.hunter.quest_complete.w36.hire.024"] = {
		"The bad customer turns round the subject three times before lying down on it, and underneath it is the price.",
		"Bad customers move in pairs: one to explain, one to correct.",
		"Beware of the customer that puffs itself up. In animals it means fear. In customers it means there's no money.",
	},
	["cls.hunter.quest_complete.w36.hire.025"] = {
		"There's a kind that hovers. I bend down to look at a footprint, and it bends down too.",
		"Customers who come along pay double. Customers who help pay triple.",
	},
	["cls.hunter.quest_complete.w36.hire.026"] = {
		"The worried ones come up sideways, hat in hand, asking on behalf of a neighbor. There's never a neighbor.",
		"Some people ask the way a hungry dog comes near. Keep still. Let them get there.",
	},
	["cls.hunter.quest_complete.w36.hire.027"] = {
		"describes some rare creature in an undertone: solitary, soft-voiced, pays on time.",
		"imitates, very softly, the call of a person in need of a favor. It is a good imitation.",
	},
	["cls.hunter.quest_complete.w36.hire.028"] = {
		"Someone always knows my work better than I do, and can't tell a goose from a gate.",
		"The expert customer once saw a wolf. From a cart. It was a dog.",
		"Advice comes free with the job. Pity. I'd pay to have it left off.",
	},
	["cls.hunter.quest_complete.w36.hire.029"] = {
		"I'll get you there. I never said dry.",
		"A guide promises the way. Not lunch, not the view, and not a whole bridge.",
		"I take people there and back. Happy is extra.",
	},
	["cls.hunter.quest_complete.w36.hire.030"] = {
		"Never promise anyone an animal. Promise a place where one has been, and a stiff back.",
		"'Will there be bears?' If I say yes, there won't be. If I say no, there will, and it'll be my fault.",
	},
	["cls.hunter.quest_complete.w36.hire.031"] = {
		"Guides have a rule: never say 'almost there'. Whoever you're leading will sit down.",
		"Among guides, 'nearly' is a swear word.",
		"Ask a seasoned guide how much farther it is, and you'll be asked how your knee is.",
	},
	["cls.hunter.quest_complete.w36.hire.032"] = {
		"When I'm guiding: if I stop, you stop. You can ask me why afterward.",
		"Behind me, quietly, and eat when I say. The rest is scenery.",
		"When I'm guiding, nobody strokes anything. Not even if it's small. Above all if it's small.",
	},
	["cls.hunter.quest_complete.w36.hire.033"] = {
		"Nobody pays a guide for the wrong turnings left out. The one left in gets talked about until everyone is sick of it.",
		"A well-guided traveler goes home sure it was easy, and that I was hardly needed. That's the craft, and it's terrible for trade.",
	},
	["cls.hunter.quest_complete.w36.hire.034"] = {
		"raises a flat palm, the guides' sign for 'stop', then waves the finished job past like a slow wagon.",
		"murmurs 'mind your heads' to the air, as guides do, and ducks a little to be on the safe side.",
	},
	["cls.hunter.quest_complete.w36.hire.035"] = {
		"My reputation walks faster than I do, and never looks where it puts its feet.",
		"Rumor gets there before me. In the rumor I'm a head taller, foul-tempered, and I own a bear.",
		"I'd like to meet the person they talk about. I'd hire that one myself.",
	},
	["cls.hunter.quest_complete.w36.hire.036"] = {
		"If you heard it was two bears, it was one. If you heard one, it was a badger.",
		"Don't believe what they say about me. Except the business with the goose.",
		"Stories about me shrink in the wash.",
	},
	["cls.hunter.quest_complete.w36.hire.037"] = {
		"In this trade a good name is made of what didn't happen. No one lost, no one bitten, nothing to tell.",
		"They remember whoever lost the cow. Whoever brought it back is 'oh, what was the name'.",
	},
	["cls.hunter.quest_complete.w36.hire.038"] = {
		"straightens up to match the stories that may be going round, and after two breaths returns to the usual size.",
		"tries on a fearsome look, for the sake of the stories, and it comes out as a toothache.",
	},
	["cls.hunter.quest_complete.w36.hire.039"] = {
		"These days nobody asks whether I can do it. They ask how soon. I miss the doubt. It was quieter.",
		"Strangers know my name. All those years learning not to be noticed, and look how that went.",
	},
	["cls.hunter.quest_complete.w36.hire.040"] = {
		"There's work I won't take. If it's only a head for the wall you want, buy a painting.",
		"For sport? No. Go and throw stones at a pond.",
		"I'll look for what's lost and stop what bites. I don't do trophies.",
	},
	["cls.hunter.quest_complete.w36.hire.041"] = {
		"'No' is the shortest call there is, and I can't do it. I do a very good owl.",
		"Cuckoo, yes. Owl, yes. A plain refusal, never once.",
	},
	["cls.hunter.quest_complete.w36.hire.042"] = {
		"If they want someone found and won't say why, my knee starts troubling me at once.",
		"Some go missing on purpose. For those, one comes back with empty hands and a serious face.",
		"Running off and being lost are two things. I ask who's afraid of whom, and then decide how good my eyes are.",
	},
	["cls.hunter.quest_complete.w36.hire.043"] = {
		"A den with young in it? The answer's no. And I don't draw maps for whoever says yes.",
		"Some jobs I turn down twice: once when I'm asked, and once when the price goes up.",
	},
	["cls.hunter.quest_complete.w36.hire.044"] = {
		"shakes {g:his|her} head at some job nobody has offered yet, so as to be in good time.",
		"says 'no' to the empty air, very politely, and spoils it by adding 'unless'.",
	},
	["cls.hunter.quest_complete.w36.hire.045"] = {
		"Finding is my half. Fetching costs more, and depends on how much it wants to come.",
		"'Can you find it?' Yes. 'Can you bring it back?' That's between me and it.",
		"'I've found your bull' is only the first half of good news.",
	},
	["cls.hunter.quest_complete.w36.hire.046"] = {
		"Found means I know where it is. It doesn't mean it's under my arm.",
		"I find and I point. Carrying is for people who've never lifted a boar.",
	},
	["cls.hunter.quest_complete.w36.hire.047"] = {
		"A lost thing is quiet about it. A found one has opinions the whole way home.",
		"Bringing back a calf takes one halter and every word you shouldn't say in front of a calf.",
		"Sheep follow. Pigs negotiate. Geese file a complaint.",
	},
	["cls.hunter.quest_complete.w36.hire.048"] = {
		"leans back with both fists round a rope that isn't there, as though the far end had no wish to go home.",
		"clicks {g:his|her} tongue at the empty air, coaxing along some stubborn calf of a thought.",
	},
	["cls.hunter.quest_complete.w36.hire.049"] = {
		"Three questions before a yes: has it got teeth, does it know I'm coming, and who tried before me?",
		"Is it alive? Is it angry? Is it yours? Everyone stumbles on the third.",
		"First, what is it. Second, where. Third, why the last one who went never came to collect the pay.",
	},
	["cls.hunter.quest_complete.w36.hire.050"] = {
		"I ask three questions before I take a job. Mostly I remember them afterward.",
		"Where is it, how big is it, and who's been feeding it? Start with the last one.",
		"Which way did it go, and why were you running the other way?",
	},
	["cls.hunter.quest_complete.w36.hire.051"] = {
		"'Where did you see it' is a poor question. 'What were you doing there' gets the truth out.",
		"Ask what it looked like and you get a monster. Ask what it ate and you get a marten.",
		"If three witnesses agree, they've been talking. If they quarrel, there was an animal.",
	},
	["cls.hunter.quest_complete.w36.hire.052"] = {
		"asks the empty air 'and how big would that be?', and leans back a little from the answer.",
		"murmurs a question, then the same question backward, like someone walking right round a den before going near.",
	},
	["cls.hunter.quest_complete.w36.hire.053"] = {
		"I'm seldom chosen. I'm just standing there, looking like a person who'd fit through a hedge.",
		"The best one for the job is never picked. They pick the one who isn't sitting down.",
		"How to get hired: lean on something, carry a weapon, fail to look busy.",
	},
	["cls.hunter.quest_complete.w36.hire.054"] = {
		"The right person for a job is whoever's nearest the door. Ask me how I know.",
		"Always stand at the back. That advice is free.",
		"Lean on a fence long enough and someone will hire you to mend it.",
	},
	["cls.hunter.quest_complete.w36.hire.055"] = {
		"moves a little to one side, off the exact spot where people get asked to do things.",
		"looks about for something wide to stand behind before the next favor comes along.",
	},
	["cls.hunter.quest_complete.w36.hire.056"] = {
		"If I'm taken for the ratcatcher, I ask what the ratcatcher earns before I correct anyone.",
		"A ratcatcher gets a hot meal and a dry cellar. Which of the two trades is the clever one?",
	},
	["cls.hunter.quest_complete.w36.hire.057"] = {
		"No, I don't do rats. All right, how many rats?",
		"Rats are beneath me. Usually under the floorboards.",
		"I'm not the ratcatcher. The ratcatcher has a better hat.",
	},
	["cls.hunter.quest_complete.w36.hire.058"] = {
		"There's another name on the list in my head. It's written smaller than the rest, and that worries me.",
		"Next on the list: someone with a fence, or something that went through one.",
		"I keep the list short by forgetting. It grows back from the root, like nettles.",
	},
	["cls.hunter.quest_complete.w36.hire.059"] = {
		"Who's next? Something that lives outdoors, please.",
		"Next! If it's about a cat, I'm having lunch.",
		"One off the list. The list hasn't noticed.",
	},
	["cls.hunter.quest_complete.w36.hire.060"] = {
		"marks the edge of {g:his|her} belt with a thumbnail, keeping plenty of room free beside the mark.",
		"recites three or four names in a low voice, as one calls ducks, and waits to see which comes first.",
	},
	["cls.hunter.quest_complete.w36.hire.061"] = {
		"'Brown, four legs, very quiet.' That's any cow, any dog, and most tables.",
		"Every missing animal is gentle as a lamb. Every missing animal has also bitten a cousin.",
		"They spend an hour on its character. All I wanted to know was which foot it limps on.",
	},
	["cls.hunter.quest_complete.w36.hire.062"] = {
		"'It comes when it's called.' If it did, nobody would need me.",
		"If it wears a bell, start with the bell. Everyone mentions the bell last.",
	},
	["cls.hunter.quest_complete.w36.hire.063"] = {
		"Manners of the trade: if a job is already someone's, you don't undercut them. You share your bread and ask about the dogs.",
		"When two of the trade meet, they eye each other's boots, lie about distances, and split the salt.",
	},
	["cls.hunter.quest_complete.w36.manner.001"] = {
		"tucks {g:his|her} thumbs in the belt, takes them out, and returns them to the pack straps, where they were happy.",
		"finds {g:his|her} own hands hanging there like something left out to dry.",
		"keeps both hands busy with a buckle that was already shut.",
	},
	["cls.hunter.quest_complete.w36.manner.002"] = {
		"I'd shake hands, but there's resin on this one and I don't trust the other.",
		"The scratches? Brambles. Mostly brambles.",
		"Clean hands, more or less. I checked the one that shows.",
	},
	["cls.hunter.quest_complete.w36.manner.003"] = {
		"keeps a good six paces off, the distance at which a deer would still consent to be introduced.",
		"comes a little too near, notices, and withdraws a little too far.",
		"looks for something solid to put behind {g:his|her} back, and only then attends to the courtesies.",
	},
	["cls.hunter.quest_complete.w36.manner.004"] = {
		"How near does one stand? With an elk I'd know to the inch.",
		"Every creature has a distance where it starts to mind. People have one too, and go on smiling after you've crossed it.",
		"Too far is cold, too near is strange. I'd be grateful for a line on the floor.",
	},
	["cls.hunter.quest_complete.w36.manner.005"] = {
		"looks without blinking for as long as an owl would think polite.",
		"remembers to blink, and does several in a row to make up the arrears.",
		"looks everything over from top to bottom, twice, before recalling that people find this alarming.",
	},
	["cls.hunter.quest_complete.w36.manner.006"] = {
		"I was only looking. It's what eyes are for, until there are people about.",
		"Where do people put their eyes while they wait? On their boots? I know my boots.",
		"A cat stares at anyone it likes, and gets a cushion for it.",
	},
	["cls.hunter.quest_complete.w36.manner.007"] = {
		"If I'm staring, say so. I won't notice on my own.",
		"I wasn't glaring, I was measuring. It's a habit. Eleven paces, by the way.",
	},
	["cls.hunter.quest_complete.w36.manner.008"] = {
		"brings along a strong suggestion of woodsmoke, damp leather and something best not asked about.",
		"sniffs discreetly at {g:his|her} own sleeve, then takes one step back from the world in general.",
		"smells of the outdoors as a whole, and of one damp corner of it in particular.",
	},
	["cls.hunter.quest_complete.w36.manner.009"] = {
		"Can I smell myself? No. That's how I know it's bad.",
		"Soap, polish, boiled cabbage: people smell of so many things at once, and I'm the one who gets looks.",
		"Sheep grease keeps the wet out of leather. It keeps company out too, I've noticed.",
	},
	["cls.hunter.quest_complete.w36.manner.010"] = {
		"It's the boots. It's mostly the boots.",
		"Yes, that's me. It fades, or people get used to it.",
		"If it's the smell, I can stand further off. I'd like to, in fact.",
	},
	["cls.hunter.quest_complete.w36.manner.011"] = {
		"regards every seat as something that might close.",
		"would sit, if sitting did not mean turning {g:his|her} back on half the world.",
		"perches on the corner of whatever offers, heels already under {g:him|her}, prepared to be elsewhere.",
	},
	["cls.hunter.quest_complete.w36.manner.012"] = {
		"Please let nobody offer me a chair. I'd have to be a guest in it.",
		"A cushion. What would I do with a cushion? Guard it, probably.",
		"A chair is offered with the best intentions. Then it takes an excuse to get out of it.",
	},
	["cls.hunter.quest_complete.w36.manner.013"] = {
		"Weight forward, chin low, breath held: a ram would be about to charge. A person, nearly always, is about to sneeze.",
		"Shifting feet, eyes on the way out. In a deer that's fear. In people, quite often, it's the beer.",
		"On a dog, that many teeth mean step back. On people they mean hello, and I step back anyway.",
	},
	["cls.hunter.quest_complete.w36.manner.014"] = {
		"People can be furious and sit perfectly still. A goose at least tells the whole yard.",
		"People hide the bad leg and complain about the good one. How is that meant to be read?",
	},
	["cls.hunter.quest_complete.w36.manner.015"] = {
		"searches faces and signposts alike for a twitch of the ears, and gets no help from either.",
		"weighs up the occasion as {g:he|she} would a strange dog, and offers it the back of one hand.",
	},
	["cls.hunter.quest_complete.w36.manner.016"] = {
		"I took that for a threat. It was a hat.",
		"People would be easier with tails. I've said it before and I'll stand by it.",
		"A sulking mule I can spot at half a mile. A sulking person I have to be told about.",
	},
	["cls.hunter.quest_complete.w36.manner.017"] = {
		"I'm fond of people. I'm fond of them as I am of bees: in good health, and over there.",
		"A bee dances to say where the food is. People say 'come to dinner some time' and leave out the direction.",
	},
	["cls.hunter.quest_complete.w36.manner.018"] = {
		"says a polite word, hears how it sounded, and adds a second one to hold it up.",
		"produces a smile in two halves, the left one late.",
		"is courteous with great force.",
	},
	["cls.hunter.quest_complete.w36.manner.019"] = {
		"It was a... pleasure? Is that the word? One of those.",
		"Good health, good roads, good... fences. I've run out of good things.",
		"Thanks. Or is it welcome? I never know whose turn it is.",
	},
	["cls.hunter.quest_complete.w36.manner.020"] = {
		"I had three courteous sentences ready. I used them all at once.",
		"Somebody could have told me 'how are you' isn't a question. I always answer it, knee included.",
		"Manners are like stilts. I can't cross a yard on them, and there are people who dance.",
	},
	["cls.hunter.quest_complete.w36.manner.021"] = {
		"thanks everything within reach, down to what may well be a bucket.",
		"takes such care not to be rude that {g:he|she} forgets to be anything else.",
	},
	["cls.hunter.quest_complete.w36.manner.022"] = {
		"bends at the waist to a depth suited to an emperor, or to looking under a bed.",
		"offers a courtesy so slight that only a lynx could swear to it.",
		"leans forward, straightens, doubts the angle, and issues a corrected version.",
	},
	["cls.hunter.quest_complete.w36.manner.023"] = {
		"turns sharply toward a pair of eyes that prove to be two nail heads.",
		"goes as still as a hare that has just found out how wide the field is.",
		"keeps shifting half a step sideways, out of a line no one else can see.",
	},
	["cls.hunter.quest_complete.w36.manner.024"] = {
		"Being looked at, I itch in places I didn't know I had.",
		"I can sit so still that a wren would try my knee for a perch. Then one person looks my way and I forget how standing works.",
		"Watching, I could do for a week. Being watched, about as long as it takes to boil an egg.",
	},
	["cls.hunter.quest_complete.w36.manner.025"] = {
		"Something on my face? A leaf? It's usually a leaf.",
		"That's enough looking. I'm not for sale, and neither is the weapon.",
	},
	["cls.hunter.quest_complete.w36.manner.026"] = {
		"arrives without a sound, then coughs, a courtesy learned from other people's dropped plates.",
		"scuffs {g:his|her} boots on purpose, to give the world some warning.",
		"moves so quietly that introductions are needed twice, once for the fright and once for the name.",
	},
	["cls.hunter.quest_complete.w36.manner.027"] = {
		"My apologies. Next time I'll step on something noisy.",
		"I did cough. Quietly. It may not have counted.",
		"I've been standing here a while. I ought to have mentioned it.",
	},
	["cls.hunter.quest_complete.w36.manner.028"] = {
		"I ought to wear a bell among people. Cows do, and nobody jumps at a cow.",
		"Heel first, heel first. That's how people walk, so that everyone knows.",
	},
	["cls.hunter.quest_complete.w36.manner.029"] = {
		"has already measured the way out, and now measures how long to pretend otherwise.",
		"stands sideways to the whole business, offering the world as little target as good manners allow.",
	},
	["cls.hunter.quest_complete.w36.manner.030"] = {
		"Small talk is like rabbits: let one go and soon there's no counting them.",
		"My conversation covers two things: the price of salt, and the price of salt last year.",
		"Apes pick through each other's coats, people chat. I've come without a comb.",
	},
	["cls.hunter.quest_complete.w36.manner.031"] = {
		"escapes from a conversation that had not yet begun.",
		"contributes to the general chat the word 'salt' and then, after some thought, 'yes'.",
		"offers a fact about otters to a silence that had not asked for one.",
	},
	["cls.hunter.quest_complete.w36.manner.032"] = {
		"Otters hold hands when they sleep. That's all I have by way of conversation.",
		"So. Salt. Dear, isn't it, these days?",
		"I have one story for company. It's about a badger, and it isn't fit for company.",
	},
	["cls.hunter.quest_complete.w36.manner.033"] = {
		"I know forty birds by their call, and I've already lost the name of whoever sent me.",
		"Faces slip, names slip. Gaits I keep: I could pick half the world out of a crowd by its hips.",
	},
	["cls.hunter.quest_complete.w36.manner.034"] = {
		"tries to carry the weapon so that it looks like luggage.",
		"turns with care, weapon and all, like someone steering a ladder past a potter's stall.",
		"takes pains to point the weapon at no one, which among people is work in itself.",
	},
	["cls.hunter.quest_complete.w36.manner.035"] = {
		"picks a burr from {g:his|her} sleeve, looks for somewhere proper to put it, and puts it back.",
		"finds a small feather in {g:his|her} collar and hides it like evidence.",
		"leaves behind a finished errand, two footprints and a beetle that seems to like it there.",
	},
	["cls.hunter.quest_complete.w36.manner.036"] = {
		"listens to six things at once and answers the seventh.",
		"sorts the noises into those that matter and those that are only people.",
	},
	["cls.hunter.quest_complete.w36.manner.037"] = {
		"I said the whole of it without once looking at the ground. I looked everywhere else, mind.",
		"My face is hot. It always catches up with me once the talking's over.",
	},
	["cls.hunter.quest_complete.w36.manner.038"] = {
		"rehearses a farewell in a whisper and then uses a different one.",
		"very nearly says something friendly, and attends to the lacing of one boot instead.",
	},
	["cls.hunter.quest_complete.w36.manner.039"] = {
		"gives directions to someone, possibly {g:himself|herself}, for a place no one had asked about.",
		"explains, quite unprompted, which berries to leave alone.",
	},
	["cls.hunter.quest_complete.w36.manner.040"] = {
		"And never eat roots that smell of mice. That's free, whoever's listening.",
		"Left at the split rock, never right. Nobody asked, I know. They ask later, and by then I've gone.",
	},
	["cls.hunter.quest_complete.w36.manner.041"] = {
		"stands very straight, like a scarecrow with ambitions.",
		"combs {g:his|her} sleeves with {g:his|her} fingers until they are presentable from a distance.",
		"crouches out of habit, remembers how high up people keep their faces, and rises.",
	},
	["cls.hunter.quest_complete.w36.manner.042"] = {
		"steps aside to let someone by. There is no one.",
		"makes way for everybody, drafts included.",
	},
	["cls.hunter.quest_complete.w36.manner.043"] = {
		"has a kind word for the nearest animal, even if it is a fly, and a short one for everything else.",
		"bends to greet the smallest creature about, and only then sees to the occasion.",
	},
	["cls.hunter.quest_complete.w36.manner.044"] = {
		"looks modest, or possibly seasick.",
		"greets the idea of having done well as a mule greets a hat.",
	},
	["cls.hunter.quest_complete.w36.manner.045"] = {
		"laughs a moment after the right one, and alone.",
		"smiles at the wrong part, notices, and lets the smile find its own way home.",
	},
	["cls.hunter.quest_complete.w36.manner.046"] = {
		"goes softly round the whole occasion, in case it is asleep.",
		"lowers {g:his|her} voice for no reason, then raises it for no better one.",
	},
	["cls.hunter.quest_complete.w36.onward.001"] = {
		"What do people do with a free hour? Sit? On purpose?",
		"An empty hour. What's the trick to it?",
	},
	["cls.hunter.quest_complete.w36.onward.002"] = {
		"tries idleness carefully, one foot first, like a cow at a strange ford.",
		"settles down to do nothing, and is soon unpicking a perfectly good seam.",
		"leans on the nearest thing to hand, gives it up, and looks for a strap to oil.",
	},
	["cls.hunter.quest_complete.w36.onward.003"] = {
		"Cats are the ones to study for a free hour. As far as I can see, the secret is having no shame.",
		"A lizard can do nothing for half a day and look busy. I'd pay for lessons.",
		"Ten breaths of idleness, and already I'm checking buckles. Any cat would be ashamed of me.",
	},
	["cls.hunter.quest_complete.w36.onward.004"] = {
		"To do: oil the straps, air the blanket, stare at nothing. I know myself. The straps will be beautiful.",
		"I could mend the blanket. I could lie under it as it is. Hard choice; the hole's only big enough for one knee.",
	},
	["cls.hunter.quest_complete.w36.onward.005"] = {
		"moves a horn button from one pocket to the other and pats it: all closed.",
		"fishes out a horn button, gives it one polite look, and puts it away on the other side.",
	},
	["cls.hunter.quest_complete.w36.onward.006"] = {
		"lets one strap out by a single hole, the way other folk take off a hat.",
		"undoes a bit of knotted thong, pulls it smooth, and looks easier without the knot.",
	},
	["cls.hunter.quest_complete.w36.onward.007"] = {
		"That's it, boots. Well done. You too, left one.",
		"Stand easy, boots. I'll do the thinking for a bit.",
		"Boots, that's the lot. Nobody squeaked, nobody leaked. Very proud.",
	},
	["cls.hunter.quest_complete.w36.onward.008"] = {
		"I say the job's name once, in my head, and then no more. Otherwise it follows me about like a duckling.",
		"Tell it plainly it's over, then walk. Never look round at a duckling or a finished job.",
	},
	["cls.hunter.quest_complete.w36.onward.009"] = {
		"I always keep one crust back for when the job's done. It's the same as any other crust. It tastes promoted.",
		"Job closed, crust allowed. My laws are few and mostly concern bread.",
		"Time for the last-crust ceremony. No music, no guests. Some chewing.",
	},
	["cls.hunter.quest_complete.w36.onward.010"] = {
		"murmurs a few words to {g:his|her} own boots, and appears to wait for the left one to answer.",
		"knocks one heel against the other, twice, like a clerk stamping a page.",
		"wipes a thumb across {g:his|her} belt buckle until it shines, and only then looks finished.",
	},
	["cls.hunter.quest_complete.w36.onward.011"] = {
		"I owe myself a bath, an apology and a decent blanket. The blanket is the urgent part.",
		"Of everybody I've kept waiting, I'm the one who grumbles least. That's how I fell so far behind with me.",
	},
	["cls.hunter.quest_complete.w36.onward.012"] = {
		"'After this one,' I told myself, about a good many things. Now I can hear them all getting to their feet.",
		"Everything I put off until this was done has formed an orderly line. The torn hood is first.",
	},
	["cls.hunter.quest_complete.w36.onward.013"] = {
		"I promised myself a rest after this. I'm known to be bad at collecting.",
		"I owe myself a favor now. I'll try to catch me in a good mood.",
		"One bath, hot, owed to the bearer. The bearer's me.",
	},
	["cls.hunter.quest_complete.w36.onward.014"] = {
		"Pay me in sleep, the dormouse kind, curled up with the door stopped. I'd sign for that.",
		"A bear sleeps for months and people call it wise. I oversleep once and hear about it.",
		"Sleep, now. Wages that nobody has ever managed to pay me short, except the fleas.",
	},
	["cls.hunter.quest_complete.w36.onward.015"] = {
		"Whatever it pays, I'll take mine lying down.",
		"A flat bit of floor, please. That's all.",
		"I can sleep in a ditch, a hayloft or a saddle. Beds I have to practice.",
	},
	["cls.hunter.quest_complete.w36.onward.016"] = {
		"blinks slowly, one lid after the other, like an owl kept up past its hour.",
		"considers a corner with deep professional interest: dry, out of the draft, room for one.",
		"yawns so wide that something in {g:his|her} hood comes loose.",
	},
	["cls.hunter.quest_complete.w36.onward.017"] = {
		"Nothing holds me now. It's grand. There's also a draft.",
		"Let a horse out and it runs to the far rail, then comes back to look at the stable. I'm at the rail.",
		"Free to go anywhere. I do notice that nobody tells you which way.",
	},
	["cls.hunter.quest_complete.w36.onward.018"] = {
		"Free as a stray, and fed about as often.",
		"No orders, no list. Whom do I complain to?",
		"Off the leash, then. Any advice?",
	},
	["cls.hunter.quest_complete.w36.onward.019"] = {
		"has the lost look of a sled dog out of harness.",
		"faces one way, then the other, politely, as if two roads had both spoken first.",
		"stands very straight for a moment, the way a sapling does once the stake is gone.",
	},
	["cls.hunter.quest_complete.w36.onward.020"] = {
		"Next time I ask first: where, how heavy, does it bite.",
		"'What exactly do you mean by nearby?' I'm having that stitched on my hood.",
		"New rule: questions, then yes. I give it until supper.",
	},
	["cls.hunter.quest_complete.w36.onward.021"] = {
		"mouths the question that should have come at the start, and winces at how short it is.",
		"rehearses a firm refusal, very softly, and gets the ending wrong.",
	},
	["cls.hunter.quest_complete.w36.onward.022"] = {
		"Which way now? Wherever there's more sky than chimney.",
		"Belt off first. Then the great decisions.",
		"Somewhere with ducks. I haven't a reason.",
	},
	["cls.hunter.quest_complete.w36.onward.023"] = {
		"puts the pack on, takes it off, moves one thing from top to bottom, and is satisfied.",
		"stares at the pack. The pack, on this occasion, does not give in either.",
		"presses every strap of the pack with one finger, left to right, like a roll call.",
	},
	["cls.hunter.quest_complete.w36.onward.024"] = {
		"A poacher does the same work and has to hide it. I get to do it badly in full view.",
		"Honest work. You can tell; my back aches and my conscience doesn't.",
		"Nothing here I need to hide. Restful, that.",
	},
	["cls.hunter.quest_complete.w36.onward.025"] = {
		"bends low, lays one broad palm to the ground, and says a short thanks to the Earth Mother.",
		"hums two deep notes, the kind that carry a long way over the plains, and lets them go.",
	},
	["cls.hunter.quest_complete.w36.onward.026"] = {
		"On the plains you stop when the kodo stops. I think the kodo has stopped.",
		"A crumb for the ground before my own supper. It's only manners.",
		"Walls make me bump into things. I'd like a horizon now.",
	},
	["cls.hunter.quest_complete.w36.onward.027"] = {
		"says Elune's name so quietly that it might have been a yawn.",
		"grows so still that a moth might settle, and seems to be putting something back in balance.",
		"turns one long ear a little and listens, for the plain pleasure of it.",
	},
	["cls.hunter.quest_complete.w36.onward.028"] = {
		"Nobody ever hurried an oak. I'll be along when I've finished sitting.",
		"I'll think it over. It may take a tree or two.",
		"The forest I'd like to see next is a very old one. They ask so little.",
	},
	["cls.hunter.quest_complete.w36.onward.029"] = {
		"I said yes. Orcs keep that word short so it's easy to carry.",
		"Honor's satisfied. My stomach has questions.",
		"Hard country teaches you to sit when there's shade. So, I sit.",
	},
	["cls.hunter.quest_complete.w36.onward.030"] = {
		"gives a grunt that, among orcs, would pass for a closing speech.",
		"knocks some red dust out of a seam that has plainly been saving it.",
	},
	["cls.hunter.quest_complete.w36.onward.031"] = {
		"flicks a crumb aside for whichever loa happened to be watching.",
		"bargains under {g:his|her} breath with someone not visible, and by the look of it wins a little.",
		"sways a moment to some slow island rhythm, knees loose, going nowhere at all.",
	},
	["cls.hunter.quest_complete.w36.onward.032"] = {
		"Island folk say a favor floats. It be coming back one day, with barnacles.",
		"Work's over, mon. Now the serious part: a nap.",
		"A jungle never gave me a quiet hour. I don't know what to feed one.",
	},
	["cls.hunter.quest_complete.w36.onward.033"] = {
		"That's one ale I owe myself, and I'm a terror for collecting.",
		"A ram stops when it's had enough. A dwarf stops when there's ale.",
		"Stubborn? I prefer thorough. Now, about that ale.",
	},
	["cls.hunter.quest_complete.w36.report.001"] = {
		"reports in four words, considers them, and takes one back.",
		"gives the whole account in the time it takes to buckle a strap.",
		"boils the whole affair down to a sentence, and the sentence down to a verb.",
	},
	["cls.hunter.quest_complete.w36.report.002"] = {
		"Asked for, done, handed in. If that's too long I can drop the middle.",
		"Job's over. That's two words, and one of them is decoration.",
	},
	["cls.hunter.quest_complete.w36.report.003"] = {
		"The heron reports to no one and eats regularly. I had to use whole sentences.",
		"Two geese can settle a quarrel with one honk. I needed a beginning, a middle and an apology.",
	},
	["cls.hunter.quest_complete.w36.report.004"] = {
		"People like a bit of color in a report. Mine comes out the shade of a wet sparrow.",
		"A proper report has adjectives. I had one, 'heavy', and I was saving it.",
		"How much detail is enough? A dog tells it all with one look at the cupboard.",
	},
	["cls.hunter.quest_complete.w36.report.005"] = {
		"starts to speak and gets a croak any toad would be proud of; the second try comes out as words.",
		"has to go and fetch {g:his|her} voice from wherever it was last put down.",
		"coughs the rust off {g:his|her} voice, one word after the next.",
	},
	["cls.hunter.quest_complete.w36.report.006"] = {
		"Was that my voice? It sounded like a gate nobody's oiled.",
		"How loud is a talking voice meant to be? Mine is set for the far side of a gorge.",
		"I'd swear my voice was deeper when I last used it.",
	},
	["cls.hunter.quest_complete.w36.report.007"] = {
		"Too loud? My apologies. Usually there's a valley in between.",
		"That was me whispering. The other voice is for calling across a lake.",
	},
	["cls.hunter.quest_complete.w36.report.008"] = {
		"speaks so low that the words have to be leaned toward.",
		"mutters the last part to {g:his|her} own collar, which takes it well.",
	},
	["cls.hunter.quest_complete.w36.report.009"] = {
		"I slipped into the tone I keep for nervous mules. It calmed somebody down: me.",
		"Low, slow, no sudden words. It works on mules, and I've yet to hear a mayor complain of it.",
		"Halfway through I clicked my tongue. One doesn't, with people. I should write that somewhere.",
	},
	["cls.hunter.quest_complete.w36.report.010"] = {
		"tells everything in good order, walks off, stops, comes back and adds the one thing that mattered.",
		"is four steps away when the important part catches up with {g:him|her}.",
		"gets to the end of the account and finds the beginning still in {g:his|her} pocket.",
	},
	["cls.hunter.quest_complete.w36.report.011"] = {
		"Oh, and one more thing. It was the main thing, actually.",
		"I've said it all, except the bit I told myself not to forget.",
		"I told that from the tail forward. It's all there, it just needs turning round.",
	},
	["cls.hunter.quest_complete.w36.report.012"] = {
		"Why did I mention the beetle? Nobody had asked about a beetle.",
		"Of everything there was to say, I chose the snail.",
		"I skipped how it was done and described a mushroom at length. A fine mushroom, mind.",
	},
	["cls.hunter.quest_complete.w36.report.013"] = {
		"lingers fondly over a detail no one could need: which of two crows was the elder.",
		"skips the work itself and describes a gatepost with great exactness.",
	},
	["cls.hunter.quest_complete.w36.report.014"] = {
		"Seven. Nobody asked, I know. But if the question comes, it's seven.",
		"Not poisonous. People generally get round to asking.",
		"The answer's no. I like to have it ready before the question turns up.",
	},
	["cls.hunter.quest_complete.w36.report.015"] = {
		"has ink on one thumb, and soon on an eyebrow as well.",
		"looks at the smudge on {g:his|her} fingers, trying to work out what animal left it.",
		"wipes an inky finger on {g:his|her} sleeve and now owns an inky sleeve.",
	},
	["cls.hunter.quest_complete.w36.report.016"] = {
		"Ink. It gets on me even when I stand well back from it.",
		"Pine pitch comes off my hands with butter and ash. What gets off ink?",
		"A cuttlefish only uses ink when it's frightened. I begin to understand clerks.",
	},
	["cls.hunter.quest_complete.w36.report.017"] = {
		"That's my signature. The smudge is the other one.",
		"Where does my name go? If there's no line for it, all the better.",
	},
	["cls.hunter.quest_complete.w36.report.018"] = {
		"Sealing wax: bees work themselves ragged so that a letter can look important.",
		"A badger marks its border and walks off. People need wax, a ribbon and someone to hold the candle.",
	},
	["cls.hunter.quest_complete.w36.report.019"] = {
		"eases {g:his|her} weight onto one leg, like a horse that has stopped expecting trouble.",
		"unfolds by about an inch, now that the matter is closed.",
		"stops counting the ways out, or at least stops moving {g:his|her} lips while doing it.",
	},
	["cls.hunter.quest_complete.w36.report.020"] = {
		"leaves, returns, picks up what was left behind, and leaves a second time with less dignity.",
		"turns round after a dozen steps, having gone off with everything except {g:his|her} own pack.",
		"comes back for something, can't recall what, and makes a show of having wanted a look around.",
	},
	["cls.hunter.quest_complete.w36.report.021"] = {
		"Leaving now would be rude, and staying could turn into supper. Rude it is.",
		"A fox is out of the henhouse before the hen finishes her sentence. There's a lesson there, in timing or in shame.",
		"Was that the end, or just a silence? I'm never sure, so my hand's already on the strap.",
	},
	["cls.hunter.quest_complete.w36.report.022"] = {
		"Forgot my... no, it's here. Carry on.",
		"I was leaving, I know. Pretend I've left.",
		"Just the pack, and then I'm really going.",
	},
	["cls.hunter.quest_complete.w36.report.023"] = {
		"starts a sentence with 'so', ends it with 'anyway', and leaves the middle to the imagination.",
		"loses a sentence halfway, waits for it a little, and goes on without.",
	},
	["cls.hunter.quest_complete.w36.report.024"] = {
		"signs with something that could be a name or the footprint of a finch.",
		"makes {g:his|her} mark, blows on it, and seems alarmed at how permanent it looks.",
	},
	["cls.hunter.quest_complete.w36.report.025"] = {
		"holds anything with writing on it by one corner, the way one holds a crab.",
		"reads every written word within reach, lips moving, and appears to believe about half.",
	},
	["cls.hunter.quest_complete.w36.report.026"] = {
		"takes one step, then a better one, then several quick ones in a row: the business is over.",
		"walks off at a pace carefully chosen not to look like running.",
	},
	["cls.hunter.quest_complete.w36.report.027"] = {
		"checks the report against what really took place, and finds the two at least on nodding terms.",
		"repeats the last word of the account, to hear whether it will bear weight.",
	},
	["cls.hunter.quest_complete.w36.report.028"] = {
		"hands the matter in but is slow to let go, like a dog with a stick it had agreed to give up.",
		"gives up the errand with both hands, to make certain it has been given.",
	},
	["cls.hunter.quest_complete.w36.report.029"] = {
		"I'd give it nine out of ten. I've taken off a point for modesty.",
		"Flawless. I'll stop there, because the next bit has flaws in it.",
	},
	["cls.hunter.quest_complete.w36.report.030"] = {
		"Odd, to stand in plain view and say what I've done. There are trades where you'd be running by now.",
		"Among poachers there's a rule: never explain, never go back. I've just done both.",
	},
	["cls.hunter.quest_complete.w36.report.031"] = {
		"gives the answer in paces, then tries to work out what that comes to in words.",
		"explains the matter with a pebble, a strap and a crust. The crust comes out of it best.",
	},
	["cls.hunter.quest_complete.w36.report.032"] = {
		"Wolves queue for their dinner too. There's just more biting.",
		"I can outwait a lizard on a warm stone. A clerk beats me every time.",
	},
	["cls.hunter.quest_complete.w36.report.033"] = {
		"waits for some sign that it is all right to go, and settles for the lack of one.",
		"stays a moment longer, in case there is a part that people do here and nobody mentioned.",
		"looks around for whatever is done next in such cases, finds nothing, and brightens.",
	},
	["cls.hunter.quest_complete.w36.why.001"] = {
		"I said yes before I'd got to the end of it. A trout has more restraint with a fly.",
		"Halfway through the asking, my head was already going up and down.",
		"Trout look a feather over before they bite. I could learn something from trout.",
	},
	["cls.hunter.quest_complete.w36.why.002"] = {
		"I took it hoping for a bit of fresh air. Results vary.",
		"My reasons? There might have been a walk in it.",
	},
	["cls.hunter.quest_complete.w36.why.003"] = {
		"No one pushed me. I looked at the job the way a crow looks at a buckle, and that was that.",
		"It had something shiny about it, I think. I'm no better than a crow.",
		"Crows don't need buckles either. They still go home with one.",
	},
	["cls.hunter.quest_complete.w36.why.004"] = {
		"I can give three sensible reasons for taking it. The true one is that I can't hear a rustle and leave it alone.",
		"Something rustled and I went to look. Put a better word on it if you like: duty, kindness, work.",
	},
	["cls.hunter.quest_complete.w36.why.005"] = {
		"Between four walls I'll agree to anything that has a door at the end of it.",
		"Keep me indoors long enough and I'll volunteer. For what? Doesn't matter.",
		"I'd said yes before I noticed. It's roofs. They press on the judgment.",
	},
	["cls.hunter.quest_complete.w36.why.006"] = {
		"Some people have dice. I have 'leave it with me'.",
		"It starts with one favor. Before long you're walking past other people's fences, hoping for a loose rail.",
		"I could stop being useful whenever I liked. I've simply never liked.",
	},
	["cls.hunter.quest_complete.w36.why.007"] = {
		"Leave a sheepdog without sheep and it'll herd the hens. I've started looking at hens.",
		"I know that sort of dog: no flock, so it rounds up the children. Same trouble, fewer fleas.",
	},
	["cls.hunter.quest_complete.w36.why.008"] = {
		"Nobody mention a broken fence to me. I mean it. Which way is it leaning?",
		"I'm not taking any more on. How big a hole, exactly?",
		"I've finished with other people's leaks. Unless it's a small one.",
	},
	["cls.hunter.quest_complete.w36.why.009"] = {
		"Being needed is honey, and I know what a bear will put up with for honey. The stings come later.",
		"Give me one 'could you', warm from the comb, and I forget every bee there ever was.",
	},
	["cls.hunter.quest_complete.w36.why.010"] = {
		"looks around for something else that needs mending, with both hands half out already.",
		"tightens a buckle that was tight, and has to be stern with {g:his|her} own hands.",
		"tucks both thumbs in {g:his|her} belt, where they can't volunteer for anything.",
	},
	["cls.hunter.quest_complete.w36.why.011"] = {
		"There's a piece of this nobody gave me. It's going to sit in my head like a burr in a sleeve.",
		"One small thing didn't fit, and it's walking along with me now. I can feel it at every step.",
	},
	["cls.hunter.quest_complete.w36.why.012"] = {
		"I've one question left over. It'll keep. It'll have to.",
		"There was something I meant to ask. Too late, so I'll make up an answer I like.",
	},
	["cls.hunter.quest_complete.w36.why.013"] = {
		"Feathers, a scuffle, a gap in the hedge: I find the middles of stories all the time. I ought to be used to missing the end.",
		"What becomes of it now, on the other side? A fox never sends word either.",
		"I'll never hear how this one turned out. Put it with the fox, the two crows and the single boot.",
	},
	["cls.hunter.quest_complete.w36.why.014"] = {
		"goes on chewing at some question the way a cow works on her second dinner.",
		"begins a question, finds nobody it belongs to, and swallows it.",
	},
	["cls.hunter.quest_complete.w36.why.015"] = {
		"Why that, why then, why me. Three questions, and nobody home at any of them.",
		"Theories so far: a wager, an inheritance, a very stubborn pig. I'm leaning toward the pig.",
		"Someone knows what it was all for. I hope they're enjoying it.",
	},
	["cls.hunter.quest_complete.w36.why.016"] = {
		"It looked right from where I stood. I know better than most how much a few paces to the left can change.",
		"I'd like to walk round to the far side of it and see whether it's still a good deed from there.",
	},
	["cls.hunter.quest_complete.w36.why.017"] = {
		"Ask a shepherd, ask a wolf: two fine answers about what's right. Nobody ever brings me the sheep's.",
		"Was it right? The shepherd says yes. I wonder who else I ought to have asked.",
		"Every fence does somebody good and spoils somebody's supper. I only hear from the one side.",
	},
	["cls.hunter.quest_complete.w36.why.018"] = {
		"If that was a mistake, I'd like to hear soon, while I can still undo it.",
		"I did what was asked. Whether it should've been asked is above my wages.",
	},
	["cls.hunter.quest_complete.w36.why.019"] = {
		"stands with the weight kept back on one heel, like somebody on a pond that has not made its mind up.",
		"looks down at {g:his|her} hands, front and then back, like a trader shown a coin from far away.",
	},
	["cls.hunter.quest_complete.w36.why.020"] = {
		"Moving one stone lets the light in on a whole town of beetles. I hope I put everybody back.",
		"I try to leave things so that a wren could come back to them. I can't swear I did.",
		"Who was living quite happily in that trouble before I cleared it up? Something always is.",
	},
	["cls.hunter.quest_complete.w36.why.021"] = {
		"Unload a mule and it goes on walking wide for a while, out of respect for the baskets. I'm doing it now.",
		"My back hasn't been told yet. It's still leaning into something.",
	},
	["cls.hunter.quest_complete.w36.why.022"] = {
		"I keep feeling for the thing I had to remember. It's gone, and my head goes on patting its pockets.",
		"What was I minding? Nothing. How odd.",
		"Some corner of me is still on watch. I'd relieve it if I knew which corner.",
	},
	["cls.hunter.quest_complete.w36.why.023"] = {
		"walks in a small circle, finds there is no reason for it, and looks rather taken with that.",
		"puts a foot down harder than needed, like a person who expected one more step.",
		"has a spring in {g:his|her} heel for two paces, then remembers {g:his|her} reputation.",
	},
	["cls.hunter.quest_complete.w36.why.024"] = {
		"I've a feeling I left something behind. It may have been the worry. Don't run after me with it.",
		"If you find a worry lying about, about so big, it isn't mine anymore.",
	},
	["cls.hunter.quest_complete.w36.why.025"] = {
		"Take the bell off a cow and she'll stand there a while, listening for herself.",
		"Something's stopped clanking at my neck. I keep turning round to see who left.",
		"It's quiet where the job used to be. Like the pasture once the bells have gone down the hill.",
	},
	["cls.hunter.quest_complete.w36.why.026"] = {
		"Learned this time: which of my buckles clicks. It's been telling on me to every deer in the world.",
		"I came out of it knowing one more thing about door hinges than I did. Where do I hand that in?",
	},
	["cls.hunter.quest_complete.w36.why.027"] = {
		"Ask me what I learned. No? It's about geese. Still no?",
		"I've learned something useless and I'd like to tell somebody.",
	},
	["cls.hunter.quest_complete.w36.why.028"] = {
		"Every job leaves me one scrap of knowledge nobody ordered. The packrat in me finds room.",
		"What folk mean by 'nearby': anything from a stone's throw to a change of boots. I'm keeping a list.",
		"The less folk know the way, the farther they stick the arm out. That one I got for free.",
	},
	["cls.hunter.quest_complete.w36.why.029"] = {
		"repeats something new under {g:his|her} breath, so as not to lose it before the next stop.",
		"measures something small between two fingers, compares it with a memory, and is pleased.",
	},
	["cls.hunter.quest_complete.w36.why.030"] = {
		"I never want thanks. I just like to see it go by, like a deer I wasn't going to shoot anyway.",
		"Not wanting thanks takes more attention than I expected. I keep checking how much I don't want it.",
	},
	["cls.hunter.quest_complete.w36.why.031"] = {
		"No thanks, please. I'd only have to find a face to put behind it.",
		"Thanks? No, no. I'd have refused beautifully, mind you.",
	},
	["cls.hunter.quest_complete.w36.why.032"] = {
		"waits a little, for nothing in particular, and then picks up the pack rather briskly.",
		"grows visibly shy at a kindness nobody has yet offered.",
	},
	["cls.hunter.quest_complete.w36.why.033"] = {
		"The cuckoo gets announced by everybody. Ask when they last heard a treecreeper. I know which I am.",
		"I'd hate a fuss. A very small fuss, though, held at a distance, with a door nearby?",
		"I slip off before the kind words, and then wonder all the way what they'd have been.",
	},
	["cls.hunter.quest_complete.w36.why.034"] = {
		"A hole in a fence tells you where it is. Most of what ails people, you have to walk all round them to find.",
		"I like work with edges: this much rope, that much wall, home.",
		"Give me a blocked stream over a sulking cousin, any time. You can see what's in a stream.",
	},
	["cls.hunter.quest_complete.w36.why.035"] = {
		"Give me trouble with a front end and a back end. It's the round sort I can't get hold of.",
		"Leaks, gaps, things up trees: gladly. Feelings: ask next door.",
	},
	["cls.hunter.quest_complete.w36.why.036"] = {
		"Turn up in an odd spot for no reason and folk stare. Say you're on a job and they hold the ladder.",
		"A badger has to dig to get its nose into things. I just say someone sent me.",
		"Half of why I take these: a job is a pass to go and look behind things.",
	},
	["cls.hunter.quest_complete.w36.why.037"] = {
		"I'd have poked my nose in anyway. The job was just better manners.",
		"Was it work? I'd have called it snooping with permission.",
		"I'll say it softly: I only wanted a look.",
	},
	["cls.hunter.quest_complete.w36.why.038"] = {
		"Without errands I'd be a person on a stump with opinions. I've met a few. They wave.",
		"If nobody ever asked, where would I go? I'd like to think far. I suspect as far as breakfast.",
		"Take away the errands and what's left? Good boots, some knots, a fair imitation of a duck.",
	},
	["cls.hunter.quest_complete.w36.why.039"] = {
		"There's someone I'd like to be mistaken for. That one wouldn't have grumbled. I did get the rest right.",
		"A stick insect pretends so well that the bush believes it. I'm trying that with kindness.",
		"I did it the way a decent sort would. If I keep that up, who could tell the difference?",
	},
	["cls.hunter.quest_complete.w36.why.040"] = {
		"I'm not kind. I'm bad at walking off. Folk may mix the two up.",
		"Don't go telling people I'm nice. They'll bring me kittens.",
	},
	["cls.hunter.quest_complete.w36.why.041"] = {
		"The Earth Mother gives, and I've never heard her ask what it's for. I ask too much, I think, for somebody this size.",
		"Nothing should go to waste, and that goes for work. There must be a use for the tired part too.",
	},
	["cls.hunter.quest_complete.w36.why.042"] = {
		"A long memory keeps every favor I ever did. The reasons, somehow, it lets fall.",
		"I have watched acorns become shade. One would think I could wait to hear how an errand turns out.",
		"Was it right? I'll ask myself once more when the saplings are tall. I can afford slow answers.",
	},
	["cls.hunter.quest_complete.w36.why.043"] = {
		"Orcs crossed a sea and started over with what they could carry. I can start over after one errand.",
		"A people that had to build from bare red ground doesn't laugh at small jobs. Somebody fetched the first bucket, too.",
	},
	["cls.hunter.quest_complete.w36.why.044"] = {
		"The loa want something up front. For this job nobody asked me a thing. I keep feeling for what's missing.",
		"Maybe some spirit liked what I did. Maybe it's only being polite till it names its price.",
	},
	["cls.hunter.quest_complete.w36.why.045"] = {
		"A chisel rings different when the stone's ready. Errands never ring. I just have to stop and hope.",
		"I'd have done it over until it sat level, asked or not. That's the dwarf in me, and the dwarf in me is most of me.",
	},
	["cls.hunter.victory.w36.aim.001"] = {
		"I'd planned for something that goes left. I'd love to meet it someday.",
		"My plan needed everything to stand exactly where I'd put it.",
		"Everything went right except the left.",
	},
	["cls.hunter.victory.w36.aim.002"] = {
		"goes looking for the spot where the plan gave out. It isn't far.",
		"finds the place where the plan stopped working, and walks respectfully round it.",
	},
	["cls.hunter.victory.w36.aim.003"] = {
		"Mayflies get a whole day. My plan would have envied them.",
		"That plan died very young.",
		"Poor plan. It had its whole life ahead of it.",
	},
	["cls.hunter.victory.w36.aim.004"] = {
		"The second idea was better. It always is, and I never start with it.",
		"Why does the bad idea always get here first?",
		"Second idea first. Must try that.",
	},
	["cls.hunter.victory.w36.aim.005"] = {
		"A lovely plan, if you're fighting a fence post.",
		"Which part was the plan? The part before anything moved.",
		"It worked beautifully in my head.",
	},
	["cls.hunter.victory.w36.aim.006"] = {
		"Never where it is. Where it's about to be. Which means I guess for a living.",
		"Where will it be next? Ask me that all day long and call it a trade.",
		"I'm paid to guess where things will go.",
	},
	["cls.hunter.victory.w36.aim.007"] = {
		"A frog puts its tongue where the fly is going to be. No schooling, no sums, and it eats.",
		"Frogs never do the sums. I do them, and get them wrong.",
		"Just be the frog.",
	},
	["cls.hunter.victory.w36.aim.008"] = {
		"Be at the door before they open it. That's aiming.",
		"Mind the next step, never this one.",
		"It's like catching a plate. You don't reach for the shelf.",
	},
	["cls.hunter.victory.w36.aim.009"] = {
		"studies a bit of empty air where something ought to have been, a moment later.",
		"follows an imagined line with the eyes, well past the place where it ended.",
		"stares hard at nothing, slightly to the left of it.",
	},
	["cls.hunter.victory.w36.aim.010"] = {
		"I blinked, and I have the feeling it was the good part.",
		"A blink is short. I'm told a great deal happens in there.",
		"What did I miss while I was blinking?",
	},
	["cls.hunter.victory.w36.aim.011"] = {
		"Owls have one lid for blinking and another for sleeping. I was issued the cheap pair.",
		"An owl would have kept its eyes open for that. An owl has better lids.",
	},
	["cls.hunter.victory.w36.aim.012"] = {
		"blinks a dozen times in a row, having saved them all up.",
		"catches up on the blinking.",
		"blinks like someone paying off a debt in small coins.",
	},
	["cls.hunter.victory.w36.aim.013"] = {
		"Those aren't tears. That's what staring costs.",
		"I'm not moved. I forgot to blink.",
		"Something in my eye. The whole fight.",
	},
	["cls.hunter.victory.w36.aim.014"] = {
		"The best thing I did in there was an accident. How does one practice an accident?",
		"I'd like to do that again, if I ever find out what it was.",
		"Happy accidents: I seem to be getting better at them.",
	},
	["cls.hunter.victory.w36.aim.015"] = {
		"A lucky bounce only helps whoever's standing near it. I was standing near it.",
		"Skill? A bounce. But what a bounce.",
		"Bless that bounce.",
	},
	["cls.hunter.victory.w36.aim.016"] = {
		"A gull drops a shell on a rock until something gives. There are finer methods. I don't own any.",
		"Drop it till it cracks. Gulls call that a method, and so do I.",
		"The gull's way: repeat until it breaks.",
	},
	["cls.hunter.victory.w36.aim.017"] = {
		"goes over the lucky part twice and still can't see how it was done.",
		"tries to work out the lucky part, gives up, and looks pleased anyway.",
	},
	["cls.hunter.victory.w36.aim.018"] = {
		"My hands had it settled while my head was still reading the question.",
		"The hands knew. Nobody told me.",
		"Hands first. The head turned up later, with opinions.",
	},
	["cls.hunter.victory.w36.aim.019"] = {
		"How did I do that? Ask the hands. I only carry them about.",
		"Talk to my thumbs. They were there.",
		"My hands won't say a word about it.",
	},
	["cls.hunter.victory.w36.aim.020"] = {
		"looks at {g:his|her} own hands as one looks at hired help that turned out well.",
		"regards both thumbs with new respect.",
		"gives each hand a small, private salute.",
	},
	["cls.hunter.victory.w36.aim.021"] = {
		"Think about how you go down stairs and you'll fall down them. Same with fingers.",
		"Thumbs do their best work unwatched.",
		"Don't watch the thumbs.",
	},
	["cls.hunter.victory.w36.aim.022"] = {
		"One foot comes off the ground when I concentrate. I don't know where it thinks it's going.",
		"When I concentrate I stand like a stork. One day someone will tell me.",
		"Foot down. Down, I said.",
	},
	["cls.hunter.victory.w36.aim.023"] = {
		"Left foot, behave.",
		"Feet first, I always say. Mine never listen.",
		"Bad habits fit better than boots.",
	},
	["cls.hunter.victory.w36.aim.024"] = {
		"looks down, finds both feet pointing different ways, and corrects one.",
		"moves the back foot a hand's width, to where it should have been all along.",
	},
	["cls.hunter.victory.w36.aim.025"] = {
		"The tip of my tongue comes out when I aim. I've known for a while. I tell no one.",
		"Tongue out, again. I hope it looked fierce.",
		"Tongue in. It doesn't help the aim.",
	},
	["cls.hunter.victory.w36.aim.026"] = {
		"No marks are given for this. I'd still like to know mine.",
		"Thank goodness nobody grades this.",
		"Six out of ten. Seven, from a distance.",
	},
	["cls.hunter.victory.w36.aim.027"] = {
		"The flourish cost me. Next time, a smaller flourish.",
		"Less flourish. Some, but less.",
	},
	["cls.hunter.victory.w36.aim.028"] = {
		"A peacock can't run in its good clothes. Worth recalling, next time I feel like a flourish.",
		"Showing off is a long tail: splendid, until you have to turn round in a hurry.",
	},
	["cls.hunter.victory.w36.aim.029"] = {
		"Seen from the right, that was magnificent. Don't stand on the left.",
		"But did it look good?",
		"Admire the ending. The rest is under repair.",
	},
	["cls.hunter.victory.w36.aim.030"] = {
		"poses for a portrait nobody is painting.",
		"strikes the stance that would have suited the best moment of it, somewhat late.",
		"holds a very fine pose until one knee objects.",
	},
	["cls.hunter.victory.w36.aim.031"] = {
		"Threshers swing in turn, and whoever loses the beat gets a flail in the ear. Somewhere in there I lost it, and ducked.",
		"Like threshing: keep the beat, or keep your head low.",
	},
	["cls.hunter.victory.w36.aim.032"] = {
		"Pull, breathe, pull. It's like rowing, on a lake that argues.",
		"Like rowing, with a ruder lake.",
	},
	["cls.hunter.victory.w36.aim.033"] = {
		"With a long saw you only ever pull. Push, and it buckles. I keep pushing.",
		"Don't push the saw. How many times? Don't push the saw.",
	},
	["cls.hunter.victory.w36.aim.034"] = {
		"goes on swaying to a beat that has already stopped.",
		"keeps time a little longer with something that is over.",
	},
	["cls.hunter.victory.w36.aim.035"] = {
		"This weapon leans a little to the right. So do I. It's a good marriage.",
		"I had a word with the weapon. It blames me.",
	},
	["cls.hunter.victory.w36.aim.036"] = {
		"I checked the weapon. It isn't the weapon.",
		"The weapon is perfectly sound. I'd hoped for better news.",
	},
	["cls.hunter.victory.w36.aim.037"] = {
		"A swallow corrects itself all the way to the nest. From below it looks like one clean line.",
		"From far enough off, a row of corrections passes for grace.",
	},
	["cls.hunter.victory.w36.aim.038"] = {
		"My hand was true when it counted. The rest is sawdust.",
		"True, when it had to be.",
	},
	["cls.hunter.victory.w36.aim.039"] = {
		"looks pleased about something very small and very technical.",
		"allows one corner of {g:his|her} mouth a moment of professional pride.",
	},
	["cls.hunter.victory.w36.aim.040"] = {
		"All these fights, and my left elbow is still a stranger.",
		"Years of practice, and the elbow still does as it pleases.",
	},
	["cls.hunter.victory.w36.aim.041"] = {
		"does the whole movement over in miniature, using only the wrist.",
		"repeats one gesture, smaller and better.",
		"corrects one wrist, for the record.",
	},
	["cls.hunter.victory.w36.fallen.001"] = {
		"A plover fakes a broken wing to lead you off her eggs. A wren just shouts. What did you have behind you, to be worth all this?",
		"What were you standing in front of?",
		"Was there a nest in it somewhere? Not a real one. The thing one would fight for.",
	},
	["cls.hunter.victory.w36.fallen.002"] = {
		"Keep your patch. I'm leaving it as I found it, or nearly.",
		"If this was your spot, you can have it. I was never going to stay.",
		"Your spot? All yours. I'm off.",
	},
	["cls.hunter.victory.w36.fallen.003"] = {
		"backs away from the spot the other held so dearly, as one backs out of somebody's vegetable patch.",
		"gives the fallen its own ground back.",
	},
	["cls.hunter.victory.w36.fallen.004"] = {
		"Jays have one shriek for a fox and another for a cat. I wonder which noise meant me.",
		"It must have had a sound for me. I'd like to know how rude it was.",
		"What was its word for me?",
	},
	["cls.hunter.victory.w36.fallen.005"] = {
		"Seen from its side I was a smell of leather that turned up and wouldn't leave.",
		"To that one, I was bad weather with boots on.",
	},
	["cls.hunter.victory.w36.fallen.006"] = {
		"Wherever you end up, tell it your way. All I ask is that you make me taller.",
		"In your version, make me taller.",
		"Go on and exaggerate. I certainly will.",
	},
	["cls.hunter.victory.w36.fallen.007"] = {
		"A name would have been handy. I had to make do with 'oi'.",
		"And you are? Were, I mean.",
		"No introductions, then. A bit late to start, I suppose.",
	},
	["cls.hunter.victory.w36.fallen.008"] = {
		"It's down and I'm still angry, like a dog that goes on barking at the gate after the cart has passed.",
		"The cart has gone by. Stop barking at the gate.",
		"Still angry. At what, exactly? The gate?",
	},
	["cls.hunter.victory.w36.fallen.009"] = {
		"kicks at nothing in particular, misses, and is now angry about two things.",
		"glares at the air, for want of a face.",
	},
	["cls.hunter.victory.w36.fallen.010"] = {
		"I'm no good at this part. Animals don't expect it of me.",
		"This is where people say something, isn't it?",
		"Words. No. I haven't got any.",
	},
	["cls.hunter.victory.w36.fallen.011"] = {
		"A fox doesn't make speeches over it. A magpie does, and who ever thought better of a magpie?",
		"Do as the fox does: one look, and off.",
	},
	["cls.hunter.victory.w36.fallen.012"] = {
		"looks for a word the way one pats every pocket for a key.",
		"starts to say something, finds nobody home, and scratches {g:his|her} chin instead.",
		"says nothing, twice.",
	},
	["cls.hunter.victory.w36.fallen.013"] = {
		"A heron at least gives you a look before it stabs. Learn from herons.",
		"Herons have better manners than you, and herons are dreadful.",
		"Herons spoiled me.",
	},
	["cls.hunter.victory.w36.fallen.014"] = {
		"I've shared a ferry with worse company than you. Not often.",
		"As company goes, I'd put you a little above wet socks.",
		"Frankly? There are politer nettles.",
	},
	["cls.hunter.victory.w36.fallen.015"] = {
		"There was a lean to it, always the same way. I was just getting fond of that lean.",
		"It leaned a little. So do I, tired.",
		"I'd know that stance anywhere, and it's no use to me now.",
	},
	["cls.hunter.victory.w36.fallen.016"] = {
		"stands for a moment just as the other stood, to learn what it had been looking at.",
		"tries on the other's stance. It pinches.",
	},
	["cls.hunter.victory.w36.fallen.017"] = {
		"A good spot never stays empty. Before long something else will be standing where it stood, just as sure of itself.",
		"I hope the next one is friendlier.",
		"The place will have a new owner soon. Places do.",
	},
	["cls.hunter.victory.w36.fallen.018"] = {
		"Its fleas will miss it, supposing it was the kind of thing that has fleas.",
		"Who'd miss a wasp? Another wasp, I suppose.",
		"Even a wasp must have somebody.",
	},
	["cls.hunter.victory.w36.fallen.019"] = {
		"waits a little, in case someone comes to ask after the fallen.",
		"listens for a step that might belong to a friend of the fallen, and seems half ready to explain.",
	},
	["cls.hunter.victory.w36.fallen.020"] = {
		"I'd give a good pair of boots for half that stubbornness, on a long climb.",
		"With half that stubbornness I'd never turn back on a hill.",
		"It had more stubborn in it than I have. Annoying, really.",
	},
	["cls.hunter.victory.w36.fallen.021"] = {
		"I've pulled up thistles that argued less.",
		"You'd have made a splendid thistle.",
		"Nettles and you. Same school.",
	},
	["cls.hunter.victory.w36.fallen.022"] = {
		"Like a bramble: small thorns, no sense, and it won't let go of your sleeve. I've a soft spot for brambles.",
		"All thorns, no sense. I like brambles.",
	},
	["cls.hunter.victory.w36.fallen.023"] = {
		"Stags bellow, lock horns, shove each other about, and one of them goes home sulking. Why couldn't this go like that?",
		"Stags know how to lose and leave. I wish it were catching.",
		"One of the two could have gone home sulking.",
	},
	["cls.hunter.victory.w36.fallen.024"] = {
		"Bears back off when I clap my hands. Bears!",
		"You were meant to back off. Everything with any sense backs off.",
	},
	["cls.hunter.victory.w36.fallen.025"] = {
		"stands near the fallen like a guest at a wake who knew nobody.",
		"hovers, as shy people do at funerals.",
	},
	["cls.hunter.victory.w36.fallen.026"] = {
		"clicks {g:his|her} tongue softly, as to a nervous horse, at something past being nervous.",
		"makes a low, soothing noise, rather late to soothe anyone.",
		"speaks gently. It's a little late for that.",
	},
	["cls.hunter.victory.w36.fallen.027"] = {
		"moves {g:his|her} pack a little further off, to give the fallen some room.",
		"shifts a strap that was lying across the fallen, gently, as off a sleeper.",
	},
	["cls.hunter.victory.w36.fallen.028"] = {
		"looks at what fell like a cook at a burned pot: no use being angry, and a little angry.",
		"frowns as at a knot that had to be cut.",
	},
	["cls.hunter.victory.w36.fallen.029"] = {
		"Given the choice, I'd have watched it from a hill with an apple in my hand, and gone away with something to tell.",
		"I'd sooner have watched it from a hill, with an apple.",
		"Better seen from far off. Most things are.",
	},
	["cls.hunter.victory.w36.fallen.030"] = {
		"Anything that cross usually has a thorn in it somewhere. I'd have liked to find the thorn.",
		"I'd bet on a thorn. It often is.",
		"A thorn, a tooth, a hard bed. Tempers start small.",
	},
	["cls.hunter.victory.w36.fallen.031"] = {
		"Every animal has a favorite stone, or a branch, or a puddle. One of those has lost its owner.",
		"Whose favorite stone is it now?",
	},
	["cls.hunter.victory.w36.fallen.032"] = {
		"Its kind will manage. This one won't, and this one is what I'm looking at.",
		"There'll be others like it. Not with that particular temper.",
		"Plenty more like it? Like it, yes. It, no.",
	},
	["cls.hunter.victory.w36.fallen.033"] = {
		"With animals I can guess: hunger, young ones, a sore tooth. People go and have opinions.",
		"Hunger I'd have understood. I suspect an opinion.",
		"People. Give me a badger with a toothache.",
	},
	["cls.hunter.victory.w36.fallen.034"] = {
		"You had words, I suppose. One would have been plenty.",
		"A word would have done. Even a rude one.",
		"Badgers can't explain themselves. What was your excuse?",
	},
	["cls.hunter.victory.w36.fallen.035"] = {
		"shuffles from one foot to the other, as near any stranger, fallen or not.",
		"is shy even of a stranger lying down.",
	},
	["cls.hunter.victory.w36.fallen.036"] = {
		"Maybe there's a pot on a fire somewhere, and someone will put the lid back on, first annoyed, then not annoyed at all.",
		"Who puts the lid back on your pot now?",
	},
	["cls.hunter.victory.w36.fallen.037"] = {
		"A piece of the world stood up, lost its temper and lay down. Whom do I thank for that?",
		"Does one thank a landslide?",
	},
	["cls.hunter.victory.w36.fallen.038"] = {
		"Nothing to bury, nothing to salt. You're the tidiest of the lot.",
		"Go back to being scenery. You were good at it.",
		"No grave for you. Whatever you were made of is home already.",
	},
	["cls.hunter.victory.w36.fallen.039"] = {
		"A long memory is a crowded house. I'll find it a place by the window.",
		"Move over, whoever is in there already. There's one more to remember.",
	},
	["cls.hunter.victory.w36.fallen.040"] = {
		"Orcs got to start over, with red dust for a floor. This one won't. It sits badly with me.",
		"Starting over is a gift, red dust and all. I had no such gift to give.",
	},
	["cls.hunter.victory.w36.fallen.041"] = {
		"A ram on a ledge gives way sooner than you did. Where rams come from, that's praise.",
		"Worse than a ram on a ledge. I mean it kindly.",
		"You'd have made a fine ram.",
	},
	["cls.hunter.victory.w36.gauge.001"] = {
		"Blaming the wind works best outdoors.",
		"For a miss, I recommend the light, the wind, the strap and breakfast, in that order.",
		"My elbow got nudged. By me, as it turns out.",
	},
	["cls.hunter.victory.w36.gauge.002"] = {
		"The best excuse for a miss has a bee in it. Short, believable, and no bee has ever denied it.",
		"When all else fails, there was a bee.",
		"The bee did it.",
	},
	["cls.hunter.victory.w36.gauge.003"] = {
		"I never miss. I sometimes frighten the scenery.",
		"When I miss, call it a warning. I'm generous with warnings.",
		"My misses are purely decorative.",
	},
	["cls.hunter.victory.w36.gauge.004"] = {
		"gives the weapon a reproachful look, then has the decency to share the blame.",
		"starts muttering about a strap, looks at the strap, and drops the charge.",
		"frowns at the weapon. It offers no defense.",
	},
	["cls.hunter.victory.w36.gauge.005"] = {
		"Hurry makes me late. Don't ask me how it works.",
		"I rush, then I mend what I rushed. There goes the time I saved.",
		"Hurry has never once been on time.",
	},
	["cls.hunter.victory.w36.gauge.006"] = {
		"Porridge done in a hurry sticks to the pot. So does this sort of work.",
		"I stirred too fast. Everything catches when I stir too fast.",
	},
	["cls.hunter.victory.w36.gauge.007"] = {
		"does up one buckle very slowly, by way of apology for the rest.",
		"does one small thing slowly, on purpose, and looks the better for it.",
	},
	["cls.hunter.victory.w36.gauge.008"] = {
		"What was the rush? There's no supper getting cold.",
		"Slower. Easy to say now.",
		"Nobody said it was a race.",
	},
	["cls.hunter.victory.w36.gauge.009"] = {
		"Breathe first, then do the hard part. I keep swapping the two.",
		"Did I breathe at all during that?",
		"In, out. Who keeps changing the order?",
	},
	["cls.hunter.victory.w36.gauge.010"] = {
		"holds one long breath, far too late for it to be of any use.",
		"remembers to breathe, and makes up for lost time.",
	},
	["cls.hunter.victory.w36.gauge.011"] = {
		"Pearl divers make one lungful last and last. I spend mine like wages on a feast day.",
		"One breath, and I squandered it at the start.",
		"I spend breath like a fool at a fair.",
	},
	["cls.hunter.victory.w36.gauge.012"] = {
		"Half a second of doubt. I could have laced a boot in it.",
		"That half second was the longest part of the whole business.",
		"Doubt has no manners. It walks in exactly when I've got my hands full.",
	},
	["cls.hunter.victory.w36.gauge.013"] = {
		"Choose. Then stop choosing.",
		"Change your mind before or after. During is the expensive one.",
		"Pick one. Any one. Now.",
	},
	["cls.hunter.victory.w36.gauge.014"] = {
		"On, back, on, back. I know that dance. Squirrels do it in front of carts.",
		"Never be the squirrel in the middle of the cart road.",
		"A squirrel can't decide either, and it's a far better climber than me.",
	},
	["cls.hunter.victory.w36.gauge.015"] = {
		"mutters left, then right, then left, and waves the whole matter off.",
		"argues something out in a whisper, and appears to lose.",
	},
	["cls.hunter.victory.w36.gauge.016"] = {
		"Twenty paces, I'd have said. Depends who's doing the pacing.",
		"Call it twenty paces, for a very small person.",
		"I'm good with distances. It's the numbers I get wrong.",
	},
	["cls.hunter.victory.w36.gauge.017"] = {
		"Everything is nearer when it's annoyed.",
		"Anger shortens the ground. I ought to allow for it when I measure.",
		"Angry things arrive early.",
	},
	["cls.hunter.victory.w36.gauge.018"] = {
		"A cat stares at the shelf, wriggles, stares some more, jumps, and misses the shelf. I feel for that cat.",
		"I measure the way a cat does: at great length, and wrong.",
		"All that wriggling, and still short.",
	},
	["cls.hunter.victory.w36.gauge.019"] = {
		"squints from here to there and quietly takes off five paces.",
		"measures the gap by eye, measures it once more, and gets a different answer.",
		"guesses a distance, walks it, and keeps the result private.",
	},
	["cls.hunter.victory.w36.gauge.020"] = {
		"Measure twice, carpenters say. Planks hold still for it.",
		"I'd measure twice too, if things would only lie on a bench.",
		"Measure twice? When, exactly?",
	},
	["cls.hunter.victory.w36.gauge.021"] = {
		"For any student watching: do the opposite of the middle.",
		"Watch me closely, then do something else.",
		"Lesson over. Learn elsewhere.",
	},
	["cls.hunter.victory.w36.gauge.022"] = {
		"What would I tell a pupil? Knees soft, shoulder quiet, and look away when I show you.",
		"I could teach this beautifully. Doing it is a separate trade.",
	},
	["cls.hunter.victory.w36.gauge.023"] = {
		"Lesson one: don't. Lesson two: if you must, sooner.",
		"Here's the lesson: earlier, lower, and with less talking.",
	},
	["cls.hunter.victory.w36.gauge.024"] = {
		"explains it all under {g:his|her} breath to a pupil who isn't there, skipping one part.",
		"wags a finger at an imaginary pupil, then at {g:himself|herself}.",
	},
	["cls.hunter.victory.w36.gauge.025"] = {
		"At the worst moment of it I was thinking about spoons.",
		"Why spoons? In the middle of all that, why spoons?",
		"My head picks its moments. Did I close the pack, it asks, with everything on the move.",
	},
	["cls.hunter.victory.w36.gauge.026"] = {
		"There's a voice in my head that says careful. It says it afterward.",
		"Somebody in here comments on everything. Never useful, always prompt.",
	},
	["cls.hunter.victory.w36.gauge.027"] = {
		"Quiet! In here, I mean. In my head.",
		"Thank you, head, that will do. I'll call when I need you.",
	},
	["cls.hunter.victory.w36.gauge.028"] = {
		"raps on {g:his|her} own temple, the way one knocks on the wall of a noisy neighbor.",
		"presses a palm to one temple until the talk inside dies down.",
	},
	["cls.hunter.victory.w36.gauge.029"] = {
		"Feet. Breath. The other one.",
		"Three things to remember, and I remembered that there were three.",
		"Feet, breath, shoulder. I managed two, and I won't say which.",
	},
	["cls.hunter.victory.w36.gauge.030"] = {
		"Keep one thing, drop one, mend one. Any more than that and I'll mend none.",
		"To keep: the start. To drop: the grunting. To mend: the stretch in between.",
	},
	["cls.hunter.victory.w36.gauge.031"] = {
		"recites a short list of faults, with a pause for air halfway.",
		"mouths three words, sticks at the second, and goes back to the beginning.",
	},
	["cls.hunter.victory.w36.gauge.032"] = {
		"A spider mends the one thread that broke. I tear down the web and sulk.",
		"One thread at fault, so mend one thread. Leave the web alone.",
	},
	["cls.hunter.victory.w36.gauge.033"] = {
		"I watered the whole field to wet one turnip.",
		"Far too much effort, and most of it went past the thing.",
	},
	["cls.hunter.victory.w36.gauge.034"] = {
		"Like a tale told by an uncle: good start, good end, and a swamp in between.",
		"That could have been shorter. Most things could.",
	},
	["cls.hunter.victory.w36.gauge.035"] = {
		"works backward through the fight and gets off at the first mistake.",
		"goes through it all from the end to the start, as one unpicks a seam.",
	},
	["cls.hunter.victory.w36.gauge.036"] = {
		"Too early looks like a mistake, too late looks like a mistake, and on time looks easy.",
		"On time, once. I felt it in my teeth.",
		"Too soon, too late, too soon. Roosters keep better hours.",
	},
	["cls.hunter.victory.w36.gauge.037"] = {
		"Better work is shorter work. That's the one vanity I'd like to keep.",
		"If I practice, let it be for this: that it's over sooner, for everything involved.",
		"Sooner over. That's what the practice is for.",
	},
	["cls.hunter.victory.w36.gauge.038"] = {
		"winces at something that went by some time ago.",
		"shuts both eyes, sees it all over, and opens them sooner than intended.",
	},
	["cls.hunter.victory.w36.gauge.039"] = {
		"If there's ever a song about this, skip the second verse.",
		"Sing about the ending. Hum through the rest.",
	},
	["cls.hunter.victory.w36.gauge.040"] = {
		"Could it start over? I've just understood how it goes.",
		"Now I understand it. Typical.",
	},
	["cls.hunter.victory.w36.honor.001"] = {
		"Thank you is an odd thing to say now. I say it the way one pats a horse: quickly, and looking elsewhere.",
		"Said my thanks. Fast, before it could turn into a speech.",
		"Thanked it. There.",
	},
	["cls.hunter.victory.w36.honor.002"] = {
		"Trappers say a thank-you goes stale if you keep it in your mouth. So: thank you.",
		"Thanks. Out loud, as trappers do it.",
	},
	["cls.hunter.victory.w36.honor.003"] = {
		"says thank you toward what fell, then scowls, like a farmer caught feeding a stray.",
		"mutters a thank-you and frowns at it.",
		"thanks the fallen, gruffly and only once.",
	},
	["cls.hunter.victory.w36.honor.004"] = {
		"As a rule I say thank you. You were a nuisance from one end to the other, so I'm skipping it.",
		"Thanks? For that? No.",
		"You're the one I don't thank. Every rule needs one.",
	},
	["cls.hunter.victory.w36.honor.005"] = {
		"If there's nothing else to take from it, I'll take the lesson. A lesson weighs little and keeps without salt.",
		"Take the lesson. It won't spoil.",
	},
	["cls.hunter.victory.w36.honor.006"] = {
		"No, I won't hang a piece of you over a hearth to frighten the guests.",
		"I'm not taking a souvenir. I'd have to dust it.",
		"If I collected anything, it would be spoons.",
	},
	["cls.hunter.victory.w36.honor.007"] = {
		"I'd like to keep the way it moved, and there's no nail that will hold that.",
		"What's worth keeping doesn't hang on a wall: the turn, the swerve, that strange little halt.",
		"Keep how it moved. Leave the rest.",
	},
	["cls.hunter.victory.w36.honor.008"] = {
		"finds a hand already reaching for some keepsake, and calls it back empty.",
		"looks for a token to take along, then at the pack, and gives up the idea.",
		"takes nothing for the wall.",
	},
	["cls.hunter.victory.w36.honor.009"] = {
		"Heads on walls! Has anybody ever slept well under one?",
		"Walls are for hats.",
		"A stuffed head over the table, staring into the soup. No, thank you.",
	},
	["cls.hunter.victory.w36.honor.010"] = {
		"Some people do this for sport, with a servant along to carry the lunch. I hope the lunch falls in a river.",
		"For sport, with a cushion to sit on. The thought of it spoils my temper more than the fight did.",
		"With a picnic. A picnic!",
	},
	["cls.hunter.victory.w36.honor.011"] = {
		"People do this for fun, you know. I've nothing polite to say about them.",
		"For sport? Buy a ball.",
		"It's only a game if both sides have agreed to play.",
	},
	["cls.hunter.victory.w36.honor.012"] = {
		"It's the ones who set a snare and never go back to look. Those I could stay angry with for a whole winter.",
		"A snare left unchecked: that's my idea of wickedness. This was only a fight.",
		"Check your snares. That's all I ask.",
	},
	["cls.hunter.victory.w36.honor.013"] = {
		"I don't leave gates open behind me. This one's shut.",
		"Gate shut. Latch down.",
	},
	["cls.hunter.victory.w36.honor.014"] = {
		"It ought to end the way you take up a snare: look the place over, look once more, and leave no wire behind.",
		"Nothing left open. No wire left behind.",
	},
	["cls.hunter.victory.w36.honor.015"] = {
		"I'd dig you a hole, but I own one spoon, and I eat with it.",
		"No shovel. I could offer you a spoon.",
		"Forgive the lack of a hole. I packed light.",
	},
	["cls.hunter.victory.w36.honor.016"] = {
		"An awl, waxed thread, spare buckles, a tin of grease. And no shovel. I don't care for what that says about me.",
		"Kit for everything. Nothing for this.",
	},
	["cls.hunter.victory.w36.honor.017"] = {
		"tries the ground with a heel, the way one tries a door, and finds it locked.",
		"looks about for something to dig with, and comes up with two hands and a comb.",
	},
	["cls.hunter.victory.w36.honor.018"] = {
		"Shepherds swear that a badger walls up its dead in a side room and never uses that room again. I've known people do less.",
		"Badgers bury their own, if you believe the shepherds. Good for badgers.",
	},
	["cls.hunter.victory.w36.honor.019"] = {
		"No notches. My belt has enough holes in it.",
		"I don't keep count. The leather never did me any harm.",
	},
	["cls.hunter.victory.w36.honor.020"] = {
		"pays the loser a compliment out of the corner of {g:his|her} mouth, and looks around to see who heard.",
		"pays the fallen a compliment. It seems to cost {g:him|her} something.",
		"says 'not bad', very low, to the ground.",
	},
	["cls.hunter.victory.w36.honor.021"] = {
		"What do I owe it? A straight look, and not making a joke of it over supper.",
		"No supper jokes about this one.",
	},
	["cls.hunter.victory.w36.honor.022"] = {
		"When I tell this, I won't do your noises. It'll cost me the best part.",
		"I won't do the noises. You have my word.",
	},
	["cls.hunter.victory.w36.honor.023"] = {
		"I used to say 'mine' when something fell. Somewhere along the years I went off the word.",
		"'Mine.' I can't say when I stopped.",
	},
	["cls.hunter.victory.w36.honor.024"] = {
		"Between the crows, the ants and me, you won't be wasted.",
		"The crows get a share. It's only fair.",
		"Waste you? The ants would never forgive me.",
	},
	["cls.hunter.victory.w36.honor.025"] = {
		"talks to the fallen creature in the low voice {g:he|she} never uses with people.",
		"says the quiet word one says to a cow after milking, and stays until it is said properly.",
		"tells the creature it did well.",
	},
	["cls.hunter.victory.w36.honor.026"] = {
		"There's always some fellow at an inn who'd want you stuffed. He can stuff a cushion.",
		"Nobody is going to stuff you with straw. I'll see to that.",
	},
	["cls.hunter.victory.w36.honor.027"] = {
		"Somebody dug you a decent hole once and patted it flat. I'm sorry for all that wasted work.",
		"It must have been a good hole. They had no business opening it.",
	},
	["cls.hunter.victory.w36.honor.028"] = {
		"I came for the second ending. The first was the one that mattered, and I can't say who stood by for it.",
		"It had its real ending without me. This was only the mending.",
		"The proper goodbye was said long ago, I hope.",
	},
	["cls.hunter.victory.w36.honor.029"] = {
		"speaks a little louder than usual, as to the very old, and wishes the dead a good long sleep.",
		"wishes the dead good sleep, once more.",
	},
	["cls.hunter.victory.w36.honor.030"] = {
		"Good words I save for things that eat grass.",
		"A toad would get a word from me. You won't.",
		"Not one word. Not for you.",
	},
	["cls.hunter.victory.w36.honor.031"] = {
		"gives the demon no thanks, no word, and a good deal of room.",
		"steps back, as from meat gone bad.",
	},
	["cls.hunter.victory.w36.honor.032"] = {
		"Thank you. And thanks to the Earth Mother, who lent you.",
		"Earth Mother, this one was yours. I say so before I say anything else.",
		"You were lent, and so am I. Thank you.",
	},
	["cls.hunter.victory.w36.honor.033"] = {
		"On the plains a thanks that isn't said has to be carried, and it gets heavier. I say it now. I have enough to carry.",
		"Say the thanks before the first step. That's how it's done on the plains.",
		"Thank you. There, that's lighter.",
	},
	["cls.hunter.victory.w36.honor.034"] = {
		"gives the thanks in full, to the Earth Mother and to the fallen, and leaves out nothing for haste.",
		"thanks the Earth Mother, then the fallen, in a voice that hurries neither.",
	},
	["cls.hunter.victory.w36.honor.035"] = {
		"In the old forests even the thorns are given their due. Here is yours.",
		"You had more thorns than most. The old forests would have liked you.",
		"Thorns have their place in the balance. So had you.",
	},
	["cls.hunter.victory.w36.honor.036"] = {
		"begins a farewell in Elune's name, and leaves the last of it for the silence to say.",
		"says half a farewell. The silence knows the other half.",
	},
	["cls.hunter.victory.w36.honor.037"] = {
		"There was honor in that. I don't say it to be pleasant.",
		"Honor to you. I'd say the same if you had won, only lying down.",
		"Honor to you. That's all, and it's plenty.",
	},
	["cls.hunter.victory.w36.honor.038"] = {
		"No bargain this time, loa. I ask nothing, so don't send me a price.",
		"Loa, this one is free. Don't get used to it.",
	},
	["cls.hunter.victory.w36.honor.039"] = {
		"On the islands they say to leave a spirit laughing, or it trails after you and sulks. I only know the one about the crab.",
		"Tell it a joke, so it won't follow me. Very well: a crab walks into a drum...",
	},
	["cls.hunter.victory.w36.honor.040"] = {
		"The first mouthful of the next ale is yours. I'll be the one drinking it, mind. Respectful, not daft.",
		"First sip of the next ale goes to you, by way of my mouth.",
		"A sip for you, next ale. The rest of the mug is mine.",
	},
	["cls.hunter.victory.w36.leave.001"] = {
		"goes round the whole place bent double, after something the size of a fingernail.",
		"picks up a thing so small that only its owner would have missed it.",
		"pockets something tiny, looking hugely relieved.",
	},
	["cls.hunter.victory.w36.leave.002"] = {
		"I've left something behind. What, I'll find out when I need it.",
		"It's always the thing I need next that stays on the ground.",
		"Pat, pat, pat. Something's missing.",
	},
	["cls.hunter.victory.w36.leave.003"] = {
		"If you find a thimble here, it's mine. Yes, I sew.",
		"Mine. Mine. Not mine. Mine, sadly.",
	},
	["cls.hunter.victory.w36.leave.004"] = {
		"Never out by the way in. If someone's waiting there, let them grow old.",
		"Somebody may be sitting on the way I came. Let them sit.",
		"If there's another way out, I'm for it.",
	},
	["cls.hunter.victory.w36.leave.005"] = {
		"Out by the other side. Assuming there is an other side.",
		"Which way did I come? Good. Any way but that.",
	},
	["cls.hunter.victory.w36.leave.006"] = {
		"A badger digs a second door before it bothers with a bed. I think of that badger whenever I see only one way out.",
		"Second door first. Wise badger.",
	},
	["cls.hunter.victory.w36.leave.007"] = {
		"starts off one way, for the benefit of anyone watching, then bears off another.",
		"sets out to the left with great conviction, and a few steps on is heading right.",
		"picks a direction, distrusts it, picks the next.",
	},
	["cls.hunter.victory.w36.leave.008"] = {
		"I'd watch the short way out. So I'm taking the long one, and no grumbling.",
		"The long way round. Feet, you can complain later.",
	},
	["cls.hunter.victory.w36.leave.009"] = {
		"Poachers walk backward to fool the wardens. The toe digs in where the heel should, and it's as good as a confession.",
		"A backward step has a heavy toe.",
	},
	["cls.hunter.victory.w36.leave.010"] = {
		"walks backward over {g:his|her} own marks for six steps, and on the seventh sits down.",
		"tries a few steps in reverse, very pleased, until one heel finds the other.",
	},
	["cls.hunter.victory.w36.leave.011"] = {
		"Walk backward, they said. Fools everyone, they said. Ow.",
		"I went backward to confuse people. So far it's only me.",
		"Backward it is. What could I hit? Ah. That.",
	},
	["cls.hunter.victory.w36.leave.012"] = {
		"fits a foot back into the place it came from, like trying a lid on a pot.",
		"steps back into {g:his|her} own marks and finds that the stride was longer on the way in.",
	},
	["cls.hunter.victory.w36.leave.013"] = {
		"If something out there is keeping still too, then this is a contest. One breath longer. And one more.",
		"Keep still a little longer than whoever else is keeping still.",
		"One of two has to fidget first. Not me.",
	},
	["cls.hunter.victory.w36.leave.014"] = {
		"I'll give it the length of a slow song. Without the song.",
		"One more minute. I said so a minute ago, and I was right then as well.",
		"Two minutes. Then I'll see.",
	},
	["cls.hunter.victory.w36.leave.015"] = {
		"If I stay, I might hear them. If I go, they might hear me. I hate a fair choice.",
		"Go or stay? My feet say go, but it isn't the feet that do the listening.",
		"Stay. Go. Stay. I'd make a poor gate.",
	},
	["cls.hunter.victory.w36.leave.016"] = {
		"lets {g:his|her} jaw hang, because one hears better that way, and looks a little like a carp.",
		"listens with both ears and both elbows.",
	},
	["cls.hunter.victory.w36.leave.017"] = {
		"How do statues put up with it? No wonder they look cross.",
		"I've been a rock for ages now. Nearly a minute.",
		"Rocks have it easy. No itches.",
	},
	["cls.hunter.victory.w36.leave.018"] = {
		"Shh. What? Nothing. Carry on, nothing.",
		"Let me listen. Yes, I know nobody was talking.",
		"Ssh, boots.",
	},
	["cls.hunter.victory.w36.leave.019"] = {
		"Did that one come alone? It never said.",
		"Plenty of things go about in pairs. I'm not worrying, I'm only looking.",
		"Was it waiting for anyone? I should like to know before they arrive.",
	},
	["cls.hunter.victory.w36.leave.020"] = {
		"If there's a second one, this would be the worst possible moment. So: now, probably.",
		"Second one? No? Take a moment to think about it.",
		"And the friend? There's often a friend.",
	},
	["cls.hunter.victory.w36.leave.021"] = {
		"The sly one lets the other go first and takes notes. I know, because that's the one I'd be.",
		"If there was a clever one, it stayed out of it. So I look for the clever one.",
	},
	["cls.hunter.victory.w36.leave.022"] = {
		"keeps the weapon up for somebody who, so far, hasn't come.",
		"wishes a quiet good day to the empty side, in case it isn't.",
	},
	["cls.hunter.victory.w36.leave.023"] = {
		"I've invented a second one. Now I have to go and check on it.",
		"Perhaps there was no second one at all. I'll believe it in a week or so.",
		"My second one doesn't exist. It's very quiet about it.",
	},
	["cls.hunter.victory.w36.leave.024"] = {
		"Trouble would come from wherever I'm not looking. So I look there, and now there's a new there.",
		"Turn. Now my back is the other way. Turn.",
	},
	["cls.hunter.victory.w36.leave.025"] = {
		"In your place I'd come from the left. Are you on the left?",
		"Now, if I were trouble, where would I stand? Oh. Here.",
		"Left? Right? Give me a hint.",
	},
	["cls.hunter.victory.w36.leave.026"] = {
		"I found the spot where I'd lie in wait for me. It's empty. I'm nearly offended.",
		"A perfect place to hide, and nobody in it. Some people have no eye.",
	},
	["cls.hunter.victory.w36.leave.027"] = {
		"looks high before looking low, since most people only remember the second.",
		"picks out the one place {g:he|she} would have chosen to hide, and gives it a long, unfriendly look.",
	},
	["cls.hunter.victory.w36.leave.028"] = {
		"Cats come from above, boars from straight ahead, and cousins from the side.",
		"Look up. Everyone forgets up.",
		"Up there? No. Down there? No. Behind? Hm.",
	},
	["cls.hunter.victory.w36.leave.029"] = {
		"A guest tidies up. Was I a guest? I wasn't exactly asked in.",
		"I walk in uninvited, make a mess, and leave. Were I a wasp, I'd be swatted.",
	},
	["cls.hunter.victory.w36.leave.030"] = {
		"I'm not sweeping. There are limits.",
		"Clean this up? With what, my sleeve?",
		"It was untidy when I got here. Mostly.",
	},
	["cls.hunter.victory.w36.leave.031"] = {
		"What's mine goes back in the bag; what isn't stays as it lies. That's all the housekeeping I do.",
		"Take what's mine. Leave the rest be.",
	},
	["cls.hunter.victory.w36.leave.032"] = {
		"starts to rub out a footprint, finds it belongs to someone else, and leaves it with an apology.",
		"looks about, in vain, for a broom.",
	},
	["cls.hunter.victory.w36.leave.033"] = {
		"Cover it up, and someone strolls right in. No, leave it ugly.",
		"Let it look bad. Bad is easy to read.",
		"Ugly, but plain. It stays.",
	},
	["cls.hunter.victory.w36.leave.034"] = {
		"blows once on the ground, as if dusting a shelf, and leaves the rest to time.",
		"rubs at one mark, only the one, and lets the rest wear away on its own.",
	},
	["cls.hunter.victory.w36.leave.035"] = {
		"I'll remember this spot by the wrong thing. I always do: a smell, an itch, how hungry I was.",
		"My shoulder will remember. I won't.",
	},
	["cls.hunter.victory.w36.leave.036"] = {
		"Ten pairs of boots and you'd never know I was here.",
		"Go on, forget me. I'm told it's easily done.",
		"One good sweeping and I'm gone.",
	},
	["cls.hunter.victory.w36.leave.037"] = {
		"looks back once, and already has to search for the spot.",
		"takes a last look round, the way one does in a rented room.",
	},
	["cls.hunter.victory.w36.leave.038"] = {
		"On tiptoe now. Quietly. Oh, now they squeak.",
		"Softly, softly. Creak. Thank you, boots.",
	},
	["cls.hunter.victory.w36.leave.039"] = {
		"Off I go, slower than I'd like. Anything in a hurry gets looked at.",
		"Walk like someone with a dull errand. Nobody remembers a dull errand.",
		"Slowly. Dull people are invisible.",
	},
	["cls.hunter.victory.w36.leave.040"] = {
		"leaves in short stretches, a few steps and a stop, like someone crossing a room full of sleepers.",
		"goes off without a sound, except for one.",
		"is halfway gone before the place seems to notice.",
	},
	["cls.hunter.victory.w36.leave.041"] = {
		"Some guides scratch a message for whoever comes next. Mine would say 'sorry'.",
		"I'd leave a warning, but how do you spell 'ouch'?",
	},
	["cls.hunter.victory.w36.leave.042"] = {
		"Guides say a rag on a nail means: it went badly here. I've looked twice at every rag since I heard.",
		"Some guides warn with rags. I check rags.",
	},
	["cls.hunter.victory.w36.limb.001"] = {
		"opens the aiming eye all the way only at the third blink.",
		"goes on squinting at nothing; half the face hasn't been told.",
		"has one eye stuck at half shut.",
	},
	["cls.hunter.victory.w36.limb.002"] = {
		"The eye I keep shut has been resting this whole time. You'd think it would be the first to wake up.",
		"Open up, you. You slept through the worst of it.",
		"Both eyes. I asked for both eyes.",
	},
	["cls.hunter.victory.w36.limb.003"] = {
		"looks at something near, something far, something near, until both come out sharp.",
		"frowns at one hand until it's sharp.",
	},
	["cls.hunter.victory.w36.limb.004"] = {
		"Everything close looks enormous. Give me a moment, my eyes are still over there.",
		"Wait, I can't see near things yet. What's this? Oh. My hand.",
	},
	["cls.hunter.victory.w36.limb.005"] = {
		"A thread off the hood, right across one eye, and it's been there since the start. I took it for a crack in the world.",
		"Beaten by an eyelash. After all that.",
	},
	["cls.hunter.victory.w36.limb.006"] = {
		"wipes a watering eye with the one knuckle that looks clean.",
		"blinks until the tears from all that staring give up and go.",
		"dabs at one wet eye, and only the one.",
	},
	["cls.hunter.victory.w36.limb.007"] = {
		"rubs at a line pressed into one cheek, where something has leaned too long.",
		"wears the print of a seam on one cheek, clear as a stamp.",
		"feels along one cheek for the dent.",
	},
	["cls.hunter.victory.w36.limb.008"] = {
		"Is there a mark on my cheek? I press too hard. The cheek keeps telling me.",
		"One side of my face has gone flat. Don't say which.",
	},
	["cls.hunter.victory.w36.limb.009"] = {
		"Half my face is asleep. The aiming half, naturally. The other half did nothing and feels wonderful.",
		"My cheek's gone numb. If I smile now, only one side will hear about it.",
	},
	["cls.hunter.victory.w36.limb.010"] = {
		"still has the frown on, long after the need for it.",
		"smooths {g:his|her} forehead with a thumb, the way one flattens a map.",
		"unfolds a deep frown, crease by crease.",
	},
	["cls.hunter.victory.w36.limb.011"] = {
		"presses a palm to one ear, lets go, and listens to see if the ringing has left.",
		"tugs at one ear, swallows hard, and listens for the difference.",
		"yawns on purpose, to make both ears pop.",
	},
	["cls.hunter.victory.w36.limb.012"] = {
		"What? No, nothing, that was my ears.",
		"Speak up, whoever you are. I've a cricket living in my left ear.",
		"Is something singing, or is it me?",
	},
	["cls.hunter.victory.w36.limb.013"] = {
		"The ringing has a note of its own: high and thin, a gnat with a grievance.",
		"I hear a gnat that isn't there. A real one would at least have the decency to bite.",
	},
	["cls.hunter.victory.w36.limb.014"] = {
		"cups a hand behind one ear, then behind the other, and stays with the one that works.",
		"turns the better ear outward and covers the other, which is still ringing.",
	},
	["cls.hunter.victory.w36.limb.015"] = {
		"turns the whole body to look left, since the neck isn't offering.",
		"turns to look, shoulders and all, like an owl put together wrong.",
		"looks behind by walking half a circle, neck stiff as a gatepost.",
	},
	["cls.hunter.victory.w36.limb.016"] = {
		"An owl can look straight behind itself. I can look at my own shoulder, if it meets me halfway. Who decided that?",
		"What I'd give for an owl's neck. Mine goes left, complains, and that's the lot.",
	},
	["cls.hunter.victory.w36.limb.017"] = {
		"My neck's locked. If you want me, stand in front.",
		"Come round this side, please. I only turn to the right.",
		"Left? There is no left.",
	},
	["cls.hunter.victory.w36.limb.018"] = {
		"straightens one leg, and a cramp folds it up for {g:him|her}.",
		"stamps twice at a cramp, as at a mouse.",
		"stands like a heron until the calf lets go.",
	},
	["cls.hunter.victory.w36.limb.019"] = {
		"Herons stand on one leg for hours. I managed three breaths, and only because of a cramp. My respects to herons.",
		"Take your time, leg. I'm not going far.",
	},
	["cls.hunter.victory.w36.limb.020"] = {
		"Ow. Calf. Ow. Carry on, don't mind me.",
		"This leg thinks the fight's still on.",
	},
	["cls.hunter.victory.w36.limb.021"] = {
		"opens and shuts {g:his|her} mouth, a fish on a plank, until the jaw comes loose.",
		"unlocks a stiff jaw with one thumb.",
	},
	["cls.hunter.victory.w36.limb.022"] = {
		"I've been biting my lip. It has asked me to stop.",
		"Why does my lip hurt? Oh. Teeth. Mine.",
	},
	["cls.hunter.victory.w36.limb.023"] = {
		"sniffs the flask, then drinks anyway.",
		"holds one mouthful of water in both cheeks before letting it go down.",
		"tips the flask right up and waits for the last drop to make up its mind.",
	},
	["cls.hunter.victory.w36.limb.024"] = {
		"rinses {g:his|her} mouth, spits, and looks better pleased with the second mouthful.",
		"pours a little water into one palm and puts {g:his|her} whole face in it.",
		"wets a corner of cloth and cleans one eyelid, then the other.",
	},
	["cls.hunter.victory.w36.limb.025"] = {
		"examines a blister on one thumb, a guest who has come to the wrong house.",
		"blows on a blistered thumb.",
		"sucks at a blister, then hides the hand in a pocket.",
	},
	["cls.hunter.victory.w36.limb.026"] = {
		"A blister, in the one spot that was still soft. They're good scouts, blisters. They always find the gap.",
		"New blister, right beside the callus. It couldn't have moved over by a hair?",
		"Hello, blister. You're new.",
	},
	["cls.hunter.victory.w36.limb.027"] = {
		"peels a damp shirt off {g:his|her} back with two fingers and lets some air in.",
		"shivers a little as the sweat dries.",
		"mops the back of {g:his|her} neck with a cuff that is no drier.",
	},
	["cls.hunter.victory.w36.limb.028"] = {
		"My shirt could stand up without me. It may have been the one doing the fighting.",
		"Sweat, leather and fright. A deer could read my whole life in that.",
	},
	["cls.hunter.victory.w36.limb.029"] = {
		"Keep a little distance. It's for your own sake; I've smelled me.",
		"That smell is me. I'm sorry. Some of it is the coat.",
	},
	["cls.hunter.victory.w36.limb.030"] = {
		"sits down, and the face shows what the hips think of it.",
		"starts to sit, meets a buckle halfway, and rises much faster.",
		"gets up from sitting in three parts, with a word for each.",
	},
	["cls.hunter.victory.w36.limb.031"] = {
		"Sitting was a mistake. Leave me here. Come back with a wheelbarrow.",
		"I sat down. I shouldn't have sat down.",
		"Help me up. No, slower.",
	},
	["cls.hunter.victory.w36.limb.032"] = {
		"I can crouch half a day behind a rock and get up fresh. One moment sitting after a fight, and I need a winch.",
		"A short sit, and everything has rusted.",
	},
	["cls.hunter.victory.w36.limb.033"] = {
		"I've sat on something. It was the bread. It's still bread, only wider.",
		"What did I sit on? Please let it be the blanket.",
		"So this is flatbread now.",
	},
	["cls.hunter.victory.w36.limb.034"] = {
		"reaches for the weapon at a low growl, then looks down at {g:his|her} own stomach.",
		"lays a hand on a growling belly, as on a dog by a door.",
		"waits for that growl to come back. It does. It's the stomach.",
	},
	["cls.hunter.victory.w36.limb.035"] = {
		"Hold on. That growl was me.",
		"Ignore the growling. It's only my stomach, and it hardly ever bites.",
		"Not a bear. My belly.",
	},
	["cls.hunter.victory.w36.limb.036"] = {
		"Hunger's here. It must have waited outside till the noise was over, like a sensible guest.",
		"Not hungry, not hungry, not hungry, starving. There's no slope to it.",
	},
	["cls.hunter.victory.w36.limb.037"] = {
		"Something with a crust. Something that went into an oven on purpose. I'm tired of food off a stick.",
		"An onion, a bit of salt, and somewhere to put my back. I ask for nothing else.",
	},
	["cls.hunter.victory.w36.limb.038"] = {
		"finds a strip of dried meat up one sleeve, blows on it, and starts chewing.",
		"chews something dry, as calm as a cow at a fence.",
		"eats standing up, one hand kept free.",
	},
	["cls.hunter.victory.w36.limb.039"] = {
		"breaks a heel of bread on the third try and starts with the harder half.",
		"puts half an apple away for later. Later comes quickly.",
	},
	["cls.hunter.victory.w36.limb.040"] = {
		"sneezes at last, enormously, with the whole body.",
		"sneezes, now that it's allowed.",
		"holds up one hand for silence, and sneezes.",
	},
	["cls.hunter.victory.w36.limb.041"] = {
		"That sneeze has been there since the beginning, a frog under a bucket. Off you go, frog.",
		"Very polite of you, sneeze, to wait.",
	},
	["cls.hunter.victory.w36.limb.042"] = {
		"hiccups, frowns, and holds very still in case it was a mistake.",
		"hiccups, with great dignity.",
		"gets the hiccups, and glares down at where they come from.",
	},
	["cls.hunter.victory.w36.limb.043"] = {
		"finds a thorn in one sleeve, then the rest of its family.",
		"draws a thorn out of one palm and looks at it with some respect.",
		"flicks a splinter away. It's on the other thumb now.",
	},
	["cls.hunter.victory.w36.limb.044"] = {
		"consults one knee about bending, and waits for the answer.",
		"leans on a trembling knee until it stops.",
		"speaks sharply to one knee.",
	},
	["cls.hunter.victory.w36.limb.045"] = {
		"finds the sore place with one finger, then makes sure of it with the same finger.",
		"follows the edge of a bruise with a fingertip, like a coast on a map.",
		"prods a bruise, winces, prods it.",
	},
	["cls.hunter.victory.w36.limb.046"] = {
		"straightens up by stages, a folding stool with rust in it.",
		"puts both fists in the small of {g:his|her} back and leans on them.",
		"stands up straight, finds it too early, and stays a little bent.",
	},
	["cls.hunter.victory.w36.limb.047"] = {
		"is still half crouched, and walks that way for several steps.",
		"goes off bent low, stops, and remembers about standing up.",
		"stays crouched for no reason anyone could name.",
	},
	["cls.hunter.victory.w36.limb.048"] = {
		"moves the weapon to the other hand, for a change of ache.",
		"lowers an arm held up too long, as gently as if it were asleep.",
	},
	["cls.hunter.victory.w36.mood.001"] = {
		"Ah. There you are, fear. You've missed everything.",
		"Fear has just arrived, out of breath, asking what happened.",
		"Late, as ever. Deer get frightened beforehand. It's far more useful.",
	},
	["cls.hunter.victory.w36.mood.002"] = {
		"Give me a moment. I'm about to be scared.",
		"Afraid? Me? Ask in five minutes.",
		"Wait. Here comes the fright.",
	},
	["cls.hunter.victory.w36.mood.003"] = {
		"goes weak at the thought of it, long after the thought was any use.",
		"jumps, a good minute after there was anything to jump at.",
		"shudders, late but thoroughly.",
	},
	["cls.hunter.victory.w36.mood.004"] = {
		"A rabbit freezes and then runs. I fight, and then I freeze. Who gave me the pages out of order?",
		"First the fight, then the fright. Any rabbit would tell me I've got it backward.",
	},
	["cls.hunter.victory.w36.mood.005"] = {
		"giggles. It isn't a dignified sound, and there is more of it coming.",
		"presses a sleeve to {g:his|her} mouth, and the laugh gets out through the nose.",
		"giggles, stops, frowns, giggles.",
	},
	["cls.hunter.victory.w36.mood.006"] = {
		"No. No laughing. That was a serious fight.",
		"Sorry. It's the silence. It tickles.",
		"Ha! Sorry. Ha! Sorry.",
	},
	["cls.hunter.victory.w36.mood.007"] = {
		"I can sit beside a fox's den without a sound, and now I can't stop giggling.",
		"What's so funny? Nothing. That's exactly what's so funny.",
		"Hyenas laugh like this. I've always suspected it was nerves.",
	},
	["cls.hunter.victory.w36.mood.008"] = {
		"That was a quail. What you heard was a quail.",
		"Giggling? Must have been a marmot. They do that.",
		"Quail. Definitely quail.",
	},
	["cls.hunter.victory.w36.mood.009"] = {
		"Did I really shout 'take that, turnip'? I did. Loudly.",
		"Of all the things there were to shout, I shouted my own name. Why?",
		"What I yelled wasn't even a word.",
	},
	["cls.hunter.victory.w36.mood.010"] = {
		"Whatever I shouted in there, I was quoting somebody.",
		"The battle cry needs work. I know.",
		"Forget the battle cry. Please.",
	},
	["cls.hunter.victory.w36.mood.011"] = {
		"remembers the battle cry, and covers {g:his|her} face with both hands.",
		"whispers the battle cry over once more, and winces at the second half.",
		"remembers shouting 'turnip', and winces.",
	},
	["cls.hunter.victory.w36.mood.012"] = {
		"A soft voice is half my trade, and I bellowed like a cow at a gate.",
		"Every duck within a mile now knows my opinion.",
		"So much for the soft voice.",
	},
	["cls.hunter.victory.w36.mood.013"] = {
		"Is it over? I stopped following around the middle.",
		"The middle part dragged.",
		"Fights can be dull, it turns out. Nobody puts that in the ballads.",
	},
	["cls.hunter.victory.w36.mood.014"] = {
		"Could the next one bring a surprise? Any surprise. A hat.",
		"I yawned in there. Twice. I hope it wasn't taken badly.",
		"Wake me at the exciting part.",
	},
	["cls.hunter.victory.w36.mood.015"] = {
		"yawns like a cellar door.",
		"scratches an elbow and gazes about, waiting for something better to be announced.",
	},
	["cls.hunter.victory.w36.mood.016"] = {
		"I can watch an empty burrow for half a day. Fights bore me by the second minute.",
		"Give me an anthill. An anthill has a plot.",
	},
	["cls.hunter.victory.w36.mood.017"] = {
		"Leeks. That's what the soup was missing. Leeks.",
		"It came to me in the middle of the fight: the soup wanted leeks.",
		"Leeks!",
	},
	["cls.hunter.victory.w36.mood.018"] = {
		"I fight better when there's soup at the end of it. Is there soup?",
		"If I'm owed anything for this, I'm owed soup.",
		"Soup. Anyone? Soup?",
	},
	["cls.hunter.victory.w36.mood.019"] = {
		"sniffs hopefully, in case victory comes with a kitchen attached.",
		"stares at nothing with the tenderness most people keep for dumplings.",
		"looks about for a spoon.",
	},
	["cls.hunter.victory.w36.mood.020"] = {
		"I'm not hungry. I'm a hole with a belt around it.",
		"Bread first, glory after. Or only bread.",
		"I could eat the strap.",
	},
	["cls.hunter.victory.w36.mood.021"] = {
		"Some people slam doors, shout across rooms and sleep soundly. I'd like a word with them. A quiet one.",
		"That needed less shouting. Most things do.",
		"Owls settle all their business without a sound. Why can't everybody?",
	},
	["cls.hunter.victory.w36.mood.022"] = {
		"Could everyone fight a little more softly? My ears have opinions.",
		"What a racket! A pan falling downstairs has better manners.",
		"Quieter next time. Please.",
	},
	["cls.hunter.victory.w36.mood.023"] = {
		"I want to tell somebody, and I want them not to ask any questions.",
		"Who would I tell? The sort who'd understand never sit still for stories.",
		"I'll tell a horse. Horses don't interrupt.",
	},
	["cls.hunter.victory.w36.mood.024"] = {
		"Did you... no. Never mind. It was good, though.",
		"Ask me how it went. Go on. Anybody.",
		"Would anyone care to be impressed?",
	},
	["cls.hunter.victory.w36.mood.025"] = {
		"starts telling the whole thing to {g:his|her} own water flask, with gestures.",
		"turns to say something, picks the wrong direction, and says it anyway.",
	},
	["cls.hunter.victory.w36.mood.026"] = {
		"I hope nobody says well done. I never know what to do with my face.",
		"Please, no congratulations. I'd have to stand there.",
		"Best praise there is: being left alone.",
	},
	["cls.hunter.victory.w36.mood.027"] = {
		"No crowd, please. Crowds make me forget how arms work.",
		"If you must clap, clap from further off.",
		"Applause makes me trip.",
	},
	["cls.hunter.victory.w36.mood.028"] = {
		"edges away from the whole affair like a cat from a bath it never ordered.",
		"looks for a corner to be pleased in.",
	},
	["cls.hunter.victory.w36.mood.029"] = {
		"I told me so.",
		"Half of me wanted to run. That half owes the other half a drink.",
		"The cautious one in my head has gone very quiet. Let me enjoy it.",
	},
	["cls.hunter.victory.w36.mood.030"] = {
		"argues something out under {g:his|her} breath, wins, and looks a little sorry for the loser.",
		"mutters a question, mutters the answer, and disputes it.",
	},
	["cls.hunter.victory.w36.mood.031"] = {
		"Don't think 'that was easy'. Don't. Oh, splendid. I've thought it.",
		"There's a word for how that went, and I'm not thinking it. It starts with an E.",
	},
	["cls.hunter.victory.w36.mood.032"] = {
		"Don't say it! Trouble comes when called.",
		"I won't say how it went. I'm touching wood, and that's all I'll say.",
		"Shh. Luck is a light sleeper.",
	},
	["cls.hunter.victory.w36.mood.033"] = {
		"goes looking for some wood to tap, settles for leather, and doesn't seem convinced.",
		"crosses two fingers behind {g:his|her} back, rather late.",
	},
	["cls.hunter.victory.w36.mood.034"] = {
		"Fishermen won't praise a catch until it's in the pan. I'm with the fishermen.",
		"Praise the egg once it's boiled. Praise the fight next week.",
	},
	["cls.hunter.victory.w36.mood.035"] = {
		"Thank you, luck. I won't ask how you found me.",
		"Much obliged, luck. Mind the step on your way out. Or stay. Do stay.",
		"Luck, after you.",
	},
	["cls.hunter.victory.w36.mood.036"] = {
		"Some of that was luck. It came in without knocking, and I gave it the good chair.",
		"Luck is like a robin. Never grab.",
	},
	["cls.hunter.victory.w36.mood.037"] = {
		"bends low, very formally, before nothing visible, in case it was luck.",
		"mouths a thank-you upward, then one downward, to be on the safe side.",
	},
	["cls.hunter.victory.w36.mood.038"] = {
		"I owe luck something. What does one bring? Not carrots.",
		"What does luck eat? I'd like to leave a dish out for it.",
	},
	["cls.hunter.victory.w36.mood.039"] = {
		"Somewhere a mother is saying: and you went out like that, with no scarf?",
		"A mother would skip the fight and ask about the socks.",
		"Any mother would take one look at me and reach for a wet cloth.",
	},
	["cls.hunter.victory.w36.mood.040"] = {
		"If a tax collector turns up, that was exercise.",
		"Profit? A tax collector would ask. None. Write it down: none.",
		"This grin? A gift. Not taxable.",
	},
	["cls.hunter.victory.w36.mood.041"] = {
		"What would a tax collector make of me? One weapon, worn. One belt, worn. One grin, undeclared.",
		"I'm smiling. I hope that isn't taxed.",
	},
	["cls.hunter.victory.w36.mood.042"] = {
		"Yes, I ate first. No, I didn't wait an hour.",
		"Yes, yes. I'll wash my hands before supper.",
	},
	["cls.hunter.victory.w36.mood.043"] = {
		"Somewhere there's a nap with my name on it, and I mean to find it.",
		"Dormice sleep half the year, and nobody calls them lazy.",
		"Nap. Then everything else.",
	},
	["cls.hunter.victory.w36.mood.044"] = {
		"I'll be over there, horizontal, thinking.",
		"Wake me for supper. Don't wake me for anything armed.",
	},
	["cls.hunter.victory.w36.mood.045"] = {
		"looks at a flat bit of floor the way others look at a feather bed.",
		"tries {g:his|her} pack for softness with one hand, then with one cheek.",
	},
	["cls.hunter.victory.w36.mood.046"] = {
		"Funny. I won, and I feel the size of a wren.",
		"The fight's over and the world hasn't noticed. I rather like being that small.",
		"A flea on something very large. That's how it feels, and it's restful.",
	},
	["cls.hunter.victory.w36.mood.047"] = {
		"seems to take up less room than a moment ago.",
		"draws in {g:his|her} elbows, like a guest among somebody's good plates.",
	},
	["cls.hunter.victory.w36.mood.048"] = {
		"I feel like a mouse that sneezed and knocked over a cat.",
		"Most of that was bigger than me. The noise, certainly.",
	},
	["cls.hunter.victory.w36.mood.049"] = {
		"Candles! I was supposed to buy candles.",
		"Thread, salt, candles. I knew there was a third thing.",
		"So that's what it took to remember the candles. A whole fight.",
	},
	["cls.hunter.victory.w36.mood.050"] = {
		"Did I leave something on the fire?",
		"The kettle. Did I take the kettle off? Did I even own a kettle?",
		"Something's burning. In my memory.",
	},
	["cls.hunter.victory.w36.mood.051"] = {
		"slaps {g:his|her} forehead. It has nothing to do with the fight.",
		"stops short, having plainly remembered something about laundry.",
	},
	["cls.hunter.victory.w36.mood.052"] = {
		"I've made a verse about it. One. No? No.",
		"I have a song for this. It's short. That's the best thing about it.",
	},
	["cls.hunter.victory.w36.mood.053"] = {
		"sings one verse of something, rather flat, and spares the world the second.",
		"strikes up a triumphal march, and loses it at the difficult bit.",
	},
	["cls.hunter.victory.w36.mood.054"] = {
		"Did you hear what I shouted? No? Good. Neither did I.",
		"You heard nothing. I never shouted that.",
	},
	["cls.hunter.victory.w36.mood.055"] = {
		"It's looking at me. It knows about the battle cry.",
		"At least the beast can't repeat what I shouted.",
	},
	["cls.hunter.victory.w36.mood.056"] = {
		"I'm telling it the whole fight. It was there. It lets me talk.",
		"Whatever I say about the fight, the beast looks as though it had heard worse.",
	},
	["cls.hunter.victory.w36.mood.057"] = {
		"explains the fight to the beast, with gestures, and gets two details wrong.",
		"asks the beast's opinion, waits, and seems satisfied with it.",
	},
	["cls.hunter.victory.w36.mood.058"] = {
		"Somebody here is already thinking about supper. So is the beast.",
		"Food. It's thinking it, I'm thinking it. That's conversation.",
		"Two stomachs, one idea.",
	},
	["cls.hunter.victory.w36.mood.059"] = {
		"Nap? I vote nap. Silence counts as yes. Carried.",
		"You keep watch while I nap, and then... no, that's the whole plan.",
	},
	["cls.hunter.victory.w36.mood.060"] = {
		"It seems perfectly calm. I'm the one who'll go over this for a week.",
		"My fear turns up late. The beast's, if it had any, has already gone home.",
	},
	["cls.hunter.victory.w36.mood.061"] = {
		"Not scared? Not even a little? You could lie, to be polite.",
		"Were you afraid? Me neither. Stay close anyway.",
		"So calm. Show me how.",
	},
	["cls.hunter.victory.w36.mood.062"] = {
		"giggles, notices the beast watching, and straightens up with great dignity.",
		"laughs out loud, and the beast moves a little further off.",
	},
	["cls.hunter.victory.w36.mood.063"] = {
		"Don't judge the song. It only has one verse.",
		"Shall I sing it for you? No? Everyone's a critic.",
	},
	["cls.hunter.victory.w36.mood.064"] = {
		"It could be anywhere, and it stays with me. I feel taller for that than for the fight.",
		"Beside the beast I always feel a little overdressed.",
	},
	["cls.hunter.victory.w36.mood.065"] = {
		"The beast and I disagree about who did more. It's winning, and it hasn't said a thing.",
		"It wins every argument by not having one.",
	},
	["cls.hunter.victory.w36.sign.001"] = {
		"Asleep a quarter mile off, I'd have sat up at that.",
		"Anyone dozing within a quarter mile is now awake and in a mood.",
		"I've woken somebody. I just don't know whom.",
	},
	["cls.hunter.victory.w36.sign.002"] = {
		"A dinner bell would have been more discreet.",
		"Loud. Loud, loud, loud.",
		"So much for tiptoe.",
	},
	["cls.hunter.victory.w36.sign.003"] = {
		"Shouts don't get far. It's the low thumps that travel, and those are the ones I'd wonder about, lying in my bedroll.",
		"A shout dies young. A thump walks for miles.",
		"Low and dull. That's what carries.",
	},
	["cls.hunter.victory.w36.sign.004"] = {
		"mouths a number of paces, considers it, and adds a good deal.",
		"works out how far a noise like that can travel, and does not seem fond of the answer.",
	},
	["cls.hunter.victory.w36.sign.005"] = {
		"Who makes that much noise for a living? Don't answer.",
		"A deaf badger would have heard that.",
		"If that reached the next valley, my apologies to the next valley.",
	},
	["cls.hunter.victory.w36.sign.006"] = {
		"Want to know how big a place is? Make a racket in it, then listen to what comes back.",
		"A yell measures a place better than a rope does.",
	},
	["cls.hunter.victory.w36.sign.007"] = {
		"What would a bat make of that racket? A wall, probably. One enormous wall.",
		"To a bat, I've just drawn something hideous.",
		"Any bat that heard all that has a headache now.",
	},
	["cls.hunter.victory.w36.sign.008"] = {
		"Was that an echo, or does somebody agree with me?",
		"Echo, if that's you, say something I didn't.",
		"Hello? Only me? Good. I'm bearable.",
	},
	["cls.hunter.victory.w36.sign.009"] = {
		"clicks {g:his|her} tongue once and listens to what the place does with it.",
		"makes one small sound, waits for it to come back, and then waits a little more.",
	},
	["cls.hunter.victory.w36.sign.010"] = {
		"Weapon oil, sweat, smoked fish. I might as well have signed it.",
		"Two smells here, and I brought the stronger one.",
		"Anyone with a nose has met me.",
	},
	["cls.hunter.victory.w36.sign.011"] = {
		"The marks will go long before the smell does. People who cover up after themselves never think of the smell.",
		"A mark you can sweep away. A smell stays to supper.",
	},
	["cls.hunter.victory.w36.sign.012"] = {
		"Phew. Whatever that is, it's staying and I'm not.",
		"Through the mouth. Breathe through the mouth.",
		"What is that smell? No. I'd rather be left wondering.",
	},
	["cls.hunter.victory.w36.sign.013"] = {
		"Fright smells sour, like milk about to turn. I'd love to believe that isn't me.",
		"Something sour. That's fright. I won't ask whose.",
	},
	["cls.hunter.victory.w36.sign.014"] = {
		"smells one sleeve, then the other, and holds both a little farther away.",
		"brings a cuff up to {g:his|her} nose, then takes the nose elsewhere.",
		"sniffs a collar, and regrets it.",
	},
	["cls.hunter.victory.w36.sign.015"] = {
		"A child would work it out in no time: a giant sneezed here.",
		"Ask a child what happened and you'd get a dragon, two dragons and a wedding.",
		"A giant sneezed. That's my version too.",
	},
	["cls.hunter.victory.w36.sign.016"] = {
		"A patrol will say eight bandits. Patrols always say eight bandits.",
		"Give a patrol three scuffs and it finds you an army.",
		"Eight bandits, they'll say. Flattering.",
	},
	["cls.hunter.victory.w36.sign.017"] = {
		"Going by these marks I weigh twice what I do. I blame the pack.",
		"Whoever reads me from this will go looking for somebody enormous.",
		"Heavy, aren't I? On the ground, at least.",
	},
	["cls.hunter.victory.w36.sign.018"] = {
		"Suppose I'd only just arrived. What would I think? I'd think: go round.",
		"Look at it as a stranger. Would I walk in here? I would not.",
		"A stranger would see only that someone was clumsy.",
	},
	["cls.hunter.victory.w36.sign.019"] = {
		"Whoever comes next: it looks worse than it was. No. It looks about right.",
		"Next one along, keep to the edges and don't touch anything.",
	},
	["cls.hunter.victory.w36.sign.020"] = {
		"walks off a little way, comes back as a stranger would, and is not impressed.",
		"studies the place like a buyer with doubts about the roof.",
	},
	["cls.hunter.victory.w36.sign.021"] = {
		"That skid is a blot. The rest is only bad spelling.",
		"Here I was writing neatly. Over there I was in a hurry.",
		"One blot, two crossings-out, no signature.",
	},
	["cls.hunter.victory.w36.sign.022"] = {
		"Left foot, who on earth taught you to write?",
		"I'd know that heel anywhere. It's mine, and it drags.",
		"Look at that. Pure scribble.",
	},
	["cls.hunter.victory.w36.sign.023"] = {
		"On soft ground the deepest print is always where someone stopped to think.",
		"Doubt weighs more than a full pack.",
	},
	["cls.hunter.victory.w36.sign.024"] = {
		"follows a long scrape to where it ends, and looks rather let down.",
		"reads the floor the way people read a bill: fast, then slowly.",
		"squints at the ground sideways, the way one checks a table for crumbs.",
	},
	["cls.hunter.victory.w36.sign.025"] = {
		"measures a scrape with {g:his|her} own foot, heel to toe, and comes out one boot short.",
		"sets a boot beside a scuff, and is plainly sorry that it fits.",
	},
	["cls.hunter.victory.w36.sign.026"] = {
		"Buckle, knife, spoon... where's the spoon?",
		"Nobody move. I've dropped a button.",
		"I came here with six buttons.",
	},
	["cls.hunter.victory.w36.sign.027"] = {
		"The worst thing to leave lying about is a knot. Everyone ties them with an accent.",
		"Drop a knot, leave an accent.",
	},
	["cls.hunter.victory.w36.sign.028"] = {
		"What's that, swaying? Oh. My own strap.",
		"I saw something twitch. It was me.",
		"Who's there? Ah. My sleeve.",
	},
	["cls.hunter.victory.w36.sign.029"] = {
		"The eye runs after whatever moves. I go looking for whatever has just stopped.",
		"What was moving before I turned round? That's the thing to find.",
		"Never mind what moves. What stopped?",
	},
	["cls.hunter.victory.w36.sign.030"] = {
		"waits until the last small thing has finished rolling, tipping or settling.",
		"wins a staring match with an empty spot.",
	},
	["cls.hunter.victory.w36.sign.031"] = {
		"Settle down, the lot of you. Dust, straps, me.",
		"If it moves, it's mine or it's trouble.",
		"Everything that dangles: stop dangling.",
	},
	["cls.hunter.victory.w36.sign.032"] = {
		"Three things still moving. I can name two.",
		"That one's my sleeve, that one's my breath. And that one?",
	},
	["cls.hunter.victory.w36.sign.033"] = {
		"If there's anything here for a fly, a fly already knows.",
		"No courier rides like a fly.",
		"First the flies, then the rats, then somebody with a form to fill in.",
	},
	["cls.hunter.victory.w36.sign.034"] = {
		"A vulture mostly watches other vultures. One drops, the next one asks why, and soon the whole sky has the news.",
		"By the fourth vulture even a merchant can tell something happened.",
	},
	["cls.hunter.victory.w36.sign.035"] = {
		"I won't hear a word against scavengers. Without them you couldn't cross a field without holding your nose.",
		"I make the mess. Crows tidy.",
	},
	["cls.hunter.victory.w36.sign.036"] = {
		"waves off a fly not yet arrived.",
		"leaves the rest to whatever small mouths come after, and doesn't hurry them.",
	},
	["cls.hunter.victory.w36.sign.037"] = {
		"Crows have a good memory for faces. I do hope I'm filed under harmless, brings dinner.",
		"Some crow has an opinion of me.",
	},
	["cls.hunter.victory.w36.sign.038"] = {
		"crouches to ask the nearest beetle's opinion, and appears to respect it.",
		"lets an ant finish crossing before doing anything hasty.",
	},
	["cls.hunter.victory.w36.sign.039"] = {
		"Show me one rat going about its business and I'll go about mine.",
		"I trust a rat's nerves more than my own.",
		"No rats yet. Then I'm not moving either.",
	},
	["cls.hunter.victory.w36.sign.040"] = {
		"A spider doesn't start mending until it's sure nothing more will come through the web. I'd like to see a spider mending.",
		"Spiders mending? Then I'll believe it.",
	},
	["cls.hunter.victory.w36.sign.041"] = {
		"How long does a mouse wait? Longer than a cat thinks, and less than I'd like.",
		"A hundred breaths. Mine, or the mouse's?",
	},
	["cls.hunter.victory.w36.strap.001"] = {
		"discovers a strap clenched between {g:his|her} teeth, and takes it out.",
		"pulls a strip of leather from {g:his|her} mouth and studies the bite marks.",
	},
	["cls.hunter.victory.w36.strap.002"] = {
		"closes a hanging buckle softly, the way one shuts a gate behind the cows.",
		"does up a buckle that has been flapping since who knows when.",
		"shuts one buckle. Another opens.",
	},
	["cls.hunter.victory.w36.strap.003"] = {
		"thumbs a slipped strap back up.",
		"puts a strap back in the groove it has worn for itself.",
		"hitches a strap up. It slides. Ties a knot in it.",
	},
	["cls.hunter.victory.w36.strap.004"] = {
		"The strap always slides off the same side. Either I'm crooked or it is, and I'd rather not know.",
		"That strap picks its moments.",
	},
	["cls.hunter.victory.w36.strap.005"] = {
		"tugs a strap, and hears a stitch go.",
		"tugs the good strap, then the frayed one, and goes very gently with the second.",
	},
	["cls.hunter.victory.w36.strap.006"] = {
		"trims a frayed end of leather with the knife, then the thread left over, then the thread after that.",
		"cuts a loose thread at one cuff. The cuff gets longer.",
	},
	["cls.hunter.victory.w36.strap.007"] = {
		"pushes back a hood that has been over one eye for some time.",
		"comes out of the hood like a tortoise.",
		"shoves the hood back and looks surprised at how much world there is.",
	},
	["cls.hunter.victory.w36.strap.008"] = {
		"I did half of that with the hood over my eyes. I won't be saying which half.",
		"Hood's in my eyes. Since when? Don't answer, hood.",
	},
	["cls.hunter.victory.w36.strap.009"] = {
		"This hood was cut for a mole.",
		"Hood down. I'd like my ears back.",
		"Who put a roof on me?",
	},
	["cls.hunter.victory.w36.strap.010"] = {
		"ties a wrist lace one-handed, with the teeth doing the work of the other.",
		"chews a wet knot loose at the wrist and ties it properly.",
		"tightens a wrist lace, tucks it in.",
	},
	["cls.hunter.victory.w36.strap.011"] = {
		"Whoever tied this knot never wanted it opened. It was me. I was in a mood.",
		"This knot won't give. I tied it myself, so it's stubborn.",
	},
	["cls.hunter.victory.w36.strap.012"] = {
		"puts a finger through the new hole at {g:his|her} elbow and wiggles it.",
		"twists an arm about to see the torn elbow, and can't quite.",
		"introduces one bare elbow to the air.",
	},
	["cls.hunter.victory.w36.strap.013"] = {
		"That sleeve had one good elbow left. Now the two match.",
		"Torn at the elbow, and right beside the last patch. I'm running out of sleeve to sew patches to.",
	},
	["cls.hunter.victory.w36.strap.014"] = {
		"Elbow's through. I wondered where that draft was coming from.",
		"That was my better sleeve.",
	},
	["cls.hunter.victory.w36.strap.015"] = {
		"closes a rip with a long thorn kept in the collar for just that.",
		"pins a torn cuff with a sliver of bone.",
		"knots the two ends of a torn cuff together, and that's the tailoring.",
	},
	["cls.hunter.victory.w36.strap.016"] = {
		"turns a dented flask round, looking for the side that still resembles a flask.",
		"pushes at a dent. The flask wins.",
		"sets the flask down on its new flat side, where it stands better than before.",
	},
	["cls.hunter.victory.w36.strap.017"] = {
		"That flask took a knock meant for my hip. It'll leak forever now, and I'll never replace it.",
		"Better the flask than the hip.",
	},
	["cls.hunter.victory.w36.strap.018"] = {
		"Empty. It must have been drinking behind my back.",
		"Two sips, I said. That was five, and long ones.",
	},
	["cls.hunter.victory.w36.strap.019"] = {
		"loosens the knife in its sheath, then pushes it home until it clicks.",
		"draws the knife by a thumb's width, pushes it back.",
		"checks that the knife is where it lives.",
	},
	["cls.hunter.victory.w36.strap.020"] = {
		"My hand keeps going to the knife by itself. It's all right, hand. Peel an apple, if you need to feel useful.",
		"Leave the knife be, hand.",
	},
	["cls.hunter.victory.w36.strap.021"] = {
		"knocks the grit out of the sheath before giving the knife back to it.",
		"taps an upturned sheath against one palm. Sand, crumbs, more sand.",
	},
	["cls.hunter.victory.w36.strap.022"] = {
		"finds both pockets hanging out like tongues, and tucks them in.",
		"stuffs a pocket back where it belongs and pats it flat.",
		"turns one pocket the right way in. Crumbs.",
	},
	["cls.hunter.victory.w36.strap.023"] = {
		"Lost from my pockets: a button, some lint, half a walnut. Found: half of an older walnut. I'm nearly ahead.",
		"I've been shedding walnuts like a torn sack. Some mouse is about to believe in miracles.",
	},
	["cls.hunter.victory.w36.strap.024"] = {
		"Where's my whetstone? Here. No, that's a turnip.",
		"That's not the whetstone. That's a turnip, and not a young one.",
	},
	["cls.hunter.victory.w36.strap.025"] = {
		"pulls a length of twine from a pouch. It goes on arriving.",
		"searches a pouch with two fingers and closed eyes.",
		"empties a pouch into one palm and puts it all back in a better order.",
	},
	["cls.hunter.victory.w36.strap.026"] = {
		"Egg. I had an egg in this pocket.",
		"Never carry an egg into a fight. I knew that. Now the pocket knows it too.",
		"So that's where I'd put the egg.",
	},
	["cls.hunter.victory.w36.strap.027"] = {
		"finds the tin of fishhooks open, inside the pouch, and proceeds with great care.",
		"goes into a pouch for the whetstone and comes out wearing a fishhook.",
		"lifts one fishhook out of a pouch. Everything else comes with it.",
	},
	["cls.hunter.victory.w36.strap.028"] = {
		"opens the pack to see what broke, smells it, and closes it.",
		"shakes the pack next to one ear. Something in there is now two things.",
		"feels through the side of the pack for damage, wincing in advance.",
	},
	["cls.hunter.victory.w36.strap.029"] = {
		"puts three drops of oil on a rag, and a fourth on one knee.",
		"works an oiled rag into the corner of the weapon that always gets forgotten.",
		"stows the oily rag next to the bread, then moves the bread.",
	},
	["cls.hunter.victory.w36.strap.030"] = {
		"Oil before supper. The weapon never asked to get this dirty, and it can't lick itself clean.",
		"See to the weapon while the dirt's soft. Wait, and it sets like mortar.",
	},
	["cls.hunter.victory.w36.strap.031"] = {
		"Where's that rag? No, that's my good shirt. They've grown alike.",
		"Careful with that rag. It's cleaner than I am.",
		"That's not oil. That's soup.",
	},
	["cls.hunter.victory.w36.strap.032"] = {
		"picks the burrs off one cuff and collects them, unwillingly, on the other.",
		"plucks a burr from {g:his|her} collar, and it takes hold of the finger.",
		"wages a short campaign against one burr.",
	},
	["cls.hunter.victory.w36.strap.033"] = {
		"turns {g:his|her} collar down, finds it wet, and turns it up.",
		"runs one finger round the inside of a tight collar.",
	},
	["cls.hunter.victory.w36.swagger.001"] = {
		"I could do that asleep. Upside down. In a sack. On fire.",
		"Ten more of those! Actually, a chair.",
		"Invincible! Ow. Nearly.",
	},
	["cls.hunter.victory.w36.swagger.002"] = {
		"Dragons cross the road to avoid me. Small ones. Newts, mostly.",
		"I'm known from sea to sea. By several owls.",
		"Feared by all. Except hens.",
	},
	["cls.hunter.victory.w36.swagger.003"] = {
		"strikes a conqueror's pose, holds it too long, and has to catch {g:his|her} balance.",
		"plants both fists on {g:his|her} hips and looks magnificent, until something itches.",
		"salutes a crowd only {g:he|she} can see.",
	},
	["cls.hunter.victory.w36.swagger.004"] = {
		"I've just thought the word 'legendary'. About myself. With a straight face.",
		"Legendary, I say, and I can't even fold a blanket.",
	},
	["cls.hunter.victory.w36.swagger.005"] = {
		"I'm good at this. Not at much else. At this, yes.",
		"That was exactly as good as I think.",
		"I said I could. I could.",
	},
	["cls.hunter.victory.w36.swagger.006"] = {
		"Put an otter in water and it doesn't act modest. I did that well.",
		"A small pride, the kind that fits in a pocket with the crumbs.",
		"That went well, and I had a hand in it. Two hands.",
	},
	["cls.hunter.victory.w36.swagger.007"] = {
		"looks pleased, considers whether it's deserved, and goes on looking pleased.",
		"wears a small smile, exactly the size of the deed.",
		"hums with content, like a full hive.",
	},
	["cls.hunter.victory.w36.swagger.008"] = {
		"I'm already changing it. By suppertime there'll be a cliff in it.",
		"When I tell this, I'll leave out the squeak.",
		"In the telling, I'll be taller.",
	},
	["cls.hunter.victory.w36.swagger.009"] = {
		"I feel about nine feet tall. Careful with the doorways.",
		"Right now I could look a giraffe in the eye.",
		"Tall. All of a sudden, tall.",
	},
	["cls.hunter.victory.w36.swagger.010"] = {
		"walks a few steps as though {g:he|she} had grown, and ducks under nothing at all.",
		"stretches up to a height {g:he|she} doesn't quite own.",
	},
	["cls.hunter.victory.w36.swagger.011"] = {
		"Make way. I'm enormous.",
		"Was everything always this low down?",
		"I'm going to need a bigger hat.",
	},
	["cls.hunter.victory.w36.swagger.012"] = {
		"I name this one the Battle of the Dropped Sandwich.",
		"The Great Kerfuffle. Write it down like that.",
		"Every fight deserves a name. This one's called Oops.",
	},
	["cls.hunter.victory.w36.swagger.013"] = {
		"tries out three names for the fight, each grander than the last, and snorts at the third.",
		"announces a title for the fight in a very small voice, hand on heart.",
	},
	["cls.hunter.victory.w36.swagger.014"] = {
		"Was I magnificent? Stay silent if you agree.",
		"Say nothing if I was brilliant. There. Thank you.",
		"Not a word against me. I appreciate that.",
	},
	["cls.hunter.victory.w36.swagger.015"] = {
		"My most reliable witness can't speak a word. Just as well.",
		"It saw the good part. It saw the other part too. It'll never tell.",
	},
	["cls.hunter.victory.w36.swagger.016"] = {
		"What shall I call this fight? You choose. Silence? Fine. The Battle of Silence.",
		"The Fight of the Two Fools. No offense. You can be the second one.",
	},
]==])
