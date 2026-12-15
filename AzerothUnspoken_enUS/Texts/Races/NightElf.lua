-- Base texts in English, ADR 0063: the lines of the night elf only (a rule that asks exactly this race and no class).
-- One source per pack, context "race:nightelf": built at login only for a character of this race, let go otherwise
-- (LANG-2). The rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("race:nightelf", "enUS", "base_combat", [==[
	["battle.nelf.01"] = {
		"Ten thousand years of vigil, and still the world breeds monsters.",
		"I have watched oaks rise from acorns, and never once watched a war end.",
	},
	["battle.nelf.02"] = {
		"The moon is high. Elune sees all things, and tonight she sees you.",
		"The silver moon bears witness. Let her judge who is left standing.",
	},
	["victory.nelf.01"] = {
		"Let the roots take you. The forest forgets quickly, and that is a gift.",
		"Moss will cover you before the next moon. There are worse endings.",
	},
	["lowhp.11"] = {
		"Elune, do not turn your gaze away. Not now.",
		"Lady of the moon, grant me one more breath. Only one.",
	},
	["race.nightelf.battle.001"] = {
		"For Darnassus and the kaldorei!",
		"Come, then. My people have outlasted worse than you.",
		"Elune-adore. You will need her more than I.",
	},
	["race.nightelf.battle.002"] = {
		"Breathe slowly. Move like the wind through grass; strike like the owl.",
		"Silence first, then the blow. My people knew that long before the orcs came.",
	},
	["race.nightelf.battle.003"] = {
		"slips into a fighting stance without a sound, poised like a sentinel at the forest's edge.",
		"goes very still, with the stillness of a great cat a heartbeat before the spring.",
	},
	["race.nightelf.lowhp.001"] = {
		"Not yet. I have seen too many seasons to end in this one.",
		"The earth is patient. Let it wait a little longer for me.",
		"Mortal, yes. But not today.",
	},
	["race.nightelf.threat.001"] = {
		"I have been patient for longer than your people have kept records. Do not test the end of it.",
		"Walk away. The forest hides a great many graves, and none of them is mine.",
	},
	["race.nightelf.victory.001"] = {
		"Swift and clean. The Sentinels would approve.",
		"Done, and without waste. That is how the kaldorei make war.",
		"Quiet again. Good. The forest dislikes shouting.",
	},
	["race.nightelf.victory.002"] = {
		"I will remember this fight longer than anyone who saw it. That is the burden of a long memory.",
		"Another battle for the long ledger my people keep in their heads. It never seems to grow shorter.",
		"Over. I have stopped counting such things; my memory does it for me anyway.",
	},
	["race.nightelf.victory.003"] = {
		"lowers {g:his|her} guard as softly as a great cat settling, eyes still on the edges of things.",
		"straightens and breathes out, unhurried, as if the fight had been only a passing gust.",
	},
	["race.nightelf.battle.w08.001"] = {
		"Ten thousand years my people have guarded the forests. Come and test the guard.",
		"Ashenvale remembers every trespasser. So will I.",
		"A greeting from Darnassus, delivered by hand.",
	},
	["race.nightelf.battle.w08.002"] = {
		"Silence, then. A kaldorei fights with the mouth closed.",
		"No war cry. My people learned long ago that the loud die first.",
		"Hush. Let the blows do the talking; mine speak better.",
	},
	["race.nightelf.battle.w08.003"] = {
		"The Sentinels say every war since the Sundering has been the same war wearing a new face. Let's see this one's.",
		"My people have been at war in one form or another since before the sea swallowed the Well. Here is one more form.",
	},
	["race.nightelf.battle.w08.004"] = {
		"melts into a low crouch, quiet and ready as a held breath.",
		"narrows {g:his|her} glowing eyes, and {g:his|her} face goes as still as a forest pool.",
	},
	["race.nightelf.battle.w08.005"] = {
		"For the Sentinels who never came home!",
		"Teldrassil's roots run deep, and so do mine!",
		"For every grove you've ever trampled!",
	},
	["race.nightelf.battle.w08.006"] = {
		"Breathe as the forest breathes: slow, deep, unafraid. Then move.",
		"Feet light, breath low, eyes on the shoulders. The rest follows.",
		"Low and light, like the leaf before it falls. Now.",
	},
	["race.nightelf.battle.w08.007"] = {
		"You chose a quarrel with a people who've practiced for ten thousand years. Bold of you.",
		"Of all the folk to cross, you chose one with a very long memory. I'll remember you, too.",
		"A short life should teach caution. Yours didn't.",
	},
	["race.nightelf.battle.w08.008"] = {
		"Stand aside or stand against me. The forest gives no third choice.",
		"I'll give you the same answer the forest gives every intruder, sooner or later.",
	},
	["race.nightelf.battle.w08.009"] = {
		"rolls {g:his|her} shoulders once, long ears laid back like a nightsaber's.",
		"draws {g:himself|herself} up to full kaldorei height and lets the foe take a good look.",
	},
	["race.nightelf.battle.w08.010"] = {
		"Whatever you are, you are not the first thing to threaten my people, and you will not be the worst.",
		"Demons, dragons, the Scourge on Hyjal... you are a short chapter. Let's close it.",
	},
	["race.nightelf.battle.w08.011"] = {
		"Demon. My people have been killing your kind since the Well of Eternity was lost.",
		"The Legion again. Ten thousand years, and you still haven't learned to stay away from us.",
	},
	["race.nightelf.battle.w08.012"] = {
		"The Scourge came to Hyjal too. It did not leave the way it came.",
		"Dead thing. The forests of my people have no place for you; let me show you out.",
	},
	["race.nightelf.battle.w08.013"] = {
		"Ah, company. It was getting almost too quiet.",
		"Finally, something that isn't a tree. Not that I mind trees.",
		"Oh good, a visitor. I'd nearly started talking to the moss.",
	},
	["race.nightelf.battle.w08.014"] = {
		"Elune, I won't ask you for victory. Only clear eyes, and a steady heart.",
		"Mother Moon, keep my sight sharp. I'll see to the rest.",
	},
	["race.nightelf.battle.w08.015"] = {
		"Moonlight on my side and the dark at my back. You should have waited for day.",
		"This is our hour, the hour of the kaldorei. You chose the wrong time.",
	},
	["race.nightelf.battle.w08.016"] = {
		"Fine. Quickly, then. I'd rather spend my years on almost anything else.",
		"Not what I'd planned for the hour, but the forest teaches you to take what comes.",
		"If this must happen, let it happen cleanly. My people have little patience left for mess.",
	},
	["race.nightelf.battle.w08.017"] = {
		"lets out a low hiss through {g:his|her} teeth, the sound of a Darkshore thicket with something hunting in it.",
		"steps lightly to one side, the way a Sentinel moves along a moonlit trail, and waits for the first mistake.",
	},
	["race.nightelf.battle.w08.018"] = {
		"For Nordrassil, and for all it cost us!",
		"For the Moon and the trees!",
	},
	["race.nightelf.battle.w08.019"] = {
		"Since Hyjal a wound can end me like anyone. Strange how much better that makes me fight.",
		"Mortal now, all of us. The priestesses call it a burden; in a fight it feels more like a spur.",
	},
	["race.nightelf.battle.w08.020"] = {
		"Ashenvale has lost enough to axe and fire. You'll take nothing more from anyone today.",
		"The kaldorei have watched over the wild places since before your kind had names. Leave them be.",
	},
	["race.nightelf.lowhp.w08.001"] = {
		"The priestesses said it plainly after Hyjal: we can die now. I'd rather not test how easily.",
		"Since the World Tree's gift was spent, I can bleed out like anyone. I'd rather not prove it here.",
	},
	["race.nightelf.lowhp.w08.002"] = {
		"Breathe. Go still. Kaldorei have survived worse by vanishing for a moment.",
		"A wounded nightsaber goes quiet, not wild. Quiet, then.",
	},
	["race.nightelf.lowhp.w08.003"] = {
		"Is that all? Teldrassil's bark has given me worse splinters.",
		"Bloodied, not beaten. Kaldorei don't fall that easily.",
		"Ha. The roots of Teldrassil have tripped me harder than that.",
	},
	["race.nightelf.lowhp.w08.004"] = {
		"staggers, one hand pressed to the wound, the light in {g:his|her} eyes flickering like a candle near its end.",
		"sinks to one knee, breathing hard, then forces {g:himself|herself} up with the stubbornness of an old tree that refuses to fall.",
	},
	["race.nightelf.lowhp.w08.005"] = {
		"A kaldorei expects centuries. This fight seems to have other plans.",
		"Odd, how small the world gets with blood in your eyes. Ten thousand years of history, and all I can see is the next breath.",
		"Too soon. A short life is something my people are still learning; I refuse to learn all of it today.",
	},
	["race.nightelf.lowhp.w08.006"] = {
		"The moon is up. Elune, if you are looking, now would be a good time.",
		"Under the moon, at least. If I fall, I fall where she can see me.",
	},
	["race.nightelf.lowhp.w08.007"] = {
		"That one I'll remember. And I remember for a very long time.",
		"You've drawn kaldorei blood. My people do not forget a debt like that.",
		"Mark this: the kaldorei keep long accounts.",
	},
	["race.nightelf.threat.w08.001"] = {
		"A Sentinel would have loosed already. Be grateful it's only me, and leave.",
		"My people held Ashenvale for ten thousand years against worse than you. Turn around.",
		"I have a kaldorei's patience, which lasts for ages, and a kaldorei's anger, which takes a heartbeat. Choose which you meet.",
	},
	["race.nightelf.threat.w08.002"] = {
		"You won't see me coming. You never see us coming. That is the only warning you get.",
		"Remember my face. Next time, you won't get the chance to see it.",
		"The kaldorei vanish into the night when they choose. Hope I don't choose.",
	},
	["race.nightelf.victory.w08.001"] = {
		"That's over. My people have outlasted empires; you were hardly going to be the exception.",
		"Fallen. We outlived the Highborne's pride and the Legion's fire. You never stood a chance.",
		"There. My people have seen kings and dragons fall. Forgive me if I don't stay to marvel.",
	},
	["race.nightelf.victory.w08.002"] = {
		"Another life ended. Since Hyjal I understand better what that costs, even for the one lying here.",
		"Before the World Tree's gift was lost, my people could pretend death was for others. Not anymore. Not even for this one.",
	},
	["race.nightelf.victory.w08.003"] = {
		"tilts {g:his|her} head, listening past the fight for anything else that moves, and only then lowers {g:his|her} guard.",
		"straightens slowly, the glow still bright in {g:his|her} eyes, and lets the silence settle.",
	},
	["race.nightelf.victory.w08.004"] = {
		"Elune, my thanks. Let me earn the next one as well.",
		"Elune kept her eye on me. I hope I gave her no reason to look away.",
		"Elune, you were near. I felt it, or wanted to, and in a fight that is nearly the same.",
	},
	["race.nightelf.victory.w08.005"] = {
		"Hah! Tell the owls. They love gossip.",
		"Not bad for someone who'd rather be sitting under a tree.",
		"Done! Someone tell the hippogryphs; they never believe me.",
	},
	["race.nightelf.victory.w08.006"] = {
		"The forest will take it back, as it takes everything. That is not cruelty; it is housekeeping.",
		"Fallen leaves feed the next spring, the druids of Darnassus teach. Even this will feed something.",
		"Leaf to soil, soil to root. The old cycle, given a small push.",
	},
	["race.nightelf.victory.w08.007"] = {
		"One less threat to the groves. The Sentinels can sleep a little easier.",
		"Done. Tell Darnassus the world is a little safer than it was.",
		"Over. The groves are a little quieter for it, as they should be.",
	},
	["race.nightelf.victory.w08.008"] = {
		"shakes the fight out of {g:his|her} long hair and lets out a slow breath.",
		"flexes {g:his|her} long fingers one by one, as if counting them, and seems satisfied with the total.",
	},
	["race.nightelf.victory.w08.009"] = {
		"Humans would have a song about that by tomorrow. My people will simply remember it, which is worse.",
		"The short-lived boast after every fight. I'll just remember this one for a very long time, which is worse.",
		"Some races would carve this in stone. Mine will just never forget it.",
	},
	["race.nightelf.victory.w08.010"] = {
		"Rest. The fight is over, and I have no quarrel with what you leave behind.",
		"Ishnu-alah. Whatever you were, be at peace now.",
		"Go gently. I take no joy in this part, only in its being over.",
	},
	["race.nightelf.victory.w08.011"] = {
		"Back where you came from. Ten thousand years, and the kaldorei still finish what the Legion starts.",
		"Another demon unmade. The War of the Ancients never truly ended, the old sentinels say; it only grew smaller.",
	},
	["race.nightelf.victory.w08.012"] = {
		"lifts {g:his|her} face to the moon for a long moment, as if reporting to someone.",
		"turns toward the moon and inclines {g:his|her} head, a small thanks given without words.",
	},
	["race.nightelf.victory.w08.013"] = {
		"My heart is still racing. A kaldorei is supposed to be calm. A kaldorei is also allowed to breathe.",
		"Hands steady, heart loud. The Sentinels say the heart never quite learns to keep quiet.",
	},
	["race.nightelf.victory.w08.014"] = {
		"Next? Kaldorei don't tire quickly, and I've barely begun.",
		"That's one. My people count in thousands; there's room on the tally.",
		"Again, if you like. My people have ten thousand years of practice at starting over.",
	},
	["race.nightelf.victory.w08.015"] = {
		"The Sentinels speak of their fallen as if the forest still held them. No one will speak of this one at all.",
		"So many dead in my people's long story. I add one more to the margin, without a name.",
	},
	["race.nightelf.victory.w08.016"] = {
		"Lie still. The Scourge once climbed Mount Hyjal and found the kaldorei waiting, as you did.",
		"Back to rest. Whatever raised you will find nothing left of you to use.",
	},
]==])

