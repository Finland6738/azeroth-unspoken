-- Base texts in English, ADR 0063: the lines of the troll only (a rule that asks exactly this race and no class). One
-- source per pack, context "race:troll": built at login only for a character of this race, let go otherwise (LANG-2).
-- The rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("race:troll", "enUS", "base_combat", [==[
	["battle.troll.01"] = {
		"The loa be watching, mon. Let's give them a good show.",
		"Hey, loa! Watch this. Here comes the good part.",
	},
	["victory.troll.01"] = {
		"Hey mon, you was never a problem. Truly.",
		"Easy. Too easy. Now I'm bored.",
	},
	["race.troll.battle.001"] = {
		"Darkspear! Come and see why they call us that!",
		"The Darkspear don't run. Let's dance, mon!",
		"Tusks out, eyes on you. You picked the wrong troll today.",
	},
	["race.troll.battle.002"] = {
		"Hit me as hard as you like. I heal faster than you get tired.",
		"Go on, cut me. The wound closes before you finish smiling.",
		"You think you can wear a troll down? Many have tried. Look at me, still here.",
	},
	["race.troll.battle.003"] = {
		"drops into a low crouch, long arms loose, the way the old headhunters once waited in the jungle.",
		"bares {g:his|her} tusks and hisses a few words in the old troll tongue.",
		"sways lightly from foot to foot, like someone who learned to fight on wet sand.",
	},
	["race.troll.lowhp.001"] = {
		"Hold on, hold on. Give me a breath; it all grows back.",
		"Bleeding a lot, mon. Good thing trolls have plenty of blood.",
	},
	["race.troll.lowhp.002"] = {
		"Not now, spirits. I still owe the loa too much to come to them now.",
		"The drums in my ears... no. Not my drums yet. Get up.",
	},
	["race.troll.threat.001"] = {
		"Keep talking. I know a hex that'll have you croaking like a frog for a week.",
		"I have a long memory and longer arms. Walk away.",
	},
	["race.troll.victory.001"] = {
		"That one goes in the story, mon. With a few improvements.",
		"Ha! The loa laughed at that one. I heard them.",
		"Not bad. I'd give it a six, maybe a seven for the fall.",
	},
	["race.troll.victory.002"] = {
		"Its spirit is loose now. Go on, find your way. Don't come looking for me.",
		"The old ones say a spirit lingers near the body for a while. I never stay long enough to find out.",
		"Dead and gone. I say a short word so it walks off in the right direction.",
	},
	["race.troll.victory.003"] = {
		"That's how the Darkspear do it. Remember it, if you can still remember anything.",
		"One more for the Darkspear. Who's next?",
	},
	["race.troll.battle.w09.001"] = {
		"For the Darkspear! Come find out what long arms are good for!",
		"You stepped into a troll's reach. Bad step.",
		"Sen'jin's people don't back away. Come on, then!",
	},
	["race.troll.battle.w09.002"] = {
		"Ha! Finally, something to do with my hands.",
		"Good, good. I was getting bored, and a bored troll is worse company than an angry one.",
		"Come, dance with me. I lead.",
	},
	["race.troll.battle.w09.003"] = {
		"Breathe slow. Let the other one make the first move; in the jungle, the one who hunts always waits.",
		"Calm. Anger is loud, and loud things get eaten in the jungle.",
	},
	["race.troll.battle.w09.004"] = {
		"bares {g:his|her} tusks and lets out a high, rattling war whoop that carries a long way.",
		"unfolds to full fighting height, long limbs loose and ready, eyes narrowed to slits.",
		"rolls {g:his|her} shoulders once and grins, the way a troll grins when the waiting is finally over.",
	},
	["race.troll.battle.w09.005"] = {
		"Darkspear! Heads high, tusks out!",
		"For Sen'jin, and for Vol'jin after him!",
		"Darkspear! Show them how the tribe of Vol'jin fights!",
	},
	["race.troll.battle.w09.006"] = {
		"You picked a fight with a troll. Somebody should have warned you.",
		"Lot of limbs on a troll. You won't see all of them coming.",
		"Arms this long, and you thought you were out of reach? Think again.",
	},
	["race.troll.battle.w09.007"] = {
		"Loa, I'm not asking for help. Just watch, and remember who it was.",
		"Spirits of my people, keep an eye on me. If I fall, at least let it be worth a story.",
		"A quick word to the loa before the first blow. They like to be asked first.",
	},
	["race.troll.battle.w09.008"] = {
		"Alright, mon, let's get this over with. The fish won't cook itself.",
		"Easy now. No need to rush. I've got all day and a great deal of reach.",
	},
	["race.troll.battle.w09.009"] = {
		"mutters a quick warding word under {g:his|her} breath, more habit than mojo, and steps in.",
		"spits once to the side, as if telling bad luck to wait its turn, and moves in.",
	},
	["race.troll.battle.w09.010"] = {
		"Pick a spot to fall. I'll help you get there.",
		"The jungle trolls of Stranglethorn are scarier than you, and they don't scare me either.",
		"Come closer. I promise it'll be quick.",
	},
	["race.troll.battle.w09.011"] = {
		"There it is, that heat under the skin. Trolls were made for this, the witch doctors say. Let it rise, but keep the reins.",
		"The blood runs fast and hot. Good. Fast and hot, but not stupid.",
	},
	["race.troll.battle.w09.012"] = {
		"I'll be honest, I was hoping you'd start it.",
		"Oh, you want trouble? Trouble is my favorite meal.",
		"Finally! I thought the whole day would go by without any fun.",
	},
	["race.troll.battle.w09.013"] = {
		"The Darkspear stand with the Horde. That means I stand right here.",
		"Thrall's orcs gave my people a way out. Every fight I take, I take for that.",
		"For the Horde that took us in! Come on!",
	},
	["race.troll.battle.w09.014"] = {
		"leans forward on long legs, loose as a reed in the wind, then goes very still.",
		"flexes long fingers one by one, never taking {g:his|her} eyes off the danger.",
	},
	["race.troll.battle.w09.015"] = {
		"Laugh. My people laugh going into a fight; it unsettles the other side, and it keeps the fear out of mine.",
		"A grin before the first blow. The witch doctors say the spirits favor the ones who laugh.",
		"Smile, then strike. That's how the Darkspear like it, and it confuses everybody.",
	},
	["race.troll.battle.w09.016"] = {
		"Fine. You wanted this, not me.",
		"Should've kept walking. Too late now.",
		"Right. I'll make this short; I have places to be.",
	},
	["race.troll.battle.w09.017"] = {
		"Any fight could be the one. The loa know which. I'd rather not.",
		"A drum somewhere is counting my fights. This isn't the last beat.",
	},
	["race.troll.battle.w09.018"] = {
		"The sea at Sen'jin hits harder than you, and we still go fishing every day.",
		"Waves have been trying to knock trolls over since before you were born. Go on, try.",
	},
	["race.troll.lowhp.w09.001"] = {
		"Ow. Alright, that one I felt.",
		"Ha... that's a lot of me on the ground. It'll grow back. Probably.",
		"Not finished yet, mon. Close, but trolls are bad at giving up.",
	},
	["race.troll.lowhp.w09.002"] = {
		"The loa are close. I can feel them leaning in. Not yet. Not yet.",
		"Cold at the edges. The spirits wait at the end of a long beach, and I'm not walking it today.",
	},
	["race.troll.lowhp.w09.003"] = {
		"Hold on. Give the flesh a moment and it will do what troll flesh does. Just hold on.",
		"Every breath buys a little more mending. Keep breathing. Keep buying.",
	},
	["race.troll.lowhp.w09.004"] = {
		"staggers, one long hand pressed to the wound, and somehow still grins.",
		"sinks to one knee, then pushes back up on long legs, tusks bared against the pain.",
		"sways badly, bleeding freely, and plants both feet as if the ground owed {g:him|her} something.",
	},
	["race.troll.lowhp.w09.005"] = {
		"Now you've done it. A wounded troll is the worst kind of troll!",
		"You think I'm finished? This is where trolls get dangerous!",
		"Bleed me, sure. Then watch what the blood does to my temper!",
	},
	["race.troll.lowhp.w09.006"] = {
		"Sen'jin didn't run from his end, the elders say. But he didn't go looking for it either. Get clear.",
		"Spirits, if you're counting, count slowly.",
		"Not on this ground, loa. Ask me again somewhere nicer.",
	},
	["race.troll.lowhp.w09.007"] = {
		"That hurt. Do it again and see what happens.",
		"Fine, you got some blood out of me. Want a bowl for it?",
	},
	["race.troll.threat.w09.001"] = {
		"Careful. Trolls laugh right up until they stop laughing.",
		"Walk away now, while I'm still smiling.",
		"I know a witch doctor who'd love a fresh shrunken head. Keep going.",
	},
	["race.troll.threat.w09.002"] = {
		"The Darkspear have survived worse than you. Back off.",
		"Look at these tusks. Now think again.",
		"One more step and you meet the troll the elders frighten children with.",
	},
	["race.troll.victory.w09.001"] = {
		"And that's how it's done. Anyone taking notes?",
		"Ha! Didn't even need my second wind.",
		"Next! Oh. There's no next. Shame.",
	},
	["race.troll.victory.w09.002"] = {
		"The loa can have that one. I hope they treat it more gently than I did.",
		"Done. I say nothing over it. The spirits don't need my words to find the way.",
		"Rest now. Whatever spirit you had, the fight doesn't hold it anymore.",
	},
	["race.troll.victory.w09.003"] = {
		"spins once on a heel, long arms flung wide, and lets out a whooping laugh.",
		"wipes {g:his|her} hands clean and gives the fallen a jaunty little bow.",
		"throws back {g:his|her} head and laughs, tusks gleaming.",
	},
	["race.troll.victory.w09.004"] = {
		"Darkspear victory! Somebody write it down!",
		"Another one for the tribe. Vol'jin would grin at that.",
		"For Sen'jin's people! That's how we settle things.",
	},
	["race.troll.victory.w09.005"] = {
		"Over. Whatever it took out of me is already creeping back.",
		"Done. The body hums a little, the way it does when it's busy mending itself.",
	},
	["race.troll.victory.w09.006"] = {
		"You should have picked on someone shorter.",
		"Lesson learned, I hope. Pity you won't get to use it.",
		"Should have stayed home. Wherever home is for something like you.",
	},
	["race.troll.victory.w09.007"] = {
		"A good fight. Jungle hunters thank the prey. I don't know if this counts as prey, but thank you anyway.",
		"The hunters of my people thank what they kill. A habit worth keeping, wherever the fight is.",
	},
	["race.troll.victory.w09.008"] = {
		"Fighting makes a troll hungry. Winning makes a troll hungrier.",
		"That's that. Anyone got a fish? I'll trade a story for it.",
		"Good work. Now, where does a troll find a fire and something to put on it?",
	},
	["race.troll.victory.w09.009"] = {
		"The blood's still singing. It takes a moment to learn there's nobody left to fight.",
		"Calm down, calm down. It's over. The wild part of me always takes longer to hear it.",
	},
	["race.troll.victory.w09.010"] = {
		"crouches by the fallen for a moment and murmurs a word too low to catch, then rises.",
		"draws a small sign on the ground with one finger, then rubs it out with a heel.",
	},
	["race.troll.victory.w09.011"] = {
		"The Darkspear keep their promises to the Horde. This was one of them.",
		"Thrall can rest easy. Well. A bit easier.",
		"Another debt to Thrall's Horde paid in full.",
	},
	["race.troll.victory.w09.012"] = {
		"The Gurubashi empire fought for blood and for Hakkar. I fight so I can go home and eat. I like my reasons better.",
		"My ancestors would have taken a trophy. I take a breath and walk on. Times change, even for trolls.",
	},
	["race.troll.victory.w09.013"] = {
		"Should've moved faster, mon.",
		"You fought well. Not well enough, but well.",
		"Nice try. Really. I mean it.",
	},
	["race.troll.victory.w09.014"] = {
		"Learned something there. Mostly about where not to stand.",
		"Each fight sharpens the next. A troll who stops learning ends up a trophy on somebody's wall.",
		"That one taught me something. I'll do it the honor of remembering.",
	},
	["race.troll.victory.w09.015"] = {
		"A scratch. Look closely: gone already.",
		"You left a mark. Give it a minute and you won't have left even that.",
	},
]==])

