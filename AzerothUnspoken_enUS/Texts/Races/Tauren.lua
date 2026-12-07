-- Base texts in English, ADR 0063: the lines of the tauren only (a rule that asks exactly this race and no class). One
-- source per pack, context "race:tauren": built at login only for a character of this race, let go otherwise (LANG-2).
-- The rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("race:tauren", "enUS", "base_combat", [==[
	["battle.tauren.01"] = {
		"The Earth Mother holds me up. And you, who holds you?",
		"I feel the earth beneath my hooves. She holds, and so do I.",
	},
	["victory.tauren.01"] = {
		"Go back to the Earth Mother. She judges no one.",
		"Lie down in the tall grass. The Earth Mother has room for everyone.",
	},
	["lowhp.10"] = {
		"Earth Mother... not yet. Let me finish the walk.",
		"I feel the grass calling me down. Wait, Mother. Wait a little longer.",
	},
	["race.tauren.battle.001"] = {
		"Come, then. I am as patient as a mountain, and twice as hard to move.",
		"You will need more than that to shift a tauren. Ask the centaur.",
		"My hooves are planted. Push, if you think you can.",
	},
	["race.tauren.battle.002"] = {
		"Earth Mother, steady my arm. Ancestors, keep my eyes clear.",
		"Spirits of my fathers' fathers, stand behind me now.",
		"Old ones of my line, count the blows with me.",
	},
	["race.tauren.battle.003"] = {
		"lowers {g:his|her} horns and paws the ground once, like a bull of the plains about to charge.",
		"snorts, and the sound alone makes the dust jump around {g:his|her} hooves.",
		"draws up to full height, which takes a while, and lets the enemy watch every inch of it.",
	},
	["race.tauren.lowhp.001"] = {
		"Bleeding, yes. Falling, no. Not yet.",
		"On the plains, wounded means slower. It does not mean finished.",
		"I have taken worse gorings than this. And here I stand.",
	},
	["race.tauren.threat.001"] = {
		"I am very slow to anger. You have just used all of it up.",
		"Walk away. I will not say it twice, and I will not need to.",
	},
	["race.tauren.victory.001"] = {
		"Done. Give me a moment; big hearts take their time slowing down.",
		"It is over. A tauren cools like a stone in the sun: slowly.",
		"That's that. Let me catch my breath. There is a great deal of me to fill.",
	},
	["race.tauren.victory.002"] = {
		"Whatever it was, it fought for its life. That deserves a moment of quiet before I move on.",
		"The circle turns: something ends, the earth takes it, something else grows. I only stood where the turning happened.",
		"No pride in this, only the work. My elders taught me to keep the two apart.",
	},
	["race.tauren.victory.003"] = {
		"The plains have stronger winds than you. Next!",
		"Hah! I have been shoved harder by a kodo calf.",
	},
	["race.tauren.battle.w08.001"] = {
		"For Mulgore, and for every tauren who walks far from it!",
		"By the plains that raised me, you picked the wrong road!",
	},
	["race.tauren.battle.w08.002"] = {
		"Size isn't everything. In my case, though, it's a fair start.",
		"Big, yes. Slow, no. Most learn the second part too late.",
		"Don't let the bulk fool you. Then again, everyone does.",
	},
	["race.tauren.battle.w08.003"] = {
		"stamps once, hard, and the ground answers with a dull thud that carries through the soles of everyone nearby.",
		"lets out a deep roar from the bottom of the chest, a challenge as old as the plains, and throws {g:his|her} weight forward.",
		"rolls {g:his|her} massive shoulders and comes on with the steady, unstoppable gait of a stampede that has made up its mind.",
	},
	["race.tauren.battle.w08.004"] = {
		"Breathe the way the elders of Mulgore teach: slow in through the nose, slow out. The fight comes no faster for hurrying.",
		"Easy. A stampede starts with one hoof. Choose where it lands.",
		"Patience first. The plains reward the one who waits for the charge, not the one who starts it.",
	},
	["race.tauren.battle.w08.005"] = {
		"Earth Mother, whoever falls here, take them gently. I'd rather it wasn't me.",
		"Earth Mother, watch this. I'd like to give you something to be proud of.",
		"Earth Mother, this ground is yours. Let me not shame it.",
	},
	["race.tauren.battle.w08.006"] = {
		"My people walked Mulgore end to end for generations. I can walk through you.",
		"The kodo don't stop for small things. Neither do I.",
		"Out of my path. A tauren on the move is a slow avalanche.",
	},
	["race.tauren.battle.w08.007"] = {
		"Ah, company. My hooves were starting to fall asleep.",
		"Good. My hooves were getting restless.",
		"Hunting season, then. Except I'm the one doing the choosing.",
	},
	["race.tauren.battle.w08.008"] = {
		"breathes out through flared nostrils, long and low, and goes very still before the first blow.",
		"snorts a short blast of breath, ears flat, the whole great body gathered like a bull at the gate.",
		"lowers {g:his|her} head and blows a long breath over the ground, like a bull deciding how the day will end.",
	},
	["race.tauren.battle.w08.009"] = {
		"My people outlasted the centaur for generations. I can outlast you for a minute.",
		"Quilboar, centaur, Grimtotem: they've all tried. Join the list.",
	},
	["race.tauren.battle.w08.010"] = {
		"Make myself a wall. Everything that wants to get past has to go through a tauren first.",
		"All this weight was made for something. Let it be for standing here.",
		"Big enough to block a doorway, big enough to block this. Plant and hold.",
	},
	["race.tauren.battle.w08.011"] = {
		"Hear that? That's my heart drumming. It drums louder than yours.",
		"My people have drums for this. I'll make do with my heartbeat.",
	},
	["race.tauren.battle.w08.012"] = {
		"tosses {g:his|her} head once, horns cutting the air, and every bit of the plains' patience goes out of {g:his|her} eyes.",
		"draws breath until the chest swells like a drumskin, then lets it out as a roar that rolls along the ground.",
	},
	["race.tauren.battle.w08.013"] = {
		"If this is my last hunt, the earth already knows where to find me.",
		"I don't fear the grass over me. I just don't want it yet.",
		"Every hunt might be the last. The elders say that's why you walk into each one with your eyes open.",
	},
	["race.tauren.battle.w08.014"] = {
		"Another one who thinks a tauren is a slow target. I'll let them enjoy that thought for a moment.",
		"They always aim for the middle. With a tauren, the middle is very large. Fair enough.",
	},
	["race.tauren.battle.w08.015"] = {
		"Thunder Bluff stands on high rock for a reason. So do I.",
		"You won't move me. I come from a city built on cliffs.",
		"Cliffs don't step aside. Neither do the people who live on them.",
	},
	["race.tauren.battle.w08.016"] = {
		"Something will die here. The hunt teaches you to thank it, whichever of us it turns out to be.",
		"Whatever falls, I'll give thanks for it afterward. That's the bargain my people keep with the hunt.",
	},
	["race.tauren.battle.w08.017"] = {
		"Hm. You're not a plainstrider, but you'll do.",
		"Not what I was hunting, but I'm not fussy.",
	},
	["race.tauren.battle.w08.018"] = {
		"settles into the ground as if putting down roots there, hooves wide, head low, waiting.",
		"sinks a little lower, weight spread over both hooves, solid as a standing stone of the plains.",
	},
	["race.tauren.lowhp.w08.001"] = {
		"A tauren falls like an old tree: slowly, and not today.",
		"It takes a lot to bring down something this size. You're not there yet.",
		"Wounded, yes. But there's a great deal of me left to get through.",
	},
	["race.tauren.lowhp.w08.002"] = {
		"The ground looks very soft from here. Don't lie down. Don't you dare lie down.",
		"My legs are asking to kneel. Tell them no. Kneeling comes afterward, with thanks, not now.",
	},
	["race.tauren.lowhp.w08.003"] = {
		"You've made me angry and dizzy at once. Only one of those will pass.",
		"Fine. I'm bleeding. Now you've made a tauren bleed, and that rarely ends well for anyone.",
		"This is the part where people expect a tauren to topple. I've never had much use for expectations.",
	},
	["race.tauren.lowhp.w08.004"] = {
		"sways like a great tree in a high wind, then sets {g:his|her} hooves and refuses to go down.",
		"breathes in ragged gusts, blood darkening the fur, but the head comes up again, horns and all.",
		"staggers half a step, catches the ground with all {g:his|her} weight, and stays upright out of sheer stubbornness.",
	},
	["race.tauren.lowhp.w08.005"] = {
		"Earth Mother, I'm not ready to lie down in you. Wait for me a while longer.",
		"Mother of us all, I hear you. Not now. I'll walk to you on my own hooves someday, not like this.",
	},
	["race.tauren.lowhp.w08.006"] = {
		"Bleed a tauren and you only teach it to charge harder!",
		"There's the blood. Now we're both serious.",
	},
	["race.tauren.lowhp.w08.007"] = {
		"Slow down inside. Panic is a stampede; it tramples the one who started it.",
		"The plains teach this much: when you bleed, don't run blind. Breathe. Look. Choose.",
	},
	["race.tauren.threat.w08.001"] = {
		"Stampedes part around a tauren who stands still. You are a great deal less than a stampede.",
		"Go. I'd rather leave you to the grass than put you under it.",
		"Walk away. A tauren gives one warning; the second is given by the hooves.",
	},
	["race.tauren.threat.w08.002"] = {
		"The Earth Mother takes everything back in the end. Don't ask me to hurry her.",
		"Turn around, and the earth won't have to make room for you today.",
	},
	["race.tauren.victory.w08.001"] = {
		"Thank you for the fight. That's how my people end a hunt, and I won't be the one to break the habit.",
		"A word of thanks for what fell. The hunt asks it of every tauren, even after a fight nobody wanted.",
	},
	["race.tauren.victory.w08.002"] = {
		"stands over the fallen a moment with one hand raised, palm open, in the quiet thanks of the plains.",
		"lowers {g:his|her} head over the stillness for the space of one breath, then turns away.",
	},
	["race.tauren.victory.w08.003"] = {
		"Hah. You fought like a quilboar with a grudge. I respect that.",
		"Good fight. I'll remember you when I'm old and boring.",
		"Phew. More work than chasing down a runaway kodo.",
	},
	["race.tauren.victory.w08.004"] = {
		"The heart slows the way a herd slows: the leaders first, then the rest. Give it time.",
		"Breath coming back to me in big slow pulls, like water filling a hoofprint.",
		"Slow breaths. In through the nose, out like a kodo at the top of the climb to the bluff.",
	},
	["race.tauren.victory.w08.005"] = {
		"Tell the others a tauren stands here. Let them think twice.",
		"Next one should bring friends. Lots of friends.",
		"Down, and staying down. The plains breed us tough.",
	},
	["race.tauren.victory.w08.006"] = {
		"It's over. On the plains you don't gloat; you check the wind, and you move on.",
		"Over. The elders would say: don't stand over it too long, or you start to think you're the reason the world turns.",
	},
	["race.tauren.victory.w08.007"] = {
		"And that's why you don't startle a tauren.",
		"Lesson for the next one: never get between a tauren and the road.",
		"Should have walked around me. Most things do.",
	},
	["race.tauren.victory.w08.008"] = {
		"shakes out {g:his|her} mane and lets the heat of the fight steam off {g:him|her} slowly.",
		"plants both hooves and stands there breathing like a bellows, enormous and unhurried.",
	},
	["race.tauren.victory.w08.009"] = {
		"Even a needed death sits heavy. My people don't pretend otherwise, and neither will I.",
		"Every life the earth takes back leaves a little weight on the one who sent it there. Fine. I can carry weight.",
		"Finished. I'll carry the weight of it a little while, the way the elders say a hunter should, and then set it down.",
	},
	["race.tauren.victory.w08.010"] = {
		"Cairne keeps the peace of his people. Here, I kept a little of it too.",
		"Another tale for the tellers at Thunder Bluff, if they want it. I'd rather they told it short.",
	},
	["race.tauren.victory.w08.011"] = {
		"That went well. I only tripped over my own hooves once, and nobody saw.",
		"Not bad. A little more grace and I'd be mistaken for a night elf. A very large night elf.",
	},
	["race.tauren.victory.w08.012"] = {
		"Earth Mother, it's done. Turn your eyes elsewhere; there's nothing more to see here.",
		"It's finished. May An'she and Mu'sha look kindly on whatever's left of this place.",
	},
	["race.tauren.victory.w08.013"] = {
		"Each fight leaves the hooves a little surer. That's how a calf learns the herd's pace, the herders say.",
		"One fight more, a little strength more. The plains are patient teachers, and they never let you skip a lesson.",
	},
	["race.tauren.victory.w08.014"] = {
		"Over. The herd doesn't stop because one wolf fell; neither do I.",
		"Good. Back to walking. A tauren is happiest with miles under the hooves.",
		"That's settled. Now, which way was I going? Ah. Forward.",
	},
	["race.tauren.victory.w08.015"] = {
		"flicks an ear, as if at a fly, and looks around for anything else that might want trouble.",
		"tilts {g:his|her} head at the fallen foe with mild curiosity, the way a kodo regards a fence it has just walked through.",
	},
	["race.tauren.victory.w08.016"] = {
		"The wind will move over this spot as if nothing happened. On the plains I learned to find that comforting.",
		"Soon there'll be no sign of this. The land forgets quarrels faster than any of us. My people call that mercy.",
	},
	["race.tauren.victory.w08.017"] = {
		"Hooves, horns and a bad temper. You met all three.",
		"That's what happens when you wake a tauren's temper. It takes a long time to wake, and longer to sleep.",
	},
]==])