NS:RegisterContextTexts("race:nightelf", "enUS", "base_spells", [==[
	["race.nightelf.attack.001"] = {
		"Swift as the owl!",
		"For the forest!",
		"Let the moon guide this one!",
	},
	["race.nightelf.buff.001"] = {
		"Elune's grace on you, {target}. Wear it lightly.",
		"There. Go with the patience of the forest and the speed of the stag.",
	},
	["race.nightelf.heal.001"] = {
		"Be easy, {target}. Flesh mends like bark, given a little help.",
		"There. It heals the way the forest heals: slowly, from within, and strongest at the scar.",
	},
	["race.nightelf.heal.w06.001"] = {
		"The Sentinels have a saying: no hurt is older than the forest, and the forest is still standing.",
		"My people have outlived empires and a sundered sea. One more wound will not be the thing that ends us.",
	},
	["race.nightelf.heal.w06.002"] = {
		"Linen, tight, then a knot. The Sentinels bind their wounds in silence; I can at least try.",
		"Wrapped and tied off. Not the priestesses' blessing, but it will hold.",
	},
	["race.nightelf.buff.w07.001"] = {
		"The Sentinels teach that readiness is a stillness waiting to move. Stillness I can do.",
		"The patience of an owl on its branch, and its quickness when it counts. So the Sentinels teach it.",
	},
	["race.nightelf.heal.w07.001"] = {
		"Elune watches over the wounded, the priestesses say. I'd rather not need her watching too often.",
		"The priestesses of Darnassus say Elune keeps count of every hurt. I'd like my count kept short.",
	},
	["race.nightelf.attack.w08.001"] = {
		"Ashenvale's anger, in one blow!",
		"From the dark between the trees!",
		"From the shadows of Teldrassil!",
	},
	["race.nightelf.attack.w08.002"] = {
		"Swift, silent, sure.",
		"Now, while you blink.",
	},
	["race.nightelf.attack.w08.003"] = {
		"Elune, steady my hand!",
		"By the moon's grace!",
	},
	["race.nightelf.attack.w08.004"] = {
		"Ten thousand years of practice. Here's a sample.",
		"Patience is over. Meet the other side of the kaldorei.",
	},
	["race.nightelf.attack.w08.005"] = {
		"moves in a blur, with the soundless speed of an owl's wing.",
		"strikes out of stillness, the way a nightsaber does: nothing, and then everything.",
	},
	["race.nightelf.buff.w08.001"] = {
		"Settled. Like a nightsaber's coat before the cold: you don't see it, but it's there.",
		"Something settles in, quiet and close, like the hush in Ashenvale before the wind arrives.",
		"There. Prepared, and without hurry. A kaldorei readies as the forest readies for winter: early, and without fuss.",
	},
	["race.nightelf.buff.w08.002"] = {
		"That will do. The kaldorei never set out unready, and neither will I.",
		"All set. Teldrassil didn't grow so tall by waiting to feel ready.",
		"Ready enough. Even an owl ruffles its feathers before it flies.",
	},
	["race.nightelf.buff.w08.003"] = {
		"rolls {g:his|her} shoulders and goes very still for a moment, like a Sentinel checking the line of the trees before a patrol.",
		"draws a slow breath, eyes half-closed, and lets something settle over {g:him|her} as softly as a leaf on still water.",
	},
	["race.nightelf.buff.w08.004"] = {
		"Take this with you, {target}. Elune's children look after one another.",
		"There, {target}. A little of the forest's patience goes with you.",
	},
	["race.nightelf.buff.w08.005"] = {
		"That should hold, {target}. Wear it the way a Sentinel wears her cloak: without thinking about it.",
		"Done. Now you're harder to hurt, {target}, and that makes my work easier.",
	},
	["race.nightelf.heal.w08.001"] = {
		"I'll remember this wound long after it's gone. A kaldorei forgets nothing, not even the small hurts.",
		"The scar will fade; the memory won't. That is how my people carry their wounds.",
	},
	["race.nightelf.heal.w08.002"] = {
		"Better. The ache drains off like dew at first light.",
		"There, the ache lets go, slowly, like a root releasing a stone.",
	},
	["race.nightelf.heal.w08.003"] = {
		"Better. I'd hate to have to explain a new hole to the priestesses.",
		"There. No need to trouble the Temple of the Moon over this one.",
	},
	["race.nightelf.heal.w08.004"] = {
		"Before Hyjal, they say, a wound like this was nothing to us. Now I watch it close and feel grateful.",
		"The priestesses say the immortal never learned to tend their hurts. We are learning now.",
	},
	["race.nightelf.heal.w08.005"] = {
		"Enough. A Sentinel would already be moving again; so will I.",
		"Good enough to go on. My people learned patience, but not the lying-about kind.",
	},
	["race.nightelf.heal.w08.006"] = {
		"presses a hand to the wound and closes {g:his|her} eyes, as still as a heron at the water's edge, until the worst has passed.",
		"breathes slowly while the hurt eases, ears lowered, the glow of {g:his|her} eyes dimming for a moment and then returning.",
	},
	["race.nightelf.heal.w08.007"] = {
		"Linen and patience. The Temple of the Moon would do better, but linen is what I have.",
		"Tied off neatly. Kaldorei hands are quick with a knot, even shaking ones.",
	},
	["race.nightelf.heal.w08.008"] = {
		"Bitter as Darkshore seaweed. Still, it's working.",
		"Tastes like something brewed by a goblin who has never seen a moonwell. It works, though.",
	},
	["race.nightelf.heal.w08.009"] = {
		"The pain recedes like the tide under the moon's pull. Elune, I suspect, has a hand in both.",
		"Easing, slowly, the way moonlight fills a glade: you don't notice it until it's there.",
	},
	["race.nightelf.heal.w08.010"] = {
		"Careless. A kaldorei should hear a blow coming. Lesson noted, wound closed.",
		"That one I should have caught. Long ears, and still I didn't hear it. Never again.",
	},
	["race.nightelf.heal.w08.011"] = {
		"A warlock's stone. My people have very old opinions about that sort of magic, but I'll have them later.",
		"Warlock-made or not, it mends. The priestesses would frown; the priestesses aren't bleeding.",
	},
	["race.nightelf.heal.w08.012"] = {
		"Hold together. Teldrassil wasn't grown in a day, and I won't fall in one.",
		"Closing up. Good. I have a long road, and fewer years to walk it than my ancestors had.",
	},
	["race.nightelf.heal.w08.013"] = {
		"Easy, {target}. Elune has mended worse than you, and so have I.",
		"Keep still. The moon's mercy works best once you stop squirming.",
	},
	["race.nightelf.heal.w08.014"] = {
		"There you are, {target}. Even the Temple of the Moon couldn't have done it faster.",
		"Better? Good. Even the wisps would be impressed, and they've seen a great deal.",
	},
	["race.nightelf.heal.w08.015"] = {
		"Every life I mend is a small debt paid to the forest that sheltered my people.",
		"Kaldorei healers learned their art over ten thousand years. I'm glad to spend a moment of it on someone in need.",
	},
	["race.nightelf.heal.w08.016"] = {
		"lays a hand lightly on the wounded one, and for a breath {g:his|her} eyes shine brighter, silver as moonlight on still water.",
		"bends over the hurt with the quiet care of a priestess at a moonwell, and does not hurry.",
	},
	["race.nightelf.heal.w08.017"] = {
		"Elune's light on you, {target}. Let it do its work.",
		"Rest under Elune's gaze a moment. The worst is past.",
		"May the moon keep watch over your mending, {target}.",
	},
	["race.nightelf.heal.w08.018"] = {
		"Less fuss. My people survived the end of a world; you can survive this.",
		"Stop grimacing. The Sentinels in Ashenvale patch up worse every week.",
	},
	["race.nightelf.heal.w08.019"] = {
		"Since Hyjal we all know how thin the thread is. I'll hold this one's thread a while longer.",
		"Mortality is new to my people; caring for the mortal is not. The priestesses have always done it.",
	},
	["race.nightelf.heal.w08.020"] = {
		"Breathe slowly, {target}. Slower. Like the forest does.",
		"Let the pain go out with your breath. In, and out. There.",
	},
	["race.nightelf.heal.w08.021"] = {
		"murmurs a few soft words in Darnassian over the wound, closer to a lullaby than to anything grand.",
		"kneels beside the hurt one, long fingers steady, and speaks low, as one speaks to a startled fawn.",
	},
	["race.nightelf.heal.w08.022"] = {
		"{target}, lucky for you the kaldorei are patient healers. Otherwise I'd be cross by now.",
		"Again, {target}? I have centuries of patience. Try not to use them all up.",
	},
	["race.nightelf.heal.w08.023"] = {
		"Let them walk on. The world is better with one more person in it who isn't bleeding.",
		"One more set back on their feet. The forest would approve; it always favors what grows.",
	},
	["race.nightelf.heal.w08.024"] = {
		"There, {target}. Go on, and may Elune keep you out of trouble. She rarely manages it with me.",
		"Better. Off you go, {target}, and try to come back without any new holes.",
	},
	["race.nightelf.rezother.w08.001"] = {
		"Come back. Elune has not finished with you.",
		"Wake. The moon still has a road for you to walk.",
		"Return. Even after Hyjal, not every ending has to be the last.",
	},
	["race.nightelf.rezother.w08.002"] = {
		"kneels and murmurs a long Darnassian phrase over the fallen, patient as the moon waiting on the tide.",
		"bows low over the fallen, silver light gathering in {g:his|her} eyes, and calls them back in the old tongue of the kaldorei.",
		"sits back on {g:his|her} heels beside the body and speaks to it softly, the way the priestesses speak to the very old and the very young.",
	},
	["race.nightelf.travel.w08.001"] = {
		"The hearthstone grows warm. My people distrust most magic, but a stone that only wants to go home is hard to dislike.",
		"A little stone that remembers one place and pulls toward it. My people, of all people, understand that.",
		"Home by way of a stone. Our elders would frown at the shortcut; my feet are grateful for it.",
	},
]==])