NS:RegisterContextTexts("race:troll", "enUS", "base_spells", [==[
	["race.troll.attack.001"] = {
		"From the islands, with love!",
		"Here, a little gift from the Darkspear!",
		"Catch, mon!",
	},
	["race.troll.buff.001"] = {
		"Take a little of the loa's luck. Give it back when you're done.",
		"Here, mon. A charm with no string. Wear it well.",
	},
	["race.troll.heal.001"] = {
		"Keep still. Trolls heal fast; you'll have to borrow some of it.",
		"There. Not as good as troll blood, but it'll close.",
	},
	["race.troll.heal.w06.001"] = {
		"Hold still, mon. The loa don't like a fidgeting patient.",
		"Stay down a breath. You'll be up and grinnin' soon enough.",
	},
	["race.troll.heal.w06.002"] = {
		"Wrap it tight and forget about it. Troll flesh knows what to do from there.",
		"A bit of cloth to keep the dirt out. The regeneration does the real work.",
	},
	["race.troll.buff.w07.001"] = {
		"The loa like a troll who's ready. No sense disappointing them, mon.",
		"Set, sharp and smilin'. The loa won't find me wanting today, mon.",
	},
	["race.troll.heal.w07.001"] = {
		"The witch doctors of Sen'jin say a wound is a guest: feed it nothing and it leaves early.",
		"Old Darkspear wisdom, mon: pay a hurt no mind and it gets bored and goes.",
	},
	["race.troll.attack.w09.001"] = {
		"From Sen'jin, tusks and all!",
		"Take that, and take it home with you!",
		"Long reach, short temper!",
	},
	["race.troll.attack.w09.002"] = {
		"throws everything behind the attack, tusks bared, with a sharp hiss.",
		"lets out a short cackle as it hits home.",
		"grins wide as it lands, tusks first.",
	},
	["race.troll.attack.w09.003"] = {
		"Strike where it's soft. The jungle taught us that before anyone taught us anything.",
		"Quick and sure. A hunter's patience, then everything at once.",
		"Wait for it... now. Like stalking in the long grass.",
	},
	["race.troll.attack.w09.004"] = {
		"Try that one on for size!",
		"How about another, mon? I've got plenty.",
	},
	["race.troll.buff.w09.001"] = {
		"A tingle along the long bones, then quiet. Ready.",
		"Prepared. A hunter in the jungle readies before the hunt, never during.",
		"Set. Now whatever comes will find me awake and grinning.",
	},
	["race.troll.buff.w09.002"] = {
		"There. Now I'm a troll with a plan. Rare thing, mon.",
		"Everything in place, and I'm very pleased with myself.",
		"Good. Now I'm ready for trouble, and trouble had better be ready for me.",
	},
	["race.troll.buff.w09.003"] = {
		"shakes out {g:his|her} long arms one at a time, loose and ready for the road.",
		"taps one tusk twice with a fingertip, a small private habit before setting off.",
	},
	["race.troll.buff.w09.004"] = {
		"Here, {target}. A little something to see you through what's coming.",
		"Take this with you. The road is kinder to those who carry a little extra.",
		"There. Go well, and come back with all your limbs where they belong.",
	},
	["race.troll.buff.w09.005"] = {
		"Done. The Darkspear share what they have, and this is what I have.",
		"That'll hold a while. A small gift, and a troll gives gifts gladly.",
		"Shared. In Sen'jin nobody eats alone, and nobody sets off unready either.",
	},
	["race.troll.heal.w09.001"] = {
		"Closing up. Troll flesh never needed much encouragement, only a moment.",
		"There. Skin pulls together, knits, forgets. I wish my pride healed as fast.",
		"Mending. Trolls heal the way the jungle grows back over a path: fast, and without asking.",
	},
	["race.troll.heal.w09.002"] = {
		"Better. I'd have healed anyway, but I'm in a hurry today.",
		"Good as new. Well, good as yesterday, and yesterday was fine.",
	},
	["race.troll.heal.w09.003"] = {
		"Careless. A raptor that bleeds like that gets eaten by the next raptor. Learn, troll.",
		"That one was my own fault. The jungle doesn't forgive twice, the hunters say.",
	},
	["race.troll.heal.w09.004"] = {
		"Up and ready. Whoever did that, I'm coming back for them.",
		"Patched. Whatever comes next, it meets a whole troll.",
		"Back on my feet. Long legs, short memory for pain.",
	},
	["race.troll.heal.w09.005"] = {
		"runs a long thumb over the closing wound and gives a grunt of approval.",
		"flexes {g:his|her} long fingers, watching the torn skin draw itself back together.",
		"rolls one shoulder, then the other, testing the mended flesh with mild interest.",
	},
	["race.troll.heal.w09.006"] = {
		"Better. I thank the spirits for a body this stubborn, though they'd say I give it too much practice.",
		"The witch doctors say troll blood remembers the jungle. Right now it remembers how to close a wound.",
	},
	["race.troll.heal.w09.007"] = {
		"Cloth on a troll is mostly decoration. Still, it keeps the flies off while the skin gets busy.",
		"Long arms take a long bandage, and I always run short around the elbow.",
	},
	["race.troll.heal.w09.008"] = {
		"Tastes like swamp water and old coins. Works, though.",
		"Down in one gulp. A witch doctor's brew tastes worse and does less.",
	},
	["race.troll.heal.w09.009"] = {
		"Trolls hardly scar. Sometimes I wish we did; a few marks might remind me to be careful.",
		"By tomorrow the wound will be gone, and the lesson with it. That's the trouble with healing fast.",
		"Shut already. Troll flesh has a short memory; I try to keep a longer one for it.",
	},
	["race.troll.heal.w09.010"] = {
		"Enough fuss. It's closed. Let's go.",
		"That'll hold. Trolls don't sit around nursing scratches.",
	},
	["race.troll.heal.w09.011"] = {
		"Easy, {target}. The spirits are listening; let them work.",
		"Hold still a moment. This mends faster if you stop wriggling.",
		"Breathe. Whatever spirit is listening, it's on your side right now.",
	},
	["race.troll.heal.w09.012"] = {
		"There. You don't heal like a troll, so I'll do the healing for both of us.",
		"All better. Try ducking next time; ducking is cheaper than me.",
		"Patched up, {target}. Off you go, and keep your head lower.",
	},
	["race.troll.heal.w09.013"] = {
		"murmurs low over the wounded, long fingers spread wide, swaying a little as the healing takes hold.",
		"hums a rolling Darkspear tune under {g:his|her} breath while the wound draws closed.",
		"clicks {g:his|her} tongue against a tusk, intent, as the color comes back to the hurt one's face.",
	},
	["race.troll.heal.w09.014"] = {
		"Trolls heal on their own; most folk don't. Lending them a little of what my people have feels only fair.",
		"Someone else's wound, closing under my hands. It feels better than closing my own.",
	},
	["race.troll.heal.w09.015"] = {
		"The loa, the Light, the spirits: I don't ask which one answered. I just thank them all.",
		"Whatever spirit listens, it listened. I'll leave something by the fire for it later.",
	},
	["race.troll.heal.w09.016"] = {
		"Up, {target}. Nobody falls while a Darkspear healer is watching.",
		"You fight, I mend. That's the deal.",
	},
	["race.troll.heal.w09.017"] = {
		"Stop bleeding on my feet. There. Better.",
		"You'll live. Try not to make me regret it.",
		"Quit squirming. I'm good, but I'm not that good.",
	},
	["race.troll.heal.w09.018"] = {
		"So fragile, the ones who don't grow back. I keep them stitched together as best I can.",
		"Every heal I give is a small argument with death. This one I won.",
	},
	["race.troll.heal.w09.019"] = {
		"leans over the hurt one and blows softly across the wound, a gesture that looks older than any spell.",
		"spreads both hands and speaks a few rolling words in the trolls' own tongue, steady and unhurried.",
	},
	["race.troll.heal.w09.020"] = {
		"Stay with me, {target}. Eyes up here; the wound can manage without you watching it.",
		"There we go. Put back together. Mostly.",
	},
	["race.troll.rezother.w09.001"] = {
		"Come back. The loa can wait for you a little longer.",
		"Up you get. The spirits weren't ready for you, and neither was I.",
		"Not your time. I asked nicely, and the spirits agreed.",
	},
	["race.troll.rezother.w09.002"] = {
		"The witch doctors say the dead walk a long beach before they go. I just called someone back from it.",
		"A spirit turned around on its road and came back. It always feels like a small wonder, and like a debt.",
		"Back from the spirits. Breathe slow. The world is loud after the quiet.",
	},
	["race.troll.travel.w09.001"] = {
		"A turn of the stone and the road folds up behind me. The witch doctors would say the spirits carry me. I say thanks to whoever it is.",
		"The stone hums in my palm. Shortcut magic. The loa are probably laughing, watching a troll skip a week of walking.",
		"Close the fist, think of the hearth, and the world smears like wet paint. My people crossed a sea on crowded boats; I cross a continent in a breath.",
	},
]==])

NS:RegisterContextTexts("race:troll", "enUS", "base_life", [==[
	["death.troll.01"] = {
		"Hey... the loa owe me one...",
		"Nobody touch my stuff... be right back, mon...",
	},
	["race.troll.levelup.w09.001"] = {
		"Stronger. Like a reef growing: you never see it happen, and then it's there.",
		"A little more troll than yesterday. The witch doctors say we keep growing as long as we keep learning.",
	},
	["race.troll.levelup.w09.002"] = {
		"Ha! Feel that? The loa just beat the drums a little harder.",
		"More strength, more speed, and the tusks are looking good too.",
		"Look out, world. This troll just grew taller on the inside.",
	},
]==])

