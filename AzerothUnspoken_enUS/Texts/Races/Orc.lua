-- Base texts in English, ADR 0063: the lines of the orc only (a rule that asks exactly this race and no class). One
-- source per pack, context "race:orc": built at login only for a character of this race, let go otherwise (LANG-2). The
-- rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("race:orc", "enUS", "base_combat", [==[
	["battle.demon.03"] = {
		"Your blood poisoned my fathers. My blood will bury you.",
		"You put the chains on us once. Now you learn what they weigh.",
	},
	["battle.orc.01"] = {
		"The blood of my fathers roars! Lok'tar!",
		"The war drum is pounding in my chest! Lok'tar!",
	},
	["battle.orc.02"] = {
		"We are no one's slaves now. I fight as a free orc.",
		"I wore chains once. Now I carry an axe, and I choose where it falls.",
	},
	["threat.08"] = {
		"Orcs do not threaten. Orcs promise.",
		"I don't raise my voice. I raise my axe.",
	},
	["victory.orc.01"] = {
		"Lok'tar! Victory tastes of iron.",
		"Hah! This one I'll tell the young ones around the fire.",
	},
	["lowhp.08"] = {
		"A wounded orc is an angry orc. Come on, then!",
		"You hurt me. Now I'm actually having fun!",
	},
	["race.orc.battle.001"] = {
		"For the Horde, and for every orc who died in a cage!",
		"The ancestors of my clan want a story. Let's give them one!",
		"Feel the strength of free hands!",
	},
	["race.orc.battle.002"] = {
		"lets out a roar from deep in the chest, the kind the old clans used to open a battle.",
		"bares {g:his|her} tusks and pounds a fist against {g:his|her} chest, once, twice.",
	},
	["race.orc.lowhp.001"] = {
		"My ancestors bled more than this before breakfast. I'm not done.",
		"I did not leave the camps behind to fall in front of you.",
	},
	["race.orc.victory.001"] = {
		"You fought well. I will remember you that way.",
		"A good fight. There is no shame in losing one like that.",
		"Strong enough to make me sweat. That is a kind of honor too.",
	},
	["race.orc.victory.002"] = {
		"The rage is going out of me now, and I let it. My fathers could not put it down. I can.",
		"Calm returns. That is the part the old Horde never learned: how to stop.",
		"Breathe. The fury served, and now it goes back into its cage. I am the one holding the key.",
	},
	["race.orc.victory.003"] = {
		"Hah! That was a warm-up. Is there a real fight anywhere?",
		"Over already? I was only just getting angry.",
	},
	["race.orc.battle.w09.001"] = {
		"For Durotar, and for every orc who walks free!",
		"A gift from Durotar, hot and heavy!",
		"For Razor Hill and the red earth!",
	},
	["race.orc.battle.w09.002"] = {
		"Face me with honor, or don't face me at all.",
		"Stand and fight like you mean it. I'll do you the same honor.",
		"Fight me fair. I'll give you that and nothing else.",
	},
	["race.orc.battle.w09.003"] = {
		"throws back {g:his|her} head and lets loose a bellow that would carry across the Barrens.",
		"sets {g:his|her} tusks forward and stalks in, slow and certain as a wolf closing on prey.",
	},
	["race.orc.battle.w09.004"] = {
		"Calm first. Then strength. The rage can come later, if it's needed, and only if I call it.",
		"Breathe. Choose the first step. Orcs who charge blind belong to the tales of the bad years.",
	},
	["race.orc.battle.w09.005"] = {
		"Hah, a proper fight. My arms were starting to fall asleep.",
		"At last, something that isn't a crate to carry.",
		"Ah, there's my exercise for the day.",
	},
	["race.orc.battle.w09.006"] = {
		"Come on! Orgrimmar loves a fight story; earn your part in mine!",
		"Show me what you've got, and I'll show you what an orc has.",
	},
	["race.orc.battle.w09.007"] = {
		"The elders say the demon's blood once made every fight feel like hunger. This one feels like work. I'll take work.",
		"No demon fire behind my eyes, only my own anger, and I know where to point it. The curse is broken; the choosing is mine.",
	},
	["race.orc.battle.w09.008"] = {
		"Demon! Hellscream settled our debt with your kind in Ashenvale. I'm here for the interest!",
		"Your kind fed us poison and called it strength. Here's real strength, freely made!",
	},
	["race.orc.battle.w09.009"] = {
		"Right. Let's get this done before my food goes cold.",
		"Quick, then. I have places to be and you're in the way.",
		"Let's be quick about it. I've a long road and a short temper.",
	},
	["race.orc.battle.w09.010"] = {
		"grunts, plants {g:his|her} feet wide, and waits with heavy patience.",
		"lowers {g:his|her} head, tusks forward, and the broad frame goes still.",
		"spits to one side, rolls {g:his|her} thick neck, and comes on.",
	},
	["race.orc.battle.w09.011"] = {
		"Ancestors, watch this one. I won't shame you.",
		"Spirits of my people, I'll give you something worth watching.",
	},
	["race.orc.battle.w09.012"] = {
		"Orcs are made for this: the doing, not the thinking. Well, a little thinking.",
		"Some folk dread a fight. My shoulders cheer up the moment one starts.",
	},
	["race.orc.battle.w09.013"] = {
		"Green skin, red earth, and no fear. Come on!",
		"You picked a fight with an orc. Bold. Wrong, but bold.",
		"Tusks out, head down. Here I come!",
	},
	["race.orc.battle.w09.014"] = {
		"The Frostwolves fight for their valley, the Warsong for their name. I fight for whatever's behind me right now.",
		"Every clan has its reason to fight. Mine, today, is simple: whatever stands at my back.",
	},
	["race.orc.battle.w09.015"] = {
		"You look tough. I look tough too. One of us is lying.",
		"Hah! Another one who thinks orcs are all muscle. We are. Lucky you.",
	},
	["race.orc.battle.w09.016"] = {
		"grins around {g:his|her} tusks, an ugly, honest grin, and steps in.",
		"lets out a short, harsh cry, the kind wolves answer from far hills.",
	},
	["race.orc.battle.w09.017"] = {
		"I fight with a clear head and a clean heart. You'll find that's worse for you.",
		"No demon's fury in me. Only mine, and it's enough.",
		"Clear eyes, steady hands. That's what freedom fights like.",
	},
	["race.orc.battle.w09.018"] = {
		"If this is the fight that ends me, let whoever finds me say I faced it.",
		"No orc lives forever. The good ones are remembered for how they met days like this.",
	},
	["race.orc.battle.w09.019"] = {
		"I didn't come looking for trouble. But I won't walk around it either.",
		"You want this? Fine. Orcs never learned how to back down politely.",
	},
	["race.orc.battle.w09.020"] = {
		"Back in the ground! Orcs don't scare at a few bones.",
		"Rot and rattle all you like. I've seen fiercer things in a scorpid's nest.",
	},
	["race.orc.lowhp.w09.001"] = {
		"That's my blood on the ground. Now come and see what an orc does with the rest of it.",
		"You've drawn blood. Good. Orcs fight best with a debt to repay.",
		"Blood for blood, then. I still have plenty to trade.",
	},
	["race.orc.lowhp.w09.002"] = {
		"Breathe through it. Pain is just the body talking, and I've stopped listening.",
		"Hurts. Fine. Hurting means I'm still here to be hurt.",
		"Every breath is a small fight now. I've won plenty of those.",
	},
	["race.orc.lowhp.w09.003"] = {
		"sways, spits red, and plants {g:his|her} feet wider.",
		"staggers, tusks clenched, and refuses the ground its satisfaction.",
		"drops to one knee, then forces {g:himself|herself} up again with a growl.",
	},
	["race.orc.lowhp.w09.004"] = {
		"Is that all? I've had worse from a Razor Hill grog barrel.",
		"You hit like a Durotar sunburn: annoying, and not enough.",
		"Durotar's heat in high summer hurts more than you do.",
	},
	["race.orc.lowhp.w09.005"] = {
		"If the songs have it right, Hellscream went down on his feet. I can at least stay on mine a little longer.",
		"Grom Hellscream paid everything to free us, the warriors of Orgrimmar say. I won't spend that freedom face down in the dirt.",
	},
	["race.orc.lowhp.w09.006"] = {
		"Lok'tar! Not yet, not here, not to you!",
		"Not here. Not by your hand. An orc chooses where to fall, and it isn't here!",
	},
	["race.orc.lowhp.w09.007"] = {
		"Everything's going thin and far away. Stay. Stay in the fight, orc.",
		"Ears ringing, legs heavy. Plant your feet. Orcs are hard to move once they decide not to be.",
	},
	["race.orc.threat.w09.001"] = {
		"Walk away. An orc warns once, and only because honor asks it.",
		"Here's your one warning. Honor makes me give it. Nothing makes me give two.",
		"Turn around. I'll give you that much courtesy, and not one breath more.",
	},
	["race.orc.threat.w09.002"] = {
		"See these tusks? They're not for smiling.",
		"I'm showing you my tusks. Among orcs, that isn't a grin.",
	},
	["race.orc.victory.w09.001"] = {
		"Go to your ancestors, if you have any. Tell them an orc sent you, and fairly.",
		"That was a fair fight, and it's over. Lie easy.",
	},
	["race.orc.victory.w09.002"] = {
		"Over. I check my hands, my feet, my tusks. All there. That's a good day by anyone's count.",
		"A quick count: arms, legs, tusks. Nothing missing. I'll call that winning twice.",
	},
	["race.orc.victory.w09.003"] = {
		"Who's next? Line up, orderly, I'm not picky.",
		"Anyone else waiting? No? Pity.",
		"Who else wants a turn? Don't be shy.",
	},
	["race.orc.victory.w09.004"] = {
		"raises a fist and lets out a short, rough cry, the sound of an orc pleased with the day's work.",
		"wipes {g:his|her} brow with the back of a green wrist and grins around {g:his|her} tusks.",
	},
	["race.orc.victory.w09.005"] = {
		"It fought for its life, as I would. No gloating. Just the quiet after.",
		"Something died so I could keep walking. Orcs don't pretend that's nothing.",
	},
	["race.orc.victory.w09.006"] = {
		"Ha! Strength and honor, both intact!",
		"Victory, and not a drop of shame in it!",
		"Won, and won clean! Lok'tar!",
	},
	["race.orc.victory.w09.007"] = {
		"That's worked up an appetite. Somewhere in this world there's a boar with my name on it.",
		"Fighting makes an orc hungry. Winning makes an orc hungrier.",
		"A fight before eating is the best sauce, my belly says.",
	},
	["race.orc.victory.w09.008"] = {
		"Ancestors, that one was for you.",
		"Spirits, take note. That was done properly.",
	},
	["race.orc.victory.w09.009"] = {
		"Orgrimmar's heralds say the Warchief wants a Horde that fights to protect, not to conquer. I can stand behind this one.",
		"Not for conquest, just for the road ahead. That's the Horde the Warchief asks for, and the one I'll fight in.",
	},
	["race.orc.victory.w09.010"] = {
		"You'll want a bigger friend next time. Two, maybe.",
		"Tell your friends. Actually, don't. I like surprises.",
		"Pick someone smaller next time. There are plenty of them about.",
	},
	["race.orc.victory.w09.011"] = {
		"spits, wipes {g:his|her} mouth, and looks around for the next thing, unhurried.",
		"shakes the sting out of {g:his|her} arms and gives the fallen foe a curt nod of respect.",
	},
	["race.orc.victory.w09.012"] = {
		"Sweat stinging my eyes, arms heavy as stone. An orc's honest wages.",
		"Aching and alive. On the red earth they'd call that a good day.",
		"Bruised, scraped, and winning. Orcs are built for days like this.",
	},
	["race.orc.victory.w09.013"] = {
		"Back to the Nether with you. The orcs are done being your hounds.",
		"One less demon. Hellscream would have laughed, they say in Orgrimmar.",
	},
	["race.orc.victory.w09.014"] = {
		"If anyone saw that, I'd like it known I made it look easy. If not, I'll describe it generously.",
		"If nobody saw that, a shame. I'll tell it bigger later; that's allowed.",
	},
	["race.orc.victory.w09.015"] = {
		"Settled. Where was I going?",
		"Right. That's that. On to the road.",
		"Good. Now, where's the road gone?",
	},
	["race.orc.victory.w09.016"] = {
		"Orgrimmar's elders say the old Horde won battles and lost itself. I won this one and kept hold of who I am. That's the better trade.",
		"A win that leaves me still myself. The elders admit the Horde of their youth couldn't always say that.",
	},
	["race.orc.victory.w09.017"] = {
		"That's how an orc settles things: plainly, and for good.",
		"Plain, and finished. No other way is worth the name.",
	},
]==])