NS:RegisterContextTexts("race:tauren", "enUS", "base_spells", [==[
	["race.tauren.attack.001"] = {
		"Feel the weight of the plains!",
		"This one comes from Mulgore!",
		"Down you go, like grass under the herd!",
	},
	["race.tauren.buff.001"] = {
		"Go, with the strength of the Earth Mother under your feet.",
		"There. Now stand a little more like a mountain.",
	},
	["race.tauren.heal.001"] = {
		"Breathe. The earth heals slowly, but it always heals.",
		"Easy. Let the wound close the way grass closes over a trail.",
	},
	["race.tauren.heal.w06.001"] = {
		"Rest a moment. The Earth Mother is patient with the wounded, and so am I.",
		"Lean on me if you need to. These shoulders were made for carrying.",
		"Slowly. Even the kodo stop to rest after a long march.",
	},
	["race.tauren.buff.w07.001"] = {
		"Hooves planted. Whatever comes can come.",
		"Set like the great totems of Thunder Bluff. Push if you like.",
	},
	["race.tauren.heal.w07.001"] = {
		"The elders of Mulgore say a wound is only the land asking you to walk more slowly for a while.",
		"In Mulgore the elders teach that a hurt is the Earth Mother's way of slowing a hurried step. Slower, then.",
	},
	["race.tauren.attack.w08.001"] = {
		"Here's a greeting from Mulgore!",
		"Take that back to whoever sent you, with a tauren's compliments!",
		"One more, and heavier!",
	},
	["race.tauren.attack.w08.002"] = {
		"puts the whole of {g:his|her} considerable weight behind the blow.",
		"drives forward with a snort, every bit of tauren bulk following through.",
		"strikes with the unhurried certainty of a falling tree.",
	},
	["race.tauren.attack.w08.003"] = {
		"Again. Patient as the herd, heavy as the herd.",
		"Strike, breathe, strike. Like hooves on hard ground, steady and without end.",
		"One blow, then the next. A stampede is only many small steps, all in the same direction.",
	},
	["race.tauren.attack.w08.004"] = {
		"Tauren are slow, you thought? Say that again.",
		"I'm big. That doesn't mean I miss.",
	},
	["race.tauren.buff.w08.001"] = {
		"Something settles in, deep as roots. Good. Now the road.",
		"Ready. The plains taught me to make ready before the stampede, not during it.",
		"There. A tauren prepares the way a herd prepares for the dry season: early, and without complaint.",
	},
	["race.tauren.buff.w08.002"] = {
		"Set. Whatever the road throws, it'll have to throw it at a tauren.",
		"There. All of this, ready at once. That's a lot of ready.",
	},
	["race.tauren.buff.w08.003"] = {
		"rolls {g:his|her} neck until it cracks, then waits a moment longer, letting the readiness settle into the bones.",
		"stamps each hoof once, left then right, testing the ground the way one does before a long walk.",
	},
	["race.tauren.buff.w08.004"] = {
		"Go with something of the wild in you, {target}. It'll keep you.",
		"There. Carry that with you; it's a gift the land makes through me.",
	},
	["race.tauren.buff.w08.005"] = {
		"One more ready for the road. A tauren likes a herd that's well prepared.",
		"That should hold a while. Like a good hide over a lodge pole: you forget it's there until the wind picks up.",
	},
	["race.tauren.heal.w08.001"] = {
		"Mending. Hide grows back thick on my people; we were made for thorns and long roads.",
		"Tauren skin is thick and tauren bones are thicker. This will knit.",
		"The body of a tauren is a stubborn thing. It mends out of spite, I think.",
	},
	["race.tauren.heal.w08.002"] = {
		"Better. That was a lot of tauren to patch up.",
		"There. Mending something my size takes patience, and I'm made of the stuff.",
		"Good. Big bodies need big repairs; luckily mine sits still for them.",
	},
	["race.tauren.heal.w08.003"] = {
		"Thank you, Earth Mother, for a body that heals. I'll try to give it fewer reasons.",
		"The Earth Mother made us to mend. I'm grateful, even when I make her work hard at it.",
		"Earth Mother, you gave my people thick hides for a reason. I keep finding out which.",
	},
	["race.tauren.heal.w08.004"] = {
		"Careless. A plainstrider that walks into a thorn bush learns; I should manage at least as much as a plainstrider.",
		"A hunter of the plains would laugh at that wound. Not at the wound: at how I got it.",
	},
	["race.tauren.heal.w08.005"] = {
		"That will do. The herd moves on, and so do I.",
		"Back on my hooves. There's still ground to cover.",
		"Good. Now the rest of me can catch up with the part that's still angry.",
	},
	["race.tauren.heal.w08.006"] = {
		"lets out a long, rumbling breath and rolls {g:his|her} great shoulders, testing that everything still turns the way it should.",
		"flexes one enormous hand, then the other, and grunts in quiet approval.",
		"shifts weight from hoof to hoof, slowly, as the hurt drains out of the big frame.",
	},
	["race.tauren.heal.w08.007"] = {
		"Linen enough for a sail, just to wrap one tauren arm. The cloth merchants must love us.",
		"A bandage made for a human barely goes round my wrist. I tie two together and call it craft.",
	},
	["race.tauren.heal.w08.008"] = {
		"Barely a mouthful for a tauren. They should sell these by the bucket.",
		"Tiny bottle, big tauren. The sums don't work, but the potion does.",
	},
	["race.tauren.heal.w08.009"] = {
		"Closed. The elders say every scar is a story the body keeps for you. Mine is getting talkative.",
		"Another mark to carry. In Mulgore the grizzled hunters wear theirs without fuss; I'll try to do the same.",
	},
	["race.tauren.heal.w08.010"] = {
		"Pain passes like a dry wind over Mulgore. It bends the grass; it never takes the roots.",
		"This will pass. The plains see a hundred hot winds a summer and stay green underneath.",
	},
	["race.tauren.heal.w08.011"] = {
		"Don't move, {target}. The Earth Mother is slow, but she misses nothing.",
		"Easy. Let the earth do its work; it has been mending things longer than any of us.",
		"There. You'll ache like a plainstrider that lost a race, but you'll walk.",
	},
	["race.tauren.heal.w08.012"] = {
		"Hold out your arm. No, I'm not going to sit on it.",
		"You're mended. Next time stand behind me; there's plenty of room back there.",
		"All patched. Try to get hit less; I can't make this out of nothing forever.",
	},
	["race.tauren.heal.w08.013"] = {
		"bows {g:his|her} great head toward the wounded one and murmurs to the Earth Mother in the low tongue of the plains.",
		"lays a huge, careful hand near the hurt and hums deep in the chest, a sound like hooves far off.",
		"speaks softly to the earth, then to the wounded, in the same patient voice.",
	},
	["race.tauren.heal.w08.014"] = {
		"In Mulgore, they say a healer is only someone who stops walking for another. I stopped.",
		"Mending someone is like sharing water on a dry road. Nobody keeps count, and everybody remembers.",
	},
	["race.tauren.heal.w08.015"] = {
		"Strong again. The herd is stronger with you in it.",
		"Go on, {target}. On the plains nobody gets left behind.",
		"Go. The Earth Mother didn't mend you so you could stand there watching.",
	},
	["race.tauren.heal.w08.016"] = {
		"The spirits were kind just now. I'll thank them when there's time, and there's never time.",
		"Another one mended. The Earth Mother lends; she never gives outright. Someday I'll owe a great deal.",
	},
	["race.tauren.rezother.w08.001"] = {
		"The Earth Mother gives you back, this once. Get up slowly.",
		"Not yet. The earth said not yet, and I agree with it.",
		"Breathe. The grass can wait for you a while longer.",
	},
	["race.tauren.rezother.w08.002"] = {
		"I think the spirit had already turned its face away. I called, and it looked back.",
		"My people say the dead walk the long road to the ancestors. This spirit I called from its first few steps.",
		"Life went back in like water into dry ground: slowly, then all at once. The Earth Mother allowed it.",
	},
	["race.tauren.travel.w08.001"] = {
		"My people walked for generations to get anywhere. I close my hand on a stone and skip the walking. The ancestors would have questions.",
		"A whole road folded into a pebble. Somewhere an elder of Mulgore is shaking a horned head at me.",
		"The stone warms, and a week of walking simply does not happen. The tauren who crossed Kalimdor on foot would call it cheating, and they would be right.",
	},
]==])

NS:RegisterContextTexts("race:tauren", "enUS", "base_life", [==[
	["death.tauren.01"] = {
		"Earth Mother... I come back to you...",
		"The grass is soft beneath me. Is that your hand, Earth Mother?",
	},
	["rez.tauren.01"] = {
		"The Earth Mother has returned me to the path. I will walk it with more respect.",
		"The land has set me back on my hooves. I owe it a lighter step.",
	},
	["race.tauren.levelup.w08.001"] = {
		"Stronger. Like a calf growing into the herd: you never see it happen, and then one day you're keeping pace with the leaders.",
		"A little more to me than yesterday. The elders say a tauren never stops growing, only slows down. Today I believe them.",
	},
	["race.tauren.levelup.w08.002"] = {
		"Even bigger, somehow. Doorways of the world, I apologize in advance.",
		"Stronger again. Somebody warn the low ceilings.",
	},
]==])