NS:RegisterContextTexts("race:troll", "enUS", "base_exploration", [==[
	["zone.jungle.02"] = {
		"You hear the drums, mon? The jungle remembers us.",
		"Wet earth and fruit gone soft. That's the smell of home.",
	},
	["muse.troll.01"] = {
		"The loa be fickle, mon. Like the sea. Like the heart. Like me.",
		"A feather, a bead, a drop of rum for the spirits. That's how you travel easy.",
	},
	["race.troll.muse.001"] = {
		"The Echo Isles sit just across the water from Sen'jin, close enough to see. That is the worst of it: close enough to see.",
		"I can name every cove of the islands we lost. Saying the names keeps them ours a little, until we take them back.",
		"Our isles are still out there in the sea, full of the wrong voices now. Vol'jin says patience. I am trying, mon.",
	},
	["race.troll.muse.002"] = {
		"Trolls grow back what they lose, mon. Mostly. Don't go testing it on my ears.",
		"Cut a troll and it closes up. Insult a troll, and that one stays open a long, long time.",
	},
	["race.troll.muse.003"] = {
		"The loa have no love for prayers said in a hurry. Better a small offering made slowly than a big one tossed over the shoulder.",
		"Old trolls keep a little bowl for the loa beside every fire. When I make camp, I find myself looking for something to put in it.",
		"A loa remembers who fed it and who forgot. I try to stay on the right side of that memory.",
	},
	["race.troll.muse.004"] = {
		"The witch doctors taught me early: every charm has a price, and the price is never written on it.",
		"Voodoo is no game for children. It is a bargain, and the other side of the bargain is always listening.",
		"Every charm my people make is half a promise. The loa keep their half; we had better keep ours.",
	},
	["race.troll.muse.005"] = {
		"Our people once raised cities of stone in the jungle that made every other race look small. Remember that, when they look at us sideways.",
		"The troll empires are older than the kingdoms of men. Sometimes we forget it. The others forget it always.",
		"Before the humans had a single wall, trolls had temples. I'm not bragging, mon. Just keeping the count straight.",
	},
	["race.troll.muse.006"] = {
		"Sen'jin saw the way out of the dark for us, and did not live to walk it. We gave the village his name. It is not enough, but it is something.",
		"Our old leader died on the way to the new land. Every fire in Sen'jin Village burns a little in his name.",
	},
	["race.troll.muse.007"] = {
		"Too cold, too dry, too many walls. Anywhere outside the jungle has something wrong with it, mon.",
		"You know what this world needs? More hammocks. Fewer people telling me to get up.",
		"I tried sleeping in a bed once. Too flat. Give me a hammock and a bit of breeze.",
	},
	["race.troll.muse.008"] = {
		"rolls a small carved bone between {g:his|her} fingers, an old habit from the islands, then tucks it away again.",
		"touches the beads at {g:his|her} neck one by one, lips moving, as though counting debts owed in another world.",
		"squats low on {g:his|her} heels in the troll way and studies the ground, tusks lifted, listening to something.",
	},
	["race.troll.muse.009"] = {
		"Thrall pulled us out of the sea when we had nothing. Vol'jin keeps that debt, and so do I.",
		"The Darkspear owe the Horde a life. We pay it gladly, and we stay Darkspear while we do.",
	},
	["race.troll.muse.010"] = {
		"Some mornings I wake listening for parrots and surf. Then I remember where I am, and listen to whatever there is instead.",
		"The jungle had a thousand noises, all at once. Quiet places make me itch. Too much room for thinking.",
	},
	["race.troll.muse.011"] = {
		"We trolls stand up straight when we feel like it. Most days we don't feel like it, mon.",
		"Hunched? I'm saving my height for special occasions.",
	},
	["race.troll.muse.012"] = {
		"Zalazane sits on our isles and plays king with the minds of our own people. One day I want to stand on that sand and watch him answer for it.",
		"A witch doctor of our own tribe made puppets of our kin. That cut goes deeper than any spear.",
	},
	["race.troll.subzone_enter.001"] = {
		"{subzone}. Hm. Not as good as the islands, mon, but nothing is.",
		"{subzone}. Let's see what the spirits of this place make of me.",
		"{subzone}. I'll leave a bead somewhere, so the place knows a Darkspear passed through.",
	},
	["race.troll.landmark.w02.01"] = {
		"{landmark}. I leave a little something by the entrance for the spirits of the place. Costs nothing; saves trouble.",
		"{landmark}. Every place with a name has a spirit that answers to it. I greet it quietly; a polite word never hurt anyone.",
	},
	["race.troll.subzone_enter.w02.01"] = {
		"{subzone}. Ears open. Every place has its spirits, and they all want to know who's walking in.",
		"{subzone}. I hum a little going in. Spirits like a song better than a stranger sneaking.",
	},
	["race.troll.landmark.w09.001"] = {
		"{landmark}. I look for where the people of this place keep their fire and their trouble. Usually it's the same spot.",
		"{landmark}. Every named place has someone who runs it and someone who resents that. A troll finds both before unpacking.",
		"{landmark}. The name is on every tongue around here. I'll learn what it means by the smell of the place, as trolls do.",
	},
	["race.troll.landmark.w09.002"] = {
		"lifts {g:his|her} chin at {landmark}, nostrils flaring, reading the place by scent before by sight.",
		"stops short of {landmark} and leans on nothing at all, in that hunched troll ease, studying it from under heavy brows.",
		"comes up to {landmark} with a slow, rolling stride, tusks tilted, taking the measure of the place without a word.",
	},
	["race.troll.muse.w09.001"] = {
		"In Sen'jin the surf never stops talking. Anywhere else, I catch myself filling the quiet with it from memory.",
		"Sen'jin Village sits right on the water, and the waves keep up their chatter against the huts all day. Inland, the world sounds unfinished.",
		"A Darkspear grows up with the sea in one ear. Far from the coast, that ear keeps listening for it anyway.",
	},
	["race.troll.muse.w09.002"] = {
		"The elders say the Darkspear were pushed out of Stranglethorn by the Gurubashi long ago. Every troll ruin I pass there, I wonder which side built it.",
		"Stranglethorn was ours before it was anyone's, the elders tell it, until other tribes drove us to the sea. Quarrels grow long roots in the jungle.",
		"Our tribe left the jungle with nothing but spears and a grudge, so the elders say. The spears we still carry. The grudge we keep somewhere safe.",
	},
	["race.troll.muse.w09.003"] = {
		"Mind the tusks when you lean in, friend. They don't know they're rude.",
		"Tusks are mostly for show. Mostly. Keep a little distance and we'll never find out.",
		"I brush past a curtain and it comes away with a hole in it. Tusks have no manners at all.",
	},
	["race.troll.muse.w09.004"] = {
		"Troll flesh is impatient. It closes a cut before I've finished being annoyed at it.",
		"Other people nurse a scratch for days. On a troll it is a thin pale line before the day is out, and then nothing at all.",
		"Healers of other races look at troll skin with plain envy. It mends itself while they are still threading the needle.",
	},
	["race.troll.muse.w09.005"] = {
		"The loa are not kind and not cruel. They are proud and they are hungry, and they remember who showed them respect.",
		"No troll I know asks the loa for love. You ask for a hearing, and you count yourself lucky to get one.",
		"The spirits my people honor are no gentle shepherds. They are more like great beasts in the deep jungle: treat them right and they let you pass, or even walk beside you.",
	},
	["race.troll.muse.w09.006"] = {
		"rubs a thumb along the curve of one tusk, frowning at a nick in the ivory.",
		"flexes {g:his|her} long fingers one after another, cracking each knuckle with lazy care.",
		"rolls {g:his|her} shoulders, then lets them settle back into the easy troll slouch.",
	},
	["race.troll.muse.w09.007"] = {
		"Fish on a fire, a pinch of salt, a little smoke. Every troll knows that is the best meal in the world, whatever the city cooks pretend.",
		"Give me a fish fresh out of the water and a stick to roast it on. Cities have kitchens and sauces; I have never seen the point of either.",
		"Durotar feeds you scorpid and hard bread. Down on the coast at Sen'jin they feed you fish, and a troll can taste which land is fond of us.",
	},
	["race.troll.muse.w09.008"] = {
		"The orcs did not have to take us in. They had their own troubles and a new land to win. They made room anyway, and a Darkspear does not forget room made.",
		"Thrall's people are grim, loud and stubborn. They also keep their word. A troll can forgive a great deal for that.",
		"An orc laughs about once a season; a troll laughs about once a breath. Somewhere between the two, the Horde gets its business done.",
	},
	["race.troll.muse.w09.009"] = {
		"Orgrimmar gave the trolls a corner of its own, the Valley of Spirits. Smoke, drums, and witch doctors haggling over bones: the most homelike place in the whole city.",
		"When the orcs' city gets too loud and too square for me, I go down to the Valley of Spirits. The smell of our own smoke fixes most things.",
		"In the Valley of Spirits the trolls of Orgrimmar keep their fires and their charms. Walking in there is like stepping back into my own tongue.",
	},
	["race.troll.muse.w09.010"] = {
		"Easy, mon. Nobody ever died of slowing down a little.",
		"Da world be in a hurry. I don't have to be.",
		"Breathe, mon. Whatever it is, it'll still be there after.",
	},
	["race.troll.muse.w09.011"] = {
		"In Zul'Gurub the Gurubashi bleed for Hakkar the Soulflayer. Some troll gods should have stayed buried, and every Darkspear knows it.",
		"The name Hakkar sours the air when it is spoken. My people do not say it near the fire, and I do not say it twice.",
		"Hakkar drinks lives and calls it worship. Whatever the Gurubashi think they are buying in Zul'Gurub, the Soulflayer will take more than they offered.",
	},
	["race.troll.muse.w09.012"] = {
		"The Amani up in the Hinterlands hate the elves with a hate older than any human kingdom. I understand a grudge. I would not want to live inside one.",
		"Amani trolls carve their anger into every post and every mask. A Darkspear can admire the work and still keep well clear of the carver.",
		"The Amani have spent ages at war with the elves and have little else left. Watching them, I learn what a tribe turns into when it only remembers its wounds.",
	},
	["race.troll.muse.w09.013"] = {
		"The Sandfury hold Zul'Farrak out in the dunes of Tanaris. Trolls who chose to love sand: I have never understood them, and I do not plan to try.",
		"Out in Tanaris the Sandfury keep a city of baked stone and old bones. Same tusks as mine. Very different ideas about guests.",
	},
	["race.troll.muse.w09.014"] = {
		"The witch doctors of Sen'jin say mojo pools where it is needed, like water in a hollow. Grab at it and it runs out between your fingers.",
		"Mojo is not a thing you own, the witch doctors say. It is a thing you borrow, and the lender keeps a careful count.",
		"According to the witch doctors, mojo is like the tide: it comes to whoever waits on the shore, and drowns whoever wades out to fetch it.",
	},
	["race.troll.muse.w09.015"] = {
		"A shadow hunter walks with one foot among the spirits and one in the mud with the rest of us. I would not want to carry that balance. I am glad someone does.",
		"The shadow hunters of our tribe see the spirit side of things as plainly as I see a road. It must make supper conversation very strange.",
		"Some trolls are called to stand between the living and the spirits, and they become shadow hunters. The tribe respects them, and gives them plenty of room at the fire.",
	},
	["race.troll.muse.w09.016"] = {
		"Vol'jin speaks little and means all of it. When the Darkspear argue, his silence ends it sooner than any shout.",
		"Our chief carries the tribe the way someone carries water across slick rocks: carefully, steadily, never spilling a drop he can help.",
		"Vol'jin stands at Thrall's side and never forgets whose people he speaks for. That is a hard trick. He makes it look easy.",
	},
	["race.troll.muse.w09.017"] = {
		"Raptors are like cousins. They bite, they steal your food, and you'd still fight anyone who touched one.",
		"Never trust a raptor that's being quiet. It's thinking, and you won't like what it thinks.",
		"A good raptor is worth three horses and all their manners. Horses don't know how to grin.",
	},
	["race.troll.muse.w09.018"] = {
		"Somewhere on the Echo Isles, trolls who once shared our fires now walk wherever a madman points them. I keep a little anger set aside for that, the way others keep coin.",
		"The scouts say the hexed ones on the Echo Isles still wear the faces of our cousins. I would rather meet a hundred raptors than one of them.",
	},
	["race.troll.muse.w09.019"] = {
		"Durotar is all red dust and thorns. Good for orcs, I suppose. A troll wants green, and wet, and things that grow while you watch.",
		"The orcs love their red country. I love it too, the way you love a friend with a hard handshake. My skin still asks where the water went.",
		"Out here the ground cracks like stale bread. In the jungle the ground sweats and steams and grows something new every hour. I know which one my bones prefer.",
	},
	["race.troll.muse.w09.020"] = {
		"The Forsaken walk with the Horde now. I nod to them, I trade with them, and I never once turn my back. The witch doctors know too much about the dead to trust them easily.",
		"Dead things that talk and bargain: my people have stories about those, and none of the stories end well. Still, the Dark Lady's folk keep their side of the pact. So far.",
		"A troll knows the dead belong with the spirits. The Forsaken disagree, and they don't seem to want advice about it. I keep my charms close and my opinions closer.",
	},
	["race.troll.muse.w09.021"] = {
		"The tauren are slow to speak and slow to anger. Around them I lower my voice without meaning to, the way you do near a sleeping beast twice your size.",
		"Tauren carry a calm about them like a cloak. Standing beside one, I feel like a monkey next to a mountain, and somehow it is a pleasant feeling.",
		"I like the tauren. They laugh at my jokes late, but when they get there they laugh properly, from the belly.",
	},
	["race.troll.muse.w09.022"] = {
		"Goblins sell the same thing to both sides and call it business. A troll can respect a good trick, but I always count my fingers after a handshake.",
		"The goblins of Booty Bay would sell the sea back to the fish if the fish had coin. I laugh, I pay, and I check the change twice.",
	},
	["race.troll.muse.w09.023"] = {
		"hums a low tune under {g:his|her} breath, the kind sung on the coast while mending nets.",
		"taps a slow rhythm against {g:his|her} thigh with two fingers, as if keeping time with a drum nobody else can hear.",
		"lets out a short, bright laugh at nothing in particular, then goes quiet again, still smiling.",
	},
	["race.troll.muse.w09.024"] = {
		"My people laugh at hard things. Outsiders think it means we don't feel them. It means we have felt them so long that laughing became the cheaper choice.",
		"Trolls laugh in bad times, and the other races decide we are mad or heartless. Neither. Laughter is how my people carry a weight that would snap a straighter back.",
		"When a troll laughs at trouble, look closer: the laugh is doing the work of a shield. It is the oldest one my people own.",
	},
	["race.troll.muse.w09.025"] = {
		"The sea gives fish and takes boats. A fair bargain, if you happen to be the sea.",
		"Never argue with the tide. It was here before you and it doesn't listen.",
		"Learn to swim before you learn to boast. The sea checks the first one sooner.",
	},
	["race.troll.muse.w09.026"] = {
		"Some days I feel a loa look at me the way a cat watches a beetle. Not angry. Just curious what I'll do next.",
		"There are days the spirits seem close enough to tap my shoulder. On those days I walk carefully and keep my promises small.",
		"A troll learns to feel when something unseen has taken an interest. The back of the neck learns it first; the head catches up later.",
	},
	["race.troll.muse.w09.027"] = {
		"A voodoo mask is not a disguise, the witch doctors say. It is a face lent to whatever wants to come through. I keep my own face, thank you, and my own guest list.",
		"The witch doctors carve masks so the spirits know who is speaking to them, or so they tell it. A face made for listening rather than for being looked at. I like that.",
		"Put on a witch doctor's mask, the elders warn, and something else may decide to wear it too. I admire the carving from a polite distance.",
	},
	["race.troll.muse.w09.028"] = {
		"Cold country makes a troll feel every bone in those long legs. I wrap up, keep moving, and think about warm water.",
		"The north of the world was made by someone who never met a troll. Wind like teeth, and nothing ripe on the trees.",
		"Troll skin is made for steam and heat. In the cold it simply gives up and turns a color I would rather not discuss.",
	},
	["race.troll.muse.w09.029"] = {
		"The Frostmane trolls made a home in the ice of Dun Morogh. Trolls in the cold on purpose. I still can't decide whether that is courage or a very long mistake.",
		"Somewhere up in Dun Morogh, troll cousins wrap themselves in furs and hunt among the dwarves' mountains. Every time I picture it, my toes curl up.",
	},
	["race.troll.muse.w09.030"] = {
		"The Alliance looks at a troll and sees a savage from the old wars. Let them look. The Darkspear were never part of those wars, and we are not going anywhere.",
		"Humans remember the Amani who burned their villages, and they paint every troll with the same brush. I won't waste breath correcting them. My deeds can argue for me.",
		"To an Alliance soldier, every tusk is a threat out of the history books. I can't fix that. I can only make sure I am a different chapter.",
	},
	["race.troll.muse.w09.031"] = {
		"Trolls carry a heat low down, like coals banked in the belly. In a fight it climbs and the world goes fast and bright. Afterward I am always a little surprised at myself.",
		"When the berserk heat rises in a troll, the arms forget they were ever tired. The elders say: enjoy it, but never ask it for advice.",
		"My people burn hot when it counts. The trick is to let the fire out on purpose, and to remember where you put the lid.",
	},
	["race.troll.muse.w09.032"] = {
		"Darkspear children learn to stalk before they learn to count, the elders like to say: still as a root, quick as a snake. That patience never quite leaves a troll.",
		"My people prize stillness. A troll who can wait in the brush without twitching will eat; the one who fidgets will be eaten. The jungle teaches it, and it sticks.",
		"Wait like a root, strike like a snake. Every troll hears it young, and every troll finds out, sooner or later, that it holds for far more than hunting.",
	},
	["race.troll.muse.w09.033"] = {
		"Long legs, long arms, long patience. Two out of three on a good day.",
		"Built for reaching high branches. Also for knocking things off high shelves. Mostly that one.",
		"Trolls aren't clumsy. The world is just built too small for our elbows.",
	},
	["race.troll.muse.w09.034"] = {
		"Jungle again. The air is thick enough to drink and every leaf drips. Something in me unclenches that I didn't know was tight.",
		"Green on green on green, and the smell of rot and flowers at once. This is how the world is meant to smell to a troll.",
		"Vines, heat, birds shouting over each other. The jungle feels like a crowded house where everyone already knows my name.",
	},
	["race.troll.muse.w09.035"] = {
		"Salt on the wind. My shoulders drop an inch and my step goes loose. Whatever this coast is called, it speaks my language.",
		"The waves come in and pull back, come in and pull back. A troll could sit and listen to that until the fire burned down.",
		"Wet sand underfoot, gulls bickering overhead. Any shore is a little bit Darkspear, if you squint.",
	},
	["race.troll.muse.w09.036"] = {
		"Sand and more sand. My people came out of the water; this place is the sea's dry skeleton.",
		"Dry as an old bone out here. I ration my water and my temper, and the heat takes a little of both.",
		"A troll in a desert is a fish on a hot stone. I keep moving and I keep complaining, and both of them help.",
	},
	["race.troll.muse.w09.037"] = {
		"Swamp water, warm and stinking and full of things that bite. Not home, but it remembers home a little.",
		"Mud to the knee, insects singing, a smell like the bottom of a fish barrel. Close enough to the jungle that I almost feel welcome.",
	},
	["race.troll.muse.w09.038"] = {
		"Night, and the bats are out. The elders say bats carry whispers between the loa. I listen anyway, in case some of it is meant for me.",
		"Under the stars the world goes quiet enough to hear the spirits clearing their throats. A troll stays up for that.",
		"Dark, warm, and full of small sounds. My people belong to the night hours as much as the day; I feel awake in a way the daylight never quite manages.",
	},
	["race.troll.muse.w09.039"] = {
		"Rain at last. Let the others run for a roof. A troll stands in it and lets it wash off the dust.",
		"Warm rain or cold, it smells of the islands to me. I tip my head back and drink a little, like a child.",
		"The rain drums on the leaves and the ground drinks. My skin drinks with it. This is a troll's weather.",
	},
	["race.troll.muse.w09.040"] = {
		"Cities are full of straight lines and straight faces. I walk a little looser just to keep things balanced.",
		"All these walls, all these people in a hurry. A troll in a city is a parrot in a smithy: loud, colorful, and slightly in the way.",
	},
	["race.troll.muse.w09.041"] = {
		"Spirits be watching, mon. Best behave, or at least be entertaining.",
		"The loa love a good show. Let's give them one.",
		"If the spirits laugh at me today, at least somebody's having fun.",
	},
	["race.troll.muse.w09.042"] = {
		"This land is sick to the roots. The witch doctors would burn every bone here and smoke the ground for a year before letting anyone sleep on it.",
		"Everything here is dead and walking, or dead and waiting to. My charms feel heavy around my neck, as if they know exactly where we are.",
	},
	["race.troll.muse.w09.043"] = {
		"Fallen stones. Whoever built this, my people once built bigger, and watched it come down the same way. Ruins are where every race finally stands equal.",
		"Broken walls always make me think of the troll empires: huge, proud, and now mostly vines and lizards on the steps.",
	},
	["race.troll.muse.w09.044"] = {
		"Orc jerky, tauren flatbread, goblin anything: I eat it all, and every one of them could use some pepper and a fish.",
		"The orcs cook meat until it gives up. The tauren cook grain until it agrees with them. A troll tosses a fish on the fire and is eating while they are still arguing.",
		"Every race in the Horde has its own idea of supper. Mine involves fewer pots, more smoke, and a lot less waiting.",
	},
	["race.troll.muse.w09.045"] = {
		"The elders of Sen'jin say our old chief saw the orcs coming in a vision, long before their ships reached us. He trusted it with his life, and lost the life. The tribe kept the trust.",
		"They tell it in Sen'jin Village that the old chief dreamed of a great warrior who would lead us out. Thrall came. The chief did not live to follow him, so we followed for him.",
		"A vision, a shipwreck, a sacrifice: the elders of Sen'jin tell our freedom in those three words, and they always slow down on the last one.",
	},
	["race.troll.muse.w09.046"] = {
		"The Darkspear crossed to Kalimdor with the orcs, crowded onto ships never built for so many. Every troll in Durotar has an ancestor who stood at a rail and looked back.",
		"My tribe came to this land by sea, on orc ships, with only what we could carry. Maybe that is why trolls pack light and laugh loud.",
	},
	["race.troll.muse.w09.047"] = {
		"A bead, a tooth on a string, a knot of feathers. Not because I am sure such things work. Because I am not sure they don't.",
		"Outsiders call troll charms superstition. I call them good manners toward forces nobody fully understands.",
		"Charms cost nothing to carry and a great deal to be without, my people say. A troll wears a few and does not explain them.",
	},
	["race.troll.muse.w09.048"] = {
		"glances off toward where the sea ought to be, as if checking it is still there.",
		"sniffs the air for salt, finds none, and shrugs it off with a lopsided grin.",
		"stretches both long arms overhead until the joints pop, tusks tipped up toward the sky.",
	},
	["race.troll.muse.w09.049"] = {
		"The night elves look at a troll the way a cat looks at a wet dog. The feeling is mutual, but at least I admit it.",
		"Any elf, from Darnassus or from Quel'Thalas, wears the same expression around trolls, as if we had tracked mud across their history.",
	},
	["race.troll.muse.w09.050"] = {
		"Everybody's in a hurry. The spirits aren't, the sea isn't, and neither am I.",
		"You can rush a troll. Once.",
		"Push me and I'll go slower. That's not stubbornness, that's balance.",
	},
	["race.troll.muse.w09.051"] = {
		"The Darkspear have been pushed off one land after another. Durotar is dry and hard, but no one is pushing us off it. That is worth more than green.",
		"For once my people stand on ground nobody can take from us by shouting. Red dust and all, it is ours to keep, beside the orcs who share it.",
		"A tribe that ran from the jungle and ran from the sea can finally stand still somewhere. I don't take that lightly, even when I complain about the heat.",
	},
	["race.troll.muse.w09.052"] = {
		"Bats like the dark, the damp and a good piece of fruit. Trolls and bats understand each other better than most people suspect.",
		"A bat hanging upside down in a cave is the most relaxed creature in the world. I respect that deeply.",
	},
	["race.troll.muse.w09.053"] = {
		"A hex can sit in a bead or a feather for years, waiting for the wrong hand. I don't pick up charms I find lying on the road. Ever.",
		"Strange bundle of feathers on the path? Walk around it. A troll who picks up somebody else's mojo takes whatever comes with it.",
		"Mojo found by chance is like food found in a witch doctor's hut: probably meant for someone else, and probably not meant kindly.",
	},
	["race.troll.muse.w09.054"] = {
		"Up in the Hinterlands the Revantusk hold their village by the sea against the Amani and the Vilebranch. Trolls standing with the Horde, far from Durotar: it warms me to know they are there.",
		"Not every troll tribe is an enemy. The Revantusk keep a village on the Hinterlands coast and share their fire with the Horde. Good people. Loud, like us.",
	},
	["race.troll.muse.w09.055"] = {
		"Darkspear. A good name for a tribe: something sharp, something hard to see coming, something you hold on to.",
		"Some tribes are named for skulls or blood. Ours is named for a weapon held steady in a strong hand. I like that we picked the useful one.",
	},
	["race.troll.muse.w09.056"] = {
		"Durotar dust gets everywhere: in the ears, in the food, between the teeth and the tusks. I'll be finding red grit on me long after I've left it.",
		"The orcs say red dust is good for the spirit. I say it's bad for the teeth. Possibly we are both right.",
	},
	["race.troll.muse.w09.057"] = {
		"Trolls and orcs learn their first hard lessons side by side in the Valley of Trials. The scorpids there don't care about tusks or green skin, which makes allies of people quickly.",
		"The Valley of Trials is where young Darkspear and young orcs first learn that the Horde fights shoulder to shoulder. The quilboar and the scorpids teach it, very patiently.",
	},
	["race.troll.muse.w09.058"] = {
		"High rock and thin wind. My legs are long enough for the climbing, but the rest of me was made at sea level.",
		"Mountains are the jungle's opposite: no green, no wet, no noise. Only stone and sky and a troll muttering under the breath.",
	},
	["race.troll.muse.w09.059"] = {
		"These trees are taller and quieter than jungle trees, like elders at a council. I keep my voice down out of respect.",
		"A forest without vines feels unfinished to me. Where is the heat? Where are the birds that never shut up?",
	},
	["race.troll.muse.w09.060"] = {
		"The Darkspear stand with the Horde. Loudly, and with excellent timing.",
		"Darkspear first, Horde always. Both are true, every single day.",
		"Thrall has our spears and Vol'jin has our hearts. That's a fair split.",
	},
	["race.troll.muse.w09.061"] = {
		"Alone for long enough, I start talking to the spirits out loud. They never answer and they never interrupt. Better than some company.",
		"Out on my own, I chat with whatever spirit might be listening. If none is, at least the conversation stays honest.",
	},
	["race.troll.muse.w09.062"] = {
		"crouches, presses one long hand flat against the ground for a moment, then straightens as if something has been settled.",
		"pauses to flick a pinch of whatever is in reach over one shoulder, a quick troll courtesy to anything watching.",
		"touches two fingers to a tusk, then to the earth, in a small gesture older than any road here.",
	},
	["race.troll.muse.w09.063"] = {
		"The other races write things down. My people say them aloud, again and again, until they live in the voice. Both ways lose something. Ours loses less on a long road.",
		"Trolls keep their knowledge in songs and sayings and the heads of the elders. No library to burn. Only people to keep alive.",
	},
	["race.troll.muse.w09.064"] = {
		"Fruit tastes better picked by hand from high up, where nobody else can reach. That is one of the quiet joys of a troll's arms.",
		"A tree heavy with fruit and long arms to reach it with: some days the world is very simple and very kind.",
	},
	["race.troll.muse.w09.065"] = {
		"When a troll dies, my people say, the spirits come to argue over who gets to keep the company. I hope mine is worth a good argument.",
		"Death is a long walk to a loud fire, the elders tell it, full of everyone who went first. I'm in no hurry, but I don't fear the walk.",
	},
	["race.troll.muse.w09.066"] = {
		"Humans stare at trolls like we are about to eat them. We are not. Mostly they are too salty.",
		"Every Alliance traveler I pass checks my tusks, then my hands, then my tusks again. I smile. It never helps.",
	},
	["race.troll.muse.w09.067"] = {
		"Once the troll empires ruled half the world, before the elves and the humans had even learned to stack stones. Now the empires are rubble and we are here, still laughing. I know which I'd rather be.",
		"Empires fall; tribes go on. The Gurubashi and the Amani built higher than anyone, and look what's left. The Darkspear built nothing to fall, and we are still out here in the open, laughing.",
	},
	["race.troll.muse.w09.068"] = {
		"A troll's word is a knot: easy to tie, hard to undo. My people don't promise often, but when we do, we promise long.",
		"Trolls are loose about most things: posture, hours, manners. Not about a promise. That we tie tight and carry a long way.",
		"Laugh with a troll all you like, but take the troll's word seriously. Among my people a broken promise outlives the one who broke it.",
	},
	["race.troll.muse.w09.069"] = {
		"The hair? It does that on its own. I just negotiate with it.",
		"Nobody styles troll hair. You make an agreement with it and hope it keeps its side.",
		"Yes, it stands up like that. No, I don't know how. It was like this when I found it.",
	},
	["race.troll.muse.w09.070"] = {
		"When the drums start up at Sen'jin, nobody needs to be told twice. Trolls drift toward the sound like moths to a lamp, and by the third beat everyone is talking at once.",
		"A Darkspear gathering begins with drums and ends with too much laughter. In between, things actually get decided, which surprises the orcs every time.",
	},
	["race.troll.muse.w09.071"] = {
		"draws a small mark in the dust with one finger, studies it a moment, then scuffs it out with a heel.",
		"picks up a pebble, turns it over twice as if reading something on the underside, and sets it down exactly where it was.",
	},
	["race.troll.subzone_enter.w09.001"] = {
		"{subzone}. I sniff the air before anything else. A troll trusts a nose ahead of a map.",
		"{subzone}. Smoke, dung, water, or blood: the air tells me who lives here before anyone comes out to say so.",
		"{subzone}. First the smell, then the sounds, then the faces. That order has kept trolls alive for a long time.",
	},
	["race.troll.subzone_enter.w09.002"] = {
		"slows at the edge of {subzone}, head tilted, tusks lifted to test the air.",
		"pads into {subzone} on long, quiet feet, shoulders loose and eyes everywhere at once.",
		"pauses as {subzone} opens up ahead, rocking back on {g:his|her} heels to take the whole of it in.",
	},
	["race.troll.subzone_enter.w09.003"] = {
		"{subzone}. Let's see who lives here, and whether they share their fish.",
		"{subzone}, eh? Looks like a place with stories. And hopefully a cook.",
		"{subzone}. Nobody's thrown anything at me yet. Promising start, mon.",
	},
	["race.troll.subzone_enter.w09.004"] = {
		"{subzone}. Somewhere in here there is a fruit tree, and I intend to find it.",
		"{subzone}. My long ears swing forward on their own. They like to catch the gossip early.",
		"{subzone}. I look up before I look ahead. Trolls always check the branches; half the trouble in the world lives up there.",
	},
	["race.troll.subzone_enter.w09.005"] = {
		"{subzone}. I look for bones on posts first. Trolls of other tribes like to decorate their borders.",
		"{subzone}. Feathers tied to a branch, a scratched mark on a stone: I read the signs before I trust the quiet.",
		"{subzone}. If another tribe claims this ground, it will have said so somewhere, in bone or paint. I keep my eyes open for the message.",
	},
	["race.troll.subzone_enter.w09.006"] = {
		"{subzone}. The canopy closes over me like a roof I already know.",
		"{subzone}. Wet leaves slap my shoulders in welcome. The jungle never learned to whisper.",
		"{subzone}. Heat, green and the hum of a thousand small lives. My step goes easy without asking me.",
	},
	["race.troll.subzone_enter.w09.007"] = {
		"{subzone}. Salt and wet wood. The sea is close enough to hear, and my shoulders know it first.",
		"{subzone}. Waves somewhere just out of sight. A troll can find water with eyes shut.",
		"{subzone}. The wind tastes of the sea here. I would walk a long way for that taste.",
	},
	["race.troll.subzone_enter.w09.008"] = {
		"{subzone}. Dust again. I lick my lips and promise them water later.",
		"{subzone}. Dry enough to crack a troll's skin like old leather. I keep to the shade and keep my opinions to myself.",
		"{subzone}. Not a drop of water in sight. My tusks feel thirsty, and I didn't know tusks could.",
	},
	["race.troll.subzone_enter.w09.009"] = {
		"{subzone}. Greetings to whatever lives here, seen or unseen. I'm only passing.",
		"{subzone}. Easy, spirits. One troll, friendly, just walking through.",
		"{subzone}. Mind if a Darkspear passes? I'll keep it quick and quiet.",
	},
	["race.troll.subzone_enter.w09.010"] = {
		"ducks under a low branch on the way into {subzone}, long arms brushing it aside like a curtain.",
		"rolls into {subzone} with that loose, swinging troll gait, as if the ground were a deck at sea.",
		"takes the first steps into {subzone} slowly, one long hand trailing along whatever is nearest.",
	},
	["race.troll.subzone_enter.w39.city.001"] = {
		"{subzone}. I say it slow, the way you say a stranger's name by his own fire.",
		"First I ask who's buried here, then I ask where the food is. {subzone} gets no special treatment.",
	},
]==])