NS:RegisterContextTexts("race:orc", "enUS", "base_spells", [==[
	["race.orc.attack.001"] = {
		"Free hands strike hardest!",
		"For the clans, and for the fallen!",
		"This one is for the camps!",
	},
	["race.orc.buff.001"] = {
		"Here, a bit of orc stubbornness. It's the best gift I have.",
		"There. Fight as if the clans were watching.",
	},
	["race.orc.heal.001"] = {
		"Up. Orcs have walked out of worse than this.",
		"Grit your teeth and let it mend. A scar is only a story with the lid on.",
	},
	["race.orc.heal.w06.001"] = {
		"Tie it off and keep moving. The old warriors say a wound you stop for is a wound that wins.",
		"Bandage, knot, done. Orcs have bled on worse ground than this.",
		"Cloth, teeth to pull the knot tight, and back on my feet. Good enough.",
	},
	["race.orc.attack.w09.001"] = {
		"Red earth and green skin, all behind this one!",
		"Here's some of that orc strength you've heard about!",
		"Hit hard, hit first: that's how orcs do it!",
	},
	["race.orc.attack.w09.002"] = {
		"bares {g:his|her} tusks, and the attack goes out with a grunt from deep in the gut.",
		"narrows {g:his|her} eyes, tusks showing, and puts everything into it.",
		"snarls, low and short, like a Durotar wolf that warns once before it bites.",
	},
	["race.orc.attack.w09.003"] = {
		"Strength without rage. The elders say the Warchief taught us that, and it lands just as hard.",
		"No fury needed. Steady hands strike truer than a burning head.",
	},
	["race.orc.attack.w09.004"] = {
		"Too slow. Orcs don't wait for permission.",
		"You were still thinking about it. I wasn't.",
		"Hesitate in front of an orc once. Just once.",
	},
	["race.orc.buff.w09.001"] = {
		"Ready. Strength isn't something an orc hoards; it's for whoever needs it, and sometimes that's me.",
		"Set. Whatever comes now meets something prepared.",
	},
	["race.orc.buff.w09.002"] = {
		"rolls {g:his|her} shoulders and gives a low grunt, like a wolf settling before the hunt.",
		"squares up, tusks set, the readiness of {g:his|her} people plain in the stance.",
		"plants {g:his|her} feet and lets the readiness settle in, steady as red rock.",
	},
	["race.orc.buff.w09.003"] = {
		"There. Now the road can bring what it likes.",
		"Good. Whatever's waiting out there is in for an unpleasant surprise.",
		"Prepared. Durotar teaches you that much: nothing out there waits for you to be ready.",
	},
	["race.orc.buff.w09.004"] = {
		"Preparation is a kind of honor too. You owe it to whoever's counting on you.",
		"Thrall's orcs don't stumble in unready. That ended with the old Horde.",
	},
	["race.orc.heal.w09.001"] = {
		"Closing up. Orcs heal the way we argue: stubbornly, and with a lot of grumbling.",
		"Better. The body knows its job; it just complains about it, like any orc.",
		"Mending. Grumbling about it, too, but mending.",
	},
	["race.orc.heal.w09.002"] = {
		"Pain? I've heard of it. Not impressed.",
		"That's patched. Pain can wait outside with the rest of the complainers.",
		"Hurt? A little. Worried? Not at all.",
	},
	["race.orc.heal.w09.003"] = {
		"Teeth clenched round the sting, and then it's gone. Orcs don't make a ceremony of mending.",
		"No fuss. A wound is a debt the body pays off; I just stand there while it does.",
	},
	["race.orc.heal.w09.004"] = {
		"flexes a green hand, watches the torn skin pull closed, and grunts as if it were owed.",
		"rolls a shoulder until the stiffness gives, then nods at it, as at a stubborn wolf that finally obeyed.",
	},
	["race.orc.heal.w09.005"] = {
		"Patched up and needed. There's no time to be hurt with work still standing in front of me.",
		"Mend fast. Whatever's left out there won't wait while I lick my wounds.",
		"Good enough. The rest of the healing can happen on the move.",
	},
	["race.orc.heal.w09.006"] = {
		"That one would have made a fine scar. Orcs like scars. Pity.",
		"Almost a scar worth showing off. Almost.",
	},
	["race.orc.heal.w09.007"] = {
		"Careless. I walked straight into that one. The next foe gets more respect and less of my blood.",
		"My own fault, that. Pride swung first and thought second.",
	},
	["race.orc.heal.w09.008"] = {
		"Good. On my feet and twice as stubborn.",
		"There. Upright, and in a worse mood for whoever's next.",
		"Up again. Whatever knocked me down should have finished the job.",
	},
	["race.orc.heal.w09.009"] = {
		"Green hide, hard as a kodo's. The wound's already giving up.",
		"Orcs mend like the land in Durotar: slowly, harshly, and for good.",
	},
	["race.orc.heal.w09.010"] = {
		"Wrap it tight enough to make the eyes water. If it doesn't sting, it isn't tied.",
		"Cloth around it, pulled hard. Green skin under white linen; the linen won't stay white long.",
	},
	["race.orc.heal.w09.011"] = {
		"A green stone for a green orc. At least we match.",
		"Cold in the palm, warm in the gut. Strange little rock. Good little rock.",
	},
	["race.orc.heal.w09.012"] = {
		"Easy, {target}. The spirits of earth and water are listening. Let them work.",
		"Don't move. The elements owe me nothing, but they're generous today.",
		"Be still, {target}. The earth has mended worse than you.",
	},
	["race.orc.heal.w09.013"] = {
		"There, {target}. Try to bleed less; I'm not a well.",
		"All closed up. Next time, duck.",
		"Mended. You owe me a drink and an explanation.",
	},
	["race.orc.heal.w09.014"] = {
		"murmurs low words to the spirits, one green hand held over the wounded.",
		"speaks to the elements in a rough, quiet voice, the way an orc speaks to an old friend.",
	},
	["race.orc.heal.w09.015"] = {
		"The shamans' ways were nearly lost, the elders say, until the Warchief called the spirits again. Every wound I close, I owe him a little.",
		"Breaking is easy. Orcs got very good at it. Mending is the harder craft, and the better.",
	},
	["race.orc.heal.w09.016"] = {
		"Back in it, {target}. The Horde doesn't leave its own in the dirt.",
		"On your feet. Orcs carry their wounded, but I'd rather you walked.",
		"Stand, {target}. There's honor in getting up.",
	},
	["race.orc.heal.w09.017"] = {
		"Spirits, I asked and you answered. I'll thank you properly when this is over.",
		"The elements gave freely. An orc remembers a debt like that.",
	},
	["race.orc.heal.w09.018"] = {
		"A little of my own strength, fed to the demon. Bound and fed, and it serves; the other way round was the old Horde's mistake.",
		"Feed it from my own veins and keep the leash short. The old Horde let the demons hold the leash. Not me.",
	},
	["race.orc.rezother.w09.001"] = {
		"Not yet. The ancestors can keep your seat warm a while longer.",
		"Your road isn't done. The ancestors will have to be patient.",
		"Stay a while longer. There's still work for you on this side.",
	},
	["race.orc.rezother.w09.002"] = {
		"I called, and something answered from very far off. The spirits are kind, the shamans say, when the call is honest.",
		"Pulled back from the edge. Orcs have lost enough to death already; this one it doesn't get.",
	},
	["race.orc.rezother.w09.003"] = {
		"kneels, one fist pressed to the ground, and waits with grim patience for life to take hold.",
		"lowers {g:his|her} head and murmurs something rough and low, a plea to whatever spirits listen.",
	},
	["race.orc.travel.w09.001"] = {
		"A hearthstone: the one bit of magic every orc trusts. It knows only one word, and the word is home.",
		"I squeeze the stone and think of red dust. It is the closest thing an orc has to a prayer that always gets answered.",
		"The stone pulls. Some orcs grumble that walking builds character. Nobody grumbles on the way home.",
	},
	["race.orc.buff.w38.top.001"] = {
		"My elders were goaded into fury before every march. I make ready quietly, by my own choice. That difference was dearly bought.",
		"This much I can see to myself. The rest depends on others, and I've made my peace with that.",
	},
	["race.orc.buff.w38.top.002"] = {
		"Here, {target}. If you go down after this, it won't be for lack of help.",
		"Strength, freely given. You owe me nothing. Just don't waste it.",
	},
]==])

NS:RegisterContextTexts("race:orc", "enUS", "base_life", [==[
	["death.orc.01"] = {
		"Ancestors... make room by the fire...",
		"Ancestors... I do not come empty-handed...",
	},
	["rez.orc.01"] = {
		"The Ancestors sent me back. They say I am not finished.",
		"The Ancestors don't want me yet. Bad news for my enemies.",
	},
	["lvl.12"] = {
		"Stronger! My enemies will learn my name the hard way.",
		"Stronger! Bring me something worth fighting!",
	},
	["race.orc.levelup.w09.001"] = {
		"Stronger than yesterday. Orcs don't count years; we count what our arms can lift.",
		"More in me than there was. The elders measure an orc by the weight carried, and mine just grew.",
	},
]==])