NS:RegisterContextTexts("race:tauren", "enUS", "base_exploration", [==[
	["zone.plains.02"] = {
		"The grass bends and rises again. So the Earth Mother taught us.",
		"Tread lightly. The Earth Mother rests beneath the grass, and her sleep feeds us all.",
	},
	["muse.tauren.01"] = {
		"Every hoof leaves a print, and the rain washes it away. The land remains.",
		"Take from the land what you need, and give back what you can. The rest follows.",
	},
	["race.tauren.muse.001"] = {
		"When I close my eyes I still hear the grass of Mulgore hissing against the legs of the kodo. Some sounds you carry inside, like water in a skin.",
		"I was still a calf when I first saw the plains from the top of the bluffs. I have walked far since, and nothing has looked as wide.",
		"The smell of a herd: warm dung and crushed sage. I would not have called it sweet once. Now I would trade a good deal for one breath of it.",
	},
	["race.tauren.muse.002"] = {
		"Smaller folk keep asking if I tread heavily. Only on their toes, and only by accident.",
		"Every chair I sit in creaks a warning. I choose to take it as a greeting.",
	},
	["race.tauren.muse.003"] = {
		"An'she by day, Mu'sha by night: the two eyes of the Earth Mother, so I was taught. Wherever I go, one of them is open.",
		"The sun and the moon are the Earth Mother's eyes. I have never once walked unwatched, and mostly that is a comfort.",
		"The elders say the sun and the moon are her eyes. Then there is no road so far that she cannot see me on it.",
	},
	["race.tauren.muse.004"] = {
		"By the fire the elders braid feathers into the young ones' manes and say the name of every ancestor as they go. I have forgotten half the names I was given. The ancestors, I think, are patient.",
		"Somewhere in me the old voices keep counting my line, name after name. When I am quiet enough, I can almost hear them at it.",
	},
	["race.tauren.muse.005"] = {
		"A hunter of my people thanks the beast before the knife and again after. I have never found a reason to stop.",
		"The hunt takes a life, so we owe it words. A plainstrider, a kodo, a prairie wolf: each one has had its thanks from me.",
		"Kill clean, waste nothing, say thank you. That was the whole lesson, and it took me years to learn it.",
	},
	["race.tauren.muse.006"] = {
		"My people measured a journey in days of walking and in sleeps under the open sky. Everyone else seems to measure it in complaints.",
		"A tauren never runs from a fight. We just walk away from it very fast, which is quite different.",
	},
	["race.tauren.muse.007"] = {
		"Wherever the road takes me, part of me is still standing on the mesa, watching the grass turn silver when the wind rolls it over.",
		"Below the bluffs of Mulgore there is a spot where the air smells of water and stone. I go back there in my head more often than I admit.",
	},
	["race.tauren.muse.008"] = {
		"presses a broad palm flat against the earth for a moment, as if making sure that someone below is still there.",
		"lowers {g:his|her} great head and murmurs a few words to the earth, the way one greets an elder in passing.",
		"stamps one hoof, softly, and waits a moment, as though for an answer from the ground.",
	},
	["race.tauren.muse.009"] = {
		"When the centaur had us hemmed in, it was orcs who came to our side. I do not forget a debt like that, and neither does Cairne.",
		"Cairne gave his hand to Thrall when few would have. The more roads I walk, the more wisdom I see in that hand.",
	},
	["race.tauren.muse.010"] = {
		"Patience is a thing of the plains. Grass is in no hurry, and in the end it covers everything.",
		"My people learned to wait out the dry season. Most troubles are only a dry season with a louder voice.",
		"The young ones always want to run ahead. The old kodo at the back of the herd gets there just the same.",
	},
	["race.tauren.muse.011"] = {
		"When I go back to the earth, I hope I go back light. Not much owed, not much taken, a few good tracks left behind me.",
		"One day the grass will grow up through my bones, and that is as it should be. Until then, I mean to walk.",
		"My people do not fear the return to the earth. We only ask to reach it having lived properly first.",
	},
	["race.tauren.muse.012"] = {
		"My horns have knocked down more lanterns than enemies. I have stopped apologizing to innkeepers; they only sigh now.",
		"Ducking under lintels, minding my horns on low branches. The world was not measured for a tauren, but I fit myself into it.",
	},
	["race.tauren.subzone_enter.001"] = {
		"{subzone}. I read this place the way my people read any stretch of land: water first, then shelter, then who else is watching.",
		"{subzone}. I lift my nose to the air before my eyes have finished looking. An old habit of the plains.",
		"{subzone}. I test the ground with a hoof, as if it might tell me its name in its own way.",
	},
	["race.tauren.landmark.w02.01"] = {
		"{landmark}. I walk in slowly, as one walks into another family's camp: eyes low, hands open.",
		"{landmark}. Every place with a name has a heart. I look for it: a fire, a well, an old one telling stories.",
	},
	["race.tauren.subzone_enter.w02.01"] = {
		"pauses on the edge of {subzone}, nostrils wide, letting the wind say what it knows before taking another step.",
		"sets each hoof down with care on entering {subzone}, as if the ground deserved to be asked first.",
	},
	["race.tauren.landmark.w08.001"] = {
		"{landmark}. Every name on the land was given by someone, and most of them stood a head shorter than me.",
		"{landmark}. Named by smaller folk, like most places. The land under it, I suspect, keeps an older name to itself.",
		"{landmark}. My people would have asked the land what it wished to be called. Others simply choose, and the land puts up with it.",
	},
	["race.tauren.landmark.w08.002"] = {
		"stops at the edge of {landmark} and takes it in slowly, the way a herd leader looks over fresh grazing before leading anyone in.",
		"slows on reaching {landmark} and looks it over carefully, judging how much room it has for someone of {g:his|her} size.",
		"comes into {landmark} with the patient, measuring gaze of the plains people, missing nothing and hurrying nowhere.",
	},
	["race.tauren.muse.w08.001"] = {
		"Every doorway in the world is a small lesson in humility. I bow to most of them, and the rest I pay for with a bruise.",
		"Doorframes have taught me more courtesy than any elder. You learn to bow quickly when the lintel offers to do it for you.",
	},
	["race.tauren.muse.w08.002"] = {
		"Other people's cups vanish in my hand. I drink from them the way one holds a bird's egg: two fingers, and no sudden thoughts.",
		"A goblin's mug holds about one swallow for a tauren. I make it last three, out of politeness, and nobody is fooled.",
		"Teacups. Delicate little things with a handle my finger will not go through. I hold them in my palm like water I am carrying to someone.",
	},
	["race.tauren.muse.w08.003"] = {
		"Yes, it's a tail. No, it does not want to be held. It has firm opinions about flies, and that is all.",
		"The tail is for flies, not for comment. Thank you.",
		"Every tauren has one. It swats flies and keeps its own counsel. I'd ask you to do the same.",
	},
	["race.tauren.muse.w08.004"] = {
		"Our dead rest at the Red Rocks, high and in the open, where the wind can visit them. No graveyard elsewhere has pleased me half as well.",
		"Other peoples put their dead behind walls and gates. Ours lie at the Red Rocks with the sky for a roof. I know which I would choose.",
		"When I think of endings, I think of the Red Rocks: bare stone, open air, and the grass of Mulgore stretching away below. A good place to be finished.",
	},
	["race.tauren.muse.w08.005"] = {
		"A kodo forgets nothing that matters to a kodo: water, grass, the way home. As lists to live by go, it is not a bad one.",
		"Kodo are slow, everyone says. Nobody adds that a kodo never gets lost. I would make that trade.",
		"Watch an old kodo cross the plains and you will see no wasted step. It knows where the water is. Most of us are still guessing.",
	},
	["race.tauren.muse.w08.006"] = {
		"The elders count our history in roads: generation after generation of walking, with the centaur at our heels. Every step I take for my own reasons would have looked like a luxury to them.",
		"My people wandered so long that wandering became a kind of house. Now we have a real one on the bluffs, and some of us still cannot stay in it.",
	},
	["race.tauren.muse.w08.007"] = {
		"Plainstriders. All legs and opinions. If one has never chased you, you have not really seen Mulgore.",
		"Never turn your back on a plainstrider. It won't hurt you much, but it will make sure you never forget it.",
		"Plainstriders run as if their legs were borrowed and already overdue.",
	},
	["race.tauren.muse.w08.008"] = {
		"Before I eat, I give the Earth Mother a word. Not a long one. She has a great many mouths to listen to.",
		"A word of thanks to the Earth Mother before food. She made the grass, the grass made the beast, the beast made supper. It seems only fair to start at the top.",
		"My people do not eat in silence. One short word for the Earth Mother first, then the meal, then the talking.",
	},
	["race.tauren.muse.w08.009"] = {
		"In thick forest I miss the horizon the way one misses a friend. Trees are fine. I just like to see what is coming while it is still a day's walk off.",
		"Among close trees my eyes keep reaching for distance and finding bark. Someone raised on the plains never quite stops looking for the edge of the world.",
	},
	["race.tauren.muse.w08.010"] = {
		"Hot country is hard on a body made for the winds of the plains. I carry a whole hide on my back and cannot take it off.",
		"Fur is a fine thing until the sun leans on it. Then a tauren learns to love shade the way others love gold.",
		"Every dry land I cross, I envy the bald races a little. Only a little, and only until the wind turns cold.",
	},
	["race.tauren.muse.w08.011"] = {
		"Through my hooves I can feel a cart coming before I hear it. The ground is always talking. Most folk simply wear too much leather on their feet to hear it.",
		"Hooves are not only for walking. Stay still long enough and they tell you who else is moving across the land.",
		"The earth carries news faster than any runner. Something heavy shifts a mile off, and a tauren standing quietly feels it come up through the bone.",
	},
	["race.tauren.muse.w08.012"] = {
		"The goblins of the Venture Company drill into Mulgore as if the earth were a barrel to be tapped. Some wounds the land forgives slowly. I am slower.",
		"I know what the Venture Company leaves behind: stumps, slag, and holes where water used to rise. I have a long memory for such things.",
		"Every Venture Company rig in Mulgore is a nail driven into a living thing. My people pull the nails out; the goblins drive more. It is a long argument.",
	},
	["race.tauren.muse.w08.013"] = {
		"The Darkspear laugh at things I would mourn, and mourn things I would laugh at. We get on better than that sounds.",
		"Trolls talk fast, move loose and always have a joke ready. Next to them I feel like a hill that has been invited to a dance.",
		"A troll will joke on the edge of a cliff; a tauren checks the edge first. Together the climb down usually goes well, and the argument goes on.",
	},
	["race.tauren.muse.w08.014"] = {
		"Orcs carry their anger close to the skin, like a coal kept in the hand. My people bury ours deep and let it cool. Between us we make a decent fire.",
		"An orc decides in a breath; a tauren decides in a season. Thrall seems to know when to ask which of us.",
		"The orcs run hot and the tauren run long. Put us on the same road and we both arrive, just not at the same hour.",
	},
	["race.tauren.muse.w08.015"] = {
		"The Forsaken smell of grave earth and bitter herbs, and my nose objects every time. Our elders hope the dead can be healed. I try to hope it with them, from a little upwind.",
		"It was tauren voices that spoke for the Forsaken before the Horde, people say, believing that what is broken might be mended. Some days, walking beside one of them, I believe it too.",
	},
	["race.tauren.muse.w08.016"] = {
		"People ask whether a tauren is hard to feed. Only for whoever's cooking.",
		"Feeding a tauren is easy. You just need a second pot, and a third for later.",
		"A tauren at your table is an honor. A tauren in your larder is a siege.",
	},
	["race.tauren.muse.w08.017"] = {
		"runs a thumb along one horn, feeling for nicks, the way others check the edge of a blade.",
		"rubs a smudge of dust from one horn with the heel of a hand, unhurried, like someone tidying a small shrine.",
		"turns {g:his|her} head to catch the light on one horn and studies a fresh scratch with mild disapproval.",
	},
	["race.tauren.muse.w08.018"] = {
		"The leatherworkers of Thunder Bluff say a good drum is the beast still speaking to the camp it fed. I think of that whenever the drums start up.",
		"A hide stretched over a frame, and the animal that fed a camp has a voice again. That is how the leatherworkers on the bluffs explain their drums, and I have never heard it explained better.",
	},
	["race.tauren.muse.w08.019"] = {
		"When a gust comes from nowhere on open ground, the elders say an ancestor has stopped to look us over. I stand a little straighter, just in case.",
		"A sudden wind across the grass is an ancestor passing, or so the elders tell it. I have never sworn to it. I still mind my manners when it blows.",
	},
	["race.tauren.muse.w08.020"] = {
		"Anything worth deciding is worth sleeping on. Twice, if it has horns.",
		"Give a hard choice two sleeps. If it still looks the same afterward, it was the right one.",
		"A tauren never decides on an empty stomach or a short sleep. Most regrets start with one or the other.",
	},
	["race.tauren.muse.w08.021"] = {
		"The Barrens are Mulgore with the kindness boiled out. Same sky, same distances, but the grass has stopped arguing with the sun.",
		"Cross out of Mulgore and the land changes its mind: gold where there was green, dust where there was water. My hooves feel the difference before my eyes.",
		"Mulgore is the Earth Mother smiling. The Barrens are the same face, squinting into the sun.",
	},
	["race.tauren.muse.w08.022"] = {
		"The lifts of Thunder Bluff creak like old knees and have carried every tauren I know. I trust them more than most bridges built by smaller hands.",
		"Riding a lift up the bluff, you feel the whole city lean on its ropes. Strange that the creaking is what makes me feel at home.",
		"Smaller folk eye the lifts of Thunder Bluff as if they might drop. They might. In all the time my people have used them, they simply have not.",
	},
	["race.tauren.muse.w08.023"] = {
		"Cairne has seen more winters than anyone has bothered to count, and still he stands straighter than the totems. When I am weary I think of that, and stand up too.",
		"Cairne carries his years the way a kodo carries its pack: without complaint, and without pretending they weigh nothing.",
		"Old as the bluffs, some say of Cairne, and about as easy to move. My people could do worse than to lean on him. We have done worse, long ago.",
	},
	["race.tauren.muse.w08.024"] = {
		"Not every tauren walks with Cairne. The Grimtotem keep their own counsel, and keep it sharp. It is hard to watch the horizon with one eye and your own people with the other.",
		"Magatha Grimtotem sits on Elder Rise and smiles at Cairne. I have seen warmer smiles on a prairie wolf over a fallen calf.",
	},
	["race.tauren.muse.w08.025"] = {
		"The elders do not speak of the centaur with heat. They speak of them as one speaks of a drought: something that came, and took, and will come again if we forget.",
		"In Mulgore the oldest warriors speak of the centaur flatly, without curses. That calm frightens me more than any war cry would.",
	},
	["race.tauren.muse.w08.026"] = {
		"The quilboar build their homes from thorns and dare the world to touch them. I understand the impulse. I just think a fence of briars keeps out friends as well.",
		"Quilboar burrow into briars and bristle at everything that passes. My people chose the opposite: high open ground where anyone can see us coming, and we can see them.",
	},
	["race.tauren.muse.w08.027"] = {
		"Hooves were made for grass. On a stone floor every step I take sounds like a small parade arriving.",
		"Stone floors turn my walk into a drumroll. I would tiptoe, if hooves knew how it was done.",
	},
	["race.tauren.muse.w08.028"] = {
		"To most travelers grass is just grass. In Mulgore even the young can tell you which blades the kodo want, which they leave, and which mean water is close.",
		"I cannot cross a meadow without reading it: grazed here, untouched there, greener in the hollow where the water sits. It is like reading a letter nobody else can see.",
		"Show a tauren a field and we see a ledger: how many beasts it could feed, for how long, and where it is thirsty.",
	},
	["race.tauren.muse.w08.029"] = {
		"A tauren's legs are the oldest road there is. Kodo, wind riders, zeppelins: all very well, but my people crossed Kalimdor on foot, and part of me still thinks that is the honest way.",
		"There is a way of knowing a land that only walking gives. My hooves have it. A saddle never will.",
	},
	["race.tauren.muse.w08.030"] = {
		"A goblin zeppelin is a wonder, built by someone who has never had to think about horns. I spend every crossing bent like an old tree.",
		"Zeppelins: built by goblins, measured for goblins, sold to everyone. I spend each crossing folded up like a tent.",
	},
	["race.tauren.muse.w08.031"] = {
		"Beneath Spirit Rise lie the Pools of Vision. I have heard the water there shows what is hidden. I have never been in a hurry to look.",
		"The water under Spirit Rise is said to show what eyes cannot. Some things, I think, are best left to the water.",
		"Some of my people go down to the Pools of Vision for answers. I have always thought a question should be ready for its answer first.",
	},
	["race.tauren.muse.w08.032"] = {
		"Roofs are a kindness, but I sleep best where the first thing I see on waking is the sky. My people slept under it so long that it still feels like the proper blanket.",
		"Give me a hide on the ground and the open sky above it, and I will sleep like a stone. Under a roof I dream about the roof.",
	},
	["race.tauren.muse.w08.033"] = {
		"Never argue with a kodo about the road. It will win, and it will take its time doing it.",
		"You can lead a kodo almost anywhere. Hurrying one is another matter entirely.",
		"A kodo has two speeds: slow, and slower out of spite. Plan accordingly.",
	},
	["race.tauren.muse.w08.034"] = {
		"Every young tauren passes through Camp Narache and its rites: strength, vision, wisdom. Strength was the easy one to understand. I am still working on the other two.",
		"Narache sends its young out to prove strength, then vision, then wisdom, in that order. I sometimes suspect the order was a joke the elders played on us.",
	},
	["race.tauren.muse.w08.035"] = {
		"Mulgore is never silent; the wind sees to that. In still places I keep lifting my head, as if someone had stopped speaking mid-word.",
		"Where I come from the wind talks all day across the grass. A windless place makes me uneasy, like a room where everyone has just gone quiet.",
	},
	["race.tauren.muse.w08.036"] = {
		"Goblin children stare at my horns as if I might lend them out. One day I may bend down and let one of them try. One day.",
		"Small folk look up at a tauren the way they look at a cliff: will it move, and which way?",
		"Most people speak to my chest. It is where their eyes land first, and climbing the rest of the way seems to tire them.",
	},
	["race.tauren.muse.w08.037"] = {
		"There are lands where the earth is sick, Felwood and the plagued north across the sea among them. Standing on them is like holding the hand of someone with a fever.",
		"Walk on poisoned ground and the hooves know first: a wrongness that comes up through the bone. I would rather not learn more of it than I must.",
	},
	["race.tauren.muse.w08.038"] = {
		"rolls {g:his|her} great shoulders and stretches until the joints crack like dry branches.",
		"shifts {g:his|her} weight from hoof to hoof, slow as a herd beast settling in for a long wait.",
		"lets {g:his|her} head hang for a moment, then lifts it again, the way a kodo shakes off a mile.",
	},
	["race.tauren.muse.w08.039"] = {
		"lets out a long huff through broad nostrils, the sound a kodo makes when it has decided not to be impressed.",
		"snorts softly, a low rumble from somewhere deep in the chest, and goes back to waiting.",
	},
	["race.tauren.muse.w08.040"] = {
		"The carvers on the bluffs say every great totem holds a story, one face stacked above another. I wonder sometimes whose faces will be stacked up there in a hundred years.",
		"Each face on a totem is someone's story, if the carvers of Thunder Bluff are to be believed. I would settle for a small face near the bottom, holding the rest up.",
	},
	["race.tauren.muse.w08.041"] = {
		"My people are slow to anger and slower still to forget the reason. I have both habits, and only one of them is a virtue.",
		"A tauren can be pushed a long way. It is the stopping, afterward, that takes us a while.",
		"We do not flare up. We warm, like a stone in the sun, and we keep the heat long after the sun has gone.",
	},
	["race.tauren.muse.w08.042"] = {
		"Shouting won't move the ground. It barely moves me.",
		"Say it slower. Tauren hear better when the words aren't in a hurry.",
		"No need to raise your voice. I'm tall, not far away.",
	},
	["race.tauren.muse.w08.043"] = {
		"Freewind Post stands on a needle of rock with nothing around it but air. Only tauren would build a village where the wind has to climb to visit.",
		"Some of my people live at Freewind Post, up on the needles, among lifts and rope bridges. We do like our high places. Perhaps it comes from wanting to see the centaur from very far away.",
	},
	["race.tauren.muse.w08.044"] = {
		"Mulgore spice bread travels badly and tastes of home anyway. I eat the crumbs at the bottom of the pack last, on purpose.",
		"Nothing sold in any market beats Mulgore spice bread, warm, with the crust still crackling. Perhaps I am alone in thinking so. My tongue has never lied to me yet.",
	},
	["race.tauren.muse.w08.045"] = {
		"On the plains you learn to greet water like a guest of honor. Even a muddy pool gets a word from me before I drink.",
		"Every stream I cross, I thank. My people spent too long searching for water to ever take it as owed.",
		"A spring is a gift the Earth Mother leaves out for anyone who passes. I never drink from one without saying so.",
	},
	["race.tauren.muse.w08.046"] = {
		"Some in the Alliance call my people cattle. I hope I meet one of them someday. I want to see the face when the cattle answer back.",
		"Cattle, some Alliance soldiers call us. Cattle do not usually remember the name of everyone who said it.",
	},
	["race.tauren.muse.w08.047"] = {
		"Half of being a tauren among other peoples is remembering how strong you are. A friendly slap on a goblin's back is not friendly at all if you forget.",
		"I measure my strength all day long: a handshake, a door, a cup. The one time I forget is the time someone gets hurt.",
		"Gentleness is the first thing a tauren learns in a crowded place. The world is full of things built to break under us.",
	},
	["race.tauren.muse.w08.048"] = {
		"The Earth Mother is not only under Mulgore. She is under this ground too, wherever this is. That is the first thing I remind myself of in a strange place.",
		"No land is foreign to the Earth Mother. Only to me, and that I can fix by walking it.",
		"However far I go, I never step off her. Distance is a thing for maps, not for the Earth Mother.",
	},
	["race.tauren.muse.w08.049"] = {
		"In Desolace there is a place where the old kodo go to die, and their bones lie in hills. My people do not fear it. It is what an honest ending looks like when there are a great many of them.",
		"The Kodo Graveyard in Desolace is mostly bones and silence. I find it less sad than a battlefield. The kodo, at least, went there of their own will.",
	},
	["race.tauren.muse.w08.050"] = {
		"My mane collects every burr and seed between here and the horizon. Somewhere behind me I am planting a small meadow without meaning to.",
		"At every halt I comb half a field out of my fur. The plains go everywhere with a tauren, whether we like it or not.",
	},
	["race.tauren.muse.w08.051"] = {
		"The orcs fell the trees of Ashenvale because the Horde needs timber, and the night elves make them pay for every trunk. I understand the need. I also hear the trees, and I wish the two could be squared.",
		"Between the Warsong axes and the Sentinels' arrows, Ashenvale is a hard place for a tauren to stand. My friends need the wood. The forest, I think, needs it more.",
	},
	["race.tauren.muse.w08.052"] = {
		"Two tauren can share a fire for hours without a word, and part as better friends.",
		"Among my people a silence is not an empty thing. You can say a good deal inside one, if the other has the patience to listen.",
	},
	["race.tauren.muse.w08.053"] = {
		"An'she looks hard at the dry lands. I respect the attention, but I walk in the shade of anything taller than me, which is not much.",
		"Under An'she's gaze in dry country, I find the shadow of every rock and carry myself into it. Even devotion likes a little shade.",
	},
	["race.tauren.muse.w08.054"] = {
		"My people's tents fold into a bundle a kodo can carry. For generations that was the shape of our lives: everything you love, ready to move by morning.",
		"Look at a tauren tent and you see the whole long road of my people: hides and poles, light enough to strike in an hour, strong enough to hold off the wind.",
	},
	["race.tauren.muse.w08.055"] = {
		"If you need something lifted, ask a tauren. If you need it lifted gently, ask nicely.",
		"Heavy things are a tauren's specialty. Fragile things, less so. Give me the heavy ones.",
	},
	["race.tauren.muse.w08.056"] = {
		"The plains burn sometimes, and the elders do not weep for it. A season later the grass comes back greener, as if the fire had only been clearing its throat.",
		"After a grass fire the land looks finished. It never is. I keep that picture for the days when I feel finished myself.",
		"Black ground after a burn, and a month later the first green spears coming through the ash. My people learned their patience from sights like that.",
	},
	["race.tauren.muse.w08.057"] = {
		"A boat is the worst place in the world for a tauren: nothing to read through the hooves, and nothing to stand on that isn't moving.",
		"On a ship's deck my hooves keep asking the ground where it went. The sea does not answer, and the planks only creak.",
		"Ships were built by people who weigh half what I do. The gangplank reminds me every time.",
	},
	["race.tauren.muse.w08.058"] = {
		"Bloodhoof Village is not much: tents, fires, a well, and the herds beyond. That is exactly as much as a tauren needs, and exactly why I think of it so often.",
		"Bloodhoof Village smells of smoke, tanned hide and baking bread. If anyone ever asks me what home smells like, that is my answer.",
		"Bloodhoof Village keeps no walls, only fires and good eyes. Wherever I go, I judge a town by how badly it needs the walls.",
	},
	["race.tauren.muse.w08.059"] = {
		"When a tauren decides to stand somewhere, the ground itself seems to agree. Enemies notice it, usually too late.",
		"We are slow to start and very hard to stop. Most of our enemies learn only the second half.",
		"There is a moment, before a tauren charges, when the earth goes quiet underfoot, as if it were holding its breath with us.",
	},
	["race.tauren.muse.w08.060"] = {
		"hums low in the chest, a wordless tune of the kind herders use to keep kodo calm on a long walk.",
		"makes a deep, slow hum, hardly a song, more the sound of a herd settling down.",
	},
	["race.tauren.muse.w08.061"] = {
		"Low tunnels are a tauren's private punishment. I walk them bent double, horns scraping, and promise the sky I will see it again soon.",
		"Underground, everything is too close: the ceiling, the walls, the air. My people were not made for burrows. We leave those to the quilboar.",
	},
	["race.tauren.muse.w08.062"] = {
		"Elders in Mulgore answer a question with a story, and the story with another question. The trick, I think, is that this is the answer.",
		"Ask a tauren elder something simple and you will get a long tale about a kodo, a river and a stubborn hunter. Somewhere inside it, if you are patient, is your answer.",
	},
	["race.tauren.muse.w08.063"] = {
		"Our shamans talk to the spirits of earth and wind the way one talks to neighbors over a fence. Gift or no gift, I try to be a decent neighbor.",
		"The shamans say the elements are not servants but kin, and kin with tempers. Living among my people, I can believe it of the kin and the tempers both.",
		"Our shamans thank the wind after it answers them, the way a hunter thanks the beast. Good manners hold for spirits too.",
	},
	["race.tauren.muse.w08.064"] = {
		"My people never turn a guest from the fire, not even one we dislike. We simply give that one the seat in the smoke.",
		"A tauren camp feeds whoever arrives hungry. The questions wait until after the meal, and some of them are never asked at all.",
	},
	["race.tauren.muse.w08.065"] = {
		"Big doesn't mean slow. It means that when I arrive, everyone knows about it.",
		"We tauren aren't slow. We simply refuse to be rushed, which looks the same from outside.",
	},
	["race.tauren.muse.w08.066"] = {
		"From the plains below, Thunder Bluff looks like a fist of rock raised against the sky, with fires on its knuckles. I have never looked up at it without slowing my step.",
		"Walking across Mulgore toward the bluffs, the city rises a little more with every hour, as if it were getting to its feet to greet you.",
	},
	["race.tauren.muse.w08.067"] = {
		"Armorers measure my head, then my horns, then sigh. Every helmet in the world was designed by someone who never had to think about horns.",
		"Show a smith a tauren head and watch the arithmetic start. Horns are a problem no anvil was ready for.",
	},
	["race.tauren.muse.w08.068"] = {
		"There is one smell I would carry across the world if I could: dry plains in the first moment the rain touches them. Everything that ever grew there seems to breathe at once.",
		"When the first drops hit the dust of Mulgore after a dry spell, the whole land smells as if it were waking. I have found nothing finer in any city.",
	},
	["race.tauren.muse.w08.069"] = {
		"My people move like a herd when danger comes: the strong to the outside, the young and the old within. I do it without thinking, even among strangers.",
		"Put a tauren in a crowd under threat and watch: we drift to the edge, between the trouble and the smallest ones. It is older than any oath.",
	},
	["race.tauren.muse.w08.070"] = {
		"The prairie dogs of Mulgore stand up to watch every traveler pass, like little sentries. I have always given them a nod. It costs nothing.",
		"Every hole on the plains has a prairie dog in it, and every prairie dog has a view on you. It is good to be watched by something that cannot hurt you.",
	},
	["race.tauren.muse.w08.071"] = {
		"May the ground be firm under all of you, and the grass high where you sleep.",
		"Earth Mother keep your steps steady on her back, hooves or boots, whichever you have.",
	},
	["race.tauren.muse.w08.072"] = {
		"Some of the oldest among us remember the years of wandering, before Mulgore was ours. When they speak of it, even the loudest young brave goes quiet.",
		"The long walk is no legend to my people. There are grandmothers in Bloodhoof who can still tell you how heavy the tent poles were.",
	},
	["race.tauren.muse.w08.073"] = {
		"If I fall far from Mulgore, the earth will take me just the same. It is all one earth. Still, I would like someone to carry word home.",
		"Whatever ground I end on, the Earth Mother is under it. That has always seemed a better promise to me than any grave.",
	},
	["race.tauren.muse.w08.074"] = {
		"The Kolkar still raid across the Barrens as if the old wars never ended. For them, perhaps, they never did. I am in no hurry to forget either.",
		"The centaur clans still roam: Kolkar in the Barrens, Galak among the needles, Magram and Gelkis in Desolace. My people learned those names the hard way.",
	},
	["race.tauren.muse.w08.075"] = {
		"Orc grog is fierce stuff for an orc. For a tauren it is a warm start. The orcs take this personally.",
		"There is more of a tauren for a drink to get lost in. The orcs at the next table never quite forgive it.",
	},
	["race.tauren.muse.w08.076"] = {
		"A storm on open grass teaches one thing quickly: a tauren is the tallest thing for a mile, and the sky has noticed.",
		"On the plains, when the thunder rolls in, the young are taught to get low and stay low. Being tall has its costs.",
		"The elders have a short rule for thunder on the plains: be lower than the grass, if you can manage it. A tauren rarely can.",
	},
	["race.tauren.muse.w08.077"] = {
		"Orcs, trolls, Forsaken, tauren: a strange herd, with horns and tusks and bones showing. Still, a herd moves together or the predators pick it apart, and every one of us knows it.",
		"The Horde is a mixed herd. We do not graze the same grass, but we all know which way the wolves come from.",
	},
	["race.tauren.muse.w08.078"] = {
		"scratches slowly at the base of one horn, the way some folk rub their chin when a thought will not come out.",
		"taps a broad finger against one horn, once, twice, while some thought finishes walking around.",
	},
	["race.tauren.muse.w08.079"] = {
		"I call everyone 'little one' without meaning to. Orcs mind it. Trolls find it funny. Goblins, for some reason, agree.",
		"To a tauren nearly everyone is small. I try not to say it aloud. I do not always manage.",
	},
	["race.tauren.subzone_enter.w08.001"] = {
		"{subzone}. A new name for the same earth. The Earth Mother does not read maps.",
		"{subzone}, the map says. The ground under my hooves never asked to be called anything.",
		"{subzone}. Names change every few hundred paces; the earth beneath them is one piece.",
	},
	["race.tauren.subzone_enter.w08.002"] = {
		"lowers {g:his|her} horns a little on entering {subzone}, from habit, whether or not there is anything to hit.",
		"comes into {subzone} with {g:his|her} head slightly tilted, the habitual caution of someone always taller than the doorways.",
		"enters {subzone} with one eye on what lies ahead and the other on whatever might hang low enough to catch a horn.",
	},
	["race.tauren.subzone_enter.w08.003"] = {
		"{subzone}. Softer ground or harder? My hooves tell me before my eyes do.",
		"{subzone}. The ground changes its voice under my hooves. A tauren hears a place before seeing it.",
		"{subzone}. Stone, dirt, planks or moss: my hooves file it away without asking me.",
	},
	["race.tauren.subzone_enter.w08.004"] = {
		"{subzone}. I look up first. The sky comes with me everywhere, and I like to see how it sits over each place.",
		"{subzone}. More sky here or less than the last place? Anyone raised in Mulgore checks.",
		"{subzone}. Before the ground, the sky: how much of it there is tells me how freely I will breathe here.",
	},
	["race.tauren.subzone_enter.w08.005"] = {
		"{subzone}. Would a kodo graze here? It is the first question my people ask of any ground, and still a good one.",
		"{subzone}. I weigh it the way a herder would: grass enough, water enough, room enough to turn a herd. Most places fail on the last.",
		"{subzone}. Fat herds or hungry ones? My eyes decide which this place would raise before I have taken ten steps.",
	},
	["race.tauren.subzone_enter.w08.006"] = {
		"{subzone}. Mind your heads. Well, mind mine.",
		"{subzone}. Room enough for a tauren? We'll see.",
		"{subzone}. Let's hope it's roomy.",
	},
	["race.tauren.subzone_enter.w08.007"] = {
		"{subzone}. Earth Mother, here too I walk on you. Bear with my weight a little longer.",
		"{subzone}. I set my hooves down gently. Wherever I go, I am a guest on the Earth Mother's back.",
		"{subzone}. A word to the ground before I walk it: forgive the hooves, I am heavier than most.",
	},
	["race.tauren.subzone_enter.w08.008"] = {
		"pauses as {subzone} opens around {g:him|her}, ears turning toward each new sound like a herd beast on watch.",
		"enters {subzone} at an unhurried pace, broad head turning slowly from one side to the other.",
		"lifts {g:his|her} head on entering {subzone} and stands a moment, taking in the place with the slow patience of the plains.",
	},
	["race.tauren.subzone_enter.w08.009"] = {
		"{subzone}. If there is a low branch, a low beam or a low ceiling here, my horns will find it. It is a gift.",
		"{subzone}. My horns will map this place long before I do, mostly by bumping into it.",
	},
	["race.tauren.subzone_enter.w08.010"] = {
		"{subzone}. Are there herds here, or were there ever? A land tells you a great deal by what it can feed.",
		"{subzone}. I look for droppings, hoofprints, cropped grass: any sign that something large has lived well here.",
		"{subzone}. A herd would not ask much of it: a little grass, a little water, a little peace. Let's see what it offers.",
	},
	["race.tauren.subzone_enter.w08.011"] = {
		"{subzone}. Wide enough to turn around without knocking anything over? That is my whole measure of a place.",
		"{subzone}. I count how many things I could break here by turning too fast. Fewer than the last place, I hope.",
	},
]==])

