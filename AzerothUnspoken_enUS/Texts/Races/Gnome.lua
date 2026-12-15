-- Base texts in English, ADR 0063: the lines of the gnome only (a rule that asks exactly this race and no class). One
-- source per pack, context "race:gnome": built at login only for a character of this race, let go otherwise (LANG-2).
-- The rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("race:gnome", "enUS", "base_combat", [==[
	["battle.gnome.01"] = {
		"Calculating the odds... no, better not to know. Charge!",
		"Interesting theory: if I run fast enough, it can't hit me. Let's test it!",
	},
	["victory.gnome.01"] = {
		"Exactly as calculated! More or less. Mostly less.",
		"Note: direct approach effective, but loud. Very loud.",
	},
	["race.gnome.battle.001"] = {
		"For Gnomeregan! And for the right to finish my lunch!",
		"Gnomeregan isn't lost while one gnome still fights for it!",
		"Remember Gnomeregan! Then stop remembering and duck!",
	},
	["race.gnome.battle.002"] = {
		"Size, speed, reach. Probably twice my weight. Fine. Weight is just a number.",
		"Angles, distance, the gap under its guard. Small people see the parts big people forget.",
		"Calm. Think. Every machine has a loose bolt somewhere, and so does every brute.",
	},
	["race.gnome.battle.003"] = {
		"darts sideways with a quick, hopping step: a small target, and far too fast to be an easy one.",
		"squares {g:his|her} narrow shoulders and glares upward with the full fury of a much larger person.",
		"bounces once on {g:his|her} toes, like a spring wound to the very last notch.",
	},
	["race.gnome.lowhp.001"] = {
		"Critical damage. Reroute everything to the legs. Or the arms. Somewhere useful!",
		"Structural integrity: alarming. Keep going anyway; there's no spare.",
		"Warning lights everywhere. Ignore the ones you can't fix.",
	},
	["race.gnome.lowhp.002"] = {
		"I'm fine! Mostly! Somebody, anybody, a hand, please!",
		"This was not in the plans. I would like to revise the plans!",
	},
	["race.gnome.threat.001"] = {
		"I know exactly which bits of you are load-bearing. Back off.",
		"Careful. Small doesn't mean harmless; ask anything that ever tried to step on me.",
	},
	["race.gnome.victory.001"] = {
		"Hypothesis confirmed! Mostly by hitting it until it stopped.",
		"Excellent field data. Very excellent. Somebody hold my notes, my hands are shaking.",
		"And that, ladies and gentlemen, is applied science.",
	},
	["race.gnome.victory.002"] = {
		"One less thing between us and the way home. It's a long list, but it's getting shorter.",
		"For Gnomeregan. Quietly, so nobody asks why my voice cracked.",
		"Small wins add up. That's how you build anything, cities included.",
	},
	["race.gnome.victory.003"] = {
		"The bigger they are, the more satisfying the math.",
		"Leverage, timing, and a pinch of malice. The three pillars of gnomish engineering.",
	},
	["race.gnome.battle.w09.001"] = {
		"For Tinker Town, and every gnome who walked out of the dark!",
		"Gnomeregan's exiles fight too! Come and find out how!",
		"For the High Tinker! Mind your shins!",
	},
	["race.gnome.battle.w09.002"] = {
		"You're very large. That just means more of you to hit.",
		"Big, slow and in my way. Two of those I can fix.",
		"My, you're tall. Tall things fall farther, you know.",
	},
	["race.gnome.battle.w09.003"] = {
		"Breathe, measure, move. Panic is only a calculation done too fast.",
		"Slow the thinking down, speed the feet up. That's the whole trick.",
		"Measure first. Fear can have whatever's left over.",
	},
	["race.gnome.battle.w09.004"] = {
		"ducks under the first swing with an inch to spare, which for a gnome is a generous margin.",
		"scampers into a gap no taller fighter would ever fit through.",
	},
	["race.gnome.battle.w09.005"] = {
		"Excellent! A practical test! I do love a practical test!",
		"Field trial number one, commencing now!",
	},
	["race.gnome.battle.w09.006"] = {
		"The survivors say the troggs came up from below without warning. This one at least had the manners to show itself.",
		"Gnomeregan fell to things that crawled up out of the deep. Whatever this is, it's standing in plain sight. Good.",
	},
	["race.gnome.battle.w09.007"] = {
		"Go on, underestimate me. Everybody does, once.",
		"Look down here. Yes, here. That's the last mistake you get to make.",
	},
	["race.gnome.battle.w09.008"] = {
		"plants {g:his|her} small boots wide and grins up at the foe, which is the only direction available.",
		"sets {g:his|her} feet, tilts {g:his|her} head all the way back to meet the foe's eyes, and refuses to look impressed.",
	},
	["race.gnome.battle.w09.009"] = {
		"Exits noted: left, right, and straight between its legs. Now let's not need them.",
		"Three ways out, counting the one under it. Gnomes always count the one under it.",
	},
	["race.gnome.battle.w09.010"] = {
		"Mekkatorque's people don't run! We relocate tactically, and today we're not even doing that!",
		"Gnomes don't retreat! We reposition! And right now we're not repositioning!",
	},
	["race.gnome.battle.w09.011"] = {
		"The odds look dreadful. Good. Dreadful odds are where the interesting results live.",
		"Bad numbers on paper. The paper never accounts for a stubborn gnome.",
	},
	["race.gnome.battle.w09.012"] = {
		"I had plans for the next hour. Detailed plans. You weren't in them.",
		"This wasn't on my schedule, and I keep a very thorough schedule.",
	},
	["race.gnome.battle.w09.013"] = {
		"shifts {g:his|her} stance by a careful inch, as if calibrating something delicate.",
		"flexes small fingers once, quick and precise, the way one tests a spring before setting it.",
	},
	["race.gnome.battle.w09.014"] = {
		"Let's be quick about this. I left a perfectly good thought half-finished.",
		"Make it brief, please. I was in the middle of an idea.",
	},
	["race.gnome.battle.w09.015"] = {
		"Fight as if the city were still down there, waiting for us. In a way, it is.",
		"Somewhere beneath the mountains Gnomeregan is still waiting. I'd like to be alive when we go back for it.",
	},
	["race.gnome.battle.w09.016"] = {
		"Ironforge didn't open its doors to us so I could lose to something like this. Focus.",
		"The dwarves gave my people a roof. The least I can do is not get flattened under the open sky.",
	},
	["race.gnome.battle.w09.017"] = {
		"Short, quick and very cross! Your move!",
		"Come on, then! Small and fast beats big and slow!",
		"I'm half your height and twice your nerve! Let's see!",
	},
	["race.gnome.battle.w09.018"] = {
		"Right! Elbows out, head down, brain on!",
		"Here we go! Wits first, everything else second!",
		"All hands to the problem! Well, both of mine!",
	},
	["race.gnome.battle.w09.019"] = {
		"Heart hammering like a loose piston. Fine. Loose pistons still drive the wheel.",
		"Scared. Good. Scared gnomes notice everything, and noticing is half of winning.",
	},
	["race.gnome.battle.w09.020"] = {
		"looks the foe up and down, which takes rather a while, and narrows {g:his|her} eyes at what {g:he|she} finds.",
		"studies the oncoming foe with bright, quick eyes, like a puzzle that has foolishly decided to fight back.",
	},
	["race.gnome.battle.w09.021"] = {
		"Oh, wonderful. Another enormous thing with no sense of personal space.",
		"Must everything out here be twice my size and in a bad mood?",
	},
	["race.gnome.lowhp.w09.001"] = {
		"Damage report: everywhere. Morale: somehow still online.",
		"Every gauge in the red. Well. Red is a cheerful color, at least.",
		"Too many leaks to count. Patch the big one and argue with the rest later.",
	},
	["race.gnome.lowhp.w09.002"] = {
		"Not now! I haven't tried half the things I meant to try!",
		"Absolutely not! I've got a list, and I'm nowhere near the end of it!",
	},
	["race.gnome.lowhp.w09.003"] = {
		"Not here. Gnomeregan has lost enough gnomes already.",
		"No. My people can't spare another one. Get up, think, get out.",
		"We left too many behind under the mountain. I'm not adding myself to that count.",
	},
	["race.gnome.lowhp.w09.004"] = {
		"wobbles, catches {g:himself|herself}, and blinks hard, like a lamp deciding whether to stay lit.",
		"sways on small feet and gives {g:his|her} head a quick shake, as if to knock something loose back into place.",
	},
	["race.gnome.lowhp.w09.005"] = {
		"Small target, getting smaller! Somebody tell me that's a good thing!",
		"I'm a hard target and getting harder! Mostly because there's less of me!",
	},
	["race.gnome.lowhp.w09.006"] = {
		"Think. A slip, a twist, a gap to squeeze through. Gnomes get out of tight places; it's what we do.",
		"There's always a way out for someone small enough to find it. Find it.",
	},
	["race.gnome.lowhp.w09.007"] = {
		"Not yet! I'm seeing Gnomeregan again first!",
		"I'm not done! There's a city under the mountains waiting for me!",
		"You don't get me! Somebody has to take Gnomeregan back, and I've volunteered!",
	},
	["race.gnome.threat.w09.001"] = {
		"Walk away. I'm small, I'm clever, and I have nothing better to do than ruin your day.",
		"Leave now. I'm short on height, not on ideas.",
		"Think carefully. Everything I lack in reach I make up for in spite.",
	},
	["race.gnome.threat.w09.002"] = {
		"The troggs took a whole city from us. You won't take one inch from me.",
		"My people lost Gnomeregan. We've grown very stubborn about losing anything else.",
	},
	["race.gnome.victory.w09.001"] = {
		"And down it goes. Physics remains undefeated.",
		"Gravity did most of that. I'll take the credit anyway.",
	},
	["race.gnome.victory.w09.002"] = {
		"There's the tremble, right on schedule and a full minute late. Nerves were never a gnome's best-calibrated part.",
		"Now the hands shake, once it's safe. Whoever designed nerves never tested them under load.",
	},
	["race.gnome.victory.w09.003"] = {
		"brushes off {g:his|her} sleeves and draws up to {g:his|her} full height, which takes no time at all.",
		"straightens {g:his|her} collar with great dignity, all of it concentrated in a very small person.",
	},
	["race.gnome.victory.w09.004"] = {
		"If only the troggs had gone down this easily. A whole city might still have its lamps lit.",
		"Easy enough, this one. The troggs weren't, and that's why I'm fighting up here instead of living down there.",
	},
	["race.gnome.victory.w09.005"] = {
		"Did you see that? Tell someone tall; they'll be believed.",
		"Somebody saw that, I hope. Tell it to a tall listener; it carries further.",
	},
	["race.gnome.victory.w09.006"] = {
		"Noted: it favored one side and dropped its guard on the turn. The next one goes quicker.",
		"Useful data. It telegraphed every big swing. I'll remember that pattern.",
	},
	["race.gnome.victory.w09.007"] = {
		"Next time, pick on someone your own size. Oh, wait. There isn't anyone my size. Lucky me.",
		"That's what comes of looking down on people. Literally, in this case.",
	},
	["race.gnome.victory.w09.008"] = {
		"peers at the fallen foe with frank scientific interest, then remembers {g:his|her} manners and looks away.",
		"crouches to study how the foe fell, purely for research, and straightens again before anyone can comment.",
	},
	["race.gnome.victory.w09.009"] = {
		"One more fight won. Gnomes are good at small victories; losing a city teaches you to collect them.",
		"A small win. My people have learned to stack those up carefully, like bricks for later.",
	},
	["race.gnome.victory.w09.010"] = {
		"Was that all? I'd prepared at least four more ideas.",
		"Oh. Over already? I had a whole second plan ready.",
	},
	["race.gnome.victory.w09.011"] = {
		"Quiet again. A moment to check what aches, and the rest gets logged for later.",
		"Over. Inventory: everything attached, a few new dents, nothing that won't buff out.",
	},
	["race.gnome.victory.w09.012"] = {
		"Another one for the exiles' tally! Tinker Town will want the number.",
		"Mark that one down for Gnomeregan! We're keeping count.",
	},
	["race.gnome.victory.w09.013"] = {
		"lets out a short, giddy laugh, half relief and half pure delight that the plan actually worked.",
		"gives a tiny hop of triumph, then pretends very hard that it didn't happen.",
	},
	["race.gnome.victory.w09.014"] = {
		"Small bodies break easily. That's why small people learn to think fast. This time the thinking won.",
		"Not much of me to spare in a fight. So I spend wits instead, and there's still plenty left.",
	},
	["race.gnome.victory.w09.015"] = {
		"For the record: outweighed, outreached, and not outwitted.",
		"Let the record show: smaller, lighter, and still the one standing.",
	},
	["race.gnome.victory.w09.016"] = {
		"The dwarves say a gnome in a fight is all elbows. Today the elbows did fine.",
		"Ironforge jokes that gnomes fight like startled clockwork. Startled clockwork just won.",
	},
	["race.gnome.victory.w09.017"] = {
		"Splendid! I'd do a lap of honor, but my legs would like a word first.",
		"Ha! Somebody fetch a crate; this deserves a speech from a proper height.",
	},
	["race.gnome.victory.w09.018"] = {
		"Won. In Tinker Town they'll be fiddling with some machine right now, never knowing. I like that, somehow.",
		"Over. Far off in Ironforge, the exiles go on tinkering and hoping. Fights like this keep the roads open for them.",
	},
	["race.gnome.victory.w09.019"] = {
		"lets {g:his|her} shoulders drop, takes three quick breaths, and checks small hands, arms and knees in a brisk inspection.",
		"pauses to catch {g:his|her} breath, then pats {g:himself|herself} down with care, like a mechanic counting the bolts after a test run.",
		"wipes {g:his|her} brow with the back of a sleeve and gives the fallen foe a short, businesslike nod.",
	},
]==])