NS:RegisterContextTexts("race:orc", "enUS", "base_exploration", [==[
	["muse.orc.01"] = {
		"Our fathers drank the wrong blood. We must earn our own.",
		"Our chains were broken. It falls to us not to forge new ones.",
	},
	["race.orc.muse.001"] = {
		"In the camps the worst was never the walls. It was the long gray tiredness, and the days nobody bothered to count.",
		"I remember orcs in the camps staring at nothing for hours. When I feel that stillness creeping up on me, I get moving.",
		"The camps taught a whole people to sit and wait. I have done enough sitting for one life.",
	},
	["race.orc.muse.002"] = {
		"Old orcs still talk about the day the spirits answered a shaman again. Some of them weep in the telling.",
		"We forgot the elements once, and spoke to demons instead. The spirits took us back anyway. I try to be worth that.",
		"Earth, fire, water, air, and the ancestors over all. Simple, the old shamans say. We were fools to need it explained twice.",
	},
	["race.orc.muse.003"] = {
		"Humans think orcs only grunt. We also shout, sing, and complain about the food.",
		"Zug zug. Yes, that's a word. No, I won't explain it to you.",
	},
	["race.orc.muse.004"] = {
		"There is a hunger in our blood that was put there, not born there. Some days I feel it stir. I do not feed it.",
		"Our grandfathers' eyes burned red with a gift that was a leash. Mine are clear, and I mean to keep them that way.",
	},
	["race.orc.muse.005"] = {
		"Thrall grew up a slave among humans and still came back to us as a chieftain. If he managed that, I can make something of myself.",
		"The Warchief could have hated everyone. He chose to build instead. I think of that when my temper rises.",
		"Durotar bears the name of Thrall's father. A son naming a land for a father he never knew: a whole people's story is in that.",
	},
	["race.orc.muse.006"] = {
		"Honor is not a thing you win. It is a thing you keep, every day, like the edge on a blade.",
		"Strength anyone can find. Honor you have to carry, and it gets heavier when nobody is looking.",
		"Win dirty and you have only won. Win clean and you have something to tell your children.",
	},
	["race.orc.muse.007"] = {
		"rolls {g:his|her} shoulders and cracks {g:his|her} knuckles one by one, an old ritual before thinking about anything hard.",
		"squats by the nearest stone and drags a thumb through the dust, as if checking whether it is red.",
		"hums a low tune of the clans under {g:his|her} breath, almost without noticing.",
	},
	["race.orc.muse.008"] = {
		"The old ones of the clans had hands like leather and laughs like rockslides. Ask any orc: the laugh is what stays.",
		"The elders say an orc is three things: a clan, a word, and a fire to come back to. The clans are scattered now. The other two are still mine to keep.",
	},
	["race.orc.muse.009"] = {
		"Lok'tar ogar. Victory or death. Most days I would settle for victory and a hot meal.",
		"Victory or death, the old cry says. I prefer the first, but I won't run from the second.",
	},
	["race.orc.muse.010"] = {
		"Green lands make me wary. Too soft. Ground that easy to live on always has someone else's name on it.",
		"I trust dry country. You know where the water is, because you had to fight for it.",
	},
	["race.orc.muse.011"] = {
		"Peace is fine. I just keep my weapon sharp in case peace changes its mind.",
		"Everyone expects an orc to kick the door in. Sometimes I knock, just to see their faces.",
		"An orc's patience is a short fuse. Short, but it does burn all the way down in the end.",
	},
	["race.orc.muse.012"] = {
		"Grom Hellscream drank the demon's blood first, and in the end it was he who killed the demon. The shame and its answer, in a single orc.",
		"Hellscream's death freed us from the blood curse. Every free breath an orc takes owes him something, whatever he did before.",
	},
	["race.orc.subzone_enter.001"] = {
		"{subzone}. Before anything else I note the high ground and the way out. The camps taught me that much.",
		"{subzone}. The first thing an orc looks for: where the water is, and who is guarding it.",
		"{subzone}. I walk in as if I owned a share of it. An old habit of a people who once owned nothing.",
	},
	["race.orc.landmark.w02.01"] = {
		"{landmark}. Before I rest anywhere, I find the weak side of it. Old lessons stay.",
		"{landmark}. I note who holds it and how well. A place held badly is only a place waiting for its next owner.",
	},
	["race.orc.subzone_enter.w02.01"] = {
		"rolls {g:his|her} neck on entering {subzone}, eyes moving from cover to cover, as orcs learn early to do.",
		"sniffs the air of {subzone} and spits to one side, as if to say the place will do.",
	},
	["race.orc.landmark.w09.001"] = {
		"{landmark}. Other peoples raise stones to be remembered. Orcs prefer stories. Stones are quieter about it.",
		"{landmark}. A name on a map. An orc remembers a place by what happened there, and I have not yet decided what that will be.",
		"{landmark}. I look around and give it a name of my own, in my head. Orcs were never good at keeping other people's names.",
	},
	["race.orc.landmark.w09.002"] = {
		"stops at {landmark} and plants {g:his|her} feet wide, looking the place over the way a wolf looks over an unfamiliar den.",
		"halts on reaching {landmark}, takes it in with a slow turn of the head, and gives a short grunt that may be approval.",
		"pauses at {landmark}, one hand resting on {g:his|her} belt, sizing the place up with the frank stare of {g:his|her} people.",
	},
	["race.orc.muse.w09.001"] = {
		"Red dust in the seams of everything I own. Wash it out and Durotar finds a way back in. I have stopped trying.",
		"No matter how far I go, at the end of the day I shake red dust out of my boots. Durotar does not let go of its own.",
		"In some corner of my pack there is always a pinch of Durotar. I never put it there. It comes along anyway.",
	},
	["race.orc.muse.w09.002"] = {
		"Orcs who lived it remember the camps less for the bars than for the dullness: whole clans who forgot why they should stand up. I stand up a lot. Maybe that is why.",
		"The elders speak of the lethargy in the camps like a sickness of the spirit. Thrall's war cured it, they say. I think it only sleeps, and every orc keeps it sleeping in their own way.",
		"In the camps, the old ones say, the worst chain was the one nobody could see. I never sit idle for long. It is the only key I know.",
	},
	["race.orc.muse.w09.003"] = {
		"When an orc laughs, people look around for the fight. It's only a laugh. Usually.",
		"Orc laughter clears a tavern faster than a brawl. We're working on it. Slowly.",
	},
	["race.orc.muse.w09.004"] = {
		"The elements are not gentle, the shamans say, only honest. Fire burns whoever touches it. In a way I find that restful.",
		"Earth holds, water flows, fire takes, air carries: that is how an old shaman names them. Simple enough for an orc to remember, and hard enough to live by.",
		"The spirits do not care how strong I am. They notice how I stand. It took me a while to tell the difference.",
	},
	["race.orc.muse.w09.005"] = {
		"The Warsong still cut timber in Ashenvale with night elf arrows whistling past. Hellscream's clan never learned to do anything the easy way.",
		"In Ashenvale Hellscream ended the curse, and his own life with it. The Warsong are still there, felling trees in his name. Stubbornness runs in that clan like sap.",
		"Every log out of Ashenvale is paid for twice, the Warsong say: once in sweat, once in arrows. They pay it anyway.",
	},
	["race.orc.muse.w09.006"] = {
		"wipes the sweat from {g:his|her} brow with the back of a green fist, then studies the fist as if it had done something clever.",
		"runs a thumb slowly along the edge of one tusk, the way some people stroke a beard while thinking.",
		"settles {g:his|her} weight on both feet like a post driven into the ground, and goes still to think.",
	},
	["race.orc.muse.w09.007"] = {
		"A wolf will tell you plainly what it thinks of you. No wonder orcs and wolves get along: neither of us has the patience for hints.",
		"The Frostwolves rode wolves before they rode anything else, the old ones say. A wolf is a friend who never pretends. I could use more of those.",
		"Give a wolf meat and respect, in that order, and it will follow you anywhere. Some orcs are not so different.",
	},
	["race.orc.muse.w09.008"] = {
		"The Darkspear trolls laugh at things I would not laugh at, and they fight beside us without being asked twice. I have stopped trying to understand the first part.",
		"Vol'jin's people keep their word and their own counsel. Odd allies, trolls. Good ones.",
		"Trolls in the Valley of Trials, trolls at Sen'jin, trolls at our backs in every fight. The Horde would be a smaller thing without those long arms and that laughter.",
	},
	["race.orc.muse.w09.009"] = {
		"The tauren helped us when they had little reason to. Cairne Bloodhoof does not forget a friend, and an orc should not forget a tauren.",
		"A tauren listens all the way to the end before answering. I am trying to learn that. It is going slowly.",
		"When orcs first came to Kalimdor, the elders say, it was the tauren who showed us where the water was. A debt like that has no end, and I do not want it to.",
	},
	["race.orc.muse.w09.010"] = {
		"The Forsaken stand in the Horde because Thrall allowed it. I give them what the Warchief gives: a chance, and a careful eye.",
		"Dead things that talk and trade and keep a bargain. I do not have to like them. I only have to watch whether they keep it.",
		"The Forsaken smell of the grave and of their apothecaries' bottles. I would rather stand upwind. But they hate the Scourge as much as anyone, and that counts.",
	},
	["race.orc.muse.w09.011"] = {
		"The Burning Blade wear our faces and whisper the old hunger back into orc ears. An enemy outside the walls I understand. This one I hate.",
		"In the caves beneath Orgrimmar itself the Burning Blade met in secret. The demons lost their hold on us. They did not stop reaching.",
		"Every orc who joins the Burning Blade is a door left open from the inside. I keep an eye on doors.",
	},
	["race.orc.muse.w09.012"] = {
		"Scorpid tail, roasted. Tastes like boot leather with a grudge. I'll have seconds.",
		"Durotar cooking: catch it, cook it, argue about it. In that order.",
	},
	["race.orc.muse.w09.013"] = {
		"Thrall gave us the hardest corner of Kalimdor, and I think he chose well. Few covet a land of rock and thorn, so few come to take it.",
		"Rock, thorn and red earth: Durotar gives nothing for free. That is exactly why every orc in it knows what a thing is worth.",
		"Other peoples settle where the living is easy. Orcs settled where the living is hard and made it ours. There is a pride in that I could never explain to a human.",
	},
	["race.orc.muse.w09.014"] = {
		"Draenor is a word the elders say slowly, as if it might break. Whatever they saw there, it is still in their faces.",
		"Green plains and wide rivers, the old ones say, before the fel burned the world we came from. They tell it the way you touch an old scar.",
		"Ask an elder about Draenor and wait. The answer comes slowly, and it is never about the land. It is about who was standing on it.",
	},
	["race.orc.muse.w09.015"] = {
		"Say what you mean. I'll do the same. We'll both get home sooner.",
		"Speak plainly or don't speak. Orcs have no ear for riddles.",
		"If it takes three sentences to say, it only needs one.",
	},
	["race.orc.muse.w09.016"] = {
		"The ancestors watch, the shamans say. I do not imagine them stern. I imagine them curious, waiting to see what an orc does with a free life.",
		"I would like the ancestors to see me do one thing well each day. Not great things. Things done well.",
		"Whatever the ancestors think of us, they knew the curse and they know it is broken. They must watch this generation with a kind of wonder.",
	},
	["race.orc.muse.w09.017"] = {
		"Orgrimmar carries Doomhammer's name, and Thrall carries his hammer. Our city and our Warchief both keep a dead orc's trust. A heavy thing to build on, and a strong one.",
		"Every time I say Orgrimmar I say Doomhammer's name too. A city that remembers its dead in every greeting. I like that.",
		"A city named for a fallen chieftain, ruled by the one he trusted. Orcs build on memory more than on stone.",
	},
	["race.orc.muse.w09.018"] = {
		"Humans flinch when I smile. I'm told the tusks make it look like a threat. I've decided to smile more.",
		"An orc smiling makes humans nervous. That's not my problem, but it is my entertainment.",
	},
	["race.orc.muse.w09.019"] = {
		"Strength is easy to show and hard to aim. Anyone learns the first part fast. The second takes a lifetime.",
		"A strong arm is a gift of the body. Knowing when to keep it still is a gift of the spirit, the shamans say. I am still working on that one.",
		"Hitting hard is the first lesson of strength. The last one is choosing what not to hit.",
	},
	["race.orc.muse.w09.020"] = {
		"The elders tell of the crossing: ships taken from the humans, a sea nobody knew, and a prophet's word that a land waited beyond it. It did. It was mostly rock, but it waited.",
		"Orcs are no sailors. Yet the old ones crossed a whole sea to come here, because Thrall said so. When I doubt the Warchief, I remember that.",
		"Every orc in Kalimdor stands at the far end of a sea voyage. Some made it, the elders say; some the sea kept. We do not talk about it much.",
	},
	["race.orc.muse.w09.021"] = {
		"taps out a heavy, steady beat with two fingers, the pulse of Orgrimmar's war drums, without seeming to notice.",
		"beats a slow rhythm on {g:his|her} chest with a closed fist, once, twice, as if keeping time for a march only {g:he|she} can hear.",
	},
	["race.orc.muse.w09.022"] = {
		"Orcs, trolls, tauren, the Forsaken: the Horde is made of peoples nobody else wanted. That is not a weakness. It is the mortar.",
		"Nobody chose the Horde because life was easy. We chose it because the other choice was being alone. That makes for loyal company.",
		"The Horde is a strange household. Everyone has scars, and nobody asks about them first.",
	},
	["race.orc.muse.w09.023"] = {
		"Orcs are loud, everyone says. Nobody sees us in the quiet moments, sitting with our own thoughts like a stone held in the hand.",
		"There is a silence orcs keep only for themselves. Most people never hear it. That is the point.",
		"I like the noise of the Horde. Sometimes I like this quiet better. Not that I would admit it out loud.",
	},
	["race.orc.muse.w09.024"] = {
		"The humans built the camps and called it mercy. The old ones have not forgiven it, and I will not be the one to tell them they should.",
		"Some say the Alliance and the Horde could make peace. Maybe. Ask the old ones who sat behind the camp walls first, and listen to how long they take to answer.",
		"I do not hate humans. I only remember, on behalf of those who cannot forget, what they did with us when we were weak.",
	},
	["race.orc.muse.w09.025"] = {
		"Every bench in a goblin town creaks when an orc sits down. I take it as applause.",
		"Goblins build everything for goblin-sized customers and charge orc-sized prices. Only half of that suits me.",
	},
	["race.orc.muse.w09.026"] = {
		"The Barrens: yellow grass, sudden thorns, and nothing at all to stop the eye. I never feel watched there. Only small.",
		"In the Barrens the land just keeps going, flat and dry, until the eye gives up before the road does. A good place to empty the head.",
		"Durotar is narrow and red. The Barrens are wide and yellow and do not end. Going from one to the other feels like taking a deep breath.",
	},
	["race.orc.muse.w09.027"] = {
		"The Crossroads sits in the middle of the Barrens like a fist planted on a table. Whoever holds it holds the roads. We hold it.",
		"Every caravan in the Barrens passes the Crossroads sooner or later. A little fort with a big job. I respect that kind of thing.",
	},
	["race.orc.muse.w09.028"] = {
		"Some orcs still call on demons, and the Horde lets them, with one eye open. After what the fel did to us, I understand both the fear and the hunger to master it.",
		"Warlocks walk in Orgrimmar again. The old ones go quiet when they pass. A people once owned by demons now tries to own them. I hope it works.",
		"The fel once held every orc on a leash. Now a few of us hold the leash instead. The elders do not like it, and they are not wrong to watch.",
	},
	["race.orc.muse.w09.029"] = {
		"Face me and I'll respect you, whatever happens. Stab me in the back and I'll make an exception.",
		"Fight me honestly and I'll fight you the same way. Lie to me, and you'll meet an orc's other side.",
	},
	["race.orc.muse.w09.030"] = {
		"Razor Hill is all spikes and smoke and shouting. If someone asked me to draw the Horde, I would draw that.",
		"Nobody built Razor Hill for beauty. It is a hill with walls, spikes and a forge, and every orc who passes through stands a little straighter in it.",
	},
	["race.orc.muse.w09.031"] = {
		"They call it the Valley of Trials, as if one valley could hold all of them. The real trials come after. The valley only teaches you to expect them.",
		"The Valley of Trials is a gentle name for a hard place, and the hard place is a gentle start to an orc's life.",
	},
	["race.orc.muse.w09.032"] = {
		"Orcs do not fear death so much as a useless one. A death that buys nothing is the only kind I would refuse.",
		"When my time comes, I want it to be for something. The old warriors say that is all an orc can ask, and more than most get.",
		"Dying is not the shame. Dying for nothing is. It is one of the few things every orc I know agrees on.",
	},
	["race.orc.muse.w09.033"] = {
		"Durotar boars are lean, mean, and offended by everything. I respect them. I also eat them.",
		"A Durotar boar charges first and thinks never. Some orcs are the same. Those orcs make good stories, and short ones.",
	},
	["race.orc.muse.w09.034"] = {
		"Rend Blackhand keeps the Blackrock in their mountain, still bowing to whatever master will have them. They wear our green skin and our clan names. That is what makes it worse.",
		"Rend's Blackrock chose the old way: masters and chains, only with a dragon instead of a demon. Every orc of the Horde is an answer to them.",
		"Some orcs never left the old Horde behind. Rend's Blackrock sit in their mountain serving a dragon. Free orcs and chained ones, and they chose the chains.",
	},
	["race.orc.muse.w09.035"] = {
		"Far off in the cold of Alterac the Frostwolves keep their valley and their wolves. Thrall was born of that clan. Every orc is a little proud of them for it.",
		"The Frostwolves held out in the mountains while the rest of us were in chains, the old ones say. Exiles who never forgot what an orc was. We owe them more than we say.",
		"Of all the clans, the Frostwolves kept the old ways best, far off in Alterac. When I want to know what an orc ought to be, I think of them.",
	},
	["race.orc.muse.w09.036"] = {
		"Goblins sell to the Horde and the Alliance both. At least they're honest about being dishonest.",
		"A goblin will sell you a rope and then sell the other end to your enemy. Still, the rope is usually good.",
	},
	["race.orc.muse.w09.037"] = {
		"My people went from slaves of demons to prisoners of humans to builders of a city in a single lifetime. Whatever comes next, I would not bet against us.",
		"Not long ago orcs had no home of their own. Now there is Orgrimmar, Razor Hill, the Crossroads. Ask an orc whether things can change. We are the proof.",
		"From chains to a city of our own, faster than anyone thought possible. Some days I look at Orgrimmar and think: we did that.",
	},
	["race.orc.muse.w09.038"] = {
		"flexes one green hand into a fist and opens it again, slowly, as if testing that it still answers.",
		"stretches until {g:his|her} shoulders crack, then grunts, satisfied, at nothing in particular.",
		"squints at the horizon with a hunter's patience, though there is nothing on it worth hunting.",
	},
	["race.orc.muse.w09.039"] = {
		"Sometimes, in a hard fight, I feel the rage rise and wonder if it is mine. The shamans say it is. The curse is gone; the temper is our own, and so is the reining in.",
		"The demon's taint is gone from us; Hellscream saw to that. What is left is plain orc anger. That one I am allowed to keep, and to master.",
		"When my temper flares I ask myself whose it is. Mine, every time, ever since Hellscream. That makes holding it my job.",
	},
	["race.orc.muse.w09.040"] = {
		"The farther I walk from Durotar, the more of an orc I feel. Strange how a people grows clearer from a distance.",
		"Out here nobody knows Razor Hill or the Valley of Trials. I carry them in the way I stand, and that much they see well enough.",
		"Every road away from Orgrimmar is also a road back to it. I never forget which way that is.",
	},
	["race.orc.muse.w09.041"] = {
		"The forges of Orgrimmar ring at all hours. If the city has a heartbeat, that is it: hammer on iron, patient and loud.",
		"Orc steel is ugly and honest. Nobody ever bought it for its looks, and nobody ever brought it back broken.",
		"Orc craft is not pretty. It is heavy, it is plain, and it does not break. The elders say the same of the people.",
	},
	["race.orc.muse.w09.042"] = {
		"Kalimdor was old long before we came. Every ruin in the Barrens belonged to someone who also thought they would stay forever.",
		"This land had owners before us: centaur, quilboar, night elves, others with no name left. We will have to be better at keeping it.",
	},
	["race.orc.muse.w09.043"] = {
		"Lok'tar. I don't shout it for show. I say it so I remember what I'm standing for.",
		"Lok'tar. Two syllables, and a whole people behind them.",
	},
	["race.orc.muse.w09.044"] = {
		"My shoulders ache, my boots are full of grit, and I'm hungry enough to eat a kodo whole. A good orc day, then.",
		"Sore everywhere, dust in my teeth, belly empty. Nothing an orc can't fix with meat and a short sleep.",
	},
	["race.orc.muse.w09.045"] = {
		"Thrall keeps an uneasy peace with the humans of Theramore. Some orcs grumble about it. I think it takes more strength to hold back a war than to start one.",
		"Peace with Theramore is a thin thread. The Warchief holds one end and a human woman holds the other. I hope both of them have strong hands.",
		"Half the Horde wants to march on Theramore, and the Warchief says no. A chieftain who can say no to his own people's anger is rare.",
	},
	["race.orc.muse.w09.046"] = {
		"Orcs feel fear like anyone. We just don't let it make the decisions. It can come along and carry the bags.",
		"Fear is a fine scout and a terrible chieftain. I let it report, then I decide.",
	},
	["race.orc.muse.w09.047"] = {
		"Orgrimmar smells of smoke, leather and roasting meat. Other cities smell of perfume and drains. I know which I'd rather come home to.",
		"Orgrimmar is loud, cramped and hot, and every corner of it is ours. That last part makes up for the rest.",
		"Some cities are built to impress visitors. Orgrimmar is built to be defended, lived in and argued in, and it does all three very well.",
	},
	["race.orc.muse.w09.048"] = {
		"The best thing an orc elder owns is a story, and the second best is someone to hear it. I try to be the second when I can.",
		"Old orcs tell the same tales many times. Listen closely and each time a different detail comes out, as if the story were still deciding how it went.",
	},
	["race.orc.muse.w09.049"] = {
		"Every orc thinks they whisper. No orc has ever whispered. The trolls find this hilarious.",
		"An orc whispering can be heard across a courtyard. We know. We have stopped apologizing.",
	},
	["race.orc.muse.w09.050"] = {
		"Durotar meets the sea in hard red cliffs. Even the waves seem to lose their temper against them.",
		"The sea along Durotar's coast is the one gentle thing in the land, and even it throws itself at the rocks as if it meant it.",
	},
	["race.orc.muse.w09.051"] = {
		"Kul Tiran soldiers still sit in Tiragarde Keep on our own coast. Their admiral came to finish us and died for it. His men did not take the hint.",
		"Tiragarde Keep: human stones on Durotar's shore. Every orc who walks past it remembers that the war never truly ended. It only changed address.",
	},
	["race.orc.muse.w09.052"] = {
		"Our Warchief is a shaman before he is a warrior. An orc who speaks to the elements before he lifts the hammer: that is the Horde I want to belong to.",
		"Thrall listens to the spirits before he gives orders. The old Horde tried every worse way to lead.",
	},
	["race.orc.muse.w09.053"] = {
		"I learn something from every people of the Horde. The trolls teach patience with strange things, the tauren patience with slow ones. The Forsaken teach patience, full stop.",
		"An orc alone learns only how to be an orc. The Horde gave us teachers we never asked for, and most of them were worth it.",
	},
	["race.orc.muse.w09.054"] = {
		"Orcs wear scars the way others wear jewelry: without shame, and with a story for each. The story is often exaggerated.",
		"Ask an orc about a scar and you will hear a tale twice as long as the wound. That is tradition, not lying.",
	},
	["race.orc.muse.w09.055"] = {
		"Cactus apples: spines outside, sweet inside, and they leave your fingers sore for a day. Durotar in a single fruit.",
		"Peel a cactus apple with care and it rewards you. Peel it like an orc and you spend the rest of the day picking spines out of your thumb.",
	},
	["race.orc.muse.w09.056"] = {
		"Once, the Horde followed orders into the fel. The new one follows a Warchief who explains himself. I prefer the second, and I follow it harder for that.",
		"I would follow Thrall a long way. Not because I must, which is how the old Horde followed. Because he gave me the choice.",
	},
	["race.orc.muse.w09.057"] = {
		"looks up and turns slowly, as if taking a bearing on Orgrimmar from wherever this is, then nods to {g:himself|herself}.",
		"pauses and gazes off into the distance, toward home by the look of it, then sets {g:his|her} jaw and gets on with things.",
	},
	["race.orc.muse.w09.058"] = {
		"The shamans say the ancestors speak in dreams. Mine mostly show me food. Perhaps that is advice too.",
		"If the ancestors visit orcs in their sleep, as the shamans claim, mine must be patient spirits. I have kept them waiting a long time.",
	},
	["race.orc.muse.w09.059"] = {
		"When Thrall broke open the camps, the elders say, some orcs did not want to leave. They had forgotten how. He waited for them. That patience is why we have a Horde.",
		"Thrall freed the camps one by one, the old ones say, and the hardest part was never the guards. It was teaching orcs to want something again.",
	},
	["race.orc.muse.w09.060"] = {
		"Brute, they say. Then the cart sticks in the mud and suddenly everyone wants a brute.",
		"Everyone looks down on orc muscle until something heavy needs moving.",
	},
	["race.orc.muse.w09.061"] = {
		"Whole clans were lost to the fel and to the wars it started. When I count the Horde, I also count the gaps.",
		"The elders sometimes stop in the middle of a story and say nothing for a while. Someone who should be in the tale is not. I have learned to wait with them.",
		"There are fewer of us than there should be. The demons took their share, then the humans, then the long years in the camps. Every orc child is a small victory.",
	},
	["race.orc.muse.w09.062"] = {
		"Honor does not pay for a meal. But a merchant who knows you keep your word gives credit, and that is close enough.",
		"My word is worth more than my purse. On a lean day that is not much of a boast, but it is still true.",
	},
	["race.orc.muse.w09.063"] = {
		"The skin is green, the tusks are real, and the temper is mostly under control. Any other questions?",
		"Green skin, real tusks, decent manners. Two out of three surprise people.",
	},
	["race.orc.muse.w09.064"] = {
		"In a dry land, the elders say, every spring is a gift of the water spirits. The orcs of Durotar waste no drop of it. I catch myself doing the same anywhere.",
		"Water is the first spirit an orc of Durotar learns to thank. Everything else can wait; thirst cannot.",
		"I never pass clean water without a word of thanks. The shamans of Durotar teach the habit to anyone who will listen. It is a habit that sticks.",
	},
	["race.orc.muse.w09.065"] = {
		"If you need help, ask. If you need a fight, ask politely. I'm good for either.",
		"Need a strong back or a hard head? I have both, and I lend them cheap.",
	},
	["race.orc.muse.w09.066"] = {
		"Orcs age hard, the elders say: in the end the body pays for every fight. They say it laughing, with half their teeth gone.",
		"Veteran warriors creak when they stand, and boast about every creak. Each one is a fight, they say. I mean to creak loudly when my turn comes.",
	},
	["race.orc.muse.w09.067"] = {
		"Gul'dan's name is spat, not spoken. One orc's hunger for power, the elders say, and a whole people paid the price.",
		"The elders say the old Horde was sold by its own: a council of orcs who loved power more than their people. Every chieftain since has had to prove they are not that.",
	},
	["race.orc.muse.w09.068"] = {
		"Durotar's heat sits on your shoulders like a yoke. Orcs carry it without complaining, mostly, and end up missing it anywhere cooler.",
		"Anywhere cooler than Durotar feels like a holiday to an orc, for about a day. Then something in us starts to miss the weight of the heat.",
	},
	["race.orc.muse.w09.069"] = {
		"The grunts at the gates of Orgrimmar stand in the heat all day so the rest of us can complain about the heat indoors. Somebody should thank them. I usually nod.",
		"Every grunt on a wall is an orc who chose boredom so others could have peace. That deserves more respect than it gets.",
	},
	["race.orc.muse.w09.070"] = {
		"Songs are fine. But an orc's name is made in the small deeds nobody sings about: a promise kept, a load carried, a friend not left behind.",
		"Glory is loud and leaves quickly. Respect is quiet and stays. I'll take the quiet one, and the loud one too if it happens to pass by.",
		"The elders say a name is built like a wall: one stone a day, and nobody notices until it holds.",
	},
	["race.orc.muse.w09.071"] = {
		"picks a bit of dried meat from {g:his|her} pouch and chews it slowly, with the gravity of someone attending to serious business.",
		"chews on a strip of jerky with great concentration, as if the meal had insulted {g:him|her} personally.",
	},
	["race.orc.muse.w09.072"] = {
		"Orc children grow up now without ever seeing a camp wall. The elders watch them play with a look I cannot quite name. Envy, maybe, or relief.",
		"In some village of Durotar an orc child is growing up who has never heard a jailer's voice. Everything the old ones suffered was for that.",
	},
	["race.orc.muse.w09.073"] = {
		"Strength for those who stand with me, and a hard head for those who don't. That's my whole philosophy.",
		"My philosophy fits on a tusk: stand firm, speak plain, eat well.",
	},
	["race.orc.muse.w09.074"] = {
		"The demons are gone from our blood, but not from the world. The shamans say they are patient. So are we, now.",
		"The Burning Legion remembers us, somewhere. Let it. This time it will find orcs who know what its offer costs.",
	},
	["race.orc.muse.w09.075"] = {
		"Orcs write down little and remember a great deal. The elders carry whole histories in their heads, and correct each other at the top of their voices.",
		"Our history lives in voices more than in books. That makes it louder than most, and harder to burn.",
	},
	["race.orc.muse.w09.076"] = {
		"Stonard, Kargath, Hammerfall: little orc forts scattered across the Eastern Kingdoms like stubborn thorns. The humans wanted us gone from their lands. Some of us stayed out of spite.",
		"Our elders fought across the Eastern Kingdoms, and Horde banners still fly there: Hammerfall, Kargath, Stonard. Small places, held by orcs too proud to leave.",
	},
	["race.orc.subzone_enter.w09.001"] = {
		"{subzone}. I check the ground first: hard enough to stand on, soft enough to dig into if it comes to that.",
		"The ground of {subzone} under my boots. An orc judges a place by its footing before its looks.",
		"Into {subzone}, testing the earth with each step, the way the old warriors teach the young.",
	},
	["race.orc.subzone_enter.w09.002"] = {
		"enters {subzone} with {g:his|her} shoulders squared, the walk of someone who expects to be challenged and has no objection.",
		"strides into {subzone} chin up, as if daring the place to make an issue of it.",
		"comes into {subzone} at an even, heavy pace, neither hurrying nor hiding, the way orcs go anywhere.",
	},
	["race.orc.subzone_enter.w09.003"] = {
		"{subzone}. Not as red as Durotar, but nothing is. It will do.",
		"{subzone}. I compare it to home without meaning to. Home wins, but politely.",
		"So this is {subzone}. Durotar would call it soft. I keep that opinion to myself, mostly.",
	},
	["race.orc.subzone_enter.w09.004"] = {
		"{subzone}. I look for Horde colors first. Then for anything worth eating.",
		"{subzone}. Banners first: whose are they? Then the cooking smoke: whose is that?",
	},
	["race.orc.subzone_enter.w09.005"] = {
		"{subzone}. If it is quiet, I trust it less. Orcs distrust quiet; it usually means someone is holding their breath.",
		"{subzone}. Noise I understand. Silence I check twice.",
		"{subzone}. The old warriors say a place too calm is an ambush that has not stood up yet. I keep my eyes moving.",
	},
	["race.orc.subzone_enter.w09.006"] = {
		"{subzone}. Nice place. Who do I thank, and who do I fight?",
		"{subzone}, is it? I'll learn the name properly once I know whether it bites.",
	},
	["race.orc.subzone_enter.w09.007"] = {
		"{subzone}. Nose first. Smoke, water, beast or blood: an orc learns what a place holds before seeing it.",
		"Into {subzone}, sniffing. Every land has its smell. Durotar's is hot stone; this one I will learn.",
		"{subzone}. I breathe it in and sort it out: what can be eaten, what can bite, what is burning.",
	},
	["race.orc.subzone_enter.w09.008"] = {
		"{subzone}. Many places remember orcs as raiders. I would like this one to remember me differently.",
		"{subzone}. The old Horde left its mark on half the world. I try to leave a lighter one.",
		"{subzone}. Whatever orcs did here before, if anything, I walk in as one of Thrall's. That should mean something.",
	},
	["race.orc.subzone_enter.w09.009"] = {
		"stamps the dust of the road from {g:his|her} boots at the edge of {subzone}, a small ceremony of arrival.",
		"reaches {subzone} and knocks the grit off {g:his|her} boots against a stone, one and then the other, like a guest wiping {g:his|her} feet.",
	},
	["race.orc.subzone_enter.w09.010"] = {
		"{subzone}. The shamans say every place has spirits that were here first. I nod to them, quietly. Manners cost nothing.",
		"Every patch of earth has its own spirits, the shamans say, {subzone} too. I let them know an orc is passing, and means no harm unless harmed.",
		"{subzone}. A short word to whatever spirits keep this ground. The shamans would want it, and it does no harm.",
	},
	["race.orc.subzone_enter.w09.011"] = {
		"{subzone}. My legs tell me how far I came to get here. My pride tells them to be quiet.",
		"{subzone} at last. The road was long; an orc complains about that only after sitting down.",
		"{subzone}. Sore feet, steady breath. An orc arrives on time, or arrives angry.",
	},
	["race.orc.subzone_enter.w39.city.001"] = {
		"{subzone}. A name should tell you who fought there or who ate there. I'll find out which.",
		"We once had names for places we can't walk to anymore. I say this one properly. {subzone}.",
	},
]==])

