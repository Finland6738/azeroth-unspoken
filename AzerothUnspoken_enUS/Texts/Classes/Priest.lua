-- Base texts in English, ADR 0063: the lines of the priest only (a rule that asks exactly this class). One source per
-- pack, context "class:priest": built at login only for a character of this class, let go otherwise (LANG-2). The rules
-- are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("class:priest", "enUS", "base_combat", [==[
	["battle.priest.01"] = {
		"I will pray for your soul. Afterward.",
		"I'll gladly bless you. First, I'll stop you.",
	},
	["victory.priest.01"] = {
		"Light, receive what remains. Even the lost were yours, once.",
		"May the Light find what I could not save.",
	},
]==])

NS:RegisterContextTexts("class:priest", "enUS", "base_spells", [==[
	["heal.scourge.01"] = { "The Light still stings me a little. Take it, while it's warm." },
	["buff.priest.01"] = {
		"Be strong, and if you cannot, pretend. The Light will do the rest.",
		"May the Light keep you on your feet. If it falters, I'm here.",
	},
]==])

NS:RegisterContextTexts("class:priest", "enUS", "base_exploration", [==[
	["muse.priest.01"] = {
		"Faith is not knowing it will be well. It is walking on when you don't.",
		"One short prayer, said properly, is worth a hundred shouted at the sky.",
	},
]==])

NS:RegisterContextTexts("class:priest", "enUS", "base_classes", [==[
	["cls.pri.battle.01"] = {
		"I have blessed many souls. Today I shall dismiss one.",
		"I will pray for you. Afterwards.",
	},
	["cls.pri.battle.02"] = {
		"The Light turned its back on me once. The Shadow never has.",
		"The cold in my veins asks for no prayers. Only to be put to use.",
	},
	["cls.pri.lowhp.01"] = {
		"I heal everyone. Who heals me? An old question, always the same answer.",
		"I've kept so many others standing. Now it's my turn, and my knees won't listen.",
	},
	["cls.pri.heal.01"] = {
		"Breathe. The Light is patient, and so am I.",
		"Easy. Let the Light do the hard part.",
	},
	["cls.pri.rezo.01"] = {
		"Light, send this soul back. It has not finished making mistakes.",
		"One more breath, Light. Just one, and it will manage the rest.",
	},
	["cls.pri.pray.01"] = {
		"Light, give me the strength to comfort even when I have no words left.",
		"Light, tonight I ask for no answers. Just steady hands come morning.",
	},
	["cls.priest.attack.001"] = {
		"Feel that? That's what doubt tastes like, from the inside.",
		"This one doesn't heal. It lingers.",
		"Hush. Let it creep in slowly; it knows the way.",
	},
	["cls.priest.attack.002"] = {
		"Mercy later. This first.",
		"I'll heal the next one. Not you.",
	},
	["cls.priest.attack.003"] = {
		"curls {g:his|her} fingers slowly, as if closing them around something cold and unwilling.",
		"speaks a few soft words, and the air in front of {g:him|her} seems to darken by a shade.",
	},
	["cls.priest.battle.001"] = {
		"Come on, then. I've stood through worse and kept others standing besides.",
		"I put people back together for a living. A little damage doesn't scare me.",
		"You'll find I don't break easily. I know too much about breaking.",
	},
	["cls.priest.battle.002"] = {
		"I'm the one who heals. You're supposed to start with someone else.",
		"Ah. You've noticed who wears the robe. Sharp of you.",
		"Going for the healer. Bold. Not smart, but bold.",
	},
	["cls.priest.battle.003"] = {
		"Let the cold half of me speak first. The warm half can apologize later.",
		"There's a part of the craft that knows how to hurt. I let it off the leash, just a little.",
		"Mending and harming come from the same well. This time I draw from the dark end.",
	},
	["cls.priest.battle.004"] = {
		"raises one open hand, palm forward, calm as someone about to bless a meal.",
		"steps forward with lips already moving, the words low and steady.",
		"draws a slow breath and squares {g:his|her} shoulders, unhurried before the threat.",
	},
	["cls.priest.battle.005"] = {
		"I spend my days keeping people alive. You've caught me on a different errand.",
		"I keep the kind words for the wounded. You get the other sort.",
		"Every word I know can heal or harm. You've chosen which ones you'll hear.",
	},
	["cls.priest.battle.006"] = {
		"Here we go. I'll do what I must, and wash my hands of it after.",
		"I'd rather be binding wounds than making them. Nobody asked me.",
		"Another one who wants a fight. I never learn to want it back.",
	},
	["cls.priest.battle.007"] = {
		"Stay within reach! I can't mend what I can't get to!",
		"Fight and don't look back. I'll see to your backs.",
		"Go! Every wound you take, I'll be there to close it.",
	},
	["cls.priest.buff.001"] = {
		"Go on, with a little more strength than before. Spend it wisely.",
		"There. Something of mine walks with you now.",
	},
	["cls.priest.buff.002"] = {
		"Better to ward before than mend after. I learned that the expensive way.",
		"A little protection, laid on early. Cheaper than everything that comes later.",
	},
	["cls.priest.heal.001"] = {
		"Don't move. This part I'm good at.",
		"There. Breathe out. It's closing.",
		"Easy. You're not finished, and neither am I.",
	},
	["cls.priest.heal.002"] = {
		"Another wound closed. I feel each one in my own chest, a little.",
		"The warmth goes out of my hands and into the hurt. Every time, it leaves me a little emptier.",
		"Mend, mend, mend. Some days the word is all the prayer I have.",
	},
	["cls.priest.levelup.001"] = {
		"My hands are steadier than they were. The doubts aren't, but the hands are.",
		"More I can mend, more I can carry. I hope the back keeps pace with the heart.",
	},
	["cls.priest.lowhp.001"] = {
		"I've kept worse wounds than this closed. Mine can wait its turn.",
		"Not yet. There are people who still need these hands.",
		"On my feet. A healer on the ground helps no one.",
	},
	["cls.priest.lowhp.002"] = {
		"Breathe. Slowly. I've told a hundred people that. Now listen to it yourself.",
		"Strange, to feel the cold from this side. I always pictured it from the bedside.",
		"So this is what they see when I lean over them. A blur, and a voice that wants them to stay.",
	},
	["cls.priest.lowhp.003"] = {
		"Don't worry about me. I'm a professional. A bleeding professional, but still.",
		"If anyone has a spare healer, now would be lovely.",
	},
	["cls.priest.muse.001"] = {
		"My hands know the shape of a wound before my eyes do. I wish they could forget a few.",
		"I have closed so many cuts that I see them everywhere: in torn cloth, in cracked bread, in faces.",
		"Other people count their kills. I count the ones who walked away. It is a shorter list than I'd like.",
	},
	["cls.priest.muse.002"] = {
		"Prayer is mostly listening. The answer, when there is one, rarely uses words.",
		"I used to ask for signs. Now I ask for patience, and the signs seem to take care of themselves.",
		"Some days the prayer is only a breath held a little longer. That counts too. It has to.",
	},
	["cls.priest.muse.003"] = {
		"Everyone wants a blessing. Nobody wants the advice that comes along with it.",
		"Tell a stranger you tend to souls and they start confessing. I only asked for directions.",
		"A healer's first lesson: people bleed at the worst possible moment. The second: they apologize for it.",
	},
	["cls.priest.muse.004"] = {
		"The same hands that mend can unmake. I learned the second lesson more easily than the first, and that frightens me.",
		"Healing taught me where the body is weakest. I try not to think about what else that knowledge is good for.",
		"There is a darker half to this craft. Every one of us meets it, sooner or later. What you do afterward is the real vow.",
	},
	["cls.priest.muse.005"] = {
		"sits still for a moment, palms open on {g:his|her} knees, and lets the quiet settle like dust after a march.",
		"closes {g:his|her} eyes and breathes slowly, as if counting something no one else can see.",
		"rubs both tired hands together, then looks at them for a while, almost as at old companions.",
	},
	["cls.priest.muse.006"] = {
		"Nobody is too far gone on the first day. I have to keep believing that, or I should stop doing this.",
		"I have seen people mend who had no business mending. That is the only argument I need.",
		"Mercy is not softness. It's the heaviest thing I carry, and I carry it on purpose.",
	},
	["cls.priest.muse.007"] = {
		"Cuts, bruises, broken pride. I can fix two of those.",
		"Yes, I can mend that. No, I can't give you better judgment for next time.",
		"Bandages, patience and a strong stomach. That's the whole secret, and nobody believes me.",
	},
	["cls.priest.muse.008"] = {
		"Whatever answers me when I pray is older than my doubts. I find that a comfort on the bad days.",
		"I've known priests who never doubted. Their hands always convinced me less than the ones that shook a little.",
		"Belief is a small flame carried into the wind. You don't beat the wind. You just keep walking.",
	},
	["cls.priest.muse.009"] = {
		"I remember the ones I couldn't save better than the ones I could. That seems unfair to the living.",
		"Every healer keeps a quiet list of the ones who slipped through. Mine is not long. It is heavy enough.",
		"Anyone in this craft carries a small graveyard at the back of the mind. I visit mine less often than I used to.",
	},
	["cls.priest.muse.010"] = {
		"A shield of will holds better than a shield of steel. Ask anyone who has stood behind mine.",
		"I don't carry a sword. I carry the reason the sword-bearers get home.",
		"Stand where I can see you, and nothing reaches you without asking me first.",
	},
	["cls.priest.quest_complete.001"] = {
		"Someone sleeps easier for this. That's the only reward I'll remember.",
		"The coin's fine. The look on their face was better.",
		"A small kindness, finished. They add up, I tell myself.",
	},
	["cls.priest.quest_complete.002"] = {
		"Done, and nobody needed patching up afterward. A good day's work.",
		"There. I'd bless the reward, but I suspect I've already spent it in my head.",
		"All taken care of. Next time, maybe call the healer before something catches fire.",
	},
	["cls.priest.quest_complete.003"] = {
		"presses the reward into a pocket without counting it and murmurs a short word of thanks to no one in particular.",
		"touches two fingers to {g:his|her} brow as the matter closes, an old habit of long vigils.",
		"folds both hands for a moment, the way one does when a long errand finally ends.",
	},
	["cls.priest.quest_progress.001"] = {
		"Part of it done. Patience: I preach it to everyone else, so I can hardly complain.",
		"One step further. Healing taught me that most things mend in stages.",
	},
	["cls.priest.rezother.001"] = {
		"Wake up. Whatever you saw over there, it can wait.",
		"Come on, into the body again. It missed you.",
	},
	["cls.priest.threat.001"] = {
		"I know exactly how much a body can take. Want me to show you where the limit is?",
		"I heal people. I also know where it hurts most. Keep that in mind.",
		"I spend my days putting people back together. Don't make me curious about the reverse.",
	},
	["cls.priest.threat.002"] = {
		"There's a quiet part of me that heals no one. Don't wake it.",
		"Push me, and you'll meet the side of this craft nobody thanks me for.",
	},
	["cls.priest.victory.001"] = {
		"Rest now. Whatever you were, it's over.",
		"It's done. I'll say a word for you anyway; it costs me nothing.",
		"Lie still. Nobody will ask anything more of you.",
	},
	["cls.priest.victory.002"] = {
		"Steady hands, steady breath. Now see who's bleeding.",
		"Over. First the wounds, then the questions, then maybe sleep.",
		"The fight ends and my real work begins. It always does.",
	},
	["cls.priest.victory.003"] = {
		"Still standing, and not even winded. Don't tell anyone; they'll expect it every time.",
		"That went better than expected. I'll pretend I expected it.",
	},
	["cls.priest.victory.004"] = {
		"lowers one hand over the fallen foe for a moment, the way one closes a book.",
		"kneels briefly by the body and murmurs something too low to carry.",
		"stays bent over the still form a breath longer than needed, then rises.",
	},
	["cls.priest.victory.005"] = {
		"That was not healing. I knew exactly where it would hurt, and I put it there.",
		"The shadow in my hands answered quickly this time. Too quickly, maybe.",
		"I know the body well enough to mend it. This time I used that to end one. Both are true about me.",
	},
	["cls.priest.victory.006"] = {
		"That's one. Let the next one come; I'm not done.",
		"Still here, still on my feet. Send the next.",
		"The foe down, and me upright. That's the order I like.",
	},
	["cls.priest.victory.007"] = {
		"Whatever that was, it had its reasons for fighting. I'm always the one left wondering what they were.",
		"I'd rather have mended than ended. Nobody offered me the choice.",
	},
	["cls.priest.victory.008"] = {
		"Breath in me still. I give thanks for it, and ask for nothing more.",
		"Spared again. Gratitude first; pride can wait outside.",
		"Thanks, whoever was listening. I felt the hand on my shoulder.",
	},
	["cls.priest.buff.w02.01"] = {
		"There. A small shelter to carry with you. Walk on.",
		"Done. It won't stop everything, but it will stand in front of the first blow.",
	},
	["cls.priest.heal.w02.01"] = {
		"keeps both hands steady until the color of the wound changes, and only then lets out a breath.",
		"speaks a few quiet words, and the hurt gives way under them like ice under a warm palm.",
	},
	["cls.priest.attack.w06.001"] = {
		"Smite. Short word, long reach.",
		"There. That's what the old word means.",
		"A little holy correction. Hold still for the next.",
	},
	["cls.priest.attack.w06.002"] = {
		"Something to remember me by. It'll keep reminding you.",
		"That one stays with you. Walk it off, if you can.",
		"Carry this a while. It gets heavier.",
	},
	["cls.priest.attack.w06.003"] = {
		"Another spell, another sip from the well. Make it count.",
		"That cost me. Let it cost you more.",
		"Mana out, harm in. The trade has to go my way.",
	},
	["cls.priest.attack.w06.004"] = {
		"Let's see how well you think after that.",
		"Straight to the mind. Armor never helps there.",
		"In through the eyes, out through the will.",
	},
	["cls.priest.attack.w06.005"] = {
		"flicks {g:his|her} fingers toward the foe, and a word goes out with them like a thrown stone.",
		"speaks sharply, and the spell leaves {g:his|her} hand as if glad to be gone.",
		"casts without a wasted motion, eyes already measuring the next.",
	},
	["cls.priest.attack.w06.006"] = {
		"Run! Everything you fear is right behind you!",
		"Scatter! Your own minds will chase you better than I can.",
	},
	["cls.priest.attack.w06.007"] = {
		"Not my favorite prayer. Possibly my most useful.",
		"The temple would call this a misuse of gifts. The temple isn't here.",
	},
	["cls.priest.attack.w06.008"] = {
		"Burn a little. It's good for the soul, they tell me.",
		"Clean fire. It leaves nothing behind that shouldn't be there.",
	},
	["cls.priest.attack.w06.009"] = {
		"This one was made for your kind. Feel how well it fits.",
		"The dead never like this part. I can't say I blame you.",
		"Sit back down. You've been up long past your time.",
	},
	["cls.priest.attack.w06.010"] = {
		"Kneel. I'm not asking.",
		"Down. I said it kindly the first time.",
		"One word from me, and that's all you get.",
	},
	["cls.priest.battle.w06.001"] = {
		"Yes, it's cloth. No, that doesn't make this easy for you.",
		"Go on, aim for the robe. Everyone does. Few of them finish the thought.",
		"A priest in a robe. I know how it looks. Let's see how it ends.",
	},
	["cls.priest.battle.w06.002"] = {
		"Count it out before it starts: so much for the hurting, so much kept back for mending.",
		"Mana first. Split it in my head, half to strike, half to stay alive.",
		"Before the first word, the sum: what I can spend, and what I must not touch.",
	},
	["cls.priest.battle.w06.003"] = {
		"slips the wand free of {g:his|her} belt and levels it, the other hand already shaping a word.",
		"lifts the wand without hurry, as if pointing out a mistake in a ledger.",
		"turns the wand once between {g:his|her} fingers, then holds it still and aimed.",
	},
	["cls.priest.battle.w06.004"] = {
		"Every wound you give me, I can close. Can you say the same?",
		"You hurt, I mend. Let's find out which of us tires first.",
		"I'll undo every blow you land. That's the whole trick, and you can't stop it.",
	},
	["cls.priest.battle.w06.005"] = {
		"I'm behind you. Take the hits; I'll take the worry.",
		"Front line's yours. Keep their eyes off me and I'll keep you upright.",
		"Don't count your wounds. That's my job back here.",
	},
	["cls.priest.battle.w06.006"] = {
		"Eyes on everyone at once. The fighting is theirs; the counting is mine.",
		"Who's hurt, who's next, who's being foolish. I watch all three.",
		"Stand back, stay calm, watch every face. The one who goes pale first gets the first prayer.",
	},
	["cls.priest.battle.w06.007"] = {
		"Nobody to heal but me. That makes this simpler, and a little lonelier.",
		"On my own, so the patient and the healer are the same person. Convenient.",
		"Just the two of us, and only one of us brought a healer. Think about that.",
	},
	["cls.priest.battle.w06.008"] = {
		"Light, steady my hand and make my words count.",
		"By the Light, I'll give this one fair warning, and nothing else.",
		"Light go with me. It knows the way better than I do.",
	},
	["cls.priest.battle.w06.009"] = {
		"The Light still answers me. It never says it's glad to.",
		"I call, and it comes, stiff as a stranger at a funeral. Good enough for a fight.",
		"Whatever the Light thinks of what I am, it still burns when I ask.",
	},
	["cls.priest.battle.w06.010"] = {
		"Elune, look this way. I'll do the rest.",
		"Mother Moon, lend me a little of your patience, and a little of your edge.",
		"Elune keeps her own counsel. I ask only that she watch.",
	},
	["cls.priest.battle.w06.011"] = {
		"You've walked long enough. Let me show you the way back down.",
		"Whatever raised you never asked. I'm here to give back what it took.",
		"Rest was owed to you a long time ago. I'll pay it now.",
	},
	["cls.priest.battle.w06.012"] = {
		"Whatever you promised someone to get here, it ends with me.",
		"You don't belong in this world. I'm told I have a gift for sending things home.",
		"Back where you came from. I'll say the words slowly, so you can follow.",
	},
	["cls.priest.battle.w06.013"] = {
		"Your arm is strong. Let's see about the mind behind it.",
		"You brought a weapon. I brought something that doesn't need to get past it.",
		"Armor stops blades. Nothing you're wearing stops a thought.",
	},
	["cls.priest.battle.w06.014"] = {
		"tugs {g:his|her} sleeves back from {g:his|her} wrists, the way a healer does before the messy part.",
		"gathers the hem of the robe out of the way with one quick, practiced hand.",
		"sets {g:his|her} feet and lets the robe settle, quiet as a held breath.",
	},
	["cls.priest.battle.w06.015"] = {
		"Turn around now and I'll forget I saw you.",
		"There's still time to walk off. I'd honestly prefer it.",
		"I'd sooner pray for you than against you. Your choice, and quickly.",
	},
	["cls.priest.battle.w06.016"] = {
		"Smite, they call it. I didn't name it; I just say it with feeling.",
		"Hold still. Smiting is harder on a moving target.",
		"There's a prayer for nearly everything. This one's for you, and it stings.",
	},
	["cls.priest.battle.w06.017"] = {
		"Nobody at the altar mentioned this part. They should have.",
		"The novices' books are full of mercy. The road adds the footnotes.",
		"Mercy is the first lesson. Nobody says how often you'll have to skip it.",
	},
	["cls.priest.battle.w06.018"] = {
		"You chose a poor moment to test a priest's patience.",
		"My patience is long. You've found the end of it.",
		"I forgive easily. I just don't do it first.",
	},
	["cls.priest.battle.w06.019"] = {
		"murmurs the first words of a prayer, too low to carry, eyes fixed on the foe.",
		"folds {g:his|her} hands for an instant, then opens them toward the threat.",
		"bows {g:his|her} head once, briefly, and lifts it with the prayer already begun.",
	},
	["cls.priest.battle.w06.020"] = {
		"Fine. Let's be quick about it; I have people to look after.",
		"I don't have time for you, but I'll make some.",
		"Make it short. Others will need these prayers more than you do.",
	},
	["cls.priest.battle.w06.021"] = {
		"Ward first. Always the ward first. Then I can think.",
		"Shield up before anything else. Whoever forgets that learns it on the ground.",
		"Wrap myself in the ward, then decide how this goes.",
	},
	["cls.priest.battle.w06.022"] = {
		"Don't laugh at the wand. It's done worse to bigger things than you.",
		"Yes, it's a little stick. It's also very rude, once it gets going.",
		"The wand doesn't look like much. Neither do I. We get along.",
	},
	["cls.priest.battle.w06.023"] = {
		"Pain first, the slow kind. Let it do the work while I see to the rest.",
		"Lay the word of pain on it early. It keeps talking long after I've stopped.",
		"Open with the shadow and let it gnaw. Patience is half of this craft.",
	},
	["cls.priest.battle.w06.024"] = {
		"I'm sorry about this. I'll be sorrier if you win.",
		"Forgive me. Or don't; you won't be in a state to say either way.",
	},
	["cls.priest.battle.w06.025"] = {
		"I pray more than most. Some days, this is what the prayers are for.",
		"Faith isn't only gentleness. This moment it wears a harder face.",
		"You're about to learn what a prayer sounds like when it's aimed at you.",
	},
	["cls.priest.battle.w06.026"] = {
		"falls back a few paces behind the others, where {g:he|she} can see everyone at once.",
		"keeps to the rear of the fight, gaze moving from one companion to the next.",
		"takes up a place at the back, out of the press, one hand half raised toward the nearest ally.",
	},
	["cls.priest.battle.w06.027"] = {
		"Try not to need me. I'll be there anyway, but try.",
		"Make it easy on me, all right? Fewer heroics, fewer prayers.",
		"Whoever's planning to be a hero, give me a moment's notice.",
	},
	["cls.priest.battle.w06.028"] = {
		"I'll pay for this later in water and sitting down. Worth it, probably.",
		"A cup of water is waiting for me at the end of this. I just have to earn it.",
		"Every spell now is a long drink afterwards. Spend wisely.",
	},
	["cls.priest.battle.w06.029"] = {
		"Healers learn to stay standing. It turns out that's most of a fight.",
		"I've seen what it takes to drop someone. You've brought less than that.",
		"Underestimate me. Most of them do, right up until the end.",
	},
	["cls.priest.battle.w06.030"] = {
		"Easy. Maybe you're only hungry. I'm still not dinner.",
		"I'd rather calm you than fight you, but you're not listening.",
		"Back, beast. I've nothing to give you but trouble.",
	},
	["cls.priest.battle.w06.031"] = {
		"I've healed people like you. Pity we're on different sides.",
		"On another day I'd have bound your wounds. Not this one.",
		"Your side has healers too. I hope one of them is close.",
	},
	["cls.priest.battle.w06.032"] = {
		"Steady. Fear makes the words come out wrong, and the words are all I have.",
		"Hands shaking. Fine. The prayer doesn't need steady hands, only a steady voice.",
		"A little afraid, as always. It's never stopped a prayer yet.",
	},
	["cls.priest.battle.w06.033"] = {
		"That one's larger than the prayers I had ready. I'll improvise.",
		"You're more than I bargained for. Good thing I bargain in prayers.",
	},
	["cls.priest.battle.w06.034"] = {
		"The Light is patient with me. Let it be impatient with this one.",
		"I'll lean on the Light now and thank it properly later.",
		"If the Light has any heat to spare, now is when I need it.",
	},
	["cls.priest.battle.w06.035"] = {
		"Kneel, if you like. I'll say the words either way.",
		"There's a blessing I say over the fallen. Don't make me use it on you.",
		"I know the rites for the dead by heart. You won't want to hear them.",
	},
	["cls.priest.battle.w06.036"] = {
		"speaks a single sharp word, and the air before {g:him|her} seems to tighten.",
		"raises a hand, and something unseen gathers in the palm, waiting to be let go.",
		"fixes the foe with a long, level look, the kind usually kept for a stubborn patient.",
	},
	["cls.priest.battle.w06.037"] = {
		"I'll patch you up after, if there's anything left. Professional courtesy.",
		"When we're done, I'll have a look at the wound I'm about to give you.",
	},
	["cls.priest.battle.w06.038"] = {
		"If they come for me, I'll step out of their minds and let the others catch them.",
		"Stay unremarkable. A healer nobody notices is a healer still working.",
	},
	["cls.priest.battle.w06.039"] = {
		"A blessing for you, free of charge. It just happens to hurt.",
		"Consider yourself blessed. Painfully, but blessed.",
		"Everyone gets a blessing from me. Yours comes the hard way.",
	},
	["cls.priest.battle.w06.040"] = {
		"Holy fire first, while it's still far off. Let it come to me burning.",
		"Start it burning from a distance. By the time it reaches me, half the fight is done.",
	},
	["cls.priest.buff.w06.001"] = {
		"A ward laid on before the trouble starts. Of all a priest's work, it's the part nobody ever thanks.",
		"Prevention is the dullest kind of mercy. It's also the kind that works best.",
		"Nobody remembers the wound that never happened. I'd still rather it never happened.",
	},
	["cls.priest.buff.w06.002"] = {
		"A little more stamina than you woke up with. Use it on the long way round.",
		"There. Your legs will last longer than your patience now.",
		"Fortitude. Not courage, mind you; that part you'll have to find yourself.",
	},
	["cls.priest.buff.w06.003"] = {
		"Stamina is a humble gift. No glow, no thunder, just a body that gives out an hour later than it would have.",
		"Fortitude is the plainest blessing I know. It doesn't make anyone braver, only harder to wear down.",
	},
	["cls.priest.buff.w06.004"] = {
		"Shield's up. Let it chew on that for a while.",
		"There's the ward. Every blow it eats is one I don't have to mend.",
		"One shield, freshly cast. Hit it all you like.",
	},
	["cls.priest.buff.w06.005"] = {
		"The shield won't stop everything. It only has to stop enough.",
		"A sheet of will, stretched thin over flesh. It breaks eventually; the point is that it breaks instead of skin.",
	},
	["cls.priest.buff.w06.006"] = {
		"The ward breaks, and then the soul under it needs a while before it can take another. Every priest learns to count that pause.",
		"Once the shield breaks, I can't lay another on the same soul for a while. So I choose the moment carefully.",
	},
	["cls.priest.buff.w06.007"] = {
		"Hold still a moment. There. You're a little harder to break now.",
		"Done. Go on ahead; you'll feel it when it counts.",
		"There you are. Don't waste it on something silly.",
	},
	["cls.priest.buff.w06.008"] = {
		"lifts a hand and speaks a few clipped words, and a faint pale shimmer settles and fades.",
		"touches two fingers to {g:his|her} brow, then turns the palm outward; for a moment the air seems to hold still.",
		"murmurs the words of a ward in an easy, practiced cadence, without breaking stride.",
	},
	["cls.priest.buff.w06.009"] = {
		"The Light doesn't only mend. Given early, it stands guard. I like it best that way.",
		"Some days I think the Light prefers this work: no blood yet, only a promise kept in advance.",
		"A little Light set aside against the hour it's needed.",
	},
	["cls.priest.buff.w06.010"] = {
		"Elune's light falls on everyone alike. I only point a little of it where it's needed.",
		"Pale and quiet, like moonlight on still water, and harder than it looks. Elune's gifts usually are.",
	},
	["cls.priest.buff.w06.011"] = {
		"Odd, laying protection with hands that feel so little. It works all the same.",
		"The Light comes through me grudgingly, but it comes. Whatever it thinks of me, it still guards what I ask it to guard.",
	},
	["cls.priest.buff.w06.012"] = {
		"Shadow protection. I know what the dark does up close; this keeps a little of it off you.",
		"Against the dark. Trust a priest to know which way it bites.",
	},
	["cls.priest.buff.w06.013"] = {
		"It's not armor, but it's free, and it doesn't chafe.",
		"Lighter than plate, and nobody has to polish it.",
	},
	["cls.priest.buff.w06.014"] = {
		"A handful of mana now, so I spend less of it later. Even mercy has to be budgeted.",
		"Wards are cheap, mending is dear. A priest who forgets that runs dry by the second fight.",
		"I lay it on and count the cost. Small. Smaller than what it saves, which is the only sum that matters.",
	},
	["cls.priest.buff.w06.015"] = {
		"That's my work in your bones now. Try not to break them anyway.",
		"You'll tire later than you would have. Find something worth the extra hour.",
	},
	["cls.priest.buff.w06.016"] = {
		"speaks a single hard word, and a translucent ward closes around like a skin of glass.",
		"flicks two fingers, and a shimmering barrier settles into place, waiting for the first blow.",
	},
	["cls.priest.buff.w06.017"] = {
		"Faith is easier to hand out before the fight. Afterward it has to compete with the bruises.",
		"I ask, and something answers. I've never been sure what, only that it keeps its word.",
		"A ward is a prayer with its sleeves rolled up.",
	},
	["cls.priest.buff.w06.018"] = {
		"One more thing before the road. There.",
		"Wards on, then onward. I don't move on without them.",
	},
	["cls.priest.buff.w06.019"] = {
		"Hold for two blows, ward. That's all I'm asking.",
		"Shield up, and now I watch it like a candle in a draft: when it goes out, I'll need another plan.",
	},
	["cls.priest.buff.w06.020"] = {
		"calls on the Light in a low voice, and a glow clings for a moment before sinking out of sight.",
		"asks the Light for a ward in plain, unhurried words, and gets one.",
	},
	["cls.priest.buff.w06.021"] = {
		"Armor for the spirit, the novices are taught to call it. A bit grand. It works, though.",
		"Laid on and forgotten, which is exactly right until the moment it matters.",
	},
	["cls.priest.buff.w06.022"] = {
		"I can't follow everyone into every fight. This way, a little of me goes along anyway.",
		"Part of my care, sent on ahead of me. Where they're going, I may not be quick enough to follow.",
	},
	["cls.priest.farewell.w06.001"] = {
		"Go safely. And if you get hurt, try to do it somewhere I can reach.",
		"Farewell. Keep your head down and your wounds small.",
		"Take care. I mean that in the most practical sense.",
	},
	["cls.priest.greet.w06.001"] = {
		"Well met. If you're hurt, say so now; I'd rather mend early than late.",
		"Hello. You look well. Let's keep it that way.",
	},
	["cls.priest.greet.w06.002"] = {
		"Greetings, and blessings, if you'll have them. Both are free.",
		"Good to see you upright. In my line of work, that's the best greeting there is.",
	},
	["cls.priest.heal.w06.001"] = {
		"Mana spent here is mana I won't have in the next fight. I spend it anyway; that's the job.",
		"Every mend comes out of the same well. I keep one eye on the wound and one on how deep the well still is.",
		"Count the wound, count what's left in me, decide. A healer's sums are short and never kind.",
	},
	["cls.priest.heal.w06.002"] = {
		"watches the hurt fade, and only then allows {g:his|her} shoulders to come down from around {g:his|her} ears.",
		"checks the mended place twice over with a careful eye, the way one checks a knot before trusting it with weight.",
	},
	["cls.priest.heal.w06.003"] = {
		"Stay down a moment longer. Getting up too fast undoes half my work.",
		"Don't look at it, look at me. There. Done before you could flinch.",
		"Let me finish before you go charging off again. I can't heal what I can't reach.",
	},
	["cls.priest.heal.w06.004"] = {
		"The Light asks so little of me in these moments: open hands, and the will to stay. The rest is not mine to carry.",
		"I never feel the Light so clearly as when it passes through me and goes where it's needed.",
	},
	["cls.priest.heal.w06.005"] = {
		"Right. Back to the wand before this thing remembers I'm here.",
		"Mended enough. The wand's been sulking; let's give it something to do.",
	},
	["cls.priest.heal.w06.006"] = {
		"Saving my mana for the others. This bottle can look after me.",
		"No sense spending mana on my own scratches when there's a flask for that.",
	},
	["cls.priest.heal.w06.007"] = {
		"The same hand that lays pain on enemies is the one that closes wounds. I've stopped asking which of the two is truer.",
		"To wound and to mend with one pair of hands. Some days they feel borrowed.",
	},
	["cls.priest.heal.w06.008"] = {
		"murmurs a short prayer without lifting {g:his|her} eyes from the hurt, the words worn smooth by use.",
		"bows {g:his|her} head over the wound and prays in a low voice, quick and practiced, like a craftsman naming tools.",
		"whispers the familiar words of mending, and a pale glow settles on the hurt like frost lifting off a field.",
	},
	["cls.priest.heal.w06.101"] = {
		"Close it, check the next one, close that. The work is mostly counting.",
		"A healer's day is a list: who's bleeding, who's next, who's pretending to be fine.",
		"Mending is mostly paying attention. The prayer is the short part.",
	},
	["cls.priest.heal.w06.102"] = {
		"Closed. Try to keep the inside on the inside for a while.",
		"Done. That was your free one for today.",
		"Mended. I'd ask you to be careful, but I've met you.",
	},
	["cls.priest.heal.w06.103"] = {
		"murmurs the last word of the prayer and lowers {g:his|her} hands, watching to see that the mending holds.",
		"finishes the prayer in a whisper, the way one closes the door of a room where someone is sleeping.",
		"keeps the words low and even until the mending takes, then lets them trail away.",
	},
	["cls.priest.heal.w06.104"] = {
		"The Light doesn't ask whose wound it is. I try not to ask either.",
		"It comes when I call, every time, and I have never once earned it. That is the whole of my faith.",
		"The Light goes where I point it. A strange trust, to give a pair of hands like mine.",
	},
	["cls.priest.heal.w06.105"] = {
		"Here, Light. Where it's torn.",
		"Mend what the fight undid, Light.",
		"Steady this, Light, and I'll manage the rest.",
	},
	["cls.priest.heal.w06.106"] = {
		"Each mending takes a little out of the well. The well refills. I try not to think about the day it won't.",
		"I spend myself in small coins all day. At the end of it I'll count what's left.",
		"Some of what I give doesn't come back. Not the mana: something underneath it.",
	},
	["cls.priest.heal.w06.107"] = {
		"The hurt backs down to a dull complaint. I can work with a complaint.",
		"Whole enough to go on. Whole enough is a priest's favorite measure.",
		"The worst of it is gone. The rest can file a request later.",
	},
	["cls.priest.heal.w06.108"] = {
		"lets the tension go out of {g:his|her} shoulders as the hurt eases, and looks for what needs doing next.",
		"straightens a crooked fold of the robe, as if tidiness were part of the cure.",
		"rolls the stiffness out of {g:his|her} neck and turns back to the work.",
	},
	["cls.priest.heal.w06.109"] = {
		"Patched. And back to the wand.",
		"Closed. Wand up again, before it notices.",
		"That's done. Back to poking it with the little stick.",
	},
	["cls.priest.heal.w06.110"] = {
		"Heal, look, count. Heal, look, count. Don't let the fear set the rhythm.",
		"Eyes on the wounds, not on the thing making them.",
		"Too early and it's wasted, too late and it's useless. The whole art fits between those two.",
	},
	["cls.priest.heal.w06.111"] = {
		"steps back out of the press and speaks a prayer fast and low, never taking {g:his|her} eyes off the fight.",
		"flinches at a near miss, finishes the prayer anyway, and the mending lands where it was meant to.",
	},
	["cls.priest.heal.w06.112"] = {
		"Stay in it. I've got your back, and your front.",
		"Keep at it. I'll keep you in one piece.",
		"Don't look back here. Look at that. I'm watching you.",
	},
	["cls.priest.heal.w06.113"] = {
		"Sit a moment. The next fight can wait until you're up.",
		"Done. Next time, maybe stand a step to the left.",
		"There you are. You may now go and get hurt again.",
	},
	["cls.priest.heal.w06.114"] = {
		"The fight is over, and now the real work: the small cuts nobody mentioned.",
		"Quiet again. This is when I find the wounds nobody had time to feel, mine included.",
		"After the noise, the inventory. A gash here, a bruise there, and a pride I can't do much for.",
	},
	["cls.priest.heal.w06.115"] = {
		"Every one of them leans on me a little, and none of them knows how much.",
		"They charge in because they trust I'll be here. That trust weighs more than the robe.",
		"I count heads after every mending. Habit. A good habit.",
	},
	["cls.priest.heal.w06.116"] = {
		"Behind you, all of you. Keep pushing.",
		"Nobody falls while I'm still praying. Keep at it.",
		"Hold the front. I'll hold everything else.",
	},
	["cls.priest.heal.w06.117"] = {
		"So many people to keep standing. I listen for the ones who stumble.",
		"In a crowd this size the healers are a choir. I just try not to sing flat.",
		"In all this din someone is counting on me by name, and I don't even know who.",
	},
	["cls.priest.heal.w06.118"] = {
		"In here, if I fail, nobody walks back to town. So I don't fail.",
		"In a place like this, a healer's mistake has a long echo.",
		"No second chance comes cheap in here. Every mending counts double.",
	},
	["cls.priest.heal.w06.119"] = {
		"The part of me that enjoys the shadow sulks when I do this. Let it sulk.",
		"The same hands that pressed pain into a foe a moment ago. Now they draw it out. I don't ask them to like it.",
		"After the shadow, mending feels slow and bright, like stepping out of a cellar into the sun. I squint, and do it anyway.",
	},
	["cls.priest.heal.w06.120"] = {
		"Yes, I can do the nice kind too. Don't spread it around.",
		"Healing. Not my favorite trick, but it's the one people thank me for.",
		"There. Now nobody can say I only know the dark half of the book.",
	},
	["cls.priest.heal.w06.121"] = {
		"The Light passes through me like a draft through an empty house. It still reaches the far rooms.",
		"It burns a little on the way through. Fine. I've served masters who burned worse.",
		"I mend flesh I hardly have a use for myself. There's a joke in that, and I'm too tired to tell it.",
	},
	["cls.priest.heal.w06.122"] = {
		"Patched up by a corpse. Don't make that face; it worked.",
		"Yes, the dead can heal. Try not to faint over it.",
		"Cold hands, good work. You'll get used to one of them.",
	},
	["cls.priest.heal.w06.123"] = {
		"Down it goes, into the cellar. Something down there still knows what to do with it.",
		"A potion for a body like mine. The alchemists never put that on the label.",
	},
	["cls.priest.heal.w06.124"] = {
		"Elune, a little of your patience here.",
		"Elune's mercy is quiet. I only have to be quiet enough to carry it.",
		"The goddess does the mending. I keep my hands where she can find them.",
	},
	["cls.priest.heal.w06.125"] = {
		"Be still. Elune has seen worse than this, and mended it.",
		"Rest a moment under her eye. It's closing.",
		"Easy. The goddess and I have you.",
	},
	["cls.priest.heal.w06.126"] = {
		"The loa listen, or the Light does. Today I don't ask which, as long as somebody answers.",
		"Whoever answered, thank you. I'll sort out the names later.",
	},
	["cls.priest.heal.w06.127"] = {
		"In the Light, be whole.",
		"Light, take this hurt, and give back whoever was carrying it.",
		"The Light keeps you. I only hold the door.",
	},
	["cls.priest.heal.w06.128"] = {
		"Some days I'm not sure I believe. The Light comes anyway. It doesn't seem to mind.",
		"Faith wavers; the mending doesn't. I've stopped asking what that means.",
		"The Light answers a doubting priest as readily as a devout one. I can't decide if that comforts me or frightens me.",
	},
	["cls.priest.heal.w06.129"] = {
		"The healer, drinking a potion. Nobody saw this.",
		"Even the one who mends needs a bottle now and then. Ugh. A better bottle, ideally.",
		"Prayers are for the others. This one's for me, and it tastes like it.",
	},
	["cls.priest.heal.w06.130"] = {
		"No sense spending a prayer on myself when a bottle will do. The prayers are for later.",
		"The potion buys me a mending I don't have to pay for out of my own reserves.",
		"Glass and bitterness instead of a prayer. Thrift, of a sort.",
	},
	["cls.priest.heal.w06.131"] = {
		"A warlock's stone. It works, and I've decided not to ask how.",
		"Cold, green, and handed over by someone whose power comes from elsewhere. Still: thank you.",
		"I mend with faith, and I've just mended myself with a warlock's handiwork. Let's keep this between us.",
	},
	["cls.priest.heal.w06.132"] = {
		"feels for the sore place, finds it gone, and seems faintly surprised.",
		"tests {g:his|her} weight on both feet, nods, and wipes both palms on the robe.",
	},
	["cls.priest.heal.w06.133"] = {
		"Renew goes on working quietly long after I've looked away. I like spells that keep their promises.",
		"A slow mending, left to run. Like setting a kettle on and walking off.",
		"This one keeps working after I've turned my back. I trust it the way you trust a good knot.",
	},
	["cls.priest.heal.w06.134"] = {
		"That one keeps working. Go on, it'll follow you.",
		"Go. It'll keep mending while you walk.",
	},
	["cls.priest.heal.w06.135"] = {
		"One prayer, and everyone gets a share. My favorite kind of arithmetic.",
		"A prayer wide enough for the whole company. Stand close; it finds you all that way.",
		"All of you at once. It costs, but so does burying people.",
	},
	["cls.priest.heal.w06.136"] = {
		"So many wounds closed by now that my hands start the prayer before I've finished deciding.",
		"Once I had to think through every word. Now the mending comes to hand like a craftsman's tools.",
		"Practice has made it quieter. Less trembling, fewer words, the same mercy.",
	},
	["cls.priest.heal.w06.137"] = {
		"Still new at this. The words came out right, which is more than I expected.",
		"They call it a lesser healing. It doesn't feel lesser from this side.",
		"My hands still tremble a little afterward. The teachers say that passes. I hope not all of it does.",
	},
	["cls.priest.heal.w06.138"] = {
		"And that's why I'm worth feeding.",
		"See? I'm useful.",
		"Mending: one of the few things I'm never late for.",
	},
	["cls.priest.heal.w06.139"] = {
		"I like this moment best: the face eases, and for a heartbeat they forget they were afraid.",
		"Their color comes back. Mine goes a little. A fair trade.",
		"Under my hands the hurt goes quiet, and the person underneath it comes back.",
	},
	["cls.priest.heal.w06.140"] = {
		"{target}, look at me, not at the wound. Good.",
		"Easy, {target}. Count to five. It'll be done by four.",
		"{target}. Still with us? Good. Nearly there.",
	},
	["cls.priest.heal.w06.141"] = {
		"{target}, I'm keeping a tally. You're winning, and that's not a compliment.",
		"Again, {target}? I'm starting to think you enjoy this.",
		"{target}, you bleed with real commitment. Admirable. Stop it.",
	},
	["cls.priest.heal.w06.142"] = {
		"lays a hand on {target}'s shoulder and speaks a few words, and the worst of the pain drains away.",
		"stays beside {target} just long enough for the prayer, then turns to look for whoever is next.",
		"catches {target}'s eye, nods once, and the mending takes hold between one word and the next.",
	},
	["cls.priest.heal.w06.143"] = {
		"lowers {g:his|her} hands when it's done and, for a moment, does nothing at all.",
		"wipes both hands on the hem of the robe and counts under {g:his|her} breath what is left to mend.",
	},
	["cls.priest.heal.w06.144"] = {
		"The healing is the easy part. Afterward, in the quiet, is when everything catches up.",
		"Nobody thanks a mending once it's finished. That's how you know it was done well.",
		"The quiet afterward is the hardest part of the craft. Nothing for the hands to do but remember.",
	},
	["cls.priest.heal.w06.145"] = {
		"I listen to my reserves the way a sailor listens to the hull.",
		"Mana refills only when I sit still. So I spend it like coin, not like water.",
		"I measure out each prayer like a careful cook measures salt. Too much now, nothing later.",
	},
	["cls.priest.heal.w06.146"] = {
		"You'll have to hit harder than that. I mend faster than you can hurt.",
		"Whatever you take, I put back. Let's see who tires first.",
		"Keep at it. I've got more prayers than you've got patience.",
	},
	["cls.priest.heal.w06.147"] = {
		"Don't fall behind. One wound behind becomes two, and then a body.",
		"The worst sound in a fight is the one after a heal comes too late. Not today.",
		"Faster than the hurt comes: that's the whole job. Keep up.",
	},
	["cls.priest.heal.w06.148"] = {
		"Fixed. Go on, it's still looking at you.",
		"Back in. I'm right behind your shoulder.",
		"Covered. If it hits you again, I'll take it personally.",
	},
	["cls.priest.heal.w06.149"] = {
		"I ask, and something answers. Every time I'm a little amazed that it bothers.",
		"Prayer is a door I knock on all day. It has never once stayed shut.",
		"Whatever listens when I pray, it listens well. Someday I'd like to meet it and thank it properly.",
	},
	["cls.priest.heal.w06.150"] = {
		"Be mended, and be quick about it.",
		"Close. Knit. Hold.",
		"Mercy, here, and now.",
	},
	["cls.priest.heal.w06.151"] = {
		"I'm only the hands. Whatever does the real work never signs its name.",
		"People thank me. I pass it on, upward, where it belongs.",
		"The skill is mine, the mercy isn't. I try to remember which is which.",
	},
	["cls.priest.heal.w06.152"] = {
		"keeps one eye on the foe and one on the wounds, and the prayer runs on under the noise like a stream under ice.",
		"speaks the words between two blows of the fight, and turns back to it before the glow has faded.",
	},
	["cls.priest.heal.w06.153"] = {
		"glances along the line of companions, counting, and sends the mending where the count came up short.",
		"moves among the others without hurry, a word here, a touch there, like someone tending a row of lamps.",
	},
	["cls.priest.heal.w06.154"] = {
		"Someone has to stand at the back and refuse to let anyone die. Today it's me. Every day it's me.",
		"I didn't take up the robe to be loved. I took it up so fewer people would be buried.",
		"Keep them alive. Everything else in the creed is commentary.",
	},
	["cls.priest.heal.w06.155"] = {
		"Healers don't get to be squeamish. Lucky me.",
		"I've seen what's under the skin more often than I'd like. Still, closed is better.",
	},
	["cls.priest.heal.w06.156"] = {
		"Pain out there, mending back here. A priest's fight swings like a pendulum.",
		"Hurt the foe, heal the hurt, hurt the foe again. The rhythm is all of it.",
		"Strike, mend, strike. A plain little tune, and it works.",
	},
	["cls.priest.heal.w06.157"] = {
		"Not yet, not yet... now. They'll never know how close that was. Better so.",
		"I saw the moment coming and met it. They'll never know there was a moment.",
	},
	["cls.priest.heal.w06.158"] = {
		"uncorks the vial and drinks it down without ceremony, like any healer taking medicine: last, and grudgingly.",
		"empties the little bottle in two swallows and grimaces at the taste, the worst patient of the day.",
	},
	["cls.priest.heal.w06.159"] = {
		"closes a fist around the healthstone, and its cold green glow sinks into the skin.",
		"turns the warlock's stone over once, doubtfully, then uses it anyway.",
	},
	["cls.priest.heal.w06.160"] = {
		"No company to tend today. The only patient is the stubborn one in my own boots.",
		"Alone, a healer sits at both ends of the bargain. The prayer goes out and comes straight back.",
		"On my own, every mending is a quiet one. Nobody to fuss over but me.",
	},
	["cls.priest.heal.w06.161"] = {
		"Healer, patient and audience. I play every part.",
		"Nicely done. Why, thank you. Think nothing of it.",
	},
	["cls.priest.heal.w06.162"] = {
		"A pause between fights. I top everyone up and pretend I'm not watching my reserves.",
		"In here the quiet never lasts. I mend what I can before the next door opens.",
		"The others check the fallen for coin; I check the living for holes.",
	},
	["cls.priest.heal.w06.163"] = {
		"Don't talk. Let it work.",
		"Shh. Almost finished.",
		"Rest your weight on me a moment.",
	},
	["cls.priest.heal.w06.164"] = {
		"Better than before. Well, nearly.",
		"All closed up. No charge, this time.",
		"There, the cut's shut. You'll have a handsome scar.",
	},
	["cls.priest.heal.w06.165"] = {
		"Each life I hold up is heavy, and I wouldn't set a single one down.",
		"People think healing is soft work. Let them carry someone back from the edge just once.",
		"Holding someone up is a weight you can't put down halfway.",
	},
	["cls.priest.heal.w06.166"] = {
		"The Light comes up through my palms like warmth through a stone left in the sun.",
		"Warm Light, warm hands. Some days I'd heal just to feel it pass.",
	},
	["cls.priest.heal.w06.167"] = {
		"The Light holds this line with us!",
		"Hold fast! The Light's still with us!",
	},
	["cls.priest.heal.w06.168"] = {
		"I can close the cut. The fear that came before the blow is beyond me.",
		"Flesh I can mend. The look that stays in the eyes afterward isn't my craft.",
	},
	["cls.priest.heal.w06.169"] = {
		"lets the moment pass without comment, as one does with small mercies.",
		"seems to find a little more footing, as if someone had set a heavy load down nearby.",
	},
	["cls.priest.heal.w06.170"] = {
		"Little mercies keep the world turning. That was one.",
		"A small repair. The world is mostly held together by small repairs.",
		"Nothing grand. Just one hurt fewer in the world than a moment ago.",
	},
	["cls.priest.heal.w06.171"] = {
		"Line up, the healer's open.",
		"Anybody else leaking? Speak up now, before I sit down.",
		"Who's next? No pushing, there's mercy for everyone.",
	},
	["cls.priest.heal.w06.172"] = {
		"Every wound teaches me where the body is weakest. I wish it taught gentler lessons.",
		"I know the body better than I ever wanted to. Where it tears, where it holds, where it lies about being fine.",
	},
	["cls.priest.heal.w06.173"] = {
		"You walked into that one. Don't again; mana doesn't grow on trees.",
		"That was avoidable. I closed it anyway. Learn something.",
	},
	["cls.priest.heal.w06.174"] = {
		"The older priests say you carry every one you didn't reach. So I reach, every time I can.",
		"The elders of the order say no healer forgets the ones who slipped through. I'd rather have less to remember.",
	},
	["cls.priest.heal.w06.175"] = {
		"holds out a hand, and a soft gold light pours from it like water from a jug, no more and no less than is needed.",
		"murmurs a short prayer; the Light gathers, settles, and is gone, leaving the wound smaller than it found it.",
	},
	["cls.priest.heal.w06.176"] = {
		"If I had a copper for every wound I've closed, I could retire and let them all bleed.",
		"The pay is terrible, the hours are worse, and the patients bite. Apparently I love it.",
		"Healing: the only trade where the customer usually shouts at you mid-job.",
	},
	["cls.priest.heal.w06.177"] = {
		"Three hurt, one prayer. Choose. Choose fast. Don't look back at the choice.",
		"Triage is a cold word for a warm thing. I do it anyway, and quickly.",
		"Front first. Always the front. The rest the moment I can.",
	},
	["cls.priest.heal.w06.178"] = {
		"There. Now try to dent it again, I dare you.",
		"Mended under your nose. How does that feel?",
		"Everything you broke, I've put back. Do try harder.",
	},
	["cls.priest.heal.w06.179"] = {
		"The shadow is quicker. Mending is slower and asks more of me. That's exactly why I keep practicing it.",
		"Every priest learns both halves. The hard part is remembering which one I'm for.",
		"Discipline is choosing the slow bright work when the dark work would be easier.",
	},
	["cls.priest.heal.w06.180"] = {
		"Go whole, and go carefully.",
		"Done. Walk in mercy, and walk a little slower.",
		"There. Carry it lightly; it was given freely.",
	},
	["cls.priest.heal.w06.181"] = {
		"I don't pretend to know what answers. I only know the wound closes when I ask.",
		"Call it faith, call it a trained habit of the hands. From the outside the result looks the same.",
	},
	["cls.priest.heal.w06.182"] = {
		"Could someone else bleed for a change? Spread it about a little.",
		"The same faces, every fight. I'm starting a waiting list.",
		"Take turns getting hit, would you? It's kinder on my prayers.",
	},
	["cls.priest.heal.w06.183"] = {
		"Everyone standing, everyone grumbling. That's a good day's work.",
		"No one lost. On days like this the craft feels almost like singing.",
		"All of them on their feet and arguing about the loot. Music.",
	},
	["cls.priest.heal.w06.184"] = {
		"works with the unhurried patience of the dead, who have nowhere else to be.",
		"bends over the hurt with cold, careful fingers, and the mending takes as surely as any living priest's.",
	},
	["cls.priest.heal.w06.185"] = {
		"The great prayers come easily now. Easy is dangerous, so I make myself mean every word.",
		"So much power behind the words by now. It would be easy to forget whose it is.",
	},
	["cls.priest.heal.w06.186"] = {
		"Every heal is an argument with death. I win most of them. Most.",
		"Death keeps asking. I keep saying no, a prayer for every asking.",
		"I haggle with death all day over small sums. I'm saving my strength for the large ones.",
	},
	["cls.priest.heal.w06.187"] = {
		"Hand on mine. Feel that? That's you, staying.",
		"Look, it's already less red. You're mending faster than you think.",
	},
	["cls.priest.heal.w06.188"] = {
		"lets the wand hang loose in one hand while the other shapes the prayer, then snaps it back up toward the foe.",
		"breaks off from the fight for the length of a prayer, no longer, and is back at it before the mending has stopped glowing.",
	},
	["cls.priest.heal.w06.189"] = {
		"Mend like good mortar: slow to set, hard to crack. The Light and I agree on that much.",
		"Firm hands, honest stone, a word to the Light. Mending the dwarven way wants nothing fancier.",
	},
	["cls.priest.heal.w06.190"] = {
		"The abbey at Northshire taught me the words. The road taught me to say them quickly.",
		"At Northshire they taught me the slow prayers. Since then I've learned the quick ones.",
	},
	["cls.priest.heal.w06.191"] = {
		"Bleed, mend, walk on. Some days that's the whole story.",
		"Patch, carry on, patch again. Not glorious. Necessary.",
		"The road wears holes in people; I follow along behind it, darning.",
	},
	["cls.priest.jest.w06.001"] = {
		"I prayed for patience. I was sent a party of adventurers. I believe that's what they call a lesson.",
		"Why do priests carry wands? Because 'I'll pray for you' doesn't scare off wolves.",
	},
	["cls.priest.levelup.w06.001"] = {
		"Something new is waiting at the trainer's, I can feel it. A prayer I haven't learned yet, already half familiar.",
		"Stronger, steadier. Whatever answers me answers a little more fully now.",
		"A little more I can carry for others. That's the only kind of growing I've ever cared about.",
	},
	["cls.priest.levelup.w06.002"] = {
		"feels the well inside run a little deeper, and lets out a quiet, surprised laugh.",
		"flexes {g:his|her} fingers and feels the power sit easier in them, as if it had finally decided to stay.",
		"lifts {g:his|her} gaze for a moment, the way one does when a long-awaited answer arrives.",
	},
	["cls.priest.lowhp.w06.001"] = {
		"Heal the healer. Swallow the pride and spend the mana on me.",
		"My own turn on the table. Quick, before the hands stop listening.",
		"Rule one, and I'm breaking it: never let yourself get this low. Fix it now.",
	},
	["cls.priest.lowhp.w06.002"] = {
		"I'm the one taking the blows! Somebody draw it off me!",
		"Get it off the healer! Unless you'd all like to carry on without one!",
		"It's on me, and I can't pray and run at once! Help!",
	},
	["cls.priest.lowhp.w06.003"] = {
		"presses a palm flat to {g:his|her} own chest and whispers fast, the words tumbling over each other.",
		"staggers, then plants {g:his|her} feet and lays a trembling hand over the worst of the wounds.",
		"falls back a step, lips already shaping a prayer meant, for once, for {g:himself|herself}.",
	},
	["cls.priest.lowhp.w06.004"] = {
		"This is the part where I take my own advice. Lie down? No. Pray faster.",
		"The healer's in trouble. Luckily, the healer also knows the cure.",
		"Funny how the prayers sound different when they're for me.",
	},
	["cls.priest.lowhp.w06.005"] = {
		"I've been dead once already. I didn't care for it. Not again.",
		"This body has failed before and been made to walk. I'd rather not test it twice.",
	},
	["cls.priest.lowhp.w06.006"] = {
		"Heart hammering, hands slick. Breathe, and say the words anyway.",
		"Every breath is a small knife. Use it to pray.",
	},
	["cls.priest.lowhp.w06.007"] = {
		"Light, I'm still useful. Keep me a while longer.",
		"Not yet, Light. There's work left, and I'm the one who has to do it.",
		"Light, I ask for others every day. This once, for me.",
	},
	["cls.priest.lowhp.w06.008"] = {
		"Elune, I'm not done. Hold me a little longer.",
		"Mother Moon, steady me. I can't fall while there's work left.",
	},
	["cls.priest.lowhp.w06.009"] = {
		"The shield should have been up already. Up it goes now, late and grateful.",
		"Shield, then heal, then worry. Order matters.",
		"Wrap the ward tight and close the worst of it. Fast.",
	},
	["cls.priest.lowhp.w06.010"] = {
		"Run! Go on, run, and leave me be!",
		"Away from me! Go, and take your fear with you!",
	},
	["cls.priest.lowhp.w06.011"] = {
		"Alone and on the edge. If this ends here, nobody will even know which prayer was the last.",
		"No one coming. Fine. I've never needed an audience to pray.",
	},
	["cls.priest.lowhp.w06.012"] = {
		"You'll have to do better. I've stitched people together from less than this.",
		"Others have walked away from wounds like these. I made sure they did.",
	},
	["cls.priest.lowhp.w06.013"] = {
		"seems to thin at the edges, slipping out of the foe's notice like a voice fading from a crowded room.",
		"goes very quiet and very still, as if trying to be forgotten by everything at once.",
	},
	["cls.priest.lowhp.w06.014"] = {
		"Someone will still need me after this. Hold on to that, not to the pain.",
		"Think of the next person I'll have to mend. Stay for them.",
		"There's always one more wound out there waiting for these hands. Stay.",
	},
	["cls.priest.lowhp.w06.015"] = {
		"Every patient I ever scolded for flinching: I take it back.",
		"Ah. So this is what my patients complain about.",
	},
	["cls.priest.lowhp.w06.016"] = {
		"keeps casting toward the others even as {g:he|she} sways on {g:his|her} feet.",
		"sways, steadies, and turns the next prayer toward a companion instead of {g:himself|herself}.",
		"ignores the wound one moment longer, to finish the word meant for someone else.",
	},
	["cls.priest.lowhp.w06.017"] = {
		"Health or mana, one of them has to give. Choose quickly.",
		"Spend it all on staying up. Mana comes back. I don't, not easily.",
	},
	["cls.priest.lowhp.w06.018"] = {
		"Fine. Fine! Let me just patch this and we'll carry on.",
		"Ow. Rude. Give me a moment to mend and we'll discuss it.",
	},
	["cls.priest.muse.w06.001"] = {
		"The worst part of running dry isn't the danger. It's watching someone bleed while I wait for my reserves to fill.",
		"Mana is a well, not a river. Draw too fast and you hear the bucket hit stone.",
		"When the power runs out, all that's left is a tired person in a robe, holding very still and hoping.",
	},
	["cls.priest.muse.w06.002"] = {
		"sits down wherever there is room, uncorks a flask of water and drinks it slowly, eyes half closed, as if listening to something fill back up.",
		"takes small, patient sips from a waterskin and waits, hands loose in {g:his|her} lap, for the quiet inside to deepen again.",
		"drinks, rests, drinks again: the old unglamorous ritual of a healer putting {g:himself|herself} back together.",
	},
	["cls.priest.muse.w06.003"] = {
		"My wand will never be sung about. It just spits its little bolt, over and over, while the real work happens in my head.",
		"A wand is the least solemn thing I own, and the one I use most. There's a sermon in that somewhere.",
		"Nobody trains for years to point a stick and wait. And yet here I am, pointing, waiting, quite good at it.",
	},
	["cls.priest.muse.w06.004"] = {
		"Yes, it's a wand. No, it doesn't do tricks. Well. One trick. Repeatedly.",
		"Don't laugh at the wand. It has seen off more trouble than most swords I know.",
	},
	["cls.priest.muse.w06.005"] = {
		"Cloth doesn't stop a blade. It does show every stain, so everyone knows exactly what kind of day I've had.",
		"The hem of this robe has collected a sample of every road I've walked. Someone could map my travels by the mud.",
		"Plate for the ones at the front, cloth for the one at the back. Someone decided that long ago, and my ribs still have opinions.",
	},
	["cls.priest.muse.w06.006"] = {
		"turns back a sleeve, finds a fresh tear in the cloth, and sighs at it with the patience of someone who mends things for a living.",
		"threads a needle with care and closes a rip in {g:his|her} robe, small even stitches, the same steady hands that close other wounds.",
	},
	["cls.priest.muse.w06.007"] = {
		"Doubt isn't the enemy of what I believe. It's the guard at the gate, asking each new certainty for its papers.",
		"On the days I doubt, I work exactly as hard. The prayer doesn't check my mood before it answers.",
		"If I ever stop doubting, I'll know something has gone wrong. Certainty is how the worst zealots begin.",
	},
	["cls.priest.muse.w06.008"] = {
		"The Light doesn't come because I'm good. It comes because I've practiced opening the door, a thousand times, on tired days too.",
		"People imagine the Light as a gift dropped in the lap of the worthy. It's more like a craft. You show up, you kneel, you do it again.",
		"Discipline first, grace after. The teachers said it so often I stopped hearing it. Now I hear it every time the Light answers.",
	},
	["cls.priest.muse.w06.009"] = {
		"Shadow is not evil the way a knife isn't evil. But I keep it in a sheath, and I always know where the sheath is.",
		"The darker prayers come easily when I'm angry. That's exactly why I only use them when I'm calm.",
		"There's a cold, clean pleasure in the shadow arts. I note it the way a physician notes a fever: carefully, and without trusting it.",
	},
	["cls.priest.muse.w06.010"] = {
		"Some of the old teachers won't speak of the darker arts at all. Others say a mind that doesn't know its own dark corners is the easiest one to break. I think both are afraid of the same thing.",
		"One school says: never touch the dark. The other says: know it, so it can't surprise you. I've ended up somewhere in between, which is to say, careful.",
	},
	["cls.priest.muse.w06.011"] = {
		"I rarely learn their names. I remember the faces, though: the moment the fear goes out of them and they realize they'll be fine.",
		"Strangers I've patched up sometimes wave at me across a crowd. I never recognize the face first. I recognize the wound.",
		"There's a look people get when the pain stops. Surprise, mostly, and a little embarrassment. I collect it the way others collect coin.",
	},
	["cls.priest.muse.w06.012"] = {
		"Others admire the view. I watch everyone's color and the way they're favoring that left leg.",
		"A healer never really looks at the scenery. There's always someone at the edge of my eye, limping slightly, pretending not to.",
		"I count limbs on everyone I meet, without meaning to. Two arms, two legs, good color. Then I can say hello.",
	},
	["cls.priest.muse.w06.013"] = {
		"When someone falls, everyone looks at the healer. When nobody falls, everyone looks at the loot.",
		"Keep everyone standing and it's 'a quiet day'. Lose one and it's the healer's fault. I've made my peace with the arithmetic.",
	},
	["cls.priest.muse.w06.014"] = {
		"My prayer book is more margin than prayer by now: notes, corrections, the odd sketch of a wound I didn't understand.",
		"Every rite I was taught, I've rewritten a little in pencil. The words stay; the notes on when they fail are mine.",
		"Study is the quiet half of healing. Nobody sees the hours with the book, only the moment the words work.",
	},
	["cls.priest.muse.w06.015"] = {
		"The words of a healing prayer matter less than the teachers pretend. What matters is whether I mean them while my hands are busy.",
		"I've stumbled over the words and still seen the wound close. I've said them perfectly and felt nothing answer. Intent is the stranger thing.",
	},
	["cls.priest.muse.w06.016"] = {
		"kneels for a few moments, not long enough for anyone to notice, then rises and brushes off {g:his|her} knees.",
		"lowers {g:his|her} head over clasped hands, lips moving without sound, and is done before the moment can turn into a ceremony.",
	},
	["cls.priest.muse.w06.017"] = {
		"pats down {g:his|her} pockets in a familiar order: water, a little bread, the worn book, a spare strip of cloth. Then nods, satisfied.",
		"takes stock of what's left: a waterskin half full, a heel of bread, a book whose spine has given up. Enough, for now.",
	},
	["cls.priest.muse.w06.018"] = {
		"Anyone I cross paths with can have a blessing. It costs nothing, and you'd be amazed how few people ask.",
		"I hand out fortitude like bread on a feast day. Some folk look suspicious. Most just stand a little straighter.",
	},
	["cls.priest.muse.w06.019"] = {
		"When two people are bleeding and I can reach one in time, I choose. Nobody tells you that is the job. It is the job.",
		"Choosing who to heal first: a cold task for a burning moment. I've learned to make the choice fast, and to make my peace with it slowly.",
		"The hardest thing I was taught wasn't a spell. It was how to look away from one wound so I could close another.",
	},
	["cls.priest.muse.w06.020"] = {
		"My fear isn't dying. It's standing there with empty hands while someone looks at me, waiting for the thing I can't do.",
		"Every healer dreads the same moment: the spell that should come and doesn't. I've felt it. It feels like falling while standing still.",
	},
	["cls.priest.muse.w06.021"] = {
		"People assume priests are serene. I'm serene the way a duck is: calm on top, paddling like mad underneath.",
		"Calm? I'm a bundle of nerves in a robe. I've just had a lot of practice looking peaceful.",
	},
	["cls.priest.muse.w06.022"] = {
		"No, I can't bless your boots so they stop squeaking. I've tried. Twice.",
		"People ask me to bless the strangest things. Dice, mostly. Sometimes a sausage.",
	},
	["cls.priest.muse.w06.023"] = {
		"The others can fall and get up. If I fall, nobody gets up. I keep that in mind every time I'm tempted to be brave.",
		"Courage, for me, means staying at the back where I belong. It looks less heroic than it is.",
		"My first duty is to stay on my feet. Not out of fear: everyone I'm holding up is counting on it.",
	},
	["cls.priest.muse.w06.024"] = {
		"I've wished more than one enemy a quick mending, right after I put them down. It isn't hypocrisy. It's a healer having a bad day.",
		"Even mid-fight, part of me notes where the other side is hurt, and wishes I could fix it. I've stopped trying to train that out of myself.",
	},
	["cls.priest.muse.w06.025"] = {
		"In the Plaguelands, the dead walk in their thousands. Every wound I close is a small, stubborn vote against them.",
		"The plague made the whole world understand what a healer is for. I'd rather it had learned some other way.",
	},
	["cls.priest.muse.w06.026"] = {
		"The Light burns a little going through me. I let it. A little pain is a fair toll for a dead thing that mends the living.",
		"Some of the living flinch when I heal them. Fair enough. I flinch too, every time the Light remembers what I am.",
		"They told me the Light would refuse me. It didn't. It just makes me feel every inch of the distance between us.",
	},
	["cls.priest.muse.w06.027"] = {
		"A corpse with a prayer book, keeping the living alive. The Lich King must be furious, and that cheers me more than it should.",
		"My own flesh barely mends anymore. Other people's, I can still stitch together. There's a joke in that I'm too tired to tell.",
	},
	["cls.priest.muse.w06.028"] = {
		"Elune does not shout. She waits, the way still water waits, until I'm quiet enough to see what's in it.",
		"The sisters of the temple teach that Elune answers softly, so that only the patient hear. I'm still learning patience.",
		"Wherever the road goes, Elune's quiet goes with me. I only have to stop talking long enough to notice it.",
	},
	["cls.priest.muse.w06.029"] = {
		"Elune's light is gentle; it doesn't burn what it touches. I try to heal the same way, without making anyone feel smaller for needing it.",
		"My people pray to a goddess who watches rather than commands. It makes a difference, I think, in how we mend each other.",
	},
	["cls.priest.muse.w06.030"] = {
		"Dwarves came to the Light the way we come to anything: slowly, suspiciously, and then for good.",
		"In Ironforge they say a prayer should be like a good wall: plain, solid, and still there in a hundred years.",
	},
	["cls.priest.muse.w06.031"] = {
		"The brothers of Northshire Abbey say the Light is a lantern, not a sun: you carry it to where it's needed.",
		"The Cathedral in Stormwind is all height and gold. The Light I know is smaller, and it travels better.",
	},
	["cls.priest.muse.w06.032"] = {
		"The Darkspear elders say the loa respect anyone who keeps a promise. I keep mine to the wounded. I hope that counts with everyone listening.",
		"Old spirits on one side, the priests' teachings on the other. I've stopped choosing between them. I just heal, and let them argue.",
	},
	["cls.priest.muse.w06.033"] = {
		"I can put terror into a mind with a single shout. It's useful. I hate how useful it is.",
		"The scream that scatters my enemies comes from somewhere I'd rather not visit. I visit anyway, when I have to, and leave quickly.",
	},
	["cls.priest.muse.w06.034"] = {
		"Inside another mind, everything is too close: their fear, their hunger, the wrongness of my own will in their hands. I never stay longer than I must.",
		"Taking someone's body like a borrowed coat. The teachers called it a tool. It feels more like trespass every time.",
	},
	["cls.priest.muse.w06.035"] = {
		"Seeing through someone else's eyes for a moment: how strange their world looks, all its colors a little off from mine.",
		"When I look through another's eyes, the first thing I notice is never what they see. It's what they're ignoring.",
	},
	["cls.priest.muse.w06.036"] = {
		"Binding the dead in chains of prayer feels like the oldest thing a priest does. As if we were made for it, long ago.",
		"The shackles I lay on the restless dead aren't cruelty. They're a pause, a held breath, a chance for someone to finish it cleanly.",
	},
	["cls.priest.muse.w06.037"] = {
		"Shackling the walking dead, when I'm one of them. I try not to think too hard about how easily it would work on me.",
		"The chains take the undead and leave me alone. I've never been sure whether that's mercy or an oversight.",
	},
	["cls.priest.muse.w06.038"] = {
		"Calling someone back across death never becomes ordinary. I say the words the same way each time, and each time my hands shake afterward.",
		"Death is a door I'm allowed to knock on. I've never once been sure it will open, and I hope I never get used to it when it does.",
	},
	["cls.priest.muse.w06.039"] = {
		"Half of staying alive as a healer is learning to be forgettable at exactly the right moment. The other half is running.",
		"There's a prayer that simply makes the enemy forget I'm here. Of all the gifts, it's the one I'm least proud of and most grateful for.",
	},
	["cls.priest.muse.w06.040"] = {
		"The fire I light inside before a fight isn't anger. It's more like a hearth: something to keep my resolve from going cold.",
		"A small flame kindled under the ribs, and suddenly the blows land softer. The teachers called it inner fire. I call it not giving up early.",
	},
	["cls.priest.muse.w06.041"] = {
		"For someone sworn to mend, I own a surprising number of ways to set things on fire.",
		"There's a prayer that calls fire down on an enemy. Every time it works, I look at my hands for a moment, as if they belonged to someone else.",
	},
	["cls.priest.muse.w06.042"] = {
		"Picking curses and enchantments off people is like picking burrs off a dog: tedious, a little prickly, and they're always grateful afterward.",
		"Half my spells mend flesh. The other half untangle magic someone else left lying around in a body. Nobody warns you about the untangling.",
	},
	["cls.priest.muse.w06.043"] = {
		"Tell me early when you're hurt. I'm a healer, not a mind reader. Well, not before lunch.",
		"Bleeding? Say so. I notice most things, but pride hides wounds better than any armor.",
	},
	["cls.priest.muse.w06.044"] = {
		"Every time I strike with the mind, a little of it echoes back into my own skull. Nobody mentions the headaches in the training halls.",
		"Hurling a thought hard enough to wound leaves the thrower dizzy too. A fair trade, I suppose. Most days.",
	},
	["cls.priest.muse.w06.045"] = {
		"Stillness is part of the craft. Sit, breathe or don't, let the quiet seep back in. A healer who can't rest is only a fast road to an empty well.",
		"The trainers called it spirit: whatever fills me up again when I stop moving. I've never found a better word, and I've looked.",
	},
	["cls.priest.muse.w06.046"] = {
		"scrubs at {g:his|her} hands with a little water, working at the creases where other people's troubles tend to linger.",
		"rinses {g:his|her} fingers one by one, with the absent care of someone who has done it a thousand times between one wound and the next.",
	},
	["cls.priest.muse.w06.047"] = {
		"traces a small sign in the air out of habit, notices {g:himself|herself} doing it, and smiles a little.",
		"makes the old gesture of blessing toward nothing in particular, then tucks the hand away as if caught.",
	},
	["cls.priest.muse.w06.048"] = {
		"opens a small, battered book to a page that falls open on its own, and reads a few lines with silent lips.",
		"leafs through a worn little volume, pausing at a dog-eared page as at an old friend's door.",
	},
	["cls.priest.muse.w06.049"] = {
		"Priests don't flee. We relocate with great dignity, at speed.",
		"I never retreat. I move to where I'm more useful, which happens to be further away.",
		"I'm not running away. I'm going to fetch help, very quickly, in the opposite direction.",
	},
	["cls.priest.muse.w06.050"] = {
		"I never know what to do when someone thanks me properly. Mending them was the easy part. Being looked at is harder.",
		"Gratitude makes me shuffle my feet like an apprentice. I'd rather be handed a cup of water and left to sit.",
	},
	["cls.priest.muse.w06.051"] = {
		"No one ever asked me to save everyone. That demand comes from somewhere inside, and it's the hardest master I've served.",
		"I took a vow to heal. Somewhere along the way it grew into a vow to never lose anyone, and that one I can't keep.",
	},
	["cls.priest.muse.w06.052"] = {
		"Resting isn't laziness for me. It's maintenance. A tired healer makes mistakes, and my mistakes have names.",
		"Sitting down while others work still feels wrong. It shouldn't. Everyone works better when the one keeping them alive isn't exhausted.",
	},
	["cls.priest.muse.w06.053"] = {
		"My favorite sound isn't a hymn. It's people laughing a little too loudly after a fight everyone survived.",
		"The best part of the job comes after: the shaky jokes, the passed flask, the one who was pale an hour ago complaining about the food.",
	},
	["cls.priest.muse.w06.054"] = {
		"Traveling alone, a healer has only one patient. It's quieter, and oddly lonelier than tending a crowd.",
		"With no one to look after but myself, my prayers feel like a voice in an empty room. Still, the room answers.",
	},
	["cls.priest.muse.w06.055"] = {
		"Walk carefully. And whatever watches over you, may it be wide awake today.",
		"Go well. If you get in trouble, shout. I'm quicker than I look.",
	},
	["cls.priest.muse.w06.056"] = {
		"Some days I catch myself weighing who deserves the next heal. I stop at once. That scale isn't mine to hold.",
		"It would be easy to heal the kind ones faster. The wound doesn't care who's kind, so neither can I.",
	},
	["cls.priest.muse.w06.057"] = {
		"After a long stretch of casting there's an ache behind my eyes, like I've been staring into a lamp. It passes. It always passes.",
		"Power doesn't come free. Mine costs a dull throb at the temples and a sudden, shameless hunger for bread.",
	},
	["cls.priest.muse.w06.058"] = {
		"The trainers warn every novice: a priest who can't say no will be empty by noon. I've learned to ration kindness. It feels worse than it sounds.",
		"'Spend yourself on everyone and you'll have nothing for the one who needs it.' The teachers say it as a warning. On tired days I hear it as an accusation.",
	},
	["cls.priest.muse.w06.059"] = {
		"The elders insist the Light is not a weapon. Then they teach us to call it down on someone's head. I've stopped pointing this out at supper.",
		"'The Light is for mending,' says every priest, right before showing you how to burn a gnoll with it.",
	},
	["cls.priest.muse.w06.060"] = {
		"Mending and harming use the same knowledge, the same focus, the same quiet. Only the direction differs, and I choose it every time.",
		"The remedy in one hand, the harm in the other. The trick is never letting either hand forget the other is there.",
	},
	["cls.priest.muse.w06.061"] = {
		"The mind is a house with a cellar. Studying the dark arts means learning where the cellar door is, and keeping the key on me.",
		"Every mind has rooms its owner never visits. My training taught me to find them. Decency taught me to knock.",
	},
	["cls.priest.muse.w06.062"] = {
		"Healing taught me to read faces. Pallor, a clenched jaw, the brave smile that means 'it's worse than I'm saying'. Lies show up the same way.",
		"I can tell a sprain from a break by how someone stands. I can tell a lie by the same means. It makes me poor company at cards.",
	},
	["cls.priest.muse.w06.063"] = {
		"Whatever heals through me isn't mine. I'm the cup, not the water. Good to remember on days people call me a miracle worker.",
		"When it works, it isn't me. When it fails, it's usually me. That seems to be the arrangement, and I've accepted it.",
	},
	["cls.priest.muse.w06.064"] = {
		"A priest's library is mostly candle stubs and borrowed books. Mine fits in a pack, and I've read every page more than twice.",
		"I've spent my eyes on too many prayers by a stub of candle. Still the best hours of any day, those small quiet ones.",
	},
	["cls.priest.muse.w06.065"] = {
		"There's a small, private joy in the first heal of the day, before anything has gone wrong. I try to notice it every time.",
		"The first wound I close each day still surprises me a little. As if the world had agreed to cooperate, just once more.",
		"Before the trouble starts, there's always one easy mending: a scraped knuckle, a sprained wrist. I'm fond of those.",
	},
	["cls.priest.muse.w06.066"] = {
		"Give me a moment. The well is dry, and shouting at it won't fill it.",
		"Patience. My reserves are empty, and nothing I know of hurries them.",
		"If you want me useful in the next fight, let me have one minute of silence first.",
	},
	["cls.priest.muse.w06.067"] = {
		"Knowing exactly how fragile a body is doesn't make me braver. It makes me very polite to anything with claws.",
		"I've seen inside enough wounds to know how little holds a person together. I walk more carefully than the others, and I'm not ashamed of it.",
		"Healers make poor daredevils. We know too precisely what happens next.",
	},
	["cls.priest.muse.w06.068"] = {
		"flexes {g:his|her} fingers one at a time, working the stiffness out of hands that have held a great deal of power today.",
		"shakes out both hands as if drying them, though they are dry, until the faint tingle of spent magic fades from the fingertips.",
		"presses both thumbs into tired palms, slowly, the way a smith might rest a hammer between jobs.",
	},
	["cls.priest.muse.w06.069"] = {
		"The Light answers priests on both sides of this war. I've never decided whether that's a comfort or a rebuke.",
		"Across the lines, a priest of the other side is saying nearly the same words as me. The Light hears us both. Think about that too long and sleep won't come.",
		"Priests in the enemy's camp kneel to the same Light I do. It should make the war smaller. Somehow it makes it larger.",
	},
	["cls.priest.muse.w06.070"] = {
		"Blood stopped bothering me a long time ago. Sometimes that bothers me more than the blood ever did.",
		"I can kneel in a mess that would turn a soldier pale and think only about pressure and timing. I'm not sure when that happened.",
	},
	["cls.priest.muse.w06.071"] = {
		"If a novice asked me for one lesson, I'd say: watch the quiet ones. The loud ones will tell you they're hurt.",
		"The teachers taught words and gestures. The road taught me which wounds people hide, and that's the lesson I'd pass on.",
		"One thing no book covers: people lie about pain in both directions. Learn which kind of liar you're tending.",
	},
	["cls.priest.muse.w06.072"] = {
		"Healers eat last. Not out of virtue; everyone else was too hungry to wait for me to finish.",
		"Always the last to the fire, always the first to be asked if this cut looks bad. Yes. It looks bad. Sit down.",
	},
	["cls.priest.muse.w06.073"] = {
		"There are days I have nothing left to give but technique. The kindness has run out; only the craft is still working. I hope nobody can tell.",
		"Compassion gets tired before the body does. I keep going on habit then, and trust it to carry me until the feeling catches up.",
	},
	["cls.priest.muse.w06.074"] = {
		"Not every mending is a miracle. Most are a cracked lip, a bad knee, a fever on the turn. Small mercies are still mercies.",
		"I'll never stop the war. I can stop a cough, set a wrist, ease a wound. That's a different scale, but it isn't nothing.",
	},
	["cls.priest.muse.w06.075"] = {
		"runs a quick glance over whoever is nearby, the habit of a healer checking every face for pallor.",
		"looks over the people within sight one by one, measuring limps and color, then relaxes when nobody needs anything.",
	},
	["cls.priest.muse.w06.076"] = {
		"I've never managed to pray while furious. The Light doesn't refuse me then; I simply can't find the way in.",
		"Anger and the Light don't share a room well. When I need both, I send the anger out first and let it wait in the hall.",
	},
	["cls.priest.muse.w06.077"] = {
		"I've sat with enough dying people to stop fearing the moment itself. What I fear is leaving someone half mended.",
		"When my turn comes, I hope someone sits with me the way I've sat with others. Quietly, without promises.",
	},
	["cls.priest.muse.w06.078"] = {
		"Everyone carries a little faith. Mine just comes with duties attached.",
		"Faith is easy on a quiet day. Ask me again when someone's bleeding and I'm out of power.",
	},
	["cls.priest.muse.w06.079"] = {
		"I mend them and they walk off into their lives. I almost never learn how the story ends. I've decided to assume it ends well.",
		"Most of the people I heal, I'll never see again. I picture them somewhere ordinary, complaining about prices, and it helps.",
	},
	["cls.priest.muse.w06.080"] = {
		"Every enemy with any sense goes for the one in cloth first. I take it as a professional compliment, from a safe distance.",
		"Being the softest target on the field teaches you to stand in odd places: behind pillars, behind friends, behind your own good sense.",
	},
	["cls.priest.muse.w06.081"] = {
		"Spent power leaves a taste like cold metal. When it's gone completely, everything tastes of nothing at all.",
		"I can feel my reserves the way you feel hunger: a low, constant measure, ticking down with every word I say.",
		"Mana is the quiet bookkeeping behind every miracle. I always know the balance, and it is always lower than I'd like.",
	},
	["cls.priest.muse.w06.082"] = {
		"hums a slow hymn under {g:his|her} breath, loses the tune halfway, and finishes it in silence.",
		"murmurs part of an old chant, more habit than devotion, and lets it trail off into quiet.",
	},
	["cls.priest.quest_complete.w06.001"] = {
		"Most of any reward goes to water, bread and a new candle. Healing runs on very plain fuel.",
		"I'll spend this on cloth and ink, I suppose. Healers are cheap to keep and expensive to replace.",
		"Some coin for the purse, and some for the next beggar with a cough. That's how it usually divides.",
	},
	["cls.priest.quest_complete.w06.002"] = {
		"Tell them it's done. And if anyone came out of it with a scratch, send them to me before it festers.",
		"Finished. Anyone limping on the way out gets seen to, no arguments.",
		"All settled. Now, who's been hiding a cut this whole time?",
	},
	["cls.priest.quest_complete.w06.003"] = {
		"raises a hand in a brief blessing over whoever gave the task, as much habit as courtesy.",
		"sketches a quick sign of blessing in parting, then seems faintly embarrassed by it.",
		"inclines {g:his|her} head and murmurs a few words of thanks meant for something larger than whoever paid.",
	},
	["cls.priest.quest_complete.w06.004"] = {
		"People think priests only pray. Today I hauled, fetched, fought and walked. The prayers fit in between.",
		"Errands like this are where faith actually lives: in the walking and the carrying, not the kneeling.",
		"Nobody will remember this little task. That's all right. Most of the good in the world is done by people nobody remembers.",
	},
	["cls.priest.quest_complete.w06.005"] = {
		"Finished, and my reserves are scraped thin. Next thing on the list is a chair and some water.",
		"The work is done and so am I, nearly. A long sit, a cup of water, and I'll be fit to help someone else.",
		"That took more out of me than it should have. I'll be no use to anyone until I've rested.",
	},
	["cls.priest.quest_complete.w06.006"] = {
		"A priest should refuse payment, they say. A priest should also eat. I'll compromise and take it.",
		"Keep your thanks short and your coin honest. Both are welcome.",
		"I'll accept this as a donation to the poor. Conveniently, I'm the poor.",
	},
	["cls.priest.quest_complete.w06.007"] = {
		"A road a bit safer, a house a bit calmer. I can't heal a whole land, but I can bring its fever down, errand by errand.",
		"Every finished task is a wound closed in the world itself. Small ones, mostly. They still count.",
		"Somebody's day just got lighter. I won't see it, but I can almost feel it, like a weight lifted off a stranger's chest.",
	},
	["cls.priest.quest_complete.w06.008"] = {
		"accepts the reward with a small bow, then quietly checks {g:his|her} own sleeves for blood, out of long habit.",
		"takes what is offered and is already scanning the faces around for anyone who might need mending.",
		"nods {g:his|her} thanks and folds the payment between the pages of a small book, where it will be easy to forget.",
	},
	["cls.priest.quest_complete.w06.009"] = {
		"Every errand teaches me something no trainer would think to mention. Today's lesson: people underestimate distances.",
		"I come out of that knowing a little more about people and a little less about maps. Fair trade.",
		"Not a spell learned, but something learned all the same. The teachers would call it wisdom. I'd call it sore feet.",
	},
	["cls.priest.quest_complete.w06.010"] = {
		"Next time there's trouble, call me at the start. Mending is easier before the worst of it.",
		"Glad to help. And if anyone here has a cough they've been ignoring, now's the moment.",
		"That's done. While I'm here: does anyone need anything looked at?",
	},
	["cls.priest.quest_complete.w06.011"] = {
		"Not every task asks me to mend. Some ask me to end things. I do both, and I try to keep the ledger honest.",
		"A healer paid to do harm, some days. I did what was asked. I'll think it over later, quietly.",
		"The coin is clean. Whether the work was is a question I'll sit with for a while.",
	},
	["cls.priest.quest_complete.w06.012"] = {
		"lets out a long sigh as the errand closes, and for a moment simply stands there, hands folded inside {g:his|her} sleeves.",
		"rolls {g:his|her} shoulders under the robe, stiff from the walk, and allows {g:himself|herself} a short, tired smile.",
		"leans for a moment against the nearest support, eyes closed, gathering what little quiet the moment offers.",
	},
	["cls.priest.quest_complete.w06.013"] = {
		"I'll offer this one up to the Light: not the coin, the walking. It's the only part that was truly mine to give.",
		"Light, take this small finished thing. It isn't much, but it was done carefully.",
		"Another errand set at the Light's feet. I doubt it keeps count. I do, a little, on the bad days.",
	},
	["cls.priest.quest_complete.w06.014"] = {
		"Add another name to the list of people who owe me a hot drink. It's getting to be a long list.",
		"Done. I accept payment in coin, gratitude, or a good meal, in roughly that order of likelihood.",
		"Another favor done. Someday I'll collect them all at once and retire somewhere quiet.",
	},
	["cls.priest.quest_complete.w06.015"] = {
		"People trust a robe more than a sword. It's flattering, and a little dangerous. I try to deserve it every time.",
		"They handed this to me because I'm a priest, I think. Trust given to the cloth. I'd like it to stay deserved.",
		"There's a particular trust people give to healers. I spend it carefully; others took a long time to earn it for me.",
	},
	["cls.priest.quest_complete.w06.016"] = {
		"shakes out the hem of {g:his|her} robe, which has picked up most of the journey along the way.",
		"wipes {g:his|her} hands on a clean cloth, as after any work, whether or not anything was bleeding.",
		"straightens the robe, tugs a sleeve into place, and looks, for a moment, almost tidy.",
	},
	["cls.priest.quest_complete.w06.017"] = {
		"They always look surprised when the priest does the dirty work. As if prayer kept my hands clean.",
		"I suspect they expected a sermon along with the job. I gave them the job. The sermon can wait.",
		"Whoever asked for this probably thought a priest would just pray over the problem. Some days I wish it worked that way.",
	},
	["cls.priest.quest_complete.w06.018"] = {
		"One more finished. I don't keep score, but my feet do.",
		"That's closed. I'll rest my hands and find out who else needs them.",
		"Finished, and someone else is already waiting for help. That's the shape of this life.",
	},
	["cls.priest.quest_complete.w06.019"] = {
		"It's done. Go in peace, and keep what was mended in one piece.",
		"Finished, with my blessing thrown in. No charge for that part.",
		"There. Whatever you believe in, may it think well of this day.",
	},
	["cls.priest.quest_complete.w06.020"] = {
		"The job is done. I'll say a quiet word for anyone who got hurt along the way and never reached a healer.",
		"Somewhere in all this, someone suffered before I arrived. Finishing doesn't undo that, but it ends it.",
		"Done. I'll keep a moment of silence for the parts of this that came too late for anyone to mend.",
	},
	["cls.priest.quest_complete.w06.021"] = {
		"slides the wand back into {g:his|her} belt with a small, satisfied tap, the errand closed.",
		"tucks the wand away and flexes the fingers that held it, as if relieved to have both hands free.",
	},
	["cls.priest.quest_progress.w06.001"] = {
		"Halfway. Like a fever: the middle is the worst part, and then it breaks.",
		"Some of it done. I'll pace myself the way I pace my mana: never all at once.",
		"Progress. Not enough for a word of thanks yet, but enough for a nod.",
	},
	["cls.priest.quest_progress.w06.002"] = {
		"That's everything they asked for. Let's go, before someone else gets hurt waiting.",
		"All of it, then. Time to deliver, and to see if anyone there needs patching up.",
		"Done gathering. On to them, while my legs still agree.",
	},
	["cls.priest.quest_progress.w06.003"] = {
		"pauses to take stock, weighing what is done against what remains, and squares {g:his|her} shoulders under the robe.",
		"makes a small mark in the margin of a worn book, a tally only {g:he|she} could read.",
		"glances over the progress so far, nods once, and moves on without ceremony.",
	},
	["cls.priest.reputation_change.w06.001"] = {
		"They trust me a little more here. A healer lives on that kind of trust more than on coin.",
		"My name sits a bit better with them now. Good. It makes the next door easier to knock on.",
		"Seems I've stitched myself a small place in their good graces. A strange kind of healing, in reverse.",
	},
	["cls.priest.rez.w06.001"] = {
		"So this is the far side of the mending. Cold, confusing, and over too fast to take notes.",
		"Up again. I've talked so many others through this moment. Turns out my own advice is irritatingly correct: sit, wait, let it settle.",
	},
	["cls.priest.rezother.w06.001"] = {
		"Back you come. Slowly. The body remembers before the mind does.",
		"Open your eyes. The worst part is over, and you slept through it.",
	},
	["cls.priest.rezother.w06.101"] = {
		"Back, by the Light. It was too early to go.",
		"Return. The Light still holds your hand, and so do I.",
		"Come back to us. The Light has lit the road; follow it.",
	},
	["cls.priest.rezother.w06.102"] = {
		"Calling someone back is the strangest work I do. They always look a little offended to be here.",
		"Every time I bring one back, I wonder what I interrupted.",
		"The prayer for the fallen is the longest one I know. I say it slowly. I want every word heard.",
	},
	["cls.priest.rezother.w06.103"] = {
		"kneels by the fallen and prays, low and unhurried, until the eyes beneath the closed lids begin to move.",
		"speaks the long prayer over the body, one careful word after another, and does not look away when it stirs.",
		"bows {g:his|her} head over the fallen and calls, quietly, the way one calls someone home from a far field.",
	},
	["cls.priest.rezother.w06.104"] = {
		"Welcome back. You missed nothing, apart from dying.",
		"Up you come. And next time, run when I say run.",
		"Back again. I'm keeping count, and I'm telling everyone.",
	},
	["cls.priest.rezother.w06.105"] = {
		"Open your eyes. Slowly. The world's still here, and so are we.",
		"Easy, easy. You're back. Don't try to stand yet.",
		"Shh. You're with us again. The cold will pass.",
	},
	["cls.priest.rezother.w06.106"] = {
		"To pull someone back across that line without knowing what lies beyond it. Only faith keeps my hands steady enough.",
		"I've never seen where they go. I only know the way back, and that's enough to keep me praying.",
	},
	["cls.priest.rezother.w06.107"] = {
		"I know that road better than you do. Turn around; it isn't as peaceful as it looks.",
		"Back you come. Take it from one who was never asked: this side is better.",
	},
	["cls.priest.rezother.w06.108"] = {
		"Elune, guide this one back along the silver road.",
		"Come home, wanderer. The goddess has kept your place.",
	},
	["cls.priest.rezother.w06.109"] = {
		"Up. We're not leaving anyone in this place.",
		"On your feet. We finish this together, or not at all.",
		"Back in the line. They'll pay for that one.",
	},
	["cls.priest.rezother.w06.110"] = {
		"Resurrection is a fine prayer. It would be finer if people stopped needing it.",
		"Raising the dead. Somewhere a necromancer is rolling their eyes at how clean I make it look.",
	},
	["cls.priest.thanks.w06.001"] = {
		"Thank you. I'll repay it the first time you need mending.",
		"My thanks. Next wound you take, it's on the house.",
	},
	["cls.priest.thanks.w06.002"] = {
		"Thank you. It's rare that someone looks after the healer. I noticed.",
		"Bless you for that. Truly, not as a figure of speech.",
	},
	["cls.priest.threat.w06.001"] = {
		"I took a vow to preserve life. I didn't specify whose.",
		"My vows are about mercy. They have a few loopholes.",
		"I've promised to heal anyone who asks. You haven't asked yet.",
	},
	["cls.priest.threat.w06.002"] = {
		"I can reach into a mind as easily as a wound. Don't invite me in.",
		"Bodies I mend. Minds I can break. Keep yours to yourself.",
		"Behind your eyes is a small, quiet room. I know the way there.",
	},
	["cls.priest.threat.w06.003"] = {
		"I'll give you one blessing for free: the chance to leave.",
		"Leave now and you'll have my prayers for a long life. Stay, and you'll have the other kind.",
	},
	["cls.priest.threat.w06.004"] = {
		"The Light forgives. I'm still working on it. Don't test which of us you're dealing with.",
		"The Light is merciful. I serve it; that doesn't make me its equal.",
	},
	["cls.priest.threat.w06.005"] = {
		"lets the wand rest in {g:his|her} palm, pointed nowhere in particular, and the stillness of it says more than a raised hand would.",
		"taps the wand against {g:his|her} palm, slow and even, waiting for an answer.",
	},
	["cls.priest.threat.w06.006"] = {
		"Most of my work is keeping fools alive. Don't make yourself the exception.",
		"I've got a long list of people to heal. You're not on it. Keep it that way.",
	},
	["cls.priest.victory.w06.001"] = {
		"lowers {g:himself|herself} onto the nearest flat stretch of ground and uncorks a flask of water.",
		"sits down where {g:he|she} stands, legs crossed, and drinks slowly, eyes half closed.",
		"settles cross-legged and sips, waiting for the strength of the spells to seep back.",
	},
	["cls.priest.victory.w06.002"] = {
		"How deep is the well now? Deep enough for the next one, I hope.",
		"Count what's left in me before anything else. Then decide whether to sit.",
		"First thing after any fight: how much mana did that cost? Never as little as I'd like.",
	},
	["cls.priest.victory.w06.003"] = {
		"Right, who's bleeding? Don't be brave about it, just tell me.",
		"Wounds, anyone? Show me now, not three fights from here.",
		"Before we move: everybody whole? Speak up, I can't read faces that well.",
	},
	["cls.priest.victory.w06.004"] = {
		"Give me a moment to drink, or the next fight is all yours.",
		"Water break. Nobody touch anything until I'm full.",
		"Hold the next one. The healer needs a sip, unless you'd all like to be brave without me.",
	},
	["cls.priest.victory.w06.005"] = {
		"I'll remember the shape of this fight longer than it deserves. That's the price of paying attention.",
		"A word for the fallen, a word for me, and then the road.",
		"Whatever it was before it met me, it was something. I note that much, every time.",
	},
	["cls.priest.victory.w06.006"] = {
		"Good wand. I should give it a name. Something modest.",
		"The wand did most of that. I'll take credit for the aiming.",
		"Not bad for a stick and a prayer.",
	},
	["cls.priest.victory.w06.007"] = {
		"Nobody to tend but me. I look myself over the way I'd look over anyone.",
		"On my own, so the first patient is me. A quick look, a quiet word, and on.",
		"No companions to fuss over. Strange how much I miss the fussing.",
	},
	["cls.priest.victory.w06.008"] = {
		"Thank you, Light. I'll try to deserve the next one too.",
		"The Light held. It usually does, when I hold up my end.",
		"Light be thanked, and the rest of the credit can wait.",
	},
	["cls.priest.victory.w06.009"] = {
		"Thank you, Elune. You were quiet, but I felt you near.",
		"Elune's quiet is a kind of answer. I'll take it.",
	},
	["cls.priest.victory.w06.010"] = {
		"No ache, no shaking hands. One thing this body is good for: it doesn't mind the work.",
		"The Light did as I asked, and I felt nothing of it. Fair enough. Neither of us pretends.",
	},
	["cls.priest.victory.w06.011"] = {
		"traces a small sign in the air over the fallen, then turns away without looking back.",
		"touches two fingers to {g:his|her} brow and then to the ground, a short rite done in passing.",
		"lowers {g:his|her} eyes over the body for the space of a single word.",
	},
	["cls.priest.victory.w06.012"] = {
		"That's one less wound I'll be asked to close later.",
		"One fewer foe means one fewer patient. I like that kind of sum.",
		"Good. Whoever that would have hurt next won't need me now.",
	},
	["cls.priest.victory.w06.013"] = {
		"The dark part of the craft goes back in its box. I check the lid twice.",
		"Put the shadow away. Not because it's dangerous. Because it's comfortable.",
		"Shadow spent, and nothing left over clinging. Good. Some days it clings.",
	},
	["cls.priest.victory.w06.014"] = {
		"Look at this hem. Every fight leaves its signature on the robe.",
		"There goes another sleeve. The tailors will be glad of me.",
		"Mud, scorch marks, and something I'd rather not name. The robe takes the worst of it.",
	},
	["cls.priest.victory.w06.015"] = {
		"turns {g:his|her} hands over and back, inspecting them as if they belonged to a patient.",
		"flexes {g:his|her} fingers one by one, slowly, until each answers properly.",
	},
	["cls.priest.victory.w06.016"] = {
		"Through it, and with enough left over to help someone. That's a good wage for the work.",
		"On my feet with words to spare. I'll call that a blessing and not look closer.",
		"I asked for help and something gave it. I don't always know what. I always say thank you.",
	},
	["cls.priest.victory.w06.017"] = {
		"Good work up front. You made my job almost boring.",
		"Well held, all of you. I barely had to lift a finger. Barely.",
		"That's how I like it: you hit things, I watch, nobody needs carrying.",
	},
	["cls.priest.victory.w06.018"] = {
		"If anyone charged in early, I saw it. So did my mana.",
		"Next time, wait for me before the heroics. My prayers aren't that fast.",
	},
	["cls.priest.victory.w06.019"] = {
		"Two tallies in my head: lives kept, lives ended. One more mark on the side I don't like.",
		"I mend far more than I end. I tell myself that, and I count to be sure.",
	},
	["cls.priest.victory.w06.020"] = {
		"And people say healers can't fight. People say a lot of things.",
		"Mending, fighting, whatever the moment needs. This one needed both.",
		"I'll add fighting to the list of things priests aren't supposed to be good at.",
	},
	["cls.priest.victory.w06.021"] = {
		"tucks the wand back into {g:his|her} belt with a satisfied little tap.",
		"blows across the tip of the wand, then catches {g:himself|herself} doing it and puts it away.",
	},
	["cls.priest.victory.w06.022"] = {
		"Fight, sit, drink, walk. The priest's whole calendar, most weeks.",
		"Now the dull part: sit, wait for the mana, pretend to be patient.",
		"No one ever paints this bit: a priest on the ground, sipping water, waiting.",
	},
	["cls.priest.victory.w06.023"] = {
		"May the Light judge you more kindly than I had time to.",
		"Go to the Light, if it will have you. If not, go somewhere quiet.",
	},
	["cls.priest.victory.w06.024"] = {
		"A quick look over myself: a bruise, a scrape, nothing a whisper won't fix.",
		"Scratches only. One short prayer and they'll be gone before I've walked ten paces.",
	},
	["cls.priest.victory.w06.025"] = {
		"Mind over muscle. It works more often than muscle would like.",
		"A few words, rightly said. That's all it ever takes, and all it ever costs.",
		"Words did that. Remember it the next time someone calls prayer idle.",
	},
	["cls.priest.victory.w06.026"] = {
		"Lie down and stay down. That's a kindness, whatever you think of it.",
		"There. Whatever held you up has let go. Sleep properly this time.",
		"Back to the earth with you, and this time let nobody call you out of it.",
	},
	["cls.priest.victory.w06.027"] = {
		"Home with you, to whichever pit coughed you up. May it be crowded.",
		"One less voice whispering bargains. The world is quieter for it.",
	},
	["cls.priest.victory.w06.028"] = {
		"Someone will wait for that one to come home. I hope it's no one I'll ever meet.",
		"A person, with a person's reasons. I'd have listened to them, if there'd been time.",
	},
	["cls.priest.victory.w06.029"] = {
		"I prayed and it went well. I try not to read too much into the order of those two.",
		"Did the prayer win that, or did I? I've stopped needing to know.",
	},
	["cls.priest.victory.w06.030"] = {
		"Gather in a moment, all of you. A short word over the group never hurt anyone.",
		"Before we move on, a moment's quiet. For us, and for what we left behind.",
	},
	["cls.priest.victory.w06.031"] = {
		"shakes the dust out of {g:his|her} sleeves and straightens the robe at the shoulders.",
		"smooths the front of the robe with both palms, like someone tidying up after a guest.",
		"tugs the robe back into order, then looks round for anything else that needs mending.",
	},
	["cls.priest.victory.w06.032"] = {
		"That nearly went the other way. I'll let it sink in before I stand up straight.",
		"I very nearly needed a priest myself. Ironic, considering.",
		"Too close. Next time I start praying sooner.",
	},
	["cls.priest.victory.w06.033"] = {
		"Well, that was educational. Let's never have that lesson again.",
		"I'll heal up and pretend that went exactly to plan.",
	},
	["cls.priest.victory.w06.034"] = {
		"Let me catch up with myself. Mana first, pride later.",
		"I'll take a minute. The next one can wait its turn, like everyone else.",
		"Sit, sip, and let the head clear. The road isn't going anywhere.",
	},
	["cls.priest.victory.w06.035"] = {
		"Whatever answers my prayers, it answered quickly. I'll mention that later, when it's quiet.",
		"Thanks owed. I'll pay them properly at the first quiet moment.",
		"Something listened. It always does, eventually. That's the whole of my faith, some days.",
	},
	["cls.priest.victory.w06.036"] = {
		"Mercy was on offer. You walked past it.",
		"I gave you every chance to leave. You spent them all.",
		"Next time, listen when a priest asks you nicely.",
	},
	["cls.priest.victory.w06.037"] = {
		"closes {g:his|her} eyes and stands quite still, letting the quiet after the fight settle over {g:him|her}.",
		"murmurs a single word of thanks, to no one in particular, and nods as if answered.",
		"stands motionless a moment, head bowed, as though listening to something far off.",
	},
	["cls.priest.buff.w08.001"] = {
		"Fortitude on my own bones for once. The long day ahead won't care who usually does the mending.",
		"A little more endurance laid on myself. Healers have to outlast everyone, or nobody lasts.",
	},
	["cls.priest.buff.w08.002"] = {
		"touches {g:his|her} own breastbone and speaks a short word of warding; for a moment {g:his|her} outline holds a faint pale edge.",
		"turns the ward inward with a small gesture toward {g:his|her} own chest, the way one buttons a coat before going out.",
	},
	["cls.priest.buff.w08.003"] = {
		"Shield on myself. Not generous, but a healer who can't be interrupted is worth two who can.",
		"A ward for me this time. Let them hammer on it while I get on with the real work.",
	},
	["cls.priest.heal.w08.001"] = {
		"My own turn for once. I always leave myself for last, and today last came early.",
		"Look at me, needing my own services. I'd send myself the bill, but I couldn't pay it.",
		"I tell everyone the same thing: don't get hit. Perhaps I should listen to me.",
	},
	["cls.priest.heal.w08.002"] = {
		"Mending my own hurt feels stranger than mending anyone else's, like overhearing my own name in a crowd.",
		"My hands know other people's wounds by heart. My own they handle like a stranger's parcel.",
	},
	["cls.priest.heal.w08.003"] = {
		"Hold on. Seeing to myself. One moment.",
		"Excuse me. Patching my own leak.",
		"A moment. The healer needs healing; it happens.",
	},
	["cls.priest.heal.w08.004"] = {
		"lays a palm flat against {g:his|her} own ribs and murmurs the words, eyes on the fight rather than the wound.",
		"presses a hand over {g:his|her} own hurt and says the words briskly, as one scolds someone who should know better.",
		"touches the wound once, quick and businesslike, and turns away before the glow has even faded.",
	},
	["cls.priest.heal.w08.005"] = {
		"If I fall, nobody gets mended. So: me first, this once, and no guilt about it.",
		"A dead healer heals no one. Selfish, maybe. Necessary, certainly.",
		"The others need me standing. Mending myself is only mending them a little in advance.",
	},
	["cls.priest.heal.w08.006"] = {
		"Light, it's me again. Same request, smaller patient.",
		"I ask the Light for others all day. Asking for myself, I almost whisper, and it answers just the same.",
		"For once the hands I mend are my own. The Light doesn't seem to mind whose they are.",
	},
	["cls.priest.heal.w08.007"] = {
		"Mended. You'll need more than that to stop a priest.",
		"Closed up already. Go on, try again.",
		"All that effort, and I undid it with a sentence.",
	},
	["cls.priest.heal.w08.008"] = {
		"Breath back in my chest. Now I can say the words properly again.",
		"Air all the way down at last. A prayer gasped is a prayer half lost.",
	},
	["cls.priest.heal.w08.009"] = {
		"It's easier to mend a stranger. My own hurt argues with me the whole way.",
		"Other people's pain is a task. Mine is a conversation, and it never lets me finish a sentence.",
		"Strange: I'm gentler with anyone's wound than with my own.",
	},
	["cls.priest.heal.w08.010"] = {
		"speaks the familiar words under {g:his|her} breath, and a faint glow gathers at the wound and sinks in.",
		"bows {g:his|her} head for a heartbeat over {g:his|her} own hurt, and the mending takes without fuss.",
	},
	["cls.priest.heal.w08.011"] = {
		"Mana spent on myself is mana I can't give someone else. Next time I'll stand further back.",
		"I paid for that with my own reserves. Lesson: the healer's best place is out of reach.",
	},
	["cls.priest.battle.w30.foe.001"] = {
		"Stronger than me, and it knows it. Then every word has to be the right one.",
		"It outweighs me in every way that counts but one. I'll lean on that one.",
		"Too much for me, probably. Probably isn't certainly.",
	},
	["cls.priest.battle.w30.foe.002"] = {
		"You're bigger trouble than I'm used to. I'll grow into it.",
		"Above my weight, then. Prayers don't weigh anything.",
	},
	["cls.priest.battle.w30.foe.003"] = {
		"takes the measure of a foe well beyond {g:him|her}, and starts anyway, quietly.",
		"goes very still at the sight of the foe, then sets {g:his|her} jaw and begins.",
	},
	["cls.priest.battle.w30.foe.004"] = {
		"You're small enough that I almost feel I should apologize first.",
		"I'd tell you to run, but you've made your choice.",
		"Little thing, you've picked the wrong robe to tug.",
	},
	["cls.priest.battle.w30.foe.005"] = {
		"This won't take much. Spend little, keep the rest for later.",
		"No need for anything fierce. A quick word, and done.",
	},
	["cls.priest.battle.w30.foe.006"] = {
		"looks down at the foe with something close to pity, and gets on with it.",
		"barely changes expression as the small foe comes on, like someone brushing crumbs off a sleeve.",
	},
	["cls.priest.battle.w30.foe.007"] = {
		"This is no ordinary foe. Everything I've learned, all of it, now.",
		"Tougher than the usual run. Stay sharp; take no word for granted.",
	},
	["cls.priest.battle.w30.foe.008"] = {
		"Oh, you're one of the important ones. Should I bow first?",
		"Look at you, all puffed up and dangerous. I'll be thorough.",
	},
	["cls.priest.battle.w30.foe.009"] = {
		"draws {g:himself|herself} up tall before the formidable foe, robe and all.",
		"settles into the long, careful focus of someone facing a foe well above the common run.",
	},
	["cls.priest.battle.w30.foe.010"] = {
		"{target}. Noted. Someone will want the name written down after.",
		"So you're {target}. I'll be brief.",
	},
	["cls.priest.battle.w30.foe.011"] = {
		"{target}, is it. A name means someone thought it worth naming.",
		"Even {target} started out small, once. Keep that in mind.",
	},
	["cls.priest.battle.w30.foe.012"] = {
		"{target}, hear me: this is the only warning I give.",
		"I name you, {target}, so the words know where to go.",
	},
	["cls.priest.battle.w30.foe.013"] = {
		"mouths the name {target} as if adding it to an inventory.",
		"eyes {target} the way one eyes a stain on a clean altar cloth.",
	},
	["cls.priest.battle.w30.foe.014"] = {
		"What is it, exactly? Doesn't matter yet. How it moves matters.",
		"Before anything else: how fast, how far, how hard. The rest can wait.",
	},
	["cls.priest.battle.w30.foe.015"] = {
		"You look like trouble. I'm told I attract it.",
		"Whatever you are, you're interrupting.",
		"Something tells me you won't be talked out of this.",
	},
	["cls.priest.battle.w30.foe.016"] = {
		"takes in the foe from head to foot in one slow pass, like a healer meeting a new patient.",
		"narrows {g:his|her} eyes at the foe, listing it like symptoms.",
	},
	["cls.priest.battle.w30.foe.017"] = {
		"Strange shape, strange gait. Unfamiliar things are only familiar ones I haven't met.",
		"Never seen one quite like it. That's fine. Everything was new once.",
	},
	["cls.priest.battle.w30.foe.018"] = {
		"Your mistake was coming within earshot of a priest.",
		"Close enough to hear me. That's close enough.",
		"Within reach of my voice. That's the only reach that matters.",
	},
	["cls.priest.battle.w30.foe.019"] = {
		"If there's anything in it that could be spared, I'd like to know. I won't, of course.",
		"Whatever it is, I'd sooner understand it than end it. No time for the first.",
	},
	["cls.priest.battle.w30.foe.020"] = {
		"touches two fingers to {g:his|her} brow, then points them at the foe.",
		"inclines {g:his|her} head toward the foe, the courtesy owed to anything about to be fought.",
	},
	["cls.priest.battle.w30.foe.021"] = {
		"I had other plans. They involved a chair.",
		"Fine. You have my attention, which is more than most sermons manage.",
		"Can this wait? No? Then let's be done with it.",
	},
	["cls.priest.battle.w30.foe.022"] = {
		"Quick or heavy? It's rarely both. Find out which.",
		"Quick ones close the distance fast. Heavy ones hit hard once they arrive. Which is this?",
	},
	["cls.priest.battle.w30.foe.023"] = {
		"I'd rather have met you at a sickbed. Easier to talk there.",
		"Anywhere else, you'd be a patient. Here you're a problem.",
	},
	["cls.priest.battle.w30.foe.024"] = {
		"steps squarely into the foe's path and stops there, as fixed as a doorpost.",
		"holds {g:his|her} ground with the stubbornness of someone who has outlasted long arguments.",
	},
	["cls.priest.battle.w30.foe.025"] = {
		"If it has a weak spot, it hides it well. Nothing hides everything.",
		"Every foe favors something: a side, a limb, a habit. Watch for it.",
		"Look for the limp, the flinch, the guarded side.",
	},
	["cls.priest.battle.w30.foe.026"] = {
		"One step more and you'll hear what I sound like when I'm cross.",
		"Mind your distance. I talk faster than you move.",
	},
	["cls.priest.battle.w30.foe.027"] = {
		"tilts {g:his|her} head at the foe, curious despite everything, before the first word comes.",
		"pauses for the length of a single thought, reading the foe, then begins.",
	},
	["cls.priest.battle.w30.foe.028"] = {
		"Whatever made it made me too, in the end. That's the hard part to remember right now.",
		"The world made this too. For now, I disagree with it.",
	},
	["cls.priest.battle.w30.foe.029"] = {
		"I don't bless things that come at me. House rule.",
		"No blessing for you. You came at me first.",
		"Blessings are for people who knock first.",
	},
	["cls.priest.battle.w30.foe.030"] = {
		"curls {g:his|her} cold fingers, opens them, and looks the foe in the face.",
		"flexes stiff fingers at {g:his|her} sides, as if limbering them before delicate work.",
	},
	["cls.priest.battle.w30.foe.031"] = {
		"Spend nothing on it until I know how it fights.",
		"Hold the first word back a moment. Let it show me something.",
	},
	["cls.priest.battle.w30.foe.032"] = {
		"What I serve was here long before you. It'll be here after.",
		"I answer to something patient. You're testing it.",
	},
	["cls.priest.battle.w30.foe.033"] = {
		"regards the foe the way a temple cook regards a sack of potatoes: a lot of work, none of it optional.",
		"looks the foe over like a scribe looking over a page of bad handwriting.",
	},
	["cls.priest.battle.w30.foe.034"] = {
		"Nobody will grieve this one. Or somebody will. I won't find out.",
		"The thought of who might miss it comes, and I let it go.",
	},
	["cls.priest.battle.w30.foe.035"] = {
		"You had every chance to leave me alone. I counted them.",
		"I was in a perfectly decent mood, you know.",
		"I gave you room to leave. You didn't take it.",
	},
	["cls.priest.battle.w30.foe.036"] = {
		"starts reciting in an even, unremarkable tone, as if reading out a list of chores.",
		"speaks the opening words of a rite meant for exactly this, steady and unadorned.",
	},
	["cls.priest.battle.w30.foe.037"] = {
		"Of everything it could have met, it met me. Unlucky.",
		"Bad choice of foe. Not mine; its.",
	},
	["cls.priest.battle.w30.foe.038"] = {
		"I'll make it quick if I can. That's the only kindness on offer.",
		"Quick, if I can manage it. I don't care for long endings.",
	},
	["cls.priest.battle.w30.foe.039"] = {
		"keeps both eyes on the foe and one ear on everything around it.",
		"takes a half-step sideways, keeping the foe in front and nothing behind.",
	},
	["cls.priest.battle.w30.foe.040"] = {
		"Ugly. Then again, the sick rarely look their best, and I help them anyway.",
		"Not the worst-looking thing I'll face. Maybe not the worst-smelling either.",
	},
	["cls.priest.battle.w30.foe.041"] = {
		"Stand there and be weighed.",
		"Let's see what you're made of. I'll be honest about the answer.",
	},
	["cls.priest.battle.w30.foe.042"] = {
		"brings both hands together at the chest, then parts them toward the foe as the power wakes.",
		"shifts {g:his|her} weight forward and lets the first syllable go.",
	},
	["cls.priest.battle.w30.foe.043"] = {
		"The first moment always lies. It looks bigger than it is, or smaller. Wait for the second.",
		"Don't trust the first look. Fear draws everything a size too large.",
	},
	["cls.priest.battle.w30.foe.044"] = {
		"You have the look of something that never sat through a sermon.",
		"Clearly no priest ever scolded you. Let me make up for it.",
	},
	["cls.priest.battle.w30.foe.045"] = {
		"looks at the foe for a long moment, lips pressed thin, then lets the moment go.",
		"regards the foe with a tired, almost apologetic look, as if collecting a debt {g:he|she} never wanted.",
	},
	["cls.priest.battle.w30.foe.046"] = {
		"However it hits, it can't hit harder than some news a priest has to deliver.",
		"It can't be worse than bringing someone bad news. Nothing is.",
	},
	["cls.priest.battle.w30.foe.047"] = {
		"Up close, then. Good. I want you to hear every word.",
		"Near enough to touch. You'll regret the nearness.",
	},
	["cls.priest.battle.w30.foe.048"] = {
		"raises an eyebrow at the foe, the look reserved for latecomers to a service.",
		"gives the foe a long-suffering look, as though it had tracked mud across a temple floor.",
	},
	["cls.priest.battle.w30.foe.049"] = {
		"Watch what it does when it's struck. That tells me what comes next.",
		"The first blow it takes will teach me more than any look.",
	},
	["cls.priest.battle.w30.foe.050"] = {
		"Only one side of this walks off. I mean it to be mine.",
		"Somebody will need mending after this. I'd rather it weren't me.",
	},
	["cls.priest.battle.w30.foe.051"] = {
		"Stand your ground if you like. I'll stand mine, and mine has prayers under it.",
		"Plant your feet. Mine are already planted.",
	},
	["cls.priest.battle.w30.foe.052"] = {
		"Is it angry, or only doing what it was made for? The difference never changes the next moment.",
		"Fury or purpose, it comes on just the same.",
	},
	["cls.priest.battle.w30.foe.053"] = {
		"goes still the way a candle flame does when a door closes, then moves.",
		"stills completely for an instant, like a candle in a quiet room, and then the words begin.",
	},
	["cls.priest.battle.w30.foe.054"] = {
		"Do you know how hard it is to get stains out of cloth?",
		"Mind the robe. It's the only clean one I have.",
	},
	["cls.priest.battle.w30.foe.055"] = {
		"I'll remember this one afterward. I remember every one of them, whether I want to or not.",
		"This one goes on the long list I keep without meaning to.",
	},
	["cls.priest.battle.w30.foe.056"] = {
		"meets the foe's advance without stepping back, chin up, words already rising.",
		"lifts {g:his|her} chin at the foe as if daring it to try.",
	},
	["cls.priest.battle.w30.foe.057"] = {
		"Hear me well. I'll only say this the once.",
		"Listen. A priest's voice carries further than you'd expect.",
	},
	["cls.priest.battle.w30.foe.058"] = {
		"No one ever told it priests bite back. The lesson's free.",
		"It's about to learn that a soft voice and a soft target are different things.",
	},
	["cls.priest.battle.w30.foe.059"] = {
		"watches where the foe puts its weight, never where it looks.",
		"fixes on the nearest edge of the foe, claw or blade or fist, and keeps it in view.",
	},
	["cls.priest.battle.w30.foe.060"] = {
		"Everything that moves can be brought low. I carry the means.",
		"Nothing stands forever. I'm here to hurry this along.",
	},
	["cls.priest.battle.w30.foe.061"] = {
		"Maybe it's only frightened. Frightened things fight hardest.",
		"Perhaps it's only scared. Care, then, and speed.",
	},
	["cls.priest.battle.w30.foe.062"] = {
		"says nothing at first, only looks, memorizing the foe.",
		"looks at the foe without a word, with the quiet look of someone who knows how things end.",
	},
	["cls.priest.battle.w30.foe.063"] = {
		"Fine. But I'm not mending you after. Not after this.",
		"Don't expect a healer's sympathy. You've used up your share.",
	},
	["cls.priest.battle.w30.foe.064"] = {
		"Find where it's thin. Everything has a place where it's thin.",
		"Every foe has a seam somewhere. Look for the seam.",
	},
	["cls.priest.battle.w30.foe.065"] = {
		"considers the foe with the faint frown of someone handed an unexpected task.",
		"purses {g:his|her} lips at the foe, as if it had arrived without an appointment.",
	},
	["cls.priest.battle.w30.foe.066"] = {
		"I wish you'd been something I could help.",
		"Some days I get to help things like you. Not this time.",
	},
	["cls.priest.battle.w30.foe.067"] = {
		"Plain eyes. What it is, not what it might be.",
		"Name what it is, if only in my head. Things shrink once they're named.",
	},
	["cls.priest.battle.w30.foe.068"] = {
		"turns side-on to the foe, offering it as narrow a target as possible.",
		"shifts to face the foe edge-on, thin as a door left ajar.",
		"angles {g:his|her} body out of the foe's line, robe drawn close.",
	},
	["cls.priest.battle.w30.foe.069"] = {
		"Do you have a name? I like to know who I'm scolding.",
		"Introductions later. Scolding first.",
		"I'd ask your name, but you don't seem the talkative sort.",
	},
	["cls.priest.battle.w30.foe.070"] = {
		"Where did it come from? Wrong question. Where it's going is the right one.",
		"Forget why it's here. Watch what it does next.",
		"Its reasons are its own business. Its next move is mine.",
	},
	["cls.priest.battle.w30.foe.071"] = {
		"lets one long look rest on the foe, the sort usually kept for a hard decision, then begins.",
		"presses {g:his|her} lips together and nods once to the foe, as if agreeing to an unpleasant errand.",
		"gives the foe a slight bow of the head, entirely without warmth.",
	},
	["cls.priest.battle.w30.foe.072"] = {
		"You came all this way for a priest. Poor planning.",
		"Wrong door, friend. This one bites.",
		"Bad luck, finding me. I don't run, and I don't tire quickly.",
	},
	["cls.priest.battle.w30.foe.073"] = {
		"Whatever happens, I'll have seen this through properly. That counts for something.",
		"If this goes badly, let it at least go cleanly.",
		"Win or not, no sloppiness. Sloppiness is what kills patients.",
	},
	["cls.priest.battle.w30.foe.074"] = {
		"tucks a loose cord of the robe out of the way, then looks up at the foe.",
		"looks up from whatever had held {g:his|her} attention, plainly put out by the interruption.",
	},
	["cls.priest.battle.w30.foe.075"] = {
		"Whatever answers me when I pray, it's listening now. So are you.",
		"There's something behind my words older than you and me together.",
		"Whatever it looks like, I don't fight without company.",
	},
	["cls.priest.battle.w30.foe.076"] = {
		"Weigh it before spending anything: is this a foe for one word, or for twenty?",
		"One word or twenty? Read it right and I keep something in reserve.",
		"Guess the length of this before it starts. Guess wrong and I pay for it.",
	},
	["cls.priest.battle.w30.foe.077"] = {
		"speaks low to the foe, the words coming quicker and harder with each one.",
		"begins with a murmur that sharpens, word by word, into something like a blade.",
		"starts softly and lets the voice harden by the third word.",
	},
	["cls.priest.battle.w30.foe.078"] = {
		"Whatever you are, I hope something better waits for you after this.",
		"I hope wherever you go next is kinder than here.",
	},
	["cls.priest.battle.w30.foe.079"] = {
		"Funny. It doesn't look impressed by the robe either.",
		"Nobody is impressed by a priest at first sight. It makes the second sight more fun.",
	},
	["cls.priest.battle.w30.foe.080"] = {
		"steps up to meet the foe as unhurried as someone approaching a lectern.",
		"moves toward the foe at an even pace, neither eager nor reluctant.",
	},
	["cls.priest.battle.w30.kind.001"] = {
		"Those bones belonged to someone. I mean to give them back.",
		"Whoever you were, your name isn't owed to the thing holding you up.",
		"Someone stood at your graveside once. I'm here on their behalf.",
	},
	["cls.priest.battle.w30.kind.002"] = {
		"The holy takes to the dead like fire to dry straw. Good.",
		"Of everything I fight, this is what my words were shaped for.",
		"No guessing with this one. Radiance and the dead have an old quarrel, and I know my side of it.",
	},
	["cls.priest.battle.w30.kind.003"] = {
		"gives the hollow face a small nod, the kind offered at a burial.",
		"studies the creature as one reads a weathered grave marker, looking for a name that has worn away.",
	},
	["cls.priest.battle.w30.kind.004"] = {
		"Up and about? Somebody ought to have a word with whoever keeps doing this.",
		"You smell like a crypt someone forgot to close. I'll close it.",
		"Nobody sent for you. Go back where they left you.",
	},
	["cls.priest.battle.w30.kind.005"] = {
		"It may have been a farmer once. It may have prayed, too. That changes nothing I do next.",
		"Maybe there's nobody left inside to forgive. Simpler, if so. And worse.",
	},
	["cls.priest.battle.w30.kind.006"] = {
		"I've a word for things that won't stay buried. Listen closely.",
		"Hear this, dead thing: the holy remembers you, even if you've forgotten who you were.",
	},
	["cls.priest.battle.w30.kind.007"] = {
		"plants {g:his|her} feet and fixes the dead thing with a look of plain patience.",
		"squares up to the walking corpse without a flicker of surprise, as if this were a chore {g:he|she} knows well.",
	},
	["cls.priest.battle.w30.kind.008"] = {
		"Keep still. This is the nearest thing to a funeral you'll get.",
		"I'll say the words nobody said over you. They come with fire, I'm afraid.",
	},
	["cls.priest.battle.w30.kind.009"] = {
		"The plague took Lordaeron's people and left this. I didn't choose the cleanup, but here I am.",
		"Somebody's neighbor, once. Now just a task left over from an old catastrophe.",
		"Leftovers of the plague. I'll tidy up what I can.",
	},
	["cls.priest.battle.w30.kind.010"] = {
		"Whoever called you up owes me an apology. You'll do in the meantime.",
		"You stink of sulfur and promises. I've no use for either.",
		"I don't haggle with your kind. Keep the offer.",
	},
	["cls.priest.battle.w30.kind.011"] = {
		"Don't hold its gaze too long. Demons like an audience.",
		"It wants me rattled before it wants me hurt. Deny it the first, and the second gets harder.",
		"Keep the mind shut tight. These things go looking for a door.",
	},
	["cls.priest.battle.w30.kind.012"] = {
		"speaks to the demon in a flat, steady voice, the way one reads out a verdict.",
		"answers the demon's leer with a level stare and a single clipped word.",
		"wrinkles {g:his|her} nose at the demon, as at a pail of spoiled milk.",
	},
	["cls.priest.battle.w30.kind.013"] = {
		"You're made of spite. I'm made of patience and a few sharp words. Let's compare.",
		"Burn your own way, demon. Mine is a cleaner fire.",
	},
	["cls.priest.battle.w30.kind.014"] = {
		"Some warlock may miss this one. I won't be sending condolences.",
		"No pity for it. I looked, the way I look at everything. Nothing there to pity.",
	},
	["cls.priest.battle.w30.kind.015"] = {
		"You were never invited into this world. Consider yourself turned away at the threshold.",
		"Nothing here belongs to you. Not the ground, not the air, not me.",
	},
	["cls.priest.battle.w30.kind.016"] = {
		"Nothing personal. I'd mend you after, if you'd let me.",
		"You don't know what a priest is, do you? Lucky you.",
		"No grudge here. Only bad timing.",
	},
	["cls.priest.battle.w30.kind.017"] = {
		"A beast has no doubts for me to work on. Only teeth or claws, and the will behind them.",
		"It doesn't care what I believe. Strangely restful.",
	},
	["cls.priest.battle.w30.kind.018"] = {
		"watches the animal's shoulders, not its face: the lunge starts there.",
		"keeps {g:his|her} voice low and even, as one would with a spooked horse, and does not lower {g:his|her} hands.",
	},
	["cls.priest.battle.w30.kind.019"] = {
		"Priests get asked to bless livestock. You aren't livestock, and this isn't that.",
		"Sit. Stay. No? I didn't think so.",
	},
	["cls.priest.battle.w30.kind.020"] = {
		"Hungry, cornered or just bad-tempered. I'll never know which, and it won't matter.",
		"It's only doing what animals do. So am I, I suppose.",
	},
	["cls.priest.battle.w30.kind.021"] = {
		"A thinking foe. Good. Thoughts can be reached.",
		"You use that head for thinking as well as hitting. I'll start there.",
		"Whatever you're turning over in there, I can touch it from here.",
	},
	["cls.priest.battle.w30.kind.022"] = {
		"Hands first, then eyes. People announce what they mean to do, if you know how to listen.",
		"Shoulders tight, weight on the back foot. Ready to bolt, or ready to lunge.",
		"Read how they stand. People always say more than they mean to.",
	},
	["cls.priest.battle.w30.kind.023"] = {
		"regards the attacker with the mild disappointment of someone whose good advice went ignored.",
		"clicks {g:his|her} tongue like a teacher seeing an old mistake made fresh.",
	},
	["cls.priest.battle.w30.kind.024"] = {
		"You picked a fight with someone who knows exactly where a body gives out.",
		"I've studied every way a person comes apart. Mostly to prevent it.",
	},
	["cls.priest.battle.w30.kind.025"] = {
		"Someone taught this one to fight. Someone may have taught them to pray, too.",
		"Hands like mine, more or less. Put to other uses.",
		"A face like any face that ever asked me for help. Hard to forget, harder to act on.",
	},
	["cls.priest.battle.w30.kind.026"] = {
		"Whatever you're paid, it isn't enough for this.",
		"Go back to whoever sent you and tell them the answer was no.",
		"If it's my purse you're after, it holds candle ends and a spoon.",
	},
	["cls.priest.battle.w30.kind.027"] = {
		"holds the attacker's gaze, as if listening for the thought behind it.",
		"looks past the raised fist to the face above it, searching it the way one searches a page.",
	},
	["cls.priest.battle.w30.kind.028"] = {
		"No mind I can reach, or none shaped like mine. Then I go straight at what holds it together.",
		"Stone, water, flame or air: none of it argues back. Simpler words, then.",
	},
	["cls.priest.battle.w30.kind.029"] = {
		"I don't know what you pray to. Probably yourself.",
		"Nobody ever taught me a rite for walking rubble. I'll make one up.",
	},
	["cls.priest.battle.w30.kind.030"] = {
		"squints at the churning shape, seeking the knot that keeps it whole.",
		"draws back half a pace from the elemental's reach and begins to speak, low and fast.",
	},
	["cls.priest.battle.w30.kind.031"] = {
		"Older than any temple, this stuff. Older than prayer. It can still be undone.",
		"The world's raw matter, risen up to quarrel with me. I'll ask it to settle.",
	},
	["cls.priest.battle.w30.kind.032"] = {
		"Burn, freeze, crush, whatever you do. I'll still be talking.",
		"All force and no doubt. I know where to push on a thing like that.",
	},
	["cls.priest.battle.w30.kind.033"] = {
		"I'll need to raise my voice. You're a long way up.",
		"From down here you're mostly knees. Knees it is.",
		"Big. Fine. Big things fall loudly.",
	},
	["cls.priest.battle.w30.kind.034"] = {
		"Size isn't strength of mind. It only feels that way, this close.",
		"It could step on me and barely notice. I'll make sure it notices.",
	},
	["cls.priest.battle.w30.kind.035"] = {
		"tilts {g:his|her} head back to meet the giant's eyes, and does not step away.",
		"plants {g:himself|herself} before the giant with the stubbornness of a nail in a beam.",
	},
	["cls.priest.battle.w30.kind.036"] = {
		"Scales or no scales, you'll hear this.",
		"Hard hide. Words don't care about hide.",
		"Dragon blood or not, you'll bend to a word.",
	},
	["cls.priest.battle.w30.kind.037"] = {
		"Dragonkin remember things older than any vow I've taken. That won't save it.",
		"Clever eyes. This one thinks. Good: thinking things can be shaken.",
	},
	["cls.priest.battle.w30.kind.038"] = {
		"meets the dragonkin's stare without blinking and starts the first word.",
		"raises one hand against the creature's glare, as though refusing a toll at a gate.",
	},
	["cls.priest.battle.w30.kind.039"] = {
		"No mind to frighten, no fear to work on. Just gears and bad intentions.",
		"Can't scare a machine. Can't pity one either, which helps.",
		"Gears don't flinch. Then I won't wait for a flinch.",
	},
	["cls.priest.battle.w30.kind.040"] = {
		"I'd pray for you, but I'd need to know which tinker to address.",
		"There's no blessing for oiling hinges. I checked.",
	},
	["cls.priest.battle.w30.kind.041"] = {
		"eyes the clanking contraption with the patience of someone about to take apart a stubborn lock.",
		"studies the machine flatly, as though it were a cart that refused to start.",
	},
	["cls.priest.battle.w30.kind.042"] = {
		"Nothing in there to reach. Then it's plain work: radiance on metal until a joint gives.",
		"Words that wound a mind are wasted here. Keep them for something that has one.",
	},
	["cls.priest.battle.w30.mercy.001"] = {
		"Drop it and walk. I mean that. I won't follow.",
		"Put it down, and nobody need ever know you raised it.",
	},
	["cls.priest.battle.w30.mercy.002"] = {
		"I offered. I'll keep offering, right up until the last word. It's the one thing I won't stop doing.",
		"The offer stays open the whole fight. Most never notice it was there.",
	},
	["cls.priest.battle.w30.mercy.003"] = {
		"holds out one empty hand, palm up, an offer the foe does not take.",
		"extends a hand, palm up and empty, and waits one beat for an answer that does not come.",
	},
	["cls.priest.battle.w30.mercy.004"] = {
		"If you understood words, I'd tell you to go. You don't, so the first blow will say it, softly.",
		"It can't hear mercy in a voice. I'll put it in the first blow instead: light, a warning.",
		"No words you'd understand. The first blow will be gentle.",
	},
	["cls.priest.battle.w30.mercy.005"] = {
		"Shoo. Go on. Nobody needs to get hurt over this patch of ground.",
		"Off with you. This isn't worth it for either of us.",
	},
	["cls.priest.battle.w30.mercy.006"] = {
		"Mercy offered and refused still counts. I keep a tally only I know about.",
		"Refused. It usually is. I'll offer it to the next one too.",
	},
	["cls.priest.battle.w30.mercy.007"] = {
		"Last chance, and I mean the word 'last' kindly.",
		"This is the last moment that costs you nothing.",
	},
	["cls.priest.battle.w30.mercy.008"] = {
		"It didn't take the mercy. Fine. It doesn't get to take the calm either.",
		"Mercy refused. That doesn't hand it my temper.",
	},
	["cls.priest.battle.w30.mercy.009"] = {
		"Whoever sent you isn't here. You could just go back and say you lost me.",
		"Tell them you couldn't find me. I'll back up the story.",
	},
	["cls.priest.battle.w30.mercy.010"] = {
		"I'll keep the gentlest words in reserve. If it turns away even for a second, they're its.",
		"If it hesitates, I hesitate. That's the bargain I make with every fight.",
	},
	["cls.priest.battle.w30.mercy.011"] = {
		"waits the space of a word for the foe to think better of it, and the foe does not.",
		"gives the foe a moment to reconsider, and watches the moment go to waste.",
	},
	["cls.priest.battle.w30.mercy.012"] = {
		"I'm offering mercy. It's very good mercy. Hardly used.",
		"Mercy, going cheap. No takers? Pity.",
	},
	["cls.priest.battle.w30.mercy.013"] = {
		"Somebody raised you. Somebody will wonder. I can't help that.",
		"You'll have a home somewhere. I'm sorry for whoever's waiting.",
	},
	["cls.priest.battle.w30.mercy.014"] = {
		"I looked for some mercy to offer you. There was none in stock.",
		"No offer for you. Some things one doesn't bargain with.",
	},
	["cls.priest.battle.w30.mercy.015"] = {
		"Quick, if I can manage it. That's the only mercy left once the fighting starts.",
		"If it can't be spared, it can at least be spared a long fight.",
	},
	["cls.priest.battle.w30.mercy.016"] = {
		"says, quite gently, 'You can still go,' and lifts a hand when nothing changes.",
		"offers the foe a quiet way out, aloud, and gets no answer.",
	},
	["cls.priest.battle.w30.mercy.017"] = {
		"Mercy is easy beforehand and in the stories. In the first second it's a muscle, and it's tired.",
		"Mercy is cheap in the books. Here it costs a moment I may not have.",
	},
	["cls.priest.battle.w30.mercy.018"] = {
		"I'll take your surrender at any point. Shout it. I'm listening.",
		"Yield whenever you like. My ears stay open the whole time.",
	},
	["cls.priest.battle.w30.mercy.019"] = {
		"They never take it. I keep offering anyway, mostly so I stay the kind of person who does.",
		"The offer is for me as much as the foe. I need to have asked.",
	},
	["cls.priest.battle.w30.mercy.020"] = {
		"You're outmatched and we both know it. Leave, and I'll pretend this never started.",
		"Go home. Honestly. This isn't a fight worth your trouble.",
	},
	["cls.priest.battle.w30.mercy.021"] = {
		"No room for mercy against something this strong. It would only be fear in a nicer robe.",
		"Anything I'd call mercy right now would really be hesitation. Can't afford it, not against this one.",
		"Mercy here would just be fear in disguise.",
	},
	["cls.priest.battle.w30.mercy.022"] = {
		"lowers {g:his|her} hand an inch, offering the foe a chance to lower theirs, and raises it when the chance goes unclaimed.",
		"makes a small downward gesture, an invitation to stand down, and receives a charge in reply.",
		"lowers {g:his|her} hand a little, inviting the foe to do the same.",
	},
	["cls.priest.battle.w30.mercy.023"] = {
		"The teachers say a priest should offer peace before anything. They never say how fast.",
		"Offer peace first, the temple teaches. I did. It was a very quick offer.",
	},
	["cls.priest.battle.w30.mercy.024"] = {
		"I'd rather bandage you than bury you. Help me out here.",
		"I'd much prefer to be setting your arm. You're making that hard.",
	},
	["cls.priest.battle.w30.mercy.025"] = {
		"I never open with the worst I have. Something should be left for it to turn back from.",
		"Start mild. Leave it a reason to stop.",
		"The opening blow is always my gentlest. Room to back away, for both of us.",
	},
	["cls.priest.battle.w30.mercy.026"] = {
		"Are you sure? I'm not asking to sound brave. I really want to know.",
		"Last time I'll ask, and I'm asking sincerely: is this truly what you want?",
	},
	["cls.priest.battle.w30.mercy.027"] = {
		"Mercy runs on a short sandglass at the start of every fight. It's nearly empty.",
		"There's a window where sparing it is still possible. I can feel it closing.",
	},
	["cls.priest.battle.w30.nerve.001"] = {
		"Unclench the jaw. Words come out crooked through locked teeth.",
		"Teeth apart, tongue loose. A prayer said through a clamped jaw comes out as a growl.",
		"Jaw loose first. The rest of me follows the jaw.",
	},
	["cls.priest.battle.w30.nerve.002"] = {
		"opens {g:his|her} fist finger by finger, deliberately, before lifting the hand.",
		"uncurls a fist that had closed on its own and lays the palm flat on the air.",
		"notices {g:his|her} own clenched fist, and patiently undoes it.",
	},
	["cls.priest.battle.w30.nerve.003"] = {
		"Talk to it the way I'd talk to a fevered child: low, slow, as though nothing could surprise me.",
		"Sickroom voice. Low and level. It works on frightened patients; it can work on me.",
		"The bedside voice, even inside my own head.",
	},
	["cls.priest.battle.w30.nerve.004"] = {
		"I am entirely serene. The face is serene too; it simply hides it well.",
		"Don't mind the expression. That's composure. It takes practice.",
	},
	["cls.priest.battle.w30.nerve.005"] = {
		"Three things I can name: the ground under me, the weight in my hand, the word I'll say first. Good. Begin.",
		"Name what's real. Feet. Hand. First word. Then speak it.",
	},
	["cls.priest.battle.w30.nerve.006"] = {
		"lets {g:his|her} shoulders fall from where they had crept up toward {g:his|her} ears.",
		"lowers {g:his|her} hunched shoulders by a deliberate inch.",
	},
	["cls.priest.battle.w30.nerve.007"] = {
		"Calm isn't a feeling. It's a decision I make every few seconds, over and over.",
		"Nobody is born calm. I chose it once and I keep re-choosing it.",
		"Calm, decided. Decided twice. Decided thrice.",
	},
	["cls.priest.battle.w30.nerve.008"] = {
		"Quietly, now. Nothing here needs shouting.",
		"No need to raise voices. Either of ours.",
	},
	["cls.priest.battle.w30.nerve.009"] = {
		"Let the first word come from the bottom of the voice, not the top. The top is where fear lives.",
		"Pitch it low. Fear sings high; I won't harmonize.",
	},
	["cls.priest.battle.w30.nerve.010"] = {
		"smooths the front of the robe once, as if presenting {g:himself|herself} at a door, and turns to the foe.",
		"straightens the robe with one tug, composed as an arriving guest, and faces the threat.",
		"tugs the robe straight and turns, composed, to the foe.",
	},
	["cls.priest.battle.w30.nerve.011"] = {
		"The knees want to lock. Locked knees fold. Bend them a little and give the fear somewhere to go.",
		"Soft knees. Fear stiffens the legs first; I won't hand it that.",
	},
	["cls.priest.battle.w30.nerve.012"] = {
		"There it is, the small voice that wants to be somewhere else. I hear you. Sit down.",
		"The part of me that wants to leave has spoken. Noted. Overruled.",
		"Fear, raising its hand at the back of the room. Later.",
	},
	["cls.priest.battle.w30.nerve.013"] = {
		"If my voice wobbles, that's an accent. Ignore it.",
		"Any trembling you hear is purely theological.",
	},
	["cls.priest.battle.w30.nerve.014"] = {
		"takes half a step back before {g:he|she} can stop it, then plants the foot and wins the half step back.",
		"flinches, small and honest, and then holds the ground the flinch tried to give away.",
		"yields half a step, then reclaims it.",
	},
	["cls.priest.battle.w30.nerve.015"] = {
		"Afraid. Good. Afraid people keep their distance, and distance is where I'm useful.",
		"Fear wants me three steps back. For once fear and good sense agree.",
	},
	["cls.priest.battle.w30.nerve.016"] = {
		"I always talk too much when I'm frightened. Keep it to one word, then. One good one.",
		"Fear makes me chatty. Save the chatter; spend the one word that matters.",
	},
	["cls.priest.battle.w30.nerve.017"] = {
		"goes very still, the stillness of someone deciding not to run.",
		"stands rooted to the spot, all of the running kept on the inside.",
	},
	["cls.priest.battle.w30.nerve.018"] = {
		"Heart going like a bell rope. Let it. It isn't the one saying the words.",
		"My chest is loud. My voice will be louder.",
	},
	["cls.priest.battle.w30.nerve.019"] = {
		"Nothing left in me to race or quicken. And still the old fear finds a way in.",
		"Dead, and frightened all the same. Fear outlived the rest of me, it seems.",
	},
	["cls.priest.battle.w30.nerve.020"] = {
		"I'm not backing away. I'm finding a better angle.",
		"This isn't retreat. This is the healer's preferred distance.",
		"Two steps back is a perfectly respectable place to start.",
	},
	["cls.priest.battle.w30.nerve.021"] = {
		"Allow one flinch. Spend it now, at the start, and there's none left for later.",
		"Flinch first and be done with it. The rest of the fight comes flinch-free.",
	},
	["cls.priest.battle.w30.nerve.022"] = {
		"presses {g:his|her} lips into a thin line and holds them there until the first word is ready.",
		"tightens {g:his|her} mouth into a level line, holding back everything but the first word.",
		"sets {g:his|her} mouth in a flat, patient line.",
	},
	["cls.priest.battle.w30.nerve.023"] = {
		"I waited for it to change its mind. It didn't. So I change mine.",
		"I gave it the moment. It used the moment to come closer. That settles it.",
	},
	["cls.priest.battle.w30.nerve.024"] = {
		"holds {g:his|her} raised hand back for a beat longer than wisdom allows, then lets the word go.",
		"hesitates with the word half formed, and then, quietly, finishes it.",
	},
	["cls.priest.battle.w30.nerve.025"] = {
		"Somewhere between the first step it takes and the second, I stop being a healer. I hate how short that distance is.",
		"One step: I mend. Next step: I don't. The border's narrower than anyone warns.",
		"Healer, then not. One step apart.",
	},
	["cls.priest.battle.w30.nerve.026"] = {
		"I didn't want this. You've made sure I'll do it properly anyway.",
		"Not my choice. My aim, though, is entirely my own.",
	},
	["cls.priest.battle.w30.nerve.027"] = {
		"The reluctance doesn't go away. It just steps aside and watches, the way it always does.",
		"Unwilling, and doing it. That's most of what courage has looked like, for me.",
	},
	["cls.priest.battle.w30.nerve.028"] = {
		"closes {g:his|her} eyes for the space of one word, opens them, and the reluctance has left {g:his|her} face.",
		"blinks once, slowly, and when the eyes open the softness has been put away.",
	},
	["cls.priest.battle.w30.nerve.029"] = {
		"Funny how the gentlest people in a temple tend to have the steadiest aim. Nobody ever asks why.",
		"The mildest acolytes make the coldest shots. I wondered about that once.",
	},
	["cls.priest.battle.w30.nerve.030"] = {
		"I once took the hesitation for weakness. Now I think it's the last honest thing before the fight.",
		"That pause before the first word isn't weakness. It's where the conscience gets its say.",
		"Let the pause happen. It's short, and it's the best of me.",
	},
	["cls.priest.battle.w30.nerve.031"] = {
		"I'll hate this later. Right now I'll just do it well.",
		"Regret can wait its turn. Good work comes first.",
	},
	["cls.priest.battle.w30.nerve.032"] = {
		"Something in me sits up when the fight starts. It's the part I pray about most.",
		"There it is, waking. Eager. I'll feed it exactly what this needs and not a crumb more.",
		"The quiet half of me never sleeps through a fight.",
	},
	["cls.priest.battle.w30.nerve.033"] = {
		"It isn't my fear that worries me. It's how little of it the darker half feels.",
		"The dark half isn't afraid at all. That is precisely what frightens me about it.",
	},
	["cls.priest.battle.w30.nerve.034"] = {
		"looks, for an instant, a little too pleased by the foe's approach, and then sobers.",
		"wears, briefly, an expression with nothing gentle in it.",
	},
	["cls.priest.battle.w30.nerve.035"] = {
		"Careful. The shadow arts are hungriest in the first seconds, before anything has been decided.",
		"The darker words crowd to the front of my mouth. Let them queue.",
	},
	["cls.priest.battle.w30.nerve.036"] = {
		"Fair warning: in my own head I'm the patient one. The other half isn't.",
		"There are two of me in here, and you've woken the rude one.",
	},
	["cls.priest.battle.w30.nerve.037"] = {
		"It's a pleasure, using it. I've learned to say that to myself plainly, so it can't sneak up on me.",
		"I'll admit it here, where nobody hears: some part of me relishes this.",
	},
	["cls.priest.battle.w30.nerve.038"] = {
		"lets something cooler slide into {g:his|her} eyes, the way a door is drawn shut on a warm room.",
		"shows, for a moment, a coldness in the eyes that no sickroom ever sees.",
	},
	["cls.priest.battle.w30.nerve.039"] = {
		"A blow made of nothing but will. I've struck it often and it still unsettles me how little it weighs.",
		"Striking with the mind feels like nothing at all. That's what unsettles me.",
	},
	["cls.priest.battle.w30.nerve.040"] = {
		"There's a bandage waiting to be rolled and a kettle that wants watching, somewhere. I'd give a lot to be there.",
		"I could be sorting herbs. I could be rolling linen. Instead, this.",
	},
	["cls.priest.battle.w30.nerve.041"] = {
		"I had a whole quiet day of splinters and sore throats planned.",
		"This was meant to be a day of headaches and stubbed toes. Other people's.",
	},
	["cls.priest.battle.w30.nerve.042"] = {
		"These hands learned to set bones first. Everything else they do is a second language.",
		"Mending is my first language. Fighting I speak haltingly, and only when made to.",
	},
	["cls.priest.battle.w30.nerve.043"] = {
		"moves {g:his|her} lips around a handful of words, worn smooth by use, that nobody else is meant to hear.",
		"says a short private word to no one in particular, the way some people knock on wood.",
		"murmurs a few worn words meant for no one else.",
	},
	["cls.priest.battle.w30.nerve.044"] = {
		"Not for victory. Just this: let me not enjoy it.",
		"One small request, said very quietly: keep me from liking this.",
	},
	["cls.priest.battle.w30.nerve.045"] = {
		"Whatever listens: aim, please. I'll handle the nerve.",
		"To whatever answers me: lend me the aim. The nerve I'll find myself.",
	},
	["cls.priest.battle.w30.nerve.046"] = {
		"Be with me now. Quarrel with me later.",
		"Stay close, whatever you are. Our argument can keep until this is done.",
	},
	["cls.priest.battle.w30.nerve.047"] = {
		"No grand prayer. There's no room for one. Just the word I always say, said once more.",
		"The short prayer, the one that fits between two steps.",
		"There's a prayer short enough to say while dodging. The long ones were never meant for fights.",
	},
	["cls.priest.battle.w30.nerve.048"] = {
		"touches two fingers to {g:his|her} lips, then to {g:his|her} brow, a small private gesture before the first word.",
		"presses a thumb briefly to the middle of {g:his|her} forehead, as if pinning a thought in place.",
		"touches {g:his|her} lips, then {g:his|her} brow, and lets the hand fall.",
	},
	["cls.priest.battle.w30.nerve.049"] = {
		"Every word I say in a fight is half a prayer, whether I mean it or not. Make this one mean it.",
		"In a fight my words always come out sounding like prayers. Let this one actually be one.",
		"Half a prayer, every word. Make this one whole.",
	},
	["cls.priest.battle.w30.nerve.050"] = {
		"touches the cord knotted at {g:his|her} waist, an old habit, and lets it go.",
		"brushes a thumb over the knot of {g:his|her} belt cord, a habit older than courage.",
		"finds the knot of the robe's cord with two fingers, grips it, releases it.",
	},
	["cls.priest.battle.w30.nerve.051"] = {
		"I've sat with worse company than you. Admittedly, most of it was feverish.",
		"You're not the most unpleasant thing I'll face this week. That honor belongs to a fever.",
	},
	["cls.priest.battle.w30.nerve.052"] = {
		"I've lanced boils that frightened me more.",
		"Ugly, but I've drained uglier.",
	},
	["cls.priest.battle.w30.nerve.053"] = {
		"My bedside manner only works on people in beds. You're standing.",
		"My touch is famously gentle. You'll be the exception.",
	},
	["cls.priest.battle.w30.nerve.054"] = {
		"I've copied whole books out by hand. I can manage one of you.",
		"I've sat through four-hour homilies. I can outlast you.",
		"Next to a long homily, you're a brisk walk.",
	},
	["cls.priest.battle.w30.nerve.055"] = {
		"Don't move. I'm told it hurts less that way. I'm told plenty.",
		"This will sting. Not a little. I'm trying to be honest with you.",
	},
	["cls.priest.battle.w30.nerve.056"] = {
		"I'd introduce myself, but you won't remember.",
		"Delighted. Let's not make a habit of it.",
	},
	["cls.priest.battle.w30.nerve.057"] = {
		"You picked the quiet one. Quiet people have long memories.",
		"I'm quiet. Quiet people keep a very careful tally.",
	},
	["cls.priest.battle.w30.nerve.058"] = {
		"{target}. I'll remember the name. Someone ought to.",
		"{target}, is it? I'll write it down. For the record.",
	},
	["cls.priest.battle.w30.nerve.059"] = {
		"Ah, {target}. I've heard of you. None of it was kind.",
		"So you're {target}. I'd hoped for someone more reasonable.",
	},
	["cls.priest.battle.w30.nerve.060"] = {
		"I'm told I have a calming presence. Let's see if it works on you.",
		"People tend to relax around me. You seem determined to be different.",
	},
	["cls.priest.battle.w30.nerve.061"] = {
		"I'd stopped for a quiet moment. You have terrible timing.",
		"There goes my moment of peace. Thanks for that.",
	},
	["cls.priest.battle.w30.nerve.062"] = {
		"Let's be civil about this. Or at least quick.",
		"Manners first. Then the unpleasantness.",
	},
	["cls.priest.battle.w30.nerve.063"] = {
		"Give me a moment to compose myself. That was the moment. Thank you.",
		"One moment while I find my composure. Ah. There it is.",
		"Composure, located. Proceed.",
	},
	["cls.priest.battle.w30.nerve.064"] = {
		"wears the look of someone handed one more chore at the end of a long list.",
		"regards the foe the way one regards a leaking roof: tiresome, but it will be seen to.",
	},
	["cls.priest.battle.w30.nerve.065"] = {
		"Look at me. I'm the last kind face you'll see, so look properly.",
		"Mine's the gentlest face around. Remember that, after.",
	},
	["cls.priest.battle.w30.nerve.066"] = {
		"I won't give it the satisfaction of seeing me hurry.",
		"Whatever happens, I'll not be seen to scramble.",
	},
	["cls.priest.battle.w30.nerve.067"] = {
		"Vanity, I know, but I'd like to get through this without a stain on the robe.",
		"A small, unworthy wish: that the hem stays clean.",
	},
	["cls.priest.battle.w30.nerve.068"] = {
		"I've knelt for a lot of things. Not for you.",
		"My knees bend for prayer. For you, they won't.",
	},
	["cls.priest.battle.w30.nerve.069"] = {
		"Pride's a fault, the teachers say. It's also what keeps my chin up right now. I'll apologize for it later.",
		"Teachers warn against pride. None of them were standing here.",
	},
	["cls.priest.battle.w30.nerve.070"] = {
		"lifts {g:his|her} chin a fraction, the gesture of someone who refuses to be hurried.",
		"raises {g:his|her} chin: a small, stubborn piece of dignity.",
	},
	["cls.priest.battle.w30.nerve.071"] = {
		"I'm told I'm too gentle for this. Let's test that.",
		"Too soft for a fight, they used to say at the temple. Shall we find out?",
	},
	["cls.priest.battle.w30.nerve.072"] = {
		"I don't run. I've seen too many people need someone who stayed.",
		"Running isn't in me. Someone always needs the one who stays.",
	},
	["cls.priest.battle.w30.nerve.073"] = {
		"You've woken someone who'd rather be left in peace. That was the mistake.",
		"Peace was all I wanted. You'll get the opposite, in full.",
	},
	["cls.priest.battle.w30.nerve.074"] = {
		"I've kept my composure at worse bedsides than this.",
		"I've stayed steady through amputations. You're not an amputation.",
	},
	["cls.priest.battle.w30.nerve.075"] = {
		"Count three before the first word. Not for luck. To hear whether my voice is my own.",
		"One. Two. And on three, the word, in my own voice and no one else's.",
	},
	["cls.priest.battle.w30.nerve.076"] = {
		"flexes cold fingers twice, working them loose, and only then lifts the hand.",
		"works {g:his|her} fingers open and closed, unhurried, as if warming them for delicate work.",
	},
	["cls.priest.battle.w30.nerve.077"] = {
		"Watch where it puts its weight, not its face. Weight tells you where it's going. Faces only tell you how to feel.",
		"Mind the footing, not the face. The face is for fear; the footing is for planning.",
		"Feet tell the truth. Faces lie.",
	},
	["cls.priest.battle.w30.nerve.078"] = {
		"If my knees give, at least this robe is used to the floor. It has spent half its life kneeling.",
		"The robe has knelt far more than it has fought. It'll learn.",
		"Half its life spent kneeling. This robe will cope.",
	},
	["cls.priest.battle.w30.nerve.079"] = {
		"Anger's coming up. Use the heat for the words, keep it out of the aim.",
		"Angry. Fine. Anger is fuel for a voice and grit in the hands.",
	},
	["cls.priest.battle.w30.nerve.080"] = {
		"Don't stare at it. Stare at the space between us. That's the only part I'm in charge of.",
		"Not the foe. The distance. Mind the distance and the rest follows.",
	},
	["cls.priest.battle.w30.nerve.081"] = {
		"If this goes badly, I'd like it noted that I kept my manners to the end.",
		"Whatever happens, let it be said I didn't shriek.",
	},
	["cls.priest.battle.w30.nerve.082"] = {
		"It isn't hatred. There's no room for hatred and a clear head both.",
		"No hate. Hate makes the words sloppy.",
	},
	["cls.priest.battle.w30.nerve.083"] = {
		"Fear gets a vote. It doesn't get the deciding one.",
		"Fear speaks. I listen. Then I do as I please.",
	},
	["cls.priest.battle.w30.nerve.084"] = {
		"The same stillness as kneeling, only standing up. I know how to do this part.",
		"It's kneeling, done on my feet. That stillness I know well.",
	},
	["cls.priest.battle.w30.nerve.085"] = {
		"Borrowed calm: the sort the temple elders wore. It fits well enough.",
		"I'm wearing someone else's calm. It belonged to the elders of the temple, and it still fits.",
	},
	["cls.priest.battle.w30.nerve.086"] = {
		"Elders of the calling say a calm mind cuts cleanest. I'll settle for not dropping mine.",
		"A calm mind cuts cleanest, the elders teach. Mine is at least in one piece.",
	},
	["cls.priest.battle.w30.nerve.087"] = {
		"goes quiet inside, the hush of a candlelit room, in the middle of everything.",
		"settles into a stillness better suited to a sickroom than a fight.",
	},
	["cls.priest.battle.w30.nerve.088"] = {
		"steps into the fight with the unhurried tread of someone walking up an aisle.",
		"advances at a measured walk, as if pacing out the length of a long hall.",
	},
	["cls.priest.battle.w30.nerve.089"] = {
		"Knowing a single cry of mine can send minds scattering steadies my own. A spare door in the wall.",
		"I keep a cry in reserve that sends foes fleeing in blind panic. Just knowing it's there calms me.",
		"One cry from me scatters minds. Knowing that keeps mine in place.",
	},
	["cls.priest.battle.w30.nerve.090"] = {
		"Still new at this. One word I know cold: start with that one.",
		"Barely trained, and the knees know it. The voice, though, has learned its lesson.",
	},
	["cls.priest.battle.w30.nerve.091"] = {
		"Years of this, and the first second is still the worst. I've stopped expecting it to improve.",
		"Long service teaches many things. Not how to like the first moment.",
	},
	["cls.priest.battle.w30.nerve.092"] = {
		"Nobody panic. That's my job, and I'm choosing not to.",
		"I'll do all the panicking for everyone. Silently. Carry on.",
	},
	["cls.priest.battle.w30.nerve.093"] = {
		"Someone will glance back at me early. My face has to say all is well, whatever the rest of me says.",
		"My calm is for them as much as for me. Wear it where they can see it.",
	},
	["cls.priest.battle.w30.nerve.094"] = {
		"keeps {g:his|her} face carefully untroubled, for the benefit of anyone who glances back.",
		"arranges {g:his|her} features into an easy calm, the kind meant to be borrowed by those in front.",
		"offers an untroubled face to whoever looks for one.",
	},
	["cls.priest.battle.w30.nerve.095"] = {
		"Big and proud. I'm small and stubborn. We'll see which matters.",
		"You've been feared a long while, I expect. I don't intend to join in.",
	},
	["cls.priest.battle.w30.nerve.096"] = {
		"This one frightens me properly. Good. Proper fear makes careful priests.",
		"Real fear, for once. I'll spend every scrap of it on care.",
	},
	["cls.priest.battle.w30.nerve.097"] = {
		"plants {g:his|her} feet against something plainly stronger and does not give an inch of ground.",
		"squares up to a foe that outclasses {g:him|her}, and does not move.",
	},
	["cls.priest.battle.w30.nerve.098"] = {
		"Too strong for me. Then the only thing I can win is the first few seconds. Win those.",
		"Can't outmatch it. Can out-think it, for a while.",
	},
	["cls.priest.battle.w30.nerve.099"] = {
		"You really want to do this? All right. I'll be gentle, more or less.",
		"You could still pick a fairer fight. No? Then I'll keep it short.",
	},
	["cls.priest.battle.w30.onset.001"] = {
		"A third to start it, a third to end it, a third locked away. So the trainers teach.",
		"The trainers' thirds: one to begin, one to end, one never touched.",
	},
	["cls.priest.battle.w30.onset.002"] = {
		"First, a step back. Distance is the cheapest thing I'll spend.",
		"Back up before anything else. Ground costs nothing.",
		"One step away before the first word. It's free, and it helps.",
	},
	["cls.priest.battle.w30.onset.003"] = {
		"glances once behind {g:him|her}, checking the ground for anything that might join in, then faces front.",
		"checks left and right for other trouble before committing to this one.",
	},
	["cls.priest.battle.w30.onset.004"] = {
		"When I carry a wand, it gets the tedious work. I keep the words for the real thing.",
		"A wand, if I have one, can nibble. The words should bite.",
	},
	["cls.priest.battle.w30.onset.005"] = {
		"Small sparks, big patience. You'll see.",
		"Small words add up. I'm good at arithmetic.",
		"Don't look down on small sparks. There are a lot of them coming.",
	},
	["cls.priest.battle.w30.onset.006"] = {
		"Keep enough back for one good repair on myself. Spend anything above that line freely.",
		"Draw a mark in my head: below it is for my own wounds, later. Above it, spend.",
	},
	["cls.priest.battle.w30.onset.007"] = {
		"sets {g:his|her} feet a shoulder's width apart and lets the hem of the robe settle before speaking a word.",
		"plants both feet, tugs the robe straight with one hand, and raises the other.",
	},
	["cls.priest.battle.w30.onset.008"] = {
		"Never pour everything into one last word. If it survives, I've got nothing left.",
		"The final word should be a sure thing, or a cheap one.",
	},
	["cls.priest.battle.w30.onset.009"] = {
		"Right there is close enough.",
		"That's near enough for me.",
		"Stop there. That's my distance.",
	},
	["cls.priest.battle.w30.onset.010"] = {
		"Each word I say here is a quiet sit I'll owe afterward. Don't run up the bill.",
		"Spend now, sit later. Keep the later short.",
	},
	["cls.priest.battle.w30.onset.012"] = {
		"Watch how it moves in the first instant of the fight. That tells me what to spend.",
		"How it comes at me says what it'll cost. Watch the approach.",
		"Read the way it closes: fast, slow, sideways. The plan follows.",
	},
	["cls.priest.battle.w30.onset.013"] = {
		"Let's keep this brief. I'm frugal by nature.",
		"Short and cheap, if you don't mind.",
		"I'd like this to cost me as little as possible. Cooperate.",
	},
	["cls.priest.battle.w30.onset.014"] = {
		"Three moves, then see. Plans longer than that never survive the first blow.",
		"Plan the first three things and no more. The rest gets decided by what it does.",
		"A plan three words long. Anything longer is wishful thinking.",
	},
	["cls.priest.battle.w30.onset.015"] = {
		"flexes {g:his|her} fingers one by one, like someone about to copy out a long letter.",
		"shakes out both hands briefly, as if to wake them, and lifts them.",
	},
	["cls.priest.battle.w30.onset.016"] = {
		"Cheap words first, dear ones only when the cheap ones stop working.",
		"Start from the bottom of the price list. Climb only if I must.",
		"Lowest cost to begin. The costly words have to earn their turn.",
	},
	["cls.priest.battle.w30.onset.017"] = {
		"I've a plan for you. It's short, and you're in it.",
		"There's a plan. You're the main part of it.",
		"I worked this out already. You lose in most versions.",
	},
	["cls.priest.battle.w30.onset.018"] = {
		"A long fight ends on small sparks or a plain swat, never on the last of the reserve.",
		"If it drags on, end it cheap: the wand if I carry one, else a fist.",
	},
	["cls.priest.battle.w30.onset.019"] = {
		"is already speaking before the foe has fully turned, the first word half finished.",
		"starts the first word while the foe is still deciding what {g:he|she} is.",
		"has a word halfway out before the foe has even squared up.",
	},
	["cls.priest.battle.w30.onset.020"] = {
		"Arithmetic, mostly. Nobody sings about the arithmetic.",
		"The ballads never mention the counting. It's most of the job.",
	},
	["cls.priest.battle.w30.onset.021"] = {
		"Before this begins: I bite. Just so you know.",
		"Fair warning, robe or no robe.",
		"This is your warning. It's also your last bargain.",
	},
	["cls.priest.battle.w30.onset.022"] = {
		"Pick the ground now. Once it's on me, I won't have time to choose.",
		"Choose where to stand before it arrives. Afterward the choice is gone.",
		"Stand on the spot I'd want to be in. Decide it now.",
	},
	["cls.priest.battle.w30.onset.023"] = {
		"presses the palms together for half an instant, then pulls them apart as if tearing a page.",
		"brings {g:his|her} hands together once, then flings them wide.",
	},
	["cls.priest.battle.w30.onset.024"] = {
		"Spend fast at the start and slow at the end. Most priests do the opposite and run out.",
		"Generous at the opening, stingy at the close. That's how the reserve survives.",
		"Open-handed first, tight-fisted later. It's the only order that works.",
	},
	["cls.priest.battle.w30.onset.025"] = {
		"You're about to discover I'm not the soft target the robe suggests.",
		"The robe lies. Find out how.",
		"Don't believe the robe.",
	},
	["cls.priest.battle.w30.onset.026"] = {
		"The wand, when I carry one, asks for nothing from the reserve. That's its whole charm.",
		"Wand sparks cost me nothing from inside. Dull, but free.",
		"A wand's bolts draw from the wand, not from me. Lean on that.",
	},
	["cls.priest.battle.w30.onset.027"] = {
		"tilts {g:his|her} head, weighing something invisible, and decides.",
		"pauses for a fraction, lips moving as if adding a column of numbers.",
		"seems to tally something in a whisper, then commits.",
	},
	["cls.priest.battle.w30.onset.028"] = {
		"You chose this. I'll finish it.",
		"You started it. I end things.",
		"Your opening, my closing.",
	},
	["cls.priest.battle.w30.onset.029"] = {
		"Whatever I spend now, I'll be sitting with afterward, sipping water and watching the road.",
		"The bill for this fight comes due in a long, dull rest. Keep it small.",
	},
	["cls.priest.battle.w30.onset.030"] = {
		"takes two quick steps back to open the distance, already raising a hand.",
		"retreats a stride and a half, then plants {g:his|her} feet and begins.",
	},
	["cls.priest.battle.w30.onset.031"] = {
		"Squander the opening and the whole fight runs on scraps.",
		"A careless start makes a hungry finish.",
	},
	["cls.priest.battle.w30.onset.032"] = {
		"Let's be efficient about this. I've errands.",
		"Quick, please. I've a book waiting.",
		"Briskly, if you would? My water's getting warm.",
	},
	["cls.priest.battle.w30.onset.033"] = {
		"No heroics at the opening. Plain words, cleanly said, in a good order.",
		"Nothing clever to start. Clean, plain, in order.",
		"The opening wants order, not brilliance.",
	},
	["cls.priest.battle.w30.onset.034"] = {
		"gives the foe a weary look, as if it had tracked mud across a clean floor.",
		"sighs at the foe like a librarian at a dog-eared page.",
	},
	["cls.priest.battle.w30.onset.035"] = {
		"Keep a little back for the thing that goes wrong. Something always goes wrong.",
		"Hold a sliver in reserve for the surprise. There's always a surprise.",
		"Set aside a little for the mistake I haven't made yet.",
	},
	["cls.priest.battle.w30.onset.036"] = {
		"Come and find out what a quiet sort can do.",
		"Quiet people have loud moments. Here's one.",
		"I'm usually the calm one. Usually.",
	},
	["cls.priest.battle.w30.onset.037"] = {
		"Start far, finish far. If it ever reaches me, the plan has already bent.",
		"Ideally it never gets close. If it does, that's the second plan.",
	},
	["cls.priest.battle.w30.onset.038"] = {
		"slides a hand into a sleeve and draws out whatever {g:he|she} fights with, without looking down.",
		"reaches for whatever {g:he|she} carries at the belt with the ease of long habit.",
	},
	["cls.priest.battle.w30.onset.039"] = {
		"If I count everything right, this ends with me bored. Boredom is the goal.",
		"Best outcome: dull. Aim for dull.",
		"A good fight is a tedious one. Make it tedious.",
	},
	["cls.priest.battle.w30.onset.040"] = {
		"Ah. You want the hard way. I keep that one too.",
		"The hard way, then. I stock it.",
		"Fine, the difficult version. I've rehearsed it.",
	},
	["cls.priest.battle.w30.onset.041"] = {
		"Watch the reserve the way a miller watches the grain sack. Every scoop counted.",
		"Ladle it out like soup in a lean month. Measured, never splashed.",
		"Treat the reserve like flour in winter: measured spoon by spoon.",
	},
	["cls.priest.battle.w30.onset.042"] = {
		"seems to regret the first word even as {g:he|she} speaks it.",
		"gives a small, unhappy shake of the head, and starts.",
	},
	["cls.priest.battle.w30.onset.043"] = {
		"Choosing the opener takes longer than saying it.",
		"Deciding is slow. Speaking is quick.",
	},
	["cls.priest.battle.w30.onset.044"] = {
		"I'll be brief, and you'll be sorry.",
		"Short words, long regret.",
		"Few words. All of them for you.",
	},
	["cls.priest.battle.w30.onset.045"] = {
		"The well isn't deep for anyone. The skill is knowing how deep mine is right now.",
		"Know the depth of the reserve before the first word, not after the fifth.",
		"Check how much is left before I begin. Guessing halfway through is too late.",
	},
	["cls.priest.battle.w30.onset.046"] = {
		"Stronger than me. Then the reserve matters more than the opening. Spend slowly.",
		"A heavier foe means a longer fight. Pace the words accordingly.",
		"This one outweighs me. Stretch the reserve; it'll need to last.",
	},
	["cls.priest.battle.w30.onset.047"] = {
		"Small fry. A word or two, and keep the purse closed.",
		"This one's weaker. No need to open the good stock.",
		"Cheap words for a cheap fight. Keep the rest.",
	},
	["cls.priest.battle.w30.onset.048"] = {
		"You're a big one. I'll take my time with you.",
		"Large and dangerous. Good thing I planned.",
		"A serious foe. Then I'll be serious too.",
	},
	["cls.priest.battle.w30.onset.049"] = {
		"{target}. I had other plans, but you'll fit.",
		"So it's you, {target}. I'll make room in the schedule.",
		"{target}, you're on my list now. Near the top.",
	},
	["cls.priest.battle.w30.onset.050"] = {
		"straightens, quiet and composed, as before reading to a hall.",
		"draws up tall, face calm, like someone called on to recite.",
	},
	["cls.priest.battle.w30.onset.051"] = {
		"Open loud, then go quiet and cheap. That's how the reserve lasts.",
		"Spend loudly once, then stay frugal.",
	},
	["cls.priest.battle.w30.smite.001"] = {
		"Start the word now. By the time it's finished, it'll have arrived.",
		"Begin speaking while it's far off; the word needs its full length.",
	},
	["cls.priest.battle.w30.smite.002"] = {
		"opens a hand toward the foe, and a hard white glare gathers at the fingertips.",
		"holds out a palm; something bright and angry collects there, waiting for the last syllable.",
	},
	["cls.priest.battle.w30.smite.003"] = {
		"Hold that thought. I'm in the middle of a sentence.",
		"One moment, please. I haven't finished speaking to you.",
		"Don't interrupt. This sentence ends badly for you.",
	},
	["cls.priest.battle.w30.smite.004"] = {
		"Trainers hand out this word first because it's simple. Simple isn't the same as gentle.",
		"First lesson, plainest word. It still burns like a later one.",
	},
	["cls.priest.battle.w30.smite.005"] = {
		"Here's a word with some heat in it.",
		"Take this word. It's hotter than it sounds.",
		"Listen closely. This one scorches.",
	},
	["cls.priest.battle.w30.smite.006"] = {
		"Don't step while saying it. Feet still, words whole.",
		"Stand still for the word. Walking ruins it.",
		"Plant the feet first. A word said on the move falls apart halfway.",
	},
	["cls.priest.battle.w30.smite.007"] = {
		"speaks one clipped syllable, and a seam of white fire opens in the air.",
		"says a single short word, and the air splits with a white crack.",
	},
	["cls.priest.battle.w30.smite.008"] = {
		"If it reaches me mid-word, the word will stumble. So finish it before then.",
		"A blow during the word knocks it sideways. Be done before the blow.",
		"Finish speaking before it gets close enough to jostle me.",
	},
	["cls.priest.battle.w30.smite.009"] = {
		"I'd ask nicely, but this word only comes in one tone.",
		"There's no polite way to say this word. I've tried.",
		"Sorry, this word doesn't have a gentle version.",
	},
	["cls.priest.battle.w30.smite.010"] = {
		"The opening word gets a free run. After that, it knows what I am.",
		"Make the first one count. It's the last one it won't expect.",
	},
	["cls.priest.battle.w30.smite.011"] = {
		"snaps a hand open toward the foe; a burst of white heat follows the motion.",
		"jabs two fingers forward, and the air at the end of them catches fire.",
	},
	["cls.priest.battle.w30.smite.012"] = {
		"Consider this a sermon. It's a short one, with a burning ending.",
		"A very short sermon, then. Mostly ending.",
		"The homily is one word long. Pay attention.",
	},
	["cls.priest.battle.w30.smite.013"] = {
		"Strange, that the same voice that comforts can also scald.",
		"This is the voice I use for the frightened. Now it scalds.",
		"Same throat, same voice. Only the word is different.",
	},
	["cls.priest.battle.w30.smite.014"] = {
		"Two words before it closes, if I start now. Maybe three, if it's slow.",
		"Count the distance in words: two, and the third as it arrives.",
		"From here, two words before it's on me. Make them both land.",
	},
	["cls.priest.battle.w30.smite.015"] = {
		"Stay right there. I'm almost done talking.",
		"Keep coming. The word's nearly ready.",
		"Closer. I'd hate to waste this on empty air.",
	},
	["cls.priest.battle.w30.smite.016"] = {
		"squints along an outstretched arm as if sighting down it, and begins to speak.",
		"measures the gap with a glance, then starts the word without hurry.",
	},
	["cls.priest.battle.w30.smite.017"] = {
		"Acolytes practice this on straw dummies. The dummies never come running at you.",
		"Practice was against a sack of straw. Sacks don't charge.",
		"Training dummies stand still. This one hasn't read the lesson.",
	},
	["cls.priest.battle.w30.smite.018"] = {
		"Smite. Lovely old word. Rarely heard in polite company.",
		"Nobody says 'smite' anymore. Except me, right now, at you.",
		"Funny word, 'smite'. Less funny from where you stand.",
	},
	["cls.priest.battle.w30.smite.019"] = {
		"Plain fire, cheap and quick. Save the dearer words for when they're needed.",
		"Start with the cheap word. The costly ones can wait for a reason.",
	},
	["cls.priest.battle.w30.smite.021"] = {
		"You'll want to look away. This one comes down bright.",
		"Mind the sparks.",
		"This might sting. Actually, it will.",
	},
	["cls.priest.battle.w30.smite.022"] = {
		"It answers every time I ask it to burn. I wish I knew how it feels about that.",
		"It comes when I call for fire. What it thinks of the request, it never says.",
		"Whatever answers me lends its fire without a word of comment.",
	},
	["cls.priest.battle.w30.smite.023"] = {
		"First word's free. The rest you'll pay for.",
		"Opening offer: one word. It's not negotiable.",
	},
	["cls.priest.battle.w30.smite.024"] = {
		"Say it clean. A mumbled word comes out half as hot.",
		"Don't swallow the end of it. The heat lives in the last syllable.",
		"Every syllable spoken clearly. A slurred word barely warms.",
	},
	["cls.priest.battle.w30.smite.025"] = {
		"touches two fingers to {g:his|her} lips, then points them at the foe, and the pointing burns.",
		"brings a hand to {g:his|her} mouth, then thrusts it outward; a white flare leaps from it.",
		"draws a word up from somewhere deep and sends it out through an open hand.",
	},
	["cls.priest.battle.w30.smite.026"] = {
		"{target}. I know the word for you.",
		"{target}, the first word is yours. The rest follow.",
	},
	["cls.priest.battle.w30.smite.027"] = {
		"Every burning word protects someone. Usually me. This time too.",
		"A scorching word is a kind of protection. Depends who's standing behind it.",
	},
	["cls.priest.battle.w30.smite.028"] = {
		"The slow word first, the one that keeps hurting while I think about the next.",
		"Lay the lingering hurt, then plan. It works while I'm busy.",
		"Put the slow ache on it and let it keep time for me.",
	},
	["cls.priest.battle.w30.smite.029"] = {
		"murmurs a low, ugly word, and a gray stain spreads over the foe like ink in water.",
		"mutters something that sounds like a curse and is worse; the foe flinches as it takes hold.",
		"speaks a word with no warmth in it, and a dark ache settles over the foe.",
	},
	["cls.priest.battle.w30.smite.030"] = {
		"That ache you're feeling? It's going to keep you company.",
		"Feel that? It's staying a while.",
		"You'll carry this one all the way across. Enjoy it.",
	},
	["cls.priest.battle.w30.smite.031"] = {
		"Every step it takes toward me, the hurt takes a bite. Let it walk.",
		"The longer it runs to reach me, the more the slow word eats. Distance is my friend.",
		"Let it come from far off. The ache works by the yard.",
	},
	["cls.priest.battle.w30.smite.032"] = {
		"Not the kindest word I know. Still, it does its work without me watching.",
		"It isn't a merciful word. It is a patient one.",
	},
	["cls.priest.battle.w30.smite.033"] = {
		"draws a slow line in the air with one finger, and the foe jerks as if something pricked it.",
		"drags a fingertip down through the air, and the ache follows it onto the foe.",
		"traces a short downward stroke, unhurried, and leaves the hurt behind to do its work.",
	},
	["cls.priest.battle.w30.smite.034"] = {
		"Ache first, fire after. The order matters more than the force.",
		"Lingering hurt, then the burning word. Never the other way round.",
		"The order is the craft: slow wound, then quick fire.",
	},
	["cls.priest.battle.w30.smite.035"] = {
		"Go ahead and charge. It hurts more the farther you run.",
		"Run at me. Every stride costs you.",
		"Come on over. It's a long, painful walk.",
	},
	["cls.priest.battle.w30.smite.036"] = {
		"Once the ward breaks, I can't raise another on myself for a little while. Make the first one buy something.",
		"One ward, then a wait before the next will take. Spend the gap well.",
		"The ward won't come back right away after it shatters. Plan for that gap.",
	},
	["cls.priest.battle.w30.smite.037"] = {
		"speaks a word of will, and a faint, shimmering skin closes around {g:him|her} like the surface of a soap bubble.",
		"draws a thin, glimmering shell up around {g:himself|herself} with a single firm word.",
		"wraps {g:himself|herself} in a shimmer of will before any blow lands.",
	},
	["cls.priest.battle.w30.smite.038"] = {
		"Hit the bubble all you like. It's there to be hit.",
		"Go on, knock on the ward. Nobody's home.",
		"That shimmer? Hit it. That's what it's for.",
	},
	["cls.priest.battle.w30.smite.039"] = {
		"The ward costs more than the first burning word. Worth it, if it lets me finish the second.",
		"Pricier than fire, the ward. But it buys me words I'd otherwise lose to flinching.",
		"A dear purchase, the ward. It pays for itself in unbroken words.",
	},
	["cls.priest.battle.w30.smite.040"] = {
		"When the shimmer cracks, the real fight begins. Until then it's rehearsal.",
		"Everything before the ward breaks is the easy part. Learn what I can from it.",
		"The ward is a few free moments. After it goes, nothing is free.",
	},
	["cls.priest.battle.w30.smite.041"] = {
		"presses a palm flat to {g:his|her} own chest and speaks; a thin glimmer runs outward from the hand.",
		"lays a hand over {g:his|her} own heart, and a pale shell blooms out from it.",
		"touches {g:his|her} own collarbone and says a word; something clear and taut settles over {g:him|her}.",
	},
	["cls.priest.battle.w30.smite.042"] = {
		"You'll have to get through the ward first. Take your time.",
		"First the ward, then me. Long way round.",
		"There's something in your way now. Start with that.",
	},
	["cls.priest.battle.w30.smite.043"] = {
		"Ward before word. While it holds, nothing knocks my voice off course.",
		"Inside the shimmer, my words come out whole. That's the real reason for it.",
		"It isn't the bruises the ward saves. It's the sentences.",
	},
	["cls.priest.battle.w30.smite.044"] = {
		"stares hard at the foe, and the air between them buckles as a thought is thrown like a stone.",
		"fixes the foe with a hard look, and something unseen slams across the distance.",
		"frowns at the foe as if at a sum that won't add up, and the frown strikes.",
	},
	["cls.priest.battle.w30.smite.045"] = {
		"The thought-strike, then a wait before the mind will throw another. Fill the wait with fire.",
		"After the blast my head needs a moment to reload. Use the moment for something else.",
		"One blast, then a gap. The gap gets the burning word.",
	},
	["cls.priest.battle.w30.smite.046"] = {
		"Brace yourself. I'm about to think at you.",
		"I've had a thought. You won't like it.",
		"Here comes a very loud idea.",
	},
	["cls.priest.battle.w30.smite.047"] = {
		"Throw the hardest thought first, while my head is still clear and nothing's on me.",
		"Open with the blast while I can still think straight. Later I'll be too busy.",
		"The mind's sharpest before anything has touched me. Spend that sharpness now.",
	},
	["cls.priest.battle.w30.smite.048"] = {
		"Every blast leaves an ache behind my eyes. The foe gets the worse share.",
		"Throwing thoughts hurts the thrower too. Only a little. Only after.",
		"A blast costs a dull throb at the temples. A fair price, mostly.",
	},
	["cls.priest.battle.w30.smite.049"] = {
		"presses two fingers to {g:his|her} temple, as if remembering something, and the foe reels.",
		"touches a fingertip to {g:his|her} brow, gathers a thought, and flings it.",
		"taps the side of {g:his|her} head once; the foe staggers as though struck.",
	},
	["cls.priest.battle.w30.smite.050"] = {
		"You'll feel this one behind your eyes.",
		"Think fast. I already have.",
		"Mind over everything else.",
	},
	["cls.priest.battle.w30.smite.051"] = {
		"Of all the tools, the one I carry in my head is the heaviest. Odd that it weighs nothing.",
		"The blast is the heaviest thing I own and it fits behind my forehead.",
		"Heaviest weapon I carry, and nobody can see it. Convenient.",
	},
	["cls.priest.battle.w30.smite.052"] = {
		"This fire was made for things like you.",
		"Burn, and be still at last.",
	},
	["cls.priest.battle.w30.smite.053"] = {
		"speaks the scorching word with unusual relish, as though it had been saved for this.",
		"says the burning word slowly, savoring it, eyes on the demon.",
		"lets the fire go with a satisfied little nod.",
	},
	["cls.priest.battle.w30.smite.054"] = {
		"The white fire never comes out the same twice. It's a word, not a coin.",
		"No word comes out the same as the last. That's the point of speaking.",
	},
	["cls.priest.battle.w30.smite.055"] = {
		"Burn.",
		"Catch.",
		"Here. Hold this.",
	},
	["cls.priest.battle.w30.tend.001"] = {
		"Half. When I'm down to half, I stop striking and start mending. Not before.",
		"I'll set the line now, before it starts: past halfway, I see to myself.",
		"The rule for this one: at half, I turn to mending.",
	},
	["cls.priest.battle.w30.tend.002"] = {
		"steps back until the ground behind {g:him|her} is clear, mapping a retreat before it's needed.",
		"glances at the ground at {g:his|her} heels for anything that might trip a retreat.",
		"eyes the ground behind {g:him|her} for a clear retreat.",
	},
	["cls.priest.battle.w30.tend.003"] = {
		"Fair warning: finishing me is a chore. Professional habit.",
		"I'm told I'm very hard to finish off. I work at it.",
		"You'll find I'm stubborn to put down. Occupational hazard.",
	},
	["cls.priest.battle.w30.tend.004"] = {
		"If it hits heavy, distance is my armor. Every step back is a buckle done up.",
		"Cloth, so room is my armor. Keep the room.",
	},
	["cls.priest.battle.w30.tend.005"] = {
		"touches the flask at {g:his|her} belt once, the way some people touch a lucky coin.",
		"pats a pouch at {g:his|her} side, making sure what will be needed after is still there.",
		"touches the flask at {g:his|her} belt, briefly.",
	},
	["cls.priest.battle.w30.tend.006"] = {
		"I'd rather spend this on someone else. You're making me spend it on myself.",
		"Every mercy I keep for myself now is one stolen from someone who'll need it.",
	},
	["cls.priest.battle.w30.tend.007"] = {
		"Lamp oil, not a bonfire. Burn low until I know how long this runs.",
		"Keep the wick trimmed. A short flame lasts the whole fight.",
		"Burn slow. I don't know the length of this yet.",
	},
	["cls.priest.battle.w30.tend.008"] = {
		"flexes {g:his|her} fingers one by one, as a scribe does before a long page.",
		"works {g:his|her} fingers loose, one at a time, like a scribe before a long page of copying.",
	},
	["cls.priest.battle.w30.tend.009"] = {
		"You'll notice I don't run. Running wastes what I'll need for mending.",
		"No, I'm not fleeing. I'm saving my legs and everything else.",
		"Standing my ground. Legs are a reserve too.",
	},
	["cls.priest.battle.w30.tend.010"] = {
		"Should it reach me: no panic, no pouring everything into one great mending. Small and steady.",
		"Small mendings, often. A big one in a fright is half wasted.",
		"When it closes in: little and often, never everything in one go.",
	},
	["cls.priest.battle.w30.tend.011"] = {
		"The ward goes on me before it closes in. Cheaper than mending what it would have done.",
		"A ward now saves a mending later. Simple sums.",
	},
	["cls.priest.battle.w30.tend.012"] = {
		"speaks a slow mending over {g:himself|herself} before the first blow, and lets it hum along.",
		"lays a slow, lingering mending on {g:himself|herself} early, then turns to face what comes.",
		"sets a patient mending to work on {g:himself|herself} early.",
	},
	["cls.priest.battle.w30.tend.013"] = {
		"I mend people for a living. This time the client is me, and I'm a demanding one.",
		"Whatever you break, I'll bill myself for the repair.",
		"Healer and patient, both me. I'll complain to myself.",
	},
	["cls.priest.battle.w30.tend.014"] = {
		"Keep moving between prayers. A still target is an easy one.",
		"Shift my feet after every word. Standing still is an invitation.",
	},
	["cls.priest.battle.w30.tend.015"] = {
		"turns side-on to the foe, giving it the narrowest possible view of a robe.",
		"angles {g:his|her} body away, offering the foe as little robe as possible.",
	},
	["cls.priest.battle.w30.tend.016"] = {
		"Mending myself mid-fight means a moment without striking. I'll pick that moment, not let it pick me.",
		"When I stop to mend, I choose when. Not the foe.",
	},
	["cls.priest.battle.w30.tend.017"] = {
		"Strike if you must. I came expecting it.",
		"Go on, hit me. I've already set aside what that will cost.",
		"Hit me, then. It's been budgeted.",
	},
	["cls.priest.battle.w30.tend.018"] = {
		"quietly sets aside a portion of strength, the way one keeps the last loaf for the road home.",
		"holds something back, like a traveler keeping the last bread for later.",
	},
	["cls.priest.battle.w30.tend.019"] = {
		"I'll know it's time to mend myself when my aim slips. That's always the first sign.",
		"Thoughts scattering? That's the signal. Stop, mend, go on.",
		"Clumsiness comes first. When it does, tend to me.",
	},
	["cls.priest.battle.w30.tend.020"] = {
		"If you plan to wear me down, bring lunch. This takes a while.",
		"Planning to outlast me? Pack a meal.",
		"Wear me down? Bring patience. And snacks.",
	},
	["cls.priest.battle.w30.tend.021"] = {
		"draws the robe tight across {g:his|her} chest and ties the cord in a double knot.",
		"knots the cord of the robe twice, firmly, as if the knot itself were a promise.",
	},
	["cls.priest.battle.w30.tend.022"] = {
		"Hard as it looks? Then two mendings in reserve, not one.",
		"Two in the pocket, not one. Against something like this, one is optimism.",
	},
	["cls.priest.battle.w30.tend.023"] = {
		"You'll want to hit me hard. Soft blows I fix before you've finished admiring them.",
		"Hit hard, if you're going to. Little knocks I tidy away.",
	},
	["cls.priest.battle.w30.tend.024"] = {
		"plants {g:his|her} feet wide, as if bracing against a cart that might roll.",
		"sets {g:his|her} feet apart and lowers {g:his|her} weight, ready to give ground or hold it.",
	},
	["cls.priest.battle.w30.tend.025"] = {
		"I'd ask you to go easy, but I suspect that isn't how you were raised.",
		"Gentle, please. No? I thought not.",
	},
	["cls.priest.battle.w30.tend.026"] = {
		"I'll keep one prayer unspent, the way a mason keeps one stone back.",
		"One prayer stays in my mouth, unused, until it's truly needed.",
		"Keep the last word back. There's always a moment for it.",
	},
	["cls.priest.battle.w30.tend.027"] = {
		"keeps {g:his|her} free hand near {g:his|her} own ribs, ready to press a mending there.",
		"holds the free hand close to {g:his|her} side, ready.",
	},
	["cls.priest.battle.w30.tend.028"] = {
		"Just so you know, I'll be fixing myself all through this. Don't take it personally.",
		"I'll be patching myself up as this goes. Sorry; it ruins the drama.",
		"Expect me to tidy myself up as you go. It's nothing against you.",
	},
	["cls.priest.battle.w30.tend.029"] = {
		"The quick mending is for emergencies. If I use it first, I'll pay for it twice.",
		"Fast mendings cost dear. Keep them for the moment it goes wrong.",
	},
	["cls.priest.battle.w30.tend.030"] = {
		"Whatever you do to me, I'll undo some of it. Not all. Enough.",
		"Some of what you do, I'll unmake. Enough of it, I hope.",
	},
	["cls.priest.battle.w30.tend.031"] = {
		"measures the foe's reach with a long look and steps just outside it.",
		"judges how far the foe can reach, and stands a hand's width beyond.",
	},
	["cls.priest.battle.w30.tend.032"] = {
		"studies the foe as one studies a sickbed, reading how fast the fever might climb.",
		"looks the foe over like a healer at a bedside, judging how bad this will get.",
	},
	["cls.priest.battle.w30.tend.033"] = {
		"Every word I throw at it is one I can't spend on myself. Choose.",
		"Harm or keep. Each word is one or the other, never both.",
	},
	["cls.priest.battle.w30.tend.034"] = {
		"I'm not as fragile as the robe suggests. Nor as tough as I'd like.",
		"The robe makes me look breakable. Only partly true.",
	},
	["cls.priest.battle.w30.tend.035"] = {
		"Mend between its blows, not during them. Learn its rhythm first.",
		"Find the gap between its blows. That's where my mending lives.",
	},
	["cls.priest.battle.w30.tend.036"] = {
		"shifts {g:his|her} weight to the back foot, ready to give ground and mend in one motion.",
		"leans back on {g:his|her} heels, poised to step away and tend.",
	},
	["cls.priest.battle.w30.tend.037"] = {
		"I don't need to win quickly. I need to have something left when it's over.",
		"Quick doesn't matter. Having something left at the end does.",
	},
	["cls.priest.battle.w30.tend.038"] = {
		"Mending yourself in a fight is like sewing on horseback. Possible. Not pretty.",
		"Patching myself while you swing at me. Like darning socks in a cart.",
	},
	["cls.priest.battle.w30.tend.039"] = {
		"settles into a loose, patient posture, like someone at the start of a long turn at a sickbed.",
		"eases into a patient posture, more a watcher at a bedside than a fighter.",
	},
	["cls.priest.battle.w30.tend.040"] = {
		"Wherever you aim, aim well. You won't get two tries at the same wound.",
		"Make it count. I close what you open.",
	},
	["cls.priest.battle.w30.tend.041"] = {
		"Cloth is light. I can keep backing away long after someone in plate would have tired.",
		"No plate to haul. My legs will last longer than its patience.",
	},
	["cls.priest.battle.w30.tend.042"] = {
		"says a short private word to {g:himself|herself}, the kind used to steady a novice at a first bedside.",
		"mutters a few calming words aloud, the sort meant for nervous novices.",
	},
	["cls.priest.battle.w30.tend.043"] = {
		"I'm going to be very annoying to kill. That's the whole plan.",
		"Killing me will be a nuisance. That's the idea.",
	},
	["cls.priest.battle.w30.tend.044"] = {
		"The bottle in my bag is the last mending, not the first. Don't reach for it early.",
		"The potion is the rearguard. Leave it in the bag for now.",
	},
	["cls.priest.battle.w30.tend.045"] = {
		"unhooks a small vial from the belt and tucks it where a hand can find it fast.",
		"moves a vial from the pack to the belt, within easy reach.",
	},
	["cls.priest.battle.w30.tend.046"] = {
		"I'd rather be mending a stranger than myself. Let's get this over with.",
		"I'd sooner spend this on anyone but me. Let's be quick.",
	},
	["cls.priest.battle.w30.tend.047"] = {
		"Mend at three-quarters, not at one-quarter. The last quarter goes too fast to catch.",
		"Top up early. The bottom of it comes in a rush.",
	},
	["cls.priest.battle.w30.tend.048"] = {
		"{target}. I'll remember the name, in case I have to explain the bruises.",
		"{target}, is it? Do your best. I'll mend whatever you manage.",
		"So, {target}. I'll be tidying up after you the whole way through.",
	},
	["cls.priest.battle.w30.tend.049"] = {
		"studies {target} for a moment, judging how long the mending will have to last.",
		"eyes {target}, then the distance between them, and takes a step to lengthen it.",
	},
	["cls.priest.battle.w30.tend.050"] = {
		"Don't mind the muttering. Half is mending, half is complaint.",
		"If you hear me grumbling, that's the mending. Mostly.",
	},
	["cls.priest.battle.w30.tend.051"] = {
		"keeps whatever is in {g:his|her} hand low and loose, saving the other hand for mending.",
		"holds what {g:he|she} carries loosely, the other hand free.",
	},
	["cls.priest.battle.w30.tend.052"] = {
		"Being its target has one advantage: I always know where the next wound will be.",
		"Coming for me? Then at least I'm the patient I can see best.",
	},
	["cls.priest.battle.w30.tend.053"] = {
		"I'll mend in small sips. A big gulp now leaves me parched when it matters.",
		"Sips, not gulps. I want something in the cup at the end.",
	},
	["cls.priest.battle.w30.tend.054"] = {
		"wraps {g:himself|herself} in a ward with a quick word, before the foe has even closed.",
		"speaks a ward around {g:himself|herself} first, then looks up at the foe.",
	},
	["cls.priest.battle.w30.tend.055"] = {
		"Patience. I've sat through longer things than you.",
		"I've sat up with fevers that lasted longer than you will.",
	},
	["cls.priest.battle.w30.tend.056"] = {
		"Begin the way one begins at a bedside: unhurried, with everything laid out in reach.",
		"As at any bedside: no hurry, everything to hand.",
	},
	["cls.priest.battle.w30.tend.057"] = {
		"pulls a strip of bandage halfway out of a pouch, just in case, then pushes it back.",
		"checks that the bandages are still in their pouch, then lets the flap fall.",
	},
	["cls.priest.battle.w30.tend.058"] = {
		"I'll try not to need myself. I'm expensive.",
		"Here's hoping I don't have to hire myself. My rates are steep.",
	},
	["cls.priest.battle.w30.tend.059"] = {
		"Close quarters means slow breathing. Short breath spoils the words.",
		"Slow breathing. A gasped prayer comes out crooked.",
	},
	["cls.priest.battle.w30.tend.060"] = {
		"lets the first moment pass without spending anything, simply watching how the foe moves.",
		"spends nothing at first, only watches the foe's way of moving.",
	},
	["cls.priest.battle.w30.tend.061"] = {
		"Yes, I mend myself too. No, it isn't cheating.",
		"Mending yourself mid-fight is allowed. I checked.",
		"Healing myself? Entirely within the rules.",
	},
	["cls.priest.battle.w30.tend.062"] = {
		"If it's big, it's slow. I'll mend in the gaps it leaves.",
		"Big things are slow to gather a blow. That gathering is my time to tend.",
	},
	["cls.priest.battle.w30.tend.063"] = {
		"touches two fingers to {g:his|her} own brow, an old habit among healers before they begin.",
		"presses two fingertips to {g:his|her} forehead, as healers do.",
	},
	["cls.priest.battle.w30.tend.064"] = {
		"I've no armor to speak of. I have patience, and a long list of ways to stay up.",
		"No armor worth the name. Just patience, and more ways to stay standing than you'd think.",
	},
	["cls.priest.battle.w30.tend.065"] = {
		"Watch my reserve the way a miller watches the grain: by feel, without looking down.",
		"Keep a sense of how much is left, the way a miller knows the sack.",
	},
	["cls.priest.battle.w30.tend.066"] = {
		"checks that nothing hangs loose from belt or sleeve to snag a hurried step.",
		"tucks a loose end of the robe's cord away, so nothing will catch.",
	},
	["cls.priest.battle.w30.tend.067"] = {
		"I've a whole satchel of second chances. Let's see how many you make me use.",
		"Bring it. I've more second chances in me than you have blows.",
	},
	["cls.priest.battle.w30.tend.068"] = {
		"Mending myself always feels like cheating a little. This time I'll cheat as much as I can.",
		"Tending my own hurts feels selfish. I'll be selfish, and alive.",
	},
	["cls.priest.battle.w30.tend.069"] = {
		"The great mending is slow to say. Start it early, or not at all.",
		"A big mending needs time to speak. Begin it before the need is desperate.",
	},
	["cls.priest.battle.w30.tend.070"] = {
		"gives the foe a polite little nod, as one might to a patient who has arrived early.",
		"nods to the foe, courteous as a healer greeting the next in line.",
	},
	["cls.priest.battle.w30.ward.001"] = {
		"Watch which way it turns. Whoever it faces is my first patient.",
		"Where it looks first, I look first. That's where the work will start.",
		"It picks a target, and in the same moment I pick a patient.",
	},
	["cls.priest.battle.w30.ward.002"] = {
		"Keep it facing you, please. I do my best work unnoticed.",
		"Hold its attention. Mine is spoken for.",
		"Whoever has its eye, keep it. I don't want it.",
	},
	["cls.priest.battle.w30.ward.003"] = {
		"looks for a clear line to the front, the way an archer looks for a gap.",
		"steps around a companion's elbow to keep a clear view of the fighting.",
		"tilts {g:his|her} head until no shoulder blocks the view of the front.",
	},
	["cls.priest.battle.w30.ward.004"] = {
		"Order of mending, as usual: the one in front, the one who can't run, and me last, unless I end up in front.",
		"The front first. Then the slowest. Me last, if there's time.",
	},
	["cls.priest.battle.w30.ward.005"] = {
		"Shout early, not late. I can't hear a wound from here.",
		"Hurting? Say so. Pride costs me double the work.",
		"Call out when it starts going badly, not when it's gone.",
	},
	["cls.priest.battle.w30.ward.006"] = {
		"One blow tells me how hard this hits. I'll watch it land and price the rest.",
		"One hit on the front and I'll know the rate.",
		"Let the first blow fall. It's the price list for everything after.",
	},
	["cls.priest.battle.w30.ward.007"] = {
		"keeps one hand empty, turned toward the fighters, as if ready to catch something thrown.",
		"leaves one hand free and open toward the front.",
	},
	["cls.priest.battle.w30.ward.008"] = {
		"Tell me if an arm goes numb or your sight turns strange. Some hurts don't show.",
		"Anything odd, say it. Numb fingers, a sour taste. I can't see everything.",
		"Not every hurt shows. Tell me the quiet ones.",
	},
	["cls.priest.battle.w30.ward.009"] = {
		"Not too close. If it turns, I want three paces of room and something to duck behind.",
		"Three paces of room, at least. More if it has a long arm.",
		"Close enough to reach them, far enough that it has to choose.",
	},
	["cls.priest.battle.w30.ward.010"] = {
		"Whoever drags in more than one, I'm writing your name in my little book.",
		"Bring them one by one, please. My prayers don't come in bulk.",
		"Pull a second one and I'll remember who did it.",
	},
	["cls.priest.battle.w30.ward.011"] = {
		"passes over every companion in turn, as if taking the register before a lesson.",
		"notes which of the fighters wears the heaviest armor, and which the lightest.",
		"takes stock of the company with one quick look, like a cook counting plates.",
	},
	["cls.priest.battle.w30.ward.012"] = {
		"If the front falls, the foe comes to me next. So the front doesn't fall.",
		"Keeping the front standing keeps me standing too. Selfish and holy in one.",
	},
	["cls.priest.battle.w30.ward.013"] = {
		"I'll start slow. Don't take it personally; I'm saving it for when you need it.",
		"An easy start from me. It's thrift, not laziness.",
		"If I look idle, I'm not. I'm keeping it in the bank.",
	},
	["cls.priest.battle.w30.ward.014"] = {
		"Nothing spent on scratches. Scratches are the front fighter's business.",
		"A small cut can wait, a deep one can't. Most of the art is telling them apart at a glance.",
		"Graze, ignore. Gash, answer. Keep it that simple.",
	},
	["cls.priest.battle.w30.ward.015"] = {
		"taps a companion's shoulder once in passing, a quiet promise, and falls back.",
		"gives the front fighter a nod that means: go, I've got you.",
		"touches the nearest ally's arm, light as a reminder, then steps away.",
	},
	["cls.priest.battle.w30.ward.016"] = {
		"If it runs, don't chase it. I can't follow you that far and keep you alive.",
		"Fleeing? Let it go. My reach ends about there.",
		"Stay where I can get to you. Glory past that point is your own affair.",
	},
	["cls.priest.battle.w30.ward.017"] = {
		"Opening blows aren't mine to throw. A mender who draws the anger turns one patient into two.",
		"Not my place to open. I'd only be volunteering for the wrong job.",
	},
	["cls.priest.battle.w30.ward.018"] = {
		"Fight as if I'm watching. I am.",
		"Every one of you is on my list. Nobody gets crossed off.",
		"I've counted you all. I mean to count the same number at the end.",
	},
	["cls.priest.battle.w30.ward.019"] = {
		"takes half a step to the side so no fighter's back blocks the view.",
		"stands where every companion can be reached in four strides or fewer.",
		"shifts a pace to the left, then back, settling on the spot with the widest view.",
	},
	["cls.priest.battle.w30.ward.020"] = {
		"Should it hit harder than it looks, my answer has to be ready before the second blow, not after.",
		"Ready before the second blow. Never after it.",
	},
	["cls.priest.battle.w30.ward.021"] = {
		"I'm at the back. Please don't make me come to the front; I'm useless there.",
		"If you see me in the front line, something has gone very wrong.",
		"The back row is mine. Nobody needs me further forward than that.",
	},
	["cls.priest.battle.w30.ward.022"] = {
		"The loud ones tell me when they hurt. The quiet ones I have to read.",
		"Some swear when they're struck, some go silent. I watch the silent ones hardest.",
		"Noise means alive. It's the hush I listen for.",
	},
	["cls.priest.battle.w30.ward.023"] = {
		"lifts a hand toward the front fighter in something between a blessing and a wave.",
		"murmurs each companion's name once, quietly, as though counting them in.",
	},
	["cls.priest.battle.w30.ward.024"] = {
		"Mind your footing. A fall costs me more than a cut.",
		"Keep your feet under you. I'm better at cuts than at broken ankles.",
		"Watch where you step. I mend cuts, not pride.",
	},
	["cls.priest.battle.w30.ward.025"] = {
		"If I fall here, they lose the one who'd have picked them up. Reason enough to stay out of the way.",
		"Nobody picks up the one who does the picking up. So I keep my distance.",
		"My own safety is their safety, in a roundabout way. Stay back.",
	},
	["cls.priest.battle.w30.ward.026"] = {
		"Give it a few blows to get angry at the front before you go all in.",
		"Let its anger settle on the front first. Then hit as hard as you like.",
		"Let the front take its temper first. Then pile in.",
	},
	["cls.priest.battle.w30.ward.027"] = {
		"settles at the edge of the fighting, where the noise is thinnest and the view is widest.",
		"drifts to the edge of the fray, eyes already busy.",
		"finds the quiet margin of the fight and stays there, watchful.",
	},
	["cls.priest.battle.w30.ward.028"] = {
		"Fighters say 'fine' until they drop. I'll trust my eyes, not their mouths.",
		"'I'm all right,' they say. Nobody in a fight is a reliable witness.",
	},
	["cls.priest.battle.w30.ward.029"] = {
		"Nobody dive in yet. Let me see how it hits.",
		"Give me one blow to read before you all pile on.",
		"Hold a moment. One exchange, so I know what I'm mending.",
	},
	["cls.priest.battle.w30.ward.030"] = {
		"Somewhere in this, one of them will forget I exist. That's the one who'll need me.",
		"Someone always forgets the healer is there. That's who I'll watch.",
	},
	["cls.priest.battle.w30.ward.031"] = {
		"fixes {g:his|her} gaze on the front fighter's shoulders, where a stagger shows first.",
		"watches the front fighter's knees rather than the foe; knees give warning first.",
		"studies the way the front fighter stands, ready to see the first sag.",
	},
	["cls.priest.battle.w30.ward.032"] = {
		"Spread out a little. One sweep shouldn't need four mendings.",
		"Don't bunch up. I'd rather close one wound than five of the same.",
		"Spread out. Make it hit one of you, not all.",
	},
	["cls.priest.battle.w30.ward.033"] = {
		"They'll take the blows. I'll take the blame if anyone falls. Seems fair.",
		"Their job is to get hit. Mine is to be blamed for it.",
	},
	["cls.priest.battle.w30.ward.034"] = {
		"Go. You're covered.",
		"Go on. Nobody here falls without me seeing it.",
		"Off you go. I have every one of you.",
	},
	["cls.priest.battle.w30.ward.035"] = {
		"picks a spot behind the front fighter and a little to one side, out of the arc of any sweep.",
		"stays out of the arc of the foe's reach, behind and aside.",
	},
	["cls.priest.battle.w30.ward.036"] = {
		"Two hurt together is where it gets hard. I'll pick the one still holding it.",
		"If two need me at the same moment, the front wins. The rest is guilt for later.",
		"One mending, two wounds: the front first, and an apology to the other.",
	},
	["cls.priest.battle.w30.ward.037"] = {
		"So many of you to watch. Kindly get hurt in turns.",
		"Such a crowd of you. Take turns needing me, would you?",
	},
	["cls.priest.battle.w30.ward.038"] = {
		"My job in the first seconds is mostly to do nothing, and do it well.",
		"Wait. Don't spend. Watch. The hardest prayer is the one held back.",
		"Doing nothing yet. It takes more discipline than it looks.",
	},
	["cls.priest.battle.w30.ward.039"] = {
		"lowers {g:his|her} voice to a running murmur, ready to turn it into a prayer at the first sign.",
		"keeps a low murmur going, a prayer waiting for its moment.",
	},
	["cls.priest.battle.w30.ward.040"] = {
		"If it turns on you, don't run toward me. Lead it the other way.",
		"Struck? Fine. Just don't drag it back here when you come for help.",
		"When it chases you, run away from me, not to me.",
	},
	["cls.priest.battle.w30.ward.041"] = {
		"A companion I don't know well is a harder patient. I can't tell how much they hide.",
		"Strangers hide their wounds. I'll watch them closer.",
	},
	["cls.priest.battle.w30.ward.042"] = {
		"gives the front fighter a moment's head start, then follows at a careful distance.",
		"waits for the clash at the front before taking a single step.",
		"lets the fighters go in first and counts to two before following.",
	},
	["cls.priest.battle.w30.ward.043"] = {
		"If you're aiming at me, you're not aiming at them. I'll take that trade.",
		"Come for me, then. Every blow on me is one they don't take.",
		"Me instead of them? Gladly.",
	},
	["cls.priest.battle.w30.ward.044"] = {
		"Long fight or short? Watch the first exchange and decide how much each mending can cost.",
		"Those opening exchanges tell me whether this is a sprint or a siege.",
	},
	["cls.priest.battle.w30.ward.045"] = {
		"Whoever goes down first, I'm already on my way. Try not to be first.",
		"Nobody's first to fall. Agreed? Good.",
		"Fall if you must. I'll be quick getting there.",
	},
	["cls.priest.muse.w30.bedside.001"] = {
		"A fever climbs whenever the watcher looks away. I've learned to look away only on purpose, and briefly.",
		"Fevers have a sense of timing. They wait until whoever is sitting up with them turns to fetch more water.",
	},
	["cls.priest.muse.w30.bedside.002"] = {
		"sorts through a small bundle of dried herbs by smell, setting aside the bitter ones that are good for fevers.",
		"crumbles a dry leaf between {g:his|her} fingers and sniffs it, judging, the way herbs for a sickbed are chosen.",
	},
	["cls.priest.muse.w30.bedside.003"] = {
		"The sick apologize. For the smell, for the bother, for needing the basin again. I've never found the answer that makes them stop.",
		"Of all the things the bedridden say, 'sorry for the trouble' is the one I hear most. It is also the one I like least.",
	},
	["cls.priest.muse.w30.bedside.004"] = {
		"Nobody ever sends for a priest with good news. I'd remember.",
		"Ever notice? The knock at a priest's door is never a celebration.",
	},
	["cls.priest.muse.w30.bedside.005"] = {
		"A family at a sickbed needs a job. Fetch water, warm the broth, find another blanket. Idle hands near a bed start wringing.",
		"I send the relatives for water they don't need to fetch. It gives the worry somewhere to walk.",
		"Worried people make poor company for the sick. Hand them a bucket and they become useful, and quieter.",
	},
	["cls.priest.muse.w30.bedside.006"] = {
		"Nobody tells acolytes how much of the work is turning people over. Every few hours, so the skin doesn't break. No prayer replaces it.",
		"Grace can close a wound in a moment. Keeping a bedridden man from getting sores takes a pair of arms and a schedule.",
	},
	["cls.priest.muse.w30.bedside.007"] = {
		"Age isn't a wound. I can't close it, and I won't pretend I might.",
		"There's no mending for being very old. Only company, and a softer pillow.",
		"Old age wants nothing from my prayers. A chair pulled up, and nobody hurrying.",
	},
	["cls.priest.muse.w30.bedside.008"] = {
		"The plague of Lordaeron came in the grain, the histories say. Priests there blessed the bread that would empty their towns.",
		"In Lordaeron, the stories go, the sickness arrived in sacks of grain. Some priest surely said grace over those loaves, and meant every word.",
	},
	["cls.priest.muse.w30.bedside.009"] = {
		"Some of Lordaeron's healers stayed with the plague-sick to the end, the stories go, and past it, when the sick got up again. I think of them whenever I'm tempted to leave a bedside early.",
		"In the plague years there were healers who never left the sickhouses. The tales don't agree on what became of them. They agree that they stayed.",
	},
	["cls.priest.muse.w30.bedside.010"] = {
		"Wash between one bed and the next, every time, even when it seems silly. Lordaeron paid for that rule, and every healer since has inherited it.",
		"Clean hands from bed to bed. It's the dullest rule in the craft, and the one the plague years wrote most clearly.",
	},
	["cls.priest.muse.w30.bedside.011"] = {
		"Feverish children ask the same question over and over. I answer it every time as if it were new. To them it is.",
		"A sick child will ask whether the dog has been fed ten times in an hour. The tenth answer matters as much as the first.",
	},
	["cls.priest.muse.w30.bedside.012"] = {
		"Water, a clean cloth, and someone who doesn't talk too much. That's most of a sickroom, and I'm usually the third thing.",
		"Sickrooms need three things: water, clean linen, and a quiet person. I bring the quiet.",
	},
	["cls.priest.muse.w30.bedside.013"] = {
		"Every sickroom smells the same in the end: vinegar, tallow, and old straw. I'd know it blindfolded.",
		"Vinegar on the floor, tallow on the sill, straw that should have been changed. The smell of a sickroom follows me for hours.",
	},
	["cls.priest.muse.w30.bedside.014"] = {
		"tests the warmth of a cup against the inside of {g:his|her} wrist before drinking, a habit carried over from sickbeds.",
		"touches the cup to the inside of {g:his|her} wrist first, the way one checks broth meant for someone who can't complain.",
	},
	["cls.priest.muse.w30.bedside.015"] = {
		"In a fever, people call for someone who isn't there. I don't pretend to be the one they want. I just say I'm here, and that seems to be enough.",
		"When the delirious call me by a stranger's name, I don't answer to it. I only stay where they can hear the chair creak.",
	},
	["cls.priest.muse.w30.bedside.016"] = {
		"After a long illness, the first thing I feel at the end is relief. The second is shame at the first. I've stopped apologizing to myself for either.",
		"Some deaths come as a mercy, and part of me says thank you before the rest of me can stop it.",
	},
	["cls.priest.muse.w30.bedside.017"] = {
		"The grieving need someone to be angry at. I'm usually standing nearest. I let them, and I don't carry the words away with me.",
		"Grief shouts at whoever is closest, and the priest is nearly always closest. It isn't about me. I remind myself of that twice.",
	},
	["cls.priest.muse.w30.bedside.018"] = {
		"'Did it hurt?' is the question every family asks. I tell them what I saw, and I choose which part I saw first.",
		"When they ask whether it was painful, I never lie. I do pick my order carefully: the quiet at the end, then the hard hours before it.",
	},
	["cls.priest.muse.w30.bedside.019"] = {
		"The bereaved hold up well at the grave. It's a month later, at the market, over a cheese the dead one liked, that they come apart. I try to be passing by then.",
		"Grief keeps a late calendar. The funeral is crowded; the tenth day after is empty. That's the day worth visiting.",
		"Everyone visits the mourners in the first week. I make a note to knock in the fifth, when the house has gone quiet.",
	},
	["cls.priest.muse.w30.bedside.020"] = {
		"I've eaten more funeral bread than any baker. Grieving families feed the priest; it's how they say what they can't.",
		"Every house of mourning sends me off with a loaf. I've stopped refusing. It's not about the bread.",
	},
	["cls.priest.muse.w30.bedside.021"] = {
		"Children ask the useful questions at a death. Where do the boots go? Who feeds the hens now?",
		"A grieving child wants to know who gets the hat. That's not heartless. That's the world being put back in order.",
	},
	["cls.priest.muse.w30.bedside.022"] = {
		"'It will be all right' is the one sentence I won't say at a bedside. 'I'm staying' is true, and it does most of the same work.",
		"I don't promise recoveries. I promise company. One of those I can always keep.",
		"Comfort that has to lie isn't worth the words it costs.",
	},
	["cls.priest.muse.w30.bedside.023"] = {
		"Families tell the dying they look better. I don't contradict them, and I don't join in. Somebody in the room has to be safe to ask.",
		"When the family says 'you'll be up by harvest', the patient's eyes find me. I don't nod. I take the hand, and they understand.",
	},
	["cls.priest.muse.w30.bedside.024"] = {
		"mouths a short, plain sentence, the kind said to a family waiting at a door, then mouths it again with one word changed.",
		"goes over a few words with silent lips, the way one practices bad news, and none of them seems to satisfy.",
	},
	["cls.priest.muse.w30.bedside.025"] = {
		"Some of the bereaved want me at the table. Some want me gone before the kettle boils. Learning to tell which, from the doorway, took longer than any rite.",
		"Comfort that won't leave when asked isn't comfort. I've learned to reach for my cloak at the first sign.",
	},
	["cls.priest.muse.w30.bedside.026"] = {
		"The bereaved keep setting out two cups for a while. I've never once said anything about it. The second cup is part of the grieving.",
		"When a widow lays the table for two, I sit in the empty place if she lets me, and I drink whatever she pours.",
	},
	["cls.priest.muse.w30.bedside.027"] = {
		"Three hundred pages of rites, and not one on what to say to a child at a grave. Thank you, book.",
		"A prayer for every harvest in here, and none for a mother who has just buried her child. Useless book.",
	},
	["cls.priest.muse.w30.bedside.028"] = {
		"I've been asked to sit with a dying plow horse. I sat. The farmer needed it more than the horse did, and so, maybe, did I.",
		"Not every deathbed has a person in it. Old dogs and plow horses get their vigils too, if someone asks. Someone always asks.",
	},
	["cls.priest.muse.w30.bedside.029"] = {
		"When a sickness runs through a camp, someone has to decide who sleeps in the sick tent. That someone tends to wear a robe.",
		"Fever in close quarters spreads faster than gossip. The first job isn't a prayer; it's moving the healthy to the far end.",
	},
	["cls.priest.muse.w30.bedside.030"] = {
		"Best sound at a sickbed? A patient complaining about the broth. Means the fever's let go.",
		"When a sick man asks for salt, he's turned the corner. Nobody near the end cares about salt.",
		"'This soup is cold.' Sweetest words in any sickroom.",
	},
	["cls.priest.muse.w30.bedside.031"] = {
		"rubs {g:his|her} palms together for a long moment, the old habit of warming hands before touching someone feverish, whether or not they ever get warm.",
		"holds both hands close together and works the fingers, as healers do before laying a hand on a fevered brow, so the touch won't startle.",
	},
	["cls.priest.muse.w30.bedside.032"] = {
		"rinses a scrap of cloth, wrings it, and lays it flat to dry, exactly square, as cloths are laid out in a well-kept sickroom.",
		"spreads a damp cloth smooth over one knee and folds it into thirds, a sickroom fold, quick and exact.",
	},
	["cls.priest.muse.w30.bedside.033"] = {
		"draws a slow line with one finger across {g:his|her} own brow, eyes half closed, the way one smooths the forehead of someone in a fever.",
		"touches the back of a hand to {g:his|her} own forehead out of habit, as if checking for fever, and finds nothing worth reporting.",
	},
	["cls.priest.muse.w30.bedside.034"] = {
		"sits on the very edge of whatever seat is nearest, the habit of someone who expects to be called to a bed at any moment.",
		"never quite settles, one foot drawn back, the posture of people who are often sent for.",
	},
	["cls.priest.muse.w30.bedside.035"] = {
		"pours a cup only a third full, the measure one pours for someone too weak to hold more, and studies it a moment before drinking.",
		"fills a cup by a careful third, a sickbed measure, and only then seems to remember it is meant for {g:himself|herself}.",
	},
	["cls.priest.muse.w30.bedside.036"] = {
		"Rule of the sickroom: if you feel faint, sit on the floor, not on the patient.",
		"First thing I teach any helper at a sickbed: where the basin is. Second: where the door is.",
	},
	["cls.priest.muse.w30.bedside.037"] = {
		"Fevers break, or people do. I've a strong preference, and I let the fever know it.",
		"Every fever ends one of two ways. I sit there and argue for the better one.",
	},
	["cls.priest.muse.w30.bedside.038"] = {
		"Don't whisper around the dying. They can hear you whispering, and it frightens them more than plain words.",
		"Speak normally near a sickbed. Whispering only tells the patient how bad it is.",
	},
	["cls.priest.muse.w30.bedside.039"] = {
		"The hardest sentence I say is 'it's time to send for the others'. After that, everything in the house changes speed.",
		"Knowing when to stop trying to cure and start keeping company is the whole art. Too early is cruel. Too late is crueler.",
	},
	["cls.priest.muse.w30.bedside.040"] = {
		"In the plague-touched lands, a vigil over the dead has an edge: you watch to make sure they stay down. I hope never to learn that kind of patience.",
		"Where the plague still lingers, watchers sit by the dead with something heavy within reach. I've heard it told without a trace of a joke.",
	},
	["cls.priest.muse.w30.bedside.041"] = {
		"Whatever else is said of the Argent Dawn, their healers sit with the plague-sick and don't ask anyone's banner. A good rule for any bedside.",
		"The Argent Dawn, people say, tend the plague-touched without asking which side they came from. Of everything I hear about them, that is the part I keep.",
	},
	["cls.priest.muse.w30.bedside.042"] = {
		"The histories of Stratholme are a sickbed story too: a prince who decided the sick were already dead. Every priest should read it once, and resolve never to be that sure.",
		"In Stratholme, the histories say, the sick were judged lost before they died, and killed alongside the healthy. I think of it whenever I'm tempted to call a patient hopeless.",
	},
	["cls.priest.muse.w30.bedside.043"] = {
		"loosens the knot of the cord at {g:his|her} waist a little, the way one loosens a collar for someone struggling to rest.",
		"tugs a fold of the robe loose at the throat, a small easing motion carried over from sickbeds.",
	},
	["cls.priest.muse.w30.bedside.044"] = {
		"looks at nothing for a long moment with an expression kept carefully empty, the face one wears in a doorway before speaking to a family.",
		"composes {g:his|her} face into something quiet and level, the face for bad news, then lets it go.",
	},
	["cls.priest.muse.w30.counsel.001"] = {
		"Most people who ask for advice already know what they'll do. What they want is someone to hear them say it out loud.",
		"Counsel is half listening and half waiting for the person to stumble on the answer they walked in with.",
		"People rarely need my advice. They need a quiet face to say their own answer to.",
	},
	["cls.priest.muse.w30.counsel.002"] = {
		"The hardest thing in counsel is not filling the quiet. People say the real thing just after the pause where I'd like to speak.",
		"Wait a moment longer than feels polite. That's when the true sentence usually arrives.",
		"A held quiet is the question I ask most often, and people answer it better than any I could put into words.",
	},
	["cls.priest.muse.w30.counsel.003"] = {
		"I carry other people's secrets the way a mule carries salt: it isn't mine, it's heavy, and I'm not to taste it.",
		"What people tell a priest stays with the priest. Nobody mentions that it also follows the priest on long walks, unasked.",
		"Everyone else on the road carries a pack. I carry a pack and the things people told me so they wouldn't have to keep them.",
	},
	["cls.priest.muse.w30.counsel.004"] = {
		"starts to say something, stops, and presses {g:his|her} lips together, as though a word someone else entrusted had nearly slipped out.",
		"catches {g:himself|herself} halfway through a sentence and lets it trail off, guarding something that isn't {g:his|hers} to tell.",
	},
	["cls.priest.muse.w30.counsel.005"] = {
		"There's a way of nodding that means \"go on\" and another that means \"I've heard enough.\" Learning the difference took me longer than any prayer.",
		"A small \"mm\" at the right moment does more than a page of wisdom. It tells the other person the door is still open.",
	},
	["cls.priest.muse.w30.counsel.006"] = {
		"The traveler who sits beside a priest at an inn table and starts with \"it's nothing, really\" is about to talk until closing.",
		"\"Sorry to bother you, but\" is the start of every long conversation I've ever had with a stranger.",
	},
	["cls.priest.muse.w30.counsel.007"] = {
		"When someone asks me what to do, the honest answer is often \"I don't know.\" I've learned to say it, and then to stay.",
		"\"I don't know\" is good counsel if you don't get up and leave right after saying it.",
	},
	["cls.priest.muse.w30.counsel.008"] = {
		"You don't have to tell me. But if you do, it stops with me.",
		"Say it or don't. Either way, nothing you say goes past me.",
	},
	["cls.priest.muse.w30.counsel.009"] = {
		"Some secrets are told to a priest so the teller can stop carrying them. I take them, and they are exactly as heavy as they were.",
		"A secret handed over isn't lighter; it's only shared. I've come to think that's the whole mercy of it.",
		"Telling a secret doesn't halve it. It doubles it, and one of the two copies goes off with me. That seems to be enough.",
	},
	["cls.priest.muse.w30.counsel.010"] = {
		"Some priests vow to say nothing at all for a season. I've always admired them, and always suspected I'd break it by asking for the salt.",
		"Those among the priesthood who keep the wordless vow say it isn't about not talking. It's about finding out how much of your talking was noise.",
	},
	["cls.priest.muse.w30.counsel.011"] = {
		"sits with hands folded and says nothing for a long while, the stillness of someone used to listening rather than speaking.",
		"keeps quiet so long and so comfortably that the quiet starts to look like a skill.",
	},
	["cls.priest.muse.w30.counsel.012"] = {
		"Advice given too early is just noise with good intentions. I try to wait until the person has run out of reasons first.",
		"Counsel needs a ripe moment. Offer it before someone has emptied out their excuses and it bounces off.",
		"Wise words dropped into someone still angry sink without a ripple. I wait for the anger to tire, then speak.",
	},
	["cls.priest.muse.w30.counsel.013"] = {
		"People take advice from priests the way they take bitter tea: politely, all at once, and then never again in their lives.",
		"My best advice is ignored, my worst remembered, and my offhand remarks get quoted back to me as wisdom. Counsel is a lottery.",
	},
	["cls.priest.muse.w30.counsel.014"] = {
		"The sharp word comes so easily when someone won't listen. I keep it behind my teeth. Not every truth has to cut.",
		"I could say exactly what's wrong with them, and be right. Being right is the cheapest thing a counselor can offer.",
	},
	["cls.priest.muse.w30.counsel.015"] = {
		"Start wherever you like. The middle is fine. I'll catch up.",
		"No need to begin at the beginning. Begin with whatever's loudest.",
	},
	["cls.priest.muse.w30.counsel.016"] = {
		"People tell me things on the road they'd never tell a neighbor. A stranger in a robe, gone by the next town, is safer than a friend.",
		"I'm easy to confide in because I'm leaving. Strangers trust the road to carry their secrets off with me.",
	},
	["cls.priest.muse.w30.counsel.017"] = {
		"Listening is the bigger half of this work, and the only half nobody thanks. Fair enough. Done properly, it's invisible.",
		"Nobody leaves praising how well they were listened to. They leave saying they feel better and don't know why. That's the craft.",
		"Of all the work, listening is the least seen. A good ear leaves no mark, just a person who walks off a little straighter.",
	},
	["cls.priest.muse.w30.counsel.018"] = {
		"tilts {g:his|her} head slightly to one side, the listening posture of someone who has heard a great many troubles and is ready for one more.",
		"settles into an easy, attentive stillness, as if someone might sit down at any moment with something to say.",
	},
	["cls.priest.muse.w30.counsel.019"] = {
		"Some things I've been told I'll take with me when I go. That is the bargain, and I made it gladly, though not lightly.",
		"What a priest keeps quiet becomes a kind of grave for other people's words. A kind one, I hope: nothing in it is ever dug up.",
	},
	["cls.priest.muse.w30.counsel.020"] = {
		"Half the counsel I'm asked for comes down to one question: have you asked them? Usually they haven't. Usually they'd rather ask me.",
		"Should they marry, should they move, should they forgive their brother. Most times the person to ask is standing somewhere else.",
	},
	["cls.priest.muse.w30.counsel.021"] = {
		"Saying nothing is sometimes the whole counsel. A hand on the table, a cup poured, and the quiet does the work words would spoil.",
		"There are troubles a sentence would only cheapen. For those I keep my mouth shut and my attention open.",
	},
	["cls.priest.muse.w30.counsel.022"] = {
		"My trade is listening, not judging. If you want to be told you're right, a friend comes cheaper.",
		"I'll listen to the whole thing. I just won't end it with \"and you were right.\" That part you'll have to supply.",
	},
	["cls.priest.muse.w30.counsel.023"] = {
		"The worst counsel I can give is the comforting lie. It soothes for an hour and costs them a year.",
		"A kind lie works fast and wears off badly. I'd rather give a true thing gently and watch it take longer.",
	},
	["cls.priest.muse.w30.counsel.024"] = {
		"tears a heel of bread in two out of habit, as if someone were about to sit across from {g:him|her} and talk.",
		"sets out a second cup without thinking, the reflex of someone who expects company with a trouble to share, then quietly puts it back.",
	},
	["cls.priest.muse.w30.counsel.025"] = {
		"The question behind the question is the one worth answering. Someone asks whether a vow can be broken and means: will anyone still respect me?",
		"People rarely ask the thing they came to ask. The first question is a scout; the real one waits further back to see if it's safe.",
	},
	["cls.priest.muse.w30.counsel.026"] = {
		"Quiet is not the same as listening. I can be silent and somewhere else entirely. Listening means staying put while the other person speaks.",
		"Plain quiet is cheap. The listening kind costs attention, and attention is the coin I run short of first.",
	},
	["cls.priest.muse.w30.counsel.027"] = {
		"Take your time. I'm not going anywhere I can't be late for.",
		"No rush. Whatever it is, it's waited this long; it can wait for you to find the words.",
	},
	["cls.priest.muse.w30.counsel.028"] = {
		"Being tired helps counsel more than I'd like to admit. People keep it short when the listener's eyes are drooping.",
		"The kindest counselors get the longest stories. I suspect a slightly bored face is the secret to brevity.",
	},
	["cls.priest.muse.w30.counsel.029"] = {
		"When someone tells me something shameful, the first thing they watch is my face. I've practiced keeping it the same as before.",
		"The kindest thing to do with a shameful secret is not to flinch at it. People will forgive you anything but that flicker.",
	},
	["cls.priest.muse.w30.counsel.030"] = {
		"opens {g:his|her} mouth to offer an opinion to nobody, thinks better of it, and closes it with a faint, satisfied air.",
		"starts to say something sharp about nothing in particular, then leaves the words where they are, as if for practice.",
	},
	["cls.priest.muse.w30.counsel.031"] = {
		"Advice has a slow fuse. People sometimes find, long after, that a sentence they shrugged off has finally made sense.",
		"Counsel is a seed you never see sprout. You say it, they leave, and if it grows at all it grows somewhere you'll never pass.",
	},
	["cls.priest.muse.w30.counsel.032"] = {
		"Your secret's safe. Mostly because I've already forgotten half of it, and the other half is boring.",
		"I keep secrets very well. Partly duty, partly because nobody ever asks me for them.",
	},
	["cls.priest.muse.w30.counsel.033"] = {
		"Acolytes learn to ask \"and then?\" It sounds like nothing. It has opened more locked troubles than any clever question.",
		"The best question I know is two words: \"what else?\" People always have a what else.",
	},
	["cls.priest.muse.w30.counsel.034"] = {
		"Counseling a friend is harder than counseling a stranger. With a stranger I can afford honesty; with a friend I'm afraid of losing them.",
		"Strangers get my clearest advice. Friends get the softened kind, which is less useful and more cowardly, and I give it anyway.",
	},
	["cls.priest.muse.w30.counsel.035"] = {
		"Other people's troubles stay in the ear a while after they've been told. I walk them off slowly, the way one walks off a meal too rich.",
		"Every trouble I'm told leaves an echo. Some are gone by the next crossroads; a few walk with me for a long way.",
	},
	["cls.priest.muse.w30.counsel.036"] = {
		"I'm not going to fix it. I'm going to stay here while you work out whether it can be fixed.",
		"I can't solve it for you. I can stay while you look at it properly, and that's more than it sounds.",
	},
	["cls.priest.muse.w30.counsel.037"] = {
		"A rebuke given in private can heal. The same rebuke given in front of others only teaches someone to hide better.",
		"Correct someone alone and they may change. Correct them before a crowd and all they'll change is who they're careful around.",
	},
	["cls.priest.muse.w30.counsel.038"] = {
		"nods thoughtfully at nothing for a moment, then stops, as if realizing the habit of listening has kept going with nobody to listen to.",
		"makes a small encouraging sound at nobody, the noise one makes to keep a halting speaker going, and looks faintly embarrassed by it.",
	},
	["cls.priest.muse.w30.counsel.039"] = {
		"The secrets that weigh most are not the dark ones. It's the small, silly ones people are ashamed of: a debt, a jealousy, a fear of dogs.",
		"People expect a priest to hear terrible secrets. Mostly I hear small ones, held so long they've grown teeth.",
	},
	["cls.priest.muse.w30.counsel.040"] = {
		"Sometimes the right counsel is \"go and tell them yourself.\" It's the counsel people like least and need most.",
		"I won't carry an apology for anyone. I'll walk them to the door, if they like, but the words have to be theirs.",
	},
	["cls.priest.muse.w30.counsel.041"] = {
		"Ask me anything except what to name the baby. I've run out of names and given up on diplomacy about the bad ones.",
		"Counsel on anything but baby names. People never forgive an honest opinion on those.",
	},
	["cls.priest.muse.w30.counsel.042"] = {
		"There's power in knowing what people have told me. I could do harm with a single repeated sentence. Keeping quiet is the vow I keep choosing.",
		"One repeated secret could ruin someone. I know a few such sentences, and so I measure even my jokes.",
	},
	["cls.priest.muse.w30.counsel.043"] = {
		"I used to answer every question I was asked. Now I answer about half and meet the rest with a question back. Both sides learn more.",
		"A question returned is often better counsel than an answer. It hands the person back their own mind, a little tidier.",
	},
	["cls.priest.muse.w30.counsel.044"] = {
		"sits very upright for a time, saying nothing at all, as if keeping a small vow of saying nothing that nobody else knows about.",
		"keeps {g:his|her} lips shut with deliberate care for a while, the private discipline of someone practicing holding {g:his|her} tongue.",
	},
	["cls.priest.muse.w30.counsel.045"] = {
		"rubs the bridge of {g:his|her} nose, the gesture of someone who has been carrying another's story and has just set it down.",
		"rolls {g:his|her} shoulders slowly, as though easing off the weight of something told in confidence.",
	},
	["cls.priest.muse.w30.counsel.046"] = {
		"practices a gentle, level expression, the face one keeps while hearing something difficult, and holds it until it feels natural.",
		"smooths {g:his|her} face into a calm, unjudging stillness and tests it the way one tests a hinge.",
	},
	["cls.priest.muse.w30.counsel.047"] = {
		"leaves room beside {g:him|her} without thinking about it, the habit of someone strangers often choose to sit next to.",
		"shifts aside to make space for nobody, out of the habit of being the person strangers sit beside to talk.",
	},
	["cls.priest.muse.w30.counsel.048"] = {
		"Advice is free. Taking it costs extra, and nobody ever pays.",
		"I give advice freely. It's the taking that nobody can afford.",
	},
	["cls.priest.muse.w30.doubt.001"] = {
		"The dry seasons come without warning and stay as long as they like. Through them the work goes on exactly the same, which is either the proof of faith or its replacement.",
		"There are stretches when prayer is sowing a field that won't sprout. The elders' only counsel: sow anyway, and don't dig up the seeds to check.",
	},
	["cls.priest.muse.w30.doubt.002"] = {
		"I keep my doubts out of sight of the frightened. Not to deceive them. A sick man doesn't need to hear that his healer had a bad week.",
		"My doubts are mine to carry. Whoever comes to me scared gets the steady face, and I sort out my own questions later, alone.",
	},
	["cls.priest.muse.w30.doubt.003"] = {
		"I've never doubted that something answers. I doubt the one doing the asking: whether I'm asking for the right things, for the right reasons.",
		"My doubt was never aimed upward. It points at me: at my motives, my pride, the way I enjoy being needed.",
	},
	["cls.priest.muse.w30.doubt.004"] = {
		"The Scarlet Crusade never doubts anything. Every time I'm tempted to envy a perfectly sure believer, I think of them, and the envy passes.",
		"The Scarlet Crusade cured me of wanting certainty. They have more of it than anyone, and look what it made of them.",
	},
	["cls.priest.muse.w30.doubt.005"] = {
		"I caught myself judging a traveler who didn't bow his head over his meal. Small, ugly, very sure of itself. That's how it starts, the thing I fear most in priests.",
		"The moment I feel sure I pray more correctly than someone else, I stop and say nothing for a while. That sureness grows teeth if fed.",
	},
	["cls.priest.muse.w30.doubt.006"] = {
		"Gratitude, practiced: a stranger gave me correct directions, the bread was only a little stale, nothing bit me. I said thank you for all three, out loud, feeling slightly ridiculous.",
		"I keep a small habit of thanks for the dullest mercies: a seat, a dry patch of ground, a door that didn't stick. They're the ones nobody else remembers to mention.",
	},
	["cls.priest.muse.w30.doubt.007"] = {
		"I made myself a vow nobody knows about: never to refuse a prayer when asked, however silly the request. It has made me pray for a great many chickens.",
		"My private vow: any prayer anyone asks for, they get, no questions. Lost goats, a sulking mule, a cousin's cooking. All of it sent upward with a straight face.",
	},
	["cls.priest.muse.w30.doubt.008"] = {
		"One small vow I keep: no complaining about the road until I've first said thanks for something on it. Usually, by the time I've found the thing, the complaint has gone stale.",
		"A promise I made myself: thanks before grumbling, every time. It has slowed my grumbling to a crawl, which may have been the point.",
	},
	["cls.priest.muse.w30.doubt.009"] = {
		"I broke one of my small vows and found I had to forgive myself before I could keep it once more. Nobody mentions that part of the discipline.",
		"A broken vow isn't the end of it. The harder part is taking it up afterward without making a drama of the shame.",
	},
	["cls.priest.muse.w30.doubt.010"] = {
		"The calling is less a flame than a list of chores. Pray, study, mend the robe, pray. Whatever is sacred in it hides in the repetition.",
		"Nobody tells you a calling is mostly upkeep. You show up, do the small things, show up. Whatever is holy about it lives in the showing up.",
	},
	["cls.priest.muse.w30.doubt.011"] = {
		"When a prayer is answered, the doubt doesn't go away; it changes shape. Why this one, and not the one I asked for so much harder?",
		"An answered prayer brings its own question with it: then why not the other? I've never found a reply that didn't sound like an excuse.",
	},
	["cls.priest.muse.w30.doubt.012"] = {
		"When the doubts get loud I write them down, plainly, in the back of the book. Seen in ink they are usually smaller, and some of them are actually good questions.",
		"My doubts go on the last pages of the book, where I can find them. Reading them back later, I'm surprised how many turned out to be honest questions rather than threats.",
	},
	["cls.priest.muse.w30.doubt.013"] = {
		"There are days I can't tell faith from habit. Then I remember that habit is just faith that has stopped needing to announce itself.",
		"Is it belief or routine that gets me down on my knees? I've stopped caring. The knees can't tell, and they're the ones doing the work.",
	},
	["cls.priest.muse.w30.doubt.014"] = {
		"I don't own my belief. I choose it, over and over, and some choosings take longer than others.",
		"Belief, for me, is less a possession than a decision I keep remaking. Mostly it's quick. Now and then it takes a whole walk to reach.",
	},
	["cls.priest.muse.w30.doubt.015"] = {
		"Priests who never doubt seem lighter than the rest. Until a question comes they can't answer, and then they have nothing to bend with, so they break.",
		"The unshakable ones look enviable until the first real blow. Doubt, it turns out, is what lets a faith bend instead of snapping.",
	},
	["cls.priest.muse.w30.doubt.016"] = {
		"Answers tend to arrive late and in the wrong wrapping. Ask for courage and you may get a long, dull stretch that teaches you to stay put. You only recognize the parcel afterward.",
		"Whatever answers never uses the shape I asked for. Weeks on, I look back and find the reply sitting there, plainly delivered, and ignored by me.",
	},
	["cls.priest.muse.w30.doubt.017"] = {
		"The elders teach that a lack of reply is also an answer. It's a very convenient teaching for whoever isn't replying. I believe it anyway, most of the time.",
		"'No reply is a reply,' the teachers say. I've noticed the sentence works suspiciously well in every direction.",
	},
	["cls.priest.muse.w30.doubt.018"] = {
		"When children ask whether anything really listens, I give the honest answer: I don't know, but asking has made me a better listener. They always look disappointed. Fair enough.",
		"Children ask the best question: is anybody there? I tell them the truth, which is that I keep checking. They find this very unsatisfying.",
	},
	["cls.priest.muse.w30.doubt.019"] = {
		"The danger isn't praying too little. It's praying a great deal and starting to admire myself for it.",
		"Beware the priest who knows exactly how many prayers they've said. Pride loves a tally.",
	},
	["cls.priest.muse.w30.doubt.020"] = {
		"opens {g:his|her} mouth to pray, finds nothing ready, shrugs, and kneels anyway, waiting for the words to catch up.",
		"starts to speak, stops with nothing to say, and simply bows {g:his|her} head instead, letting that serve.",
	},
	["cls.priest.muse.w30.doubt.021"] = {
		"turns a knotted cord between {g:his|her} fingers, one knot for each small promise, and tightens the one that has grown loose.",
		"works at a frayed knot on the cord at {g:his|her} wrist until it holds firm, as some priests do with their private vows.",
	},
	["cls.priest.muse.w30.doubt.022"] = {
		"sits frowning at nothing, with the look of someone losing an argument to a voice that hasn't said a word.",
		"mutters a few objections into the quiet, pauses for a rebuttal that never comes, and seems, oddly, to concede.",
	},
	["cls.priest.muse.w30.doubt.023"] = {
		"Doubt has walked beside me so long I've grown fond of it. It asks good questions and never steals the food.",
		"My doubt is a quiet traveling companion. It doesn't argue much. It just raises an eyebrow now and then, and I check my reasoning.",
	},
	["cls.priest.muse.w30.doubt.024"] = {
		"Some say the calling finds you. Mine seems to have found me and then wandered off to look at something else. I keep doing the work until it remembers.",
		"The calling isn't loud every day. Mostly it's a faint tug, easy to mistake for stubbornness. I follow it anyway.",
	},
	["cls.priest.muse.w30.doubt.025"] = {
		"The dry spell never ends with a sign. I just notice, in some ordinary moment, that I've been praying easily for days and didn't mark when it began.",
		"Nobody rings a bell when the drought lifts. I only realize later that the prayers have been going easily for a while, and I missed the start.",
	},
	["cls.priest.muse.w30.doubt.026"] = {
		"Belief comes and goes. Behavior doesn't have to. I've learned to keep the second steady while the first wanders.",
		"When I can't believe, I act as someone who does, the way one keeps a friend's garden watered while they travel.",
	},
	["cls.priest.muse.w30.doubt.027"] = {
		"One rule for my prayers: never say anything in them I wouldn't say to a friend's face. They've become shorter and a good deal ruder.",
		"My prayers have one law: no flattery. Whatever listens has no use for it, and I'd only be practicing lying.",
	},
	["cls.priest.muse.w30.doubt.028"] = {
		"Thank you. For what, exactly, I'll work out later.",
		"Thanks. Not for anything in particular. Just in general.",
	},
	["cls.priest.muse.w30.doubt.029"] = {
		"Hello, doubt. Sit down; you can come along, but you're not steering.",
		"Doubt, my old friend. Walk with me, but quietly.",
	},
	["cls.priest.muse.w30.doubt.030"] = {
		"The hardest discipline isn't fasting or long vigils. It's doing the good work where nobody will ever know, and not minding.",
		"Anyone can be devout in front of a crowd. The test is the quiet, unseen kindness that earns no thanks and wants none.",
	},
	["cls.priest.muse.w30.doubt.031"] = {
		"Even in the worst stretch of doubt my hands still fold at the right moments. I find that either touching or faintly insulting.",
		"My mind may doubt, but my hands are devout. They go on making the old gestures without consulting me.",
	},
	["cls.priest.muse.w30.doubt.032"] = {
		"I never promise anyone that a prayer will work. The moment I do, I've stopped praying and started selling.",
		"'It will be well' is a sentence I've struck from my vocabulary. I can promise to ask. I can't promise the answer.",
	},
	["cls.priest.muse.w30.doubt.033"] = {
		"Most of my unanswered prayers I've forgotten. A few I keep like stones in a pocket, and turn over when I'm tempted to feel sure of anything.",
		"I hold on to a handful of prayers that went unanswered. Not out of bitterness. They're good ballast against pride.",
	},
	["cls.priest.muse.w30.doubt.034"] = {
		"stares at {g:his|her} open hands for a while, turns them over once, and folds them again with a small shake of the head.",
		"lets the prayer trail off unfinished, considers the quiet for a long moment, then finishes it anyway, word by careful word.",
	},
	["cls.priest.muse.w30.doubt.035"] = {
		"gives a brisk private nod upward, the kind of thanks that neither asks for nor expects a reply.",
		"lifts {g:his|her} eyes for a moment and gives a small, decided nod, the kind one gives a neighbor for a favor too small to mention.",
	},
	["cls.priest.muse.w30.doubt.036"] = {
		"When a prayer seems to answer in exactly the words I hoped for, I grow suspicious. It sounds too much like my own voice.",
		"Answers that agree with me completely are the ones I trust least. Whatever listens has never once been that flattering.",
	},
	["cls.priest.muse.w30.doubt.037"] = {
		"A vow of mine: I finish every prayer I start, however it's interrupted. Some have been finished hours late, in odd places, in the middle of something else entirely.",
		"Every prayer I begin gets finished: a little vow of mine. Some have waited a whole day for their last line.",
	},
	["cls.priest.muse.w30.doubt.038"] = {
		"Quiet on your side lately. I'll keep talking regardless.",
		"Not much back from you these days. Fine. I'm patient.",
	},
	["cls.priest.muse.w30.doubt.039"] = {
		"The calling asks less of my knees than of my temper. Kneeling I can do for an hour. Holding my tongue with a fool takes real devotion.",
		"Whoever thinks a priest's hardest discipline is prayer has never watched one bite back a sharp reply to a rude stranger.",
	},
	["cls.priest.muse.w30.doubt.040"] = {
		"begins to fold {g:his|her} hands, hesitates halfway, and leaves them like that, neither open nor closed, for a long moment.",
		"holds {g:his|her} hands half folded, undecided, as if the gesture itself were a question still being considered.",
	},
	["cls.priest.muse.w30.doubt.041"] = {
		"draws a small mark on the inside of {g:his|her} wrist with a fingertip, the private reminder of some promise, and lets the sleeve fall over it.",
		"touches the inside of one wrist briefly, as if pressing a seal on a promise nobody else knows about.",
	},
	["cls.priest.muse.w30.doubt.042"] = {
		"pauses over a mouthful of water, holds the cup a moment longer than needed, and gives a short, private thanks for it.",
		"turns a crust of bread over in {g:his|her} fingers, says a word of thanks for it, and eats it slowly to make the word true.",
	},
	["cls.priest.muse.w30.doubt.043"] = {
		"looks up from prayer with a faint frown, like someone who has just heard a familiar voice answer in an unfamiliar way.",
		"pauses mid-prayer, head tilted, as if a word had come back changed, and turns it over before going on.",
	},
	["cls.priest.muse.w30.doubt.044"] = {
		"speaks a few words of prayer aloud, stops, and repeats them silently instead, as if they sounded too sure of themselves out loud.",
		"tries a phrase aloud, winces faintly at how confident it sounds, and goes on in a quieter voice.",
	},
	["cls.priest.muse.w30.doubt.045"] = {
		"Thank you for the small one. I noticed.",
		"That was you, wasn't it. Thanks. Small, but I saw it.",
	},
	["cls.priest.muse.w30.doubt.046"] = {
		"I promised. I'll keep it, even if nobody's checking. Especially then.",
		"A promise made in private is still a promise. Up I get.",
	},
	["cls.priest.muse.w30.doubt.047"] = {
		"I don't understand you. I'm going to keep at it anyway. Fair warning.",
		"You make no sense to me some days. I'll keep showing up regardless.",
	},
	["cls.priest.muse.w30.doubt.048"] = {
		"If I'm ever completely certain of anything, somebody please take my book away.",
		"Certain? Me? Give it time. That passes.",
	},
	["cls.priest.muse.w30.doubt.049"] = {
		"For bread with no mold on it, thanks. It's been a while.",
		"Bread with nothing green on it. I'll take that as a sign of favor.",
	},
	["cls.priest.muse.w30.doubt.050"] = {
		"No answer. I'll put that down as 'think about it'.",
		"Nothing, as usual. I'll take it as a 'maybe'.",
	},
	["cls.priest.muse.w30.dwarf.001"] = {
		"Dwarven clerics took the Light from human teachers during the Second War. A human hands you a faith like a gift. A dwarf turns it over, checks the seams, and keeps it if it holds.",
		"The Light reached Ironforge in the baggage of an alliance. Most things dwarves find worth keeping arrived the same way: on a cart, with a contract.",
		"Humans brought the Light under the mountain. Dwarves added the furnace.",
	},
	["cls.priest.muse.w30.dwarf.002"] = {
		"raps a knuckle twice on {g:his|her} belt buckle before bowing the head, the way some dwarven priests knock before walking into a prayer.",
		"knocks softly on the nearest hard thing, a habit among Ironforge clerics: one for the mountain, they say, and one for the Light.",
		"taps two knuckles on a boot sole, nods to nobody, and only then lowers {g:his|her} eyes, a dwarf making sure the door is answered before going in.",
	},
	["cls.priest.muse.w30.dwarf.003"] = {
		"The Explorers' League came back from Uldaman saying dwarves were shaped from stone by the titans. Some priests in Ironforge took that hard. I found it oddly comforting: made on purpose, by careful hands.",
		"If the League's scholars are right and the titans carved the first dwarves, then the Light came later, like a guest invited into a house already built.",
		"Titans made the mountain folk, the archaeologists say. The Light taught them what to do with the time. I don't see why a dwarf can't keep both.",
	},
	["cls.priest.muse.w30.dwarf.004"] = {
		"A blessing on the ale? It's been blessed since the brewer tapped the cask. I only check the work.",
		"Dwarven priests bless the first mug of a new cask. Tradition. Then the second, for thoroughness.",
		"Every keg in Ironforge has had a prayer said over it by somebody. Not always a priest. Usually a thirsty one.",
	},
	["cls.priest.muse.w30.dwarf.005"] = {
		"Magni Bronzebeard funds the Mystic Ward and the dig sites with the same hand. A very dwarven idea of reverence: honor the past, and also excavate it.",
		"The king under the mountain gives his priests a hall and his explorers a fortune. Clerics grumble now and then about which got more. Never loudly.",
		"Magni wants to know where dwarves come from. Priests want to know where they're going. The court keeps both busy.",
	},
	["cls.priest.muse.w30.dwarf.006"] = {
		"Dwarves have a ward against fear that the Light grants no other people. Some say a dwarf is already too stubborn to be frightened, and the Light just makes it official.",
		"Dwarven priests are granted a guard against terror. I suspect it's mostly a formality. Fear has never found much purchase in a dwarven skull.",
		"A ward against fear, given to the most fearless folk under the mountain. The Light has a sense of humor, or a sense of whom it can trust with one.",
	},
	["cls.priest.muse.w30.dwarf.007"] = {
		"The Dark Iron called on Ragnaros and got a master who answers every time, with fire. When the Light is quiet, I think of the Blackrock depths and decide that quiet is fine.",
		"Dark Iron priests serve the flame under Blackrock. They're dwarves too; that's what chills me. A people can choose its faith badly and keep the beards.",
		"Same stone, same braids, a different fire. Every dwarven cleric thinks about the Dark Iron sooner or later and prays a bit more carefully afterward.",
	},
	["cls.priest.muse.w30.dwarf.008"] = {
		"The Wildhammer keep older, wilder ways. Cousins. Lovely folk. Keep them away from the incense.",
		"Ask a Wildhammer why Ironforge prays under a roof and you'll get a lecture on open air. Cousins are like that.",
		"Bronzebeard or Wildhammer, a dwarf is a dwarf. Only one of them washes before the rites, mind.",
	},
	["cls.priest.muse.w30.dwarf.009"] = {
		"The Light grants dwarven and human priests one prayer that's only for themselves. A dwarf says it the way one swears at a stuck door: short, sincere, and hoping nobody heard.",
		"One prayer for my own hide, when it comes to that. Dwarves call it the last mug at the bar: you only order it when you've no choice.",
		"Even dwarven priests get one prayer for the self. Clerics in the Mystic Ward say it should come through gritted teeth, or not at all.",
	},
	["cls.priest.muse.w30.dwarf.010"] = {
		"smooths {g:his|her} braids and tucks a small holy charm deeper into them, where a dwarf keeps the things that matter.",
		"works a braid loose and reties it carefully, a dwarven habit of tidying something before speaking to the Light.",
		"rubs a thumb along a small holy token stitched to {g:his|her} sleeve, worn smooth with use, and gives a short grunt of approval.",
	},
	["cls.priest.muse.w30.dwarf.011"] = {
		"Prayer, to a dwarf, is a bit like tempering: heat, then the quench, then do it over until the metal stops arguing.",
		"The smiths of Ironforge say a good blade is folded a hundred times. A good priest, the clerics answer, is folded more, and complains more.",
		"Faith is metalwork, if a dwarf is honest about it. Mostly hammering. Now and then, something takes an edge.",
	},
	["cls.priest.muse.w30.dwarf.012"] = {
		"Since Gnomeregan fell, the priests of Ironforge have patched up more gnomes than anyone planned for. Small patients. Very loud about the details.",
		"A gnome with a burn wants the theory of the mending before the mending. Dwarven priests learned patience the hard way after Gnomeregan.",
		"Gnomes ask whether the Light can be measured. I tell them to try. Some of them still are.",
	},
	["cls.priest.muse.w30.dwarf.013"] = {
		"Bronzebeard, Wildhammer and Dark Iron once tore Ironforge apart over a throne. The Light came long after. I sometimes wonder whether it could have stopped that war, or would only have blessed all three sides.",
		"The War of the Three Hammers split dwarves into three peoples. If a faith can't make cousins sit at one table, I'm not sure what it's for. Then I remember that it's slow work.",
		"Three hammers, three peoples, one mountain. Dwarven priests are taught the history before the prayers, so they know what the prayers are up against.",
	},
	["cls.priest.muse.w30.dwarf.014"] = {
		"lifts an imaginary mug in a short, solemn toast to the Light, then seems to regret that it's imaginary.",
		"raises a hand as if hefting a tankard, mutters a dwarven grace for absent ale, and lowers it again with dignity.",
		"pats {g:his|her} belt where a flask ought to hang, finds the spot empty, and offers the Light a rueful look instead.",
	},
	["cls.priest.muse.w30.dwarf.015"] = {
		"Dwarves bury their dead in stone, and their priests say the words over the stone, not the body. The mountain keeps the rest. It's the one part of the rites I never rush.",
		"A dwarven grave is cut, not dug. The cleric's words are cut too: few, deep, meant to last.",
		"When a dwarf dies, the clergy says the Light walks them home into the rock. Not a metaphor, to some of the old families. To me, a comfort either way.",
	},
	["cls.priest.muse.w30.dwarf.016"] = {
		"Light hold the roof up. Old miner's grace; the clerics borrowed it and never gave it back.",
		"May the Light keep your lamp lit and your tunnels dry. It's what Ironforge says instead of farewell.",
		"Strike true and pray short. That's a priest's whole training, by the reckoning of half the taverns in Dun Morogh.",
	},
	["cls.priest.muse.w30.dwarf.017"] = {
		"A dwarf likes a miracle with a ledger attached. The Light keeps no ledger, which drove the first dwarven clerics half mad, the stories say, and the other half devout.",
		"Dwarves want proof the way others want comfort. The Light doesn't hand out proof. It hands out results, which a dwarf will grudgingly accept as the next best thing.",
		"Show a dwarf a wonder and the first question is how it's done. The Light has never answered that one. Ironforge's clerics have stopped expecting it to.",
	},
	["cls.priest.muse.w30.dwarf.018"] = {
		"kneels with a dwarf's deliberate care, one knee then the other, like lowering a heavy crate, and rises the same way when the prayer is done.",
		"goes down on one knee with a grunt and a word to the Light, half reverence, half complaint about the knee.",
		"settles onto both knees as solidly as a dwarven pillar set in its footing, and does not move again until the prayer is quite finished.",
	},
	["cls.priest.muse.w30.dwarf.019"] = {
		"Troggs keep crawling up out of the deep places, the miners say, as if the mountain were turning out its pockets. A dwarven priest learns to bless a pick handle and mean it.",
		"Down in the dark under Dun Morogh there are things the Light hasn't met yet. Dwarven clerics take a lamp and a prayer and go to make the introductions.",
		"Every dwarven cleric ends up blessing a mine sooner or later. Most of the blessing is telling the miners to shore up the timbers.",
	},
	["cls.priest.muse.w30.dwarf.020"] = {
		"Elves have a goddess who watches from above. Dwarves have the Light and four feet of rock overhead. I know which keeps the drips off.",
		"A goddess is all very well. Can she hold up a ceiling? The Light, by my reckoning, has held up Ironforge for a good while.",
		"Silver goddesses are very pretty. I'll take a faith that comes with a forge.",
	},
	["cls.priest.muse.w30.dwarf.021"] = {
		"A long life of service in the Light, and the thing I've learned is that dwarves were right to be slow about it. Fast faith cracks. Mine has settled like a good foundation.",
		"After long service, a dwarven priest stops talking to the Light and starts arguing with it, the way one argues with an old friend over a pint. It argues back, now and then.",
		"Long service under the Light has worn my prayers down to a few words, like steps in an old stair. Dwarves call that good wear.",
	},
	["cls.priest.muse.w30.dwarf.022"] = {
		"The Great Forge has not gone cold in living memory. Ironforge clerics say the Light works the same way: banked, never out, waiting for someone to work the bellows.",
		"Faith as a banked fire: the dwarven way of putting it. Quiet doesn't mean gone. It means somebody covered the coals.",
	},
	["cls.priest.muse.w30.dwarf.023"] = {
		"squints at {g:his|her} hands as if they were a piece of work brought in for inspection, turns them over, and decides they'll pass for another round of the Light's work.",
		"cracks {g:his|her} knuckles one by one, the sound of a dwarf getting ready for honest labor, holy or otherwise.",
	},
	["cls.priest.muse.w30.dwarf.024"] = {
		"Aye, a dwarf in a robe. No, I won't bless your pickaxe. Fine. A small blessing.",
		"Ironforge priests aren't solemn. We're just quiet while the ale settles.",
	},
	["cls.priest.muse.w30.forsaken.001"] = {
		"For a while the Lich King's voice filled every corner of my head. Now there's room, and I've put prayers in it. Small ones, so far. It's a big room.",
		"Every prayer I say is one he didn't order. That alone makes them worth saying.",
		"The prayers came back slowly once the Lich King's grip broke, like feeling returning to a numb limb. Some of them still tingle when I use them.",
	},
	["cls.priest.muse.w30.forsaken.002"] = {
		"Some Forsaken priests served the Light in Lordaeron while they lived and remember the words. Others learned them dead. The Light does not seem to check which.",
		"Before the plague there were priests in every Lordaeron village, blessing harvests and newborns. Now the dead do the blessing, for whoever will let them.",
	},
	["cls.priest.muse.w30.forsaken.003"] = {
		"The Forgotten Shadow asks nothing about what I was. It only asks what I'll do with what's left. That's more mercy than the living show.",
		"The Light kept a list of what I ought to be. The shadow keeps no list. Hard not to prefer the one that stopped counting.",
		"The Forgotten Shadow is a faith for those who were thrown away. It doesn't promise to make me whole. It promises I won't be thrown away twice.",
	},
	["cls.priest.muse.w30.forsaken.004"] = {
		"laces cold fingers together for a prayer, and a knuckle cracks loudly enough to sound like an objection.",
		"folds {g:his|her} hands for a prayer and has to coax two stubborn fingers into place, as if dressing someone else.",
	},
	["cls.priest.muse.w30.forsaken.005"] = {
		"Living priests pause between lines to draw air. I don't need to, so my prayers come out in one long flat stream unless I remember to stop.",
		"My voice rasps on the long words. The holy doesn't seem to mind the rasp. The listeners do.",
		"A dead throat makes every prayer sound like a complaint. I've learned to choose short words and let the meaning do the rest.",
	},
	["cls.priest.muse.w30.forsaken.006"] = {
		"The Light and I are like a landlord and a tenant who moved out badly. It still answers when I knock. It never asks me in.",
		"Calling on the Light, for one of the dead, is like carrying a live coal to show someone the way. It works. It is not pleasant for the hand.",
	},
	["cls.priest.muse.w30.forsaken.007"] = {
		"The Dark Lady gave the Forsaken back their wills. What I do with mine is my own business, and I've decided some of it should be mercy.",
		"Sylvanas asks for loyalty, not prayers. I give her the first and keep the second for whoever needs them.",
		"Sylvanas freed the Forsaken and never said what to do with the freedom. Some chose revenge. I chose this, which looks a lot like revenge on death itself.",
	},
	["cls.priest.muse.w30.forsaken.008"] = {
		"pulls a loose stitch tight along {g:his|her} forearm, bites off the thread, and smooths the sleeve back down over it.",
		"tests a seam of dark thread at the wrist with a thumbnail, finds it holding, and goes back to stillness.",
		"threads a needle with steady, bloodless fingers and closes a small split in the skin of {g:his|her} own hand, neat as a hem.",
	},
	["cls.priest.muse.w30.forsaken.009"] = {
		"The Scarlet Crusade prays to the same Light I call on, and they pray for my second death. I wonder which of us it finds more tiresome.",
		"A Scarlet priest would burn me on sight and then go mend a child. One half of that I can hate. The other half I recognize.",
	},
	["cls.priest.muse.w30.forsaken.010"] = {
		"I can lay a cold touch on myself that weakens whoever strikes me. A Forsaken gift. The living strike the Forsaken readily enough that it gets plenty of use.",
		"That touch of weakness is just the grave's chill, lent out on purpose. Whoever hits me borrows a little of being dead.",
	},
	["cls.priest.muse.w30.forsaken.011"] = {
		"Of all the things to be able to send at a foe, a plague. The Forsaken were made by one. I use it, and the irony never amuses me as much as I expect.",
		"The devouring sickness I can call eats at the foe and feeds me. It feels like the plague came back to apologize, badly.",
		"A dead priest who spreads sickness: the Scarlet Crusade would call it proof. I call it returning a loan to the world, with interest.",
	},
	["cls.priest.muse.w30.forsaken.012"] = {
		"In Undercity the apothecaries brew a new plague for the Scourge and, some whisper, for the living too. Anyone who mends and lives beside that learns to keep both hands busy.",
		"The Royal Apothecary Society and the priests of Undercity rarely share a table. They make death more efficient; we try to make it slower.",
	},
	["cls.priest.muse.w30.forsaken.013"] = {
		"Children of the living stare at me as if I might come apart. Some days I might. I stand very still until they look away.",
		"The living thank me for mending them and then rub their arm where I touched it. I've stopped taking it personally. Mostly.",
		"Living mothers pull their children behind their skirts when I pass. I don't blame them. I do walk a little straighter.",
	},
	["cls.priest.muse.w30.forsaken.014"] = {
		"Funerals are awkward when the priest is also, technically, dead.",
		"I do burials at a discount. Professional interest.",
	},
	["cls.priest.muse.w30.forsaken.015"] = {
		"I bless graves now with a certain feeling of trespass. I know one from the inside. I know they don't always stay closed.",
		"A blessing on a grave is meant to keep its sleeper at rest. Mine never got one. For others I say the words properly.",
		"When I bless a grave I add a quiet word of my own, meant for whatever might come knocking from below: stay down, it's better.",
	},
	["cls.priest.muse.w30.forsaken.016"] = {
		"Every Forsaken remembers the first sight after rising. Mine had nothing holy in it at all. I've been adding some since, a little each day.",
		"In Deathknell the newly risen stumble out of their graves with no idea what they are. For some, a priest is the first kind voice they hear. I'd like to be that, for someone.",
	},
	["cls.priest.muse.w30.forsaken.017"] = {
		"crushes a sprig of dried herbs between {g:his|her} palms and works the scent into the sleeves, for the sake of any living who stand close.",
		"sniffs at a cuff of the robe, considers, and tucks another pinch of dried mint into the seam.",
	},
	["cls.priest.muse.w30.forsaken.018"] = {
		"Whole stretches of the old prayers are gone from me, eaten by the grave. I fill the gaps with my own words and hope the meaning carried over.",
		"I remember the sound of a temple bell from before and none of the words that went with it. Some prayers survive like that, a shape without a face.",
		"Half a prayer surfaces sometimes, from Lordaeron days, with a stranger's voice attached. I let it finish, then go looking for the rest.",
	},
	["cls.priest.muse.w30.forsaken.019"] = {
		"The living ask what death was like, hoping a priest will have good news. I tell them I don't remember. That's true, and it's also the kindest answer I have.",
		"If there was anything holy on the far side of dying, nobody showed it to me. The Scourge got there first.",
	},
	["cls.priest.muse.w30.forsaken.020"] = {
		"Stay closed, you. I've sewn you up twice now.",
		"Don't you dare fall off. I've grown fond of that finger.",
		"Hold together until the next needle. That's all I ask of you.",
	},
	["cls.priest.muse.w30.forsaken.021"] = {
		"The Argent Dawn fight the Scourge as hard as the Forsaken do, and still look at me as if I'd wandered off a battlefield on the wrong side. I understand. I'd check me too.",
		"The Argent Dawn has priests who would sooner bless me than burn me. That's a narrow kind of welcome, and I take it.",
	},
	["cls.priest.muse.w30.forsaken.022"] = {
		"works {g:his|her} jaw from side to side until something settles back into place with a soft click, then resumes the murmured prayer.",
		"pauses mid-prayer to press a loose tooth back into its socket, then picks up the words exactly where they stopped.",
	},
	["cls.priest.muse.w30.forsaken.023"] = {
		"Above Undercity the old capital of Lordaeron lies in ruins, its throne room open to the crows. Priests once walked those halls in white. Now the priests are underneath, and wear what they can.",
		"The ruined capital above Undercity heard a great many prayers before the plague. I wonder how many were still waiting for an answer when it fell.",
	},
	["cls.priest.muse.w30.forsaken.024"] = {
		"Arthas was raised in the Light's teaching, they say, among its finest paladins. I think of that whenever someone tells me a good upbringing is enough.",
		"The prince who killed Lordaeron knelt in its temples like anyone else. Kneeling proves nothing. I still kneel. I just don't take it as a guarantee.",
		"Arthas had every blessing a prince could be given. They didn't hold. I give blessings anyway, knowing exactly how little they promise.",
	},
	["cls.priest.muse.w30.forsaken.025"] = {
		"Mending another Forsaken is half prayer, half tailoring. The holy closes what it can; the needle does the rest.",
		"When one of the dead comes to me hurt, I look first for what's torn, then for what's missing. The living rarely make me check the second.",
	},
	["cls.priest.muse.w30.forsaken.026"] = {
		"Yes, the dead pray. What else would you do with all this spare time?",
		"Faith comes easier when you've already lost everything once. Fewer distractions.",
	},
	["cls.priest.muse.w30.forsaken.027"] = {
		"Not once has the shadow pretended to love me. There's a comfort in a power that tells you the price up front.",
		"Shadow is the faith that caught the Forsaken when everything else let go. I don't worship it. I owe it, which is different and harder.",
		"The shadow and I have an understanding: it lends, I repay, and neither of us talks about feelings.",
	},
	["cls.priest.muse.w30.forsaken.028"] = {
		"leafs through a prayer book swollen with damp and older than the plague, skipping the pages too stained to read.",
		"smooths a page of an old Lordaeron prayer book with the side of a gray hand, gently, as though it might bruise.",
	},
	["cls.priest.muse.w30.forsaken.029"] = {
		"Orcs and trolls accept the Forsaken as allies and keep them at a distance as neighbors. A dead priest learns to heal at arm's length.",
		"Tauren tend to look at me without flinching. They've known enough of spirits, I suppose, not to be startled by one that kept its body.",
	},
	["cls.priest.muse.w30.forsaken.030"] = {
		"Before the end, someone in Lordaeron surely prayed for my soul. I don't know what came of it. Perhaps this.",
		"The living of Lordaeron prayed hard against the plague. The plague won. I don't hold it against the prayers. They were outnumbered.",
		"Every Forsaken was prayed over once, by somebody living. Those prayers went unanswered. Mine, I try to make sure, get at least a reply.",
	},
	["cls.priest.muse.w30.forsaken.031"] = {
		"stands so still in prayer that a fly lands on {g:his|her} sleeve and walks the whole length of it, unbothered.",
		"goes quiet for a long while, eyes open, unblinking, the stillness of the dead put to some use at last.",
	},
	["cls.priest.muse.w30.forsaken.032"] = {
		"In the Scarlet Monastery, they say, the Crusade's priests raise their own fallen with the Light and call it a miracle. When it happened to me, they called it an abomination. Same ditch, other side.",
		"Scarlet priests bring their dead back and call it grace. My rising nobody asked for, and they call it a curse. I'd like to see their accounts.",
	},
	["cls.priest.muse.w30.forsaken.033"] = {
		"You outlasted me, old book. Don't look so pleased about it.",
		"Kept your pages through the plague, did you? Better than I managed.",
	},
	["cls.priest.muse.w30.forsaken.034"] = {
		"The vows made in life, if I made any, ended with my life. The ones I've made since are the first I've ever been entirely free to break. I keep them more carefully for that.",
		"A promise made by a dead thing has nothing to hide behind: no heart to blame, no blood running hot. Only the choice. That's why I make few.",
		"Nobody holds a Forsaken to a vow. That's exactly why the few I keep feel heavier than anything I carried alive.",
	},
	["cls.priest.muse.w30.forsaken.035"] = {
		"tugs the robe straight over shoulders that sit a little crooked, and adjusts the collar to hide a seam at the neck.",
		"pulls the hood forward a finger's width, a courtesy to the living, then settles back to wait.",
		"arranges the folds of the robe to fall over the thinnest places, the way some arrange their hair over a scar.",
	},
	["cls.priest.muse.w30.forsaken.036"] = {
		"The scholars of Stormwind could have a fine argument over why the Light still answers the dead. I don't need the argument. I need it to keep answering.",
		"Perhaps the Light answers me because it remembers who I was. Perhaps it answers anyone who asks properly. I've decided not to need to know.",
	},
	["cls.priest.muse.w30.forsaken.037"] = {
		"Undercity has plenty of everything except cheerful sermons. I'm working on one.",
		"A Forsaken homily runs short. Nobody wants the long version from a corpse.",
		"Comfort from the dead comes without sugar. Take it or leave it.",
	},
	["cls.priest.muse.w30.forsaken.038"] = {
		"When I face the mindless Scourge, I see what I'd be without my will. Some priests pray for them before the fight. I pray for them after.",
		"The mindless dead of the Scourge were people of Lordaeron once, like the Forsaken. Putting them down is the last mercy anyone can offer them, and I try to offer it like one.",
	},
	["cls.priest.muse.w30.forsaken.039"] = {
		"A Forsaken priest calling a spirit back into its own warm body. I do it gladly. I just never let myself wonder for long what it would be like to be asked.",
		"I can bring the freshly dead back whole. Nobody did that for me; the Scourge did something else. I try not to make that the patient's problem.",
		"Calling someone back across death, I'm careful to bring them to the living side of it. I know the other way in, and it's not a door I'd hold open for anyone.",
	},
	["cls.priest.muse.w30.forsaken.040"] = {
		"kneels in stages, one knee and then the other, testing each like a rotten plank before trusting it.",
		"rolls each shoulder in turn until the joints stop grinding, then folds into prayer with a sound like an old door.",
	},
	["cls.priest.muse.w30.forsaken.041"] = {
		"Plenty of Forsaken want nothing to do with prayers of any color. I don't press them. Faith that climbs out of the grave has to do it on its own.",
		"Some of the dead think a praying Forsaken is a coward hedging bets. Maybe. I've noticed the cowards don't tend the wounded, though.",
	},
	["cls.priest.muse.w30.forsaken.042"] = {
		"Two powers answer me, and neither one likes me. Good. Keeps me honest.",
		"Ask the dead for a blessing and you get it with no false cheer. Value for money.",
	},
	["cls.priest.muse.w30.forsaken.043"] = {
		"Tirisfal Glades had harvest blessings once, priests walking the fields beside the farmers. The fields are sick now, and the farmers dead or Forsaken. I still know the words. Nobody has asked.",
		"The plague came to Lordaeron in its grain. Priests had blessed that grain. I think about that more than I'd like.",
	},
	["cls.priest.muse.w30.homily.001"] = {
		"A homily is mostly the part where I watch people decide whether to stay. Half of them decide during the first sentence.",
		"The first sentence of a homily is a door. Most listeners are already halfway through it, one way or the other, before I reach the verb.",
		"I watch the shoulders during a homily. When they drop, people have decided to stay. When they turn, I've lost them.",
	},
	["cls.priest.muse.w30.homily.002"] = {
		"mouths the opening of a homily without a sound, frowns, and tries it once more with the words in a different order.",
		"rehearses a few lines of a talk in front of no audience at all, stops, and crosses out one word in the air with a finger.",
	},
	["cls.priest.muse.w30.homily.003"] = {
		"The homily that reaches someone is seldom the one I worked hardest on. More often it's the one I nearly didn't give.",
		"Talks I labor over tend to fall flat, and the ones I stumble through tend to land. I've stopped pretending to understand why.",
	},
	["cls.priest.muse.w30.homily.004"] = {
		"Short homilies are a kindness. Long ones are a test of the listeners' knees.",
		"I'll keep it short. Nobody's knees ever thanked a priest for the long version.",
	},
	["cls.priest.muse.w30.homily.005"] = {
		"There is always one listener at the back who nods at everything. I'm fond of that person and do not trust them at all.",
		"Every crowd has its nodder, agreeing with each sentence before it ends. Kind of them. They haven't heard a word.",
	},
	["cls.priest.muse.w30.homily.006"] = {
		"slips a scrap of paper into a sleeve, a few words for a talk written small, then takes it out to check it is still there.",
		"unfolds a creased slip covered in cramped notes for a homily, reads one line twice, and folds it along the same worn creases.",
	},
	["cls.priest.muse.w30.homily.007"] = {
		"People forget the point of a homily within hours. What they keep is one stray sentence, usually one I said by accident.",
		"Nobody remembers the argument. They remember the aside, the small example, the thing about a leaking bucket I almost cut.",
		"Whatever I mean to teach, people take home the example and leave the lesson behind, like a guest who pockets the spoon.",
	},
	["cls.priest.muse.w30.homily.008"] = {
		"If you're going to doze through the homily, at least don't snore. It throws off my rhythm.",
		"Nod off if you must. Just do it quietly; I lose my place when someone snores.",
	},
	["cls.priest.muse.w30.homily.009"] = {
		"I've heard preachers who could hold a whole square enthralled. The Scarlet Crusade has a few. A talent for words proves nothing about what the words are for.",
		"The Scarlet Crusade's preachers are very good at their trade. That is what frightens me: a fine voice can carry anything.",
	},
	["cls.priest.muse.w30.homily.010"] = {
		"Speaking to a crowd, I aim at one face somewhere in the middle. If that one understands, most of the rest will.",
		"The trick with many listeners is to talk to one of them. Pick a face, not in the front row, and speak to it as if across a table.",
		"Speak to everyone and you speak to no one. Speak to the tired woman by the door and the whole crowd leans in.",
	},
	["cls.priest.muse.w30.homily.011"] = {
		"clears {g:his|her} throat as if before a gathering, notices there is no gathering, and pretends it was only a cough.",
		"draws {g:himself|herself} up for a moment in the posture of someone about to address a crowd, then lets it go with a small, sheepish shrug.",
	},
	["cls.priest.muse.w30.homily.012"] = {
		"Soldiers want a blessing that fits between two mouthfuls. Farmers want one that mentions the harvest. Merchants want one in writing.",
		"Every trade asks for a different blessing. Soldiers want it short, miners want it loud, and merchants ask whether it comes with a receipt.",
	},
	["cls.priest.muse.w30.homily.013"] = {
		"A blessing over a meal should end before the food goes cold. That is the whole of the rule, and the hardest part to keep.",
		"Asked to bless a meal, I keep it to a sentence. Gratitude that lets the soup cool has started thinking about itself.",
		"The longer the blessing over a meal, the more it is about the priest. Hungry people know this by instinct.",
	},
	["cls.priest.muse.w30.homily.014"] = {
		"People bring me their weapons to bless. I do it, and I always look at the owner longer than at the steel.",
		"Blessing a weapon is easy. What I'm really asking, under the words, is that the hand holding it chooses well.",
		"An axe brought for blessing usually comes with a story about who it's meant for. I listen to the story before I say anything over the steel.",
	},
	["cls.priest.muse.w30.homily.015"] = {
		"A newborn doesn't care what I say over it. The words are for the parents, who need to hear that someone else is watching too.",
		"Blessings over the very small are really spoken to the tired people holding them. The child would settle for being warm and fed.",
	},
	["cls.priest.muse.w30.homily.016"] = {
		"Blessings for the road I give gladly. They're the only ones people really listen to, because they're scared.",
		"A traveler's blessing? Gladly. Of all the kinds, it's the one people hear properly, since they already fear the road.",
	},
	["cls.priest.muse.w30.homily.017"] = {
		"The surest way to give a dull homily is to know every word in advance. A little uncertainty keeps a speaker listening to the listeners.",
		"When I know every word of a talk beforehand, it comes out stiff as a borrowed boot. The good ones leave room to be surprised.",
	},
	["cls.priest.muse.w30.homily.018"] = {
		"speaks a single sentence aloud to no one, testing how it sounds, and seems to decide it is better left unsaid.",
		"tries a phrase out loud, quietly, listens to it hang there, and lets it go unrepeated.",
	},
	["cls.priest.muse.w30.homily.019"] = {
		"Children make the best listeners and the worst audience. They hear everything and ask about the wrong part.",
		"Speak to children and every pause gets a question. Usually the one you were hoping nobody would ask.",
	},
	["cls.priest.muse.w30.homily.020"] = {
		"A wrong word can outlast a wound. People forget the injury and remember, long after, what someone said while it was being dressed.",
		"Words that heal and words that wound come out of the same mouth, often in the same sentence. I've learned to read mine back before I let them go.",
		"A cut closes in a moment. A careless word can stay open for a lifetime. Of all my tools, the mouth needs the steadiest hand.",
	},
	["cls.priest.muse.w30.homily.021"] = {
		"Bless a bet? I'll bless you instead. Then the loss is between you and your purse.",
		"Wagers I don't bless. People, yes. The coin can look after itself, as it usually does, by leaving.",
	},
	["cls.priest.muse.w30.homily.022"] = {
		"The word \"blessing\" has been worn so smooth that people hear \"luck.\" It isn't luck. It's someone choosing to wish you well, out loud, on purpose.",
		"A blessing isn't a charm. It's one person telling another, aloud and in earnest, that their good matters. People hear it as luck anyway.",
	},
	["cls.priest.muse.w30.homily.023"] = {
		"practices pitching {g:his|her} voice to carry, a few words low and then a few words louder, and winces at the louder ones.",
		"tests how far a quiet voice will go, saying the same short phrase three ways, and settles on the softest.",
	},
	["cls.priest.muse.w30.homily.024"] = {
		"Acolytes are taught to end a homily on hope. Nobody teaches them what to do when the crowd has wandered off before the hope arrives.",
		"Trainers say to save the best line for last. The trouble is that the last line is spoken to whoever is left.",
	},
	["cls.priest.muse.w30.homily.025"] = {
		"At a feast nobody wants a homily. The art is to say something true in the time it takes to raise a cup.",
		"Asked to speak at a celebration, I give them one sentence and sit down. Joy has its own homily, and it has a bigger voice than mine.",
	},
	["cls.priest.muse.w30.homily.026"] = {
		"People ask blessings on the oddest things: a new roof, a stubborn goat, a pair of trousers before a long walk. I bless them all. The goat least gladly.",
		"Roofs, goats, a cart axle. If it can break, someone will want it blessed first.",
	},
	["cls.priest.muse.w30.homily.027"] = {
		"Most of my preaching happens without a crowd: the way I pay a bill, the way I answer a rude stall-keeper. People watch a priest more than they listen to one.",
		"The homily people believe is never the spoken one. It's how a priest behaves when the merchant hands back the wrong change.",
		"A priest preaches loudest while haggling. Everyone at the stall is watching to see whether the robe bargains fair.",
	},
	["cls.priest.muse.w30.homily.028"] = {
		"underlines a line in a worn book, then writes beside it, very small, a plainer way of saying the same thing.",
		"copies a passage from one book into the margin of another, changing two words to make it easier to say aloud.",
	},
	["cls.priest.muse.w30.homily.029"] = {
		"A homily needs one joke, early, to let people know they're allowed to relax. Two jokes and they stop believing the rest.",
		"One joke near the start loosens a crowd. A second one and they wait for the third instead of the point.",
	},
	["cls.priest.muse.w30.homily.030"] = {
		"Speaking to an angry crowd, I lower my voice. They have to quiet down to hear, and quieting down is half of what I meant to ask of them.",
		"Shouting back at a furious crowd only proves you're one more voice in it. Speak low enough and they have to stop to listen.",
	},
	["cls.priest.muse.w30.homily.031"] = {
		"Yes, I can say a few words. How few? Good, then that's settled.",
		"A few words? I can do a few. It's the many that get priests into trouble.",
	},
	["cls.priest.muse.w30.homily.032"] = {
		"Many of the homilies acolytes copy out were written for village folk who never left their valley. On the road I trade their harvests and wells for blisters and inns.",
		"The classic homilies were made for listeners who stayed put. A wandering priest has to translate every field and fence into something a traveler knows.",
	},
	["cls.priest.muse.w30.homily.033"] = {
		"counts something off on {g:his|her} fingers, one, two, three, then folds the third finger back down as if a point had been cut from a talk.",
		"ticks three points off on {g:his|her} fingers, stares at the third, and decides with a small nod to drop it.",
	},
	["cls.priest.muse.w30.homily.034"] = {
		"After speaking to many, I want to speak to no one for a while. The words come out of the same store as patience.",
		"A long homily leaves a strange hollow behind it, as if I'd lent my voice out and it hasn't come back yet.",
	},
	["cls.priest.muse.w30.homily.035"] = {
		"The heckler at the back is a gift. Answer them well and the crowd is yours; answer badly and at least the homily got shorter.",
		"I've come to like hecklers. They're the only ones in a crowd who are definitely listening.",
	},
	["cls.priest.muse.w30.homily.036"] = {
		"I don't have a set blessing for everything. When someone asks for one I haven't got, I listen to what they're afraid of and start from there.",
		"Asked to bless something there's no custom for, I ask what they're worried about. The blessing usually grows out of the answer.",
	},
	["cls.priest.muse.w30.homily.037"] = {
		"If anyone needs a few words over a new home or a long trip, ask. I'm cheaper than a fortune-teller and I don't predict anything.",
		"Need a blessing on a new roof or a long road? Ask. Unlike a fortune-teller, I won't tell you how it ends.",
	},
	["cls.priest.muse.w30.homily.038"] = {
		"Some crowds come to a homily to be told they're right. I can feel it the moment I stand up, like a draft from an open door.",
		"Some listeners want permission, not a homily. They've already decided what they'll do and want a priest's voice laid over the decision.",
	},
	["cls.priest.muse.w30.homily.039"] = {
		"Every homily I give gets shorter the second time. By the fifth it's one sentence, and usually that sentence was the point all along.",
		"Repeat a talk often enough and it boils down. What's left after enough tellings is the only part that was ever true.",
	},
	["cls.priest.muse.w30.homily.040"] = {
		"mutters a phrase with heavy solemnity, then repeats it in a normal voice, and seems to like the plain version better.",
		"tries a sentence in a grand, rolling tone, hears it, and says it flatly a second time, with a faint look of relief.",
	},
	["cls.priest.muse.w30.homily.041"] = {
		"A blessing given to someone I dislike still has to be meant. Those are the hard ones: the words come easily, the meaning has to be dragged along.",
		"Blessing people I can't stand is good practice. I have to find one honest thing to wish them, and there's always one, if I dig.",
	},
	["cls.priest.muse.w30.homily.042"] = {
		"An audience waiting for the meal afterward listens wonderfully. Each sentence brings the stew one step closer.",
		"Nobody listens like people who were promised supper once the talking stops. They follow every word, counting how many are left.",
	},
	["cls.priest.muse.w30.homily.043"] = {
		"Speaking a blessing aloud changes it. Thought, it's a wish. Said, it's a promise that someone heard.",
		"I could wish people well without a word. Saying it aloud is what makes it a blessing: now someone else knows, and I can be held to it.",
	},
	["cls.priest.muse.w30.homily.044"] = {
		"Anyone want a word of blessing before they go? No obligation. It doesn't wear off if you forget it.",
		"For whoever wants one, a blessing. Short, unfussy, and it won't sulk if you don't believe in it.",
	},
	["cls.priest.muse.w30.homily.045"] = {
		"thumbs through a little book of homilies, skipping the long ones with visible relief.",
		"flips past several pages of a small book of homilies, stopping only where the text is short enough to say standing up.",
	},
	["cls.priest.muse.w30.homily.046"] = {
		"folds {g:his|her} hands behind {g:his|her} back and paces three steps and back, the walk of someone working out how a talk should end.",
		"walks a short line to and fro, lips moving without sound, shaping the close of some homily.",
	},
	["cls.priest.muse.w30.homily.047"] = {
		"makes a small sign over a waterskin before drinking, a blessing so brief it is mostly habit.",
		"pauses with food halfway raised, mutters a blessing of exactly four words, and eats.",
		"taps the rim of a cup once before drinking, the shortest blessing {g:he|she} knows, given without a word.",
	},
	["cls.priest.muse.w30.homily.048"] = {
		"If I ever give a homily longer than a stew takes to boil, someone stop me.",
		"Should a homily of mine outlast the cooking of a stew, somebody pull my sleeve.",
	},
	["cls.priest.muse.w30.human.001"] = {
		"The Cathedral's teachers say the Light is not someone who listens, but a way of acting that holds up under weight. It leaves nobody to bargain with. I find that harder, and more honest.",
		"Humans don't pray to the Light the way one asks a stranger for coin. It's closer to keeping a promise to oneself in front of witnesses who never speak.",
		"No face, no voice, no temper. The Light asks to be practiced like a trade, the clerics in the capital say.",
	},
	["cls.priest.muse.w30.human.002"] = {
		"straightens the collar of {g:his|her} robe with two quick tugs, the way the brothers of Northshire Abbey drill into every novice before a lesson.",
		"folds {g:his|her} hands at the waist, right over left, an abbey habit so deep in the fingers that it happens without asking.",
		"tugs each sleeve to the same length, an abbey neatness that has outlived every lesson that came with it.",
	},
	["cls.priest.muse.w30.human.003"] = {
		"When Archbishop Faol founded the Silver Hand, he took the Light out of the cloister and put it in armor. Somebody had to stay behind and keep the books. I like to think that's the side I come from.",
		"Every paladin of the Silver Hand owes the order to a priest, Alonsus Faol. I mention it now and then, gently, when one of them gets grand.",
		"The Silver Hand began as a priest's idea. Faol simply found people willing to wear it.",
	},
	["cls.priest.muse.w30.human.004"] = {
		"Archbishop Benedictus preaches beautifully, by every account. From where a junior priest stands, it's mostly a very devout back of the head.",
		"Anyone who has heard Benedictus from the back of the Cathedral of Light knows: splendid voice, and not a word survives past the third pillar.",
		"Benedictus leads the faithful of the Cathedral of Light. I lead mostly my own feet, and with less ceremony.",
	},
	["cls.priest.muse.w30.human.005"] = {
		"Lordaeron had more priests than any kingdom of men, and the plague went through them like through anyone else. Faith is not a wall. Humans learned that in the north at a terrible price.",
		"Before the plague, the priests of Lordaeron thought themselves the heart of human faith. Now the faith goes on in the south without them. It survived its own capital.",
		"Some of the human clergy still won't speak of Lordaeron's temples. Too many of the faithful there got back on their feet and turned on the living.",
	},
	["cls.priest.muse.w30.human.006"] = {
		"Arthas was trained by the Silver Hand itself, and he still ended where he ended. A good teacher is no guarantee. I check my own heading more often than I'd admit.",
		"Humans don't like to say Arthas's name in a temple. I think it should be said there most of all, as a warning about what certainty can do to a servant of the Light.",
		"If the Light could not keep Arthas, it was never meant to keep anyone. It's a tool for choosing well, and he stopped choosing.",
	},
	["cls.priest.muse.w30.human.007"] = {
		"The Scarlet Crusade prays to the same Light, with the same words, and then burns villages for it. I study their sermons the way a physician studies a sickness: closely, and with gloves on.",
		"What frightens me about the Scarlet Crusade isn't their zeal. It's how familiar the first half of every sermon sounds.",
		"Red tabards, clean prayers, a pyre in every square. That's what the Light looks like when nobody inside is allowed to doubt.",
	},
	["cls.priest.muse.w30.human.008"] = {
		"Farmers in Elwynn still ask a priest to bless the first loaf of the harvest. It doesn't make the bread better. It makes them eat it slower.",
		"Ask any Elwynn farmwife: a loaf blessed by a priest keeps a day longer. I've never once tested it. I'd hate to know.",
		"Elwynn folk want a blessing on the bread, the well, the new cart. Small things. That's what they're afraid of losing.",
	},
	["cls.priest.muse.w30.human.009"] = {
		"Humans are taught one prayer that's only for oneself, said when everything else has gone wrong. The abbey brothers call it the honest one. Nobody says it gracefully.",
		"There's a prayer human priests keep for their own skin, quick and graceless. I've always liked that the teachers admit we need one.",
		"Of all the prayers of the human priesthood, the one said only for oneself is the shortest. The teachers say that's on purpose.",
	},
	["cls.priest.muse.w30.human.010"] = {
		"touches two fingers to {g:his|her} brow, a small human habit of reverence, then looks faintly embarrassed, as if caught at something private.",
		"presses a thumb briefly to {g:his|her} chest where a holy symbol would hang, an old reflex of the human faithful.",
		"sketches a small sign of the Light in the air, quick and lopsided, the way humans do when they mean it more than they can show.",
	},
	["cls.priest.muse.w30.human.011"] = {
		"Some of the Forsaken still get an answer from the Light. Every human priest has a theory about why. Mine changes depending on how charitable I feel.",
		"If the Light answers the dead of Lordaeron, then it doesn't belong to humans. I find that harder to swallow than I'd like.",
		"Some human priests call it a mercy that the Light still answers the Forsaken. Others call it an insult. I try to call it none of my business, and fail.",
	},
	["cls.priest.muse.w30.human.012"] = {
		"Northshire Abbey turns out priests the way a bakery turns out loaves: early, plainly, and with flour on everything.",
		"Northshire teaches three things: kneel, read, and don't touch the abbey garden. The third one is the hard one.",
		"Every human priest comes out of Northshire knowing how to scrub a floor. The prayers come second.",
	},
	["cls.priest.muse.w30.human.013"] = {
		"The stonemasons who rebuilt the Cathedral of Light were never paid, and some of them wear red bandanas in Westfall now. I think of that whenever I admire the colored glass.",
		"Every stone of the Cathedral was set by masons the crown cheated. The Light doesn't hold that against the building. I'm less sure about the Defias.",
		"The Defias were stonemasons before they were thieves. A temple built on a broken promise still holds a roof up. I'd like to know what the Light makes of that.",
	},
	["cls.priest.muse.w30.human.014"] = {
		"ticks off the virtues of the Light on {g:his|her} fingers, as human novices are made to, stalls on one, and starts over with a small frown.",
		"mouths the old list of virtues that every acolyte of the Light learns by rote, and seems pleased to reach the end without stumbling.",
		"murmurs, half to {g:himself|herself}, the virtues the Light asks of humans, slowly, as if checking each against the hours just spent.",
	},
	["cls.priest.muse.w30.human.015"] = {
		"Human priests learn a ward that turns a caster's own magic back into a burn in the hand that threw it. A very human idea of justice: tidy, and slightly petty.",
		"It's a strange gift for humans: making someone else's power bite them on the way in. I can't decide whether the Light invented it or a lawyer did.",
		"Humans get a ward against other people's magic. Of course they do. Humanity has always feared mages more than anything with claws.",
	},
	["cls.priest.muse.w30.human.016"] = {
		"A boy sits on the human throne while his father is missing, and the clergy prays for him aloud. For the court around him, the prayers are quieter.",
		"Human priests are asked to bless the court's decisions. A blessing isn't an endorsement. Some of the nobles have yet to learn the difference.",
		"The Cathedral counsels the throne. Whether the throne listens depends, the clerics joke, on who stands closest to it that week.",
	},
	["cls.priest.muse.w30.human.017"] = {
		"Humans taught the dwarves the Light. The dwarves taught it to drink. Fair trade, I'd say.",
		"We lent the Light to Ironforge after the Second War. They've kept it in excellent condition, if a little smoky.",
		"Ironforge priests pray louder than human ones. The Light doesn't seem to mind. The neighbors do.",
	},
	["cls.priest.muse.w30.human.018"] = {
		"Humans don't live long enough to be patient with the Light. Perhaps that's why the faith is mostly about what to do before supper.",
		"A human life is short for a calling. The elves have millennia to find their goddess. A human priest gets one brief life and has to start with the chores.",
		"Short lives make for practical faith. A human priest has no time to wait for a sign; the roof leaks now.",
	},
	["cls.priest.muse.w30.human.019"] = {
		"bows {g:his|her} head for a moment in the brief hush some human priests keep for the dead of Lordaeron, and lets it end on its own.",
		"goes still and quiet for the length of a slow count of ten, a habit among human clergy since the north fell.",
		"names Lordaeron softly, once, the way some human priests do before taking up any task, and then takes it up.",
	},
	["cls.priest.muse.w30.human.020"] = {
		"Uther lies in the Plaguelands, the stories say, and the plague grows right up to the edge of his tomb and no farther. Humans like that story. I like it best on the days I need it.",
		"The Argent Dawn guards Uther's tomb, travelers say, and the land around it stays a little cleaner. I've never asked if that's the Light or good gardening.",
		"Uther stood for the Light in armor and was struck down by his own student. Humans visit his tomb to remember both halves of that.",
	},
	["cls.priest.muse.w30.human.021"] = {
		"After this long in the Light's service, I've stopped asking it for clarity. I ask for stamina. The Cathedral would call that a lapse; the road calls it sense.",
		"The longer I serve, the plainer my prayers get. Young humans start with grand phrasing. Most of us end with please and thank you.",
		"Long service in the Light teaches humans one thing above the rest: the Light was never in a hurry, and it was never going to be.",
	},
	["cls.priest.muse.w30.human.022"] = {
		"The brothers of Northshire tend vines as carefully as souls. Better yield, too, some seasons.",
		"Northshire wine is blessed, the abbey says, and it still gives a headache. Faith only goes so far.",
	},
	["cls.priest.muse.w30.human.023"] = {
		"Human priests blessed the soldiers of two wars against the orcs, and then the camps where the orcs were kept. I'm not sure the Light approved of both. I'm not sure it approved of either.",
		"Humanity asked the Light to bless every gate it shut on the orcs. The Light, as far as anyone can tell, kept its own counsel.",
	},
	["cls.priest.muse.w30.human.024"] = {
		"tilts {g:his|her} head as if listening for the bells of a human abbey, an ear trained by cloister hours that never fully lets go of them.",
		"half rises at some small sound, the old reflex of the abbey's call to prayer, then settles back with a rueful look.",
	},
	["cls.priest.muse.w30.jest.001"] = {
		"People offer coin for the oddest favors. Make my mule fond of me. Make my cousin leave. Make the price of salt come down.",
		"Coin for a miracle: the mule should like him, the salt should cost less. I'm a priest, not a market clerk.",
		"The requests that arrive with coin attached are always the smallest. The large ones come with nothing but a look.",
	},
	["cls.priest.muse.w30.jest.002"] = {
		"I can ease a sore head after one too many at the tap. I can't ease the lecture that comes with it, since I'm the one giving it.",
		"Yes, there's a remedy for the day after. It's called water, and you'll hear all about it from me.",
	},
	["cls.priest.muse.w30.jest.003"] = {
		"Wearing a robe means half the world takes me for a mage. The other half wants to know why the mage won't make them water for free.",
		"Same cut of robe as a mage, very different reception. The mage gets asked for fireworks. I get asked about somebody's knee.",
		"Strangers mistake me for a mage with some regularity. I've stopped correcting them. The questions about knees come either way.",
	},
	["cls.priest.muse.w30.jest.004"] = {
		"A paladin carries the holy in armor and makes it look like a parade. I carry it in cloth, and it mostly looks like laundry.",
		"Paladins wear their faith polished to a shine. Mine has a gravy stain on the cuff and a thread hanging loose.",
		"Beside a paladin I always look like someone who came to the feast to wash the dishes.",
	},
	["cls.priest.muse.w30.jest.005"] = {
		"Paladins can close their own cuts too, and they do it with such a satisfied little nod. I've never nodded at my own work like that.",
		"A paladin who mends a gash on their own arm always glances around afterward, half hoping someone saw. I have to admire the nerve.",
	},
	["cls.priest.muse.w30.jest.006"] = {
		"A shaman asks the spirits and they answer in a voice. I ask and get a feeling in my fingers, and have to trust it. I try not to be jealous.",
		"Shamans have spirits that talk back, argue, sulk. Whatever I serve has never once sulked. I count that in its favor.",
		"Ask a shaman who answers them and you'll get a list of names. Ask me and you'll get a long pause.",
	},
	["cls.priest.muse.w30.jest.007"] = {
		"A shaman's mending comes with a smell of wet earth and something green. Mine smells of nothing, and people look faintly cheated.",
		"When a shaman mends someone there's a scent of turned soil. When I do it there's no scent at all, and I can see the disappointment.",
	},
	["cls.priest.muse.w30.jest.008"] = {
		"There's always a leaf caught somewhere on a druid. I've learned not to point it out. They seem to like it there.",
		"Druids mend with moss and leaves and a sort of green patience. Next to them my craft looks like bookkeeping.",
	},
	["cls.priest.muse.w30.jest.009"] = {
		"Mending a friend who happens, at that moment, to be a bear is a strange business. Where does one even look for the bruise?",
		"A druid in bear shape still winces like a person when a cut gets tended. It's the winces that convince me who's in there.",
	},
	["cls.priest.muse.w30.jest.010"] = {
		"A warlock's little companion watches every move while I work. I've decided it's curiosity. Deciding otherwise wouldn't help anyone.",
		"Sharing a fire with a warlock is mostly fine. It's what sits at their heel, staring at my hands, that keeps my manners so good.",
		"Warlocks and priests both bargain with something nobody can see. The warlock, at least, reads the contract.",
	},
	["cls.priest.muse.w30.jest.011"] = {
		"A rogue never stands where I can reach them. Then one turns up at my elbow with a gash, as if they'd been there all along.",
		"Tending a rogue means first finding the rogue. That's usually the harder half of the work.",
		"Rogues hide their wounds the way they hide everything else: very well, and until it's nearly too late.",
	},
	["cls.priest.muse.w30.jest.012"] = {
		"A mage can pull bread out of nothing and hand it over without a second thought. I've seen fewer miracles from people who claim them.",
		"The water a mage conjures tastes of nothing at all. I've never been handed anything so welcome.",
	},
	["cls.priest.muse.w30.jest.013"] = {
		"A hunter's animal looks at me with more gratitude than its owner ever manages. I've started tending the animal first, out of fairness.",
		"Hunters say thank you with a grunt. Their animals say it with a nose pushed into my palm. I know which I prefer.",
	},
	["cls.priest.muse.w30.jest.014"] = {
		"Shouting 'heal!' at me doesn't make it faster. It only tells me how loud you are.",
		"The louder someone yells for mending, the less they tend to need it. I've kept count.",
	},
	["cls.priest.muse.w30.jest.015"] = {
		"Folk ask a priest to witness their wagers, on the theory that a priest won't lie. That a priest won't remember who bet what never occurs to them.",
		"Being trusted as the honest witness to a bet is flattering, right up until both sides glare at the verdict.",
	},
	["cls.priest.muse.w30.jest.016"] = {
		"Someone always wants a blessing at the exact moment my mouth is full.",
		"Blessings get requested mid-meal, mid-haggle, mid-sneeze. Never once when I'm standing about with nothing to do.",
		"Ask me for a blessing when I'm idle and you'll get a fine one. Ask with my boot half laced and you'll get a quick one.",
	},
	["cls.priest.muse.w30.jest.017"] = {
		"Children always ask whether I can make them fly. I tell them that's a different shop, further down the street.",
		"To a child, a priest is a disappointing sort of wizard: no sparks, no tricks, only a great many questions about whether they've eaten.",
	},
	["cls.priest.muse.w30.jest.018"] = {
		"No, I can't pray your keys back. Have you tried the pocket you always check last?",
		"Prayer doesn't find lost buckles. Turning out your pack does. I'll hold the other end of the bag.",
	},
	["cls.priest.muse.w30.jest.019"] = {
		"Being asked to bless a stew is common enough. Being asked afterward whether it was good is the real test of a priest's honesty.",
		"I'll bless the pot gladly. I'll not swear to what's in it.",
	},
	["cls.priest.muse.w30.jest.020"] = {
		"Broken hearts aren't in my training. Broken noses are. Come back if it gets to that.",
		"That kind of break I can't set. Sit down anyway. Listening costs nothing.",
	},
	["cls.priest.muse.w30.jest.021"] = {
		"Two priests in one room will compete over who is humbler. It's a very quiet contest, and nobody ever admits to winning.",
		"Put two healers side by side and watch them insist the other did the hard part. It can go on for an hour.",
	},
	["cls.priest.muse.w30.jest.022"] = {
		"Bards never write songs about the priest. They write about whoever the priest kept upright, and I've made my peace with being a footnote.",
		"No ballad ever opened with the one at the back, murmuring. They open with the charge. Fair enough: the charge rhymes better.",
	},
	["cls.priest.muse.w30.jest.023"] = {
		"People try to pay me in coin, and I never know where to look. In the end I take it for the next unlucky soul's bandages, and feel only half guilty.",
		"Afterward, someone presses a coin into my hand, and I always fumble it as if it were hot.",
	},
	["cls.priest.muse.w30.jest.024"] = {
		"Merchants either knock a little off the price for a priest or add a little on, sure that a priest won't haggle. Both are right about me, depending on my mood.",
		"There are traders who charge a priest less, hoping for good will, and traders who charge more, expecting no fuss. I've never worked out which sort I prefer.",
	},
	["cls.priest.muse.w30.jest.025"] = {
		"Warriors treat a mending like a refill at the inn: quick, expected, and nothing to say thank you for.",
		"To a warrior I'm a sort of tap. Turn it, get mended, move on. I'd find it insulting if it weren't so restful.",
	},
	["cls.priest.muse.w30.jest.026"] = {
		"Mages look at a prayer book the way a scholar looks at a child's slate: fondly, and with a great urge to correct the spelling.",
		"Mages love to explain how my power works. They get most of it wrong, and all of it with tremendous confidence.",
	},
	["cls.priest.muse.w30.jest.027"] = {
		"Paladins ask me how I manage without armor. I ask them how they manage stairs.",
		"Every paladin wonders how I survive in cloth. I wonder how they ever sit down.",
		"A paladin's polishing kit weighs more than everything I own. I've checked.",
	},
	["cls.priest.muse.w30.jest.028"] = {
		"Now and then someone asks me to curse an enemy of theirs, like a favor between neighbors. I offer to mend the enemy instead, which ends the conversation.",
		"Asked to wish ill on somebody's rival, I usually suggest a long walk and a hot meal for the rival. People find this deeply unhelpful.",
	},
	["cls.priest.muse.w30.jest.029"] = {
		"Strangers want to know what a priest is allowed: ale, dancing, a second helping. They seem let down when the answer is yes.",
		"The question 'can priests dance?' has a short answer, and a long pause after it, when they realize I'm about to.",
	},
	["cls.priest.muse.w30.jest.030"] = {
		"I have exactly three jokes about healers, all of them about splints. They get funnier every time I tell them. To me.",
		"My whole stock of healer's jokes would fit on a splint, and two of them are about splints.",
	},
	["cls.priest.muse.w30.jest.031"] = {
		"Pray for my horse, they say, as if whatever answers me followed the races.",
		"I've been asked to bless a fishing line, a lucky boot and a rooster before a fight. The rooster lost. I took no responsibility.",
	},
	["cls.priest.muse.w30.jest.032"] = {
		"No, I don't sell blessed water. I give away the ordinary kind, and it works just as well.",
		"Blessed water? I've only got the regular sort. It's done wonders for people who forgot to drink.",
	},
	["cls.priest.muse.w30.jest.033"] = {
		"If you want a miracle, ask early. Before breakfast they come cheaper.",
		"Miracles by appointment. Bruises I'll do on the spot.",
	},
	["cls.priest.muse.w30.jest.034"] = {
		"Bless your hat? It's a fine hat. It doesn't need the holy, it needs a brush.",
		"I'll bless the hat if you insist. It'll still look like that.",
	},
	["cls.priest.muse.w30.jest.035"] = {
		"Pray louder? It doesn't work like that. If it did, the paladins would have run out of foes long ago.",
		"Volume has nothing to do with it. Otherwise every paladin would be a champion of shouting.",
	},
	["cls.priest.muse.w30.jest.036"] = {
		"Before you ask: no, I can't make it stop itching. I can make you stop scratching.",
		"The itch isn't mine to cure. The scratching, though, I can stop with a look.",
	},
	["cls.priest.muse.w30.jest.037"] = {
		"I don't tell fortunes. If I did, yours would say: drink some water and stop poking that.",
		"Priests get confused with fortune-tellers more than you'd think. My reading is simple: you'll live, probably, if you rest.",
	},
	["cls.priest.muse.w30.jest.038"] = {
		"Farmers ask a priest whether the harvest will hold, as if I had a quiet word with the seasons. I can barely get a word with my own back.",
		"Folk want to know from me if the crop will come in well. I can't even promise my own shoulders will behave.",
	},
	["cls.priest.muse.w30.jest.039"] = {
		"mutters a mock blessing over a stale heel of bread, then eats it anyway.",
		"pronounces a very solemn blessing over a crust of bread, just to see whether it helps. It does not.",
		"blesses a hard biscuit with exaggerated ceremony, then taps it against the nearest surface to see if it has softened.",
	},
	["cls.priest.muse.w30.jest.040"] = {
		"rehearses, under {g:his|her} voice, a polite way to tell somebody their lucky charm is only a pebble, and gives up halfway.",
		"silently composes a gentle answer for the next person who asks for a miracle, strikes out half of it, and keeps the shorter version.",
	},
	["cls.priest.muse.w30.jest.041"] = {
		"counts on {g:his|her} fingers the strangest things {g:he|she} has been asked to bless, runs out of fingers, and stops.",
		"ticks off on one hand a list of improbable requests, frowns, and starts on the other hand.",
	},
	["cls.priest.muse.w30.jest.042"] = {
		"raises an eyebrow at nothing: the exact expression reserved for people who ask whether a blessing works on pie.",
		"wears, for a moment, the patient face of someone asked to bless a cake and still making up {g:his|her} mind.",
	},
	["cls.priest.muse.w30.jest.043"] = {
		"mouths the words 'no, I cannot' a few times over, as though rehearsing them for a crowd.",
		"practices a firm, kind refusal under {g:his|her} voice, the way others practice a war cry.",
	},
	["cls.priest.muse.w30.jest.044"] = {
		"makes a small face: the one priests keep for paladins who pray loud enough to be heard two rooms away.",
		"pulls the wry little grimace priests save for anyone who mistakes volume for devotion.",
	},
	["cls.priest.muse.w30.jest.045"] = {
		"Soldiers look at a priest the way sailors look at a gull: a sign that trouble is close.",
		"When a priest joins a column, the soldiers start checking their straps. They know what I'm usually there for.",
	},
	["cls.priest.muse.w30.jest.046"] = {
		"The scoundrel who's never set foot near a temple is always first in line for a blessing when the cart tips over.",
		"Nobody's more devout than a gambler down to the last coin. I keep a little blessing ready for them, and no lecture.",
	},
	["cls.priest.muse.w30.kaldorei.001"] = {
		"At Hyjal the kaldorei gave up forever so that the world could keep going. Elune asked it of no one, the priestesses say. They chose it. I think about that choice more than about any miracle.",
		"Kaldorei were not born to count their days. Since Hyjal, they do. A priest of Elune learns to treat each one as something given back.",
		"Immortality was the price of Nordrassil. The Sisterhood teaches that Elune grieved with the kaldorei, and then taught them to be brief and brave.",
	},
	["cls.priest.muse.w30.kaldorei.002"] = {
		"goes very still, the way kaldorei can, until even a watchful eye might slide past; then stirs again, as if remembering there's nothing to hide from.",
		"lets {g:his|her} stillness deepen into the old kaldorei quiet, the one that hides a sentry in plain sight, and holds it a moment purely for the peace of it.",
		"folds into a stillness so complete it looks almost like vanishing, a gift of {g:his|her} people, and comes back out of it with a faint smile.",
	},
	["cls.priest.muse.w30.kaldorei.003"] = {
		"Tyrande Whisperwind leads both the Sisterhood of Elune and the Sentinels. In Darnassus that surprises no one: the hand that blesses also commands the watch.",
		"The high priestess of Elune is also the kaldorei's war leader. Outsiders find that strange. To a priest of Elune it's simply how faith looks when it has a people to defend.",
		"Tyrande has served Elune since before the Well of Eternity broke. I serve a few steps behind her, and very much more slowly.",
	},
	["cls.priest.muse.w30.kaldorei.004"] = {
		"Yes, the Sisterhood takes in the occasional brother. Elune has never been fussy about who kneels.",
		"Most of Elune's clergy are priestesses. The goddess, I'm told, has never once asked to see anyone's credentials.",
		"Brothers are rare in the temples of Elune. Rare isn't forbidden. The goddess keeps the door open; it's the doorkeepers who stare.",
	},
	["cls.priest.muse.w30.kaldorei.005"] = {
		"Teldrassil was planted without the blessing of the dragons, the druids admit, if pressed. The priestesses don't argue. They just pray a little longer at its roots.",
		"A World Tree grown in haste. Some sisters say Elune's eye is enough of a blessing. Others say nothing, which is its own kind of answer.",
		"Darnassus sits in the branches of a tree that was never consecrated the old way. Kaldorei priests try not to say so near the druids.",
	},
	["cls.priest.muse.w30.kaldorei.006"] = {
		"Kaldorei men went to the druids and the women to Elune, for most of the long ages. A priest of Elune and a druid can still talk past each other for an hour and agree at the end.",
		"The druids dream with the green world. The Sisterhood keeps watch with Elune. Two roads out of the same grief, and both still walking.",
		"Malfurion's druids sleep to serve. Elune's priestesses wake to serve. Somewhere between, the kaldorei manage to get things done.",
	},
	["cls.priest.muse.w30.kaldorei.007"] = {
		"Elune gives her priests a way to call down shards of her own distant fire on a foe. I use it rarely. It feels like asking the goddess to throw stones for me.",
		"Falling fragments of silver at Elune's word: the oldest weapon of the kaldorei faith, the sisters say. Beautiful to watch. Not to stand under.",
		"A priest of Elune can bring silver down from very far above. The first time is a wonder, the teachers say; later it's just heavy.",
	},
	["cls.priest.muse.w30.kaldorei.008"] = {
		"When Elune turns her favor on a priest, arrows go wide and blows find empty air. I try not to lean on it. A goddess's attention is not a cloak to wear every day.",
		"Elune's grace makes a priest hard to hit, for a little while. The Sisterhood says to accept it like a gift at the door, and not to ask for a second in the same hour.",
		"The goddess's grace slips around a priest like silk, they say in the temple. Blows lose their way in it. I still find that a little uncanny.",
	},
	["cls.priest.muse.w30.kaldorei.009"] = {
		"dips two fingers in a waterskin and touches them to {g:his|her} brow, a small echo of the moonwell rite that kaldorei priests keep wherever they go.",
		"trails a hand as if through the surface of a moonwell, slow and reverent, though only air answers.",
		"pours a single drop of water onto {g:his|her} palm and studies it, as Elune's priestesses study the moonwells, for whatever it reflects.",
	},
	["cls.priest.muse.w30.kaldorei.010"] = {
		"Ten millennia since the War of the Ancients. Kaldorei priests are taught it as if it were last season, because some of those who fought in it still walk in Darnassus.",
		"The Highborne pulled the demons into the world through the Well of Eternity. The priestesses of Elune held when the nobility broke. Every kaldorei priest learns that order of events by heart.",
		"Elune's faithful were the ones who stood when Azshara's court turned. Kaldorei priests inherit that, along with a habit of distrusting anyone too splendid.",
	},
	["cls.priest.muse.w30.kaldorei.011"] = {
		"No, I don't worship a rock in the sky. Elune is the one who looks through it. Kindly try to keep up.",
		"Humans ask if I pray to that pale disc up there. I pray to Elune. The disc is just where she chose to sit.",
		"Elune isn't a lamp. She's the eye behind it. Mind the difference when you speak of her near a priestess.",
	},
	["cls.priest.muse.w30.kaldorei.012"] = {
		"The great statue of Elune in the Darnassus temple pours water from a jar that never empties. The sisters say it's not a miracle, only patience made visible.",
		"Kneel before Elune's statue in Darnassus and the water is the only sound. Kaldorei priests try to carry that sound away with them, mostly fail, and keep trying.",
		"Darnassus built its temple around a goddess carved in stone, pouring water. The priests of Elune who travel take only the habit of pouring: small kindnesses, from a jar that ought to run out.",
	},
	["cls.priest.muse.w30.kaldorei.013"] = {
		"lowers {g:his|her} glowing eyes for a moment, and the faint light in them seems to soften, as kaldorei eyes do when Elune is in the thought.",
		"closes {g:his|her} eyes, and their pale glow goes out behind the lids like a shutter drawn for prayer.",
		"tilts {g:his|her} long ears back, the way kaldorei do when listening inward, and goes quiet like someone waiting for a faraway voice.",
	},
	["cls.priest.muse.w30.kaldorei.014"] = {
		"Elune is gentle, the outsiders assume. They haven't met a Sentinel patrol, every one of which prays to her before the hunt.",
		"The goddess of the kaldorei is mercy and edge at once. Her priestesses tend the wounded and lead the glaives. Nobody in Darnassus sees a contradiction.",
		"Soft light, sharp watch. That's Elune as the Sisterhood teaches her, and as her priests are meant to be.",
	},
	["cls.priest.muse.w30.kaldorei.015"] = {
		"Patience? I'm kaldorei and a priest of Elune. Ask me again in a century.",
		"Elune answers in her own time. Fortunately kaldorei are very good at waiting, and very bad at admitting it bothers them.",
		"Kaldorei don't hurry a prayer. If that's a problem, there's a human priest on every second corner.",
	},
	["cls.priest.muse.w30.kaldorei.016"] = {
		"The furbolgs on Teldrassil have gone wild and sick, and nobody in Darnassus likes to say why. A priest of Elune is sent to tend the symptoms. The cause sits higher up.",
		"Something is wrong in the roots of Teldrassil. The priestesses pray over it; the druids study it; the furbolgs suffer it. That order of things troubles me.",
		"Corruption in a sacred tree. Kaldorei priests are trained to look away from nothing, and here they are asked, politely, to look away.",
	},
	["cls.priest.muse.w30.kaldorei.017"] = {
		"traces the line of a facial marking with one fingertip, the way kaldorei sometimes do when they think of Elune, as if reading a vow written on the skin.",
		"touches the markings on {g:his|her} face absently, an old kaldorei gesture of remembrance that has nothing to do with vanity.",
		"runs a hand back over the long sweep of {g:his|her} hair and holds still a moment, kaldorei poise settling over {g:him|her} like a robe put on for the temple.",
	},
	["cls.priest.muse.w30.kaldorei.018"] = {
		"The orcs cut Ashenvale's trees, and the Sentinels answer with glaives. Elune's priests tend both kinds of wounds: the soldier's and the forest's. Only the first kind ever heals cleanly.",
		"Every Sentinel sent to Ashenvale gets a blessing from a priestess before going. The Sisterhood keeps count of how many come back. It's not a number they share.",
		"Ashenvale bleeds sap and soldiers. A priest of Elune learns early that a goddess of mercy is also a goddess at war.",
	},
	["cls.priest.muse.w30.kaldorei.019"] = {
		"A fallen kaldorei goes back as a wisp, a small pale glow searching for a body. The sisters say Elune lights the way. I suspect she finds the wisps a little endearing.",
		"Kaldorei die as wisps, drifting and bright, until a spirit healer calls them in. Of all the peoples, that seems the gentlest way to be lost.",
		"Death, for kaldorei, begins as a little light looking for its way back. Elune's priests find that easier to explain to children than most deaths.",
	},
	["cls.priest.muse.w30.kaldorei.020"] = {
		"Humans pray to an idea of virtue. I pray to Elune, who has a face. It's much easier to apologize to someone with a face.",
		"A faith with no one behind it? Bold of the humans. I prefer to know who's listening, even if she rarely says.",
		"Elune listens with a face turned toward the world. Ask a human priest who's listening to them and watch them reach for a book.",
	},
	["cls.priest.muse.w30.kaldorei.021"] = {
		"Long service to Elune has taught me that she answers less the more carefully I ask. The sisters say that's the goddess trusting a priest to finish the sentence.",
		"The longer I serve Elune, the less I ask her for. Not out of humility. I've simply learned which things she leaves for kaldorei to do themselves.",
	},
	["cls.priest.muse.w30.kaldorei.022"] = {
		"Outsiders mistake the Sisterhood's quiet for coldness. It's closer to good manners: one doesn't talk over a goddess.",
		"Kaldorei priests speak softly out of habit. In a temple of Elune, raising one's voice feels like interrupting.",
	},
	["cls.priest.muse.w30.kaldorei.023"] = {
		"bows toward no particular direction, as kaldorei priests do, since the goddess is never anywhere in particular, and straightens with quiet care.",
		"turns {g:his|her} palms upward in the open kaldorei gesture of thanks to Elune, holds it a few moments, and lets the hands drop.",
	},
	["cls.priest.muse.w30.kaldorei.024"] = {
		"Elune's priests are healers first. The glaives are for whoever forgets that.",
		"I serve the goddess of mercy. Please don't mistake her for the goddess of second chances.",
	},
	["cls.priest.muse.w30.orison.001"] = {
		"Kneeling is easy. Staying down once the knees begin to lodge complaints, that is the practice.",
		"Anyone can kneel. The prayer really starts a little later, when the knees file their first objection.",
	},
	["cls.priest.muse.w30.orison.002"] = {
		"Half the teachers say kneel, the other half say a prayer doesn't care where the knees are. I kneel where the ground allows it, and stand when it's mud.",
		"Kneel or stand? The trainers never settled it. My own rule is simpler: kneel on stone, stand in mud.",
	},
	["cls.priest.muse.w30.orison.003"] = {
		"Halfway through the prayer my mind went off to price candles. I fetched it back. That fetching, the elder priests say, is most of what prayer is.",
		"I started praying and ended up wondering whether the bread would last two more days. I brought myself back. Acolytes learn that the bringing back is the exercise.",
	},
	["cls.priest.muse.w30.orison.004"] = {
		"presses a thumbnail into one knuckle and holds it there, the small sting keeping a long prayer from drifting.",
		"digs a thumbnail lightly into the side of a finger, a private trick for staying inside a prayer that wants to wander off.",
	},
	["cls.priest.muse.w30.orison.005"] = {
		"Where was I. No, from the top. It doesn't count if I skip the middle.",
		"Lost my place. Start over, properly, and slower.",
	},
	["cls.priest.muse.w30.orison.006"] = {
		"People say 'pray for me' the way they say 'mind how you go'. I take them at their word. The list is very long by now, and none of them know they're on it.",
		"Strangers ask for a prayer in passing and forget they asked. I don't forget. I keep them all, a long quiet roll of people who meant it lightly.",
	},
	["cls.priest.muse.w30.orison.007"] = {
		"I still pray for the woman with the bad hip whose name I never caught. What answers seems to know who I mean.",
		"Half my prayers are for people I can only describe: the boy with the burned hand, the carter who coughed. Names would be tidier. Descriptions seem to arrive just as well.",
	},
	["cls.priest.muse.w30.orison.008"] = {
		"After a hard fight, the acolytes are taught, a word for the one who fell on the other side. I say it. It's the least convincing prayer I know, and I've never skipped it.",
		"Those I've had to strike down get a line in my prayers. A short one. It would be dishonest to make it long, and worse to leave it out.",
	},
	["cls.priest.muse.w30.orison.009"] = {
		"finds {g:his|her} hands already folded over the bread before deciding to give thanks, and gives them anyway.",
		"pauses with the bread halfway up, sets it down, and says a few silent words first, as the habit insists.",
	},
	["cls.priest.muse.w30.orison.010"] = {
		"Some prayers come like water from a spring. Others I haul up hand over hand, and the rope burns.",
		"Not every prayer flows. Most I have to haul up from somewhere deep, an arm's length after another, shoulders complaining by the end.",
	},
	["cls.priest.muse.w30.orison.011"] = {
		"Nothing to report. No requests either. Just checking in.",
		"Nothing to ask. I only stopped by so the habit doesn't rust.",
	},
	["cls.priest.muse.w30.orison.012"] = {
		"Novices are taught to close their eyes. On the road I pray with mine open, and nobody has complained, least of all whatever listens.",
		"Eyes closed for prayer, the acolytes learn. Away from the temple I keep them open and pray at whatever is in front of me. It hasn't made the answers any rarer.",
	},
	["cls.priest.muse.w30.orison.013"] = {
		"I began with thanks and ended in a list of grievances. I let it stand. A prayer that only says the polite part isn't honest.",
		"It turned into complaining halfway. I didn't stop it. Whatever listens has surely heard worse from me, and better.",
	},
	["cls.priest.muse.w30.orison.014"] = {
		"Say one word over and over and it falls apart into sounds. Keep saying it and, somewhere past the boredom, it comes back meaning more.",
		"I repeated a single word until it was only noise in my mouth. Then I kept on, and it filled back up, heavier than before.",
	},
	["cls.priest.muse.w30.orison.015"] = {
		"The teachers forbid bargaining in prayer. I still catch myself offering terms: this much patience from me for that much mercy for them, like a haggler at a stall.",
		"No deals, the trainers say: prayer isn't a market. Then why do I keep showing up with something to trade?",
	},
	["cls.priest.muse.w30.orison.016"] = {
		"For a long while I asked for things to change. Now I mostly ask to be changed enough to bear them. It's a smaller request, and it gets answered more often.",
		"Asking the world to bend rarely works. Asking to bend a little myself works rather better, and it's a humbler prayer.",
	},
	["cls.priest.muse.w30.orison.017"] = {
		"kneels, shifts, fishes a pebble out from under one knee, flicks it away, and kneels again as if nothing had happened.",
		"settles onto both knees, winces, removes a small stone from beneath the robe, and begins the prayer over from the start.",
	},
	["cls.priest.muse.w30.orison.018"] = {
		"unclasps {g:his|her} hands after a long prayer and studies the pale marks the fingers left on each other.",
		"lets the folded hands come apart slowly and looks at the dents left in the skin, as if they were the only reply worth reading.",
	},
	["cls.priest.muse.w30.orison.019"] = {
		"sits back on {g:his|her} heels at the end of a prayer, waits a while for something, and nods as though it came.",
		"finishes, stays kneeling a little longer with head tilted, listening, then rises with a small, unbothered nod.",
	},
	["cls.priest.muse.w30.orison.020"] = {
		"Sorry. Lost the thread. You'll have to take the rest as read.",
		"Forgive the short version. You know the long one by heart.",
	},
	["cls.priest.muse.w30.orison.021"] = {
		"That was a terrible prayer. Honest, though.",
		"Clumsy. Meant it, mind. But clumsy.",
	},
	["cls.priest.muse.w30.orison.022"] = {
		"I've asked for the same thing so long that the words have worn smooth, like a step everyone uses. Maybe that's what it was waiting for.",
		"One request, asked so often the edges came off it. What's left is simpler than what I started with, and truer.",
	},
	["cls.priest.muse.w30.orison.023"] = {
		"When I walk far, I pray in time with my feet, a phrase every four steps. The prayer gets very plain that way, and very steady.",
		"A walking prayer has no room for flourishes. Left, right, a word, a word. By the end it is mostly footsteps, and that seems to be enough.",
	},
	["cls.priest.muse.w30.orison.024"] = {
		"When my own words fail I use the ones every novice learns first, the short plain ones. They hold better than anything I've written since.",
		"Out of words of my own, I fall back on the first prayer acolytes are given. Simple as bread. It has never once failed me.",
	},
	["cls.priest.muse.w30.orison.025"] = {
		"I skipped a few days of prayer, and coming back felt like greeting a friend I'd neglected: awkward first words, then the old ease, as if nothing had lapsed.",
		"After a lapse, the first prayer back is stiff and overpolite. By the third it has its old ease back.",
	},
	["cls.priest.muse.w30.orison.026"] = {
		"According to the elder priests, the prayer you least want to say is the one that does you good. I've tested it. I resent how right they are.",
		"Elder priests like to say the reluctant prayer counts double. I have no way to check their arithmetic, but I say it anyway.",
	},
	["cls.priest.muse.w30.orison.027"] = {
		"begins a prayer in a murmur, stops, frowns, and starts again with plainer words.",
		"murmurs an opening phrase, shakes {g:his|her} head at it, and tries a simpler one, which seems to suit better.",
	},
	["cls.priest.muse.w30.orison.028"] = {
		"I prayed that my boots would dry. Then I felt ashamed of asking for something so small. Then I wondered who taught me that small things don't count.",
		"Is it petty to pray for dry socks? Whatever listens has never told me which requests are too little to bother with.",
	},
	["cls.priest.muse.w30.orison.029"] = {
		"Thanks first, then requests: that's the order acolytes are drilled in. Most of the time the thanks run so long I forget what I meant to ask.",
		"Gratitude before asking, the trainers insist. I've noticed that if I do the gratitude honestly, half the requests quietly withdraw themselves.",
	},
	["cls.priest.muse.w30.orison.030"] = {
		"I pray aloud when nobody can hear and silently when someone can. Not out of shame. A prayer said for an audience starts to listen to the audience instead.",
		"Spoken, a prayer has edges. Silent, it can sprawl. I use the spoken kind when my thoughts need fencing in.",
	},
	["cls.priest.muse.w30.orison.031"] = {
		"moves {g:his|her} lips through a familiar prayer and stops once, frowning, like someone catching a misspelled word in a letter.",
		"recites something silently, pauses on one phrase, says it over more carefully, and goes on.",
	},
	["cls.priest.muse.w30.orison.032"] = {
		"A long prayer is a test of endurance. A short one is a test of honesty. I fail the second more often.",
		"Anyone can pray for an hour. Saying the whole of it in one true sentence is the hard part.",
	},
	["cls.priest.muse.w30.orison.033"] = {
		"Palms up or palms down. Three teachers, three answers. Up, then. Easier to catch things.",
		"Hands up, hands down, hands folded. The arguments over this. I just want to get on with it.",
	},
	["cls.priest.muse.w30.orison.034"] = {
		"Now and then I pray for someone who never asked and never will: a sour guard, a merchant who cheated me. It costs them nothing and annoys me a great deal, which I suspect is the point.",
		"I slip the rude ones into my prayers without telling them. A small revenge, and the only kind I'm allowed.",
	},
	["cls.priest.muse.w30.orison.035"] = {
		"Nobody warns acolytes how dull prayer can be. Not hard: dull. Like sweeping. You do it because the floor needs it, not because it's thrilling.",
		"Most prayer is about as thrilling as scrubbing a pot. Not a complaint. Clean pots are how anyone eats.",
	},
	["cls.priest.muse.w30.orison.036"] = {
		"taps a slow beat against {g:his|her} knee with two fingers, keeping time for a prayer that has no tune.",
		"keeps a slow count against one knee with a fingertip, the way some priests pace a long prayer.",
	},
	["cls.priest.muse.w30.orison.037"] = {
		"I pray most faithfully when things go badly. When they go well I forget for days. Gratitude needs more discipline than need does.",
		"Trouble sends me to my knees without being asked. Good fortune never does. I've had to make a rule of it.",
	},
	["cls.priest.muse.w30.orison.038"] = {
		"The teachers wanted prayer set apart, with a hush around it. I mostly pray while doing something else: lacing boots, wringing out a cloth. It goes in with the chore and comes out finished.",
		"Half my prayers happen with my hands busy: knotting a cord, picking grit out of the bread. I suspect the busy ones are more honest.",
	},
	["cls.priest.muse.w30.orison.039"] = {
		"The prayers still sit on me like borrowed clothes, a little long in the sleeve. The acolytes ahead of me swear they shrink to fit.",
		"Every prayer I know is still new enough that I can hear myself saying it. They say that stops. I'm not sure I want it to.",
	},
	["cls.priest.muse.w30.orison.040"] = {
		"The prayers have worn grooves in me by now. I fall into them without thinking, which is a comfort and also the thing I must watch.",
		"After so many years the words run on their own. I've started changing one each time, on purpose, so I have to be present for it.",
	},
	["cls.priest.muse.w30.orison.041"] = {
		"Short one, this time. You know why.",
		"Not much to say. Take the quiet instead; it's sincere.",
	},
	["cls.priest.muse.w30.orison.042"] = {
		"remains kneeling well after the prayer has ended, as if the end had slipped by unnoticed.",
		"stays on {g:his|her} knees past the last word, then seems to remember the rest of the world and gets up.",
	},
	["cls.priest.muse.w30.orison.043"] = {
		"A prayer before setting out isn't a request for safety. It's more like patting my pockets: patience, yes; temper, under control; the people I mean to help, accounted for.",
		"Before the road, a short prayer like a last look round a room: nothing left burning, nothing forgotten, nobody owed an apology.",
	},
	["cls.priest.muse.w30.orison.044"] = {
		"I've heard priests of other peoples pray: different words, different postures, and at the end the same tired patience.",
		"Watch enough priests of other peoples at prayer and the words stop mattering. What stays the same is the moment their shoulders drop.",
	},
	["cls.priest.muse.w30.orison.045"] = {
		"gets up from kneeling in two careful stages, one knee and then the other, like someone climbing out of a deep chair.",
		"rises from prayer slowly, in installments, a hand pressed to one knee to coax it along.",
	},
	["cls.priest.muse.w30.orison.046"] = {
		"mouths a short list of names, pausing over one as if checking it is still the right spelling.",
		"murmurs a string of names in a low monotone, each one given exactly the same care as the last.",
	},
	["cls.priest.muse.w30.orison.047"] = {
		"says something quiet and sincere to nobody visible, then looks faintly embarrassed, as though the air had overheard.",
		"finishes a whispered thanks and glances around, a little sheepish, like someone caught talking to a cat.",
	},
	["cls.priest.muse.w30.orison.048"] = {
		"sits very still with closed eyes, lips not moving, the kind of prayer that has run out of words and kept going anyway.",
		"keeps a wordless stillness for some time, hands loose, face patient, praying the way a stone waits.",
	},
	["cls.priest.muse.w30.orison.049"] = {
		"leaves a comfortable spot with a small grunt, kneels, and begins the prayer {g:he|she} had been hoping to skip.",
		"eyes the hard ground with open reluctance, then kneels on it, because the habit does not take excuses.",
	},
	["cls.priest.muse.w30.orison.050"] = {
		"shifts {g:his|her} weight from one knee to the other without breaking the prayer, practiced at enduring the long ones.",
		"eases the strain from one knee onto the other mid-prayer, the words never faltering, an old trick of the patient.",
	},
	["cls.priest.muse.w30.orison.051"] = {
		"runs a finger along the edge of a much-thumbed page, reads one line, and closes the book, that line apparently enough.",
		"opens the little book, reads a single sentence several times over, and puts it away, as if one were plenty.",
	},
	["cls.priest.muse.w30.orison.052"] = {
		"Hands, stop that. I haven't decided to pray yet.",
		"Already folded? Fine. You win, hands.",
	},
	["cls.priest.muse.w30.orison.053"] = {
		"Down, knees. You can complain afterward.",
		"Knees, I know. I know. Just a short one.",
	},
	["cls.priest.muse.w30.orison.054"] = {
		"Learning to pray through noise was the real training: a dog barking, a cart going past, someone arguing over the price of rope. Quiet is a luxury the practice can't depend on.",
		"Praying in a quiet room is easy. The skill is praying beside a quarrel over the price of rope, and still meaning it.",
	},
	["cls.priest.muse.w30.pious.001"] = {
		"Sit down at a table in a robe and the jokes stop, as if I'd be shocked. I'd like to hear the endings. I know a few worse.",
		"The surest way to hush a tavern table is to join it in robes. The talk turns polite and the ale goes down slowly.",
		"Folk assume a priest wants a quiet corner. Now and then I'd like to be dealt into the game with everyone else.",
	},
	["cls.priest.muse.w30.pious.002"] = {
		"Order an ale in a robe and the innkeeper pauses, just a beat, as if checking the rules on my behalf.",
		"The pause before an innkeeper pours for a priest is short, but it is always there.",
	},
	["cls.priest.muse.w30.pious.003"] = {
		"smooths the front of {g:his|her} robe and straightens the collar with more care than the moment deserves.",
		"tugs at a sleeve until both cuffs sit level, then acts as though nothing of the kind took place.",
		"studies {g:his|her} face in the surface of a cup of water and gives the reflection a small, stern look.",
	},
	["cls.priest.muse.w30.pious.004"] = {
		"Vanity is on every list of things a priest should rise above. I've risen above most of it. Not the hair.",
		"I'm entirely free of vanity, and I'd like that noticed.",
		"Humility is a fine thing. Mine is rather admired, I'm told, mostly by me.",
	},
	["cls.priest.muse.w30.pious.005"] = {
		"My bandage knots are the neatest anyone has ever seen. Nobody has said so. I've decided their quiet is admiration.",
		"Of all my gifts, the one I treasure most is the bandage that stays put. No glory in it. Not a scrap of glow.",
	},
	["cls.priest.muse.w30.pious.006"] = {
		"Nothing humbles a priest like tripping on a hem right after advising someone to watch their step.",
		"The trouble with offering wise counsel is that the hem of a robe is always listening, waiting for its moment.",
	},
	["cls.priest.muse.w30.pious.007"] = {
		"There's a special humiliation in mending a sprained ankle and watching its owner sprain the other one on the way out.",
		"Mend a twisted ankle, watch the patient bolt off and twist the second. Nobody warns you how often that happens.",
	},
	["cls.priest.muse.w30.pious.008"] = {
		"There's a blessing I know cold, and it still waits for an audience before it loses its middle.",
		"The simplest blessing I know deserts me only when someone is listening closely. It's very consistent about that.",
	},
	["cls.priest.muse.w30.pious.009"] = {
		"People lower their voices around a priest, as if every room I walk into turned into a temple. I'd rather it stayed a room.",
		"Strangers start whispering when I come near, the way people do beside an altar. I'm not the altar. At most I sweep around it.",
	},
	["cls.priest.muse.w30.pious.010"] = {
		"Whenever something shady gets proposed, every head turns toward the priest, as if I were the weather vane of decency.",
		"It seems I'm everyone's conscience by default. Nobody asked whether I wanted the post, and it pays nothing.",
		"When someone wonders aloud whether a thing is wrong, they look at me. When they decide to do it anyway, they look elsewhere.",
	},
	["cls.priest.muse.w30.pious.011"] = {
		"To most people a priest is a physician who forgot to charge. They're not wrong, which is the irritating part.",
		"Folk come to a priest for the price, not the prayer. The prayer comes along anyway. It's included.",
	},
	["cls.priest.muse.w30.pious.012"] = {
		"Yes, priests laugh. Mostly at people who ask whether priests laugh.",
		"Fun? I had some, once. Then somebody needed a splint.",
		"Priests laugh plenty. Just rarely where anyone expects it.",
	},
	["cls.priest.muse.w30.pious.013"] = {
		"The dying tell the best jokes. They've nothing left to protect. I laugh at every one, and I've never thought it disrespectful.",
		"A last joke deserves a real laugh, not a polite one. That's one of the few rules about deathbeds I have no doubt about.",
		"Some of the bravest people I've tended went out complaining about the soup. I took it as a good sign, every time.",
	},
	["cls.priest.muse.w30.pious.014"] = {
		"When someone at the end asks whether there's ale where they're going, the honest answer is 'I don't know' and the kind one is 'I hope so'. I give both.",
		"Asked about ale on the far side, I've always said I'd put in a word. It's the one promise nobody can check up on.",
	},
	["cls.priest.muse.w30.pious.015"] = {
		"Somehow the priest always ends up dividing the spoils, as if the holy came with a good eye for fair shares. It comes with a good eye for sulking.",
		"Ask the priest to split the loot and you've made the priest the villain of the next hour.",
	},
	["cls.priest.muse.w30.pious.016"] = {
		"People shout at priests in a way they'd never shout at a guard. The guard might shout back.",
		"Being known for patience mostly means being picked as the safe one to snap at.",
	},
	["cls.priest.muse.w30.pious.017"] = {
		"I'd never say aloud that I mend better than the healer at the next camp. I'd think it, and enjoy it, and then regret it in a tidy, practiced way.",
		"Envy of another healer's quick hands is beneath a priest. So I keep it beneath me, where I can step on it now and then.",
	},
	["cls.priest.muse.w30.pious.018"] = {
		"Half the thanks for a mending go to whoever stood nearest the patient. I've been mistaken for a bystander at my own work.",
		"Someone always thanks the warrior for the healing. The warrior always accepts.",
	},
	["cls.priest.muse.w30.pious.019"] = {
		"People ask whether I can bring someone back in the tone they'd use to ask if I'm free for supper. It isn't a supper sort of question.",
		"Calling someone back across death is the one thing about priests everybody has heard of, and nobody understands how little it promises.",
	},
	["cls.priest.muse.w30.pious.020"] = {
		"arranges {g:his|her} face into something serene, holds it a moment, then lets it go with visible relief.",
		"tries out a calm, kindly expression, gets it nearly right, and drops it with a shrug.",
	},
	["cls.priest.muse.w30.pious.021"] = {
		"In a robe, beggars pass me by. I suppose they can spot a fellow professional.",
		"The robe makes pickpockets skip me entirely. Either it looks poor or it looks watched over. I'm content with either.",
	},
	["cls.priest.muse.w30.pious.022"] = {
		"People decide who I am from the robe before I've said a word. It saves time, and it's usually wrong in interesting ways.",
		"The robe introduces me before I can. Its version of me is calmer, kinder and much duller than the real one.",
	},
	["cls.priest.muse.w30.pious.023"] = {
		"Someone always wants to know whether my faith is better than theirs. I tell them mine is mostly chores.",
		"Comparing faiths over supper is a sport for people who've never had to set a bone at the end of it.",
	},
	["cls.priest.muse.w30.pious.024"] = {
		"Some folk keep a priest at arm's length, as if a sermon might break out. I only preach when asked, and nobody ever asks.",
		"There's a kind of person who sees a robe and braces for a lecture. I never give one, out of pure spite.",
	},
	["cls.priest.muse.w30.pious.025"] = {
		"I remember everyone's old complaints: the bad shoulder, the cough that comes back. People find it touching or alarming, about evenly.",
		"Meet me twice and I'll ask after your elbow. Some folk are moved by that. Others start avoiding me.",
	},
	["cls.priest.muse.w30.pious.026"] = {
		"Every so often someone calls me 'revered one', and I check behind me for whoever they meant.",
		"Titles make me itch. Use my name, or just wave when you're bleeding. Either works.",
	},
	["cls.priest.muse.w30.pious.027"] = {
		"Folk hold doors for priests, as if cloth meant porcelain. I let them. It's one of the few perks.",
		"People step aside for a robe as though it might chip. I've never once corrected them.",
	},
	["cls.priest.muse.w30.pious.028"] = {
		"People expect forgiveness from a priest on demand, like water from a pump. Mine runs, but the handle's stiff.",
		"Being expected to forgive everyone is a heavy thing to haul around. I set it down now and then, just long enough to grumble.",
	},
	["cls.priest.muse.w30.pious.029"] = {
		"I've never once lost my wits at the sight of a wound. At an alchemist's bill, very nearly.",
		"Wounds don't make me queasy. Prices do. The alchemists know it and enjoy it.",
	},
	["cls.priest.muse.w30.pious.030"] = {
		"People assume I've never done anything foolish. I've simply done it where nobody I know was watching.",
		"My reputation for good sense rests entirely on choosing my audience well.",
	},
	["cls.priest.muse.w30.pious.031"] = {
		"There's no dignified way to chase a runaway apple in a robe. I've tried most of the undignified ones.",
		"A robe and a rolling apple make a poor pair. Dignity is the first thing to go, and the apple usually wins.",
	},
	["cls.priest.muse.w30.pious.032"] = {
		"Pride is the failing priests are warned against most often, which is why every priest is quietly proud of having been warned.",
		"Teachers say pride is a priest's worst habit. I took the lesson so well that I'm rather pleased with myself about it.",
	},
	["cls.priest.muse.w30.pious.033"] = {
		"I like being needed. I'm told that's a flaw in a priest. I'm told so by people who need me.",
		"Wanting to be wanted is a poor motive for this work, the wise ones say. They say it, and then they send for me.",
	},
	["cls.priest.muse.w30.pious.034"] = {
		"Every priest secretly enjoys being the calmest person in a panic. It's the one vanity the work hands out for free.",
		"Keeping a level face while everyone else flaps is a small, unholy pleasure, and I've stopped pretending otherwise.",
	},
	["cls.priest.muse.w30.pious.035"] = {
		"The robe does half the work of looking wise. The rest is keeping my mouth shut at the right moment.",
		"Looking wise is mostly cloth and timing. Being wise is another matter, and much less often asked of me.",
	},
	["cls.priest.muse.w30.pious.036"] = {
		"Being corrected by a child on the words of a blessing is a humbling all of its own. The worst part is when the child is right.",
		"Children listen to blessings far more closely than adults do. They'll catch a skipped word and tell everyone.",
	},
	["cls.priest.muse.w30.pious.037"] = {
		"Some village grandmother's poultice will now and then beat a priest's prayer. I've learned to ask what's in it, and not to sulk.",
		"When an old wife's remedy works better than my craft, the right response is to take notes. I do. Grudgingly.",
	},
	["cls.priest.muse.w30.pious.038"] = {
		"Piety is a reputation that arrives before me and lingers after. In between, I'm just someone who'd like a chair.",
		"My good name walks a little ahead of me everywhere. It's taller than I am and never gets tired.",
	},
	["cls.priest.muse.w30.pious.039"] = {
		"I keep one truly terrible joke ready for the very worst moments. Laughter gets in where comfort can't.",
		"A bad pun at a sickbed has done more good than some of my best words. I don't fully understand why. I keep a few handy.",
	},
	["cls.priest.muse.w30.pious.040"] = {
		"Sooner or later someone asks me to make my hands glow, like a juggler at a fair. I've done it. I'm not boasting about the applause.",
		"The holy is not a trick for a fair, I tell them. Then a child asks nicely and I make a small glow anyway.",
	},
	["cls.priest.muse.w30.pious.041"] = {
		"I do have a sense of humor. It's just been busy.",
		"My humor is fine, thank you. It's resting between patients.",
		"Humor? Plenty. It comes out after the bandages.",
	},
	["cls.priest.muse.w30.pious.042"] = {
		"You can talk at a normal volume. I'm a {g:priest|priestess}, not a sleeping baby.",
		"No need to whisper near me. I've heard every word you know, and most of them came from the injured.",
	},
	["cls.priest.muse.w30.pious.043"] = {
		"Being good isn't the same as being dull. I'm the proof of at least one of those.",
		"Virtue and tedium are separate things. Give me an hour and I'll show you which one I've got.",
	},
	["cls.priest.muse.w30.pious.044"] = {
		"notices {g:his|her} own pious pose, hands folded just so, and unfolds them with a small grimace.",
		"realizes {g:he|she} has been standing like a temple statue, very straight and very still, and slouches on purpose.",
	},
	["cls.priest.muse.w30.pious.045"] = {
		"accepts an imaginary compliment with a gracious nod, then glances about to make sure nobody saw.",
		"bows very slightly to no one at all, as if acknowledging applause, and then laughs at {g:himself|herself}.",
	},
	["cls.priest.muse.w30.pious.046"] = {
		"squares the edges of a small book until it sits perfectly straight, about as vain as a priest is allowed to be.",
		"rubs a scuff off one boot with a thumb, then the other, and studies both with a critical eye.",
	},
	["cls.priest.muse.w30.pious.047"] = {
		"lets out a dry little laugh at nothing in particular, the kind of laugh learned at bedsides.",
		"smiles crookedly at some private joke, the grim sort that only makes sense to those who sit with the sick.",
	},
	["cls.priest.muse.w30.pious.048"] = {
		"Fresh in the robe, I get called 'little priest' by people twice my size and half my learning. I let them. For now.",
		"The newer the robe, the more advice strangers give about how to wear it. I nod at all of it.",
	},
	["cls.priest.muse.w30.pious.049"] = {
		"Don't look so solemn on my account. I've seen you eat.",
		"No need to put on a pose for me. Nobody else bothers.",
	},
	["cls.priest.muse.w30.pious.050"] = {
		"I'll admit to one vanity: I like the sound of my blessing voice. It's lower than my ordinary one, and far more convincing.",
		"My blessing voice and my everyday voice are two different people. The first gets more respect and does much less work.",
	},
	["cls.priest.muse.w30.robe.001"] = {
		"People flinch when my fingers touch a hurt. I've taken to warming them on a cup first, out of courtesy.",
		"Cold fingers on a fresh bruise: I see the wince every time. A minute around a warm mug fixes most of it.",
	},
	["cls.priest.muse.w30.robe.002"] = {
		"gets up from kneeling in three stages, one hand on a knee, and pretends the last creak came from the floor.",
		"rises off both knees slowly, joint by joint, like someone unfolding a map that was folded wrong.",
	},
	["cls.priest.muse.w30.robe.003"] = {
		"Wear a robe long enough and someone will ask you to conjure them a drink. I've learned to point toward the nearest mage.",
		"Robes confuse people. Half of them expect fireworks from me, the other half a lecture on virtue.",
	},
	["cls.priest.muse.w30.robe.004"] = {
		"A new robe is stiff as a plank for the first weeks. It only starts to listen once it knows where my elbows go.",
		"Nobody warns you that robes must be broken in, like boots. The good ones take the shape of the way you kneel.",
	},
	["cls.priest.muse.w30.robe.005"] = {
		"These sleeves have been in more soup than any spoon I own.",
		"Wide sleeves look very devout right up until they drag through the stew.",
		"My sleeves have tasted every inn's cooking. They report that it is mostly salt.",
	},
	["cls.priest.muse.w30.robe.006"] = {
		"reties the cord at {g:his|her} waist and tugs the knot twice: the same knot, the same two tugs as always.",
		"undoes the belt-cord, smooths the robe flat with both palms, and knots it again a finger's width tighter.",
		"loosens the cord at the waist a little, sits back, and lets the robe hang easy for a while.",
	},
	["cls.priest.muse.w30.robe.007"] = {
		"Cloth makes no noise. Among people dressed in iron, I'm the one nobody hears arrive, and I've grown fond of that small quiet.",
		"Armor clanks and creaks. A robe only whispers against itself, and some days that whisper is all the company I want.",
	},
	["cls.priest.muse.w30.robe.008"] = {
		"In cloth, every knock goes straight to the bone. People in armor find a dent in the metal; I find the dent in me.",
		"Every knock taken in a robe ends up in the bones. By now I can tell by touch which ones will pass quickly.",
	},
	["cls.priest.muse.w30.robe.009"] = {
		"Anyone in cloth learns to fall well: shoulder first, chin tucked, up again before anyone has to look.",
		"No armor ever taught anyone how to land. I can drop and roll like a tumbler at a fair. Nobody applauds.",
	},
	["cls.priest.muse.w30.robe.010"] = {
		"scrubs at a stubborn mark on the front of the robe with a wet thumb, gives up, and decides it is part of the pattern now.",
		"wrings out a corner of the robe after a hasty wash and holds it up, weighing whether gray can be counted as white.",
	},
	["cls.priest.muse.w30.robe.011"] = {
		"Tailors love priests. One garment, worn to threads, then bought again in exactly the same cut.",
		"Tailors say priests are their steadiest customers: a single robe, worn until it frays, and then the same one all over.",
	},
	["cls.priest.muse.w30.robe.012"] = {
		"Acolytes argue about the color of a robe as if it were doctrine. Pale shows the work; dark hides it. Each camp thinks the other vain.",
		"Pale robes let every stain tell on the day. Dark ones spare everyone the details. I've worn both, and neither made me holier.",
	},
	["cls.priest.muse.w30.robe.013"] = {
		"Whoever cut this robe forgot that priests carry things. One pocket. One.",
		"If I ever design a robe, it will have eleven pockets and no dignity whatsoever.",
		"A pocket for the book, a pocket for the bread, and the rest goes up my sleeve like a conjurer's tricks.",
	},
	["cls.priest.muse.w30.robe.014"] = {
		"folds the skirt of the robe under both knees before kneeling, a small cushion learned from long practice.",
		"tucks a fold of cloth beneath {g:his|her} knees and settles onto them with care, as onto a bench that has betrayed {g:him|her} before.",
	},
	["cls.priest.muse.w30.robe.015"] = {
		"Nobody talks about the back. After a day bent over cots and bedrolls, I end it shaped like a question.",
		"Kneeling is fine. It's the leaning that ruins me: long stretches tipped forward over someone, then the slow walk back to upright.",
	},
	["cls.priest.muse.w30.robe.016"] = {
		"Long robes and steep stairs are old enemies. I lift the front like someone stepping over a puddle and hope nobody important is watching.",
		"Every staircase is a small test of grace for anyone in a robe down to the ankles. I have failed it in public.",
	},
	["cls.priest.muse.w30.robe.017"] = {
		"lifts a sleeve absently to {g:his|her} face; it smells of candle smoke and old incense, as every robe does in the end.",
		"brushes at a sleeve, and a faint smell of wax and smoke rises from the weave, stubborn as a habit.",
	},
	["cls.priest.muse.w30.robe.018"] = {
		"This robe has three patches now, none of them the same color. It looks less like a garment than a ledger.",
		"I could buy a new robe. But this one knows where I've knelt, and the patches only bother tailors.",
	},
	["cls.priest.muse.w30.robe.019"] = {
		"Put on a robe and people stop swearing when you pass. Then they start again, louder, once you've turned the corner.",
		"A robe changes how people talk around you. Most go quieter. A few become very interested in their own boots.",
	},
	["cls.priest.muse.w30.robe.020"] = {
		"My hands are soft everywhere a soldier's are hard, and hard in one place only: the side of the finger that turns the pages.",
		"No grip calluses on me. Only a small ridge on two fingertips, from turning pages and pinching out wicks.",
	},
	["cls.priest.muse.w30.robe.021"] = {
		"inspects the sole of one soft cloth shoe, worn thin as paper under the ball of the foot, and puts it back on anyway.",
		"shakes a pebble out of one thin shoe, studies it as though it had done this on purpose, and slips the shoe back on.",
	},
	["cls.priest.muse.w30.robe.022"] = {
		"Between me and the world there is a layer of cloth and whatever I can ask for. Most days that's enough. I keep the other days in mind.",
		"I know exactly how thin my robe is. I've stopped pretending otherwise, and it has made me careful rather than afraid.",
	},
	["cls.priest.muse.w30.robe.023"] = {
		"I can toughen anyone's body with a word, and I still bark my shin on every bed frame I walk past.",
		"A word of fortitude for every traveler who asks. For my own shins against the furniture, nothing seems to work.",
	},
	["cls.priest.muse.w30.robe.024"] = {
		"Give me a stool and a cup, and nobody hears another word from me until the cup is empty.",
		"Sit. Drink. Don't talk to me. That isn't rudeness, it's the whole method.",
		"Water first, words after. In that order, or not at all.",
	},
	["cls.priest.muse.w30.robe.025"] = {
		"Water tastes different everywhere: of stone, of iron, of the skin that carried it. Out of necessity I've become a small expert.",
		"Some people collect wines. I collect the taste of water from every pump and spring I've sat beside to recover.",
	},
	["cls.priest.muse.w30.robe.026"] = {
		"dunks a hard heel of bread into a cup of water until it gives in, then eats it with grave attention.",
		"breaks a stale roll in two, offers the larger half to nobody in particular, and eats both halves slowly.",
	},
	["cls.priest.muse.w30.robe.027"] = {
		"Short nails, clean hands, sleeves that push up in a moment. Half of this craft is simply being ready to touch someone.",
		"I keep my nails short the way a smith keeps the forge banked: out of habit, and because the moment always comes.",
		"Trimmed nails and pinned sleeves are the only preparation nobody ever sees. They matter more than most of what people do see.",
	},
	["cls.priest.muse.w30.robe.028"] = {
		"draws the hood up for a moment, not against anything in particular, simply to make a small room to think in.",
		"pulls the cowl forward until there is nothing to look at but {g:his|her} own lap and two folded hands.",
	},
	["cls.priest.muse.w30.robe.029"] = {
		"Acolytes say the temples hand robes down, so a novice may wear the sleeves of someone long buried. Nobody finds it strange. I find it a comfort.",
		"In the temples, they say, good cloth is never thrown away. It moves from one pair of shoulders to the next, and the stories go along with it.",
	},
	["cls.priest.muse.w30.robe.030"] = {
		"Kneeling is easy. Standing up afterward is where the real devotion comes in.",
		"My knees have their own views on prayer. They don't match mine.",
		"Every time I kneel, my knees file a small complaint. Every time, I overrule them.",
	},
	["cls.priest.muse.w30.robe.031"] = {
		"tucks both hands into the opposite sleeves and waits for the fingers to remember what they are for.",
		"works each knuckle in turn between thumb and finger, coaxing a little feeling back into cold hands.",
	},
	["cls.priest.muse.w30.robe.032"] = {
		"A long stretch of work wears my voice down to a rasp. Nobody counts the throat among a priest's tools until it gives out.",
		"I've learned to say the words low and even. Shouting them makes them no stronger; it only leaves me croaking by supper.",
	},
	["cls.priest.muse.w30.robe.033"] = {
		"Oddly, the arms tire first. Holding both hands out toward someone for a long while is harder work than it looks.",
		"Whoever thinks praying over someone is restful has never held their arms out through a long mending. My shoulders keep the count.",
	},
	["cls.priest.muse.w30.robe.034"] = {
		"sits down cross-legged and lets the robe pool around {g:him|her} like a spilled sack of flour.",
		"settles down with a small grunt, gathering the folds of the robe into {g:his|her} lap so nothing trails in the dust.",
	},
	["cls.priest.muse.w30.robe.035"] = {
		"A robe is a garment, a blanket, a towel, a sling and a cushion. The tailors only charge for the first.",
		"I've used this robe for everything except what it was made for: carrying kindling, drying a cup, padding a sore shoulder.",
	},
	["cls.priest.muse.w30.robe.036"] = {
		"My robe still smells of the trainer's storeroom. I keep catching myself smoothing it, as if someone might take it back.",
		"Fresh cloth, untested knees. Neither has been put to any real trial yet, and I can feel both of them waiting.",
	},
	["cls.priest.muse.w30.robe.037"] = {
		"I've worn out more robes than I can count. Only the way I tie the cord has stayed the same through all of them.",
		"Robes come and go. The knees underneath have stayed, and they remember every one.",
	},
	["cls.priest.muse.w30.robe.038"] = {
		"Being easy to hurt has made me hard to discourage. I never planned it that way.",
		"Frailty is a teacher with poor manners and a long memory. I learn from it better than I expected to.",
	},
	["cls.priest.muse.w30.robe.039"] = {
		"finds a toggle missing at the collar of the robe, searches every fold for it, and settles for a knot of thread instead.",
		"bites off a length of thread and ties a loose toggle back in place, frowning at the knot until it behaves.",
	},
	["cls.priest.muse.w30.robe.040"] = {
		"I own thread in exactly one color. Every robe I've repaired ends up embroidered in it, whether it suits or not.",
		"My repairs are not invisible. I've made peace with that: anyone who looks closely can read every place the cloth has snagged.",
	},
	["cls.priest.muse.w30.robe.041"] = {
		"Trainers say a priest needs strong legs more than strong arms: standing, kneeling, standing again. My calves agree with them.",
		"The trade is mostly standing. By beds, at the back, while everyone else sits. Nobody counts it as work.",
	},
	["cls.priest.muse.w30.robe.042"] = {
		"There. Patched once more. You and I are going to outlast a great deal of armor.",
		"Hold together a while longer. I can't afford you twice.",
	},
	["cls.priest.muse.w30.robe.043"] = {
		"Before any real work I wash my face and hands, whether they need it or not. It's less about cleanliness than a door closing behind me.",
		"A splash on the face, a wipe of the hands, and I become someone slightly different: the one who is allowed to touch strangers.",
	},
	["cls.priest.muse.w30.robe.044"] = {
		"Something hot in a bowl does more for the reserves inside me than an hour of sitting quiet. I'd never admit that to a teacher.",
		"Bread, broth and a bench. The prayers can come after; they keep, and the broth doesn't.",
	},
	["cls.priest.muse.w30.robe.045"] = {
		"arches against the heels of both hands, pressed low on the spine, until a joint gives with a dry click and the back consents to straighten.",
		"rolls one shoulder, then the other, listening to joints that have spent too long bent over other people.",
	},
	["cls.priest.muse.w30.robe.046"] = {
		"New robes bleed their dye at the first wash, the dyers say, and then they settle. People too, I suspect.",
		"Every robe fades first at the shoulders and the knees. You can tell what a priest does all day by where the color has gone.",
	},
	["cls.priest.muse.w30.robe.047"] = {
		"Cloth shoes. Whoever chose those for priests never walked a single day in them.",
		"Soft shoes, hard roads. Somebody thought that was a fair match, and it wasn't anyone who walks.",
		"These shoes have a beggar's soles and the price of a noble's boots.",
	},
	["cls.priest.muse.w30.robe.048"] = {
		"straightens {g:his|her} back inside the robe until the cloth hangs plumb from the shoulders, then holds that posture as a small discipline.",
		"sits up, squares the shoulders, and lets the robe fall into its proper lines, as if posture were a prayer of its own.",
	},
	["cls.priest.muse.w30.robe.049"] = {
		"Cold hands are a poor introduction. I say so before I touch anyone, and somehow the warning makes people trust me more.",
		"I tell people my hands will be cold before I lay them on a hurt. A small honesty first makes the larger ones easier to believe.",
	},
	["cls.priest.muse.w30.robe.050"] = {
		"People in cloth develop a sense for edges: table corners, low beams, anything that bites. Nobody in cloth has ever beaten the furniture.",
		"Wearing nothing harder than linen, I've grown a sixth sense for what is sharp in a room. It's the least holy gift I have.",
	},
	["cls.priest.muse.w30.robe.051"] = {
		"examines the elbows of the robe, where the cloth has gone thin as gauze from leaning on tables, and sighs at them.",
		"pokes a finger through a worn spot at the elbow and watches it come out the other side with mild surprise.",
	},
	["cls.priest.muse.w30.robe.052"] = {
		"picks a burr out of the weave of the robe, then another, and keeps at it patiently, as though the small work were restful in itself.",
		"plucks stray threads from a sleeve and lets them fall, each one considered before it goes.",
	},
	["cls.priest.muse.w30.robe.053"] = {
		"Nobody credits the ones in cloth with toughness. It's there all the same: the stubborn kind a reed has.",
		"Iron keeps a soldier whole. What keeps a priest whole is harder to see and, some days, more stubborn.",
	},
	["cls.priest.muse.w30.robe.054"] = {
		"Everything I wear and carry came cheap off a vendor's table. I'm oddly proud of all of it.",
		"Plain robe, plain shoes, a book with someone else's name scratched off the cover. It's a beginning, and it fits.",
	},
	["cls.priest.muse.w30.suture.001"] = {
		"Read the wound before you touch it. Edges, color, smell, how the person holds the limb. The prayer comes fourth.",
		"Look, then touch, then ask, and only then pray. Done in the other order, it wastes everyone's time.",
	},
	["cls.priest.muse.w30.suture.002"] = {
		"presses two fingers along an imagined forearm, feeling for the place where a break would sit, then lets the hand drop, rehearsal over.",
		"runs a thumb down the small bones of {g:his|her} own wrist, counting them under the skin the way acolytes are taught to.",
	},
	["cls.priest.muse.w30.suture.003"] = {
		"A limp tells me more than the person attached to it. Hip, knee, ankle or pride: each one walks differently.",
		"I watch how people walk before I ask where it hurts. The foot always answers first.",
	},
	["cls.priest.muse.w30.suture.004"] = {
		"Fevers have a grammar. The dry kind climbs, the wet kind sinks, and the one that comes and goes on a schedule is the one to fear.",
		"Not all fevers speak the same language. Some rave, some mutter, and some only turn the hands cold.",
	},
	["cls.priest.muse.w30.suture.005"] = {
		"Bleeding first, then the chest, then bones. Complaints go at the bottom. Always.",
		"Stop what flows, then what's broken, then whatever they're whining about. Always in that order.",
	},
	["cls.priest.muse.w30.suture.006"] = {
		"Some things the prayer won't touch: a leg set crooked long ago, a hand that healed into a claw. The holy mends fresh damage. Old damage has already decided what it is.",
		"I can close a fresh cut. An old scar is a finished thing, and it takes no orders from me.",
	},
	["cls.priest.muse.w30.suture.007"] = {
		"unrolls a strip of linen, checks it for stains, and rolls it up tighter than before.",
		"counts the bandages in {g:his|her} pack, finds one fewer than expected, and frowns at the pack as if it had lied.",
	},
	["cls.priest.muse.w30.suture.008"] = {
		"Bandages before prayers, when the cut is small. The holy is for what cloth can't hold.",
		"A strip of linen and a firm knot cost nothing but time. I save the prayers for what a knot can't manage.",
	},
	["cls.priest.muse.w30.suture.009"] = {
		"Wool bandages. Who packs wool bandages? They shed into everything.",
		"Linen. Always linen. Wool leaves fluff in the wound and a grudge in the patient.",
	},
	["cls.priest.muse.w30.suture.010"] = {
		"Herbs are slower than prayer, and cheaper. On the long roads, cheap wins.",
		"A poultice works while I rest. A prayer works while I'm spent. I'd rather the poultice did the waiting.",
	},
	["cls.priest.muse.w30.suture.011"] = {
		"crushes a few dried leaves between {g:his|her} palms and sniffs them, judging whether they still have any good left in them.",
		"picks through a pouch of dried herbs, throws out the brown ones, and ties the rest up again with care.",
	},
	["cls.priest.muse.w30.suture.012"] = {
		"The trainers teach the words. They don't teach where to put your knee so the patient can't kick you while you say them.",
		"Half of mending is holding someone still. No prayer covers that part.",
	},
	["cls.priest.muse.w30.suture.013"] = {
		"A shoulder out of its socket goes back with a pull and a twist, no prayer needed. Some of this craft is just knowing how bodies click.",
		"Not everything wants a prayer. A thumb out of joint wants a firm tug and a moment of nerve.",
	},
	["cls.priest.muse.w30.suture.014"] = {
		"Poison I can't lift. I can only keep closing what it opens, and hope it tires first.",
		"Venom is outside my gifts. A druid draws it out; I just keep pace with it, mending behind it like a sweeper behind a parade.",
	},
	["cls.priest.muse.w30.suture.015"] = {
		"Sickness in the body is a different job from a wound. You don't close it, you coax it out, and it argues all the way.",
		"Lifting a disease feels like pulling a splinter that keeps growing new ends.",
	},
	["cls.priest.muse.w30.suture.016"] = {
		"holds one hand flat above {g:his|her} own knee, palm down, as if feeling for a heat that isn't there: the old habit of checking for swelling.",
		"lays the back of {g:his|her} hand against an imagined brow, testing for fever, and catches {g:himself|herself} at it.",
	},
	["cls.priest.muse.w30.suture.017"] = {
		"Shallow cuts bleed loudly and mean little. Deep ones are polite about it. I learned to distrust politeness.",
		"Bright red and plenty of it looks frightening. Dark and slow is what I hurry toward.",
	},
	["cls.priest.muse.w30.suture.018"] = {
		"Mending in the right order matters more than mending fast. Close the skin over a crooked bone and you've built a wall on a bad foundation.",
		"Set it first, then close it. Close it first and you'll be opening it up to set it, and they'll never forgive you.",
	},
	["cls.priest.muse.w30.suture.019"] = {
		"There's a dull hurt in the joints that no word of mine reaches. Old soldiers carry it. The holy can do nothing with it.",
		"Wear is not a wound. I can't mend years, only days.",
	},
	["cls.priest.muse.w30.suture.020"] = {
		"sorts a handful of needles by size on a scrap of cloth, setting the finest apart from the rest.",
		"threads a curved needle with silk and tests the knot, though nothing waits to be stitched.",
	},
	["cls.priest.muse.w30.suture.021"] = {
		"Stitches still have their place. A prayer closes a wound in a moment; thread holds one shut while I go and see to the next.",
		"When the power is short, thread is long. I've closed more cuts with silk than anyone would guess.",
	},
	["cls.priest.muse.w30.suture.022"] = {
		"Burns are the cruelest to mend. The skin forgets what shape it was, and I have to remind it, inch by inch.",
		"A burn heals from the edges in, if it heals at all. I start at the edges too, and work toward the worst of it.",
	},
	["cls.priest.muse.w30.suture.023"] = {
		"Frostbite looks peaceful. That's how it fools people. The color is the lie; the cold is the truth.",
		"A frozen hand is mended slowly or not at all. Rush it, and the fingers pay.",
	},
	["cls.priest.muse.w30.suture.024"] = {
		"Eyes are the worst. I'll mend a thigh to the bone, but please, nobody bring me an eye.",
		"Anything but eyes. Everything else I can do without flinching.",
	},
	["cls.priest.muse.w30.suture.025"] = {
		"Bites are dirty work. Whatever the jaw was eating last comes along into the wound.",
		"Clean a bite before mending it, always. Close dirt inside a body and it festers out of sight.",
	},
	["cls.priest.muse.w30.suture.026"] = {
		"The body wants to heal. Mostly I just persuade it to hurry.",
		"Flesh already knows how to knit. The prayer only nags it along.",
	},
	["cls.priest.muse.w30.suture.027"] = {
		"measures a span on {g:his|her} own forearm with thumb and finger: the length a splint ought to be.",
		"tests a short, straight length of wood against {g:his|her} shin, judges it fit for a splint, and tucks it away.",
	},
	["cls.priest.muse.w30.suture.028"] = {
		"A splint and a prayer together do better than either alone. The holy knits; the wood keeps the fool from walking on it.",
		"I mend the bone, then tie it to a board anyway. Mended bone is new bone, and new bone has no sense.",
	},
	["cls.priest.muse.w30.suture.029"] = {
		"Children mend fast and complain loudly. The old mend slowly and say nothing. I trust the children more.",
		"The young knit like green wood. The old knit like dry wood, if they knit, and they'd rather I didn't fuss.",
	},
	["cls.priest.muse.w30.suture.030"] = {
		"Every people heals at its own pace. Trolls barely wait for me; others need coaxing for every inch.",
		"Mend enough kinds of people and you learn where each keeps its bones. The prayer is the same; the hands adjust.",
	},
	["cls.priest.muse.w30.suture.031"] = {
		"mouths the order of the work without a sound, raising a finger for each step, like a pupil before a test.",
		"counts on {g:his|her} fingers: bleeding, bones, burns, the rest. Then starts over, as if the list might have changed.",
	},
	["cls.priest.muse.w30.suture.032"] = {
		"What the holy can't do: grow back a lost finger, unmake a scar, return an eye. I tell people early. It spares a worse conversation later.",
		"No prayer I know grows back what's been cut off. I learned to say so before anyone asks, not after.",
	},
	["cls.priest.muse.w30.suture.033"] = {
		"Scars are what you get when the healer's slow. I'm not slow. So, sorry, no scars.",
		"People ask me to leave a scar so they'll have a story. I mend it clean and tell them to make one up.",
	},
	["cls.priest.muse.w30.suture.034"] = {
		"Count the questions. Someone badly hurt asks one, over and over. Someone who'll be fine asks twenty.",
		"A patient who asks after their purse is going to live. One who asks for their mother, I hurry.",
	},
	["cls.priest.muse.w30.suture.035"] = {
		"I keep a small price list in my head: what each prayer is worth. A scratch, a gash, a bone. Spending a large word on a scratch is like paying for bread in gold.",
		"Small words for small hurts. The big prayers cost too much to throw at a skinned knee.",
	},
	["cls.priest.muse.w30.suture.036"] = {
		"leafs through a little book of remedies to a page with a stained corner, and reads it twice, lips pressed tight.",
		"copies a remedy from memory into the back of a small book, then crosses out one ingredient and writes another above it.",
	},
	["cls.priest.muse.w30.suture.037"] = {
		"I was taught to touch the wound last. Touch the person first: a hand on the shoulder, so the body knows a friend is at work.",
		"Trainers say the hand on the shoulder is part of the cure. I thought it was manners. It isn't.",
	},
	["cls.priest.muse.w30.suture.038"] = {
		"Mending is joinery with softer wood. Measure, fit, fasten.",
		"Some days this craft is carpentry. The holy just happens to be the glue.",
	},
	["cls.priest.muse.w30.suture.039"] = {
		"Somebody remind me why I didn't take up tailoring. Same needle, quieter customers.",
		"Tailors stitch cloth that doesn't flinch. I envy them more than I'll say.",
	},
	["cls.priest.muse.w30.suture.040"] = {
		"A clean wound is a gift. Most of my work is turning dirty wounds into clean ones before the prayer even starts.",
		"Water first. The prayer closes whatever it finds, and I'd rather it didn't find gravel.",
	},
	["cls.priest.muse.w30.suture.041"] = {
		"rinses a cloth, wrings it out, and hangs it to dry over the edge of {g:his|her} pack.",
		"spreads a clean cloth and lays a few small tools on it in a row, tidy as a surgeon's table, then packs them all away.",
	},
	["cls.priest.muse.w30.suture.042"] = {
		"Healing too fast can be its own harm. Flesh knit in a hurry knits stiff. The best mendings take a moment longer than they need.",
		"Rushed mending leaves an ache that pulls. When I'm given time, I take it.",
	},
	["cls.priest.muse.w30.suture.043"] = {
		"The hardest thing to read is a person who has decided not to get better. The wound closes; they don't.",
		"I can close the cut. I can't make anyone want to stand up afterward.",
	},
	["cls.priest.muse.w30.suture.044"] = {
		"I still say the mending words in full, every syllable, the way I was taught. The quick versions seasoned priests use sound like cheating to me.",
		"New at this, so I check every wound twice and the prayer three times. Slow work, but nothing has come undone so far.",
	},
	["cls.priest.muse.w30.suture.045"] = {
		"Years of this, and my hands find the break before my eyes do. I don't know when that happened. I only notice when I teach and can't explain it.",
		"After this many years I can name a break by the sound it made, if someone describes it well enough.",
	},
	["cls.priest.muse.w30.suture.046"] = {
		"Cramps, blisters, a turned ankle: the humble trade. Nobody writes songs about the priest who fixed a blister, and every soldier should.",
		"Blisters are beneath no one. A blistered foot loses more battles than a blade does.",
	},
	["cls.priest.muse.w30.suture.047"] = {
		"A tourniquet is a decision. Tie it, and you've chosen the life over the limb, at least for a while. I tie it fast and think afterward.",
		"Above the wound, tight, and keep count of how long. The prayer can come after the knot.",
	},
	["cls.priest.muse.w30.suture.048"] = {
		"Most of what I do with a wound, a good field medic could do without a single prayer. The prayer is for when time is shorter than skill.",
		"Skill buys time; the holy buys the rest. I try to spend skill first.",
	},
	["cls.priest.muse.w30.suture.049"] = {
		"practices a knot on a strip of cloth, ties it, unpicks it, and ties it once more with one hand only.",
		"loops a bandage around {g:his|her} own forearm, judges the tension with a critical eye, and unwinds it.",
	},
	["cls.priest.muse.w30.suture.050"] = {
		"sniffs at a small jar of salve, wrinkles {g:his|her} nose, and decides it will do for one more week.",
		"scrapes the last of a salve from the bottom of a little jar with one fingernail, unwilling to waste any.",
	},
	["cls.priest.muse.w30.suture.051"] = {
		"rewinds a loose bandage into a tight roll against {g:his|her} thigh, quick and absent, like someone knitting while talking.",
		"checks that the bandages sit on top of the pack, where a hand can find them without looking.",
	},
	["cls.priest.muse.w30.suture.052"] = {
		"studies {g:his|her} own palm for a long moment, then traces with one finger the path a cut might take: where it would gape, where it would close.",
		"bends one finger back gently and watches the joint, as though the knuckle had a lesson to give.",
	},
	["cls.priest.muse.w30.suture.053"] = {
		"mutters the names of the body's bones in order, from the skull down, and gets stuck somewhere around the wrist.",
		"recites the small bones of the foot in a low voice, losing count at the same one as always.",
	},
	["cls.priest.muse.w30.toll.001"] = {
		"After a long stretch of mending, my thoughts come out in the wrong order, like coins spilled from a purse.",
		"Too much mending and words go first. I reach for 'water' and say 'bandage'.",
	},
	["cls.priest.muse.w30.toll.002"] = {
		"stares at nothing for a long moment, the blank, patient stare of someone waiting for an emptied reserve to creep back.",
		"falls silent, and it isn't prayer this time: only the spent power, seeping slowly back.",
	},
	["cls.priest.muse.w30.toll.003"] = {
		"The power comes back the way feeling comes back to a numb foot: slowly, then all at once, and unpleasantly in between.",
		"Refilling is never smooth. A trickle, a pause, a trickle. I've learned not to watch it.",
	},
	["cls.priest.muse.w30.toll.004"] = {
		"Water. Plain water. Not ale, not tea, and no, not a potion. Water.",
		"Everyone wants to buy the healer a drink. The healer wants water, and quiet, and no more questions.",
	},
	["cls.priest.muse.w30.toll.005"] = {
		"Quiet refills me faster than water does. A noisy inn can leave me half empty after an hour of sitting.",
		"Noise drains what rest is trying to fill. I've walked out of feasts just to hear nothing for a while.",
	},
	["cls.priest.muse.w30.toll.006"] = {
		"Tiredness in the legs is honest. Tiredness in the will is sneaky: it shows up as a string of reasonable decisions.",
		"Tired legs tell you so. A tired will lies, and calls itself prudence.",
	},
	["cls.priest.muse.w30.toll.007"] = {
		"The ones I failed don't come back as faces. They come back as moments I keep replaying: the word half a beat too late.",
		"Failure, in this craft, is rarely dramatic. It's a hand that arrives a moment after it was needed.",
	},
	["cls.priest.muse.w30.toll.008"] = {
		"Mending someone who insulted me an hour earlier is an exercise in holding my face still. The wound doesn't know what they said.",
		"The rudest patients often heal the fastest. I've decided it's spite.",
	},
	["cls.priest.muse.w30.toll.009"] = {
		"Some thank me as if I'd handed them their life. Some walk off without a word. Both are paying in coin I can't spend.",
		"Gratitude is lovely and useless. Ingratitude is unpleasant and just as useless. The mending happened either way.",
	},
	["cls.priest.muse.w30.toll.010"] = {
		"No, I don't need a reward. Yes, I'll take the sandwich.",
		"I won't take coin for mending. Bread, though. Bread I'll take.",
	},
	["cls.priest.muse.w30.toll.011"] = {
		"After the hardest days I can't pray at all, not from doubt but from plain emptiness. The words are there; the voice to carry them isn't.",
		"Empty is not the same as faithless. Some days I'm only empty.",
	},
	["cls.priest.muse.w30.toll.012"] = {
		"rolls each shoulder in turn, slowly, as if the spells spent had settled there like sand in a sack.",
		"presses the heels of both hands against closed eyes and holds them there, the gesture of someone who has spent more than was wise.",
	},
	["cls.priest.muse.w30.toll.013"] = {
		"A healer's day ends twice: once when the work stops, and later, when the hands finally believe it.",
		"The work stops before the tiredness does. I've learned to wait for the second ending.",
	},
	["cls.priest.muse.w30.toll.014"] = {
		"Exhaustion makes me kind in a flat, careful way, like a cup filled exactly to the line and no further.",
		"Worn out, I'm still polite. Politeness is what's left once the warmth has gone to bed.",
	},
	["cls.priest.muse.w30.toll.015"] = {
		"Five minutes. Give me five minutes of nobody needing anything.",
		"Just a short while where nobody bleeds, coughs or asks. That's all I want.",
	},
	["cls.priest.muse.w30.toll.016"] = {
		"Some wounds the holy simply won't close, and nobody tells you why. Not the ones I failed: the ones it did.",
		"There are wounds that take every word I have and stay open. I've stopped asking what I did wrong. Sometimes nothing.",
	},
	["cls.priest.muse.w30.toll.017"] = {
		"I keep a tally of the ones who got better without me. It's long. It keeps me humble.",
		"Plenty of people mend on their own, given bread and rest. Remembering that stops me feeling indispensable.",
	},
	["cls.priest.muse.w30.toll.018"] = {
		"fills a cup, forgets it, and remembers it only when the tiredness insists.",
		"sets a waterskin within easy reach, as healers always do, then leaves it untouched for a long while, simply sitting.",
	},
	["cls.priest.muse.w30.toll.019"] = {
		"There's a point past which no more power comes, however I ask. Reaching it feels like reaching for a stair that isn't there.",
		"The last bit of power is the hardest to reach and the first to go. I've stopped counting on it.",
	},
	["cls.priest.muse.w30.toll.020"] = {
		"Some people won't let me mend them. Pride, fear, an old grudge against robes. I've learned to leave a bandage within reach and look the other way.",
		"If someone refuses the prayer, offer the bandage. If they refuse the bandage, offer water. Sooner or later everyone takes the water.",
	},
	["cls.priest.muse.w30.toll.021"] = {
		"Don't call me a miracle worker. Miracles don't need to sit down afterward.",
		"If it were a miracle, I wouldn't need a chair after.",
	},
	["cls.priest.muse.w30.toll.022"] = {
		"The mending cost me more than the walking did. A chair rests the body; the other thing needs quiet and time.",
		"Walking tires the legs. Mending tires something with no name, and putting the feet up does nothing for it.",
	},
	["cls.priest.muse.w30.toll.023"] = {
		"Mending a foe once the fight is over is the oddest mercy: they come to, see the robe, and can't decide whether to thank me or run.",
		"I've bandaged people who meant to kill me an hour before. They make very quiet patients.",
	},
	["cls.priest.muse.w30.toll.024"] = {
		"The holy doesn't run out. I do. Worth remembering on the bad days.",
		"Whatever I draw on is endless. The one carrying it is me, and I tire.",
	},
	["cls.priest.muse.w30.toll.025"] = {
		"lets {g:his|her} head tip back against whatever is behind it and stays like that, emptied, until the stiffness in the neck objects.",
		"unlaces one boot, then simply sits holding the lace, too spent to finish the thought.",
	},
	["cls.priest.muse.w30.toll.026"] = {
		"I've learned to stop before empty. A priest scraped to the bottom is useless for a long while; one who stops at a quarter is still useful.",
		"Never spend the last of it on something small. That's the rule I break most, and regret most.",
	},
	["cls.priest.muse.w30.toll.027"] = {
		"If I fall over, it's not drama. It's arithmetic.",
		"Tired, not ill. There's a difference, and it involves sitting down.",
	},
	["cls.priest.muse.w30.toll.028"] = {
		"People think the price of mending is power. It's also patience, skipped meals, and the small daily lie that I'm fine.",
		"I tell everyone I'm fine. It's the one lie I tell daily, and the holy has never once corrected me.",
	},
	["cls.priest.muse.w30.toll.029"] = {
		"The cost of a failed mending is paid later, on the quiet days, in small installments.",
		"A failure doesn't hurt at once. It waits for a calm hour and sends its bill.",
	},
	["cls.priest.muse.w30.toll.030"] = {
		"sets a hand on {g:his|her} own knee and leaves it there a while, the way healers do when they have touched too many people and want something that asks for nothing.",
		"keeps {g:his|her} hands tucked into the sleeves for a while, as if they had earned a rest from being needed.",
	},
	["cls.priest.muse.w30.toll.031"] = {
		"Mending a friend is harder than mending a stranger. The hands know what's at stake and start to shake.",
		"Strangers I mend calmly. Anyone I care about, and the prayer comes out a pitch too high.",
	},
	["cls.priest.muse.w30.toll.032"] = {
		"Some people take the mending and then complain it hurt. It did. Closing hurts. I've stopped apologizing for that part.",
		"Knitting flesh stings. People expect the holy to feel like a warm bath. It feels more like a stern hand.",
	},
	["cls.priest.muse.w30.toll.033"] = {
		"All these years of mending, and I still haven't found the moment to stop. I suspect it isn't coming.",
		"So many seasons of this. My knees have filed a complaint; the rest of me ignores it.",
	},
	["cls.priest.muse.w30.toll.034"] = {
		"The tiredness after mending a child is different. Lighter, and longer.",
		"Mend a child and you carry it around for days, a small weight that isn't tiredness exactly.",
	},
	["cls.priest.muse.w30.toll.035"] = {
		"When I'm spent, colors go flat and voices go far. The world doesn't change; I've just run out of anything to answer it with.",
		"Drained, I hear everything from a distance, like someone listening from the next room.",
	},
	["cls.priest.muse.w30.toll.036"] = {
		"Not sulking. Refilling. From the outside they look identical.",
		"This isn't a mood. It's a reserve filling up. Please don't confuse the two.",
	},
	["cls.priest.muse.w30.toll.037"] = {
		"The thanks I remember aren't words. A hand that grips my sleeve too long. A nod from someone who doesn't nod.",
		"Best thanks I ever get: someone limping a little less as they walk away, without looking back.",
	},
	["cls.priest.muse.w30.toll.038"] = {
		"I mend them, and they go off and get hurt the same way, often in the same place. It isn't futile. It's tending a garden that keeps being trodden on.",
		"Same knee, same fool, third mending. I suspect this is what devotion looks like.",
	},
	["cls.priest.muse.w30.toll.039"] = {
		"eats a heel of bread slowly, without tasting it: the plain fuel of someone who has given a great deal away.",
		"brushes crumbs from the robe, then sits a while longer with empty hands, letting the bread do its quiet work.",
	},
	["cls.priest.muse.w30.toll.040"] = {
		"I count the ones I lost the way a smith counts burns: not to wallow, but to remember where the heat was.",
		"Each loss taught me something exact: a sign I missed, a step taken out of order. I keep the lessons and try to let the faces rest.",
	},
	["cls.priest.muse.w30.toll.041"] = {
		"Next person who says 'it's only a scratch' gets a lecture and a bandage. In that order.",
		"'Only a scratch.' Every festering arm I've ever seen started with those words.",
	},
	["cls.priest.muse.w30.toll.042"] = {
		"Healing someone who mocks priests is a small private pleasure. They have to sit still and be helped.",
		"The loudest scoffers make the meekest patients. I try not to enjoy it. I mostly fail.",
	},
	["cls.priest.muse.w30.toll.043"] = {
		"The body forgives the healer faster than the patient does. The leg forgets I set it badly; its owner never does.",
		"A clumsy mending is forgiven by the flesh within days, and by the person within years, if ever.",
	},
	["cls.priest.muse.w30.toll.044"] = {
		"The cruelest mistake in this craft: pouring everything into a wound that would have closed alone, and having nothing for the one that wouldn't.",
		"Overspending on the loud wound and starving the quiet one. Every healer does it once. The good ones only once.",
	},
	["cls.priest.muse.w30.toll.045"] = {
		"When the reserve fills, it doesn't announce itself. I just notice, at some point, that the next word would answer.",
		"Full once more, quietly. Like finding a coin in a coat I'd already searched.",
	},
	["cls.priest.muse.w30.toll.046"] = {
		"Being thanked is lovely. Being left alone right after is lovelier.",
		"Thanks accepted. Now, if everyone could go and be grateful somewhere else for a bit.",
	},
	["cls.priest.muse.w30.toll.047"] = {
		"sits so still for so long that it looks almost like prayer, though it is only the waiting to be full.",
		"closes {g:his|her} eyes and does nothing, carefully: the hardest work of the whole day.",
	},
	["cls.priest.muse.w30.toll.048"] = {
		"starts to stand, reconsiders, and sits back down with the quiet dignity of the thoroughly spent.",
		"gets halfway up, discovers the legs have other opinions, and settles once more.",
	},
	["cls.priest.muse.w30.toll.049"] = {
		"smiles faintly at nothing, the private look of someone remembering a patient who walked away whole.",
		"nods once, to {g:himself|herself}, as at a small debt finally settled.",
	},
	["cls.priest.muse.w30.toll.050"] = {
		"frowns at {g:his|her} hands as if they had let someone down, then forgives them, slowly.",
		"goes still at some passing thought, the face settling into the old weight of a mending that didn't take.",
	},
	["cls.priest.muse.w30.toll.051"] = {
		"pours a little water over {g:his|her} fingertips and watches it run off, unhurried, as if waiting for something inside to fill at the same pace.",
		"refills a waterskin to the brim, taps it twice, and seems reassured by the sound.",
	},
	["cls.priest.muse.w30.troll.001"] = {
		"Before I eat, a pinch of whatever is in the bowl goes to the ground for the loa. The habit is older than my calling, and it will outlast it.",
		"A crumb for the loa first, then the rest for me. No priest's training ever talked me out of that order.",
		"The loa get the first morsel. They never thank me for it, which is how I know the custom is real and not a trade.",
	},
	["cls.priest.muse.w30.troll.002"] = {
		"The Darkspear way is to honor the loa, not to beg them. Mending tempts me to beg. I catch myself and turn the plea back into thanks.",
		"Begging is for those who expect nothing. With the loa one offers, shows respect, and waits. I try to pray the same way, even for the badly hurt.",
	},
	["cls.priest.muse.w30.troll.003"] = {
		"checks the little juju pouch at {g:his|her} belt, presses it once with a thumb, and lets it be.",
		"tugs the cord of a small pouch of juju tied to the robe, the way some people touch a doorframe on the way out.",
		"weighs a pouch of juju in one palm, listens to whatever rattles inside, and seems satisfied with the count.",
	},
	["cls.priest.muse.w30.troll.004"] = {
		"Good mojo, bad mojo. The wounded never ask which. They just want it working.",
		"Folks ask if my mojo is the healing kind. Depends who's asking, mon.",
	},
	["cls.priest.muse.w30.troll.005"] = {
		"The witch doctors brew in a pot what I ask for on my knees. Some days their pot does more than my words, and I have learned to say so out loud.",
		"Witch doctors and priests share the Darkspear villages and quarrel like cousins. I take their remedies seriously, and they take my prayers with a smile.",
	},
	["cls.priest.muse.w30.troll.006"] = {
		"Shadow hunters walk between the loa and the world with their faces painted. I walk between the hurt and the whole. Different roads, the same nerve.",
		"Vol'jin is a shadow hunter, and the Darkspear follow him. Nobody asks a priest to lead. That suits me; tending the hurt asks enough.",
	},
	["cls.priest.muse.w30.troll.007"] = {
		"Zalazane holds the Echo Isles and keeps trolls there with their minds hollowed out. Every time I steady a frightened mind, I think of what he does with the same kind of power.",
		"The mind arts I study are cousins of Zalazane's voodoo. He empties heads; I try to keep them full. That is the whole difference, and I guard it.",
		"Somewhere on the Echo Isles, Darkspear who once laughed now stand where Zalazane tells them. Of all the wounds I can't reach, that one sits closest.",
	},
	["cls.priest.muse.w30.troll.008"] = {
		"taps two fingers against a knee in the rhythm of a troll drum, slow, then slower, until the hand rests.",
		"drums lightly on the cover of a book with {g:his|her} nails, a Darkspear beat that has nothing to do with what is written inside.",
	},
	["cls.priest.muse.w30.troll.009"] = {
		"Hakkar the Soulflayer wanted blood and got it, an empire's worth. Every faith has a door to that room. The work is knowing where the door is and keeping it shut.",
		"The Gurubashi fed their blood loa until it ate them. When someone tells me the loa want more from me, I remember how that went.",
		"Hakkar is what a loa becomes when worship turns into feeding. I keep my offerings small on purpose: crumbs and beads, never blood.",
	},
	["cls.priest.muse.w30.troll.010"] = {
		"The Darkspear were nearly finished on a broken island before Thrall's ships came. A troll who kneels in the Horde's lands knows that debt by heart.",
		"Exile taught the Darkspear to travel with little: a few beads, a few words, no temple to lose. I pray the same way, with what fits in a pocket.",
	},
	["cls.priest.muse.w30.troll.011"] = {
		"A troll's own flesh closes quicker than most. Maybe that's why other people's wounds still surprise me: they stay open so long.",
		"Small cuts on me knit by themselves. Everyone else's wait for my hands. I try to remember that their patience keeps a different pace.",
	},
	["cls.priest.muse.w30.troll.012"] = {
		"A hex that saps a foe's strength is an old troll gift, older than any trainer's lessons. It feels less like learning and more like being reminded.",
		"Laying a hex of weakness comes as easily as a joke among the Darkspear. Easy things need watching.",
	},
	["cls.priest.muse.w30.troll.013"] = {
		"The shadow I wrap around myself bites back at whoever strikes me. The elders would call it good juju. I call it manners for people who hit priests.",
		"A coil of shadow that answers every blow. Among the Darkspear nobody finds that strange in a priest. Elsewhere, I keep it quiet.",
	},
	["cls.priest.muse.w30.troll.014"] = {
		"turns a small carved mask over in {g:his|her} fingers, studying the painted eyes as if waiting for them to blink first.",
		"wipes the dust from a little troll mask with a corner of the robe, then hangs it back on its cord without a word.",
		"holds a painted mask up to {g:his|her} face for a moment, not wearing it, just listening, and lowers it again.",
	},
	["cls.priest.muse.w30.troll.015"] = {
		"Among the Darkspear a prayer can be danced as well as said. In other company I keep my feet still, and some prayers come out half-finished.",
		"The elders say the loa hear a dance better than a speech. The priests' manuals say nothing about dancing. On this one I trust the elders.",
	},
	["cls.priest.muse.w30.troll.016"] = {
		"rolls a pair of knucklebones in {g:his|her} palm, throws them down, reads them, and scoops them up without saying what they showed.",
		"tosses a few small bones into the dust, frowns at how they fell, and gathers them up quickly, as if the answer had been rude.",
	},
	["cls.priest.muse.w30.troll.017"] = {
		"Every loa wants something. The trick is giving what you can spare, not what you can't.",
		"A loa is like a guest. Feed it, be polite, and don't let it pick the room.",
		"Loa don't want love. They want manners. Much easier to give.",
	},
	["cls.priest.muse.w30.troll.018"] = {
		"The Gurubashi and the Amani built empires; the Darkspear never did. Maybe that's why the Darkspear still have room for a priest who helps strangers.",
		"Troll empires were made of stone, blood and fear, and what's left of them is ruins in the jungle. Whatever I build with prayers, I'd like it to weigh less.",
	},
	["cls.priest.muse.w30.troll.019"] = {
		"Outsiders say voodoo as if it were a curse. To a Darkspear it's the old way of talking to what listens. I don't apologize for it, and I don't brag about it either.",
		"Voodoo frightens strangers, and some of it should. Most of it is offerings, patience and an ear for spirits, which is also most of being a priest.",
		"Say voodoo to a human and watch the face. Say it to a Darkspear and you've just named the family recipe for respect.",
	},
	["cls.priest.muse.w30.troll.020"] = {
		"threads a new bead onto a strand of hair, knots it, and gives it a small shake to hear it click against the others.",
		"counts the beads braided into {g:his|her} hair with two fingers, top to bottom, the way a trader counts coins in a pouch.",
	},
	["cls.priest.muse.w30.troll.021"] = {
		"The orc shamans talk to spirits of earth and fire. The loa are another kind of company, older and pricklier. I've stopped trying to explain the difference to orcs.",
		"Orcs nod politely when I mention the loa, the way one nods at a neighbor's strange cooking. Fair enough. I nod the same way at their ancestors.",
	},
	["cls.priest.muse.w30.troll.022"] = {
		"Big tusks, gentle hands. People take a while to believe both.",
		"Nobody trusts a healer with tusks until the healer with tusks is the only one in reach.",
	},
	["cls.priest.muse.w30.troll.023"] = {
		"Darkspear laugh at funerals and nobody finds it rude. The loa like a laugh. It took me a while to see that it's a kind of prayer too.",
		"Laughter keeps a troll on the loa's good side, the elders say. So I laugh at my own mistakes, as a matter of devotion.",
	},
	["cls.priest.muse.w30.troll.024"] = {
		"Darkspear prayers were shaped near salt water, and they still sound best with waves somewhere behind them. Far from any shore, I imagine the waves.",
		"Some Darkspear say the loa are loudest by the shore. I've prayed far inland and been heard all the same. Maybe the loa travel well.",
	},
	["cls.priest.muse.w30.troll.025"] = {
		"unfolds slowly to full troll height, one long joint after another, then sinks back into the comfortable slouch.",
		"hunches over a book the way trolls hunch over everything, the page close, the tusks almost touching the ink.",
	},
	["cls.priest.muse.w30.troll.026"] = {
		"When the holy power comes, I thank the loa for it, all of them, because I've never been sure which one is lending it. None has complained yet.",
		"I keep my thanks general. Naming the wrong loa is worse manners than naming none.",
		"A thank-you to every loa at once is the Darkspear way of not playing favorites. It also covers whichever one I forgot.",
	},
	["cls.priest.muse.w30.troll.027"] = {
		"The Zandalari are said to be the eldest priests among trolls, keepers of what the loa expect. When I get a rite wrong, I picture one of them sighing.",
		"The Zandalari keep the old rites to the letter. I keep them by eye. The loa seem to grade on effort.",
	},
	["cls.priest.muse.w30.troll.028"] = {
		"sets a scrap of dried fish on a flat stone, nudges it straight, and steps back with a short nod to no one visible.",
		"leaves a single bright bead on the ground as an offering, glances at it once more, and does not look back.",
		"sets aside a small share of {g:his|her} water in a cupped leaf, an offering for the loa, and drinks the rest without hurry.",
	},
	["cls.priest.muse.w30.troll.029"] = {
		"Sen'jin died so the Darkspear could get off that island. The least I can do is patch up whoever needs it.",
		"The village carries Sen'jin's name. I try to carry a little of his patience.",
	},
	["cls.priest.muse.w30.troll.030"] = {
		"Bloodscalp, Skullsplitter, Witherbark: trolls all, and enemies of the Darkspear. In their faces I see kin that could have been, and I do not let that slow me.",
		"The trolls of other tribes keep loa too, and ask them for my death. Two prayers pulling opposite ways. I wonder what the loa do with that.",
		"A Bloodscalp witch doctor and a Darkspear priest may honor the same loa and still kill each other. The elders call that the oldest troll joke.",
	},
	["cls.priest.muse.w30.troll.031"] = {
		"Fine words, book. They'd go down better with a drum under them.",
		"Other priests write everything down. Darkspear just remember it, louder.",
	},
	["cls.priest.muse.w30.troll.032"] = {
		"Trainers talk of the holy and the shadow as two separate roads. The Darkspear never split them in the first place. A loa can be kind and terrible on the same day.",
		"Outsiders expect a troll priest to lean dark. Some do. I lean toward wherever the wounded are.",
	},
	["cls.priest.muse.w30.troll.033"] = {
		"dabs a little paint under one eye with a fingertip, checks it in the surface of a bowl of water, and smudges it smooth.",
		"touches up the faded marks on {g:his|her} cheek with a careful thumb, the way one traces over a word written badly.",
	},
	["cls.priest.muse.w30.troll.034"] = {
		"Vol'jin trusts the orcs, and the Darkspear trust Vol'jin. On that chain of trust a troll priest mends orcs, tauren and the walking dead. So far it holds.",
		"Every Horde wound I close is a link in Vol'jin's promise to Thrall. I like knowing that my small work is part of something that heavy.",
	},
	["cls.priest.muse.w30.troll.035"] = {
		"The elders say the dead linger near their bones for a few days, sulking or curious. When I sit with the dying I speak a little louder, for the one who will soon be listening from outside.",
		"Darkspear believe a spirit hangs around a while after death. I never speak ill near a grave. Somebody might still be home.",
	},
	["cls.priest.muse.w30.troll.036"] = {
		"Loa eat first. I eat second. Nobody argues with that order twice.",
		"Leave the first sip for the loa, mon. They remember who forgets.",
	},
	["cls.priest.muse.w30.troll.037"] = {
		"Troll fingers are long and knuckly and not made for fine stitching. I learned to bandage anyway. The loa enjoy a stubborn student.",
		"Long troll arms are good for one thing in a priest: reaching a patient without leaning over them.",
		"Hands this size were made for spears, the elders joke. Mine turned out good for holding a fevered head still.",
	},
	["cls.priest.muse.w30.troll.038"] = {
		"knots a frayed string of teeth and feathers tighter, tests the knot with a tug, and tucks the charm back under the collar of the robe.",
		"holds a small bone charm up between two fingers, inspects a new crack along it, and decides, with a shrug, that it still works.",
	},
	["cls.priest.muse.w30.troll.039"] = {
		"Among the Darkspear, the elders watch the young for signs that the loa are listening to them. Some become witch doctors, some shadow hunters, some priests. Nobody chooses alone.",
		"The elders say the loa pick their priests before the priests know it. I like to think I had some say. Probably not much.",
	},
	["cls.priest.muse.w30.troll.040"] = {
		"The Atal'ai priests tried to call Hakkar back into the world and were sunk with their temple for it. Priests, like me. I keep that in mind whenever I feel too sure.",
		"The Atal'ai show what a priest becomes when devotion stops asking questions. That they're trolls makes it sting more.",
		"Devotion without doubt built the Atal'ai a temple and then drowned it. Every troll priest hears that story young. Some hear it as a warning.",
	},
	["cls.priest.muse.w30.troll.041"] = {
		"Hush a moment. Talking to the loa. They don't like being interrupted.",
		"Give me a moment. I owe a loa an apology.",
	},
	["cls.priest.muse.w30.troll.042"] = {
		"The Zandalari warn that Hakkar stirs in Zul'Gurub. A blood loa waking up makes every quiet loa seem like kinder company.",
		"If Hakkar comes back, the priests of the trolls will have to choose sides. I chose mine before he asked.",
		"Word from the Zandalari is that Zul'Gurub is waking. I've started saying my thanks to the gentler loa twice, to be safe.",
	},
	["cls.priest.muse.w30.troll.043"] = {
		"Shadow is an old acquaintance of the Darkspear. I know its habits and I wave hello. I don't invite it to dinner.",
		"Others whisper about shadow as if it were a scandal. Among trolls it's a tool with sharp edges. Hold it by the grip and mind your fingers.",
		"A troll child learns early which spirits bite. Shadow bites. That doesn't make it evil, only something to handle with respect.",
	},
	["cls.priest.muse.w30.troll.044"] = {
		"laughs softly at nothing in particular, a low troll chuckle, then glances around as if a loa had told the joke.",
		"grins at some private thought, tusks showing, and murmurs a short word of thanks to no one in sight.",
		"chuckles, shakes {g:his|her} head at whatever the joke was, and touches two knuckles to the ground as if passing on the credit.",
	},
	["cls.priest.muse.w30.twin.001"] = {
		"The first weapon a trainer puts in a priest's reach is a bright one. The shadow waits a few lessons. I've never decided if that's doctrine or simple caution.",
		"Radiance comes first in the training, the darker words a little later. Whether that order is a teaching or a precaution, nobody has ever told me plainly.",
	},
	["cls.priest.muse.w30.twin.002"] = {
		"Shadow is salt. A pinch keeps the work honest. A handful ruins the whole pot, and you can't pick it back out.",
		"I treat the dark half like salt in a stew: a little sharpens everything, too much and there's no rescuing the meal.",
		"A pinch of shadow, never a fistful. Cooks understand this better than most priests.",
	},
	["cls.priest.muse.w30.twin.003"] = {
		"Between deciding and doing there is a pause no wider than a blink. Nearly all my discipline lives in that pause.",
		"I've trained myself to wait one blink before I choose which half to use. It doesn't sound like much. It is most of the craft.",
	},
	["cls.priest.muse.w30.twin.004"] = {
		"The holy rinses off. The shadow doesn't rinse; it wears off slowly, like the smell of smoke in wool.",
		"After the bright arts I feel clean almost at once. After the dark ones there's a faint residue for hours, the way a hearth stays in a cloak.",
	},
	["cls.priest.muse.w30.twin.005"] = {
		"Which half do I prefer? Whichever one gave me less trouble this week.",
		"Holy or shadow? Ask me on a calmer week.",
		"Favorite half? The one that's behaving.",
	},
	["cls.priest.muse.w30.twin.006"] = {
		"Patience. Both of you.",
		"One at a time, the pair of you. Patience.",
	},
	["cls.priest.muse.w30.twin.007"] = {
		"Some teachers say radiance and shadow are one power seen from two sides. Others call that a pretty way to excuse anything. I've heard them argue it until the candles gave out.",
		"One camp of trainers holds that the bright and the dark are the same force facing different ways. The other camp calls that an excuse with good manners. Neither has convinced me yet.",
	},
	["cls.priest.muse.w30.twin.008"] = {
		"Acolytes always ask which half is stronger. Trainers always answer: the one you've been practicing. Nobody ever likes that answer.",
		"'Which is stronger, holy or shadow?' every novice asks. 'Whichever you actually practice,' every trainer says, and the novice sulks.",
	},
	["cls.priest.muse.w30.twin.009"] = {
		"The holy doesn't ask me to like the person in front of me. It asks me to mean them well. On some days that is a long walk.",
		"Radiance has one condition I can't fake: I have to wish the other person good, even a little. Liking them is optional. Wishing them well isn't.",
	},
	["cls.priest.muse.w30.twin.010"] = {
		"Radiance flatters the one who wields it. Everyone sees it, everyone turns. The shadow has never once made me look good, and I trust it a little more for that.",
		"There's vanity hidden in the bright arts: they make you visible, admired, lit up. The dark arts are at least honest about being unpleasant.",
	},
	["cls.priest.muse.w30.twin.011"] = {
		"After anything dark, I make myself do something bright, however small: a kind word, a strap mended for someone. It's bookkeeping. It helps.",
		"I keep the ledger balanced by hand. Each use of the shadow is followed by some small decency, even a pointless one. Nobody asked me to. I asked me to.",
	},
	["cls.priest.muse.w30.twin.012"] = {
		"The Scarlet Crusade is what radiance looks like when nobody inside it is allowed to know their own dark half. I study them as a warning.",
		"Whenever I'm tempted to think the bright half is enough on its own, I think of the Scarlet Crusade. Pure, certain, and utterly blind to what's in them.",
	},
	["cls.priest.muse.w30.twin.013"] = {
		"turns one palm up and the other down on {g:his|her} knees, as if weighing two small things, then folds both hands away without settling anything.",
		"rests one hand open and one closed on {g:his|her} knees for a while, then swaps them, with the grave patience of a drill.",
	},
	["cls.priest.muse.w30.twin.014"] = {
		"draws a line down the middle of a page, writes a single word on each side, and studies the gap between them for a long while.",
		"splits a blank page in two with one careful stroke, jots a word in each half, and then just looks at the space in the middle.",
	},
	["cls.priest.muse.w30.twin.015"] = {
		"folds {g:his|her} hands, left over right, then unfolds them and tries right over left, as though testing which one ought to lead.",
		"clasps {g:his|her} fingers one way, then the other, frowning slightly, like someone deciding which of two colleagues should speak first.",
	},
	["cls.priest.muse.w30.twin.016"] = {
		"sets two small stones side by side, one pale and one dark, and nudges them around with a fingertip like pieces in a slow game with no rules.",
		"lines up a light pebble and a dark one, moves the dark one a finger's width away, then, after a moment, moves it back.",
	},
	["cls.priest.muse.w30.twin.017"] = {
		"touches two fingers to {g:his|her} temple, then to {g:his|her} chest, a small private habit, like checking two pockets before leaving.",
		"taps {g:his|her} brow, then the middle of {g:his|her} chest, briefly, the way someone makes sure both keys are still on the ring.",
	},
	["cls.priest.muse.w30.twin.018"] = {
		"smiles faintly at nothing, the private smile of someone who has just won an argument with {g:himself|herself} and isn't sure which side lost.",
		"shakes {g:his|her} head with a small grin, as if two inner voices had just finished a quarrel and both claimed the last word.",
	},
	["cls.priest.muse.w30.twin.019"] = {
		"sits very straight for a moment, as trainers teach, back like a plumb line hung between two weights.",
		"squares {g:his|her} shoulders and goes still, upright and level, the posture acolytes are drilled in for holding two arts at once.",
	},
	["cls.priest.muse.w30.twin.020"] = {
		"For the holy I have to be open, like a listener; for the shadow, shut, like a fist around a coin. Going from one to the other quickly is the hardest drill I know.",
		"Bright work asks me to unclench. Dark work asks me to close tight. The switch between them is where clumsy priests stumble.",
	},
	["cls.priest.muse.w30.twin.021"] = {
		"Some priests give themselves wholly to the shadow and never look back. I don't judge them. I do notice they've stopped arguing with themselves, and I'd miss the argument.",
		"There are priests who walk only the dark road now. They seem calmer than I am. I suspect the calm is what they paid with.",
	},
	["cls.priest.muse.w30.twin.022"] = {
		"Yes, both halves. No, I don't mix them up. Not often.",
		"Holy and shadow, same priest. I keep them in separate drawers. Mostly.",
	},
	["cls.priest.muse.w30.twin.023"] = {
		"A bright half, a dark half, and a middle that would very much like a cup of something hot.",
		"Holy on one side, shadow on the other, and in between a priest who wants to sit down.",
	},
	["cls.priest.muse.w30.twin.024"] = {
		"When the holy answers, I always feel slightly overlooked by it, as if it had come for the wound and I happened to be standing in the doorway.",
		"Radiance has never felt like mine. It passes through on its way to someone else. The shadow, worryingly, feels like it lives here.",
	},
	["cls.priest.muse.w30.twin.025"] = {
		"The bright arts are loud in their way: they shine, they draw the eye. The dark arts make no show at all. Nobody looks up. That ought to worry me more than it does.",
		"When I use the shadow, nobody turns their head. No flash, no glow, no witnesses. Convenient. Too convenient.",
	},
	["cls.priest.muse.w30.twin.026"] = {
		"If the holy and the shadow ever sit down together to compare notes on me, I'd like to be somewhere very far away.",
		"I live in fear of the day my two arts get to talking about me behind my back.",
	},
	["cls.priest.muse.w30.twin.027"] = {
		"Kindness gets the first try; the shadow comes after, never instead. That's the one rule I hold to without exceptions.",
		"Kindness first, then the dark half if I must. Reversing that order is how a priest turns into something else.",
	},
	["cls.priest.muse.w30.twin.028"] = {
		"Asking a priest which half matters more is like asking which side of a coin pays the baker.",
		"Holy or shadow, which is the real priest? Ask the baker which side of the coin he accepts.",
	},
	["cls.priest.muse.w30.twin.029"] = {
		"turns a page back and reads the same short passage on restraint a second time, nodding along to it, unhappily.",
		"rereads a paragraph about holding back, lips pressed together, with the look of someone agreeing to a bill {g:he|she} would rather not pay.",
	},
	["cls.priest.muse.w30.twin.030"] = {
		"pauses with a hand half raised, reconsiders something, and lowers it again, more gently than it went up.",
		"starts a gesture, stops it midway, and finishes it slower and softer, like someone correcting a word before it's said.",
	},
	["cls.priest.muse.w30.twin.031"] = {
		"Shadow trainers and holy ones eat at the same tables, borrow the same ink, and complain about the same students. The great divide looks smaller up close.",
		"From outside, the two schools look like rival camps. From inside, they're mostly people arguing over who took the last candle.",
	},
	["cls.priest.muse.w30.twin.032"] = {
		"Radiance wants an audience. The shadow's happy in an empty room. I'm somewhere in the middle, wanting a chair.",
		"One half of me likes being watched, the other hates it. The rest of me would like some soup.",
	},
	["cls.priest.muse.w30.twin.033"] = {
		"Fire from the bright half, pain from the dark half. A foe can't tell which side of me is worse, and on some days neither can I.",
		"I can call holy fire down or lay a slow ache on someone. Choosing between them is rarely about the foe. It's about which part of me is awake.",
	},
	["cls.priest.muse.w30.twin.034"] = {
		"keeps two slim books, one for each half of the craft, and puts them away in separate pockets, as if they might quarrel on the road.",
		"sorts a pair of worn little volumes into two different pockets with great care, the way one keeps two cats from sharing a basket.",
	},
	["cls.priest.muse.w30.twin.035"] = {
		"Whatever I do with the dark half, I want the bright half still willing to come when I call it afterward. That's the only test of restraint I trust.",
		"My rule for the shadow: never use it in a way that would make the holy hesitate afterward. I don't always know where that line is. I go looking for it carefully.",
	},
	["cls.priest.muse.w30.twin.036"] = {
		"A priest who leans holy calls the middle road 'indecision'. A priest who leans shadow calls it 'cowardice'. I call it 'Tuesday'.",
		"From one side the middle road looks timid, from the other it looks confused. From where I stand it mostly looks like a lot of extra reading.",
	},
	["cls.priest.muse.w30.twin.037"] = {
		"I learned more about the holy from studying the shadow than from any bright lesson. You only see the shape of a thing clearly from beside its opposite.",
		"The dark arts were the best teachers the bright ones ever had. Each showed me where the other ends.",
	},
	["cls.priest.muse.w30.twin.038"] = {
		"No, the dark half doesn't make me evil. It makes me tired. Different thing.",
		"Shadow arts don't make you wicked. They make you need a sit-down.",
	},
	["cls.priest.muse.w30.twin.039"] = {
		"I can ward someone against the very arts I use. Knowing exactly where their edges are is the only reason the ward holds.",
		"Shielding others from the shadow is easier for someone who keeps it. I know where it bites, so I know where to put the guard.",
	},
	["cls.priest.muse.w30.twin.040"] = {
		"People ask holy priests for blessings and shadow priests for curses. Priests like me get asked for directions, mostly. Something about looking approachable and slightly confused.",
		"Nobody quite knows what to ask a priest who uses both halves. So they ask the way to the inn.",
	},
	["cls.priest.muse.w30.twin.041"] = {
		"rubs a thumb slowly along the edge of whatever is in {g:his|her} hand, eyes elsewhere, somewhere between two decisions.",
		"turns whatever {g:he|she} is holding over and back, over and back, as if each side had a different opinion to offer.",
	},
	["cls.priest.muse.w30.twin.042"] = {
		"Trainers say the holy is learned like a language and the shadow like an accent: one takes study, the other creeps in whether you want it or not.",
		"Some say the bright arts must be learned and the dark ones only caught. Like a cold, one acolyte put it. The trainer didn't laugh.",
	},
	["cls.priest.muse.w30.twin.043"] = {
		"A bright word or a bad dream: everyone gets a choice with me. Usually they pick running.",
		"Bright or dark, I always offer a choice. People pick 'away' surprisingly often.",
	},
	["cls.priest.muse.w30.twin.044"] = {
		"In quiet moments I can feel both halves resting, side by side, like two tools on a bench. Neither is reaching for me. It's the most peaceful I ever am.",
		"When nothing is asked of either art, they lie still in me, bright and dark together, and I get a few minutes of being simply a person.",
	},
	["cls.priest.muse.w30.twin.045"] = {
		"Bright work leaves me wanting to talk to someone. Dark work leaves me wanting to be left alone. I've learned to tell what I've been doing by how I feel about company.",
		"After radiance I'm sociable. After shadow I go quiet and look for a corner. Anyone watching closely could keep my ledger for me.",
	},
	["cls.priest.muse.w30.twin.046"] = {
		"writes something in the margin of a page, crosses it out, and writes it again on the facing page, apparently content with the move.",
		"copies a single line from one page to the opposite one with great care, like someone relocating a lodger who quarreled with the neighbors.",
	},
	["cls.priest.muse.w30.twin.047"] = {
		"ties a small knot in a cord at {g:his|her} belt, then a second one beside it, and tests that both are pulled exactly as tight.",
		"knots a length of cord twice, side by side, and tugs each knot in turn, frowning until they match.",
	},
	["cls.priest.muse.w30.twin.048"] = {
		"sorts the contents of a pouch into two little piles by no rule anyone could guess, studies them, then sweeps them back together, amused.",
		"divides a handful of odds and ends into two heaps, looks from one to the other, and gives up on the whole idea with a small snort.",
	},
	["cls.priest.muse.w30.twin.049"] = {
		"Mind your manners. They're half of what keeps my dark side polite.",
		"Be civil, please. It keeps both halves of me in a good mood.",
	},
	["cls.priest.muse.w30.umbra.001"] = {
		"Nobody invented new words for the shadow arts. Trainers borrow them from the sickroom: gnaw, fester, linger. It tells you where those words were learned.",
		"The vocabulary of the dark half is all sickbed talk. Gnawing, spreading, lingering. Whoever named it first had sat with the ill.",
	},
	["cls.priest.muse.w30.umbra.002"] = {
		"A word that lays pain on someone and leaves it there to work. I have never once said it and then forgotten I said it.",
		"The pain I lay on a foe keeps going after I've stopped speaking. I catch myself listening to it, the way you listen to a pot left on the fire.",
	},
	["cls.priest.muse.w30.umbra.003"] = {
		"Studying fear taught me it is never general. It's always one particular thing: a height, a dog, a shut room, being laughed at. Oddly, that makes my own easier to hold.",
		"Nobody is simply afraid, the dark arts taught me. They're afraid of something exact. Once I knew that, my own fears got smaller and more specific.",
	},
	["cls.priest.muse.w30.umbra.004"] = {
		"Pain is a messenger who exaggerates. The shadow taught me to make it exaggerate on purpose. Everything else I know is spent calming it down.",
		"Pain always overstates its case. One half of my training is about making it shout; the other half, about getting it to whisper.",
	},
	["cls.priest.muse.w30.umbra.005"] = {
		"Trainers say a priest who lays pain on others had better have known some. They say it kindly, I think. It doesn't land kindly.",
		"'Know pain before you give it,' the shadow trainers tell acolytes. It sounds like wisdom until you realize it's also a warning.",
	},
	["cls.priest.muse.w30.umbra.006"] = {
		"The shadow is never tempting when I'm angry; I'm too busy watching myself then. It's tempting when I'm bored. Boredom is much quieter than anger.",
		"Anger I've learned to guard against. The real danger is an idle afternoon and the shadow offering, very politely, to make it interesting.",
	},
	["cls.priest.muse.w30.umbra.007"] = {
		"The dark half never asks whether I'm worthy. It works for anyone with the training. That's the most tempting thing about it, and the most alarming.",
		"The holy may hesitate on a bad day. The shadow never checks my conduct before it answers. I find that less comforting the longer I think about it.",
	},
	["cls.priest.muse.w30.umbra.008"] = {
		"A cutpurse who runs off frightened lives to see the next season. A cutpurse who stands and fights may not. The dark arts are kinder than they look, sometimes.",
		"Fear sends people home alive. I've ended more quarrels by frightening someone off than by anything bright, and nobody needed mending afterward.",
	},
	["cls.priest.muse.w30.umbra.009"] = {
		"People confuse my dark arts with a warlock's. A warlock makes bargains with things from elsewhere. My shadow is only me, pressed into a shape I don't much love.",
		"There's no demon in my shadow, whatever the villagers whisper. Nothing is lent to me. It's mine, which is worse in some ways and better in others.",
	},
	["cls.priest.muse.w30.umbra.010"] = {
		"To throw a thought hard enough to wound, I have to hold it whole first. It's the stillest moment of the whole act, and the only one I'm proud of.",
		"Before a thought can strike someone, I have to picture them completely, the way a mason sees the stone before the chisel. The blow is easy. The seeing isn't.",
	},
	["cls.priest.muse.w30.umbra.011"] = {
		"The scream that empties a crowd is the one dark word that doesn't pretend to be kind. I respect it for that, a little.",
		"Of everything I know, the shriek that sends people running is the most honest. It never claims to be for anyone's good.",
	},
	["cls.priest.muse.w30.umbra.012"] = {
		"I can smooth the anger out of a creature from a stone's throw away. I've never once managed the same trick on myself.",
		"There's a quiet word that calms a raging animal or a furious man. Somehow it never works on the priest saying it.",
	},
	["cls.priest.muse.w30.umbra.013"] = {
		"There's a dark word that burns away the reserves of someone else who works magic. Of everything I've learned, it feels the most like theft.",
		"Draining someone else's power to nothing feels like tipping out a traveler's last water on a dry road. It works. I don't enjoy who I am while it does.",
	},
	["cls.priest.muse.w30.umbra.014"] = {
		"When I let go of someone I've held by the mind, they always look at their own hands first. I do too, afterward, when no one is watching.",
		"The moment after I release a borrowed body, its owner stares at their fingers as if counting them. I've caught myself doing the same.",
	},
	["cls.priest.muse.w30.umbra.015"] = {
		"Not now. Sit down.",
		"You'll get your turn. Probably. Sit.",
		"Down. Not yet your moment.",
	},
	["cls.priest.muse.w30.umbra.016"] = {
		"It's a perfectly respectable dark art. I have the training certificate somewhere.",
		"Dark arts, fully licensed. Don't make that face.",
	},
	["cls.priest.muse.w30.umbra.017"] = {
		"Fear is cheap to make and dear to take back. Remember that, whoever's listening.",
		"Frightening someone costs a word. Unfrightening them costs a season.",
	},
	["cls.priest.muse.w30.umbra.018"] = {
		"I don't read minds. I read faces. The mind arts are for emergencies, and you are not one.",
		"Mind arts are for real trouble. Guessing who ate the last biscuit doesn't qualify.",
	},
	["cls.priest.muse.w30.umbra.019"] = {
		"One question about the shadow I don't let myself ask: how far down does it go? The curiosity is the dangerous part, not the dark.",
		"I've never tried to find the bottom of the dark half. It's not fear that stops me. It's knowing how much I'd enjoy the search.",
	},
	["cls.priest.muse.w30.umbra.020"] = {
		"I recognize my own fear by the very signs I'd look for in a foe: the shoulders creeping up, the eyes going to the exits. It's humbling to be so legible.",
		"Training in the shadow means learning how fear shows on a person. The cruel joke is that I now see it on myself too, every time.",
	},
	["cls.priest.muse.w30.umbra.021"] = {
		"Trainers say the first rule of the mind arts is the one nobody can enforce: never on someone who can't answer back. I enforce it on myself, which is the only way it works.",
		"The mind arts have exactly one law no hall can police: leave the helpless alone. I'm the only warden I've got.",
	},
	["cls.priest.muse.w30.umbra.022"] = {
		"If you pay attention, the shadow has a texture: dry, like old paper rubbed between the fingers. The holy is smoother. I couldn't tell you why I notice that.",
		"To me the dark arts feel like ash under the thumb, fine and dry. The bright ones feel like water. Nobody else describes it that way, so it's probably just me.",
	},
	["cls.priest.muse.w30.umbra.023"] = {
		"The strangest gift of the dark arts: I'm less frightened of frightened people. I know what's happening inside them, and it's rarely about me.",
		"Once you've learned how fear is made, a terrified stranger stops being alarming. They're just someone with one bad thought stuck in the doorway.",
	},
	["cls.priest.muse.w30.umbra.024"] = {
		"A dark word leaves no wound to look at. No scorch, no cut, nothing a healer could point to later. I find I want there to be something to point to.",
		"Shadow harm doesn't show. That should make it the gentler kind. It doesn't feel gentler. It feels unaccounted for.",
	},
	["cls.priest.muse.w30.umbra.025"] = {
		"Some halls insist the dark arts be taught by the gentlest priest they have. It's the most sensible rule I've heard, and the hardest one to staff.",
		"The wisest teachers of the shadow I've met were all very mild people. The arts seem to choose their instructors the way rivers choose their banks: by what won't give way.",
	},
	["cls.priest.muse.w30.umbra.026"] = {
		"Some trainers won't teach the shadow to an acolyte who asks for it eagerly. They teach the reluctant first. I was reluctant. I'm still not sure that was enough.",
		"Eager students are made to wait for the dark lessons; the hesitant ones are let in sooner. The reasoning is sound. It still unsettles me how quickly I stopped hesitating.",
	},
	["cls.priest.muse.w30.umbra.027"] = {
		"The shadow is a superb listener. It agrees with everything I'm feeling, which is exactly why it makes such terrible company.",
		"Never once has the dark half contradicted me. Every grudge, every sulk, it nods along. I've had better friends who argued more.",
	},
	["cls.priest.muse.w30.umbra.028"] = {
		"A mind is hardest to strike when it's busy with something it loves. The shadow trainers teach that as a tactic. I keep it as a comfort.",
		"Minds full of something they care about are poor targets; fear slides off them. A strange thing to learn as a weapon, and a good thing to know as a person.",
	},
	["cls.priest.muse.w30.umbra.029"] = {
		"leafs to the back of a training manual, where the darker lessons are kept, and reads them sitting very upright, as though careful not to get comfortable.",
		"opens a worn primer at its last chapters, the shadow ones, and reads without leaning back, elbows in, like a guest who doesn't intend to stay.",
	},
	["cls.priest.muse.w30.umbra.030"] = {
		"goes very still, the particular stillness the shadow trainers teach, which could turn frightening in an instant and, for now, doesn't.",
		"settles into an unnerving calm, perfectly composed, the kind of quiet that makes nearby animals look twice.",
	},
	["cls.priest.muse.w30.umbra.031"] = {
		"reads a page about fear with the frown of a physician studying an illness {g:he|she} also happens to carry.",
		"studies a passage on terror and its uses, a finger moving slowly under each line, with the wary attention one gives a map of familiar country.",
	},
	["cls.priest.muse.w30.umbra.032"] = {
		"makes a short tally mark on the inside cover of a worn book, then sits looking at the row of them without counting.",
		"adds one more small line to a column of marks inked inside a book's cover, and closes it before the column can be read.",
	},
	["cls.priest.muse.w30.umbra.033"] = {
		"I keep a tally of the times I reached for the shadow and chose otherwise. It isn't a long tally. It's an honest one.",
		"There's a private count I keep: every time the dark half was the easy answer and I didn't take it. Some weeks it doesn't move at all.",
	},
	["cls.priest.muse.w30.umbra.034"] = {
		"murmurs a single dark word, so low it is almost nothing, and then a bright one after it, like someone setting a weight on each side of a scale.",
		"says something very quietly, one word in a hard tone and one in a soft, and seems satisfied that they cancel out.",
	},
	["cls.priest.muse.w30.umbra.035"] = {
		"straightens a crease in {g:his|her} sleeve, then another, the small fussy discipline of someone keeping something larger in its place.",
		"smooths every fold of {g:his|her} robe with slow care, one after another, as if order on the outside might be catching.",
	},
	["cls.priest.muse.w30.umbra.036"] = {
		"pulls {g:his|her} hood forward a little, then pushes it back again, undecided between being hidden and being seen.",
		"tugs the hood lower, studies the ground for a moment, then lifts it clear of {g:his|her} face with a small, firm motion.",
	},
	["cls.priest.muse.w30.umbra.037"] = {
		"looks at one hand for a while, then the other, as though they belonged to two colleagues who were never introduced.",
		"studies the back of the left hand, then the right, slowly, with the polite interest of someone meeting two strangers at once.",
	},
	["cls.priest.muse.w30.umbra.038"] = {
		"sits with eyes half closed, lips moving through two short lists in turn, the second one kept noticeably shorter than the first.",
		"counts something off on {g:his|her} fingers, first on one hand, then on the other, and frowns when the second hand runs out first.",
	},
	["cls.priest.muse.w30.umbra.039"] = {
		"The shadow and I have an understanding. It behaves, and I pretend not to notice when it doesn't.",
		"Between the dark half and me, a truce. It mostly holds.",
	},
	["cls.priest.muse.w30.umbra.040"] = {
		"What the shadow taught me about pain, I use every time I comfort someone: where it hides, how it lies, what makes it louder. Learned for harm, kept for mercy.",
		"I learned the anatomy of suffering to inflict it. I use that same map far more often to walk someone out of it.",
	},
	["cls.priest.muse.w30.umbra.041"] = {
		"Innkeepers always assume the priest in the corner is praying. Half the time I'm only rehearsing something unkind for the next fight. The other half, I'm counting the ceiling beams.",
		"People see a quiet priest and assume holiness. Sometimes it's holiness. Sometimes it's working out which dark word fits a bandit best.",
	},
	["cls.priest.muse.w30.umbra.042"] = {
		"Tired, I find the shadow quickest of all, and that is a dreadful design. Whoever arranged the arts this way had a sense of humor I don't share.",
		"When I'm worn thin, the bright half comes slowly and the dark half comes at once. I've learned to treat my own tiredness like a door left unlocked.",
	},
	["cls.priest.muse.w30.umbra.043"] = {
		"I don't hide the dark half from the people I travel beside. I name it plainly. A thing spoken of openly loses most of its appetite.",
		"I tell anyone who asks that I use the shadow. Secrets feed it. Saying it out loud starves it a little.",
	},
	["cls.priest.muse.w30.umbra.044"] = {
		"The trainers called it discipline. What they meant was: you'll want to, and you won't, and you'll do that a thousand times without applause.",
		"Restraint is the least admired skill I own. Nobody has ever thanked me for the fear I didn't cause.",
	},
	["cls.priest.muse.w30.umbra.045"] = {
		"The oldest teachings make no fuss about the dark arts. They file them next to the bright ones, plainly, like two drawers in one chest. It's later priests who added the alarm.",
		"Read far enough back and the shadow lessons are just lessons, set beside the holy ones without a warning in the margin. The fear of them came afterward.",
	},
	["cls.priest.muse.w30.umbra.046"] = {
		"Frightening a wolf is easy. Frightening a goose? Never managed it. Nobody has.",
		"There isn't a dark art made that works on a goose.",
	},
	["cls.priest.muse.w30.umbra.047"] = {
		"The dark half is good at endings and useless at beginnings. It can stop a fight, break a nerve, finish a quarrel. It has never once started anything worth having.",
		"Shadow ends things; that's its whole talent. Anything I want to begin, I have to begin with the other half.",
	},
	["cls.priest.muse.w30.umbra.048"] = {
		"Holy work wears me out like hard walking. The shadow wears me out like a long argument. I'd rather walk.",
		"After bright work I'm tired in the legs, so to speak. After dark work I'm tired in the temper. Only one of those a cup of water fixes.",
	},
	["cls.priest.muse.w30.umbra.049"] = {
		"A mind I've frightened stays a little frightened of me forever. I've seen it in the eyes of people I've only scared for a moment, seasons later.",
		"The fear I lay on someone leaves when the moment ends. The memory of who laid it doesn't.",
	},
	["cls.priest.muse.w30.umbra.050"] = {
		"watches a fly walk the length of {g:his|her} sleeve and leaves it entirely alone, with an odd air of restraint.",
		"lets a small insect wander over the back of {g:his|her} hand, perfectly still, as if granting it safe passage.",
	},
	["cls.priest.muse.w30.umbra.051"] = {
		"tries out a low, unpleasant word under the voice, stops, and clears {g:his|her} throat as if to rinse away the taste of it.",
		"mutters something harsh and quiet, very briefly, then swallows and grimaces, like someone who has bitten into a sour fruit.",
	},
	["cls.priest.muse.w30.umbra.052"] = {
		"fixes a steady, hard look on a point in the middle distance, the unblinking stare the shadow lessons drill, then lets it go and simply looks tired.",
		"practices the flat, unreadable gaze that frightens people, holds it on nothing for a moment, and drops it with visible relief.",
	},
	["cls.priest.muse.w30.umbra.053"] = {
		"closes a book on a chapter about fear, one finger left inside to mark the page, and sits for a long time without deciding whether to go on.",
		"shuts a worn volume halfway through a lesson on terror, a fingertip still holding the place, and looks at the cover instead.",
	},
	["cls.priest.muse.w30.vigil.001"] = {
		"Last words are almost never wise. A debt to settle, a goat to feed, a complaint about the soup. I nod as if each were very wise. To someone, later, it will be.",
		"The dying don't make speeches. They ask whether the gate was latched, and I treat the question like the most important one in the world.",
	},
	["cls.priest.muse.w30.vigil.002"] = {
		"Some of the dying wait for a son to arrive. Others wait for the room to empty, and go the moment everyone steps out for bread. I warn families about the second kind.",
		"I tell the family it may happen while they're gone for water, and that it won't mean they failed. It happens that way more often than they'd believe.",
	},
	["cls.priest.muse.w30.vigil.003"] = {
		"The dying ask me what's on the other side as if priests are handed a map. I tell them the truth: I don't know, and I'll be right here while they find out.",
		"'What's there?' they ask, and expect a priest to answer. 'I don't know' is a poor answer, and the only honest one I have. I hold the hand a little tighter to make up for it.",
	},
	["cls.priest.muse.w30.vigil.004"] = {
		"The ones I've called back never tell me much about where they were. Mostly they want a drink of water and their boots. I find that oddly reassuring.",
		"Nobody I've brought back has described the far side. They frown, as at a word on the tip of the tongue, and then ask what they missed.",
	},
	["cls.priest.muse.w30.vigil.005"] = {
		"People at the end give me messages for people I'll never meet. I keep them on a folded page, and when the road passes that way, I knock.",
		"A message from a deathbed weighs more than anything else in the pack. I carry it until it's delivered, however long the road.",
	},
	["cls.priest.muse.w30.vigil.006"] = {
		"Never promise the dying anything you can't do. They believe you, and they won't be around to forgive you.",
		"Deathbed promises can't be renegotiated. Make few, and make them small enough to keep.",
	},
	["cls.priest.muse.w30.vigil.007"] = {
		"curls {g:his|her} fingers slowly closed, then open, as if remembering how a hand loosens its grip at the very end.",
		"turns one hand palm up and studies it, the hand that has held a great many others while they let go.",
	},
	["cls.priest.muse.w30.vigil.008"] = {
		"Nobody warned me that a hand gets heavier at the end, not lighter. I notice it before anyone else does, and I don't say anything yet.",
		"Near the end the grip changes. Not weaker, exactly: heavier, as if the hand had decided to rest in mine for good.",
	},
	["cls.priest.muse.w30.vigil.009"] = {
		"Families usually know before I say it. The room changes its sound. My words only confirm what everyone there has already heard.",
		"There's a particular quiet when it's over. I never have to announce it. I only have to stop pretending I didn't hear it.",
	},
	["cls.priest.muse.w30.vigil.010"] = {
		"Sitting still for hours beside a bed is a skill. Knees, back, the urge to tidy. The trainers never test it, and it's half the calling.",
		"A good vigil chair creaks once when you sit and never again. I've learned to be a quiet weight.",
	},
	["cls.priest.muse.w30.vigil.011"] = {
		"Healers say hearing is the last thing to leave. So I keep talking to the ones who can't answer: the plain news, who came by, that the bread rose.",
		"Speak to the dying as if they hear every word, the healers' rule goes, because they might. I've never said anything at a deathbed I'd mind them hearing.",
	},
	["cls.priest.muse.w30.vigil.012"] = {
		"The hardest thing at a deathbed is not talking. Every quiet begs to be filled, and almost every filling makes it worse.",
		"Quiet rooms tempt me to fill them with comfort. I let the quiet do it instead. It's better at it than I am.",
	},
	["cls.priest.muse.w30.vigil.013"] = {
		"If I'm ever at your bedside, don't apologize for keeping me. It's where I'd choose to be.",
		"Bedside manners? Mine are simple. I sit, I stay, I don't make speeches.",
	},
	["cls.priest.muse.w30.vigil.014"] = {
		"When I wash the dead, I tell them what I'm doing: the arm now, the other hand, a little water on the face. It's for me as much as them. Maybe more.",
		"I talk to the dead while I wash them. Explaining each step keeps the work gentle, and keeps me from hurrying.",
	},
	["cls.priest.muse.w30.vigil.015"] = {
		"There's an hour or two to close the eyes and straighten the limbs before the body sets. It's the least poetic knowledge I have, and families are grateful for it.",
		"Laying out the dead is a race against stiffness, politely run. Eyes, jaw, hands, in that order.",
	},
	["cls.priest.muse.w30.vigil.016"] = {
		"tears a clean strip from the edge of an old cloth and rolls it up tight, the sort used to bind a jaw at a laying-out, and tucks it away for when it's needed.",
		"checks that a roll of clean linen is still in {g:his|her} pack, the plain kind kept for the dead, and closes the flap on it.",
	},
	["cls.priest.muse.w30.vigil.017"] = {
		"Take the rings off first, before the fingers swell, and put them straight into the family's hands, not on a table. Tables lose things; grief loses more.",
		"Rings, pins, a lock of hair if they want one. The small things go to the family before anything else happens, and I count them twice.",
	},
	["cls.priest.muse.w30.vigil.018"] = {
		"Families always bring the best shirt, and it never fits anymore. A knife and a few pins, and nobody at the burial is any the wiser.",
		"The clothes for the burial are always too small or too grand. I make them sit right. Nobody should be buried in an argument.",
	},
	["cls.priest.muse.w30.vigil.019"] = {
		"Every people tends its dead differently: some burn, some bury, some keep a long watch first. I ask before I touch anything. It's the one rite that belongs to the family, not to me.",
		"Before I lay a hand on the dead, I ask how it's done in that house. Water or oil, shroud or best coat, faced east or not at all. Assumptions hurt the living.",
	},
	["cls.priest.muse.w30.vigil.020"] = {
		"Digging graves isn't a priest's work. Funny how often a priest ends up holding the shovel.",
		"Nobody ordains you to dig. Still, when the gravedigger's drunk and the ground's hard, off comes the robe.",
	},
	["cls.priest.muse.w30.vigil.021"] = {
		"Many folk won't leave a body alone before burial; someone must sit with it. When nobody else can face it, the priest takes the chair. The dead are easy company.",
		"Watching over the dead before they're buried is the calmest work I know. No one needs anything. I only make sure the candle doesn't do anything foolish.",
	},
	["cls.priest.muse.w30.vigil.022"] = {
		"Families tell stories around a deathbed, and sooner or later someone laughs and then looks at me in horror. I laugh too. The dying usually like that part best.",
		"Laughter in a room where someone is dying isn't disrespect. It's the family remembering who's in the bed. Sometimes I start it.",
	},
	["cls.priest.muse.w30.vigil.023"] = {
		"I've written more letters for the dying than for myself. They dictate, I write, and I never improve the spelling of their love.",
		"Taking down a dying man's letter, I write exactly what he says, mistakes and all. The family will want his words, not mine.",
	},
	["cls.priest.muse.w30.vigil.024"] = {
		"At most deathbeds the one dying is the calmest person in the room. I spend more of my care on the ones standing up.",
		"By the time I arrive, the dying have usually made their peace. It's the cousins in the doorway who need the priest.",
	},
	["cls.priest.muse.w30.vigil.025"] = {
		"Some want to go alone. They send everyone out, the priest included, and I wait outside the door with my hands folded. It's still a vigil.",
		"When the dying ask to be left alone, I go. I sit on the step outside and keep the watch from there. Distance doesn't cancel it.",
	},
	["cls.priest.muse.w30.vigil.026"] = {
		"I can call back someone who fell in a fight. I can't call back an old woman who simply ran out of days. The families don't always understand why, and I don't always manage to explain.",
		"The prayer that brings the fallen back has never once answered for a death that came gently, at the end of a long life. I've stopped trying it there. I stay instead.",
	},
	["cls.priest.muse.w30.vigil.027"] = {
		"Being able to call some of the dead back makes the others harder. 'You did it for the soldier,' they say. 'Why not for her?' I have no answer that helps.",
		"The gift of calling back has a cruel side: everyone knows it exists. Every grave I can't open becomes a question aimed at me.",
	},
	["cls.priest.muse.w30.vigil.028"] = {
		"Some take a moment before they answer the call back. I never ask what they were weighing on the other side.",
		"When I call the fallen back, there's always a pause before they come. Short, but long enough to wonder whether they'll choose to.",
	},
	["cls.priest.muse.w30.vigil.029"] = {
		"The prayer for the fallen needs something to call them back into. A body lost to deep water or to fire is past any word I know.",
		"I can only call back someone whose body lies within reach. The drowned and the burned are mourned the old way, even by priests.",
	},
	["cls.priest.muse.w30.vigil.030"] = {
		"The first question of the ones I call back is nearly always 'how long?' The honest answer is usually a few minutes. It never feels like minutes, to them or to me.",
		"'How long was it?' Minutes, I tell them. They look at me as if I'd said years.",
	},
	["cls.priest.muse.w30.vigil.031"] = {
		"Knowing some deaths can be undone has taught me to handle the ones that can't with more care. I sit longer with those.",
		"Some deaths I can reverse, most I can't. The difference has taught me to be very gentle with the word 'final'.",
	},
	["cls.priest.muse.w30.vigil.032"] = {
		"I don't know the prayer for calling the fallen back yet. The trainers say it comes. Until then, the only prayers I have for the dead are the ones said over them.",
		"No calling anyone back, not at my stage. For now, when someone falls, all I can do is close their eyes and stay. It's teaching me something the other prayer might not.",
	},
	["cls.priest.muse.w30.vigil.033"] = {
		"settles into a stillness that seems long practiced, hands folded loosely, the posture of someone used to keeping a watch beside a bed.",
		"keeps very still for a while, back straight, the way people sit who have spent many hours keeping someone company at the end.",
	},
	["cls.priest.muse.w30.vigil.034"] = {
		"closes the book with two fingers, slowly, the same unhurried gesture used to close a pair of eyes that will not open again.",
		"lowers the cover of a worn book with a light, careful touch, as gently as one lowers eyelids at a bedside.",
	},
	["cls.priest.muse.w30.vigil.035"] = {
		"sets aside two copper coins in a separate pocket, apart from the rest, as some folk do against a burial that may come.",
		"keeps one small coin apart from the others, the kind some families press into a dead hand, and touches it now and then without taking it out.",
	},
	["cls.priest.muse.w30.vigil.036"] = {
		"Ask the dying what they want. Not the cousins. Never the cousins.",
		"The bed decides, not the relatives. I'll say that to anyone who'll listen.",
	},
	["cls.priest.muse.w30.vigil.037"] = {
		"When it's my turn, keep the speeches short. Someone tell a bad joke. That's all I ask.",
		"At my own deathbed, nobody is to say 'it was a good life'. Let them say what it actually was.",
	},
	["cls.priest.muse.w30.vigil.038"] = {
		"Dying soldiers ask whether the line held. I tell them what I know, and if I don't know, I say so. They can tell when a priest is guessing.",
		"A soldier at the end wants to know the fight wasn't wasted. I can't always promise that. I can promise someone will remember the name.",
	},
	["cls.priest.muse.w30.vigil.039"] = {
		"After a death, I find a small chore before I leave: sweep the step, fill the water jar. The hands need a living task before they can rest.",
		"When it's over I always do one ordinary thing in the house, something with no grief in it. Fetching kindling works. So does peeling a turnip.",
	},
	["cls.priest.muse.w30.vigil.040"] = {
		"smooths the front of the robe flat with both palms, the same motion used to straighten a blanket over someone who will not stir again.",
		"runs a hand flat across a fold of cloth, smoothing it the way one smooths a bedsheet for the last time.",
	},
	["cls.priest.muse.w30.vigil.041"] = {
		"unfolds a creased page of messages written in many hands, reads one line, and folds it again with care.",
		"checks the folded page tucked inside the book's cover, the one with the undelivered messages, and puts it back exactly where it was.",
	},
	["cls.priest.muse.w30.vigil.042"] = {
		"pauses mid-step for no visible reason, head tilted, the way a bedside watcher listens for a change in a sick room's quiet.",
		"goes still and listens to nothing in particular, the old sickroom habit of listening for a change in someone's quiet.",
	},
	["cls.priest.muse.w30.vigil.043"] = {
		"rolls down {g:his|her} sleeves slowly, one and then the other, the way one does on leaving a house where someone has just died.",
		"buttons the cuffs of {g:his|her} sleeves with great care, a small closing gesture, like the end of a long watch.",
	},
	["cls.priest.muse.w30.vigil.044"] = {
		"says a name softly to nobody, once, then lets it go, the way some watchers speak a name a final time when a vigil ends.",
		"speaks a single name, very low, and nods as if something had answered.",
	},
	["cls.priest.muse.w30.vigil.045"] = {
		"The healers' phrase is 'a good death': clean sheets, no pain, the right people near. It sounds grim to the young. For some, it's the most I can give.",
		"Sometimes the best I can do isn't a cure but a good ending. Clean linen, a quiet room, nobody shouting. I've stopped calling that failure.",
	},
	["cls.priest.muse.w30.vigil.046"] = {
		"People say the dead look asleep. They don't. They look absent, like a house with the furniture gone. I never correct anyone.",
		"'Peaceful,' families say, looking at the face. I let them. What I see is simpler: nobody's home, and the door was left neatly shut.",
	},
	["cls.priest.muse.w30.vigil.047"] = {
		"At a deathbed I'm asked about the far side, the will, and the price of a coffin. I'm a poor judge of all three.",
		"Priests at deathbeds get every question. Where the dead go, whether the cow can be sold, if the cousin cheats. I know something about one of those.",
	},
	["cls.priest.muse.w30.vigil.048"] = {
		"A priest goes to every funeral and mourns at none. My own grief comes later, in the gaps, over something small like a borrowed cup.",
		"Once the family has gone home, I take a few minutes for the dead myself. Nobody sees it, which is the point.",
	},
	["cls.priest.muse.w30.vigil.049"] = {
		"Death is patient. So am I. Hence the mutual respect.",
		"Death and I have an understanding: it doesn't hurry me, I don't hurry it.",
	},
	["cls.priest.muse.w30.vigil.050"] = {
		"Death is mostly ordinary. A rustle of bedclothes, a hand going still, a fly on the sill. The grandness people expect almost never comes.",
		"In the stories, death arrives with a speech. In real rooms it comes between one spoonful and the next, and for a moment nobody notices.",
	},
	["cls.priest.muse.w30.vigil.051"] = {
		"The old die like a lamp guttering. The young die like a dropped cup. I can tell which room I'm walking into before anyone speaks.",
		"Nothing in the training prepares anyone for the small coffins. I make the same plain gestures for them, only slower.",
	},
	["cls.priest.muse.w30.vigil.052"] = {
		"A long vigil tires a different part of me than a long fight. The legs are fine. It's the patience that has to be carried home.",
		"After sitting with the dying, I walk a long way before I talk to anyone. The words need time to turn ordinary.",
	},
	["cls.priest.muse.w30.vigil.053"] = {
		"Passing a graveyard, I read a few names out of habit. Somebody who didn't know them should, now and then.",
		"I never pass a row of graves without reading two or three names. It costs nothing, and the dead get so few visitors.",
	},
	["cls.priest.muse.w30.vigil.054"] = {
		"Some deaths I accept. Some I keep arguing with long after the grave is closed. Both are part of the calling.",
		"I don't make peace with every death. A few I keep quarreling with, quietly, for a long time.",
	},
	["cls.priest.muse.w30.vigil.055"] = {
		"sets a small cup of water down within arm's reach before sitting, as one does at a bedside, and only then settles.",
		"arranges the few things within reach, water to the left, cloth to the right, in the order a long watch beside a bed requires.",
	},
	["cls.priest.muse.w30.vigil.056"] = {
		"ties a small knot in a length of cord and pulls it tight, the knot used to close a shroud, then picks it loose again.",
		"practices a flat, neat knot on a scrap of string, the kind that holds a shroud closed and never shows.",
	},
	["cls.priest.muse.w30.vigil.057"] = {
		"lifts a hand as if to rest it on someone's shoulder, finds no one there, and lowers it slowly.",
		"half reaches toward the empty space nearby, the comforting hand of a long habit, and draws it back.",
	},
	["cls.priest.muse.w30.vigil.058"] = {
		"scrapes a little dried wax from a thumbnail, the leavings of a candle kept lit beside someone, and flicks it away.",
		"picks a drop of old wax off a sleeve, the sort that falls during a long vigil, and rolls it between finger and thumb.",
	},
	["cls.priest.muse.w30.wand.001"] = {
		"A wand, when I carry one, ends up worn smooth in exactly one spot: where my thumb rests while I'm thinking.",
		"Whatever wand I'm carrying grows a bright patch near the grip sooner or later. It's the nearest my hand comes to signing anything.",
		"However briefly I carry a wand, the varnish goes first where my thumb lives.",
	},
	["cls.priest.muse.w30.wand.002"] = {
		"You, little stick, also make an excellent pointer for maps. Don't let it go to your head.",
		"Between scuffles, the wand stirs the tea. I see no reason to tell the enchanters.",
		"Some days the wand's finest work is holding a page flat while I eat.",
	},
	["cls.priest.muse.w30.wand.003"] = {
		"Enchanters make the wands priests carry. I've never understood the craft, and I'm a little jealous of anyone who can fit patience into a stick.",
		"Buying a wand is an odd business: you hold a dozen in turn and wait for one that feels less like someone else's.",
	},
	["cls.priest.muse.w30.wand.004"] = {
		"When I carry a staff, it does more walking than fighting. Leaning on it down a long road is the most honest use I've found for it.",
		"Whatever is in my hand, staff or mace or nothing much, ends up bearing my weight whenever the waiting runs long.",
	},
	["cls.priest.muse.w30.wand.005"] = {
		"A mender who carries a mace: I've heard every joke. The truth is dull. It's simple, it never needs sharpening, and bones are something I understand.",
		"Some priests carry a mace and earn looks for it. The old priests call a club honest: it never pretends to be anything but a club.",
	},
	["cls.priest.muse.w30.wand.006"] = {
		"If there's a dagger at my belt, it cuts more bread and linen than anything else. Mostly bread.",
		"A small knife is the most useful holy object I know. It slices cheese, trims wicks, splits bandages, and has never once asked to be blessed.",
		"When there's a dagger at my side, it opens more letters than anything else. I mean to keep the count that way.",
	},
	["cls.priest.muse.w30.wand.007"] = {
		"Every time I pack, I argue with myself over which book to leave behind. I always lose, and carry all of them.",
		"Books are the heaviest thing a priest owns, and the one thing none of them will give up. Ask any pack mule.",
	},
	["cls.priest.muse.w30.wand.008"] = {
		"finds a pressed leaf between two pages of a little book, studies it for a moment, and closes it back in without comment.",
		"turns a page and a dried flower slips out; {g:he|she} catches it, looks at it a while, and returns it to exactly where it was.",
	},
	["cls.priest.muse.w30.wand.009"] = {
		"The book I study from belonged to someone else first. Their notes argue with mine in the margins, and some days they win.",
		"Old prayer books come with old handwriting in them. I never met whoever underlined half of this one, but I know what frightened them.",
	},
	["cls.priest.muse.w30.wand.010"] = {
		"pinches a candle wick shorter between two wetted fingers, and the flame steadies as though grateful.",
		"trims a smoking wick with a fingernail, waits for the flame to settle, and nods at it like a pupil who has finally listened.",
	},
	["cls.priest.muse.w30.wand.011"] = {
		"Some priests time their prayers by a candle: a finger's width of wax, and then up, whatever is left unsaid.",
		"A notch cut into a candle is the oldest clock acolytes know. Pray until the flame reaches it; then go and do something useful.",
	},
	["cls.priest.muse.w30.wand.012"] = {
		"There is wax on my sleeve, wax on my book, wax under a fingernail. I don't remember lighting that many candles.",
		"Wax gets everywhere in this calling. I've found drips of it in places no candle has ever been.",
		"I scrape wax off the pages with a thumbnail and it takes a little ink along. Every book I own has these small pale scars.",
	},
	["cls.priest.muse.w30.wand.013"] = {
		"Tallow candles stink and smoke; beeswax costs a small fortune. I pray by tallow and pretend the smell is humility.",
		"A good beeswax candle is my one extravagance. The prayers don't care, but my eyes certainly do.",
	},
	["cls.priest.muse.w30.wand.014"] = {
		"Reading small script by a poor flame has cost my eyes more than any scuffle. I hold the page a little further off each season.",
		"My eyes give out before my knees do, lately. Too many pages, too dim a flame to read them by.",
	},
	["cls.priest.muse.w30.wand.015"] = {
		"stitches the loosened spine of a small book back together with robe thread, slow and careful, as if it might feel the needle.",
		"wraps a strip of cloth around a book whose cover has given up, and ties it shut like a parcel.",
	},
	["cls.priest.muse.w30.wand.016"] = {
		"Copying a prayer out by hand is slow and dull, and it is the only way I've ever truly learned one.",
		"Acolytes copy texts until their wrists cramp. They grumble, and then find the words waiting in their fingers long afterward.",
	},
	["cls.priest.muse.w30.wand.017"] = {
		"No, you don't get to fall open at that page. I know what's on it.",
		"Stay shut. I'm in no mood for your advice.",
	},
	["cls.priest.muse.w30.wand.018"] = {
		"An ink pot in a pack is an act of faith. Mine has leaked more than once, and I still carry it.",
		"Ink, quill, a scrap of paper: I carry them because some things need writing down before they slip away, and more slips away than I admit.",
	},
	["cls.priest.muse.w30.wand.019"] = {
		"trims the point of a quill with slow strokes of a small knife and brushes the shavings off {g:his|her} knee.",
		"tests a freshly cut quill on the back of one hand, frowns at the blot, and cuts it a second time.",
	},
	["cls.priest.muse.w30.wand.020"] = {
		"The little token at my neck is worn smooth. I touch it so often I can no longer tell whether the touching is the prayer.",
		"Some wear a holy symbol at the throat, some keep it in a pocket. Mine has rubbed a pale mark into the cloth where it hangs.",
	},
	["cls.priest.muse.w30.wand.021"] = {
		"A wand's bolt makes a small dry crack, like a twig underfoot. Sometimes I hear it in a quiet room where nothing has been fired at all.",
		"Every wand has its own voice. The good ones hiss; the cheap ones pop like a damp log on a fire.",
	},
	["cls.priest.muse.w30.wand.022"] = {
		"There's always a moment when a wand stops being enough. I keep the old ones longer than I should, like shoes that no longer fit.",
		"Trading in an old wand feels like a small betrayal. It did its best. It was simply a small best.",
	},
	["cls.priest.muse.w30.wand.023"] = {
		"sets a cup of water down within arm's reach before sitting, so there will be no reason to get up for a good while.",
		"places a full waterskin by {g:his|her} knee, sits, and does not stir until the skin hangs flat.",
	},
	["cls.priest.muse.w30.wand.024"] = {
		"Recovering is a dull craft: sit, sip, look at nothing. The power comes back the way a cistern fills, one drop and then the next.",
		"Rest is part of the kit. I pack it the way I pack water: on purpose, and never as much of it as I'd like.",
	},
	["cls.priest.muse.w30.wand.025"] = {
		"Every new word I learn comes with a trainer's fee. Faith is free; the lessons, apparently, are not.",
		"I pay my trainers in coin and they pay me in words. It's the one purchase I have never regretted.",
	},
	["cls.priest.muse.w30.wand.026"] = {
		"Burn straight, would you? I've a lot to read and only you to read it by.",
		"Don't gutter now. I'm nearly at the end of the chapter.",
	},
	["cls.priest.muse.w30.wand.027"] = {
		"I read under my voice, lips moving like a child's. The words go in better through the mouth than through the eyes.",
		"Reading silently, I skim. Murmuring, I hear where the words snag. The teachers knew what they were about.",
	},
	["cls.priest.muse.w30.wand.028"] = {
		"The ribbon in my book marks a page I haven't reached in a long while. I keep moving it forward and then back.",
		"My book has three ribbons and I use none of them properly. One marks where I am, one where I'd like to be, one where a line stopped convincing me.",
	},
	["cls.priest.muse.w30.wand.029"] = {
		"wipes down whatever {g:he|she} carries in hand with the edge of a sleeve, unhurried, as if polishing were a way of thinking.",
		"turns the weapon at {g:his|her} side so it hangs straight, a small fussy habit that seems to settle {g:him|her}.",
	},
	["cls.priest.muse.w30.wand.030"] = {
		"Nothing I carry is holy on its own. A cup, a book, a candle stub. They only become something in the using.",
		"People expect a priest's belongings to glow. Mine mostly creak, drip, or need sewing back together.",
	},
	["cls.priest.muse.w30.wand.031"] = {
		"The strap of my satchel has worn a pale stripe across the robe, shoulder to hip. People take it for a sash of office.",
		"Pack straps and cloth are old enemies. One of them always loses, and it is never the strap.",
	},
	["cls.priest.muse.w30.wand.032"] = {
		"runs a finger under a line of small script, stops, goes back, and reads it a second time with lips moving.",
		"holds a book at arm's length, then closer, then at arm's length once more, settling at last on a compromise.",
	},
	["cls.priest.muse.w30.wand.033"] = {
		"Losing a book is worse than losing coin. Coin comes back. The notes written in a hard week don't.",
		"I check that the book is in my pack the way others check for their purse. Twice, and once more for luck.",
	},
	["cls.priest.muse.w30.wand.034"] = {
		"There's no shame in a wand, whatever the soldiers say. A small steady thing that never tires deserves some respect.",
		"A wand asks nothing of the reserves inside me. That alone makes it the most generous thing I carry, when I carry one.",
	},
	["cls.priest.muse.w30.wand.035"] = {
		"strikes a flint three times over a stubborn candle, gets it lit on the fourth, and regards it with quiet triumph.",
		"coaxes a reluctant wick alight, shields it with a cupped hand until it takes, and only then lets go.",
	},
	["cls.priest.muse.w30.wand.036"] = {
		"Merchants see a robe and reach for the candles before I've said a word. They're usually right, which is the annoying part.",
		"I buy candles by the bundle and burn them to the last stub, always sooner than planned. There's a lesson in it I haven't worked out.",
	},
	["cls.priest.muse.w30.wand.037"] = {
		"There's something companionable in a candle burning down beside me. It does its work and goes, without a word of complaint.",
		"A spent candle leaves a little pool of wax shaped like nothing at all. I scrape it up and keep it for the next one.",
	},
	["cls.priest.muse.w30.wand.038"] = {
		"Hands. Stop fidgeting. There's nothing to fix.",
		"Easy, fingers. Nobody needs you just now.",
		"Down, hands. Rest while you can.",
	},
	["cls.priest.muse.w30.wand.039"] = {
		"There you are. Hiding in the lining, as usual.",
		"Found you. Why is it always the lining?",
		"Lining. Of course. Where else would anything go?",
	},
	["cls.priest.muse.w30.wand.040"] = {
		"If anyone needs a candle, I have eleven. A flint, on the other hand...",
		"Candles, I have plenty. Something to light them with is another story.",
	},
	["cls.priest.muse.w30.wand.041"] = {
		"One more page and then I'll stop. I said that four pages ago.",
		"Just to the end of this chapter. Then the next. Then I really will close it.",
	},
	["cls.priest.muse.w30.wand.042"] = {
		"turns a small book over in {g:his|her} hands without opening it, as if making sure it is still the same book.",
		"lays a hand flat on the cover of a closed book and leaves it there a moment, as on the flank of a sleeping animal.",
	},
	["cls.priest.muse.w30.wand.043"] = {
		"My needle case is the most used thing I own after the cup. It closes robes, books and, now and then, a satchel.",
		"Every priest I know carries a needle. Few of them sew well. The cloth forgives them.",
	},
	["cls.priest.heal.w33.askself.001"] = {
		"Who gives permission for this? Me, it seems. Granted.",
		"Might I ask? I put it to myself. A long meeting.",
		"May I? I may.",
	},
	["cls.priest.heal.w33.askself.002"] = {
		"When it's for me, the sentence goes up at the end, as if I weren't sure.",
		"For me it always comes out with a question mark.",
	},
	["cls.priest.heal.w33.askself.003"] = {
		"If it's no trouble, I always add. It's always some trouble.",
		"One shoulder, please. Whenever convenient.",
		"Sorry to ask. Not very sorry.",
	},
	["cls.priest.heal.w33.askself.004"] = {
		"Pride held its tongue from start to finish. A fine effort, for pride.",
		"My pride looked away. Decent of it.",
	},
	["cls.priest.heal.w33.askself.005"] = {
		"Thank you. I mean it more than it sounded.",
		"Kindly given. Kindly taken.",
		"For the shoulder, and for not asking how: thank you.",
	},
	["cls.priest.heal.w33.askself.006"] = {
		"The silence afterward has good manners. It doesn't ask whether I deserved it.",
		"Nothing to say now. How restful.",
	},
	["cls.priest.heal.w33.askself.007"] = {
		"waits with head tilted, as if the answer might have a second part.",
		"stays quiet a moment longer than is strictly needed, listening.",
	},
	["cls.priest.heal.w33.askself.008"] = {
		"Did I believe it just then? I was too busy saying it.",
		"Belief later. First the elbow.",
		"Doubt all the way through, and an arm that bends.",
	},
	["cls.priest.heal.w33.askself.009"] = {
		"If nobody's listening, nobody has told my knee.",
		"Talking to the empty air, am I? The air fixed my thumb.",
	},
	["cls.priest.heal.w33.askself.010"] = {
		"I gave three reasons why I should be mended. None had been requested.",
		"Why explain? This is no toll gate.",
	},
	["cls.priest.heal.w33.askself.011"] = {
		"glances up a little sheepishly, like someone caught talking to the furniture.",
		"is done asking, and at once finds something to adjust on {g:his|her} belt.",
	},
	["cls.priest.heal.w33.askself.012"] = {
		"For myself I use the small voice, the one for shops where I can't afford anything.",
		"Why do I whisper? I'm not stealing it.",
	},
	["cls.priest.heal.w33.askself.013"] = {
		"For this one here, I said. I meant me.",
		"I know someone who needed that. Rather closely.",
	},
	["cls.priest.heal.w33.askself.014"] = {
		"I could have asked for courage while I was at it. I always think of it afterward.",
		"I had its full attention, and all I said was elbow.",
	},
	["cls.priest.heal.w33.askself.015"] = {
		"Bother. I forgot to mention the hip.",
		"And the thumb! I meant to say the thumb.",
	},
	["cls.priest.heal.w33.askself.016"] = {
		"I never know where to look while I'm asking for myself. My boots, mostly.",
		"Eyes up, eyes down, eyes shut. None of them feels right when it's me.",
	},
	["cls.priest.heal.w33.askself.017"] = {
		"Asking I can do. It's the taking that makes me shy.",
		"Somebody should teach healers how to receive. It's a craft too.",
	},
	["cls.priest.heal.w33.askself.018"] = {
		"I was ready to be told no. I had the face prepared.",
		"Every time, I brace for a refusal. What a waste of bracing.",
	},
	["cls.priest.heal.w33.askself.019"] = {
		"No lecture came with it. Suspicious.",
		"Not one remark about how I got hurt. I'd have made several.",
	},
	["cls.priest.heal.w33.askself.020"] = {
		"Suppose it was my own fault. I asked anyway. The matter wasn't raised.",
		"Does it count if I had it coming? It seems it counts.",
	},
	["cls.priest.heal.w33.askself.021"] = {
		"When I'm whole my prayers are long and handsome. That one had its boots on the wrong feet.",
		"No eloquence. Just ow, and kindly.",
	},
	["cls.priest.heal.w33.askself.022"] = {
		"nods a brief thanks at nothing, as one nods to a stranger who has made room on a bench.",
		"gives a small awkward bow, to no one, and straightens quickly.",
	},
	["cls.priest.heal.w33.askself.023"] = {
		"I'll take it. Look, I'm taking it.",
		"Yes. For me. Yes.",
	},
	["cls.priest.heal.w33.askself.024"] = {
		"I've asked for other people for years. My own name is still the hardest to pronounce.",
		"After so many years, I still lower my voice at that one spot.",
	},
	["cls.priest.heal.w33.askself.025"] = {
		"I'd like to know how that sounds from the other end. A small cough, and then: me, please.",
		"What do I look like, from where the answers come? Short, I expect.",
	},
	["cls.priest.heal.w33.askself.026"] = {
		"shapes one last word without any sound, and keeps it to {g:himself|herself}.",
		"adds something at the end that belongs to no prayer, too low to catch.",
	},
	["cls.priest.heal.w33.askself.027"] = {
		"I meant all of that. Let me mean it as much when the shoulder isn't mine.",
		"My own skin makes me very sincere.",
	},
	["cls.priest.heal.w33.askself.028"] = {
		"hurries over one small word, the one that stands for {g:himself|herself}.",
		"goes quieter just where the asking begins.",
	},
	["cls.priest.heal.w33.askself.029"] = {
		"Something listens to me, at least.",
		"Asked once, answered once. If only people worked like that.",
	},
	["cls.priest.heal.w33.askself.030"] = {
		"Was that gratitude, that odd tightness? Yes. Let it stay a moment.",
		"Say thanks before it turns ordinary.",
	},
	["cls.priest.heal.w33.askself.031"] = {
		"Strip off the fine phrases and it's two words long: help me.",
		"Help me. The rest is only the wrapping.",
	},
	["cls.priest.heal.w33.askself.032"] = {
		"Hush now. It's been said.",
		"Let me be quiet a moment. I've used up my talking.",
	},
	["cls.priest.heal.w33.askself.033"] = {
		"seems about to add something, and doesn't.",
		"begins a second request, and swallows it.",
	},
	["cls.priest.heal.w33.askself.034"] = {
		"says please.",
		"says thank you, twice.",
	},
	["cls.priest.heal.w33.askself.035"] = {
		"I told the Light the plain truth: that it hurt. It has never needed more than that.",
		"No speeches for the Light. It hurt, and I said so.",
	},
	["cls.priest.heal.w33.askself.036"] = {
		"Bow, or just say thanks? The Light has seen me do both badly.",
		"I bowed to the Light and my back clicked. I hope that counts as a hymn.",
	},
	["cls.priest.heal.w33.askself.037"] = {
		"It hurts to ask the Light, and it hurts to be answered. I ask.",
		"The Light burns all the way in. That's how I know it heard.",
	},
	["cls.priest.heal.w33.askself.038"] = {
		"The Light could stop answering the dead. I keep asking, partly to see if it will.",
		"The Light is stubborn. So are the dead.",
	},
	["cls.priest.heal.w33.askself.039"] = {
		"I kept it short, Elune. You looked busy.",
		"Elune, I'd have written, but my wrist was the trouble.",
	},
	["cls.priest.heal.w33.askself.040"] = {
		"Thank you, Elune. I'll be quieter about it next time.",
		"Elune, I felt that. Thank you.",
	},
	["cls.priest.heal.w33.askself.041"] = {
		"I asked Elune for patience as well. She saw to the wrist and left the patience to me.",
		"Elune gives me what I need and lets me sulk about the rest.",
	},
	["cls.priest.heal.w33.askself.042"] = {
		"Does Elune mind when I ask for myself? My shoulder says she doesn't.",
		"I was shy of bringing Elune so small a thing. She took it as she takes the large ones.",
	},
	["cls.priest.heal.w33.askself.043"] = {
		"Elune, I ask in my own name. Elune, I thank you in the same.",
		"For me, Elune. And the praise for you.",
	},
	["cls.priest.heal.w33.askself.044"] = {
		"Loa, I owe you. Put it on the pile.",
		"Small shoulder, big thanks, loa.",
	},
	["cls.priest.heal.w33.askself.045"] = {
		"I called on the loa and didn't say which. Somebody up front raised a hand.",
		"Which of the loa was that? Never mind. Good work.",
	},
	["cls.priest.heal.w33.askself.046"] = {
		"The loa give nothing for nothing. I wonder what they'll want for a shoulder.",
		"A free mending from the loa? I'd better count my fingers.",
	},
	["cls.priest.heal.w33.askself.047"] = {
		"Ask the loa straight. They can smell a speech.",
		"One thing at most, with the loa. At two, they start laughing.",
	},
	["cls.priest.heal.w33.banter.001"] = {
		"Whatever did that, do less of it.",
		"Whatever you were doing, try the opposite.",
		"Less of that, please.",
	},
	["cls.priest.heal.w33.banter.002"] = {
		"You had a little something there. I got it.",
		"A bit untidy round the edges. I've had a word with the edges.",
	},
	["cls.priest.heal.w33.banter.003"] = {
		"If there's a piece left over, don't ask.",
		"All the parts went back in. I think. Walk a little and listen for rattling.",
		"If it squeaks, that wasn't me.",
	},
	["cls.priest.heal.w33.banter.004"] = {
		"If anyone asks, you were like this when I found you.",
		"You never saw me, and I never saw how you got that.",
	},
	["cls.priest.heal.w33.banter.005"] = {
		"You may thank me now. Or now. Now would also do.",
		"I hear people say thank you at this point. Just a rumor.",
		"You're welcome. There, I've done both halves.",
	},
	["cls.priest.heal.w33.banter.006"] = {
		"If that was nothing, I've just mended nothing beautifully.",
		"Only a scratch? Then it's the best-kept scratch for miles.",
	},
	["cls.priest.heal.w33.banter.007"] = {
		"You didn't need it? Keep it for later.",
		"Too much? I don't take them back.",
	},
	["cls.priest.heal.w33.banter.008"] = {
		"No biting the healer. I say it to everyone.",
		"If you're somebody's wolf, don't lick me. If you're not, the same applies.",
		"Lick it and I'll know.",
	},
	["cls.priest.heal.w33.banter.009"] = {
		"Don't poke it. That's my best work.",
		"Admire it from a distance, please. Yes, even you.",
	},
	["cls.priest.heal.w33.banter.010"] = {
		"What a gift you have for being exactly where things land.",
		"Anyone can get hurt. You do it with style.",
	},
	["cls.priest.heal.w33.banter.011"] = {
		"Not a word, or everyone will want one.",
		"I work hard at being unbearable. Don't you dare tell anyone.",
	},
	["cls.priest.heal.w33.banter.012"] = {
		"I was gentle. A lapse, I promise you.",
		"That was my soft voice. You should hear the other one.",
	},
	["cls.priest.heal.w33.banter.013"] = {
		"I'd call you a mess, but messes stay where they are.",
		"Fence posts complain less. I'm only saying.",
	},
	["cls.priest.heal.w33.banter.014"] = {
		"Tell people a dragon did it. I won't contradict you.",
		"For the story: there were ten of them, and I was never here.",
	},
	["cls.priest.heal.w33.banter.015"] = {
		"You look less like an accident now.",
		"Less disaster, more anecdote.",
		"Better. I could almost introduce you to people.",
	},
	["cls.priest.heal.w33.banter.016"] = {
		"Have you considered being somewhere else?",
		"Next time something comes flying at you, let it pass. It's only manners.",
	},
	["cls.priest.heal.w33.banter.017"] = {
		"Careful. The paint's still wet.",
		"Fragile. Handle with care. That means you, too.",
	},
	["cls.priest.heal.w33.banter.018"] = {
		"My hands aren't shaking. I'm laughing.",
		"I'm not laughing at you. I'm laughing near you.",
	},
	["cls.priest.heal.w33.banter.019"] = {
		"Where doesn't it hurt? Start there, it's quicker.",
		"Show me where it hurts, not where it looks impressive.",
	},
	["cls.priest.heal.w33.banter.020"] = {
		"I could teach you to duck. It's a short lesson.",
		"Ducking is free, I hear.",
	},
	["cls.priest.heal.w33.banter.021"] = {
		"You're my favorite. I tell everyone that.",
		"Of all my patients, you're certainly one.",
		"You're in my top two. The other one listens.",
	},
	["cls.priest.heal.w33.banter.022"] = {
		"By the authority of nobody in particular: feel better.",
		"I hereby declare you presentable.",
	},
	["cls.priest.heal.w33.banter.023"] = {
		"I'd sign it, but you'd only brag.",
		"Look for my signature. It's the part that's done well.",
	},
	["cls.priest.heal.w33.banter.024"] = {
		"It could be worse. You could be singing.",
		"The good news: your looks are unchanged. The bad news: the same.",
	},
	["cls.priest.heal.w33.banter.025"] = {
		"Cheese sits still while it's being cured. Just an observation.",
		"Hams get cured too, and you never hear a word from them.",
		"No turnip ever gave me this trouble.",
	},
	["cls.priest.heal.w33.banter.026"] = {
		"There's a trick to not getting hurt. When I find it, I'll tell you.",
		"Advice? I only do repairs.",
	},
	["cls.priest.heal.w33.banter.027"] = {
		"Let me guess: it seemed like a good idea.",
		"No, don't explain. I'd rather imagine it.",
		"Was it at least funny?",
	},
	["cls.priest.heal.w33.banter.028"] = {
		"My prayers have seen things because of you.",
		"The prayer went. It had questions.",
		"Even the prayer raised an eyebrow.",
	},
	["cls.priest.heal.w33.banter.029"] = {
		"Stay. It works on dogs, and I have high hopes for you.",
		"What a good patient. I'd offer you a biscuit, but I ate it.",
		"Good. Now shake.",
	},
	["cls.priest.heal.w33.banter.030"] = {
		"Complaints in writing, please. I lose them faster that way.",
		"Grumble all you like. I count it as thanks.",
	},
	["cls.priest.heal.w33.banter.031"] = {
		"Looking after you is easy. It's looking away that's dangerous.",
		"It's like minding a cat on a shelf full of cups.",
	},
	["cls.priest.heal.w33.banter.032"] = {
		"I'm not worried. This is just my face.",
		"Worried? Me? I always mend with my teeth clenched.",
	},
	["cls.priest.heal.w33.banter.033"] = {
		"If you must break something, try a habit.",
		"Break a plate next time. Nobody asks me to mend plates.",
	},
	["cls.priest.heal.w33.banter.034"] = {
		"I asked for patience. I got patients.",
		"My patience is like you: every so often it needs repairs.",
	},
	["cls.priest.heal.w33.banter.035"] = {
		"All these years, and I still can't cure enthusiasm.",
		"Years of practice, and no prayer against bright ideas.",
	},
	["cls.priest.heal.w33.banter.036"] = {
		"When I say you look terrible, consider the source.",
		"I know what past mending looks like. I own a mirror. You're fine.",
		"You look worse than I do. Almost.",
	},
	["cls.priest.heal.w33.banter.037"] = {
		"If you find a loose finger, it's mine. I'd like it back.",
		"Something fell off. Don't worry, it was one of mine.",
	},
	["cls.priest.heal.w33.banter.038"] = {
		"I've tried the alternative. I don't recommend it.",
		"Being dead is mostly upkeep. Don't rush into it.",
	},
	["cls.priest.heal.w33.banter.039"] = {
		"Stop collecting them! Give a few back!",
		"You're supposed to hand those out, not keep them all!",
	},
	["cls.priest.heal.w33.banter.040"] = {
		"I said hit it, not hug it!",
		"Block with something that isn't you!",
		"It's the other one that's supposed to look like that!",
	},
	["cls.priest.heal.w33.banter.041"] = {
		"Lovely. Now do the part where it falls down.",
		"Fine show! I'd skip to the ending!",
	},
	["cls.priest.heal.w33.banter.042"] = {
		"That's my work it's hitting. Take offense!",
		"I just fixed that! Tell it from me!",
	},
	["cls.priest.heal.w33.banter.043"] = {
		"I saw that! Even your foe looked surprised!",
		"Very brave! Next time, try very quick!",
	},
	["cls.priest.heal.w33.banter.044"] = {
		"I'm behind you! Well behind! It's called wisdom!",
		"You take the front, I'll take the credit!",
	},
	["cls.priest.heal.w33.banter.045"] = {
		"Leave a little of yourself for later!",
		"Don't spend it all at once! I only just gave it to you!",
	},
	["cls.priest.heal.w33.banter.046"] = {
		"You're winning! Probably! Don't stop to check!",
		"It's going well! Don't ask me for whom!",
	},
	["cls.priest.heal.w33.banter.047"] = {
		"I'm running out of polite ways to say move!",
		"Left! Or right! Anywhere but there!",
	},
	["cls.priest.heal.w33.banter.048"] = {
		"Nod gravely. It makes people think it was difficult.",
		"Frown a little before saying it's fine. It adds value.",
	},
	["cls.priest.heal.w33.banter.049"] = {
		"The craft, in full: say something holy, then bite your tongue.",
		"The hard half is not saying I told you so.",
	},
	["cls.priest.heal.w33.banter.050"] = {
		"I could have kept snails. Snails know when to go indoors.",
		"Nobody who keeps snails ever has to shout: come back here.",
		"Snails. I could have had snails.",
	},
	["cls.priest.heal.w33.banter.051"] = {
		"I had a better joke ready. It'll keep until the next bruise.",
		"I'll put the lecture away. It ages well.",
		"Say nothing clever. Too late, I've thought of something.",
	},
	["cls.priest.heal.w33.banter.052"] = {
		"I smiled while I did it. With luck it passed for a twitch.",
		"If that smile gets mistaken for sweetness, I'm ruined.",
	},
	["cls.priest.heal.w33.banter.053"] = {
		"Teasing is the second half of the cure. The cheaper half.",
		"First the prayer, then the joke. The other way round, nobody forgives you.",
	},
	["cls.priest.heal.w33.banter.054"] = {
		"Some people collect spoons. Some collect this.",
		"As pastimes go, I'd have suggested fishing.",
		"Everyone needs a hobby. Not this one.",
	},
	["cls.priest.heal.w33.banter.055"] = {
		"Once I admit I care, the teasing is over. So I won't.",
		"Grumbling is just concern with its boots on.",
	},
	["cls.priest.heal.w33.banter.056"] = {
		"My prayers deserve a quieter audience.",
		"All that eloquence, and look what I spend it on.",
	},
	["cls.priest.heal.w33.banter.057"] = {
		"Every time I finish, something starts unfinishing.",
		"I put it right, that thing puts it wrong. It's almost a conversation.",
	},
	["cls.priest.heal.w33.banter.058"] = {
		"If that thing knew how I sulk over spoiled work, it would run.",
		"Such neat work, and that thing just leans on it. No manners.",
	},
	["cls.priest.heal.w33.banter.059"] = {
		"Shout something encouraging. No, not that.",
		"I could shout advice, but all that comes to mind is ouch.",
	},
	["cls.priest.heal.w33.banter.060"] = {
		"Some healers are soothing. I settle for punctual.",
		"There's a bedside manner, and then there's mine.",
	},
	["cls.priest.heal.w33.banter.061"] = {
		"Gratitude or indigestion? Hard to tell from here.",
		"I'll assume that's gratitude. It saves time.",
		"That was a thank-you. I've decided.",
	},
	["cls.priest.heal.w33.banter.062"] = {
		"Wolves never ask for a second opinion. I respect that in a wolf.",
		"The four-legged ones never explain my own craft to me.",
	},
	["cls.priest.heal.w33.banter.063"] = {
		"steps back, head tilted, like a painter deciding whether to sign.",
		"squints at the result and clicks {g:his|her} tongue at one corner of it.",
	},
	["cls.priest.heal.w33.banter.064"] = {
		"gives a small bow, as if a crowd had demanded it.",
		"lifts {g:his|her} chin and waits for a compliment, with patience.",
		"bows to the left, then to the right, in case of applause.",
	},
	["cls.priest.heal.w33.banter.065"] = {
		"wags a finger, thinks better of it, and wags it anyway.",
		"raises one eyebrow, and leaves the scolding to it.",
	},
	["cls.priest.heal.w33.banter.066"] = {
		"inspects the result with the air of someone buying a used cart.",
		"studies the work as a cook studies a stew, and seems to decide against more salt.",
	},
	["cls.priest.heal.w33.banter.067"] = {
		"dusts off {g:his|her} palms as if {g:he|she} had just moved a mountain.",
		"shakes out {g:his|her} fingers, as though the prayer had been terribly heavy.",
	},
	["cls.priest.heal.w33.banter.068"] = {
		"gives the work a satisfied nod, and its new owner a far less satisfied one.",
		"looks at the mending with approval, and at the one wearing it with much less.",
	},
	["cls.priest.heal.w33.banter.069"] = {
		"draws {g:himself|herself} up to deliver a lecture, and delivers a look.",
		"begins a sermon with one raised finger, and loses interest halfway.",
	},
	["cls.priest.heal.w33.banter.070"] = {
		"hums two notes, both of them smug.",
		"mutters something that sounds very much like a price.",
		"tuts twice, with feeling.",
	},
	["cls.priest.heal.w33.banter.071"] = {
		"makes a face at whatever did the damage, then a worse one at whoever allowed it.",
		"scowls toward the din, as if someone had walked across a clean floor.",
	},
	["cls.priest.heal.w33.banter.072"] = {
		"hides a grin behind {g:his|her} sleeve, not very quickly.",
		"keeps a perfectly straight face, with visible effort.",
	},
	["cls.priest.heal.w33.banter.073"] = {
		"puts on a healer's stern look, and wears it a little crooked.",
		"frowns for the sake of form, then forgets to go on frowning.",
		"tries to look stern, and nearly manages.",
	},
	["cls.priest.heal.w33.bedside.001"] = {
		"Off you go. I've run out of reasons to keep you.",
		"You can go. Try not to look so relieved.",
		"Go on, shoo. I'm finished fussing.",
	},
	["cls.priest.heal.w33.bedside.002"] = {
		"Did I say you could get up?",
		"I'll tell you when. This isn't when.",
	},
	["cls.priest.heal.w33.bedside.003"] = {
		"Does it feel strange? That's only the mending.",
		"Odd, isn't it? Odd is how it starts.",
	},
	["cls.priest.heal.w33.bedside.004"] = {
		"How many of me do you see? One's the right answer.",
		"If you see two of me, listen to the crosser one.",
	},
	["cls.priest.heal.w33.bedside.005"] = {
		"Stop bracing. The bad part already happened.",
		"You can unclench now. All of you.",
	},
	["cls.priest.heal.w33.bedside.006"] = {
		"You're allowed to say it hurt.",
		"There's no prize for not wincing. I'd have heard of it.",
		"Be brave some other time. With me, just say ouch.",
	},
	["cls.priest.heal.w33.bedside.007"] = {
		"If I go quiet, worry. Until then, don't.",
		"I'm behind you. Stop checking.",
	},
	["cls.priest.heal.w33.bedside.008"] = {
		"I've seen worse. It walked away.",
		"This? I like how this one ends.",
	},
	["cls.priest.heal.w33.bedside.009"] = {
		"What happened? The short version.",
		"So, what was the plan? I'm asking out of interest, not kindness.",
		"There was a plan, I suppose?",
	},
	["cls.priest.heal.w33.bedside.010"] = {
		"Trust me. Or pretend to, it works the same.",
		"You needn't believe in me. Only keep quiet and mend.",
	},
	["cls.priest.heal.w33.bedside.011"] = {
		"Whatever you're holding on to, you can let go now.",
		"Let go. I've got this end.",
	},
	["cls.priest.heal.w33.bedside.012"] = {
		"Go, before I find something else wrong.",
		"Quick, leave. I'm starting to look closer.",
	},
	["cls.priest.heal.w33.bedside.013"] = {
		"You have my leave to go, and my doubts to take along.",
		"Go where you must. I disapprove, for the record.",
	},
	["cls.priest.heal.w33.bedside.014"] = {
		"If it troubles you, come find me. If it doesn't, come anyway.",
		"Come and show me how it's healing. Bring gossip.",
	},
	["cls.priest.heal.w33.bedside.015"] = {
		"No need to explain. I heal, I don't pry.",
		"I won't ask how. You can keep that one.",
	},
	["cls.priest.heal.w33.bedside.016"] = {
		"Scowl all you want. It's working.",
		"Hate me later. It's doing you good now.",
	},
	["cls.priest.heal.w33.bedside.017"] = {
		"You wanted it gentle? You got it done.",
		"Poor manners, sound work. You can't have everything.",
	},
	["cls.priest.heal.w33.bedside.018"] = {
		"Limp if you need to. This is no parade.",
		"Nobody's watching how you walk. I am, but I'm nobody.",
	},
	["cls.priest.heal.w33.bedside.019"] = {
		"I saw that. So did everyone.",
		"Yes, I noticed. Do it differently, would you?",
	},
	["cls.priest.heal.w33.bedside.020"] = {
		"That's the last of what I'll ask of you. Go well.",
		"I've nothing more to tell you. Mend.",
	},
	["cls.priest.heal.w33.bedside.021"] = {
		"You've done your part. Now be bored for a bit.",
		"Waiting is the rest of the cure. I know. Dreadful.",
	},
	["cls.priest.heal.w33.bedside.022"] = {
		"Questions? No? That never happens.",
		"Ask me anything, except whether it was necessary.",
	},
	["cls.priest.heal.w33.bedside.023"] = {
		"Thank me by not needing me.",
		"Skip the thanks. Follow the instructions.",
	},
	["cls.priest.heal.w33.bedside.024"] = {
		"I'm not going anywhere until you say so.",
		"Want me to stay a little? You don't have to ask twice.",
	},
	["cls.priest.heal.w33.bedside.025"] = {
		"You may look now. I'd still rather you didn't.",
		"Have a look, if you must. No touching.",
	},
	["cls.priest.heal.w33.bedside.026"] = {
		"It's fine to be frightened afterward. Most people are.",
		"If you start shaking in a while, let it shake.",
	},
	["cls.priest.heal.w33.bedside.027"] = {
		"Complain. It tells me you're recovering.",
		"Grumbling already? Good sign.",
		"Louder. A quiet patient worries me.",
	},
	["cls.priest.heal.w33.bedside.028"] = {
		"I said it was nothing. I always say it's nothing.",
		"Nothing serious, I say, with a face I keep just for that.",
	},
	["cls.priest.heal.w33.bedside.029"] = {
		"Three instructions, and two will be forgotten. Put the one that matters last.",
		"Keep it to one order. Nobody remembers two.",
	},
	["cls.priest.heal.w33.bedside.030"] = {
		"Not one word of my advice will be followed. It was good advice, too.",
		"I gave orders. The air heard them, at least.",
		"Who listens to a healer once it stops hurting?",
	},
	["cls.priest.heal.w33.bedside.031"] = {
		"That came out harsh. Harsh gets remembered, though.",
		"Was I too sharp? Possibly. I'll be kind to the next one.",
	},
	["cls.priest.heal.w33.bedside.032"] = {
		"Never ask if they're all right. Everybody says yes.",
		"I'm fine, people say. It's the least useful sentence there is.",
	},
	["cls.priest.heal.w33.bedside.033"] = {
		"Don't lie about the pain. One lie, and nothing I say afterward will count.",
		"I'll say it stings if it stings. They can forgive a sting.",
	},
	["cls.priest.heal.w33.bedside.034"] = {
		"Look bored. Nobody panics at a bored healer.",
		"My face first, then the cure. If I look worried, I've two things to fix.",
	},
	["cls.priest.heal.w33.bedside.035"] = {
		"Should I have mentioned the stiffness? Let it be a surprise.",
		"I forgot to say it'll ache later. Well. It'll say so itself.",
	},
	["cls.priest.heal.w33.bedside.036"] = {
		"Soft with the loud ones, firm with the quiet ones. That's the whole of my manners.",
		"The one who jokes is the one to check twice.",
	},
	["cls.priest.heal.w33.bedside.037"] = {
		"I tried for soothing. It came out like a quartermaster's inventory.",
		"My soothing voice needs work. It sounds like a threat.",
	},
	["cls.priest.heal.w33.bedside.038"] = {
		"I say there, there. I mean what were you thinking.",
		"Out loud: well done. Inside: never do that to me twice.",
	},
	["cls.priest.heal.w33.bedside.039"] = {
		"Let go now. Hovering never healed anyone.",
		"That's all the advice I'm entitled to. The rest isn't mine to run.",
	},
	["cls.priest.heal.w33.bedside.040"] = {
		"I sounded so certain. Where do I get that voice?",
		"It'll be all right, I said. I'd like someone to say it to me in that tone.",
	},
	["cls.priest.heal.w33.bedside.041"] = {
		"starts on a long warning and trims it down to three words.",
		"opens {g:his|her} mouth for a lecture and shuts it after the first word.",
	},
	["cls.priest.heal.w33.bedside.042"] = {
		"crouches before speaking, so as not to give orders from above.",
		"bends closer and speaks low, for one listener only.",
	},
	["cls.priest.heal.w33.bedside.043"] = {
		"steps aside and waves an arm, as if opening a gate: free to go.",
		"makes a small shooing motion with both hands, and not an unkind one.",
	},
	["cls.priest.heal.w33.bedside.044"] = {
		"wags a finger, notices it, and puts the finger away.",
		"catches {g:himself|herself} scolding and turns it, badly, into a cough.",
	},
	["cls.priest.heal.w33.bedside.045"] = {
		"tilts {g:his|her} head: well? And waits, with plenty of patience to spare.",
		"asks a question with {g:his|her} eyebrows alone and waits for any sort of answer.",
	},
	["cls.priest.heal.w33.bedside.046"] = {
		"clicks {g:his|her} tongue, looks it over once more, and grudgingly nods.",
		"grunts. As bedside manner goes, it's one of the warmer grunts.",
	},
	["cls.priest.heal.w33.bedside.047"] = {
		"murmurs something that is half advice and half lullaby.",
		"keeps up a low, steady murmur of no importance, and that is the point of it.",
	},
	["cls.priest.heal.w33.bedside.048"] = {
		"asks three questions in a row and waits for none of the answers.",
		"asks if it hurts, presses, and asks a second time. The answers are compared.",
	},
	["cls.priest.heal.w33.bedside.049"] = {
		"puts on a stern look. It holds for nearly the whole sentence.",
		"gives the good news and the bad with the same straight face.",
		"says that will do, in the tone others save for high praise.",
	},
	["cls.priest.heal.w33.bid.001"] = {
		"Put some weight on it. More. There, it holds.",
		"Lean on it and tell me if it argues.",
	},
	["cls.priest.heal.w33.bid.002"] = {
		"It's going to itch. Leave it alone.",
		"Scratch that and I'll know.",
		"No picking at it. I mean it.",
	},
	["cls.priest.heal.w33.bid.003"] = {
		"Where does it still hurt? Point, don't be polite.",
		"Tell me what's left. The truth, not the brave version.",
	},
	["cls.priest.heal.w33.bid.004"] = {
		"Swear if it helps. I'm not listening.",
		"Curse as loud as you please. I collect the good ones.",
	},
	["cls.priest.heal.w33.bid.005"] = {
		"Walk first. Run when walking bores you.",
		"Small steps. The big ones aren't going anywhere.",
	},
	["cls.priest.heal.w33.bid.006"] = {
		"Stop apologizing. Getting hurt isn't rude.",
		"You owe me no excuses. Just an answer: does it pull?",
	},
	["cls.priest.heal.w33.bid.007"] = {
		"Don't help me. You're terrible at it.",
		"Let me do my half. Yours is doing nothing.",
		"Less helping, please. More lying there.",
	},
	["cls.priest.heal.w33.bid.008"] = {
		"Next time, call me sooner.",
		"Shout early. Shout while it still feels silly to shout.",
	},
	["cls.priest.heal.w33.bid.009"] = {
		"Don't wander off! My prayers have short legs.",
		"If I can't see you, I can't mend you. Simple as that.",
	},
	["cls.priest.heal.w33.bid.010"] = {
		"Tingling is fine. Numb, you call me.",
		"If it aches, let it ache. If it goes quiet all at once, come and find me.",
	},
	["cls.priest.heal.w33.bid.011"] = {
		"Loosen whatever's tight.",
		"Anything that pinches comes off or comes undone. Now, please.",
	},
	["cls.priest.heal.w33.bid.012"] = {
		"Somebody will tell you to put mud on it. Don't.",
		"No mud, no lard, no cousin's secret ointment. Are we clear?",
		"Everyone will have a remedy. Nod, and ignore them.",
	},
	["cls.priest.heal.w33.bid.013"] = {
		"Whoever told you to walk it off was wrong.",
		"Walking it off is how it gets worse. Who invented that?",
	},
	["cls.priest.heal.w33.bid.014"] = {
		"Back two paces. Count three. Then in.",
		"Give ground a little! It costs nothing.",
	},
	["cls.priest.heal.w33.bid.015"] = {
		"Don't chase it. Let it come to you.",
		"Let it do the walking!",
	},
	["cls.priest.heal.w33.bid.016"] = {
		"If it opens, press hard and call me. In that order.",
		"Press first, panic second.",
	},
	["cls.priest.heal.w33.bid.017"] = {
		"Do everything the lazy way for a while.",
		"Be useless for a bit. You have my permission.",
		"Let somebody else lift things.",
	},
	["cls.priest.heal.w33.bid.018"] = {
		"Keep talking to me. Anything. Soup, if you like.",
		"Tell me something dull. I'm in no hurry.",
	},
	["cls.priest.heal.w33.bid.019"] = {
		"Never argue with your healer. Healers remember.",
		"Save the objections. I work better without them.",
	},
	["cls.priest.heal.w33.bid.020"] = {
		"Think of what you did just before that. Now don't.",
		"Remember how it happened. Remember it next time, too.",
	},
	["cls.priest.heal.w33.bid.021"] = {
		"Does it pull when you turn? Turn, then.",
		"Twist a little. Other way. Any complaints?",
	},
	["cls.priest.heal.w33.bid.022"] = {
		"Hotter or colder? Either will do. Nothing at all won't.",
		"Do you feel that? Say yes or pull a face.",
	},
	["cls.priest.heal.w33.bid.023"] = {
		"Now say it back to me. What did I tell you?",
		"Repeat after me: slowly. Go on. Slowly.",
	},
	["cls.priest.heal.w33.bid.024"] = {
		"Slower. No, slower than that.",
		"That's fast. I asked for slow.",
	},
	["cls.priest.heal.w33.bid.025"] = {
		"One trouble, then the next. Which is the worst?",
		"Worst first. The rest can queue.",
	},
	["cls.priest.heal.w33.bid.026"] = {
		"Don't decide anything important for a while.",
		"Sign nothing, swear nothing, marry nobody until that settles.",
	},
	["cls.priest.heal.w33.bid.027"] = {
		"I'm asking nicely. I have another way of asking.",
		"That was the gentle voice. You'd not enjoy the other.",
	},
	["cls.priest.heal.w33.bid.028"] = {
		"When you start feeling invincible, sit down.",
		"In a while you'll feel splendid. Don't believe it.",
	},
	["cls.priest.heal.w33.bid.029"] = {
		"Hide a hurt from me and I'll only find it later, and crosser.",
		"Anything else? Think before you say no.",
		"Out with it. What aren't you telling me?",
	},
	["cls.priest.heal.w33.bid.030"] = {
		"Learn to fall. It'll save me a lot of prayers.",
		"Falling is a skill. Yours could use practice.",
	},
	["cls.priest.heal.w33.bid.031"] = {
		"Duck first. Courage after.",
		"Use your head for moving out of the way!",
	},
	["cls.priest.heal.w33.bid.032"] = {
		"Listen to me, not to that racket.",
		"My voice. Only my voice. Good, now push.",
		"Never mind the noise. Noise can't cut.",
	},
	["cls.priest.heal.w33.bid.033"] = {
		"You hold, I mend. No swapping.",
		"Stick to your half of this. Mine's going well.",
	},
	["cls.priest.heal.w33.bid.034"] = {
		"That buys you a little time. Spend it well.",
		"There, some room for mistakes. Don't use it all.",
	},
	["cls.priest.heal.w33.bid.035"] = {
		"Slow down. It's loud, but it isn't a race.",
		"Steady. Nobody wins this by hurrying.",
	},
	["cls.priest.heal.w33.bid.036"] = {
		"Guard up! Up. Thank you.",
		"Cover yourself! I've only so many words.",
	},
	["cls.priest.heal.w33.bid.037"] = {
		"If I say back, you come back. Agreed?",
		"When I shout, move. Ask why afterward.",
	},
	["cls.priest.heal.w33.bid.038"] = {
		"Find the position that hurts least, and stay in it.",
		"Lie however you like. There's no proper way.",
	},
	["cls.priest.heal.w33.bid.039"] = {
		"Keep it clean, keep it covered, keep it out of trouble.",
		"Watch out for dirt now. More than for blades.",
	},
	["cls.priest.heal.w33.bid.040"] = {
		"Eat something. Something that was once a vegetable.",
		"When did you last have a proper meal? That long?",
	},
	["cls.priest.heal.w33.bid.041"] = {
		"Let the words sink in. Don't push them.",
		"Don't fight it. It's on your side.",
	},
	["cls.priest.heal.w33.bid.042"] = {
		"Make a new mistake next time. I'm tired of this one.",
		"Vary it a little. I'd like to learn something too.",
	},
	["cls.priest.heal.w33.bid.043"] = {
		"Finish one thing before you start the next. This is the one thing.",
		"First you mend. Then the rest of the world.",
	},
	["cls.priest.heal.w33.bid.044"] = {
		"Pretend you're a rock. Rocks are excellent patients.",
		"Think like furniture for a moment.",
	},
	["cls.priest.heal.w33.bid.045"] = {
		"Say less. It's the tone that gets through.",
		"Half of it is in the voice. The other half I could say in any language.",
		"Low and slow, as if there were no hurry anywhere.",
	},
	["cls.priest.heal.w33.bid.046"] = {
		"How do you say be careful so that someone hears it?",
		"Be careful. The two most useless words I own, and I keep handing them out.",
	},
	["cls.priest.heal.w33.bid.047"] = {
		"Ask something silly. It gives the fright something to do.",
		"A foolish question is half a remedy. I've a whole stock of them.",
	},
	["cls.priest.heal.w33.bid.048"] = {
		"Give the order as if disobeying were impossible. Now and then it works.",
		"I have no authority whatsoever. The trick is never to mention it.",
	},
	["cls.priest.heal.w33.bid.049"] = {
		"The hardest thing to prescribe is nothing at all.",
		"Do nothing, I say, and you'd think I'd asked for a kingdom.",
		"Rest: free, harmless, and refused by everyone.",
	},
	["cls.priest.heal.w33.bid.050"] = {
		"Two legs or four, they all pretend not to hear the part about resting.",
		"I talk to everything I mend. Not everything answers. Some of it ought to.",
	},
	["cls.priest.heal.w33.bid.051"] = {
		"raises one finger: wait. The finger stays up for a good while.",
		"holds up a flat palm, as if stopping a cart, and only slowly lowers it.",
	},
	["cls.priest.heal.w33.bid.052"] = {
		"points at the ground, twice. It means sit, and it isn't a suggestion.",
		"says one word, down, and folds {g:his|her} arms to wait for it.",
	},
	["cls.priest.heal.w33.bid.053"] = {
		"counts off the instructions on {g:his|her} fingers, runs out of fingers, and starts over.",
		"lists what not to do. It's a long list, and getting longer.",
	},
	["cls.priest.heal.w33.bid.054"] = {
		"repeats the same instruction, word for word, a little slower.",
		"says it a third time, in exactly the same tone as the first.",
	},
	["cls.priest.heal.w33.bid.055"] = {
		"mimes sitting, then resting, then, very sternly, not running.",
		"acts out with two fingers how to walk for a while: slowly.",
	},
	["cls.priest.heal.w33.bid.056"] = {
		"shows with both hands how big a fuss is allowed: about so big.",
		"demonstrates the proper way to rest, with great conviction, for two whole seconds.",
		"beckons, stops, and beckons slower: like this, no faster.",
	},
	["cls.priest.heal.w33.bill.001"] = {
		"Bill later! Duck now!",
		"I charge by the bump, and business is good!",
	},
	["cls.priest.heal.w33.bill.002"] = {
		"My fee: hearing that I was right.",
		"Pay me in silence. A good long one.",
	},
	["cls.priest.heal.w33.bill.003"] = {
		"A bill? No. I was only going to mention it forever.",
		"You owe me nothing. I'll remind you of that at every meal.",
		"It's a gift. The kind one never stops mentioning.",
	},
	["cls.priest.heal.w33.bill.004"] = {
		"That's one ale, and I choose the ale.",
		"You owe me a drink. Something with a cork in it.",
		"One drink. Bring the good cups.",
	},
	["cls.priest.heal.w33.bill.005"] = {
		"Itemized: one prayer, two sighs, and a dirty look for free.",
		"One mending, one lecture. They're sold as a pair.",
	},
	["cls.priest.heal.w33.bill.006"] = {
		"I charge double for excuses.",
		"Excuses cost extra. Good ones, a little less.",
	},
	["cls.priest.heal.w33.bill.007"] = {
		"Two coppers say you'll be back. Please, ruin me.",
		"I'll bet you're back before I finish this sent... see?",
	},
	["cls.priest.heal.w33.bill.008"] = {
		"I'd bet on you. Not much. A button.",
		"I'd put good money on you. Somebody else's.",
		"The odds on you are poor. I'm in anyway.",
	},
	["cls.priest.heal.w33.bill.009"] = {
		"Promise me ten quiet minutes. Five? Two?",
		"Give me time to sit down. It's all I ask.",
		"Could you stay in one piece until I say otherwise?",
	},
	["cls.priest.heal.w33.bill.010"] = {
		"Treat it well for a week and it's yours to keep.",
		"It's on loan. I want it back without a scratch.",
	},
	["cls.priest.heal.w33.bill.011"] = {
		"I won't say how it happened if you won't say how long I laughed.",
		"Your secret's safe. Unless the audience is good.",
	},
	["cls.priest.heal.w33.bill.012"] = {
		"A trade: my prayer for your luck. Actually, keep your luck.",
		"I'd swap places with you, but I've seen your places.",
	},
	["cls.priest.heal.w33.bill.013"] = {
		"Half price if you smile.",
		"A smile gets a discount. A grunt gets a lecture.",
	},
	["cls.priest.heal.w33.bill.014"] = {
		"I accept apples, cheese, and sincere regret.",
		"You can pay in cheese. In songs, I'd rather you didn't.",
		"Pears, if you're out of apples.",
	},
	["cls.priest.heal.w33.bill.015"] = {
		"Deal: you get hurt less, I complain less. I know, I know.",
		"Cut down on trouble, and I'll cut down on lectures.",
	},
	["cls.priest.heal.w33.bill.016"] = {
		"I'd put it on your account, but I ran out of page.",
		"Your account? I use it to prop the door open.",
	},
	["cls.priest.heal.w33.bill.017"] = {
		"One day I'll ask you a favor. It will involve carrying things.",
		"I collect when you least expect it. Usually there's a wardrobe.",
	},
	["cls.priest.heal.w33.bill.018"] = {
		"Flattery is accepted. Start with my voice.",
		"Compliments go in this ear. The other one's closed.",
	},
	["cls.priest.heal.w33.bill.019"] = {
		"Hundreds of patients, and you're the one I'll complain about.",
		"After all these years, I can still be surprised. Thank you, I suppose.",
	},
	["cls.priest.heal.w33.bill.020"] = {
		"A count of twenty before the next mishap. Nineteen.",
		"How long will that last? I'd sooner bet on it than hope.",
	},
	["cls.priest.heal.w33.bill.021"] = {
		"What do I write on the bill? Assorted.",
		"If I sent bills, I'd need a mule to deliver them.",
		"Bill: see previous bill.",
	},
	["cls.priest.heal.w33.bill.022"] = {
		"One egg per mending, that's all I'd ask. Hens would fear me.",
		"Paid in eggs, I'd be rich, and very tired of eggs.",
	},
	["cls.priest.heal.w33.bill.023"] = {
		"I bet myself that wouldn't be needed. I owe me a copper.",
		"Betting on peace and quiet is how healers go broke.",
	},
	["cls.priest.heal.w33.bill.024"] = {
		"holds out an open palm as if for a coin, then waves the debt away.",
		"rubs thumb and forefinger together, hopefully, and leaves it there.",
	},
	["cls.priest.heal.w33.bill.025"] = {
		"holds up a finger for each item, and is soon short of fingers.",
		"writes a long sum on the air with one finger and underlines it twice.",
	},
	["cls.priest.heal.w33.bill.026"] = {
		"calls out a price that nobody can hear over the din.",
		"shouts something, half advice and half insult, and waves it on its way.",
	},
	["cls.priest.heal.w33.bill.027"] = {
		"draws a small tick in the air, as on a list, and then a question mark.",
		"pats an imaginary purse, and shakes {g:his|her} head at the weight of it.",
	},
	["cls.priest.heal.w33.enough.001"] = {
		"It'll do. I save the fine work for those who'd notice.",
		"Passable. Nobody's going to frame it.",
	},
	["cls.priest.heal.w33.enough.002"] = {
		"I can walk and I can complain. That's plenty.",
		"Good enough to walk on, good enough to argue with.",
	},
	["cls.priest.heal.w33.enough.003"] = {
		"presses two fingers where it hurt, considers, and lets the sleeve fall back over it.",
		"prods the place, weighs the answer, and pulls the sleeve down.",
	},
	["cls.priest.heal.w33.enough.004"] = {
		"That limp had nearly become my walk.",
		"I was starting to call that limp a walk.",
		"One more mile and that limp had a name.",
	},
	["cls.priest.heal.w33.enough.005"] = {
		"I put up with it for as long as I could pretend not to count.",
		"How long had I put up with that? Long enough to stop noticing the noise I made.",
	},
	["cls.priest.heal.w33.enough.006"] = {
		"Nobody asks a bridge to be handsome. They ask it to take the cart.",
		"If it takes the cart, it's a good bridge. Same with me.",
	},
	["cls.priest.heal.w33.enough.007"] = {
		"That'll hold until something better comes along.",
		"Good for now, and now is when I need it.",
	},
	["cls.priest.heal.w33.enough.008"] = {
		"I don't need to be pretty. I need to be here when it's over.",
		"Handsome later. Upright now.",
	},
	["cls.priest.heal.w33.enough.009"] = {
		"Whatever's left of it, I can carry.",
		"If any of it stayed behind, it can ride along.",
		"I'll keep the change.",
	},
	["cls.priest.heal.w33.enough.010"] = {
		"Some aches earn their keep. They tell me which side to lead with.",
		"I'd leave one ache in, given the choice. As a reminder.",
	},
	["cls.priest.heal.w33.enough.011"] = {
		"Nobody burns the whole woodpile to dry one sock.",
		"One wet sock, one log. Leave the woodpile be.",
	},
	["cls.priest.heal.w33.enough.012"] = {
		"Stop there. More would be vanity.",
		"Any further and it's decoration.",
		"No trimmings.",
	},
	["cls.priest.heal.w33.enough.013"] = {
		"straightens by degrees, like someone testing how much a shelf will take.",
		"adds {g:his|her} weight little by little, as one loads a doubtful shelf.",
	},
	["cls.priest.heal.w33.enough.014"] = {
		"When is it enough? When I can finish my own sentences.",
		"Enough is when I can think about something else.",
	},
	["cls.priest.heal.w33.enough.015"] = {
		"If there's a bruise, it can stay. Purple suits me.",
		"Bruises can stay. They match the belt.",
	},
	["cls.priest.heal.w33.enough.016"] = {
		"Some aches I can step over, like a dog in a doorway. Not that one.",
		"There are pains I can plan around. That one was doing the planning.",
	},
	["cls.priest.heal.w33.enough.017"] = {
		"nods once, as a cook nods at a sauce that won't get any better.",
		"gives it the nod a cook gives a passable sauce.",
	},
	["cls.priest.heal.w33.enough.018"] = {
		"That'll do! Now, where was I?",
		"Enough of that. You were saying?",
	},
	["cls.priest.heal.w33.enough.019"] = {
		"Part of me wants everything back as it was. The rest will take a working arm.",
		"As it was? Perhaps. Working? Yes.",
	},
	["cls.priest.heal.w33.enough.020"] = {
		"Half a bucket thrown now beats a full one thrown late.",
		"A bucket doesn't have to be full. It has to reach the fire.",
	},
	["cls.priest.heal.w33.enough.021"] = {
		"lets go of {g:his|her} own elbow finger by finger, as if the arm might change its mind.",
		"lets go of the arm slowly, and keeps an eye on it.",
	},
	["cls.priest.heal.w33.enough.022"] = {
		"A fence with one crooked post still keeps the goats in.",
		"One crooked post, and the goats stay put. Good fence.",
		"Straight enough for goats.",
	},
	["cls.priest.heal.w33.enough.023"] = {
		"Crooked, but it's mine and it moves.",
		"It moves. I'm not asking it to dance.",
		"No dancing. Walking, perhaps.",
	},
	["cls.priest.heal.w33.enough.024"] = {
		"Cut around the soft part and keep the apple. It works on people too.",
		"Nobody throws out an apple for one bruise.",
	},
	["cls.priest.heal.w33.enough.025"] = {
		"For more than this I'd have to lie flat.",
		"Better than this takes sitting still. So, no.",
	},
	["cls.priest.heal.w33.enough.026"] = {
		"I wanted it perfect, quick and free. I got a shoulder that turns.",
		"Perfect, quick, free: nobody gets all three.",
		"The shoulder turns. I withdraw my other demands.",
	},
	["cls.priest.heal.w33.enough.027"] = {
		"rolls one shoulder, then the other, compares the two, and accepts the difference.",
		"compares left shoulder with right and lets the matter drop.",
	},
	["cls.priest.heal.w33.enough.028"] = {
		"Can it do the next thing? Then I've no more questions for it.",
		"This body is fit for the next thing. I won't ask about the one after.",
	},
	["cls.priest.heal.w33.enough.029"] = {
		"Creaks, therefore works.",
		"It creaks. Creaking things last.",
	},
	["cls.priest.heal.w33.enough.030"] = {
		"Two good legs. Some have worn crowns with less.",
		"Legs, two. Arms, two. I'm rich.",
	},
	["cls.priest.heal.w33.enough.031"] = {
		"tries one step, then a second, and doesn't bother with a third.",
		"takes two trial steps and seems to need no further proof.",
	},
	["cls.priest.heal.w33.enough.032"] = {
		"Don't polish it. It works.",
		"It works. Hands off, and I mean mine.",
	},
	["cls.priest.heal.w33.enough.033"] = {
		"Give it a mile, like new boots.",
		"A mended shoulder sits like a new boot: give it a mile before you curse it.",
	},
	["cls.priest.heal.w33.enough.034"] = {
		"tugs {g:his|her} belt straight, tests it with a thumb, and leaves the rest as it is.",
		"puts the belt straight and lets the rest stay crooked.",
	},
	["cls.priest.heal.w33.enough.035"] = {
		"squints like a mason judging whether the wall wants one more row.",
		"eyes the result with a mason's squint.",
	},
	["cls.priest.heal.w33.enough.036"] = {
		"reaches for the sore place a second time, stops halfway, and finds the hand something better to do.",
		"starts to check it twice, and lets once be enough.",
	},
	["cls.priest.heal.w33.enough.037"] = {
		"wiggles every finger in turn and arrives at the expected number.",
		"shakes out one hand, then the other: a matching pair, near enough.",
	},
	["cls.priest.heal.w33.enough.038"] = {
		"pats {g:his|her} own shoulder twice, the way one pats a mule that has agreed to go on.",
		"thanks the shoulder with a pat fit for a mule.",
	},
	["cls.priest.heal.w33.flesh.001"] = {
		"It itches. I have never been so pleased to itch.",
		"The itch has started. Something is moving, then.",
		"Itching already. Don't scratch.",
	},
	["cls.priest.heal.w33.flesh.002"] = {
		"scratches all around the mended spot, never quite on it.",
		"lifts a fingernail toward the itch, and hides that hand behind {g:his|her} back.",
	},
	["cls.priest.heal.w33.flesh.003"] = {
		"Ow. Ow. Oh. That's better.",
		"Ow! No, carry on. That's it working.",
		"Ow. Fine. Ow. Fine.",
	},
	["cls.priest.heal.w33.flesh.004"] = {
		"It pulls, like a shirt buttoned one hole wrong.",
		"Everything under the skin has moved a finger to the left.",
	},
	["cls.priest.heal.w33.flesh.005"] = {
		"It was in the ribs a moment ago. Now it's in the hip. Where is it going?",
		"The ache has packed up and moved two ribs down.",
	},
	["cls.priest.heal.w33.flesh.006"] = {
		"All this time I was nursing the wrong spot. It's a palm's width lower.",
		"Wrong spot. Lower. That one.",
	},
	["cls.priest.heal.w33.flesh.007"] = {
		"A tooth aches, now that the rest has gone quiet. It was waiting its turn.",
		"And now the tooth. Of course, the tooth.",
	},
	["cls.priest.heal.w33.flesh.008"] = {
		"runs {g:his|her} tongue along {g:his|her} teeth, counting, and seems content with the total.",
		"pushes at a loose tooth with the tongue. It pushes back.",
	},
	["cls.priest.heal.w33.flesh.009"] = {
		"Teeth: all present. One of them is offended.",
		"No hard crusts for a while, thank you.",
	},
	["cls.priest.heal.w33.flesh.010"] = {
		"First it goes numb. Then it remembers whose it is.",
		"Numb, then prickling, then far too awake.",
	},
	["cls.priest.heal.w33.flesh.011"] = {
		"Pins and needles, all the way down to the heel. Ugh.",
		"My foot's asleep. Of all the times.",
	},
	["cls.priest.heal.w33.flesh.012"] = {
		"Two ribs are having words with each other, and I'm between them.",
		"Something in my ribs just clicked. Was that good?",
		"Click. A good click or a bad click?",
	},
	["cls.priest.heal.w33.flesh.013"] = {
		"Did anyone else hear that? That was my shoulder.",
		"That crack was me. It's fine. I think.",
	},
	["cls.priest.heal.w33.flesh.014"] = {
		"It leaves a small dent. I'll know where to find it.",
		"The hurt goes, and leaves its outline behind.",
		"Gone, except for the edges.",
	},
	["cls.priest.heal.w33.flesh.015"] = {
		"presses the mended place with a thumb, winces, and presses once more to be sure.",
		"pokes at the sore spot. Then pokes it harder.",
	},
	["cls.priest.heal.w33.flesh.016"] = {
		"New skin. It feels every fold of the sleeve.",
		"This skin knows nothing of the world. It minds even the cloth.",
		"New skin. Everything is news to it.",
	},
	["cls.priest.heal.w33.flesh.017"] = {
		"lifts the sleeve away from the tender place and lets it hang loose.",
		"rolls one sleeve up past the elbow, clear of the skin that smarts.",
	},
	["cls.priest.heal.w33.flesh.018"] = {
		"Why does my knee tingle, when it's the arm I mended?",
		"I mend the arm and the knee answers. Who drew this map?",
	},
	["cls.priest.heal.w33.flesh.019"] = {
		"I have a muscle there? I have a muscle there.",
		"There's a muscle under the shoulder blade I'd never been introduced to.",
		"So that's what a shoulder blade is for.",
	},
	["cls.priest.heal.w33.flesh.020"] = {
		"Found it. That's the spot. Nobody touch it.",
		"That's the place. With some chalk I'd draw a circle round it.",
	},
	["cls.priest.heal.w33.flesh.021"] = {
		"That will go purple, then green, then the yellow of old paper.",
		"Purple soon, then green. I'm a painter's rag.",
	},
	["cls.priest.heal.w33.flesh.022"] = {
		"The swelling leaves like a crowd after a speech: grumbling.",
		"Less swollen. I have knuckles after all.",
	},
	["cls.priest.heal.w33.flesh.023"] = {
		"Ha! I can feel my fingers!",
		"My arm's back! Did you miss it?",
	},
	["cls.priest.heal.w33.flesh.024"] = {
		"That leg was useful. I've taken it back.",
		"Hands off! That rib was in use!",
	},
	["cls.priest.heal.w33.flesh.025"] = {
		"It burns going in. I count the bones it passes.",
		"Every wound hurts me twice: when it opens, and when it heals.",
		"So that's where a nerve still lives.",
	},
	["cls.priest.heal.w33.flesh.026"] = {
		"The cure stings more than the cut did. As ever.",
		"Smoke? That's only me, mending.",
	},
	["cls.priest.heal.w33.flesh.027"] = {
		"goes rigid, jaw locked, as the mending burns its way in.",
		"holds the cloth away from {g:his|her} smoking skin, and waits.",
	},
	["cls.priest.heal.w33.flesh.028"] = {
		"The flesh closes over places I thought I had finished with.",
		"Dead flesh, and it still learns. Stubborn thing.",
	},
	["cls.priest.heal.w33.flesh.029"] = {
		"Is that finger mine? It is now.",
		"Look down, would you? Am I missing a finger?",
	},
	["cls.priest.heal.w33.flesh.030"] = {
		"A deep breath goes to the bottom and finds nothing sharp there.",
		"I can breathe in past the count of four.",
	},
	["cls.priest.heal.w33.flesh.031"] = {
		"Breathing in: fine. Breathing out: fine. Laughing: don't.",
		"Nobody be funny. My ribs can't take it.",
	},
	["cls.priest.heal.w33.flesh.032"] = {
		"takes a careful breath, stops halfway, and dares the other half.",
		"breathes in by inches, like someone entering cold water.",
	},
	["cls.priest.heal.w33.flesh.033"] = {
		"My pulse has moved into the wound and is knocking from inside.",
		"The wound has its own heartbeat. It's slowing.",
	},
	["cls.priest.heal.w33.flesh.034"] = {
		"Give me a moment. My heart's in my ear.",
		"That's my own pulse, and it's off the beat.",
	},
	["cls.priest.heal.w33.flesh.035"] = {
		"Why does mending make me hungry?",
		"The flesh closes and the stomach opens. Every time.",
	},
	["cls.priest.heal.w33.flesh.036"] = {
		"shivers once, from the neck down, as the mending settles.",
		"rubs the gooseflesh from both arms.",
	},
	["cls.priest.heal.w33.flesh.037"] = {
		"This scar will pucker, like a mouth about to object.",
		"A scar shaped like a comma. To be continued, then.",
	},
	["cls.priest.heal.w33.flesh.038"] = {
		"compares two scars on the same forearm, and seems to prefer the older.",
		"runs a thumb along the fresh scar, as if to smooth it flat.",
	},
	["cls.priest.heal.w33.flesh.039"] = {
		"My hand went to the place before I knew it hurt.",
		"The hand knew first. The head is only now catching up.",
		"How long has my hand been there?",
	},
	["cls.priest.heal.w33.flesh.040"] = {
		"Mending tastes of iron. Why does it always taste of iron?",
		"Copper on the tongue. It took, then.",
	},
	["cls.priest.heal.w33.flesh.041"] = {
		"The ringing thins out, and behind it there's the world.",
		"One ear is back. The other is thinking it over.",
	},
	["cls.priest.heal.w33.flesh.042"] = {
		"What? Say it on this side.",
		"Louder, please. That ear's still mending.",
	},
	["cls.priest.heal.w33.flesh.043"] = {
		"Two of everything. One of everything. Good, one.",
		"The edges of things have stopped wandering about.",
	},
	["cls.priest.heal.w33.flesh.044"] = {
		"covers one eye, then the other, and compares.",
		"blinks hard, counts {g:his|her} own fingers, and nods.",
	},
	["cls.priest.heal.w33.flesh.045"] = {
		"It hurts less when I stop asking it.",
		"Leave it alone and it forgets.",
		"Don't think about the knee. The knee. Blast.",
	},
	["cls.priest.heal.w33.flesh.046"] = {
		"How, exactly? Not sharp, not deep. A nail coming up through a boot.",
		"Where? Here. How? Like a pebble in a shoe, only in the hip.",
	},
	["cls.priest.heal.w33.flesh.047"] = {
		"Pain is a poor witness. All it ever says is here, here, here.",
		"Here, it says. Here. Yes, I heard you.",
	},
	["cls.priest.heal.w33.flesh.048"] = {
		"The edges are looking for each other.",
		"The two sides of the cut are shaking hands.",
		"It's closing from one end, like a purse.",
	},
	["cls.priest.heal.w33.flesh.049"] = {
		"watches the skin draw together with the interest of someone watching ants.",
		"leans in to see it close, face almost touching.",
	},
	["cls.priest.heal.w33.flesh.050"] = {
		"That is disgusting. And fascinating. Mostly disgusting.",
		"Don't watch it closing. I just did.",
	},
	["cls.priest.heal.w33.flesh.051"] = {
		"Whose elbow is this bony? Mine, it turns out.",
		"What a sharp elbow. I've been going about armed.",
	},
	["cls.priest.heal.w33.flesh.052"] = {
		"The body had already begun by itself. I only hurried it along.",
		"It was closing anyway. I gave it a push.",
	},
	["cls.priest.heal.w33.flesh.053"] = {
		"I hold my ribs like a cracked cup, and never notice doing it.",
		"Hands off the ribs. You're no cracked cup.",
	},
	["cls.priest.heal.w33.flesh.054"] = {
		"discovers one arm still wrapped around {g:his|her} middle, and lets it go.",
		"unfolds an arm from {g:his|her} own side, with the air of not knowing who put it there.",
	},
	["cls.priest.heal.w33.flesh.055"] = {
		"I can unclench now. Teeth. Hands. Toes, even.",
		"When did I clench all that?",
	},
	["cls.priest.heal.w33.flesh.056"] = {
		"Not that side! I've only just done that side!",
		"Try the left. The right is still wet paint.",
	},
	["cls.priest.heal.w33.flesh.057"] = {
		"keeps the mended side turned away from the enemy.",
		"tucks one arm tight against {g:his|her} side and faces the foe at a slant.",
	},
	["cls.priest.heal.w33.flesh.058"] = {
		"It hardly hurts. It's waiting for me to stop.",
		"I'll feel this when I stand still. So, keep moving.",
	},
	["cls.priest.heal.w33.flesh.059"] = {
		"A body is mostly parts you haven't noticed.",
		"I'd forgotten my left heel existed. It has reminded me.",
	},
	["cls.priest.heal.w33.flesh.060"] = {
		"The small toe. All that fuss, and it's the small toe.",
		"Of all the places. The toe.",
	},
	["cls.priest.heal.w33.flesh.061"] = {
		"The mended part is stiff with me, like a guest at table.",
		"Hello, skin. You're new.",
	},
	["cls.priest.heal.w33.flesh.062"] = {
		"flinches from {g:his|her} own fingertips, and glares at them.",
		"reaches for the sore place, stops short, and goes around it.",
	},
	["cls.priest.heal.w33.flesh.063"] = {
		"What cold fingers. I do apologize to myself.",
		"Cold hands! Whose are... oh.",
	},
	["cls.priest.heal.w33.flesh.064"] = {
		"It's the skin that complains. The bone says nothing, and I trust the bone.",
		"The bone is quiet. Good. Bones don't exaggerate.",
	},
	["cls.priest.heal.w33.flesh.065"] = {
		"The loud one has gone quiet. Now I hear the small ones behind it.",
		"The big ache's gone silent. Hello, little ones.",
	},
	["cls.priest.heal.w33.flesh.066"] = {
		"The body forgives faster than I do.",
		"The leg has forgiven already. I haven't.",
	},
	["cls.priest.heal.w33.giving.001"] = {
		"It isn't goodness. I just can't stand to watch.",
		"Some people can see a hurt and walk by. I'd love to know how.",
		"Looking away? I've tried. Didn't take.",
	},
	["cls.priest.heal.w33.giving.002"] = {
		"I'm not waiting for a thank-you. I'm just standing here.",
		"If no thanks come I'll notice, and then be cross with myself for noticing.",
	},
	["cls.priest.heal.w33.giving.003"] = {
		"Thanks make me study my boots.",
		"When somebody thanks me, I never know what to do with my arms.",
		"Thank me and I turn into a plank.",
	},
	["cls.priest.heal.w33.giving.004"] = {
		"How many does that make? Don't. Leave it.",
		"No tally. The moment I keep one, I'll start expecting something.",
		"Numbers are for tax collectors.",
	},
	["cls.priest.heal.w33.giving.005"] = {
		"Being needed is pleasant. That's how they catch you.",
		"Someone's in trouble and off I trot, like a dog to a whistle.",
	},
	["cls.priest.heal.w33.giving.006"] = {
		"One of these days I'll learn to say no.",
		"I should set a limit. Then I should find someone to enforce it.",
		"I'll practice refusing on something small. A biscuit, perhaps.",
	},
	["cls.priest.heal.w33.giving.007"] = {
		"Great feelings? I was wondering where I'd left my bag.",
		"Halfway through the good deed I remembered an unlaced boot.",
	},
	["cls.priest.heal.w33.giving.008"] = {
		"Neat job. I'm allowed to think so, quietly.",
		"Good work, that. I'd love one person who knew enough to say it.",
		"Tidy. Very tidy. Enough of that.",
	},
	["cls.priest.heal.w33.giving.009"] = {
		"Careful. That was almost smugness.",
		"I can feel myself looking pleased. Put it away.",
	},
	["cls.priest.heal.w33.giving.010"] = {
		"Nobody asks my name. I rather like that.",
		"Half the people I've helped couldn't pick me out of a crowd. Good.",
	},
	["cls.priest.heal.w33.giving.011"] = {
		"Given in a bad mood. It worked anyway.",
		"A grudging prayer does as well as a sweet one. Don't tell the sweet ones.",
		"I grumbled the whole way through.",
	},
	["cls.priest.heal.w33.giving.012"] = {
		"No time for reasons. Give.",
		"Why am I doing this? Ask me when it's over.",
		"Doubts later. Form a line.",
	},
	["cls.priest.heal.w33.giving.013"] = {
		"First thought: me. Second thought: oh, very well.",
		"It could have gone to me. I did think of it, which isn't pretty.",
	},
	["cls.priest.heal.w33.giving.014"] = {
		"Off goes my good work, on somebody else's legs.",
		"I'd like to hang a little sign on it: careful, that took effort.",
	},
	["cls.priest.heal.w33.giving.015"] = {
		"Given is given. I don't choose how it's spent.",
		"They may go and do something foolish with it. I can't hold the reins as well.",
	},
	["cls.priest.heal.w33.giving.016"] = {
		"Like lending a good cloak. I know I won't see it come home.",
		"A loan with no date. A gift, I suppose.",
	},
	["cls.priest.heal.w33.giving.017"] = {
		"Years ago I wanted thanks. Then pay. Now a chair would do.",
		"With the years the wish list gets short. A chair. A door that shuts.",
	},
	["cls.priest.heal.w33.giving.018"] = {
		"Charity makes me hungry. No creed warns you.",
		"After that I could eat a whole wheel of cheese. With the rind.",
	},
	["cls.priest.heal.w33.giving.019"] = {
		"Dead, and still looking after people. So much for retiring.",
		"The dead are supposed to lie quiet. Look at me, fussing.",
	},
	["cls.priest.heal.w33.giving.020"] = {
		"Cheap? Let them think it was cheap.",
		"Nobody asks the healer how it's going. I'd only say fine.",
	},
	["cls.priest.heal.w33.giving.021"] = {
		"waves away thanks that nobody has offered yet.",
		"lifts a palm to stop a thank-you, whether or not one was coming.",
	},
	["cls.priest.heal.w33.giving.022"] = {
		"starts counting on {g:his|her} fingers, then folds them shut.",
		"opens a hand to keep count of something, and makes a fist of it.",
	},
	["cls.priest.heal.w33.giving.023"] = {
		"looks into an empty palm as though the change were short.",
		"turns up a palm, finds nothing in it, and seems to have expected that.",
	},
	["cls.priest.heal.w33.giving.024"] = {
		"gives the nod a mason gives a finished wall.",
		"looks over the work like a mason in front of a wall, and adds nothing.",
	},
	["cls.priest.heal.w33.giving.025"] = {
		"steps back, so as not to be thanked at close range.",
		"finds something to study in the distance until any danger of thanks has passed.",
	},
	["cls.priest.heal.w33.giving.026"] = {
		"gives without looking, already turning toward the next trouble.",
		"hands out the prayer like bread in a siege: no time to see who's eating.",
	},
	["cls.priest.heal.w33.giving.027"] = {
		"smiles at nobody, notices, and stops.",
		"allows {g:himself|herself} half a smile and puts the other half away.",
	},
	["cls.priest.heal.w33.giving.028"] = {
		"pushes both sleeves back up. There is always somebody.",
		"rolls up a sleeve that had slipped, as if there were more of the job to come.",
	},
	["cls.priest.heal.w33.giving.029"] = {
		"hums two notes, no more, like someone back from an errand.",
		"goes quiet, in the manner of someone who has put down a full tray.",
	},
	["cls.priest.heal.w33.giving.030"] = {
		"looks away first, as if caught giving.",
		"glances across, then elsewhere, as one does when a present is being opened.",
	},
	["cls.priest.heal.w33.giving.031"] = {
		"shrugs, as though it had only been lying about.",
		"makes a small gesture: have it, it was in the way.",
		"flaps a hand: it was nothing much.",
	},
	["cls.priest.heal.w33.giving.032"] = {
		"shares it out like the last loaf, with the crowd looking on.",
		"keeps one arm tucked close, saving a little for whoever calls next.",
	},
	["cls.priest.heal.w33.giving.033"] = {
		"bows very slightly, to the work rather than to anyone.",
		"dips {g:his|her} chin once, like a clerk closing a small account.",
	},
	["cls.priest.heal.w33.giving.034"] = {
		"You owe me nothing. Don't go inventing a debt.",
		"No debt. I'd only lose the paper.",
	},
	["cls.priest.heal.w33.giving.035"] = {
		"Save your thanks. I never know what to say back.",
		"Thank me later. Or don't. I'll manage.",
	},
	["cls.priest.heal.w33.giving.036"] = {
		"Keep it. I wasn't using it.",
		"That was mine, and now it's yours. Funny arrangement.",
		"Have it. I've no shelf for it.",
	},
	["cls.priest.heal.w33.giving.037"] = {
		"Tell them it was a tall stranger. I've always wanted to be tall.",
		"No need to mention me. If you must, get the name right.",
	},
	["cls.priest.heal.w33.giving.038"] = {
		"Nothing personal. I do this to everyone.",
		"I'd have done it for anybody. Try not to be offended.",
	},
	["cls.priest.heal.w33.giving.039"] = {
		"Don't pay me back. Surprise somebody else with it.",
		"Even? Who wants to be even? Help the next one you find.",
	},
	["cls.priest.heal.w33.giving.040"] = {
		"Kind, me? Don't spread it. There'll be a line.",
		"I'm not kind. I'm nearby.",
	},
	["cls.priest.heal.w33.giving.041"] = {
		"How many is that? I refuse to know.",
		"I'm not counting. These fingers are up for another reason.",
	},
	["cls.priest.heal.w33.giving.042"] = {
		"Don't apologize. This is what I'm for.",
		"Keep your sorry. I've nowhere to put it.",
	},
	["cls.priest.heal.w33.giving.043"] = {
		"Next time, ask. I don't mind being asked.",
		"You're allowed to call me, you know. I do come.",
	},
	["cls.priest.heal.w33.giving.044"] = {
		"Yours! Don't thank me, use it!",
		"Take it! I'll worry about me later!",
	},
	["cls.priest.heal.w33.giving.045"] = {
		"Somebody has to like this work. I'm told it's me.",
		"Yes, I chose this. Yes, with a clear head.",
	},
	["cls.priest.heal.w33.giving.046"] = {
		"No applause. Well. A little.",
		"I'll be over here, being modest.",
	},
	["cls.priest.heal.w33.giving.047"] = {
		"No use keeping it in a jar.",
		"That's what it's for. It doesn't improve in a cupboard.",
	},
	["cls.priest.heal.w33.grumble.001"] = {
		"Ow. No, go on. Ow. I said go on.",
		"I'm not complaining. I'm narrating.",
		"Ouch. That's my whole report.",
	},
	["cls.priest.heal.w33.grumble.002"] = {
		"The skin closes. The sleeve, of course, doesn't.",
		"A prayer for elbows, and nothing at all for sleeves. Who planned this?",
		"This sleeve is past praying for.",
	},
	["cls.priest.heal.w33.grumble.003"] = {
		"I'd never let anyone else get away with this much whining.",
		"So much fuss for one rib. Anyone else, I'd have told to stop by now.",
	},
	["cls.priest.heal.w33.grumble.004"] = {
		"That noise was the boots.",
		"Nobody heard a squeak. Nobody. Thank you.",
		"I did not yelp. I prayed, suddenly and very high.",
	},
	["cls.priest.heal.w33.grumble.005"] = {
		"And a button gone. That I can't pray back.",
		"The rib will forgive me. The button is lost for good.",
	},
	["cls.priest.heal.w33.grumble.006"] = {
		"If I'd paid for this, I'd ask for a chair at least.",
		"No chair, no soup, no kind word. What sort of care is this?",
	},
	["cls.priest.heal.w33.grumble.007"] = {
		"Stupid elbow. Not you, the other one.",
		"Two knees and one head. Somebody was cutting corners.",
	},
	["cls.priest.heal.w33.grumble.008"] = {
		"Do you mind? I'm being difficult with my healer.",
		"One complaint at a time! The shoulder was first.",
	},
	["cls.priest.heal.w33.grumble.009"] = {
		"That was my good sleeve!",
		"Aim for the old boots next time, would you?",
	},
	["cls.priest.heal.w33.grumble.010"] = {
		"This bruise is bigger than my whole plan was.",
		"That one deserves a name. Something pompous.",
		"As bruises go, I'm almost proud.",
	},
	["cls.priest.heal.w33.grumble.011"] = {
		"Oh good, the toe as well. The toe always wants to join in.",
		"No one asked the toe.",
	},
	["cls.priest.heal.w33.grumble.012"] = {
		"tugs a torn sleeve over {g:his|her} elbow, as if nobody would notice the sleeve.",
		"holds up a ruined cuff and gives it a short, respectful silence.",
	},
	["cls.priest.heal.w33.grumble.013"] = {
		"waves away advice that nobody has offered.",
		"opens {g:his|her} mouth to complain, finds no one to blame but {g:himself|herself}, and closes it.",
	},
	["cls.priest.heal.w33.grumble.014"] = {
		"My back has opinions. Long ones.",
		"The knee blames the hip, and the hip blames me.",
	},
	["cls.priest.heal.w33.grumble.015"] = {
		"Whoever invented ribs made far too many.",
		"Ribs. So many of them, and not one with any sense.",
	},
	["cls.priest.heal.w33.grumble.016"] = {
		"pretends to be examining a boot until the sting passes.",
		"hums loudly over the sore part, as though that ever fooled anyone.",
	},
	["cls.priest.heal.w33.grumble.017"] = {
		"Left foot, I'm very disappointed in you.",
		"To whichever leg started this: I know it was you.",
	},
	["cls.priest.heal.w33.grumble.018"] = {
		"I'll be insufferable about this for a while.",
		"I intend to mention this shoulder at every opportunity.",
	},
	["cls.priest.heal.w33.grumble.019"] = {
		"I'm sulking. I'm allowed; I checked with the healer.",
		"Now for a long, well-deserved sulk.",
	},
	["cls.priest.heal.w33.grumble.020"] = {
		"I heard that rib. I'm choosing to ignore that rib.",
		"Rib, you've had your say.",
	},
	["cls.priest.heal.w33.grumble.021"] = {
		"I'd like it known that I objected.",
		"That was uncalled for! Effective, but uncalled for.",
	},
	["cls.priest.heal.w33.grumble.022"] = {
		"finds time, in the middle of everything, to look deeply offended.",
		"shakes a limp cuff at the foe like a piece of evidence.",
	},
	["cls.priest.heal.w33.grumble.023"] = {
		"Itchy, crooked and ungrateful. The arm, I mean.",
		"The arm works. It's only being spiteful.",
	},
	["cls.priest.heal.w33.grumble.024"] = {
		"Cold fingers! Whose are these? Ah. Mine.",
		"Could the healer warm those fingers first? No? Charming.",
	},
	["cls.priest.heal.w33.grumble.025"] = {
		"I've had gentler treatment from a flight of stairs.",
		"Careful! That's me you're working on.",
	},
	["cls.priest.heal.w33.grumble.026"] = {
		"The boots are fine. Naturally. I hate these boots.",
		"Everything I like gets torn. The ugly belt will last forever.",
	},
	["cls.priest.heal.w33.grumble.027"] = {
		"It's fine. It's fine. Is it supposed to click?",
		"That click is new.",
		"Nobody told me shoulders came with sound.",
	},
	["cls.priest.heal.w33.grumble.028"] = {
		"Was that so hard? Yes, thank you for asking.",
		"Was it worth all that fuss? I stand by the fuss.",
	},
	["cls.priest.heal.w33.grumble.029"] = {
		"Not that shoulder! I'd only just talked it round.",
		"I just fixed that! Have you no respect for work?",
	},
	["cls.priest.heal.w33.grumble.030"] = {
		"Make a note: complain later, at length.",
		"Whine later. Duck now.",
	},
	["cls.priest.heal.w33.grumble.031"] = {
		"A hole in the sleeve, and of course it's the side that shows.",
		"Call it a summer sleeve.",
		"This tear adds character. To the sleeve, I mean.",
	},
	["cls.priest.heal.w33.grumble.032"] = {
		"I'd complain to whoever looks after this body, but I fear it's me.",
		"Who's been looking after this body? Nobody, clearly.",
	},
	["cls.priest.heal.w33.grumble.033"] = {
		"That's better. Now the stomach has questions.",
		"Sore and hungry. I've only got a prayer for one of them.",
	},
	["cls.priest.heal.w33.grumble.034"] = {
		"Dead, and the thing still stings. Typical.",
		"I died once already. You'd think that would settle the aches.",
	},
	["cls.priest.heal.w33.grumble.035"] = {
		"The mending stings worse than the damage. Someone must have found that funny.",
		"Spare parts. I keep asking for spare parts.",
	},
	["cls.priest.heal.w33.grumble.036"] = {
		"Sorry, ribs. That was my idea.",
		"I owe this shoulder an apology and a quiet week.",
	},
	["cls.priest.heal.w33.grumble.037"] = {
		"keeps up a low, steady grumbling, like a kettle with a grievance.",
		"holds a brief argument with {g:his|her} ankle and appears to lose.",
	},
	["cls.priest.heal.w33.grumble.038"] = {
		"Did I ask for comments? Body, be quiet.",
		"Quiet, down there. Yes, the ankle.",
	},
	["cls.priest.heal.w33.grumble.039"] = {
		"I dressed for prayer. I should have dressed for accidents.",
		"Cloth. Who looks at a dangerous world and says: cloth?",
	},
	["cls.priest.heal.w33.grumble.040"] = {
		"Why is it always the good arm?",
		"I had one elbow I was happy with. One.",
	},
	["cls.priest.heal.w33.joint.001"] = {
		"Later it can hurt. Now it only has to bend.",
		"Does it bend? It bends. That will do.",
	},
	["cls.priest.heal.w33.joint.002"] = {
		"shakes the numbness out of one arm without taking {g:his|her} eyes off the foe.",
		"shifts {g:his|her} weight off the bad leg, then, carefully, back onto it.",
	},
	["cls.priest.heal.w33.joint.003"] = {
		"The legs wanted to leave. Now they've agreed to stay.",
		"My knees have stopped voting to sit down.",
	},
	["cls.priest.heal.w33.joint.004"] = {
		"bends one knee, listens to it, and bends it once more.",
		"tries the knee. The knee has an opinion.",
	},
	["cls.priest.heal.w33.joint.005"] = {
		"The shoulder goes round, with a grain of sand in it.",
		"Sand in the shoulder. It turns, though.",
	},
	["cls.priest.heal.w33.joint.006"] = {
		"Up, down, round. It squeaks, but it goes.",
		"Arm up. Arm down. Arm accepted.",
	},
	["cls.priest.heal.w33.joint.007"] = {
		"I never gave the thumb much thought. I do now.",
		"Everything needs a thumb. Everything.",
		"Forgive me, thumb. I took you for granted.",
	},
	["cls.priest.heal.w33.joint.008"] = {
		"touches thumb to each fingertip, out and back, lips moving.",
		"folds the thumb in, folds it out, frowns, and folds it in.",
	},
	["cls.priest.heal.w33.joint.009"] = {
		"All the fingers answer. The little one takes its time.",
		"Little finger? Little finger! Ah, found you.",
	},
	["cls.priest.heal.w33.joint.010"] = {
		"Old aches always speak first. New hurts wait behind them.",
		"That old place in the hip. It never misses a mending.",
	},
	["cls.priest.heal.w33.joint.011"] = {
		"After years of mending it, this shoulder and I are old neighbors.",
		"I know this shoulder's moods. Years of them.",
	},
	["cls.priest.heal.w33.joint.012"] = {
		"Over the years that knee has been mended more often than my boots.",
		"That knee and I haven't spoken in years.",
	},
	["cls.priest.heal.w33.joint.013"] = {
		"spares one leg out of years of habit, tries it, and stops sparing it.",
		"rubs, from long habit, the wrong shoulder.",
	},
	["cls.priest.heal.w33.joint.014"] = {
		"I'm still limping. Nobody told the leg.",
		"The limp stays on after its reason has left.",
		"Stop limping. It's over.",
	},
	["cls.priest.heal.w33.joint.015"] = {
		"That's no limp. I'm walking thoughtfully.",
		"Call it a limp, if you must.",
	},
	["cls.priest.heal.w33.joint.016"] = {
		"I've been standing like a question mark. Straighten up.",
		"Shoulders back. Chin up. Ow. Chin down.",
		"Stop hunching. The back works. Use it.",
	},
	["cls.priest.heal.w33.joint.017"] = {
		"straightens up bone by bone, like someone stacking plates.",
		"unbends with care, one hand at the small of the back.",
	},
	["cls.priest.heal.w33.joint.018"] = {
		"My neck turns left like a gate, and right like a wall.",
		"Neck: left yes, right no. Left it is.",
	},
	["cls.priest.heal.w33.joint.019"] = {
		"The elbow bends one way only. I checked. That's correct.",
		"Elbow: forward yes, backward no. Perfect.",
	},
	["cls.priest.heal.w33.joint.020"] = {
		"The ankle holds, so long as I don't tell it I'm leaning.",
		"Lean gently. Don't let the ankle notice.",
	},
	["cls.priest.heal.w33.joint.021"] = {
		"sets one foot down as if the ground were hot, then sets it down properly.",
		"stands on one leg, heron-fashion, before trusting the other.",
		"tries the heel first, then the toes.",
	},
	["cls.priest.heal.w33.joint.022"] = {
		"The hip settled with a thump I felt in my teeth.",
		"Something in the hip has gone back where it lives.",
	},
	["cls.priest.heal.w33.joint.023"] = {
		"Ba. Be. Bo. Good, the jaw works.",
		"Shovel. Basket. Marmalade. The jaw's fine.",
	},
	["cls.priest.heal.w33.joint.024"] = {
		"works {g:his|her} jaw from side to side, like someone chewing on a hard word.",
		"opens and shuts {g:his|her} mouth, silent as a fish.",
	},
	["cls.priest.heal.w33.joint.025"] = {
		"Toes? I can't see them, but they've sent word.",
		"Big toe, move. Good toe.",
		"All toes accounted for.",
	},
	["cls.priest.heal.w33.joint.026"] = {
		"I can make a fist. I won't. But I can.",
		"Look: a fist. It even shakes a little.",
	},
	["cls.priest.heal.w33.joint.027"] = {
		"There's a plank where my back should be.",
		"My back bends like a door.",
		"Bend? Don't be absurd, says my back.",
	},
	["cls.priest.heal.w33.joint.028"] = {
		"If I drop something, it stays dropped.",
		"Whatever falls now belongs to the ground.",
	},
	["cls.priest.heal.w33.joint.029"] = {
		"reaches for {g:his|her} boot, gets as far as the knee, and pretends that was the plan.",
		"tries to touch {g:his|her} toes, and settles for the knees.",
	},
	["cls.priest.heal.w33.joint.030"] = {
		"One shoulder sits higher than the other. Or did it always?",
		"Was I always this crooked?",
		"Uneven. Perhaps I always was.",
	},
	["cls.priest.heal.w33.joint.031"] = {
		"Weight on the good side. It will pass for a stance.",
		"Lean left. Call it a stance.",
	},
	["cls.priest.heal.w33.joint.032"] = {
		"Look at that, two working arms! Your turn.",
		"Count my arms. Two. Bad luck.",
	},
	["cls.priest.heal.w33.joint.033"] = {
		"stamps once on the mended leg, hard, and it holds.",
		"plants the sore foot, grimaces, and leaves it planted.",
	},
	["cls.priest.heal.w33.joint.034"] = {
		"Knee, yes. Elbow, yes. Neck, ask me later.",
		"Left side, fine. Right side, let's not discuss it.",
	},
	["cls.priest.heal.w33.joint.035"] = {
		"From the top: neck, shoulders, ribs. Stop at the ribs.",
		"Check downward. Fine, fine, fine, ah.",
		"Head to heel. Halfway there, trouble.",
	},
	["cls.priest.heal.w33.joint.036"] = {
		"pats {g:himself|herself} down from collar to belt, like someone hunting for a lost key.",
		"checks one elbow, then the other, then the first, out of fairness.",
	},
	["cls.priest.heal.w33.joint.037"] = {
		"A moment. The leg likes to be asked nicely.",
		"Patience, leg. I only carry you about. Or is it the reverse?",
	},
	["cls.priest.heal.w33.joint.038"] = {
		"Nobody offer me a chair. I'd never get out of it.",
		"If I sit down now, you'll need a lever.",
	},
	["cls.priest.heal.w33.joint.039"] = {
		"loosens {g:his|her} collar with one finger and turns {g:his|her} head, an inch each way.",
		"frees {g:his|her} neck from the collar, and the neck creaks its thanks.",
	},
	["cls.priest.heal.w33.joint.040"] = {
		"I don't dare move it. Move it. Oh. It moves.",
		"Move it before you think about it.",
		"Go on, then. A finger's width.",
	},
	["cls.priest.heal.w33.nerve.001"] = {
		"I had a thought before all that. It was a good one, too.",
		"What was I busy with? Right: not falling over.",
	},
	["cls.priest.heal.w33.nerve.002"] = {
		"The pain is on its way out. The fright is still looking for its hat.",
		"Fright always travels with more luggage than pain.",
	},
	["cls.priest.heal.w33.nerve.003"] = {
		"Did I pack the spoon? Why am I thinking about the spoon?",
		"The mind, at moments like these: spoons.",
		"Of all the things to wonder about now, whether the pack is latched.",
	},
	["cls.priest.heal.w33.nerve.004"] = {
		"Let it make all the noise it likes. I only need to hear myself.",
		"One clear word in all this racket. Found it.",
	},
	["cls.priest.heal.w33.nerve.005"] = {
		"So I was frightened. Write it down and turn the page.",
		"Frightened, yes. Noted. Moving along.",
		"A fright. I've had worse company.",
	},
	["cls.priest.heal.w33.nerve.006"] = {
		"Shook, and finished the word anyway. That will do.",
		"Trembling is allowed. Stopping halfway isn't.",
	},
	["cls.priest.heal.w33.nerve.007"] = {
		"Calm is something I put on, like a belt. It's a notch loose just now.",
		"My calm slipped. I've hitched it back up.",
	},
	["cls.priest.heal.w33.nerve.008"] = {
		"Here comes my courage, now that the hard part's done. Typical.",
		"My courage arrived late, and full of excuses.",
		"Courage! There you are. Sit anywhere.",
	},
	["cls.priest.heal.w33.nerve.009"] = {
		"Panic knocked. I was busy.",
		"I kept panic waiting in the corridor until it got bored.",
		"Nobody's home to panic. Try next door.",
	},
	["cls.priest.heal.w33.nerve.010"] = {
		"Unclench. The teeth had nothing to do with it.",
		"How long has my jaw been locked like that? Let go, you fool.",
		"Shoulders down. Tongue off the teeth. Yes, like that.",
	},
	["cls.priest.heal.w33.nerve.011"] = {
		"Odd, what the eye keeps. In the middle of all that, I was counting buttons.",
		"Seven buttons. I counted them while it hurt. Why buttons?",
	},
	["cls.priest.heal.w33.nerve.012"] = {
		"Scared and working, both at once. Nobody checks.",
		"Fear doesn't spoil the work. It only makes it noisier inside.",
	},
	["cls.priest.heal.w33.nerve.013"] = {
		"Stop measuring it. It won't get any smaller.",
		"Don't stare at the danger. It enjoys an audience.",
	},
	["cls.priest.heal.w33.nerve.014"] = {
		"The trick is to be a little bored. Say it, mean it, carry on.",
		"Dull and steady. Excitement is for spectators.",
		"A yawn would be perfect just now.",
	},
	["cls.priest.heal.w33.nerve.015"] = {
		"Some part of me said I deserved that. It was overruled.",
		"There's a small mean voice that says: leave it, let it hurt. I mend louder.",
	},
	["cls.priest.heal.w33.nerve.016"] = {
		"Some part of me is still ducking. The news will reach it eventually.",
		"I keep flinching after the fact, like an echo that took the wrong road.",
		"Body, you may stop dodging.",
	},
	["cls.priest.heal.w33.nerve.017"] = {
		"All these years, and the fright still gets here first. At least it wipes its feet now.",
		"After so many years I know my fear by its footstep.",
	},
	["cls.priest.heal.w33.nerve.018"] = {
		"My wits are coming back, one by one, looking embarrassed.",
		"Pain makes me stupid. Thinking may now resume.",
		"Think. Good. Now think something useful.",
	},
	["cls.priest.heal.w33.nerve.019"] = {
		"What did my face do just then? No. Don't tell me.",
		"Nobody saw that grimace. I choose to believe it.",
	},
	["cls.priest.heal.w33.nerve.020"] = {
		"From a distance this may pass for courage. Let it.",
		"Up close, bravery is mostly gritted teeth.",
	},
	["cls.priest.heal.w33.nerve.021"] = {
		"Name three things. Boot. Belt. Me.",
		"Count something steady. Fingers will do. All present, more or less.",
		"What is my left boot doing? Standing. Good boot.",
	},
	["cls.priest.heal.w33.nerve.022"] = {
		"A silly tune got into the prayer halfway. It worked anyway.",
		"That tune, right in the middle of praying. Of all the moments.",
	},
	["cls.priest.heal.w33.nerve.023"] = {
		"Fear may ride along. It doesn't get the reins.",
		"Put the fear in the back, with the baggage.",
	},
	["cls.priest.heal.w33.nerve.024"] = {
		"Anyone else in this state, I'd have told to sit down. Me, I tell to hurry.",
		"Why am I so short with myself? I only got hurt.",
	},
	["cls.priest.heal.w33.nerve.025"] = {
		"My pulse is still galloping. Let it run itself tired.",
		"Heart, enough drumming. I heard you.",
	},
	["cls.priest.heal.w33.nerve.026"] = {
		"Breath first, then words. Dignity whenever it turns up.",
		"I forgot to breathe. Of all the things to forget.",
	},
	["cls.priest.heal.w33.nerve.027"] = {
		"There was one quiet spot in me, no bigger than a coin. I spoke from there.",
		"A coin's worth of calm. It was enough to stand on.",
	},
	["cls.priest.heal.w33.nerve.028"] = {
		"Brave? Busy. It looks the same from outside.",
		"No room for terror. There's a list.",
		"Bravery can have whatever time is left over.",
	},
	["cls.priest.heal.w33.nerve.029"] = {
		"Did I yelp? I yelped.",
		"Which do I mind more, the hurt or the yelp?",
	},
	["cls.priest.heal.w33.nerve.030"] = {
		"What if it hadn't worked? No. Back in the drawer.",
		"Some thoughts belong in a drawer. I've shut that one and I'm leaning on it.",
	},
	["cls.priest.heal.w33.nerve.031"] = {
		"When it gets loud out there, someone very tidy wakes up in here.",
		"Good, the cold part of my head is awake. It can have the next few words.",
	},
	["cls.priest.heal.w33.nerve.032"] = {
		"Some people never notice pain. I take notes.",
		"It hurt on the left, mostly, and it was dull company. End of report.",
		"Note to self: that was unpleasant.",
	},
	["cls.priest.heal.w33.nerve.033"] = {
		"You're very frightening. It changes nothing.",
		"Go on, frighten me. I'm paying attention.",
	},
	["cls.priest.heal.w33.nerve.034"] = {
		"I'm fine. My voice isn't, give it a moment.",
		"That wobble was only my voice. Pay it no mind.",
		"Squeaky, but on the right words.",
	},
	["cls.priest.heal.w33.nerve.035"] = {
		"Nobody talk. I'm being calm.",
		"I'm holding my calm with two fingers. Don't bump me.",
	},
	["cls.priest.heal.w33.nerve.036"] = {
		"Frightened? Yes. Next question.",
		"Of course I was scared. I was paying attention.",
	},
	["cls.priest.heal.w33.nerve.037"] = {
		"Now, what was I saying?",
		"As I was saying, before my knee interrupted.",
	},
	["cls.priest.heal.w33.nerve.038"] = {
		"Ow. I'm only saying it once.",
		"Ow. And that's the last you'll hear of it.",
	},
	["cls.priest.heal.w33.nerve.039"] = {
		"I'm not sitting down. If I sit, I'll think.",
		"No chair, thank you. Chairs are where the thoughts catch up.",
	},
	["cls.priest.heal.w33.nerve.040"] = {
		"Hands, behave.",
		"Enough shaking, you two. You did well.",
		"Steady, fingers. Nobody's cross with you.",
	},
	["cls.priest.heal.w33.nerve.041"] = {
		"Forget that word. My shoulder said it.",
		"That was the pain swearing. I'd never.",
	},
	["cls.priest.heal.w33.nerve.042"] = {
		"I'll fret later, and thoroughly.",
		"The worrying is postponed. Not canceled.",
		"Remind me to panic. Not soon.",
	},
	["cls.priest.heal.w33.nerve.043"] = {
		"I take back the shouting. Not the words.",
		"Whatever I said just then, I meant half of it.",
	},
	["cls.priest.heal.w33.nerve.044"] = {
		"presses {g:his|her} hands together until they stop trembling.",
		"tucks one shaking hand under the other arm, as if it were cold.",
		"hides a tremble in a fold of cloth.",
	},
	["cls.priest.heal.w33.nerve.045"] = {
		"hums three notes of nothing in particular, all slightly off.",
		"hums, stops, and frowns at the choice of tune.",
	},
	["cls.priest.heal.w33.nerve.046"] = {
		"laughs once, short and out of place.",
		"lets out a small laugh with no joke behind it.",
	},
	["cls.priest.heal.w33.nerve.047"] = {
		"opens a clenched fist finger by finger, like a purse that hates to pay.",
		"finds one fist still closed, and opens it.",
	},
	["cls.priest.heal.w33.nerve.048"] = {
		"goes away behind the eyes for a moment, and returns.",
		"stares at nothing, then seems to remember where {g:his|her} face is kept.",
	},
	["cls.priest.heal.w33.nerve.049"] = {
		"lets go of a sleeve wrung half to death.",
		"wrings the edge of a sleeve, then smooths it flat as if nothing had happened.",
	},
	["cls.priest.heal.w33.nerve.050"] = {
		"shakes {g:his|her} head once, hard, to dislodge some thought.",
		"brushes something from {g:his|her} brow: a worry, by the look of it.",
	},
	["cls.priest.heal.w33.nerve.051"] = {
		"lets {g:his|her} breath out by inches.",
		"holds {g:his|her} breath too long, then remembers what it is for.",
	},
	["cls.priest.heal.w33.nerve.052"] = {
		"counts to ten and stops at six.",
		"counts under {g:his|her} voice to ten, skips seven, and seems satisfied.",
	},
	["cls.priest.heal.w33.nerve.053"] = {
		"pats {g:his|her} own arm twice, as one settles a nervous horse.",
		"talks to the hurt in the voice people keep for skittish animals.",
	},
	["cls.priest.heal.w33.nerve.054"] = {
		"jumps at nothing, then straightens a cuff to explain it.",
		"starts at a small sound and pretends to have been turning anyway.",
	},
	["cls.priest.heal.w33.nerve.055"] = {
		"wears the look of someone doing sums in a burning kitchen.",
		"frowns with {g:his|her} whole face, like a child at a long word.",
	},
	["cls.priest.heal.w33.nerve.056"] = {
		"drums on {g:his|her} belt, slower and slower.",
		"taps two fingers against {g:his|her} leg until the tapping finds a rhythm.",
	},
	["cls.priest.heal.w33.nerve.057"] = {
		"lets {g:his|her} eyelids fall while the noise inside settles.",
		"shuts {g:his|her} eyes, opens them, and checks that everything is where it was.",
		"goes very still, and stays so for a word or two.",
	},
	["cls.priest.heal.w33.nerve.058"] = {
		"leaves a sentence unfinished and doesn't go back for it.",
		"starts to say something, loses it, and waves the words away.",
	},
	["cls.priest.heal.w33.patient.001"] = {
		"Worst patient I know. Follows me everywhere, too.",
		"Of all the patients in the world, I had to get me.",
		"I'd refuse me, if I weren't so persistent.",
	},
	["cls.priest.heal.w33.patient.002"] = {
		"What did I tell you about ducking? Exactly.",
		"Duck, I said. Duck, I always say. And who was listening?",
	},
	["cls.priest.heal.w33.patient.003"] = {
		"I asked myself where it hurt, and I lied.",
		"How bad is it? Fine, I said. I didn't believe me for a moment.",
	},
	["cls.priest.heal.w33.patient.004"] = {
		"scolds {g:his|her} own knee in a low voice, and the knee, by the look of it, has no excuse.",
		"wags a finger at {g:his|her} own elbow.",
	},
	["cls.priest.heal.w33.patient.005"] = {
		"Not the face. Everything else is negotiable.",
		"How's my nose? Lie to me.",
		"Tell me it won't show. Say it with conviction.",
	},
	["cls.priest.heal.w33.patient.006"] = {
		"It was like that when I found it.",
		"I was testing whether it still hurts. It does.",
	},
	["cls.priest.heal.w33.patient.007"] = {
		"My advice: lie down, keep warm, ignore priests.",
		"Prescription: rest. Patient: refuses. Healer: not surprised.",
		"Two days of rest, to be ignored at once.",
	},
	["cls.priest.heal.w33.patient.008"] = {
		"One groan. You may have one. Make it count.",
		"Behave, and you can sit down later. That's my final offer.",
		"Stop whimpering and I'll tell everyone you were brave.",
	},
	["cls.priest.heal.w33.patient.009"] = {
		"tries to look over {g:his|her} own shoulder at the damage, turns half a circle, and gives up.",
		"pokes the sore place to see if it is still sore, and has {g:his|her} answer.",
	},
	["cls.priest.heal.w33.patient.010"] = {
		"I know this grimace. I've told people off for it.",
		"So this is the face they make. I owe a few apologies.",
	},
	["cls.priest.heal.w33.patient.011"] = {
		"A second opinion? No, I'd only argue with that too.",
		"I disagree with the healer. I also disagree with the patient.",
	},
	["cls.priest.heal.w33.patient.012"] = {
		"Terrible bedside manner. I'd complain, but I know me.",
		"Would it hurt me to be a bit nicer to me? Apparently.",
	},
	["cls.priest.heal.w33.patient.013"] = {
		"Skin first. Dignity when it can be found.",
		"The body mends on request. Dignity wants an apology in writing.",
		"My dignity rolled off somewhere. Leave it.",
	},
	["cls.priest.heal.w33.patient.014"] = {
		"Do that once more and I'm letting you limp.",
		"Next time I leave it crooked. As a lesson.",
		"I'm warning me. Nicely. For now.",
	},
	["cls.priest.heal.w33.patient.015"] = {
		"gives {g:himself|herself} the look {g:he|she} keeps for difficult patients.",
		"mutters a full scolding, pauses, and mutters a weak defense.",
	},
	["cls.priest.heal.w33.patient.016"] = {
		"Would I listen to me? I would not.",
		"Excellent advice, that. Somebody ought to take it.",
	},
	["cls.priest.heal.w33.patient.017"] = {
		"I'll keep the limp a while. It suits me.",
		"Yes, I can walk. I'd still like it admired.",
		"A small limp. For the look of the thing.",
	},
	["cls.priest.heal.w33.patient.018"] = {
		"Cause of injury: me.",
		"Diagnosis: stubborn. Outlook: also stubborn.",
		"What's wrong with me? How long have you got?",
	},
	["cls.priest.heal.w33.patient.019"] = {
		"What a sight I must be. Upright, though. Mostly.",
		"I was hoping to look graceful in all this. I'll settle for lively.",
	},
	["cls.priest.heal.w33.patient.020"] = {
		"Be brave and there's a pie in it for you. There's no pie.",
		"I promised me cake for this. I won't forget it, either.",
	},
	["cls.priest.heal.w33.patient.021"] = {
		"It only hurts when I'm being sensible.",
		"Does it hurt? Only when I'm asked.",
		"No, no, it tickles. Horribly.",
	},
	["cls.priest.heal.w33.patient.022"] = {
		"What a brave patient. A shocking liar, but brave.",
		"Such good behavior. I hardly swore at all.",
	},
	["cls.priest.heal.w33.patient.023"] = {
		"I noticed it a while ago. I was hoping it would leave on its own.",
		"My usual treatment is to ignore it. It took that badly.",
	},
	["cls.priest.heal.w33.patient.024"] = {
		"Hands off, I told me. Did I listen? No.",
		"Stop picking at it. Yes, I'm talking to me.",
	},
	["cls.priest.heal.w33.patient.025"] = {
		"attempts a dignified straightening of the back, and gets most of the way.",
		"straightens {g:his|her} collar with great care, as if the collar had been the problem.",
	},
	["cls.priest.heal.w33.patient.026"] = {
		"If anyone asks, I was magnificent.",
		"If this gets told, make whatever did it bigger.",
		"I meant to do that. Write it down.",
	},
	["cls.priest.heal.w33.patient.027"] = {
		"Years of telling people to rest. I really must try it.",
		"All these years, and I flinch before it even touches me.",
	},
	["cls.priest.heal.w33.patient.028"] = {
		"Thousands mended, and nobody whines like me.",
		"Years in this trade, and I can't sit still for it.",
	},
	["cls.priest.heal.w33.patient.029"] = {
		"Where does it hurt? Don't be vague. Don't be dramatic either.",
		"Point to it. No, that's the shoulder. That's also the shoulder.",
	},
	["cls.priest.heal.w33.patient.030"] = {
		"I said this wouldn't hurt. I say a lot of things.",
		"You won't feel a thing, I always say. What rubbish I talk.",
	},
	["cls.priest.heal.w33.patient.031"] = {
		"Now I know why nobody believes me when I say almost finished.",
		"So that's how long almost takes.",
	},
	["cls.priest.heal.w33.patient.032"] = {
		"My good profile is on the other side, if anyone's looking.",
		"Kindly admire my left side for a while.",
	},
	["cls.priest.heal.w33.patient.033"] = {
		"Pride came through without a scratch, sadly.",
		"It's the pride that's swollen. That was there before.",
	},
	["cls.priest.heal.w33.patient.034"] = {
		"I could have asked for help. I'd sooner eat the sleeve.",
		"Asking for help: a thing I recommend to everybody but me.",
	},
	["cls.priest.heal.w33.patient.035"] = {
		"Quit squirming. That's an order from both ends.",
		"Sit still, me.",
		"Elbows in, chin up, mouth shut. Mine, that is.",
	},
	["cls.priest.heal.w33.patient.036"] = {
		"Mules are easier. Mules at least bite somebody else.",
		"A mule would have been more grateful.",
		"Goats make less fuss than I do.",
	},
	["cls.priest.heal.w33.patient.037"] = {
		"Lie down? I'd like to see me make me.",
		"Bed rest, I said. Nonsense, I said. The argument continues.",
	},
	["cls.priest.heal.w33.patient.038"] = {
		"A sensible priest would have done this sooner. None was available.",
		"Sensible people see a priest early. Priests never do.",
	},
	["cls.priest.heal.w33.patient.039"] = {
		"Take a good look: this is what not to do.",
		"Learn from me. I certainly don't.",
		"As a bad example, I'm doing splendid work.",
	},
	["cls.priest.heal.w33.patient.040"] = {
		"I gave myself the speech about carelessness. Fine speech. I stopped listening halfway.",
		"A lecture is coming. I can feel me warming up to it.",
	},
	["cls.priest.heal.w33.patient.041"] = {
		"Spare me the lecture. I wrote it.",
		"Yes, yes, I know. I was there.",
		"I know what I'm going to say, and I'm right.",
	},
	["cls.priest.heal.w33.patient.042"] = {
		"A scar there would look distinguished. A small one. Tasteful.",
		"If it must leave a mark, let it have a story I can improve.",
	},
	["cls.priest.heal.w33.patient.043"] = {
		"That stays between me and this knee.",
		"You saw nothing. Neither did I; that was the trouble.",
	},
	["cls.priest.heal.w33.patient.044"] = {
		"counts {g:his|her} fingers, frowns, and counts them over, slower.",
		"checks for missing pieces, starting with the ones {g:he|she} is vain about.",
	},
	["cls.priest.heal.w33.patient.045"] = {
		"Ugh. Who put this elbow together? Oh.",
		"Shabby work. I recognize the hand.",
	},
	["cls.priest.heal.w33.patient.046"] = {
		"Patience is a thing I hand out and never keep any of.",
		"Be patient, I tell people. What an irritating thing to say.",
	},
	["cls.priest.heal.w33.patient.047"] = {
		"If I faint, it's for attention.",
		"I'd have fainted, but somebody has to do the work.",
		"Catch me if I fall. Or at least look sorry.",
	},
	["cls.priest.heal.w33.patient.048"] = {
		"Someone should keep an eye on me. I've seen how I behave.",
		"I shouldn't be let out without a priest. Oh, wait.",
	},
	["cls.priest.heal.w33.patient.049"] = {
		"I've decided it doesn't hurt. The knee was not consulted.",
		"Officially, I'm fine. Don't ask the knee.",
	},
	["cls.priest.heal.w33.patient.050"] = {
		"winces, and hastily turns it into a thoughtful nod.",
		"puts on a brave face, somewhat crooked, and leaves it there.",
	},
	["cls.priest.heal.w33.patient.051"] = {
		"I was worth every word. Well, most of them.",
		"All those fine words, wasted on this sack of aches.",
	},
	["cls.priest.heal.w33.patient.052"] = {
		"I've asked for a different healer. No luck.",
		"May I change healers? Fine, then a different patient.",
		"This patient is impossible. Everyone says so.",
	},
	["cls.priest.heal.w33.patient.053"] = {
		"Breathe in, I tell people. As if it were that simple from this side.",
		"I hold my breath every time. I tell everyone not to.",
	},
	["cls.priest.heal.w33.patient.054"] = {
		"Nobody clap.",
		"No flowers, please. Coins are fine.",
		"Admire me from over there.",
	},
	["cls.priest.heal.w33.patient.055"] = {
		"I'd scold me harder, but I'm delicate.",
		"Go easy on me. I already have me to deal with.",
	},
	["cls.priest.heal.w33.patient.056"] = {
		"I keep looking for someone to blame, and I keep turning up.",
		"Whose fault? Let me think. Let me think longer.",
	},
	["cls.priest.heal.w33.patient.057"] = {
		"begins to say something sharp to {g:himself|herself}, pauses out of politeness, and says it.",
		"rolls {g:his|her} eyes at {g:his|her} own shoulder.",
	},
	["cls.priest.heal.w33.patient.058"] = {
		"Stay out of trouble? I live there.",
		"Trouble knows me by name. Rude, really.",
		"Trouble started it.",
	},
	["cls.priest.heal.w33.patient.059"] = {
		"I'd say I've learned my lesson, but lying is rude.",
		"Lesson learned. Ask me in an hour.",
		"It won't happen twice. That's what I said the last time.",
	},
	["cls.priest.heal.w33.patient.060"] = {
		"inspects the mending from two sides and offers no compliments.",
		"nods at {g:his|her} own handiwork as one nods at a rival.",
	},
	["cls.priest.heal.w33.patient.061"] = {
		"I had me worried for a moment.",
		"Don't scare me like that. Me.",
	},
	["cls.priest.heal.w33.patient.062"] = {
		"lifts {g:his|her} chin to look unhurt, and nearly succeeds.",
		"flexes a stiff arm with the pride of someone who has fixed a gate badly.",
	},
	["cls.priest.heal.w33.patient.063"] = {
		"Fix the shoulder, and I'll say nothing about the hip.",
		"One more favor for this body, and then it owes me.",
	},
	["cls.priest.heal.w33.stubborn.001"] = {
		"Anger, sit. You'll be wanted, only not for this.",
		"Angry or accurate, pick one. Accurate.",
	},
	["cls.priest.heal.w33.stubborn.002"] = {
		"I've decided to remain. There was no vote.",
		"Staying was my idea, and I don't take my ideas back.",
	},
	["cls.priest.heal.w33.stubborn.003"] = {
		"Some part of me keeps volunteering for this. I'd like a word with it.",
		"Who in here keeps saying yes? Own up.",
	},
	["cls.priest.heal.w33.stubborn.004"] = {
		"It wants me hurried. I decline.",
		"Push me and I go slower. It's a flaw, and I'm keeping it.",
	},
	["cls.priest.heal.w33.stubborn.005"] = {
		"Pain I can put up with. It's the interruption I can't forgive.",
		"Hurting is one thing. Hurting in the middle of a thought!",
		"I'd nearly finished that thought.",
	},
	["cls.priest.heal.w33.stubborn.006"] = {
		"Half prayer, half spite. I won't say which half worked.",
		"Spite mends too, it turns out.",
		"Mostly I did that to be difficult.",
	},
	["cls.priest.heal.w33.stubborn.007"] = {
		"Give up? And do what with the time?",
		"Giving up has such a soft voice. I've never trusted it.",
		"I'd quit, but then I'd have to explain it to me.",
	},
	["cls.priest.heal.w33.stubborn.008"] = {
		"Look worse than I am. That part comes easily.",
		"Let it think I'm finished. I could use an advantage.",
	},
	["cls.priest.heal.w33.stubborn.009"] = {
		"I was furious with my boots, my sleeve, the ground. Now I'm running out of culprits.",
		"Who was I angry at? The pain knew. I've forgotten.",
	},
	["cls.priest.heal.w33.stubborn.010"] = {
		"Hate would be quicker. It aims badly, though.",
		"Put the hate down. I need a free hand.",
		"No hating yet. It makes me skip words.",
	},
	["cls.priest.heal.w33.stubborn.011"] = {
		"Lying down: noted, considered, refused.",
		"I wanted to lie down. I let myself want it, and stayed up.",
	},
	["cls.priest.heal.w33.stubborn.012"] = {
		"They call it patience. It's stubbornness with its hair combed.",
		"Patience? Mine has its fists clenched.",
		"Slow down, says sense. Make me, says the rest.",
	},
	["cls.priest.heal.w33.stubborn.013"] = {
		"It nearly made me drop a word. I picked it up on principle.",
		"I know where I left off. I always know where I left off.",
	},
	["cls.priest.heal.w33.stubborn.014"] = {
		"The mending burns. Good: something to be cross with, instead of afraid.",
		"It stings like an insult. I answer well to insults.",
	},
	["cls.priest.heal.w33.stubborn.015"] = {
		"I'm owed a sulk. I'll collect it when there's time.",
		"What I'd like is a long sulk, with a blanket.",
	},
	["cls.priest.heal.w33.stubborn.016"] = {
		"Is that all the trouble you brought?",
		"I've had splinters with more ambition.",
		"Was that the angry part, or is there more?",
	},
	["cls.priest.heal.w33.stubborn.017"] = {
		"Whatever you're asking, no.",
		"The answer's no. Ask harder, it stays no.",
	},
	["cls.priest.heal.w33.stubborn.018"] = {
		"Rude. I was talking.",
		"I was in the middle of something. You'll wait.",
		"Don't interrupt. I only start over, and louder.",
	},
	["cls.priest.heal.w33.stubborn.019"] = {
		"You want me down? Bring a chair, this may take a while.",
		"Down? But I like the view from here.",
		"The ground and I aren't on speaking terms.",
	},
	["cls.priest.heal.w33.stubborn.020"] = {
		"Push all you like. Walls give up sooner.",
		"I'm worse than a wall. Walls don't hold grudges.",
	},
	["cls.priest.heal.w33.stubborn.021"] = {
		"Yes, I felt it. No, I'm not leaving.",
		"That hurt. I mention it so you won't think I'm bored.",
	},
	["cls.priest.heal.w33.stubborn.022"] = {
		"You broke my concentration. Look, it grew back.",
		"Nearly lost my place. Nearly.",
	},
	["cls.priest.heal.w33.stubborn.023"] = {
		"I'm staying because you'd rather I didn't.",
		"Call it courage if you like. It's pure contrariness.",
	},
	["cls.priest.heal.w33.stubborn.024"] = {
		"Louder! I can still hear myself think.",
		"All that din, and I didn't skip a word.",
		"Shout all you want. I've got the last word.",
	},
	["cls.priest.heal.w33.stubborn.025"] = {
		"This is me being patient. You'll miss it.",
		"I've got a whole temper I haven't touched yet.",
	},
	["cls.priest.heal.w33.stubborn.026"] = {
		"I said no!",
		"From this spot? Never!",
		"You'll get nothing from me but trouble!",
	},
	["cls.priest.heal.w33.stubborn.027"] = {
		"Hurt me and I get petty. Consider that a warning.",
		"Pain only makes me difficult.",
	},
	["cls.priest.heal.w33.stubborn.028"] = {
		"Don't rush me. I bite.",
		"I'll be pleasant in a minute. This isn't the minute.",
	},
	["cls.priest.heal.w33.stubborn.029"] = {
		"I'm not angry. This is my mending face.",
		"Angry? Ask me when I've stopped smiling.",
		"This eyebrow? It does that by itself.",
	},
	["cls.priest.heal.w33.stubborn.030"] = {
		"Where's my temper? I put it down somewhere.",
		"I had a good rage going, and the mending took that too.",
	},
	["cls.priest.heal.w33.stubborn.031"] = {
		"Sure? No. Decided? Yes.",
		"Don't ask whether I'm certain. I'd have to check.",
	},
	["cls.priest.heal.w33.stubborn.032"] = {
		"I've spent years being told to fall. I've a poor memory for orders.",
		"Years of practice at not falling. Shall I show you?",
	},
	["cls.priest.heal.w33.stubborn.033"] = {
		"I've died already. Try something original.",
		"You're late. Dying was the first thing I got over with.",
	},
	["cls.priest.heal.w33.stubborn.034"] = {
		"In your way, am I? Good.",
		"Go around, if you can. I'm not moving over.",
	},
	["cls.priest.heal.w33.stubborn.035"] = {
		"has a complaint ready on {g:his|her} tongue, and stands up straighter instead.",
		"swallows a complaint whole.",
	},
	["cls.priest.heal.w33.stubborn.036"] = {
		"lifts one finger, as if asking the din to wait, and finishes the word.",
		"doesn't turn toward the noise until the last word is out.",
	},
	["cls.priest.heal.w33.stubborn.037"] = {
		"sets {g:his|her} feet a little wider and lifts {g:his|her} chin.",
		"plants both heels, like someone who has just been told to move.",
	},
	["cls.priest.heal.w33.stubborn.038"] = {
		"says one short word that is in no prayer.",
		"mutters something impolite about the whole affair.",
	},
	["cls.priest.heal.w33.stubborn.039"] = {
		"looks more annoyed than hurt.",
		"glares at the danger as one glares at a guest who talks through supper.",
		"clicks {g:his|her} tongue at the danger, once.",
	},
	["cls.priest.heal.w33.stubborn.040"] = {
		"answers the uproar with a flat, unhurried look.",
		"tilts {g:his|her} head at the din, like someone who didn't quite catch the question.",
	},
	["cls.priest.heal.w33.stubborn.041"] = {
		"mends without a glance down, jaw set.",
		"bares {g:his|her} teeth in something that is no smile.",
	},
	["cls.priest.heal.w33.stubborn.042"] = {
		"looks straight at the danger and slowly shakes {g:his|her} head.",
		"mouths one word at the danger. It looks like: no.",
	},
	["cls.priest.heal.w33.stubborn.043"] = {
		"gives not an inch, and looks rather bored about it.",
		"stands there with the tired air of a door that gets knocked on too often.",
	},
	["cls.priest.heal.w33.sum.001"] = {
		"Spent: one mend. Received: one priest, slightly used.",
		"A mend gone, some of me back. I'll sign for that.",
	},
	["cls.priest.heal.w33.sum.002"] = {
		"counts something off on {g:his|her} fingers, loses the place, and settles for a nod.",
		"starts a sum on one hand, needs the other, and shrugs.",
	},
	["cls.priest.heal.w33.sum.003"] = {
		"A splinter is nothing, taken early. I know that. I always know that.",
		"Small troubles are cheap while they're small. I keep forgetting the second half.",
		"Early is cheap. I know. I know.",
	},
	["cls.priest.heal.w33.sum.004"] = {
		"That blow cost you more than it cost me.",
		"Hit me, by all means. I'd allowed for it.",
	},
	["cls.priest.heal.w33.sum.005"] = {
		"One mend now, or three later. That one was easy to work out.",
		"Mend now, while one is enough.",
		"Now. Later charges triple.",
	},
	["cls.priest.heal.w33.sum.006"] = {
		"I'd stake an apple that this holds until I've forgotten about it.",
		"A small wager: it holds. The stake: one apple.",
		"One apple says it holds.",
	},
	["cls.priest.heal.w33.sum.007"] = {
		"Worst first. The rest can wait its turn.",
		"Worst first, ugliest second.",
		"In order of ugliness, please.",
	},
	["cls.priest.heal.w33.sum.008"] = {
		"Mending is like picking pears. Early, it's wood; late, it's mush.",
		"Too soon is wood, too late is mush. Pears teach it better than books do.",
		"Picked in time. Just.",
	},
	["cls.priest.heal.w33.sum.009"] = {
		"Shoulder, yes. Elbow, yes. Dignity, later.",
		"Arm, working. Knee, working. Temper, no promises.",
	},
	["cls.priest.heal.w33.sum.010"] = {
		"Next minute's plan: straighten up, look around, pretend that was the idea.",
		"The plan: up, look, go. In that order, for once.",
		"Up. Look. Go. A modest plan.",
	},
	["cls.priest.heal.w33.sum.011"] = {
		"Watch the pot or eat the ashes, as camp cooks put it. I'd begun to smell the ashes.",
		"Camp cooks say: mind the pot, or dine on soot.",
	},
	["cls.priest.heal.w33.sum.012"] = {
		"looks at the mended place the way one looks at change before leaving a market stall.",
		"checks the mended place like change from a stall.",
		"pockets the result without counting it twice.",
	},
	["cls.priest.heal.w33.sum.013"] = {
		"I let it ride two throws too many. The dice were kinder than they had to be.",
		"Never wait on a third throw. The second was already luck.",
		"Kind dice. I won't ask them twice.",
	},
	["cls.priest.heal.w33.sum.014"] = {
		"Paid. Was it worth it? Ask my ribs.",
		"All settled, whatever the ribs say.",
		"Dear, but delivered.",
	},
	["cls.priest.heal.w33.sum.015"] = {
		"What did that buy me? Room for a better mistake.",
		"It buys time. What I do with time is another matter.",
		"Time, then. Small pieces will do.",
	},
	["cls.priest.heal.w33.sum.016"] = {
		"measures the distance, then the damage, and nods as if the sum came out even.",
		"takes half a step back, looks at the foe, looks at {g:his|her} own arm, and nods.",
	},
	["cls.priest.heal.w33.sum.017"] = {
		"Find the gap, mend in it, don't stop to admire the work.",
		"Every fight leaves gaps. I just put a mend in one.",
		"A gap, a mend. Find the next gap.",
	},
	["cls.priest.heal.w33.sum.018"] = {
		"Let's see. Two arms, one head, no new holes.",
		"Two legs, one head. The count's right.",
		"Nothing missing. Nothing extra, either.",
	},
	["cls.priest.heal.w33.sum.019"] = {
		"I waited to be sure. Being sure was the dear part.",
		"Certainty is expensive. I should mend on suspicion.",
	},
	["cls.priest.heal.w33.sum.020"] = {
		"weighs a complaint, finds it too heavy to carry, and leaves it for later.",
		"is visibly saving a complaint for later.",
	},
	["cls.priest.heal.w33.sum.021"] = {
		"Dear now, dearer later.",
		"Later would have cost more.",
	},
	["cls.priest.heal.w33.sum.022"] = {
		"Ford the river at knee height. I remembered that with the water at my belt.",
		"Best to cross at the ankles. I set out at the waist.",
		"Wet to the belt. Lesson noted.",
	},
	["cls.priest.heal.w33.sum.023"] = {
		"Worst first is the rule. Loudest first is the temptation.",
		"The hurt that shouts isn't always the big one. I look under it.",
	},
	["cls.priest.heal.w33.sum.024"] = {
		"I've got time. Have you?",
		"That bought me a while. What have you got?",
	},
	["cls.priest.heal.w33.sum.025"] = {
		"Three things to do, two hands. One's done. That leaves a thing per hand.",
		"First, mend: done. Second: don't need the first one twice.",
		"Mending, done. Now the long part of the list.",
	},
	["cls.priest.heal.w33.sum.026"] = {
		"watches the foe as one watches a merchant's thumb near the scales.",
		"finishes the words with an eye on the foe, like a buyer who distrusts the scales.",
	},
	["cls.priest.heal.w33.sum.027"] = {
		"A few words for the use of a knee. I've made worse trades.",
		"Some words out, one knee back. Cheap.",
	},
	["cls.priest.heal.w33.sum.028"] = {
		"Note to self: sooner.",
		"Sooner, next time. Somebody write that down.",
		"Earlier. Earlier is the word.",
	},
	["cls.priest.heal.w33.sum.029"] = {
		"If it holds, I walk. If it half holds, I walk slower. Either way, there's a plan.",
		"If it holds, good. If not, I know the words.",
	},
	["cls.priest.heal.w33.sum.030"] = {
		"Waiting adds interest. Nobody ever says who collects it.",
		"Does a hurt grow the longer I glare at it? It feels that way.",
	},
	["cls.priest.heal.w33.sum.031"] = {
		"Pain keeps its own clock, and it runs fast.",
		"Wait for a good moment, and it gets picked for you.",
		"The good moment was a while ago. This one did.",
	},
	["cls.priest.heal.w33.sum.032"] = {
		"Cheaper than a surgeon, and fewer saws.",
		"No saw, no surgeon. I call that a bargain.",
		"And I keep the leg. Surgeons can be greedy.",
	},
	["cls.priest.heal.w33.sum.033"] = {
		"Mend first, eat second. Soup can be warmed up.",
		"The other way round, I'd have wasted the supper.",
		"Mend, then supper. Never the reverse.",
	},
	["cls.priest.heal.w33.sum.034"] = {
		"moves {g:his|her} lips as if counting, stops at seven, and looks satisfied.",
		"murmurs a number after the prayer. It seems to have been the right one.",
	},
	["cls.priest.heal.w33.sum.035"] = {
		"I held that card too long, saving it for worse trouble.",
		"Some cards are only worth playing early.",
		"A card kept in the sleeve mends nothing.",
	},
	["cls.priest.heal.w33.sum.036"] = {
		"That's your ration, knee. Make it last.",
		"Your share, shoulder. Don't come asking for more.",
		"That's all for you, elbow.",
	},
	["cls.priest.heal.w33.sum.037"] = {
		"Walk first, think after. Thinking costs extra.",
		"Next: straighten, walk, think. Thinking last, it's the dearest.",
	},
	["cls.priest.heal.w33.sum.038"] = {
		"If that was its best, I can afford it. If it wasn't, I should hurry.",
		"Was that its best? My plans depend on the answer.",
	},
	["cls.priest.heal.w33.sum.039"] = {
		"I was busy. You should have used it.",
		"You had your chance while I was mending.",
		"Too slow. I've finished.",
	},
	["cls.priest.heal.w33.sum.040"] = {
		"Pay the hurt at the door, or it comes in and sits down.",
		"Sooner or later every hurt comes around to collect. Best to have it ready.",
	},
	["cls.priest.heal.w33.sum.041"] = {
		"draws a short line in the air with one finger, as if striking an item off a list.",
		"strikes something off a list only {g:he|she} can see.",
	},
	["cls.priest.heal.w33.sum.042"] = {
		"Nothing shortens a list like mending whatever was slowing it down.",
		"Everything else on the list just got quicker.",
		"Struck off. Next.",
	},
	["cls.priest.heal.w33.sum.043"] = {
		"Years of this, and I still misjudge it by one blow. Always the same one.",
		"After all these years my guess is good to within a bruise.",
	},
	["cls.priest.heal.w33.sum.044"] = {
		"One prayer, one grimace. Fair price.",
		"A few words and a grimace. I've paid more for less.",
	},
	["cls.priest.heal.w33.sum.045"] = {
		"When to mend? Before I start choosing my steps. After that I'm late.",
		"The sign is when I start choosing where to put my feet. Then, and no later.",
	},
	["cls.priest.heal.w33.sum.046"] = {
		"Late. It worked, but late.",
		"Don't praise me. I cut it fine.",
	},
	["cls.priest.heal.w33.sum.047"] = {
		"A door I'd have oiled long before this. I'm worse kept than a door.",
		"Quicker to oil a hinge than to hang a new door. With doors, I know it.",
	},
	["cls.priest.heal.w33.sum.048"] = {
		"stops for exactly as long as the words need, and not a blink more.",
		"gives one instant to the words and the next to the foe.",
	},
	["cls.priest.heal.w33.sum.049"] = {
		"It cost me my footing. Footing next.",
		"I gave up a good position to mend. Now I want it back.",
	},
	["cls.priest.heal.w33.sum.050"] = {
		"Shut the gate first. Count the sheep after.",
		"No use counting sheep with the gate open. It's shut now. Count.",
	},
	["cls.priest.heal.w33.sum.051"] = {
		"Well spent. Ask me later if I still think so.",
		"Sound purchase. Ask no questions.",
	},
	["cls.priest.heal.w33.sum.052"] = {
		"An expensive lesson, and I suspect I've bought it before.",
		"What did I learn? One thing. What did I pay? Rather more.",
	},
	["cls.priest.heal.w33.sum.053"] = {
		"How much rope do you let out before you pull? Less than I did.",
		"Too much rope. Next time I pull at the first tug.",
	},
	["cls.priest.heal.w33.sum.054"] = {
		"A minute bought. Spend it looking.",
		"The next minute is mine to waste. I'd rather not.",
		"A whole minute, unspoken for.",
	},
	["cls.priest.heal.w33.sum.055"] = {
		"Carry a hurt far enough and it starts choosing the road.",
		"The longer I carry a hurt, the more it steers.",
		"I'd like to do my own steering now.",
	},
	["cls.priest.heal.w33.sum.056"] = {
		"First this. Then everything else.",
		"This first. The world can form a line.",
	},
	["cls.priest.heal.w33.sum.057"] = {
		"Call it even.",
		"Ribs, I'd say that makes it even.",
		"A draw. I'll take a draw.",
	},
	["cls.priest.heal.w33.sum.058"] = {
		"looks up like someone who has found the total and dislikes it.",
		"wears the face of someone who added it twice and got the same number.",
	},
	["cls.priest.heal.w33.sum.059"] = {
		"lowers the hand that was asking for a moment, with some of the moment left over.",
		"lowers one raised finger: the moment {g:he|she} asked for is up.",
	},
	["cls.priest.heal.w33.sum.060"] = {
		"tilts {g:his|her} head one way, then the other, like a pan settling on a scale.",
		"rocks from foot to foot until both agree on the weight.",
	},
	["cls.priest.heal.w33.sum.061"] = {
		"looks at the foe, then at the space between, like someone pacing out a field.",
		"measures with a look how much room is left before the foe.",
	},
	["cls.priest.heal.w33.sum.062"] = {
		"does the next small thing a little faster, as if winning back time.",
		"turns up a sleeve and hurries, like someone late for an appointment.",
	},
	["cls.priest.heal.w33.timing.001"] = {
		"taps the beat of the fight with one heel and speaks only on the gap.",
		"nods along to the blows, then slips a word in between two of them.",
	},
	["cls.priest.heal.w33.timing.002"] = {
		"holds the next word ready behind {g:his|her} teeth and waits for a reason.",
		"keeps one word back, unspoken.",
	},
	["cls.priest.heal.w33.timing.003"] = {
		"opens {g:his|her} mouth to add something, sees that it's working, and closes it.",
		"leaves a sentence half built and steps away from it.",
	},
	["cls.priest.heal.w33.timing.004"] = {
		"props the tired arm up with the other one and keeps it pointed where it's needed.",
		"changes arms.",
	},
	["cls.priest.heal.w33.timing.005"] = {
		"takes a step for every step of the one out front, like a partner in a dance nobody asked for.",
		"moves when the patient moves. Stops when the patient stops.",
	},
	["cls.priest.heal.w33.timing.006"] = {
		"One more blow, I thought, and then didn't wait for it.",
		"I could have waited. I didn't like how that felt.",
	},
	["cls.priest.heal.w33.timing.007"] = {
		"Two counts late, by my reckoning. Nobody else was counting.",
		"A little late. I noticed, even if no one else did.",
	},
	["cls.priest.heal.w33.timing.008"] = {
		"Was that a stagger or a dodge? I mended first and wondered after.",
		"Stumble or cunning? From back here they look the same.",
	},
	["cls.priest.heal.w33.timing.009"] = {
		"Like stepping into a turning rope: watch it, watch it, jump.",
		"Wait for the swing to pass. Then the word. It went through.",
	},
	["cls.priest.heal.w33.timing.010"] = {
		"Aim for where they're going to be. Prayers have to lead a little, too.",
		"They moved. So did the mending. Good, it's learning.",
	},
	["cls.priest.heal.w33.timing.011"] = {
		"lifts one finger at the enemy, as one asks a shopkeeper to wait.",
		"makes the foe wait for the end of the sentence.",
		"gestures: one moment.",
	},
	["cls.priest.heal.w33.timing.012"] = {
		"counts the blows along {g:his|her} knuckles, and speaks when {g:he|she} runs out.",
		"reaches the fourth knuckle, and speaks.",
		"counts, lips moving.",
	},
	["cls.priest.heal.w33.timing.013"] = {
		"flinches ahead of a blow meant for someone else.",
		"ducks, although nobody was aiming this way.",
	},
	["cls.priest.heal.w33.timing.014"] = {
		"snaps {g:his|her} fingers softly: there it is.",
		"clicks {g:his|her} tongue, pleased with the timing.",
		"looks smug for exactly one blink.",
	},
	["cls.priest.heal.w33.timing.015"] = {
		"rocks on the balls of {g:his|her} feet, ready to go either way.",
		"keeps {g:his|her} knees loose.",
		"stands like someone about to be thrown a ball.",
	},
	["cls.priest.heal.w33.timing.016"] = {
		"says the words out of the corner of {g:his|her} mouth, too busy watching to turn round.",
		"prays sideways.",
	},
	["cls.priest.heal.w33.timing.017"] = {
		"lets one hand rest, and leaves the other out, fingers spread, for whatever comes next.",
		"stays half turned, half ready.",
	},
	["cls.priest.heal.w33.timing.018"] = {
		"waits out the space of a slow count before turning away.",
		"lingers. Three, four, five. Then goes.",
	},
	["cls.priest.heal.w33.timing.019"] = {
		"One, two, and the heavy one comes on three. So I speak on two.",
		"It hits like a bad drummer: hard, and always late.",
		"Count it. Learn it. Get in first.",
	},
	["cls.priest.heal.w33.timing.020"] = {
		"My hand went before I'd made up my mind. One of the two is clever.",
		"Was that a decision? It felt more like catching a cup.",
	},
	["cls.priest.heal.w33.timing.021"] = {
		"The body hears good news last. Give it a moment.",
		"It's on the mend and doesn't know it.",
	},
	["cls.priest.heal.w33.timing.022"] = {
		"My fear says now. My fear always says now. I count to two.",
		"Don't cast at a fright. Cast at a need.",
		"Was that a need, or just my nerves? A need.",
	},
	["cls.priest.heal.w33.timing.023"] = {
		"Look in three, two... I looked at two.",
		"I promised to give it a moment. That was the moment, surely.",
		"Did it take? It took. Did it?",
	},
	["cls.priest.heal.w33.timing.024"] = {
		"Behind every heavy blow stands an open door. I went in by that one.",
		"It overreached. I was waiting for that.",
		"The gap was small. So was the sentence.",
	},
	["cls.priest.heal.w33.timing.025"] = {
		"I let things settle before I spoke. You don't pour into a moving cup.",
		"Wait for the stillness, then put the words in it.",
	},
	["cls.priest.heal.w33.timing.026"] = {
		"That was the moment. It had no bell on it. They never do.",
		"I nearly let it go by. It looked like any other.",
		"Caught it. By the tail, but caught it.",
	},
	["cls.priest.heal.w33.timing.027"] = {
		"I aimed left and you went right! It found you anyway!",
		"Warn me before you jump about like that!",
	},
	["cls.priest.heal.w33.timing.028"] = {
		"Ha! Right on the beat.",
		"Did anyone see that timing? No? Of course not.",
	},
	["cls.priest.heal.w33.vow.001"] = {
		"moves {g:his|her} lips a little longer than the prayer needs, slipping in a wish nobody asked for.",
		"adds one word at the end, too low to catch.",
	},
	["cls.priest.heal.w33.vow.002"] = {
		"If you call, I'll turn around. That much I can swear to.",
		"Shout and I'll turn. Promise.",
	},
	["cls.priest.heal.w33.vow.003"] = {
		"I promised nothing aloud. It counts all the same.",
		"A vow nobody heard. I'm stuck with it anyway.",
	},
	["cls.priest.heal.w33.vow.004"] = {
		"You owe me nothing. Owe it to the next one you find on the ground.",
		"Pass it on to someone. That settles it.",
	},
	["cls.priest.heal.w33.vow.005"] = {
		"That's my part finished. The rest is yours to see to.",
		"I give you back to yourself.",
		"Yours again. Take it.",
	},
	["cls.priest.heal.w33.vow.006"] = {
		"signs the air with one finger, as if putting {g:his|her} name to a promise.",
		"writes something short on the air and lets it stand.",
	},
	["cls.priest.heal.w33.vow.007"] = {
		"turns one palm up, as if letting a bird go, and leaves it at that.",
		"opens {g:his|her} fingers, letting go of something nobody else can see.",
	},
	["cls.priest.heal.w33.vow.008"] = {
		"nods once, the way two farmers close a sale without paper.",
		"gives a single nod, and something seems to have been promised.",
		"puts a thumb to {g:his|her} own chest, like someone standing surety for a debt.",
	},
	["cls.priest.heal.w33.vow.009"] = {
		"One charge I lay on you: a kindness, soon, before you forget.",
		"One kindness, to anyone at all. I won't ask more.",
	},
	["cls.priest.heal.w33.vow.010"] = {
		"lingers after the last word, as if waiting for a wish to catch up.",
		"stays a moment longer than the work requires, then lets it be.",
	},
	["cls.priest.heal.w33.vow.011"] = {
		"draws a finger across {g:his|her} own lips, sealing whatever was promised there.",
		"closes {g:his|her} mouth on a promise and keeps it shut.",
	},
	["cls.priest.heal.w33.vow.012"] = {
		"You'll have the next one too. My word on it.",
		"More is coming, and it's coming to you. I swear.",
	},
	["cls.priest.heal.w33.vow.013"] = {
		"Come out of this on the far side. That's an order and a wish.",
		"Come through it. I insist.",
	},
	["cls.priest.heal.w33.vow.014"] = {
		"finishes the prayer, then sends something shorter and fiercer after it, like a hand on a collar.",
		"mutters a promise under the din and plants both feet.",
	},
	["cls.priest.heal.w33.vow.015"] = {
		"I've given my word now. Careless of me. Now I have to be good at this.",
		"Nobody I've vouched for goes down. New rule, starting here.",
		"My word's given. No slacking.",
	},
	["cls.priest.heal.w33.vow.016"] = {
		"mumbles the wish into {g:his|her} own sleeve, where it can't embarrass anyone.",
		"hides a kind word inside a cough.",
	},
	["cls.priest.heal.w33.vow.017"] = {
		"opens {g:his|her} mouth for a proper farewell and settles for a nod.",
		"starts to say more, then lets a wave of the hand say it.",
	},
	["cls.priest.heal.w33.vow.018"] = {
		"When you tell this story, leave me out and put in a dragon.",
		"Make me taller when you tell it.",
		"Call me mysterious. People like that.",
	},
	["cls.priest.heal.w33.vow.019"] = {
		"What was open, close. What is closed, hold.",
		"By word and by will: hold.",
		"Hold, and go on holding.",
	},
	["cls.priest.heal.w33.vow.020"] = {
		"Pain, you've had your say. Now leave.",
		"Hurt, you're dismissed.",
	},
	["cls.priest.heal.w33.vow.021"] = {
		"gives the last word a small push, like a ferryman shoving off a boat.",
		"sends the final word off and watches where it drifts.",
	},
	["cls.priest.heal.w33.vow.022"] = {
		"Go where you were going. And get there.",
		"Wherever you're bound, I want you to arrive.",
	},
	["cls.priest.heal.w33.vow.023"] = {
		"Next time you call, I'll be rude about it. And I'll come.",
		"I'll grumble. I'll come anyway.",
	},
	["cls.priest.heal.w33.vow.024"] = {
		"I can't promise that things will go well. I can promise to pay attention.",
		"My one vow: to be looking.",
		"I make few promises. Watching is one of them.",
	},
	["cls.priest.heal.w33.vow.025"] = {
		"says the last words slowly, like someone giving directions to a stranger.",
		"ends on a low note and leaves it there to finish the job.",
	},
	["cls.priest.heal.w33.vow.026"] = {
		"Promise me one thing: run sooner.",
		"Repeat after me: I will duck.",
		"Swear you'll duck.",
	},
	["cls.priest.heal.w33.vow.027"] = {
		"draws a small circle in the air and leaves it open at one end.",
		"sketches a ring with one finger, then steps back from it.",
	},
	["cls.priest.heal.w33.vow.028"] = {
		"I swore I wouldn't turn round to check. I'm turning round.",
		"I'm checking. So much for that vow.",
		"One look. One. Then I trust it.",
	},
	["cls.priest.heal.w33.vow.029"] = {
		"I'm not letting go of you. Don't you let go either.",
		"I hold, you hold. Agreed?",
		"Hold. I'm holding too.",
	},
	["cls.priest.heal.w33.vow.030"] = {
		"throws a wish after the prayer, like a second stone after the first.",
		"sends the prayer, then a glare to make sure it arrives.",
	},
	["cls.priest.heal.w33.vow.031"] = {
		"Find me when this is over. I'll want to see you walking.",
		"After this, come and show me nothing's missing. I'll wait.",
		"Afterward, you come to me. Walking.",
	},
	["cls.priest.heal.w33.vow.032"] = {
		"You're under my word now. It's not much of a roof, but stay there.",
		"My word's over you. Small roof, good beams.",
	},
	["cls.priest.heal.w33.vow.033"] = {
		"The Light knows where you are now. I told it.",
		"I've mentioned you to the Light. Behave.",
	},
	["cls.priest.heal.w33.vow.034"] = {
		"speaks the Light's name last, like a seal pressed into wax.",
		"names the Light once, and leaves it in charge.",
		"mentions the Light in passing, as one might a trusted neighbor.",
	},
	["cls.priest.heal.w33.vow.035"] = {
		"The Light went through me to reach you. Kindly be worth the scorching.",
		"It burned on the way out. Make something of it.",
	},
	["cls.priest.heal.w33.vow.036"] = {
		"I never promised the Light to be wise. Only to turn up.",
		"Turn up, and ask. The Light never had a bigger vow from me.",
	},
	["cls.priest.heal.w33.vow.037"] = {
		"says Elune's name so softly that it is mostly a shape of the lips.",
		"lifts an open palm to Elune, then gets on with things.",
	},
	["cls.priest.heal.w33.vow.038"] = {
		"I leave you in Elune's keeping. She's better at it than I am.",
		"Elune has you now. I only made the introductions.",
	},
	["cls.priest.heal.w33.vow.039"] = {
		"Gentleness is what I promised Elune. She never said it would be convenient.",
		"Gently, Elune. I'm keeping my word.",
	},
	["cls.priest.heal.w33.vow.040"] = {
		"Elune sees you, and so do I. Hold!",
		"Under her eyes and mine: hold fast!",
	},
	["cls.priest.heal.w33.vow.041"] = {
		"That's one gift I owe the loa. I'd better remember; they always do.",
		"A gift owed to the loa. What do I have on me?",
	},
	["cls.priest.heal.w33.vow.042"] = {
		"mutters a promise to the loa and pats {g:his|her} belt for something to offer.",
		"clicks {g:his|her} tongue twice to get the loa's attention, then asks nicely.",
	},
	["cls.priest.heal.w33.vow.043"] = {
		"I asked the loa to look your way. Stand up straight.",
		"The loa are watching you now. Do something worth it.",
		"Smile. The loa are looking.",
	},
	["cls.priest.heal.w33.vow.044"] = {
		"Loa, I'm promising you plenty. Keep that one up and you'll have it.",
		"Hold them up, loa. Name your price later.",
	},
	["cls.priest.heal.w33.watch.001"] = {
		"walks half a circle around the one just tended, to see the side that was hidden.",
		"goes round to inspect the far side.",
	},
	["cls.priest.heal.w33.watch.002"] = {
		"shuts one eye and checks the result for level, the way a carpenter checks a shelf.",
		"squints. Tilts {g:his|her} head. Lets it pass.",
	},
	["cls.priest.heal.w33.watch.003"] = {
		"finds something very uninteresting to look at while the mending does its work.",
		"looks elsewhere, politely.",
		"turns {g:his|her} face aside, as one does when somebody is getting dressed.",
	},
	["cls.priest.heal.w33.watch.004"] = {
		"pushes a sleeve up, loses it, pushes it up once more, and never takes {g:his|her} eyes off the work.",
		"fights a losing battle with one sleeve.",
	},
	["cls.priest.heal.w33.watch.005"] = {
		"moves three steps to the left, and has a clear view.",
		"sidesteps until nothing large stands in the way.",
		"leans out sideways, a little too far, to keep one shape in sight.",
	},
	["cls.priest.heal.w33.watch.006"] = {
		"notices one arm is still raised, and takes it down like washing.",
		"lowers the arm a good while after it stopped being needed.",
	},
	["cls.priest.heal.w33.watch.007"] = {
		"crouches, to judge the matter from lower down.",
		"drops to one knee for a better look, and gets up with an opinion.",
	},
	["cls.priest.heal.w33.watch.008"] = {
		"follows one figure left, right, left, like a cat watching a moth.",
		"has eyes for one shape in the whole tangle.",
	},
	["cls.priest.heal.w33.watch.009"] = {
		"gives one small nod, to nobody.",
		"nods once at a point in the air, as if it had asked.",
	},
	["cls.priest.heal.w33.watch.010"] = {
		"clasps both hands behind {g:his|her} back, where they can't meddle any further.",
		"puts {g:his|her} hands away before they think of something else to do.",
	},
	["cls.priest.heal.w33.watch.011"] = {
		"turns to go, then comes back for a second look.",
		"gets four paces away before doubt turns {g:him|her} round.",
	},
	["cls.priest.heal.w33.watch.012"] = {
		"feels behind with one heel for clear space, without turning {g:his|her} head.",
		"backs up by touch, eyes front.",
	},
	["cls.priest.heal.w33.watch.013"] = {
		"copies the patient's stance for a moment, to learn where it pulls.",
		"leans as the patient leans, and winces in the right place.",
	},
	["cls.priest.heal.w33.watch.014"] = {
		"turns one shoulder to the din and listens for a single voice, or growl, or rattle.",
		"sorts through the noise for the one sound that matters.",
	},
	["cls.priest.heal.w33.watch.015"] = {
		"leaves two fingers raised, as if keeping a place in a book.",
		"keeps a finger in the air until the thing has taken.",
	},
	["cls.priest.heal.w33.watch.016"] = {
		"folds {g:his|her} arms, finds it's no way to work, and unfolds them.",
		"tries standing like someone who isn't worried.",
	},
	["cls.priest.heal.w33.watch.017"] = {
		"goes up on tiptoe, then says something short about tall people.",
		"stretches {g:his|her} neck to see over the commotion.",
	},
	["cls.priest.heal.w33.watch.018"] = {
		"stares without blinking, which is easy for the dead and hard on the patient.",
		"forgets to blink. Nobody mentions it.",
	},
	["cls.priest.heal.w33.watch.019"] = {
		"takes three steps back, as one does from a painting, to see the whole.",
		"looks again from farther off.",
	},
	["cls.priest.heal.w33.watch.020"] = {
		"dusts one palm against the other, like a baker who has finished with the flour.",
		"brushes off {g:his|her} palms. Next matter.",
	},
	["cls.priest.heal.w33.watch.021"] = {
		"cocks an ear, like a miller who has heard the wheel run true.",
		"listens for a creak, and hears none worth mentioning.",
	},
	["cls.priest.heal.w33.watch.022"] = {
		"Look at how they stand. The rest is talk.",
		"Hurt things lean. I look for the lean.",
		"Whoever is in pain keeps one side for themselves. Find the side.",
	},
	["cls.priest.heal.w33.watch.023"] = {
		"The quiet ones worry me more than the loud ones.",
		"Groaning I can work with. It's silence I have to go and check.",
	},
	["cls.priest.heal.w33.watch.024"] = {
		"If I can look away, it's holding. Let's see. Looking away.",
		"The test is simple: do I still want to stare?",
	},
	["cls.priest.heal.w33.watch.025"] = {
		"I know this fight well, but only from behind.",
		"Backs. I could recognize anyone by the back.",
		"Someday I'd like to see a battle from the front. No. No, I wouldn't.",
	},
	["cls.priest.heal.w33.watch.026"] = {
		"Near enough to reach, far enough to be boring. That's my spot.",
		"Let the thing think I'm scenery.",
	},
	["cls.priest.heal.w33.watch.027"] = {
		"Never mind the hurt. What do they do next? That tells me.",
		"The first move afterward says more than any answer.",
	},
	["cls.priest.heal.w33.watch.028"] = {
		"I blinked. Anything could have happened. What happened?",
		"Blinking: the most dangerous part of my trade.",
	},
	["cls.priest.heal.w33.watch.029"] = {
		"Pain hurries. When someone moves too fast for no reason, I go and look.",
		"Too brisk. Nobody healthy is that brisk.",
	},
	["cls.priest.heal.w33.watch.030"] = {
		"The big ones sway late, the small ones sway early. I watch for both.",
		"Large or small, they all tip before they drop. I look for the tip.",
	},
	["cls.priest.heal.w33.watch.031"] = {
		"Dust, noise, elbows, and somewhere in there my patient.",
		"Over there. No, that's the foe. Left a bit.",
	},
	["cls.priest.heal.w33.watch.032"] = {
		"Stop staring. It's working. Stare at your thumbs instead.",
		"Enough looking. They'll start to think something's wrong.",
	},
	["cls.priest.heal.w33.watch.033"] = {
		"It went quiet. Good quiet or bad quiet? Good, I think. Good.",
		"That's the right sort of silence. I know the other sort.",
	},
	["cls.priest.heal.w33.watch.034"] = {
		"How did this one stand before? That's what I'm mending toward.",
		"Remember them whole. Then compare.",
	},
	["cls.priest.heal.w33.watch.035"] = {
		"All these years, and I still look twice.",
		"Years of looking, and the best tool I own is still a second glance.",
	},
	["cls.priest.heal.w33.watch.036"] = {
		"I was holding my breath. I always find out afterward.",
		"Breathe out, you. It's working.",
	},
	["cls.priest.heal.w33.watch.037"] = {
		"Walk a little. Let me look.",
		"Take a few steps for me. No, the natural way.",
		"Off you go, to there and back. Humor me.",
	},
	["cls.priest.heal.w33.watch.038"] = {
		"Keep to the open! I need a clear view!",
		"Come out from there! I'm mending by guesswork!",
	},
	["cls.priest.heal.w33.watch.039"] = {
		"Don't mind me. I'm only staring.",
		"Ignore the look. I give it to doors, too.",
	},
	["cls.priest.heal.w33.watch.040"] = {
		"Don't tell me you're fine. I'll tell you if you're fine.",
		"Fine, you say. Say it standing on one leg.",
	},
	["cls.priest.heal.w33.watch.041"] = {
		"scratches {g:his|her} nose without looking away for an instant.",
		"has an itch, plainly, and no time for it.",
	},
	["cls.priest.heal.w33.watch.042"] = {
		"looks from {g:his|her} own palm to the patient and back, like someone checking an address.",
		"inspects {g:his|her} palm, as though it might have kept some.",
	},
	["cls.priest.heal.w33.watch.043"] = {
		"looks the patient over from top to bottom, then from bottom to top, in case the answer changes.",
		"checks everything twice, in both directions.",
	},
	["cls.priest.heal.w33.watch.044"] = {
		"stops {g:his|her} palm an inch short. Not everyone likes to be touched.",
		"hovers, and does not touch.",
		"offers the back of one hand first, as one does with strange dogs and proud people.",
	},
	["cls.priest.heal.w33.watch.045"] = {
		"drifts with the fight, always the same distance off, like a boat swinging on its mooring.",
		"gives ground, takes it back, and never loses the range.",
	},
	["cls.priest.heal.w33.watch.046"] = {
		"rubs {g:his|her} eyes with two knuckles and goes straight back to looking.",
		"squeezes {g:his|her} eyes shut, hard, then opens them on the same sight.",
		"shuts {g:his|her} eyes. Opens one.",
	},
	["cls.priest.heal.w33.watch.047"] = {
		"smooths the air, palm down, as one settles a nervous horse.",
		"makes a small lowering gesture: gently, gently.",
	},
	["cls.priest.heal.w33.watch.048"] = {
		"tugs at one ear, thinking it over.",
		"considers the result, chin in hand, like a move on a game board.",
		"hums a doubtful note, then a better one.",
	},
	["cls.priest.heal.w33.watch.049"] = {
		"glances at the foe, then at the patient, and the patient gets the longer look.",
		"spares the enemy a glance, no more than that.",
	},
	["cls.priest.heal.w33.watch.050"] = {
		"does it without looking, then looks, out of good manners.",
		"glances over a shoulder, finds it working, and seems to have expected nothing else.",
	},
	["cls.priest.heal.w33.watch.051"] = {
		"puts {g:his|her} head on one side, then on the other, like a hen with a riddle.",
		"leans in. Leans back. Nods.",
	},
	["cls.priest.heal.w33.watch.052"] = {
		"Nobody looks at the back row. I'd like to keep it that way.",
		"So far it hasn't noticed me. I'm told I have a forgettable outline.",
		"Nothing to see back here.",
	},
	["cls.priest.heal.w33.watch.053"] = {
		"Stare at anyone and they straighten up. So I look sideways.",
		"The honest posture is the one they use when I'm looking at my boots.",
		"Sideways. Always look sideways.",
	},
	["cls.priest.heal.w33.watch.054"] = {
		"Ask me later what the foe looked like. No idea. I was busy with its target.",
		"Was it large? Was it green? I only saw where it was aiming.",
	},
	["cls.priest.heal.w33.watch.055"] = {
		"Too close, and I see only the hurt. One pace back, and I see who's carrying it.",
		"Step back. The whole picture. Yes, that'll do.",
	},
	["cls.priest.heal.w33.watch.056"] = {
		"Some shake it off, some go very still, some pretend nothing happened. I watch the pretenders.",
		"Nobody ever just says ouch. I have to work it out.",
	},
	["cls.priest.heal.w33.watch.057"] = {
		"What I'd give for eyes in the back of my head. And one on each elbow.",
		"Two eyes. Whoever decided on two never stood at the back of a fight.",
		"Too much to watch. Watch the one.",
	},
	["cls.priest.heal.w33.watch.058"] = {
		"I've seen fence posts with a more natural stance. It'll come back.",
		"Stiff as a signpost, for now. At least it points up.",
	},
	["cls.priest.heal.w33.watch.059"] = {
		"Steady noise is good noise. I look up when the beat breaks.",
		"As long as it clatters evenly, all's well. It stopped clattering evenly.",
		"The rhythm limped. I heard it.",
	},
	["cls.priest.heal.w33.watch.060"] = {
		"Something's changed. I couldn't say what, only that it's for the better.",
		"A shade less crooked? I think so. A shade.",
	},
	["cls.priest.heal.w33.watch.061"] = {
		"My heart keeps time with somebody else's trouble.",
		"Every blow over there, a thump in here. Silly arrangement.",
	},
	["cls.priest.heal.w33.watch.062"] = {
		"Names slip away from me. How somebody stands, I keep.",
		"I'd know that outline across a crowded market, and couldn't tell you the name.",
	},
	["cls.priest.heal.w33.watch.063"] = {
		"I've looked so long I've forgotten what I was looking for. That's a good sign.",
		"I've stopped frowning. It must be working.",
		"My eyebrows have no complaints. Suspicious.",
	},
	["cls.priest.heal.w33.watch.064"] = {
		"Turn round. Now the other way. That'll do.",
		"And the far side? Present it. Thank you.",
		"Let's see you from the back.",
	},
	["cls.priest.heal.w33.watch.065"] = {
		"I've got my eyes on you! Both of them!",
		"Keep going! I haven't looked away once!",
	},
	["cls.priest.heal.w33.watch.066"] = {
		"Nobody jog my elbow.",
		"A little room, please. Elbows need room.",
	},
	["cls.priest.heal.w33.watch.067"] = {
		"Out of my line! I need to see!",
		"Whoever's in front of me, duck!",
	},
	["cls.priest.heal.w33.watch.068"] = {
		"You move better when you think I'm not looking.",
		"I turn my back for a moment and you're much healthier. Interesting.",
		"I saw that. Do it properly.",
	},
	["cls.priest.heal.w33.watch.069"] = {
		"Stand the way you stood before. No, before that.",
		"Straighter. Slower. That's the one. Keep that one.",
	},
	["cls.priest.heal.w33.watch.070"] = {
		"How many fingers? Never mind the number, I'm checking you're looking.",
		"Follow my finger. With your eyes, not with your whole head.",
		"Look left. Your other left.",
	},
	["cls.priest.heal.w33.watch.071"] = {
		"Make a noise if you need me! Any noise!",
		"Shout, growl, rattle! I'll know what it means!",
	},
	["cls.priest.heal.w33.watch.072"] = {
		"I'm turning my back now. Don't make me regret it.",
		"I'm going to look the other way. Behave.",
	},
	["cls.priest.heal.w33.weight.001"] = {
		"Nobody ordered me to do that. I checked.",
		"Not an order, not a debt. Odd, how often it's neither.",
	},
	["cls.priest.heal.w33.weight.002"] = {
		"Part of me wanted to be seen doing it. A small part, looking around.",
		"Was that kindness, or did I want an audience?",
	},
	["cls.priest.heal.w33.weight.003"] = {
		"I envy coopers.",
		"A cooper finishes a barrel and it stays finished. Imagine that.",
		"Barrels don't turn up later with a new hole and an excuse.",
	},
	["cls.priest.heal.w33.weight.004"] = {
		"Should have gone in for baking.",
		"A baker takes a bite and knows how it came out. I have to guess.",
	},
	["cls.priest.heal.w33.weight.005"] = {
		"Would I have done it for anyone? I'd like to say yes faster.",
		"And if that was a scoundrel? Then a scoundrel feels better.",
		"A villain? Possibly. Helped, anyway.",
	},
	["cls.priest.heal.w33.weight.006"] = {
		"I could ask what they've done, before helping. It would take all day.",
		"No questions about character. Someone might ask me some.",
	},
	["cls.priest.heal.w33.weight.007"] = {
		"I'll have forgotten this one soon. That bothers me.",
		"The face always goes first. What stays is some nonsense: a button, a limp.",
	},
	["cls.priest.heal.w33.weight.008"] = {
		"And if nobody needed it, who would I be?",
		"Give me a week with no one hurt and I'd start inspecting elbows.",
	},
	["cls.priest.heal.w33.weight.009"] = {
		"That cost me something. I'd rather not know what.",
		"Something's gone missing and I can't think what it was. A name, maybe. A tune.",
		"What did I just pay with?",
	},
	["cls.priest.heal.w33.weight.010"] = {
		"Arms like wet rope.",
		"Afterward I always seem to be carrying the arms of someone bigger.",
		"Who filled my sleeves with sand?",
	},
	["cls.priest.heal.w33.weight.011"] = {
		"Somebody further on gets less because of this. I know. I know.",
		"What went here can't go to the next one. Let the next one be lucky.",
		"Who goes short, because of this?",
	},
	["cls.priest.heal.w33.weight.012"] = {
		"Deserving? I'd have to hire a judge.",
		"If only the deserving got it, I'd have a very quiet life.",
		"Worthy? I'd barely pass myself.",
	},
	["cls.priest.heal.w33.weight.013"] = {
		"I don't have to like everyone I help. What a relief.",
		"You can heal someone and find them tiresome. I've done both at once.",
	},
	["cls.priest.heal.w33.weight.014"] = {
		"Ferrymen get paid before anyone steps off. Clever people.",
		"One bank, the other bank, a coin, goodbye. There's a trade for you.",
		"Fare first, then the river. Sensible.",
	},
	["cls.priest.heal.w33.weight.015"] = {
		"A shepherd shuts the gate and is finished. Where's my gate?",
		"I'd make a poor shepherd. I'd be fretting over every flock in the valley.",
	},
	["cls.priest.heal.w33.weight.016"] = {
		"If I give it all here, what do I say to the next shout?",
		"How many more have I got in me? Don't look down.",
	},
	["cls.priest.heal.w33.weight.017"] = {
		"This was meant to be the quiet job. Who said that?",
		"Every blow somebody else takes is at my door a moment later.",
	},
	["cls.priest.heal.w33.weight.018"] = {
		"Breaking things looks so much quicker.",
		"People who work with an axe know when they've finished.",
		"Nobody asks an axe to be patient.",
	},
	["cls.priest.heal.w33.weight.019"] = {
		"People look round, and find me. I'd have liked some warning.",
		"When did I become the one they turn to?",
		"Do I mind? Now and then. I'd mind more if they stopped.",
	},
	["cls.priest.heal.w33.weight.020"] = {
		"A small sour thought, right in the middle of the good deed.",
		"I resented that a little. There, admitted.",
		"Generous, yes. Gracious, no.",
	},
	["cls.priest.heal.w33.weight.021"] = {
		"I hesitated. Let's keep that between me and me.",
		"For about a blink, I didn't want to. Nobody saw. I saw.",
		"My yes arrived a little late.",
	},
	["cls.priest.heal.w33.weight.022"] = {
		"Years of this, and I couldn't name ten of them. Ten!",
		"All these years of giving. You'd expect a groove worn somewhere.",
	},
	["cls.priest.heal.w33.weight.023"] = {
		"It's the ones who argued I remember, after all these years.",
		"What stays, after so many years? Voices. Never what they said.",
	},
	["cls.priest.heal.w33.weight.024"] = {
		"Sleep, then supper, then other people's troubles. I keep getting the order wrong.",
		"I'd give all this up for one long sleep. Then I'd come back.",
	},
	["cls.priest.heal.w33.weight.025"] = {
		"My heart's pounding, and all I did was stand here and ask.",
		"Who knew that asking could leave you short of breath?",
	},
	["cls.priest.heal.w33.weight.026"] = {
		"Burned on the way out. Call it a toll.",
		"Somebody gets the good of it, and I get the sting. Fair division.",
	},
	["cls.priest.heal.w33.weight.027"] = {
		"My pockets are full of worries that aren't mine.",
		"How much of other people's trouble fits in one head? I'm finding out.",
		"Whose worry is this? Not mine.",
	},
	["cls.priest.heal.w33.weight.028"] = {
		"sets {g:his|her} feet a little wider, like someone who has just handed over a crate.",
		"stands differently now, as a porter does without the load.",
	},
	["cls.priest.heal.w33.weight.029"] = {
		"shakes out both arms, as if they had been carrying buckets.",
		"lets {g:his|her} arms hang a while and gives them time.",
	},
	["cls.priest.heal.w33.weight.030"] = {
		"presses a thumb between {g:his|her} brows and keeps it there.",
		"rubs {g:his|her} forehead with two fingers, slowly, and offers no explanation.",
	},
	["cls.priest.heal.w33.weight.031"] = {
		"sways half a step, catches it, and stays at the work.",
		"squares {g:his|her} shoulders, like someone picking the whole load up once more.",
	},
	["cls.priest.heal.w33.weight.032"] = {
		"opens {g:his|her} mouth to say what that cost, and shuts it.",
		"begins a remark, weighs it, and leaves it unsaid.",
	},
	["cls.priest.heal.w33.weight.033"] = {
		"has the look of someone who has paid and forgotten what for.",
		"wears a faint frown, like a traveler sure of having left something behind.",
	},
	["cls.priest.heal.w33.weight.034"] = {
		"pats {g:his|her} sleeves, absently, as if something were missing.",
		"checks {g:his|her} belt, then a sleeve, for whatever it is that feels lighter.",
	},
	["cls.priest.heal.w33.weight.035"] = {
		"leans on something, as if by chance.",
		"finds something to lean on and pretends to have chosen it for the view.",
	},
	["cls.priest.heal.w33.weight.036"] = {
		"lets out a long breath, and some of the day goes with it.",
		"breathes out through {g:his|her} teeth, like someone lowering a trunk.",
	},
	["cls.priest.heal.w33.weight.037"] = {
		"blinks like someone woken too early.",
		"wipes the sweat from {g:his|her} lip and behaves as if it were nothing.",
	},
	["cls.priest.heal.w33.weight.038"] = {
		"hides an unsteady hand in the opposite sleeve.",
		"watches {g:his|her} own fingers tremble, with some interest, until they give it up.",
	},
	["cls.priest.heal.w33.weight.039"] = {
		"draws back {g:his|her} fingers as if from a stove, and says nothing.",
		"winces at the giving and folds the stung hand out of sight.",
	},
	["cls.priest.heal.w33.weight.040"] = {
		"Don't ask me why. I'd have to invent something noble.",
		"Why you? You were there, and you were hurt.",
	},
	["cls.priest.heal.w33.weight.041"] = {
		"Don't tell me your name. I'd only start worrying.",
		"What do they call you? No, wait. Better if I don't know.",
	},
	["cls.priest.heal.w33.weight.042"] = {
		"Fishing. I could have gone in for fishing.",
		"There are people who sit by a pond for a living. Sit! By a pond!",
	},
	["cls.priest.heal.w33.weight.043"] = {
		"No one ever ran after a weaver shouting for help.",
		"Next time, a trade with a door I can close.",
	},
	["cls.priest.heal.w33.weight.044"] = {
		"Would you do it for me? Think it over. No hurry.",
		"You'd do the same. Don't answer too quickly.",
	},
	["cls.priest.heal.w33.weight.045"] = {
		"I'm fine. It only looks expensive.",
		"Never mind my face. It does this afterward.",
	},
	["cls.priest.heal.w33.weight.046"] = {
		"I can do that a few more times. Don't ask how few.",
		"There's more where that came from. Some.",
	},
	["cls.priest.heal.w33.weight.047"] = {
		"I've got two arms. Plan accordingly.",
		"There's one of me. I'm only mentioning it.",
	},
	["cls.priest.heal.w33.weight.048"] = {
		"If you turn out a villain, I'll be very cross.",
		"Don't make me regret it. I'm bad at regret.",
	},
	["cls.priest.heal.w33.weight.049"] = {
		"That was the last one. So was the one before.",
		"I said I'd rest. I say a lot of things.",
	},
	["cls.priest.heal.w33.weight.050"] = {
		"You won't feel the weight of it. I will. That's the arrangement.",
		"Feels like nothing? It was heavier on my side.",
	},
	["cls.priest.heal.w33.weight.051"] = {
		"If it weighs on you, carry my bag a while.",
		"Want to be even? You can do the talking for a bit.",
	},
	["cls.priest.heal.w33.weight.052"] = {
		"I could sleep for a week. Two, if nobody shouts.",
		"Give me a chair and I'll be asleep before it creaks.",
	},
	["cls.priest.heal.w33.weight.053"] = {
		"The years were meant to make it cheaper. They don't.",
		"After all these years I still can't walk past. Believe me, I've tried.",
	},
	["cls.priest.heal.w33.weight.054"] = {
		"You look better. I look like this.",
		"You got the good end of that. Enjoy it.",
	},
	["cls.priest.heal.w33.weight.055"] = {
		"Are you worth it? Don't answer. It's done.",
		"If I've helped the wrong person, tell me now. Quietly.",
	},
	["cls.priest.heal.w33.wish.001"] = {
		"I wish you a long, dull stretch of nothing at all.",
		"Boredom. That's what I wish you.",
	},
	["cls.priest.heal.w33.wish.002"] = {
		"Let the hurt be forgotten faster than it was got.",
		"With any luck, none of this gets remembered.",
	},
	["cls.priest.heal.w33.wish.003"] = {
		"Whatever you land on next time, may it be soft.",
		"Straw. Next time, fall on straw.",
	},
	["cls.priest.heal.w33.wish.004"] = {
		"Small luck, often. I'd choose that over great luck once, for anyone.",
		"A dry path, an early supper, a slow enemy. Wishes should be practical.",
		"Small luck, and plenty of it.",
	},
	["cls.priest.heal.w33.wish.005"] = {
		"Outlive me, if you'd be so kind.",
		"Do me a favor and outlast everyone, me included.",
	},
	["cls.priest.heal.w33.wish.006"] = {
		"I'd like it spent on something silly. A dance, say. Solemn things get too much of everyone's health.",
		"Let it be spent on something pleasant.",
	},
	["cls.priest.heal.w33.wish.007"] = {
		"Let trouble mislay your name.",
		"If bad luck comes knocking, I hope it gets the wrong door.",
		"Trouble, take the other fork.",
	},
	["cls.priest.heal.w33.wish.008"] = {
		"My best hope for anyone I mend: no second meeting of this sort.",
		"From here on, let me be no use at all.",
	},
	["cls.priest.heal.w33.wish.009"] = {
		"If wishes had weight, that one would need a mule.",
		"I packed too much hope into that. The words nearly burst.",
		"Too much hope for so few words.",
	},
	["cls.priest.heal.w33.wish.010"] = {
		"Be hard to catch.",
		"Be quick, be lucky, be elsewhere when it lands.",
		"Luck to you, and a fast pair of heels.",
	},
	["cls.priest.heal.w33.wish.011"] = {
		"Years of wishing people well. Some of it must have landed.",
		"How many have I wished well, over the years? I'd need a bigger head.",
	},
	["cls.priest.heal.w33.wish.012"] = {
		"What do you wish someone who already has the healing? A little sense, maybe.",
		"Healing, given. Good sense, wished for.",
	},
	["cls.priest.heal.w33.wish.013"] = {
		"Keep it. I don't want it back.",
		"It was given, not lent. Use it up.",
	},
	["cls.priest.heal.w33.wish.014"] = {
		"I can't follow everyone I mend, so I send a wish along in my place.",
		"The wish goes along. I can't.",
		"How does it turn out, I wonder, once I'm not looking?",
	},
	["cls.priest.heal.w33.wish.015"] = {
		"Let the road be kind. If it can't be kind, let it be short.",
		"A kind road, or at least a short one.",
	},
	["cls.priest.heal.w33.wish.016"] = {
		"Let this hold until the noise stops. After that I'll ask for more.",
		"Till the quiet. Only till the quiet.",
	},
	["cls.priest.heal.w33.wish.017"] = {
		"Please. It's a small word. I've leaned my whole weight on it.",
		"Please. Let it do the job.",
	},
	["cls.priest.heal.w33.wish.018"] = {
		"A blessing with no name on it. It travels lighter.",
		"I left the name off that blessing. It seems to have found its way.",
		"To whoever receives this: good health.",
	},
	["cls.priest.heal.w33.wish.019"] = {
		"Be well, be loud, be a nuisance to somebody.",
		"Go on being trouble for a long, long while.",
		"Last for ages and be insufferable.",
	},
	["cls.priest.heal.w33.wish.020"] = {
		"There's a belief that a wish said aloud goes sour. Mouth shut, then.",
		"Wishes keep better with the lid on. Cooks say that of stews, but still.",
	},
	["cls.priest.heal.w33.wish.021"] = {
		"Small teeth, short claws, poor eyesight: that's what I wish the next trouble.",
		"Whatever comes next, let it have small teeth.",
	},
	["cls.priest.heal.w33.wish.022"] = {
		"Bad aim to everyone who dislikes you.",
		"Let them throw what they like at you, and miss.",
		"Crooked arrows to your enemies.",
	},
	["cls.priest.heal.w33.wish.023"] = {
		"Was that a prayer or a wish? I've never found the fence between them.",
		"Prayer, wish, stubborn hope. I only have the one voice for all three.",
		"Half prayer, half wish. Let both halves hold.",
	},
	["cls.priest.heal.w33.wish.024"] = {
		"bends {g:his|her} head a finger's width, which seems to serve as a blessing.",
		"gives the smallest of bows and calls the blessing done.",
	},
	["cls.priest.heal.w33.wish.025"] = {
		"Asked for in return: nothing. Hoped for in secret: a great deal.",
		"I ask nothing back. I do hope, though, shamelessly.",
	},
	["cls.priest.heal.w33.wish.026"] = {
		"says a plain word of luck in the tone of someone asking for the salt.",
		"wishes well, briefly, and without any ceremony.",
	},
	["cls.priest.heal.w33.wish.027"] = {
		"mouths three short words and closes {g:his|her} fist on them.",
		"counts three wishes off in silence, and seems to think better of the third.",
	},
	["cls.priest.heal.w33.wish.028"] = {
		"Whatever good comes of it, I'll never hear. Let it come.",
		"Something decent may grow out of this, well out of my sight. I'd like to think so.",
	},
	["cls.priest.heal.w33.wish.029"] = {
		"Let the next hand held out be a friendly one.",
		"After this, some gentleness from somebody else, I hope. I can't be the only supplier.",
	},
	["cls.priest.heal.w33.wish.030"] = {
		"Deep sleep afterward, with no dreams in it. I'd wish that on anyone, myself included.",
		"Sleep. The real kind. That's my wish.",
	},
	["cls.priest.heal.w33.wish.031"] = {
		"Hot food and someone patient to complain to. I wish you both.",
		"Good soup and a good listener. My whole blessing.",
		"Eat. Grumble. Be listened to.",
	},
	["cls.priest.heal.w33.wish.032"] = {
		"raps {g:his|her} knuckles twice on {g:his|her} own skull, for want of wood.",
		"crosses two fingers behind {g:his|her} back and looks innocent.",
	},
	["cls.priest.heal.w33.wish.033"] = {
		"A wish for whoever gets hurt and never gets a song.",
		"Heroes have their toasts. I'd like one raised for everybody else who got knocked about.",
	},
	["cls.priest.heal.w33.wish.034"] = {
		"Let it last longer than my doubts do.",
		"It only has to outlast my doubts. That's asking a lot.",
	},
	["cls.priest.heal.w33.wish.035"] = {
		"Itch first, forget later. I wish you a quick later.",
		"First the itch, then nothing. Then not even the memory.",
	},
	["cls.priest.heal.w33.wish.036"] = {
		"I ask that it last. For how long? I never have the nerve to say.",
		"How long should I ask for? Long. Just long.",
	},
	["cls.priest.heal.w33.wish.037"] = {
		"Let that be the worst of it.",
		"If there's worse in store for you, I hope it gets lost on the way.",
	},
	["cls.priest.heal.w33.wish.038"] = {
		"My real wish? To be out of work.",
		"Imagine it: nobody hurt, nothing to mend, and me learning to bake.",
	},
	["cls.priest.heal.w33.wish.039"] = {
		"Everything bad, later. Much later. That's my hope for you.",
		"Later. Let all the rest come later.",
	},
	["cls.priest.heal.w33.wish.040"] = {
		"shapes a wish without sound, then tilts {g:his|her} head as though it might answer.",
		"whispers a short goodbye, to the hurt rather than to its owner.",
	},
	["cls.priest.heal.w33.wish.041"] = {
		"I hope some of my stubbornness went along with it. I have plenty.",
		"Let my stubbornness go too, the whole load.",
	},
	["cls.priest.heal.w33.wish.042"] = {
		"I wish for small things. Small things get granted.",
		"Ask small, and ask often. It wears them down, whoever they are.",
	},
	["cls.priest.heal.w33.wish.043"] = {
		"Let me be quick enough for everything I've promised.",
		"Quick enough. Make me quick enough.",
	},
	["cls.priest.heal.w33.wish.044"] = {
		"says the closing words twice: once for the wound, once for the road.",
		"repeats the last word, in case it wasn't heard.",
	},
	["cls.priest.heal.w33.wish.045"] = {
		"Light, look after this one when I'm looking elsewhere.",
		"Light, keep an eye open there. I only have the two.",
	},
	["cls.priest.heal.w33.wish.046"] = {
		"May the Light go ahead of you and move the stones.",
		"Light on your road, and fewer stones.",
	},
	["cls.priest.heal.w33.wish.047"] = {
		"I ask the Light to be kinder there than it is with me. Sometimes I think it listens.",
		"Be gentle there, Light. Save the sting for me.",
		"Spare that one, Light. Me you may burn.",
	},
	["cls.priest.heal.w33.wish.048"] = {
		"The preachers of the Forgotten Shadow would laugh at this wish. I made it anyway.",
		"Look to yourself, says the Shadow's creed. And here I go, wishing others well.",
	},
	["cls.priest.heal.w33.wish.049"] = {
		"Elune walk beside you, on the side you can't see.",
		"Elune on your blind side, always.",
		"Elune behind you, where you forget to look.",
	},
	["cls.priest.heal.w33.wish.050"] = {
		"Elune, I'm not asking for much: let that one see many moons.",
		"Many moons there, Elune. Many.",
	},
	["cls.priest.heal.w33.wish.051"] = {
		"Elune is patient with wild things and with fools. That covers nearly everyone I mend.",
		"Goddess, be patient there. I'm trying to be.",
	},
	["cls.priest.heal.w33.wish.052"] = {
		"You may lose the path. Elune won't lose you.",
		"Elune light even the path you take by mistake.",
	},
	["cls.priest.heal.w33.wish.053"] = {
		"The loa like them stubborn. So be stubborn.",
		"Give the loa a good show, and they'll want to see more of you.",
	},
	["cls.priest.heal.w33.wish.054"] = {
		"Whichever way you're pulling, loa, pull gently.",
		"Gently, loa. That one is spoken for.",
	},
	["cls.priest.heal.w33.wish.055"] = {
		"I hope the loa are in a good mood when your name comes up.",
		"Luck of the loa to you. The good kind.",
	},
	["cls.priest.heal.w33.wish.056"] = {
		"Not that one, loa. Ask me for something else.",
		"Some spirits collect the hurt. Look in another pot, loa; this one has a lid on.",
	},
	["cls.priest.heal.w33.word.001"] = {
		"There's one long word in the middle. I slow down for it, as for a bad stair.",
		"That long one nearly tripped me.",
	},
	["cls.priest.heal.w33.word.002"] = {
		"I swallowed half a syllable. It took anyway.",
		"One syllable went missing. No complaints so far.",
		"Was that the right vowel? My shoulder thinks so.",
	},
	["cls.priest.heal.w33.word.003"] = {
		"goes on moving {g:his|her} lips a little after the voice has stopped.",
		"finishes aloud, then says the last line over once more in silence.",
	},
	["cls.priest.heal.w33.word.004"] = {
		"I meant to whisper that.",
		"Too loud? It was a loud sort of hurt.",
		"Sorry. My quiet voice is the part that got hit.",
	},
	["cls.priest.heal.w33.word.005"] = {
		"taps out the meter on one knee: long, short, short, long.",
		"keeps time with a fingertip until the last beat, then lets the finger rest.",
	},
	["cls.priest.heal.w33.word.006"] = {
		"One word in there does all the work. I'd love to know which, and let the rest go home.",
		"Which bit does the mending? I daren't leave any out to check.",
	},
	["cls.priest.heal.w33.word.007"] = {
		"I put a please in. It isn't in the text.",
		"The text has no please in it. Mine does.",
	},
	["cls.priest.heal.w33.word.008"] = {
		"The ending was mostly mumbling. Confident mumbling.",
		"I hummed the part that escaped me. It's a nice tune, at least.",
	},
	["cls.priest.heal.w33.word.009"] = {
		"Pain gives me an accent. I couldn't say from where.",
		"When it hurts, all my vowels move abroad.",
	},
	["cls.priest.heal.w33.word.010"] = {
		"It's written for somebody else: him, her, that one. For me, I have to mend the grammar first.",
		"First person singular. The hardest form of that verb.",
	},
	["cls.priest.heal.w33.word.011"] = {
		"Said through my teeth. It still counts.",
		"That was a prayer. The growling was extra.",
		"Clenched jaw, clear meaning.",
	},
	["cls.priest.heal.w33.word.012"] = {
		"hums the tail of the prayer instead of speaking it, slightly off the note.",
		"lets the closing verse turn into a tune, and the tune into nothing.",
	},
	["cls.priest.heal.w33.word.013"] = {
		"There's a pause halfway through. I think the pause is the best line in it.",
		"The gap between the halves says the most.",
	},
	["cls.priest.heal.w33.word.014"] = {
		"There was a curse in the middle of that. It seems to have helped.",
		"Ignore the fourth word. That was the pain talking.",
	},
	["cls.priest.heal.w33.word.015"] = {
		"Said that flat, it could be a recipe for soup.",
		"I recited that like a list of turnips. And yet.",
	},
	["cls.priest.heal.w33.word.016"] = {
		"Halfway through, I noticed what the line actually says. I nearly stopped to listen.",
		"Oh. So that's what that line means.",
	},
	["cls.priest.heal.w33.word.017"] = {
		"The open vowels pull. The hard letters pinch. I could draw the hurt by ear.",
		"I felt that one at every consonant.",
	},
	["cls.priest.heal.w33.word.018"] = {
		"repeats the last word very low, as one bites a coin to see if it's good.",
		"says the final word twice, the second time with a small shrug.",
	},
	["cls.priest.heal.w33.word.019"] = {
		"clears {g:his|her} throat afterward, as if the solemn part had left crumbs.",
		"coughs politely once the last line is out, like a guest about to leave the table.",
	},
	["cls.priest.heal.w33.word.020"] = {
		"I couldn't spell half of what I just said.",
		"Don't ask me to write that down.",
	},
	["cls.priest.heal.w33.word.021"] = {
		"I ran out of air one word short. It met me halfway.",
		"No breath left. I thought the ending.",
	},
	["cls.priest.heal.w33.word.022"] = {
		"A hiccup, right on the solemn bit.",
		"Prayer, hiccup, prayer. All one piece.",
	},
	["cls.priest.heal.w33.word.023"] = {
		"I left out the part about being worthy. It didn't seem the moment to raise it.",
		"Skipped the verse on merit. Nothing noticed, or something was kind.",
	},
	["cls.priest.heal.w33.word.024"] = {
		"I promised I'd be careful. It was granted before I'd finished lying.",
		"I said never more. It let that pass.",
	},
	["cls.priest.heal.w33.word.025"] = {
		"So that's what I sound like when it hurts. I'd wondered.",
		"My own voice, with the varnish off.",
		"Was that me? I sounded like someone I'd help.",
	},
	["cls.priest.heal.w33.word.026"] = {
		"starts in a voice that shakes and ends in one that doesn't.",
		"begins hoarse, and by the last line has found {g:his|her} own pitch.",
	},
	["cls.priest.heal.w33.word.027"] = {
		"After all these years, the text has worn a groove in my tongue. It runs downhill by itself.",
		"Years of this. I could say it in a landslide.",
	},
	["cls.priest.heal.w33.word.028"] = {
		"Don't mind me. Talking to myself, and it's working.",
		"I talk to my elbow, and it listens. Who else can say that?",
	},
	["cls.priest.heal.w33.word.029"] = {
		"Whoever wrote this never met me, and it fits me like an old boot.",
		"Who said this first, I wonder, and where did it hurt?",
	},
	["cls.priest.heal.w33.word.030"] = {
		"Said. Heard. Enough.",
		"Asked in full, and answered.",
		"So it was asked. So let it hold.",
	},
	["cls.priest.heal.w33.word.031"] = {
		"Bone, remember your place. Skin, remember your edges.",
		"Flesh, be reminded.",
		"Come back to the shape you had.",
	},
	["cls.priest.heal.w33.word.032"] = {
		"Strictly speaking, that was a request. It had the manners of an order.",
		"I may have snapped at it. It came anyway, which is more than I would.",
	},
	["cls.priest.heal.w33.word.033"] = {
		"My mind wandered during the third verse. The mending didn't.",
		"I was thinking about boots by the end. It didn't take offense.",
	},
	["cls.priest.heal.w33.word.034"] = {
		"sets the phrases down evenly, like someone laying paving stones.",
		"gives every syllable the same weight, and hurries none of them.",
	},
	["cls.priest.heal.w33.word.035"] = {
		"Field healers say a plea for yourself should be short, or it turns into a speech.",
		"Any longer, and it's a court case.",
	},
	["cls.priest.heal.w33.word.036"] = {
		"Some hold that thanking too early stops the mending halfway. So I waited. Now: thank you.",
		"There's a belief that you mustn't say your own name in it. I coughed over mine.",
	},
	["cls.priest.heal.w33.word.037"] = {
		"speaks the opening like a complaint and the ending like an apology.",
		"mutters the whole of it sideways, out of one corner of the mouth.",
	},
	["cls.priest.heal.w33.word.038"] = {
		"Habit got me to the second line. Somewhere after that I began to mean it.",
		"My mouth started without me. I caught up by the end.",
	},
	["cls.priest.heal.w33.word.039"] = {
		"Ow. That word there, the one with the corners.",
		"One verb in there bites.",
	},
	["cls.priest.heal.w33.word.040"] = {
		"That sentence was for me. The next one's yours.",
		"I wasn't talking to you!",
		"Do you mind? I was in the middle of a line.",
	},
	["cls.priest.heal.w33.word.041"] = {
		"Only the verbs. The fine adjectives can wait for peace.",
		"Cut the preamble, kept the plea.",
	},
	["cls.priest.heal.w33.word.042"] = {
		"Keep the phrases in a row. Everything else here can be a mess.",
		"First word, second word, third. Let the noise do as it likes.",
		"My tongue stayed calm. Some part of me had to.",
	},
	["cls.priest.heal.w33.word.043"] = {
		"prays in step with {g:his|her} own feet, one word to each pace.",
		"fits the last line in between two blows, and not a letter falls out.",
	},
	["cls.priest.heal.w33.word.044"] = {
		"I couldn't hear myself in this din. Something else could.",
		"All this racket, and a mutter got through.",
	},
	["cls.priest.heal.w33.word.045"] = {
		"Make all the noise you want. I've already said my part.",
		"You bring the noise. I'll bring the sense.",
	},
	["cls.priest.heal.w33.word.046"] = {
		"It nearly got me on the comma. Rude.",
		"Who attacks a person in the middle of a vowel?",
	},
	["cls.priest.heal.w33.word.047"] = {
		"spits out the holy phrase like an insult, glaring at the foe the whole way through.",
		"prays at the top of {g:his|her} voice, straight at the enemy.",
	},
	["cls.priest.heal.w33.word.048"] = {
		"You talk with blows. I answer in verse.",
		"Hit me between lines, if you can.",
	},
	["cls.priest.heal.w33.word.049"] = {
		"tries out a different ending, frowns, and keeps the old one.",
		"gives the last gesture a flourish, then seems to think better of it.",
	},
	["cls.priest.heal.w33.word.050"] = {
		"counts the verses off on {g:his|her} fingers, and has one finger left over.",
		"stops at the end and looks back, like someone who may have dropped a line.",
	},
	["cls.priest.heal.w33.word.051"] = {
		"snaps the last syllable shut like a lid.",
		"answers the din with three short words.",
	},
	["cls.priest.heal.w33.word.052"] = {
		"says the Light's name once and plainly, like someone calling a neighbor over a fence.",
		"calls on the Light without raising {g:his|her} voice.",
	},
	["cls.priest.heal.w33.word.053"] = {
		"Much obliged, Light. I'll keep it short; you've work to do.",
		"Light, thank you. That's the whole speech.",
	},
	["cls.priest.heal.w33.word.054"] = {
		"Ow. Yes. Thank you. Ow.",
		"Light. Ouch. Light. Ouch. A short hymn.",
		"That verse reads much kinder than it feels.",
	},
	["cls.priest.heal.w33.word.055"] = {
		"grits {g:his|her} teeth at the Light's name, the part that stings, and finishes the sentence.",
		"speaks the holy words slowly, like someone eating nettles on purpose.",
	},
	["cls.priest.heal.w33.word.056"] = {
		"keeps Elune's name for the very end, and sets it down like something breakable.",
		"speaks to Elune in the tone one uses near a sleeping animal.",
	},
	["cls.priest.heal.w33.word.057"] = {
		"leaves a silence after Elune's name, long enough to be answered in.",
		"says Elune, and then for a while says nothing at all.",
	},
	["cls.priest.heal.w33.word.058"] = {
		"Elune heard me over all this noise. Did you?",
		"Lower your voice. I'm speaking with Elune.",
	},
	["cls.priest.heal.w33.word.059"] = {
		"clicks {g:his|her} tongue twice when all is said, a small courtesy to the loa.",
		"bows to the loa, once for asking and once for being heard.",
	},
	["cls.priest.heal.w33.word.060"] = {
		"mutters to the loa from the side of {g:his|her} mouth, like someone settling a wager.",
		"winks at nothing in particular once the loa have been thanked.",
	},
	["cls.priest.heal.w33.word.061"] = {
		"I'm talking with the loa. Wait your turn.",
		"The loa like a loud prayer. Keep up the racket!",
	},
	["cls.priest.heal.w33.word.062"] = {
		"Flatter the loa, then ask, then thank. I did it backward, and it still went through.",
		"I forgot to flatter the loa first. They must be in a good mood.",
	},
	["cls.priest.victory.w33.after.001"] = {
		"works {g:his|her} jaw from side to side until it remembers how to hang loose.",
		"unclenches {g:his|her} teeth.",
		"yawns once, purely for the jaw.",
	},
	["cls.priest.victory.w33.after.002"] = {
		"finds one fist still closed and opens it, finger after finger, as if there might be something inside.",
		"looks down at a clenched fist and waits for it to notice.",
		"tells one fist it may open now.",
	},
	["cls.priest.victory.w33.after.003"] = {
		"crouches to retie a bootlace, with far more care than a bootlace needs.",
		"ties a lace, unties it, ties it properly.",
	},
	["cls.priest.victory.w33.after.004"] = {
		"notices one sleeve rolled up to the elbow, frowns at it, and rolls it down.",
		"tugs down a sleeve that climbed to the elbow on business of its own.",
		"studies {g:his|her} two sleeves: one up, one down.",
	},
	["cls.priest.victory.w33.after.005"] = {
		"turns {g:his|her} head slowly to the left, then to the right, and something in the neck clicks into agreement.",
		"tips {g:his|her} head until the neck cracks.",
	},
	["cls.priest.victory.w33.after.006"] = {
		"brushes {g:his|her} shoulder clean, though there was nothing on it.",
		"flicks an invisible speck off one sleeve, with great authority.",
		"dusts off one perfectly clean knee.",
	},
	["cls.priest.victory.w33.after.007"] = {
		"straightens by degrees: knees first, then back, and the chin last of all.",
		"unbends slowly, like a letter that has been folded too long.",
		"stands up straight, in installments.",
	},
	["cls.priest.victory.w33.after.008"] = {
		"changes grip, shakes out the freed wrist, and changes back.",
		"circles one tired wrist, then the other, so as not to play favorites.",
	},
	["cls.priest.victory.w33.after.009"] = {
		"hauls {g:his|her} belt around until the buckle faces front.",
		"discovers the buckle has traveled to one hip, and walks it home with two thumbs.",
		"straightens a buckle with one knuckle.",
	},
	["cls.priest.victory.w33.after.010"] = {
		"lifts one boot to look at the sole, then the other, balancing badly.",
		"inspects the sole of a boot while hopping on its twin.",
		"scrapes one boot clean with the other.",
	},
	["cls.priest.victory.w33.after.011"] = {
		"holds one hand out flat and watches it until it has nothing more to say.",
		"stretches out {g:his|her} fingers and waits for them to settle, like birds on a fence.",
	},
	["cls.priest.victory.w33.after.012"] = {
		"folds a scrap of cloth in half, in half once more, and puts it away as if it were a document.",
		"smooths a rag flat and folds it into a very exact square.",
	},
	["cls.priest.victory.w33.after.013"] = {
		"turns {g:his|her} collar the right way out and dares anyone to have seen it.",
		"feels along a twisted collar and sets it straight by touch.",
		"tames the collar, left side first.",
	},
	["cls.priest.victory.w33.after.014"] = {
		"lowers both shoulders. One stays up, and has to be told a second time.",
		"rolls {g:his|her} shoulders back, down, and into their usual place.",
		"lets one shoulder drop, then its neighbor.",
	},
	["cls.priest.victory.w33.after.015"] = {
		"slides a thumb under a strap and eases it off the place where it has been biting.",
		"loosens a strap by one hole. The relief is visible.",
		"gives a tight strap some slack.",
	},
	["cls.priest.victory.w33.after.016"] = {
		"moves the satchel to the other shoulder, considers, and moves it back.",
		"shrugs the satchel into place; the satchel has other ideas.",
		"hoists the satchel. It sags. So be it.",
	},
	["cls.priest.victory.w33.after.017"] = {
		"brings {g:his|her} feet back together, slowly, as if that wider stance had only been on loan.",
		"realizes both feet are still planted wide, and steps out of it.",
	},
	["cls.priest.victory.w33.after.018"] = {
		"wipes one palm down {g:his|her} side, examines it, and wipes it a second time.",
		"rubs {g:his|her} palms together and wrinkles {g:his|her} nose at the result.",
		"looks at one palm, then looks elsewhere.",
	},
	["cls.priest.victory.w33.after.019"] = {
		"taps each fingertip against the thumb, counting under {g:his|her} voice, and arrives at the proper number.",
		"counts {g:his|her} fingers. Counts them over.",
	},
	["cls.priest.victory.w33.after.020"] = {
		"prods two ribs, an elbow and a knee, like a carter checking the wheels after a bad road.",
		"goes over {g:himself|herself} joint by joint with one skeptical finger.",
	},
	["cls.priest.victory.w33.after.021"] = {
		"stamps one heel, then the other, until both boots agree to fit.",
		"wiggles a foot back down into its boot.",
	},
	["cls.priest.victory.w33.after.022"] = {
		"lets the belt out one notch, considers the matter, and pulls it back in.",
		"hitches up {g:his|her} belt like someone closing a shop.",
	},
	["cls.priest.victory.w33.after.023"] = {
		"stretches one arm, stops at the sound of a seam, and lowers it with respect.",
		"lifts both arms and listens to what the cloth thinks of it.",
	},
	["cls.priest.victory.w33.after.024"] = {
		"draws circles with one ankle, first one way, then the other, listening to it.",
		"tries the ankle. It grumbles, and obeys.",
		"puts one foot down as if asking.",
	},
	["cls.priest.victory.w33.after.025"] = {
		"presses a thumb into {g:his|her} palm, as though to wake whoever is in there.",
		"kneads one numb thumb awake.",
	},
	["cls.priest.victory.w33.after.026"] = {
		"runs {g:his|her} tongue along {g:his|her} teeth, taking attendance.",
		"checks a tooth with {g:his|her} tongue. It holds.",
		"clicks two teeth together, as a test.",
	},
	["cls.priest.victory.w33.after.027"] = {
		"feels for a button that is no longer there, and keeps feeling for a while.",
		"shuts a clasp, which agrees to it on the third try.",
	},
	["cls.priest.victory.w33.after.028"] = {
		"plucks a splinter out of {g:his|her} cuff and turns it over, as if it might be signed.",
		"picks three burrs off the cloth and lines them up on one palm.",
	},
	["cls.priest.victory.w33.after.029"] = {
		"My knees got the news late. They're still braced.",
		"Somebody tell my legs it's over.",
	},
	["cls.priest.victory.w33.after.030"] = {
		"Fingers, ten. Elbows, two. Toes I'll take on trust.",
		"Head: on. Arms: one each side. The rest I'll inspect at leisure.",
		"All parts present, I think. I'll know at the first staircase.",
	},
	["cls.priest.victory.w33.after.031"] = {
		"My head is still drafting the next move. Put the pen down.",
		"Thank you, instincts. That will be all.",
	},
	["cls.priest.victory.w33.after.032"] = {
		"Everything has gone back to its proper speed. I'm the only thing still hurrying.",
		"Slow down. Nothing here is running but me.",
	},
	["cls.priest.victory.w33.after.033"] = {
		"Grit between my teeth. When did I have my mouth open?",
		"I've been chewing dust, it seems. It needs salt.",
	},
	["cls.priest.victory.w33.after.034"] = {
		"Was I shouting? My throat says I was.",
		"My voice has gone to gravel. I must have had plenty to say.",
	},
	["cls.priest.victory.w33.after.035"] = {
		"Strap. Satchel. Laces. Then thinking, if there's room.",
		"Small things first: what's loose, what's lost, what's on backward.",
	},
	["cls.priest.victory.w33.after.036"] = {
		"Don't sit. If I sit, I'll become furniture.",
		"I know this tiredness. Give it a seat and it moves in.",
	},
	["cls.priest.victory.w33.after.037"] = {
		"My breath will be back when it pleases, like a cat.",
		"Breathe in. Fine. Now the other way.",
	},
	["cls.priest.victory.w33.after.038"] = {
		"My heart is still running. Nobody's chasing you, dear.",
		"Listen to it hammer. It'll tire before I do.",
	},
	["cls.priest.victory.w33.after.039"] = {
		"I stopped to catch my breath. Old habits. There hasn't been any for a good while.",
		"I nearly sat down to pant. The body forgets it's excused.",
	},
	["cls.priest.victory.w33.after.040"] = {
		"Nothing fell off. One learns to check.",
		"Let me see: did I leave anything behind? Of myself, I mean.",
	},
	["cls.priest.victory.w33.after.041"] = {
		"The shaking comes afterward, with good manners. Let it have its turn.",
		"Now I tremble? Now? Fine. Be quick about it.",
	},
	["cls.priest.victory.w33.after.042"] = {
		"After all these years my back has earned an opinion. I only wish it were shorter.",
		"Years ago, my back used to send a warning first.",
	},
	["cls.priest.victory.w33.after.043"] = {
		"I know this minute by now, as one knows a staircase in the dark.",
		"Years of these, and the first minute after is always the same: too sharp, too slow.",
	},
	["cls.priest.victory.w33.after.044"] = {
		"Decide nothing in the first minute. Nothing thought of now is any good.",
		"Wait. This is the minute for laces, not for choices.",
	},
	["cls.priest.victory.w33.after.045"] = {
		"I'm hungry. It seems indecent, and I'm hungry all the same.",
		"First clear thought: cheese.",
	},
	["cls.priest.victory.w33.after.046"] = {
		"A moment. My knees are putting it to a vote.",
		"Patience. I'm here; my legs are still on their way.",
		"Walking? In a moment. Perhaps.",
	},
	["cls.priest.victory.w33.after.047"] = {
		"Boots, both. Pouch, shut. Dignity, pending.",
		"Arms, legs, temper. Two out of three in good order.",
		"Nothing missing but my patience.",
	},
	["cls.priest.victory.w33.after.048"] = {
		"I'm going to straighten up now. In stages.",
		"Up, back. I've seen you do it before.",
	},
	["cls.priest.victory.w33.after.049"] = {
		"My lace was undone the whole time. The whole time!",
		"All of that with one boot untied. Let's call it confidence.",
	},
	["cls.priest.victory.w33.after.050"] = {
		"I shall now do nothing, and do it thoroughly.",
		"I'll stand here and be a post.",
	},
	["cls.priest.victory.w33.after.051"] = {
		"Breathe first. Talk later.",
		"In through the nose. That's it. I give good advice, when I listen.",
	},
	["cls.priest.victory.w33.after.052"] = {
		"If I'm talking quickly, don't worry, it wears off.",
		"I chatter, afterward. Pay it no mind. Did I say that already?",
	},
	["cls.priest.victory.w33.after.053"] = {
		"Let me look myself over, and then I'm of use to people.",
		"One look at what's loose, then onward.",
	},
	["cls.priest.victory.w33.after.054"] = {
		"I'm sure that shoulder used to turn the other way too.",
		"Everything bends. Some of it on purpose.",
	},
	["cls.priest.victory.w33.fallen.001"] = {
		"Were you guarding something? It never crossed my mind to ask.",
		"What were you hiding from me? Keep it.",
	},
	["cls.priest.victory.w33.fallen.002"] = {
		"No cheering over this one. A nod will do.",
		"No trophies. I mean it.",
	},
	["cls.priest.victory.w33.fallen.003"] = {
		"I find the fallen guilty of poor timing. Sentence already served.",
		"The charge was bad temper. Call it paid.",
	},
	["cls.priest.victory.w33.fallen.004"] = {
		"If a bard asks, it was twice that size and three times as angry.",
		"When I tell this one, it will be bigger.",
	},
	["cls.priest.victory.w33.fallen.005"] = {
		"Seen from over there, I was the monster. I keep forgetting there are two sides to look from.",
		"What did it take me for? Nothing good.",
	},
	["cls.priest.victory.w33.fallen.006"] = {
		"What did it do when it wasn't fighting? I'll never know, and it bothers me.",
		"It must have had dull hours too.",
		"I only ever saw it at its worst.",
	},
	["cls.priest.victory.w33.fallen.007"] = {
		"None of the prayers I know fits a thing like that. I'll have to take one in at the waist.",
		"Which prayer goes with that? I try three.",
		"The prayer is too big for it. I say half.",
	},
	["cls.priest.victory.w33.fallen.008"] = {
		"Hating it would take longer than the fight did.",
		"I look for the hatred and find only some leftover noise.",
		"Hate? Too much upkeep.",
	},
	["cls.priest.victory.w33.fallen.009"] = {
		"Pity is a step, and I'd be the one standing on it. I'll stay on the level.",
		"No pity. It only makes me feel taller.",
	},
	["cls.priest.victory.w33.fallen.010"] = {
		"Something it was in the middle of will stay half done.",
		"It was on its way somewhere, perhaps. It's late for good now.",
	},
	["cls.priest.victory.w33.fallen.011"] = {
		"However it saw the world, nothing sees it quite that way now.",
		"A whole way of seeing has gone out. I never asked what it was like.",
	},
	["cls.priest.victory.w33.fallen.012"] = {
		"In all that fury it looked larger. So do I, I expect.",
		"It takes up less room, now it's quiet.",
	},
	["cls.priest.victory.w33.fallen.013"] = {
		"A little earlier, a little to the left, and it would never have known about me.",
		"Ten paces further off, and it would still be going about its business.",
		"So little had to go differently.",
	},
	["cls.priest.victory.w33.fallen.014"] = {
		"If it was afraid, it hid it better than I did.",
		"Was it afraid? I was too busy to notice.",
		"I hope the fury left no room for fear.",
	},
	["cls.priest.victory.w33.fallen.015"] = {
		"Passing judgment isn't for me. I was half of the quarrel.",
		"Judge it? I'm hardly neutral.",
		"Guilty or not, the case is closed.",
	},
	["cls.priest.victory.w33.fallen.016"] = {
		"No, I won't soften it. It was dangerous, and now it isn't. I'll stand by that.",
		"Dangerous, and now not. Good work.",
	},
	["cls.priest.victory.w33.fallen.017"] = {
		"Somebody, somewhere, will have an easier time of it and never know why.",
		"Something smaller can stop hiding now.",
	},
	["cls.priest.victory.w33.fallen.018"] = {
		"I'll have forgotten this one before long. That ought to bother me more than it does.",
		"I'll forget you. Apologies in advance.",
	},
	["cls.priest.victory.w33.fallen.019"] = {
		"It had no last words, or none that I understood.",
		"Perhaps it said something at the end. I was talking over it.",
		"No last words that I caught.",
	},
	["cls.priest.victory.w33.fallen.020"] = {
		"My fault, its fault, bad luck. I shuffle the three and none of them stays on top.",
		"Whose fault? I have three answers and no favorite.",
	},
	["cls.priest.victory.w33.fallen.021"] = {
		"I catch myself waiting for it to get up.",
		"It isn't getting up. I've looked twice.",
		"Down. Really down? Yes, down.",
	},
	["cls.priest.victory.w33.fallen.022"] = {
		"I'm sorry for it, and I'm relieved it's down. There's room for both.",
		"Relieved, then sorry. In that order.",
	},
	["cls.priest.victory.w33.fallen.023"] = {
		"I keep feeling for the regret, as one does for a loose tooth. Nothing wobbles.",
		"No regret so far. I'll look in on it later.",
	},
	["cls.priest.victory.w33.fallen.024"] = {
		"All that obstinacy. Pointed elsewhere, it could have held up a bridge.",
		"All that effort, and nowhere left to put it.",
	},
	["cls.priest.victory.w33.fallen.025"] = {
		"Nothing starts out like that. Something went wrong with it long before I came along.",
		"Something did the damage. I only met the result.",
	},
	["cls.priest.victory.w33.fallen.026"] = {
		"Perhaps talking would have settled it. In what language, though?",
		"A few words might have done it. Which ones?",
	},
	["cls.priest.victory.w33.fallen.027"] = {
		"Its troubles are all over. Mine are down by one.",
		"That settles every one of its problems, and one of mine.",
	},
	["cls.priest.victory.w33.fallen.028"] = {
		"I make myself look. A loser is owed that much.",
		"Look at it properly, once. Then go.",
		"Looking away would be easier. I look.",
	},
	["cls.priest.victory.w33.fallen.029"] = {
		"Nothing personal, as far as I can tell. That almost makes it worse.",
		"I have several reasons to dislike it. All practical.",
	},
	["cls.priest.victory.w33.fallen.030"] = {
		"Among the last things it met in this world: me. Not much of a send-off.",
		"Of all the company to end its days in: mine.",
	},
	["cls.priest.victory.w33.fallen.031"] = {
		"Endings are untidy. Nobody sweeps the floor first.",
		"So that's an ending, from this side: untidy, and no explanation given.",
	},
	["cls.priest.victory.w33.fallen.032"] = {
		"I don't need to think it wicked. It was in the way, and so was I.",
		"Wicked? No idea. In the way, certainly.",
	},
	["cls.priest.victory.w33.fallen.033"] = {
		"I'd rather not hear what it was called.",
		"Its name? No, thank you. It's lighter this way.",
	},
	["cls.priest.victory.w33.fallen.034"] = {
		"What would it have said over me? Something shorter, probably.",
		"Had I lost, would it have stopped to think? I doubt it.",
	},
	["cls.priest.victory.w33.fallen.035"] = {
		"Years of foes, and I could describe perhaps ten of them.",
		"So many by now. I ought to be able to tell them apart.",
	},
	["cls.priest.victory.w33.fallen.036"] = {
		"counts to ten with both eyes on what lies there, and only then turns {g:his|her} back.",
		"counts to ten before trusting it to stay down.",
	},
	["cls.priest.victory.w33.fallen.037"] = {
		"sets a copper down beside the loser, considers it, and pockets it after all.",
		"leaves a copper by what's left, then comes back for it.",
		"studies a copper, studies the fallen, keeps the copper.",
	},
	["cls.priest.victory.w33.fallen.038"] = {
		"goes around the fallen, never over, though it costs a few more steps.",
		"takes the long way around what's left.",
		"will not step over the fallen.",
	},
	["cls.priest.victory.w33.fallen.039"] = {
		"spreads a scrap of cloth over what's left. It covers very little.",
		"covers what one scrap of cloth can cover.",
	},
	["cls.priest.victory.w33.fallen.040"] = {
		"bows to the fallen, a little lower than the fight deserved.",
		"gives the loser a nod, as to an equal.",
		"salutes the fallen with two fingers.",
	},
	["cls.priest.victory.w33.fallen.041"] = {
		"walks once around the fallen without a word, and stops where {g:he|she} began.",
		"walks one slow circle around the loser.",
	},
	["cls.priest.victory.w33.fallen.042"] = {
		"counts on {g:his|her} fingers the good things to be said of the fallen, and stops at two.",
		"looks for something kind to say. It takes a while.",
	},
	["cls.priest.victory.w33.fallen.043"] = {
		"tilts {g:his|her} head, as if the other side might have something to add.",
		"waits for an answer, gets none, and nods at it.",
		"allows some time for a reply.",
	},
	["cls.priest.victory.w33.fallen.044"] = {
		"sets one small stone upon another where the fight ended, and waits to see if they hold.",
		"leaves a small stone there, flat side up.",
	},
	["cls.priest.victory.w33.fallen.045"] = {
		"nudges the fallen with the toe of one boot, then begs its pardon.",
		"prods what's left, and apologizes for prodding.",
	},
	["cls.priest.victory.w33.fallen.046"] = {
		"raises a hand for silence, although nobody is arguing any more.",
		"lays a finger to {g:his|her} lips, as one does after telling a secret.",
		"motions the quarrel to be quiet.",
	},
	["cls.priest.victory.w33.fallen.047"] = {
		"looks at the fallen as one looks at a letter that arrived too late.",
		"looks for a while, as at a shut door.",
	},
	["cls.priest.victory.w33.fallen.048"] = {
		"draws one heel across the ground between {g:himself|herself} and what lies there: the quarrel stays on that side.",
		"marks a short line with one heel. It ends there.",
	},
	["cls.priest.victory.w33.fallen.049"] = {
		"breaks a crust in two, leaves half beside the fallen, and pockets the rest.",
		"leaves half a crust there, as some travelers do.",
	},
	["cls.priest.victory.w33.fallen.050"] = {
		"turns down {g:his|her} cuffs before the last word, as one tidies up for a visit.",
		"straightens up, as for company.",
	},
	["cls.priest.victory.w33.fallen.051"] = {
		"Does the Light reach as far as that one? It reaches me, so it isn't choosy.",
		"Would the Light have taken it in? I never thought to wonder sooner.",
	},
	["cls.priest.victory.w33.fallen.052"] = {
		"There it is, the quiet that was promised to me too. Mine got interrupted.",
		"It gets to stay down. Some have all the luck.",
		"No one will wake it. I nearly say: good.",
	},
	["cls.priest.victory.w33.fallen.053"] = {
		"Does Elune grieve for both sides of a fight? It must leave her very little time.",
		"Elune doesn't take sides, I think. I did.",
	},
	["cls.priest.victory.w33.fallen.054"] = {
		"Some loa may have been fond of that one. I'd better be polite, just in case.",
		"Was it a favorite of some loa? Manners, then.",
		"No offense to any loa. None at all.",
	},
	["cls.priest.victory.w33.lastword.001"] = {
		"I had a speech ready. You might have waited.",
		"There was a speech. Never mind.",
		"I'll skip to the end: farewell.",
	},
	["cls.priest.victory.w33.lastword.002"] = {
		"Nobody told me your name, so I'm lending you one. Keep it.",
		"I'll call you Trouble. Better than nothing.",
		"You get a name from me: Hardhead.",
	},
	["cls.priest.victory.w33.lastword.003"] = {
		"I won't say sorry. You'd know I didn't mean it.",
		"No apologies. Only good manners: farewell.",
	},
	["cls.priest.victory.w33.lastword.004"] = {
		"I am sorry. It changes nothing, so take it for what it is.",
		"Sorry. I mean it, for what that's worth.",
		"This is the part where I'm sorry.",
	},
	["cls.priest.victory.w33.lastword.005"] = {
		"It would not be told. Put that on the stone, if there's ever a stone.",
		"Short epitaph: wouldn't listen.",
		"Here ended a great deal of obstinacy.",
	},
	["cls.priest.victory.w33.lastword.006"] = {
		"You did that rather well, except for the end.",
		"Well fought. I won't say it twice.",
	},
	["cls.priest.victory.w33.lastword.007"] = {
		"Whatever was between you and me stops here. I'm letting go of my half.",
		"No grudge. I've nowhere to keep one.",
	},
	["cls.priest.victory.w33.lastword.008"] = {
		"I won't pity you. After a fight like that it would be rude.",
		"No tears from me. You'd have wasted none.",
	},
	["cls.priest.victory.w33.lastword.009"] = {
		"One shouldn't speak ill of the fallen. So: silence.",
		"I'll say something nice about you. Give me a moment.",
		"In your favor: you were punctual.",
	},
	["cls.priest.victory.w33.lastword.010"] = {
		"If anyone asks, you made a dreadful fuss.",
		"I'll tell it in your favor. Slightly.",
	},
	["cls.priest.victory.w33.lastword.011"] = {
		"Was it worth it? No, don't get up.",
		"So what was all that about? Nothing? Keep it, then.",
	},
	["cls.priest.victory.w33.lastword.012"] = {
		"Any objections? None. Then it's settled.",
		"Nothing to add? Then the matter is closed.",
		"Silence counts as agreement.",
	},
	["cls.priest.victory.w33.lastword.013"] = {
		"Take my anger with you. I've no further use for it.",
		"The anger was mine. You can have it.",
	},
	["cls.priest.victory.w33.lastword.014"] = {
		"Field healers say a fallen foe is owed three words. Here they are: that will do.",
		"Three words, as custom has it: enough, enough, enough.",
	},
	["cls.priest.victory.w33.lastword.015"] = {
		"I don't hate you. I checked.",
		"Hate you? I'd barely met you.",
		"You and I could have skipped all this.",
	},
	["cls.priest.victory.w33.lastword.016"] = {
		"You could have had a duel, a crowd, horns. You got a priest.",
		"You deserved trumpets. You got me.",
		"No trumpets. I could hum something.",
	},
	["cls.priest.victory.w33.lastword.017"] = {
		"If there's another side, try starting with hello.",
		"Wherever you're headed, knock first.",
		"Next time, say hello. It saves trouble.",
	},
	["cls.priest.victory.w33.lastword.018"] = {
		"If you had debts, I declare them paid.",
		"Nothing owed either way. Off you go.",
	},
	["cls.priest.victory.w33.lastword.019"] = {
		"Let what was cruel in it stop here, and the rest go free.",
		"May the worst of you end here.",
	},
	["cls.priest.victory.w33.lastword.020"] = {
		"I'll keep my voice down. You've had your share of noise.",
		"I'll whisper it. The din is over.",
	},
	["cls.priest.victory.w33.lastword.021"] = {
		"Epitaph, in short: it meant it.",
		"Whatever it was doing, it was doing it in earnest. That deserves a line somewhere.",
	},
	["cls.priest.victory.w33.lastword.022"] = {
		"In some villages, I've heard, they turn a cup over for a fallen enemy. I have only a thought to turn over.",
		"No cup to turn over for it, as some do. A thought, then.",
	},
	["cls.priest.victory.w33.lastword.023"] = {
		"There's a belief that a foe forgiven at once can't follow you. I'm forgiving as fast as I can.",
		"Forgive it quickly, the saying goes, or it follows you. Fine. Forgiven.",
	},
	["cls.priest.victory.w33.lastword.024"] = {
		"If it has to come back, let it be as something slow and far away.",
		"Next time, try being a shrub.",
		"Come back as moss. Moss is peaceful.",
	},
	["cls.priest.victory.w33.lastword.025"] = {
		"After all these years I still look for something to say to them. The words keep getting shorter.",
		"Years of this, and I still stop for each one.",
	},
	["cls.priest.victory.w33.lastword.026"] = {
		"I keep one good word aside for every foe. This time the word is perseverance.",
		"One good word for it: thorough.",
		"One good word. Give me time.",
	},
	["cls.priest.victory.w33.lastword.027"] = {
		"starts one prayer, looks at what is lying there, and starts a different one.",
		"changes prayers halfway, with a small frown.",
	},
	["cls.priest.victory.w33.lastword.028"] = {
		"walks off, stops, comes back, adds one more word, and goes for good.",
		"comes back for one last word.",
	},
	["cls.priest.victory.w33.lastword.029"] = {
		"crouches to say {g:his|her} few words from close by and not from above.",
		"gets down low before saying it.",
	},
	["cls.priest.victory.w33.lastword.030"] = {
		"wags a finger at the late nuisance, then looks at the finger as if it had no manners.",
		"has a few sharp words for the loser, then a softer one.",
	},
	["cls.priest.victory.w33.lastword.031"] = {
		"traces a word on the ground, and tells nobody which.",
		"traces one word with a fingertip, then wipes it away.",
	},
	["cls.priest.victory.w33.lastword.032"] = {
		"begins a solemn phrase, loses the end of it, and lets the beginning do.",
		"opens {g:his|her} mouth for an epitaph and settles for a shrug.",
		"coughs politely. That was the epitaph.",
	},
	["cls.priest.victory.w33.lastword.033"] = {
		"Light, look this one over yourself. You're fairer than I am after a fight.",
		"Light, this one is yours to sort out.",
		"Light, use better scales than mine.",
	},
	["cls.priest.victory.w33.lastword.034"] = {
		"Light, let it stay down. I can tell you how the other thing goes.",
		"Stay down. Getting up is overrated; I've tried it.",
	},
	["cls.priest.victory.w33.lastword.035"] = {
		"asks the Light to be patient with the fallen and then, lower, with {g:him|her} as well.",
		"gives the fallen's case to the Light, briefly.",
	},
	["cls.priest.victory.w33.lastword.036"] = {
		"I've put in a word with the Light for you. Don't make me look foolish.",
		"The Light has heard about you. From me, politely.",
	},
	["cls.priest.victory.w33.lastword.037"] = {
		"Elune, lead it somewhere kinder than the path that crossed mine.",
		"Elune, it's yours. Go gently with it.",
		"Be good to it, Elune. I wasn't.",
	},
	["cls.priest.victory.w33.lastword.038"] = {
		"says Elune's name over the fallen, as softly as one pulls a door to.",
		"whispers to Elune, and nods toward the fallen.",
	},
	["cls.priest.victory.w33.lastword.039"] = {
		"Elune saw how it ended. I wish I'd had something better to show her.",
		"Elune, I'm not proud of this one.",
	},
	["cls.priest.victory.w33.lastword.040"] = {
		"Elune, if it left a prayer unsaid, take one of mine in its place.",
		"One of my prayers goes to it, Elune. I have spares.",
	},
	["cls.priest.victory.w33.lastword.041"] = {
		"Go softly now. Elune is listening.",
		"Make your complaint to Elune. She has more patience than I do.",
		"Elune hears the losers too.",
	},
	["cls.priest.victory.w33.lastword.042"] = {
		"Loa, somebody's on the way to you. Be civil.",
		"Loa, company's coming. I'd move the breakables.",
		"Loa, this one bites. Maybe.",
	},
	["cls.priest.victory.w33.lastword.043"] = {
		"The loa will want to know what it was like. I'll say: pigheaded. They enjoy that.",
		"What do I tell the loa? That it tried.",
	},
	["cls.priest.victory.w33.lastword.044"] = {
		"mutters to the loa which way the fallen went, and points, to be helpful.",
		"tells the loa, in two words, who is coming.",
	},
	["cls.priest.victory.w33.lastword.045"] = {
		"Take it up with the loa. There's a line, and I'm in it too.",
		"Complain to the loa. Everybody does.",
	},
	["cls.priest.victory.w33.lastword.046"] = {
		"The loa like to hear things from whoever did them. So: I was there, I helped, it's over.",
		"Better the loa hear it from me. It's over.",
	},
	["cls.priest.victory.w33.quiet.001"] = {
		"pats {g:his|her} pouches one after another and gives each a small nod.",
		"checks every pocket, and the first one twice.",
		"counts the pockets. All still pockets.",
	},
	["cls.priest.victory.w33.quiet.002"] = {
		"says something far too loud, stops, and says it over in an ordinary voice.",
		"clears {g:his|her} throat and tries out a quieter voice.",
		"coughs, and starts over more softly.",
	},
	["cls.priest.victory.w33.quiet.003"] = {
		"tilts {g:his|her} head and listens for one more sound. It does not come.",
		"holds still, waiting for a noise that has already finished.",
		"listens. Nothing. Nods.",
	},
	["cls.priest.victory.w33.quiet.004"] = {
		"traces the path {g:his|her} feet took, from there to here, and raises an eyebrow at the distance.",
		"looks back at where {g:he|she} started. It is farther than it felt.",
	},
	["cls.priest.victory.w33.quiet.005"] = {
		"goes on moving {g:his|her} lips for a while after the words have run out, then closes {g:his|her} mouth.",
		"mouths the tail of a finished prayer.",
	},
	["cls.priest.victory.w33.quiet.006"] = {
		"turns one slow full circle, the way people look over a room before leaving it.",
		"looks left, behind, right, and only then down at {g:himself|herself}.",
	},
	["cls.priest.victory.w33.quiet.007"] = {
		"laughs once, very short, and seems surprised by the sound.",
		"lets out half a laugh and leaves it there.",
	},
	["cls.priest.victory.w33.quiet.008"] = {
		"turns out a pocket. Crumbs, lint, one small pebble. Keeps the pebble.",
		"empties a cuff of grit, a surprising amount of it.",
		"finds a crumb, and eats it.",
	},
	["cls.priest.victory.w33.quiet.009"] = {
		"hums one flat note, stops, and tries it lower.",
		"hums two bars of nothing in particular, to see if the voice still goes there.",
		"whistles two notes, both of them wrong.",
	},
	["cls.priest.victory.w33.quiet.010"] = {
		"walks three steps, stops, pats the satchel, and walks on.",
		"sets off, halts, checks for something, sets off once more.",
		"turns to go, then turns to check.",
	},
	["cls.priest.victory.w33.quiet.011"] = {
		"says {g:his|her} own name under {g:his|her} voice, like someone trying a key in a lock.",
		"tries {g:his|her} own name. It fits.",
	},
	["cls.priest.victory.w33.quiet.012"] = {
		"opens {g:his|her} mouth for something solemn, and scratches {g:his|her} chin instead.",
		"raises a finger to make a remark. The remark has gone.",
		"begins a sentence and lets it go.",
	},
	["cls.priest.victory.w33.quiet.013"] = {
		"bends over the open satchel and stands upright whatever has fallen on its side.",
		"sets the inside of the satchel in order, small things first.",
	},
	["cls.priest.victory.w33.quiet.014"] = {
		"stares at one spot for a long moment, then returns from it, blinking.",
		"looks at nothing, steadily, until nothing looks away.",
	},
	["cls.priest.victory.w33.quiet.015"] = {
		"scratches {g:his|her} nose at last, with the air of someone who has been waiting since the first blow.",
		"attends, finally, to an itch between the shoulders.",
		"scratches one elbow with real devotion.",
	},
	["cls.priest.victory.w33.quiet.016"] = {
		"draws both sleeves down to the wrists in one motion, like a curtain.",
		"squares {g:his|her} cuffs, left, then right, and the matter is closed.",
	},
	["cls.priest.victory.w33.quiet.017"] = {
		"sniffs at {g:his|her} own sleeve and regrets the curiosity.",
		"looks for the source of a scorched smell, beginning with {g:his|her} own hem.",
	},
	["cls.priest.victory.w33.quiet.018"] = {
		"leans forward, hands on knees, and studies {g:his|her} boots for a while.",
		"bends double, stays there, and comes up in {g:his|her} own good time.",
	},
	["cls.priest.victory.w33.quiet.019"] = {
		"shifts {g:his|her} weight from foot to foot, as if choosing which to trust.",
		"stands on one leg, then the other, and settles for both.",
		"rocks on both heels, back and forth.",
	},
	["cls.priest.victory.w33.quiet.020"] = {
		"catches {g:himself|herself} still glaring, and puts the face away.",
		"lets the scowl go, one eyebrow after the other.",
		"practices a milder face.",
	},
	["cls.priest.victory.w33.quiet.021"] = {
		"folds {g:his|her} arms, finds it too stern, and unfolds them.",
		"tries standing at ease. It needs work.",
	},
	["cls.priest.victory.w33.quiet.022"] = {
		"steps around one spot with care, as people do where a floor has just been washed.",
		"goes the long way round, and quietly.",
	},
	["cls.priest.victory.w33.quiet.023"] = {
		"The small sounds come back first. A buckle. A boot. Me.",
		"So that's what my sleeves sound like. I'd lost them under all that noise.",
	},
	["cls.priest.victory.w33.quiet.024"] = {
		"I had a thought in hand before all that. Where did I set it down?",
		"What was I doing, before? Something dull. I'd like it back.",
		"Where was I? No, truly, where?",
	},
	["cls.priest.victory.w33.quiet.025"] = {
		"This quiet is larger than the one before. Or I'm standing in it differently.",
		"Was it always this quiet? I must have stopped noticing.",
	},
	["cls.priest.victory.w33.quiet.026"] = {
		"All through it I kept noticing one loose button. Of all things to keep.",
		"I couldn't describe that fight. I could draw you every crease in my left sleeve.",
	},
	["cls.priest.victory.w33.quiet.027"] = {
		"How long was that? A verse, or a whole supper?",
		"It felt long. They always feel long, and then they fit in a sentence.",
	},
	["cls.priest.victory.w33.quiet.028"] = {
		"Something in the satchel rattles that didn't rattle before. I'd rather not open it.",
		"That was the sound of one thing becoming two. In my bag, naturally.",
		"New rattle in the bag. Wonderful.",
	},
	["cls.priest.victory.w33.quiet.029"] = {
		"This boot squeaks. Did it always?",
		"One squeaking boot. How stealthy I must have been.",
		"Squeak. Yes, thank you, I heard.",
	},
	["cls.priest.victory.w33.quiet.030"] = {
		"Color comes back from the edges inward. I hadn't noticed it leave.",
		"I can see sideways now. For a while there was only straight ahead.",
	},
	["cls.priest.victory.w33.quiet.031"] = {
		"Did I start all the way over there? I don't remember any of the walking.",
		"My feet moved me without asking.",
	},
	["cls.priest.victory.w33.quiet.032"] = {
		"Nobody ever says what to do with your face afterward.",
		"What expression am I wearing? Better change it, to be safe.",
		"I can stop scowling now. Slowly.",
	},
	["cls.priest.victory.w33.quiet.033"] = {
		"I was counting something. I got as far as fourteen. Fourteen what?",
		"I've kept a careful count, and I have no idea of what.",
	},
	["cls.priest.victory.w33.quiet.034"] = {
		"Leave the silence be. It doesn't need filling.",
		"No words for a minute. I've used a great many.",
		"Let it stay quiet. I'd only spoil it.",
	},
	["cls.priest.victory.w33.quiet.035"] = {
		"I want to tidy something. Anything. A shelf would be ideal.",
		"An odd wish to fold cloth. It must be over, then.",
	},
	["cls.priest.victory.w33.quiet.036"] = {
		"Why am I shouting? There. This is how I normally talk.",
		"Was that loud? It felt loud. I'll whisper for a bit.",
	},
	["cls.priest.victory.w33.quiet.037"] = {
		"Is that it? That's it.",
		"Over? Over. I'd like that in writing.",
	},
	["cls.priest.victory.w33.quiet.038"] = {
		"Nobody say anything clever for a minute. That includes me.",
		"One minute of no remarks, please.",
	},
	["cls.priest.victory.w33.quiet.039"] = {
		"Listen. Nothing. What a lovely lot of nothing.",
		"Hear that? No. Exactly.",
	},
	["cls.priest.victory.w33.quiet.040"] = {
		"How does a sleeve end up inside out? While I'm wearing it?",
		"This buckle was on the other side.",
	},
	["cls.priest.victory.w33.quiet.041"] = {
		"Ask me later. Nothing with numbers.",
		"I can answer yes or no. Whole sentences, later.",
	},
	["cls.priest.victory.w33.quiet.042"] = {
		"Who moved my satchel? Oh. I'm wearing it.",
		"I had a button here. I was fond of that button.",
	},
	["cls.priest.victory.w33.quiet.043"] = {
		"Something smells singed. Let it not be me.",
		"Is that scorched cloth? Please let it be someone else's.",
	},
	["cls.priest.victory.w33.quiet.044"] = {
		"Let me look at something boring for a while.",
		"I need a wall to stare at. Any wall.",
	},
	["cls.priest.victory.w33.quiet.045"] = {
		"I bit my tongue. Literally, for once.",
		"Ow. My own elbow. The only thing I didn't see coming.",
	},
	["cls.priest.victory.w33.quiet.046"] = {
		"Softly now. There's been enough noise.",
		"Quiet voices for a while. Mine first.",
	},
	["cls.priest.victory.w33.twohands.001"] = {
		"The gardener prunes too, I tell myself. The gardener never had a hedge argue back.",
		"Call it pruning. The hedge may disagree.",
	},
	["cls.priest.victory.w33.twohands.002"] = {
		"Gentle by trade. I never said by nature.",
		"I have a very kind voice. People stop listening there.",
	},
	["cls.priest.victory.w33.twohands.003"] = {
		"A door lets people in and keeps things out, and nobody calls it two-faced.",
		"Let in, shut out. A door does both before breakfast.",
	},
	["cls.priest.victory.w33.twohands.004"] = {
		"Those I've tended: would they still let me near, if they had watched that?",
		"I'd want this seen by no one I mean to comfort later.",
	},
	["cls.priest.victory.w33.twohands.005"] = {
		"After this I want to do one harmless thing. Fold a cloth. Straighten a chair.",
		"Give me something to fold. Anything.",
	},
	["cls.priest.victory.w33.twohands.006"] = {
		"puts {g:his|her} gentle face back on, piece by piece: first the brow, then the mouth, the eyes last.",
		"folds both arms into the sleeves: the very picture of harmlessness.",
	},
	["cls.priest.victory.w33.twohands.007"] = {
		"It worries me how quiet I go inside. The same quiet I bring to a sickbed.",
		"So calm, all through it. Where did I learn to be that calm?",
	},
	["cls.priest.victory.w33.twohands.008"] = {
		"Kindness needs guarding, I say. How handy that I'm the guard, and also the judge.",
		"I guard what I love. A useful sentence. I should watch how often I use it.",
	},
	["cls.priest.victory.w33.twohands.009"] = {
		"Salt keeps, and salt stings. Nobody asks the salt to choose.",
		"I must be a kind of salt.",
	},
	["cls.priest.victory.w33.twohands.010"] = {
		"Comfort on one page, ruin on the next, and I never lose my place. Who bound this book?",
		"Same book, both chapters. I read aloud rather well.",
	},
	["cls.priest.victory.w33.twohands.011"] = {
		"Patient, yes. Never mistake it for harmless.",
		"I'm slow to anger. Slow things arrive too.",
		"I ask nicely. Once.",
	},
	["cls.priest.victory.w33.twohands.012"] = {
		"clears {g:his|her} throat and tries {g:his|her} soothing voice, softly, as if to check it still works.",
		"tries out a kindly smile, approves of it, and packs it away.",
	},
	["cls.priest.victory.w33.twohands.013"] = {
		"I talk of lives as precious, and I do mean it. I meant it all the way through that, too.",
		"Every life is dear, I say. I'll say it more quietly for a while.",
	},
	["cls.priest.victory.w33.twohands.014"] = {
		"Is this a talent or a warning? I'd ask somebody, if I were sure of wanting the answer.",
		"A gift, they'd call it. Which kind?",
	},
	["cls.priest.victory.w33.twohands.015"] = {
		"Two trades, one apron. I'd only like to know which one's customers are talking about me.",
		"Two trades, and I'm only asked about one. I let people choose which.",
	},
	["cls.priest.victory.w33.twohands.016"] = {
		"There was a time this left me shaking. I'm not sure I like what replaced it.",
		"It costs me less than it used to. I'd like to know who's paying.",
	},
	["cls.priest.victory.w33.twohands.017"] = {
		"The living expect a healer or a horror. I save them the trouble of guessing.",
		"Dead, devout and dangerous. I should have it embroidered.",
	},
	["cls.priest.victory.w33.twohands.018"] = {
		"I also do weddings.",
		"And now, back to being lovely.",
		"Right after this, I'm nice again. Watch.",
	},
	["cls.priest.victory.w33.twohands.019"] = {
		"Tender-hearted, people say. Tender things grow a rind.",
		"A soft heart needs a hard crust. Mine has come out rather crisp.",
	},
	["cls.priest.victory.w33.twohands.020"] = {
		"I keep saying I only defend. My defense has a long reach.",
		"Defense, I call it. It walked a fair way to meet trouble.",
	},
	["cls.priest.victory.w33.twohands.021"] = {
		"lets the stern look drain from {g:his|her} face, and seems in no hurry to choose the next one.",
		"rubs at the hard line of {g:his|her} mouth with a thumb until it softens.",
	},
	["cls.priest.victory.w33.twohands.022"] = {
		"What frightens me isn't the anger. It's how good its manners are.",
		"I do have a temper. I keep it folded, with the good linen.",
	},
	["cls.priest.victory.w33.twohands.023"] = {
		"Bring me something broken. I've had my fill of the other thing.",
		"Now I'd like to fix something. Anything. A bucket.",
	},
	["cls.priest.victory.w33.twohands.024"] = {
		"I ask for strength and never mention what it's for. It must have been noticed by now.",
		"The words never ask what I want them for. I wish they would, once.",
	},
	["cls.priest.victory.w33.twohands.025"] = {
		"sighs like someone interrupted halfway through a kindness, and looks for where it was left.",
		"puts on an innocent look. It's a good one.",
	},
	["cls.priest.victory.w33.twohands.026"] = {
		"I'll make it up to the world. Two good turns, small ones, and no witnesses.",
		"I owe somebody a kindness now. Whoever comes first.",
	},
	["cls.priest.victory.w33.twohands.027"] = {
		"Now, where was I? Ah, yes. Peace to all.",
		"And that concludes the sermon.",
		"Any questions on the reading?",
	},
	["cls.priest.victory.w33.twohands.028"] = {
		"That was the other half of the job.",
		"Unpleasant. Necessary. Next.",
		"I prefer visiting the sick.",
	},
	["cls.priest.victory.w33.twohands.029"] = {
		"loosens {g:his|her} jaw and unmakes a fist.",
		"blinks twice, and is a healer once more.",
		"puts the hard voice away.",
	},
	["cls.priest.victory.w33.twohands.030"] = {
		"I was made for mending. And yet.",
		"Good at this as well. Oh dear.",
	},
	["cls.priest.victory.w33.winner.001"] = {
		"I caught myself smiling. Nobody had told me a joke.",
		"A grin, of all things. Fold it up.",
	},
	["cls.priest.victory.w33.winner.002"] = {
		"Let the record show I was brilliant. Briefly. Toward the end.",
		"I had one excellent moment in there. I hope it was visible.",
		"Brilliant. Parts of it.",
	},
	["cls.priest.victory.w33.winner.003"] = {
		"begins a gesture of triumph and turns it, halfway up, into scratching {g:his|her} neck.",
		"raises a victorious fist to about the height of the belt, and leaves it there.",
	},
	["cls.priest.victory.w33.winner.004"] = {
		"Speak sooner. Stand wider. Panic later.",
		"Three corrections for next time: less hurry, more room, and shut up while I'm working.",
	},
	["cls.priest.victory.w33.winner.005"] = {
		"It went exactly as planned. The plan was to think of something.",
		"If anybody asks, all of that was on purpose.",
		"I meant to do that. Most of it.",
	},
	["cls.priest.victory.w33.winner.006"] = {
		"I keep feeling around for the guilt, like a tongue after a lost tooth.",
		"Shouldn't I feel worse than this?",
	},
	["cls.priest.victory.w33.winner.007"] = {
		"goes through the fight backward, lips moving, and stops twice at the same place.",
		"walks three paces, turns, and frowns at the spot where {g:he|she} should have been standing.",
	},
	["cls.priest.victory.w33.winner.008"] = {
		"Half of that was luck. I'd like to know which half.",
		"Luck did its share. I only hope it isn't keeping accounts.",
		"Skill is what I'll call it if it happens twice.",
	},
	["cls.priest.victory.w33.winner.009"] = {
		"Pride got here first. Shame walks slower, but it knows the address.",
		"Here's the pride. The other one will be along.",
	},
	["cls.priest.victory.w33.winner.010"] = {
		"I'm not strong. I'm only very bad at leaving.",
		"Call it stubbornness. It answers to that.",
	},
	["cls.priest.victory.w33.winner.011"] = {
		"lifts {g:his|her} chin, considers it, and brings it down a notch.",
		"stands very tall for a moment, then lets the extra inch go.",
	},
	["cls.priest.victory.w33.winner.012"] = {
		"How will I tell this one? Fairly, I hope. The other side can't correct me.",
		"Only one version left, and it's mine. Careful with it.",
	},
	["cls.priest.victory.w33.winner.013"] = {
		"Modesty forbids me to say how good that was. Very.",
		"I won't boast. Somebody else could, though.",
	},
	["cls.priest.victory.w33.winner.014"] = {
		"I'd planned on being terrified. There wasn't time.",
		"Fear was right twice in there. I should thank it, and not tell it so.",
	},
	["cls.priest.victory.w33.winner.015"] = {
		"tilts {g:his|her} head like a cook tasting the pot, and seems to find it a little oversalted.",
		"weighs the whole affair with one open palm, and the palm tips: fair, only fair.",
	},
	["cls.priest.victory.w33.winner.016"] = {
		"That's settled. Now let me go and be useful to somebody.",
		"Enough of winning. I have work.",
	},
	["cls.priest.victory.w33.winner.017"] = {
		"My best idea has just arrived. It apologizes for the delay.",
		"Ah. That's what I should have done.",
	},
	["cls.priest.victory.w33.winner.018"] = {
		"Let that go into a song. Leave out the middle.",
		"When this is told, I was taller.",
		"In the story there'll be no shrieking. Agreed?",
	},
	["cls.priest.victory.w33.winner.019"] = {
		"I kept one good word back in case. I never needed it. That pleases me most.",
		"One word left over. Good housekeeping.",
	},
	["cls.priest.victory.w33.winner.020"] = {
		"How long did that last? It felt like an argument about money.",
		"It seemed long. Bad fights do, and so do good sermons.",
	},
	["cls.priest.victory.w33.winner.021"] = {
		"Robes. Everybody sees the robes and relaxes.",
		"Nobody worries about the one who prays. Keep it that way.",
	},
	["cls.priest.victory.w33.winner.022"] = {
		"pats {g:his|her} own shoulder, once, and then looks severely at the hand that did it.",
		"bows, very slightly, in the direction of no one in particular.",
		"wags a finger at {g:himself|herself}. It doesn't look entirely serious.",
	},
	["cls.priest.victory.w33.winner.023"] = {
		"I'm not proud of it. I'm proud of how tidy it was. That's a thin wall between two rooms.",
		"Proud, then. Let me at least be embarrassed about it.",
	},
	["cls.priest.victory.w33.winner.024"] = {
		"No applause, please. It goes straight to my head.",
		"Thank you, thank you. I'll be insufferable about this.",
	},
	["cls.priest.victory.w33.winner.025"] = {
		"What would I tell somebody else who had just done this? Something kinder than I'm telling me.",
		"I'd forgive this in anyone who asked me. I haven't asked.",
	},
	["cls.priest.victory.w33.winner.026"] = {
		"I had a speech ready for the end. It sounds thin now.",
		"There was going to be a fine closing remark. Never mind.",
	},
	["cls.priest.victory.w33.winner.027"] = {
		"opens {g:his|her} mouth to boast, appears to hear how it would sound, and closes it.",
		"hums two cheerful notes and stops, as if caught singing in a library.",
	},
	["cls.priest.victory.w33.winner.028"] = {
		"I'll say I had no choice. There was a small one. I stepped over it.",
		"No choice, I said. I said it rather fast.",
	},
	["cls.priest.victory.w33.winner.029"] = {
		"Next time, less flourish.",
		"Less talking next time. I nearly lost my place.",
		"Note to myself: the dramatic pause was too long.",
	},
	["cls.priest.victory.w33.winner.030"] = {
		"The quiet one looks like the safe one. I've never corrected anybody about that.",
		"Quiet is a good place to aim from.",
	},
	["cls.priest.victory.w33.winner.031"] = {
		"seems about to look pleased, then about to look sorry, and settles on tying a loose cord.",
		"wears two expressions at once, and neither of them quite fits.",
	},
	["cls.priest.victory.w33.winner.032"] = {
		"Winner. The word sits on me like somebody else's hat.",
		"So I'm the winner. Is there something one does?",
	},
	["cls.priest.victory.w33.winner.033"] = {
		"It worked, which is the worst way to learn. Nobody studies a thing that worked.",
		"Won it badly. A win hides that. So look now, before it's hidden.",
	},
	["cls.priest.victory.w33.winner.034"] = {
		"I'll accept half the credit. The larger half.",
		"Credit where it's due. Over here, mostly.",
	},
	["cls.priest.victory.w33.winner.035"] = {
		"Glad. There, I've thought it. Nothing fell on my head.",
		"I'm allowed one minute of being glad. I'll take all of it.",
	},
	["cls.priest.victory.w33.winner.036"] = {
		"I wonder what my face was doing all that time. Nothing holy, I expect.",
		"I must have looked dreadful. Good.",
	},
	["cls.priest.victory.w33.winner.037"] = {
		"Don't congratulate me. Hand me something to do.",
		"Praise makes me itch. Save it.",
	},
	["cls.priest.victory.w33.winner.038"] = {
		"counts something off in silence, stops, and starts over with less indulgence.",
		"draws a small line in the air, as if striking an item from a list.",
	},
	["cls.priest.victory.w33.winner.039"] = {
		"Nobody will sing about this. I was much too careful.",
		"No ballad for caution. A pity; I'd have hummed it.",
	},
	["cls.priest.victory.w33.winner.040"] = {
		"I was calm the whole time. The shouting was technique.",
		"That wasn't a scream. That was punctuation.",
		"Nerves of iron. Slightly bent.",
	},
	["cls.priest.victory.w33.winner.041"] = {
		"How generous I feel, now that it's over. I might have tried that earlier.",
		"All my mercy turns up at the end, well rested.",
	},
	["cls.priest.victory.w33.winner.042"] = {
		"flicks a speck of glory off one sleeve. It may only have been dust.",
		"straightens up as if for a portrait, and seems to wait a little too long for the painter.",
	},
	["cls.priest.victory.w33.winner.043"] = {
		"Good. What's next?",
		"Done here. Where am I wanted?",
		"That makes one trouble less. Show me the next.",
	},
	["cls.priest.victory.w33.winner.044"] = {
		"Not hating it made it easier. Is that better, or a good deal worse?",
		"I did all that without once being angry. Somebody ought to worry. Probably me.",
	},
	["cls.priest.victory.w33.winner.045"] = {
		"Bold, I'll call it, where I stood. Stupid was also free.",
		"Wrong spot, right result. Don't let the second excuse the first.",
	},
	["cls.priest.victory.w33.winner.046"] = {
		"looks severe, like a judge with one name on the list: {g:his|her} own.",
		"looks long at {g:his|her} own boots, as though it were their turn to speak.",
	},
	["cls.priest.victory.w33.winner.047"] = {
		"Years of this, and I still rehearse the apology. I have yet to find who it's for.",
		"Winning stopped surprising me long ago. Being glad of it still does.",
	},
	["cls.priest.victory.w33.winner.048"] = {
		"I'd hoped to be too old for this by now. Apparently I'm just getting good.",
		"All these years, and I'm still improving. Alarming.",
	},
	["cls.priest.victory.w33.winner.049"] = {
		"Dead, and still getting better at things.",
		"Not bad, for somebody who's been buried.",
	},
	["cls.priest.victory.w33.winner.050"] = {
		"mouths the words: not bad.",
		"nods, like a buyer who won't admit the goods are fine.",
		"shrugs at {g:his|her} own success.",
	},
	["cls.priest.victory.w33.winner.051"] = {
		"Was that me? The whole thing?",
		"I keep looking round for whoever did that.",
		"Who was that just now? We should be introduced.",
	},
	["cls.priest.victory.w33.winner.052"] = {
		"And if it had gone the other way? I'd be very wise and very late.",
		"What was it that tipped it? A hair. I'd like to keep that hair.",
	},
	["cls.priest.victory.w33.winner.053"] = {
		"Victory. Smaller than advertised.",
		"I expected trumpets.",
		"So that's triumph. Is there a chair with it?",
	},
	["cls.priest.victory.w33.winner.054"] = {
		"allows {g:himself|herself} one small smile, and spends it quickly.",
		"smiles, remembers {g:himself|herself}, stops.",
	},
	["cls.priest.victory.w33.winner.055"] = {
		"No cheering inside. Only somebody sweeping up.",
		"I looked for triumph and found relief sitting in its chair.",
	},
	["cls.priest.victory.w33.winner.056"] = {
		"Better than last time. Worse than I'll admit.",
		"Good enough to keep. Not good enough to teach.",
		"I've done worse. I've been prouder of it, too.",
	},
	["cls.priest.victory.w33.winner.057"] = {
		"counts the mistakes as far as the thumb, and decides the rest were style.",
		"winces at some small memory of the fight, then shrugs it off.",
	},
	["cls.priest.victory.w33.winner.058"] = {
		"Nobody ever asks a healer about fights won. I have an answer ready, too.",
		"Ask me how it went. Somebody. Anybody.",
	},
	["cls.priest.victory.w33.winner.059"] = {
		"I bend. Ask that one about the rest.",
		"Push a quiet person far enough. Go on. See.",
	},
	["cls.priest.victory.w33.winner.060"] = {
		"Gamblers say never praise the dice while they're warm. I'll praise them very softly.",
		"Lucky. Don't say it aloud; luck is vain.",
	},
	["cls.priest.victory.w33.winner.061"] = {
		"Prayer, patience, and a little kicking.",
		"My method? Hope, loudly.",
		"The secret is good posture.",
	},
	["cls.priest.victory.w33.winner.062"] = {
		"stands between two directions for a while, like someone deciding whether to celebrate.",
		"looks about for the next thing to worry over, and seems almost cheered.",
	},
	["cls.priest.victory.w33.winner.063"] = {
		"Next: be of use. Then eat my pride. In that order.",
		"Now for the ordinary things. They're harder, and there's no winning them.",
	},
	["cls.priest.victory.w33.winner.064"] = {
		"gives the air a tiny bow, and the air takes it well.",
		"squares {g:his|her} shoulders as if to receive a medal. None comes.",
		"dusts off {g:his|her} palms, rather theatrically.",
	},
	["cls.priest.victory.w33.winner.065"] = {
		"Humble. Humble. Humble. No, it's no use.",
		"I'll be modest in a minute.",
	},
	["cls.priest.victory.w33.winner.066"] = {
		"Oh, that was good. May I say that? That was good.",
		"Ha! No, sorry. Ha!",
		"I liked that bit. The bit where it stopped.",
	},
	["cls.priest.victory.w33.winner.067"] = {
		"My knees were in favor of leaving. They were outvoted.",
		"Fear came along. It didn't get to steer.",
	},
	["cls.priest.victory.w33.winner.068"] = {
		"For the record, it started it.",
		"I was provoked. Put that first.",
	},
	["cls.priest.victory.w33.winner.069"] = {
		"repeats the last gesture slowly, finds the flaw in it, and repeats it without the flaw.",
		"murmurs one word three ways until the third satisfies {g:him|her}.",
	},
	["cls.priest.victory.w33.winner.070"] = {
		"I should practice losing gracefully. Some other time.",
		"Not one graceful moment from start to finish. It still counts.",
	},
	["cls.priest.victory.w33.winner.071"] = {
		"coughs modestly.",
		"tries to look as if this were usual.",
		"examines {g:his|her} nails with great unconcern.",
	},
	["cls.priest.victory.w33.winner.072"] = {
		"I did well. Say it plainly, just once.",
		"A clean piece of work. May I say that?",
		"Well done, me. Nobody heard.",
	},
	["cls.priest.victory.w33.winner.073"] = {
		"Clumsy. Effective. Clumsy.",
		"Nobody saw the stumble, I trust.",
		"I give myself a pass. Barely.",
	},
	["cls.priest.victory.w33.winner.074"] = {
		"tries on the victory, and it hangs loose at the shoulders.",
		"seems proud. Then seems to check.",
		"looks at what was won, and for where to put it.",
	},
]==])