NS:RegisterContextTexts("race:troll", "enUS", "base_social", [==[
	["greet.troll.01"] = {
		"Hey mon! Good day for you? Good for me, long as nobody throws a spear.",
		"Hey! The loa are smiling today. You can feel it in the air.",
	},
	["pray.loa.01"] = {
		"Loa of the jungle, take this offering and leave me my luck.",
		"Loa, here be fruit and feathers. The rest, you know already.",
	},
	["race.troll.farewell.w09.001"] = {
		"Walk safe, and may the spirits keep the snakes out of your boots.",
		"Go well. If you're ever in Sen'jin, the fish is on me.",
		"Until next time. Keep your head down and your luck up.",
	},
	["race.troll.farewell.w09.002"] = {
		"The loa watch your road. I'll watch mine; it's longer.",
		"Off I go, mon. Try not to get eaten before we meet again.",
		"Stay sharp out there. The world bites.",
	},
	["race.troll.greet.w09.001"] = {
		"Hey there! The day is good and the spirits are loud. You hear them too?",
		"Ho, traveler! Come, sit, tell a troll something new.",
		"Hello. Mind the tusks; they mean hello too.",
	},
	["race.troll.greet.w09.002"] = {
		"There you are! Good. Now the day has someone to share the fish with.",
		"Ah, a friendly face. The loa did well today.",
		"Come close, come close. A Darkspear greeting needs both arms.",
	},
	["race.troll.jest.w09.001"] = {
		"Why do trolls have long arms? To grab the last fish before anyone else reaches the pot.",
		"A troll walks into an inn. Ducks. Hits the beam anyway. That's the whole story.",
	},
	["race.troll.jest.w09.002"] = {
		"Orcs ask why trolls laugh so much. Simple: we've seen orcs dance.",
		"Troll regeneration is a gift. It means you can make the same mistake twice in one fight.",
	},
	["race.troll.pray.w09.001"] = {
		"Loa, I don't ask for much: a clear road, a full belly, and enemies slower than me.",
		"Spirits of the tribe, watch over the Darkspear wherever we've scattered, and bring us home to the sea.",
	},
	["race.troll.thanks.w09.001"] = {
		"Thank you. I'll tell the spirits your name; they keep better accounts than I do.",
		"My thanks. A good deed is like a good catch: the whole tribe hears about it.",
		"Thanks. You did a troll a kindness, and trolls pay those back with interest.",
	},
	["race.troll.thanks.w09.002"] = {
		"Thanks, mon. The flesh would have closed up anyway, but help makes it quicker.",
		"Much obliged. Now I owe you, and trolls hate owing. Better hurry up and need something.",
	},
	["race.troll.toast.w09.001"] = {
		"To full nets, sharp spears, and the spirits who keep both coming!",
		"Raise it high: to the Darkspear, and to everyone who ever shared a fire with us!",
	},
]==])