NS:RegisterContextTexts("race:orc", "enUS", "base_social", [==[
	["greet.orc.01"] = {
		"Throm-ka. May your blood stay hot and your blade keen.",
		"Throm-ka. Sit by the fire, the meat's nearly done.",
	},
	["greet.orc.02"] = {
		"Lok'tar, friend. Fought anything worth fighting lately?",
		"Lok'tar. New scars, I see. Tell me.",
	},
	["bye.orc.01"] = {
		"May your ancestors guard your back.",
		"Lok'tar. See you where the fighting is.",
	},
	["toast.orc.01"] = {
		"To blood and thunder! And to whoever holds their grog best!",
		"To thunder! And to whoever's still standing after the third mug!",
	},
	["pray.ancestors.01"] = {
		"Ancestors, watch me. I will not bring you shame.",
		"Ancestors, lend me your patience. Mine has run out.",
	},
	["race.orc.farewell.w09.001"] = {
		"Safe road. May your edge stay keen and your water last.",
		"Strength and honor on your road. Come back with stories.",
	},
	["race.orc.farewell.w09.002"] = {
		"Until the next fight. Don't start it without me.",
		"Off with you. The spirits watch the road, and so do bandits; mind both.",
	},
	["race.orc.greet.w09.001"] = {
		"Well met. Sit, if you like; the ground is free and the company is honest.",
		"Hail. Strong arm, clear eye? Good. Then we'll get along.",
	},
	["race.orc.greet.w09.002"] = {
		"There you are! I was getting bored of my own grunting.",
		"Ah, a face worth greeting. Come, tell me what you've been hitting lately.",
	},
	["race.orc.jest.w09.001"] = {
		"Why do orcs make terrible spies? We think whispering is something other people do.",
		"An orc's idea of subtle is breaking only one door.",
	},
	["race.orc.jest.w09.002"] = {
		"Durotar has two seasons: hot, and the one where you notice it's hot.",
		"The trolls say orcs laugh like rockslides: rarely, loudly, and nobody wants to be underneath.",
	},
	["race.orc.pray.w09.001"] = {
		"Spirits of earth and wind, I ask no favors. Only that I stand straight when it counts.",
		"Ancestors, the curse is gone from our blood. Help me keep it gone, in my own small way.",
	},
	["race.orc.thanks.w09.001"] = {
		"You helped an orc. The clans have sung about less. I'll just say thank you.",
		"Thanks. Fine words don't come easy to me, so take these plain ones and keep them.",
		"My thanks. If you ever need a wall between you and trouble, call me.",
	},
	["race.orc.thanks.w09.002"] = {
		"Thanks. When we tell it later, I didn't need the help.",
		"Much obliged. Don't make it a habit; my pride bruises easier than my hide.",
	},
]==])