NS:RegisterContextTexts("race:gnome", "enUS", "base_spells", [==[
	["race.gnome.attack.001"] = {
		"Applying force at the optimal angle!",
		"Here's a little something I've been working on!",
		"Precision! Well, enthusiasm. Close enough!",
	},
	["race.gnome.buff.001"] = {
		"Boost applied, {target}! Side effects are rare and usually temporary.",
		"There. You're now running at a hundred and ten percent. Try not to overheat.",
	},
	["race.gnome.heal.001"] = {
		"Don't wriggle, {target}, it's only a quick repair. You'll hardly notice the rivets.",
		"Patched! Not factory condition, but you'll run.",
	},
	["race.gnome.attack.w09.001"] = {
		"Measured twice, struck once!",
		"Calibrated, aimed, delivered!",
		"Right on the mark! I checked!",
	},
	["race.gnome.attack.w09.002"] = {
		"Gnomeregan sends this one!",
		"A small gift from the exiles!",
	},
	["race.gnome.attack.w09.003"] = {
		"Low and fast. Big things always forget to look down.",
		"Go for the knees. They're at eye level anyway.",
	},
	["race.gnome.attack.w09.004"] = {
		"darts in, strikes, and is already somewhere else before the foe has finished turning.",
		"lands the blow with a little hop of effort, small and startlingly precise.",
		"slips in under the foe's reach, strikes, and springs back out like a released catch.",
	},
	["race.gnome.buff.w09.001"] = {
		"Systems primed. Whatever comes next meets a gnome at full capacity.",
		"Upgrade installed. Feels nice, like a fresh drop of oil in every joint.",
		"There, settled in. Ready to run.",
	},
	["race.gnome.buff.w09.002"] = {
		"Optimized! Let's go and find something to test it on.",
		"All tuned up. The road can do its worst; I'll be taking notes.",
	},
	["race.gnome.buff.w09.003"] = {
		"rolls {g:his|her} shoulders and gives a short nod, as if something inside had just clicked into place.",
		"flexes small fingers one by one, like a tinker checking every joint of a delicate mechanism.",
		"straightens with a satisfied little hum, ready for whatever is next.",
	},
	["race.gnome.buff.w09.004"] = {
		"Upgrade installed, {target}! No refunds, but also no charge.",
		"There. You're running at better specs now, {target}.",
		"All set! Consider that a free improvement, gnome-certified.",
	},
	["race.gnome.heal.w09.001"] = {
		"Patch and proceed. Field repairs are never pretty, only fast.",
		"Seal the leak, check the pressure, keep going.",
		"Wound closed. Note to self: fewer wounds.",
	},
	["race.gnome.heal.w09.002"] = {
		"Repaired and running! A few scuffs, but the frame is sound.",
		"Back in working order! Warranty void, naturally.",
	},
	["race.gnome.heal.w09.003"] = {
		"inspects the closing hurt with the critical eye of someone grading a repair job.",
		"pokes gingerly at the mended spot and gives it a grudging passing mark.",
	},
	["race.gnome.heal.w09.004"] = {
		"Tastes like a laboratory accident, works like a small miracle. The best ones usually do.",
		"Bubbly, bitter, faintly glowing. Down it goes; gnomes trust any recipe that glows.",
	},
	["race.gnome.heal.w09.005"] = {
		"Topping up the demon from my own reserves. Even a furnace from the Nether needs feeding.",
		"My life, trickling into the demon. Maintenance is maintenance, whatever the machine.",
	},
	["race.gnome.heal.w09.006"] = {
		"goes a shade paler as {g:his|her} own strength drains into the demon, and keeps {g:his|her} chin up regardless.",
		"frowns up at the demon looming over {g:him|her} while feeding it from {g:his|her} own vigor, like someone refueling a very ungrateful engine.",
	},
	["race.gnome.travel.w09.001"] = {
		"A pebble that folds the whole road into a moment. I'd give a great deal to see the enchantment from the inside, and the stone would never forgive me.",
		"Stone in hand. It's the one gadget in my pocket I'm not tempted to take apart, mostly because it would never work again.",
		"The stone warms and tugs. I have no idea how it works, which for a gnome is the most irritating kind of magic there is.",
	},
	["race.gnome.buff.w38.top.001"] = {
		"There, {target}. It's not much to look at, but I put a good deal of thought into it.",
		"Take this with you. It weighs nothing, and I'll worry less knowing you have it.",
	},
	["race.gnome.heal.w38.top.001"] = {
		"Bend down a little if you're tall, {target}. If you aren't, how refreshing; stay just as you are.",
		"Don't kneel, I can reach. I've been reaching for things all my life.",
		"One learns a good deal about knees at my height. Yours will hold, {target}.",
	},
	["race.gnome.heal.w38.top.002"] = {
		"Light, here is someone worth your trouble. I'd be obliged if you hurried.",
		"I ask the Light plainly, with the name first: {target}. It has never needed a longer letter.",
		"May it find every place that hurts, {target}, including the ones you haven't mentioned.",
	},
	["race.gnome.heal.w38.top.003"] = {
		"Every time, I try to catch the moment the Light arrives. Every time, I blink. I've stopped minding, though I haven't stopped trying.",
		"I used to want to know how it works. Now I mostly wonder why it goes to the trouble, for the likes of us, and so kindly.",
		"It weighs nothing, it won't stay in a jar, and somebody hurts less because of it. I've read of thinner miracles in thicker books.",
	},
	["race.gnome.heal.w38.top.004"] = {
		"Where I'm from you don't ask whose turn it is to help. You turn up with a lamp. So, here I am.",
		"You'd do it for me, {target}. And if you wouldn't, please don't say so while I'm concentrating.",
		"Neighbors did as much for me once, with far less to spare. Stay put.",
	},
	["race.gnome.heal.w38.top.005"] = {
		"When we lost the city, a great many of us went without this. I think of them whenever somebody gets it in time.",
		"There weren't enough hands, the day the city was lost. I look at mine: they're small, and they're busy. That's something.",
	},
	["race.gnome.heal.w38.top.006"] = {
		"rises on tiptoe without noticing, both hands lifted, and speaks to the Light in the low voice one keeps for a good neighbor.",
		"pushes {g:his|her} sleeves up past the elbow, two neat turns each, and only then lets the glow gather between {g:his|her} palms.",
		"follows the light at its work with {g:his|her} lips barely moving, like a pupil at a lesson {g:he|she} has always loved.",
	},
	["race.gnome.heal.w38.top.007"] = {
		"There, {target}. Tidy, and no fuss. I can't bear to leave a job crooked.",
		"Let me do this properly. Rushed work gets done twice, and you'd have to sit through both.",
	},
	["race.gnome.heal.w38.top.008"] = {
		"Does it tingle or does it tickle? I've heard both, {target}, and I'd like to settle it.",
		"Tell me where it stops hurting first. No, I don't need to know. I'd just love to.",
	},
	["race.gnome.heal.w38.top.009"] = {
		"My thanks to whoever brewed this. Might I suggest mint?",
		"Down in one. I read the label afterward, when it can't put me off.",
		"Ugh. It tastes green. Not of anything green, just green.",
	},
	["race.gnome.heal.w38.top.010"] = {
		"Somebody I'll never meet stood for hours over a hot pot so that I could feel better now. I hope they were paid on time.",
		"One little bottle, and a good part of me comes back. I always rinse them out after. It seems only polite.",
	},
	["race.gnome.heal.w38.top.011"] = {
		"There isn't much of me, so I look after all of it.",
		"That's better. A gnome has less to heal than most; it's practically thrift.",
		"I'm all right. I said so before, too, but now it's nearly true.",
	},
	["race.gnome.heal.w38.top.012"] = {
		"My hands shook a little. They did the job regardless, and perhaps that's all anyone means by brave.",
		"It eases. Only now do I notice how much it hurt. That's a poor way to look after oneself.",
		"First me, then whatever comes after. It took me an embarrassingly long time to learn that order.",
	},
	["race.gnome.heal.w38.top.013"] = {
		"My people came through a great deal to get me this far. Closing a wound when I have one is the least I can do.",
		"After we lost the city, the elders went round asking each of us: does it hurt anywhere, are you certain? I still ask myself in their voices.",
	},
	["race.gnome.heal.w38.top.014"] = {
		"recites the names of the bones in a whisper, top to bottom, until the ache lets go.",
		"is quiet for once, both small hands folded over the hurt, until the color comes back to {g:his|her} cheeks.",
		"tugs {g:his|her} clothes straight over the mended place, twice, as one might a tablecloth after guests.",
	},
	["race.gnome.heal.w38.top.015"] = {
		"No, nobody need fuss over me. Well, a little. There, that'll do.",
		"If this leaves a scar, I want it straight. I do have standards.",
	},
	["race.gnome.rezother.w38.top.001"] = {
		"There you are. Don't talk, don't apologize. Breathe in, and then do the other half.",
		"Welcome back. You missed very little, and you were missed a great deal.",
		"Easy, easy. You've been a long way off. Start with your fingers; they're usually the first to come home.",
	},
	["race.gnome.rezother.w38.top.002"] = {
		"My people know what it is to call names down a dark tunnel and hear nothing. This time somebody answered.",
		"I asked for one person back. Only one; I know others are waiting. Nobody made me explain.",
		"I've no idea how it's done, and I'm the one who just did it. Now that it's over, my knees have gone weak.",
	},
]==])