NS:RegisterContextTexts("race:nightelf", "enUS", "base_life", [==[
	["death.nelf.01"] = {
		"Elune... now I see your light...",
		"The moon is close tonight. Closer than it has ever been.",
	},
	["rez.nelf.01"] = {
		"I walked in the Dream, and the Dream let me go.",
		"The roots held me for a while, then loosened their grip.",
	},
	["race.nightelf.levelup.w08.001"] = {
		"Stronger. My people once had forever to grow; now every step forward counts.",
		"A little more than I was. Since Hyjal, my people can't take growing for granted.",
	},
	["race.nightelf.levelup.w08.002"] = {
		"stands very still as something new takes root within {g:him|her}, slow and certain as a seedling of Teldrassil.",
		"lifts {g:his|her} chin, and for a moment the glow in {g:his|her} eyes burns a shade brighter.",
	},
]==])

NS:RegisterContextTexts("race:nightelf", "enUS", "base_exploration", [==[
	["muse.nelf.01"] = {
		"I remember when this land was young. It was more beautiful, and more cruel.",
		"Centuries pass like seasons, and sometimes I catch myself greeting trees that are no longer there.",
	},
	["race.nightelf.muse.001"] = {
		"Since Nordrassil gave up its strength at Hyjal, the years count for us too. I still catch myself planning centuries ahead.",
		"We traded our endless years to stop the Legion at the World Tree. A fair price, I think. I am still learning how to pay it.",
		"Mortal. The word sits strangely in my mouth, like a language I never meant to learn.",
	},
	["race.nightelf.muse.002"] = {
		"Teldrassil is beautiful, and young, and grown without the blessing the first tree had. Some druids will not meet your eyes if you ask about it.",
		"A tree planted in hope and in haste. I love Teldrassil, but I listen to it the way one listens to a cough.",
		"Our new home rests in the boughs of a tree that never knew the blessing of the Aspects. We do not speak of that at table.",
	},
	["race.nightelf.muse.003"] = {
		"Elune does not raise her voice. I feel her the way one feels a friend reading quietly over one's shoulder.",
		"To me Elune lives in every silver thing: a river, an old coin, the eye of an owl.",
		"When I am weary I think of the moonwells of home, still and silver, and something in me grows still as well.",
	},
	["race.nightelf.muse.004"] = {
		"You younger races rush so. Sit a moment; the world will still be here.",
		"Everything is urgent to those who count their lives in decades. Forgive me if I walk slowly.",
		"Patience is not idleness. It is having watched how things usually turn out.",
	},
	["race.nightelf.muse.005"] = {
		"Our own forebears drew the Legion into this world through the Well of Eternity. Kaldorei memory is long, and it does not forget even when it would like to.",
		"The Highborne were the brightest of us, and they nearly ended everything. I have been wary of bright things ever since.",
		"When the old ones speak of the Sundering, they do not raise their voices. Some memories are too heavy to lift that high.",
	},
	["race.nightelf.muse.006"] = {
		"stands so still for a moment that a passing bird might take {g:him|her} for a sapling.",
		"listens with the patience of the old forests, head tilted toward some sound only {g:he|she} seems to catch.",
		"moves without a sound, out of a habit older than most kingdoms of this world.",
	},
	["race.nightelf.muse.007"] = {
		"Darnassus: white stone among the branches, the Temple of the Moon, the slow talk of owls. I carry it like a seed in my pocket.",
		"In Darnassus no one hurries, and even the fountains seem to think before they speak.",
		"I miss the quiet of Darnassus, where even an argument is carried on in soft voices.",
	},
	["race.nightelf.muse.008"] = {
		"Malfurion walks the Emerald Dream while the rest of us keep the waking world. I wonder what he would make of it, if he opened his eyes.",
		"The great archdruid sleeps, and the High Priestess keeps watch without him. Some burdens are shared even across a dream.",
		"Our druids answer to the Dream and our Sentinels to the moon. Between them, the forest has two keepers and one heart.",
	},
	["race.nightelf.muse.009"] = {
		"Centuries of my people's practice, and still no one has taught a human to walk quietly.",
		"Dwarves dig, gnomes tinker, humans build walls. We plant something and wait. It works better than it sounds.",
		"Some call us aloof. We are simply waiting to see whether you will still be here in a century.",
	},
	["race.nightelf.muse.010"] = {
		"The orcs cut Ashenvale for their fires. A tree that took three centuries falls in an afternoon, and the axe never learns what it ended.",
		"Every felled tree in Ashenvale is a page torn from a book my people were still reading.",
		"Some of my people count the orc camps in Ashenvale the way others count debts. I understand them, even when I wish I did not.",
	},
	["race.nightelf.subzone_enter.001"] = {
		"{subzone}. The land remembers older names than this one. I wonder which it prefers.",
		"{subzone}. I listen before I look; a place says the most in its first silence.",
		"{subzone}. Every name is a new cloak on an old body. I try to see the body.",
	},
	["race.nightelf.landmark.w02.01"] = {
		"{landmark}. I listen for the oldest thing in this place; it is rarely the walls.",
		"{landmark}. Names change faster than the land beneath them. I greet the land first, then the name.",
	},
	["race.nightelf.subzone_enter.w02.01"] = {
		"{subzone}. Quietly, now. Let it see me before it hears me.",
		"{subzone}. Ishnu-alah, whoever keeps this place.",
	},
	["race.nightelf.landmark.w08.001"] = {
		"{landmark}. Whoever built it, I count how many trees it cost, and whether anyone planted any back.",
		"{landmark}. A place with a name and a purpose. My people would ask one thing more of it: what was growing here before.",
		"{landmark}. Young walls, most likely. Still, someone chose this spot and stayed. The kaldorei respect staying.",
	},
	["race.nightelf.landmark.w08.002"] = {
		"regards {landmark} with the unhurried attention of {g:his|her} people, as if guessing how many centuries it might last.",
		"takes in {landmark} quietly, eyes lingering on what is old in it and passing lightly over what is new.",
	},
	["race.nightelf.landmark.w08.003"] = {
		"{landmark}. Sturdy. For now.",
		"{landmark}. Built to last, they will tell you. My people have heard that before.",
	},
	["race.nightelf.muse.w08.001"] = {
		"The humans call a forest old when it has stood two hundred years. I have not the heart to correct them.",
		"A hundred-year oak, someone told me proudly. I nodded. Among my people that is a sapling with ambitions.",
		"Old, to the young races, means a grandmother's lifetime. To mine it once meant something very close to always.",
	},
	["race.nightelf.muse.w08.002"] = {
		"Since Hyjal, some of our elders have found the first gray in their hair. They touch it the way one touches a fresh scar.",
		"Gray at the temples: a human thing, we used to think. Now the oldest of us are learning it too, strand by strand.",
		"Our elders never had to count years. Now a few of them count gray hairs instead, and pretend they are not counting.",
	},
	["race.nightelf.muse.w08.003"] = {
		"Dwarves show friendship with a roast the size of a small wolf. I take the bread and thank them warmly for the rest.",
		"The forest feeds my people without much fuss: fruit, nuts, a fish when the river allows. Dwarven cooking is another kind of argument.",
		"Bread, fruit, cold water from a clear spring. My people feast quietly, and nobody has to be carried home.",
	},
	["race.nightelf.muse.w08.004"] = {
		"The orcs killed Cenarius in Ashenvale. A demigod of the forest, felled by hands that had never planted anything. I tell myself this Horde is not that Horde. I rarely believe it.",
		"Cenarius walked the forests of Kalimdor before any of us were born, and an orc's axe ended him. Some debts are too large for anyone to collect.",
		"The Horde talks of honor now. Cenarius is still dead.",
	},
	["race.nightelf.muse.w08.005"] = {
		"goes still against the nearest patch of shade and, for a breath, is simply not there.",
		"lets {g:his|her} outline soften into the dimness, an old trick of {g:his|her} people, and waits.",
		"stops moving entirely and becomes, for a heartbeat, one more shadow among the others.",
	},
	["race.nightelf.muse.w08.006"] = {
		"When one of us falls, the spirit rises as a wisp and drifts back toward the living. I find that more comforting than any grave.",
		"My people do not linger as gray ghosts. We go as small lights, quick and quiet, looking for the way back.",
		"Even our spirits keep the old manners: a little light, no noise, and a long patience.",
	},
	["race.nightelf.muse.w08.007"] = {
		"For centuries our druids slept in the Dream while the Sentinels kept the forest awake. When people ask why the Sentinels are so hard to impress, I tell them that.",
		"The druids slept and dreamed; the Sentinels stayed awake for them, year upon year. Every watch kept today owes them something.",
	},
	["race.nightelf.muse.w08.008"] = {
		"Archdruid Staghelm is very sure of himself. Certainty suits a leader. I only wish I knew where he finds so much of it.",
		"Fandral Staghelm leads the druids while Malfurion sleeps, and he does it with a firm hand. Some of my people find that reassuring; some keep very quiet.",
		"The archdruid speaks for the forest with great confidence. The forest, as far as I can tell, has not been asked.",
	},
	["race.nightelf.muse.w08.009"] = {
		"Tyrande Whisperwind has led the Sisters of Elune since before the world broke. In her quiet, ten thousand years stand in one person.",
		"The High Priestess never looks tired. More than any miracle, that is what I would ask Elune for.",
		"Ten thousand years at the head of her people, and Tyrande still crosses the temple as if every step of it were new to her.",
	},
	["race.nightelf.muse.w08.010"] = {
		"The high elves are the grandchildren of the Highborne my people sent across the sea. Now Quel'Thalas has fallen. I do not know what we owe them, if anything. I think about it more than I would admit.",
		"Cousins, in a way: the high elves kept the magic we gave up and carried it east over the sea. Now their kingdom burns, and we hear of it the way one hears of a far relative's illness.",
	},
	["race.nightelf.muse.w08.011"] = {
		"Human mages juggle fire in the street and call it study. My people once called that the beginning of the end.",
		"Gnomes show off their spells the way children show off a frog. I smile politely and step back two paces.",
		"My people banished arcane magic and still lost half the world to it. Forgive me if I flinch near a human spellbook.",
	},
	["race.nightelf.muse.w08.012"] = {
		"Dwarves laugh with their whole body, as if the joke might escape otherwise. I have grown fond of the noise, against every instinct of my people.",
		"A dwarf will tell you exactly what he thinks of you, then buy you a drink. My people need a century to manage either.",
		"Dwarven friendship arrives like a rockslide: all at once, very loud, and impossible to refuse. Kaldorei friendship grows like moss. Both hold.",
	},
	["race.nightelf.muse.w08.013"] = {
		"The gnomes lost their city and kept their cheer. My people lost their forests and kept their silence. I am not sure which of us chose better.",
		"Ask a gnome when Gnomeregan will be retaken and you get a season. Ask my people anything and you get 'in time'. The same hope, measured differently.",
		"Gnomes talk faster than my people think. I have learned to nod and catch up later.",
	},
	["race.nightelf.muse.w08.014"] = {
		"Befriend a human and you have agreed, sooner or later, to grieve. My people used to avoid it. Lately I find I do not want to.",
		"Humans burn bright and brief, like dry twigs. You learn to sit close to the fire anyway.",
		"Human friends age while you are still learning their names properly. It is a lesson in paying attention sooner.",
	},
	["race.nightelf.muse.w08.015"] = {
		"Owls keep the same hours as my people and ask the same few questions. I have always liked them.",
		"An owl turns its head and looks at you as if you owed it an answer. Among my people that counts as good manners.",
		"Owls hunt without a sound and watch without blinking. My people have been accused of the same, and taken it as a compliment.",
	},
	["race.nightelf.muse.w08.016"] = {
		"A nightsaber's purr is a sound you feel in your ribs before you hear it. Nothing in the world is more reassuring.",
		"Horses are fine animals. They simply lack the dignity of a great cat that has decided you may stay.",
		"Give me a great cat over any horse. A horse carries you; a nightsaber decides to.",
	},
	["race.nightelf.muse.w08.017"] = {
		"Ask an old sentinel about the War of the Ancients and she will talk about the smell of the camps, the color of the sky that year, anything but the battles.",
		"Ten thousand years since the War of the Ancients, and the veterans among us still do not tell it in order. Grief keeps its own calendar.",
		"The War of the Ancients is history to the young races and a family matter to mine. Some of our elders were there, and they lower their eyes when it comes up.",
	},
	["race.nightelf.muse.w08.018"] = {
		"Darkshore was not always a coast. My people remember when the sea was somewhere else entirely, and they walk its beaches politely, as guests.",
		"Auberdine knows exactly what it is: a dock, a few lanterns, and the sea that swallowed the old shore. I like a town that does not pretend.",
		"Darkshore is gray and damp and beautiful, the way an old grief grows beautiful if you live beside it long enough.",
	},
	["race.nightelf.muse.w08.019"] = {
		"Bows, to my people, are less a weapon than a way of paying attention. You cannot hit what you have not watched for a long time.",
		"My people say a good shot is mostly waiting. The arrow is only the short part at the end.",
		"Watch the leaf before you watch the mark, my people say: the wind tells you more than the eye does.",
	},
	["race.nightelf.muse.w08.020"] = {
		"When my people say nothing for an hour, humans ask whether we are angry. We are listening. It is different.",
		"Silence is not sulking. Among the kaldorei it is half of every conversation.",
		"I am not ignoring you. I am giving your words time to land.",
	},
	["race.nightelf.muse.w08.021"] = {
		"Nordrassil still stands on Hyjal, I am told, scarred but standing. I would like to see it once, and I am afraid to.",
		"Our first World Tree is still on its mountain, they say, with the burns of the battle in its bark. Some pilgrimages are better kept as an intention.",
	},
	["race.nightelf.muse.w08.022"] = {
		"Felwood was once part of the same green as Ashenvale. Now the leaves rot on the branch and the furbolgs go mad. A forest can be poisoned like a well.",
		"I have heard what Felwood has become. Corruption does not cut a tree down; it teaches it to grow wrong. That is worse.",
		"Some of my people go to Felwood to heal it, one sick grove after another. I admire them. I am not sure I could bear to watch.",
	},
	["race.nightelf.muse.w08.023"] = {
		"The satyrs were Highborne once. Whatever bargain gave them horns and hooves, I hope they at least read the terms.",
		"Every satyr is a Highborne who said yes to the wrong voice. When strangers offer me power, I keep my answers short.",
		"Horns, hooves and a Highborne's manners gone sour. Every satyr is a warning dressed up as a joke.",
	},
	["race.nightelf.muse.w08.024"] = {
		"Some months I feel Elune close, some months far. The moon does the same, and nobody calls it faithless.",
		"The priestesses teach that even a dark moon is still there, only turned away. I hold on to that on the bad days.",
		"The moon thins to a thread and comes back whole every time. I try to remember that when I feel thin myself.",
	},
	["race.nightelf.muse.w08.025"] = {
		"Elune-adore. May she find you on the dark roads, whoever you are.",
		"Elune-adore. It costs nothing to wish someone her light.",
		"Elune-adore. Walk softly, and may she walk with you.",
	},
	["race.nightelf.muse.w08.026"] = {
		"My people forgive, eventually. Our 'eventually' has been known to outlast a human dynasty.",
		"Never insult a night elf's grandmother. She may still be alive, and she remembers faces.",
		"A kaldorei grudge is not angry. It is simply very, very patient.",
	},
	["race.nightelf.muse.w08.027"] = {
		"Every season the Warsong lumber camps push a little deeper into Ashenvale. The Sentinels answer with arrows; the forest answers more slowly, but it answers.",
		"Ashenvale is a border now. My people never wanted borders in a forest, and yet here we are, guarding it trunk by trunk.",
		"The Warsong cut for their fires and their war engines. Each stump in Ashenvale is a small grave, and my people tend them as such.",
	},
	["race.nightelf.muse.w08.028"] = {
		"Under the Great Sea lies the land my people walked before the Well tore itself apart. I never look at deep water without thinking of the streets beneath it.",
		"The Maelstrom still turns where the Well of Eternity was. Ten thousand years, and the wound has not stopped spinning.",
		"Sailors fear the Maelstrom as a hazard of the sea. My people know it as the place where our capital used to stand.",
	},
	["race.nightelf.muse.w08.029"] = {
		"From the docks of Rut'theran the tree fills half the sky. From Auberdine it is a shape on the water. Any farther, and you carry it inside.",
		"Teldrassil to Auberdine, Auberdine to Menethil. So many journeys of my people begin with a boat and a long look back at the tree.",
		"Whenever the boat pulls away from Rut'theran, someone on deck goes quiet and watches the tree until it is gone.",
	},
	["race.nightelf.muse.w08.030"] = {
		"Stormwind is a marvel of stone, and the whole city seems to stand on guard against the grass.",
		"Humans pave everything. Then the moss arrives, slow and polite, to correct them.",
		"Human cities are built to outlast their builders. To my people, that is the saddest thing about them.",
	},
	["race.nightelf.muse.w08.031"] = {
		"Ironforge is warm and loud and kind, and there is no sky in it. After a day or two, my people catch themselves looking up for something that is not there.",
		"Stone over my head, stone under my feet. The dwarves call it shelter. To a night elf it feels like holding one's breath.",
		"In Ironforge the forge never sleeps and nobody can tell you what hour it is. My people find that harder than any battle.",
	},
	["race.nightelf.muse.w08.032"] = {
		"hums a few notes of something very old under {g:his|her} breath, then lets the tune trail off unfinished.",
		"murmurs part of an ancient melody, so softly it is almost breathing, and stops well before the end.",
	},
	["race.nightelf.muse.w08.033"] = {
		"lifts {g:his|her} eyes upward for a moment, the way {g:his|her} people do, as if to make sure the sky has not wandered off.",
		"tips {g:his|her} head back and looks up briefly, an old kaldorei habit, checking on something only {g:he|she} could name.",
	},
	["race.nightelf.muse.w08.034"] = {
		"Kaldorei: children of the stars. A grand name for a people who mostly want to be left alone with a good tree.",
		"We named ourselves after the stars and then spent ten thousand years among the leaves. Perhaps that is the whole of my people in one sentence.",
		"Children of the stars, we call ourselves. Nobody, I suspect, ever asked the stars.",
	},
	["race.nightelf.muse.w08.035"] = {
		"My people's patience was built for centuries. This war asks for days. I am learning to hurry without growing careless.",
		"Patience served us for millennia. Now the world moves at a human pace, and a night elf who waits too long finds the door already shut.",
		"A thousand years to decide used to be prudence. Now it is simply too late.",
	},
	["race.nightelf.muse.w08.036"] = {
		"Night elves are hard to hit, people complain. We grew up in forests full of things with claws.",
		"Dodging is not a trick. It is ten thousand years of sharing the woods with things that bite.",
		"If you mean to hit a night elf, aim where we will be in a moment. Most people aim where we were.",
	},
	["race.nightelf.muse.w08.037"] = {
		"Hippogryphs are proud, vain and very particular about their feathers. Perhaps that is why my people get on with them so well.",
		"Half owl, half stag, and wholly convinced of its own beauty. The hippogryph is a very kaldorei creature.",
		"A hippogryph will carry you anywhere, and afterwards it will make sure you know it did you a favor.",
	},
	["race.nightelf.muse.w08.038"] = {
		"My people used to plant a tree and wait to sit in its shade. Now we plant for whoever comes after. It is the human way, and it is harder than it looks.",
		"Once a night elf could bury an acorn and expect to rest under the oak. Since Hyjal, we plant for others. I am still getting used to the generosity of it.",
	},
	["race.nightelf.muse.w08.039"] = {
		"The young races sleep when it is dark and wake when it is bright. My people keep a more interesting schedule, and we are very tired of explaining it.",
		"In a human inn, everyone starts yawning just as a night elf is properly awake. We have learned to read quietly by the hearth.",
	},
	["race.nightelf.muse.w08.040"] = {
		"Half the ruins of Kalimdor were ours once. The other races explore them with lanterns and picks. I try not to read the carvings over their shoulders.",
		"Explorers call our old cities ruins and sell the pieces in Ironforge. I suppose they are ruins. They were also somebody's kitchen.",
		"Every broken column in Ashenvale was carved by someone who expected to see it standing forever. For a long while, they were right.",
	},
	["race.nightelf.muse.w08.041"] = {
		"Elune is gentle, and her priestesses ride to war. My people have never found that a contradiction. Mercy needs someone standing in front of it.",
		"My people worship a goddess of the moon and of mercy, and her temple trains archers. A soft heart and a steady hand were never enemies among the kaldorei.",
	},
	["race.nightelf.muse.w08.042"] = {
		"The Legion came through our own front door once. Every warlock I see in an Alliance city, I mark and remember.",
		"Humans let warlocks walk their streets with demons on a leash. My people once had a queen who thought she could keep demons on a leash too.",
		"My people do not trust a power that comes when called and then stays for supper.",
	},
	["race.nightelf.muse.w08.043"] = {
		"There she is. Whatever the day cost, the moon rises over it all the same, and I feel less alone in it.",
		"Elune's lamp is lit. I lift my face to it the way one turns toward a friend coming into the room.",
		"The moon is high, and with her the oldest part of me wakes.",
	},
	["race.nightelf.muse.w08.044"] = {
		"The stars are out. My people were named for them; it would be rude not to look up.",
		"Stars overhead. Among my people, looking up is a kind of greeting.",
		"Look up while you can. The stars wait for no one, not even for us.",
	},
	["race.nightelf.muse.w08.045"] = {
		"Dawn. The hour when my people used to draw the curtains of the forest and go to sleep. I keep going, out of a habit borrowed from the humans.",
		"Daybreak, and the forest my people knew would be settling down to sleep about now. The world I live in has other ideas.",
	},
	["race.nightelf.muse.w08.046"] = {
		"In Moonglade, they say, a tauren and a night elf can share a path and a silence. I find that more hopeful than any treaty.",
		"Moonglade answers to the Cenarion Circle and to no banner. Some days I think the rest of the world should be run by a forest.",
	},
	["race.nightelf.muse.w08.047"] = {
		"The tauren honor the Earth Mother and walk lightly on the land. If they did not keep company with the orcs, my people might have called them friends.",
		"Tauren druids, I hear, learned at the feet of the same demigod as ours. Strange cousins: one teacher, two sides of a war.",
		"Tauren and kaldorei both listen to the land. We only disagree about who should be listening beside us.",
	},
	["race.nightelf.muse.w08.048"] = {
		"The Forsaken walk without breath and without end. My people gave up forever to save the world; they had it forced on them. Neither of us got what we would have chosen.",
		"Undying is not the same as immortal. Watching the Forsaken, I understand a little better what my people lost, and what we were spared.",
	},
	["race.nightelf.muse.w08.049"] = {
		"My people and the trolls were enemies before either had written anything down. Some feuds are older than the alphabets that record them.",
		"Trolls remember us. That is the trouble with long memories: they run in both directions.",
		"The trolls had empires when my people were young, and so did we. Only the grudges have outlived both.",
	},
	["race.nightelf.muse.w08.050"] = {
		"Rain. My people never hurried in from it. It was here first, and it has things to say.",
		"A little rain never kept a kaldorei under a roof. Everything green is drinking; it would be rude to complain.",
		"Rain on my shoulders and on the road. My people would call this a conversation, not bad weather.",
	},
	["race.nightelf.muse.w08.051"] = {
		"Snow is a long sleep for the land. My people respect sleep; we have done a great deal of it.",
		"Snow, and everything beneath it resting. The druids of my people would call it a dream the land is having.",
	},
	["race.nightelf.muse.w08.052"] = {
		"Your language is efficient. In mine it takes a full breath to say good morning, and we consider that the point.",
		"In Darnassian a greeting takes a whole breath. In Common it takes a nod. I am still deciding which is ruder.",
	},
	["race.nightelf.muse.w08.053"] = {
		"Every wolf, bear and stag of Kalimdor was here before my people learned to walk quietly. We were the students; they were the forest's first teachers.",
		"My people learned stillness from the deer and watchfulness from the owl. The rest we had to work out ourselves, and it shows.",
	},
	["race.nightelf.muse.w08.054"] = {
		"Not every night elf talks to trees. Some of us simply prefer them to people, which is a different thing.",
		"People assume my kind all commune with the forest. Most of us just know where the good shade is.",
		"No, I cannot ask the oak what it thinks. I can guess, though: it thinks you are standing on its roots.",
	},
	["race.nightelf.muse.w08.055"] = {
		"Shandris Feathermoon holds a fortress off the coast of Feralas, far from any tree of ours. My people go where they are needed, and they bring their quiet along.",
		"Feathermoon Stronghold, out on the water by Feralas: kaldorei on an island, watching the old forests across the waves. That sounds like us.",
	},
	["race.nightelf.muse.w08.056"] = {
		"Yes, I heard that. Long ears are not decoration.",
		"Whisper all you like. My people's ears were made for forests where a whisper is the loudest thing for a mile.",
		"My ears hear everything. My manners pretend otherwise. Please do not test either.",
	},
	["race.nightelf.muse.w08.057"] = {
		"In Darnassus the houses are built around living trees, never through them. A small courtesy, repeated a thousand times, becomes a city.",
		"My people do not cut a branch to make room for a door. We move the door. It takes longer, and the house is happier for it.",
		"Other races build first and plant a garden after. We find a tree and ask it, more or less, where the rooms should go.",
	},
	["race.nightelf.muse.w08.058"] = {
		"The priestesses say Elune gathers her children when they fall. I hope she is patient with the latecomers. We are new at dying.",
		"My people used to think of death as something that happened to others. Now we must trust Elune with it too, and trust is a slow craft.",
		"We are a people learning to mourn properly, ten thousand years late. Elune, I hope, gives lessons.",
	},
	["race.nightelf.muse.w08.059"] = {
		"looks around for something green, the way {g:his|her} people do in every place, and makes do with whatever there is.",
		"searches the surroundings for anything alive and rooted, shoulders easing a little if {g:he|she} finds it, tensing a little if not.",
	},
	["race.nightelf.muse.w08.060"] = {
		"draws a long, slow breath, the kind {g:his|her} people take before saying anything that matters, and then says nothing at all.",
		"seems about to speak, weighs the words for a long moment in the kaldorei way, and lets them go unsaid.",
		"opens {g:his|her} mouth to speak, thinks better of it, and lets a long kaldorei silence answer instead.",
	},
	["race.nightelf.muse.w08.061"] = {
		"Magic is a thirst. My people drank deep from the Well once and nearly drowned the world. I keep my cup small.",
		"The Highborne could not stop reaching for more. Whenever I want something too much, I hear the old warning about them.",
		"Each of my people learns, sooner or later, the story of a queen who wanted more. It is the first lesson, and the last.",
	},
	["race.nightelf.muse.w08.062"] = {
		"The Light of the humans is bright and loud and everywhere at once. Elune prefers to be found.",
		"Human priests speak of the Light as if it were always noon. My people's goddess keeps the gentler hours.",
		"The Light shouts its comfort from the bell towers. Elune leaves hers on the windowsill and waits.",
	},
	["race.nightelf.muse.w08.063"] = {
		"The Ancients who guard our groves were trees before they were warriors. Ask one for advice, then come back next season for the answer.",
		"Among my people, the slowest voice in any council belongs to the one with bark. Nobody interrupts it.",
		"The Ancients are the most patient soldiers in the world. They have to be; they cannot run.",
	},
	["race.nightelf.muse.w08.064"] = {
		"We lost our immortality, not our purpose. The forests still need keepers, and a keeper does not need forever, only tomorrow.",
		"Forever is gone. So be it. A single day is still long enough to plant something, mend something, guard something.",
		"Mortal now. Very well: then today counts.",
	},
	["race.nightelf.muse.w08.065"] = {
		"Across the sea, every hill seems counted and claimed. Kalimdor still keeps a few secrets from its own maps.",
		"Over the water the humans have fenced their land into fields. My people would find that sad, if the fields were not so carefully loved.",
	},
	["race.nightelf.muse.w08.066"] = {
		"Have patience. I do not mean wait; I mean watch.",
		"Hurry if you must. I will catch up by not making your mistakes.",
		"Slowly. Most mistakes are made at a run.",
	},
	["race.nightelf.muse.w08.067"] = {
		"Before there were roads, my people found their way by the stars and the slope of the land. I still trust both more than a signpost.",
		"A signpost can lie, or be turned around by a prankster. Nobody has ever played that joke on the stars.",
	},
	["race.nightelf.muse.w08.068"] = {
		"Dolanaar is the kind of village my people build when no one is watching: a few houses in the trees, a moonwell, and no hurry at all.",
		"An inn, a moonwell, a few Sentinels and many trees: Dolanaar needs nothing else, and does not pretend to.",
	},
	["race.nightelf.muse.w08.069"] = {
		"Ishnu-alah. Yes, it means hello. No, I will not teach you the rest.",
		"Ishnu-alah. It is a greeting, not a spell; you may stop backing away.",
	},
	["race.nightelf.muse.w08.070"] = {
		"The Barrens look empty to my eyes and full to a tauren's. I suspect we are both right.",
		"A land without trees is not empty, my people are slowly learning. It only speaks a language we never studied.",
	},
	["race.nightelf.subzone_enter.w08.001"] = {
		"{subzone}. First I count the trees, or notice that there are none to count. Either way, it tells me who has been here.",
		"{subzone}. I look for something rooted and older than the name. Sometimes it is a tree; sometimes only the stones remember.",
		"{subzone}. Whatever grows here, or fails to, is the most honest sign on the road.",
	},
	["race.nightelf.subzone_enter.w08.002"] = {
		"{subzone}. The name sounds young. Most do, to a kaldorei ear.",
		"{subzone}. To the young races a name is a claim. To my people it is a guess the land has not yet confirmed.",
	},
	["race.nightelf.subzone_enter.w08.003"] = {
		"steps into {subzone} without a sound, eyes going first to the ground, then to whatever grows, then to whatever was built.",
		"crosses into {subzone} the kaldorei way: unhurried, silent, reading the place from the roots up.",
	},
	["race.nightelf.subzone_enter.w08.004"] = {
		"{subzone}. I wonder what stood here ten thousand years ago. Perhaps something of ours, and of that something, most likely, nothing is left.",
		"{subzone}. Before the world broke, this ground may have belonged to my people's empire. The land does not say, and I do not ask it to.",
		"{subzone}. My people have lived long enough to see places named, renamed and forgotten. I wonder which of those this one is waiting for.",
	},
	["race.nightelf.subzone_enter.w08.005"] = {
		"{subzone}. Let us see what lives here, and whether it minds company.",
		"{subzone}. Mind where you step. Whatever lives here had the place first.",
	},
	["race.nightelf.subzone_enter.w08.006"] = {
		"{subzone}. If the young races have settled here, the paths will run straight. Forests never draw a straight line; people in a hurry always do.",
		"{subzone}. I look for the marks of hurried hands: cut stumps, straight fences, stone laid in rows. Where they are missing, it feels like a welcome.",
		"{subzone}. Stone laid by short-lived hands always looks a little anxious to me, as if it knew it had to be finished quickly.",
	},
	["race.nightelf.subzone_enter.w08.007"] = {
		"{subzone}. Elune's sky reaches here as it reaches everywhere. That alone makes no place entirely foreign.",
		"{subzone}. However strange the ground, the same goddess watches over it. I walk in with that small courage.",
		"{subzone}. A stranger's ground, perhaps, but not a stranger's goddess.",
	},
	["race.nightelf.subzone_enter.w08.008"] = {
		"{subzone}. My ears find the place before my eyes do: water or none, wind or none, voices or none.",
		"{subzone}. I stand still long enough to hear it breathe. Every place does, given patience.",
		"{subzone}. Before trusting a place, I let my ears walk it once.",
	},
	["race.nightelf.subzone_enter.w08.009"] = {
		"{subzone}. If a forest ever stood here, I will feel its absence before I see the stumps.",
		"{subzone}. Some places still carry the shape of the trees they lost, the way a pillow keeps the shape of a sleeper. I look for that.",
	},
	["race.nightelf.subzone_enter.w08.010"] = {
		"{subzone}. Nice enough. Give it a few thousand years.",
		"{subzone}. Promising. Check again in a millennium.",
		"{subzone}. Young, by the look of it. Most things are.",
	},
	["race.nightelf.subzone_enter.w08.011"] = {
		"{subzone}. Wherever I go, the same moon will rise over it in its season. Under her, my people have never wholly lost their way.",
		"{subzone}. One more name for the map. The moon has no use for maps, and on some days neither do I.",
	},
	["race.nightelf.subzone_enter.w08.012"] = {
		"pauses at the edge of {subzone}, head tilted, sorting its sounds one by one before taking another step.",
		"eases into {subzone}, measuring it with the long, patient look {g:his|her} people give anything they mean to remember.",
	},
	["race.nightelf.subzone_enter.w39.city.001"] = {
		"{subzone}. I ask myself what it was called before, and who stopped using that name, and whether they minded.",
		"Names are young things, mostly. I'll be courteous to this one. {subzone}.",
	},
]==])

