-- Testi di base in inglese: saluti, brindisi, scherzi e preghiere. Ogni id ha una o più varianti, tutte con lo stesso significato e registro.
-- Le regole stanno in Data/RegistrySocial.lua.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:AddTexts("enUS", {
	["greet.01"] = {
		"Well met, traveler. May your road have been kinder than mine.",
		"Good day, wanderer. Sit, if the road has worn you as thin as it has me.",
	},
	["greet.02"] = {
		"Ah, a friendly face. Or at least a face that isn't attacking me.",
		"Hello. You haven't attacked me yet, so we're off to a fine start.",
	},
	["greet.03"] = {
		"{target}! The fire is warmer with old friends around it.",
		"There you are! Now the fire's properly warm.",
	},
	["greet.04"] = {
		"Greetings, {target}. May the stars be kind to you.",
		"I greet you, and the road that brought you here.",
	},
	["greet.05"] = {
		"Good evening, if there are still good ones left.",
		"Evening. Can't sleep either?",
	},
	["greet.06"] = {
		"Good morning. We are still alive: a fine start.",
		"Up already? Then that's two of us with no sense.",
	},
	["greet.07"] = {
		"Hey. All right?",
		"Hail. Passing through?",
	},
	["greet.08"] = {
		"So good to see you! Come, tell me everything.",
		"There you are at last. I was missing a kind face.",
	},
	["greet.e.01"] = {
		"raises a hand in greeting, unhurried.",
		"touches two fingers to {g:his|her} brow in a brief salute.",
	},
	["greet.e.02"] = {
		"lays a hand over {g:his|her} heart and inclines {g:his|her} head, as travelers do.",
		"sketches a bow; {g:his|her} cloak brushes the dust of the road.",
	},
	["bye.01"] = {
		"May the stars watch over your road, until our paths cross again.",
		"May your road run easy, and water never be far.",
	},
	["bye.02"] = {
		"Farewell. Or until next time. In times like these, it's hard to know which.",
		"See you. I hope. Yes... see you.",
	},
	["bye.03"] = {
		"I'm off. If I'm not back in three days, wait a little longer.",
		"I'm leaving before anyone asks me to deliver a parcel.",
	},
	["bye.04"] = {
		"We'll meet again. In an inn or on a battlefield: my money is on the inn.",
		"Until next time. Keep your blade clean and your back covered.",
	},
	["bye.05"] = {
		"Go in peace, {target}. And if you find no peace, at least find a good fire.",
		"Go gently, and come back. The rest will sort itself out.",
	},
	["bye.06"] = {
		"I'm off.",
		"Right. See you around.",
	},
	["bye.07"] = {
		"Look after yourself, all right? I need someone to drink with.",
		"I'll miss you. Don't tell anyone.",
	},
	["bye.e.01"] = {
		"nods once and moves off without looking back.",
		"lifts a hand in brief farewell, then draws {g:his|her} cloak close and takes to the road again.",
	},
	["bye.e.02"] = {
		"turns one last time before the bend in the path, and raises a hand.",
		"walks slowly away; for a while {g:his|her} steps can still be heard on the gravel, then nothing.",
	},
	["toast.01"] = {
		"To the living, their health. To the fallen, their memory.",
		"One sip for those here. One for those who aren't.",
	},
	["toast.02"] = {
		"To the next battle! May it be far off, and may we win it anyway!",
		"To tomorrow's victory! And to yesterday's, which is paying for this round!",
	},
	["toast.03"] = {
		"To our innkeeper, who serves watered ale with such dignity!",
		"To the innkeeper! May the stew be kinder than the bill.",
	},
	["toast.04"] = {
		"To the roads that brought us here, and the ones that will take us away.",
		"To those who walked these roads before us, and those who'll walk them after.",
	},
	["toast.05"] = {
		"To us, still alive against all good sense!",
		"To us! Nobody's stopped us yet, and not for lack of trying.",
	},
	["toast.06"] = {
		"To this company! May the songs forget none of us!",
		"To the company! Whoever falls, we pick up. Whoever drinks too much, we carry to bed!",
	},
	["thanks.01"] = {
		"I owe you a debt. I will not forget it.",
		"I won't forget this. When you need me, call.",
	},
	["thanks.02"] = {
		"Thank you. I'd buy you a drink, but I spent it all on bandages.",
		"Truly, thanks. I'd pay you, but my purse is emptier than my stomach.",
	},
	["thanks.03"] = {
		"{target}, when the songs tell of today, your name will come before mine.",
		"If anyone ever tells the tale of today, let them start with you.",
	},
	["thanks.04"] = {
		"Thank you. I'm not used to anyone coming back for me.",
		"Thank you. I didn't think anyone would stop.",
	},
	["thanks.05"] = {
		"Thanks. I owe you one.",
		"Good. Thanks.",
	},
	["jest.01"] = {
		"I have a plan. It's a terrible plan, but it's the only one we have.",
		"I've got a plan. I've also got a backup plan, and it's worse.",
	},
	["jest.02"] = {
		"Heroes know no fear. I'm only here for the rewards.",
		"Bravery? Oh, no. I'm here for the loot and the stew.",
	},
	["jest.03"] = {
		"Ten bears asked me the same question: why exactly ten pelts?",
		"The farmer wanted eight spider legs. Not seven. Not nine. Eight.",
	},
	["jest.04"] = {
		"I saved the kingdom three times this week. The kingdom never wrote back.",
		"I slew a dragon, the way I tell it. The way the bard tells it, it was a lizard.",
	},
	["jest.05"] = {
		"Does anyone know why every farmer in Azeroth has lost something in the woods?",
		"Every village has a well, an innkeeper, and somebody who's lost a sheep.",
	},
	["jest.06"] = {
		"Next time someone tells me 'it's just a small errand', I'm running.",
		"'Quick job,' they said. Three days, two swamps and one bear later...",
	},
	["pray.light.01"] = {
		"Light, I do not ask you to lift the burden. I ask for shoulders to bear it.",
		"Light, steady my hand when it shakes.",
	},
	["pray.light.02"] = {
		"Light, take in those I have lost. I will carry them with me as long as I can.",
		"Light, keep them warm, the ones I could not protect.",
	},
	["pray.gen.01"] = {
		"To whoever listens: protect those I left at home.",
		"I don't know who I'm talking to. But if anyone's there, keep them safe.",
	},
	["pray.gen.02"] = {
		"I never stopped believing, not even on the worst nights. I won't stop tonight.",
		"My faith is a small lantern. It's enough to see the next step.",
	},
	["pray.gen.03"] = {
		"I pray without knowing if anyone hears. Maybe that's all praying is.",
		"The words used to come on their own. Now I go looking for them, and don't always find them.",
	},
	["pray.gen.04"] = {
		"If anyone's up there, I'd take a bit less rain and a bit more gold.",
		"Here's my prayer: may the next chest not be empty.",
	},
	["pray.gen.05"] = {
		"I don't pray. I sharpen my blade. More useful.",
		"Prayers? I'd rather count on my own hands and a good pair of boots.",
	},
	["pray.e.01"] = {
		"bows {g:his|her} head and stays silent for a few breaths.",
		"laces {g:his|her} fingers together, lips moving without a sound.",
	},
	["faction.alliance.farewell.w10.001"] = {
		"Go well. Whatever banner you meet on the road, I hope it's ours.",
		"Farewell, and keep your back to an Alliance wall when you can.",
		"Until the next camp. The Alliance is big, but its roads keep crossing.",
	},
	["faction.alliance.greet.w10.001"] = {
		"Hello there! What news from your end of the Alliance?",
		"Hail! Whichever capital you call home, you're among friends.",
	},
	["faction.alliance.greet.w10.002"] = {
		"Greetings. One banner over us both, whatever the road.",
		"By the Light, by the moon or by the mountain, as you prefer: well met.",
	},
	["faction.alliance.jest.w10.001"] = {
		"How many Alliance leaders does it take to light a lantern? Four: one to command it, one to forge it, one to bless it, and a gnome to make it explode.",
		"The Alliance has a dwarf for strength, an elf for patience, a gnome for cleverness and a human for paperwork. Guess who's always late.",
	},
	["faction.alliance.pray.w10.001"] = {
		"Light, Elune, makers of stone, whoever keeps watch over the Alliance: hold our roads open and our gates shut against the dead.",
		"To whatever watches over all of us, by whatever name: let the peoples of the Alliance outlast their quarrels.",
	},
	["faction.alliance.thanks.w10.001"] = {
		"Thank you! Put it on the Alliance's tab; it's very long, but it's honest.",
		"Thanks. Between allies it's never a debt, only a turn. The next one's mine.",
	},
	["faction.alliance.thanks.w10.002"] = {
		"My thanks. That's the Alliance at its best: help given before anyone asked whose people you are.",
		"Thank you. Kindness from an ally always lands a little softer than kindness from a stranger.",
	},
	["faction.horde.farewell.w10.001"] = {
		"Go well. May the Horde's roads be kind to you, and its enemies slow.",
		"Strength and honor, until our roads cross again.",
		"Safe journey. Bring all your skin back with you; the Horde needs every pair of hands.",
	},
	["faction.horde.greet.w10.001"] = {
		"Throm-ka. Strength to you, and an easy road.",
		"Well met. Any word from the other end of the Horde?",
	},
	["faction.horde.greet.w10.002"] = {
		"Good to see a friendly face of the Horde. Come, stand a while.",
		"There you are. The Horde is wide, and it's always a pleasure when it lands us in the same spot.",
	},
	["faction.horde.jest.w10.001"] = {
		"How many Horde soldiers does it take to pitch a tent? An orc to swing the mallet, a tauren to hold the pole, a troll to laugh, and a Forsaken to point out it's upside down.",
		"Why does the Horde never lose at tug of war? The tauren pull, the orcs shout, the trolls cheat, and the Forsaken simply never let go.",
	},
	["faction.horde.pray.w10.001"] = {
		"Spirits, Earth Mother, loa, or anyone at all who listens: watch over the Horde's scattered camps, and bring its people home.",
		"To whatever keeps watch over the Horde, in whatever tongue it prefers: keep us whole a little longer.",
	},
	["faction.horde.thanks.w10.001"] = {
		"My thanks. Among the Horde, help is a debt, and I pay mine.",
		"Thank you. I'll return it the Horde's way: when you need it, without being asked.",
	},
	["faction.horde.thanks.w10.002"] = {
		"Thanks. I'd sing your praises, but the Horde is noisy enough already.",
		"Much obliged. Tell no one; I have a reputation for grumbling to keep up.",
	},
	["time.day.farewell.w10.001"] = {
		"Go well, and make good use of the light while it lasts.",
		"Farewell. There's plenty of road in a day like this; don't waste it on me.",
	},
	["time.day.greet.w10.001"] = {
		"Good day to you! And so far it is one.",
		"Hello! Fine hour to meet on the road, with all this light to see each other by.",
	},
	["time.day.thanks.w10.001"] = {
		"Thank you. You've saved me a good hour of daylight, and those don't grow on trees.",
		"My thanks. That's the day's work made lighter, and the day's long enough already.",
	},
	["time.night.thanks.w10.001"] = {
		"Thank you. Kindness in the dark counts double; it's harder to find.",
		"My thanks. At this hour I'd stopped expecting any help at all.",
	},
	["farewell.w15.light.001"] = {
		"Off with you. Try not to get into anything I'd have to hear about.",
		"Bye! Don't do anything I wouldn't. Which leaves you plenty.",
	},
	["farewell.w15.light.002"] = {
		"See you around! Try to keep all your fingers.",
		"Be seeing you. Keep your limbs where they belong.",
	},
	["farewell.w15.light.003"] = {
		"Go on, go. I'll pretend I'm not sorry to see you leave.",
		"Shoo. I'll be fine. Probably. Mostly.",
	},
	["farewell.w15.light.004"] = {
		"waves goodbye with far more enthusiasm than the occasion calls for.",
		"gives a cheerful, slightly overdone wave of farewell.",
	},
	["farewell.w15.light.005"] = {
		"Bye for now. It was good, this. Whatever this was.",
		"Goodbye, then. I liked this more than I expected to.",
		"Goodbye for now, and thanks for the company.",
	},
	["farewell.w15.road.001"] = {
		"Go well, and may every road you take be kind to your feet.",
		"Walk safely. May the miles be gentle with you.",
		"Fare you well, and may every turning treat you fairly.",
	},
	["farewell.w15.road.002"] = {
		"Take care of yourself out there. I mean it.",
		"Look after yourself. The world is careless; don't be.",
	},
	["farewell.w15.road.003"] = {
		"Off you go. Keep your wits sharp and your pack light.",
		"Mind the road, and let the road mind you.",
		"Go on, then. Wherever the way leads, keep your eyes open.",
	},
	["farewell.w15.road.004"] = {
		"touches two fingers to {g:his|her} brow in a parting salute, then turns away.",
		"gives a short wave over {g:his|her} shoulder, already on the move.",
	},
	["farewell.w15.road.005"] = {
		"Partings are only the space between two meetings. Go well.",
		"Every goodbye leaves a door open. Mind you find it again.",
	},
	["farewell.w15.road.006"] = {
		"Farewell, {target}. Mind how you go.",
		"Mind how you go, and don't let anything chew on you.",
	},
	["thanks.w15.plain.001"] = {
		"Appreciated.",
		"Much appreciated. I mean it.",
	},
	["thanks.w15.plain.002"] = {
		"Thanks. That's a kindness.",
		"Kind of you, that. Really.",
		"Thanks. That was kindly done.",
	},
	["thanks.w15.plain.003"] = {
		"Thanks. Try not to get used to hearing it.",
		"Thanks. Now let's never speak of it.",
	},
	["thanks.w15.plain.004"] = {
		"Let me at least shake your hand. You've earned that much.",
		"Give me your hand. That deserves a proper thanks.",
	},
	["thanks.w15.plain.005"] = {
		"Obliged to you.",
		"I'm obliged. Won't forget it.",
	},
	["thanks.w15.plain.006"] = {
		"Thanks. I'd tip you, but I've seen my purse and it's embarrassing.",
		"Thank you kindly. My purse would like to add something, but it's shy.",
	},
	["thanks.w15.plain.007"] = {
		"Good of you. I mean that.",
		"That was decent of you. I won't pretend otherwise.",
	},
	["thanks.w15.plain.008"] = {
		"You're a treasure. Thank you!",
		"You're a marvel, you know that? Thanks!",
	},
	["thanks.w15.plain.009"] = {
		"I thank you, and gladly.",
		"Accept my thanks, plainly given.",
	},
	["thanks.w15.plain.010"] = {
		"Thanks. I needed that more than I'd say.",
		"That helped. I won't make a speech, but it helped.",
	},
	["thanks.w15.plain.011"] = {
		"nods {g:his|her} thanks with a quick, crooked smile.",
		"offers a grateful nod and a small, lopsided grin.",
	},
	["thanks.w15.plain.012"] = {
		"Thanks, {target}. Truly.",
		"Cheers. You're good people.",
	},
	["thanks.w15.warm.001"] = {
		"You had every reason to walk past. Thank you for not doing it.",
		"You could have kept walking. I'm glad you didn't.",
	},
	["thanks.w15.warm.002"] = {
		"That meant more than you know. Thank you.",
		"You've no idea how much that helped. Truly.",
		"It mattered. More than I can easily say.",
	},
	["thanks.w15.warm.003"] = {
		"Whatever I make of myself, a piece of it will be yours.",
		"If I ever amount to something, remember you had a hand in it.",
	},
	["thanks.w15.warm.004"] = {
		"Consider me in your debt. I mean to settle it properly.",
		"My thanks, freely given, and a debt I mean to honor.",
	},
	["thanks.w15.warm.005"] = {
		"Kindness like that makes the whole world a little easier to bear.",
		"Small kindnesses like that are what keep a person going. Thanks.",
	},
	["thanks.w15.warm.006"] = {
		"lays a hand over {g:his|her} heart and bows {g:his|her} head in thanks.",
		"presses a hand to {g:his|her} chest and dips {g:his|her} head, grateful.",
	},
	["thanks.w15.warm.007"] = {
		"Thank you. You make it hard to stay cynical.",
		"Careful, or you'll ruin my low opinion of people. Thanks.",
	},
	["thanks.w15.warm.008"] = {
		"Some debts are heavy. This one I'm glad to carry.",
		"I'll carry this debt gladly. It weighs nothing at all.",
	},
	["thanks.w15.warm.009"] = {
		"Thanks! If you're ever near a tavern when I am, the first cup is mine.",
		"Cheers! I owe you a drink, and I'm good for it.",
	},
	["thanks.w15.warm.010"] = {
		"Thank you, truly. I'll try to be worth the trouble you took.",
		"I'll do my best to deserve that. Thank you.",
	},
	["thanks.w15.warm.011"] = {
		"bows, low and unhurried, the way one bows to settle a debt.",
		"bows deeply, holding it a moment longer than manners require.",
	},
	["thanks.w15.warm.012"] = {
		"{target}, thank you. I'll keep the name, and what goes with it.",
		"I'll remember who to be grateful to.",
	},
	["jest.w16.wit.001"] = {
		"A merchant will buy a cracked pot for a copper and sell you a whole one for a silver. That isn't trade, it's arithmetic with a grudge.",
		"Merchants are a marvel. They'll take all your junk off your hands, then charge you a fortune for slightly different junk.",
	},
	["jest.w16.wit.002"] = {
		"Every map I buy is right about everything except the bit I'm standing in.",
		"Mapmakers draw a little picture wherever they got bored. I've found plenty of those spots. Never the picture.",
	},
	["jest.w16.wit.003"] = {
		"Bears never have the thing. You wrestle one for an hour and all it had on it was a pebble and a bad temper.",
		"Why is the thing I need always in the third bear? Never the first. The first bear is just practice.",
		"A bear has never once had what I was looking for. I'm starting to think they hide it on purpose.",
	},
	["jest.w16.wit.004"] = {
		"An innkeeper's stew never runs out. It just changes its name every few days.",
		"Nobody has ever seen the bottom of an innkeeper's stew pot. Scholars have tried.",
	},
	["jest.w16.wit.005"] = {
		"'You can't miss it,' they said. I'm proud to report I missed it twice.",
		"Directions I was given: past the big rock, then left at the other big rock. Very helpful.",
		"Nobody gives directions in steps. It's always 'just over there', and 'there' is half a day's walk.",
	},
	["jest.w16.wit.006"] = {
		"My bags are full of things that will be useful someday. None of them has been so far, but I'm patient.",
		"I'm carrying a feather, three pebbles and a key to nothing. Someday this will all make sense.",
	},
	["jest.w16.wit.007"] = {
		"Nothing out there hits as hard as the repair bill.",
		"The wild has teeth. The smith's bill for repairs has more.",
	},
	["jest.w16.wit.008"] = {
		"People only call me a hero when something heavy needs carrying somewhere far.",
		"Funny how 'hero' always seems to mean 'the one with the strong back and nothing better to do'.",
	},
	["jest.w16.wit.009"] = {
		"Trail bread is very filling. Mostly with regret.",
		"Travel rations: the food that makes every other food look good, including none at all.",
	},
	["jest.w16.wit.010"] = {
		"'Wait here,' they told me. That was a while ago. I've grown quite fond of this spot.",
		"I was asked to wait right here. I have. The spot and I are on first-name terms now.",
	},
	["jest.w16.wit.011"] = {
		"Something that size, and all it carried was one copper and a broken tooth. Where does it all go?",
		"Big as a cart, and its pockets held a single copper. Somebody must be robbing these things before I get to them.",
		"The wild is the stingiest employer there is. Pays in teeth, mostly.",
	},
	["jest.w16.wit.012"] = {
		"I've stood up to all sorts of trouble. The thing that nearly finished me was a step I didn't see.",
		"Fierce foes, dark places, all very dramatic. And then a loose stair tries harder than any of them.",
	},
	["pray.w16.word.001"] = {
		"Nothing to ask for this time. Only thanks, for the small mercies I nearly walked past.",
		"To whatever listens: thank you for the things that went right and that I never thought to count.",
		"No name to give you, and maybe you have none. Thank you anyway, for what was spared.",
	},
	["pray.w16.word.002"] = {
		"You who listen, by whatever name: let me be of use, and let me know when to stop.",
		"Hear me, whoever hears: a steady head, and the grace to be wrong without being cruel.",
	},
	["toast.w16.cup.001"] = {
		"To the strangers who point the right way and ask nothing for it!",
		"A toast to the kind strangers: good directions, no questions, and gone before anyone can thank them!",
	},
}, "base_social")