NS:RegisterContextTexts("race:gnome", "enUS", "base_life", [==[
	["death.gnome.01"] = {
		"Note to self... recheck the math...",
		"Design flaw... in the designer...",
	},
	["race.gnome.levelup.w09.001"] = {
		"Upgrade complete! Still the same height, regrettably.",
		"Improved in every way but one. Some specifications are fixed at the factory.",
	},
	["race.gnome.levelup.w09.002"] = {
		"A little stronger. Gnomeregan will need every gnome at their best when the time comes to take it back.",
		"Better than before. When my people go home to Gnomeregan, I mean to be worth bringing.",
	},
]==])

NS:RegisterContextTexts("race:gnome", "enUS", "base_exploration", [==[
	["muse.gnome.01"] = {
		"I have a theory about everything. Sadly, none about life.",
		"If I could take homesickness apart, I bet I'd find one bent cog inside.",
	},
	["race.gnome.muse.001"] = {
		"Gnomeregan is still down there, all its lights and gears, full of troggs and poison. I try not to picture the workshops.",
		"The finest city ever built, and we had to leave it to the troggs and the fallout. Every gnome still carries its blueprint in their head.",
		"Under Dun Morogh the great gears are still turning, for nobody at all.",
	},
	["race.gnome.muse.002"] = {
		"Every great invention starts with a small explosion. Some of mine never got past that stage.",
		"Rule one of tinkering: keep your eyebrows somewhere safe.",
		"Seven brilliant ideas this week. Only four caught fire, which is a personal record.",
	},
	["race.gnome.muse.003"] = {
		"High Tinker Mekkatorque swears we'll take Gnomeregan back. I believe him, mostly on the good days.",
		"Mekkatorque has plans for retaking the city. Mekkatorque always has plans; that's rather the point of him.",
		"One day the Exiles will march home under Mekkatorque's banner. I keep my tools oiled for it.",
	},
	["race.gnome.muse.004"] = {
		"Clouds, tides, the way leaves change color: all clockwork, if you look long enough. Clockwork I can't open, which is maddening.",
		"Everything in this world works by some rule. I just haven't found where they keep the schematics.",
		"A waterfall is just a very large, very badly regulated pipe. Beautiful, though. I'll grant it that much.",
	},
	["race.gnome.muse.005"] = {
		"pulls a small screwdriver from a pocket, turns it over thoughtfully, and puts it back without using it.",
		"scribbles a quick diagram in the margin of something, then squints at it as if it had answered back.",
		"counts something off on {g:his|her} fingers, loses track, and starts again with visible enthusiasm.",
	},
	["race.gnome.muse.006"] = {
		"The dwarves gave us Tinker Town when we had nothing. Their halls are too big and their ale too strong, and I'll never stop being grateful.",
		"Ironforge took us in with soot on our faces and nothing in our pockets. A gnome remembers a kindness like that.",
		"We're guests in a dwarven mountain now. Gracious hosts, enormous furniture.",
	},
	["race.gnome.muse.007"] = {
		"Not everyone got out of Gnomeregan. Some are still in there, changed by the poison, and nobody likes to finish that sentence.",
		"Thermaplugg told the High Tinker the radiation was the only way. Some advice you pay for with a whole city.",
		"When I hear a gnome laugh too loudly, I sometimes wonder whom they left behind in those dim halls.",
	},
	["race.gnome.muse.008"] = {
		"A mechanostrider never tires, never bites, and never eats your lunch. Rams, take note.",
		"Give me two legs of good steel and a gyroscope over any beast with opinions.",
		"Anyone can ride a horse. Riding a mechanostrider takes calibration.",
	},
	["race.gnome.muse.009"] = {
		"The world was built for taller folk. Fine. I'll rebuild the bits I need.",
		"Big people solve problems by lifting them. We solve them by thinking underneath them.",
		"Being small means the whole world is a little uphill. Good for the legs, and better for the mind.",
	},
	["race.gnome.muse.010"] = {
		"In Gnomeregan there was always a hum: fans, pumps, a thousand engines. Silence still makes me check whether something's broken.",
		"I grew up with engines humming in the walls. Quiet places feel to me like a machine that has stopped.",
		"Few places hum the way home did. I keep listening for the city's machines the way others listen for birds.",
	},
	["race.gnome.subzone_enter.001"] = {
		"looks around {subzone} with bright, measuring eyes, as if already sketching improvements.",
		"pauses at the edge of {subzone}, head tilted, like a tinker listening to an engine.",
		"takes in {subzone} with quick little glances, filing every detail away for later.",
	},
	["race.gnome.landmark.w02.01"] = {
		"{landmark}. I start counting things: posts, doors, chimneys, whatever's there. Numbers make any place less strange.",
		"{landmark}. Not a single gear in sight, and yet it works. People are remarkable machines.",
	},
	["race.gnome.subzone_enter.w02.01"] = {
		"{subzone}! Right. Mental note: map it later, properly, with measurements.",
		"{subzone}. Interesting. Everything is interesting, but this is interesting in a whole other way.",
	},
	["race.gnome.landmark.w09.001"] = {
		"stops before {landmark} and tilts {g:his|her} head back to take it all in, then further, then a little further still.",
		"circles {landmark} slowly, as if looking for the maker's mark.",
		"gives {landmark} a long, appraising look, fingers twitching as though itching to take something apart to see how it was done.",
	},
	["race.gnome.landmark.w09.002"] = {
		"{landmark}. A name worth keeping. I write it down twice, in case one page catches fire.",
		"{landmark}. Every landmark is somebody's proof that they were here. Gnomeregan was ours. I hope this one fares better.",
		"{landmark}. I'd love to know who planned it, and whether they kept the drawings.",
	},
	["race.gnome.muse.w09.001"] = {
		"Under the mountains west of Kharanos there are workshops with gnomish names still painted on the doors. Troggs sleep on the benches now.",
		"Sometimes I walk Gnomeregan's corridors in my head, left, right, down the lift, and stop just short of the part where it all went wrong.",
		"Ask any gnome the way to some corner of Gnomeregan and you'll get it, down to the last stair. Ask why they don't live there anymore and the conversation ends.",
	},
	["race.gnome.muse.w09.002"] = {
		"I've done the math. With enough stools, I can reach anything in Azeroth.",
		"Doorknobs at eye level for a dwarf, counters at chin level for a human. I've learned to climb with dignity.",
		"Tall folk see farther. Small folk see what's underfoot, and that's where the dropped coins are.",
	},
	["race.gnome.muse.w09.003"] = {
		"A dwarven mug holds roughly my own volume. I've been told this is not a reason to give up halfway.",
		"The dwarves pour ale for gnomes exactly as they pour it for themselves. It's pure generosity, and it's how a gnome learns to walk sideways.",
		"In Kharanos they brew a stout that could fuel a steam engine. I asked, quite seriously, whether anyone had tried.",
	},
	["race.gnome.muse.w09.004"] = {
		"The Deeprun Tram runs under the sea between Ironforge and Stormwind, dug by gnomes and dwarves together. Anyone who rides it should press their nose to the glass and count the fish.",
		"Under the sea, in a tube of stone and glass, a tram goes back and forth all day. Gnomish thinking, dwarven digging. Not a bad marriage.",
		"The best proof that gnomes and dwarves can work together is the Deeprun Tram. The second-best proof is that they're still on speaking terms afterwards.",
	},
	["race.gnome.muse.w09.005"] = {
		"The ones who stayed behind in Gnomeregan aren't quite gnomes anymore, people say. The sickness ate at them, and they no longer know who we were to them.",
		"'Leper gnomes,' folk call them, as if it were a breed. They were tinkers and clerks and cooks once, and the poison we let loose took the rest.",
		"Deep in the old city, gnomes wander who no longer know their own names. In Tinker Town nobody says that aloud.",
	},
	["race.gnome.muse.w09.006"] = {
		"Goblins and gnomes both love machines. The difference is that ours are supposed to work, and theirs are supposed to sell.",
		"A goblin builds it fast and cheap. A gnome builds it right and late. Both explode, but ours explode on schedule.",
		"Never lend a goblin a wrench. You'll get it back with an invoice.",
	},
	["race.gnome.muse.w09.007"] = {
		"We call ourselves the Gnomeregan Exiles, not 'the gnomes of Ironforge.' The name is a promise we keep making to the city.",
		"An exile is someone who still knows exactly where home is. That's why we chose the word.",
		"Ask a gnome where they're from and the answer is always Gnomeregan, never Tinker Town. We're stubborn about our addresses.",
	},
	["race.gnome.muse.w09.008"] = {
		"taps a nearby surface twice with a knuckle, listening hard, as though expecting it to report its alloy.",
		"stands on tiptoe to see past something, gives up, and starts working out the angles instead.",
		"mutters a string of numbers under {g:his|her} breath, nods with deep satisfaction, and never explains what they were for.",
	},
	["race.gnome.muse.w09.009"] = {
		"The humans of Stormwind say gnomes take to the arcane like fish to water. I think it's simpler: magic is just engineering that refuses to show its gears.",
		"Arcane power follows rules. Strange rules, badly documented, but rules. That's why so many of us find it irresistible.",
		"Some gnomes tinker with brass, some with the arcane, a few with darker things. Underneath it's the same itch: to see how the world is wired.",
	},
	["race.gnome.muse.w09.010"] = {
		"Thermaplugg still sits in Gnomeregan, they say, giving orders to troggs and to what's left of our own. A traitor with a throne in a poisoned city. He's welcome to it, for now.",
		"Every people has a traitor in its story. Ours has a name, a title and, the rumor goes, a throne built out of our own city.",
		"The trouble with a clever traitor is that the plan sounded so reasonable at the time. Thermaplugg knew exactly how we think.",
	},
	["race.gnome.muse.w09.011"] = {
		"Probability of something going wrong today: high. Probability I'll learn something from it: higher. I call that a good day.",
		"Every failure is just data with bad manners. I've collected quite a lot of data.",
		"A gnome doesn't fail. A gnome completes a test that reveals room for improvement.",
	},
	["race.gnome.muse.w09.012"] = {
		"There are fewer gnomes in the world than there were. You notice it in small ways: a Tinker Town bench with room to spare, a name nobody answers to.",
		"We were never many to begin with, and Gnomeregan cost us far too many. Every gnome you meet on the road is someone who made it out.",
		"When I spot another gnome far from Ironforge, I wave like a fool. There aren't enough of us left to be cool about it.",
	},
	["race.gnome.muse.w09.013"] = {
		"In a crowd of humans I navigate by belt buckles. It works surprisingly well.",
		"Crowds are an obstacle course for a gnome. By now I'm an expert in knees.",
		"Being trodden on is a hazard of my size. I've started wearing brighter colors in self-defense.",
	},
	["race.gnome.muse.w09.014"] = {
		"Tinker Town smells of oil, hot metal and somebody's overdone toast. It isn't home. It's the best impression of home we could build in a hurry.",
		"In Tinker Town something is always ticking, hissing or being argued about. For a borrowed corner, it sounds remarkably like us.",
		"Our quarter of Ironforge is small, cluttered and loud. If you squint, and the steam is just right, it could almost be a street of the old city.",
	},
	["race.gnome.muse.w09.015"] = {
		"The troggs came up from below, more of them than we had numbers for. That's a rare sentence for a gnome to say: more than we had numbers for.",
		"We built a city that could withstand anything from above. Nobody thought to ask what was underneath. I keep that as a lesson in where to look.",
		"Troggs aren't clever. They didn't need to be. There were simply more of them than there were of us, and they didn't stop.",
	},
	["race.gnome.muse.w09.016"] = {
		"Ropes, roots, nets, sticky webs: I've yet to meet a knot a gnome can't wriggle out of with some patience and a bit of contortion.",
		"Tie a gnome up and you've handed a gnome a puzzle. We don't stay puzzled long.",
		"Small joints, quick fingers, a deep dislike of being stuck. Escaping is practically a gnomish hobby.",
	},
	["race.gnome.muse.w09.017"] = {
		"Every map of Azeroth I've seen is wrong somewhere. That isn't a complaint. It's an invitation.",
		"Someone ought to measure this whole world properly, coast to coast, in consistent units. I nominate a gnome. I nominate several.",
		"Humans draw maps with sea monsters in the empty bits. Gnomes leave the empty bits empty and label them 'pending.'",
	},
	["race.gnome.muse.w09.018"] = {
		"goes still for a moment, eyes fixed on nothing, with the look gnomes get when someone mentions the old city.",
		"stops fiddling with whatever is in reach, and for once the busy hands simply rest.",
		"hums a few notes of something cheerful, falters, and lets the tune go without finishing it.",
	},
	["race.gnome.muse.w09.019"] = {
		"Humans think a gnome's height means a child's judgment. Then they watch us do sums. It's a short, satisfying conversation.",
		"The humans of Stormwind are lovely. They also lean down and speak slowly to me. I answer in very long words until they stop.",
		"Humans build tall, think fast and live short. We get along; we just keep different clocks.",
	},
	["race.gnome.muse.w09.020"] = {
		"The night elves make things grow instead of building them. There isn't a single bolt in all of Darnassus. It unsettles me and impresses me in about equal measure.",
		"Ask a kaldorei for the load-bearing calculations of their great tree and you get a long, patient silence. I'd still love to see the numbers.",
		"Night elves are very tall, very old and very calm. Next to one of them, a gnome feels like a pocket watch beside a tower clock.",
	},
	["race.gnome.muse.w09.021"] = {
		"Gnomish safety rules fit on a single card. The card is fireproof. That tells you most of what you need to know.",
		"Somebody in Tinker Town keeps a tally of small fires, I'm told. The number goes up every week, and everyone is oddly proud of it.",
		"Smoke from a gnomish workshop comes in three colors: normal, interesting and run.",
	},
	["race.gnome.muse.w09.022"] = {
		"When the Alliance needed wings and boats that swam under the sea, gnomes built them, the old tinkers say. We pay our debts in brass and cleverness.",
		"Our flying machines fought in the Second War, the old tinkers like to say. They also like to say how many of them landed on purpose.",
		"The Alliance kept a place for us after Gnomeregan, when we had nothing to give. A gnome repays that kind of thing, with interest.",
	},
	["race.gnome.muse.w09.023"] = {
		"Idea! No, wait. Better idea. Hold on, I'm having several.",
		"There's a solution to this. There's always a solution. Sometimes it's just very, very well hidden.",
		"Give me a minute and a scrap of paper and I'll have improved something. Possibly not the right thing.",
	},
	["race.gnome.muse.w09.024"] = {
		"We flooded our own halls with poison to stop the troggs. It worked, in the way a fire works on a house full of rats.",
		"The radiation was meant to kill the invaders and spare everyone else. Gnomes are good at plans. We are less good at the part where plans meet the world.",
		"The troggs bore the radiation better than we did. Nobody in Tinker Town finds that funny, and gnomes find most things funny.",
	},
	["race.gnome.muse.w09.025"] = {
		"Dwarves are the tall friends in my life. I tell them so. They never know whether to be flattered.",
		"To a gnome, a dwarf is a pleasantly tall neighbor with a beard you could hide in. I haven't tried. Yet.",
		"Dwarves complain that humans tower over them. I nod sympathetically, from somewhere around their belt.",
	},
	["race.gnome.muse.w09.026"] = {
		"A bird is a marvelous design: hollow bones, efficient wings, very poor documentation.",
		"Watch a cat walk along a fence and tell me nature doesn't understand balance. I'd love to see its gyroscope.",
		"Beasts are machines nobody built. I don't mean that coldly. It's the highest compliment a gnome has.",
	},
	["race.gnome.muse.w09.027"] = {
		"People think gnomes are cheerful because we don't understand what we've lost. We understand perfectly. We're cheerful anyway, on purpose.",
		"Cheer is an instrument. Gnomes learned that when we had nothing else left. I keep mine well polished.",
		"Grief sits underneath everything we do, like a foundation. You can build something bright on a foundation. We do.",
	},
	["race.gnome.muse.w09.028"] = {
		"Goggles are not a fashion choice. They are a lifestyle, and a precaution.",
		"Every gnome should carry three things: a pencil, a spare pencil and an excuse.",
		"If it's stuck, think. If it's still stuck, think harder. If it's still stuck, kick it gently. Gnomish method.",
	},
	["race.gnome.muse.w09.029"] = {
		"Dun Morogh taught a whole people of indoor tinkerers what cold is. We adapted. Mostly with scarves.",
		"Gnomeregan was a city of tunnels and lamps. To a lot of us, the open sky over Dun Morogh still looks like a ceiling someone forgot to finish.",
		"On the slopes of Dun Morogh the wind finds every seam in a coat. Small bodies chill quickly; we make up for it with enormous scarves.",
	},
	["race.gnome.muse.w09.030"] = {
		"High Tinker Mekkatorque lost a city and kept a people together. I wonder whether the second wasn't the harder trick.",
		"Mekkatorque could have spent his days blaming himself. Instead he counts survivors, draws up plans and listens. That's leadership, gnome-sized and full-sized at once.",
		"A High Tinker with no city to tinker in still keeps the title. I think he keeps it for us.",
	},
	["race.gnome.muse.w09.031"] = {
		"A gnome who stops asking questions is a gnome who has been badly hit on the head. I check myself regularly.",
		"Curiosity weighs nothing in a pack. It's the one load a gnome is glad to haul everywhere.",
		"Every question answered leaves two new ones behind. Some find that exhausting. A gnome calls it job security.",
	},
	["race.gnome.muse.w09.032"] = {
		"As Tinker Town tells it, when Gnomeregan fell, Magni Bronzebeard didn't ask what we could pay. He asked how many beds we needed. A gnome doesn't forget a question like that.",
		"Dwarves argue about everything except whether a neighbor in trouble gets help. On that point, Ironforge never even held a vote.",
		"We came to the dwarves' gate with burns, sick lungs and nothing to trade. They opened it anyway. That's the whole story, and it's enough.",
	},
	["race.gnome.muse.w09.033"] = {
		"Gnome-sized portions don't exist outside Tinker Town. Everywhere else I'm handed a meal and a challenge.",
		"Dwarven bread is dense enough to build with. I've stopped joking about that, because someone in Tinker Town is probably trying.",
		"A full dwarven breakfast would keep me going for three days. Apparently that's not how breakfast works.",
	},
	["race.gnome.muse.w09.034"] = {
		"Retaking Gnomeregan won't be a single heroic charge. It'll be a thousand small fixes: one corridor cleaned, one pump restarted, one door that opens again. Gnomes are good at small fixes.",
		"When we take the city back, somebody will have to scrub the poison out of every pipe. In my head, I've already volunteered.",
		"Once the city under the mountain is ours again, it will need everything: hands, ideas, patience. I'm practicing all three.",
	},
	["race.gnome.muse.w09.035"] = {
		"picks a scrap of wire off the ground, twists it into a tiny spiral without looking, and seems pleased with the result.",
		"squints at the nearest hinge, door or buckle, clearly composing a list of improvements nobody asked for.",
		"sketches a quick contraption in the air with one finger, frowns, and erases it with a wave.",
	},
	["race.gnome.muse.w09.036"] = {
		"I take notes on everything: distances, prices, which bridges creak. Nobody will ever read them. That isn't why I write them.",
		"My pockets fill up with scraps of paper covered in numbers. Every so often I sort them, and every time I find a better idea I'd forgotten.",
		"Writing a thing down is how a gnome makes it hold still long enough to be understood.",
	},
	["race.gnome.muse.w09.037"] = {
		"Out in the Shimmering Flats, gnomes and goblins race machines across a dry salt lake for the honor of their engineers. It's the most sensible war I've ever heard of.",
		"At the Mirage Raceway, gnomes and goblins settle their rivalry with speed and spectacular crashes. Nobody wins for long, and everybody learns something.",
		"If every quarrel in Azeroth were settled like the race in Thousand Needles, there'd be more wrecks and far fewer graves.",
	},
	["race.gnome.muse.w09.038"] = {
		"Gnomes don't talk much about dying. We talk about maintenance. It amounts to the same thing, with better odds.",
		"Everything wears out: gears, boots, cities, gnomes. The trick is to be useful while the parts still turn.",
		"I'd like my end to be a tidy one, with my notes in order. It won't be. Gnomes rarely manage tidy.",
	},
	["race.gnome.muse.w09.039"] = {
		"Bigger foes keep aiming where they'd expect a head to be. A gnome's head is somewhere else entirely. It's the one advantage I'll never complain about.",
		"Being small is not the same as being little. Ask anyone who underestimated a gnome. If you can find them.",
		"Courage isn't measured in height. Good thing too, or gnomes would be cowards by definition.",
	},
	["race.gnome.muse.w09.040"] = {
		"Somebody in Tinker Town is fixing something right now. I find that very comforting.",
		"Gnomeregan may be lost, but gnomes aren't. There's a difference, and I intend to keep it that way.",
		"Cheer up, everyone. Statistically, things are bound to improve eventually.",
	},
	["race.gnome.muse.w09.041"] = {
		"Nobody truly knows where the troggs came from, only that they came up from the deep and kept coming. A gnome hates an unanswered question nearly as much as a trogg.",
		"The troggs welled up out of the earth beneath Gnomeregan like water from a cracked pipe. I'd give a lot to know what cracked.",
		"Below the old city lies whatever place the troggs lived in before they found us. I'd like to see it, from a long way off, with a lot of friends.",
	},
	["race.gnome.muse.w09.042"] = {
		"Roads are wonderful inventions. Whoever designed the hills around them should be spoken to.",
		"A gnome's stride is short, so the world is bigger for us than for anyone. I've decided to count that as a bonus.",
		"Every mile is longer on short legs. Every view is just as wide, though. I call it even.",
	},
	["race.gnome.muse.w09.043"] = {
		"In Tinker Town the gray-bearded tinkers still argue about how Gnomeregan's lifts were balanced. Arguing about it is a way of keeping them running.",
		"Listen to old tinkers talk shop and every second sentence begins 'back in Gnomeregan.' Nobody points out how their voices change on those words.",
		"We remember the city through its machines: the great lifts, the pumps, the lamps that never went out. It's easier than remembering the faces.",
	},
	["race.gnome.muse.w09.044"] = {
		"No, I'm not a dwarf's apprentice. Yes, I'm sure. No, I won't fetch anything.",
		"I'm perfectly grown, thank you. Gnomes simply come in the efficient size.",
		"Compact. The word you're looking for is compact.",
	},
	["race.gnome.muse.w09.045"] = {
		"Every gnome out on the roads of Azeroth is doing two jobs: whatever the day asks, and showing the world we're not finished.",
		"Each gnome who makes a name out here makes it easier for the next. I'd like to make it a little easier still.",
		"We lost a city, not our usefulness. Out here I get to prove that a little every day.",
	},
	["race.gnome.muse.w09.046"] = {
		"The dwarves have a hundred jokes about gnomes. We have a hundred and one about dwarves. We just tell ours faster.",
		"Dwarves laugh at our inventions until one of them works. Then they ask to borrow it. Then they laugh again when it breaks. It's a good friendship.",
		"A dwarf and a gnome walk into a tavern. One of them can see over the counter. That's the whole joke, and the dwarf never stops finding it funny.",
	},
	["race.gnome.muse.w09.047"] = {
		"Ironforge is built on a scale that makes a gnome feel like a bolt in a bridge: small, but holding something up.",
		"The halls of Ironforge echo. A gnome's footsteps hardly count in there, but my thoughts get very loud.",
		"Everything in Ironforge is big, warm and made to last forever. Gnomes build for cleverness; dwarves build for eternity. Living in their house is an education.",
	},
	["race.gnome.muse.w09.048"] = {
		"When I see something broken by the road, a cart, a fence, a pump, my fingers itch. It takes real discipline to walk past.",
		"A broken cart by the roadside is a little tragedy and a little invitation. I usually stop to look at the axle, at least.",
		"Other folk see wreckage. A gnome sees spare parts.",
	},
	["race.gnome.muse.w09.049"] = {
		"I'm not built for hatred; gnomes rarely are. But when I see a trogg, something cold and precise wakes up in me and starts taking measurements.",
		"Troggs in our workshops, troggs in our homes, troggs sleeping where the great engines stood. I can stay cheerful about most things. Not that.",
		"Gnomes forgive easily. We just keep very good records.",
	},
	["race.gnome.muse.w09.050"] = {
		"Wherever dwarves set up a forge, a gnome seems to turn up within the week, offering to improve the bellows.",
		"Humans have the farms, dwarves the mines, kaldorei the forests. Gnomes have the questions. Every alliance needs someone asking them.",
		"The Alliance is a grand machine with very mismatched parts. That's exactly why it interests me.",
	},
	["race.gnome.muse.w09.051"] = {
		"Home is a city I can't walk into and a quarter that isn't mine. In between, the road has become something of a home too.",
		"Gnomes in exile get good at making a home out of a corner: a lamp, a bench, a stack of papers. Give me those and I'll manage anywhere.",
		"I don't have a home so much as an address under dispute. The troggs are squatting. We'll settle it eventually.",
	},
	["race.gnome.muse.w09.052"] = {
		"peers up at a tall passerby with polite patience, the way gnomes learn to look at most of the world.",
		"climbs onto the nearest crate or step for a better view, as though it were the most natural thing in the world.",
		"pats down several pockets in turn, finds what {g:he|she} was after in the very last one, and looks as though that was the plan all along.",
	},
	["race.gnome.muse.w09.053"] = {
		"Magic is like steam: it does marvelous work and has no sense of humor about carelessness.",
		"Some of the cleverest gnomes I've heard of were undone by one experiment too many. Curiosity is a fine engine with no brakes.",
		"The arcane rewards a careful mind and punishes a careless one immediately. Gnomes approve of feedback that clear.",
	},
	["race.gnome.muse.w09.054"] = {
		"Our city was young, as cities go. The mountains and the earth itself were far older. Sooner or later a gnome learns humility from the rock.",
		"Gnomeregan stood a long time in gnome terms and hardly any in the mountain's. Somewhere in that difference is a lesson I haven't finished working out.",
		"The mountains of Dun Morogh have outlasted kings and cities. They'll outlast Thermaplugg too. I take comfort in a patient mountain.",
	},
	["race.gnome.muse.w09.055"] = {
		"Gnomeregan will see its lamps lit again. Mark my words, and my measurements.",
		"One day we'll open Gnomeregan's front gate from the inside. I'd bet my last copper on it.",
		"Lost isn't gone. Gnomeregan is just waiting for the right repair crew.",
	},
	["race.gnome.muse.w09.056"] = {
		"My legs have done a dwarf's work today and been paid at gnome rates. I'll file a complaint with myself later.",
		"Tired is just a gauge reading. It tells me how far I've gone, not whether I can go farther.",
		"Even optimism needs a rest now and then. Mine is idling, not stopped.",
	},
	["race.gnome.muse.w09.057"] = {
		"A gnome travels best in company, if only because someone has to hand things down from the high shelves.",
		"Friends are the one machine nobody can build alone. I'm always glad to add a part.",
		"I like people who ask 'how does it work?' instead of 'what's it for?' The second question comes later and usually answers itself.",
	},
	["race.gnome.muse.w09.058"] = {
		"Out under the night sky, the stars are scattered like workshop lamps seen from far off. I know which city they remind me of.",
		"The night sky is the one ceiling no gnome has tried to repair. Give us time.",
	},
	["race.gnome.muse.w09.059"] = {
		"Snow. Exile in Dun Morogh made every gnome an expert in it, and not one of us a fan.",
		"Snowflakes settle on my sleeve, each one a perfect little lattice. I'd admire them more if they weren't melting down my collar.",
	},
	["race.gnome.muse.w09.060"] = {
		"Rain. Water falling without pipes, everywhere, all at once. A gnome can admire the system and still want to file a complaint.",
		"Every drop of this rain is going somewhere with no plan at all. Somebody ought to fit the sky with gutters.",
	},
	["race.gnome.muse.w09.061"] = {
		"Some gnome children have only ever known Tinker Town. They draw Gnomeregan from their elders' stories and always put in too many lamps. Nobody corrects them.",
		"There are little gnomes in Ironforge who think a city is something you borrow from dwarves. One day I'd like them to see the real thing.",
		"Ask a gnome child what a gnome city looks like and you'll hear about lifts, lamps and a great deal of hope. The details are borrowed. The hope isn't.",
	},
	["race.gnome.muse.w09.062"] = {
		"Every gnome secretly believes the world runs a little slow and needs adjusting. I just admit it.",
		"Patience is a virtue, they say. Gnomes prefer efficiency, which is patience with a schedule.",
		"I'd get more done if days were longer. I've looked into it. Apparently the sun isn't adjustable.",
	},
	["race.gnome.muse.w09.063"] = {
		"A gryphon gives a gnome a long, thoughtful look before takeoff. I prefer not to know what it's thinking.",
		"Gryphons and gnomes have an understanding: I make no sudden movements, and it doesn't wonder whether I'm a snack.",
		"Gryphons were not designed with gnomes in mind. Neither were saddles, stirrups or the people who make them.",
	},
	["race.gnome.subzone_enter.w09.001"] = {
		"steps into {subzone} and starts pacing out distances at once, lips moving as {g:he|she} counts.",
		"enters {subzone} with quick, light steps, glancing at every hinge, pulley and post in passing.",
		"pauses on the edge of {subzone} to tug a pencil stub from a pocket, as if the place needs writing down immediately.",
	},
	["race.gnome.subzone_enter.w09.002"] = {
		"{subzone}. First impression: built by someone tall, for someone tall. Second impression: interesting anyway.",
		"{subzone}. I make a quick estimate of how many gnomes would fit. The answer is always more than people think.",
		"{subzone}. Everything here is a little out of reach. Noted, and forgiven.",
	},
	["race.gnome.subzone_enter.w09.003"] = {
		"{subzone}. Every place I enter gets compared, without my meaning to, with a city under the mountains. It's not a fair contest. Nothing here is poisoned, for one.",
		"{subzone}. Somebody calls this home. I wish them better luck keeping it than we had.",
		"{subzone}. A name on a map, and people who'd fight to keep it. Gnomes understand that better than most.",
	},
	["race.gnome.subzone_enter.w09.004"] = {
		"{subzone}! Lovely. Who's in charge of maintenance?",
		"{subzone}. Right, let's see what makes this place tick.",
		"Ooh, {subzone}. I have questions already.",
	},
	["race.gnome.subzone_enter.w09.005"] = {
		"{subzone}. I count the exits first. Gnomes who lost a city in a hurry never quite lose the habit.",
		"{subzone}. Where does the water go, where does the smoke go, where would I go if things went wrong? A gnome's first three questions anywhere.",
		"{subzone}. Pretty place. Where's the back door? Old habit of a people who had to run.",
	},
	["race.gnome.subzone_enter.w09.006"] = {
		"walks into {subzone} chin up and shoulders back, making the most of every inch.",
		"strides into {subzone} at a brisk gnomish clip, two steps for every one of the taller folk.",
		"arrives in {subzone} slightly out of breath from keeping pace with the world, and plainly delighted to be there.",
	},
	["race.gnome.subzone_enter.w09.007"] = {
		"{subzone}. With a week here I'd map every path and name every rock. I have a few minutes. I'll name the important rocks.",
		"{subzone}. A clean page in the notebook. Gnomes never tire of a clean page.",
		"{subzone}. I like it already, and I haven't even found out how anything here works.",
	},
	["race.gnome.subzone_enter.w09.008"] = {
		"{subzone}. Whoever put this place together had a hammer and a dream. A gnome would have added a spirit level.",
		"{subzone}. Nothing here is quite square. I'm choosing to find that charming.",
		"{subzone}. I resist the urge to fix things that aren't mine. It's a daily struggle.",
	},
	["race.gnome.subzone_enter.w09.009"] = {
		"{subzone}. Small gnome, big place. That's every place, really. In I go.",
		"{subzone}. The world doesn't shrink to fit me. So I walk in as though it had.",
		"{subzone}. Whatever waits here is probably taller than me. Most things are. It hasn't stopped a gnome yet.",
	},
	["race.gnome.subzone_enter.w09.010"] = {
		"{subzone}. Someone remind me to measure this properly later.",
		"{subzone}, is it? I'll want a proper look at how this place is put together before I go.",
	},
	["race.gnome.subzone_enter.w39.city.001"] = {
		"{subzone}! I estimated I'd get here fourteen minutes ago. I shall be writing to the map.",
		"So that's {subzone}. The scale is off by a thumb. One of mine, not a human one.",
	},
]==])

