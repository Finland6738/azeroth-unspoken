-- Testi di base in inglese: zone e pensieri. Ogni id ha una o più varianti, tutte con lo stesso significato e registro.
-- Le regole stanno in Data/RegistryExploration.lua.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:AddTexts("enUS", {
	["zone.gen.01"] = {
		"{zone}. Every name on a map is a story someone paid for in blood.",
		"{zone}. Let these roads learn the sound of our boots.",
	},
	["zone.gen.02"] = {
		"{zone}... I wonder who walked here before me, and what they sought.",
		"{zone}. Just a word on a map until you set foot in it. Then it's mud and pebbles and smells you don't know yet.",
	},
	["zone.gen.03"] = {
		"{zone}. They told me it was closer.",
		"{zone}. Lovely. Does anyone remember which way we came in?",
	},

	-- forests
	["zone.forest.01"] = {
		"The trees here are old. Older than kings, older than wars.",
		{ "Three of me couldn't reach around these trunks. How many winters have they stood through?", depth = "natural" },
		{ "Moss on the roots, sap on the bark. The forest keeps count of the years in its own way.", depth = "literary" },
		{ "Before the first stone of any throne was laid, these roots were already drinking from the deep earth.", depth = "elevated" },
	},
	["zone.forest.02"] = {
		"Walk softly. The forest listens, and remembers.",
		{ "Mind your feet. Snap a twig here and the next valley hears it.", depth = "natural" },
		{ "Keep the axes sheathed and the fires low. We're guests, and our host has roots.", depth = "literary" },
		{ "Speak low. Beneath this vault of leaves, every word is either a gift or a trespass.", depth = "elevated" },
	},
	["zone.forest.dawn"] = {
		"The birds all start at once, as if someone gave the signal.",
		{ "Boots soaked with dew, nose full of moss. There are worse ways to start a day.", depth = "natural" },
		{ "Dawn steps into the forest on tiptoe, branch by branch, gilding the webs strung between the trunks.", depth = "elevated" },
	},
	["zone.forest.dusk"] = {
		"stands still a moment as the light drains from between the trunks and the wood fills with crickets.",
		"slows as a deer crosses the path, glances back once, and is gone into the undergrowth.",
		{ "studies the roots of an old tree, broad enough to shelter beneath for the night.", depth = "elevated" },
	},
	["zone.forest.night"] = {
		{ "Hear that? The crickets stopped. Something shut them up.", depth = "natural" },
		"Yellow eyes in the brush. The fire stays lit tonight.",
		{ "At night the wood keeps other laws. Walk it like someone knocking at a door that isn't theirs.", depth = "elevated" },
	},

	["zone.dark.01"] = {
		"Here even the light seems afraid to enter.",
		"No birdsong. Only dead branches scraping against each other.",
	},
	["zone.dark.02"] = {
		"Keep your torches high and your voices low. Something is watching.",
		"Stay on the path. Folk who wander off here don't get found.",
	},
	["zone.dark.03"] = {
		"The mist rises from the graves like a breath held far too long.",
		"A light, down there. Someone keeping watch, or something that wants me to think so.",
	},
	["zone.plains.01"] = {
		"So much sky, and so little shade. Here the wind tells everything.",
		"Horizon on every side. Nowhere to hide, and for once no reason to.",
	},
	["zone.mountain.01"] = {
		"The mountains are in no hurry. They were here before the world had a name.",
		"Up those ridges, then. From the top we'll see where the road goes, and what it'll cost us.",
	},
	["zone.snow.01"] = {
		"The snow covers everything: footprints, graves, memories. Perhaps it is mercy.",
		"My breath clouds and is gone. Even sounds seem cold here, muffled and slow.",
	},
	["zone.snow.02"] = {
		"Cold. Very cold. Remind me why we came here.",
		"Can't feel my fingers. If anyone finds them, they're mine.",
	},
	["zone.jungle.01"] = {
		"Every leaf hides a tooth. Every shadow, a spear.",
		"Flowers big as shields, and a sweetness in the air that makes the head swim. Even beauty sets snares here.",
	},
	["zone.swamp.01"] = {
		"Still water keeps secrets better than any tomb.",
		"Bubbles rising from the bottom, slow and patient. As if the marsh were thinking something over.",
	},
	["zone.swamp.02"] = {
		"Mud to the knees. And I had just polished my boots.",
		"Mosquitoes the size of sparrows. Greedier than sellswords, too.",
	},
	["zone.desert.01"] = {
		"Empires sleep beneath this sand. Let us hope they keep sleeping.",
		"Thirst and sand to the horizon. Good. The best tales happen where nobody wants to go.",
	},
	["zone.fire.01"] = {
		"The air tastes of ash and iron. Here the world is still wounded.",
		"Black rock, glassy as broken bottles. Nothing grows here. Nothing wants to.",
	},
	["zone.fire.02"] = {
		"The fire beneath the mountain has never gone out. It only waits.",
		"Keep your waterskins close and your eyes on the cracks. This ground bites.",
	},
	["zone.plague.01"] = {
		"There were wheat fields here, and children running. Now there is only the wind.",
		"A rope swing hangs from a dead branch. Nobody's coming back to push it.",
	},
	["zone.plague.02"] = {
		"Don't drink the water. Don't touch the grain. Don't trust the dead.",
		"Cover your mouth and nose. And if someone calls your name from a barn, don't answer.",
	},
	["zone.ruin.01"] = {
		"Fallen stones, broken columns. Even the great forget they were ever great.",
		{ "People lived here once. You can still see where the hearth was.", depth = "natural" },
		{ "A step worn hollow by a thousand feet. Then no more feet at all.", depth = "literary" },
		{ "Where feasts were once laid, the ivy now weaves its slow tapestry across the stone.", depth = "elevated" },
	},
	["zone.coast.01"] = {
		"The sea always brings something ashore. Almost never what you hope for.",
		"Seaweed and waterlogged timber. The waves come in, draw back, and every time they take a little sand with them.",
	},
	["zone.sacred.01"] = {
		"Lower your weapons. This place is older than war.",
		"Here you speak softly and keep to the paths. You don't need to know why.",
	},
	["zone.deep.01"] = {
		"The deep places are hungry. Stay close.",
		"Count the torches. If one goes out, say so at once.",
	},
	["zone.city.01"] = {
		"Cities: high walls, dear ale, and someone always asking a favor.",
		"Three steps past the gate: two hawkers and a pickpocket. Hold on to your purse.",
	},
	["zone.city.02"] = {
		"Stone on stone, generation on generation. This is what we defend.",
		"Listen. Hammers, bells, children shouting. That's the noise worth holding the gates for.",
	},

	-- named zones: in the regional packs (Texts/Continents and Texts/Regions, #101)

	-- narrator
	["zone.e.01"] = {
		"halts at the edge of {zone}, and looks long upon the road ahead.",
		"shifts the strap of {g:his|her} pack and takes the first steps into {zone}.",
	},
	["zone.e.02"] = {
		"breathes in the air of {zone}, as if to learn its taste.",
		"lifts {g:his|her} gaze to the far reaches of {zone}, and for a moment simply listens.",
	},
	["zone.e.03"] = {
		"grips {g:his|her} weapon a little tighter, for no reason {g:he|she} could name.",
		"glances back over {g:his|her} shoulder, once, then again, before going on.",
	},
	["zone.e.forest"] = {
		"pauses beneath the low branches; somewhere a woodpecker is knocking at the bark.",
		"runs a hand along a rough trunk and comes away with fingers sticky with sap.",
		"moves on through the ferns, which close behind {g:him|her} without a sound.",
	},
	["zone.e.dark"] = {
		"walks more slowly now, the mud of the path sucking at {g:his|her} boots with every step.",
		"starts, just slightly, as a crow lifts off a bare branch with a harsh cry.",
		"turns up {g:his|her} collar against the damp air, which smells of rotting leaves.",
	},
	["zone.e.plains"] = {
		"stops on a low rise, the grass rippling away on every side to the edge of the sky.",
		"shades {g:his|her} eyes with one hand and scans the plain, where a distant herd raises a smudge of dust.",
	},
	["zone.e.mountain"] = {
		"tilts {g:his|her} head back toward the ridges, where a hawk circles without hurry.",
		"catches {g:his|her} breath halfway up the slope as loosened stones go clattering down.",
	},
	["zone.e.snow"] = {
		"pulls {g:his|her} cloak tighter, each step sinking into the snow with a dry crunch.",
		"blows into cupped hands; the breath rises in small white clouds that fray at once.",
	},
	["zone.e.jungle"] = {
		"wipes the sweat from {g:his|her} brow and pushes aside a dripping vine.",
		"goes still for a moment. Somewhere in the leaves, something large has stopped moving too.",
		"presses on through the drone of insects and the far-off shrieks of unseen birds.",
	},
	["zone.e.swamp"] = {
		"sinks shin-deep in the dark water, and all at once the frogs fall silent.",
		"swats at a cloud of gnats around {g:his|her} face, without much luck.",
	},
	["zone.e.desert"] = {
		"draws a scrap of cloth over {g:his|her} nose and mouth, squinting against the glare.",
		"leaves a footprint in the sand that the first breath of air is already smoothing away.",
		"shakes {g:his|her} waterskin beside one ear, listening to how much is left.",
	},
	["zone.e.coast"] = {
		"walks down to where the sand turns dark and wet, and a wave runs up to lap at {g:his|her} boots.",
		"turns toward the creak of a half-buried wreck, its ribs bleached by salt.",
	},
	["zone.e.ruin"] = {
		"traces a worn inscription with {g:his|her} fingertips; only a handful of letters remain.",
		"steps over a fallen column, and a lizard darts off into the cracks.",
	},
	["zone.e.sacred"] = {
		"lowers {g:his|her} voice and {g:his|her} head, though no one has asked.",
		"slows on the soft grass; the clink of {g:his|her} gear suddenly sounds out of place.",
	},
	["zone.e.city"] = {
		"edges past a cabbage cart and two children chasing each other.",
		"dodges, barely, a bucket of slops tipped from an upper window.",
		"pauses under an inn's creaking sign; the smell of stew reaches all the way to the street.",
	},
	["zone.e.dawn"] = {
		"sets off in the gray light of dawn, dew darkening the hem of {g:his|her} cloak.",
		"rolls stiff shoulders and watches the sky pale above {zone}.",
	},
	["zone.e.night"] = {
		"moves on carefully in the dark; every snapped twig rings out like a call.",
		"goes still. A rustle, somewhere off in the dark, then quiet again.",
	},

	-- musings
	["muse.01"] = {
		"Sometimes I wonder whether the songs will remember the right names.",
		"I wonder if anyone, a hundred years on, will know I came this way.",
	},
	["muse.02"] = {
		"No one chooses the season they are born in. The harvest, though, is ours.",
		"The world doesn't ask leave before it changes. It only asks that we show up.",
	},
	["muse.03"] = {
		"Every great tale begins with someone who decides not to stay home.",
		"Someday someone will tell the tale of this journey. Let's make it worth the listening.",
	},
	["muse.04"] = {
		"They say the journey matters more than the destination. They have never seen my boots.",
		"I've walked so far my feet want to renegotiate their terms.",
	},
	["muse.05"] = {
		"I have known heroes braver than me. Nearly all of them are underground.",
		"Now and then I count the companions I've lost. I always stop before I'm done.",
	},
	["muse.06"] = {
		"The world is older than we think, and remembers more than we would like.",
		"Every stone under my boots has been mountain, sand, seabed. I'm only passing through.",
	},
	["muse.07"] = {
		"Even the longest night ends. Not because the light is strong, but because it is stubborn.",
		"A candle doesn't beat the night. It's enough to see where to put your foot.",
	},
	["muse.08"] = {
		"Something dreams beneath the world. I hope it never wakes.",
		"Some nights the ground trembles, just barely, and no one mentions it. As if we all know better than to ask.",
	},
	["muse.09"] = {
		"Destiny chose me. I'd like to know who gave it permission.",
		"They told me I was meant for great things. So far it's mostly great blisters.",
	},
	["muse.10"] = {
		"Wars end, kings fall, but the roads remain. Someone will have to walk them.",
		"Every bridge we cross was built by someone we'll never meet. The least we can do is reach the far side.",
	},
	["muse.night.01"] = {
		"The stars are cold and close tonight. Like old friends who no longer speak.",
		"At night the world shrinks to the circle of my own footsteps. It's almost a relief.",
	},
	["muse.night.02"] = {
		"At night, memories walk faster than we do.",
		"At night every creak sounds like someone I used to know.",
	},
	["muse.dawn.01"] = {
		"Another dawn. None was ever promised to me.",
		"Dawn chill in my bones, and the first bird trying out its voice. Here we go again.",
	},
	["muse.dusk.01"] = {
		"The sun lies down on the hills like a tired old hound.",
		"At this hour the colors leave one at a time. Red always goes last, stubborn to the end.",
	},
	["muse.rest.01"] = {
		"A roof, a fire, and no one trying to kill me. Almost suspicious.",
		"Boots off, feet warm. If a dragon shows up now, it can take a number.",
		"Something hot in the bowl and a chair that doesn't wobble. Luxury.",
	},
	["muse.rest.02"] = {
		"Inns are full of stories. Half are true, and those are the saddest.",
		"For one night nobody needs me to be brave. Strange how heavy that is, once you set it down.",
	},

	-- musings: narrator
	["muse.e.01"] = {
		"gazes into the distance, and for a moment seems far older than {g:his|her} years.",
		"rubs a hand over {g:his|her} face, and for a moment all the weariness shows.",
	},
	["muse.e.02"] = {
		"hums an old tune under {g:his|her} breath, whose words {g:he|she} has long forgotten.",
		"whistles a few off-key notes, breaks off, and starts again from the top.",
	},
	["muse.e.03"] = {
		"checks the straps of {g:his|her} gear one by one, with practiced hands.",
		"picks a flat stone off the path, turns it over in {g:his|her} fingers, then pockets it.",
	},
	["muse.e.night"] = {
		"tips {g:his|her} head back to the night sky and stays like that for a long while.",
		"draws {g:his|her} cloak close and listens to the sounds of the night, one by one.",
	},
	["muse.e.rest"] = {
		"sits on the edge of a step and shakes a pebble out of {g:his|her} boot.",
		"yawns hugely, only half covering it with a hand.",
	},
	["muse.e.inn"] = {
		"stretches {g:his|her} legs under the table while the chatter of the common room washes over {g:him|her}.",
		"warms {g:his|her} hands around a lukewarm mug, eyes following the comings and goings of the room.",
		"leans back against the wall, and for the first time in hours {g:his|her} shoulders loosen.",
	},
	["muse.e.hearth"] = {
		"watches the hearth fire as a log collapses in a burst of sparks.",
		"holds {g:his|her} hands out to the fire, warmth creeping slowly back into stiff fingers.",
	},
	["faction.alliance.muse.01"] = {
		"One banner, and under it people who count their lives in decades and people who count them in centuries. We still manage to agree on the road.",
		"The Alliance is a long table with odd guests under one banner: different tongues, different songs, different ideas of a proper meal. Somehow nobody gets up and leaves.",
		"Strangers by birth, kin by promise, all under the same banner. That's the Alliance on a good day, and most days are good enough.",
	},
	["faction.alliance.muse.02"] = {
		"The Alliance has broken before and been mended. The mended places are the strongest.",
		"We've been split apart and stitched back together more than once. Look closely and you'll see the seams holding.",
		"Broken, then mended. Every time, the Alliance comes out a little tougher at the joins.",
	},
	["faction.alliance.muse.03"] = {
		"Out there, a Horde scout is squinting at the horizon and wondering about me. Two of us losing sleep over strangers.",
		"Every time I check a ridge for red banners, I picture someone on the far side checking for blue ones. A whole world of people looking over their shoulders.",
		"The Horde worries about us, we worry about the Horde. Between the two of us, the worrying is in very good hands.",
	},
	["faction.alliance.muse.04"] = {
		"On every far road there's some little outpost flying our banner, kept by people who haven't seen home in years. I think of them when my feet hurt.",
		"Our banner flies over places nobody back home could find on a map. Somebody stands under each one, every day.",
		"Every lonely tower with our banner on it means a handful of our people chose to stay where it was hard. I owe them more than a nod.",
	},
	["faction.alliance.muse.05"] = {
		"hums a few bars of a marching song picked up somewhere on the Alliance roads, off-key and quite unbothered.",
		"whistles an old Alliance marching song under {g:his|her} breath, losing the tune halfway and carrying on regardless.",
	},
	["faction.alliance.muse.06"] = {
		"The north is still lost. Every Alliance map has a gray stretch where a kingdom used to be, and nobody has had the heart to redraw it.",
		"Lordaeron was the heart of the old Alliance. Now the maps keep its name out of habit, and the dead keep the rest.",
	},
	["faction.horde.muse.01"] = {
		"The old Horde was a fist someone else had closed. This one, for better or worse, closes its own hand.",
		"In the human kingdoms they remember the old Horde, and they're right to. This one is trying to be something else, and that's harder than any war.",
		"Once the Horde was a weapon in someone else's hand. Now it has to learn to be a people, and nobody teaches that.",
	},
	["faction.horde.muse.02"] = {
		"The Alliance has shinier armor. We have louder drums. I know which one I'd rather hear coming.",
		"Let them polish their armor. A Horde drum carries further than any shine.",
		"Their armor gleams; our drums boom. Only one of those still works in the dark.",
	},
	["faction.horde.muse.03"] = {
		"The Horde doesn't ask where you were born. It asks whether you'll stand when it counts.",
		"Nobody in the Horde cares where you came from, only whether you hold when the line bends.",
		"For the Horde. Not because I was told to say it: because I've seen who stands beside me when I do.",
	},
	["faction.horde.muse.04"] = {
		"Wherever the Horde has a camp, there's a fire with room for one more. Not always a warm welcome, but always the fire.",
		"The camps of the Horde don't all look alike, but each has a fire and somebody stirring a pot over it. I'm grateful for both.",
		"Not every Horde fire greets me warmly. Every one of them lets me sit down beside it.",
	},
	["faction.horde.muse.05"] = {
		"Not everyone in the Horde loves everyone else in the Horde. We keep the peace anyway; that is the work, and it's never finished.",
		"Orc and Forsaken, troll and tauren: some of those friendships are only a truce with good manners. Truces count.",
	},
	["faction.horde.muse.06"] = {
		"drums a Horde marching beat on {g:his|her} thigh with two fingers, without seeming to notice.",
		"falls into the stride of a Horde war drum that nobody else can hear.",
	},
	["faction.horde.muse.07"] = {
		"Our Warchief grew up in chains in a human fortress. Maybe that's why he spent so long breaking other people's.",
		"A Warchief who was once a slave. Whatever else the Horde is, it is led by someone who knows what a chain weighs.",
	},
	["mood.city.muse.01"] = {
		"In a city nobody looks at you twice. After the wild, I can't decide if that's a rest or an insult.",
		"Hundreds of people, and not one of them needs anything from me. Strange how restful that is, and how lonely.",
	},
	["mood.city.muse.02"] = {
		"Some folk here have never left the city. Everything they know about the wild, they heard from people like me, and we exaggerate.",
		"Half this crowd has never slept anywhere but a bed. I envy them a little, and pity them a little more.",
	},
	["mood.city.muse.03"] = {
		"steps aside to let a hurried knot of townsfolk pass, and stands a moment amid the voices of a city going about its business.",
		"pauses in the middle of the crowd, letting a hundred voices wash past, none of them speaking to {g:him|her}.",
	},
	["mood.city.subzone_enter.01"] = {
		"slows on entering {subzone}, where the crowd changes and so does the smell of the air.",
		"walks into {subzone} and reads it the way city folk do: who is selling, who is watching, who is in a hurry.",
		"turns into {subzone}, one more corner of the city with its own noises and its own small business.",
	},
	["mood.dark.landmark.01"] = {
		"{landmark}. In a land like this, every name on the map is a small lantern somebody refused to put out.",
		"{landmark}. Somebody held on to this place and gave it a name, gloom or no gloom. That counts for something.",
	},
	["mood.dark.muse.01"] = {
		"The quiet here isn't empty. It's listening.",
		"Something about this place keeps my voice low, though no one has asked me to lower it.",
		"Even the air seems to wait here, as if something hasn't decided about me yet.",
	},
	["mood.dark.muse.02"] = {
		"I don't like this place, and I've a feeling the place has opinions about me too.",
		"Whistling helps. Not much, but in a place like this I'll take not much.",
	},
	["mood.dark.muse.03"] = {
		"glances back over {g:his|her} shoulder for the third time, and finds nothing there, again.",
		"stops, listens to a silence that seems too careful, and only then moves on.",
	},
	["mood.desert.muse.01"] = {
		"Every mouthful of water counts here. I've started hearing it slosh in the waterskin like a song I can't stop humming.",
		"Out here water stops being a thing and becomes a thought. I think it often.",
		"I ration the water and count the swallows. Dry land teaches arithmetic faster than any tutor.",
	},
	["mood.desert.muse.02"] = {
		"shakes the dust from one boot, then the other, knowing perfectly well it will be back within a dozen steps.",
		"spits out a mouthful of dust and walks on, as if that settled the argument.",
		"pulls a scarf higher over the mouth and lets the dry, dusty air rasp at whatever skin is left uncovered.",
	},
	["mood.desert.subzone_enter.01"] = {
		"{subzone}. Dust with a name on it.",
		"Here's {subzone}: the same dust, under a new name.",
	},
	["mood.fire.muse.01"] = {
		"Heat from every side, as if the ground itself were breathing on me.",
		"No shelter worth the name here. The heat breathes up from below as much as it bears down from above.",
		"Every breath tastes scorched. My throat has stopped complaining; it knows nobody's listening.",
	},
	["mood.fire.muse.02"] = {
		"Nothing grows here, nothing's cool, and everything wants a fight. Charming.",
		"If I'd wanted to be roasted, I'd have stood closer to a cook.",
	},
	["mood.fire.muse.03"] = {
		"lifts a hand before {g:his|her} face against the heat, as if that could hold it back.",
		"squints into the shimmer of the scorching air, and keeps to the cooler side of every rock.",
	},
	["mood.fire.subzone_enter.01"] = {
		"{subzone}. Hotter, if that's possible, and a little redder.",
		"Another name on scorched ground: {subzone}. It burns the same as the last one.",
	},
	["mood.jungle.muse.01"] = {
		"Everything here is growing, eating or hiding, and most of it is doing two at once.",
		"So much green that my eyes stop seeing it. Then a leaf moves the wrong way, and they wake right up.",
		"The jungle never stops. Something in it is always being born, and something always being swallowed.",
	},
	["mood.jungle.muse.02"] = {
		"slaps at something on {g:his|her} neck and checks the palm. Nothing there. Something was, though.",
		"pushes a curtain of vines aside and waits a breath before stepping through, listening to the wet, busy noise of the jungle.",
		"wipes the damp from {g:his|her} face for the tenth time, with no hope of it being the last.",
	},
	["mood.jungle.subzone_enter.01"] = {
		"{subzone}. Under all this green there's supposed to be a path.",
		"{subzone}, apparently. I'll take the jungle's word for it.",
	},
	["mood.plague.muse.01"] = {
		"This land belonged to a kingdom once. Now it belongs to the plague, and the plague keeps nothing tidy.",
		"People lived in this country, planted fields, argued over boundaries. The sickness took all of it and left only the outlines.",
		"A whole kingdom, and the plague went through it like damp through cloth.",
	},
	["mood.plague.muse.02"] = {
		"steps around something on the ground without looking at it too closely.",
		"gives a wide berth to a dark stain on the earth, and walks on without a second look.",
	},
	["mood.plague.muse.03"] = {
		"Don't touch anything. Don't eat anything. Don't trust anything that's lying still.",
		"Rules for this place: drink only what you brought, and assume the dead are only resting.",
	},
	["mood.plague.subzone_enter.01"] = {
		"{subzone}. Even here, the plague has left its fingerprints.",
		"{subzone}. The sickness has been here too; you can smell it in everything.",
	},
	["mood.plains.landmark.01"] = {
		"{landmark}. A few roofs in the middle of all this open land. Out here, that counts as a fortress.",
		"{landmark}. After so much grass and wind, any roof at all looks like a kindness.",
	},
	["mood.plains.muse.01"] = {
		"Open land. I can see trouble coming from a long way off, and trouble can see me just as well.",
		"Nowhere to hide out here, and that cuts both ways. Whatever is watching me, I'll see it first, or second.",
		"The grass hides nothing taller than a hare. That's a comfort, until I remember how tall I am.",
	},
	["mood.plains.muse.02"] = {
		"Grass to the knees and road to the horizon. Good walking country.",
		"Wide land, wide sky, and a road that doesn't seem in a hurry to end. I like it.",
		"Look at all this room. A body could walk for days and never bump into a wall.",
	},
	["mood.plains.muse.03"] = {
		"lets the wind push at {g:his|her} back for a while, and walks with it rather than against it.",
		"stops to watch the wind run across the grass in long silver waves, then walks on.",
		"turns {g:his|her} face into the wind that sweeps the open land, and lets it tug at hair and cloak.",
	},
	["mood.plains.muse.04"] = {
		"The horizon is so far off here that a whole day's walk hardly seems to move it.",
		"So much sky over so much land. Out here I feel my size, and it isn't much.",
	},
	["mood.plains.subzone_enter.01"] = {
		"{subzone}. More grass, more sky, and a new name to hang on them.",
		"Into {subzone}. Out here the borders are only names; the grass doesn't notice them.",
		"{subzone}. The wind got here before me, as it does everywhere on this open land.",
	},
	["band.b10_20.muse.01"] = {
		"I've started drawing my own map on the back of a supply list. The roads are crooked, the distances are wrong, and I'm proud of every line.",
		"I know which crossroads have an honest signpost and which ones lie. That's worth more than any coin I've earned so far.",
		"The roads are starting to make sense. Not all of them. Enough that I've stopped asking every guard for directions.",
	},
	["band.b10_20.muse.02"] = {
		"I can now rate every inn bed by how many springs stab you in the back. It's a skill.",
		"Never trust a stew you can't see the bottom of. I learned that one the hard way.",
		"Rule of the road: eat when there's food, sleep when there's a roof, and never ask what went into the pie.",
	},
	["band.b10_20.muse.03"] = {
		"tightens the straps of a pack that has grown heavier with every week on the road, and does not seem to mind.",
		"checks the soles of {g:his|her} boots, frowns at a fresh hole worn by the road, and walks on anyway.",
		"pauses to look back along the road, as if surprised at how much of it already lies behind.",
	},
	["band.b10_20.muse.04"] = {
		"Some things out there are still too big for me. I've learned to see them before they see me, and to take the long way round.",
		"I can tell now, at a glance, which beasts are my size and which are not. The second kind gets a wide berth and my respect.",
	},
	["band.b1_10.muse.01"] = {
		"Eleven coppers, a patched bag and half a loaf going hard. I've counted twice. It is still eleven.",
		"I keep my coins in three different pockets, so one bad day can only take a third of my fortune. A small fortune, granted.",
		"Every copper already has a job: bread, a bandage, a bed under a roof. Not one of them gets to sit idle.",
	},
	["band.b1_10.muse.02"] = {
		"Every howl out there sounds like it knows my name. And where I sleep.",
		"I can handle one wolf. Two, if they're polite and take turns.",
	},
	["band.b20_30.muse.01"] = {
		"Places that were names on a map are turning into places I've slept. The world is shrinking, and somehow getting bigger at the same time.",
		"I can walk a whole day now and still have something left for a fight at the end of it. I remember when a single hill emptied me.",
		"The road no longer frightens me. It's the things that use it I keep an eye on.",
	},
	["band.b20_30.muse.02"] = {
		"Every tavern has a fellow who swears he saw a dragon. I've stopped buying him drinks, but I still listen.",
		"Half the rumors on the road are lies, and the other half are worse. I'm learning which half to run from.",
		"Heard a story about a cave full of gold yesterday. Heard it about the cave before that, too. Caves are popular.",
	},
	["band.b20_30.muse.03"] = {
		"mends a torn strap by the roadside with quick, sure stitches, hands that were clumsy at this not long ago.",
		"cleans, checks and packs away {g:his|her} gear without looking, hands moving the way a cook's do in a familiar kitchen.",
		"reads the sky, the dust on the road and the tracks beside it, and picks a path with a steady hand on the map.",
	},
	["band.b20_30.muse.04"] = {
		"The road is full of strangers who share a fire for an hour and are gone at first light. I've stopped expecting to see them again.",
		"Faces at the inns change faster than I can learn them. I keep the kind ones, and let the rest blur.",
		"On the road you pass people going the other way. I sometimes wonder what they're leaving behind, and whether it's what I'm walking toward.",
	},
	["band.b20_30.muse.05"] = {
		"I'm not the one who started down this road. That one would have turned around at the first ditch.",
		"At some point along the way I stopped being a beginner. Nobody told me; I just noticed.",
		"There's still a lot I can't do. But the list of what I can is longer than it was.",
	},
	["band.b30_40.muse.01"] = {
		"I have a scar for most of the lessons I've learned. The ones without scars I keep forgetting.",
		"My body keeps a better record of these years than any journal. Every knot and scar has a date I could almost name.",
		"Old scars ache before a hard day. I've stopped resenting them; they're the most honest advisers I have.",
	},
	["band.b30_40.muse.02"] = {
		"My map has been folded and refolded so often the creases have become roads of their own.",
		"I had to buy a bigger map. The old one ran out of edges.",
		"There are fewer blank spaces on my map than there used to be, and I'm not sure I like it.",
	},
	["band.b30_40.muse.03"] = {
		"rolls a stiff shoulder until it gives a dull crack, a sound {g:he|she} seems to know well.",
		"runs a thumb along an old scar on the back of one hand, without seeming to notice doing it.",
		"eases down to sit with the slow care of someone whose knees have carried a great deal of road.",
	},
	["band.b30_40.muse.04"] = {
		"I can tell within a few words now whether a job is worth taking. The trick is believing myself.",
		"When someone says a task is simple, I ask what happened to the last one who tried. It saves time.",
		"I've learned to read the pause before a request. The longer it is, the worse the job.",
	},
	["band.b30_40.muse.05"] = {
		"The world is wider than anyone told me, and harder, and I'm still glad I set out to see it.",
		"I've walked far enough to know there's no end to it. That isn't a complaint.",
		"Every ridge I climb shows me three more. Some days that's a burden. Today it's a promise.",
	},
	["band.b30_40.muse.06"] = {
		"Fear hasn't left me. It's just learned to wait its turn, like a dog by the door.",
		"I still get afraid. The difference now is that I know exactly how afraid, and of what.",
	},
	["band.b30_40.muse.07"] = {
		"You can spot the green ones a mile off. Clean boots, loud voices, no idea.",
		"Sometimes I see youngsters charge a beast twice their size, and I almost envy them. Almost.",
	},
	["band.b40_50.muse.01"] = {
		"The farther I go, the more I see what's wrong with the world. Not the small wrongs anymore. The kind that need years and armies.",
		"I used to think the dangers ended somewhere. Now I know they just get older and better organized.",
		"The troubles people bring me have changed. Less 'wolves in the field', more 'something has woken under the hills'.",
	},
	["band.b40_50.muse.02"] = {
		"I don't jump at noises anymore. I just work out how far away they are and how much they'll cost me.",
		"Everything out here wants to eat me, curse me or rob me. I find that oddly reassuring. At least it's honest.",
	},
	["band.b40_50.muse.03"] = {
		"pauses on a rise and studies the land ahead the way a merchant studies a ledger, weighing what it will cost.",
		"checks every buckle and strap with slow, thorough fingers, a ritual older than whatever fear first taught it.",
		"stands a long while at the edge of the path, listening, before taking a single step farther.",
	},
	["band.b40_50.muse.04"] = {
		"People step aside for me on the road now. I can't decide whether it's respect or the look on my face.",
		"Folk I've never met know of me. Not much, and not always right, but they know. It's a heavier coat than it sounds.",
		"Strangers ask for my help as if I were a wall they could lean on. I hope I'm as solid as they think.",
	},
	["band.b40_50.muse.05"] = {
		"The longer I walk, the less I need to prove. It's the only thing that's gotten lighter.",
		"I fight less to win now and more to finish. There's a difference, and it took years to find it.",
		"Courage is cheap at the start of the road. Out here you pay for it daily, and you keep paying.",
	},
	["band.b40_50.muse.06"] = {
		"I've been away so long that home has become a direction more than a place, a door I point at without seeing.",
		"I used to know every crack in my own doorstep. Now the doorsteps I know best belong to inns.",
		"If someone asked me where I'm from, I'd still give the old answer and picture the old door. I'm just less sure it's true.",
	},
	["band.b40_50.muse.07"] = {
		"My joints predict trouble better than any seer. Today they say 'everything', which is unhelpful.",
		"I've reached the stage of adventuring where I check the exits before I check the menu.",
		"I've collected enough near misses to fill a book. Nobody would believe half of it, and the other half I'd rather forget.",
	},
	["band.b50_60.muse.01"] = {
		"There are fewer and fewer people who can teach me anything. The rest the world will have to teach me itself, and it's a harsh tutor.",
		"Trainers look at me differently now. Less like a pupil, more like a colleague who still owes them a little coin.",
		"I've reached the stretch of road where advice runs thin. From here on, I mostly learn by surviving.",
	},
	["band.b50_60.muse.02"] = {
		"The top is close enough to see. It looks smaller than I imagined, and higher.",
		"Almost there. And I'm starting to understand that 'there' is just a better view of the work left to do.",
		"Near the end of the climb. Funny: I thought I'd feel finished. I just feel ready.",
	},
	["band.b50_60.muse.03"] = {
		"looks out over the land with the quiet attention of someone who has walked most of it, and remembers what each road cost.",
		"tests every strap and seam by habit, the way old sailors check knots they tied themselves.",
		"sits back against a stone and lets the silence stretch, unhurried, like someone who has earned it many times over.",
	},
	["band.b50_60.muse.04"] = {
		"The troubles I hear of now aren't a farmer's troubles. They have names that make old soldiers lower their voices.",
		"There are things in this world that could end it, and I've started to feel it falls to me, among others, to stand in their way.",
		"Talk around the fires has changed. Nobody asks me about bandits anymore. They ask about the old terrible things, and whether they can be stopped.",
	},
	["band.b50_60.muse.05"] = {
		"I've been called a hero twice this week. Both times by someone who wanted something. Heroism has a market price.",
		"My gear has more patches than original stitching, and I wouldn't trade it for a king's wardrobe.",
		"Young ones keep asking how I got this far. I tell them: mostly by not dying, and a little by luck.",
	},
	["band.b50_60.muse.06"] = {
		"Lately I wonder what I'll do when there's nothing left to grow into. Hold the line, probably. Somebody has to.",
		"The end of the climb is near, and I keep thinking of the ones still at the bottom. Someone should leave the path in better shape than they found it.",
		"I don't need to get much stronger. I need to get wiser about what the strength is for.",
	},
	["band.b50_60.muse.07"] = {
		"The quiet moments are rarer now, and better. I've learned to sit inside them without reaching for the next thing.",
		"Odd how the closer I get to the top, the more I notice small things. A bird on a fence. Bread still warm.",
		"I've seen enough wonders that most don't stop me anymore. The ones that still do, I keep like coins in a pocket.",
	},
	["band.b60.muse.01"] = {
		"There is nothing left above me to reach for. That leaves the harder question: what to hold onto, and for whom.",
		"I spent years becoming strong enough. Now I spend my days deciding what's worth that strength.",
		"The climbing is over. What remains is choosing where to stand, and standing there.",
	},
	["band.b60.muse.02"] = {
		"I've looked at things that would empty a tavern if I described them. I don't. Some memories are better kept than shared.",
		"I've felt the heat of the world's worst dangers up close. Ordinary fears have a hard time getting my attention now.",
		"Most people never see what lies at the edges of the world. I have, and I sleep less for it, and fight better.",
	},
	["band.b60.muse.03"] = {
		"Advice for the young ones: choose your fights the way you'd choose a horse. Slowly, and never just because it looked at you.",
		"When the youngsters ask me the secret, I tell them there isn't one. There's only the next road, and not quitting on it.",
		"Keep your gear mended and your temper well short of its end. That's most of what I know, and it took me years.",
	},
	["band.b60.muse.04"] = {
		"watches the road with the patience of someone who no longer needs to hurry anywhere to prove anything.",
		"stands quite still, and those passing by keep a little farther off than the path requires.",
		"rests one hand on a weathered pack, the gesture of someone who has carried it to the edges of the world and home again.",
	},
	["band.b60.muse.05"] = {
		"When I help someone now, it isn't for the coin or the practice. It's a favor to the world, passed on from whoever helped me early on.",
		"I don't need the rewards anymore. I take the work because a strong arm left idle is a kind of theft.",
		"Every small job I take now repays a debt to the people who once did the same for a beginner who couldn't pay.",
	},
	["band.b60.muse.06"] = {
		"I've reached the point where wolves cross the road to avoid me. It took long enough.",
		"People keep calling me a legend. Legends don't queue at the blacksmith. I do, and the wolves still eye my boots.",
		"Being at the top mostly means everyone expects you to know the way. I just walk confidently and hope the wolves agree.",
	},
	["band.b60.muse.07"] = {
		"I'm as strong as I'll ever be. It turns out strength doesn't make the world any lighter; it only lets you carry more of it.",
		"The view from the top is wide, and it shows every place that still needs help. I liked not knowing, a little.",
		"Hardly anything I meet surprises me now. Sometimes I miss that: being surprised.",
	},
	["band.b60.muse.08"] = {
		"Let the worst this world can raise come for us. I've spent a lifetime getting ready.",
		"Whatever rises next will find someone waiting. I've had time to prepare.",
		"I didn't climb this far to sit at the top admiring the view. There's work at every edge of the map.",
	},
	["landmark.w02.01"] = {
		"{landmark}. Rope, tar, fish and a dozen languages on the quay. Ports belong to whoever is passing through.",
		"{landmark}. Every ship tied up here is a road I could take. I won't, but it's good to know they're there.",
		"{landmark}: gulls, crates and loud dockhands. Whatever the world sells, it comes ashore somewhere like this.",
	},
	["landmark.w02.02"] = {
		"stops at the edge of {landmark} long enough to take its measure, then goes in.",
		"reads the name of {landmark} the way travelers do, and adds it to the long list carried in {g:his|her} head.",
		"slows on reaching {landmark}, as one does at any place that someone took the trouble to name.",
	},
	["mood.coast.landmark.w02.01"] = {
		"comes into {landmark} with the wind off the water tugging at {g:his|her} cloak.",
		"reaches {landmark}, where every board and rope seems to smell of brine.",
	},
	["mood.coast.muse.w02.01"] = {
		"The tide comes in, the tide goes out. It has kept that appointment longer than anyone has kept a promise.",
		"Salt on my lips and the long hush of the waves. The sea talks without pause and says the same thing, and it never bores me.",
		"Out there the water runs to the edge of the world. Some days that feels like freedom; some days like a wall.",
	},
	["mood.coast.muse.w02.02"] = {
		"lifts {g:his|her} head at the smell of salt carried in from the shore, and breathes it in slowly.",
		"listens to the far sound of the surf, keeping time with it for a few steps without meaning to.",
	},
	["mood.coast.subzone_enter.w02.01"] = {
		"{subzone}. You can hear the sea from here. Everything near the water ends up sounding a bit like it.",
		"{subzone}. Smells of salt and wet wood. I don't mind it.",
		"{subzone}. Gulls overhead, arguing as usual. Some things are the same on every shore.",
	},
	["mood.deep.muse.w02.01"] = {
		"No sky down here, only the weight of everything above. I try not to think about how much that is.",
		"The dark in these places is thick enough to lean on. I don't; something might lean back.",
	},
	["mood.desert.landmark.w02.01"] = {
		"{landmark}. Shade, water, other people. In dry country a name on the map promises those three, or should.",
		"{landmark}. Whatever else it is, it's a place to stand out of the dust for a while.",
	},
	["mood.desert.subzone_enter.w02.01"] = {
		"{subzone}. Grit in the corners of my eyes before I've taken ten steps.",
		"{subzone}. Sand underfoot, sand on the wind, and sand in my boots by evening.",
	},
	["mood.fire.landmark.w02.01"] = {
		"{landmark}. Somebody keeps a name alive on this scorched ground. Stubbornness like that deserves a nod.",
		"{landmark}. Here even a name feels hot to the touch.",
	},
	["mood.fire.subzone_enter.w02.01"] = {
		"steps into {subzone} with a hand raised against the heat coming off the rock.",
		"squints into {subzone}, where the air shimmers and tastes faintly of ash.",
	},
	["mood.forest.landmark.w02.01"] = {
		"comes into {landmark} beneath the branches, where the trees seem to have stepped back just enough to make room.",
		"reaches {landmark} and notices how the place keeps to the shade, as if it had asked the forest's leave to stand.",
	},
	["mood.forest.muse.w02.01"] = {
		"Under the trees the hours pass differently. I've stopped counting them and started counting birdcalls.",
		"The leaves keep up a steady whisper overhead. It isn't about me, and that's the restful part.",
	},
	["mood.forest.muse.w02.02"] = {
		"Every tree looks like the last one. If anyone spots a path, do shout.",
		"Roots, ferns, more roots. Lovely, as long as you don't need to go anywhere in a straight line.",
	},
	["mood.forest.subzone_enter.w02.01"] = {
		"{subzone}. Keep your voice down; the woods carry it farther than you'd think.",
		"{subzone}. Mind the roots. They were here first, and they won't move for anyone.",
	},
	["mood.jungle.landmark.w02.01"] = {
		"{landmark}. Somebody carved a place out of all this green and keeps on carving. Stop for a season and the vines would take it back.",
		"{landmark}. People, roofs, voices: a little island of order, with the jungle leaning in at the edges.",
	},
	["mood.mountain.landmark.w02.01"] = {
		"{landmark}. People who settle in the mountains settle to last. You can tell by how they've dug in.",
		"{landmark}. A level patch of ground, claimed and kept. Up here that's no small thing.",
	},
	["mood.mountain.muse.w02.01"] = {
		"Up here the ground is all slope and argument. Every step has to be won, and then won again.",
		"The ridges stand around like old soldiers who've forgotten the war but not the post.",
	},
	["mood.mountain.muse.w02.02"] = {
		"waits for a trickle of loose stones to finish rattling down the slope, then picks a firmer line upward.",
		"leans into the climb, one hand on the rock, and allows {g:himself|herself} a single look back at how far the path has come.",
	},
	["mood.mountain.subzone_enter.w02.01"] = {
		"{subzone}. Watch your footing; the loose rock here has opinions.",
		"{subzone}. Uphill, naturally. It's always uphill.",
	},
	["mood.plague.landmark.w02.01"] = {
		"{landmark}. Every name in this country has two stories now: what it was, and what the sickness made of it.",
		"{landmark}. I look for signs of the living here, and count them carefully when I find them.",
	},
	["mood.plague.subzone_enter.w02.01"] = {
		"{subzone}. Breathe through your sleeve, and touch nothing that's growing.",
		"{subzone}. Keep moving, and don't drink from anything here.",
	},
	["mood.plains.landmark.w02.01"] = {
		"reaches {landmark}, the first thing in a long while to stand taller than the grass.",
		"comes upon {landmark} after a long stretch of open grass, and slows to look around.",
	},
	["mood.plains.subzone_enter.w02.01"] = {
		"crests a low rise into {subzone} and stops to take in the long, open run of the land.",
		"walks into {subzone} with the wind at {g:his|her} back, the grass bending ahead as if to show the way.",
	},
	["mood.ruin.muse.w02.01"] = {
		"Someone cut these stones to fit, and fitted them, and was sure they'd stand forever. Half of them still do.",
		"A doorway with no house left around it: you see a lot of those in a place like this. I always want to knock.",
		"Every ruin is an argument someone lost with time. Time doesn't gloat; it just keeps going.",
	},
	["mood.ruin.subzone_enter.w02.01"] = {
		"{subzone}. I pick my way over tumbled stone, guessing where the walls once ran.",
		"{subzone}. I step around the fallen pieces with care, as if they still belonged to someone.",
	},
	["mood.snow.muse.w02.01"] = {
		"The cold gets in at the cuffs and the collar, patient as a thief. I keep moving; it's the one coin it can't take.",
		"My breath hangs in front of me, white and slow. Out here even breathing leaves a trace.",
		"Everything here is white and so still that my own footsteps sound rude.",
	},
	["mood.snow.subzone_enter.w02.01"] = {
		"stamps the cold out of {g:his|her} feet on reaching {subzone}, breath smoking in the frozen air.",
		"pulls {g:his|her} collar up on entering {subzone}, where the wind comes off the ice with nothing to slow it.",
	},
	["mood.swamp.muse.w02.01"] = {
		"Damp in the boots, damp in the bedroll, damp in the bread. The marsh shares everything it has.",
		"Something croaks, something splashes, something buzzes at my ear. The swamp is never quiet; it only changes the subject.",
		"I've stopped trying to stay dry. Now I just try to stay ahead of the leeches.",
	},
	["mood.swamp.subzone_enter.w02.01"] = {
		"{subzone}. Firm ground looks scarce. I'll take what there is and be grateful.",
		"{subzone}. Reeds, mud and a smell of old water. The marsh just keeps changing its name.",
	},
	["muse.clear.w02.01"] = {
		"Not a cloud anywhere. The sky has nothing to hide, and for once neither do I.",
		"Clear skies. Distances look shorter than they are; my legs will find out the truth.",
	},
	["muse.clear.w02.02"] = {
		"Clear weather. No excuses today.",
		"Fine, clear air. Even my boots feel lighter.",
	},
	["muse.clear.w02.03"] = {
		"glances up at the open sky, finds nothing there to worry about, and walks on a little easier.",
		"breathes the clean, clear air deeply, as if storing some of it away for worse days.",
	},
	["muse.day.w02.01"] = {
		"Middle of the day, and half of it already spent on walking. The other half has plans of its own, I'm sure.",
		"Good daylight for getting things done. I just have to decide which things, and in what order.",
		"Daylight makes everything look manageable. I'll enjoy that while it lasts.",
	},
	["muse.day.w02.02"] = {
		"Broad daylight. Whatever's out there can see me coming. Fair enough; I can see it too.",
		"Daytime. Honest working hours. Let's earn our bread.",
	},
	["muse.fog.w02.01"] = {
		"The fog swallows everything past a dozen paces. The world has shrunk to a small gray room, and I'm in it.",
		"Shapes loom out of the fog and turn out to be rocks or trees, mostly. It's the 'mostly' that keeps me awake.",
	},
	["muse.rain.w02.01"] = {
		"Rain drums on my hood and finds the gap at the back of my neck, as it always does.",
		"The rain turns every road into a stream and every thought into a slow one. Fine. I'll think slowly.",
	},
	["muse.rain.w02.02"] = {
		"Rain. Wonderful. My pack weighs twice as much and smells like a wet dog.",
		"If this keeps up I'll need a boat, not boots.",
	},
	["muse.sand.w02.01"] = {
		"Sand in the teeth, sand in the boots. I'll be shaking this storm out of my clothes for a week.",
		"Can't see ten paces in this. Cover your face and keep walking; the wind gets bored eventually.",
	},
	["muse.snow.w02.01"] = {
		"stops to watch the snow come down, one slow flake after another, and for a moment forgets to be cold.",
		"brushes the snow from {g:his|her} shoulders, knowing full well the sky will put it back.",
	},
	["subzone_enter.clear.w02.01"] = {
		"{subzone}, and not a cloud over it. You can see every corner from here.",
		"{subzone}. Clear air. Good: whatever's here, I'll see it coming.",
	},
	["subzone_enter.day.w02.01"] = {
		"{subzone}, in good daylight. I take a long look; the light won't always be this generous.",
		"{subzone}. Daylight, and no hurry. For once the hours seem to be on my side.",
	},
	["muse.w04.001"] = {
		"Left foot, right foot. Most of the great journeys I've heard of were only that, told with more drums.",
		"Strip any heroic march of its songs and what's left is somebody putting one boot in front of the other.",
		"Every road anyone ever sang about was walked one ordinary step after another.",
	},
	["muse.w04.002"] = {
		"The road never asks where I'm going. It's the only one that doesn't.",
		"Nobody on the road wants to know why. It just runs on ahead and lets me follow.",
	},
	["muse.w04.003"] = {
		"Shortcuts. Every one I've taken was a long way round with a better name.",
		"No more shortcuts. They're just detours that lie about their length.",
		"A shortcut is a promise made by somebody who never walked it.",
	},
	["muse.w04.004"] = {
		"Some roads in this world are older than any kingdom that claims them. They'll outlast the next few, too.",
		"Kingdoms put their names on roads the way children carve a table. The road never notices.",
		"Under every road there's an older road, and under that, someone's first footprints.",
	},
	["muse.w04.005"] = {
		"I don't need to know where it ends. I need to know the next mile, and I usually do.",
		"The far end can stay a mystery. The next stretch is all I've ever really had to manage.",
	},
	["muse.w04.006"] = {
		"Walking is easy. It's the stopping that hurts, when the legs remember what they've been doing.",
		"The legs never complain while they're moving. They save it all for the moment I stop.",
		"Keep going and the body forgets. Stand still and it hands over the whole bill.",
	},
	["muse.w04.007"] = {
		"looks back over {g:his|her} shoulder at the way behind, as if to measure it.",
		"casts a long look back the way {g:he|she} came, weighing the distance.",
	},
	["muse.w04.008"] = {
		"Half the faces I pass on the road I'll never see again. I've stopped finding that sad. Mostly.",
		"People met on the road are like pages of someone else's book. I read a line and hand it back.",
		"So many strangers, each going somewhere I'll never know. We pass like boats with no lanterns.",
	},
	["muse.w04.009"] = {
		"Right. Onward, then. The world won't walk itself.",
		"Come on. Nothing ever got any closer by being stared at.",
		"Up and moving. Distance doesn't shrink out of politeness.",
	},
	["muse.w04.010"] = {
		"Every map I've owned was drawn by someone who never had to walk it.",
		"Maps are lovely things. Flat, dry, and nothing on them ever bites.",
	},
	["muse.w04.011"] = {
		"There's always one more hill past the last one. I hope that never stops being true.",
		"The world keeps a spare horizon behind every horizon. Good. I'd hate to run out.",
	},
	["muse.w04.012"] = {
		"Find a pace you could keep all day, then keep it. That's most of what I know about travel.",
		"Never the fastest pace. The one you can hold till you arrive. The rest is detail.",
	},
	["muse.w04.017"] = {
		"hitches {g:his|her} pack higher on {g:his|her} back and listens to what rattles.",
		"shifts the weight of {g:his|her} pack from one shoulder to the other, frowning at the balance.",
		"pats down every pocket in turn, the way people do when they know exactly what's in them.",
	},
	["muse.w04.022"] = {
		"Nothing I cook on the road tastes of anything but smoke and hurry.",
		"Road food has one flavor, whatever goes in the pot: smoke, with a hint of being tired.",
	},
	["muse.w04.025"] = {
		"Eat when you can, drink when you can, sit when you can. The rest matters less than people say.",
		"First rule of the road: never pass up clean water. Second rule: see the first rule.",
	},
	["muse.w04.026"] = {
		"breaks a crust in two, considers both halves, and starts on the bigger one.",
		"fishes a heel of bread out of a pocket, inspects it for a long moment, and eats it anyway.",
		"chews on something tough with grim determination, jaw working like a millstone.",
	},
	["muse.w04.030"] = {
		"weighs {g:his|her} purse in one hand, sighs, and tucks it away again.",
		"tips a few coins into {g:his|her} palm, looks at them as if they had personally let {g:him|her} down, and puts them back.",
	},
	["muse.w04.044"] = {
		"pauses mid-step and listens, head tilted, until the moment passes.",
		"goes still for a breath, eyes moving, then slowly lets the air out.",
		"stops, listens to something only {g:he|she} seems to hear, and lets it go.",
	},
	["muse.w04.047"] = {
		"touches two fingers to {g:his|her} chest, a small private gesture that means something only to {g:him|her}.",
		"makes a small, quick sign over {g:his|her} heart, too small for anyone else to read.",
	},
	["muse.w04.054"] = {
		"rolls {g:his|her} shoulders until something in them gives a satisfying crack.",
		"stretches with a wince, testing each joint as if counting what's still in working order.",
		"works a stiff wrist in slow circles, jaw set.",
	},
	["muse.w04.057"] = {
		"Every stranger is carrying a story heavier than their pack. I can only ever guess at it.",
		"The people I pass all have somewhere to be and someone on their mind. It's humbling, if I let it be.",
	},
	["muse.w04.058"] = {
		"Nod to everyone on the road. Half will nod back, and you'll remember the other half.",
		"A nod costs nothing. I hand them out freely and a few come back.",
	},
	["muse.w04.081"] = {
		"I'm not lost. I'm thoroughly exploring the wrong direction.",
		"Lost? No. I'm conducting a very detailed survey of where I'm not supposed to be.",
		"I know exactly where I am. It's everywhere else that's gone missing.",
	},
	["muse.w04.119"] = {
		"Good company is worth a detour. Bad company is worth two.",
		"I'll walk an extra mile for good company, and two to avoid bad.",
	},
	["muse.w04.126"] = {
		"drums {g:his|her} fingers on {g:his|her} belt, keeping time to some tune nobody else can hear.",
		"taps out a rhythm against {g:his|her} thigh, lost in a song that never quite reaches {g:his|her} lips.",
	},
	["muse.w04.127"] = {
		"turns something small over and over in {g:his|her} fingers, not looking at it.",
		"stares at nothing for a while, thumb rubbing slowly along a strap.",
		"picks absently at a loose thread, eyes somewhere very far off.",
	},
	["muse.w04.128"] = {
		"takes a long breath in through the nose and lets it out slowly, as if setting something down.",
		"breathes out hard, and {g:his|her} shoulders drop an inch.",
		"draws a deep breath and holds it a moment before letting it go.",
	},
	["muse.w04.129"] = {
		"murmurs a list under {g:his|her} breath, ticking the items off on {g:his|her} fingers.",
		"counts something off on {g:his|her} fingers, frowns, and starts the count over.",
	},
	["muse.w04.130"] = {
		"scrapes something unpleasant off the sole of a boot, without looking too closely at what it is.",
		"inspects the sole of one boot, finds a new hole in it, and gives it a look of deep betrayal.",
		"lifts one boot, regards the state of it, and sets it down again with a weary grunt.",
	},
	["muse.w04.131"] = {
		"stays quiet for a long moment, as if listening to something very far away.",
		"falls silent, and the silence seems to suit {g:him|her}.",
		"lets the talk in {g:his|her} head run down, and keeps the quiet that is left.",
	},
	["muse.w04.132"] = {
		"mutters something unrepeatable at nothing in particular, and looks the better for it.",
		"says one short, rude word to the world in general, and seems to mean it fondly.",
	},
	["muse.w04.133"] = {
		"touches {g:his|her} weapon without looking, just to make sure it is where it should be.",
		"rests a hand on {g:his|her} weapon for a moment, the way some people touch a doorframe for luck.",
		"checks by feel that everything that should be within reach is within reach.",
	},
	["muse.w04.134"] = {
		"goes quiet, with the look of someone rereading an old letter only {g:he|she} can see.",
		"turns inward for a time, as though walking back down some road only {g:he|she} remembers.",
	},
	["muse.w04.135"] = {
		"sniffs at {g:his|her} own sleeve, grimaces, and visibly lowers {g:his|her} standards.",
		"catches {g:his|her} own scent, winces, and keeps a straight face with great dignity.",
	},
	["muse.w04.136"] = {
		"sits down for a moment with the deep sigh of someone who has earned it.",
		"lowers {g:himself|herself} down for a short rest, joints protesting all the way.",
		"eases down to rest a while, legs stretched out, boots crossed at the ankle.",
	},
	["muse.w04.137"] = {
		"fiddles with a stubborn buckle, humming tunelessly, until it finally gives in.",
		"wrestles briefly with a twisted strap and wins, by a narrow margin.",
		"tugs at a knot that won't come loose, mutters at it, and tries {g:his|her} teeth.",
	},
	["muse.w04.138"] = {
		"flexes {g:his|her} fingers one by one, as if checking that they all still answer.",
		"opens and closes {g:his|her} hands slowly, looking at them as if they belonged to a friend.",
	},
	["muse.w04.139"] = {
		"turns slowly in place, taking the measure of everything around {g:him|her}.",
		"looks this way and that with the unhurried attention of someone used to strange places.",
		"takes stock of the surroundings with one long, patient look.",
	},
	["muse.w04.144"] = {
		"takes a moment with no hurry in it at all, as though the world had agreed to wait.",
		"lets {g:his|her} shoulders fall and simply breathes, in no rush to be anywhere.",
	},
	["muse.w04.148"] = {
		"Plenty of road left. Plenty of me, too. Let's see which runs out first.",
		"A long way still to go. Good. I'm not finished either.",
		"The road isn't done with me, and I'm not done with it.",
	},
	["muse.w04.150"] = {
		"Good luck to everybody out there walking somewhere they'd rather not. I know the feeling.",
		"To everyone else on the road right now: keep your boots sound and your purse close.",
	},
	["muse.w04.151"] = {
		"To the road ahead, and to everyone who wore it smooth before me.",
		"My respects to the miles behind me. They were honest, if not kind.",
		"Here's to the ones who walked this world first and left the path for the rest of us.",
	},
	["band.b60.muse.w10.001"] = {
		"Every road out of a first village looks short to me now. It isn't the road that shrank.",
		"There was a time a single hill felt like a day's march. The hills haven't changed. The legs have.",
		"The first roads of my life seemed endless. Looking back, they were barely the length of a good argument.",
	},
	["band.b60.muse.w10.002"] = {
		"walks without hurry, gear worn smooth at every edge, with the look of someone the road has finished testing.",
		"adjusts a strap that has been adjusted a thousand times before, without needing to look.",
		"checks each buckle and seam in turn, the slow inventory of someone who has learned what a loose one costs.",
	},
	["band.b60.muse.w10.003"] = {
		"Sooner or later every road at this height leads to the Plaguelands. The ones who walk them don't talk about it much afterward.",
		"The Plaguelands are where strength finds out what it's worth. The Scourge never stops asking.",
		"Up north the land itself is sick, and the Argent Dawn holds a chapel against it with stubbornness and little else. I understand stubbornness.",
	},
	["band.b60.muse.w10.004"] = {
		"Half my coin goes to repairs now. Being strong is mostly an expensive way to get hit by bigger things.",
		"There's a pair of gloves in Blackrock with my name on them. I only have to persuade their current owner.",
		"Repairmen everywhere seem glad to see me. That isn't fame. That's a regular customer.",
	},
	["band.b60.muse.w10.005"] = {
		"Strength is a debt. The world lent me hard years to build it, and it expects to be paid in kind.",
		"There's no point being this strong for my own sake. A shield nobody stands behind is just a heavy plate.",
		"Whatever I've become, it should stand between something terrible and someone who can't.",
	},
	["band.b60.muse.w10.006"] = {
		"Some days the body lists every road it has walked, one ache after another, and expects me to listen.",
		"Beginners get tired. This is something else: the weariness of knowing exactly how much is left to do.",
		"I could rest. Nobody would blame me. That's precisely why it's so hard to.",
	},
	["band.b60.muse.w10.007"] = {
		"If you're new to this: buy bandages before you buy anything shiny. You'll thank me inside a week.",
		"First lesson, free of charge: the thing that looks harmless is usually the one that bites.",
		"A word to anyone starting out: run sooner than feels proud. Pride heals slower than bruises.",
	},
	["band.b60.muse.w10.008"] = {
		"People I've never met know my face now. I'm not sure I like being a story they tell without me.",
		"Strangers nod at me as if we'd shared a campfire. Word travels farther than I ever have.",
		"My name walks into every town ahead of me these days. I spend half my time catching up with it.",
	},
	["band.b60.muse.w10.009"] = {
		"The dragonflights are stirring. Black in the mountain, green at the edges of the great trees, blue over the ruins of Azshara. Whatever they're waiting for, it isn't us.",
		"Dragons were a story for children once. At this point in the road they're an entry on the list of things to prepare for.",
		"Every dragonflight seems to have its own business in this world, and none of them has asked our opinion.",
	},
	["band.b60.muse.w10.010"] = {
		"Everyone talks about Molten Core like it's a tavern down the road. It's a volcano. Full of fire. On purpose.",
		"They want forty people to walk into a mountain of fire and fight its master. Forty. I can't get four to agree on lunch.",
		"Onyxia's lair, Molten Core, the troll city in Stranglethorn... Every tavern table has a plan. Few of them have a date.",
	},
	["band.b60.muse.w10.011"] = {
		"I remember being afraid of the first thing that ever growled at me. Not the fear itself, which is gone, but how real it was.",
		"The early fears were small and honest. The ones I carry now are bigger and much better dressed.",
		"What frightened me at the start would barely make me turn my head today. I'm not sure that's only good news.",
	},
	["band.b60.muse.w10.012"] = {
		"Blackrock Mountain holds three wars in one: Dark Iron below, the Dark Horde above, dragons over both. Nobody sensible goes in alone, which says a lot about who goes in.",
		"That mountain in the Burning Steppes is the kind of place that makes people write their letters first.",
		"Inside Blackrock the heat comes from the stone, the hate comes from everyone, and the loot comes, if it comes, last.",
	},
	["band.b60.muse.w10.013"] = {
		"Silithus is sand, insects the size of carts, and a wall the night elves and the dragons sealed a thousand years ago. People keep walking up to that wall anyway.",
		"Cenarion Hold keeps watch over a desert that hums. Something under the sand is counting, and it isn't counting in our favor.",
		"The Twilight's Hammer camps in Silithus, the hives dig beneath it, and the gates of Ahn'Qiraj stay shut. For now, which is the least comforting phrase I know.",
	},
	["band.b60.muse.w10.014"] = {
		"People ask me for real things now. Not 'fetch ten pelts' but 'can you stop it'. I'm still learning to say yes without flinching.",
		"When someone asks for help these days, they look at me as if the asking were the hard part. For them, it was.",
		"Being asked isn't the same as being hired. Hired, you owe the job. Asked, you owe the person.",
	},
	["band.b60.muse.w10.015"] = {
		"Let the Scourge send what it likes. Someone has to meet it, and I've run out of reasons that someone shouldn't be me.",
		"There are worse things than me in this world. I mean to find them before they find anyone else.",
		"The world is full of things that only stop when they're made to. Fine. That's the work.",
	},
	["band.b60.muse.w10.016"] = {
		"glances down at a pack full of things no beginner would recognize, and a few no beginner should touch.",
		"counts the coins in {g:his|her} purse, works out the repair bill in {g:his|her} head, frowns, and counts again.",
		"stretches until something in one shoulder answers with a pop, the sound of long service.",
	},
	["band.b60.muse.w10.017"] = {
		"In Caer Darrow they teach necromancy like a trade, with lessons and masters. That's the part I can't shake: how orderly it is.",
		"Stratholme is a city nobody let finish dying. The Scourge holds one half, the Scarlet Crusade the other, and neither will let it rest.",
		"Scholomance, Stratholme: names young adventurers whisper to sound brave. I say them plainly now, which is worse.",
	},
	["band.b60.muse.w10.018"] = {
		"Glory is a loud word for something that mostly looks like patience and repair bills.",
		"The songs make it sound like one great day. It's ten thousand ordinary ones, most of them muddy.",
		"Nobody writes ballads about the hundredth walk into the same dungeon. That's where the real work lives, though.",
	},
	["band.b60.muse.w10.019"] = {
		"Anyone heading for Blackrock? I'm good company, and better company once the dragons show up.",
		"If anyone needs one more for Blackrock Spire, I've got time, supplies and a terrible sense of self-preservation.",
		"Looking for a few steady people for the Plaguelands. Nerves required, heroics optional.",
	},
	["band.b60.muse.w10.020"] = {
		"Fewer people walk beside me at this height. Not lonelier, exactly. Quieter.",
		"Most of the faces from the early roads went their own ways long ago. I wish them well, wherever the road set them down.",
		"Strength thins out the company you keep. Not on purpose; the roads just get narrower.",
	},
	["band.b60.muse.w10.021"] = {
		"Any quiet place looks like a beginner's country to me now. Peaceful fields, small trouble, and someone just starting out who thinks it's the whole world.",
		"I like the gentle lands more than I did when they were all I could handle. You have to have seen the Plaguelands to love a plain meadow properly.",
		"The softest corners of the world are where everyone begins. I'm glad they exist, and glad someone keeps them soft.",
	},
	["band.b60.muse.w10.022"] = {
		"Rend Blackhand sits in the Spire playing warchief with a dragon's leash around his neck. Someone should tell him how that looks.",
		"Thaurissan's dwarves keep digging under the mountain, toward a master made of fire. Some people never learn which way is up.",
		"Every horror in the world has a court of people who chose to serve it. Those are the ones I can't forgive.",
	},
	["band.b60.muse.w10.023"] = {
		"The best thing the long road taught me is when not to fight. It took the longest to learn and gets used the most.",
		"Experience is mostly a list of mistakes I no longer have time to make.",
		"What I know now would fit in a short letter. Writing it took the whole road.",
	},
	["band.b60.muse.w10.024"] = {
		"There's talk of a necropolis hanging over the Plaguelands, a fortress of the dead that floats. I'd laugh, if the Argent Dawn weren't so quiet about it.",
		"The Lich King is far away, they say, across the sea in the frozen north. Far away has a strange way of reaching all the way here.",
		"The Scourge's masters never set foot on the field themselves. That's what frightens me: whoever moves the pieces can afford to wait.",
	},
	["band.b60.muse.w10.025"] = {
		"When the children ask if I've fought a dragon, I tell them 'not before breakfast'. It keeps them guessing.",
		"The young ones think I know everything. I let them, right up until they ask me for directions.",
		"Apparently I'm someone to look up to now. I'll try not to trip while they're looking.",
	},
	["band.b60.muse.w10.026"] = {
		"Every road up to this height is lined with people who didn't make it. I didn't know most of them. I think of them anyway.",
		"Strength is partly luck that never got a name. I try to remember that when I pass the cairns along the way.",
		"Plenty who were braver than me stopped somewhere on the way. Being here isn't a verdict on them.",
	},
	["band.b60.muse.w10.027"] = {
		"Everlook's goblins sell hot drinks at prices that should be a crime, and in Winterspring nobody argues. That's how you know a place is truly at the edge.",
		"The edges of the map are where the interesting trouble lives: Winterspring, Silithus, the Plaguelands. The middle of the world has been tidied.",
		"At this point the far corners feel closer than the capitals. I know the way to Everlook better than the way to a decent tailor.",
	},
	["band.b60.muse.w10.028"] = {
		"The Argent Dawn wants scourgestones, the Timbermaw want beads, the Thorium Brotherhood wants ore. Being trusted turns out to be a full-time errand.",
		"Standing is built the way walls are: one dull stone after another, and nobody notices until it holds.",
		"Every faction that matters wants proof, and proof comes in sacks. I've carried a lot of sacks.",
	},
	["band.b60.muse.w10.029"] = {
		"stands with the quiet of a blade tempered long ago, nothing left to prove and everything left to do.",
		"lifts {g:his|her} gaze without hurry, as if measuring the whole world for a job that still needs doing.",
		"breathes out slowly, and the whole long road seems to settle onto {g:his|her} shoulders and stay there, carried well.",
	},
	["band.b60.muse.w10.030"] = {
		"If all this strength ends up in an inn, telling stories over a mug, I'll have wasted it. There's still work.",
		"Purpose is easy when you're weak: get stronger. Now I have to choose one, and nobody hands it over.",
		"The world doesn't need another hero. It needs people who keep showing up after the songs stop. That much I can do.",
	},
	["band.b60.muse.w10.031"] = {
		"Everything I'm wearing was pried from something that didn't want to give it up. Fashion is hard work.",
		"People ask where I got these boots. The honest answer is 'from someone who no longer needed them', and that ends the conversation.",
		"Nothing I wear matches, but every piece of it has survived something. That's a style too.",
	},
	["band.b60.muse.w10.032"] = {
		"Being at the top only means the dangers left are the ones that were waiting for someone like me.",
		"I'm strong enough now to be noticed by the things that matter. I'm not sure that's the compliment it sounds like.",
		"Nothing in the ordinary world can hurt me much anymore. The world beyond the ordinary is where I'm headed anyway.",
	},
	["faction.alliance.muse.w10.001"] = {
		"Common is the tongue we trade, march and bicker in. Half the Alliance still counts, curses and dreams in something else.",
		"Ask a dwarf, a gnome and an elf for directions in Common and you'll get three accents and one road. That's the Alliance working as intended.",
		"Common for the orders, the mother tongue for the swearing. In any Alliance camp you can tell who stubbed a toe by the language that follows.",
	},
	["faction.alliance.muse.w10.002"] = {
		"The masons who rebuilt Stormwind sent their bill to the nobles and got silence back. Now the Westfall road collects from the whole Alliance, in red masks.",
		"Every ally bound for Stormwind crosses Westfall first, and sees what an unpaid debt looks like once it learns to carry a knife.",
		"A dwarf would call a mason's wage sacred. Stormwind's nobles called it negotiable, and the Defias have been negotiating ever since.",
	},
	["faction.alliance.muse.w10.003"] = {
		"A sailor in Menethil swore King Varian's ship never reached Theramore. A guard in Stormwind swore he never reached the ship. Everyone agrees he's gone; nobody agrees where.",
		"A peddler blames pirates, a priest blames the Horde, a drunk in Lakeshire blames the nobles. Every story of the missing king says more about the teller than about the king.",
		"Each tavern of the Alliance keeps its own version of where the king went. I've stopped collecting them: none of them has a happy last page.",
	},
	["faction.alliance.muse.w10.004"] = {
		"In Stormwind Keep a boy sits under a crown too large for him, and soldiers of five peoples take orders in his name. Bolvar Fordragon carries the weight; the boy carries the name.",
		"On paper the Alliance answers to a child king and a tired regent. I hope Bolvar Fordragon gets one unbroken sleep a year, and that the boy gets to be a boy now and then.",
	},
	["faction.alliance.muse.w10.005"] = {
		"The great forge of Ironforge hasn't gone cold in living memory, and dwarven memory is long. Whatever else the Alliance loses, that fire still burns under the mountain.",
		"Half the steel carried under our banners was poured beneath one mountain. Whoever we are, a dwarf has had a hand in keeping us whole.",
	},
	["faction.alliance.muse.w10.006"] = {
		"In Ironforge they lower their voices about the king's daughter. Taken by the Dark Irons, some say; gone to them of her own will, say others. Magni Bronzebeard says nothing at all.",
		"A king who digs up the past of the whole world, and can't get his own daughter out from under Blackrock. Even Ironforge's thick walls can't stop that from echoing.",
	},
	["faction.alliance.muse.w10.007"] = {
		"Magni had two brothers at his side once. One wanders the world for the Explorers' League; the other went north with a prince of Lordaeron, and the north kept him.",
		"Ironforge's royal house is short of brothers: Brann off digging somewhere, Muradin lost in the ice with the prince he went to help. The Alliance's oldest friend has paid its share.",
	},
	["faction.alliance.muse.w10.008"] = {
		"Darnassus sits in a tree across the sea, as far from the rest of the Alliance as a capital can be and still send soldiers. Some days that distance looks like wisdom.",
		"Ask a human how far Darnassus is and you'll hear 'a crossing'. Ask a night elf and you'll hear 'just far enough'.",
		"The night elves joined us late and keep their city over the water, up a tree. You can be a good ally and still prefer your own quiet.",
	},
	["faction.alliance.muse.w10.009"] = {
		"The Sentinels hold Ashenvale against the Warsong nearly alone. When the Alliance talks about its war with the Horde, the elves could teach it a thing or two about the price of timber.",
		"Every Warsong axe in Ashenvale bites a tree some Sentinel swore to keep. The rest of the Alliance reads about it in reports; the elves hear it in the wood.",
	},
	["faction.alliance.muse.w10.010"] = {
		"Some druids whisper that Teldrassil was planted without the blessing of the old powers. The Alliance's youngest capital, and even its own people argue over the roots.",
		"A great tree raised in a hurry, after a great tree was lost. The elves call it hope. Now and then a druid looks at the roots and says nothing, and the nothing is louder.",
	},
	["faction.alliance.muse.w10.011"] = {
		"Ask a gnome what the Alliance did when Gnomeregan fell and you get a bright smile and a new subject. The smile says enough.",
		"The gnomes lost a whole city and still fix everyone else's gadgets. If the Alliance ever marches on Gnomeregan, it owes them the front rank.",
	},
	["faction.alliance.muse.w10.012"] = {
		"Lady Proudmoore keeps a truce with the Warchief across the water. Some in the Alliance call it statecraft, some call it a betrayal waiting for a date. Theramore just keeps its gates open.",
		"Theramore talks to Orgrimmar; Stormwind doesn't. The Alliance has more than one idea of peace, and each comes with its own walls.",
	},
	["faction.alliance.muse.w10.013"] = {
		"We say 'the war with the Horde' as if it were one war. In Ashenvale it's timber, in Hillsbrad it's farmland, in Arathi it's a mine and a smithy. Everywhere it's somebody's brother.",
		"The war with the Horde has no front, only fences: a ridge in Hillsbrad, a lumber camp in Ashenvale, a crossroads in Stranglethorn. You learn where the fences run by where the graves are.",
	},
	["faction.alliance.muse.w10.014"] = {
		"The Alliance argues over Westfall and Ashenvale while the dead keep the whole north. Some days I think the Scourge is the only one of us not distracted.",
		"Every council of the Alliance keeps a chair for the Horde question, one for the Defias, one for the gnomes' city. The Scourge never needed a chair. It has the north.",
	},
	["faction.alliance.muse.w10.015"] = {
		"Seven human kingdoms stood behind the first Alliance, with dwarves and elves besides. Count the banners from that list still flying and you'll have fingers to spare.",
		"Lordaeron fallen, Alterac sold, Gilneas walled, Stromgarde in ruins, Dalaran shut away for years. The first Alliance didn't lose a war; it lost its members one by one.",
	},
	["faction.alliance.muse.w10.016"] = {
		"At Light's Hope the Argent Dawn takes anyone who'll stand against the dead, Alliance and Horde alike. The Scourge has managed what no king could, and made both sides share a chapel.",
		"In the Plaguelands an Alliance soldier and a Horde one may keep watch on the same wall, under the Argent Dawn. Nobody calls it peace. Nobody calls it war, either.",
	},
	["faction.alliance.muse.w10.017"] = {
		"In Alterac the Stormpike dwarves dig after their claims and the Frostwolves defend the only home they have. Both sides have a point, which is exactly why the valley never stays quiet.",
		"The Stormpike Guard calls for volunteers, and the Alliance sends them up into the Alterac mountains. The Frostwolves were there first; the dwarves came with a charter. Nobody up there reads charters.",
	},
	["faction.alliance.muse.w10.018"] = {
		"The Silverwing Sentinels hold a gulch where the Warsong cut the forest down. A flag goes one way, a flag goes the other, and the trees never get their say.",
		"Warsong Gulch: the Alliance carries their flag out, the Horde carries ours. It sounds like a game until you've seen the stumps.",
	},
	["faction.alliance.muse.w10.019"] = {
		"The League of Arathor fights the Defilers for a farm, a mine, a mill, a stable and a smithy. Kingdoms were founded on less, in those same hills. Kingdoms were lost on less, too.",
		"The Arathi hills were the cradle of the first human empire. Now the Alliance and the Horde race each other for a basin's stables and mill, and the weathered stones watch.",
	},
	["faction.alliance.muse.w10.020"] = {
		"Back in the cities they call the battlegrounds glory. Up close they're an argument with the Horde that nobody has the authority to end.",
		"Medals, marks of honor, a nod from a general. All for holding a field the Horde will hold again by next week.",
	},
	["faction.alliance.muse.w10.021"] = {
		"The boat between Menethil and Auberdine is where the Alliance truly meets: dwarves gripping the rail, gnomes timing the waves, elves pretending they aren't seasick.",
		"Kul Tiran sailors ferry the Alliance from coast to coast and nobody thanks them until the boat is late. Then everybody knows their names.",
	},
	["faction.alliance.muse.w10.022"] = {
		"Gryphons in the east, hippogryphs in the west. The Alliance can't even agree on what to fly, and both of them get you there.",
		"Feathers and a beak either way. Dwarves and elves will argue for an hour over which beast is better, and the beasts couldn't care less.",
	},
	["faction.alliance.muse.w10.023"] = {
		"The Wildhammer belong to the Alliance the way a gale belongs to a ship: they arrive when they please, from Aerie Peak, on gryphons, shouting. To be fair, they usually arrive.",
		"Not every dwarf answers to Ironforge. The Wildhammer keep their own counsel in the Hinterlands and lend the Alliance their gryphons, their tempers and, when it counts, their hammers.",
	},
	["faction.alliance.muse.w10.024"] = {
		"Not every dwarf stands with the Alliance. The Dark Irons crowned their own emperor under Blackrock, and the wound between the clans has never closed.",
		"The Dark Irons broke Thandol Span, so the road between Ironforge and the south has a hole in it. The Alliance has been laying planks over holes like that for years.",
	},
	["faction.alliance.muse.w10.025"] = {
		"Gilneas shut its gate, Quel'Thalas walked out, Stromgarde went its own way. The Alliance has lost more members to sulking than to the Horde.",
		"Every few years some kingdom slams the door on the Alliance and swears it's for good. The door's still on its hinges; the Alliance is mostly made of doors like that.",
	},
	["faction.alliance.muse.w10.026"] = {
		"Once the Alliance was human crowns, with dwarves and elves along for the war. This one is stranger: a boy king, a dwarf king, a high priestess, an exiled tinker, scholars from the sky, and a great deal of correspondence.",
		"The Horde has one Warchief. We have Stormwind's regent, Ironforge's king, Darnassus's priestess, Gnomeregan's tinker and the scholars of Zephras, and a courier who has never once had a day off.",
	},
	["faction.alliance.muse.w10.027"] = {
		"Every people of the Alliance keeps a ledger: who came when the gates fell, who sent a letter instead. None of the ledgers balance, and we march together anyway.",
		"Old debts hold the Alliance together better than new oaths. The dwarves remember who fought for Ironforge, the humans who fought for Stormwind, and everyone remembers who didn't.",
	},
	["faction.alliance.muse.w10.028"] = {
		"At Hyjal, the veterans say, orc, human and night elf stood shoulder to shoulder against the Legion. Then the fires went out, and everyone went home to their old quarrels.",
		"Once, beneath a burning mountain, the Alliance and the Horde fought on the same side. People tell it now as if it were a fable, and in a way it has become one.",
	},
	["faction.alliance.muse.w10.029"] = {
		"Nethergarde Keep stands in the Blasted Lands watching a Dark Portal that has been dead for years. The Alliance pays good mages to stare at a ruin, just in case. I find it oddly comforting.",
		"In the red waste a keep full of Alliance mages keeps an eye on a gate nobody uses anymore. That's how you can tell a people who've been surprised before.",
	},
	["faction.alliance.muse.w10.030"] = {
		"Somewhere in Stormwind a quartermaster is counting arrows for Ashenvale, boots for Arathi and bandages for the Plaguelands, and wondering who pays. The Alliance runs on that one tired clerk.",
		"Wars are won by heroes in the songs and by clerks in the ledgers. The Alliance has more songs than clerks, and it shows.",
	},
	["faction.alliance.muse.w10.031"] = {
		"Humans ask the Light, night elves ask Elune, dwarves dig after their makers and gnomes check the sums. At an Alliance burial we all bow our heads at the same moment.",
		"The Alliance has no single creed and needs none. A paladin, a priestess of the moon and a dwarf with a lantern can stand at one grave and mean the same thing.",
	},
	["faction.alliance.muse.w10.032"] = {
		"The Explorers' League digs up the world's oldest secrets and hands them to the Alliance like souvenirs. Some of the souvenirs bite.",
		"Dwarves with shovels have taught the Alliance more about the making of the world than any library. Mostly by opening things that were sealed for a reason.",
	},
	["faction.alliance.muse.w10.033"] = {
		"The Alliance posts its people far from where they were born: dwarves in elven forests, elves on human roads, gnomes anywhere with a workbench. Homesickness is the one thing all of us share.",
		"In every Alliance garrison someone misses home: a mountain, a forest, a city of gears, a field of wheat, an isle in the sky. Put them together and you have the whole Alliance, aching.",
	},
	["faction.alliance.muse.w10.034"] = {
		"An Alliance supper: human bread, dwarven cheese, elven fruit, and a gnomish gadget that heats it all slightly too much.",
		"Five peoples, one pot. Nobody likes the stew, everybody eats it, and that's the Alliance in a bowl.",
	},
	["faction.alliance.muse.w10.035"] = {
		"Stormwind lines its gate with stone heroes who went through the Dark Portal and stayed on the other side. The Alliance carves statues for the people it cannot fetch home.",
		"Walk under the statues at Stormwind's gate and you feel watched, kindly, by people who expected more of us. I try to walk with my head a little higher there.",
	},
	["faction.alliance.muse.w10.036"] = {
		"Alterac sold the first Alliance to the Horde, and now its ruins belong to the Syndicate. Treason never really ends; it just changes owners.",
		"Every ally has a name to spit. For the first Alliance it was Perenolde, the lord who opened the passes to the Horde. Alterac has never been forgiven, and its hills have stopped asking.",
	},
	["faction.alliance.muse.w10.037"] = {
		"Westfall burns because a city wouldn't pay; the north rots because a prince wouldn't stop. The Alliance's worst wounds were struck by its own hand.",
		"Look closely at the Alliance's enemies and you'll find familiar faces: unpaid masons, a lost prince, nobles who sold a pass. The Horde is the only foe we didn't raise at home.",
	},
	["faction.alliance.muse.w10.038"] = {
		"counts the capitals of the Alliance on {g:his|her} fingers, hesitates over Gnomeregan, and counts it anyway.",
		"ticks off Stormwind, Ironforge and Darnassus on three fingers, holds up a fourth for Gnomeregan, and leaves it there a moment longer than the others.",
	},
	["faction.alliance.muse.w10.039"] = {
		"mutters a thought in Common, frowns, and tries it again under {g:his|her} breath in another tongue, as if to see which one fits.",
		"practices a few courteous words in the language of some other Alliance people, mangles the last one, and decides it was close enough.",
	},
	["faction.alliance.muse.w10.040"] = {
		"Say what you like about the Alliance's councils. When the dead came south, most of our gates opened for the people running ahead of them.",
		"For all our quarrels, the Alliance took in the ones fleeing the Scourge. Remember that the next time the nobles bore you.",
	},
	["faction.alliance.muse.w10.041"] = {
		"In Booty Bay the goblins pour for the Alliance and the Horde from the same barrel and smile at both. There's a lesson in that; I'm just not sure I like it.",
		"Goblin towns sell rope to us and rope to them, and the noose doesn't care which side bought it. The Alliance needs the goblins and hates needing them.",
	},
	["faction.alliance.muse.w10.042"] = {
		"Plenty of soldiers in the Alliance were born after the Dark Portal was broken. To them the old Horde is a story, and the new one is simply the people on the other ridge.",
		"Veterans fight the Horde they remember. Recruits fight the Horde in front of them. They don't always agree on which one is worse.",
	},
	["faction.alliance.muse.w10.043"] = {
		"In Darnassus an elf child is learning Common from a human trader and getting the rude words first. The Alliance will be fine.",
		"A gnome apprentice is teaching a dwarf child to count gears, and being taught to swear in return. That's how alliances outlive treaties.",
	},
	["faction.alliance.muse.w10.044"] = {
		"Stormwind thinks it leads the Alliance. Ironforge thinks it pays for it. Darnassus thinks neither of them is paying attention.",
		"Every capital of the Alliance is quietly sure it's the one holding the rest up. They're all a little right, which is the problem.",
	},
	["faction.alliance.muse.w10.045"] = {
		"The Knights of the Silver Hand were the first Alliance's pride. Now the order is scattered: some to the Argent Dawn, some to the Scarlet madness, a few still kneeling in Stormwind's cathedral.",
		"Paladins of the Alliance still swear by the Light, but the order that trained them broke along with Lordaeron. Each of them carries a piece of it now, and none of them the whole.",
	},
	["faction.alliance.muse.w10.046"] = {
		"Different peoples, different gods, one line. Hold it.",
		"The Alliance was never one people. It's a promise to stand together, and I mean to keep my end of it.",
	},
	["faction.horde.muse.w10.001"] = {
		"Five peoples, five ways of praying, one tongue for giving orders. Orcish is the only thing the whole Horde shares, and even that each people pronounces its own way.",
		"Tauren rumble it, trolls drawl it, the Forsaken rasp it, orcs bark it. Somehow everyone in the Horde understands the orders.",
		"In the Horde, Orcish is the common tongue and nobody's mother tongue but the orcs'. The others learned it the way you learn a road: by walking it in company.",
	},
	["faction.horde.muse.w10.002"] = {
		"Thrall could have asked for greener land. He took Durotar: red dust, scorpions, and nobody else wanting it. A people that wants peace starts where no one will fight it for the ground.",
		"Durotar is hard ground, chosen on purpose. Land nobody envies is land nobody comes to take.",
		"Orgrimmar was raised where the earth is red and water is scarce. The Warchief understood that the safest home is the one nobody covets.",
	},
	["faction.horde.muse.w10.003"] = {
		"Cairne Bloodhoof speaks slowly, and the Horde has learned to wait for the end of his sentences. A people in a hurry needs someone who isn't.",
		"When the Warchief's council grows loud, Cairne lets it, the story goes, and then says three words. Usually they are the right three.",
	},
	["faction.horde.muse.w10.004"] = {
		"The Darkspear swore to the Horde when Thrall would not sail away and leave them to their enemies. Vol'jin has kept that oath through every hard season since. Debts like that hold a pact together better than any treaty.",
		"Sen'jin died so his tribe could follow the Warchief. Vol'jin never lets the Horde forget it, and never lets the Darkspear forget the promise either.",
	},
	["faction.horde.muse.w10.005"] = {
		"The Forsaken stand in the Horde the way a guest stands near the door: inside, welcome on paper, and watched. Cairne spoke for them. Not everyone listened.",
		"Some in the Horde still count their fingers after shaking a Forsaken hand. The Forsaken notice. They have long memories and very little left to lose.",
		"The Forsaken were let into the Horde with one hand and held off with the other. Trust is coming, slowly, the way feeling comes back to a numb limb.",
	},
	["faction.horde.muse.w10.006"] = {
		"Nobody outside Undercity knows quite what the Royal Apothecary Society brews in its vats. Sylvanas swears it is all meant for the Scourge. The Horde has chosen to believe her, for now.",
		"An ally who keeps her cellars locked. The Horde fights beside the Dark Lady and asks no questions about the green glass. Some day someone will have to.",
	},
	["faction.horde.muse.w10.007"] = {
		"The demon's blood was burned out of the orcs only when Grom Hellscream fell killing Mannoroth. Every people of the Horde walks on that price now, orc or not.",
		"Every free step the Horde takes was bought at Demon Fall Canyon, with the life of the one who had first drunk the demon's gift.",
	},
	["faction.horde.muse.w10.008"] = {
		"Half the Horde's unity hangs from goblin zeppelins that creak like old barrels. If the goblins ever raise their fares, the Warchief will have a war on his hands with no enemy in sight.",
		"Orgrimmar, Undercity, Grom'gol: the Horde is held together by gasbags and goblin rope. Best not think about it on the next crossing.",
		"A goblin pilot, a balloon patched in four colors, and the Horde's whole link between two continents. Admirable, in its way. Terrifying, in every other.",
	},
	["faction.horde.muse.w10.009"] = {
		"Orgrimmar needs timber and Durotar grows none. So the axes go to Ashenvale, and the Sentinels come out of the trees. Need on one side, grief on the other, and both of them right.",
		"Every beam in Orgrimmar carries a piece of Ashenvale, and the price of an arrow. I can't tell whether that makes the city less ours or the war more honest.",
		"The Warsong camps cut, the forest bleeds, the night elves answer. Nobody in that war is a villain in their own eyes.",
	},
	["faction.horde.muse.w10.010"] = {
		"Ashenvale's trees are too tall for their own good. The Sentinels disagree, at length, with arrows.",
		"The night elves call it a sacred forest. Splintertree Post calls it next month's firewood. Somebody will have to give.",
	},
	["faction.horde.muse.w10.011"] = {
		"Honor in the old Horde meant killing well. In this one it means knowing when not to. The second is harder to teach, and nobody is fully sure of it yet.",
		"The new Horde keeps the old word, honor, and tries to pour something better into it. Some days the word still tastes of what it held before.",
		"Honor, the Warchief's way, means a beaten foe can walk away. Some in the Horde call that weakness. They never saw what the other way cost.",
	},
	["faction.horde.muse.w10.012"] = {
		"The Horde remembers the internment camps, even the peoples who were never inside one. A pact is partly that: carrying an ally's scars as if they were your own.",
		"Some Forsaken, in life, may have stood guard at the internment camps. Now they march under one banner with the ones they guarded. The Horde doesn't talk about it much.",
	},
	["faction.horde.muse.w10.013"] = {
		"Lok'tar ogar. Victory or death, the orcs say, and the rest of the Horde has learned to say it with them.",
		"Victory or death. Every people of the Horde says it in Orcish now, and means it in its own tongue.",
	},
	["faction.horde.muse.w10.014"] = {
		"The Horde is a scatter of outposts held by stubbornness: Kargath, Stonard, Grom'gol, Hammerfall, Tarren Mill. On a map it looks thin. On the ground it looks like people refusing to leave.",
		"Mark the Horde's camps on a map of the Eastern Kingdoms and you get a handful of dots in hostile country. Each dot is somebody's watch fire, and none of them goes out.",
		"Every Horde outpost in the Eastern Kingdoms is a long way from Orgrimmar and behaves as if it weren't. That stubbornness is half of what holds it up.",
	},
	["faction.horde.muse.w10.015"] = {
		"Troll food burns, tauren food fills, orc food fights back, and Forsaken food is best left unasked about. A Horde feast is an act of diplomacy.",
		"Sharing a meal in the Horde takes courage. Somebody's dish is always going to set somebody else's tongue on fire.",
	},
	["faction.horde.muse.w10.016"] = {
		"The Scourge holds the north of Lordaeron, and the Lich King's will moves every corpse in it. The Horde has a hundred quarrels with the Alliance, and one with the dead that it cannot lose.",
		"When the Plaguelands come up at a Horde fire, the voices drop. Whatever people you were born to, nobody wants to end up in that army.",
		"The Alliance is a rival. The Scourge is an ending. The Horde knows the difference, even when its loudest voices forget it.",
	},
	["faction.horde.muse.w10.017"] = {
		"The Horde fights the walking dead with the help of the walking dead. Nobody planned it that way. War makes stranger allies than any council would dare.",
		"An army of the dead in the north, an ally of the dead in Undercity. The difference is a will of one's own, and the Horde has wagered a great deal on it.",
	},
	["faction.horde.muse.w10.018"] = {
		"In Warsong Gulch the Outriders fight so the axes can keep working in Ashenvale. A flag carried home there is a tree felled somewhere else. War is rarely as simple as a banner.",
		"The Warsong Outriders and the Silverwing Sentinels have turned a gulch into a quarrel with rules. Two flags, two bases, and a whole forest behind the score.",
	},
	["faction.horde.muse.w10.019"] = {
		"The Defilers fight over Arathi Basin's mine, mill and stables. Glory goes into the songs, ore and lumber go into the reports, and the Horde needs the reports more.",
		"In Arathi Basin the Defilers face the League of Arathor: the old kingdom's dead against its living, over fields some of them plowed in life.",
	},
	["faction.horde.muse.w10.020"] = {
		"The Frostwolf clan kept the old ways in Alterac's high valley while the rest of the orcs sat in camps. Now the Stormpike dig into that valley, and the whole Horde is invited to answer.",
		"Alterac Valley belongs to the Frostwolves by the oldest right there is: they survived there when nobody meant them to. The Stormpike dwarves claim the same hills for their mines.",
	},
	["faction.horde.muse.w10.021"] = {
		"In Theramore a human woman keeps a truce with the Warchief that half her own people would call treason. Jaina Proudmoore and Thrall have bet on the same thin rope.",
		"Peace with the Alliance has one door, and it opens from Theramore. Jaina Proudmoore stood against her own father to keep it ajar. The Horde remembers that, grudgingly.",
		"Thrall and Jaina Proudmoore write to each other, it's said, and both keep the letters away from their councils. It's the quietest front of the war, and maybe the one that matters most.",
	},
	["faction.horde.muse.w10.022"] = {
		"The Alliance tells its children the Horde eats them. The Horde tells its young the Alliance bathes too often. Only one of those is slander.",
		"In Alliance stories we are monsters at the edge of the map. In ours they are the ones who build walls and call it civilization. Both stories could use an editor.",
		"The Alliance has kings, councils and great halls of stone. The Horde has a Warchief, a few chieftains and a great deal of shouting. Both get things done; ours is louder about it.",
	},
	["faction.horde.muse.w10.023"] = {
		"There are young warriors in the Horde now who never saw a camp, a chain or a demon. They fight for something they were simply born into. That's what the old ones bled for.",
		"A whole generation is growing up thinking the Horde was always like this: drums, councils, allies. Let them think it. It's the best thing anyone could leave them.",
	},
	["faction.horde.muse.w10.024"] = {
		"The Horde has no single faith. Spirits for the orcs, the Earth Mother for the tauren, the loa for the trolls, and for the Forsaken mostly questions. It marches anyway. Maybe that is a kind of faith too.",
		"Ask four Horde soldiers what watches over them and you get four answers and one shrug. Nobody tries to win anybody over. It may be the Horde's best rule.",
	},
	["faction.horde.muse.w10.025"] = {
		"The Horde fights over water, wood and ore more than over glory. Kalimdor's good land was taken long before the orcs arrived, and need makes a poor diplomat.",
		"Hunger has started more of the Horde's fights than pride ever did. Pride just takes the credit afterward.",
	},
	["faction.horde.muse.w10.026"] = {
		"adjusts the fit of {g:his|her} gear with the brisk care of a soldier whose kit has worn down many Horde roads.",
		"squares {g:his|her} shoulders as if a Horde officer had just walked past, though no one has.",
	},
	["faction.horde.muse.w10.027"] = {
		"mutters a few words of Orcish under {g:his|her} breath, the way travelers keep a shared tongue from going rusty.",
		"hums a few bars of a marching tune from some Horde camp, then stops short, as if caught at it.",
	},
	["faction.horde.muse.w10.028"] = {
		"Orc, troll, tauren, Forsaken, and now a Skyborne. Sounds like the start of a joke. It's the start of an army.",
		"Five peoples who'd never have shared a road, and now they argue over whose turn it is to cook. That's the Horde.",
		"One banner, five peoples, and no two of them agree on the right marching pace. Somehow the army still arrives.",
	},
	["faction.horde.muse.w10.029"] = {
		"The Horde asks a lot. Then again, it gave a lot first: a home, a name, a place in the line.",
		"Strength is easy to find. Strength that keeps its word is what the Horde is short of. I mean to be some of it.",
	},
	["faction.horde.muse.w10.030"] = {
		"Thrall is young, as Warchiefs go. Still, I sometimes wonder who would hold all these peoples together without him. Then I stop wondering; there is no good answer.",
		"The Horde rests on a few pairs of shoulders: Thrall's, Cairne's, Vol'jin's, the Dark Lady's. Strong shoulders. Still only a few.",
	},
	["faction.horde.muse.w10.031"] = {
		"Rend Blackhand's Dark Horde still flies the old colors in Blackrock Spire. The Horde doesn't call them enemies, exactly. More a bad memory with axes.",
		"The Burning Blade still whispers to orcs in caves that the demons' gifts were real. Every Horde camp keeps one ear turned toward that whisper.",
	},
	["faction.horde.muse.w10.032"] = {
		"Wind riders in Kalimdor, bats in Lordaeron. The Horde travels on whatever beasts its peoples have tamed, and nobody asks the beasts for their opinion.",
		"The first peoples of the pact each brought something of their own. The orcs brought wolves, the trolls raptors, the tauren kodo, the Forsaken bony horses and a long patience.",
	},
	["faction.horde.muse.w10.033"] = {
		"Every people in the Horde was hunted, enslaved or cursed by somebody. Maybe that's what binds it: everyone here knows what it is to be cornered.",
		"Orcs out of the camps, tauren hounded by the centaur, Darkspear chased off their islands, the Forsaken torn out of the Lich King's grip. The Horde is a gathering of escapes.",
		"Nobody joined the Horde from a position of comfort. Every people in it came in out of some disaster of its own.",
	},
	["faction.horde.muse.w10.034"] = {
		"Grunts in Orgrimmar, watchers on the bluffs, deathguards in Undercity, spears at Sen'jin. Different names for the same job: standing where trouble arrives first.",
		"Every capital of the Horde dresses its guards its own way and drills them the same: watch, hold, call for help early. The old Horde never learned the last part.",
	},
	["faction.horde.muse.w10.035"] = {
		"At the bank in Orgrimmar a tauren waits behind a troll, who waits behind a Forsaken, who waits behind an orc. Nobody pushes. It's a small miracle, and nobody notices it.",
		"Undercity's bats carry tauren riders; Thunder Bluff's lifts creak under Forsaken passengers. The pact shows best in the dull places.",
	},
	["faction.horde.muse.w10.036"] = {
		"When the Horde loses someone, each people mourns its own way: orc pyres, tauren earth, troll chants, Forsaken silence. One war, and four kinds of farewell.",
		"Horde funerals are crowded affairs. Everyone brings a custom of their own and stands politely through everyone else's.",
	},
	["faction.horde.muse.w10.037"] = {
		"The goblins sell to the Horde and the Alliance from the same crate, with the same smile. Neutral, they call it. I call it the only side that never loses.",
		"Booty Bay, Gadgetzan, Ratchet: goblin towns where a Horde blade and an Alliance blade drink at the same counter. The bruisers see to it that both stay sheathed.",
		"Goblin neutrality is the one treaty the Horde and the Alliance both respect. It's written in coin and enforced by bruisers.",
	},
	["faction.horde.muse.w10.038"] = {
		"Tarren Mill and Southshore sit a short walk apart and hate each other across every step of it. The Forsaken remember those hills from when they still breathed. The Alliance remembers them as its own.",
		"Hillsbrad is where the Horde and the Alliance stopped pretending. The road between Tarren Mill and Southshore is short, and nobody walks it unarmed.",
	},
	["faction.horde.muse.w10.039"] = {
		"No song will name the errands I run for some outpost quartermaster. The Horde is made of those errands far more than of songs.",
		"Wars are remembered for their battles. The Horde survives on its supply lines, its water carriers, and whoever answers the notice on the post.",
	},
	["mood.city.muse.w10.001"] = {
		"Every city has the same three people: one selling, one watching the seller, and a guard pretending not to watch either.",
		"In a city everybody has an opinion about the war and nobody has been near it. I listen and nod; it's cheaper than arguing.",
		"In one of these streets a merchant is getting rich off things I bled to find. Good for him, I suppose.",
	},
	["mood.city.muse.w10.002"] = {
		"All these doorways, and behind each one a life that has nothing to do with mine. I find that oddly comforting.",
		"Thousands of people live within a short walk of here. Not one of them knows my name, and not one of them needs to.",
		"A crowd is the best place to be alone. Nobody asks where you've been when everyone is busy getting somewhere.",
	},
	["mood.city.muse.w10.003"] = {
		"stops to watch a haggle over a single coin that goes on far longer than the coin deserves.",
		"steps around a knot of apprentices sprawled in the way, arguing about whose master is the harshest.",
		"lingers by a stall just long enough to have a price shouted at {g:him|her}, and moves on before a second one follows.",
	},
	["mood.city.muse.w10.004"] = {
		"Too many people, too little room, and every single one of them walks slower than me.",
		"Out there I can take on a pack of anything. In here I can't cross one street without apologizing four times.",
		"Guards everywhere, rules everywhere. I liked it better when the only rule was don't get eaten.",
	},
	["mood.city.muse.w10.005"] = {
		"Out in the wild I forget what the guards on these streets are for. Then I watch a stallkeeper count the takings without once looking over a shoulder, and I remember.",
		"Here nobody has to rest with a hand on a weapon. Somebody out there paid for that, and keeps paying.",
	},
	["mood.city.muse.w10.006"] = {
		"After the wild, a city is too much all at once: a hundred sounds, and my ears want to check every one of them for danger.",
		"Every shout and my hand drifts toward my weapon. In a city that's a bad habit; out there it kept me alive.",
		"I come to cities to make peace with tables and beds again. The truce never lasts more than a few days.",
	},
	["mood.city.muse.w10.007"] = {
		"Look at them all. Every one of them with somewhere to be and somebody waiting. Must be nice.",
		"Listen to it: forges, hawkers, gossip, footsteps. A city sounds like a lot of people deciding to keep going.",
	},
	["mood.city.subzone_enter.w10.001"] = {
		"turns into {subzone} and matches {g:his|her} pace to the crowd, neither the fastest in it nor the slowest.",
		"comes into {subzone} and steps neatly around a porter bent double under a crate.",
		"walks into {subzone} with one hand near {g:his|her} purse, out of an old habit.",
	},
	["mood.city.subzone_enter.w10.002"] = {
		"{subzone}. Different stalls, same prices: too high.",
		"{subzone}. If I stand still for one moment, someone will try to sell me something. I keep walking.",
		"{subzone}. A city is just a lot of little towns sharing one captain of the guard.",
	},
	["mood.city.subzone_enter.w10.003"] = {
		"{subzone}. Right, and where's the smith from here?",
		"{subzone}. Left or right? Every corner in this place looks like the one before it.",
		"{subzone}. I know where I am. Roughly. Mostly.",
	},
	["mood.city.subzone_enter.w10.004"] = {
		"{subzone}. Strangers' faces, strangers' business. In a city you can walk a long way without being anyone at all.",
		"{subzone}. The folk who live here pass me without a glance. To them this corner is home; to me it's a name on a sign.",
		"{subzone}. Somebody is laughing in a doorway. I don't know the joke, but I'm glad somebody is telling it.",
	},
	["mood.city.subzone_enter.w10.005"] = {
		"passes into {subzone} and reads it the way a scout reads a valley: the exits, the crowd, the guards and where they stand.",
		"enters {subzone} and notes, without meaning to, every guard and every way out.",
		"drifts into {subzone} and lets the bustle carry {g:him|her} along for a while, eyes moving from face to face.",
	},
	["mood.dark.landmark.w10.001"] = {
		"reaches {landmark}, and the gloom seems to lift by a hand's breadth, no more.",
		"stops at {landmark} and studies it a long while, as one studies a stranger met on a lonely road.",
	},
	["mood.dark.muse.w10.001"] = {
		"Light comes in here thin and tired, as if it had walked a long way and lost its nerve at the border.",
		"Even my own outline seems reluctant to follow me through this place.",
		"Something here makes every sound too loud: a footstep, a cough, my own breathing.",
	},
	["mood.dark.muse.w10.002"] = {
		"Whatever's watching, it can keep watching. I'm not stopping to introduce myself.",
		"Eyes front, feet moving. This is no place to linger, and I've no intention of becoming part of it.",
	},
	["mood.dark.subzone_enter.w10.001"] = {
		"slows at the edge of {subzone}, letting {g:his|her} eyes get used to the gloom before going on.",
		"enters {subzone} and finds {g:himself|herself} walking more quietly without having decided to.",
	},
	["mood.dark.subzone_enter.w10.002"] = {
		"{subzone}. The gloom here has a smell: damp, old and patient.",
		"{subzone}. I note the name and the nearest way out, in that order. Here, perhaps the other order.",
	},
	["mood.deep.muse.w10.001"] = {
		"Down here my ears do the work my eyes can't. Every drip, every scrape gets weighed and put away.",
		"I keep one hand on the rock wall, the way a child keeps hold of a sleeve. Nobody has to know.",
	},
	["mood.deep.subzone_enter.w10.001"] = {
		"{subzone}. Deeper in, and the way back grows longer with every name.",
		"{subzone}. The air is close and stale; every sound comes back off the rock a heartbeat late.",
	},
	["mood.desert.landmark.w10.001"] = {
		"{landmark}. A name on dry ground. When people name a place out here, they've usually found water or lost someone looking for it.",
		"{landmark}. Even the stones here look thirsty, and I know exactly how they feel.",
	},
	["mood.desert.muse.w10.001"] = {
		"Dry country has a voice of its own: grit hissing over stone, and under it a silence so wide it rings.",
		"The land here has been worn down to its bones. Every ridge looks like something that used to stand taller.",
		"Dry places keep things. Bones, coins, old walls: the sand hides them for an age and hands them back on a whim.",
	},
	["mood.desert.muse.w10.002"] = {
		"Every boot, every seam, every fold of the pack: the grit has moved in and means to stay.",
		"If anybody finds a scrap of shade, call me over. I'll pay.",
	},
	["mood.desert.muse.w10.003"] = {
		"runs a tongue over cracked lips and decides, for the moment, not to drink.",
		"tips a little water onto a cloth and presses it to the back of {g:his|her} neck, as if handling something precious.",
	},
	["mood.desert.subzone_enter.w10.001"] = {
		"enters {subzone} picking a line from one patch of shade to the next, wherever there is any.",
		"crunches into {subzone} over ground baked as hard as pottery.",
		"reaches {subzone} and weighs the waterskin in one hand before going any farther.",
	},
	["mood.fire.landmark.w10.001"] = {
		"{landmark}. People holding ground in all this heat: either very brave or out of other choices. Usually both.",
		"{landmark}. Whoever keeps a place going in this furnace has a hide like boot leather, and probably a temper to match.",
	},
	["mood.fire.muse.w10.001"] = {
		"There's no soil here, only cinders that remember being soil. Nothing will put down roots in it for a long age.",
		"I keep looking for something green out of habit. This ground was cooked hard long ago and has nothing left to give.",
		"The rock is still warm under my palm, like the flank of something asleep. I take my hand back quickly.",
	},
	["mood.fire.muse.w10.002"] = {
		"My waterskin's warm enough to brew tea in. That isn't a compliment.",
		"Anyone who settles in this heat on purpose has a grudge against comfort.",
		"Sweat in my eyes, soot in my teeth. Remind me what's in this place worth the trouble.",
	},
	["mood.fire.muse.w10.003"] = {
		"draws a sleeve across {g:his|her} brow and finds it gritty with soot.",
		"breathes shallowly through the nose, as if the hot air were being rationed.",
		"stamps once on a dark slab to hear whether it rings hollow, and only then shifts {g:his|her} weight onto it.",
	},
	["mood.fire.muse.w10.004"] = {
		"Fire here isn't something you light. It's the ground's own temper, and it has never fully cooled.",
		"Whatever burned this land isn't finished with it. The heat comes up through my boots like a grudge kept warm.",
		"Ash on everything: in my food, in the creases of my hands. This land is a hearth nobody ever swept.",
	},
	["mood.fire.muse.w10.005"] = {
		"Buckles, rings, anything metal I carry has turned hot to the touch. I've learned which ones to stop fiddling with.",
		"After a while I stop noticing the burnt smell in the air, which worries me more than the smell ever did.",
	},
	["mood.fire.subzone_enter.w10.001"] = {
		"{subzone}. Nobody told the heat that I'd moved on.",
		"{subzone}. New name, same oven.",
		"{subzone}. Somebody bothered to name a patch of scorched rock. I admire the optimism.",
	},
	["mood.fire.subzone_enter.w10.002"] = {
		"enters {subzone} through a drift of warm cinders that stirs at every step.",
		"wipes the soot from {g:his|her} lips on reaching {subzone}, the taste of smoke heavy in {g:his|her} mouth.",
		"steps into {subzone} and takes a long look at the cracked ground before choosing where to set {g:his|her} feet.",
	},
	["mood.fire.subzone_enter.w10.003"] = {
		"{subzone}. Watch where you step. Some of this rock is still deciding whether to be solid.",
		"{subzone}. Keep moving. The ground here is hot enough to punish anyone who stands still.",
	},
	["mood.forest.landmark.w10.001"] = {
		"{landmark}. Someone's cleared a little room among the trees. Polite of the trees to allow it.",
		"{landmark}. A place with a name, and the forest pressing close on every side, as if curious.",
	},
	["mood.forest.muse.w10.001"] = {
		"Something always moves among the branches: a bird, a squirrel, a bough settling. The forest is never still, only quiet.",
		"Trees make slow neighbors. They'll outlive every quarrel held beneath them, and they never take sides.",
	},
	["mood.forest.muse.w10.002"] = {
		"picks a burr out of {g:his|her} sleeve, then another, then gives up on the rest.",
		"stops to let a beetle cross the path, which takes rather longer than expected.",
	},
	["mood.forest.subzone_enter.w10.001"] = {
		"{subzone}. Ferns to the knee and a smell of moss and old leaves. Good walking, as long as nothing in the ferns objects.",
		"{subzone}. Deeper among the trunks, where the path thins to a suggestion. I could get lost here happily, which is the dangerous kind of lost.",
	},
	["mood.jungle.muse.w10.001"] = {
		"Nothing in the jungle stays dead for long. A fallen tree is a feast by the next rain, and a garden by the one after.",
		"My clothes haven't been dry since I got here. I've given up hoping; now I wring them out and listen for teeth.",
	},
	["mood.jungle.subzone_enter.w10.001"] = {
		"ducks beneath a hanging tangle into {subzone}, clothes clinging, every leaf around {g:him|her} dripping.",
		"pushes into {subzone} through a wall of steam and greenery, and something unseen goes crashing away ahead.",
		"freezes on entering {subzone} as a long shape slides off a nearby branch and is gone into the green.",
	},
	["mood.plague.landmark.w10.001"] = {
		"{landmark}. I mark it on my map with a careful hand. In a land this sick, knowing exactly where you are is a kind of protection.",
		"{landmark}. A name to steer by. Out here I'd rather count names than graves.",
	},
	["mood.plague.muse.w10.001"] = {
		"The sickness didn't stop at the people. It went into the soil, the water, the very wood. Nothing here was spared, not even the ground.",
		"Everything here smells faintly sweet and wrong, like fruit left far too long in a shut room.",
	},
	["mood.plague.muse.w10.002"] = {
		"If it moves and it shouldn't, hit it. If it doesn't move and it should, walk faster.",
		"Wash your hands after this. Wash them twice. Then burn the gloves.",
	},
	["mood.plague.subzone_enter.w10.001"] = {
		"enters {subzone} with a cloth pressed over nose and mouth, eyes moving over every heap and hollow.",
		"slows on reaching {subzone}, where the air hangs heavy and sour, and turns to make sure nothing has started following.",
	},
	["mood.plains.subzone_enter.w10.001"] = {
		"{subzone}. Wind in my face and a road in no hurry. Suits me.",
		"{subzone}. Long grass, long views, long walk. I'll take all three.",
	},
	["mood.ruin.landmark.w10.001"] = {
		"{landmark}. A name stuck to old stone. Whoever first called it that probably didn't build it.",
		"{landmark}. Someone made a place here out of whatever was left. Ruins are good at being somebody's second chance.",
	},
	["mood.ruin.muse.w10.001"] = {
		"Whoever lived here thought in bigger numbers than I do: wider halls, taller stairs, longer ages. And still it all came down.",
		"Ruins are honest in a way cities never are. Nothing here pretends it will last.",
		"I keep finding carvings worn smooth. Someone wanted to be remembered, and time kept only the outline.",
	},
	["mood.ruin.muse.w10.002"] = {
		"That's a lot of broken stone for one place. Somebody had a very bad century.",
		"Mind the masonry. It's been waiting a long while to fall on someone.",
	},
	["mood.ruin.subzone_enter.w10.001"] = {
		"enters {subzone} by way of a toppled archway, ducking beneath a stone that has been about to fall for centuries.",
		"picks a path into {subzone} across broken paving, testing each slab before trusting it.",
		"comes into {subzone} and rests a hand on a cracked pillar, as though checking that it still stands.",
	},
	["mood.snow.landmark.w10.001"] = {
		"{landmark}. Tell me there's a fire somewhere inside. Lie if you have to.",
		"{landmark}. A chimney with smoke coming out of it would be the finest sight in the world right now.",
	},
	["mood.snow.muse.w10.001"] = {
		"The cold makes everything simple. Keep moving, keep fed, keep your hands out of the wind. Little else matters.",
		"Snow swallows sound. Between steps I can hear my own heart, and I'd rather not.",
		"Snow keeps every track: mine, a wolf's, something bigger. Out here you always know who has passed, and never quite when.",
	},
	["mood.snow.subzone_enter.w10.001"] = {
		"plows into {subzone} through snow that squeaks underfoot, shoulders hunched against the cold.",
		"reaches {subzone} and knocks the packed snow from {g:his|her} boots against a rock.",
	},
	["mood.swamp.landmark.w10.001"] = {
		"reaches {landmark} and stamps gratefully onto ground that doesn't give way underfoot.",
		"comes squelching into {landmark}, a muddy trail stretching out behind {g:him|her}.",
	},
	["mood.swamp.muse.w10.001"] = {
		"In a marsh you learn to read the color of the water. Brown is mud, green is rot, black is deep, and clear is a lie.",
		"Every log might be a log. I treat each one as if it isn't, and so far I've kept all my toes.",
	},
	["mood.swamp.subzone_enter.w10.001"] = {
		"{subzone}. If I sink, at least I'll know where the deep part is.",
		"{subzone}. Wet, wetter, and whatever this is.",
	},
	["time.dawn.muse.w10.001"] = {
		"Dawn. The dark gives up the ground a little at a time, like an army that knows it has lost.",
		"First light, gray and thin, and already it's winning. Every day starts with a small victory nobody cheers.",
		"The edges of things come back first at dawn: a roofline, a tree, a hand held up in front of me.",
	},
	["time.dawn.muse.w10.002"] = {
		"Up with the light, which is too early for anyone who isn't a rooster or a soldier.",
		"Dawn. My body has opinions about it, and none of them are polite.",
		"The early hour has a cold all of its own. It gets into the joints and sits there, smug.",
	},
	["time.dawn.muse.w10.003"] = {
		"watches the first light creep over the land, breathing slowly, as if not to disturb it.",
		"stands quite still as the dawn comes up, letting the gray turn to color all around.",
		"stretches in the early light, one joint at a time, and squints at the day that is beginning.",
	},
	["time.dawn.muse.w10.004"] = {
		"Light's coming. Time to be gone before the day gets ideas.",
		"Early start. The road's never emptier than this.",
		"Dawn. Good. Everything's possible for about an hour.",
	},
	["time.dawn.subzone_enter.w10.001"] = {
		"{subzone}, just waking. The first light finds it before anyone else is about.",
		"{subzone} at dawn. Whatever the day holds for this place, it hasn't started yet.",
		"{subzone}. Gray light, cold air, everything still deciding what to be today.",
	},
	["time.dawn.subzone_enter.w10.002"] = {
		"enters {subzone} with the first light, footsteps loud in the early quiet.",
		"reaches {subzone} as the dawn comes up, and pauses to let the place wake around {g:him|her}.",
	},
	["time.day.landmark.w10.001"] = {
		"{landmark}, plainly seen in the light of day. A place looks most like itself at this hour.",
		"{landmark}. Daylight lets me judge it on its merits, without the dark adding anything.",
	},
	["time.day.landmark.w10.002"] = {
		"stops before {landmark} and looks it over in the daylight, unhurried, the way one checks a horse before buying.",
		"takes in {landmark} by the plain light of day, noting what has been mended and what has not.",
	},
	["time.day.muse.w10.001"] = {
		"In daylight a road is only a road: so many steps, so many hills, no tricks. I'll take it at its word.",
		"Distances are honest by day. The ridge over there is exactly as far as it looks, which is too far, but at least it isn't lying.",
		"The hours of light are for covering ground. Thinking can wait for the dark; it usually insists on it anyway.",
	},
	["time.day.muse.w10.002"] = {
		"Middle of the working day. A baker, wherever there's a town, is done already and feeling smug about it.",
		"Half the day gone and nothing a bard would sing about. Good. Bards make everything sound tiring.",
		"Plenty of light left. That's what people say right before they get lost.",
	},
	["time.day.muse.w10.003"] = {
		"Daytime belongs to everyone else: their errands, their trades, their arguments over the price of rope. I just pass through the middle of it.",
		"By day the world is too busy to notice one more traveler. There's a kind of rest in that.",
		"The hours of light ask nothing personal of me. It's the dark that wants to talk.",
	},
	["time.day.muse.w10.004"] = {
		"Long day, and it isn't done with me. The light will last longer than my patience, as usual.",
		"There's a stretch in the middle of every day when the work stops feeling like a choice and starts feeling like weather. You just get through it.",
		"Half the day behind me. My hands know it before the rest of me admits it.",
	},
	["time.day.muse.w10.005"] = {
		"In this light I can see every fold of the land: where the path dips, where a stream must run, where something might be lying in wait.",
		"Good visibility. I take the time to read the ground properly, the way trackers do, while the light's still willing.",
		"Everything out here has edges by day. Even the far trees look like I could count them.",
	},
	["time.day.muse.w10.006"] = {
		"stops to scan the land ahead while the light is good, marking the paths worth taking.",
		"makes use of the daylight to check every strap and buckle, one by one, without hurry.",
		"pauses in the open, turning slowly, as though fixing the lay of the land in memory before the light changes.",
	},
	["time.day.muse.w10.007"] = {
		"Daylight shows everything, including how much mud I've collected since breakfast. Some things are better in the dark.",
		"In good light every bit of travel wear shows. No hiding it until the lamps come on.",
		"By daylight a traveler's every stain and patch is on display. The dark is kinder to the wardrobe.",
	},
	["time.day.muse.w10.008"] = {
		"Whatever watches over the world, the Light or the spirits or something with no name, it seems more patient by day.",
		"I've heard a dozen peoples give thanks for the day in a dozen tongues. Not one of them thanks the dark the same way.",
		"The day doesn't promise anything. It just keeps turning up, which is better than most promises I've heard.",
	},
	["time.day.muse.w10.009"] = {
		"Light's good. No reason to sit about. Let's get on.",
		"Plenty of day left, and plenty to do with it. Move.",
		"Daylight's for work. Complaining can wait for the fire.",
	},
	["time.day.muse.w10.010"] = {
		"People treat the day as safe. It isn't. It's just that by day you see the danger coming, and the danger sees you.",
		"Daylight doesn't make the wilds any kinder. It only takes away the excuse of not having seen.",
		"Nothing hides better than something that doesn't need to. Plenty of hunters work by day.",
	},
	["time.day.muse.w10.011"] = {
		"Somewhere around now a sensible person would stop and eat. I'll find out whether I'm one.",
		"My stomach keeps the hours of the day better than any bell tower, and it says it's time.",
		"The day's at its busiest and so is my stomach. One of us will have to give in first.",
	},
	["time.day.muse.w10.012"] = {
		"glances around at the plain light of day, as if checking that the world is still where it was left.",
		"squints into the daylight and rolls {g:his|her} shoulders, ready for whatever the hours bring.",
	},
	["time.day.muse.w10.013"] = {
		"The days run together on the road. I only notice one has gone when the light starts to go with it.",
		"Every day of light is one more than the dead get. I try to spend it as if that mattered.",
		"How many days like this one are left to anyone? Nobody counts until the count is short.",
	},
	["time.day.muse.w10.014"] = {
		"Fine hour for travel. Not that I'd know a bad one; I travel through those too.",
		"Daytime, wide awake, nowhere urgent to be. Something must be wrong.",
	},
	["time.day.muse.w10.015"] = {
		"In daylight the old walls and roadside stones look merely old. It takes the dark to make them look like they remember.",
		"By day the ruins along the road are just stones in the grass. Their stories keep different hours.",
	},
	["time.day.subzone_enter.w10.001"] = {
		"{subzone}. I get a proper look at it in the light: who lives here, what they keep, where the paths go.",
		"{subzone}, plain as a map by day. Good. I like a place that shows its hand.",
		"{subzone}. Daylight, and every corner of it on display. I'll remember the corners.",
	},
	["time.day.subzone_enter.w10.002"] = {
		"enters {subzone} in the full light of day, eyes moving over it from one end to the other.",
		"walks into {subzone} without hurry, letting the daylight show {g:him|her} the lay of the place.",
		"comes into {subzone} with the day still high, and takes in the place at a glance.",
	},
	["time.day.subzone_enter.w10.003"] = {
		"{subzone}, by daylight. Let's see what it looks like before anyone tells me what it's like.",
		"{subzone}. Good hour to arrive anywhere: shops open, people awake, everyone a bit less suspicious.",
		"Ah, {subzone}. In good light, too. Small mercies.",
	},
	["time.day.subzone_enter.w10.004"] = {
		"{subzone}. Daylight is generous to places. It shows the work people put into them, and hides what they lost.",
		"{subzone} in the light of day. Whatever happened here, the day has decided not to mention it.",
	},
	["time.day.subzone_enter.w10.005"] = {
		"{subzone}. Still light enough to get through and beyond before I need a roof. Let's not dawdle.",
		"{subzone}. Plenty of day left; I can look around properly and still be on my way in good time.",
	},
	["time.dusk.muse.w10.001"] = {
		"Dusk. The light doesn't fall so much as thin out, until I notice I've been squinting for a while.",
		"The day is going, and taking its time, like a guest who isn't sure anyone wants them to stay.",
		"The hour between: too dark to read, too light for lamps. I always feel I should be somewhere else by now.",
	},
	["time.dusk.muse.w10.002"] = {
		"Light's going. Time to think about where I'll be when it's gone.",
		"Dusk is a question: how far to the next roof? I'd like an answer before the dark gives me one.",
		"The day's spent. Whatever I didn't do, I can do tomorrow, if the night allows.",
	},
	["time.dusk.muse.w10.003"] = {
		"pauses as the light drains out of the land, and watches the far places go dim first.",
		"stands a while in the failing light, until the edges of the world begin to blur.",
		"glances back the way {g:he|she} came, where the dusk has already swallowed the road.",
	},
	["time.dusk.muse.w10.004"] = {
		"That's the day done. Someone, somewhere, is lighting a fire, and I'd like to be near it.",
		"Getting dark. The hour when sensible folk go in and the rest of us keep walking.",
		"Evening coming on. Good hour for a hot meal and a bad story.",
	},
	["time.dusk.subzone_enter.w10.001"] = {
		"{subzone}, in the last of the light. I'll get a good look now; soon there'll be nothing to look at.",
		"{subzone} at dusk. The place is folding up its day, and here I am arriving late.",
		"{subzone}. Lamps or no lamps, I'll be here when the dark comes.",
	},
	["time.dusk.subzone_enter.w10.002"] = {
		"enters {subzone} as the dusk thickens, eyes already searching for a light.",
		"reaches {subzone} with the day nearly gone, the shapes around {g:him|her} going soft and gray.",
	},
	["time.night.landmark.w10.001"] = {
		"{landmark}, or the dark shape of it. Tomorrow it will be a place again; for now it's an outline with opinions.",
		"{landmark}. At night even a known place feels borrowed, as if its owners might come back at any moment.",
		"{landmark} at this hour. If there's a light anywhere about it, that's where I'm going.",
	},
	["time.night.muse.w10.001"] = {
		"At night I trust my ears over my eyes. They've earned it; my eyes keep inventing things.",
		"The dark doesn't hide much, really. It just makes me do the work of guessing.",
		"Night, and every sound arrives without a face. I fill them in, mostly wrong.",
	},
	["time.night.muse.w10.002"] = {
		"Sleep keeps asking, and I keep telling it later. One of these nights it will stop asking.",
		"Any sensible creature is asleep by now. I've never claimed to be sensible.",
		"My body voted for bed hours ago. The rest of me is still counting the ballots.",
	},
	["time.night.muse.w10.003"] = {
		"In every town a few windows stay lit all night. Behind each one, someone is waiting, or can't stop thinking.",
		"The night is long for anyone with someone missing. I've heard that said at every hearth from the mountains to the coast.",
		"Night is when the absent come and sit beside you. They never say much. They don't have to.",
	},
	["time.night.muse.w10.004"] = {
		"Dark as the inside of a boot. Mind your step, and mine.",
		"Can't see a thing. Excellent. Neither can anything else, I hope.",
		"Quiet out here. Too quiet, as the bad storytellers say. They're usually right, the bad ones.",
	},
	["time.night.muse.w10.005"] = {
		"stands still in the dark for a while, letting {g:his|her} eyes find what little the night will give them.",
		"slows {g:his|her} pace in the dark, placing each foot with care, as if the ground itself were asleep.",
		"turns {g:his|her} collar up against the night chill and goes on without a sound, quiet as the hour.",
	},
	["time.night.muse.w10.006"] = {
		"Someone is always keeping watch at this hour: on a wall, at a gate, beside a fire. I think of them, and the dark feels less empty.",
		"The night watch is the loneliest work there is. Every guard I've met says the same, and none of them would trade it.",
		"At night, whoever stays awake is answerable for everyone else. That's a heavy thing to carry quietly.",
	},
	["time.night.muse.w10.007"] = {
		"The cold comes up out of the ground at this hour. It finds the knees first, then the patience.",
		"Night air, sharp enough to wake me better than any brew. I may be grateful for it later.",
		"At night the warmth goes out of things: stones, water, the iron of a buckle. Only the living hold on to theirs.",
	},
	["time.night.muse.w10.008"] = {
		"The night is older than any kingdom. Every people that ever lived had to make its peace with it, one way or another.",
		"Everything the world forgot during the day comes back at night to see if anyone is still listening.",
		"Night belongs to things that were here before us. We only borrow it, and badly.",
	},
	["time.night.muse.w10.009"] = {
		"Easy now. Nothing out there but the dark, and the dark never hurt anyone. It's what's in it.",
		"Quiet hours. Best kind for thinking, worst kind for walking.",
		"Not much to see. Plenty to hear. I'll make do.",
	},
	["time.night.muse.w10.010"] = {
		"A clear sky and more stars than anyone could count. I try anyway, lose my place, and start again.",
		"The stars are all out tonight. Whatever else goes wrong, they keep their appointments.",
		"Under this many stars my worries look like what they are: small, and mostly mine.",
	},
	["time.night.subzone_enter.w10.001"] = {
		"{subzone}, at the hour when every shape could be something. I take it slowly.",
		"{subzone} in the dark. I'll learn what it looks like tomorrow; tonight I'll learn what it sounds like.",
		"{subzone}. At night I meet a place through my feet and ears first, and trust neither.",
	},
	["time.night.subzone_enter.w10.002"] = {
		"enters {subzone} quietly, a figure the night barely acknowledges.",
		"slips into {subzone} under cover of the dark, each step placed with care.",
		"comes into {subzone} at the dead of night, and lets the stillness close behind {g:him|her}.",
	},
	["time.night.subzone_enter.w10.003"] = {
		"{subzone}. Lovely, I assume. I'll know when it's light.",
		"{subzone}, at this hour. Whoever lives here is asleep, and wisely so.",
	},
	["time.night.subzone_enter.w10.004"] = {
		"{subzone} at night. Places are more honest in the dark; they stop pretending to be busy.",
		"{subzone}. Without daylight to dress it up, a place shows its bones. This one has interesting bones.",
	},
	["weather.clear.landmark.w10.001"] = {
		"{landmark}, standing plain under an open sky. Nothing about it is hidden; I can read it like a notice nailed to a door.",
		"{landmark}. In air this clear I can make out every detail from the path.",
	},
	["weather.clear.landmark.w10.002"] = {
		"stops to take in {landmark}, every edge of it sharp in the clean air.",
		"looks {landmark} over with nothing in the air to soften it, and nods as if it had passed some private inspection.",
	},
	["weather.clear.muse.w10.001"] = {
		"Air this clean carries sound a long way. A hammer on an anvil, a dog, two people haggling over a price: I can hear half the countryside's business.",
		"With nothing in the sky, sounds travel. Somebody far off is splitting wood, and I could count the strokes.",
		"Clear air brings distance closer to the ear. A shout, a bell, a cartwheel squealing: none of it near, all of it plain.",
	},
	["weather.clear.muse.w10.002"] = {
		"Not a cloud anywhere. If I get lost now, I've only my own feet to blame.",
		"Dry boots, dry pack, dry everything. I hardly know what to complain about.",
		"Fine weather. Which means every bandit on the roads is out enjoying it too.",
	},
	["weather.clear.muse.w10.003"] = {
		"takes advantage of the dry weather to spread a damp blanket over a rock and let the air have at it.",
		"checks every strap and buckle while the weather is kind, the way careful travelers do when nothing is dripping.",
		"stops to shake a pebble out of a boot, and lingers a little longer than needed, since the ground is dry enough to sit on.",
	},
	["weather.clear.muse.w10.004"] = {
		"Not a cloud to blame for my mood. Rain I could have blamed. An empty sky leaves me alone with it.",
		"Bad weather lends a gloomy heart an alibi. Under a sky this clean, the gloom is plainly my own.",
	},
	["weather.clear.muse.w10.005"] = {
		"No rain to soften the ground, so the road keeps every mark: boot prints, hoof prints, the long scrape of a cart.",
		"Nothing falling from the sky to wipe a trail away. The road remembers who passed lately better than any gate guard.",
		"Weather this dry keeps tracks. Anyone following me could read my way like a signpost; I'd better not be followed.",
	},
	["weather.clear.muse.w10.006"] = {
		"In weather like this, anyone on high ground can see me a league off. A clear sky works both ways.",
		"Clean air and long views. Good for spotting trouble, and just as good for trouble spotting me.",
		"Nothing in the air to hide behind. I keep to the low ground and the edges of things, out of habit.",
	},
	["weather.clear.muse.w10.007"] = {
		"Empty sky, dry road. Somebody enjoy it for me; I'm working.",
		"Lovely weather. I'll admire it properly once the work's done.",
	},
	["weather.clear.muse.w10.008"] = {
		"No rain to hide from, so everything is out: birds up high, beasts on the open ground. Fine weather empties every burrow.",
		"Without weather to shelter from, the wild comes out to be seen. Even the carrion birds circle higher.",
		"Dry air, and the creatures of the place move freely, unhurried. They know a kind stretch of weather better than any almanac.",
	},
	["weather.clear.muse.w10.009"] = {
		"Nothing falling on me, nothing to fight but the road itself. Somehow my legs still find it a long one.",
		"Perfect weather for walking, they'd tell you. My feet would like a word with whoever 'they' are.",
		"Good weather takes away every excuse to stop, and my body keeps inventing new ones.",
	},
	["weather.clear.muse.w10.010"] = {
		"In clear weather the land shows its whole plan: where water runs, where paths meet, where you'd camp if you had to. I read it like a freshly inked map.",
		"Clear air turns the country into a lesson. Here the stream bends, there the trail climbs, over there the ground goes soft. I learn more in an hour of this than in a week of fog.",
		"Nothing blurs the land in air like this. I mark the passes and the water in my head, in case the weather turns and I need them blind.",
	},
	["weather.clear.muse.w10.011"] = {
		"pauses on a rise to look out over country laid open in every direction, and takes a moment to choose the next stretch of road.",
		"turns slowly in place, taking in the open country on every side before settling on a direction.",
		"walks on with a long, easy stride, under an open sky that asks nothing at all.",
	},
	["weather.clear.subzone_enter.w10.001"] = {
		"{subzone}. Dry ground underfoot and nothing overhead. I'll take that as a good start.",
		"{subzone}, and the air clean enough to taste. Whatever the place is like, I'll meet it with dry boots.",
		"Into {subzone} under an empty sky. Nowhere to hide here, for anyone, me included.",
	},
	["weather.clear.subzone_enter.w10.002"] = {
		"enters {subzone} with the wide-awake look of someone who can see every path and hollow ahead.",
		"comes into {subzone} dry-footed and clear-eyed, and takes stock of the place at an easy pace.",
		"walks into {subzone} with a glance at the open sky, as if to make sure it means to stay that way.",
	},
	["weather.clear.subzone_enter.w10.003"] = {
		"{subzone}. Fine weather for a look around.",
		"{subzone}. Clear air. Let's see what you're made of.",
		"{subzone}. Dry and clear. Good; I'd hate to turn up soaked.",
	},
	["weather.fog.muse.w10.001"] = {
		"In fog, sounds come from the wrong places. A bird on my left turns out to be on my right, and close.",
		"The fog bends every noise. A step behind me, a voice ahead; I stop, and both of them stop too.",
		"Fog makes a liar of the ear. Water I'd swear is running beside me turns out to be a stone's throw off.",
	},
	["weather.fog.muse.w10.002"] = {
		"I can see my hand. Most of it. That'll have to do.",
		"Fog. Walk slow, talk loud, and hope everything out there does the same.",
	},
	["weather.fog.subzone_enter.w10.001"] = {
		"{subzone}. Or so I'm told; I can see about ten paces of it.",
		"{subzone}, a name in the fog. The rest of the place is keeping to itself.",
		"{subzone}. The fog holds the place close and lends me only the next few steps.",
	},
	["weather.rain.landmark.w10.001"] = {
		"reaches {landmark} with rain dripping off {g:his|her} nose, and looks first for its driest corner.",
		"stops before {landmark} in the rain, the whole place glistening as though it had just been washed.",
	},
	["weather.rain.muse.w10.001"] = {
		"Rain gets into the pack first. Then the bread, then the bandages, then whatever I most wanted to keep dry.",
		"Everything I carry is learning to be wet. The straps have gone dark and stiff, and the oilcloth gave up a while ago.",
		"Rain finds the seams. Every stitch in my gear is a little door, and it knocks on all of them.",
	},
	["weather.rain.muse.w10.002"] = {
		"Has anyone ever lit a fire in this? Asking for a friend. The friend is me.",
		"The good news: no dust. The bad news: everything else.",
		"I've stopped trying to stay dry. Now I'm only trying to stay cheerful, and that's going worse.",
	},
	["weather.rain.muse.w10.003"] = {
		"Rain covers every sound. Good for anything that wants to creep up on me; good for me too, if I'm quicker.",
		"In this rain I can't hear my own steps. Neither can anything else out there. A blade with two edges, and both of them wet.",
		"The hiss of the rain swallows the small noises: a twig, a breath, a sword leaving its sheath. I look twice as hard to make up for it.",
	},
	["weather.rain.muse.w10.004"] = {
		"steps around one puddle and straight into another hidden under the mud, and gives up on dry boots with a sigh.",
		"plods along a road gone to brown soup, each step coming loose with a wet, sucking sound.",
		"stops to tip the water out of a boot, considers the road ahead, and puts the boot back on with no enthusiasm at all.",
	},
	["weather.rain.muse.w10.005"] = {
		"Rain wakes the smell of everything: wet earth, crushed leaves, old wood, my own cloak. The world gets louder to the nose.",
		"Under the rain the ground gives off a smell like something fresh from the oven. Mud, yes, but honest mud.",
		"Wet stone, wet bark, wet wool. Rain reminds me the world has a smell under all its dust.",
	},
	["weather.rain.subzone_enter.w10.001"] = {
		"{subzone}, through a veil of rain. I'll find out what it looks like dry some other time.",
		"{subzone}. Water running off every edge. Any place looks a little sorry for itself in the rain.",
		"{subzone}. The rain got here before me and has already made itself at home.",
	},
	["weather.rain.subzone_enter.w10.002"] = {
		"squelches into {subzone} with water running from {g:his|her} hood, eyes searching for anything that might pass for shelter.",
		"comes into {subzone} head down, reading the ground for puddles rather than the place for sights.",
		"enters {subzone} at a heavy, sodden trudge, the rain blurring every edge of the place.",
	},
	["weather.sand.muse.w10.001"] = {
		"Sand gets into everything: the seams, the waterskin, the creases of my eyelids. Even blinking grinds.",
		"The sand hisses across the ground like a whisper with teeth. I walk with my eyes half shut and my mouth fully shut.",
	},
	["weather.snow.muse.w10.001"] = {
		"Fresh snow keeps every track. I can read who passed before me, and anyone behind me can read me just as easily.",
		"Snow to the ankles and rising. Each step is a small negotiation, and the snow wins most of them.",
	},
	["weather.storm.muse.w10.001"] = {
		"Lightning shows the land all at once, every stone and branch, then takes it back. I walk by those glimpses.",
		"On open ground in a storm, everyone is the tallest thing around. I keep my head down and keep moving.",
		"Flash, then the count, then the thunder. The count is getting shorter, and so is my patience.",
	},
	["weather.storm.muse.w10.002"] = {
		"Loud up there, isn't it? Somebody's losing an argument with the sky.",
		"Stay off the ridges. The sky is picking targets.",
	},
	["weather.storm.muse.w10.003"] = {
		"flinches at a crack of thunder, then pretends very hard that it was only a stretch.",
		"hunches into the wind as the storm pounds the land, cloak snapping like a flag.",
	},
	["weather.storm.subzone_enter.w10.001"] = {
		"{subzone}, seen in flashes. Not the place at its best, nor me at mine.",
		"{subzone}, between one thunderclap and the next. I'll look properly once the sky stops shouting.",
	},
	["muse.w11.body.006"] = {
		"presses a thumb into a sore spot on {g:his|her} shoulder and winces, as if pleased to have found it.",
		"probes a tender place along {g:his|her} ribs with two careful fingers, then decides not to know more.",
	},
	["muse.w11.body.014"] = {
		"rummages in {g:his|her} pack for something to eat and comes up with a squashed apple, which will do.",
		"digs through {g:his|her} bags for food, finds a flattened piece of fruit at the very bottom, and shrugs at it.",
	},
	["muse.w11.body.019"] = {
		"rubs the back of {g:his|her} neck, working at a stiffness that won't quite go.",
		"tilts {g:his|her} head slowly from side to side, hunting down a crick in the neck.",
	},
	["muse.w11.body.028"] = {
		"tugs at a strap that has been biting into {g:his|her} shoulder and lets it out a notch, with a grunt of relief.",
		"loosens a buckle at {g:his|her} side by one hole, and visibly forgives it.",
	},
	["muse.w11.body.041"] = {
		"rearranges the contents of {g:his|her} bags with great care, gaining no room at all.",
		"shuffles things from one bag to another, as if the trouble were where they are and not how many.",
	},
	["muse.w11.body.045"] = {
		"inspects a fresh nick in {g:his|her} gear with a sour look, already counting what it will cost.",
		"runs a thumb along a new scratch in {g:his|her} gear and sighs at it as if at a debt.",
		"finds a new dent somewhere on {g:his|her} gear, frowns, and adds it to a long mental list.",
	},
	["muse.w11.body.051"] = {
		"holds a piece of junk up to the light, weighs whether it's worth carrying, and keeps it out of pure optimism.",
		"turns a worthless trinket over in {g:his|her} hand, sighs, and stuffs it back into an already overfull bag.",
		"considers throwing something away, hesitates, and puts it back in the bag with an air of defeat.",
	},
	["muse.w11.body.058"] = {
		"blinks hard a few times, as if trying to shake the tiredness out of {g:his|her} eyes.",
		"presses the heels of {g:his|her} hands to {g:his|her} eyes for a moment, then carries on.",
		"squeezes {g:his|her} eyes shut, opens them wide, and tries to look more awake than {g:he|she} is.",
	},
	["muse.w11.body.067"] = {
		"sits down heavily, eats something quick from {g:his|her} pack, and is back up before the last crumb lands.",
		"drops onto the nearest seat, wolfs a mouthful of something from {g:his|her} bag, and gets straight up again.",
	},
	["muse.w11.body.071"] = {
		"sags for a moment like a sack set down, then gathers {g:himself|herself} up again.",
		"slumps a little where {g:he|she} stands, then catches it and straightens, as if someone had called {g:his|her} name.",
	},
	["muse.w11.body.082"] = {
		"unwinds a stained bandage, studies what's beneath with detached interest, and winds on a fresh one.",
		"ties off a fresh strip of cloth around {g:his|her} forearm, pulling the knot tight with {g:his|her} teeth.",
		"checks a bandage, decides it will hold a while longer, and tucks the loose end in.",
	},
	["muse.w11.body.088"] = {
		"sets {g:his|her} jaw, ignores whatever hurts, and squares {g:his|her} shoulders.",
		"straightens up with a small grimace, as if turning down an offer from {g:his|her} own aches.",
		"rolls the stiffness out of {g:his|her} neck, plants {g:his|her} feet, and is ready.",
	},
	["muse.w11.body.096"] = {
		"reties a knot that was holding perfectly well, just to be sure.",
		"doubles a knot on {g:his|her} pack, then doubles it again, and finally looks satisfied.",
		"pulls a lace loose and laces it again, tighter, with the care of someone who expects it to give way one day.",
	},
	["muse.w11.body.105"] = {
		"massages one calf with both hands, slowly, kneading out a knot.",
		"sits with {g:his|her} elbows on {g:his|her} knees and hands hanging loose, waiting for {g:his|her} legs to stop humming.",
	},
	["muse.w11.body.112"] = {
		"bites a coin to test it, the way merchants do, and looks none the wiser.",
		"flips a coin across {g:his|her} knuckles, drops it, and pretends that was the trick.",
	},
	["muse.w11.body.119"] = {
		"uncorks a flask, sniffs at it with deep suspicion, and drinks anyway.",
		"takes a long pull from a flask, grimaces, and screws the cap back on with grim respect.",
	},
	["muse.w11.body.124"] = {
		"polishes a scuffed buckle against {g:his|her} sleeve until it gives back a dull gleam.",
		"works a rag over {g:his|her} gear with slow, even strokes, unhurried as a craftsman.",
	},
	["muse.w11.body.131"] = {
		"favors one leg for a few steps, then stubbornly stops favoring it.",
		"walks off a twinge in {g:his|her} knee, refusing to give it the satisfaction of a limp.",
	},
	["muse.w11.body.137"] = {
		"pats {g:his|her} stomach, listens, and seems to receive bad news.",
		"looks into {g:his|her} food bag, then up, then back in, as if hoping it might refill out of pity.",
		"rummages for a snack, finds only crumbs, and eats them with dignity.",
	},
	["muse.w11.body.141"] = {
		"props one foot up on whatever is nearest and reties the boot over a sore ankle.",
		"loosens a boot that has been pinching, works the foot inside it, and fastens it again a hole looser.",
	},
	["muse.w11.history.011"] = {
		"sketches something in the air with one finger, like a tactician going over a battle long finished, then lets the hand drop.",
		"moves one hand through the air as though placing armies on a table, and stops, as if remembering how that one ended.",
	},
	["muse.w11.history.019"] = {
		"lowers {g:his|her} head for a moment, a small bow to nobody in particular, the kind people give to the dead of old wars.",
		"goes still and bows {g:his|her} head a little, as if a long list of the fallen were being read aloud somewhere.",
	},
	["muse.w11.history.033"] = {
		"studies the worn edge of {g:his|her} weapon for a while, as if wondering how many old wars the same design has seen.",
		"turns {g:his|her} weapon over and looks at it plainly: a simple tool, like the thousands left rusting on the old battlefields.",
	},
	["muse.w11.history.044"] = {
		"glances toward the north without quite meaning to, the way many people have since the plague years.",
		"looks off northward for a moment, as people do when the Scourge comes up in talk, then looks away again.",
	},
	["muse.w11.history.053"] = {
		"straightens up a little, the way people do when an old hero's name comes up, then looks faintly embarrassed about it.",
		"squares {g:his|her} shoulders as if under the eye of some famous captain long dead, then lets them settle again.",
	},
	["muse.w11.history.059"] = {
		"rests a palm flat on the ground for a moment, the way some people do on old battlefields, and then stands again.",
		"crouches to touch the ground with two fingers, as if greeting whoever might lie beneath it, and straightens up.",
	},
	["muse.w11.history.067"] = {
		"lets {g:his|her} shoulders sink and shakes {g:his|her} head, like someone weighing all the old wars at once and finding the sum too heavy.",
		"shakes {g:his|her} head at nothing, in the patient way of someone hearing a story told too often and never digested.",
	},
	["muse.w11.history.075"] = {
		"touches a hand to {g:his|her} brow in a short salute to nobody, the kind given as old banners go by.",
		"offers a small, stiff salute to the empty air, then looks faintly surprised at {g:himself|herself}.",
	},
	["muse.w11.history.084"] = {
		"sets {g:his|her} jaw, with the look people get when talk turns to the plague years.",
		"goes quiet and hard about the eyes, like someone remembering news that once came down from the north.",
	},
	["muse.w11.history.091"] = {
		"looks far off for a while, as if trying to picture the land as it was before the world broke apart.",
		"studies the far horizon with a frown, like someone comparing it against a much older map.",
		"stands still a while, eyes on the far distance, like someone trying to see how things were long before anyone kept count.",
	},
	["muse.w11.history.099"] = {
		"mouths something silently, a name perhaps, as though testing whether it still carries any weight.",
		"murmurs something that sounds like a name, very quietly, the way people speak of those long gone.",
		"is silent a moment, lips moving on a word that never quite comes out.",
	},
	["muse.w11.history.107"] = {
		"tightens a strap with one sharp tug, as if done with old wars for the day and ready for whatever comes next.",
		"brushes off {g:his|her} hands briskly, like someone closing a long history book and putting it back on the shelf.",
		"gives a short nod, as if agreeing with some old chronicler, and moves on.",
	},
	["muse.w11.history.111"] = {
		"snorts quietly, like someone hearing a heroic tale told with all the dull parts cut out.",
		"rolls {g:his|her} eyes faintly, as if at some grand old legend that got far too grand in the telling.",
		"gives a small dry smile, like someone listening to mud being described as glory.",
	},
	["muse.w11.history.112"] = {
		"lifts {g:his|her} chin a little, as people do when they decide some old story is worth living up to.",
		"settles {g:his|her} stance, as if an old story had just asked {g:him|her} a question that deserved an answer.",
		"nods slowly to {g:himself|herself}, like someone deciding that an old example is worth following.",
	},
	["muse.w11.history.113"] = {
		"glances at the ground underfoot as though wondering what lies buried there, and sets {g:his|her} feet down a little more carefully.",
		"scuffs the ground with a heel and looks down, as if half expecting some old bone to answer.",
		"treads carefully for a while, as though everything underfoot might be somebody's history.",
	},
	["muse.w11.history.114"] = {
		"sits a moment with {g:his|her} chin in one hand, looking for all the world like a student stuck on a hard chapter of history.",
		"wipes {g:his|her} hands slowly, like a scholar who has just set down something very old and very fragile.",
		"frowns in thought, lips pursed, like someone trying to put three old wars in the right order.",
	},
	["muse.w11.history.115"] = {
		"goes so still that for a while {g:he|she} could pass for a statue from some older age.",
		"keeps very quiet, weathered and patient as an old monument nobody visits anymore.",
		"holds a long silence, the kind usually kept for ruins.",
	},
	["muse.w11.history.129"] = {
		"rubs the back of {g:his|her} neck, like someone handed a very thick history and told to have it read by tomorrow.",
		"pulls a face at nothing, the face of a pupil just told how many wars there are to learn by heart.",
		"scratches {g:his|her} head slowly, looking like someone who lost the thread of the royal lineages three kings ago.",
	},
	["muse.w11.history.130"] = {
		"pauses and looks down for a moment, the way people look at a stone whose name has worn away.",
		"lingers in place a little longer than needed, with the patient look of someone paying respects nobody asked for.",
	},
	["muse.w11.memory.008"] = {
		"stops short, as if a half-remembered word had tapped {g:him|her} on the shoulder, then shakes {g:his|her} head and moves on.",
		"opens {g:his|her} mouth to say a name, then closes it again, no longer sure how it ends.",
	},
	["muse.w11.memory.017"] = {
		"turns to say something to someone who isn't there, and lets the words go unsaid.",
		"half-turns as if to share a thought with a person who isn't at {g:his|her} side, and keeps the thought.",
	},
	["muse.w11.memory.025"] = {
		"mouths a few words without sound, the way one rehearses something so as not to lose it.",
		"repeats something under {g:his|her} breath three times, like someone tying a knot in a thought.",
	},
	["muse.w11.memory.034"] = {
		"pats a pocket where nothing is kept anymore, a habit left with nowhere to go.",
		"reaches for something at {g:his|her} belt that isn't there and hasn't been for some time, then lets the hand drop.",
	},
	["muse.w11.memory.045"] = {
		"traces a small shape on {g:his|her} palm with one finger, looks at it a moment, and closes the hand over it.",
		"sketches something in the air with a fingertip, the outline of a doorway perhaps, then lets the hand fall.",
		"smiles at nothing in particular, the smile of someone remembering a joke heard very far from here.",
	},
	["muse.w11.memory.054"] = {
		"looks down at {g:his|her} hands for a moment, as if they knew something {g:he|she} had forgotten.",
		"frowns at nothing, chasing a thought that keeps slipping one step ahead.",
		"goes very still, then snaps {g:his|her} fingers, then sighs: whatever it was, it's gone again.",
	},
	["muse.w11.memory.062"] = {
		"arranges {g:his|her} few belongings in a neat row, the way someone makes a corner feel like theirs for a while.",
		"smooths the spot with one hand before sitting, a small ritual of claiming it.",
		"settles in with care, as if this were a room {g:he|she} meant to come back to.",
	},
	["muse.w11.memory.069"] = {
		"pauses with the faraway look of someone counting backward through days.",
		"is quiet for a while, eyes unfocused, lips moving slightly as if reading a list of names.",
		"lets {g:his|her} gaze drift past everything near, toward something only memory could show.",
	},
	["muse.w11.memory.076"] = {
		"slows for a step, as if passing the door of a house that used to mean something.",
		"hesitates mid-stride, as though someone had called {g:him|her} by an old name, and then walks on.",
		"starts at some small sound, half expecting a voice it can't possibly be, and lets the moment pass.",
	},
	["muse.w11.memory.087"] = {
		"unfolds a scrap of paper from a pocket, reads it over twice, and puts it away without changing expression.",
		"takes out something small and worn, looks at it the way one checks a map, and tucks it back where it belongs.",
		"rereads a folded note that has clearly been read many times, then folds it along the same tired creases.",
	},
	["muse.w11.memory.093"] = {
		"sits for a while with {g:his|her} chin on {g:his|her} fist, somewhere else entirely.",
		"rests {g:his|her} chin on one hand and looks at nothing, the way people do when visiting rooms inside their heads.",
		"sits a while with elbows on knees, absently tracing circles with one thumb, miles away.",
	},
	["muse.w11.memory.100"] = {
		"says a single word under {g:his|her} breath, a name perhaps, and doesn't say anything after it.",
		"murmurs something that might be a name, then presses {g:his|her} lips together as if to keep the rest in.",
	},
	["muse.w11.memory.106"] = {
		"glances back once, not for long, the way one checks that a door has been properly shut.",
		"straightens, as if setting down something heavy that was never in {g:his|her} hands at all.",
		"gives a small nod to no one, the nod of someone agreeing to let something go.",
	},
	["muse.w11.memory.112"] = {
		"stops to look at something small and ordinary with the soft attention of someone reminded of something.",
		"picks up a small, ordinary object, studies it as if it recalled something, and puts it carefully back.",
	},
	["muse.w11.memory.119"] = {
		"stands a moment with head bowed, for a reason no one could name.",
		"bows {g:his|her} head briefly, a private respect paid to someone not present.",
	},
	["muse.w11.memory.126"] = {
		"tucks {g:his|her} feet in and sits the way people sit in their own kitchens, unguarded for a moment.",
		"loosens a strap and leans back, wearing for a moment the face of someone at home.",
	},
	["muse.w11.memory.129"] = {
		"counts quietly on {g:his|her} fingers: not coins this time, but days.",
		"tallies something on {g:his|her} fingers, loses count, and seems to decide it has been long enough either way.",
		"catches {g:his|her} reflection in a polished buckle and studies it, as if checking who's still in there.",
	},
	["muse.w11.memory.130"] = {
		"folds something carefully and tucks it inside {g:his|her} clothes, close, the way one keeps a thing that can't be replaced.",
		"checks, as if from long habit, that a certain pocket still holds what it should, and eases.",
		"rests a hand flat over one pocket for a moment, as if feeling what's inside were enough.",
	},
	["muse.w11.people.007"] = {
		"lifts a hand in a small wave to nobody in particular, then seems faintly embarrassed by it.",
		"raises a hand as if to greet someone, thinks better of it, and pretends to be adjusting a strap.",
	},
	["muse.w11.people.018"] = {
		"turns as if to say something to someone at {g:his|her} side, then closes {g:his|her} mouth again.",
		"starts to share a thought aloud, stops halfway, and keeps the rest of it.",
	},
	["muse.w11.people.026"] = {
		"mutters a price under {g:his|her} breath, knocks a quarter off it, and nods as if a merchant had just agreed.",
		"rehearses a bit of haggling in a low voice, playing both sides, and seems to lose.",
	},
	["muse.w11.people.033"] = {
		"tucks one coin into a separate pocket, apart from the rest, the way some people keep a little aside for whoever needs it more.",
		"sets a single copper apart from the others, as if it already belonged to someone else.",
	},
	["muse.w11.people.040"] = {
		"rubs the back of {g:his|her} neck like someone replaying an awkward conversation word by word.",
		"winces faintly at nothing, with the look of someone remembering what {g:he|she} said instead of what {g:he|she} meant.",
	},
	["muse.w11.people.046"] = {
		"shifts aside without thinking, leaving room for someone who isn't there, and lets the space stay.",
		"glances to one side, the way people do when they expect a familiar face, then quietly looks ahead again.",
	},
	["muse.w11.people.050"] = {
		"practices a friendly smile, finds it a little stiff, and works at it until it fits.",
		"tries out a polite nod on no one in particular, as if rehearsing for the next meeting.",
	},
	["muse.w11.people.056"] = {
		"nods once, slowly, as if agreeing with someone who isn't there to hear it.",
		"gives a short nod to some voice in {g:his|her} memory, as if settling an old argument.",
		"murmurs 'fair enough' to no one, conceding a point made long ago.",
	},
	["muse.w11.people.062"] = {
		"pats {g:his|her} purse quickly, the way people do after brushing past a stranger, and relaxes only a little.",
		"checks that {g:his|her} purse is where it should be, with the reflex of anyone who has walked through a market.",
	},
	["muse.w11.people.067"] = {
		"smiles faintly at some remembered kindness, small and private, and keeps it to {g:himself|herself}.",
		"softens for a moment, as if a stranger's good turn had just come back to mind.",
	},
	["muse.w11.people.073"] = {
		"squares {g:his|her} shoulders the way people do before walking into a room full of strangers.",
		"straightens up and sets {g:his|her} face into something calm and civil, ready for whoever comes next.",
	},
	["muse.w11.people.078"] = {
		"chuckles at a joke someone told a long way back, still funny for no good reason.",
		"laughs once, softly, at something nobody else heard, then shakes {g:his|her} head.",
	},
	["muse.w11.people.089"] = {
		"rehearses an apology under {g:his|her} breath, frowns at the wording, and tries again.",
		"mouths a few words of an apology, then trims them shorter, as if honesty came easier in fewer words.",
	},
	["muse.w11.people.096"] = {
		"frowns over some old slight, then lets it go with a small shake of the head, unannounced and unasked.",
		"lets a grudge drop with a little shrug, the way one sets down something heavy that was never worth carrying.",
	},
	["muse.w11.people.102"] = {
		"repeats a name under {g:his|her} breath a few times, the way people do when they mean to remember it.",
		"murmurs a name twice to {g:himself|herself}, fixing it in place like a knot pulled tight.",
	},
	["muse.w11.people.108"] = {
		"mimics someone's pompous way of talking under {g:his|her} breath, then looks faintly guilty about it.",
		"does a quiet, unkind impression of some self-important stranger, and smiles despite {g:himself|herself}.",
	},
	["muse.w11.people.117"] = {
		"sets aside the best bite of {g:his|her} food without quite deciding to, as if keeping it for someone.",
		"breaks off a piece of something to eat and holds it out by reflex, then, with a shrug, eats it {g:himself|herself}.",
	},
	["muse.w11.people.123"] = {
		"tidies {g:his|her} gear with unusual care, as if someone whose opinion mattered might be watching.",
		"brushes off the worst of the dust, the way people do before meeting someone they'd like to impress.",
	},
	["muse.w11.people.129"] = {
		"mutters a few choice words about a certain kind of person, without saying which kind, and seems relieved.",
		"rolls {g:his|her} eyes, quite thoroughly, at the memory of someone's boasting.",
	},
	["muse.w11.people.134"] = {
		"sets {g:his|her} jaw like someone deciding to be the steady one, for whoever needs it.",
		"draws {g:himself|herself} up a little, with the look of someone who has chosen to be dependable today.",
	},
	["muse.w11.people.140"] = {
		"stops to pick up something someone else dropped, looks about for its owner, and finally sets it somewhere easy to find.",
		"nudges a stray stone out of the way with one boot, a small courtesy for whoever comes next.",
	},
	["muse.w11.people.145"] = {
		"counts on {g:his|her} fingers the favors owed and the favors due, and frowns at the balance.",
		"tallies something under {g:his|her} breath, who lent a hand and who still waits for one, and runs out of fingers.",
	},
	["muse.w11.road.006"] = {
		"traces a route across {g:his|her} palm with one finger, frowns, and traces it again a different way.",
		"points in one direction, then another, then settles on the first with a decisive little nod.",
	},
	["muse.w11.road.013"] = {
		"unfolds a creased map, turns it the right way up, then the other right way up.",
		"studies a map at arm's length, then brings it close, as if distance might change the answer.",
		"folds a map along creases it clearly doesn't want, and gives up halfway.",
	},
	["muse.w11.road.022"] = {
		"tightens the laces of one boot, then the other, and stamps once to settle them.",
		"ties off a bootlace with a double knot, the way people do before a long walk.",
	},
	["muse.w11.road.032"] = {
		"looks ahead for a long moment, as though trying to see past the next turn.",
		"narrows {g:his|her} eyes at the way ahead, weighing how much of it is left.",
	},
	["muse.w11.road.040"] = {
		"hesitates, turns left, turns back, and sets off to the right with great dignity.",
		"turns in a slow circle to get {g:his|her} bearings, and then pretends that was the plan all along.",
	},
	["muse.w11.road.049"] = {
		"cranes {g:his|her} neck for a better look at the way ahead, then settles back with a small grunt.",
		"peers ahead as if the destination might be persuaded to come a little closer.",
	},
	["muse.w11.road.056"] = {
		"walks a few paces, stops, and walks a few more, as if checking that {g:his|her} legs agree with the plan.",
		"stamps {g:his|her} feet a couple of times, waking them up for the walk ahead.",
	},
	["muse.w11.road.064"] = {
		"settles the pack with a little hop, the way travelers do before a long stretch.",
		"shrugs the pack into place and starts off without a backward glance.",
		"gives the pack straps a final tug and turns to face the way ahead.",
	},
	["muse.w11.road.072"] = {
		"slows, glances around to get {g:his|her} bearings, and gives a small satisfied nod.",
		"pauses to work out which way is which, lips moving silently.",
	},
	["muse.w11.road.080"] = {
		"recites a set of directions under {g:his|her} breath like a lesson learned by heart, and stumbles on the last turn.",
		"mutters 'left, then left, then...' and trails off with a look of deep suspicion.",
	},
	["muse.w11.road.089"] = {
		"brushes the dust of the way off {g:his|her} sleeves, without much hope that it'll stay off.",
		"knocks dried mud from {g:his|her} boots against the nearest hard thing, one boot, then the other.",
		"slaps at {g:his|her} clothes, raises a small cloud of travel, and gives up.",
	},
	["muse.w11.road.097"] = {
		"pauses on the edge of setting off, one foot already turned toward the way ahead.",
		"lingers a moment longer, as if saying a quiet goodbye to the spot, then moves on.",
		"looks around once more before going, the way someone checks a room for anything forgotten.",
	},
	["muse.w11.road.105"] = {
		"glances at the way ahead, then down at {g:his|her} boots, as if asking them whether they're up to it.",
		"gives {g:his|her} feet a long, doubtful look, then gives the road ahead an even longer one.",
	},
	["muse.w11.road.114"] = {
		"takes a few long strides, then a few short ones, finding the rhythm of the way.",
		"falls into an easy walking rhythm, arms swinging loosely.",
		"settles into a steady, unhurried pace, the kind that eats distance without seeming to.",
	},
	["muse.w11.road.122"] = {
		"nods once toward the way ahead, as if agreeing terms with it.",
		"taps the pack twice, a small private signal that it's time to move.",
		"squares {g:his|her} shoulders and steps off, as if crossing a line only {g:he|she} can see.",
	},
	["muse.w11.road.136"] = {
		"raises a hand in a small farewell to the place, though no one is there to see it.",
		"gives the spot a brief nod of thanks before moving on, as travelers sometimes do.",
	},
	["muse.w11.voices.025"] = {
		"unbuckles a pouch, peers inside as if expecting a surprise, and buckles it shut again, unsurprised.",
		"opens a pouch, studies its contents at length, and closes it with a small nod.",
	},
	["muse.w11.voices.026"] = {
		"glances left, then right, then left again, as though the world might have moved while {g:he|she} wasn't looking.",
		"looks about with mild suspicion, as if checking that everything is still where it was left.",
	},
	["muse.w11.voices.027"] = {
		"hums a few bars of nothing in particular, loses the thread, and carries on in a different key.",
		"hums to {g:himself|herself}, the same four notes going round and round.",
		"starts humming something, stops to think about how it goes, and gives up with a shrug.",
	},
	["muse.w11.voices.028"] = {
		"taps one foot, slowly, the way people do while waiting for something that is late.",
		"beats a slow, impatient rhythm with the toe of one boot.",
	},
	["muse.w11.voices.029"] = {
		"counts {g:his|her} coins into little stacks in {g:his|her} palm, loses count at the third, and starts over.",
		"lines up a few coins by size, admires the arrangement briefly, then pockets the lot.",
		"taps a coin against {g:his|her} teeth, decides it is honest metal, and tucks it away.",
	},
	["muse.w11.voices.030"] = {
		"laces {g:his|her} fingers together and pushes them out in front, arms straight, until the knuckles complain.",
		"leans to one side, then the other, working the stiffness out of {g:his|her} middle.",
	},
	["muse.w11.voices.031"] = {
		"tightens a strap by one hole, considers it, and lets it back out again.",
		"adjusts something at {g:his|her} belt, then adjusts it back exactly as it was.",
		"fusses with a buckle until it sits just so, and seems obscurely satisfied.",
	},
	["muse.w11.voices.032"] = {
		"lifts {g:his|her} chin and studies the surroundings like someone reading a page in poor handwriting.",
		"narrows {g:his|her} eyes at the way ahead, as if it had said something rude.",
	},
	["muse.w11.voices.033"] = {
		"makes a small, long-suffering noise aimed at nobody in particular.",
		"clicks {g:his|her} tongue, shakes {g:his|her} head, and lets the matter drop.",
	},
	["muse.w11.voices.034"] = {
		"crouches for a moment, forearms on {g:his|her} knees, studying nothing in particular.",
		"drops into a crouch and stays there a while, weight on {g:his|her} heels, eyes far away.",
	},
	["muse.w11.voices.035"] = {
		"wipes {g:his|her} weapon down with a corner of cloth, more out of habit than need.",
		"turns {g:his|her} weapon this way and that, looking for any nick or crack.",
	},
	["muse.w11.voices.036"] = {
		"smiles at something private, and keeps it.",
		"gives a short laugh at some private joke and doesn't explain it.",
	},
	["muse.w11.voices.037"] = {
		"empties a pocket into {g:his|her} palm: a button, a pebble, a bit of string. Then puts it all back.",
		"finds something forgotten in a pocket, frowns at it, and decides to keep it a while longer.",
	},
	["muse.w11.voices.038"] = {
		"nods once, firmly, as if some private question had just been settled.",
		"gives a small, decisive nod to no one, and squares {g:his|her} shoulders.",
		"sets {g:his|her} jaw and nods to {g:himself|herself}, the matter decided.",
	},
	["muse.w11.voices.039"] = {
		"rubs the back of {g:his|her} neck and rolls {g:his|her} head slowly from side to side.",
		"kneads a knot at the base of {g:his|her} neck, wincing with something like relief.",
	},
	["muse.w11.voices.040"] = {
		"cracks {g:his|her} knuckles one by one, then looks faintly guilty about it.",
		"presses {g:his|her} palms together until the knuckles pop, and seems pleased with the sound.",
	},
	["muse.w11.voices.067"] = {
		"sets {g:his|her} pack down, rummages to the very bottom, and finds the thing was in the top pocket all along.",
		"turns {g:his|her} pack inside out hunting for something, then finds it already in {g:his|her} hand.",
		"rummages in {g:his|her} pack with growing irritation, mutters, and gives up with nothing to show for it.",
	},
	["muse.w11.voices.068"] = {
		"straightens up, tugs {g:his|her} clothes into order, and tries to look like someone with a plan.",
		"brushes the worst of the dirt off {g:his|her} front, and gives up on the rest.",
	},
	["muse.w11.voices.069"] = {
		"moves {g:his|her} lips over a few numbers, frowning, as if a sum refuses to come out right.",
		"works out some sum in {g:his|her} head, and plainly does not like the answer.",
	},
	["muse.w11.voices.070"] = {
		"mutters a running commentary to {g:himself|herself}, none of it complimentary.",
		"grumbles quietly about something, loses interest halfway through, and stops.",
	},
	["muse.w11.voices.071"] = {
		"inspects a scrape on the back of {g:his|her} hand, decides it will live, and forgets about it.",
		"turns a fresh scratch toward the light, judges it unimportant, and moves on.",
	},
	["muse.w11.voices.072"] = {
		"rolls {g:his|her} eyes so hard it is nearly audible.",
		"rolls {g:his|her} eyes at nothing in particular, and seems the better for it.",
	},
	["muse.w11.voices.073"] = {
		"rubs at a stubborn mark on {g:his|her} gear with the heel of a hand until it gives up.",
		"scrubs at a stain on {g:his|her} sleeve, makes it worse, and stops.",
	},
	["muse.w11.voices.074"] = {
		"sits back on {g:his|her} heels and surveys {g:his|her} gear spread out around {g:him|her}, like a general over a map.",
		"lays out {g:his|her} gear in a neat row, looks it over, and packs it all away again in a different order.",
		"sorts {g:his|her} belongings into piles labeled, by the look of it, useful, maybe, and why.",
	},
	["muse.w11.voices.075"] = {
		"throws a quick look over {g:his|her} shoulder, sees nothing, and holds the look a moment longer anyway.",
		"checks behind {g:him|her}, twice, for no reason {g:he|she} could explain.",
	},
	["muse.w11.voices.076"] = {
		"lifts {g:his|her} chin and fixes {g:his|her} eyes on some far point, with the air of someone nothing can ruffle.",
		"draws {g:himself|herself} up to full height and sets {g:his|her} face into something like confidence.",
	},
	["muse.w11.voices.077"] = {
		"mouths silent words, as if rehearsing something {g:he|she} means to say to someone one day.",
		"rehearses a conversation in silence, lips moving, and shakes {g:his|her} head at {g:his|her} own lines.",
	},
	["muse.w11.voices.078"] = {
		"shakes out {g:his|her} arms and bounces lightly on the spot, like someone about to step into an arena.",
		"rolls {g:his|her} neck, shakes out {g:his|her} hands, and plants {g:his|her} feet.",
	},
	["muse.w11.voices.079"] = {
		"scratches a small mark into {g:his|her} gear with a fingernail, as though keeping some private tally.",
		"adds another notch to a tally only {g:he|she} seems to understand.",
	},
	["muse.w11.voices.080"] = {
		"pulls a face at nothing, then smooths it away before anyone can see.",
		"makes a sour face, and lets it fade slowly.",
	},
	["muse.w11.voices.081"] = {
		"chews thoughtfully on the inside of {g:his|her} cheek, working something out.",
		"frowns into the middle distance, chewing over some problem.",
	},
	["muse.w11.voices.082"] = {
		"shifts {g:his|her} weight from foot to foot, restless, unable to keep still.",
		"can't seem to keep still, fidgeting with a strap, a pocket, the strap again.",
	},
	["muse.w11.voices.083"] = {
		"bows {g:his|her} head for a moment, as if for someone who isn't there.",
		"lowers {g:his|her} eyes and stands a moment in a silence that seems to belong to someone else.",
	},
	["muse.w11.voices.084"] = {
		"rests {g:his|her} chin on a fist and gazes at nothing, deep in some argument with {g:himself|herself}.",
		"props {g:his|her} chin in one hand and lets {g:his|her} thoughts wander off without {g:him|her}.",
	},
	["muse.w11.voices.115"] = {
		"squints at something in the distance, decides it is not worth the trouble, and looks away.",
		"peers hard at a far point, then shrugs, unconvinced.",
	},
	["muse.w11.voices.116"] = {
		"shrugs to no one, as if conceding a point in an argument nobody else heard.",
		"shrugs, says nothing, and lets whatever it was go.",
	},
	["muse.w11.voices.117"] = {
		"scratches {g:his|her} head and frowns, as if faced with a riddle.",
		"rubs {g:his|her} temples with two fingers, slowly, the way people do when a thought won't settle.",
	},
	["muse.w11.voices.118"] = {
		"hums something low and wordless that rises and falls like a rocking cradle.",
		"keeps up a low, tuneless drone, the sort of sound that keeps a person company.",
	},
	["muse.w11.voices.119"] = {
		"balances a coin on the back of one finger, and watches it tip off into {g:his|her} palm.",
		"spins a coin on {g:his|her} palm and watches it wobble down to stillness.",
	},
	["muse.w11.voices.120"] = {
		"blinks slowly, like someone surfacing from a daydream.",
		"starts slightly, as if waking from a thought, and glances round to see whether anyone noticed.",
	},
	["muse.w11.voices.121"] = {
		"rubs {g:his|her} eyes hard with the heels of {g:his|her} hands, then blinks the world back into focus.",
		"pinches the bridge of {g:his|her} nose and stays like that for a long moment.",
	},
	["muse.w11.voices.122"] = {
		"sits down heavily, elbows on {g:his|her} knees, and lets {g:his|her} head hang for a while.",
		"drops onto the nearest flat surface and stays there, hands dangling between {g:his|her} knees.",
		"settles down with a grunt and gives every muscle permission to stop.",
	},
	["muse.w11.voices.123"] = {
		"wraps a strip of cloth around {g:his|her} knuckles, tight, and tests the grip.",
		"rewinds the worn binding on {g:his|her} weapon's grip with slow care.",
	},
	["muse.w11.voices.124"] = {
		"gives {g:his|her} gear a quick once-over: all there, all fastened, all filthy.",
		"takes a quick look down at {g:himself|herself}, and finds everything present, if not respectable.",
	},
	["muse.w11.voices.125"] = {
		"smiles crookedly, as at a joke the world has made at {g:his|her} expense.",
		"lets out a short, rueful laugh and shakes {g:his|her} head.",
	},
	["muse.w11.voices.126"] = {
		"glares at the way ahead as though it owed {g:him|her} money.",
		"gives the path in front a long, unfriendly look.",
	},
	["muse.w11.voices.127"] = {
		"draws a slow line in the air with one finger, tracing some route only {g:he|she} can see.",
		"points vaguely in one direction, then another, then lowers {g:his|her} hand, undecided.",
	},
	["muse.w11.voices.128"] = {
		"kicks a pebble ahead and follows it for a few steps, like a game played alone.",
		"nudges a small stone along with the toe of a boot, absently.",
	},
	["muse.w11.voices.129"] = {
		"nods slowly, agreeing with some inner voice, then shakes {g:his|her} head, disagreeing with it again.",
		"argues something out in silence, eyebrows rising and falling, and seems to lose.",
	},
	["muse.w11.voices.130"] = {
		"straightens a crooked strap, then the one beside it, then all of them, in a sudden fit of order.",
		"tidies {g:himself|herself} up with brisk, efficient movements, as though an inspection were imminent.",
	},
	["muse.w11.voices.131"] = {
		"stands very still for a moment, jaw tight, waiting for something inside to settle.",
		"closes {g:his|her} eyes briefly, and opens them again on a face set harder than before.",
	},
	["muse.w11.voices.132"] = {
		"grins suddenly, wide and unrepentant, at something nobody else can see.",
		"breaks into a grin, the kind that means trouble for someone.",
	},
	["muse.w11.voices.133"] = {
		"stamps one foot, then the other, settling into {g:his|her} boots.",
		"rocks from heel to toe and back again, settling {g:his|her} weight.",
	},
	["muse.w11.voices.134"] = {
		"raises an imaginary cup to no one, and drinks to it.",
		"makes a small toast with an empty hand, to whoever might be watching.",
	},
	["muse.w11.voices.141"] = {
		"pauses, as if a name had come to the tip of the tongue, and lets it go unsaid.",
		"starts to say something, thinks better of it, and closes {g:his|her} mouth again.",
		"opens {g:his|her} mouth to speak to someone not there, and shuts it with a small, crooked smile.",
	},
	["muse.w11.voices.142"] = {
		"tightens {g:his|her} grip on {g:his|her} weapon until the knuckles stand out.",
		"shifts {g:his|her} grip on {g:his|her} weapon, settling it just so.",
		"hefts {g:his|her} weapon, frowns at the balance, and shifts {g:his|her} hold an inch.",
	},
	["muse.w11.voices.143"] = {
		"lifts a hand in greeting to no one in particular, just in case.",
		"nods politely at nothing, the way one does to a stranger on a road.",
		"offers a small wave in no particular direction, and looks faintly embarrassed.",
	},
	["muse.w11.voices.144"] = {
		"lets {g:his|her} shoulders slump, then hauls them back up by force of will.",
		"sags for a moment, then catches {g:himself|herself} and straightens.",
		"droops visibly, notices, and corrects it with an effort.",
	},
	["muse.w11.wonder.007"] = {
		"rubs {g:his|her} fingertips together, as if testing the air for some faint charge.",
		"lifts a hand as if to feel which way something invisible is blowing, then lets it fall.",
		"tilts {g:his|her} head, frowning, like someone who has just heard a note nobody played.",
	},
	["muse.w11.wonder.032"] = {
		"stops to let a beetle finish crossing in front of {g:him|her}, with great patience.",
		"follows the progress of some small crawling thing with a look of real interest, then steps carefully around it.",
		"crouches to watch a tiny creature go about its business, and seems in no hurry to go about {g:his|her} own.",
	},
	["muse.w11.wonder.041"] = {
		"glances over {g:his|her} shoulder at nothing, then laughs at {g:himself|herself}, quietly.",
		"starts at some small sound, then shakes {g:his|her} head with a rueful half smile.",
	},
	["muse.w11.wonder.052"] = {
		"squares {g:his|her} shoulders like someone about to wade into icy water, and goes on.",
		"sets {g:his|her} jaw, gives one short nod to nobody, and steps forward.",
		"pauses on the edge of something only {g:he|she} can see, then makes up {g:his|her} mind.",
	},
	["muse.w11.wonder.067"] = {
		"flips a coin, catches it, and puts it away without looking at which side came up.",
		"spins a coin on the back of {g:his|her} knuckles, watching it with the air of someone asking it a question.",
		"tosses a coin, glances at the result, and shrugs as though it had only confirmed something.",
	},
	["muse.w11.wonder.068"] = {
		"pauses, lips moving silently over a few words, then goes on as if nothing happened.",
		"bows {g:his|her} head for the length of a few quiet words, and lifts it again without explanation.",
	},
	["muse.w11.wonder.069"] = {
		"picks a burr off {g:his|her} sleeve, studies its tiny hooks with interest, and flicks it away.",
		"pulls a stray seed from a fold of cloth, turns it in the light, and tucks it away instead of throwing it.",
	},
	["muse.w11.wonder.070"] = {
		"watches a mote of dust turn slowly in the air, as if it were the most interesting thing in the world.",
		"follows something tiny drifting through the air with {g:his|her} eyes until it is gone.",
	},
	["muse.w11.wonder.082"] = {
		"holds out an open palm as though inviting something small and winged to land, and smiles when nothing does.",
		"offers a flat hand to the air, very still, the way one waits for a shy creature to come closer.",
		"keeps one hand open and motionless for a while, patient as a branch, then lowers it with a small shrug.",
	},
	["muse.w11.wonder.083"] = {
		"studies the lines of {g:his|her} own palm for a long moment, as if they might have changed.",
		"turns {g:his|her} hand over and back, reading the creases as though someone had written there in the meantime.",
	},
	["muse.w11.wonder.084"] = {
		"knocks twice on {g:his|her} own pack, quick and furtive, the way people do for luck.",
		"taps a knuckle three times against a buckle, then glances round as if hoping nobody saw.",
		"crosses two fingers behind {g:his|her} back, very discreetly, as if luck were watching.",
	},
	["muse.w11.wonder.085"] = {
		"lifts {g:his|her} eyes for a moment to nothing in particular, with the look of someone asking a question.",
		"raises {g:his|her} gaze briefly, as though checking whether someone up there were paying attention.",
	},
	["muse.w11.wonder.086"] = {
		"draws a small circle in the air with one finger, absently, then seems to notice and stops.",
		"traces some idle shape in the air with a fingertip, and lets it go unfinished.",
	},
	["muse.w11.wonder.087"] = {
		"goes still, as if someone had spoken {g:his|her} name from very far off, then shakes the feeling away.",
		"stops short and turns {g:his|her} head toward a sound that is no longer there.",
		"freezes for half a moment, listening to the quiet as though it had just said something.",
	},
	["muse.w11.wonder.088"] = {
		"rests the flat of one hand on the ground for a moment, as if checking that it is still there.",
		"crouches and presses a palm to the ground beneath {g:him|her}, head bowed, as though listening through it.",
	},
	["muse.w11.wonder.089"] = {
		"cups something tiny in both hands, peers at it closely, then opens them and lets it go.",
		"lifts some small crawling creature out of harm's way and sets it down with surprising care.",
	},
	["muse.w11.wonder.090"] = {
		"mouths a slow count to three, and on three, moves.",
		"nods once to {g:himself|herself}, the small private nod of a decision that will not be revisited.",
	},
	["muse.w11.wonder.091"] = {
		"frowns at {g:his|her} own shadow as though it had just done something it shouldn't.",
		"glances down at {g:his|her} shadow, then away, with the air of someone keeping an eye on a doubtful companion.",
	},
	["muse.w11.wonder.092"] = {
		"makes a small, wry bow to no one in particular, as if thanking luck for the last stretch.",
		"tips an imaginary hat to the world at large, for reasons {g:he|she} keeps to {g:himself|herself}.",
	},
	["muse.w12.coin.013"] = {
		"holds {g:his|her} purse up to one ear and shakes it gently, listening like a healer to a weak chest.",
		"gives {g:his|her} purse a little shake beside one ear, and the faint answer does not seem to reassure {g:him|her}.",
	},
	["muse.w12.coin.032"] = {
		"splits a handful of coins into two small heaps, what must be spent and what might be saved, and the second heap loses every argument.",
		"sorts {g:his|her} coins into one pile for needs and one for hopes, then quietly slides most of the hopes across.",
	},
	["muse.w12.coin.051"] = {
		"rubs a tarnished coin against {g:his|her} sleeve until a worn face shows through, and studies it as if trying to place it.",
		"polishes a dull coin on {g:his|her} cuff, squinting at whatever was once stamped there.",
	},
	["muse.w12.coin.052"] = {
		"reties the strings of {g:his|her} purse with a double knot, then a third, as if the coins inside had been plotting something.",
		"pulls the cord of {g:his|her} purse tighter than it needs and fastens it with a stubborn knot, plainly distrusting the contents.",
	},
	["muse.w12.coin.053"] = {
		"holds one small thing in each hand, weighing them against each other with the grave face of someone deciding which to sell.",
		"turns a trinket over, then another, plainly working out which of the two a merchant would pay more for, and which {g:he|she} would miss less.",
	},
	["muse.w12.coin.054"] = {
		"looks from a worn boot to {g:his|her} purse and back, as if the two were haggling and neither would give way.",
		"glances at a split seam, then at the purse at {g:his|her} belt, and seems to referee a quarrel between them.",
	},
	["muse.w12.coin.055"] = {
		"smooths out a crumpled scrap of paper with a sum written on it, reads it, and folds it away with a long face.",
		"unfolds a small note with a figure scrawled across it, sighs at the figure, and folds it smaller, as if that might shrink it.",
	},
	["muse.w12.coin.056"] = {
		"turns out a pocket, finds a lone copper caught in the seam, and greets it like an old acquaintance.",
		"digs a stray coin out of the corner of a pocket and looks at it with real affection, as though it had come back of its own accord.",
	},
	["muse.w12.coin.057"] = {
		"closes {g:his|her} fist around the last few coins and holds it a moment, the way one might hold a small bird.",
		"folds {g:his|her} fingers over a few remaining coins and keeps the hand still for a while, careful, as if they could fly off.",
	},
	["muse.w12.coin.058"] = {
		"draws a quick column of figures in the air with one finger, adds them up, and frowns at the total hanging there.",
		"writes a sum on nothing with a fingertip, carries the one, and glares at the invisible answer.",
	},
	["muse.w12.coin.059"] = {
		"puts {g:his|her} purse away with the firm, final gesture of someone who has just said no to something tempting.",
		"tucks the purse back at {g:his|her} belt with a decisive pat, the matter of some small luxury plainly closed.",
	},
	["muse.w12.coin.060"] = {
		"stares at a single coin in {g:his|her} palm for a long moment, as if the coin were the one deciding something.",
		"looks down at one coin resting in {g:his|her} open hand, very still, like someone waiting for it to give an opinion.",
	},
	["muse.w12.coin.061"] = {
		"glances about with lips moving, pricing everything in sight out of sheer habit, and arrives at a total {g:he|she} plainly dislikes.",
		"runs an appraising eye over everything nearby, as merchants do, and seems unimpressed by the sum.",
	},
	["muse.w12.coin.062"] = {
		"grins briefly at nothing, with the look of someone remembering a bargain that went very well.",
		"chuckles to {g:himself|herself}, quietly pleased, like someone who got a fair price and a little more.",
	},
	["muse.w12.craft.004"] = {
		"lays a few small tools out in a neat row, uses each in turn, and puts them back in the order they came out.",
		"sets out a modest kit of odds and ends, works through it piece by piece, and packs it away exactly as it was.",
	},
	["muse.w12.craft.010"] = {
		"works a stubborn knot loose with a fingernail, patient as someone with nowhere else to be.",
		"teases apart a knot pulled far too tight, strand by strand, without once losing {g:his|her} temper.",
	},
	["muse.w12.craft.015"] = {
		"tries to thread a needle, misses, squints, misses once more, and finally succeeds with an air of having meant it all along.",
		"jabs a thread at the eye of a needle several times, mutters something unkind, and gets it through on the next go.",
	},
	["muse.w12.craft.024"] = {
		"rubs a little grease into a stiff buckle until it moves without a sound.",
		"works a dab of grease into a squeaking clasp, testing it open and shut until it falls silent.",
	},
	["muse.w12.craft.032"] = {
		"tugs at each strap in turn, firmly, as though asking every one of them a question.",
		"runs a hand down the line of buckles, testing each with a short pull before moving on.",
	},
	["muse.w12.craft.040"] = {
		"holds a freshly mended strap up for inspection, turns it this way and that, and gives a small nod of approval.",
		"finishes a repair, gives it a hard tug, and looks quietly pleased when it holds.",
	},
	["muse.w12.craft.044"] = {
		"empties out a pouch, frowns at a tangle of string, wire and thread, and spends a long moment unpicking it.",
		"pulls a hopeless snarl of cord from a pocket and sets about untangling it with grim determination.",
	},
	["muse.w12.craft.051"] = {
		"turns a small worn tool over in {g:his|her} fingers, thumb resting in the hollow that other thumbs wore into it long ago.",
		"studies the smooth dip in the handle of an old tool, and fits {g:his|her} own thumb into it.",
	},
	["muse.w12.craft.058"] = {
		"bites off the end of a thread, ties it off, and sits for a moment looking at nothing in particular.",
		"finishes the last stitch, snaps the thread with {g:his|her} teeth, and lets the work rest across {g:his|her} knees.",
	},
	["muse.w12.craft.064"] = {
		"notices a fraying end on a strap and pinches it between finger and thumb, as if making a note to deal with it.",
		"spots a frayed edge on {g:his|her} gear, frowns, and tucks it out of sight for now.",
	},
	["muse.w12.craft.069"] = {
		"re-ties a loose lace with quick, practiced fingers, without even looking down.",
		"bends to fix a slipping lace and is upright before the knot has quite settled.",
	},
	["muse.w12.craft.075"] = {
		"repacks {g:his|her} bag with great care, steps back, and finds one small item still lying on the ground.",
		"fits the last thing into the pack with a satisfied pat, then notices something else that was supposed to go in first.",
	},
	["muse.w12.craft.080"] = {
		"smooths a patch flat with the palm of {g:his|her} hand, slowly, the way one might settle a sleeping animal.",
		"presses a fresh patch down with {g:his|her} palm and holds it there a moment longer than it needs.",
	},
	["muse.w12.craft.087"] = {
		"glares at a buckle that has just come undone, as if it had said something rude.",
		"looks down at a strap hanging loose and gives it the long, flat stare of an unimpressed sergeant.",
	},
	["muse.w12.doubt.013"] = {
		"takes a step, stops, and looks back the way {g:he|she} came as if something there had asked a question.",
		"half turns to go back, thinks better of it, and then thinks better of that.",
	},
	["muse.w12.doubt.019"] = {
		"lifts a hand as if to raise an objection to something, holds it there, and slowly lowers it.",
		"starts to say something, weighs it, and swallows it instead.",
	},
	["muse.w12.doubt.027"] = {
		"rubs the back of {g:his|her} neck with the sheepish air of someone conceding a point to nobody in particular.",
		"winces at some private thought, mutters 'fair enough' to no one, and lets it go.",
	},
	["muse.w12.doubt.039"] = {
		"sits very still, turning over something in {g:his|her} mind that will clearly not be settled quickly.",
		"frowns at the ground for a long moment, like someone rereading a verdict passed on {g:himself|herself}.",
	},
	["muse.w12.doubt.046"] = {
		"takes a few steps one way, stops, and turns around with the air of someone overruled by {g:himself|herself}.",
		"starts off in one direction, hesitates, and changes course with a small, resigned shake of the head.",
	},
	["muse.w12.doubt.054"] = {
		"gives a short, rueful laugh, as if {g:he|she} had just caught {g:himself|herself} in a small lie.",
		"shakes {g:his|her} head slowly at some private foolishness, half amused and half not.",
	},
	["muse.w12.doubt.063"] = {
		"chews at the inside of {g:his|her} cheek, plainly arguing both sides of something and winning neither.",
		"turns {g:his|her} hands palm up, then palm down, like a scale that will not settle.",
	},
	["muse.w12.doubt.073"] = {
		"goes back a few steps to set right some small thing left askew, then carries on with a lighter step.",
		"stops, retraces a pace or two to put something where it belongs, and only then moves on.",
	},
	["muse.w12.doubt.081"] = {
		"counts on {g:his|her} fingers, pros on one hand and cons on the other, and frowns at the result.",
		"holds up one hand, then the other, weighing two things that aren't there, and sighs at the tie.",
	},
	["muse.w12.doubt.089"] = {
		"raises a finger to make a point, thinks better of it halfway, and turns the gesture into scratching an ear.",
		"draws {g:himself|herself} up to argue, then deflates, conceding with a shrug to someone who isn't there.",
	},
	["muse.w12.doubt.094"] = {
		"picks up a pebble, weighs it in {g:his|her} palm as though it were a question, and sets it down exactly where it was.",
		"turns a pebble over in {g:his|her} fingers, as if one side said yes and the other no, and pockets it without deciding.",
	},
	["muse.w12.doubt.095"] = {
		"flinches at a thought that seems to have arrived uninvited, lets it stay a moment, and then sends it on its way.",
		"goes quiet with the uncomfortable patience of someone listening to {g:his|her} own conscience.",
	},
	["muse.w12.doubt.096"] = {
		"draws a line in the dirt with the toe of a boot, studies it, and steps over it with a shrug.",
		"scuffs a line on the ground with one boot, looks at it a long time, and finally crosses it.",
	},
	["muse.w12.doubt.097"] = {
		"unclenches {g:his|her} fists one finger after another, as if letting go of something that was never worth the grip.",
		"slowly opens {g:his|her} hands, the way one drops an argument nobody won.",
	},
	["muse.w12.humor.092"] = {
		"trips over nothing at all, turns to inspect the nothing, and walks on with great dignity.",
		"stumbles on perfectly flat ground and gives the spot a long, accusing look.",
	},
	["muse.w12.humor.093"] = {
		"swats at a fly, misses, and turns the movement into a stretch, as if that had been the plan.",
		"waves off some buzzing pest, then another, and finally concedes the field.",
	},
	["muse.w12.humor.094"] = {
		"unhooks a thorn from {g:his|her} sleeve, studies it, and flicks it away like a servant dismissed.",
		"picks a burr off one sleeve, finds it stuck to the other hand, and spends a while losing to it.",
	},
	["muse.w12.humor.095"] = {
		"tests the ground ahead with one toe, the way people test a bridge that has lied to them before.",
		"presses a boot cautiously onto the next patch of ground, as if it might not be there.",
	},
	["muse.w12.humor.096"] = {
		"bows gravely to the ground, then sits down on it with full ceremony.",
		"sits down with the slow solemnity of someone accepting a throne, though the throne is only bare ground.",
	},
	["muse.w12.humor.097"] = {
		"practices a stern, heroic expression, holds it a moment, and lets it collapse into a grin.",
		"tries on a noble frown, decides it doesn't fit, and puts it away.",
	},
	["muse.w12.humor.098"] = {
		"steps on something that squelches, freezes, and decides not to look down.",
		"feels something give wetly underfoot, and walks on with eyes fixed firmly ahead.",
	},
	["muse.w12.humor.099"] = {
		"jumps lightly over nothing at all, lands, and looks around to see whether anyone noticed.",
		"gives a small hop in mid-stride for no reason, and carries on pretending it never happened.",
	},
	["muse.w12.humor.100"] = {
		"salutes a passing beetle with complete seriousness.",
		"steps carefully around a small crawling thing, with the courtesy due to a fellow traveler.",
	},
	["muse.w12.humor.101"] = {
		"announces {g:his|her} own arrival with a small fanfare, hummed for nobody.",
		"hums a brief, pompous fanfare to {g:himself|herself}, then looks around as though expecting applause.",
	},
	["muse.w12.humor.102"] = {
		"leans casually against something, which shifts, and recovers with as much dignity as can be found at short notice.",
		"props an elbow on what turns out to be nothing, and turns the lurch into a thoughtful stroll.",
	},
	["muse.w12.humor.103"] = {
		"glares at a small stone underfoot as if it had been placed there on purpose, then steps over it with enormous dignity.",
		"regards a small obstacle in {g:his|her} way with deep suspicion, then goes the long way round it.",
	},
	["muse.w12.humor.104"] = {
		"mutters 'never again' to nobody, in the tone of someone who has said it often.",
		"shakes {g:his|her} head slowly and mouths the words 'never again', without much conviction.",
	},
	["muse.w12.hunger.004"] = {
		"peels an apple in one long unbroken curl, and looks faintly proud when it reaches the end.",
		"turns an apple slowly in {g:his|her} fingers, working the peel off in a single ribbon.",
		"takes great care over peeling a piece of fruit, as if the whole day depended on the peel staying in one piece.",
	},
	["muse.w12.hunger.026"] = {
		"brushes a scatter of crumbs off {g:his|her} front, finds more in a fold of {g:his|her} clothes, and gives up.",
		"shakes crumbs out of one sleeve, then the other, with the air of someone who has stopped asking how they got there.",
	},
	["muse.w12.hunger.040"] = {
		"scatters a few crumbs on the ground, an offering to whatever small creature might want them.",
		"drops the last crumbs of {g:his|her} meal for whatever small mouths might be watching.",
	},
	["muse.w12.hunger.062"] = {
		"finishes eating and licks {g:his|her} fingers clean, one by one, without the slightest shame.",
		"wipes {g:his|her} fingers on a sleeve after the last bite, glances around, and then licks them clean anyway.",
	},
	["muse.w12.hunger.077"] = {
		"tests a hot drink with the very tip of {g:his|her} tongue, winces, and sets it down to wait.",
		"sips something far too hot, puts it aside with a look of betrayal, and waits.",
	},
	["muse.w12.hunger.078"] = {
		"pulls the stopper from a waterskin, drinks, and closes it again with care, as if the water were precious.",
		"takes a long drink of water, then a second, smaller one, and puts the rest away for later.",
	},
	["muse.w12.hunger.079"] = {
		"shakes the waterskin beside {g:his|her} ear, listening to how much is left.",
		"tilts the waterskin, judges its weight, and decides to wait a little before drinking.",
	},
	["muse.w12.hunger.080"] = {
		"checks what's left to eat, divides it in {g:his|her} head into meals, and comes up one short.",
		"unwraps the last of the bread, looks at it for a while, and wraps it up again for a worse moment.",
	},
	["muse.w12.hunger.081"] = {
		"breaks a piece of cheese in two and studies the inside, as though it might hold a secret.",
		"cuts a sliver of cheese, tastes it slowly, and nods as if it had answered a question well.",
	},
	["muse.w12.hunger.082"] = {
		"eats slowly, eyes half closed, as if the plainest food deserved {g:his|her} full attention.",
		"chews each mouthful properly, unhurried, giving the meal the attention of a guest at a good table.",
	},
	["muse.w12.hunger.083"] = {
		"wipes the last of a meal from the bowl with a crust and leaves the wood shining.",
		"runs a crust of bread around the inside of the bowl until there's nothing left to argue about.",
	},
	["muse.w12.hunger.084"] = {
		"pops a berry into {g:his|her} mouth, makes a face at the sourness, and reaches for another.",
		"eats a handful of something small and sour, wincing at each one and stopping at none.",
	},
	["muse.w12.hunger.085"] = {
		"sniffs the air hopefully, as if supper might be somewhere close, and is disappointed.",
		"lifts {g:his|her} head and sniffs, the way hungry people do when they imagine they smell bread.",
	},
	["muse.w12.rest.010"] = {
		"stifles a yawn behind one fist, then a second, and gives up on dignity for the third.",
		"tries to hide a yawn, fails, and lets the next one out in full.",
	},
	["muse.w12.rest.011"] = {
		"blinks slowly, the long heavy blink of someone losing a quiet argument with sleep, then forces {g:his|her} eyes wide.",
		"lets {g:his|her} eyelids droop, catches them halfway, and hauls them up with visible effort.",
		"keeps {g:his|her} eyes open by sheer stubbornness, though they plainly have other plans.",
	},
	["muse.w12.rest.021"] = {
		"sits cross-legged, hands loose on {g:his|her} knees, and does absolutely nothing with great care.",
		"settles down on the ground and stays there, doing nothing at all, and doing it thoroughly.",
	},
	["muse.w12.rest.029"] = {
		"nods off for a moment where {g:he|she} sits, chin dipping, then jerks upright and looks around as if nothing happened.",
		"dozes off briefly, head sagging forward, and wakes with a start and a very innocent expression.",
	},
	["muse.w12.rest.037"] = {
		"lets {g:his|her} eyes close and listens to whatever is happening far away, as though it were being told for {g:his|her} benefit.",
		"shuts {g:his|her} eyes for a while and simply listens, face easing as the distant noises sort themselves out.",
	},
	["muse.w12.rest.045"] = {
		"stretches both arms high overhead until something pops, then lets them fall with a contented grunt.",
		"reaches up in a long, shameless stretch, holds it, and lets go all at once.",
		"stretches until every joint has had its say, and comes out of it looking two fingers taller.",
	},
	["muse.w12.rest.055"] = {
		"shifts {g:his|her} weight onto one leg and settles into the patient slouch of someone who expects to wait a while.",
		"props {g:himself|herself} against the nearest solid thing and waits, arms folded, in no particular hurry.",
		"leans on whatever is handy, crosses one ankle over the other, and gives every sign of being prepared to wait all day.",
	},
	["muse.w12.rest.063"] = {
		"lies down flat on {g:his|her} back, arms spread wide, and stays there as though the ground had asked for company.",
		"stretches out full length on the ground and lies perfectly still, eyes half closed, a picture of deliberate laziness.",
	},
	["muse.w12.rest.069"] = {
		"lays out three pebbles and plays some game against {g:himself|herself} with them, and seems to be losing.",
		"invents a small game with whatever lies within reach and plays it with complete seriousness until it stops being interesting.",
	},
	["muse.w12.rest.075"] = {
		"props {g:his|her} feet up on the nearest thing that will hold them and sighs like someone who has finally been understood.",
		"finds something to rest {g:his|her} feet on and puts them there with enormous satisfaction.",
	},
	["muse.w12.rest.084"] = {
		"leans back on {g:his|her} hands and watches the world go about its business, with no intention whatsoever of joining in.",
		"watches whatever moves nearby with the mild, unhurried interest of someone who has nowhere to be.",
	},
	["muse.w12.rest.089"] = {
		"settles into an attitude of profound idleness, then glances around as if daring anyone to object.",
		"makes {g:himself|herself} comfortable with the air of someone who intends to stay that way, whatever the world has planned.",
	},
	["muse.w12.sayings.106"] = {
		"murmurs half of a dwarven saying about stone and patience, loses the end of it, and shrugs.",
		"mutters a few words of some dwarven proverb, something about stone and waiting, and can't seem to recall how it ends.",
	},
	["muse.w12.sayings.107"] = {
		"repeats a goblin trader's saying quietly, counting on {g:his|her} fingers as if checking whether the arithmetic holds.",
		"says a goblin proverb half aloud, something about profit and patience, then frowns as though doing the sums.",
	},
	["muse.w12.sayings.108"] = {
		"nods slowly to {g:himself|herself}, turning over some tauren saying about the earth, and seems to find it heavier than expected.",
		"goes quiet over a half-remembered tauren proverb, lips moving on the words, and gives a small, slow nod.",
	},
	["muse.w12.sayings.109"] = {
		"snorts at some sailors' saying that has surfaced from nowhere, the sort that's only funny after a long voyage.",
		"laughs once, low, at a sailors' proverb come back from who knows where, and doesn't explain it to anyone.",
	},
	["muse.w12.sayings.110"] = {
		"mouths a troll saying about patience, very slowly, as if the slowness were part of it.",
		"repeats a troll proverb about waiting, unhurried, as though rushing it would spoil the point.",
	},
	["muse.w12.sayings.111"] = {
		"squares {g:his|her} shoulders at the memory of some orcish saying about honor, as if it had been addressed to {g:him|her} personally.",
		"straightens at an orc proverb about honor that seems to have come to mind, and looks faintly challenged by it.",
	},
	["muse.w12.sayings.112"] = {
		"recalls some kaldorei saying about how long a forest remembers, and moves on a little more carefully.",
		"seems to remember a kaldorei proverb about the long memory of trees, and goes on a touch more gently.",
	},
	["weather.clear.landmark.w38.top.001"] = {
		"takes in {landmark} from one end to the other; for once there's nothing in the air to hide any of it.",
		"stops to look at {landmark}, every outline as sharp in the clear air as if it had been drawn with a pen.",
	},
	["weather.clear.subzone_enter.w38.top.001"] = {
		"{subzone}. With the air this clear, I'll have no excuse if I lose my way.",
		"So that's {subzone}. Clear weather is honest: it shows the cracks along with everything else.",
	},
	["mood.coast.muse.w39.city.001"] = {
		"The sea has been saying the same thing since before anybody was listening. I've known people like that, and married none of them.",
		"I could live on a coast, I think. I'd complain about the salt, and I'd tell visitors I never notice it.",
	},
	["mood.deep.subzone_enter.w39.city.001"] = {
		"{subzone}. Whoever named this was down here, as deep as we are, and still took the trouble.",
		"I say {subzone} in my head twice, so I'll have something to call it when I'm telling this above.",
	},
	["mood.mountain.landmark.w39.city.001"] = {
		"comes up to {landmark} at a slow, even pace, as one comes before someone older.",
		"stops just short of {landmark}, gets {g:his|her} balance, and only then looks up.",
	},
	["mood.mountain.muse.w39.city.001"] = {
		"Mountain people give directions by what's above and what's below. I've tried to think about my life that way, and it's no clearer.",
		"It's hard to carry a grudge up here. They're heavy, and most of mine were packed by other people.",
	},
	["mood.mountain.muse.w39.city.002"] = {
		"Ask anyone in the mountains how far it is, and they'll tell you it's just over there. They're not lying. They simply don't like you.",
		"I've decided this counts as flat. Please don't argue, I need it.",
	},
	["mood.mountain.subzone_enter.w39.city.001"] = {
		"{subzone}. It sounds like a name somebody shouted across a valley until it stuck.",
		"So here's {subzone}. People up here don't waste a name on ground that can't be stood on. I'm reassured, a little.",
	},
	["mood.plains.landmark.w39.city.001"] = {
		"{landmark}! I've been able to see it for so long that I feel we've already met.",
		"On the plains a place doesn't surprise you. It waits. Well, {landmark}, here I am.",
	},
	["mood.plains.muse.w39.city.001"] = {
		"Out on the plains you can watch an argument coming for an hour. It gives you time to lose it properly.",
		"So much country, and I still manage to walk into the one person I owe money.",
	},
	["mood.ruin.muse.w39.city.001"] = {
		"In a ruined country I always end up finding one tidy corner, and wondering who's keeping it, and for whom.",
		"What did they argue about, the last week? Something silly, I hope. A borrowed pot.",
	},
	["time.night.muse.w39.city.001"] = {
		"At night I'm a much better speaker. Whole quarrels, won years too late, and no one there to concede.",
		"Things I said to people years ago come round at night, quite politely, and ask whether I meant them.",
	},
	["weather.rain.muse.w39.city.001"] = {
		"Rain finds the one gap in a cloak that the tailor swore wasn't there. I'd like to hire the rain, and dismiss the tailor.",
		"There's a drop that goes down the back of the neck and takes its time. I've stopped fighting it. We have an understanding.",
	},
}, "base_exploration")