NS:RegisterContextTexts("race:troll", "enUS", "base_memory", [==[
	["mem.ret.troll.w09.001"] = {
		"{zone} once more. My feet remember the paths before my head does. Trolls track by habit, even their own old trails.",
		"I know {zone}. The smells are the same, the paths are the same. A troll forgets faces long before places.",
		"{zone}. I have walked here before, and I think the place knows it. The spirits of a land remember who passed through with respect.",
	},
]==])

NS:RegisterContextTexts("race:troll", "enUS", "base_relations", [==[
	["race.troll.relation_player.001"] = {
		"{other}. That one I'd let watch my things while I sleep.",
		"Ah, {other}. The old ones have a word for people like that: the ones you share the fire with.",
		"{other}. The loa sent me a good one there.",
	},
	["race.troll.thanks.001"] = {
		"Thanks, mon. You have a troll's gratitude; it lasts longer than most.",
		"I won't forget that. Trolls remember who helped and who laughed.",
	},
	["race.troll.relation_player.w02.01"] = {
		"{other}! There's a friend, mon. The day just got lighter.",
		"Ah, {other}. Good people are rare as fresh water on a long sea crossing.",
	},
	["race.troll.relation_npc.w09.001"] = {
		"{other}, a face I know. On the coast you greet the same fishers every tide; a known face means safe water.",
		"Ah, {other}. Known faces are like known reefs: you stop scraping your knees on them.",
		"{other}. The spirits like it when a troll keeps track of the people met along the road.",
	},
	["race.troll.relation_player.w09.001"] = {
		"{other} I would take out past the reef in a little boat, and never once check who was holding the oars.",
		"With {other} nearby I can rest with both eyes shut. For a troll on the road, that is no small gift.",
	},
	["race.troll.relation_player.w09.002"] = {
		"{other}! Now the road has someone to laugh with. Trolls laugh alone too, but it sounds sillier.",
		"There is {other}. Friendship is saving the best piece of fish for someone, even when you're hungry.",
		"Ha, {other}! Good. The spirits keep their promises after all.",
	},
	["race.troll.relation_player.w09.003"] = {
		"I owe {other}. The witch doctors tie a knot in a cord for every debt of the heart. The one for {other} is still tied.",
		"{other} was there when it mattered. A Darkspear remembers that the way the tribe remembers Thrall's ships: a debt that doesn't fade.",
	},
	["race.troll.relation_player.w09.004"] = {
		"There's {other}, and my tusks are already grinning. Can't help it. They have their own opinions.",
		"Look who it is: {other}. I start humming before I notice. That's the mojo of good company.",
	},
	["race.troll.relation_player.w09.005"] = {
		"{other}. A raptor in the tall grass looks friendly too, until it's close enough. I keep my distance.",
		"I know {other}. I'll be polite, and I'll keep one long arm free while I'm at it.",
	},
	["race.troll.relation_player.w09.006"] = {
		"{other}. The witch doctors say a grudge is a curse you cast on yourself. I'm keeping this one anyway.",
		"There goes {other}. Troll flesh closes over any wound. Some of the other kind, it seems, stay open.",
	},
	["race.troll.relation_player.w09.007"] = {
		"{other}. In Sen'jin, they say, the young ones race up the tallest palm and the loser climbs down carrying the coconuts. I'd race {other} up any tree.",
		"Ah, {other}. Two raptors, one trail. Neither of us gives way, and both of us enjoy it.",
	},
	["race.troll.relation_player.w09.008"] = {
		"{other} and I have fought in the same line. Blood spilled on one ground binds tighter than any trade, the elders say.",
		"We've held one fight together, {other} and I. My wounds closed fast, as troll wounds do. The memory hasn't.",
	},
	["race.troll.relation_player.w09.009"] = {
		"{other} and I have dueled once. Trolls fight for fun more than most people, and that one was fun.",
		"We've measured each other, {other} and I. A troll remembers a good sparring partner longer than a good meal. Almost.",
	},
	["race.troll.relation_player.w09.010"] = {
		"{other} and I have traded before. Trolls bargain like they dance: loud, long, and happy to go another round.",
		"We've done business once, {other} and I. A troll remembers who counts out loud and who counts quietly.",
	},
	["race.troll.relation_player.w09.011"] = {
		"{other}, after so long. The tide has gone out and come back a great many times since we last crossed paths.",
		"A long while without {other}. On the coast they say everyone you know comes back like driftwood: battered, but whole.",
	},
	["race.troll.relation_player.w09.012"] = {
		"{other}. My mouth goes dry. Trolls heal from almost anything, the elders say; it is the almost I'm thinking about.",
		"Seeing {other}, these long legs want to take me somewhere else, very fast. I let them think about it.",
	},
	["race.troll.relation_player.w09.013"] = {
		"{other}. I know that name the way I know the first beat of a drum. The rest comes back on its own.",
		"Ah, {other}. A face I've filed somewhere between the good fish and the bad days. Let's see which pile.",
	},
]==])