NS:RegisterContextTexts("race:tauren", "enUS", "base_social", [==[
	["greet.tauren.01"] = {
		"May the Earth Mother guide your steps.",
		"The plains wind has carried you here. Be welcome.",
	},
	["bye.tauren.01"] = {
		"Walk with the wind, friend.",
		"May the rain always find your road, and the grass your herd.",
	},
	["pray.earth.01"] = {
		"Earth Mother, teach me the patience of stone and the strength of water.",
		"Earth Mother, let my steps lie lightly upon you.",
	},
	["race.tauren.farewell.w08.001"] = {
		"Walk in balance, and let the Earth Mother set your pace.",
		"Go well. May the herds be fat wherever your road bends.",
	},
	["race.tauren.farewell.w08.002"] = {
		"Until the next fire. I will be the large shape on the horizon, if you need me.",
		"Safe roads. If you get lost, look for hoofprints the size of serving platters.",
	},
	["race.tauren.greet.w08.001"] = {
		"Well met. Mind my horns; they turn faster than I do.",
		"Greetings, fellow traveler. The grass is wide enough for both of us.",
	},
	["race.tauren.greet.w08.002"] = {
		"May An'she warm your road, and Mu'sha keep watch while you sleep.",
		"Peace to you, in the name of the Earth Mother and her two bright eyes.",
		"The Earth Mother walk beside you, traveler, and keep your hooves, or your boots, on firm ground.",
	},
	["race.tauren.greet.w08.003"] = {
		"Hello down there! No offense meant; from where I stand, everything is down there.",
		"Greetings. Yes, the horns are real. No, you may not hang your cloak on them.",
	},
	["race.tauren.jest.w08.001"] = {
		"Why do tauren never play hide and seek? The only place big enough to hide one is Mulgore, and everyone looks there first.",
		"People ask if the horns get in the way. Only of doorways, lanterns, low branches and everyone's patience.",
	},
	["race.tauren.jest.w08.002"] = {
		"A tauren in a rowboat is not a passenger. A tauren in a rowboat is the cargo.",
		"Sneaking is not a tauren art. The ground tells on us with every step.",
	},
	["race.tauren.pray.w08.001"] = {
		"Earth Mother, I walk on you every day and thank you too rarely. Hear me now, and keep the road beneath me honest.",
		"An'she, Mu'sha, eyes of the Mother: see me as I am, and guide me where I am needed.",
	},
	["race.tauren.thanks.w08.001"] = {
		"Thank you. My people say a gift given freely makes the grass grow greener wherever the giver walks.",
		"You have my thanks. I will remember it as long as a tauren remembers a good watering hole: always.",
		"Truly, thank you. That was a kindness worth a long, slow nod.",
	},
	["race.tauren.thanks.w08.002"] = {
		"Thank you. I would hug you, but I am told tauren hugs need a warning first.",
		"Much obliged. If you ever need something carried, lifted or sat on, ask for me.",
	},
	["race.tauren.toast.w08.001"] = {
		"To the Earth Mother, who feeds us, and to the cook, who does the hard part!",
		"To the herds, the hunt and the hands that cook it! May the Earth Mother take her share first.",
	},
]==])