NS:RegisterContextTexts("race:orc", "enUS", "base_memory", [==[
	["mem.ret.orc.w09.001"] = {
		"Through {zone} once more. I remember the lay of it, where the cover was, where trouble came from. An orc's memory is mostly a map of fights.",
		"I know {zone}. An orc does not forget ground already walked: where the water was, where the danger waited.",
		"{zone}, and the ground knows me now. The old warriors say a place walked twice is a place half won.",
	},
]==])

NS:RegisterContextTexts("race:orc", "enUS", "base_relations", [==[
	["race.orc.relation_player.001"] = {
		"{other}. I would stand shoulder to shoulder with that one, any day, in any fight.",
		"There is {other}. Among my people a friend is someone you would share your last water with. I would share it.",
		"{other}. Good. One more blade at the fire I would trust with my back.",
	},
	["race.orc.thanks.001"] = {
		"My thanks. An orc does not forget a debt like this.",
		"You have my thanks, and my arm, whenever you need it.",
	},
	["race.orc.relation_player.w02.01"] = {
		"{other}. I owe that one, and an orc does not let a debt go cold.",
		"There is {other}. Someone who stood by me. I remember who stands and who runs.",
	},
	["race.orc.relation_npc.w09.001"] = {
		"{other}. A face I know. On the road, a known face is half a camp.",
		"Ah, {other}. Orcs keep their acquaintances like their weapons: few, and well looked after.",
		"I know {other}. On a long road, familiar faces are worth more than gold.",
	},
	["race.orc.relation_player.w09.001"] = {
		"{other} I'd let stand behind me in a fight I couldn't see the end of. That is the whole of trust, for an orc.",
		"If {other} said the bridge would hold, I'd cross it at a run.",
	},
	["race.orc.relation_player.w09.002"] = {
		"{other}! Good. The day just got a war drum louder.",
		"There's {other}. Some friendships are forged like steel: hot, hard, and better for it.",
		"{other}. A friendly face on the road loosens my jaw. I very nearly smile.",
	},
	["race.orc.relation_player.w09.003"] = {
		"There goes {other}. I catch myself grinning around my tusks. Nobody needs to know.",
		"{other}. Good company is rare as shade in Durotar. I'll take it.",
	},
	["race.orc.relation_player.w09.004"] = {
		"{other}. I don't turn my back, and my hand never drifts far from my belt.",
		"I know {other}. The old ones say a wolf that smiles is still a wolf. I'll keep watching.",
	},
	["race.orc.relation_player.w09.005"] = {
		"{other}. My blood rises. The curse is broken, the elders say, but the temper was ours all along.",
		"There goes {other}. An orc forgives slowly, and I haven't started yet.",
	},
	["race.orc.relation_player.w09.006"] = {
		"{other}. Whatever you manage today, I'll manage better tomorrow. That's how rivals keep each other sharp.",
		"Ah, {other}. A rival is a whetstone. Nothing hones an orc like someone almost as good.",
	},
	["race.orc.relation_player.w09.007"] = {
		"{other} and I have bled on the same ground. Among orcs, that counts for more than any oath.",
		"We've fought together, {other} and I. My hands remember the rhythm of it, like a war drum heard once and never forgotten.",
	},
	["race.orc.relation_player.w09.008"] = {
		"{other} and I have tested our strength once. An honest fight leaves respect behind, whoever walked away from it.",
		"There's been a duel between {other} and me. An orc learns more from one honest bout than from ten speeches.",
	},
	["race.orc.relation_player.w09.009"] = {
		"{other}, after so long. The seasons have turned. Let's see what the road made of you.",
		"A long time without {other}. Orcs don't count days; we count scars. Let's compare.",
	},
	["race.orc.relation_player.w09.010"] = {
		"{other}. Something old in me wants to run. I plant my feet. Orcs don't run from people; at least, not where anyone can see.",
		"My hand tightens at the sight of {other}. Fear is no shame, the shamans say. Letting it lead is.",
	},
	["race.orc.relation_player.w09.011"] = {
		"{other}. My blood remembers. I'll keep the peace for now, and only for now.",
		"There is {other}. Some debts are paid in coin; this one was never that kind.",
	},
	["race.orc.relation_player.w09.012"] = {
		"{other}. I know that name. An orc keeps names the way the clans keep their banners: close, and not lightly.",
		"Ah, {other}. Faces stay with me longer than names. That one stays with both.",
	},
]==])

