-- English texts for the interlocutor and place phrases (step S6c, extended in S7). The rules live in
-- Data/RegistryContext.lua. Narrator lines are emotes: they start in lower case, because the game puts the
-- character's name first. NPC voice lines are spoken by the NPC in the first person and stay private.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:AddTexts("enUS", {
	-- NPCs: role and character
	["ctx.npc.innkeeper"] = {
		"A fire, a bench, someone who only asks whether you're hungry. Sometimes that's all it takes.",
		"Inns are the only homes that open the door without asking where you come from.",
	},
	["ctx.npc.innkeeper.jovial"] = {
		"returns {other}'s grin: in some inns cheer is served before the ale.",
		"catches the good humor from behind the counter, and the first sip already tastes like a holiday.",
	},
	["ctx.npc.innkeeper.gruff"] = {
		"Few words, a tankard set down hard on the counter. Warmth here is measured in deeds.",
		"No smiles, no small talk. Still, the sheets are clean and the door bolts properly.",
	},
	["ctx.npc.merchant"] = {
		"The merchant weighs you with a glance before weighing a single coin.",
		"A ready smile, and scales readier still.",
	},
	["ctx.npc.merchant.profit"] = {
		"watches {other} weigh every coin, and suspects being weighed in turn.",
		"notices that {other} never takes an eye off a customer's purse, not even mid-smile.",
		"keeps the purse firmly shut until the choice is made.",
	},
	["ctx.npc.trainer"] = {
		"Every master was once a pupil. Listen well: one day it will be your turn to teach.",
		"Every move you learn here, a thousand hands have practiced before yours.",
	},
	["ctx.npc.flightmaster"] = {
		"Wings ready, straps tight. The sky is a road without mud.",
		"Down there, the roads you wore thin on foot. From up high they'll look like loose thread.",
	},
	["ctx.npc.banker"] = {
		"Safe behind an iron door lies everything you don't need today. A strange sort of treasure.",
		"All you own, cut in two: what you carry, and what you forget you left here.",
	},
	["ctx.npc.questgiver"] = {
		"Go on. If I can be of help, I will.",
		"I'm listening. Start from the beginning.",
	},
	["ctx.npc.questgiver.duty"] = {
		"They speak of duty like someone who never had the luxury of choosing it.",
		"Straight back, tired voice: a load nobody ever offered to carry in their place.",
	},
	["ctx.npc.formal"] = {
		"listens to {other}, who picks every word with care, like a coin not to be wasted.",
		"answers with a small bow, matching all that ceremony step for step.",
	},
	["ctx.npc.cryptic"] = {
		"Half an answer, then another. Either it's a test, or there's something they'd rather not say.",
		"Every sentence is a door left ajar. What's behind it is anyone's guess.",
	},
	["ctx.npc.melancholic"] = {
		"There's a weariness in those eyes that no polite smile quite manages to hide.",
		"They speak quietly, like someone who stopped expecting answers a long time ago.",
	},
	["ctx.npc.cheerful"] = {
		"Some people lighten the whole day just by being where they are.",
		"A laugh that shows up before the greeting does. Hard not to return it.",
	},
	-- NPC voice: what the NPC might say to us (private, labeled "NPC")
	["ctx.npcv.innkeeper"] = {
		"Come in, come in, there's a wind out there. Still a spot by the fire.",
		"Bed and hot soup, if you're after them. Boots by the door, if you please.",
	},
	["ctx.npcv.innkeeper.gruff"] = {
		"Room or a drink. Pick one.",
		"Mud stays outside. Everything else gets paid up front.",
		"Not clean. Warm, though. Take it or leave it.",
	},
	["ctx.npcv.innkeeper.jovial"] = {
		"Ha! A new face! Sit, sit, the first laugh of the night is always the best one.",
		"Raining out there? Then in here we'll call it a feast day.",
		"You look like you've walked half the world. The big tankard, then!",
	},
	["ctx.npcv.innkeeper.warm"] = {
		"You've the look of someone who hasn't slept in days. Sit down, I'll bring something hot.",
		"Stay as long as you need. Nobody hurries you here.",
	},
	["ctx.npcv.merchant"] = {
		"Look all you like, touching's free. Breaking costs a little more.",
		"Good stock, fresh in. If you want something you don't see, just ask.",
	},
	["ctx.npcv.merchant.gruff"] = {
		"Buying or browsing? Browsing doesn't buy my supper.",
		"Price is the price. I don't haggle.",
		"Don't like it? Road's right there.",
	},
	["ctx.npcv.merchant.jovial"] = {
		"Welcome, welcome! I'm in a generous mood today. More or less.",
		"For you, an imaginary discount! The price stays put, but the smile's genuine.",
	},
	["ctx.npcv.guard"] = {
		"Quiet road, for now. Keep that blade sheathed and it'll stay quiet.",
		"Looking for trouble? Wrong road. Anything else, just ask.",
	},
	["ctx.npcv.guard.terse"] = {
		"Keep walking.",
		"No brawls. No fires. On you go.",
		"I've got my eye on you. Nothing personal.",
	},
	["ctx.npcv.guard.formal"] = {
		"Good day to you. Travel with care, and mind the laws of these lands.",
		"You are welcome here, so long as the peace of this place is kept.",
	},
	["ctx.npcv.banker"] = {
		"Deposit or withdrawal? And count it twice before you leave.",
		"Your things are safe with us. Safer than you'll be out there.",
	},
	["ctx.npcv.trainer"] = {
		"Back again? Good. Let's see what the road has taught you.",
		"Every lesson costs sweat. The one you skip costs more.",
	},
	["ctx.npcv.trainer.gruff"] = {
		"Still standing? Then you learned something. Listen.",
		"Less talk. Show me what you can do.",
	},
	["ctx.npcv.flightmaster"] = {
		"Hold the straps tight and don't look down. Not the first few times, anyway.",
		"Fed not long ago, so in a fine mood. Up you get.",
		"Good wind today. You'll be there before you know it.",
	},
	["ctx.npcv.questgiver"] = {
		"You there! Yes, you. Have you a moment? I won't keep you long.",
		"I was hoping someone like you would come by. Please, hear me out.",
	},
	["ctx.npcv.questgiver.formal"] = {
		"Thank you for stopping. What I must ask of you is no small thing.",
		"Hear me, I beg you. I need someone I can trust.",
	},
	-- greetings by role, homeland and calling
	["ctx.greet.guard"] = {
		"Good watch to you. Are the roads quiet tonight?",
		"All in order here? If you need a hand, just say so.",
	},
	["ctx.greet.leader"] = {
		"With respect. It isn't often one stands before someone who carries the weight of a whole people.",
		"An honor. I'll speak little and listen much.",
	},
	["ctx.greet.enemy"] = {
		"You won't understand a word, I know. But a greeting is still a greeting.",
		"Different tongues, same mud on our boots. Greetings.",
	},
	["ctx.greet.dwarf"] = {
		"Greetings. The mountains of Khaz Modan have sent you a long way.",
		"Well met! I'd wager you can tell good iron by eye alone.",
	},
	["ctx.greet.nightelf"] = {
		"May the moonlight keep you company along the road.",
		"Greetings. The northern woods taught you to walk without a sound, I see.",
	},
	["ctx.greet.gnome"] = {
		"Hello there! Explain how that contraption of yours works and the next round is on me.",
		"Hello! If you need a spare pair of hands to hold the bits, mine are free.",
	},
	["ctx.greet.orc"] = {
		"Greetings. Durotar's sun has left its mark on you, I see.",
		"Greetings. You walk like someone from red, dry country.",
	},
	["ctx.greet.tauren"] = {
		"May the Earth Mother walk at your side.",
		"Greetings. Mulgore's plains are far off, but the wind is the same.",
	},
	["ctx.greet.troll"] = {
		"Greetings, traveler from the islands. The sea has carried you a long way.",
		"Greetings. I'll bet this air feels far too cold to you.",
	},
	["ctx.greet.forsaken"] = {
		"Greetings. I won't ask what you left behind, if you don't ask me.",
		"Greetings. The roads are long for everyone, whoever you used to be.",
	},
	["ctx.greet.priest"] = {
		"One more blessing never hurts, does it?",
		"Greetings. If you've a kind word to spare tonight, I'll gladly take it.",
	},
	["ctx.greet.mage"] = {
		"Keep the sparks away from my cloak, will you?",
		"Greetings. I've always wanted to ask: do you carry every one of those books around?",
	},
	["ctx.greet.warrior"] = {
		"Fine blade. I hope I never see it pointed my way.",
		"Greetings. That steel has put in a few hard mornings, by the look of it.",
	},
	["ctx.greet.rogue"] = {
		"Footsteps without a sound. You only noticed them when they wanted to be noticed.",
		"Always keeps a wall at their back. A habit of the trade, maybe.",
	},
	["ctx.greet.hunter"] = {
		"Fine companion, that beast of yours. Sharper than half the people I know.",
		"Greetings. You clearly know tracks better than roads.",
	},
	["ctx.greet.paladin"] = {
		"Polished armor, steady gaze. May your cause be as sound as your steel.",
		"Greetings. May the Light keep your footing sure.",
	},
	["ctx.greet.druid"] = {
		"You smell of woods and rain. You've walked a long way from the roads.",
		"Greetings. You look like someone who talks to trees more often than to people.",
	},
	["ctx.greet.shaman"] = {
		"They say the elements listen to you. I hope they're in a good mood today.",
		"Greetings. They say shamans feel the rain coming before anyone else. True?",
	},
	["ctx.greet.warlock"] = {
		"Something in the air around them makes the hair on your arms stand up. Better not to ask.",
		"A faint whiff of brimstone. Some trades cling to you even when you stand still.",
	},
	-- recent actions
	["ctx.act.duel"] = {
		"A duel? Very well. But if I lose, blame the sun in my eyes.",
		"Accepted. Nothing below the belt, though, I've still got walking to do tomorrow.",
	},
	["ctx.act.duel.friend"] = {
		"A duel with you? Fine. I'll go easy on you, and you'll pretend you didn't notice.",
		"Ha! Name the stakes: the loser buys the next round.",
	},
	["ctx.act.duel.rival"] = {
		"At last. I have wanted to measure myself against you for a long time.",
		"Accepted. No tricks, no mercy; you would expect nothing less.",
	},
	["ctx.act.duel.enemy"] = {
		"A duel. I won't pretend I haven't been waiting for this.",
		"Draw your blade. There is nothing left between us that words could settle.",
	},
	["ctx.act.duel.wary"] = {
		"A challenge from someone I never trusted. Keep your eyes on the hands, not the face.",
		"Every instinct says it is a trap. And still, there is the blade in your hand, and the crowd watching.",
	},
	["ctx.act.duel.inner"] = {
		"A challenge thrown out like that, with no grudge behind it. Just to see who's quicker.",
		"Your pulse quickens before your hand has even found the hilt.",
	},
	["ctx.act.invite"] = {
		"An invitation? Gladly. Roads are shorter in company.",
		"Count me in. Tell me where we're headed and what I shouldn't hit.",
	},
	["ctx.act.emote"] = {
		"A gesture meant for you alone, in the middle of the crowd. Small things that stay with you.",
		"A nod from a stranger. Costs nothing, and still it warms.",
	},
	["ctx.act.emote.friend"] = {
		"returns {other}'s wave from afar, the way old friends do.",
		"answers the gesture with an open smile, no words needed.",
	},
	["ctx.act.trade"] = {
		"An honest trade is a small handshake between strangers.",
		"Goods for goods. People managed this long before anyone stamped a coin.",
	},
	["ctx.act.quest"] = {
		"Another task, another promise. The world is full of people waiting for someone like you.",
		"One more name on the list of people counting on you. It weighs, and it's a little pleasing too.",
	},
	["ctx.act.quest.gruff"] = {
		"Not even a thank-you in advance. Fine: maybe it'll come once the job is done.",
		"A grunt and an order. The thanks, if it ever comes, will be shorter still.",
	},
	["ctx.battle.ally"] = {
		"You're not alone! We hold the line together!",
		"Shoulder to shoulder! Don't give an inch!",
	},
	["ctx.battle.player"] = {
		"A person, not a beast. You will remember what happens now.",
		"A face, a voice, maybe someone waiting for them somewhere. Don't think about it now.",
	},
	["ctx.victory.ally"] = {
		"Thanks for the hand. Without you this would have ended worse.",
		"Good work, truly. I owe you a drink.",
	},
	-- places: arrival
	["ctx.zone.dungeon"] = {
		"The walls close in and the light grows thin. From here on, every step has a price.",
		"The air changes with your first step inside: colder, older, more watchful.",
	},
	["ctx.zone.dungeon.echo"] = {
		"leaves the noise of the world behind: in here there is only the echo of footsteps.",
		"lowers {g:his|her} voice without meaning to, as if the stones might be listening.",
	},
	["ctx.zone.dungeon.deep"] = {
		"Underground, time isn't counted in hours but in torches burned down.",
		"The deeper you go, the more sunlight sounds like a rumor.",
	},
	["ctx.zone.dungeon.undead"] = {
		"Someone lived here once. The silence they left still has the shape of their voices.",
		"A smell of turned earth and rotten cloth. Someone here didn't stay where they were buried.",
	},
	["ctx.zone.dungeon.fire"] = {
		"The air burns your throat. Whoever built this place wasn't thinking of guests.",
		"Sweat dries before it can even run. Lovely spot for an outing.",
	},
	["ctx.zone.dungeon.name"] = {
		"{instance}. We stay together and we all walk out, agreed?",
		"Torches lit, eyes open. In we go.",
	},
	["ctx.zone.dungeon.threshold"] = {
		"checks each buckle in turn, then stares down the first corridor.",
		"pauses on the threshold for a single breath before leaving the daylight behind.",
	},
	["ctx.zone.raid"] = {
		"takes a place among dozens of companions: many breaths, a single heartbeat.",
		"falls in with the long column of steel and cloaks advancing on the gate.",
	},
	["ctx.zone.raid.respect"] = {
		"You feel the weight of what awaits. It isn't fear: it's respect.",
		"So many voices around you, and your own breathing refuses to settle.",
	},
	["ctx.zone.raid.dragon"] = {
		"Vast wings, somewhere in the dark. The heat arrives before the roar.",
		"Scales shed on the rock, broad as shields. Best not to wonder how long ago.",
	},
	["ctx.zone.raid.count"] = {
		"Count off. I want to hear every name again on the way out.",
		"Potions, bandages, steady nerves. Short on any of those? Speak now.",
	},
	["ctx.zone.bg"] = {
		"Take positions. No lone heroes.",
		"Eyes open, voices up. Call everything.",
	},
	["ctx.zone.bg.rules"] = {
		"Banners, horns, shouting. Even war has rules here.",
		"Fighting over a flag. Come to think of it, it always was.",
	},
	["ctx.zone.bg.name"] = {
		"tightens every strap and looks out over {instance}.",
		"settles the helm and fixes {g:his|her} eyes on the distant enemy line.",
	},
	["ctx.zone.bg.horn"] = {
		"hears a distant horn and tightens {g:his|her} grip.",
		"watches the banners snap in the wind across the field.",
	},
	["ctx.zone.arena"] = {
		"Sand, stands, no way out. Only the next move.",
		"The crowd roars, but it sounds far away. Just you, and whoever's across.",
	},
	["ctx.zone.arena.few"] = {
		"Few against few. No excuses.",
		"Ready. Here we go.",
	},
	["ctx.zone.arena.sand"] = {
		"tests the sand with the toe of a boot.",
		"rolls {g:his|her} shoulders as the stands grow loud.",
	},
	["ctx.zone.hostile"] = {
		"Lands that don't want you. Walk as if you had every right to be here.",
		"Every glance you meet could be a question. Don't give answers.",
	},
	["ctx.zone.hostile.hood"] = {
		"pulls the hood lower: the sentries here wear other colors.",
		"leaves the main road for a narrower trail through the brambles.",
	},
	["ctx.zone.contested"] = {
		"No one's land, or everyone's. Which is usually worse.",
		"Banners change hands here more often than the seasons turn.",
	},
	["ctx.zone.capital.friendly"] = {
		"Friendly walls, familiar voices. For a while you can lower your guard.",
		"Market chatter, the smell of fresh bread. Some things wait for you without even knowing it.",
	},
	["ctx.zone.capital.bed"] = {
		"At last a real bed, and a meal I didn't have to hunt myself.",
		"A bath first, then supper, and then nobody wakes me.",
	},
	["ctx.zone.capital.enemy"] = {
		"The enemy's heart beats all around you. Don't let it hear yours.",
		"Walls you've only ever seen on maps. Up close they're taller, and they're watching.",
	},
	["ctx.zone.capital.banners"] = {
		"walks beneath foreign banners, feeling every bit the intruder.",
		"drops {g:his|her} gaze as a patrol goes by, counting the steps to the nearest alley.",
	},
	["ctx.zone.capital.enemy.guards"] = {
		"Every guard who doesn't stop you is a small victory. Don't count them out loud.",
		"Breathe quietly. Here even the children can spot a stranger.",
	},
	["ctx.zone.sanctuary"] = {
		"Here weapons rest. A truce nobody signed, and yet everyone keeps.",
		"Even enemies lower their voices here. Strange, how little it takes.",
	},
	["ctx.zone.sacred"] = {
		"slows down without noticing: there's a stillness here that has nothing to do with the wind.",
		"lowers the hood unbidden, the way one does on the threshold of another's home.",
	},
	["ctx.zone.neutral"] = {
		"A town where everyone is welcome, as long as they pay. Honest, in its way.",
		"Here it's the color of your coin that counts, not the color of your banner.",
	},
	["ctx.zone.port"] = {
		"The smell of salt and wet rope. From here ships sail toward places you haven't imagined yet.",
		"Gulls, barrels, sailors swearing in three languages. Sooner or later, the whole world comes through here.",
	},
	["ctx.zone.rest"] = {
		"A lit fire, a free chair. The road can wait until tomorrow.",
		"The clink of tankards, a laugh from the back of the room. Here nobody asks anything of you.",
	},
	["ctx.zone.rest.cloak"] = {
		"shakes the road dust off at the door, eyes searching for a free bench.",
		"hangs the cloak near the fire and lets the warmth do the rest.",
	},
	-- places: battle and victory
	["ctx.battle.bg"] = {
		"Forward, together!",
		"Push! Don't stop now!",
	},
	["ctx.battle.bg.cover"] = {
		"Cover me!",
		"Need a hand over here!",
	},
	["ctx.battle.arena"] = {
		"Now. No hesitation!",
		"First mistake's theirs. Go!",
	},
	["ctx.battle.tank"] = {
		"Eyes on me, not them!",
		"Behind me! I've got them!",
	},
	["ctx.battle.healer"] = {
		"Count your companions' breaths. No one falls while you're still standing.",
		"A wound here, another there. Your hands already know where to go.",
	},
	["ctx.battle.hostile"] = {
		"Far from home. And they know it.",
		"Every path here works for them. Not for you.",
	},
	["ctx.victory.bg"] = {
		"Held! On to the next.",
		"Nice! Stay tight.",
	},
	["ctx.victory.arena"] = {
		"Well played. The next one will be harder.",
		"Done. A sip of water, then again.",
	},
	["ctx.victory.dungeon"] = {
		"One step deeper. No one left behind.",
		"One corridor fewer. The legs complain, but they hold.",
	},
	["ctx.victory.raid"] = {
		"Another step. The hall ahead is still long.",
		"One down. Save your breath for whatever comes next.",
	},
	-- end of a boss encounter
	["ctx.boss.win"] = {
		"{encounter} is down! Breathe, you've earned it.",
		"Down! Everyone in one piece? Sound off!",
	},
	["ctx.boss.win.hands"] = {
		"It's over. Only now do your hands start to shake.",
		"Your heart takes a while to realize it's allowed to slow down.",
	},
	["ctx.boss.win.raid"] = {
		"stays silent for a moment: the silence of those who held together.",
		"stands quite still as the companions' cheering rolls beneath the vaulted roof.",
	},
	["ctx.boss.win.still"] = {
		"lowers the weapon only once nothing in the hall is moving any more.",
		"looks down at {encounter} and finally lets out a held breath.",
	},
	["ctx.boss.wipe"] = {
		"Not this time. We get up, understand the mistake, come back.",
		"You fail, you learn. It still stings, but you learn.",
	},
	["ctx.boss.wipe.again"] = {
		"All right, all right. Again, and calmer this time.",
		"No panic. Let's go over it and try again.",
	},
	["ctx.boss.wipe.still"] = {
		"stares at the spot where it all went wrong, as if committing it to memory.",
		"drags a hand down {g:his|her} face as silence settles back over the hall.",
	},
	["faction.alliance.npc_meet.01"] = {
		"A guard of the Alliance. Different post, different armor, the same look in the eye: one of ours until proven otherwise.",
		"Whatever people this guard comes from, the eyes give me the nod I know: the quick, tired courtesy of our side.",
	},
	["faction.alliance.npc_meet.02"] = {
		"Gryphon or hippogryph, I'm not fussy. Just give me one that's eaten recently.",
		"Whatever you've got with wings and a decent temper. I'll pay extra for the temper.",
	},
	["faction.alliance.other_action.01"] = {
		"A duel between allies? Fine. Better we find each other's weak spots than let the Horde find them.",
		"Accepted. Bruise me now, so the real fights find me harder to bruise.",
	},
	["faction.horde.npc_meet.01"] = {
		"Orc, tauren, troll or Forsaken, a guard of the Horde gives me the same look: one of ours, so behave.",
		"The guard's gaze passes over me and moves on. On our side, that's the warmest welcome a guard knows how to give.",
	},
	["faction.horde.npc_meet.02"] = {
		"Wind rider or bat, I don't mind which. I'll be holding on with both hands either way.",
		"Whatever's flying today, give it a calm temper and give my hands a strong grip.",
	},
	["faction.horde.other_action.01"] = {
		"An invitation? Good. The Horde was never much for walking alone.",
		"Count me in. However small the band, it's still a Horde war band.",
	},
	["faction.alliance.npc_meet.w02.01"] = {
		"An innkeeper of the Alliance. Whatever the accent, the welcome sounds the same: sit, eat, pay later.",
		"Human, dwarf, gnome or elf, an Alliance innkeeper keeps one rule: no brawling indoors, and boots off the table.",
		"A friendly roof under a friendly banner. After the road, that's worth more than the bed.",
	},
	["faction.alliance.other_action.w02.01"] = {
		"An invitation from one of ours? Gladly. The roads are long, and the Alliance walks them better together.",
		"Glad to join you. Together we'll get further than either of us would alone.",
	},
	["faction.horde.npc_meet.w02.01"] = {
		"A Horde merchant. Haggling with one of your own is half the pleasure and none of the risk.",
		"Goods from Orgrimmar, Thunder Bluff, the Undercity... the Horde trades the way it fights: all together, and a little loudly.",
		"Coin passes from hand to hand and stays in the Horde. That's a bargain I can live with.",
	},
	["faction.horde.other_action.w02.01"] = {
		"A duel between comrades. Good. Better a bruise from a friend than a surprise from the Alliance.",
		"A friendly duel? Good. We sharpen each other now, and the Alliance gets a harder fight later.",
	},
	["encounter_end.w04.001"] = {
		"{encounter}, done. Somebody check the floor for anything shiny.",
		"That's {encounter} dealt with. Nobody touch anything until we've caught our breath.",
	},
	["encounter_end.w04.002"] = {
		"Everyone down, and everything quiet again. Get up. Count heads. Think.",
		"Down, all of us. The pride hurts worse than the rest. We go again.",
	},
	["faction.alliance.npc_meet.w10.001"] = {
		"The guest book on the counter: a dwarf's heavy scrawl, a gnome's tiny tidy print, an elf's long looping hand. The Alliance, signed in ink.",
		"Read down any Alliance inn's ledger and you'll find four peoples sleeping under one roof and complaining about the same draft.",
		"One inn, four kinds of snoring through the walls. Somebody once called it the Alliance's truest choir.",
	},
	["faction.alliance.npc_meet.w10.002"] = {
		"A room, a hot meal and the news from the fronts, in whatever order they come.",
		"Any word from Ashenvale or Arathi? I'll take the news with the stew, and the stew first.",
		"What's the talk among the soldiers? Who's winning, who's losing, who owes whom a drink?",
	},
	["faction.alliance.npc_meet.w10.003"] = {
		"A kaldorei keeping an inn for travelers of the whole Alliance. Ten thousand years of history, and here we all are, asking for more bread.",
		"The keeper moves without a sound and remembers every order. Beside {other}, humans, dwarves and gnomes all sound a little loud.",
	},
	["faction.alliance.npc_meet.w10.004"] = {
		"A gnomish house! Then the taps work, the chimney draws, and there's a device for everything. What does that one do?",
		"Something hot, please, and don't tell me how the oven works. I'd like to sleep easy.",
	},
	["faction.alliance.npc_meet.w10.005"] = {
		"A grunt, a key, a bowl slid across the counter. Gruff keepers are the same in every Alliance town, and I trust them more than the cheerful ones.",
		"No welcome, no small talk, just the bill. Alliance soldiers have been treated worse by their own generals.",
	},
	["faction.alliance.npc_meet.w10.006"] = {
		"Gnomish springs, dwarven steel, elven leather, human bread. An Alliance merchant's shelf is a map of who we are.",
		"Every crate on these shelves crossed half the Alliance to get here: by tram, by boat, by gryphon. Prices to match, naturally.",
		"Rations from Stormwind, rope from Ironforge, arrows fletched in Darnassus. Whoever says the Alliance agrees on nothing has never shopped here.",
	},
	["faction.alliance.npc_meet.w10.007"] = {
		"Is this the Alliance price or the goblin price? I can never tell, and I suspect that's the point.",
		"A discount for those who fight? No? Worth asking. The Alliance pays us in thanks, and thanks don't buy rope.",
	},
	["faction.alliance.npc_meet.w10.008"] = {
		"A gnomish stall with every item labeled in neat little letters, prices and all. The Alliance never had better clerks than the people it couldn't save a city for.",
		"Everything on this counter has a tag, and some tags have tags. The gnomes lost Gnomeregan and kept their bookkeeping; I know which I'd have saved too.",
	},
	["faction.alliance.npc_meet.w10.009"] = {
		"Quiet watch? Good. Keep it dull. Dull is what the rest of us are out there fighting for.",
		"All well on the wall? Then you're doing the hardest job in the Alliance: nothing, perfectly, for hours.",
		"Anything to report? No? Then the Alliance is winning, at least on this stretch of wall.",
	},
	["faction.alliance.npc_meet.w10.010"] = {
		"A dwarven guard, far from the mountain. Wherever the Alliance raises a wall, some dwarf has already tapped the mortar and grunted.",
		"Short, broad, armored to the eyebrows and going nowhere. If the Alliance had a crest for steadiness, this guard would be on it.",
	},
	["faction.alliance.npc_meet.w10.011"] = {
		"A Sentinel's eyes on me for exactly as long as it takes to decide. Then a nod. Allies, then; the elves don't waste a second look.",
		"The elven guard saw me long before I saw the guard. Among the Alliance's peoples, nobody keeps a watch quite like them.",
	},
	["faction.alliance.npc_meet.w10.012"] = {
		"Horde colors on that guard. I keep my hands where they can be seen and my feet ready to move.",
		"A guard of the Horde, and me in plain view. Words wouldn't help; we don't even share a language.",
	},
	["faction.alliance.npc_meet.w10.013"] = {
		"returns the guard's nod: the brief, unceremonious nod of two allies who will never learn each other's names.",
		"gives the guard an ally's nod, and gets one back, short and without fuss.",
	},
	["faction.alliance.npc_meet.w10.014"] = {
		"From up there the Alliance's lands look like patches on a cloak, with the Horde's in between. The beast doesn't care whose patch it crosses.",
		"Flight routes are the Alliance's real map: every roost a friend, every gap between them somebody else's country.",
		"Another roost, another tired beast, another keeper who has seen allies of every people turn green in the face.",
	},
	["faction.alliance.npc_meet.w10.015"] = {
		"A hippogryph, then. The elves swear they're gentler than gryphons; the dwarves swear the opposite. I'll swear at whichever one bucks.",
		"Elven roost, elven beast. Does it understand Common, or should I just smile at it?",
	},
	["faction.alliance.npc_meet.w10.016"] = {
		"The Alliance's teachers have been stealing from each other for years: a human drill, a dwarf's patience, an elf's old tricks. I'll take whatever ended up in this lesson.",
		"In every Alliance lesson there's something one people learned from another. Nobody admits it, and everybody's better for it.",
	},
	["faction.alliance.npc_meet.w10.017"] = {
		"Teach me what works against the Horde, and then whatever works against everything else.",
		"Whatever you've got. The Horde isn't waiting, and neither are the dead up north.",
	},
	["faction.alliance.npc_meet.w10.018"] = {
		"Another ally asking for a hand. The Alliance's real treaties are written like this: one favor at a time, between people who'll never meet a king.",
		"Kings sign the pacts. The rest of the Alliance is held together by errands like this one, done well by strangers.",
		"Someone of our side needs help. That's reason enough; the details are just directions.",
	},
	["faction.alliance.npc_meet.w10.019"] = {
		"If it helps our side, count me in. If it only helps you, count me in anyway, but tell me which it is.",
		"Trouble? Good. I mean, not good. I mean: tell me where, and we'll see what the Alliance can do about it.",
	},
	["faction.alliance.npc_meet.w10.020"] = {
		"Coin struck by dwarves, counted by gnomes, spent by humans, and watched by elves with polite amazement. The Alliance's whole economy in one vault.",
		"Every bank of the Alliance holds treasure from four peoples, and each of those peoples thinks the others count wrong.",
		"Savings sealed behind dwarven locks, recorded in a gnomish hand. If the Alliance ever falls, the vault will be the last thing standing.",
	},
	["faction.alliance.npc_meet.w10.021"] = {
		"Ordinary folk of the Alliance about their day: bread to buy, a child to scold, a roof to mend. This is what all the banners are for.",
		"Nobody here is a hero and nobody wants to be. Keeping it that way is most of what the Alliance's soldiers are for.",
	},
	["faction.alliance.npc_meet.w10.022"] = {
		"One of the Alliance's leaders, close enough to hear breathing. All the speeches I'd rehearsed, and not one word left.",
		"The one whose seal is on half the Alliance's orders, standing right there. Taller than the legend, or shorter; it's hard to tell with the knees shaking.",
	},
	["faction.alliance.other_action.w10.001"] = {
		"A trade between allies. Fair weight, no tricks; the goblins can keep the tricks.",
		"Coin stays in the Alliance, and so does the goodwill. Fair trade.",
		"Deal. If this goes badly, we'll blame the goblins, as is tradition.",
	},
	["faction.alliance.other_action.w10.002"] = {
		"Someone of the Horde gestures at me. Without a shared tongue, a bow and an insult look alarmingly alike.",
		"A sign in my direction from the Horde side. Greeting or challenge? Nobody in the Alliance ever taught me to read their hands.",
		"A gesture from the other side. I nod back, carefully, the way you'd nod at a bear that hasn't made up its mind.",
	},
	["faction.alliance.other_action.w10.003"] = {
		"returns {other}'s gesture with the easy warmth of allies nobody ever bothered to introduce.",
		"answers the gesture in kind: one ally to another, no names needed.",
	},
	["faction.alliance.other_action.w10.004"] = {
		"Another errand for the Alliance. Kings sign treaties; people like me run the errands that keep them standing.",
		"One more task under our banner. Small, probably. The Alliance is mostly small tasks done by people who didn't have to.",
		"A request from one of ours. I'll do it properly; somebody's opinion of the whole Alliance may hang on it.",
	},
	["faction.alliance.other_action.w10.005"] = {
		"A duel between friends of the Alliance. Loser carries the winner's pack to the next camp.",
		"Fine, but go easy. The Horde will want what's left of me later.",
	},
	["faction.horde.npc_meet.w10.001"] = {
		"Keep a sharp eye. The Alliance isn't the only thing that crosses a border uninvited.",
		"Hold steady. Half the Horde sleeps easier because of whoever stands where you stand.",
	},
	["faction.horde.npc_meet.w10.002"] = {
		"A Horde guard, spear grounded, eyes on the road. Whatever the people, the stance is the same: the Horde taught it to all of them.",
		"The guard's nod is curt and complete. Among the Horde that counts as a whole conversation.",
	},
	["faction.horde.npc_meet.w10.003"] = {
		"Yes, yes, I'm Horde. Stare any harder and you'll wear out your eyes.",
		"Same side. Save the scowl for whoever comes up the road next.",
	},
	["faction.horde.npc_meet.w10.004"] = {
		"An Alliance guard, and a long look across the gap between us. Neither of us is here to start the war again. Not today.",
		"Steel in Alliance colors, and eyes that already know which side I'm on. I keep walking; nothing else needs saying.",
	},
	["faction.horde.npc_meet.w10.005"] = {
		"Easy. I'm only passing through, and so is my temper.",
		"No need for the hand on the hilt. If the Horde wanted this place, it wouldn't send me alone.",
	},
	["faction.horde.npc_meet.w10.006"] = {
		"The Horde's sky roads run from the wind riders of Orgrimmar to the bats of Undercity. Whoever keeps the beasts fed keeps the Horde in one piece.",
		"A Horde flight master sorting riders with a glance. Every message, every wounded courier, every hurried order passes through hands like these.",
	},
	["faction.horde.npc_meet.w10.007"] = {
		"Fastest beast you've got. Somewhere the Horde needs one more pair of hands, and they're mine.",
		"Wherever the next Horde post is, take me there. I'll learn its name in the air.",
	},
	["faction.horde.npc_meet.w10.008"] = {
		"Good Horde goods? Then I'll pay a Horde price: fair, and without the speech.",
		"Show me what keeps a soldier on the road. The rest can stay on the shelf.",
		"Coin for goods, goods for the road, road for the Horde. Let's keep the chain short.",
	},
	["faction.horde.npc_meet.w10.009"] = {
		"Troll beads beside tauren leather beside Forsaken thread. A Horde merchant's shelf is the pact in miniature.",
		"The merchant prices everything in the same coin, whoever made it. In the Horde, that's what equality looks like.",
	},
	["faction.horde.npc_meet.w10.010"] = {
		"A Horde inn: the hearth is shared, the benches don't match, and somebody by the fire is always mending something.",
		"Whatever people keeps this inn, the rule is the same: anyone wearing the Horde's colors gets a place near the fire.",
		"Every Horde innkeeper seems to know which cups suit tusks, which stools hold a tauren and which corner the Forsaken prefer. Hospitality is a craft, and they've learned it four times over.",
	},
	["faction.horde.npc_meet.w10.011"] = {
		"Something hot and something strong, keeper. The Horde marches on both.",
		"A bed, a bowl, and news from the front, if you've got any. In that order or any other.",
	},
	["faction.horde.npc_meet.w10.012"] = {
		"Every Horde inn has a corner where the old soldiers sit. You learn more of the Horde's history there than from any chieftain.",
		"The innkeeper pours without asking where I'm from. In the Horde, my colors have already answered.",
	},
	["faction.horde.npc_meet.w10.013"] = {
		"A trainer of the Horde. Whatever I learn here, I'll use for people who aren't my own kin but are my own side. That still feels new.",
		"Every skill taught in a Horde hall is a little more strength for the pact. The trainer seems to know it, and teaches like it.",
	},
	["faction.horde.npc_meet.w10.014"] = {
		"Teach me something the Alliance won't see coming.",
		"I'm listening. The Horde needs me sharper, and so do I.",
	},
	["faction.horde.npc_meet.w10.015"] = {
		"Gold in a Horde vault. My valuables now sleep under the same roof as half the Horde's. That's one way to feel part of something.",
		"The banker counts without looking up. Whatever wars the Horde fights, somebody has to keep the ledgers straight.",
	},
	["faction.horde.npc_meet.w10.016"] = {
		"If it helps the Horde, I'll hear it. If it only helps you, I'll still hear it, but you're buying the next round.",
		"What does the Horde need? Say it straight and I'll carry it.",
		"Another job for the Horde? Good. Idle soldiers start quarrels; busy ones finish them.",
	},
	["faction.horde.npc_meet.w10.017"] = {
		"Someone of the Horde needs help and asks without ceremony. I like that about us: nobody begs, nobody is turned away.",
		"A Horde outpost always has more trouble than hands. {other} has just found a spare pair.",
	},
	["faction.horde.npc_meet.w10.018"] = {
		"Thrall. A Warchief who grew up among his enemies and still chose peace wherever he could find it. The Horde stands differently in his presence; so do I.",
		"The Warchief himself. Orcs, tauren, trolls and Forsaken all answer to this one voice. It must weigh more than any hammer.",
		"Thrall, son of Durotan. He carries the Doomhammer, and all four peoples of the Horde with it. I keep my words few.",
	},
	["faction.horde.npc_meet.w10.019"] = {
		"Cairne Bloodhoof. The Horde's oldest friend in Kalimdor, and its calmest voice. Standing before him I find I have nothing urgent to say.",
		"The High Chieftain of the tauren. When the Horde first came to these shores, it was his people who held out a hand. The Horde has never forgotten.",
	},
	["faction.horde.npc_meet.w10.020"] = {
		"Vol'jin. The Darkspear's shadow hunter, who kept the oath his father made to the Warchief. Few in the Horde honor a debt for as long as he has.",
		"Vol'jin of the Darkspear. Quiet, watchful and hard to read. The Horde is lucky to have him on its side, and the Horde knows it.",
	},
	["faction.horde.npc_meet.w10.021"] = {
		"Sylvanas Windrunner. The Horde's most uneasy ally, and perhaps its most determined. Whatever she wants, she wants it very much.",
		"The Banshee Queen. The Warchief welcomed her people; she welcomed the Warchief's protection. Nobody is quite sure which of them got the better bargain.",
		"Lady Sylvanas. Cold, sharp and impossible to ignore. The Horde keeps her close, the way you keep a blade you don't fully trust: within reach, edge turned away.",
	},
	["faction.horde.npc_meet.w10.022"] = {
		"steps aside to let one of the Horde's working folk pass under an enormous load, and answers the grunt of thanks with a nod.",
		"returns a tired nod from one of the Horde's working folk, the kind who never see a battlefield and keep every battlefield supplied.",
	},
	["faction.horde.npc_meet.w10.023"] = {
		"A cheerful face under Horde colors. The pact has hard days; somebody has to remember it has good ones too.",
		"{other} grins as if the Horde had just won something. Maybe it has, somewhere. I'll take the grin either way.",
	},
	["faction.horde.other_action.w10.001"] = {
		"A war band, then. The Horde is strongest when its peoples walk together, and so am I.",
		"I'll come. Small bands like this one are how the Horde was rebuilt, fight after fight.",
	},
	["faction.horde.other_action.w10.002"] = {
		"A trade between allies. Fair weights, no tricks; we save those for the Alliance.",
		"Let's swap. Whatever the Horde can't supply, we supply each other.",
	},
	["faction.horde.other_action.w10.003"] = {
		"And to you. A greeting between Horde folk is never wasted.",
		"Ha. Good to see you, under the same colors.",
	},
	["faction.horde.other_action.w10.004"] = {
		"answers the gesture with a closed fist raised to the chest, the salute every people of the Horde shares.",
		"returns the greeting with a short nod and a raised hand, Horde to Horde.",
	},
	["faction.horde.other_action.w10.005"] = {
		"A task taken. Somewhere down the line it'll make the Horde a little stronger, or a little less hungry.",
		"Another errand. The Horde was built out of errands like this one; I'll add mine to the pile.",
	},
	["faction.horde.other_action.w10.006"] = {
		"You want a bout? Good. Two allies trading blows, and the Horde comes out sharper for it.",
		"Gladly. Win or lose, we walk back to the fire together.",
	},
	["faction.horde.other_action.w10.007"] = {
		"A rival's challenge, under the same banner. I'll fight it fair and still beat you.",
		"You again. Fine. Same banner or not, I've been waiting for this.",
	},
	["npc_meet.w14.guide.001"] = {
		"Stand where I can see you. I teach better when I can watch your hands.",
		"Come closer. Half of teaching is watching, and I can't watch you properly from over there.",
		"In front of me, not beside. I need to see what you're doing wrong before you do.",
	},
	["npc_meet.w14.guide.002"] = {
		"Ask me anything. I may not answer, but I'll enjoy watching you work it out.",
		"Questions are welcome. Answers cost effort, and the effort is yours.",
		"Curious pupils are my favorite kind. Exhausting, but my favorite.",
	},
	["npc_meet.w14.guide.003"] = {
		"Make your mistakes here, in front of me. They're cheaper here than anywhere else.",
		"I'd rather see you get it wrong ten times here than once where it matters.",
		"Go ahead and fumble. That's what this corner of the world is for.",
	},
	["npc_meet.w14.guide.004"] = {
		"Teaching never wears thin. Every pupil gets stuck in a slightly different place.",
		"I learn something from every pupil. Usually patience.",
		"Teaching keeps a body honest. You can't fake a thing you have to explain.",
	},
	["npc_meet.w14.guide.005"] = {
		"Tell me what you're after, and I'll tell you whether you're ready for it.",
		"What'll it be? Name it, and I'll see if your hands agree with your ambitions.",
		"So. What's it to be? Say it out loud; it helps.",
	},
	["npc_meet.w14.guide.006"] = {
		"Knowing a thing and doing it are two different animals. I only teach the first; the second is on you.",
		"I can show you how it's done. The practicing is the part nobody can sell you.",
		"The lesson takes a moment. Making it yours takes as long as it takes.",
	},
	["npc_meet.w14.guide.007"] = {
		"What I know was handed to me, and I hand it on. That's the whole bargain, and it was old long before I was.",
		"Someone patient taught me this once. The least I can do is pass the patience along with it.",
		"Nobody owns what I teach. I only keep it safe for the next one who asks.",
	},
	["npc_meet.w14.guide.008"] = {
		"No rushing. A lesson swallowed whole comes back up at the worst moment.",
		"Slowly. Chew on it. Hurried learning sits badly.",
		"Small bites. I've seen too many pupils choke on the whole meal.",
	},
	["npc_meet.w14.guide.009"] = {
		"Lessons aren't free, I'm afraid. Ignorance is, but look where it gets people.",
		"Yes, there's a fee. Think of it as paying for the mistakes you won't make.",
		"Every coin you spend here, you'll earn back by not doing something foolish.",
	},
	["npc_meet.w14.guide.010"] = {
		"I watch how pupils stand before I watch what they do. You can tell a lot from how someone waits.",
		"Even the way you came over told me something. Don't worry: mostly good things.",
	},
	["npc_meet.w14.guide.011"] = {
		"Pupils come and go. There's always room for one more who means it.",
		"Plenty of people want to learn. Fewer want to practice. Which are you?",
		"I don't care how quickly you learn. I care whether you keep at it.",
	},
	["npc_meet.w14.guide.012"] = {
		"Past all the practice there's a moment when it simply comes to you. I can't give you that moment, only the way to it.",
		"Mastery isn't a gift I can hand over. It's a habit you build, and I'll show you where to lay the first stone.",
	},
	["npc_meet.w14.guide.013"] = {
		"If you forget something, come and ask. Pretending to remember costs far more.",
		"Asking twice is no shame. Guessing wrong in a hurry is.",
		"Write it down if you must. Memory makes a poor storeroom for a busy head.",
	},
	["npc_meet.w14.guide.014"] = {
		"Being watched by someone who knows better: the oldest kind of nerves there is.",
		"Funny how a teacher's eyes make my hands forget everything they knew a moment ago.",
		"A teacher's silence is worse than any scolding. I'd rather be told.",
	},
	["npc_meet.w14.guide.015"] = {
		"Listen, nod, repeat it in my head. Then hope some of it survives the walk out.",
		"I'll understand all of it while {other} talks, and about half once I try it myself.",
		"Every lesson sounds simple while someone else is doing it.",
	},
	["npc_meet.w14.guide.016"] = {
		"Whatever I think I know, there's someone who knows it better and doesn't mind saying so. Good.",
		"It does me good to be reminded that I'm unfinished. Everyone is, but it slips the mind.",
	},
	["npc_meet.w14.guide.017"] = {
		"Coin for knowledge. Of all the trades I make, this one never feels like a loss.",
		"Paying to be taught feels odd. Less odd than paying for my own mistakes later on.",
	},
	["npc_meet.w14.guide.018"] = {
		"Teachers stay put while pupils walk off into the world. I wonder how many {other} has watched leave and never heard from again.",
		"Every teacher must keep a quiet tally of the pupils who were never seen again. I'd rather not end up on it.",
	},
	["npc_meet.w14.guide.019"] = {
		"Pride wants to say I already know this. Pride also never learned anything.",
		"The hard part isn't the lesson. It's admitting I need one.",
		"Admitting I don't know is the real price of a lesson. The coin is the easy part.",
	},
	["npc_meet.w14.guide.020"] = {
		"Each thing learned is one less thing that can go wrong out there. That's reason enough.",
		"Sooner or later, something learned here will be the only thing between me and a bad end. I'll be grateful then.",
	},
	["npc_meet.w14.guide.021"] = {
		"{other} must have said these words a thousand times, and still says them as if they matter. They do.",
		"Same lesson, a thousand pupils, and no sign of boredom. That's its own kind of skill.",
	},
	["npc_meet.w14.guide.022"] = {
		"A good correction stings for a moment and helps for years.",
		"Being corrected is a gift with sharp edges. I'll take it anyway.",
	},
	["npc_meet.w14.guide.023"] = {
		"straightens a little under the trainer's gaze, the way pupils everywhere seem to.",
		"squares {g:his|her} shoulders before the lesson starts, as if about to be measured for it.",
	},
	["npc_meet.w14.guide.024"] = {
		"listens closely, nodding, and now and then repeats a point quietly to {g:himself|herself}.",
		"follows every word with a frown of concentration, as though the lesson might run off if left unwatched.",
	},
	["npc_meet.w14.guide.025"] = {
		"tries the movement once with empty hands, slowly, then looks up to see whether it was right.",
		"copies the gesture just shown, a little clumsily, and does it again before anyone can comment.",
	},
	["npc_meet.w14.guide.026"] = {
		"waits a respectful pace away until {other} looks up.",
		"lingers at a polite distance, hands clasped, until the lesson is offered.",
	},
	["npc_meet.w14.guide.027"] = {
		"counts out the fee carefully, and seems to weigh each coin against what it will buy.",
		"sets the coins down one by one, with the air of someone paying for something that will last.",
	},
	["npc_meet.w14.guide.028"] = {
		"Teach me whatever I'm ready for. I'll worry about the rest.",
		"Whatever you think I can handle. And maybe one thing I can't, quite.",
	},
	["npc_meet.w14.guide.029"] = {
		"Go on, then. Show me how it should look, and I'll show you how it actually does.",
		"Be honest with me. I'd rather hear it from you than learn it the hard way.",
		"Show me slowly. Then show me again, slower.",
	},
	["npc_meet.w14.guide.030"] = {
		"I'm here to learn. Teach me well, and I'll put it to good use.",
		"Your knowledge, my effort. I'd call that a fair trade.",
	},
	["npc_meet.w14.guide.031"] = {
		"Ah, good. You're exactly who I was hoping to see.",
		"There you are. I was starting to think nobody would stop by.",
		"Good, good. Just the person I needed.",
	},
	["npc_meet.w14.guide.032"] = {
		"Asking strangers for help never gets easier. Thanking them is the part I like.",
		"Needing help is humbling. Getting it is something else entirely.",
		"Help is hard to ask for and sweet to receive. Either way, it's good to see you.",
	},
	["npc_meet.w14.guide.033"] = {
		"My list of troubles grows faster than I can cross things off. Let's talk.",
		"Problems don't wait in line, I'm afraid. Can you spare me a moment?",
		"So much to see to, so few willing hands. You're a pleasant sight.",
	},
	["npc_meet.w14.guide.034"] = {
		"I've a nose for people who finish what they start. Mine's twitching.",
		"Some people make promises and some keep them. I can usually tell the two apart.",
	},
	["npc_meet.w14.guide.035"] = {
		"Words first, then deeds. That's how anything gets done around me.",
		"Talk is cheap, I know. But everything worth doing starts and ends with a little of it.",
	},
	["npc_meet.w14.guide.036"] = {
		"Every bit of help counts. You'd be surprised how far one pair of hands can carry things.",
		"One person willing to help is worth ten who only sympathize.",
		"Big troubles are just small ones that piled up. Every bit you take on helps.",
	},
	["npc_meet.w14.guide.037"] = {
		"Let me look at you. Hmm. Steady enough, I'd say.",
		"I size people up for a living, more or less. You'll pass.",
		"You have the air of someone who doesn't give up halfway. I hope I'm right.",
	},
	["npc_meet.w14.guide.038"] = {
		"Everyone who comes by wants something. It's nice to meet someone who might give instead of ask.",
		"Most folk stop by to ask me things. You're the sort who gets things done. Refreshing.",
	},
	["npc_meet.w14.guide.039"] = {
		"Small troubles grow when nobody tends them. You know that as well as I do.",
		"Leave a small trouble alone long enough and it stops being small. Few seem to understand that.",
	},
	["npc_meet.w14.guide.040"] = {
		"You'll always find me here. Some folk put down roots in one spot, and are glad of those who don't.",
		"Travel was never for me; my place is here. That's why I need people who move.",
	},
	["npc_meet.w14.guide.041"] = {
		"I'll speak plainly with you, and I'll expect the same.",
		"No tricks, no fine print. Just someone who needs a hand and someone who has two.",
		"I'll tell you what I know and nothing I don't. That's the best I can offer anyone.",
	},
	["npc_meet.w14.guide.042"] = {
		"Folk like you are what keeps everything else running. I mean that.",
		"Without people willing to lend a hand, most of my worries would never leave my head.",
		"People forget how much a little help means. I don't.",
	},
	["npc_meet.w14.guide.043"] = {
		"Easy things I handle myself. The other kind is what this talk is for.",
		"I don't bother people with the simple stuff. You can take that as a compliment.",
	},
	["npc_meet.w14.guide.044"] = {
		"It does me good to deal with someone who doesn't flinch at trouble.",
		"You've no idea how restful it is to talk to someone who listens.",
		"A steady listener is rarer than you'd think. Thank you for that much, at least.",
	},
	["npc_meet.w14.guide.045"] = {
		"{other} has the look of someone with more troubles than hands.",
		"More worries than hands to carry them. I know that look.",
	},
	["npc_meet.w14.guide.046"] = {
		"Somebody asks, somebody answers. The world runs on that more than on kings.",
		"Not every deed ends up in a song. Most of them end with a nod and a word of thanks.",
	},
	["npc_meet.w14.guide.047"] = {
		"Everyone who needs help thinks theirs is the most urgent. Sometimes they're even right.",
		"Urgent, of course. It's always urgent. Now and then it truly is.",
		"Every trouble looks small from outside. I'll try to see this one from inside.",
	},
	["npc_meet.w14.guide.048"] = {
		"Strange, to be trusted by someone who knows nothing about me but that I stopped.",
		"{other} trusts me on very little evidence. I'd like to deserve it.",
	},
	["npc_meet.w14.guide.049"] = {
		"Listen to the whole thing. The detail that matters is always the one mumbled at the end.",
		"People tell you the important part last, as if embarrassed by it. Pay attention.",
	},
	["npc_meet.w14.guide.050"] = {
		"Help given is never quite lost. It goes around and comes back in odd shapes.",
		"Every favor is a seed. I rarely see what grows, but something does.",
	},
	["npc_meet.w14.guide.051"] = {
		"Everyone has a little errand. Put them all end to end and they'd circle the world twice.",
		"Sometimes it feels as if half the world needs a hand, and the other half is me.",
	},
	["npc_meet.w14.guide.052"] = {
		"A promise weighs nothing when it's made and a great deal afterward. Best to remember that, either way.",
		"A word given is a kind of load. I try to pick up only what I can carry.",
	},
	["npc_meet.w14.guide.053"] = {
		"In a month I may not remember this face. The help will still have happened, though.",
		"These meetings are brief and easily forgotten. What gets done in between them isn't.",
	},
	["npc_meet.w14.guide.054"] = {
		"listens with head tilted, letting {other} come to the point unhurried.",
		"waits through the preamble without a sign of impatience.",
	},
	["npc_meet.w14.guide.055"] = {
		"nods slowly, as if filing every word somewhere safe.",
		"keeps quiet and attentive, the way people do when someone else's trouble is being laid out.",
	},
	["npc_meet.w14.guide.056"] = {
		"returns the look squarely, as one does when being sized up.",
		"bears the appraising look without fidgeting, and gives it back evenly.",
	},
	["npc_meet.w14.guide.057"] = {
		"listens politely to a story that begins much further back than strictly necessary.",
		"lets the long version run its course, saving questions for whenever the short one arrives.",
	},
	["npc_meet.w14.guide.058"] = {
		"Tell me plainly. I'll do the same.",
		"No need to dress it up. Just say it straight.",
		"Say what you need to say. I can take it.",
	},
	["npc_meet.w14.guide.059"] = {
		"Take your time. I'm in no hurry, whatever it is.",
		"Go at your own pace. I'm here.",
	},
	["npc_meet.w14.guide.060"] = {
		"You look like someone with a problem. Lucky for you, I'm someone with free hands.",
		"Something's on your mind. Out with it; I've got the time.",
	},
	["npc_meet.w14.guide.061"] = {
		"Mounts are rested and ready. Say the word.",
		"Rested, fed and impatient, every one of them. Much like their riders.",
		"Pick a route. The mounts are bored, and a bored mount is a grumpy one.",
	},
	["npc_meet.w14.guide.062"] = {
		"One rule up there: whatever you're holding, don't let go of it.",
		"Nobody's ever fallen off on my watch. Keep it that way for me, would you?",
		"Hands on the harness, eyes forward, and let the beast do the thinking.",
	},
	["npc_meet.w14.guide.063"] = {
		"Every route I keep is right here. Pick one: the mounts know the way better than you or I ever will.",
		"Point to where you're going and leave the rest to the beast. It's done this more often than you've laced your boots.",
	},
	["npc_meet.w14.guide.064"] = {
		"I spend my working life watching others leave. Somebody has to be the one who stays.",
		"Everyone who comes to me is on the way somewhere else. I'm the one place that never moves.",
		"Arrivals, departures, and me in the middle, forever waving.",
	},
	["npc_meet.w14.guide.065"] = {
		"Queasy? Fix your eyes ahead and think about something dull. Taxes work.",
		"Nervous flier? Count backward from a thousand. You'll land long before you reach one.",
		"If heights get to you, hum something. The mounts don't mind bad singing.",
	},
	["npc_meet.w14.guide.066"] = {
		"The fare's the fare. The mount doesn't care how important you are, and neither does the ledger.",
		"Pay up front, fly in comfort. Well, in something close to comfort.",
		"Coin first, then the saddle. No exceptions, not even for a charming smile.",
	},
	["npc_meet.w14.guide.067"] = {
		"Not everyone gets to see the world from above. Never stop counting yourself lucky for it.",
		"From up there the whole world fits in one look. It's worth the fare for that alone.",
	},
	["npc_meet.w14.guide.068"] = {
		"I check every harness myself. Twice. Then once more, because fussing is my trade.",
		"Every buckle's been checked by my own hands. You can trust the straps; that's my promise.",
	},
	["npc_meet.w14.guide.069"] = {
		"Busy, busy. Mounts in, mounts out, and everyone in a hurry.",
		"You'd think the whole world had somewhere urgent to be. Maybe it has.",
	},
	["npc_meet.w14.guide.070"] = {
		"They're good beasts. Bad conversation, but good beasts.",
		"Talk to your mount if you like. It won't answer, but it listens better than most riders.",
		"Mine are the best-tempered in the trade. Don't tell them I said so; they'll get ideas.",
	},
	["npc_meet.w14.guide.071"] = {
		"Safe flight, traveler. The ground will be waiting when you set foot on it.",
		"May your landing be gentle and your legs remember how to walk.",
		"Fly well. And if you can't fly well, at least land well.",
	},
	["npc_meet.w14.guide.072"] = {
		"Trusting a beast I barely know with my life, for a handful of coin. Travel is a strange business.",
		"My whole life, strapped to something with opinions of its own. And I'm paying for the privilege.",
	},
	["npc_meet.w14.guide.073"] = {
		"{other} must know every route by heart, and never travels any of them.",
		"Strange trade, sending others off and staying behind. I don't think I could do it.",
	},
	["npc_meet.w14.guide.074"] = {
		"Long roads on foot, traded for a short while in the saddle. Part of me feels like a cheat.",
		"Feet earn the road; wings only borrow it. Borrowing is faster, though.",
	},
	["npc_meet.w14.guide.075"] = {
		"A little fear of flying is healthy. It's what makes people grip properly.",
		"My knees have opinions about this part. I've decided not to consult them.",
	},
	["npc_meet.w14.guide.076"] = {
		"All those routes, each one a different version of what comes next.",
		"Every route on offer is a door. I only get to walk through one.",
	},
	["npc_meet.w14.guide.077"] = {
		"The mounts barely glance at me. Riders come and go; they've seen plenty.",
		"To the beasts I'm just one more load. There's something restful in mattering so little.",
	},
	["npc_meet.w14.guide.078"] = {
		"Whatever's been gnawing at me will stay down here for a while. It can't follow where I'm going.",
		"Some troubles can't fly. That's half the reason to pay the fare.",
	},
	["npc_meet.w14.guide.079"] = {
		"glances over the waiting mounts, as if trying to guess which one will give the gentlest ride.",
		"eyes the mounts one by one, though the choice was never {g:his|hers} to make.",
	},
	["npc_meet.w14.guide.080"] = {
		"tugs at a pack strap, then at another, making sure nothing will come loose in the air.",
		"pats down every pocket before going near the mounts, one last inventory on the ground.",
	},
	["npc_meet.w14.guide.081"] = {
		"counts out the fare and hands it over without haggling; there's no bargaining with distance.",
		"pays the fare quietly, eyes already on the mounts.",
	},
	["npc_meet.w14.guide.082"] = {
		"studies the routes for a long moment, finger hovering, like someone choosing between doors.",
		"traces one route with a finger, then another, weighing distances only {g:he|she} can see.",
	},
	["npc_meet.w14.guide.083"] = {
		"Whichever's least grumpy, please. I'm not picky beyond that.",
		"Something steady, if you have it. I'll take calm over fast.",
		"The calmest you've got, please. I'll bring my own panic.",
	},
	["npc_meet.w14.guide.084"] = {
		"Keep the landing soft and I'll recommend you to everyone I meet.",
		"Get me there in one piece and I'll say good things about you.",
	},
	["npc_meet.w14.guide.085"] = {
		"Is the beast in a good mood? Asking for my nerves.",
		"Does it bite? No? Then it and I will get along fine.",
	},
	["npc_meet.w14.guide.086"] = {
		"People who serve travelers see a thousand faces and remember the rude ones. Better to be among the others.",
		"Courtesy costs nothing with folk who serve the road, and somehow it buys more than coin.",
	},
	["npc_meet.w14.guide.087"] = {
		"Everyone in this line of work has heard every question. I try to ask mine quickly.",
		"They must answer the same three questions a hundred times over. Patience is part of the job.",
	},
	["npc_meet.w14.guide.088"] = {
		"offers a word of greeting before getting down to business, as courtesy asks.",
		"pauses long enough for a proper greeting; rushing someone at their work never helps.",
	},
	["npc_meet.w14.guide.089"] = {
		"Nobody writes songs about the people who keep travelers going. Somebody should.",
		"Heroes get the stories; the people behind them get a nod, if they're lucky. I'll make it a good nod.",
	},
	["npc_meet.w14.guide.090"] = {
		"steps up and waits for a sign of attention, patient as a guest.",
		"comes to a stop at a polite distance and leaves the first word to whoever stands there.",
	},
	["npc_meet.w14.shop.001"] = {
		"Buying, selling, or just warming the counter? All three are allowed. Only one pays.",
		"Browse as long as you like. The prices won't move, but the company is pleasant.",
		"Look, ask, buy or sell. I charge for two of those.",
	},
	["npc_meet.w14.shop.002"] = {
		"Put it all on the counter. I've bought stranger things than whatever's in that pack.",
		"Empty the bag, let's see. Odds, ends, a few surprises: that's how the best deals start.",
		"Whatever you're carrying, I've a price for it. Maybe not the price you hoped.",
	},
	["npc_meet.w14.shop.003"] = {
		"Anything that needs mending, set it here. Dents I can fix. Bad habits cost extra.",
		"If anything you wear has a crack in it, leave it with me a moment.",
		"Bring me the worn pieces. A little work now saves a lot of cursing later.",
	},
	["npc_meet.w14.shop.004"] = {
		"Go ahead, make an offer. I enjoy a good laugh as much as anyone.",
		"You can haggle, and I'll listen politely. The price stays where it is.",
		"An offer? Splendid. I'll write it down so I can enjoy it later.",
	},
	["npc_meet.w14.shop.005"] = {
		"One moment, let me find the right page. Every sale goes in the book, even the small ones.",
		"Your name? No, never mind. In the ledger I only write 'good customer'. Let's keep it true.",
		"Every sale gets written down. My ledger has a longer memory than I do.",
	},
	["npc_meet.w14.shop.006"] = {
		"Supplies for the road? Start with what you'll miss most when it runs out.",
		"The dull things sell best: thread, salt, a spare strap. Nobody misses a trinket on the road; everybody misses salt.",
		"Before anything shiny, buy the dull things. They're what get you home.",
	},
	["npc_meet.w14.shop.007"] = {
		"The scales are honest. Check them yourself if you like; everybody does, sooner or later.",
		"Weights on the left, coins on the right. Nothing up my sleeves but my arms.",
		"Mind the scales: they're older than some kingdoms and twice as honest.",
	},
	["npc_meet.w14.shop.008"] = {
		"Sold is sold, mind. If you want it back later, it'll cost you more than I paid.",
		"Before you sell it, be sure. Things come back across this counter at a different price.",
		"Think before you sell. Buying it back is possible, just never cheap.",
	},
	["npc_meet.w14.shop.009"] = {
		"I don't ask where things come from. I only ask whether they're still in one piece.",
		"Where you found it is your business. What it's worth is mine.",
		"Found it, won it, dug it up: it all sells the same.",
	},
	["npc_meet.w14.shop.010"] = {
		"Everything here has a price, friend, except the advice. The advice is free and worth about that.",
		"Free advice, while you look: never buy the first thing you like. Unless it's from me.",
		"Advice costs nothing here. Everything else costs a little something.",
	},
	["npc_meet.w14.shop.011"] = {
		"Quiet stretch. Glad of a face that isn't trying to sell me something.",
		"First customer in a while who didn't start by complaining. Take all the time you want.",
		"Nice to see someone. The counter gets lonely between customers.",
	},
	["npc_meet.w14.shop.012"] = {
		"That everything? Think twice. People always remember the one thing three steps out the door.",
		"Anything else? Check the pack once more. The forgotten thing always comes to mind halfway down the road.",
		"Got everything? Count your pockets before you go; the counter can't follow you.",
	},
	["npc_meet.w14.shop.013"] = {
		"A fair price leaves both sides grumbling a little. Let the grumbling begin.",
		"Haggle away. Somebody out-talked me once. Not lately.",
	},
	["npc_meet.w14.shop.014"] = {
		"This lot came a long way to sit on my shelf. Show it some respect, or at least some coin.",
		"Everything on these shelves traveled to get here. The price includes the journey.",
		"Some of this came farther than you'd guess. Don't ask me from where; I only buy it.",
	},
	["npc_meet.w14.shop.015"] = {
		"Don't mind the mess. Everything's where I can find it, which is all that counts.",
		"It looks like chaos, I know. Ask for anything and watch how fast I find it.",
		"Excuse the clutter. There's a system. Only I know it, which is the point.",
	},
	["npc_meet.w14.shop.016"] = {
		"Coin first, goods after. I gave credit once. I'm still waiting, and so is my patience.",
		"No credit, sorry. The last one who asked swore to come straight back. Never saw them since.",
		"Payment up front, if you please. My memory for debts is excellent; other people's is not.",
	},
	["npc_meet.w14.shop.017"] = {
		"Take your time. The goods aren't going anywhere, and neither am I.",
		"No rush. I've stood behind this counter long enough to know hurry costs money.",
		"Look around. Prices are on the tags, and the tags don't bite.",
	},
	["npc_meet.w14.shop.018"] = {
		"Here to lighten the load? Lay it out, I'll make you an offer.",
		"Got things to sell? Put them in a row. I buy faster when I can see it all.",
		"Selling? Show me. I pay fair for the useful and fairly little for the rest.",
	},
	["npc_meet.w14.shop.019"] = {
		"Whatever you buy here, use it well. Goods that sit unused are the only bad bargain.",
		"Buy what you'll use. Things that only ride in a pack are good coin thrown away.",
		"Spend wisely, friend. Coin is only patience you've already paid for.",
	},
	["npc_meet.w14.shop.020"] = {
		"Everything at a stall is arranged to make me want the thing on the left. I'll look right first.",
		"Shops have a way of making the useless glitter. Eyes on the list.",
		"First rule at any counter: decide what I need before the merchant decides for me.",
	},
	["npc_meet.w14.shop.021"] = {
		"Everything I picked up along the way, reduced to a few coins. It weighed far more than it's worth.",
		"I hauled all this here for a handful of coins. Next time I'll be choosier about what I pick up.",
		"All that weight, and it comes to this. Still, lighter is lighter.",
	},
	["npc_meet.w14.shop.022"] = {
		"The trick is to look a little disappointed by everything. Merchants know the trick too.",
		"I'll pretend not to want it. The merchant will pretend to believe me. A small, polite play.",
	},
	["npc_meet.w14.shop.023"] = {
		"Sold it a moment ago, and already I can think of three uses for it.",
		"The moment the coin's in my palm, the thing I sold starts to look useful.",
	},
	["npc_meet.w14.shop.024"] = {
		"Without people like this behind a counter, every road would end in an empty pack.",
		"Someone carried all this here so I wouldn't have to. A counter is a road that came to me.",
	},
	["npc_meet.w14.shop.025"] = {
		"Mending costs coin. Not mending costs more, and at a worse moment.",
		"Cheaper to find a crack here, at the counter, than out on the road at the wrong time.",
	},
	["npc_meet.w14.shop.026"] = {
		"The merchant writes something in the ledger after each sale. I'd give a silver coin to know what it says about me.",
		"A line in a ledger: that's all I'll be here. Price, item, a little mark. Not the worst way to be remembered.",
	},
	["npc_meet.w14.shop.027"] = {
		"One thing. I'm here for one thing. The shelves have other ideas.",
		"A list in my head, and a merchant who knows exactly how to make it longer.",
		"Food, then mending, then whatever's left. In that order. Probably.",
	},
	["npc_meet.w14.shop.028"] = {
		"Counting coins under someone's eyes always makes me lose track at seven.",
		"I count twice. The merchant counts once and is right. There's a lesson there I'd rather not learn.",
		"Coins on the counter, eyes on the coins. Mine and the merchant's, watching the same small pile.",
	},
	["npc_meet.w14.shop.029"] = {
		"A merchant sees a thousand faces and remembers the ones that paid. Fair enough.",
		"To the one behind the counter I'm another pair of hands across the wood. There's a kind of freedom in that.",
	},
	["npc_meet.w14.shop.030"] = {
		"Every trade is a small truce: one side wants coin, the other wants goods, and nobody has to win.",
		"Buying and selling: the one contest where both sides can walk away pleased.",
	},
	["npc_meet.w14.shop.031"] = {
		"Spend a little, keep a little. Whatever comes next will want its share.",
		"Not everything. Leave something in the purse for whatever I haven't thought of.",
	},
	["npc_meet.w14.shop.032"] = {
		"lays out a row of odds and ends on the counter and waits for the verdict.",
		"empties the pack onto the counter, piece by piece, like someone settling an old account.",
	},
	["npc_meet.w14.shop.033"] = {
		"turns an item over twice, checks the price, and puts it back with a sigh.",
		"picks something up, weighs it in one hand, and sets it down exactly where it was.",
	},
	["npc_meet.w14.shop.034"] = {
		"counts the coins out slowly onto the counter, under the merchant's patient eye.",
		"slides the coins across the counter and keeps a finger on the last one a moment too long.",
	},
	["npc_meet.w14.shop.035"] = {
		"nods to {other} and begins the slow business of choosing.",
		"exchanges a few pleasantries over the counter before the talk turns to prices.",
	},
	["npc_meet.w14.shop.036"] = {
		"haggles a while, loses gracefully, and pays the first price after all.",
		"makes an offer, hears the counteroffer, and pays without another word, half amused.",
		"argues the price down by a single copper and looks unreasonably pleased about it.",
	},
	["npc_meet.w14.shop.037"] = {
		"sets a worn piece of gear on the counter and waits while it's looked over.",
		"hands over a piece of gear for mending and follows the work with interest.",
	},
	["npc_meet.w14.shop.038"] = {
		"What would you give me for all of this? Be kind. I carried it here myself.",
		"Make me an offer for the lot. Go on, surprise me.",
	},
	["npc_meet.w14.shop.039"] = {
		"Is that your best price, or your first one?",
		"That's the price for anyone, or the price for me?",
		"Half that, and I'll pretend I'm doing you a favor.",
	},
	["npc_meet.w14.shop.040"] = {
		"Just looking. Honestly. Well, mostly.",
		"I'm only here to browse. Don't look at me like that.",
	},
	["npc_meet.w14.shop.041"] = {
		"Can you mend this? It's done more than its share and it's starting to tell me so.",
		"Can this be fixed, or should I start saying goodbye to it?",
	},
	["npc_meet.w14.shop.042"] = {
		"Keep the change. No, wait, I'll need that. Sorry.",
		"Here, exact coin. I counted it twice, so it's probably wrong.",
	},
	["npc_meet.w14.shop.043"] = {
		"Whatever you've left here is exactly where you put it. Nobody touches what isn't theirs.",
		"What's yours stays yours. It's kept as if it were mine. Better, actually.",
		"Not a thing has moved since you left it. The vault is boring that way, and proud of it.",
	},
	["npc_meet.w14.shop.044"] = {
		"Sign here, and here, and once more there. The vault likes its paperwork.",
		"Name, then your mark. The vault opens for paperwork, not for smiles.",
		"Your mark, if you please. The locks don't care who you are, but the ledger does.",
	},
	["npc_meet.w14.shop.045"] = {
		"Need more room? Another slot can be arranged. For a price, naturally.",
		"Running short of space? The vault has more. Space, sadly, isn't free.",
		"More space means a bigger box, and bigger boxes cost bigger coins.",
	},
	["npc_meet.w14.shop.046"] = {
		"Keep only what you need on you. The rest is safer behind this door than on any road.",
		"Leave the heavy things here. You'll walk farther with less on your back.",
		"Travel light. Whatever you leave here won't get lost, stolen, or sat on.",
	},
	["npc_meet.w14.shop.047"] = {
		"I keep the keys. You keep the memory of why you kept all this. Fair division of labor.",
		"People leave the strangest things in the vault. I never ask. You'd be surprised how much I don't ask.",
	},
	["npc_meet.w14.shop.048"] = {
		"Discretion is the whole job. What's in your box is between you and the lock.",
		"I don't look inside. I only make sure nobody else does.",
		"Your secrets are as safe as your things. I couldn't tell anyone if I tried; I never looked.",
	},
	["npc_meet.w14.shop.049"] = {
		"Take your time. A vault is patient. So am I, as long as there's no queue.",
		"No need to hurry. Locks don't get bored, and neither do I. Much.",
	},
	["npc_meet.w14.shop.050"] = {
		"Trust is the only thing I can't store for you. That one you bring each time.",
		"I keep things safe. Remembering what they are is your half of the bargain.",
	},
	["npc_meet.w14.shop.051"] = {
		"Strange, owning things I can't carry. Half of me lives in a vault.",
		"A box behind a locked door, full of maybes: maybe I'll need it, maybe I'll come for it.",
	},
	["npc_meet.w14.shop.052"] = {
		"Things go into the vault to be forgotten. That's half the point of a vault.",
		"What I can't bring myself to throw away, I bring here. A bank is a drawer for indecision.",
	},
	["npc_meet.w14.shop.053"] = {
		"Handing my things to someone I barely know and calling it safe. Trust is a strange habit.",
		"I leave my things with someone whose name I hardly know. And somehow it works.",
	},
	["npc_meet.w14.shop.054"] = {
		"The vault doesn't care whether I come back. That's the comfort of it: it simply waits.",
		"Behind a heavy door, a few things of mine sit in the dark and wait. I find that oddly kind.",
	},
	["npc_meet.w14.shop.055"] = {
		"A banker who smiles is either very honest or very good at the job. Possibly both.",
		"The banker's face gives nothing away. I suppose that's the point.",
	},
	["npc_meet.w14.shop.056"] = {
		"hands over a bundle for safekeeping and watches it disappear into the vault.",
		"passes a few things across the counter and watches them carried off toward the locks.",
	},
	["npc_meet.w14.shop.057"] = {
		"waits as {other} unlocks the box, and leans in a little to see what's inside.",
		"stands at the banker's counter, quietly sorting what to keep close and what to leave behind.",
	},
	["npc_meet.w14.shop.058"] = {
		"Just checking it's all still there. Not that I doubt you.",
		"Only a look. I like to see my things now and then, like old friends.",
	},
	["npc_meet.w14.shop.059"] = {
		"Keep this safe for me. Don't ask why I'm keeping it; I don't know either.",
		"Put this somewhere safe, would you? I can't bear to sell it and I can't bear to carry it.",
	},
	["npc_meet.w14.shop.060"] = {
		"Want to call this place home? Say the word and it's done. Coming back is easier when you know the way.",
		"I can mark this inn as yours. Wherever you wander, you'll find the way back here quick enough.",
		"Shall I set you down as one of mine? Then this is where the road brings you back.",
	},
	["npc_meet.w14.shop.061"] = {
		"There's a pot on the fire and bread that isn't too old. Sit, if you've a mind to.",
		"Something to eat? It's simple, but it's hot, and there's plenty.",
		"Hungry? Never mind, eat anyway. Nobody leaves this inn thinner.",
	},
	["npc_meet.w14.shop.062"] = {
		"A room's ready if you want it. Clean sheets, and nobody asks your business.",
		"A bed's free, if you need one. The floor creaks; the bed, I promise, doesn't.",
		"Need a bed? Pick a corner. They're all softer than the road.",
	},
	["npc_meet.w14.shop.063"] = {
		"Sit a while. Whatever brought you in can wait the length of a meal.",
		"Pull up a chair. The rest of the world is all hurry; these chairs never learned the word.",
		"Sit down, sit down. Just watching you stand makes my own feet ache.",
	},
	["npc_meet.w14.shop.064"] = {
		"Everyone who stops here has a story. Keep yours, if you like. I hear plenty.",
		"You'd be amazed what people tell an innkeeper. You'd be more amazed what an innkeeper forgets.",
	},
	["npc_meet.w14.shop.065"] = {
		"The trade is simple: keep a place ready for people who come back.",
		"Go where you must. There'll be a place by the hearth when you're done.",
		"However far you go, a bowl and a bench stay waiting.",
	},
	["npc_meet.w14.shop.066"] = {
		"Only rule of the house: settle up before the brawl, not after.",
		"Pay for what you break, and if you break nothing, I'll remember your face kindly.",
		"Coin on the counter, tempers at the door, and nobody gets thrown out.",
	},
	["npc_meet.w14.shop.067"] = {
		"Rest is the cheapest thing I sell, and the one people skimp on most.",
		"Food, drink, a bed. Of the three, folk always skimp on the bed. Don't.",
		"A full belly, a quiet room, a few hours with nothing to do. Cheapest medicine I know.",
	},
	["npc_meet.w14.shop.068"] = {
		"What'll it be? Water, milk, or something with a bit more bite?",
		"Something to drink? There's the sensible stuff, and there's the good stuff.",
		"Something to wet the throat? Name it. If I haven't got it, I'll swear the last barrel just ran dry.",
	},
	["npc_meet.w14.shop.069"] = {
		"Whatever's weighing on you, set it down a while. I'll keep an eye on it.",
		"Troubles don't get a room. They can wait by the door until you're ready for them.",
	},
	["npc_meet.w14.shop.070"] = {
		"Every guest gets the same here: a seat, a bowl, and peace if they ask for it.",
		"Talk if you want, keep quiet if you'd rather. Either way, the soup's the same.",
		"No one has to be good company here. Quiet company will do.",
	},
	["npc_meet.w14.shop.071"] = {
		"The stew's the same as ever. Take that as a recommendation, not a warning.",
		"Cook's in a good mood, so the stew is edible. You picked your moment well.",
	},
	["npc_meet.w14.shop.072"] = {
		"Inns all smell a little alike: smoke, bread, damp wool. My shoulders drop before I've even sat down.",
		"That mix of old smoke and bread every inn seems to share. It works on me without fail.",
	},
	["npc_meet.w14.shop.073"] = {
		"Calling a place home for a while costs one word with the innkeeper. Easier than most homes.",
		"Home, for now, is wherever I tell the innkeeper it is. A light sort of root.",
	},
	["npc_meet.w14.shop.074"] = {
		"A real chair. Small mercies are the best kind.",
		"Somewhere to sit that wasn't put there by chance. Small comforts count double.",
	},
	["npc_meet.w14.shop.075"] = {
		"Innkeepers hear everything and repeat nothing. Or so they'd like you to believe.",
		"The innkeeper's eyes go to the door each time it opens. A habit of the trade, I'd guess.",
		"An innkeeper knows everyone's order and nobody's business. A rare kind of tact.",
	},
	["npc_meet.w14.shop.076"] = {
		"Any inn, anywhere, has a way of feeling like a return.",
		"Every inn is a little bit the same inn. That's the whole comfort of them.",
	},
	["npc_meet.w14.shop.077"] = {
		"Everything else wants something from me. At an inn, only the bill does.",
		"For the price of a meal, nobody needs me for a while. A bargain.",
	},
	["npc_meet.w14.shop.078"] = {
		"sets the pack down by the counter and lets {g:his|her} shoulders sag at last.",
		"finds a bench near the hearth and sits as if it were a small victory.",
	},
	["npc_meet.w14.shop.079"] = {
		"has {other} keep a place ready, and feels the arrangement settle like an anchor.",
		"lets {other} mark the inn as home, the way one ties a knot to find a path back.",
	},
	["npc_meet.w14.shop.080"] = {
		"lingers by the counter, letting the small sounds of the inn settle around {g:him|her}.",
		"stands a moment at the counter, taking in the comfort of the place before saying a word.",
	},
	["npc_meet.w14.shop.081"] = {
		"orders whatever's in the pot, without asking what it is.",
		"nods at whatever the innkeeper suggests; arguing over a meal feels like a waste of good sitting.",
	},
	["npc_meet.w14.shop.082"] = {
		"Whatever's in the pot, I'll have it. Surprise me.",
		"A seat and something warm in a bowl. That's the whole of my wish list.",
	},
	["npc_meet.w14.shop.083"] = {
		"Mark me down as one of yours. Places like this are good to come back to.",
		"Make this my home for now. I'll try to come back with all my pieces.",
	},
	["npc_meet.w14.shop.084"] = {
		"People who serve travelers learn to read them fast. I wonder what I read like.",
		"Someone whose work is dealing with passersby sees me for a moment, then the next one. A small, honest sort of meeting.",
	},
	["npc_meet.w14.shop.085"] = {
		"Thousands pass by them, and they still find a word for each. That's a skill nobody teaches.",
		"They must say the same few things a hundred times over. They still make them sound meant.",
	},
	["npc_meet.w14.shop.086"] = {
		"Every road is held together by people who stay put so others can keep moving.",
		"Those who stay in one place so travelers needn't carry everything: the world leans on them more than it admits.",
	},
	["npc_meet.w14.shop.087"] = {
		"offers a short nod of greeting, the kind travelers and those who serve them trade without thinking.",
		"greets {other} with a plain courtesy, the kind that costs nothing and opens most doors.",
	},
	["encounter_end.w15.after.001"] = {
		"How long did that take? It felt like an age and an instant, both at once.",
		"No idea how long that lasted. Long enough to change me a little.",
	},
	["encounter_end.w15.after.002"] = {
		"My ears are still full of the fight. The quiet will have to queue.",
		"Everything rings. The quiet is here; my ears haven't heard the news.",
		"There's a ringing that isn't from anything. It'll fade.",
	},
	["encounter_end.w15.after.003"] = {
		"stands still and lets the din drain slowly out of {g:his|her} head.",
		"waits, unmoving, for the noise in {g:his|her} head to settle.",
	},
	["encounter_end.w15.after.004"] = {
		"Winning doesn't feel the way the songs say. It feels like being tired and lucky.",
		"No trumpets. Just tired and lucky, and knowing it.",
	},
	["encounter_end.w15.after.005"] = {
		"watches the others laugh, and joins in a moment late.",
		"hears the others start to laugh and, after a beat, laughs with them.",
		"lets the others' relief wash over {g:him|her} before adding {g:his|her} own.",
	},
	["encounter_end.w15.after.006"] = {
		"Every fight ends. It's the one promise all of them keep.",
		"However long a fight runs, it ends. Remember that when it seems it won't.",
	},
	["encounter_end.w15.after.007"] = {
		"flexes stiff fingers one by one, as if counting what the fight cost.",
		"opens and closes {g:his|her} hands slowly, testing them like borrowed tools.",
	},
	["encounter_end.w15.after.008"] = {
		"Thirst, of all things. That's the first thing I notice.",
		"Thirsty. Sore. Pleased. In roughly that order.",
	},
	["encounter_end.w15.after.009"] = {
		"The details are going already. Soon I'll only remember that it ended.",
		"Half of it is a blur. The half I'll keep is the end.",
	},
	["encounter_end.w15.after.010"] = {
		"Listen to that. Nothing trying to hit anybody.",
		"Hear that? Nothing. Lovely, lovely nothing.",
		"No noise. Strange how loud that is.",
	},
	["encounter_end.w15.after.011"] = {
		"stands in the stillness after {encounter}, as the ones who win always have.",
		"lets the stillness close in, as it has around every victor since the first.",
	},
	["encounter_end.w15.after.012"] = {
		"Losing is quieter than winning. Nobody cheers, and nobody wants to speak first.",
		"No cheering. Just everyone waiting for someone else to say it.",
	},
	["encounter_end.w15.after.013"] = {
		"The fight keeps playing in my head, and I keep losing it.",
		"Round and round it goes, and it ends the same way each time.",
		"I keep running it back. The ending doesn't change.",
	},
	["encounter_end.w15.after.014"] = {
		"stays with the defeat a while, not hurrying past it.",
		"lets the loss sit, unhurried, the way one lets a wound be looked at.",
	},
	["encounter_end.w15.after.015"] = {
		"Being beaten is heavy. Heavier than any pack.",
		"Defeat weighs more than gear. You carry it differently, too.",
	},
	["encounter_end.w15.after.016"] = {
		"Every fight anyone ever won, someone lost first. This time it's my turn.",
		"Somebody always loses before the winning starts. Fine. Let it be me, for now.",
	},
	["encounter_end.w15.after.017"] = {
		"turns the last moments over and over, like a coin that won't land right.",
		"keeps going back over the fight, the way one worries at a loose tooth.",
	},
	["encounter_end.w15.after.018"] = {
		"Odd. The silence after losing sounds just like the silence after winning. It sits differently, that's all.",
		"The quiet doesn't care who won. Only I do.",
	},
	["encounter_end.w15.after.019"] = {
		"Take a moment, everyone. Words can wait.",
		"Nobody has to say anything. Not straight away.",
	},
	["encounter_end.w15.after.020"] = {
		"Too tired to be angry. The anger will come later, with interest.",
		"Too spent for fury. Give it time.",
		"Later I'll be angry. Right now I'm just empty.",
	},
	["encounter_end.w15.after.021"] = {
		"takes the loss quietly, the way one takes bad news half expected.",
		"receives the defeat like a letter whose contents {g:he|she} already knew.",
	},
	["encounter_end.w15.after.022"] = {
		"Nobody's fault and everybody's. That's how these go.",
		"Shared loss, shared blame. Fair's fair.",
	},
	["encounter_end.w15.after.023"] = {
		"That's how close the edge is. Closer than it looks from a safe distance.",
		"The edge was right there. I'd rather not know it so well.",
	},
	["encounter_end.w15.lost.001"] = {
		"That was educational. Painfully so.",
		"Lesson received. Bruises included, free of charge.",
		"Educational, in the worst way.",
	},
	["encounter_end.w15.lost.002"] = {
		"Something got past me. Find it before trying anything else.",
		"There was a mistake in there. Mine, maybe. Find it first.",
	},
	["encounter_end.w15.lost.003"] = {
		"Fine. {encounter} takes this one. Only this one.",
		"Keep it, then. Enjoy it. It's the last one you get.",
		"Your round. Don't get comfortable with it.",
	},
	["encounter_end.w15.lost.004"] = {
		"Nobody point fingers. First we work out what happened, then we point them.",
		"Blame later. Facts first.",
		"Before anyone blames anyone: what actually happened?",
	},
	["encounter_end.w15.lost.005"] = {
		"goes very quiet, like someone replaying every moment from the start.",
		"says nothing for a long while, eyes elsewhere, going back over it all.",
	},
	["encounter_end.w15.lost.006"] = {
		"mutters something unrepeatable in the direction of {encounter}.",
		"has a few choice words for the whole affair, none of them polite.",
	},
	["encounter_end.w15.lost.007"] = {
		"Defeat has a taste. Metal and ash. I'd rather not get used to it.",
		"Losing leaves something bitter behind the teeth. It doesn't wash out quickly.",
	},
	["encounter_end.w15.lost.008"] = {
		"Gather round. That was the rehearsal.",
		"Consider that the practice run. Now we know the steps.",
		"Think of it as scouting. Very thorough, very painful scouting.",
	},
	["encounter_end.w15.lost.009"] = {
		"It didn't fall apart all at once. A little, then all of it.",
		"One small slip, then another, then nothing left to hold.",
	},
	["encounter_end.w15.lost.010"] = {
		"Same plan, fewer mistakes. How hard can it be?",
		"Same idea as before, minus the parts that went wrong.",
		"Do it over, but do it right this time.",
	},
	["encounter_end.w15.lost.011"] = {
		"That was beyond me. For now. The 'for now' matters.",
		"Out of my reach, this time. Reaches grow.",
	},
	["encounter_end.w15.lost.012"] = {
		"inclines {g:his|her} head toward {encounter}, the way one concedes a better hand at cards.",
		"gives a small, grudging nod, the salute owed to whoever won the round.",
	},
	["encounter_end.w15.lost.013"] = {
		"Losing is learning with the volume turned up. I heard it. Next attempt, I answer.",
		"A beating is a lesson nobody signs up for. Fine. I was paying attention.",
	},
	["encounter_end.w15.lost.014"] = {
		"Noted. Filed. Next attempt.",
		"Fine. Understood. Once more, with care.",
		"Understood. Adjusting.",
	},
	["encounter_end.w15.lost.015"] = {
		"No shame in that. Plenty of anger, though.",
		"Not ashamed. Furious, a bit. Mostly furious.",
		"Embarrassed? No. Angry? Getting there.",
	},
	["encounter_end.w15.lost.016"] = {
		"If anyone saw what I did back there: no, you didn't.",
		"Whatever you saw me do, forget it. Please.",
		"Let's agree that moment never happened.",
	},
	["encounter_end.w15.lost.017"] = {
		"lets out a long, tired groan that says more than any speech.",
		"groans, long and heartfelt, at nobody in particular.",
	},
	["encounter_end.w15.lost.018"] = {
		"{encounter} won the fight. What happens next is mine to decide.",
		"The fight went how it went. What comes after is mine.",
	},
	["encounter_end.w15.lost.019"] = {
		"All that work together, undone in a handful of seconds.",
		"Everything we held together, gone in moments.",
	},
	["encounter_end.w15.lost.020"] = {
		"Talk me through it. Who saw what, and when?",
		"From the start, everyone. What did you see?",
	},
	["encounter_end.w15.lost.021"] = {
		"takes the defeat with a dignity that lasts almost three seconds.",
		"accepts the loss gracefully, then spoils it with one sharp, heartfelt word.",
		"nods slowly, as if agreeing with the defeat, then shakes {g:his|her} head.",
	},
	["encounter_end.w15.lost.022"] = {
		"Somewhere in that mess is the moment it slipped. Find it.",
		"There was one moment where it turned. I want it back, to look at it properly.",
	},
	["encounter_end.w15.lost.023"] = {
		"{encounter} hasn't seen the last of us.",
		"This one stays open. Count on it.",
		"We're not done here.",
	},
	["encounter_end.w15.lost.024"] = {
		"is left with the particular silence of a fight gone wrong.",
		"keeps very still in the hush that only a lost fight leaves behind.",
	},
	["encounter_end.w15.lost.025"] = {
		"So that's what happens when that happens. Useful to know. Awful to learn.",
		"Now I know what that does. I'd have preferred a book.",
	},
	["encounter_end.w15.lost.026"] = {
		"Defeat teaches what victory never bothers to.",
		"Defeat is the elder teacher. Listen to it.",
	},
	["encounter_end.w15.lost.027"] = {
		"At least we lost together. Very together.",
		"At least nobody can say we held back.",
	},
	["encounter_end.w15.won.001"] = {
		"Roll call. Answer with your name, or at least a groan.",
		"Sound off, all of you. Grumbling counts as present.",
		"Whoever isn't answering, someone go and check.",
	},
	["encounter_end.w15.won.002"] = {
		"clasps the nearest hand and holds it a moment longer than needed.",
		"grips the forearm of whoever stands closest, hard, and lets go without a word.",
	},
	["encounter_end.w15.won.003"] = {
		"laughs once, short and startled, as if the win caught {g:him|her} off guard.",
		"lets out a single bark of laughter, more surprise than triumph.",
		"breaks into a grin that refuses to be put away.",
	},
	["encounter_end.w15.won.004"] = {
		"Now for the truly dangerous part: deciding who gets what.",
		"The spoils, then. Try to stay friends through this bit.",
		"Loot. Remember, we're all very generous people.",
	},
	["encounter_end.w15.won.005"] = {
		"My kit took a beating. Kit can be mended.",
		"Dents, scuffs, a strap hanging by a thread. All of it fixable.",
	},
	["encounter_end.w15.won.006"] = {
		"A fight worth telling. I'll tell it badly, and often.",
		"That one goes in the stories. My version will be longer.",
		"I'll be telling this for a while. Some of it may even be true.",
	},
	["encounter_end.w15.won.007"] = {
		"{encounter}. One name I can stop carrying around.",
		"One less thing to chew on before sleep.",
	},
	["encounter_end.w15.won.008"] = {
		"Nobody say it was easy. Things listen.",
		"Don't call that easy. Something somewhere will take it personally.",
	},
	["encounter_end.w15.won.009"] = {
		"Did that work? It worked. Don't poke at it.",
		"It went right. All of it. I don't trust that, but I'll take it.",
		"That actually went well. Quick, before it notices.",
	},
	["encounter_end.w15.won.010"] = {
		"Exactly as planned. Roughly. Give or take everything.",
		"Textbook. Some pages torn out, but textbook.",
	},
	["encounter_end.w15.won.011"] = {
		"Let it be said: {encounter} was met, and answered.",
		"Whoever asks, I'll say it plainly: this one was won.",
	},
	["encounter_end.w15.won.012"] = {
		"Thank you. Every one of you. I mean it.",
		"I couldn't have done that alone. Thank you.",
		"My thanks. I owe each of you.",
	},
	["encounter_end.w15.won.013"] = {
		"Us, one. {encounter}, nothing. I'm keeping score.",
		"Put it on the tally: one for us.",
	},
	["encounter_end.w15.won.014"] = {
		"counts the faces nearby, then counts them again to be sure.",
		"looks from face to face, checking each one off without a word.",
	},
	["encounter_end.w15.won.015"] = {
		"My shoulders are finally coming down from around my ears.",
		"Unclench. Jaw, hands, the lot. It's over.",
		"Let the shoulders drop. Let the hands open. Done.",
	},
	["encounter_end.w15.won.016"] = {
		"raises a fist, and for once does not care who sees.",
		"lifts a clenched fist high, the oldest gesture there is.",
	},
	["encounter_end.w15.won.017"] = {
		"Whatever the bards make of this, they'll get it wrong.",
		"Someone will sing about this one day, and nobody in the song will look tired.",
	},
	["encounter_end.w15.won.018"] = {
		"Settled. Good.",
		"Done with that one. What's next?",
		"Good. That's one.",
	},
	["encounter_end.w15.won.019"] = {
		"Patch up, drink something, check your gear. Then we talk.",
		"Mend first, celebrate second. Who needs tending?",
	},
	["encounter_end.w15.won.020"] = {
		"pats {g:himself|herself} down for missing parts and seems mildly surprised to find none.",
		"takes a quick inventory of limbs. All present, apparently.",
		"checks {g:his|her} arms, then {g:his|her} legs, then grins.",
	},
	["encounter_end.w15.won.021"] = {
		"Let those who were there remember it. That's monument enough.",
		"No one needs to carve this anywhere. It's carved in me.",
	},
	["encounter_end.w15.won.022"] = {
		"Luck played its part. I'll thank it quietly and not count on it.",
		"Some of that was skill. Some of it wasn't. I know which part to practice.",
	},
	["encounter_end.w15.won.023"] = {
		"Someone, somewhere, rests easier for this and will never learn why.",
		"People I'll never meet are a little safer now. They won't know. That's fine.",
	},
	["encounter_end.w15.won.024"] = {
		"Ha! Answered, and then some!",
		"That's for every bruise it took to get here!",
		"And that is how it's done!",
	},
	["encounter_end.w15.won.025"] = {
		"Anyone who blinked missed the best bit. Which was mine, obviously.",
		"Did everyone see that? Tell me someone saw that.",
		"Somebody write that down before I start improving it.",
	},
	["encounter_end.w15.won.026"] = {
		"sits down right where {g:he|she} stands and lets the others do the cheering.",
		"drops onto the nearest flat surface and waves the celebrations on without getting up.",
	},
	["encounter_end.w15.won.027"] = {
		"{encounter} ran into someone more stubborn. That's the whole story.",
		"Stubbornness: still undefeated.",
	},
	["other_action.w15.duel.001"] = {
		"A challenge, out of nowhere. Some people say hello; some people want to know who ends up on the ground first.",
		"Nobody challenges someone they find boring. I'll take it as a compliment, whatever I answer.",
	},
	["other_action.w15.duel.002"] = {
		"You want to test me? Bold of you. Or just bored.",
		"A duel. Give me a moment to work out whether luck is on my side.",
		"Is this a challenge, or a very formal way of asking for a bruise?",
	},
	["other_action.w15.duel.003"] = {
		"Duels ask a small, clean question. No grudge in it, no prize, only an answer.",
		"Strange how one challenge sharpens everything at once: the eyes, the hands, the quiet around them.",
	},
	["other_action.w15.duel.004"] = {
		"rolls {g:his|her} shoulders at the challenge, weighing it like a coin of uncertain value.",
		"looks the challenge over with the air of someone reading a bill twice.",
	},
	["other_action.w15.duel.005"] = {
		"You've asked properly. You'll get a proper answer.",
		"A fair challenge deserves a fair reply. Give me a moment.",
	},
	["other_action.w15.duel.006"] = {
		"{other}, eager to settle the score. As if any score between two rivals ever stays settled.",
		"Of course it's you asking. Win or lose, this won't be the last word, and you know it.",
	},
	["other_action.w15.duel.007"] = {
		"A duel, from that one. A fair fight is the last thing I'd expect, so I'll expect everything else.",
		"The rules of a duel are thin protection. With this one I'd trust the rules before the hand that offers them.",
	},
	["other_action.w15.duel.008"] = {
		"Why me? Answer that first.",
		"I'd like to know what you're really asking for.",
	},
	["other_action.w15.duel.009"] = {
		"There's something almost restful in a fight that means nothing. Nobody has to hate anybody.",
		"A fight with no harm meant. The world could use more of those, and far fewer of the other kind.",
	},
	["other_action.w15.duel.010"] = {
		"If it comes to it, the loser says something nice about the winner. Out loud.",
		"Ha! Your nerve I accept. The duel I'm still thinking about.",
		"One rule: nobody sulks afterward. Either side.",
	},
	["other_action.w15.duel.011"] = {
		"meets the challenge with a slow, formal nod, the kind that promises nothing yet.",
		"acknowledges the challenge with a slight tilt of the head, giving nothing away.",
	},
	["other_action.w15.invite.001"] = {
		"Someone wants me along. That alone makes the pack feel a little lighter, whatever I decide.",
		"An invitation. Nice to be thought of, even before I know what for.",
		"Being asked along is a small thing. I notice it every time.",
	},
	["other_action.w15.invite.002"] = {
		"What's the plan, and how bad is it?",
		"Before I answer: where to, and for how long?",
		"Tell me what you need me for. Then I'll tell you if I'm the right one.",
	},
	["other_action.w15.invite.003"] = {
		"Every group needs someone. The trick is working out which someone they think I am.",
		"Invited. Either my name travels faster than I do, or they're short of hands.",
	},
	["other_action.w15.invite.004"] = {
		"looks at the invitation, then at {g:his|her} pack, then back at the invitation.",
		"pauses over the invitation, thumb hovering, as if testing the weight of company.",
	},
	["other_action.w15.invite.005"] = {
		"Alone is simple. Alone is also very quiet. The invitation sits there, waiting for me to choose.",
		"Company means other people's pace, other people's mistakes. And someone watching your back while you watch theirs.",
	},
	["other_action.w15.invite.006"] = {
		"Me? Happy to think it over. Give me a moment to pretend I'm busy.",
		"You're asking me? I'll try not to look too pleased about it.",
	},
	["other_action.w15.invite.007"] = {
		"An invitation from {other}. Kindly meant, perhaps. I'd still like to know why now.",
		"Of all the people to ask me along. Either something has changed, or something is wanted.",
	},
	["other_action.w15.invite.008"] = {
		"grins at the invitation from {other}, as if it had been expected for a while.",
		"shakes {g:his|her} head fondly: of course it's that name on the invitation.",
	},
	["other_action.w15.invite.009"] = {
		"Do I get a say in the plan, or only in who carries the loot?",
		"Generous of you. I hope it isn't because nobody else answered.",
	},
	["other_action.w15.invite.010"] = {
		"Every road worth walking was opened by people who asked each other along. Hard to wave that off lightly.",
		"One person alone can do a great deal. A handful of them, trusting each other, can do something people remember.",
	},
	["other_action.w15.invite.011"] = {
		"lets the invitation hang for a moment, the way one leaves a door standing open before going through, or not.",
		"considers the invitation with lips pressed together, in no hurry either way.",
	},
	["other_action.w15.nod.001"] = {
		"A gesture my way. Friendly or not, I've been noticed, which is half of what anyone wants.",
		"Whatever that meant, it was meant for me. That's something.",
	},
	["other_action.w15.nod.002"] = {
		"answers the gesture with one of {g:his|her} own, measured to match.",
		"returns the gesture in kind, no more and no less.",
	},
	["other_action.w15.nod.003"] = {
		"And the same to you!",
		"Ha! I saw that. Consider it returned.",
		"Noted, and appreciated.",
	},
	["other_action.w15.nod.004"] = {
		"Small courtesies, offered when nothing is owed. Those are the ones that last.",
		"Nobody had to do that. That's exactly why it counts.",
	},
	["other_action.w15.nod.005"] = {
		"I'll assume that was polite. It saves a lot of trouble.",
		"Charming. Whatever it was.",
	},
	["other_action.w15.nod.006"] = {
		"tips {g:his|her} head toward {other}: message received, and returned with interest.",
		"lifts a hand toward the familiar face, the small reply of people who know each other's habits.",
	},
	["other_action.w15.nod.007"] = {
		"A gesture from {other}. I'd love to know what it costs me.",
		"When that one makes a gesture, I look for the second meaning first.",
	},
	["other_action.w15.nod.008"] = {
		"People speak in so many ways without saying a word. Some of it is kind, some of it is noise, and one learns to tell.",
		"Not a word, just that. Most of what passes between people never gets said aloud.",
	},
	["other_action.w15.nod.009"] = {
		"Was that for me? Then I'll take it.",
		"For me? Flattered or offended, I haven't decided which.",
	},
	["other_action.w15.nod.010"] = {
		"inclines {g:his|her} head in reply, as gravely as if the gesture had passed between envoys.",
		"acknowledges it with a small, ceremonious bow, so the moment doesn't pass unremarked.",
	},
	["other_action.w15.nod.011"] = {
		"That's going to stay with me for a while. Silly, how little it takes.",
		"Funny how little it takes to lift a mood.",
	},
	["other_action.w15.nod.012"] = {
		"raises an eyebrow at the gesture, filing it away for later.",
		"blinks at the gesture, then gives a slow, unreadable nod.",
	},
	["other_action.w15.quest.001"] = {
		"Accepted. Now it's mine, which is a strange thing to say about someone else's trouble.",
		"A moment ago it was somebody else's problem. Funny how quickly a nod changes that.",
	},
	["other_action.w15.quest.002"] = {
		"Leave it with me.",
		"Consider it handled. Eventually.",
		"I'll see to it. No need to worry in the meantime.",
	},
	["other_action.w15.quest.003"] = {
		"mouths the request once, silently, to be sure of it.",
		"files the request away with a short, businesslike nod.",
	},
	["other_action.w15.quest.004"] = {
		"It always sounds simple when someone else explains it. Always.",
		"Nobody ever hands out a task by saying 'this will be awful.' They let you find that out.",
	},
	["other_action.w15.quest.005"] = {
		"Whoever asks for help admits they couldn't manage alone. That takes something too.",
		"Asking costs pride. Being asked costs time. Seems a fair exchange.",
	},
	["other_action.w15.quest.006"] = {
		"And if it goes wrong, I was never here.",
		"Any small print I should know about?",
	},
	["other_action.w15.quest.007"] = {
		"nods at {other}, already working out where to begin.",
		"shifts {g:his|her} pack higher, the way people do when there's suddenly more to carry.",
	},
	["other_action.w15.quest.008"] = {
		"Somebody just trusted me with something that matters to them. I'd rather not prove them wrong.",
		"A request is a small act of faith. It deserves better than a shrug.",
	},
	["other_action.w15.quest.009"] = {
		"Kindly asked or barked out, a task weighs the same once it's mine.",
		"Whether {other} smiled or scowled hardly matters now. The work doesn't care about manners.",
	},
	["other_action.w15.quest.010"] = {
		"Done deal. Expect me back with good news, or at least a good story.",
		"Agreed. With luck I'll come back with news worth hearing.",
	},
	["other_action.w15.quest.011"] = {
		"A promise made, however small. Those have a way of weighing more than they look.",
		"Saying yes is quick. Keeping it is the long part.",
	},
	["other_action.w15.quest.012"] = {
		"takes on the task with the solemn face of someone who hasn't yet heard the details.",
		"nods along gravely, the very picture of reliability, at least for now.",
	},
	["other_action.w15.trade.001"] = {
		"A trade offered. Hands out, eyes on the goods, trust kept somewhere in reserve.",
		"Trade first, friendship later, if ever. The goods won't mind either way.",
	},
	["other_action.w15.trade.002"] = {
		"What are you offering, and what do you think I've got?",
		"Show me yours first. Not out of distrust. Out of habit.",
		"Let's see it. And don't wave it about like it's the last one in the world.",
	},
	["other_action.w15.trade.003"] = {
		"leans in to inspect what's offered, with the narrowed eyes of a seasoned haggler.",
		"checks the offer, then checks it once more, as the careful always do.",
	},
	["other_action.w15.trade.004"] = {
		"Everybody has something they want gone and something they want instead. A trade is just two of those meeting.",
		"Somewhere in every trade one side thinks it got the better deal. Ideally both.",
	},
	["other_action.w15.trade.005"] = {
		"Let's see what you have. If it's fair, it's fair.",
		"Happy to look. A fair trade makes for an easy goodbye.",
	},
	["other_action.w15.trade.006"] = {
		"Funny how an exchange of things can feel like an exchange of something else. A bit of trust, crossing hands.",
		"Whatever changes hands here, a little goodwill tends to go with it.",
	},
	["other_action.w15.trade.007"] = {
		"Trade with {other}. Count everything twice and smile only once.",
		"I'll check every item as if it might bite. With this one, that's only sensible.",
	},
	["other_action.w15.trade.008"] = {
		"pats {g:his|her} pockets in a show of poverty that convinces no one.",
		"puts on {g:his|her} most innocent haggling face, which is not very innocent at all.",
	},
	["other_action.w15.trade.009"] = {
		"Mind the count. I'm watching it too, but mind it.",
		"Slowly, so nobody has to argue about it later.",
	},
	["other_action.w15.trade.010"] = {
		"A trade is a small truce. For as long as the goods sit between two people, neither reaches for anything else.",
		"Barter is a kind of conversation where nobody has to share a language.",
	},
	["other_action.w15.trade.011"] = {
		"Someone wants something I have. That's a rare and flattering feeling.",
		"An offer. Nice to be useful without having to fight anyone for it.",
	},
	["other_action.w15.trade.012"] = {
		"Trading? Show me something worth the trouble.",
		"Trade, is it? Go on, impress me.",
	},
}, "base_context")