NS:RegisterContextTexts("race:troll", "enUS", "base_context", [==[
	["race.troll.npc_meet.001"] = {
		"Got anything from the islands? Dried fish, coconut, anything? No? Then show me the rest.",
		"What's good today, mon? And don't say everything; I can see your face.",
	},
	["race.troll.npc_meet.002"] = {
		"{other} has something to teach. The elders say a troll who stops learning starts to shrink.",
		"Every teacher I meet adds a bead to the string. {other} may be worth two.",
	},
	["race.troll.other_action.001"] = {
		"A group? Sure, mon. I bring the luck, you bring the snacks.",
		"Count me in. A Darkspear never says no to good company.",
	},
	["race.troll.npc_meet.w02.01"] = {
		"Hey, keeper. Something hot, something strong, and a bed that don't wobble. That's all, mon.",
		"Inn food. Not as good as fish on a fire by the water, but I don't complain. Much.",
		"Warm room, smiling keeper. Trolls know a good hut when they find one, mon.",
	},
	["race.troll.other_action.w02.01"] = {
		"A duel? Ha! Come on, then. I'll go easy on you. Maybe.",
		"You want to dance with a troll? Okay. Don't blame the spirits when you lose.",
	},
	["race.troll.npc_meet.w09.001"] = {
		"Every inn smells of smoke and old ale. I keep sniffing for salt and fish, the way Sen'jin smells. It never quite gets there.",
		"A keeper, a hearth, a bench too low for these legs. Good enough. A troll folds up small when the food is worth it.",
		"Inns are all walls and roof beams. A hut in Sen'jin lets the sea wind through, and nobody there calls that a draft.",
	},
	["race.troll.npc_meet.w09.002"] = {
		"Fish, if you have it. If not, whatever swam closest to the kitchen.",
		"Something with a bite to it, keeper. A troll tongue gets bored with bread alone.",
		"Feed me well, keeper. Troll flesh mends itself fast, but only if somebody fills the pot first.",
	},
	["race.troll.npc_meet.w09.003"] = {
		"Not one smile out of this keeper. A challenge, then. Trolls are patient about laughter; it always turns up in the end.",
		"Few words and a heavy hand on the counter. Some witch doctors talk like that too, and they are the ones worth hearing.",
	},
	["race.troll.npc_meet.w09.004"] = {
		"One of Thrall's people behind the counter. Orcs and Darkspear have shared fires since they crossed the sea together; this keeper pours like an old ally.",
		"Orcish hands on the ale tap. The elders of Sen'jin say the Darkspear owe the orcs a debt and a friendship, and that the two are not the same thing. I tip for both.",
	},
	["race.troll.npc_meet.w09.005"] = {
		"A troll behind the counter. We trade a look and a small tilt of the tusks; nobody here will need to explain why I want fish.",
		"One of my own people pouring. The bench will still be too low, but at least the cook will know what real pepper is.",
	},
	["race.troll.npc_meet.w09.006"] = {
		"Merchants count the coins twice when a troll pays. Long fingers make people nervous. I let them count.",
		"Prices climb a little when the customer has tusks. I smile wide, and they climb back down a little when the tusks smile.",
	},
	["race.troll.npc_meet.w09.007"] = {
		"I need what keeps a body moving: bandages, food, thread. Shiny things I find for free, along the road.",
		"Anything for a long walk and a short temper? No? Then just for the walk.",
		"Show me the useful stuff, mon. Pretty stuff, the jungle has plenty.",
	},
	["race.troll.npc_meet.w09.008"] = {
		"{other} has the eyes of a raptor watching a slow goat. Pity for {other}: this goat has tusks.",
		"That merchant's smile is all teeth and no warmth. I know the look. I wear it myself when the fish are running.",
	},
	["race.troll.npc_meet.w09.009"] = {
		"Buying from the Forsaken this time. Our witch doctors talk with the dead now and then, but they rarely haggle with them.",
		"Cold hands on the coins, a smell of herbs and grave dirt. Trolls know the spirits; this is something else. I buy quickly.",
	},
	["race.troll.npc_meet.w09.010"] = {
		"Long arms, long reach, quick learner. A troll takes a lesson the way it takes a wound: it closes fast and leaves something behind.",
		"{other} shows, I copy. The witch doctors teach the young the same way: watch the hands, not the mouth.",
	},
	["race.troll.npc_meet.w09.011"] = {
		"Teach me something new. If I get it wrong, don't worry: trolls heal quick and try again.",
		"Go on, show me. These limbs learn slow at first, and then all at once.",
	},
	["race.troll.npc_meet.w09.012"] = {
		"This teacher barks like a Darkspear headhunter on a bad day. Good. The barking ones never waste a lesson.",
		"No praise, only corrections. The elders of the tribe teach the same way: it stings, and it sticks.",
	},
	["race.troll.npc_meet.w09.013"] = {
		"Darkspear riders have flown on bats for as long as the tribe can remember. Any beast with wings is a cousin. Mostly.",
		"{other} points me to a saddle. Trolls were built for climbing trees, not clouds, but these long legs fold well enough.",
	},
	["race.troll.npc_meet.w09.014"] = {
		"Pick me a beast with a lot of patience. These legs need folding, and it takes a while.",
		"Something steady, please. A troll can climb anything, but falling is a different skill entirely.",
	},
	["race.troll.npc_meet.w09.015"] = {
		"Coin kept for a fee. Along the coast my people keep their wealth in good nets and sharp spears. A locked box feels lazy, but it never needs mending.",
		"Gold asleep in someone else's vault. The witch doctors would want a little hex on the lock, just in case.",
	},
	["race.troll.npc_meet.w09.016"] = {
		"Somebody needs help and looks up at a troll. Good choice. Long arms reach a lot of trouble.",
		"A trouble, offered across a table. The Darkspear remember who helped them when the tribe was hunted; I can help this one.",
	},
	["race.troll.npc_meet.w09.017"] = {
		"Tell me what's wrong. If it bites, I bite back. If it's cursed, I know people.",
		"Go on. Trolls are good at two things: listening, and making trouble go away. Sometimes loudly.",
	},
	["race.troll.npc_meet.w09.018"] = {
		"A guard of the Horde, watching the road. When the tribe had nowhere left to go, the Horde gave it a shore and a banner. I nod as I pass.",
		"Horde colors on a guard's shoulders. The elders of Sen'jin say an alliance freely given is the only kind worth keeping. This one we keep.",
	},
	["race.troll.npc_meet.w09.019"] = {
		"Good watch. The Darkspear sleep easier with a spear like yours on the road.",
		"Strong arm, sharp eye. The Horde is lucky in its guards, mon.",
	},
	["race.troll.npc_meet.w09.020"] = {
		"An Alliance guard, hand on steel, eyes on my tusks. In human stories the troll has been the monster for a long time. Slow steps.",
		"That guard sees a troll and thinks of Zul'Gurub, or of the Amani. Not my tribe. Explaining it here would only get me killed.",
	},
	["race.troll.npc_meet.w09.021"] = {
		"folds {g:his|her} long arms well away from any weapon and lopes past the Alliance guard, easy and unhurried.",
		"keeps {g:his|her} tusks lowered and both hands in plain sight, every inch of the long body careful not to look like a threat.",
	},
	["race.troll.npc_meet.w09.022"] = {
		"{other} speaks in circles, like a witch doctor reading smoke. I know how to listen to that: wait for the word that comes back.",
		"Riddles. In Sen'jin the old voodoo folk answer a question with a question and a shake of the rattle. I can be patient with this one.",
	},
	["race.troll.npc_meet.w09.023"] = {
		"answers the cheerful greeting with a wide, tusky grin and a laugh that bubbles up from somewhere deep.",
		"laughs along, a loose, rolling troll laugh, and sways a little on {g:his|her} long legs as if a drum had started up nearby.",
	},
	["race.troll.npc_meet.w09.024"] = {
		"Sadness on that face. The Darkspear know what it is to lose a home. I keep my voice soft with {other}.",
		"Some grief in this one. My people mourn loud and then laugh loud after. For {other}, the second part hasn't come yet.",
	},
	["race.troll.npc_meet.w09.025"] = {
		"Thrall. The Warchief who found the Darkspear cornered on a small island and would not sail on without them. Every troll of the tribe owes him that.",
		"The Warchief of the Horde. Vol'jin follows him, and so does every Darkspear spear. I stand a little straighter, tusks up.",
	},
	["race.troll.other_action.w09.001"] = {
		"A party? Good. Trolls hunt better in packs, like raptors, only with better jokes.",
		"Yes, yes, I'm coming. Long legs, quick healing, bad singing. You get all three.",
		"I'm in. The loa like a full camp better than an empty one.",
	},
	["race.troll.other_action.w09.002"] = {
		"And to you! A friendly gesture is good mojo, and I never waste good mojo.",
		"Ha! Right back at you. Trolls answer every greeting; the spirits are listening.",
	},
	["race.troll.other_action.w09.003"] = {
		"A trade, then. Fair for fair; the witch doctors say a cheat's luck rots like old fish.",
		"Let's see what you have. I count slow, you count slow, and nobody gets hexed.",
	},
	["race.troll.other_action.w09.004"] = {
		"A friendly fight? Good. The loser cooks the fish, and the winner pretends not to limp.",
		"You and me, eh? Go easy. Or don't; I heal fast either way.",
	},
	["race.troll.other_action.w09.005"] = {
		"You again? Good. The spirits are watching this time, so lose properly.",
		"A rematch, eh? Come on, then. My tusks have been itching for it.",
	},
	["race.troll.other_action.w09.006"] = {
		"Another job on my back. Fine. A troll's back is long; there's room.",
		"Words given, words kept. Thrall kept his to the Darkspear. I can keep mine to whoever asked.",
		"Tell me where and what. A troll's word goes as far as a troll's legs, and those go a long way.",
	},
]==])