NS:RegisterContextTexts("race:nightelf", "enUS", "base_social", [==[
	["greet.nelf.01"] = {
		"Ishnu-alah. May Elune light your path.",
		"Ishnu-alah. The forest saw you coming long before I did.",
	},
	["bye.nelf.01"] = {
		"May the forest befriend you and the moon be your lantern.",
		"Go lightly, like a stag through the ferns.",
	},
	["pray.elune.01"] = {
		"Mother Moon, your light is cold, but it has never betrayed me.",
		"Elune, watch over me while I sleep, and over whoever keeps watch in my place.",
	},
	["race.nightelf.farewell.w08.001"] = {
		"Go in peace, and may the shadows hide you from whatever hunts.",
		"Elune keep watch over your road.",
	},
	["race.nightelf.farewell.w08.002"] = {
		"Farewell. We will meet again; my people are patient, and the roads are long.",
		"Until the next glade. I will keep an ear turned your way.",
	},
	["race.nightelf.greet.w08.001"] = {
		"Be well, traveler. May the forest step aside for you, and the moon find you when you need it.",
		"Greetings. Walk softly, and the woods will always welcome you.",
		"Well met. May the old trees remember you kindly.",
	},
	["race.nightelf.greet.w08.002"] = {
		"Hello. Forgive the stare; my people take a long look at new faces.",
		"Hello there. Did you hear me coming? No? Good. Hello, then.",
	},
	["race.nightelf.greet.w08.003"] = {
		"Greetings. Yes, the ears hear everything. Yes, including that.",
		"Hello, hello. Never mind the glow in my eyes; it is only my good mood.",
	},
	["race.nightelf.jest.w08.001"] = {
		"Night elves never sneak up on anyone. We simply arrive before you notice.",
		"Why are night elves so calm? You would be too, after ten thousand years of other people's problems.",
	},
	["race.nightelf.jest.w08.002"] = {
		"My ears are not long. Everyone else's are just very short.",
		"Never ask a night elf's age. Not because it is rude; because you will need a chair.",
	},
	["race.nightelf.pray.w08.001"] = {
		"Elune, keep the Sentinels on their watch and Malfurion in his long dream, and teach me the patience of your turning.",
		"Lady of the moon, I ask little: a quiet step, a clear eye, and the strength to stand where I am needed.",
	},
	["race.nightelf.thanks.w08.001"] = {
		"Thank you. Kindness is rarer than moonwells these days; I will not forget where I found this one.",
		"You have my gratitude. Elune saw it, and so did I.",
		"My thanks. If ever you walk in Ashenvale, the trees will know a friend is passing.",
	},
	["race.nightelf.thanks.w08.002"] = {
		"Thank you. Among my people this would earn you a very long, very slow bow. I will spare you the wait.",
		"Much obliged. I will owe you this for years, and for once I mean that literally.",
	},
	["race.nightelf.toast.w08.001"] = {
		"To the forests that still stand, and to those of us who keep them standing!",
		"Raise your cups to the moon, who drinks with us whether we invite her or not.",
	},
]==])