NS:RegisterContextTexts("race:tauren", "enUS", "base_memory", [==[
	["mem.ret.tauren.w08.001"] = {
		"{zone} again. My old tracks are long gone, but the ground seems to remember the weight of me.",
		"I have walked this land before. A tauren passes nowhere lightly; perhaps that is why the earth here seems to know my step.",
		"Familiar ground. My hooves find their way a little ahead of my thoughts, like a kodo that knows the path to water.",
	},
]==])

NS:RegisterContextTexts("race:tauren", "enUS", "base_relations", [==[
	["race.tauren.relation_player.001"] = {
		"{other}. Some people are like a good watering hole: you always remember where they are.",
		"There is {other}. Among my people, a friend like that finds a bowl set by the fire before asking.",
		"{other}. My shoulders settle, the way they do near a familiar hearth.",
	},
	["race.tauren.thanks.001"] = {
		"Thank you. My people would say you have walked a little way in my hoofprints.",
		"You have my thanks, and the Earth Mother saw it too.",
	},
	["race.tauren.relation_player.w02.01"] = {
		"{other}! There's someone I'd walk a long way to share a fire with.",
		"There is {other}. Some bonds are like the oldest trails: worn deep, and easy to follow.",
	},
	["race.tauren.relation_npc.w08.001"] = {
		"A face I know. On the long roads of my people, a known face at a camp meant water was near and the ground was safe.",
		"{other}, once more. Tauren have always returned to the same watering holes; it seems I do the same with people.",
		"I know this one. A tauren learns a face slowly, and then keeps it for good.",
	},
	["race.tauren.relation_player.w08.001"] = {
		"On a hunt I would give {other} the far side of the herd and never look back to check.",
		"If {other} said the ground ahead was firm, I would put my full weight on it. And I am a great deal of weight.",
		"Some people I watch with one eye. With {other} I close both, the way a kodo dozes beside its herd.",
	},
	["race.tauren.relation_player.w08.002"] = {
		"My heart lifts like smoke from a good fire: {other} is here. The Earth Mother sends friends the way she sends spring, never quite on the day you expect.",
		"Friends are the only herd a wanderer keeps, and with {other} in sight mine has just drawn a little closer.",
		"Ha! Sit by me at the next fire, {other}; there is always room on a tauren's side of the circle.",
	},
	["race.tauren.relation_player.w08.003"] = {
		"My people say a debt of kindness is carried like water across dry country: carefully, and all the way home. Mine to {other} is still in my hands.",
		"I owe {other}, and among the tauren that kind of debt is not paid back in coin. It is paid with a long road walked together, when the time comes.",
	},
	["race.tauren.relation_player.w08.004"] = {
		"Look at that: {other}. I catch myself snorting a little, which for a tauren is very nearly a song.",
		"The sight of {other} sets my tail swishing, I think. Good thing nobody reads tauren tails anymore.",
	},
	["race.tauren.relation_player.w08.005"] = {
		"A plainstrider does not run from every shadow, but it never stops watching the grass. With {other} near, neither will I.",
		"I know {other}, and I keep my weight on my back hooves: enough to stay, enough to step aside.",
	},
	["race.tauren.relation_player.w08.006"] = {
		"Anger in a tauren is slow to rise, the elders warn, and slower still to lie back down. Seeing {other}, I feel mine still on its feet.",
		"There goes {other}. I remember, the way the earth remembers a deep hoofprint long after the herd has passed.",
	},
	["race.tauren.relation_player.w08.007"] = {
		"Two kodo on the same ridge, {other} and I. Nobody needs to charge; we will both just stand a little taller.",
		"Ah, {other}. In Mulgore, rivals race to the far stone and back, and the loser cooks. I would still like to run that race.",
	},
	["race.tauren.relation_player.w08.008"] = {
		"{other} and I have stood in the same fight. On the plains, those who hunt together share the hide and the story. I still owe my half of the story.",
		"We fought in one line, {other} and I. The drummers of my people have a beat for that: two hearts, one hunt.",
	},
	["race.tauren.relation_player.w08.009"] = {
		"{other} and I have tested each other once. My shoulder still remembers; tauren wrestle for sport, and that felt like the real thing.",
		"We fought a duel, {other} and I. Among my people that counts as a kind of handshake, only louder.",
	},
	["race.tauren.relation_player.w08.010"] = {
		"{other}, after so long. Grass grows back over any trail, but a tauren knows where to look for the old one.",
		"A long while since I last saw {other}. The herds would have moved on to new grass by now.",
	},
	["race.tauren.relation_player.w08.011"] = {
		"Even a tauren can feel small. At the sight of {other} my hooves want to back away; I keep them planted, and breathe slowly through my nose.",
		"My ears go flat when {other} comes near. I am built large, and it helps less than people think.",
	},
	["race.tauren.relation_player.w08.012"] = {
		"I know that walk: {other}. The plains teach you to name a creature by its gait long before you see its face.",
		"That shape is {other}, I think. Tauren eyes are made for distance; faces reach me later than outlines.",
	},
]==])