NS:RegisterContextTexts("race:troll", "enUS", "base_world", [==[
	["race.troll.journey.001"] = {
		"Back on the ground. My stomach is still somewhere over the last hill.",
		"Earth. Good. Trolls belong on the earth, or in trees, or in water. Not up in the clouds.",
		"Landed. I was not scared. My hands were just holding on for reasons of their own.",
	},
	["race.troll.quest_complete.001"] = {
		"Done, mon. Easy work, if you don't count the hard parts.",
		"There you go. Pay me in coin, or in something good to eat. Either one.",
		"All finished. Now, is there a hammock anywhere around here?",
	},
	["race.troll.quest_complete.002"] = {
		"A job done is a small offering too. The loa notice who keeps their word.",
		"Finished. I leave a pinch of something for the spirits, out of habit, and walk on.",
		"That debt is paid. A troll with no debts sleeps easy, and the loa leave you be.",
	},
	["race.troll.quest_complete.003"] = {
		"flicks one long ear and grins, tusks and all, as if this had been the plan from the start.",
		"stretches long arms over {g:his|her} head until something cracks, and looks pleased with the day.",
		"gives a lazy two-finger salute and an even lazier grin.",
	},
	["race.troll.quest_progress.001"] = {
		"Halfway, maybe. The loa like a story that has a middle.",
		"Some of it done. The rest can wait for me; it isn't going anywhere.",
	},
	["race.troll.journey.w02.01"] = {
		"Up, up, mon! Look at all that, so small. Not so scary from here, eh?",
		"Off we go! The wind be strong up here, so hold on tight, mon.",
	},
	["race.troll.journey.w09.001"] = {
		"Up into the wind. I hold on with my long fingers and tell my stomach this is perfectly natural for a troll. My stomach is not convinced.",
		"Off the ground we go. Trolls climb trees, not sky, and my knees would like that noted.",
		"The beast beats its wings and the world drops away. I grin, mostly so my face has something to do besides panic.",
	},
	["race.troll.journey.w09.002"] = {
		"folds {g:his|her} long legs tight against the beast's flanks as it climbs, tusks bared to the rushing air.",
		"hunches low in the saddle as the wings take hold, long arms locked around the beast's neck.",
		"settles into the climb with a troll's easy balance, hair whipping back and eyes narrowed against the wind.",
	},
	["race.troll.journey.w09.003"] = {
		"Fly smooth, friend. I tip well, in fish.",
		"Easy on the turns, beast. I've got a lot of leg to keep track of.",
		"Up we go! Try not to drop me, I'm the only troll I've got.",
	},
	["race.troll.journey.w09.004"] = {
		"From up here every patch of blue might be the sea. My eyes go to it first every time, like a needle to the north.",
		"Below, the land shrinks to a map. I search the edges of it for water, the way my people always search the horizon for home.",
		"The ground falls away and I find myself hunting for a glint of surf. Wherever a troll flies, some part of the troll is looking for the coast.",
	},
	["race.troll.journey.w09.005"] = {
		"Solid ground. My knees argue about it for a moment, then remember how walking works.",
		"Down again. I unfold one long leg at a time and check that both still belong to me.",
		"Feet on the earth, wind out of my ears. A troll is a creature of the ground and the trees, and I am happy to be one again.",
	},
	["race.troll.journey.w09.006"] = {
		"slides down from the saddle in one long, loose motion and shakes the wind out of {g:his|her} hair.",
		"drops to the ground, stretches until {g:his|her} back cracks, and gives the beast a grateful pat on the neck.",
		"steps off, wobbles once on long legs, then catches the balance with a short laugh.",
	},
	["race.troll.journey.w09.007"] = {
		"Down again! Somebody give me something that doesn't move.",
		"Good flight. Never again. Until next time.",
		"Ground! I missed you, ground. Don't ever change.",
	},
	["race.troll.journey.w09.008"] = {
		"A long flight. The whole way I watched coastlines slide past and named the ones I knew. Now my legs need reminding they are mine.",
		"So many miles of land and water under the wings. A troll's people crossed one sea in fear; I crossed half a continent sitting down.",
	},
	["race.troll.quest_complete.w09.001"] = {
		"All done. If the reward smells of fish, so much the better.",
		"Here it is. First the troll works, then the troll eats. That's the order of things.",
		"Finished. Count it if you like; I'll be over there, looking for something to put on a fire.",
	},
	["race.troll.quest_complete.w09.002"] = {
		"Word kept. The witch doctors of Sen'jin say a broken promise follows you around like a stray dog. Nothing following me.",
		"Finished as promised. The witch doctors say a kept word is the cheapest charm there is, and the strongest.",
		"A promise is a little mojo you put on yourself, the witch doctors say. This one's lifted now.",
	},
	["race.troll.quest_complete.w09.003"] = {
		"hands the last of it over with a flourish of long fingers, tusks bared in a pleased grin.",
		"drums a quick rhythm on one thigh, the kind of beat Darkspear children tap out on overturned boats.",
		"rolls {g:his|her} long neck from side to side and lets out a short, contented laugh.",
	},
	["race.troll.quest_complete.w09.004"] = {
		"The elders of Sen'jin say our old chief gave his life so the tribe could walk free. Small jobs like this are how the rest of us pay it back.",
		"Sen'jin died so the Darkspear could have a tomorrow, the elders say. I try to fill mine with something worth it. Today, this.",
	},
	["race.troll.quest_complete.w09.005"] = {
		"There. Next time, ask for something hard. My arms are too long for little jobs.",
		"Done. You had a worried look. Never worry when a troll says yes.",
		"Finished, mon. Took me less time than the walk over.",
	},
	["race.troll.quest_complete.w09.006"] = {
		"Job done. Now a fire, a fish on a stick, and nobody asking me for anything until it's crisp.",
		"Finished. My belly has been doing its own sums all day, and it says supper is overdue.",
		"Done, and hungry enough to eat a whole basket of crabs. Shells too, maybe.",
	},
	["race.troll.quest_complete.w09.007"] = {
		"A spirit somewhere is nodding at me. Or laughing at me. With the loa it's often both.",
		"I mutter a thank-you to whatever spirit was watching. Better to thank one that wasn't there than ignore one that was.",
	},
	["race.troll.quest_complete.w09.008"] = {
		"Glad to help. The Darkspear remember who was kind to them, and I'll remember you.",
		"There, it's handled. May your nets come up heavy and your fire never go out.",
		"Done. Go well, and if the trouble comes back, send for a troll.",
	},
	["race.troll.quest_complete.w09.009"] = {
		"touches two fingers to a tusk and then to the ground, unhurried, like someone settling a small debt.",
		"murmurs a few words in the trolls' own tongue over the finished work, half a thanks and half a joke.",
	},
	["race.troll.quest_complete.w09.010"] = {
		"One more thing put right. Like mending a net: no single knot matters, and all of them do.",
		"Small work, honest work. A canoe is only many little pegs, and it still crosses the sea.",
		"Done. The sea is made of drops, the beach of grains. I'm content to be one grain that did its part.",
	},
	["race.troll.quest_complete.w09.011"] = {
		"Surprised? Everybody's surprised when the troll comes back with what they asked for.",
		"Yes, it's all there. I only stopped twice for a nap.",
	},
	["race.troll.quest_complete.w09.012"] = {
		"Another job finished. The Echo Isles are still in the hands of that mad witch doctor, the elders say. Every task feels like one more plank in the boat that takes them back.",
		"Done. One day the Darkspear will sail home to the Echo Isles. Until then I keep my hands busy and my word good.",
	},
	["race.troll.quest_complete.w09.013"] = {
		"That's Darkspear work. Clean, quick, and finished with a grin.",
		"Tell whoever asks: a troll of the Darkspear did this, and barely broke a sweat.",
		"Done, and done well. The Darkspear don't do things by halves.",
	},
	["race.troll.quest_complete.w09.014"] = {
		"The orcs grunt when a job's done. The tauren nod. I prefer to laugh. Same meaning, more noise.",
		"An orc would just say 'done' and walk off. A troll says 'done' and waits for the story to be told properly.",
		"The Forsaken would sneer at a job like this, the orcs would grunt. Me, I'll grin about it all the way to the next one.",
	},
	["race.troll.quest_complete.w09.015"] = {
		"Long legs, long reach, long patience. That's what it took, and that's what trolls are made of.",
		"The job wanted patience. People think trolls are wild, but a hunter in the jungle can wait longer than anyone.",
	},
	["race.troll.quest_complete.w09.016"] = {
		"unfolds to full height, which takes a moment, and gives an idle nod over a job well done.",
		"hums a scrap of a fishing chant, the sort sung while hauling nets on the Durotar coast.",
	},
	["race.troll.quest_complete.w09.017"] = {
		"Done as you asked. No more, no less.",
		"It's taken care of. Anything else, say it now; I don't stay in one spot for long.",
		"Finished. Paid in full, nothing owed on either side.",
	},
	["race.troll.quest_complete.w09.018"] = {
		"Good mojo on this one. I can feel it, the way you feel the tide turn without looking.",
		"Some jobs leave bad mojo on your hands. Not this one. This one comes away clean.",
		"The spirits liked that. I can tell by how light my feet feel.",
	},
	["race.troll.quest_complete.w09.019"] = {
		"Finished. The road's calling, and a troll's long legs never learned to say no to it.",
		"Done here. Next stop is wherever the wind and the next job say.",
	},
	["race.troll.quest_complete.w09.020"] = {
		"Picked up a scratch or two doing it. Don't look for them; they're already gone.",
		"Cost me some skin. Troll skin grows back, so I won't put it on the bill.",
	},
	["race.troll.quest_complete.w09.021"] = {
		"Our ancestors built empires and forgot how to keep their word. The Darkspear are fewer, and we keep it.",
		"The Gurubashi had gold and temples. We have a village of huts and a name people can trust. I know which I'd rather carry.",
		"The Gurubashi empire rotted from its own hunger. Small, honest jobs like this keep the Darkspear off that road.",
	},
	["race.troll.quest_complete.w09.022"] = {
		"For the Horde, for the Darkspear, and a little bit for the coin.",
		"Thrall gave my people a home; the least a troll can do is make it a better one. Done.",
		"Someone asked, a troll answered. Thrall's Horde is built on small answers like that.",
	},
	["race.troll.quest_complete.w09.023"] = {
		"A quiet moment. A troll learns to enjoy the space between one job and the next, like the lull between waves.",
		"Done. I let the moment settle. On the coast you learn the sea is loudest just before it goes still.",
	},
	["race.troll.quest_complete.w09.024"] = {
		"That's the last of it. If you have more trouble, I have more patience. Not much more.",
		"All done. Don't thank me too long; thanks go stale, coin doesn't.",
	},
	["race.troll.quest_complete.w09.025"] = {
		"Finished. Even a bat knows when to stop hunting and hang upside down for a while. My turn.",
		"Job's done. Raptors eat, then doze in the warm; there's wisdom in raptors.",
	},
	["race.troll.quest_progress.w09.001"] = {
		"Some of it done. The rest is waiting for me like fish wait for the net. Not that they know it.",
		"Getting there. Slow and steady, like a canoe against the current.",
		"Not done, but not stuck. A troll can work with that.",
	},
	["race.troll.quest_progress.w09.002"] = {
		"That's all of it. Time to go collect, and maybe eat on the way.",
		"Everything's done. Back I go: long legs, short trip.",
		"Done out here. Somebody's waiting, and trolls don't like to keep people waiting long.",
	},
	["race.troll.quest_progress.w09.003"] = {
		"counts off on long fingers what's left to do, and runs out of fingers less often than before.",
		"eyes the work still ahead with the patience of someone fishing on a slow tide.",
	},
	["race.troll.quest_progress.w09.004"] = {
		"All of it done. The spirits like a task carried back whole.",
		"Nothing left but to hand it over. Funny how the walk back always feels shorter.",
	},
	["race.troll.reputation_change.w09.001"] = {
		"They think better of me now. Among trolls, a good name travels faster than a raptor.",
		"A little more trust earned. The Darkspear were exiles once; we know what being welcome is worth.",
		"My name sits a little higher with them. Good mojo, that.",
	},
	["race.troll.rest_enter.w09.001"] = {
		"Time to rest. I find the coolest corner, stretch my legs as far as they go, and let them hang off the end of whatever is there.",
		"A place to stop. Trolls can doze almost anywhere, but we like a breeze and room for the elbows. I'll find both, or complain until I do.",
		"Rest. My long bones settle one by one, like a camp going quiet after the fire.",
	},
	["race.troll.rest_enter.w09.002"] = {
		"folds down onto the nearest seat in sections, the way only a troll can, and lets out a long, contented sigh.",
		"sinks into a loose crouch, then all the way down, long limbs sprawling in every direction at once.",
	},
	["race.troll.rest_enter.w09.003"] = {
		"A roof and a fire. The bed is too short and the room too warm, but a troll has slept in worse. Up trees, mostly.",
		"Indoors, with walls and a door that shuts. I prop it open a crack. A troll sleeps better with the air moving.",
	},
]==])