NS:RegisterContextTexts("race:nightelf", "enUS", "base_memory", [==[
	["mem.ret.nightelf.w08.001"] = {
		"{zone} again. To my people, a return is a short talk with an old friend: what has grown, what has fallen, who is gone.",
		"Back. I look first at what has grown since, as my people always do. The land keeps its own diary.",
		"{zone}. Coming back, I notice the small changes first: perhaps a sapling a little taller, a path worn a little deeper. A kaldorei eye is made for slow news.",
	},
]==])

NS:RegisterContextTexts("race:nightelf", "enUS", "base_relations", [==[
	["race.nightelf.relation_player.001"] = {
		"{other}. Friendships used to feel like forests to me. Now I know they are more like seasons, and I mean to enjoy this one.",
		"There is {other}. I have learned to look at friends carefully; time is shorter for all of us than it used to be.",
		"{other}. A dear face is worth learning by heart, even for one whose memory is as long as mine.",
	},
	["race.nightelf.thanks.001"] = {
		"Thank you. My people have long memories; this will stay in mine.",
		"My thanks. May the forest repay you where I cannot.",
	},
	["race.nightelf.relation_player.w02.01"] = {
		"{other}. Some trust grows like a tree: slowly, and then nothing moves it.",
		"There is {other}. I would let that one keep watch while I slept, and sleep well.",
	},
	["race.nightelf.relation_npc.w08.001"] = {
		"A face I know. My memory keeps such faces the way moss keeps a footprint: gently, but for a long time.",
		"{other}. I have met so many people in so few years, by my people's reckoning; this one has stayed with me.",
		"I know this one. Night elves do not forget a face; we only pretend to, when that is kinder.",
	},
	["race.nightelf.relation_player.w08.001"] = {
		"Among my people some trust takes a century to grow. With {other} it took far less, and runs just as deep.",
		"If {other} told me a path was safe, I would walk it without slipping into shadow even once. For me, that is a great deal.",
		"Here comes {other}. I would turn my back on that one in the dark of any forest, and I do not turn my back easily.",
	},
	["race.nightelf.relation_player.w08.002"] = {
		"{other}! The years run quicker for my people now than they once did. All the more reason to spend a few of them like this.",
		"My heart lifts at the sight of {other}, the way an owl leaves a branch: quietly, suddenly, and without a doubt.",
		"Here is {other}. Friendships among my people once lasted as long as the forests. I mean to make this one try.",
	},
	["race.nightelf.relation_player.w08.003"] = {
		"Among my people a debt is counted neither in coin nor in days, but in how long it is remembered. What I owe {other} will be remembered a very long time.",
		"I owe {other}. Elune sees such debts, the priestesses say, and keeps her light on them until they are paid.",
	},
	["race.nightelf.relation_player.w08.004"] = {
		"Ah, {other}. My ears give me away; they always lift a little when someone I like comes near.",
		"Some people make the long years feel lighter, and {other} is one of them.",
	},
	["race.nightelf.relation_player.w08.005"] = {
		"A nightsaber does not growl at what it distrusts; it simply never turns its back. With {other}, neither will I.",
		"I know {other}, and my ears have already turned to listen. A night elf's wariness makes no sound at all.",
	},
	["race.nightelf.relation_player.w08.006"] = {
		"My people still remember the betrayal of the Highborne after ten thousand years. I can remember what {other} did for a few.",
		"There goes {other}. Forgiveness grows slowly among my people, like an oak. Nothing has sprouted yet.",
	},
	["race.nightelf.relation_player.w08.007"] = {
		"{other}. A worthy rival is a whetstone, the Sentinels say. I have been sharpened enough to notice.",
		"Ah, {other}. I hope we have years enough left for this rivalry. I intend to enjoy every one of them.",
	},
	["race.nightelf.relation_player.w08.008"] = {
		"{other} and I have fought side by side. My people carve such things into memory the way old roots grip stone.",
		"We stood in the same fight, {other} and I. Long after it is over and forgotten by everyone else, I will still know its shape.",
	},
	["race.nightelf.relation_player.w08.009"] = {
		"We met in a duel once, {other} and I. My people remember a fair contest as a kind of kinship.",
		"{other}. We have already measured our strength. The Sentinels say you only truly know someone after a challenge.",
	},
	["race.nightelf.relation_player.w08.010"] = {
		"{other}, after a long absence. My people once measured time in centuries, and still this one felt long.",
		"So much time since I last saw {other}. Strange: a night elf should not count the days. I counted them.",
	},
	["race.nightelf.relation_player.w08.011"] = {
		"At the sight of {other} my breath goes shallow and quiet, as it does in the deep forest when something larger is moving. I do not let it show.",
		"{other} wakes the old instinct in me: go still, go dark, wait. I stay on the road and keep my face calm.",
	},
	["race.nightelf.relation_player.w08.012"] = {
		"{other}. I know that step; a night elf learns footfalls before faces.",
		"A familiar figure: {other}. My memory is long, and it keeps people more carefully than places.",
	},
]==])