NS:RegisterContextTexts("race:tauren", "enUS", "base_context", [==[
	["race.tauren.npc_meet.001"] = {
		"{other} eyes the doorframe, then my horns, then the doorframe again. A look I know well.",
		"Inn beds are always a little short. I will sleep curled up like a calf. I have had worse.",
	},
	["race.tauren.npc_meet.002"] = {
		"On the plains we traded by the kodo-load. I will try to think smaller.",
		"Show me what is good. My people never haggled much; we simply walked away.",
	},
	["race.tauren.other_action.001"] = {
		"A duel? Where I come from we wrestle for fun. Mind the horns.",
		"Very well. If I win, you help me find a door I can walk through without ducking.",
	},
	["race.tauren.npc_meet.w02.01"] = {
		"{other} has knowledge to share. The elders say a wise tauren keeps one ear for the wind and one for the teacher.",
		"A teacher. I lower my head, partly out of respect and partly so my horns don't take the lamp down.",
		"Lessons are like grazing: a little each day, and the herd grows strong.",
	},
	["race.tauren.other_action.w02.01"] = {
		"answers the greeting with a slow, deep nod, the way the people of the plains do.",
		"lowers {g:his|her} great head in a gentle greeting, horns tilted aside so as not to seem a threat.",
	},
	["race.tauren.npc_meet.w08.001"] = {
		"A roof, and someone who keeps it. My people once folded their homes onto a kodo's back every season; a house that stays put still feels like a guest that never leaves.",
		"Walls that do not move. Among the plains clans, home went wherever the herd went. I will try to sleep in one that has stopped walking.",
		"Four walls and a door. In Mulgore I would know which way the wind was coming from; in here I will have to trust the keeper.",
	},
	["race.tauren.npc_meet.w08.002"] = {
		"Whatever is in the big pot, I will have a bowl. A big bowl. You will see why when I sit down.",
		"Feed me as you would feed two travelers. I promise to pay as one and a half.",
	},
	["race.tauren.npc_meet.w08.003"] = {
		"A keeper of few words. Good. On the plains they say the kodo that bellows least pulls longest.",
		"Short words and a nod toward the stairs. The kind of welcome a tauren understands; we were never ones for long speeches at the door.",
	},
	["race.tauren.npc_meet.w08.004"] = {
		"Thank you for the welcome. On the plains a guest is offered water first; I would gladly take that here too.",
		"A warm word at the door. My people would answer it with a gift, but all I carry is dust from the road.",
	},
	["race.tauren.npc_meet.w08.005"] = {
		"One of my own people keeps this hearth. We trade the long, slow nod of the plains, and something in my shoulders lets go.",
		"A tauren behind the counter, far from the grass or near it, it hardly matters. I will eat well, and no one will look twice at my horns.",
	},
	["race.tauren.npc_meet.w08.006"] = {
		"Small wares on a small counter. My hands were made for hides and heavy loads; I pick each trinket up as if it were a bird's egg.",
		"Everything on this counter fits in one of my palms, three at a time. I count my coin slowly, so as not to sweep the stock onto the floor.",
		"A merchant's shelf is a dangerous place for horns. I keep my head still and point with one careful finger.",
	},
	["race.tauren.npc_meet.w08.007"] = {
		"Hides, leather, a good waterskin. Show me what a long walk needs, and leave the shiny things for lighter folk.",
		"I need what keeps a traveler fed and dry. If it is only pretty, it can stay with you.",
		"Good rope, strong thread, salt for meat. The plains taught my people to buy what mends and what keeps.",
	},
	["race.tauren.npc_meet.w08.008"] = {
		"That smile measures my size and doubles the price. I will smile back, and halve it.",
		"{other} looks at me the way a hunter looks at a kodo: a great deal of hide to work with.",
	},
	["race.tauren.npc_meet.w08.009"] = {
		"One of the Forsaken behind the counter. My people spoke for them before the Horde, hoping a cure might be found. Looking at {other}, I still hope it.",
		"A merchant of the Forsaken. The Earth Mother turns no one out of her circle, the elders teach. Easy to say; harder to say to a face like that, and mean it.",
	},
	["race.tauren.npc_meet.w08.010"] = {
		"The elders of my people teach by walking beside you, not by talking at you. I will ask {other} to show me first and explain after.",
		"Some knowledge only comes to those who sit still long enough. I can stay still as a standing stone; ask any plainstrider that ever wandered past me.",
	},
	["race.tauren.npc_meet.w08.011"] = {
		"Teach me as you would teach anyone. Only leave a little more room around me when we practice.",
		"I am eager to learn. If anything breaks while I try, it was not on purpose; we tauren are simply wide.",
	},
	["race.tauren.npc_meet.w08.012"] = {
		"A wind rider, and a keeper who knows its moods. Tauren were never meant for the sky, but the sky does not seem to mind the extra weight.",
		"{other} sizes me up, then the wyvern, then me again. The beast sighs. I pretend not to hear it.",
		"The wyvern shifts its wings as I come near, as if weighing me. We have an understanding, that beast and I: neither of us enjoys the first leap.",
	},
	["race.tauren.npc_meet.w08.013"] = {
		"My hooves prefer the grass, but the road is long. Give me your strongest flier, and feed it well first.",
		"Hooves were made for the ground. Pick the sturdiest beast you have; it will be carrying a whole tauren's worth of trust.",
	},
	["race.tauren.npc_meet.w08.014"] = {
		"A banker. The plains clans kept their wealth on four legs and counted it at the watering hole. Coins in a locked box are a stranger kind of herd.",
		"My people once measured a family's wealth in kodo. I wonder how many coins make one good kodo. More than I have, most likely.",
	},
	["race.tauren.npc_meet.w08.015"] = {
		"Someone with a trouble, looking up at me. Being large means people bring you their heavy things. So be it; I was made to carry.",
		"On the plains a stranger asking for help was given water before a word was spoken. Let us hear what {other} needs.",
		"A tauren does not turn from a call for help; we only take our time to understand it. Go on, {other}.",
	},
	["race.tauren.npc_meet.w08.016"] = {
		"Speak, and take your time. A tauren listens to the end before deciding anything.",
		"Tell me the whole of it. My people follow a trouble the way they follow a track: all the way to where the beast lies down.",
	},
	["race.tauren.npc_meet.w08.017"] = {
		"The elders tell how the Horde's blades helped drive the centaur out of Mulgore. I nod to every guard of the Horde for that, whoever they are.",
		"Horde colors on a watchful post. Before them my people walked the plains without walls. Now there are walls, and it is strange how much safer they feel.",
		"A guard of the Horde, wearing the colors my people chose to stand beside. Chose: that is the word the elders always use.",
	},
	["race.tauren.npc_meet.w08.018"] = {
		"A guard of the Alliance, and I am the largest thing on this road. Hiding is not among my people's gifts. Slow steps, then, and open hands.",
		"Their guard reaches for steel the moment my horns come into sight. I do not blame them. At a distance, a tauren is hard to mistake for a friend.",
	},
	["race.tauren.npc_meet.w08.019"] = {
		"keeps both hands open and low, horns tipped aside, while the guard of the Alliance takes {g:his|her} measure.",
		"slows to a steady walk, hooves loud on the road, and gives the hostile guard no reason to worry but sheer size.",
	},
	["race.tauren.npc_meet.w08.020"] = {
		"Every word from {other} has a second meaning folded inside it. The seers of my people speak like this. I listen for the wind under the words.",
		"Riddles. The seers of Mulgore answer questions the same way, with a question and a long look. Patience, then.",
	},
	["race.tauren.npc_meet.w08.021"] = {
		"answers the cheerful welcome with a rumbling laugh that seems to start somewhere near {g:his|her} hooves.",
		"lets out a long, warm snort of amusement, the plains way of laughing along.",
	},
	["race.tauren.npc_meet.w08.022"] = {
		"A heavy heart behind that face. My people sit beside grief rather than talk at it. I will be quiet a while with {other}.",
		"Some sadness in this one. The elders would offer a pipe and silence. I have only the silence, but it is a good one.",
	},
	["race.tauren.npc_meet.w08.023"] = {
		"Cairne Bloodhoof. Every tauren knows the stories; none of them prepares you for the size of the silence around him.",
		"The High Chieftain. My people walked the plains under his word, and stopped wandering under it too. I lower my horns, slowly.",
		"Before the High Chieftain, even a tauren feels small. It is a good feeling, for once.",
	},
	["race.tauren.other_action.w08.001"] = {
		"A hunting party? Good. Point me at the trail and I will keep pace.",
		"I will join you. A herd moves safer together, and so do travelers.",
		"Count a tauren in. I eat a lot, but I carry more.",
	},
	["race.tauren.other_action.w08.002"] = {
		"And to you, traveler. May your waterskins stay full.",
		"Peace to you as well. May the Earth Mother keep an eye on your road.",
	},
	["race.tauren.other_action.w08.003"] = {
		"A trade, then. On the plains we sealed these with a shared bite of food. I will spare you the meal.",
		"Let us trade fairly. A tauren who cheats at a trade is talked about at every fire from Mulgore to the sea.",
	},
	["race.tauren.other_action.w08.004"] = {
		"A bout? Gladly. Keep your feet planted; I push like a kodo leaning on a fence.",
		"Very well. The calves of my people learn this before they learn to run. Ready when you are.",
		"Wrestle a tauren? You are braver than you look. Come on, then.",
	},
	["race.tauren.other_action.w08.005"] = {
		"A friendly bout? Ha! Whoever ends up in the dust cooks the next meal.",
		"You and me? Good. You mind the horns, and I will mind your pride.",
	},
	["race.tauren.other_action.w08.006"] = {
		"A task given, and taken. My people say a promise is a stake driven into the ground: you can walk away from it, but it stays where you left it.",
		"Another trouble on my shoulders. Fine. They are broad shoulders, and that is what they are for.",
	},
]==])