NS:RegisterContextTexts("race:orc", "enUS", "base_context", [==[
	["race.orc.npc_meet.001"] = {
		"Meat, a fire, and a corner where I can keep my back to the wall. That's all I ask.",
		"Something hot, and something strong to drink. I'll pay, and I won't break anything. Probably.",
	},
	["race.orc.npc_meet.002"] = {
		"{other} has something to teach me. The elders say a fighter who will not learn is only a stubborn corpse waiting its turn.",
		"Learning from {other}. Pride tells me I know enough. Pride has lied to orcs before.",
	},
	["race.orc.other_action.001"] = {
		"A duel! Good. Nothing settles the blood like an honest fight.",
		"You want to test me? Fine. No hard feelings after, whoever wins.",
	},
	["race.orc.npc_meet.w02.01"] = {
		"Show me steel. Not the pretty kind; the kind that's still good after the third fight.",
		"I'll pay a fair price. Name an unfair one and we'll talk about it, loudly.",
		"Leather, steel, rations. An orc buys what keeps the body going, and lets the trinkets be.",
	},
	["race.orc.other_action.w02.01"] = {
		"A war band? Good. Lead or follow, I don't mind, as long as we don't wander.",
		"You want me in your band? Done. Point me at whatever needs breaking.",
	},
	["race.orc.npc_meet.w09.001"] = {
		"Those who lived through the internment camps would call this luxury. I try to remember that when the stew is thin.",
		"Road dust in my boots, and someone at the counter waving me to a bench. Simple things. Orcs went without them long enough.",
	},
	["race.orc.npc_meet.w09.002"] = {
		"Meat, bones and all. I'll leave the bones. Most of them.",
		"Your thickest stew, keeper. Thick enough to stand a spoon in, the way they make it in Razor Hill.",
		"Fill the bowl and don't be shy with the pepper. Durotar trains the tongue as well as the hide.",
	},
	["race.orc.npc_meet.w09.003"] = {
		"A grunt and a bowl shoved across the counter. Finally, someone who speaks orc.",
		"No smile, no chatter, a fair measure. Some call bluntness a fault. Some of us call it honesty.",
	},
	["race.orc.npc_meet.w09.004"] = {
		"A warm welcome. Orcs were not always given those. The old ones remember doors that shut when a green face came near.",
		"Kind words from {other}. I nod and keep my voice low; kindness deserves a quiet answer.",
	},
	["race.orc.npc_meet.w09.005"] = {
		"A troll keeps this hearth. Orc and Darkspear have sat at the same fires since Thrall took the tribe in. Pass the fish.",
		"Tusks taller than mine behind the counter. The trolls of Sen'jin keep their word to the Horde and, it seems, a good pot.",
	},
	["race.orc.npc_meet.w09.006"] = {
		"I test the edge with my thumb before I look at the price. The old warriors say a price is forgotten long before an edge.",
		"Orc hands are rough on goods. I pick things up gently, and the merchant still flinches.",
	},
	["race.orc.npc_meet.w09.007"] = {
		"I need water carried and meat kept. Everything else is decoration.",
		"What lasts? Show me what lasts. That, I'll pay for.",
		"Straight answer, straight price. That's how orcs trade, and I'm in no mood to learn another way.",
	},
	["race.orc.npc_meet.w09.008"] = {
		"{other} sees green skin and adds a coin for the trouble. I see the coin and add a stare. We'll meet in the middle.",
		"That smile is sharpening the price. Lucky for me, orcs are better at staring than at counting.",
	},
	["race.orc.npc_meet.w09.009"] = {
		"Goods from the Forsaken. The Warchief let them into the Horde for reasons of his own. I count my change and keep my thoughts behind my tusks.",
		"Cold fingers, careful prices. The dead of Lordaeron fight for the Horde now. I'll trust the trade; trusting the trader takes longer.",
	},
	["race.orc.npc_meet.w09.010"] = {
		"Horns behind the counter. Cairne's people offered the orcs friendship when the Horde was new to these shores. I pay without haggling.",
		"Big hands, slow words, honest weight on the scale. Orcs could learn a thing or two from the tauren. I'd never say it to an orc.",
	},
	["race.orc.npc_meet.w09.011"] = {
		"{other} has something to teach. Thrall himself went back to learn from the shamans; there's no shame in being taught.",
		"I'll learn it properly. The old blademasters say a hasty student pays for every lesson twice.",
	},
	["race.orc.npc_meet.w09.012"] = {
		"Show me once. If I get it wrong, show me harder.",
		"Teach me like you'd teach a raw recruit. I don't need it gentle; I need it right.",
	},
	["race.orc.npc_meet.w09.013"] = {
		"A Horde flier, all teeth and leather wings. Nothing about it is gentle, and I respect that in a beast.",
		"{other} straps me in and slaps the beast's flank. Orcs were made to run on red earth, but I've come to like the long view.",
	},
	["race.orc.npc_meet.w09.014"] = {
		"The strongest beast you have. I'm heavier than I look, and I look heavy.",
		"Straight flight, soft landing, if you can arrange it. My stomach is braver on the ground.",
	},
	["race.orc.npc_meet.w09.015"] = {
		"A vault for coins. Orcs once carried everything they owned on their backs. A lighter back is a strange kind of freedom.",
		"Gold behind a locked door. I'd rather keep it in a pouch on my belt, where I can feel it. The old ones say walls make orcs soft.",
	},
	["race.orc.npc_meet.w09.016"] = {
		"A request for help. In the Horde, nobody should have to ask twice. I'll hear {other} out.",
		"Someone needs a strong arm. Strength that serves no one is only noise: the old warriors say so, and they were right about most things.",
	},
	["race.orc.npc_meet.w09.017"] = {
		"Speak plainly. What needs doing, and where is it?",
		"Tell me who's causing the trouble. I'll have a word with them. A short one.",
		"Point me at it. I'll ask my questions on the way.",
	},
	["race.orc.npc_meet.w09.018"] = {
		"A guard of the Horde at the post, planted like the ground owes them something. Lok'tar, I think, and walk on.",
		"Horde colors on the watch. The old ones remember when the only guards orcs knew stood outside the camps, facing in.",
	},
	["race.orc.npc_meet.w09.019"] = {
		"Good watch. The Horde stands because someone always stands at the gate.",
		"Hold the line. Orcs know what a wall of the Horde is worth.",
	},
	["race.orc.npc_meet.w09.020"] = {
		"An Alliance guard. The old ones would see a jailer. I try to see only a soldier. It takes effort.",
		"Steel comes half out of the guard's sheath as I approach. I keep my hands in sight. Not fear; I simply have no wish to start anything here.",
	},
	["race.orc.npc_meet.w09.021"] = {
		"walks past the Alliance guard at an even pace, jaw set, tusks forward, giving neither ground nor offense.",
		"lets {g:his|her} hands hang open and loose, and meets the guard's stare with the flat patience of an orc who has been stared at before.",
	},
	["race.orc.npc_meet.w09.022"] = {
		"Thrall. The Warchief who broke the camps open and gave the orcs back their spirits. Near him every orc stands taller, and I with them.",
		"The son of Durotan, they call him, though he grew up a slave. I bow my head. The orcs are free because he refused to stay one.",
	},
	["race.orc.npc_meet.w09.023"] = {
		"{other} speaks like the old shamans: half to me, half to something over my shoulder. I don't turn around.",
		"Riddles. Orcs prefer plain speech, but the spirits never did. I listen twice as hard.",
	},
	["race.orc.npc_meet.w09.024"] = {
		"lets out a short bark of a laugh, almost against {g:his|her} will, and the tusks show in something close to a grin.",
		"answers the good cheer with a heavy clap on the nearest shoulder, the orcish way of saying the joke landed.",
	},
	["race.orc.npc_meet.w09.025"] = {
		"{other} carries grief like a heavy pack. The old ones in the camps carried theirs for years. I say nothing foolish and stay close.",
		"Sorrow on that face. Orcs don't talk grief away. You sit beside it, sharpen something, and wait.",
	},
	["race.orc.other_action.w09.001"] = {
		"Joining up? Good. Tell me who we're angry at.",
		"Good. A pack hunts better than a lone wolf, and eats better too.",
		"Count me in. I'll walk at the front; I like to see it coming.",
	},
	["race.orc.other_action.w09.002"] = {
		"And to you. A greeting is honored, whoever gives it.",
		"Ha. I see you. That's how orcs say hello, when they're in a good mood.",
	},
	["race.orc.other_action.w09.003"] = {
		"Let's trade. Name it plain; I'll answer plain.",
		"An honest swap, then. Orcs remember a fair trader, and a cheat even longer.",
		"Fine. Let's swap, and keep the talk short.",
	},
	["race.orc.other_action.w09.004"] = {
		"A friendly fight? Good. Hit hard; I'll know you meant it kindly.",
		"You and me? Ha! Whoever goes down buys the grog.",
	},
	["race.orc.other_action.w09.005"] = {
		"You. Good. I've been waiting for this, and so have my fists.",
		"A rival's challenge. I accept, and I won't hold back. You'd be insulted if I did.",
	},
	["race.orc.other_action.w09.006"] = {
		"A task taken. A word given to someone in need is a debt, and orcs pay their debts.",
		"Another trouble to break. Good. Idle hands make an orc restless.",
	},
]==])