NS:RegisterContextTexts("race:nightelf", "enUS", "base_context", [==[
	["race.nightelf.npc_meet.001"] = {
		"Winged mounts, and a keeper who knows their tempers. My people never tamed the sky; we asked it politely.",
		"A flight master. I trust the creatures more than the straps, and the keeper most of all.",
	},
	["race.nightelf.npc_meet.002"] = {
		"A teacher. Shan'do, we say: honored teacher. The word asks for patience on both sides.",
		"Whatever their age, a teacher is a teacher. I listen with the respect my people give the old trees.",
	},
	["race.nightelf.other_action.001"] = {
		"A small courtesy from across the way. Short-lived peoples greet quickly; I try to answer at the same speed.",
		"A greeting from someone passing, brief as a firefly. And somehow it still lights something.",
	},
	["race.nightelf.npc_meet.w02.01"] = {
		"An innkeeper, a roof, a bed with legs. I am still learning to sleep under a ceiling instead of leaves.",
		"A room? Gladly. I'll leave the shutters open, if the keeper allows; I sleep better with the sky in sight.",
		"Bread, a bed, a fire someone else keeps. Small comforts, but I have learned to honor them.",
	},
	["race.nightelf.other_action.w02.01"] = {
		"An invitation. I accept. Even the longest road grows shorter in good company.",
		"You ask me to walk with you. Then I will, for as long as our roads agree.",
	},
	["race.nightelf.npc_meet.w08.001"] = {
		"An inn. The Sentinels taught my people to rest lightly and wake at the first wrong sound. I will rest here the same way, and thank the walls.",
		"A room with a door that locks. A strange comfort. In the forests of my people, the trees were the only walls anyone needed.",
		"Ale and a stew pot. My people once ate what the forest gave, by the light of the moon; I am used to plates by now, if not to the noise around them.",
	},
	["race.nightelf.npc_meet.w08.002"] = {
		"A quiet room, far from the stairs, if you have one. Ears like mine hear every boot on every step.",
		"Something with herbs in it, please, and water rather than ale. My people have a long habit of clear heads.",
	},
	["race.nightelf.npc_meet.w08.003"] = {
		"Few words from {other}, and none of them wasted. The Sentinels would approve. I find that I do, too.",
		"A curt keeper. After the endless courtesies of Darnassus, it is almost restful.",
	},
	["race.nightelf.npc_meet.w08.004"] = {
		"One of my own keeps this inn. We exchange the hushed greeting of Teldrassil, and all at once the room is less loud.",
		"{other} is one of my people, and pours without asking. We share the same thirst for quiet.",
	},
	["race.nightelf.npc_meet.w08.005"] = {
		"My people had ten thousand years to learn patience, and not once did they learn to haggle.",
		"Coins changing hands so quickly. Among my people a trade was a slow courtesy, full of long silences; here it is over before I have finished my bow.",
		"I take my time over the goods. The merchant shifts from foot to foot; to a night elf, this is barely a glance.",
	},
	["race.nightelf.npc_meet.w08.006"] = {
		"Show me what was made with care. I can wait for the good things; waiting is what my people do best.",
		"Thread, oil, a good knife. And nothing that rattles or shines; night elves prefer to pass unseen.",
		"Herbs from the deep forest, if you have any. If not, I will take your plainest bread and miss the trees a little.",
	},
	["race.nightelf.npc_meet.w08.007"] = {
		"A smile quick and polished as a coin. My people have learned to mistrust anything that ripens that fast.",
		"{other} quotes a price meant for someone who will forget it within the year. I will remember it for a very long time, so I offer less.",
	},
	["race.nightelf.npc_meet.w08.008"] = {
		"A dwarf merchant, loud and honest. When the Alliance brought us together my people found the dwarves strange; the more I know them, the more restful I find them.",
		"{other} pounds the counter to make a point. Dwarves treat silence as a hole to be filled; I treat it as a guest. We manage.",
	},
	["race.nightelf.npc_meet.w08.009"] = {
		"A human merchant, talking fast because life is short. I try to listen fast too; it is only courteous.",
		"{other} has already sold me something, thanked me and is looking past me to the next customer. Humans live their whole lives at this speed.",
	},
	["race.nightelf.npc_meet.w08.010"] = {
		"Among my people even the eldest priestesses still take lessons. There is no age at which one stops being a student.",
		"Learning from {other}. The Sentinels say the arrow that thinks it knows the way is the one that misses.",
	},
	["race.nightelf.npc_meet.w08.011"] = {
		"I am listening. Speak as slowly as you like; my people have never once complained of that.",
		"Show me again, please. I would rather learn it well than soon; my people once had all the years in the world, and the habit has stayed.",
	},
	["race.nightelf.npc_meet.w08.012"] = {
		"A flight master, and winged mounts that smell of the high wind. My people have always asked the beasts first and their keepers second; old manners, but they serve.",
		"Winged mounts once more. I prefer the slow roads of the forest, but Kalimdor is wide and the Eastern Kingdoms wider still.",
	},
	["race.nightelf.npc_meet.w08.013"] = {
		"As long as there is a forest at the other end, any forest, I will find my way from there.",
		"Fly me low over the trees, if the beast allows. I like to watch the canopy breathe.",
	},
	["race.nightelf.npc_meet.w08.014"] = {
		"A banker and a vault. Night elves never trusted coin much: gold does not grow, and it remembers nothing.",
		"A banker. Strange, to hand what I own into a stranger's keeping. Then again, my people have trusted whole forests to the Sentinels, and the forests are still there.",
	},
	["race.nightelf.npc_meet.w08.015"] = {
		"Someone in trouble. My people kept to their forests for ten thousand years and left the world's troubles to others. I would rather not turn away again.",
		"{other} has a task and hopeful eyes. The priestesses teach that Elune's light falls on whoever stops to help. I will stop.",
		"A request, plainly made. The forests of my people were always kept by those who answered such things. I will answer.",
	},
	["race.nightelf.npc_meet.w08.016"] = {
		"Tell me what troubles you, and leave nothing out. A night elf has never been short of time for a whole story.",
		"Speak. I will listen the way the forest listens: to all of it, and without interrupting.",
	},
	["race.nightelf.npc_meet.w08.017"] = {
		"A guard of the Alliance. Whoever they are, they have the stillness of a Sentinel on a long watch. I give them the nod we give at the forest's edge.",
		"Alliance colors at the post. Once the world was wide and empty for my people. Now it has friends on its roads, and some of them carry spears for us.",
		"A guard of our side, spear upright. I feel my own shoulders straighten to match: an old habit of my people.",
	},
	["race.nightelf.npc_meet.w08.018"] = {
		"A guard of the Horde. Ashenvale bleeds under their axes, the Sentinels say. I keep my face still and my hands in plain sight.",
		"A Horde guard has marked my ears from afar. My people were made to vanish into shadow; today I will have to make do with walking calmly.",
		"The guard of the Horde marks me and does not look away. Fine. In ten thousand years my people have been watched by worse things.",
	},
	["race.nightelf.npc_meet.w08.019"] = {
		"goes still as a nightsaber in tall grass under the Horde guard's stare, ears tipped back, and lets the moment pass.",
		"keeps to the edge of the hostile guard's sight, moving with the soundless patience of {g:his|her} people.",
	},
	["race.nightelf.npc_meet.w08.020"] = {
		"{other} talks in riddles. The priestesses of Elune answer like this too, when they would rather the moon spoke for them.",
		"Riddles. My people grew up among dreams and omens; one more veiled answer does not trouble me.",
	},
	["race.nightelf.npc_meet.w08.021"] = {
		"Grief, there behind the eyes of {other}. My people have worn that look since the World Tree gave up its blessing at Hyjal. I know better than to hurry it.",
		"A heavy heart. Elune's light does not argue with the dark; it simply stays. For a while, I can do the same.",
	},
	["race.nightelf.npc_meet.w08.022"] = {
		"answers the cheerful greeting with the faint, slow smile of {g:his|her} people, the kind that lasts longer than it first appears.",
		"inclines {g:his|her} head, long ears lifting a little at the warmth in that voice.",
	},
	["race.nightelf.npc_meet.w08.023"] = {
		"Tyrande Whisperwind. The High Priestess has stood between my people and the dark for longer than most kingdoms have stood at all. I bow, and mean it.",
		"The High Priestess. Some say Elune smiles a little brighter near her. Standing here, I would not argue.",
		"Tyrande herself. My people have long memories, and every one of mine seems to have gathered here at once.",
	},
	["race.nightelf.other_action.w08.001"] = {
		"Company? I will walk with you. I make no noise, and I see well where others do not.",
		"Gladly. My people were never meant to wander alone; we only grew used to it.",
		"Count me in. Tell me where to stand, and I will be there before you notice.",
	},
	["race.nightelf.other_action.w08.002"] = {
		"A duel? Very well. Do not take it personally if you lose sight of me.",
		"Accepted. The Sentinels say one fair contest teaches more than a year of drills.",
		"A practice bout? I accept. Watch my feet; my people taught them how to lie.",
	},
	["race.nightelf.other_action.w08.003"] = {
		"Elune-adore, traveler. Walk softly.",
		"And to you. May your road be quiet and the shade kind.",
	},
	["race.nightelf.other_action.w08.004"] = {
		"A trade, then. Fairly, and slowly; my people dislike a bargain that is over before it is understood.",
		"Let us exchange. I will check everything twice; it is not mistrust, only the habit of a long-lived people.",
	},
	["race.nightelf.other_action.w08.005"] = {
		"A task accepted. The priestesses say every promise is made under the moon, whether or not anyone looks up.",
		"Another promise to keep. My people once had all the time in the world for keeping them. Now I would rather not waste any.",
	},
	["race.nightelf.other_action.w08.006"] = {
		"You and I? Good. My people fight best unseen; I will try to play fair.",
		"A friendly bout, then. The loser carries the packs to the next camp.",
	},
]==])