NS:RegisterContextTexts("race:tauren", "enUS", "base_world", [==[
	["race.tauren.journey.001"] = {
		"A tauren in the sky. My grandfathers would laugh, and then hold on to the saddle with both hands, as I am doing now.",
		"Hooves were made for the earth. Up here I keep them very still and try not to think about how far away the grass is.",
		"The beast beneath me grunts. I suspect it is working out my weight and does not like the sum.",
	},
	["race.tauren.quest_complete.001"] = {
		"Done as I said it would be. Among my people a promise is like a hoofprint in clay: it hardens, and it stays.",
		"Word kept. An elder would nod and say nothing, which from an elder is a great deal.",
		"Finished, and finished properly. The elders would call that the only way to finish anything.",
	},
	["race.tauren.quest_complete.002"] = {
		"There you are. Next time, ask me for something heavy; that is what I am built for.",
		"All done. If you need anything carried, pushed, or sat on, you know where to find me.",
		"Finished. Was that all? I barely had to duck.",
	},
	["race.tauren.quest_complete.003"] = {
		"touches {g:his|her} chest with an open hand, as if putting something back where it belongs.",
		"dips {g:his|her} horns in a slow, contented nod.",
		"lets the matter go with the calm of someone used to long seasons and longer roads.",
	},
	["race.tauren.quest_progress.001"] = {
		"That is all of it. Now the long walk back, which is the part my legs enjoy.",
		"Everything asked is done. A tauren goes back the way a herd does: unhurried, but sure of the road.",
	},
	["race.tauren.journey.w02.01"] = {
		"Hooves on the earth at last. The Earth Mother holds me up better than any wing.",
		"The sky was kind, but the earth is home. I feel it under my hooves before I see it.",
	},
	["race.tauren.journey.w08.001"] = {
		"From up here the herds would look like scattered seeds. I search for them anyway, out of plain habit.",
		"The land drops away and I scan it for herds the way my people always have. From this height a kodo would be a crumb.",
		"Below, the world becomes a hide stretched out to dry, with rivers for its seams. I look for herds on it all the same.",
	},
	["race.tauren.journey.w08.002"] = {
		"settles into the saddle with care, horns tucked low against the wind, as the wings take hold of the air.",
		"leans over the wind rider's neck as the ground falls away, horns low and mane streaming.",
		"grips the reins as the wind rider kicks off, great body hunched forward to make itself, briefly, a little smaller.",
	},
	["race.tauren.journey.w08.003"] = {
		"Every wingbeat puts more air between me and the Earth Mother. She is patient. She will have me back soon enough.",
		"Up into the wind. The ground does not let go of a tauren easily, and I do not entirely let go of it either.",
		"Leaving the earth is the strangest thing a tauren can do. I keep one hand on the saddle and one thought on the ground below.",
	},
	["race.tauren.journey.w08.004"] = {
		"Steady, friend. I know I'm heavy. Think of it as training.",
		"Easy, easy. Yes, all of me. Fly slow, and you can complain at the other end.",
	},
	["race.tauren.journey.w08.005"] = {
		"The wind catches my horns like a pair of sails. I tuck my head down and try to be a smaller shape than I am.",
		"Up here the air pulls at my horns and mane as if it meant to keep them. I hold my head low and let it try.",
	},
	["race.tauren.journey.w08.006"] = {
		"Ground. I stamp once, to be sure it is the real thing and not more sky pretending.",
		"Down. My knees take the earth back like old friends meeting. Next time, perhaps I will walk.",
		"The wings fold and the land comes back under me, solid and indifferent. I would kiss it, if horns allowed.",
	},
	["race.tauren.journey.w08.007"] = {
		"slides down from the wind rider and stands a moment with hooves planted wide, as if the ground might try to tilt.",
		"climbs down from the saddle, stamps once to wake {g:his|her} legs, and gives the beast a grateful slap on the neck.",
	},
	["race.tauren.journey.w08.008"] = {
		"A long way through the air. My people once crossed such distances in a season of walking; I did it between two thoughts, and I am not sure I am grateful.",
		"So much land passed under me, and not one blade of it touched. A journey without the walking feels like a meal without the hunger.",
		"A long while above the world, and now it all comes back underfoot at once. My legs need a moment to believe in distance again.",
	},
	["race.tauren.journey.w08.009"] = {
		"The wind rider shakes itself, glad to be rid of me. I feel much the same about the sky.",
		"We part on good terms, the wind rider and I. Each of us is relieved, and each of us is polite about it.",
		"The beast does not look back as it leaves. It has carried a tauren; it has earned its rest.",
	},
	["race.tauren.quest_complete.w08.001"] = {
		"Done. A finished task is a stretch of road walked to its end; the elders say you thank the road before you leave it.",
		"There. The elders of my people say every road walked to its end deserves a word of thanks. Thank you, road.",
		"Finished. Before taking the next path, a tauren is meant to thank the last one. So: thank you, and on to the next.",
	},
	["race.tauren.quest_complete.w08.002"] = {
		"Here you go. Mind the horns when you lean in to take it; everyone forgets the horns.",
		"All yours. Careful reaching past me; there is a lot of me to reach past.",
		"There it is. I'd bow, but bowing with horns this size needs room and a warning.",
	},
	["race.tauren.quest_complete.w08.003"] = {
		"stoops and lays a broad palm flat on the ground for a moment, a quiet thanks to the Earth Mother for a task carried to its end.",
		"bends to touch the ground with two fingers, then {g:his|her} brow, unhurried, as if settling a small debt with the earth.",
		"presses a hand flat to the ground and holds it there a heartbeat longer than a stranger would think necessary.",
	},
	["race.tauren.quest_complete.w08.004"] = {
		"Like grass seed thrown on the wind: you do the throwing and let the plains decide the rest. Over to the plains, then.",
		"Work handed over. Whether it bears fruit is another season's business. The plains taught me to let seasons be.",
	},
	["race.tauren.quest_complete.w08.005"] = {
		"May your water stay sweet and your herds stay many. That's how we part in Mulgore.",
		"Walk with the wind at your back. It's what my people wish anyone they've helped.",
		"May the Earth Mother keep the ground firm under your feet. Good work, this, and gladly done.",
	},
	["race.tauren.quest_complete.w08.006"] = {
		"Most people thank a tauren the way they'd thank a cliff: head tipped back, and from a careful distance.",
		"Gratitude from below again. I've learned to bend a little so people don't strain their necks being kind.",
		"Another thank-you said with a craned neck. One day someone will thank a tauren without stepping back first.",
	},
	["race.tauren.quest_complete.w08.007"] = {
		"The elders tell of the long wandering years, when nothing stayed built. Maybe that's why a finished thing pleases a tauren so much.",
		"For ages, the tellers say, my people's work was loaded onto kodo every few days and carried off. Work that stays where you leave it feels like a luxury.",
		"For a nomad nothing is ever finished: the camp is always moving. Since the bluff was settled, the tellers say, my people have learned the taste of done. I like it.",
	},
	["race.tauren.quest_complete.w08.008"] = {
		"It's done, and it was done with both hands. A tauren doesn't do half of anything.",
		"Finished properly, no corners cut. My people have never been good at small efforts.",
		"Seen through from end to end. We tauren are too big for halfway.",
	},
	["race.tauren.quest_complete.w08.009"] = {
		"If anything died for this task, I hope I paused to thank it. A hunter of my people would ask me that before asking about the reward.",
		"Before the coin, the old question of the plains: did I give thanks for what was taken? I think I did. I hope I did.",
	},
	["race.tauren.quest_complete.w08.010"] = {
		"Done. If there's a reward, make it food. Feeding a tauren is a task of its own.",
		"Coin is fine. Bread would be finer. A tauren gets hungry just walking across a room.",
		"Finished. You wouldn't happen to have anything to eat? Asking for a very large stomach.",
	},
	["race.tauren.quest_complete.w08.011"] = {
		"has to stoop low to take the reward, and straightens again with the care of someone well acquainted with low beams.",
		"bends nearly double to accept the reward, then unfolds back to full height, one joint after another.",
		"takes the reward between two enormous fingers, with all the delicacy of a kodo stepping around a nest.",
	},
	["race.tauren.quest_complete.w08.012"] = {
		"An'she sees the deeds of the day and Mu'sha those of the dark, so the elders teach. Either way, this one was seen.",
		"Whichever of the Earth Mother's eyes was open, it saw this done. That's enough witness for a tauren.",
		"No crowd, no herald. The Earth Mother has two eyes, the sun and the moon; one of them always sees the work.",
	},
	["race.tauren.quest_complete.w08.013"] = {
		"Another small payment on an old debt. The orcs stood with my people against the centaurs, the elders say, and a tauren remembers who stood beside them.",
		"Cairne teaches that the Horde's help in the centaur wars is a debt worth paying slowly and gladly. Every finished task pays a little of it.",
	},
	["race.tauren.quest_complete.w08.014"] = {
		"That's it. Let me stand here a moment and let my heart slow to a kodo's walk.",
		"Finished. I'll take a breath the size of a tauren before I take another errand.",
		"Over and handed in. Now I'm going to stand still for a while, like a kodo after a river crossing.",
	},
	["race.tauren.quest_complete.w08.015"] = {
		"If you're ever up on the bluff, find a fire and sit down. In Mulgore, folk say a guest is fed before being asked a single question.",
		"Should the road ever take you to Mulgore, find any tauren fire. The custom is food first, questions later.",
		"Come by Bloodhoof Village one day. There's always a pot on, so they say, and nobody will ask your business before you've eaten.",
	},
	["race.tauren.quest_complete.w08.016"] = {
		"No need for fine words. Praise sits on a tauren about as well as a saddle on a wild bull.",
		"Thank me less, please. Praise makes my ears twitch, and then everyone stares at the ears.",
	},
	["race.tauren.quest_complete.w08.017"] = {
		"The grass doesn't ask to be thanked for growing. I try to finish my work the same way, and mostly fail; I do like being thanked.",
		"On the plains nothing announces it's done. The grass simply grows, the river simply arrives. I could learn from that, and maybe tomorrow I will.",
	},
	["race.tauren.quest_complete.w08.018"] = {
		"rumbles a low sound of approval, deep enough to be felt in the chest more than heard.",
		"gives a single, unhurried nod, the kind that seems to come all the way up from the hooves.",
		"taps two fingers against one horn, a small private gesture, and turns away looking satisfied.",
	},
	["race.tauren.quest_complete.w08.019"] = {
		"Tell them a tauren did this. Not for my sake: so the next tauren who passes this way is welcomed.",
		"Remember the horns, if anyone asks who helped. My people's name is built out of deeds like this one.",
	},
	["race.tauren.quest_complete.w08.020"] = {
		"Up on the bluff a fire burns without me. One day I'll tell it about this.",
		"When I next ride the lift up to the rises, this will be one more story for the fire.",
	},
	["race.tauren.quest_complete.w08.021"] = {
		"Earth Mother, this was small, and it was done well. I hope you like small things done well; I've a lot of them.",
		"I give it to the Earth Mother, the way a hunter gives back a share of the kill. Small, but given.",
	},
	["race.tauren.quest_complete.w08.022"] = {
		"Done, and nothing trampled that wasn't meant to be. For a tauren, that's careful work.",
		"Finished, and I only stepped on what deserved it. Where I come from, that counts as grace.",
		"All done. Not one fence knocked over. Write that down somewhere.",
	},
	["race.tauren.quest_complete.w08.023"] = {
		"A kodo calf learns to walk in a morning and to carry loads in a year. I'm somewhere in between, and this helped.",
		"Every finished task is a little weight added to what I can carry. That's how kodo are trained, the herders say: one stone more each season.",
		"Strength grows the way a herd grows: slowly, then all at once one spring. Today was a slow day, and it counts.",
	},
	["race.tauren.quest_complete.w08.024"] = {
		"May what was broken here grow back like grass after a burn. It always does, on the plains.",
		"There. Give it a season; the plains taught me that most wounds in the land close if you leave them be.",
	},
	["race.tauren.quest_progress.w08.001"] = {
		"Finished out here. The rest is walking, kodo-steady: no hurry and no stops.",
		"That's the whole of it. A tauren carries news the way the plains carry wind: steadily, all the way.",
		"Everything asked is done. Time to point the horns toward whoever's waiting.",
	},
	["race.tauren.quest_progress.w08.002"] = {
		"One part done. The rest is out there; the plains taught me that a herd is gathered stray by stray.",
		"Some of it. A hunter of my people would say the trail is warm now. Keep following.",
		"Part of the way. Patience; even a kodo doesn't cross Mulgore in one step.",
	},
	["race.tauren.quest_progress.w08.003"] = {
		"ticks off one part of the task on a broad finger and looks around for the rest.",
		"grunts: half the job done, and no hurry at all to admit it's only half.",
		"flicks an ear, weighs what's done against what's left, and sets off at an even, tireless walk.",
	},
	["race.tauren.reputation_change.w08.001"] = {
		"A little more trust, earned the tauren way: slowly, the way a calf grows horns.",
		"Someone thinks better of me now. My people say a good name is like a deep well: dug slowly, and it never runs dry.",
		"Goodwill grows like the grass of Mulgore after the fires: quietly, and then everywhere.",
	},
	["race.tauren.rest_enter.w08.001"] = {
		"Rest at last. My people learned to rest wherever the herd stopped, and I have never lost the knack.",
		"A place to stop. A tauren can sleep almost anywhere; it is waking with a horn caught in something that I could do without.",
		"Time to set the load down. Somewhere in me an old herder counts heads, finds them all, and lets me sleep.",
	},
	["race.tauren.rest_enter.w08.002"] = {
		"A roof, a fire, and a bed that ends at my knees. I'll take the floor and a pile of hides, as usual, and be happier for it.",
		"Inns are built for shorter sleepers. I spread a blanket by the hearth and tell the innkeeper it is a tauren custom. It is now.",
	},
	["race.tauren.rest_enter.w08.003"] = {
		"lets the weight come off {g:his|her} hooves at last, and the whole great frame seems to settle a hand's breadth lower.",
		"eases down slowly, as large things do, and lets out a long breath that seems to come up from the ground.",
	},
]==])