NS:RegisterContextTexts("race:troll", "enUS", "base_dialogues", [==[
	["race.troll.npcd_flightmaster_bye.w09.001"] = {
		"Fold those knees and hold on. You can unfold them again at the other end, I promise.",
		"Tuck your elbows in. The beast has carried trolls before; it only grumbles about the legs.",
	},
	["race.troll.npcd_flightmaster_open.w09.001"] = {
		"Your people ride raptors without a second thought. This is only a raptor with wings and better manners. Climb up.",
		"Up you go. Mind your tusks on the harness; the last troll I strapped in snagged a buckle with one.",
	},
	["race.troll.npcd_flightmaster_route.w09.001"] = {
		"Long enough to get bored, unless you're a troll; your people always find something down below to laugh at.",
		"Smooth as oil, if you keep your legs from dangling. Every troll lets them dangle anyway.",
	},
	["race.troll.npcd_guard_bye.w09.001"] = {
		"Go on. Whatever hits you out there, I hear your people knit back together before the bruise even shows.",
		"Walk well. And keep that grin; a troll who stops smiling worries me more than a sharpened spear.",
	},
	["race.troll.npcd_guard_danger.w09.001"] = {
		"Trolls trust their own skin to mend. Fine, but poison doesn't care how fast you heal. Carry something for it.",
		"Not every troll you meet on the road is Darkspear. Some tribes would sooner gut you than greet you; look hard at who's in front of you.",
	},
	["race.troll.npcd_guard_directions.w09.001"] = {
		"Can't miss much from up there, can you? Look over the crowd for the tallest sign and walk toward it.",
		"Your people find the shore by the smell of salt. Use your nose the same way: the forge smells of iron, the inn of stew.",
		"With legs that long you'll be there before I've finished explaining. Straight on, then ask again at the first corner.",
	},
	["race.troll.npcd_guard_open.w09.001"] = {
		"Darkspear, eh? Vol'jin's people keep their word, from what I've seen. What can I do for you?",
		"I've seen trolls of other tribes on the wrong end of a spear. You're not one of those; that much is plain. Speak.",
		"You stand like you're about to spring. Easy, nobody wants a quarrel with a troll. What do you need?",
	},
	["race.troll.npcd_innkeeper_bye.w09.001"] = {
		"Off you go. Trolls heal quick, they tell me, but don't go testing it on my account.",
		"Safe road. And bring that laugh of yours back with you; this room is too quiet without a troll in it.",
		"Watch the doorframe on the way out. It already has two troll-shaped dents.",
	},
	["race.troll.npcd_innkeeper_news.w09.001"] = {
		"The caravans out of Tanaris say the Sandfury of Zul'Farrak are raiding the dunes again. Not your tribe, I know, but folk will ask you anyway.",
		"Sailors at my tables keep on about Stranglethorn: old Gurubashi stones, and something stirring at Zul'Gurub. Your elders would know that name better than I.",
		"Word from the coast is that the Echo Isles are still under that mad witch doctor's hex. I'm sorry; I know it was Darkspear ground.",
	},
	["race.troll.npcd_innkeeper_open.w09.001"] = {
		"Mind your head on that beam; I hung it at dwarf height, not troll height. Come in and fold yourself onto a bench.",
		"Duck, duck. Every troll who comes through that door teaches the lintel something new. Sit where your knees fit.",
	},
	["race.troll.npcd_innkeeper_open.w09.002"] = {
		"A troll! There's fish on the fire, if your people still like it charred at the edges. Sit, sit.",
		"Come in. I keep a pot of something fiery for trolls; the rest of my guests weep when they taste it.",
	},
	["race.troll.npcd_innkeeper_rest.w09.001"] = {
		"Take the long bed at the end. I had it built after a troll slept with both feet out the window.",
		"There's a hammock in the back room, if you'd rather. Your people seem to sleep best when something sways.",
	},
	["race.troll.npcd_innkeeper_sit.w09.001"] = {
		"Stretch those legs out toward the fire, as far as they go. I'll warn the others to step over them.",
		"Good, settle in. A room always gets louder once a troll sits down; the laughing spreads.",
	},
	["race.troll.npcd_innkeeper_thanks.w09.001"] = {
		"You're welcome. I'd shake your hand, but I'd need both of mine to do it properly.",
		"No need. A troll's grin is thanks enough, and yours could light the whole room.",
	},
	["race.troll.npcd_merchant_bye.w09.001"] = {
		"Good trading. Tell the folk of Sen'jin I don't cheat; I could use the custom.",
		"Farewell. If that strap gives out on those long arms, bring it back and I'll stitch you a longer one.",
		"Go well. And keep the jokes coming when you haggle; a troll's the only customer who makes me laugh while fleecing me.",
	},
	["race.troll.npcd_merchant_news.w09.001"] = {
		"Fish is cheap along the coast, the boatmen say. Your people could have told me that; you always know what the sea is up to.",
		"Raptor hide is selling well, I hear. If a troll ever wants to trade a few, you know where to find me.",
	},
	["race.troll.npcd_merchant_open.w09.001"] = {
		"Reach for the top shelf yourself, if you like; with arms like yours, you'd save me the ladder.",
		"Go on, have a look. Your people can see over the whole counter, so there's no hiding the bargains from a troll.",
	},
	["race.troll.npcd_merchant_open.w09.002"] = {
		"I've done good trade with Darkspear folk. You laugh at my prices, then pay them anyway. Look around.",
		"A troll at my counter, grinning already. Whatever you're after, I'd guess the haggling starts with a joke.",
	},
	["race.troll.npcd_merchant_thanks.w09.001"] = {
		"Thanks yourself. And tell me that joke again on your way out; I missed the end of it.",
		"You're welcome. Trolls thank me with a laugh more often than with words, so I'll take both.",
	},
	["race.troll.npcd_merchant_wares.w09.001"] = {
		"Long-handled things, sturdy straps, and boots in sizes nobody else asks for. I keep a troll's needs in mind.",
		"Rope, salt, fishhooks, a good knife or two. Whatever a troll takes down to the shore, I've likely got.",
	},
	["race.troll.npcd_trainer_open.w09.001"] = {
		"Your people mend fast, so I won't go easy. Bruises today, and the skill stays after they've faded.",
		"A troll. Long reach, quick hands, and a laugh when things go wrong. Good; that last one matters most.",
	},
]==])