NS:RegisterContextTexts("race:gnome", "enUS", "base_social", [==[
	["greet.gnome.01"] = {
		"Hello hello! Seen a three-quarter cogged screw, by chance? No? Pity.",
		"Hi there! Don't touch that gadget. No, not that one either.",
	},
	["jest.gnome.01"] = {
		"I'm not short. I'm vertically efficient.",
		"Height? Overrated. Arrows sail right over me.",
	},
	["pray.gnome.01"] = {
		"O great Cog of the universe, let nothing explode today. Except the enemy.",
		"If there's a god of gears, all I ask today is a drop of oil.",
	},
	["race.gnome.farewell.w09.001"] = {
		"Bye for now! Mind the tall folk; they don't always look down.",
		"Off you go! If anything breaks, send it to me. If it's you that breaks, send yourself to a priest.",
		"Farewell! Back to work. Something, somewhere, needs adjusting.",
	},
	["race.gnome.farewell.w09.002"] = {
		"Take care. We gnomes know how fast a home can be lost; don't go losing yourself.",
		"Goodbye, and soon. Come find me in Tinker Town when you can. I'll put the kettle on.",
		"Safe roads. Write if you can. I like letters; they're the one thing I'd never take apart.",
	},
	["race.gnome.greet.w09.001"] = {
		"Hello! Don't mind me, I'm just down here being delightful.",
		"Oh, hello! Is that a new buckle? It's a good buckle.",
		"Greetings! Quick question, unrelated: how tall are you, exactly? For science.",
	},
	["race.gnome.greet.w09.002"] = {
		"There you are! Excellent, now I've someone to explain my latest idea to.",
		"Hello, hello! Come, sit, tell me everything, especially the complicated parts.",
		"Well met! Gnomeregan sends its greetings. From a distance. A long distance, for now.",
	},
	["race.gnome.jest.w09.001"] = {
		"How many gnomes does it take to fix a lamp? One, but afterward the lamp also plays music and tells you the weather.",
		"Dwarves call us short. We call them 'pleasantly upholstered.' Everyone's happy.",
	},
	["race.gnome.pray.w09.001"] = {
		"Whoever runs this world: a little less breakage today, please, and a little more luck. I'll handle the rest.",
		"If anyone's listening up there: keep my friends in one piece and the troggs confused. That's the whole request. Thank you!",
	},
	["race.gnome.thanks.w09.001"] = {
		"Thank you! That was precisely the help I needed, to three decimal places.",
		"Oh, thanks! You've saved me a great deal of fretting, and gnomes fret very efficiently.",
		"Much obliged! I'll return the favor with interest. Compound interest, if you're patient.",
	},
	["race.gnome.thanks.w09.002"] = {
		"Thank you. Since the city fell, the kindness of others is what has kept my people going. I count every scrap of it.",
		"Thanks, truly. We gnomes lost a great deal, but not our manners. Nor our gratitude.",
	},
	["race.gnome.toast.w09.001"] = {
		"To Gnomeregan! May we see its halls again, cleaned up and humming!",
		"Raise your mugs! To clever hands, quick feet, and the day we go home.",
	},
]==])