NS:RegisterContextTexts("race:tauren", "enUS", "base_dialogues", [==[
	["race.tauren.npcd_flightmaster_bye.w08.001"] = {
		"There, settled. The beast grumbled at the weight, but it'll carry you; it's carried worse.",
		"Hold on, and pay no mind to the complaining. It always groans under a tauren, then flies straight and true.",
	},
	["race.tauren.npcd_flightmaster_open.w08.001"] = {
		"Hooves in the straps, horns down low, and lean with the beast. That's all a tauren needs to know.",
		"Climb up, slowly. Keep those horns tucked when it takes off; the wings don't like company.",
	},
	["race.tauren.npcd_flightmaster_route.w08.001"] = {
		"Long and quiet. Tauren usually say nothing the whole way and come down looking rested.",
		"Quiet, mostly. Your people watch the land roll by without a word, and step down calmer than they climbed up.",
	},
	["race.tauren.npcd_guard_bye.w08.001"] = {
		"Walk in peace. If there's trouble on your road, I pity the trouble.",
		"Anything that picks a fight with a tauren on the road deserves what it gets. Walk well.",
	},
	["race.tauren.npcd_guard_danger.w08.001"] = {
		"Nothing small will bother someone your size. It's the big things that will notice you first, so keep your eyes up.",
		"Little beasts will step aside for you. The ones that don't are the ones to worry about; watch for those.",
	},
	["race.tauren.npcd_guard_directions.w08.001"] = {
		"Your people found their way across the plains without roads. Read these streets the same: the ground is worn where folk go.",
		"Track it as you would a herd. Where the earth is beaten flat, people walk; where it's packed hardest, they gather.",
		"Look for the smoke and listen for the voices, as when you're finding a camp. Better I point you that way than give you turnings you'll forget.",
	},
	["race.tauren.npcd_guard_open.w08.001"] = {
		"Peace to you. It isn't often I have to look up at the folk I question.",
		"Ah, a tauren. Your people are the easiest to spot and the least trouble to keep. What is it?",
		"Greetings. With tauren I rarely need to raise my voice. Speak, I'm listening.",
	},
	["race.tauren.npcd_innkeeper_bye.w08.001"] = {
		"Come back whenever. The big bench will be waiting; nobody else ever fits it anyway.",
		"Go gently, and come back. Few guests leave a room as calm as a tauren does.",
		"Duck on your way out: mind the doorway with those horns, and the road after it.",
	},
	["race.tauren.npcd_innkeeper_news.w08.001"] = {
		"Caravan folk say the centaur are still raiding the plains. Your people have been at that fight a long time, I know.",
		"Word from the road: the centaur still haven't learned to leave the tauren alone. Some things don't change, eh?",
		"Every drover who comes through has a tale of centaur raids. I suppose your people have heard them all, and lived a few.",
	},
	["race.tauren.npcd_innkeeper_open.w08.001"] = {
		"Come in, come in. There's a bench at the back built for someone your size; I keep it free for tauren.",
		"Make yourself comfortable. Take the big bench by the wall; it's the only one I'd trust under a tauren.",
	},
	["race.tauren.npcd_innkeeper_open.w08.002"] = {
		"A tauren at my door. The whole room settles a little when your people come in. Sit, and say what you need.",
		"Come and sit. Folk lower their voices when a tauren walks in; I've never known why, but it suits me.",
	},
	["race.tauren.npcd_innkeeper_rest.w08.001"] = {
		"I'll push two pallets together; one has never been enough for a tauren.",
		"There's a mat on the floor in the big room, wide as you like, and no bed frame to snap under you.",
	},
	["race.tauren.npcd_innkeeper_sit.w08.001"] = {
		"Sit as long as you like. Tauren never seem to hurry, and the room is better for it.",
		"Good. Settle in. When a tauren sits down, the rest of my guests remember there's no rush.",
	},
	["race.tauren.npcd_innkeeper_thanks.w08.001"] = {
		"Thanks from a tauren, and in that voice. It sounds like a blessing even when it isn't one.",
		"Your thanks come out so deep and slow I half think I should bow. Go on, it was nothing.",
	},
	["race.tauren.npcd_merchant_bye.w08.001"] = {
		"Use it until it breaks; tauren waste nothing, and I like selling to folk who don't.",
		"Farewell. I know that'll be worn to the last thread before you think of buying another.",
		"A tauren buys once and keeps it for years: bad for trade, good for the goods. Farewell.",
	},
	["race.tauren.npcd_merchant_news.w08.001"] = {
		"Everybody wants kodo leather, and nobody has the nerve to ask a tauren where to find it. Funny, that.",
		"Hide prices? Up, as ever. Half my buyers want kodo leather, and they all go quiet when a tauren walks in.",
	},
	["race.tauren.npcd_merchant_open.w08.001"] = {
		"Tauren trade the way they hunt: patiently, taking only what's needed. I respect that. Look around.",
		"Take your time. I've sold to tauren before; you look at a thing for a long while, then buy it once, and well.",
	},
	["race.tauren.npcd_merchant_open.w08.002"] = {
		"Mind the shelves when you turn around! The last tauren in here paid for everything those horns knocked down.",
		"Careful with the horns near the hanging lamps! Break one and it's yours, at full price.",
	},
	["race.tauren.npcd_merchant_thanks.w08.001"] = {
		"May the Earth Mother smile on you too, as your people would say. Did I say it right?",
		"And thanks to you. I'd answer the tauren way if I knew it; the Earth Mother keep your road, will that do?",
	},
	["race.tauren.npcd_merchant_wares.w08.001"] = {
		"Good bags with wide straps, rope that holds, waterskins big enough for someone your size. Look around.",
		"Strong packs, long rope, a waterskin that won't run dry before you do. Things made for a tauren's road, mostly.",
	},
	["race.tauren.npcd_trainer_open.w08.001"] = {
		"Strength you have plenty of. What I'll teach you is where to put it.",
		"A tauren. The weight's already there; my work is to give it a direction. Let's begin.",
	},
]==])