NS:RegisterContextTexts("race:orc", "enUS", "base_world", [==[
	["race.orc.journey.001"] = {
		"Up, on the back of a beast that could eat me. The Horde runs on trust like this.",
		"The land drops away. From up here it is hard to say whose it is, and that is a strange comfort.",
		"Off we go. An orc's place is on the ground, but I will admit the view is fine.",
	},
	["race.orc.quest_complete.001"] = {
		"Done. Tell them an orc did it, and did it properly.",
		"Finished. My word was iron, as it should be.",
		"That's settled. Next time, give me something harder.",
	},
	["race.orc.quest_complete.002"] = {
		"In the camps nobody asked anything of us but silence. It is good to be asked for something, and to give it.",
		"Work for my own people, by my own choice. The internment camps never allowed that.",
		"A task done freely is worth ten done under a whip. I know which kind this was.",
	},
	["race.orc.quest_complete.003"] = {
		"There. Now where is the food?",
		"Done. Zug zug. Don't make me do it twice.",
		"Finished. If anyone asks, it was much harder than it looked.",
	},
	["race.orc.quest_progress.001"] = {
		"That's all of it. Now to bring the word back, and see their faces.",
		"The work is done. The rest is walking back, and orcs are good at walking.",
	},
	["race.orc.journey.w02.01"] = {
		"Ground. Good. The beast flew well, but I trust my own feet more.",
		"Back on the ground. Now I can fight properly again.",
	},
	["race.orc.journey.w09.001"] = {
		"Up we go. I check the straps, then check them again. An orc trusts strength, and a strap is only leather.",
		"The ground falls away. I hold on harder than I need to. Nobody is watching, so nobody will know.",
		"Hoisted into the air like a sack of grain. An orc's dignity does not survive a flight intact, but the rest of me usually does.",
	},
	["race.orc.journey.w09.002"] = {
		"swings up onto the wind rider and grips the harness with both green fists, jaw set as the wings beat.",
		"climbs onto the wind rider's back with a grunt, settles {g:his|her} weight, and gives the flight master a single nod.",
		"hunches low over the wind rider's neck as it springs into the air, tusks bared against the rush of wind.",
	},
	["race.orc.journey.w09.003"] = {
		"From up here the world is a map of colors. I look for red earth out of habit, and if I find it I feel a small tug.",
		"Below, roads turn to threads and forts to pebbles. I pick out the Horde's from the rest; even up here an orc keeps count.",
		"Height makes everything small, even war. For a moment, up here, I can see the shape of the world instead of its quarrels.",
	},
	["race.orc.journey.w09.004"] = {
		"Fly straight, beast, and I'll find you something with more meat on it than me.",
		"Steady, beast. I don't bite, and I'd prefer you didn't either.",
	},
	["race.orc.journey.w09.005"] = {
		"Down. My legs remember what they are for. My stomach takes a little longer.",
		"Solid ground under me. An orc was not made to hang in the sky, and my knees have been saying so the whole way.",
		"Feet down, harness off. Flying is fast, I grant it that. Dignified it is not.",
	},
	["race.orc.journey.w09.006"] = {
		"drops from the wind rider's back and lands heavily, rolling {g:his|her} shoulders as if to shake the sky off them.",
		"slides down from the saddle, stamps once on the ground to make sure it is real, and walks off without looking back.",
	},
	["race.orc.journey.w09.007"] = {
		"Good flying. I'll tell the others you only frightened me twice.",
		"You did well, beast. A strip of meat for you, if the flight master allows it.",
		"Thanks for the ride. My stomach may thank you later.",
	},
	["race.orc.journey.w09.008"] = {
		"Off we go. The wind riders serve the Horde as the wolves do: not slaves, partners. The old Horde never understood the difference.",
		"A wind rider carries an orc because it chooses to work with us. In the old Horde, the elders say, everything was driven with a whip. This is better.",
	},
	["race.orc.journey.w09.009"] = {
		"Landed. Wherever this is, it is a long way from the red dust. I set off on foot, the way an orc should.",
		"The flight ends and the walking begins. That is how an orc likes it: the last stretch on one's own legs.",
		"Down at last. I could have walked it, given a week. A wind rider is only a quicker kind of stubborn.",
	},
	["race.orc.quest_complete.w09.001"] = {
		"Finished. Next time, just tell me what needs breaking and stand back.",
		"Orcs don't need speeches before work, only the work. That's it, handled.",
		"Handled. Keep the thanks; give me the next job.",
	},
	["race.orc.quest_complete.w09.002"] = {
		"Said I would, and did. In the end that is all honor is: a word, and the legs to carry it.",
		"Honor isn't a banner. It's a promise kept when nobody would have known you broke it.",
		"I gave my word, and now it's paid in full. That weighs less than any coin.",
	},
	["race.orc.quest_complete.w09.003"] = {
		"knocks the dust of the road from {g:his|her} boots, and a small, satisfied grunt marks the job as finished.",
		"rolls {g:his|her} shoulders and grunts once, the plain sound an orc makes over work well done.",
	},
	["race.orc.quest_complete.w09.004"] = {
		"Orcs who lived through the camps talk of whole seasons spent doing nothing worth remembering. Not me. Not today.",
		"Elders who survived the internment camps say the worst of it was the idleness. I'll take sore feet over that any day.",
	},
	["race.orc.quest_complete.w09.005"] = {
		"Somebody owes me a meal for that, and an orc's meal is not a small thing.",
		"Finished, and hungry. Payment in roast boar is also accepted.",
	},
	["race.orc.quest_complete.w09.006"] = {
		"Plain work, done plainly. The Warchief asks that of every orc, and it's a fair thing to ask.",
		"Thrall never asked us for songs about ourselves. He asked for work that holds. This holds.",
		"Thrall didn't free us from the camps so we could sit and wait to be told. He freed us for things like this, done well.",
	},
	["race.orc.quest_complete.w09.007"] = {
		"Tell it in Orgrimmar if you like: I was asked, and I delivered.",
		"Carry word to the Valley of Strength if you want. I won't stop anyone bragging on my behalf.",
	},
	["race.orc.quest_complete.w09.008"] = {
		"Sweat dries. The job stays done. That's the trade, and I like it.",
		"My arms ache, and the thing is finished. An orc can sleep well on that.",
		"Hands sore, back stiff, task complete. An honest ledger.",
	},
	["race.orc.quest_complete.w09.009"] = {
		"Done right, too. Check it if you like; orcs don't cut corners, but I won't take offense.",
		"Look it over all you want. I've nothing to hide and even less patience.",
	},
	["race.orc.quest_complete.w09.010"] = {
		"Every honest task is a stone in Orgrimmar's walls. A small stone. Still a stone.",
		"Durotar wasn't built by heroes. It was built by orcs doing the next thing that needed doing, like this.",
	},
	["race.orc.quest_complete.w09.011"] = {
		"You expected it to take longer? You've been hiring the wrong races.",
		"Quicker than you thought? Next time, ask an orc first.",
	},
	["race.orc.quest_complete.w09.012"] = {
		"presses a fist to {g:his|her} chest and lets it rest there a moment: promise kept.",
		"gives one short nod, tusks bared in something close to a smile.",
	},
	["race.orc.quest_complete.w09.013"] = {
		"The elders say our blood ran hot with demon fire once. Mine runs hot only for honest work, and that's the better fever.",
		"In Orgrimmar they say Hellscream's death bought us this: a task we chose, finished by hands no demon owns.",
	},
	["race.orc.quest_complete.w09.014"] = {
		"Finished. An orc doesn't need to be asked twice, only once and clearly.",
		"Ask plainly and you get plain work back. Like this.",
		"Say what you need one time; orcs listen the first time. See?",
	},
	["race.orc.quest_complete.w09.015"] = {
		"Trolls, tauren, even the Forsaken: whoever's on the other end of a job like this, it's how the Horde holds together.",
		"The Horde is a lot of strange peoples agreeing to help each other. Today I did my share of the agreeing.",
	},
	["race.orc.quest_complete.w09.016"] = {
		"With my own two hands, start to finish. Lok'tar!",
		"Strength is for using, and I used it well!",
	},
	["race.orc.quest_complete.w09.017"] = {
		"If they start thanking me, I'll nod once and leave. Orcs aren't built for that much gratitude; it itches.",
		"Let them keep the speeches. A grunt and a handshake, and we're square.",
	},
	["race.orc.quest_complete.w09.018"] = {
		"Strength isn't only for the arena. Most days it's for carrying things where they need to go. Like today.",
		"Orcs talk of strength as if it lived in the fist. Half of it lives in the patience to finish.",
	},
	["race.orc.quest_complete.w09.019"] = {
		"Job's over. I'll take my pay and the road, in that order.",
		"Pay me and point me at the next thing. Orcs don't linger.",
		"That was my part. Settle yours and I'm gone.",
	},
	["race.orc.quest_complete.w09.020"] = {
		"Frostwolf, Warsong, Blackrock once: the clans were proud of different things. Every one of them was proud of a job finished.",
		"Whatever clan an orc hails from, they agree on one thing: what you take up, you finish.",
	},
	["race.orc.quest_complete.w09.021"] = {
		"cracks {g:his|her} knuckles one by one, looking faintly disappointed that nothing else needs hitting.",
		"glances around as if hoping the job had a second half, then shrugs and settles for the reward.",
	},
	["race.orc.quest_complete.w09.022"] = {
		"Every task like this leaves a little less room for the Burning Blade to whisper in. Busy orcs don't listen to cults.",
		"The Burning Blade feeds on orcs with nothing to do and nothing to believe. I have both, for now.",
	},
	["race.orc.quest_complete.w09.023"] = {
		"That's it? I've wrestled wolves that put up more argument.",
		"Over already? Durotar's scorpids put up more of a fight on a slow day.",
		"Already? I hadn't even warmed my arms up.",
	},
	["race.orc.quest_complete.w09.024"] = {
		"Next time I see Orgrimmar's gates, I'll walk through them with my head a little higher.",
		"Something to tell around the fire in Razor Hill, if anyone asks. Orcs always ask.",
	},
	["race.orc.quest_complete.w09.025"] = {
		"My word to you is kept. An orc's word is the one thing nobody can take from us again.",
		"Promise kept. My people had a great deal taken from them once; never their word.",
	},
	["race.orc.quest_complete.w09.026"] = {
		"A wolf doesn't boast after the hunt. It eats, it rests, it hunts again. Good enough for me.",
		"Wolves never brag about a kill. They eat and move on. Orcs could learn from them, and the best ones have.",
	},
	["race.orc.quest_complete.w09.027"] = {
		"Good work makes for a good thirst. Where's the grog?",
		"That's earned me a mug of something strong. Who's pouring?",
	},
	["race.orc.quest_complete.w09.028"] = {
		"Strength grows the way the red rock of Durotar was carved: one hard day after another.",
		"Nobody turns strong in one afternoon. You stack days like this one until the pile can bear weight.",
	},
	["race.orc.quest_progress.w09.001"] = {
		"That's everything they asked. Now the long walk to tell them, and an orc's legs don't mind it.",
		"All of it, gathered and done. The road to the one who asked is the easy part.",
		"Nothing left to do out here. The rest is carrying the news, and I carry well.",
	},
	["race.orc.quest_progress.w09.002"] = {
		"Some of it. Not all. Orcs don't stop at some.",
		"Part done. The rest is hiding from me, and it won't hide long.",
		"Not finished. Fine. I wasn't tired yet anyway.",
	},
	["race.orc.quest_progress.w09.003"] = {
		"Some way along. A wolf on a trail doesn't count the steps behind it, only the scent ahead.",
		"Not there yet. Nose down and feet moving, like a wolf that has the scent.",
	},
	["race.orc.quest_progress.w09.004"] = {
		"gives a grunt of satisfaction: everything is in hand, and only the walk remains.",
		"squares {g:his|her} shoulders and turns toward whoever is waiting, without a wasted step.",
	},
	["race.orc.reputation_change.w09.001"] = {
		"A little more respect. Orcs earn it the slow way, with deeds, and it lasts the longer for it.",
		"They think better of me now. Good. An orc's name is built like a wall: heavy stone on heavy stone.",
		"Respect, earned and not begged. That's the only kind an orc should carry.",
	},
	["race.orc.rest_enter.w09.001"] = {
		"A place to stop. An orc rests the way a wolf does: one ear up, and sound asleep in between.",
		"Rest. I set my things down where I can reach them without looking. An old habit of a people who slept with one hand near a weapon.",
		"Time to sit. The elders say an orc who rests without shame fights without fear. I mean to rest very well.",
	},
	["race.orc.rest_enter.w09.002"] = {
		"A roof and a fire. Somebody else's bench, somebody else's walls, but the warmth is the same. I'll take it.",
		"Indoors. The stools are always too small for an orc, but the fire does not care whose people lit it.",
		"Four walls and a hearth. Orcs build theirs thicker, but these will do for now.",
	},
	["race.orc.rest_enter.w09.003"] = {
		"lowers {g:himself|herself} onto a seat with a long grunt, stretches out {g:his|her} legs, and lets the weight of the road come off at last.",
		"sets down {g:his|her} pack and sits, heavy and content, like a boulder that has finally rolled to the bottom of the hill.",
	},
]==])