NS:RegisterContextTexts("race:gnome", "enUS", "base_memory", [==[
	["mem.ret.gnome.w09.001"] = {
		"{zone} again. I check my old notes against what I see: a fence moved, a path widened. A gnome likes a place that keeps its figures up to date.",
		"Back in {zone}. Familiar ground is just a solved problem I get to enjoy a second time.",
		"I know {zone}. A known place is like a well-oiled hinge: no squeak and, with luck, no surprises.",
	},
]==])

NS:RegisterContextTexts("race:gnome", "enUS", "base_relations", [==[
	["race.gnome.relation_player.001"] = {
		"{other}. Someone I'd hand the wrench to while my fingers are inside the machine.",
		"There's {other}. In my trade we'd call that a load-bearing part: take it away and everything sags.",
		"{other}. Reliable parts are rare. Reliable people, rarer still.",
	},
	["race.gnome.thanks.001"] = {
		"Thank you! If you ever need anything built, fixed, or mildly exploded, ask for me.",
		"Much appreciated! I'd make you a medal, but I'm out of brass.",
	},
	["race.gnome.relation_player.w02.01"] = {
		"{other}! My day just got a pleasant little upgrade.",
		"There's {other}. Some people are like a well-oiled hinge: everything moves easier around them.",
	},
	["race.gnome.relation_npc.w09.001"] = {
		"A face I know! I keep a mental file on everyone I've met. This one's file is thick and pleasant.",
		"{other} again. Familiar faces are like familiar tools: you reach for them without thinking.",
		"Ah, this one. Since the city was lost, every friendly face in a strange place is a small piece of home.",
	},
	["race.gnome.relation_player.w09.001"] = {
		"{other}. If that one said a bridge would hold, I'd cross without checking the rivets. That is an enormous compliment.",
		"There's {other}. I've tested my trust in that one under load, twice. It holds.",
		"{other}. Calibrated, reliable, true.",
	},
	["race.gnome.relation_player.w09.002"] = {
		"{other}! My ears twitch. That's a gnome's version of throwing a party.",
		"Oh, {other}. Some people are like finding the missing piece at the bottom of the box: a small, happy click.",
	},
	["race.gnome.relation_player.w09.003"] = {
		"I owe {other}. I've written it down, and gnomes don't lose notes. We misplace them, then find them at the worst moment.",
		"{other}. A favor I haven't repaid yet. I'm working on a suitable thank-you. It's taking some design.",
	},
	["race.gnome.relation_player.w09.004"] = {
		"{other}. Smiles, nods, says all the right things. So did Thermaplugg, the old tinkers say.",
		"There's {other}. I'll be friendly and keep my pockets buttoned. Being small teaches you where the hands go.",
		"{other}. Eyes up, pockets shut.",
	},
	["race.gnome.relation_player.w09.005"] = {
		"{other}. I have a long memory for faulty parts and the people who sold them to me.",
		"There's {other}. Gnomes are cheerful, they say. Mostly. There's a small, precise corner of me that isn't, and that one lives there.",
	},
	["race.gnome.relation_player.w09.006"] = {
		"{other}. Every rival is a benchmark. I intend to exceed this one by a measurable margin.",
		"Ah, {other}. Fine. Whatever you've got, I'll match it and add a feature.",
	},
	["race.gnome.relation_player.w09.007"] = {
		"{other}. We fought side by side. That one watched the ground around me, which at my height is where all the trouble starts.",
		"There's {other}, who stood in the same fight. Gnomes remember who covered them. We have to; we're easy to step on.",
	},
	["race.gnome.relation_player.w09.008"] = {
		"{other}! A long gap. I've had three new ideas and abandoned two since then. Let me tell you about the third.",
		"There's {other}, after a good while. I'd started to wonder. Gnomes worry quickly and quietly, like a ticking clock.",
	},
	["race.gnome.relation_player.w09.009"] = {
		"{other}! A fellow exile and a friend. Some day we'll walk the halls of Gnomeregan together. Until then, Tinker Town will do.",
		"There's {other}. Two gnomes who've found each other far from home: instant committee.",
	},
	["race.gnome.relation_player.w09.010"] = {
		"{other}. I've worked out seventeen ways this could go. I don't like any of them, so I'll keep walking.",
		"There's {other}. My people know what betrayal costs; it cost us a city. I won't pay that price twice.",
		"{other}. Not worth it.",
	},
	["race.gnome.relation_player.w09.011"] = {
		"{other}. We've dueled. I kept notes. I'm still revising my approach.",
		"There's {other}. A fine duel, that. I lost on height and won on cheek, by my count.",
	},
	["race.gnome.relation_player.w09.012"] = {
		"{other}. Small creatures learn early when to freeze. My knees have decided it's now.",
		"There's {other}. I'm calculating exits. There are two, and both are behind me.",
	},
]==])