NS:RegisterContextTexts("race:nightelf", "enUS", "base_world", [==[
	["race.nightelf.journey.001"] = {
		"Up, into the wind. The world looks younger from up here, and I know better.",
		"Rising. Below, forests older than me and forests younger slip away like friends taking leave.",
		"Wings and wind. For a while I am as unhurried as the clouds.",
	},
	["race.nightelf.quest_complete.001"] = {
		"Done. A small thing, measured against the centuries, and still worth doing well.",
		"Finished. The forest teaches that small deeds, kept up, become a shape that can be seen from far away.",
		"Complete. In a hundred years no one will remember it, and still it will have mattered.",
	},
	["race.nightelf.quest_complete.002"] = {
		"inclines {g:his|her} head slightly, a quiet courtesy that closes the matter without a word.",
		"draws a slow breath and lets it go, as unhurried as leaves settling after the wind.",
		"rests a hand over {g:his|her} heart a moment, then lets the matter go.",
	},
	["race.nightelf.quest_complete.003"] = {
		"It is done. May it bear fruit in its season.",
		"Finished. A seed planted; let us see what grows.",
		"There. Ande'thoras-ethil: may your troubles be fewer now.",
	},
	["race.nightelf.quest_progress.001"] = {
		"Part of it done. The rest will come as leaves come, each in its turn.",
		"Progress. Slow, but the oldest trees grew the same way.",
	},
	["race.nightelf.journey.w02.01"] = {
		"Down from the wind. My feet find the ground the way roots do: slowly, and then for good.",
		"The flight is over. I let the stillness of the earth settle back into me before I walk on.",
	},
	["race.nightelf.journey.w08.001"] = {
		"The land falls away and turns small. From up here, ten thousand years of my people's history would fit in a cupped hand.",
		"Up, and the world flattens into a map. Strange how the long view makes even an elf feel brief.",
		"Lifting off. Every flight reminds me how much of the world my people have not yet seen, for all our years.",
	},
	["race.nightelf.journey.w08.002"] = {
		"Gryphon or hippogryph, it is all one to me: anything with feathers, I trust to know the way.",
		"Off we go. Whatever is carrying me, I will thank it properly when we land.",
	},
	["race.nightelf.journey.w08.003"] = {
		"From above, wherever forests have been cut, it shows plainly, like bites taken out of a leaf. I try not to keep count.",
		"Height is honest. Whatever woods were felled, whatever hills were scorched, from up here it all shows, and nobody can pretend otherwise.",
	},
	["race.nightelf.journey.w08.004"] = {
		"settles low against the feathered neck as the beast climbs, as calm in the saddle as on a forest path.",
		"leans into the climb with the ease of {g:his|her} people, who have never feared a high branch.",
	},
	["race.nightelf.journey.w08.005"] = {
		"Up among the clouds, closer to the sky my people took their name from. It feels less like flying than paying a visit.",
		"Kaldorei, children of the stars, and here I am a little nearer to them. I will tell no one that it made me smile.",
	},
	["race.nightelf.journey.w08.006"] = {
		"Wind in my hair and the land sliding by beneath. An owl would find this ordinary; I am trying to look as if I do too.",
		"Flying. My people have watched birds for ten thousand years, and it turns out we were right to envy them.",
		"The wind up here is clean and cold and asks for nothing. For a little while I let it do my thinking.",
	},
	["race.nightelf.journey.w08.007"] = {
		"Down. The ground is slower than the sky, and kinder to my people's way of thinking.",
		"Landed. A flight saves days; I spend my first moment on the ground giving a few of them back, standing still.",
		"Feet on solid earth. I wait for the world to stop moving and start growing again.",
	},
	["race.nightelf.journey.w08.008"] = {
		"My thanks, feathered one. You fly better than most people walk.",
		"A fine flight. If my people ever give medals to birds, you are first in line.",
	},
	["race.nightelf.journey.w08.009"] = {
		"slides down from the saddle and stands a moment with a hand on the warm feathers, unhurried, before walking on.",
		"lands lightly and gives the beast a long, grateful look, as {g:his|her} people do with any creature that has carried them.",
	},
	["race.nightelf.journey.w08.010"] = {
		"Arrived. Whatever my people say about patience, I am glad that one was quick.",
		"A journey my people would once have walked over a season, finished before I had come to the end of a thought.",
	},
	["race.nightelf.journey.w08.011"] = {
		"On the ground once more. My people walk softly, and after a flight I walk more softly still, until my legs believe it.",
		"The sky lets me go. I give it a nod; we will meet again.",
	},
	["race.nightelf.quest_complete.w08.001"] = {
		"Finished. Measured against ten thousand years it is a small thing, but the years are made of small things.",
		"That is settled. Not a chapter in any chronicle, only a line in my own, and kaldorei keep long ones.",
		"Closed. My people count in centuries, and still every century was built out of afternoons like this.",
	},
	["race.nightelf.quest_complete.w08.002"] = {
		"There. Done before an owl could finish turning its head.",
		"Finished, and quicker than a nightsaber finds the one warm stone in the glade.",
		"Over already. Even the wisps would have to hurry to keep up with me.",
	},
	["race.nightelf.quest_complete.w08.003"] = {
		"The priestesses say that once a kaldorei could leave a task like this for a century. Since Hyjal the years count for us too, so I finished it today.",
		"There was an age, the elders tell, when no kaldorei ever had to hurry. That age ended on Mount Hyjal. This task I did not leave waiting.",
	},
	["race.nightelf.quest_complete.w08.004"] = {
		"lets the finished task go as a tree lets go of a leaf: without ceremony, and without looking back.",
		"breathes out slowly, a long forest-quiet breath, and turns {g:his|her} attention to whatever comes next.",
		"folds the matter away with the unhurried neatness of someone who expects to remember it for a very long time.",
	},
	["race.nightelf.quest_complete.w08.005"] = {
		"It is done. Teldrassil was a seed once, too.",
		"Finished. Every great tree begins as something small that someone carried in one hand.",
		"Complete. The great forests are only small plantings that nobody gave up on.",
	},
	["race.nightelf.quest_complete.w08.006"] = {
		"The priestesses teach that Elune sees small labors as clearly as great ones. I hope she glanced this way.",
		"Finished, and offered quietly to Elune, as the priestesses say any honest work may be.",
	},
	["race.nightelf.quest_complete.w08.007"] = {
		"To the short-lived this would have been a long errand. To me it was a pleasant walk with an ending.",
		"Some races would count that a long labor. My people would call it an afternoon and ask what's for supper.",
		"A long task, a human would say. I hardly had time to grow bored.",
	},
	["race.nightelf.quest_complete.w08.008"] = {
		"Done, and done quietly. The forest finishes its work without an audience; so can I.",
		"There. No horns, no banners. Ashenvale grows without heralds, and so does good work.",
		"No one will sing of it, and no one needs to. The roots of Teldrassil do their work unseen.",
	},
	["race.nightelf.quest_complete.w08.009"] = {
		"I will likely remember this errand long after everyone involved in it is gone. A kaldorei memory keeps everything, wanted or not.",
		"This goes into the long memory with all the rest. My people forget nothing; it is not always a kindness.",
	},
	["race.nightelf.quest_complete.w08.010"] = {
		"That is one thorn drawn from the world. Ashenvale alone has plenty more.",
		"Finished. One less thorn in the paw of the world.",
		"Finished. Somewhere in the woods, something can rest easier for it.",
	},
	["race.nightelf.quest_complete.w08.011"] = {
		"Done. Somewhere a wisp is drifting home through the boughs, and I feel a little like it.",
		"Finished. I could walk all the way to Darnassus on this feeling alone.",
	},
	["race.nightelf.quest_complete.w08.012"] = {
		"accepts the end of the task with a nod as small and certain as a nightsaber's blink.",
		"lets {g:his|her} shoulders ease, with the slow care of an owl folding its wings after the hunt.",
	},
	["race.nightelf.quest_complete.w08.013"] = {
		"The Sentinels cannot be everywhere. Today, in one small corner of the world, they did not have to be.",
		"One task closed. The Sentinels are few and spread from Auberdine to Ashenvale; the small things fall to the rest of us.",
	},
	["race.nightelf.quest_complete.w08.014"] = {
		"Finished. Don't look so surprised; we elves only look like we're dawdling.",
		"Done. Slow is not the same as late, whatever the short-lived think.",
		"There. My people are not slow; we simply refuse to rush.",
	},
	["race.nightelf.quest_complete.w08.015"] = {
		"Finished under Elune's own light. It feels like a blessing, even if it was only an errand.",
		"Done, with the moon looking on. The priestesses would say she approves; I will simply say it went well.",
	},
	["race.nightelf.quest_complete.w08.016"] = {
		"Even with the long memory of my people, the world still finds things to teach. This was one of them.",
		"I learned something this time. Ten thousand years of kaldorei lore, and the world has lessons left over.",
	},
	["race.nightelf.quest_complete.w08.017"] = {
		"Finished. Tell the next one who asks that a kaldorei came by and set it right.",
		"There, done. If anyone wonders who did it, say it was someone of Teldrassil, and leave it at that.",
	},
	["race.nightelf.quest_complete.w08.018"] = {
		"The World Tree gave its strength at Hyjal, the priestesses say, and since then every day matters more. This one, at least, I did not waste.",
		"Since Nordrassil's gift was spent, our days are numbered like anyone's. I am glad to have spent one of mine on this.",
	},
	["race.nightelf.quest_complete.w08.019"] = {
		"tucks a stray strand of hair behind one long ear and looks, briefly, very pleased.",
		"flicks one long ear in quiet satisfaction and moves on.",
	},
	["race.nightelf.quest_complete.w08.020"] = {
		"Complete. Tyrande's people do not leave things half-finished.",
		"Finished. Darnassus would expect nothing less, and neither do I.",
	},
	["race.nightelf.quest_complete.w08.021"] = {
		"Finished. Like the seasons in Ashenvale, it took its time and then came all at once.",
		"That is done. Things in the forest happen slowly, then suddenly; this was the suddenly.",
		"Done at last. The oldest oaks would call that brisk.",
	},
	["race.nightelf.quest_complete.w08.022"] = {
		"Done. If I keep this up, the owls of Teldrassil will start asking me for favors.",
		"Finished. Word travels fast in the canopy; expect the squirrels to come with requests.",
		"Settled. Darnassus will hear of it eventually, though the hippogryphs gossip less than you'd think.",
	},
	["race.nightelf.quest_complete.w08.023"] = {
		"No crowd, no herald, a quiet word and it's over. I like my work the way the forest likes its creatures: unseen until needed.",
		"Over without fuss. There is a very kaldorei pleasure in that, in doing a thing well and slipping back among the trees.",
	},
	["race.nightelf.quest_complete.w08.024"] = {
		"Done. The old sentinels say the Highborne thought themselves too great for small work. We learned otherwise.",
		"Finished, and gladly. My people learned in the War of the Ancients where pride without labor leads.",
	},
	["race.nightelf.quest_complete.w08.025"] = {
		"Finished. I'll think of the boughs of Darnassus on the way, and the way will feel shorter.",
		"That's settled. Whatever the road does next, Darnassus is still at the end of it.",
	},
	["race.nightelf.quest_complete.w08.026"] = {
		"lifts {g:his|her} gaze upward for a moment, as if seeking the moon beyond the sky, and offers the finished work in silence.",
		"murmurs a few words to Elune under {g:his|her} breath, too low for anyone else to catch.",
		"bows {g:his|her} head briefly: a thanks to no one in particular, and to Elune most of all.",
	},
	["race.nightelf.quest_progress.w08.001"] = {
		"A part of it done. The rest will come; patience is the one thing my people never lack.",
		"Halfway. My people grew a World Tree; I can finish an errand.",
		"Some done, some not. The moon doesn't rise all at once either.",
	},
	["race.nightelf.quest_progress.w08.002"] = {
		"All of it done. Now back, as quietly as I came.",
		"Everything asked is done. Now the walk back, unhurried, the way my people prefer it.",
		"Finished, every part. I'll carry the news back as carefully as a Sentinel carries word from the border.",
	},
	["race.nightelf.quest_progress.w08.003"] = {
		"pauses to look over what is done, ears tilted, then moves on toward the rest without hurry.",
		"notes the progress with a slight nod, as patient as a gardener among slow-growing trees.",
		"takes stock in silence, as an owl surveys a clearing, and walks on.",
	},
	["race.nightelf.reputation_change.w08.001"] = {
		"Their regard has grown. My people measure trust in centuries; I'll take this as a good first decade.",
		"A warmer welcome than before. Trust grows like an oak: slowly, and then for a very long time.",
		"They think better of me now. My people would call it a seedling; I mean to see it grow.",
	},
	["race.nightelf.rest_enter.w08.001"] = {
		"A place to rest. My people sleep lightly anywhere; what matters is the permission, not the bed.",
		"Safe ground at last. One of my people can doze standing up if need be, but this is better.",
		"Rest. Even the long-lived need it, it turns out. Nobody warned us.",
	},
	["race.nightelf.rest_enter.w08.002"] = {
		"lets the watchfulness drain slowly from {g:his|her} shoulders, the way {g:his|her} people do once they have decided a place is safe.",
		"finds a corner out of the way and settles into it with the long patience of {g:his|her} kind.",
		"eases down, every sense still half awake, as {g:his|her} people have rested for ten thousand years.",
	},
	["race.nightelf.rest_enter.w08.003"] = {
		"A safe place, for now. I thank Elune for it quietly, the way one thanks a host who wants no fuss.",
		"Rest. For a while Elune keeps the watch, and I let her.",
	},
]==])