NS:RegisterContextTexts("race:orc", "enUS", "base_dialogues", [==[
	["race.orc.npcd_flightmaster_bye.w09.001"] = {
		"Away you go. It's no wolf, but it runs on air, and it won't bite you for holding on.",
		"Hold on and let the beast do the work. Orcs always want to steer; this one steers itself.",
	},
	["race.orc.npcd_flightmaster_open.w09.001"] = {
		"Climb on. The beast takes orcs well; it knows a firm grip when it feels one.",
		"Up. And unclench your jaw; I can hear those tusks grinding from here.",
	},
	["race.orc.npcd_flightmaster_route.w09.001"] = {
		"Long, but straight. You'll see the land laid out like a war map; I'm told orcs enjoy that part.",
		"Not short. Orcs spend most of it glaring at the ground as if it owed them something. It doesn't, I checked.",
	},
	["race.orc.npcd_guard_bye.w09.001"] = {
		"Go. If you have to fight, fight clean, and bring your honor back with you whole.",
		"Strength to your arm. I'd wish you caution too, but orcs never pack any.",
	},
	["race.orc.npcd_guard_danger.w09.001"] = {
		"The danger for an orc isn't the fight; it's the fight pride won't let you walk away from. Pick them.",
		"Watch for anyone wearing the Burning Blade's mark. They'll smile at you like kin, right up until they don't.",
	},
	["race.orc.npcd_guard_directions.w09.001"] = {
		"You'd rather walk until you find it than ask twice, I know. So listen once: straight ahead, and look for the crowd.",
		"Follow the smell of the forge. Every orc I've pointed that way found what they were after along it.",
		"Plain directions for plain folk: the main road, then the first door with people outside it. You'll manage.",
	},
	["race.orc.npcd_guard_open.w09.001"] = {
		"An orc. Good; you'll say what you need without wrapping it in pretty words. Go on.",
		"You've the look of someone the Warchief would trust with a watch of their own. What's the trouble?",
		"Tusks, a straight back and a steady eye. I don't worry much when an orc walks up to me. What is it?",
	},
	["race.orc.npcd_innkeeper_bye.w09.001"] = {
		"Go with honor, as your people say. And come back hungry.",
		"Safe road. Leave some of the fighting for the others out there; orcs never seem to.",
		"Off with you, then. I'll keep the meat warm; orcs never stay away long from a good spit.",
	},
	["race.orc.npcd_innkeeper_news.w09.001"] = {
		"The talk is of the Burning Blade again, cultists in caves calling up things best left below. Bad news for every orc who put the old curse behind them.",
		"Word from the mountains: Rend Blackhand's lot in Blackrock Spire still call themselves the true Horde. Nobody at my tables believes it.",
		"Travelers from Alterac say the Frostwolves are still holding their valley against the Stormpike dwarves. Hard folk, the Frostwolves.",
	},
	["race.orc.npcd_innkeeper_open.w09.001"] = {
		"Strong drink and a straight answer, I'd guess. Orcs never ask for anything else. Sit down.",
		"Come in and knock the road dust off. There's meat on the spit and a stool that's held orcs before.",
	},
	["race.orc.npcd_innkeeper_open.w09.002"] = {
		"Mind the tusks on the lamp hook. Every orc I've served has rung it like a gong at least once.",
		"An orc who walks in without kicking the door. I like you already. Sit.",
	},
	["race.orc.npcd_innkeeper_rest.w09.001"] = {
		"Take the room with the hard floor and the heavy blanket. Orcs never sleep well on anything soft.",
		"There's a pallet against the back wall, near the warmth. Sleep with your weapon beside you if you must; orcs often do.",
	},
	["race.orc.npcd_innkeeper_sit.w09.001"] = {
		"Sit, and rest those shoulders. Orcs carry everything on them, even when there's nothing to carry.",
		"Good. An orc sitting by the hearth means a quiet room; nobody starts trouble with you watching.",
	},
	["race.orc.npcd_innkeeper_thanks.w09.001"] = {
		"Thanks from an orc: short, gruff, and meant. I'll take that over a speech any time.",
		"No need. You paid and you broke nothing; from your people, that's thanks enough.",
	},
	["race.orc.npcd_merchant_bye.w09.001"] = {
		"Good trading. No haggling, no complaints, coin on the counter: orcs keep my day short and pleasant.",
		"Farewell. That'll take a beating and come back for more, much like the one carrying it.",
		"Go well. And if it breaks, tell me to my face; I know orcs prefer it that way.",
	},
	["race.orc.npcd_merchant_news.w09.001"] = {
		"The Crossroads trade is heavy, the carters say. Every caravan wants an orc or two riding along with it.",
		"Wolf pelts are fetching a good price. Not that an orc would sell one, I know; I'm only saying.",
	},
	["race.orc.npcd_merchant_open.w09.001"] = {
		"Orcs tell me what they want and pay what it costs. I wish every customer did. What'll it be?",
		"Straight to it, then; your people don't browse. Name the thing and I'll fetch it.",
	},
	["race.orc.npcd_merchant_open.w09.002"] = {
		"Easy on the counter, it's old. Your people lean on things as if they mean to keep them.",
		"Look around. Orcs always want to feel the heft of a thing; just do your swinging outside, not between my shelves.",
	},
	["race.orc.npcd_merchant_thanks.w09.001"] = {
		"A thank-you from an orc. Rarer than good steel, and worth about as much.",
		"You're welcome. Your people say it once and mean it; I'll not ask you to say it twice.",
	},
	["race.orc.npcd_merchant_wares.w09.001"] = {
		"Heavy straps, thick hides, grease for whatever you swing. Things built for orc shoulders, mostly.",
		"Plain things that last: tough leather, rope, waterskins that won't crack in the heat. I've never sold an orc anything with tassels.",
	},
	["race.orc.npcd_trainer_open.w09.001"] = {
		"An orc. I won't have to teach you to stand your ground. I'll have to teach you when to give some of it up.",
		"Your people learn by doing and by getting hit. Good. We'll have plenty of both.",
	},
]==])