NS:RegisterContextTexts("race:gnome", "enUS", "base_context", [==[
	["race.gnome.npc_meet.001"] = {
		"A teacher! Splendid. I've a list of forty questions, and I'll try to keep it to twenty.",
		"Lessons. My favorite thing, right after taking things apart.",
	},
	["race.gnome.npc_meet.002"] = {
		"Flying beasts. Lovely creatures, but I keep thinking how much better they'd be with a rotor.",
		"No engine, no fuel gauge, just wings. Primitive. Charming, but primitive.",
	},
	["race.gnome.other_action.001"] = {
		"A duel? Splendid! I've been meaning to field-test a few theories.",
		"Accepted! If I lose, it was a controlled experiment.",
	},
	["race.gnome.npc_meet.w02.01"] = {
		"Merchandise! I'm only looking. Mostly looking. Is that a spring-loaded hinge?",
		"I'd pay double for anything with gears in it. Best the merchant never finds out.",
		"Let's see the stock. I'll try not to take anything apart until it's paid for.",
	},
	["race.gnome.other_action.w02.01"] = {
		"An invitation! Wonderful. I'll bring the tools; somebody else can bring the muscle.",
		"A group! Excellent. Teamwork is just engineering with people in it.",
	},
	["race.gnome.npc_meet.w09.001"] = {
		"A room, please, and a stool for the counter. The tall kind of stool. No, taller.",
		"Whatever's hot, and a cushion to sit on so I can see over the bowl. Thank you!",
		"One bed, one meal, one small gnome. You'll hardly notice I'm here, until I start asking how your chimney draws.",
	},
	["race.gnome.npc_meet.w09.002"] = {
		"A warm common room full of noise. The old tinkers say the inns of Gnomeregan hummed with machinery instead of songs. I miss a hum I barely remember. The songs are nice too.",
		"A bed upstairs, and not a gnome-sized door anywhere. Since we lost the city, every bed I sleep in was built for someone else.",
	},
	["race.gnome.npc_meet.w09.003"] = {
		"Dwarven hospitality! Your folk took us in when the city fell, and I've yet to stand a single round in return. Let me start now.",
		"Mountain folk at the tap. Then it's a proper pour, and I'll need both hands for the mug.",
	},
	["race.gnome.npc_meet.w09.004"] = {
		"Could you bring that down from the top shelf? Not the price. Well, that too, if you're offering.",
		"I'll take it. Do you have one about a third the size? No? Then I'll take it and adjust.",
		"Fair price. I checked it on the way in; I check everything on the way in. Habit of a small person in a big world.",
	},
	["race.gnome.npc_meet.w09.005"] = {
		"Look at the hinge on that chest. Somebody cared about it. Gnomes notice these things, whether or not we tinker ourselves.",
		"The merchant leans over the counter to find me. I wave. It happens a dozen times a week; I've learned to wave in advance.",
	},
	["race.gnome.npc_meet.w09.006"] = {
		"That price has a spring in it: it jumped the moment I walked up. Clever. I'd admire it more if I weren't the one paying.",
		"A merchant who loves coin. Fine. I love a good argument, and my head is full of numbers.",
	},
	["race.gnome.npc_meet.w09.007"] = {
		"Hello up there! Yes, down here. All quiet on your watch?",
		"Nice armor. Good straps. Whoever made those buckles knew what they were doing.",
		"Keep up the good work. Gnomes rest easier knowing tall people with spears are awake.",
	},
	["race.gnome.npc_meet.w09.008"] = {
		"A Horde guard. I am very small, and very quiet, and very much hoping that's enough.",
		"Horde steel, and me in plain view. Gnomes have a knack for slipping loose from any grip. I may need it presently.",
	},
	["race.gnome.npc_meet.w09.009"] = {
		"A dwarven guard. When the city fell, it was dwarves on the gates of Ironforge who let us in. I give this one a proper nod.",
		"Broad shoulders, a hammer like a door knocker, and the patience of the mountain. With that guard at my back I feel safer than behind most walls.",
	},
	["race.gnome.npc_meet.w09.010"] = {
		"The flying beast eyes me like a snack with a saddle. I tell it firmly that I'm a passenger. It does not look convinced.",
		"Is there a weight limit? No? Then I'll bring the extra pack and not mention it.",
		"Lovely beast. Strap me in twice, please. I'm light enough that a good gust has opinions about me.",
	},
	["race.gnome.npc_meet.w09.011"] = {
		"Wildhammer or Bronzebeard, mountain folk with a gryphon know the sky. Tell the beast I'm cargo, not lunch.",
		"Mountain folk at the roost. Good. Strong straps, firm knots, and no Wildhammer acrobatics on my account, please.",
	},
	["race.gnome.npc_meet.w09.012"] = {
		"Teach me everything. Then tell me why it works. Then tell me why the why works. I'll wait.",
		"Lesson time! I'll take notes. Small ones, in very small handwriting, on the back of my hand if I must.",
		"Show me once slowly, once at speed, and once upside down, if that's an option.",
	},
	["race.gnome.npc_meet.w09.013"] = {
		"A stern teacher. Fine. Someone in Tinker Town told me the old masters of Gnomeregan shouted at their apprentices too; it meant they cared about the result.",
		"Short manners, few words, no praise. I'll supply the praise myself: well done, me. Now again.",
	},
	["race.gnome.npc_meet.w09.014"] = {
		"A deposit, please. Mind that box: it's labeled, cross-labeled, and there's a note explaining the labels.",
		"Keep these safe. Everything our people left in Gnomeregan is down there with the troggs. This lot, I'd like to keep.",
		"The vault's sturdy? Dwarven work? Then I'll stop fretting. Mostly. I'll fret quietly.",
	},
	["race.gnome.npc_meet.w09.015"] = {
		"A problem! Lovely. Describe it in detail, please, and leave nothing out, especially the parts that sound silly.",
		"Need a hand? I've got two small ones and a very large head. Pick whichever you'd like.",
		"Tell me what's broken. People, beasts, bandits, plumbing: it's all just a puzzle with teeth.",
	},
	["race.gnome.npc_meet.w09.016"] = {
		"One of my own people, asking for help. Since the city fell, we've all been asking each other. And all answering.",
		"A fellow gnome with a problem. The exiles of Tinker Town look after their own; I don't even need to hear the details first.",
	},
	["race.gnome.npc_meet.w09.017"] = {
		"Humans always ask for help as if the sky were falling. Having lost a whole city, I take them seriously.",
		"A worried human face. Their people lost Lordaeron; mine lost Gnomeregan. Our faces understand each other.",
	},
	["race.gnome.npc_meet.w09.018"] = {
		"High Tinker Mekkatorque. He led our people out when the city was lost, and he still talks of taking it back. I'd follow him down the tunnels tomorrow.",
		"The High Tinker himself. Small, like all of us, and carrying the weight of a whole people. I stand a little straighter.",
		"Gelbin Mekkatorque. Our leader in exile, scribbling plans for the day we go home. I hope I'm there to see it.",
	},
	["race.gnome.npc_meet.w09.019"] = {
		"climbs onto the nearest stool without waiting to be asked and waits, patient and smiling, for {other} to notice.",
		"taps the counter twice from below, then once more, a little louder, until the innkeeper looks down.",
	},
	["race.gnome.npc_meet.w09.020"] = {
		"A gnome's stall! Prices in neat columns, a ledger for the ledger. I feel at home already.",
		"One of ours selling. We'll haggle like proper gnomes: fast, and with diagrams.",
	},
	["race.gnome.npc_meet.w09.021"] = {
		"One of my people teaching! Then we can skip the slow explanation and go straight to the interesting mistakes.",
		"One of our own at the lectern. Let's do it the Gnomeregan way: quick, curious, and with a small explosion only if necessary.",
	},
	["race.gnome.npc_meet.w09.022"] = {
		"Oh, you're cheerful too! Excellent. Between the two of us we could power a small lamp.",
		"A good mood! Catching, isn't it? Gnomes run on it, mostly. That and tea.",
	},
	["race.gnome.other_action.w09.001"] = {
		"A party! Splendid. Put me where I can see everything and nobody will step on me.",
		"Count me in. Small, quick, and full of suggestions, most of them good.",
		"Yes! I'll bring my wits, and I'll keep them pointed at whatever's trying to bite us.",
	},
	["race.gnome.other_action.w09.002"] = {
		"A friendly bout! Excellent. Rules: no aiming for the hat.",
		"You and me? Ha! Fine. Whoever wins buys the tea, whoever loses explains how it happened.",
		"Gladly! I've a new trick to try, and who better to try it on than a friend?",
	},
	["race.gnome.other_action.w09.003"] = {
		"waves back with both hands, bouncing a little on {g:his|her} toes to be seen.",
		"returns the gesture with a sweeping bow that very nearly reaches the ground, which for a gnome is not far.",
		"answers with a bright grin and a quick salute, two fingers to the brow.",
	},
	["race.gnome.other_action.w09.004"] = {
		"A trade? Wonderful. I'll draw up a list. A short list. Medium. Don't worry about the list.",
		"Let's swap. Everything I'm offering has been inspected, tested, and labeled in very tiny letters.",
	},
	["race.gnome.other_action.w09.005"] = {
		"A new task! Problem received, parameters noted, solution pending. Lovely.",
		"Another job. Every errand I finish is one step closer to the day we take the city back. That's how I count them, anyway.",
	},
]==])