NS:RegisterContextTexts("race:nightelf", "enUS", "base_dialogues", [==[
	["race.nightelf.npcd_flightmaster_bye.w08.001"] = {
		"Fly well. The beast is calm with the kaldorei; it must be the quiet you carry.",
		"Away with you, then. I've never had a mount fuss under a night elf. Whatever it is you do, keep doing it.",
	},
	["race.nightelf.npcd_flightmaster_open.w08.001"] = {
		"Up into the open sky, then. Your people never look happier than when there's nothing above them.",
		"Ready for the high air? I've noticed your people breathe easier once the ground drops away.",
	},
	["race.nightelf.npcd_flightmaster_route.w08.001"] = {
		"Quiet, and long enough to think. Night elves usually spend it with their eyes on the land below, as if remembering it.",
		"Calm, mostly. Your people watch the ground pass the whole way, the way one rereads an old letter.",
	},
	["race.nightelf.npcd_guard_bye.w08.001"] = {
		"Go in peace. May Elune watch your road; I've heard your people say it, and it seemed a good wish.",
		"Elune's eye on your path: that's what your people wish each other, I'm told. I'll wish you the same.",
	},
	["race.nightelf.npcd_guard_danger.w08.001"] = {
		"Patience is your people's gift, and danger counts on impatience. Wait before you step into anything, and you'll walk out again.",
		"Trouble out there likes a hurry. Night elves rarely give it one, which is half the battle; keep it that way.",
	},
	["race.nightelf.npcd_guard_directions.w08.001"] = {
		"Your people find their way by things the rest of us never notice. Trust those; they'll serve you better than any turning I could give.",
		"I could list every corner, but you'd forget half. Night elves remember a road once walked; walk it once, and it's yours.",
		"Do as your people do in the woods: look up, mark something tall, and keep it in sight. You'll come back to the right place.",
	},
	["race.nightelf.npcd_guard_open.w08.001"] = {
		"Easy, I didn't hear you coming. Your people ought to wear bells, for the sake of us on watch. What is it?",
		"A night elf. You came up so quietly I nearly reached for my weapon. What do you need?",
		"You don't make a sound when you walk. Good for you, hard on a guard's nerves. Speak.",
	},
	["race.nightelf.npcd_innkeeper_bye.w08.001"] = {
		"Farewell. I'll only notice you've left when I look up and the chair's empty, as usual with night elves.",
		"Safe paths. Night elves never seem to leave a room so much as fade from it; I'll miss the quiet.",
		"Off you go, softly as you came. Come back when the road weighs on you, and the corner will be ready.",
	},
	["race.nightelf.npcd_innkeeper_news.w08.001"] = {
		"Word is the Sentinels are still fighting the Horde's woodcutters in Ashenvale. I'm sorry to be the one telling a night elf.",
		"From the road: still no peace in Ashenvale, Horde axes at the trees and Sentinels waiting for them. Bitter news for your people.",
		"The talk is Ashenvale again: loggers from the Horde, arrows from the Sentinels, and nobody backing down. I'd guess you've heard.",
	},
	["race.nightelf.npcd_innkeeper_open.w08.001"] = {
		"You came in so quietly I nearly poured for the empty chair. Sit where it's calm.",
		"There you are. Your people walk in without a sound and give me a fright every time. Take the quiet corner.",
	},
	["race.nightelf.npcd_innkeeper_open.w08.002"] = {
		"Shall I seat you by the window? Night elves always want to see the sky from wherever they sit.",
		"Window seat, I'd guess. I've never met a night elf who'd sit with their back to the open air.",
	},
	["race.nightelf.npcd_innkeeper_rest.w08.001"] = {
		"The room under the eaves has a window that opens all the way. Your people never sleep well shut in.",
		"I'll give you the room with the wide window. I've learned night elves rest better with a little open air.",
	},
	["race.nightelf.npcd_innkeeper_sit.w08.001"] = {
		"Stay as long as you like. You'll be the stillest guest I have; I've never seen a night elf fidget.",
		"Good, stay. A night elf can sit for hours without moving a finger; the rest of my guests could learn.",
	},
	["race.nightelf.npcd_innkeeper_thanks.w08.001"] = {
		"You're welcome. Your people thank as if they mean to remember it for a century. I suppose you might.",
		"No trouble. With a night elf, I always feel a thank-you gets written down somewhere and kept.",
	},
	["race.nightelf.npcd_merchant_bye.w08.001"] = {
		"Farewell. That'll last you a good while, though I suppose a good while means something else to you.",
		"It's made to last years; to your people, I expect that's no time at all. Go well.",
		"Safe paths. I'd promise it lasts a lifetime, but with a night elf, whose lifetime?",
	},
	["race.nightelf.npcd_merchant_news.w08.001"] = {
		"Travelers from the island say the boats to the mainland are full. Your people are on the move, from what I see at my counter.",
		"More night elves on the roads than I've ever seen. Something's drawing your people out of the forest, and it's good for trade.",
	},
	["race.nightelf.npcd_merchant_open.w08.001"] = {
		"Take your time. Your people have more of it than most, and I'd rather you looked properly.",
		"No hurry. I know night elves like to look a long while before deciding; my shelves don't mind waiting.",
	},
	["race.nightelf.npcd_merchant_open.w08.002"] = {
		"Something well made, I suppose. Your people look at cheap work as if it hurt them.",
		"I'll show you the good pieces first. A night elf can spot shoddy stitching from across the room, and it saves us both a sigh.",
	},
	["race.nightelf.npcd_merchant_thanks.w08.001"] = {
		"You're welcome. Your people are always so polite I start minding my own manners.",
		"No, thank you. Every time a night elf thanks me I stand a little straighter; I can't help it.",
	},
	["race.nightelf.npcd_merchant_wares.w08.001"] = {
		"Light things, quiet things. I've learned night elves don't buy anything that clanks.",
		"Soft leather, good cloth, nothing that rattles. Night elves walk away from anything noisy, so I keep that at the back.",
	},
	["race.nightelf.npcd_trainer_open.w08.001"] = {
		"Night elves learn slowly and forget nothing. I'll take that over quick and careless.",
		"With a night elf I never rush. A lesson soaks in like water into old roots, but then it stays.",
	},
]==])