NS:RegisterContextTexts("race:gnome", "enUS", "base_world", [==[
	["race.gnome.journey.001"] = {
		"Lift-off! I'd love to see the wing mechanics up close. From a safe distance. Which this is not.",
		"Altitude rising. Heart rate also rising. Both within acceptable limits, I hope.",
		"Up we go! Note to self: design something that flies without needing to be fed.",
	},
	["race.gnome.quest_complete.001"] = {
		"Task complete! Efficiency: acceptable. Explosions: none worth mentioning.",
		"Job done, and nothing caught fire. Somebody write that down.",
		"Finished! I'd file a report, but I'd only end up redesigning the form.",
	},
	["race.gnome.quest_complete.002"] = {
		"Done. Noted what worked, noted what didn't. The second list is always the more useful.",
		"Another problem solved. Not elegantly, but solved; elegance can wait for version two.",
		"Every finished task is the prototype of the next one. This one taught me plenty.",
	},
	["race.gnome.quest_complete.003"] = {
		"ticks an imaginary box in the air with a small, precise flourish.",
		"rubs {g:his|her} hands together like an inventor watching a machine finally start.",
		"makes a tiny note in an even tinier notebook and underlines it twice.",
	},
	["race.gnome.quest_progress.001"] = {
		"Progress: measurable. Completion: pending. Morale: surprisingly good.",
		"Part one works. Parts two to whatever, we shall see.",
	},
	["race.gnome.journey.w02.01"] = {
		"Landing gear: legs. Performance: wobbly but acceptable.",
		"Touchdown confirmed. Note to self: design a softer landing.",
	},
	["race.gnome.journey.w09.001"] = {
		"Wings beat, the ground drops, and every gnomish instinct I have says this needs more rivets.",
		"Flight by feathers and muscle. Charming, really. Our flying machines in the old wars at least came with a manual.",
		"Up we go. I've calculated the odds of falling off. I'm choosing not to remember them.",
	},
	["race.gnome.journey.w09.002"] = {
		"clutches the saddle with both hands, feet dangling well short of the stirrups, and puts on a brave, scientific expression.",
		"settles into a saddle made for someone twice {g:his|her} size and holds on with grim, cheerful determination.",
		"peers over the side as the ground falls away, scribbles a hasty note about wing angles, then thinks better of it and holds on.",
	},
	["race.gnome.journey.w09.003"] = {
		"From up here the world looks like a model on a workbench, every road and river laid out neatly. I always want to adjust something.",
		"The land below turns into a map, and maps are a gnome's comfort. Everything in its place, at a safe distance.",
		"Higher and higher. The towns shrink into tidy little schematics. I wish the real ones were half as orderly.",
	},
	["race.gnome.journey.w09.004"] = {
		"Is there a manual for this creature? No? Of course not.",
		"Wings, check. Straps, check. Gnome, mostly calm.",
		"Fly steady, please. Gnomes bounce, but not well.",
	},
	["race.gnome.journey.w09.005"] = {
		"Solid ground. My knees approve; my stomach is still reviewing the matter.",
		"Down, and in one piece. I'll write up the flight later: excellent speed, questionable comfort, not a single rivet.",
		"Feet on the ground again. Flying is marvelous, and so is standing on something that doesn't flap.",
	},
	["race.gnome.journey.w09.006"] = {
		"slides down from the saddle, lands with a small hop, and gives the beast a polite, slightly wary pat.",
		"drops from the saddle a little farther than expected, straightens {g:his|her} coat and carries on as if it were all planned.",
		"climbs down carefully, checks every pocket in turn, and looks relieved that nothing stayed behind in the sky.",
	},
	["race.gnome.journey.w09.007"] = {
		"Arrived. New ground, new problems, and very likely new things to take apart. Lovely.",
		"Here at last. The flight was the easy part; now my legs remember they're short.",
		"Feet down, notes out. Whatever this place needs, I'd like to know before it asks.",
	},
	["race.gnome.journey.w09.008"] = {
		"Thank you, feathered transport. Your landing could use some work.",
		"Well flown. Mostly. I have notes, if anyone's interested.",
	},
	["race.gnome.quest_complete.w09.001"] = {
		"Finished, and every part I started with is still attached. I call that a flawless run.",
		"Done! No smoke, no sparks, and only one small yelp, which I'm choosing not to count.",
	},
	["race.gnome.quest_complete.w09.002"] = {
		"Another job done for people who had no reason to need a gnome. Someday I'd like to finish one for Gnomeregan.",
		"Good work, honest pay. Still not the work I'd most like to do, which is opening the gates of home again.",
	},
	["race.gnome.quest_complete.w09.003"] = {
		"dusts off {g:his|her} small hands with two brisk claps, like a tinker shutting the lid on a finished box.",
		"stands on tiptoe to hand over the last of it, then rocks back on {g:his|her} heels, thoroughly pleased.",
		"gives a quick, satisfied nod, the kind a gnome saves for a gear that finally meshes.",
	},
	["race.gnome.quest_complete.w09.004"] = {
		"Problem solved. Please hold your applause; I'm short, and it goes right over my head.",
		"There, sorted. You may thank me down here, a little below eye level.",
	},
	["race.gnome.quest_complete.w09.005"] = {
		"Done. I've already written down three things I'd do differently. That isn't regret; that's a revision.",
		"Finished, and the notes run longer than the job did. For a gnome, that's time very well spent.",
		"Complete. Now the fun part: working out why it worked.",
	},
	["race.gnome.quest_complete.w09.006"] = {
		"Done, and done for the Alliance. Gnomeregan's exiles pay their debts, one task after another.",
		"Another errand finished for the Alliance. A people in exile has to be twice as useful, and I don't mind one bit.",
	},
	["race.gnome.quest_complete.w09.007"] = {
		"A reward almost too heavy for me to carry. That's the best problem a gnome can have.",
		"Thank you! I'll need both arms for this purse, which is exactly how I like a purse.",
	},
	["race.gnome.quest_complete.w09.008"] = {
		"counts the reward coin by coin, frowns, and counts it again with the care of someone checking a measurement.",
		"weighs the payment in one small palm, does a quick sum under {g:his|her} breath, and tucks it away satisfied.",
	},
	["race.gnome.quest_complete.w09.009"] = {
		"The survivors say Thermaplugg advised flooding Gnomeregan with poison to save it. Whatever I fix, I fix so the patient lives.",
		"Mekkatorque listened to the wrong adviser once, the exiles say, and a city paid. I check my own solutions twice.",
	},
	["race.gnome.quest_complete.w09.010"] = {
		"Task complete. File it under things a small person finished after a big person was asked first.",
		"All done. Funny how often the job ends up with whoever's closest to the floor.",
	},
	["race.gnome.quest_complete.w09.011"] = {
		"A finished task is proof the world can still be fixed. Gnomes need proof like that, now and then.",
		"Something was broken, and now it isn't. After Gnomeregan, I never get tired of that feeling.",
		"One thing put right. It doesn't mend a city, but it mends my mood, which is a start.",
	},
	["race.gnome.quest_complete.w09.012"] = {
		"Done! I'd like a receipt, a sandwich and the next impossible thing, in that order.",
		"Finished! Now, is there anything to eat, and anything harder to do? Both, ideally.",
		"That's handled. What else have you got that nobody else wants to touch?",
	},
	["race.gnome.quest_complete.w09.013"] = {
		"climbs onto the nearest crate to deliver the good news from a more dignified height.",
		"clears {g:his|her} throat, straightens to full height, and reports success to somebody's belt buckle.",
	},
	["race.gnome.quest_complete.w09.014"] = {
		"Somewhere under Dun Morogh, gnomes who never got out still wander the halls, sick and lost. Every good deed up here is a word I'd like to send down to them.",
		"The leper gnomes still roam what's left of Gnomeregan. I finish my work up here and think of them, every single time.",
	},
	["race.gnome.quest_complete.w09.015"] = {
		"Finished. What's broken next?",
		"That's sorted. Got anything harder?",
		"Done. Next problem, please.",
	},
	["race.gnome.quest_complete.w09.016"] = {
		"They handed the job to the smallest person in the room. The smallest person in the room has just finished it.",
		"Nobody expected much from someone my size. Expectations, it turns out, are adjustable.",
	},
	["race.gnome.quest_complete.w09.017"] = {
		"Glad to help! If anything else breaks, ask for the gnome. There's usually one nearby, underfoot.",
		"Happy to lend a hand. Small hands, but they get into the places big ones can't.",
	},
	["race.gnome.quest_complete.w09.018"] = {
		"Done, and my legs did twice the walking anyone else's would. Next time I'm borrowing a mechanostrider.",
		"Finished. Short strides make for long errands; somebody ought to invent a cure for that, and it might as well be a gnome.",
	},
	["race.gnome.quest_complete.w09.019"] = {
		"Problem, attempt, failure, better attempt, solution. The order never changes; only the number of failures does.",
		"Try, fail, adjust, try again. An old tinker's rhythm, and it got this done too.",
	},
	["race.gnome.quest_complete.w09.020"] = {
		"hums three bright, tuneless notes of triumph and pockets the reward.",
		"lets out a small, pleased whistle through {g:his|her} teeth and pats the job goodbye.",
		"beams, a sudden wide gnomish grin that takes up most of a small face.",
	},
	["race.gnome.quest_complete.w09.021"] = {
		"Done, and on the first try. Well, the first try that counted.",
		"Success at the first attempt! The first attempt anyone saw, at least.",
	},
	["race.gnome.quest_complete.w09.022"] = {
		"A dwarf would shrug and call it an honest day's work. A gnome would draw a chart of it. I'm doing both.",
		"The dwarves of Ironforge finish a job and go for an ale. Gnomes finish a job and go for a pencil. I may try the ale this once.",
	},
	["race.gnome.quest_complete.w09.023"] = {
		"Tinker Town will hear about this, probably in far more detail than it wants.",
		"Somebody in Tinker Town is going to get the whole story of this, with diagrams, whether they asked or not.",
	},
	["race.gnome.quest_complete.w09.024"] = {
		"Let it be noted: a gnome did this! Small hands, large results!",
		"Write it down somewhere: finished by a gnome of Gnomeregan, in exile and in excellent form!",
		"Put my people's name on that one. Gnomes, the short ones who get it done!",
	},
	["race.gnome.quest_complete.w09.025"] = {
		"Every job finished out here is one more skill the gnomes can carry home, once there's a home to carry it to.",
		"I keep learning things on these errands. Gnomeregan will be rebuilt by gnomes who learned a great deal while they waited.",
	},
	["race.gnome.quest_complete.w09.026"] = {
		"sketches a quick diagram of what just happened in the air with one finger, then nods at it, satisfied.",
		"taps {g:his|her} temple twice, as if filing the whole affair somewhere safe for later study.",
	},
	["race.gnome.quest_complete.w09.027"] = {
		"Finished properly, not just finished. There's a difference, and gnomes can always tell.",
		"It works, and it'll keep working. That second part is the one that counts.",
		"Done to a standard I'd sign my name under. The High Tinker would ask for nothing less.",
	},
	["race.gnome.quest_complete.w09.028"] = {
		"There you are, all fixed. If it ever goes wrong again, I'll pretend to be surprised.",
		"All yours, in good order. Mind how you use it, and it'll mind you back.",
	},
	["race.gnome.quest_progress.w09.001"] = {
		"Stage one complete. Stage two: the same thing, only more of it.",
		"Partial results. Promising ones, too.",
		"Some of it done. The rest is a matter of iteration.",
	},
	["race.gnome.quest_progress.w09.002"] = {
		"That's every piece! Back to whoever asked; I want to see their face.",
		"All collected! Time for the delivery run.",
	},
	["race.gnome.quest_progress.w09.003"] = {
		"counts off what's done on small fingers, runs out of fingers, and starts over with a grin.",
		"crosses off one more line of a list kept entirely in {g:his|her} head, and hums.",
	},
	["race.gnome.quest_progress.w09.004"] = {
		"All done out here. The walk back is the one part of this I can't optimize.",
		"Finished. Now the long trip back on short legs, the only flaw in an otherwise excellent design.",
	},
	["race.gnome.reputation_change.w09.001"] = {
		"They think better of me now. A people in exile learns that goodwill is worth more than gold.",
		"A little more trust earned. Gnomes keep careful records, and this goes in the good column.",
		"My standing improves. Ironforge taught my people what it means when strangers decide to trust you.",
	},
	["race.gnome.rest_enter.w09.001"] = {
		"A place to rest. First I'll find a chair my size, which will take a while, and then I'll rest twice as hard.",
		"Rest at last. My legs have been doing double work all day just to keep pace with the world.",
		"Somewhere safe to sit. A gnome recharges quickly, given a cushion and five minutes without explosions.",
	},
	["race.gnome.rest_enter.w09.002"] = {
		"climbs onto a bench meant for taller folk, legs swinging, and lets out a long, contented sigh.",
		"drags a stool closer to the warmth, pulls a crumpled notebook from a pocket, and promptly forgets to open it.",
	},
	["race.gnome.rest_enter.w09.003"] = {
		"Resting in borrowed rooms is a gnomish specialty by now. Unpack the essentials, claim the warmest spot, and the place is home enough for the hour.",
		"An inn, a bed, a door that shuts. Simple things. The exile taught us not to call them small.",
	},
]==])

NS:RegisterContextTexts("race:gnome", "enUS", "base_dialogues", [==[
	["race.gnome.npcd_flightmaster_bye.w09.001"] = {
		"Strap in twice; you're so light a gust could carry you off. There. Off you go.",
		"Hold the pommel, not the feathers. The last gnome I sent up spent the whole trip studying the wing joints.",
	},
	["race.gnome.npcd_flightmaster_open.w09.001"] = {
		"Climb up; I'll give you a boost. There's more saddle than gnome, so sit in the middle.",
		"Up you go. The beast hardly notices a gnome's weight, which means a smooth ride for you.",
	},
	["race.gnome.npcd_flightmaster_route.w09.001"] = {
		"Not long. Long enough to count the rivets on the harness, which I'm told every gnome does.",
		"Smooth enough. Gnomes usually spend it working out how to make it faster. Tell me if you solve it.",
	},
	["race.gnome.npcd_guard_bye.w09.001"] = {
		"Go carefully. Small folk get overlooked out there; sometimes that's a mercy, sometimes not.",
		"On your way. If anything big comes at you, I hear gnomes are very good at not being where it lands.",
	},
	["race.gnome.npcd_guard_danger.w09.001"] = {
		"Troggs. Wherever there's a cave there's a chance of them, and they've done your people harm enough already.",
		"Out there, being small means some beasts take you for a snack. Show them early that you're not.",
	},
	["race.gnome.npcd_guard_directions.w09.001"] = {
		"Keep to the edge of the street so the big folk don't tread on you, and follow the main road. Ask again if you lose it.",
		"I'd draw you a map, but you'd only improve it. Main road, then follow your nose; gnomes always do.",
		"You could work your way out of a clockwork maze; a few streets won't trouble you. Head for the busiest corner and ask there.",
	},
	["race.gnome.npcd_guard_open.w09.001"] = {
		"Hm? Ah, a gnome. Sorry, I was looking over your head. What is it?",
		"Gnomeregan's loss is a sorry business. If there's anything I can do for one of its people, say so.",
		"Gnomes: quick, small and polite. If every visitor were one of you I'd have nothing to do. Speak up.",
	},
	["race.gnome.npcd_innkeeper_bye.w09.001"] = {
		"Off you go. Mind the big boots on the road; not everybody looks where they step.",
		"Safe road. And when Gnomeregan is yours again, save me a room down there.",
		"Farewell! Come back with another idea; the last gnome left me three, and I haven't understood one of them yet.",
	},
	["race.gnome.npcd_innkeeper_news.w09.001"] = {
		"Word from Dun Morogh is that the troggs are still pouring out around Gnomeregan. I'm sorry; I know you'd rather hear something cheerful.",
		"People say Mekkatorque hasn't stopped planning to take your city back, not for a single day. Your people never give up, do they?",
		"The talk in Ironforge is of Thermaplugg again, still holed up below with his machines. A traitor in a tin palace, folk call him.",
	},
	["race.gnome.npcd_innkeeper_open.w09.001"] = {
		"Hello? Oh, down there! Come in. I keep a box by the bar for gnomes; climb up and we'll talk eye to eye.",
		"In, in. There's a stool with a step on it, built for your people. Don't let the others take it.",
	},
	["race.gnome.npcd_innkeeper_open.w09.002"] = {
		"A gnome! Sit by the fire and talk; your people always bring the best conversation through that door.",
		"Come in. I'll cut the bread small; I've learned gnomes eat like sparrows and chatter like a whole flock of them.",
	},
	["race.gnome.npcd_innkeeper_rest.w09.001"] = {
		"I'll give you the little room under the stairs. Don't laugh; for a gnome it's practically a hall.",
		"The beds are all built for bigger folk. You'll have so much room you could sleep sideways and never reach the edge.",
	},
	["race.gnome.npcd_innkeeper_sit.w09.001"] = {
		"Sit, sit. Your feet won't reach the floor, but nobody minds; half the gnomes I know swing them on purpose.",
		"Make yourself at home. Gnomes always find the coziest corner in a room; let's see which one you pick.",
	},
	["race.gnome.npcd_innkeeper_thanks.w09.001"] = {
		"You're welcome! Your people say thank you more than anyone I serve, and twice as fast.",
		"No trouble. A gnome's thanks always comes with a suggestion for the chimney. I'll think about it.",
	},
	["race.gnome.npcd_merchant_bye.w09.001"] = {
		"Good trading. If you improve that, bring it back and show me; I might buy it off you.",
		"Farewell. Mind the step; it's taller than it looks, for some of us.",
		"Go well. Gnomes always leave my shop with more questions than parcels. I've grown fond of that.",
	},
	["race.gnome.npcd_merchant_news.w09.001"] = {
		"Copper and tin are dear these days; the gnomes of Tinker Town buy up everything that comes in. Your folk keep the smelters busy.",
		"Word is the Deeprun Tram is running full. Half the passengers are gnomes off to Stormwind on some errand or other.",
	},
	["race.gnome.npcd_merchant_open.w09.001"] = {
		"I can see the top of a head over the counter, so it must be a gnome. What can I get you?",
		"Hop up on the crate, if you like. My counter was built for taller folk, but your coin is just as good.",
	},
	["race.gnome.npcd_merchant_open.w09.002"] = {
		"Ah, a gnome. You'll ask how everything works before you ask what it costs. Go ahead, I like the questions.",
		"Gnomes love to see what's inside a thing, I know. Look all you like; open it up and you've bought it.",
	},
	["race.gnome.npcd_merchant_thanks.w09.001"] = {
		"Thank you! Gnomes are the politest customers I have, and the competition is fierce.",
		"You're welcome. Come back and tell me how it held up; your people always report back, and in detail.",
	},
	["race.gnome.npcd_merchant_wares.w09.001"] = {
		"Small sizes in the corner: gloves and boots to fit a gnome. I keep them because nobody else bothers to.",
		"Wire, springs, little brass odds and ends, and warm cloaks for the mountain roads. Most of it goes to gnomes.",
	},
	["race.gnome.npcd_trainer_open.w09.001"] = {
		"A gnome. You'll grasp the idea before I've finished explaining it; the hard part will be the practice.",
		"Small stature, quick mind, and a head full of questions. Good; ask them all, but ask them between drills.",
	},
]==])
