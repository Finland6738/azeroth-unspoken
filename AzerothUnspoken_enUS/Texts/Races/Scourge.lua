-- Base texts in English, ADR 0063: the lines of the undead (Scourge) only (a rule that asks exactly this race and no
-- class). One source per pack, context "race:scourge": built at login only for a character of this race, let go
-- otherwise (LANG-2). The rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("race:scourge", "enUS", "base_combat", [==[
	["battle.undead.03"] = {
		"Slave of the Lich King... I broke my chains. You will burn in yours.",
		"Do you still hear his voice in your skull? I don't. That's the difference between us.",
	},
	["battle.scourge.01"] = {
		"I have already met death. It did not impress me.",
		"My heart doesn't race anymore. Handy, at times like these.",
	},
	["battle.scourge.02"] = {
		"Kill me? It has been done. Look how that turned out.",
		"Mind where you hit. Some bits don't grow back.",
	},
	["threat.09"] = {
		"I have all the time in the world. You do not.",
		"I don't tire, I don't sleep, I don't forget. Do you?",
	},
	["victory.scourge.01"] = {
		"Another who will know the silence. They grow to like it, in time.",
		"Now you're like me, only quieter. Hard to say which of us got the better deal.",
	},
	["lowhp.09"] = {
		"I'm losing pieces. Again. Someone pick up that arm, please.",
		"No need to panic. I wasn't using that bit much anyway.",
	},
	["race.scourge.battle.001"] = {
		"I have lost everything once already. What do you think you can take?",
		"My will is my own now. I'm not handing it to you either.",
		"Strike, then. I gave up flinching when I gave up breathing.",
	},
	["race.scourge.battle.002"] = {
		"turns toward the enemy with the unhurried calm of something that has nothing left to fear.",
		"lets {g:his|her} jaw hang in a silent grin the living rarely enjoy seeing.",
	},
	["race.scourge.lowhp.001"] = {
		"My will held when the Lich King pulled at it. It can hold now.",
		"Not yet. There are things to do that only the not-quite-dead can do.",
		"Hold together, old bones. Just a little longer.",
	},
	["race.scourge.victory.001"] = {
		"Down. Death is nothing special. I should know.",
		"So that is what dying looks like from the outside. I had forgotten.",
		"Lie there. No one is going to pull you back up and make you walk. You're luckier than I was.",
	},
	["race.scourge.victory.002"] = {
		"No racing heart, no shaking hands. The fight ends and nothing in me notices. Oddly, I miss the trembling.",
		"The living shake after a fight. I check for loose parts instead.",
		"Still standing, or the nearest thing to it I can manage.",
	},
	["race.scourge.victory.003"] = {
		"For the Dark Lady. She will hear of it, or she won't. I will know.",
		"Lordaeron was ours once. Every victory sets a stone back in its walls.",
	},
	["race.scourge.battle.w09.001"] = {
		"Come on, then! Better foes than you have killed me, and I got up!",
		"Try your luck! The last thing that killed me is still waiting for me to stay down!",
		"You want to kill me? Join the queue. It's a long queue, and none of them managed it properly.",
	},
	["race.scourge.battle.w09.002"] = {
		"Careful. Anything you break, I'll have to sew back on myself.",
		"Mind the stitches. I've only just had them done.",
		"Go on, aim for the heart. Let me know if you find it doing anything.",
	},
	["race.scourge.battle.w09.003"] = {
		"rolls {g:his|her} shoulders with a dry crackle of old joints and turns to face the fight without hurry.",
		"tilts {g:his|her} head, the loose jaw settling into a crooked line, and steps in.",
	},
	["race.scourge.battle.w09.004"] = {
		"Stay a moment and learn something: I've done the dying already, and you haven't.",
		"Dying is the easy part. It's the getting up afterward that takes practice.",
		"Afraid? Of you? I've seen the other side, and it was mostly quiet.",
	},
	["race.scourge.battle.w09.005"] = {
		"I spent too long as someone's weapon. Today I fight on no one's orders but my own!",
		"Nobody pulls my strings anymore. Every blow I strike is my own choice, and I choose you.",
		"My hands move because I tell them to. That alone should frighten you.",
	},
	["race.scourge.battle.w09.006"] = {
		"Fear used to arrive before the enemy did. Now it doesn't arrive at all. Just the work.",
		"The living get a rush of terror first. I get a clear head and cold hands. I'll take the trade.",
	},
	["race.scourge.battle.w09.007"] = {
		"For the Dark Lady, and for my own sour mood!",
		"This one's for Undercity. The rest is just for me.",
		"For Sylvanas! She bought us our freedom; let's spend some of it here!",
	},
	["race.scourge.battle.w09.008"] = {
		"Look at you, still on the leash. I chewed through mine.",
		"We came out of the same grave. Only one of us walked away with a will of its own.",
	},
	["race.scourge.battle.w09.009"] = {
		"There's a person in me who would have run. I keep them at the back, where they can't get in the way.",
		"The one I used to be would be shaking now. I remember the shaking better than I remember the face.",
	},
	["race.scourge.battle.w09.010"] = {
		"Stand back, this may get unpleasant. Unpleasant is my specialty.",
		"Brace yourself. I'm about to be the worst thing that's happened to you this week.",
		"Oh, good. I was hoping something would try me today.",
	},
	["race.scourge.battle.w09.011"] = {
		"fixes the foe with a flat, unblinking stare, a gaze that stopped flinching a long time ago.",
		"goes very still, with a stillness that has nothing living in it, and then moves all at once.",
	},
	["race.scourge.battle.w09.012"] = {
		"Lordaeron's dead have a long memory. Let's see if you're worth remembering!",
		"Come on! The dead of Lordaeron don't scare easily, and they don't quit at all!",
	},
	["race.scourge.battle.w09.013"] = {
		"Fair warning: I have odd appetites, and you're looking awfully fresh.",
		"Don't squirm. The dead aren't fussy eaters, but we do appreciate manners.",
	},
	["race.scourge.battle.w09.014"] = {
		"Pain comes to me muffled, like a voice through a closed door. Good. Let it knock.",
		"Whatever hurts, it hurts at a distance. I'll be through this before it finds the way in.",
	},
	["race.scourge.battle.w09.015"] = {
		"I crawled out of a grave for this second try. You'll not cut it short.",
		"This second existence was hard won. It won't end at your hands.",
	},
	["race.scourge.battle.w09.016"] = {
		"Fine. Let's get this over with; I've places to rot.",
		"Again? Very well. The dead have nothing but time, and I'll spend some on you.",
	},
	["race.scourge.battle.w09.017"] = {
		"For the Forsaken! Free, and furious about it!",
		"For the Forsaken! We answer to no master, and certainly not to you!",
	},
	["race.scourge.battle.w09.018"] = {
		"Fight first, check for missing pieces later. It's the Forsaken way.",
		"If I lose a finger here, I'll file it under the cost of doing business.",
		"Try not to lose anything you can't find again. Good rule, for something built like me.",
	},
	["race.scourge.battle.w09.019"] = {
		"lets out a harsh, rattling cry that sounds dragged up from a grave, and charges.",
		"gives a hollow rasp of a laugh, the kind that makes the living step back, and closes in.",
	},
	["race.scourge.battle.w09.020"] = {
		"I'm sorry for this, truly. Well, partly.",
		"Nothing personal. The dead don't hold grudges for long; we forget.",
	},
	["race.scourge.lowhp.w09.001"] = {
		"Ah. That bit was load-bearing.",
		"Something important just came loose. I'll find out what later.",
		"Hold on, I think that was the good arm.",
	},
	["race.scourge.lowhp.w09.002"] = {
		"Not like this. I didn't claw my way out of the Lich King's grip to come apart in a ditch.",
		"I fought a king inside my own skull and won. This is smaller. Hold.",
	},
	["race.scourge.lowhp.w09.003"] = {
		"staggers, something in {g:his|her} frame cracking audibly, and keeps coming anyway.",
		"lurches, half the stitching torn loose, and simply refuses to notice.",
	},
	["race.scourge.lowhp.w09.004"] = {
		"You'll need to do better than that. I've been deader than this!",
		"Is that all? I've been dead for years; you're barely an inconvenience.",
	},
	["race.scourge.lowhp.w09.005"] = {
		"The pain is far away, but the pieces are close. Too close to the ground. Up.",
		"Dying again would be such a waste of the first time. Move.",
	},
	["race.scourge.lowhp.w09.006"] = {
		"Fine! Take the arm! I'm keeping the rest!",
		"Somebody remember where that piece landed!",
	},
	["race.scourge.lowhp.w09.007"] = {
		"My will is all that holds me together. Good thing it's a stubborn one.",
		"Hold, will. You beat a Lich King once. Beat this.",
	},
	["race.scourge.lowhp.w09.008"] = {
		"sways like a scarecrow in a hard wind, held up by nothing visible, and does not fall.",
		"sags at the knees, then straightens with the jerky stubbornness of something that has already been dead once.",
	},
	["race.scourge.threat.w09.001"] = {
		"Walk away. I've no fear of dying, and you have every reason to.",
		"Leave now. The dead are patient, and I'd wait as long as it takes.",
		"Go. Your threats need someone who's afraid of graves.",
	},
	["race.scourge.threat.w09.002"] = {
		"Look at me closely. Do I seem like someone with much left to lose?",
		"Threaten a corpse? Bold. Pointless, but bold.",
		"Try frightening me. Others have; I'm told my face just stares back.",
	},
	["race.scourge.victory.w09.001"] = {
		"Lie still. I envy you a little, which is a strange thing to feel about a corpse.",
		"There goes the last of it. You'll rest now. I never quite managed that.",
	},
	["race.scourge.victory.w09.002"] = {
		"And that's why you don't pick fights with the already dead.",
		"Next time, pick on someone with a pulse. Better odds.",
		"Lesson learned, I hope: we don't stay down, and you do.",
	},
	["race.scourge.victory.w09.003"] = {
		"glances down at the fallen with an expression that says nothing at all, then straightens a sagging shoulder.",
		"brushes off {g:his|her} tattered sleeves, unhurried, as if the fight had been a minor delay on the way somewhere.",
	},
	["race.scourge.victory.w09.004"] = {
		"Another one for the Forsaken. Count it, Undercity.",
		"That's for the Dark Lady's people. We keep what we win.",
		"Count that one for Sylvanas. She likes a tidy tally.",
	},
	["race.scourge.victory.w09.005"] = {
		"The fight is over, and my body doesn't tell me so. I have to look around and decide it for myself.",
		"Afterward, nothing in me trembles or slows. I have to tell myself it's over, like reading a notice on a wall.",
	},
	["race.scourge.victory.w09.006"] = {
		"Was that it? I've had worse from a draft in Undercity.",
		"That's all? The damp in the sewers does more damage.",
		"That was the fight? I've had more trouble from a stiff knee.",
	},
	["race.scourge.victory.w09.007"] = {
		"Welcome to the quiet. I'll not be joining you just yet.",
		"Go on ahead. I've been, and I didn't care for it.",
	},
	["race.scourge.victory.w09.008"] = {
		"Over. I'll admit the thought of a snack crossed my mind. The thought can keep walking.",
		"Finished. Some of us would eat now. I'm considering it. I'm considering it less than I used to.",
	},
	["race.scourge.victory.w09.009"] = {
		"stands over the fallen for a long moment, as if trying to remember what one is supposed to feel at a moment like this.",
		"lingers by the body, head tilted, with the faint unease of someone who knows exactly how it feels to be on the ground.",
	},
	["race.scourge.victory.w09.010"] = {
		"Won by my own hand, at my own choosing. That's a victory twice over.",
		"My will, my fight, my win. Write that on my headstone, if I ever get one.",
		"I fought because I chose to and won because I'm stubborn. A Forsaken needs both.",
	},
	["race.scourge.victory.w09.011"] = {
		"Now to see what's useful. The dead don't waste; we've been wasted enough.",
		"Search the field, mend what's torn, move on. Death has made me tidy.",
	},
	["race.scourge.victory.w09.012"] = {
		"Ha! Even dead, I've still got it. Whatever it is.",
		"Not bad for someone who's been in the ground.",
	},
	["race.scourge.victory.w09.013"] = {
		"Each fight I win is a fight the Lich King doesn't get to win through me. I keep score.",
		"One more proof that I belong to myself. I collect them.",
	},
	["race.scourge.victory.w09.014"] = {
		"Done. Someone hand me a needle and thread; I've sprung a seam.",
		"Over. Nobody look at my left arm until I've had a moment with it.",
		"Finished. If anyone finds a fingernail, it's mine, and I want it back.",
	},
	["race.scourge.victory.w09.015"] = {
		"Rest. You've been given what I never was: a proper end.",
		"There. No master will wake you now. Consider it a kindness from one of your own kind.",
	},
	["race.scourge.victory.w09.016"] = {
		"picks a stray scrap of something off {g:his|her} shoulder, studies it, decides it isn't {g:his|hers}, and flicks it away.",
		"notices a loose thread hanging from a seam in {g:his|her} own arm and tucks it back in with mild annoyance.",
	},
	["race.scourge.victory.w09.017"] = {
		"Funny. The living fight to stay alive. I'm not sure what I fight for. To stay myself, perhaps. That will do.",
		"Won again. The living would call this survival. For me it's simpler: the will is still mine.",
	},
	["race.scourge.victory.w09.018"] = {
		"The grave sends its regards. It's expecting you.",
		"Off you go. Tell the dark I said hello; we're old acquaintances.",
	},
]==])

NS:RegisterContextTexts("race:scourge", "enUS", "base_spells", [==[
	["race.scourge.attack.001"] = {
		"Feel the cold I carry!",
		"Something from the grave, for you!",
		"Here. A taste of what's waiting for you.",
	},
	["race.scourge.buff.001"] = {
		"Here. A gift from the dead, given freely. That makes it rarer than you know.",
		"Take it. I have no use for warmth, but you might.",
	},
	["race.scourge.heal.001"] = {
		"Keep still. It's strange, mending the living. I try to be gentle about it.",
		"There. Hold on to your heartbeat; you'd miss it if it went.",
	},
	["race.scourge.heal.w06.001"] = {
		"watches the torn flesh pull together with detached interest, as one might watch a stranger mend a coat.",
		"regards the mending without a flicker of relief; pain stopped having much to say a long while ago.",
	},
	["race.scourge.heal.w06.002"] = {
		"No taste, no warmth going down. It works anyway. Most things do, once you stop expecting to feel them.",
		"A healing draught, for a body that's technically past healing. The irony isn't lost on me.",
	},
	["race.scourge.attack.w09.001"] = {
		"Here's a chill for you, straight from Tirisfal!",
		"Brill sends its worst!",
		"A little Forsaken spite, delivered by hand!",
	},
	["race.scourge.attack.w09.002"] = {
		"strikes with a jerky, puppet-like snap of the arm, no strain on the dead face at all.",
		"lunges with the unnatural quickness of something that no longer feels its own joints.",
		"moves in with a rattle of loose bones and a blow that seems to come from nowhere.",
	},
	["race.scourge.attack.w09.003"] = {
		"No need to rest between blows. No lungs to fill, no heart to calm. Keep going.",
		"The dead don't tire in the arms. Again. And again.",
	},
	["race.scourge.attack.w09.004"] = {
		"And another! I've nowhere else to be.",
		"Patience is the one thing the grave gave me plenty of. Here's more.",
		"Don't wait for me to tire. You'll be waiting a long while.",
	},
	["race.scourge.buff.w09.001"] = {
		"Something settles over me, steady and cold. Good. I prefer my readiness cold.",
		"Prepared. The living get butterflies at a moment like this. I get a pleasant absence of them.",
		"Ready. No nerves to quiet. That's the one gift the grave gave freely.",
	},
	["race.scourge.buff.w09.002"] = {
		"There. Ready to go, or as ready as a corpse gets.",
		"All set. Don't tell me I look better; I know exactly how I look.",
		"Ready. The dead are always early; we have nothing else to do.",
	},
	["race.scourge.buff.w09.003"] = {
		"tightens a loose strap, rolls a stiff neck until it clicks, and turns toward whatever comes next.",
		"straightens up with a creak of dry sinew, every preparation made, and waits for nothing.",
	},
	["race.scourge.buff.w09.004"] = {
		"Here, {target}. Take a little of what keeps me going. I won't miss it.",
		"Take this. It will hold you longer than you'd think. Rather like me.",
		"Go on, {target}. You'll carry it better than I would.",
	},
	["race.scourge.buff.w09.005"] = {
		"Strengthening allies of my own choosing. The Lich King would be appalled; that alone makes it worth doing.",
		"I hand out protection now, freely, to whom I please. No one ordered it. That's the best part.",
		"Kindness from one of the dead. Let them make of it what they like; I'll make of it what I like.",
	},
	["race.scourge.heal.w09.001"] = {
		"Hold still, {target}. My hands are cold, but they know what they're doing.",
		"Easy now. Cold hands, steady work. You'll mend.",
		"Don't flinch at the chill, {target}. It's only me, putting you back together.",
	},
	["race.scourge.heal.w09.002"] = {
		"There. Mended by a corpse. Tell that one at the inn, {target}.",
		"Better? Good. Try not to think too hard about who fixed you.",
		"All patched. Yes, by one of the dead. You're welcome, and you may shudder later.",
	},
	["race.scourge.heal.w09.003"] = {
		"Strange work for one of the dead, this mending. I find I'm good at it, which is stranger still.",
		"I put others back together the way no one ever put me back together. Carefully. It seems the least I can do.",
		"Whatever I lost in the grave, the knack for mending came through. Funny, what survives.",
	},
	["race.scourge.heal.w09.004"] = {
		"bends over the wounded one with gray, careful hands, working in a silence that is oddly gentle.",
		"lays cold fingers on the wound with surprising tenderness, as though afraid of leaving frost behind.",
	},
	["race.scourge.heal.w09.005"] = {
		"The Light still answers me, {target}, though it stings going through. Worth it.",
		"There. The Light burns a little in my hands; it does its work on you all the same.",
	},
	["race.scourge.heal.w09.006"] = {
		"Stop squirming. I've mended worse, and some of the worst was me.",
		"Sit. Hold. There. And stop staring at my stitches; yours will be neater.",
		"Quit fidgeting, {target}. I'm faster when nobody watches my hands.",
	},
	["race.scourge.heal.w09.007"] = {
		"The Horde tolerates us because we are useful. Fine. Let them see how useful, one closed wound after another.",
		"Every ally I keep standing is an argument for the Forsaken. I intend to win the argument.",
	},
	["race.scourge.heal.w09.008"] = {
		"You'll live, {target}. Take it from an expert in the alternative.",
		"You'll be fine. I know a great deal about the other outcome, and this isn't it.",
	},
	["race.scourge.heal.w09.009"] = {
		"The dark has enough of us already. It's not getting you.",
		"Not yet, {target}. Trust me, there's no hurry to get where I've been.",
	},
	["race.scourge.heal.w09.010"] = {
		"The dead have little life to spare, and here I am pouring it into my demon. Someone should audit me.",
		"Whatever keeps me walking, I'm sharing with the thing at my heel. It had better be grateful. It won't be.",
	},
	["race.scourge.heal.w09.011"] = {
		"lets a thin, sickly thread of {g:his|her} own unlife flow into the demon, and turns a shade more gray for it.",
		"feeds the demon from {g:his|her} own stitched body, unmoved, as one might pour oil into a lamp.",
	},
	["race.scourge.heal.w09.012"] = {
		"The flesh pulls shut like a drawstring. No warmth comes with it. It never does.",
		"Torn edges creep back toward each other, slow and patient as roots. Not pretty, but it holds.",
		"The wound knits closed, cold and tidy. My body mends like furniture: without complaint, without comfort.",
	},
	["race.scourge.heal.w09.013"] = {
		"There. Held together for another day. That's all I ever ask.",
		"Patched. Not handsome, but nothing about me has been handsome for years.",
		"Mended enough. The rest can stay ugly; it's used to it.",
	},
	["race.scourge.heal.w09.014"] = {
		"The bones settle back where they belong. The rot steps back a pace. We'll argue again later, the rot and I.",
		"Decay held off a little longer. It's patient; so am I.",
		"The rot loses a little ground today. It will be back. It always comes back, and I always meet it.",
	},
	["race.scourge.heal.w09.015"] = {
		"watches a gash seal itself shut, then tugs at the edges as if testing a knot.",
		"presses the closing wound flat with two fingers, the way a tailor smooths down a fresh seam.",
	},
	["race.scourge.heal.w09.016"] = {
		"Enough of that. Back to it before anything else falls off.",
		"Closed up. Back in, before I lose interest.",
	},
	["race.scourge.heal.w09.017"] = {
		"Pain comes back to me faintly as the wound closes, like a word half-remembered. I almost miss it when it goes.",
		"The living feel relief when a wound closes. I feel a dull, distant quiet. It counts, I suppose.",
	},
	["race.scourge.heal.w09.018"] = {
		"That one was my own fault. The dead have no excuse for being careless; we've seen where it leads.",
		"I let that blow through. Careless. Being dead isn't the same as being invincible, however it feels.",
	},
	["race.scourge.heal.w09.019"] = {
		"Linen round the gash, pulled tight. The dead don't bleed much, but we do come apart. This keeps the pieces honest.",
		"A bandage for a body that barely bleeds. It's less a dressing than a bit of extra stitching.",
	},
	["race.scourge.heal.w09.020"] = {
		"A stone full of someone's stolen vigor. I won't ask whose. I'm in no position to judge.",
		"A warlock's stone, closed in the fist. Borrowed life for a body that runs entirely on borrowed time.",
	},
	["race.scourge.heal.w09.021"] = {
		"Closed. Now, where were we? Ah yes: you, losing.",
		"The stitches hold. Let's try that again, and this time I'm ready.",
		"That's mended. The Dark Lady didn't free me so I could fall over a scratch.",
	},
	["race.scourge.heal.w09.022"] = {
		"sits with the mending a moment, utterly still, no breath drawn and none needed, until the torn places have quietly gone away.",
		"flexes the newly closed hand once, twice, and studies it with the detached curiosity of an apothecary.",
	},
	["race.scourge.rezother.w09.001"] = {
		"Up you get. Trust me, it's better this way round; I've tried the other.",
		"Back with us. Count yourself lucky: when I came back, nobody asked me first.",
		"On your feet. You're getting the gentle version of what happened to me.",
	},
	["race.scourge.rezother.w09.002"] = {
		"I know what rising feels like. I'm making sure this one is kinder: whole, and still their own.",
		"Brought back with mind intact and will untouched. That's how it should be done. I would know.",
	},
	["race.scourge.rezother.w09.003"] = {
		"Keep this close. If you fall, you'll get up again. I know the way back; I've walked it.",
		"Insurance against the grave. Take it from someone who went without.",
	},
	["race.scourge.travel.w09.001"] = {
		"The hearthstone warms in my hand. Strange, to feel warmth coming from a stone and not from my own fingers.",
		"A stone that pulls me home. Death took me by the hand once, too; this grip is the gentler of the two.",
		"One squeeze of the stone and the miles vanish. For someone who once walked out of a grave, it's hardly the strangest trip.",
	},
	["race.scourge.heal.w38.top.001"] = {
		"Don't applaud. I only put back what was about to come off.",
		"Better. One of my fingers was pointing at the wrong door for a while.",
	},
	["race.scourge.heal.w38.top.002"] = {
		"It closes. I think I used to cry over splinters. I remember the splinter better than I remember the one who cried.",
		"No relief, only less damage. I look after this body as one minds a house after the family has moved out.",
	},
]==])

NS:RegisterContextTexts("race:scourge", "enUS", "base_life", [==[
	["death.scourge.01"] = {
		"Again? How tedious.",
		"Dying while dead. Twice the bother.",
	},
	["rez.scourge.01"] = {
		"Dead, alive, undead... I've lost count.",
		"Another round, same old bones.",
	},
	["race.scourge.levelup.w09.001"] = {
		"Stronger. The body doesn't grow anymore, so the will has to do the growing for both of us.",
		"More than I was. Not the flesh, which is past improving. Something underneath it, sharper now.",
		"A step up. The dead aren't supposed to grow. I've never been one for supposed to.",
	},
	["race.scourge.levelup.w09.002"] = {
		"Look at that: improving, at my age, in my condition.",
		"Getting better! Not bad for a corpse. The apothecaries will want notes.",
	},
]==])

NS:RegisterContextTexts("race:scourge", "enUS", "base_exploration", [==[
	["muse.scourge.01"] = {
		"I no longer feel the cold. I miss it, sometimes. It was proof of being alive.",
		"I tried to remember the taste of bread. I only remember that I liked it.",
	},
	["race.scourge.muse.001"] = {
		"I had a farm once, near Brill I think. Barley, a crooked fence, a dog that barked at crows. I can see the fence. I can't see the faces.",
		"There was a family. I know it the way you know a word is on the tip of your tongue. I have decided not to chase it.",
		"Some of us go looking for the houses we lived in. I went once. Someone else's washing on the line. I did not knock.",
	},
	["race.scourge.muse.002"] = {
		"For a time someone else moved my hands. Now every step I take is mine, even the wrong ones. Especially the wrong ones.",
		"The first time I chose some small thing, which road to take, I stood at the fork for a long while. Choosing was new again.",
		"The Dark Lady broke the leash. What we do with the slack is up to each of us.",
	},
	["race.scourge.muse.003"] = {
		"People ask if it hurts. Only my pride, and that went first.",
		"I don't sleep. I lie down and think about everything I ever did wrong. Like the living, only with more time.",
		"The children of the living run when they see me. Fair enough. I'd have run too, at their age.",
	},
	["race.scourge.muse.004"] = {
		"The living look at me and see what might happen to them. I can't blame them. I look at myself and see what did.",
		"Fear in their eyes, every time. I used to be the one who was afraid. I am not sure which is lonelier.",
		"A mother pulls her child behind her when I pass. I don't take it badly. I would have done the same, once.",
	},
	["race.scourge.muse.005"] = {
		"Sun on my face used to mean something: warmth, a long day, a reason to sit down. Now it is only light.",
		"I catch myself breathing out of habit, the way you keep turning a ring you no longer wear.",
		"My hands still remember a trade I can't name. Sometimes they make the motions on their own, and I let them.",
	},
	["race.scourge.muse.006"] = {
		"flexes stiff fingers until the joints click, then stares at them a moment as if they belonged to someone else.",
		"turns toward some far sound and listens with an unblinking stillness no living body could hold, then walks on.",
		"draws {g:his|her} cloak tighter, not against the cold, but against the looks of the living.",
	},
	["race.scourge.muse.007"] = {
		"The Dark Lady gave us back our minds. I spend mine as I see fit, and some of it on her.",
		"Sylvanas lost as much as any of us. Perhaps that is why she understands what we are.",
	},
	["race.scourge.muse.008"] = {
		"Every ghoul shambling through the Plaguelands could have been me. Each one I put down is a debt paid to the one I almost became.",
		"The Scourge still holds most of what was Lordaeron. I want it back. Not to live in, only so that it belongs to no master.",
	},
	["race.scourge.muse.009"] = {
		"Nobody waits for me anywhere. It is a strange kind of freedom, and on most days I can carry it.",
		"No letters, no hearth expecting me, no one counting the days. Some would call that bleak. I call it quiet.",
	},
	["race.scourge.muse.010"] = {
		"A little embalming oil and I'm good as new. Well. Good as old.",
		"I smell of herbs and grave dirt. You get used to it. Others don't, but I do.",
	},
	["race.scourge.muse.011"] = {
		"I don't say my old name aloud. It belonged to someone with a heartbeat, and I would rather leave it with them.",
		"Whoever I was in Lordaeron can stay there. I did not come back from death to carry their baggage.",
	},
	["race.scourge.muse.012"] = {
		"The orcs watch me as if I might fall apart at the table. I might. It's part of my charm.",
		"The tauren are kind to us. Too kind, at times. They keep offering me soup.",
	},
	["race.scourge.subzone_enter.001"] = {
		"{subzone}. I take it in slowly. No one hurries a dead traveler, and I don't hurry myself.",
		"{subzone}. I learn the name and keep it. I have lost too many names already.",
		"{subzone}. Another place that never asked for someone like me. It will manage.",
	},
	["race.scourge.landmark.w02.01"] = {
		"{landmark}. The living built this to keep something out. I try not to take it personally.",
		"{landmark}. I walk in slowly. Places like this remember what I used to be, even if I don't.",
	},
	["race.scourge.subzone_enter.w02.01"] = {
		"{subzone}. Nobody has screamed yet. Promising.",
		"{subzone}. Quiet. I like quiet; it doesn't flinch.",
	},
	["race.scourge.landmark.w09.001"] = {
		"{landmark}. Every named place had its living once, people who stood where I stand and never imagined someone like me. Yet here I am.",
		"{landmark}. I wonder who built it and whether they lie somewhere near. If so, I hope they're resting better than I did.",
		"{landmark}. Stone and timber age; I don't, much. Between the two of us, I wonder which will stand longer.",
	},
	["race.scourge.landmark.w09.002"] = {
		"stops before {landmark} and studies it with the long, unblinking regard of someone in no hurry at all.",
		"pauses at {landmark}, head tilted, as if listening for something under the noise of the living.",
	},
	["race.scourge.landmark.w09.003"] = {
		"{landmark}. Lovely. Does anyone here keep torches handy? Just so I know where not to stand.",
		"{landmark}. I'll be on my best behavior. Ask anyone; I didn't make a sound for years.",
	},
	["race.scourge.muse.w09.001"] = {
		"Wrap these hands around a hot mug and the mug goes cold before my fingers notice. I've stopped apologizing to the tea.",
		"The living warm their hands at a fire. I hold mine out of habit and watch the flames do nothing at all to them.",
		"Cold hands, warm heart, people used to say. I have the first half of the saying down perfectly.",
	},
	["race.scourge.muse.w09.002"] = {
		"The living lie down and leave the world for a few hours. I stay. Somebody has to keep an eye on it, and nobody asked me to.",
		"Sleep was a door I went through every day without thinking. Now it's a door painted on a wall. I sit near it sometimes, out of courtesy.",
		"While the others sleep I mend straps, count coins, listen to the walls. The hours are long when you can't spend them unconscious.",
	},
	["race.scourge.muse.w09.003"] = {
		"I still eat. Don't ask what for. The habit outlived the stomach, and I'm in no hurry to break the news to the habit.",
		"Food tastes of almost nothing now, so I'm very easy to cook for. Ask any innkeeper.",
		"Bread, cheese, a bit of meat: I chew, I swallow, and I wait for the pleasure that used to follow. It never comes, but the chewing passes the time.",
	},
	["race.scourge.muse.w09.004"] = {
		"pulls a needle through a loose seam at {g:his|her} wrist, neat and unhurried, the way one darns a sock.",
		"checks the stitches along {g:his|her} forearm one by one and tightens the one that has started to give.",
		"bites off a length of thread and goes back to mending {g:himself|herself}, without the slightest wince.",
	},
	["race.scourge.muse.w09.005"] = {
		"If my jaw clicks while I talk, ignore it. It has opinions of its own.",
		"Forgive the rasp. The voice still works; it's only had the shine taken off it.",
		"Speak up? I'd love to. This throat gives what it gives, and today it's mostly gravel.",
	},
	["race.scourge.muse.w09.006"] = {
		"Flies find me before anyone else does. I've decided to take it as a compliment to my standing in the world of flies.",
		"Crows look at me with professional interest. I look back with the same. Neither of us is in a hurry.",
	},
	["race.scourge.muse.w09.007"] = {
		"A cut can sit on my arm for an hour before I notice it. Pain finds me late now, like a letter sent to an old address.",
		"Pain still comes, but faint and slow, a knock on a door three rooms away. I answer it when I get there.",
		"I'm not brave about wounds, only numb. People confuse the two, and I let them.",
	},
	["race.scourge.muse.w09.008"] = {
		"Whenever something reaches into my head to bend me, a door slams shut somewhere inside. I didn't build that door. I earned it.",
		"Fear, charm, a whisper to make me kneel: I feel them try, and I feel them slide off. A mind that was owned once doesn't let itself be owned twice.",
		"Let any voice try to steer me. I have heard the worst one there is, and I walked out of it.",
	},
	["race.scourge.muse.w09.009"] = {
		"A lake is only a road with a lid on it. I can walk the bottom as long as I please; the fish keep staring as if I'd broken a rule.",
		"The living hold their breath and kick for the surface. I have no breath to hold, so I take the scenic route along the mud.",
	},
	["race.scourge.muse.w09.010"] = {
		"There's a thing we can do with the fallen, a way of taking strength back from flesh. The orcs look away when they see it. So, some days, do I.",
		"The living find our way of mending on the battlefield hard to watch. I don't blame them. I only wish they'd look at the Scourge with the same disgust.",
	},
	["race.scourge.muse.w09.011"] = {
		"The Banshee Queen does not explain herself, and we do not ask. When you have taken orders from the Lich King, a ruler who keeps silent feels like a mercy.",
		"Lady Sylvanas was a ranger of Quel'Thalas once, and she still watches the world like the edge of a forest. I find I trust a queen who never stops watching.",
		"Whatever the Dark Lady plans, she planned it awake and free. That alone sets her above the master we had before.",
	},
	["race.scourge.muse.w09.012"] = {
		"Undercity is no one's idea of a pretty city. It is ours, though, every damp step of it, and nobody else wanted it enough to take it from us.",
		"A home under a ruin. The living would find that grim. To me it sounds exactly right: the earth held us once already, and we chose to stay down.",
	},
	["race.scourge.muse.w09.013"] = {
		"The graves around Deathknell are full of turned earth and fresh confusion. Everyone who climbs out needs a few days to learn the shape of the new life. Some of us are still learning.",
		"Deathknell: a chapel, a graveyard, and a steady trickle of the newly risen asking what year it is. Nobody laughs at them. Every one of us asked something like it once.",
		"In Deathknell, right now, someone newly risen is learning to stand again. Someone will be patient with them, as someone once was with each of us.",
	},
	["race.scourge.muse.w09.014"] = {
		"The Royal Apothecary Society answers every question with a polite smile and a closed door. I've learned to admire the door.",
		"The apothecaries work in quiet, and the quiet has a smell: vinegar, bitter root, something underneath that I decline to name. Whatever they're making, I'd rather be on its good side.",
		"Ask an apothecary what's in the vat and you'll get a lecture on everything except the vat. They are very good at that.",
	},
	["race.scourge.muse.w09.015"] = {
		"The Scarlet Crusade would burn me and sing while they did it. They call that purity. I call it a bonfire with a choir.",
		"In Hearthglen and in the Monastery they pray for the strength to destroy things like me. Fair enough. I pray to no one, and practice instead.",
		"The Crusaders don't hate the Scourge more than they hate us. They hate us more, I think: we're the dead who got away.",
	},
	["race.scourge.muse.w09.016"] = {
		"The Lich King sits on his ice at the top of the world, far from here. Some of us mean to visit him one day. Not to kneel.",
		"The Lich King is a long way off. That suits me for now. A debt that large deserves to be collected in person, and I'm not ready yet.",
	},
	["race.scourge.muse.w09.017"] = {
		"The orcs judge us by whether we hold the line. Fair. It's the first test I've had in years that has nothing to do with my smell.",
		"Tolerated is a fine word. I've been called worse by better armies.",
		"An orc once told me the Forsaken fight like people with nothing to lose. He meant it as a warning. I took it as a review.",
	},
	["race.scourge.muse.w09.018"] = {
		"The trolls keep a little distance and a lot of charms between themselves and me. Their witch doctors know more about the dead than most. Maybe that's the trouble.",
		"A troll made a sign with two fingers as I passed. I don't know what it means. I suspect it isn't 'welcome'.",
	},
	["race.scourge.muse.w09.019"] = {
		"Sometimes a tune surfaces, three notes and no words, from the life before. I hum it through a throat that rasps it into something else. It's still mine.",
		"I was alive once. That much is certain. The rest arrives in scraps: a smell of wet wool, a stair that creaked, a laugh I can't put a face to.",
		"Memory works like a cellar after a flood. Most of it is ruined; now and then I pull out something whole and have no idea whose it was.",
	},
	["race.scourge.muse.w09.020"] = {
		"The Scourge never asked me to be kind, or cruel. It asked nothing; it simply moved me. Now each choice is mine, and I make the gentle ones more often than people expect.",
		"Not every Forsaken is cruel. Some of us are only tired, and some are kinder than we ever were alive, as if we'd been given a second try at it.",
	},
	["race.scourge.muse.w09.021"] = {
		"The Light was everywhere when Lordaeron fell, in every chapel and every prayer, and it did not stop the plague. I don't curse it. I just stopped expecting it to come when called.",
		"There was a chapel in every village of the old kingdom. Most of them are rubble now. I pass them without anger and without kneeling, which is as close to peace as I've come.",
	},
	["race.scourge.muse.w09.022"] = {
		"Dying was the worst thing that ever happened to me, and I've made a full recovery. Mostly.",
		"Death? Overrated. I tried it once; the second act is better.",
		"I'd tell you to enjoy life while it lasts, but coming from me it sounds odd.",
	},
	["race.scourge.muse.w09.023"] = {
		"The living rush because the clock is chasing them. Mine stopped. I can wait out a grudge, a siege or a slow merchant with the same calm.",
		"Patience comes easily to the dead. We're in no danger of running out of time; only of running out of reasons.",
		"Hurry me if you like. I've already reached the end once; nothing else is urgent.",
	},
	["race.scourge.muse.w09.024"] = {
		"Hold on, something's come loose. No, not that. Not that either. Ah. Fine, carry on.",
		"If you see a finger on the road, it isn't mine. Probably. Let me count.",
	},
	["race.scourge.muse.w09.025"] = {
		"Fire frightens me more than it used to. Dry old flesh catches easily, and I've seen what a torch does to the dead. I keep a respectful distance from every hearth.",
		"The living go toward a fire to get warm. I go around it. It has no warmth to offer me, only a very quick ending.",
		"I've seen Forsaken step back from a campfire without thinking, the way the living step back from a cliff edge. The body knows what burns.",
	},
	["race.scourge.muse.w09.026"] = {
		"Of all the beasts that carry the Horde, ours are the bats. They don't flinch at us. They may be the only creatures that never have.",
		"The bats of Tirisfal are leathery, squealing and entirely without judgment. I'm fond of them for the last part.",
	},
	["race.scourge.muse.w09.027"] = {
		"Prince Arthas came home to cheering and killed his father on the throne. The throne is still up there under the open sky. None of us sits on it. It isn't that kind of kingdom anymore.",
		"The ruins above Undercity were the heart of Lordaeron once. Now they're a lid. I like knowing exactly what lies between me and the sky: broken stone and a bad memory.",
	},
	["race.scourge.muse.w09.028"] = {
		"Silverpine: pines, wolves, and the Sepulcher's crypts dug into a hill. The wall of Gilneas stands at its southern end. They shut themselves in to stay alive. We were already past that worry.",
		"The Sepulcher is a few crypts and a lot of tired Deathguards holding a forest for the Dark Lady. Every Forsaken outpost looks like that: not much, held hard.",
	},
	["race.scourge.muse.w09.029"] = {
		"In Southshore they'd ring the alarm bell at the sight of me. I was alive somewhere in the old kingdom, likely not far, and now I'm what the bell is for.",
		"To the people of Southshore I'm the enemy at the gate. To me they're the neighbors I can't remember. Neither of us is wrong, which is the worst of it.",
	},
	["race.scourge.muse.w09.030"] = {
		"The Deathguard don't doze at their posts. They can't. Best sentries in the Horde, and they never once ask for a day off.",
		"A Deathguard on a wall doesn't yawn, doesn't shiver, doesn't drift off. The living call that eerie. I call it a well-kept gate.",
	},
	["race.scourge.muse.w09.031"] = {
		"Under the sun of Durotar the orcs sweat, the trolls grin, and I simply dry out a little more, like a herb on a windowsill.",
		"Durotar's heat does nothing for a body like mine except hurry the embalming along. The orcs think I'm brave to wear this cloak. I'm keeping the pieces together.",
	},
	["race.scourge.muse.w09.032"] = {
		"When a living hand takes mine, I feel it flinch at the cold. Most of them hold on anyway, out of politeness. I count those.",
		"A handshake with the living is a small test. They feel the chill, I feel them decide whether to let go. The ones who don't, I remember.",
		"I offer my hand less than I used to. Not out of pride: out of mercy for the hand that has to take it.",
	},
	["race.scourge.muse.w09.033"] = {
		"Don't worry, I don't bleed much. Seep, perhaps. It's less dramatic.",
		"That? A scratch. On me, scratches stay scratches. There's nothing much left to pour out of them.",
	},
	["race.scourge.muse.w09.034"] = {
		"straightens up with a sound of joints settling into place, like a door on an old hinge.",
		"rolls {g:his|her} neck slowly; something in it pops, and {g:he|she} seems faintly satisfied with the result.",
	},
	["race.scourge.muse.w09.035"] = {
		"The Forsaken keep grudges the way the living keep heirlooms: carefully, and for a very long time. I have a few. I polish them.",
		"Forgiveness takes energy, and the dead must budget. I forgive small things. The large ones I file away.",
	},
	["race.scourge.muse.w09.036"] = {
		"Dying once taught me nothing about dying twice. Perhaps there's nothing after this. Perhaps that's what the first death was trying to tell me before the Scourge interrupted.",
		"The living fear the end. I saw it from close up, and then I was dragged back. What frightens me is not the dark: it's someone else's hand on the lever again.",
		"I fear the second death less than a second master. Dust I can accept. Strings, never again.",
	},
	["race.scourge.muse.w09.037"] = {
		"The goblins who run the zeppelins treat me like any other passenger: a fare, a weight, a thing that mustn't be sick over the rail. I could hug them.",
		"Goblins don't care if you're a corpse so long as your coin is alive. Honest people, in their way.",
	},
	["race.scourge.muse.w09.038"] = {
		"I read more now than I ever did, I suspect. Books don't mind how long you take, or what's left of the hands turning the pages.",
		"A long book and a quiet corner: the dead have time for both. Some of us have become terribly well read.",
		"The dead make good readers: we never fall asleep halfway through a chapter.",
	},
	["race.scourge.muse.w09.039"] = {
		"Tirisfal still grows pumpkins, fat and orange in fields the plague walked through. There's something stubborn in that soil. I recognize it.",
		"The fields of Tirisfal keep growing whatever is put in them, as if nobody had told the earth the kingdom ended.",
	},
	["race.scourge.muse.w09.040"] = {
		"Brill keeps a tavern for the living travelers and a graveyard so the rest of us feel at home. Thoughtful town.",
		"In Brill the innkeeper serves the living, the undertaker serves the dead, and they've never once quarreled over a customer.",
	},
	["race.scourge.muse.w09.041"] = {
		"I've a good few years left in me. Not in all of me, granted. The left knee is negotiating.",
		"Growing old worries me less these days. Rotting is more of a project.",
	},
	["race.scourge.muse.w09.042"] = {
		"The Plaguelands are the house we escaped. Some of us go back in, armed, to see the rooms where we were kept. I understand the urge. I don't share it every day.",
		"East of Tirisfal the land is still sick, the trees bent, the rivers foul. The Scourge never cleans up after itself. We, at least, sweep.",
	},
	["race.scourge.muse.w09.043"] = {
		"I lost a few years somewhere between the grave and the Dark Lady's halls. Nobody gives them back. I've stopped asking for a receipt.",
		"How long did I serve the Scourge? Months, a year? The time is there and empty, like a page someone tore out and kept.",
	},
	["race.scourge.muse.w09.044"] = {
		"I don't remember much of what my hands did while they belonged to the Scourge. I've decided that's a mercy, and I don't look under it.",
		"Some Forsaken remember everything they did as the Lich King's puppets. My memory of it is mostly holes. I can't decide which of us is luckier.",
	},
	["race.scourge.muse.w09.045"] = {
		"Call me an abomination if you like. Abominations are taller and have more stitches. I'm only a little untidy.",
		"The living have a whole list of names for us. I've heard most of them. 'Corpse' is honest, at least; I'll answer to that one.",
	},
	["race.scourge.muse.w09.046"] = {
		"The Dark Lady was the first to ask us what we wanted. Most of us had to think about it for a long time. Some still are.",
		"I follow Sylvanas because she broke the chain first and asked questions after. Most rulers do it the other way round.",
	},
	["race.scourge.muse.w09.047"] = {
		"A dreadlord stands at the Dark Lady's side in the Royal Quarter. She says he serves. I've seen enough masters to know how that word can turn.",
		"Varimathras smiles too much for something that answers to anyone. I keep my distance and my opinion, both carefully.",
	},
	["race.scourge.muse.w09.048"] = {
		"Dogs know. Every dog in every village barks itself hoarse when I come up the road. The cats only stare, which is worse.",
		"Horses shy, dogs howl, hens scatter. The animals of the living have never once been polite about me.",
	},
	["race.scourge.muse.w09.049"] = {
		"Our horses are like us: bones, a bit of leather and a stubbornness that outlasted the flesh. They don't want hay. They don't want anything. We understand each other.",
		"A skeletal horse never tires and never spooks. The living find it horrible. I find it restful company.",
	},
	["race.scourge.muse.w09.050"] = {
		"The living smell of bread, sweat and smoke, all at once, all the time. I'd forgotten how loud a living body is to the nose.",
		"Sometimes, in a crowd, I catch the warm smell of someone alive and something in me turns toward it, like a plant toward a window. I don't let it go further.",
		"Fresh bread, a sweaty horse, smoke in someone's hair: the living carry their whole day on them. I carry herbs and earth, and nobody asks about my day.",
	},
	["race.scourge.muse.w09.051"] = {
		"laughs, a dry sound like gravel shaken in a box, and doesn't seem to mind how it lands.",
		"lets out a short, rasping laugh that turns a few heads, and keeps walking.",
	},
	["race.scourge.muse.w09.052"] = {
		"stands so still for so long that a spider starts measuring {g:his|her} boot for a web.",
		"waits without shifting {g:his|her} weight even once, with the patience of something that no longer tires of standing.",
	},
	["race.scourge.muse.w09.053"] = {
		"rubs a pinch of bitter herbs into a seam at {g:his|her} collar, and the smell of the grave retreats a little.",
		"dabs a little oil from a small flask along a stiff joint, working it in with slow, practiced fingers.",
	},
	["race.scourge.muse.w09.054"] = {
		"tilts {g:his|her} head back and regards the open sky with mild suspicion, as if it might drop something.",
		"glances up at the wide sky with the faint unease of someone more used to a ceiling.",
	},
	["race.scourge.muse.w09.055"] = {
		"We were Arthas's people once, the ones he was meant to protect. He came back with a plague instead. I hope someone reminds him of that someday, with a blade.",
		"Every Forsaken was a subject of the crown Arthas threw away. We have a long list of complaints, and only one address.",
	},
	["race.scourge.muse.w09.056"] = {
		"Nothing in this body begs me to stop: no breath running short, no heart hammering. Whatever keeps me going now is will, plain and stubborn, and I keep it sharp.",
		"The living have their bodies to drive them: hunger, fear, the blood in their veins. I have only the decision to go on. I make it again every morning.",
	},
	["race.scourge.muse.w09.057"] = {
		"People ask whether the apothecaries will find a cure. For what, exactly? I'm not ill. I'm just finished, and carrying on regardless.",
		"A cure would mean going back to what I was. I don't remember enough of that person to want them back.",
	},
	["race.scourge.muse.w09.058"] = {
		"shakes out {g:his|her} cloak, and a small cloud of dust and one bewildered moth come out of it.",
		"brushes grave dirt from {g:his|her} sleeve with the air of someone who has given up expecting it to stay off.",
	},
	["race.scourge.muse.w09.059"] = {
		"Relax. If I wanted to eat you, I'd have been much quieter about it.",
		"No, I don't bite. I've kept my manners. Most of them, anyway; a few fell off with the rest.",
	},
	["race.scourge.muse.w09.060"] = {
		"The kingdom I lived in fought the orcs for years. Now I stand in their Horde, and orcs ask me the way to Undercity. History has a black sense of humor.",
		"Lordaeron built the camps where the orcs were kept. Now the orcs share their bread with Lordaeron's dead. I don't know what to call that, but it isn't nothing.",
	},
	["race.scourge.muse.w09.061"] = {
		"The channels of Undercity run thick and green, and the living hold their noses on the bridges. I lean on the rail and watch the sludge go by. Water was never this interesting.",
		"Green sludge in the canals, bats in the rafters, apothecaries in the corners. Undercity has a smell for every quarter, and I can no longer tell which ones are bad.",
	},
	["race.scourge.muse.w09.062"] = {
		"Stratholme burned on the prince's order before the plague could take it. Some say a few of its people walk with us now. If so, they died twice in the same week.",
		"Stratholme is still burning, in a way, all ruin and Scourge. I'd like to see it cleaned out. Not rebuilt: cleaned out.",
	},
	["race.scourge.muse.w09.063"] = {
		"Some of us do terrible things with the freedom we were given. Some of us were terrible alive, too. Death doesn't change a person as much as the living hope.",
		"The Forsaken are not one thing. There are apothecaries who would poison a river and Deathguards who would carry a child across one. I try to be the second sort.",
	},
	["race.scourge.muse.w09.064"] = {
		"I can't weep anymore. Sometimes I sit with something sad until it passes, the way you'd sit with a friend.",
		"Tears were the body's way of letting grief out. Mine stays in now, with nowhere to go. I take it for long walks.",
		"Something sad happens and my eyes stay dry. It isn't coldness. The well has simply been filled in.",
	},
	["race.scourge.muse.w09.065"] = {
		"I go to the tavern for the noise, not the ale. Ale tastes like wet straw to me now. The noise still tastes like being among people.",
		"One mug, nursed for hours. Innkeepers think I'm thrifty. In truth I only want to sit near warm voices.",
	},
	["race.scourge.muse.w09.066"] = {
		"Some days I come out of my rest certain I've just heard an order. It's always only a door, or the wind.",
		"A shout on a parade ground still sets my feet moving before I've decided anything. Then I decide, and stand still, just to prove I can.",
	},
	["race.scourge.muse.w09.067"] = {
		"'Here lies', the stones say, as if the matter were settled. Some of us didn't stay where we were put.",
		"Everyone wishes the dead a quiet sleep. Nobody asked us whether we were tired.",
	},
	["race.scourge.muse.w09.068"] = {
		"We are not what Lordaeron was, and we are not what the Scourge made us. We're something with no name yet, building as we go. That's frightening. It's also the first new thing in a long time.",
		"A people made entirely of survivors of the worst. We should be broken. Instead we keep ledgers, mend roofs and argue about taxes. I find that magnificent.",
		"Nobody planned the Forsaken. We happened, and then we decided to keep happening. Not a bad founding story, as such stories go.",
	},
	["race.scourge.muse.w09.069"] = {
		"takes a piece of bread from {g:his|her} pack, turns it over, and puts it back, as if it were a letter in a language once known.",
		"sniffs the air, head tilted, as though trying to place an old smell that has gone before it could be named.",
	},
	["race.scourge.muse.w09.070"] = {
		"tugs a sleeve down over the bare bone of {g:his|her} wrist, out of a courtesy the living rarely return.",
		"settles {g:his|her} hood so the worst of the face stays in shadow, a small kindness to anyone passing.",
	},
	["race.scourge.muse.w09.071"] = {
		"The Deathguard have a saying: a grave is only a room you haven't left yet. Most of them say it without smiling, which is how you know they mean it.",
		"An old Deathguard once told me: you've already lost the worst fight, so stop flinching at the small ones. I think of it more than I'd admit.",
	},
	["race.scourge.muse.w09.072"] = {
		"Yes, I'm dead. No, it isn't catching. Not anymore.",
		"Don't mind me. I'm a corpse, not a boor.",
	},
	["race.scourge.muse.w09.073"] = {
		"The living I meet will grow old and die while I stay as I am, give or take a few pieces. Making friends has become a strange arithmetic.",
		"Every living friend is a friend on loan. I know how the loan ends; I've been on the other side of it.",
		"I'll outlast most of the living people I'm fond of. I try not to say it aloud. They have enough on their minds.",
	},
	["race.scourge.muse.w09.074"] = {
		"I caught my reflection in a shop window and, for a moment, felt sorry for whoever that was. Then I recognized the cloak.",
		"Nobody will ever call me a beauty again. On the other hand, nobody will ever tell me I look a bit pale. I've gone well past that.",
	},
	["race.scourge.muse.w09.075"] = {
		"Tirisfal's light is thin and greenish, the trees bare and crooked. The living call it bleak. To me it looks like a place that has stopped pretending.",
		"Crooked trees, low hills, a sky that never quite commits to blue. Tirisfal suits us. It, too, looks like it survived something.",
	},
	["race.scourge.muse.w09.076"] = {
		"Frost, desert heat, swamp damp: weather is mostly a matter for the living. I notice it only when it gets into the hinges.",
		"I don't shiver and I don't sweat. A cloak, for me, is only modesty and somewhere to keep things.",
	},
	["race.scourge.muse.w09.077"] = {
		"Undercity is the finest city ever built in a cellar. Name a better one. Go on.",
		"Underground, damp, and ours. You won't find a prouder cellar anywhere in the world.",
	},
	["race.scourge.muse.w09.078"] = {
		"The Alliance would call it justice to put me back in the grave. I went there once without anybody's justice. I'm not going back for theirs.",
		"Lordaeron's old allies would rather see us burned than free. They had their chance to save us, and they came too late. We saved ourselves.",
	},
	["race.scourge.muse.w09.079"] = {
		"runs a thumb along the stitched seam at {g:his|her} jaw, a small absent gesture, the way the living touch an old scar.",
		"presses a loose flap of skin back into place with two fingers and smooths it down, as calmly as straightening a collar.",
	},
	["race.scourge.muse.w09.080"] = {
		"The orcs talk of Kalimdor's open plains as if they were a gift. I find all that sky a little indecent. Give me a ceiling and a few crypts.",
		"Thunder Bluff, Orgrimmar, the Crossroads: Horde places built in sun and wind. I visit, and coming back, the cellars feel like a blessing.",
	},
	["race.scourge.muse.w09.081"] = {
		"If anything waits past the second death, it already turned me away once. I'm not sure I'd knock again.",
		"The priests of the living promise a reward after death. I went there. If it exists, someone forgot to tell the Scourge to wait.",
	},
	["race.scourge.muse.w09.082"] = {
		"Whatever I owned in life went to someone else, or to the fire. Everything I carry now I earned after the grave. It's a smaller purse, and an honest one.",
		"No inheritance, no debts, no land. Death settled all my accounts at once. I've rarely had so little paperwork.",
	},
	["race.scourge.subzone_enter.w09.001"] = {
		"{subzone}. Whatever lives here will notice me before I notice it. The living always smell the dead first.",
		"{subzone}. I walk in as quietly as I can, which is quiet indeed. Nothing in me breathes loud enough to give me away.",
	},
	["race.scourge.subzone_enter.w09.002"] = {
		"{subzone}. Let's see who runs first.",
		"{subzone}. Mind the smell, everyone; I'm coming through.",
		"{subzone}. Nobody panic. I'm only passing.",
	},
	["race.scourge.subzone_enter.w09.003"] = {
		"enters {subzone} with a stiff, even stride, cloak drawn close, eyes moving over everything and blinking at nothing.",
		"walks into {subzone} without hurry, at the slow, unbothered pace of someone the road can no longer tire.",
	},
	["race.scourge.subzone_enter.w09.004"] = {
		"{subzone}. Did I know this place when I was alive? The name stirs nothing. That's an answer too.",
		"{subzone}. I listen to the name for an echo from before. Silence. I walk on with one thing less, or one weight less; I can't tell which.",
	},
	["race.scourge.subzone_enter.w09.005"] = {
		"{subzone}. First I look for torches and anyone with a grudge. Then I can admire the view.",
		"{subzone}. Exits, cover, and any sign of Crusader red. After that, the scenery.",
	},
	["race.scourge.subzone_enter.w09.006"] = {
		"{subzone}. I came here because I chose to. Nobody pointed. I'll never get used to how good that is.",
		"{subzone}. My own feet brought me, on my own errand. A small thing, for most people.",
	},
	["race.scourge.subzone_enter.w09.007"] = {
		"{subzone}. Quiet as a crypt. I'll fit right in.",
		"{subzone}. Smells of damp earth. Homely.",
	},
	["race.scourge.subzone_enter.w09.008"] = {
		"{subzone}. I have all the time in the world to look around, so I do, corner by corner.",
		"{subzone}. No hurry. The dead are never late for anything that matters anymore.",
	},
	["race.scourge.subzone_enter.w09.009"] = {
		"pauses at the edge of {subzone} and tilts {g:his|her} head, listening for footsteps with the unmoving patience of the dead.",
		"steps into {subzone} and goes still for a moment, so still that nothing nearby seems to notice the new arrival.",
	},
	["race.scourge.subzone_enter.w09.010"] = {
		"{subzone}. Somebody lived here, loved here, buried someone here. Every name has a graveyard in it somewhere.",
		"{subzone}. Every place is built on someone's grave, if you dig far enough. I've stopped finding that sad.",
	},
	["race.scourge.subzone_enter.w09.011"] = {
		"{subzone}. The Dark Lady's reach is long. Let's see if it reaches this far.",
		"{subzone}. One more name to report back to Undercity.",
	},
	["race.scourge.subzone_enter.w09.012"] = {
		"{subzone}. If anyone here makes a sign against evil at me, I'll wave back.",
		"{subzone}. I'll try to look harmless. It never works, but I like to keep in practice.",
		"{subzone}. In here, somewhere, a dog is about to start barking at me. Any moment now.",
	},
	["race.scourge.subzone_enter.w09.013"] = {
		"enters {subzone} with {g:his|her} hood drawn low, the way one enters a house where one may not be welcome.",
		"comes into {subzone} with a faint creak of old joints and nothing else to announce {g:him|her}.",
	},
	["race.scourge.subzone_enter.w09.014"] = {
		"{subzone}. The ground here holds its dead the usual way, quietly. I nod to them as I pass. Professional courtesy.",
		"{subzone}. Under my feet lie those who stayed put. I envy them a little, and pity them a little more.",
	},
	["race.scourge.subzone_enter.w39.city.001"] = {
		"{subzone}. I may have passed through here, back when I had opinions about dinner. Nobody has mentioned it.",
		"I try the name to see if it wakes anything. {subzone}. No. One more drawer, empty and very clean.",
	},
]==])

NS:RegisterContextTexts("race:scourge", "enUS", "base_social", [==[
	["greet.scourge.01"] = {
		"Alive? How fortunate. Enjoy it while it lasts.",
		"Don't stare at my jaw. I'm still attached to it.",
	},
	["bye.scourge.01"] = {
		"We will meet again. I, at least, will still be around.",
		"Goodbye. No rush on my end: time is one thing I have plenty of.",
	},
	["jest.scourge.01"] = {
		"The best part of being dead? No more colds.",
		"Eat? I try, to be polite. It all ends up on the floor.",
	},
	["pray.scourge.01"] = {
		"Pray? I stopped when I stopped breathing. But for you I'll make an exception, Dark Lady.",
		"No one listens down there. I say it anyway, out of habit.",
	},
	["race.scourge.farewell.w09.001"] = {
		"Farewell. Try to stay alive; coming back the way I did is more trouble than it's worth.",
		"Goodbye. Keep your flesh on your bones and your bones in order. Advice from an expert.",
	},
	["race.scourge.farewell.w09.002"] = {
		"Go well. The living have so little time; spend yours carefully, and spend a little of it coming back.",
		"Until next time. Keep a seat for me somewhere; I don't need it, but I like being expected.",
	},
	["race.scourge.greet.w09.001"] = {
		"Hello. Don't mind the smell; it comes with the freedom.",
		"Greetings. Yes, I'm talking. Yes, I'm dead. Both can be true.",
		"Pleased to meet you. I'd offer my hand, but you'd only count the fingers afterward.",
	},
	["race.scourge.greet.w09.002"] = {
		"Ah, a face that doesn't back away. Hello, and thank you for that.",
		"Hello, kindred spirit. Yes, kindred. The dead can still say it, and mean it.",
		"Good to see you. Truly. I don't say that to many.",
	},
	["race.scourge.jest.w09.001"] = {
		"The upside of being dead? Nobody asks me to help carry the coffin. Conflict of interest.",
		"A Forsaken walks into a healer's tent. 'How long have you had this?' 'Since the funeral.' They didn't even charge.",
	},
	["race.scourge.pray.w09.001"] = {
		"Light, if you're listening: you burn me now. I'm asking anyway. Make of that what you will.",
		"To whatever is up there, or down there, or nowhere: I'm still here. Take it as a prayer or a complaint.",
	},
	["race.scourge.thanks.w09.001"] = {
		"Thank you. You helped without first tallying what I am. I noticed.",
		"My thanks. Gratitude still works in this body, even if little else works properly.",
		"Thanks. I'll remember it, and the dead have all the time in the world to remember things.",
	},
	["race.scourge.thanks.w09.002"] = {
		"Thanks. I'd blush, but that takes blood moving somewhere.",
		"Much obliged. I'd buy you a drink, but I'd only sit and watch you enjoy it.",
	},
	["race.scourge.toast.w09.001"] = {
		"To the Dark Lady, who gave us back our own heads! And to whoever sews them back on afterward.",
		"To the living at this table: drink for me, I can't taste it. I'll enjoy watching.",
	},
]==])

NS:RegisterContextTexts("race:scourge", "enUS", "base_memory", [==[
	["mem.ret.scourge.w09.001"] = {
		"I remember {zone}, and that pleases me more than it should. My memory lost so much once that every place it keeps feels like a small victory.",
		"I've been to {zone} before, and I recall it clearly. After the grave took so much of my past, each new memory I hold on to is mine twice over.",
		"{zone}. I know this ground. The Forsaken collect memories carefully; the first collection was nearly all spilled.",
	},
]==])

NS:RegisterContextTexts("race:scourge", "enUS", "base_relations", [==[
	["race.scourge.relation_player.001"] = {
		"{other}. One of the few who never took a step back when I came close.",
		"There's {other}. They look at me and see a person. I don't forget that.",
		"{other}. Good. Someone who doesn't need me to be alive.",
	},
	["race.scourge.thanks.001"] = {
		"Thank you. It has been a long time since anyone helped me without holding their breath.",
		"My thanks. Not many would lend a hand to the dead.",
	},
	["race.scourge.relation_player.w02.01"] = {
		"{other}. Someone I'm glad to see. I'd forgotten that feeling had a taste.",
		"There's {other}. Whatever I lost when I died, this kind of gladness wasn't in the pile.",
	},
	["race.scourge.relation_npc.w09.001"] = {
		"A face I know. The living who get used to me are rare; I keep a careful count of them.",
		"{other} again. The first time, a step back. Now, barely a glance. Familiarity: the only cure I've found for being dead.",
		"Ah, this one. Knows me, and still talks to me. Small things matter more now than they did when I breathed.",
	},
	["race.scourge.relation_player.w09.001"] = {
		"{other}. Few of the living let me walk behind them. That one never even glances back.",
		"There's {other}. Trust is slow for the dead; our own prince betrayed us. That one has mine anyway.",
		"{other}. Someone I don't keep even half an eye on.",
	},
	["race.scourge.relation_player.w09.002"] = {
		"{other}! Something in this cold chest lifts a little. I'll call it gladness; nothing else moves in there.",
		"Ah, {other}. Company I'd choose. For a corpse, I'm surprisingly particular.",
	},
	["race.scourge.relation_player.w09.003"] = {
		"I owe {other}. Debts are one of the few things I still feel the full weight of.",
		"{other}. Helped me when helping the dead earns nobody any thanks. I keep a short list of such people. It is very short.",
	},
	["race.scourge.relation_player.w09.004"] = {
		"{other}. I've learned to read the living: the hand that strays, the smile that waits. I'm reading now.",
		"There's {other}. I don't need to sleep, so I never need to turn my back. Useful, around certain people.",
		"{other}. Watch, and say nothing.",
	},
	["race.scourge.relation_player.w09.005"] = {
		"{other}. The rot takes my flesh slowly. My grudges, it leaves alone.",
		"There's {other}. I died once and forgave nothing on the way back. No reason to start now.",
	},
	["race.scourge.relation_player.w09.006"] = {
		"{other}. A rival keeps the mind sharp, and the mind is the part of me that's still mine. I'll take the exercise.",
		"Ah, {other}. Whatever you're winning at, I can be patient about it. Patience is all I have now.",
	},
	["race.scourge.relation_player.w09.007"] = {
		"{other}. We fought in the same knot. I took a wound no living body would shrug off, and that one never flinched at the sight.",
		"There's {other}, who fought beside me. It takes a stomach to stand shoulder to shoulder with the dead. That one had it.",
	},
	["race.scourge.relation_player.w09.008"] = {
		"{other}, after a long while. Time runs strangely for the dead. I noticed this absence anyway.",
		"There's {other}. A month and more. I've stopped counting most things, but I counted that.",
	},
	["race.scourge.relation_player.w09.009"] = {
		"{other}! Another of the Dark Lady's free dead, and a friend besides. We can stop pretending to be comfortable around the living.",
		"There's {other}. Two Forsaken who chose each other's company. In Undercity they'd call it unusual. I call it lucky.",
	},
	["race.scourge.relation_player.w09.010"] = {
		"{other}. If I still had a pulse, it would be racing. Instead there's only this cold, and the cold is patient.",
		"There's {other}. I've been to the grave and back. A grudge like this I'd carry down there twice.",
		"{other}. Not here.",
	},
	["race.scourge.relation_player.w09.011"] = {
		"{other}. I know that face. My memory drops a great deal these days, but it held on to this.",
		"A familiar figure: {other}. The dead forget their own names sometimes. Not that one's.",
	},
	["race.scourge.relation_player.w09.012"] = {
		"{other}. Fear without a heartbeat is a strange thing: no racing, no sweat, only a cold that sharpens. I keep very still.",
		"There's {other}. Part of me wants to vanish into the crowd. The old Forsaken habit: hide first, ask later.",
	},
]==])

NS:RegisterContextTexts("race:scourge", "enUS", "base_context", [==[
	["race.scourge.npc_meet.001"] = {
		"{other} asks whether I'll be eating. A kind question, and a brave one. I say no, to spare us both.",
		"A room? I'll take it. I don't sleep, but brooding is more comfortable with a door to close.",
	},
	["race.scourge.npc_meet.002"] = {
		"No need to worry, my coin is clean. Cleaner than my hands, anyway.",
		"I'll buy, if you can bring yourself to take money from a corpse.",
	},
	["race.scourge.other_action.001"] = {
		"An invitation? To me? The living are getting braver.",
		"A group. Fine. I won't eat your rations, and I don't need a turn to sleep.",
	},
	["race.scourge.npc_meet.w02.01"] = {
		"The guard's hand drifts toward the hilt as I pass. Fair. I'd do the same.",
		"A guard watches me a little longer than the others. I nod. It costs me nothing, and it confuses them.",
		"Hands in plain sight, pace unhurried. Guards and the dead get along best that way.",
	},
	["race.scourge.other_action.w02.01"] = {
		"A wave? At me? Well. I'll wave back, slowly, so nothing falls off.",
		"How friendly. Most people greet me with a torch in hand.",
	},
	["race.scourge.npc_meet.w09.001"] = {
		"Just a chair in the corner, please. I won't be eating, and I promise not to lower the mood any further than I already have.",
		"Don't trouble with fresh sheets. I lie down out of habit more than need, and I don't toss and turn.",
		"Something to drink? Pour whatever is cheapest. I can't taste the difference, and you can keep the good cask for the living.",
	},
	["race.scourge.npc_meet.w09.002"] = {
		"The hearth is the first thing I look for in an inn. Not for the warmth; I feel little of it. For the way the living gather around it.",
		"Mugs, steam off the stew, someone laughing too loud. I was alive once and sat at tables like these. The details won't come back, only the shape.",
	},
	["race.scourge.npc_meet.w09.003"] = {
		"{other} doesn't flinch and doesn't smile. Just sets down the mug and moves on. Honestly, the best welcome I've had all week.",
		"Few words, short manners, not the least bit impressed. No warding sign, no shriek. I could almost grow fond of this place.",
	},
	["race.scourge.npc_meet.w09.004"] = {
		"Yes, I'm buying. No, I won't be touching the fruit. Let's both be relieved about that.",
		"My coin spends like anyone's. It's been in a crypt, not a sewer. Mostly.",
		"You can stop gripping the counter like that. I'm here to shop, not to haunt your stall.",
	},
	["race.scourge.npc_meet.w09.005"] = {
		"Bread, cheese, dried meat. I buy some anyway. Chewing gives the jaw something to do, and the stitches seem to like the exercise.",
		"Thread, needles, a little embalming salt if the merchant has any. The shopping list of the dead is short and very practical.",
		"The merchant names a price and adds a little for the smell, I suspect. I let it pass. Arguing tires the living far more than it tires me.",
	},
	["race.scourge.npc_meet.w09.006"] = {
		"{other} is cheerful with me. Genuinely cheerful. Either business is very slow or this one has a stronger stomach than most.",
		"A smile, across the counter, aimed at a corpse. I don't quite know what to do with my face. It doesn't do much these days anyway.",
	},
	["race.scourge.npc_meet.w09.007"] = {
		"The guard's eyes go to my jaw, then my hands, then back to the jaw. Everyone checks the jaw.",
		"A guard sizes me up. I know that look well: not hatred, just a quiet tally of what would happen if I suddenly lost my mind.",
	},
	["race.scourge.npc_meet.w09.008"] = {
		"At ease. I'm on your side, whatever my face suggests.",
		"Same banner, guard. The Horde took us in; you may as well stop gripping that weapon.",
		"Easy. The Dark Lady struck the same pact your Warchief did. I'm in it too, rot and all.",
	},
	["race.scourge.npc_meet.w09.009"] = {
		"An Alliance guard. Some of us once stood at posts like that under Lordaeron's colors. Now we're what those posts were built against.",
		"Alliance steel, watching me. Lordaeron's children and its dead, eyeing each other across a road. Neither side likes the view.",
	},
	["race.scourge.npc_meet.w09.010"] = {
		"The flying beast sniffs at me longer than it should. Then it lowers its head. Whatever it smelled, it has decided I'm cargo.",
		"If I fall off, I'll likely survive the landing. In pieces, perhaps. The dead are very relaxed about heights.",
		"The flight master looks at me, then at the mount, then at the straps. Yes. Tie them tight. I'd rather not lose an arm over the hills.",
	},
	["race.scourge.npc_meet.w09.011"] = {
		"One of ours minding the roost. Good. Give me a mount that doesn't care what I smell like.",
		"Ah, someone of our own stitching. Pick me a steady mount, and we'll skip the part where everyone holds their nose.",
	},
	["race.scourge.npc_meet.w09.012"] = {
		"Lessons, again. The mind still learns, even if the flesh no longer grows. That was the first good news I had after I rose.",
		"Teach me. I've nothing but time and a will of my own, and I mean to spend both on getting better at this.",
		"Training. Strange, to improve a body that is slowly coming apart. Then again, it was the mind the Lich King wanted, and he won't have it.",
	},
	["race.scourge.npc_meet.w09.013"] = {
		"Shout if you like. I spent long enough with a voice in my head giving orders. Yours, at least, I can argue with.",
		"A hard teacher? Good. Pain barely reaches me anyway; you'll have to try patience instead.",
	},
	["race.scourge.npc_meet.w09.014"] = {
		"Store it well. I'm in no hurry to come back for it. I'm in no hurry for anything.",
		"Valuables to deposit. Before you ask: no, none of them came out of a grave. Recently.",
		"Keep these safe. It's not that I fear losing them. I just find it comforting that something of mine stays in one piece.",
	},
	["race.scourge.npc_meet.w09.015"] = {
		"{other} asks for help, and shudders only a little. Fair enough. I'll take the job; working for the living is how the dead earn a place among them.",
		"Someone needs a task done and chose the corpse in the room. Desperation, perhaps. Perhaps trust. I'll act as if it's trust.",
		"A request, freely made, and I'm free to refuse it. That freedom is still new enough to taste sweet. I'll say yes anyway.",
	},
	["race.scourge.npc_meet.w09.016"] = {
		"One of ours. No need for the speech about duty to the Dark Lady; just tell me where.",
		"We're both Forsaken, so skip the polite distance. What needs doing, and who needs burying?",
	},
	["race.scourge.npc_meet.w09.017"] = {
		"A tauren asking the Forsaken for help, and meaning it. The tauren spoke for us when the Horde might have turned us away. I don't forget that.",
		"Those big, patient eyes, looking at me without disgust. I'd do the task for that alone.",
	},
	["race.scourge.npc_meet.w09.018"] = {
		"Behind the counter, one green hand pours and the other stays near the cleaver. I'd be insulted, if it weren't such sensible service.",
		"Orcs keep this house. Honor and plain speech, they say. The plain speech, at least, I can read on that face: don't start anything.",
	},
	["race.scourge.npc_meet.w09.019"] = {
		"Make your sign against the dead if you need to. Then sell me something. Both can happen at once.",
		"Trolls and Forsaken, trading. Nobody trusts anybody, everybody's polite. The Horde in miniature.",
	},
	["race.scourge.npc_meet.w09.020"] = {
		"The Dark Lady. She broke the chain in our heads and asked only that we keep our wills sharp. I bow, as low as these old joints allow.",
		"Lady Sylvanas. Freedom has a face, and it is this pale and this cold. No one else would have dragged us out of the Lich King's grip.",
		"The Banshee Queen herself. Some of us follow her from love, some from fear, some from plain gratitude. I stand here and can't tell which is mine.",
	},
	["race.scourge.npc_meet.w09.021"] = {
		"sets the coins on the counter one at a time, slowly, so the merchant need not touch a dead hand.",
		"keeps {g:his|her} fingers clear of the merchant's and slides the payment across with the tips of the nails.",
	},
	["race.scourge.npc_meet.w09.022"] = {
		"Sorrow, plain on {other}'s face. The living grieve with their whole body. I remember that much, and envy it a little.",
		"{other} looks the way the ruins of Lordaeron look to me: something broken, still standing. I keep my voice low.",
	},
	["race.scourge.other_action.w09.001"] = {
		"Count me in. If something has to walk in first, let it be the one who's already dead.",
		"An invitation. I'll come, and I'll try not to drip on anyone.",
		"Fine. I fight well and complain little. The complaining stopped about when the breathing did.",
	},
	["race.scourge.other_action.w09.002"] = {
		"A duel? Very well. Don't be alarmed if something comes loose. It isn't a forfeit.",
		"Accepted. Pain reaches me late and lightly. You'll have to be convincing.",
		"A bout with the dead. Bold choice. I like bold.",
	},
	["race.scourge.other_action.w09.003"] = {
		"answers the gesture with a slow nod, careful of the jaw.",
		"lifts a gray hand in reply, the stitches at the wrist creaking faintly.",
		"returns the greeting with a stiff little bow, the kind that joints like these still allow.",
	},
	["race.scourge.other_action.w09.004"] = {
		"A trade? Fine. Everything I hand over has been cleaned. More or less.",
		"Let's deal. They say the dead drive hard bargains. We've little else to spend our wanting on.",
	},
	["race.scourge.other_action.w09.005"] = {
		"Another task taken on. My will, my choice, my errand. After the Scourge, even chores feel like freedom.",
		"A job accepted. Afterward I listen for any other voice that might have said yes for me. Silence. Good.",
	},
]==])

NS:RegisterContextTexts("race:scourge", "enUS", "base_world", [==[
	["race.scourge.journey.001"] = {
		"Up and away. The wind goes straight through me, which saves it the trouble of going around.",
		"Flying. If I fall, at least it won't be the first time I've died.",
		"The world shrinks below. From up here you can't tell which fields the plague took.",
	},
	["race.scourge.quest_complete.001"] = {
		"Done. You may stop staring now.",
		"There. No need to thank me, and no need to stand so far away.",
		"Finished. I'd shake your hand, but you would rather I didn't.",
	},
	["race.scourge.quest_complete.002"] = {
		"I chose to do that. No voice in my head but mine. It still feels like a small miracle.",
		"A task taken up and carried to the end by my own will. The Scourge never gave me that.",
		"Done, and done because I decided so. Each time it tastes a little less strange.",
	},
	["race.scourge.quest_complete.003"] = {
		"inclines {g:his|her} head with stiff courtesy, a gesture from a life long buried.",
		"hands the matter over and steps back, like someone used to people preferring a little distance.",
		"gives a dry, rasping sound that might once have been a satisfied sigh.",
	},
	["race.scourge.quest_progress.001"] = {
		"Part of it, then. I have patience to spare; it's one of the few things I kept.",
		"Not done, but moving. Like me.",
	},
	["race.scourge.journey.w02.01"] = {
		"Down on the ground. It doesn't care what I am, which makes it better company than most.",
		"Feet on the ground. Nothing in me complains about the flight. Nothing in me complains about much, anymore.",
	},
	["race.scourge.journey.w09.001"] = {
		"The ground lets go of me. No lurch in the stomach, only a mild curiosity about the view.",
		"Airborne. The living grip the harness until their knuckles go white. Mine are already that color, so I simply hold on.",
		"Up into the wind. The cold up here can't find anything in me that still minds it.",
	},
	["race.scourge.journey.w09.002"] = {
		"settles into the saddle as the beast lifts off, back straight and body perfectly still, like cargo that knows its destination.",
		"rises into the air without so much as a gasp, cloak snapping, hands resting on the harness.",
	},
	["race.scourge.journey.w09.003"] = {
		"If I fall off, just leave me. I'll walk back.",
		"Steady, beast. You're carrying a corpse with appointments.",
	},
	["race.scourge.journey.w09.004"] = {
		"From above, the land looks whole. The living see fields and roads. I keep looking for the places where something went wrong, out of habit.",
		"Below, the roads look like stitches holding the land together. I know a little about stitches.",
	},
	["race.scourge.journey.w09.005"] = {
		"Down. My joints creak a little from sitting still so long. That's the whole of my travel sickness.",
		"Ground again. A living rider would be stretching and groaning. I only have to check that nothing fell off on the way.",
		"Landed, and not a hair out of place. Mostly because there aren't many left.",
	},
	["race.scourge.journey.w09.006"] = {
		"climbs down from the saddle stiffly and pats {g:his|her} pockets, and then {g:his|her} seams, to make sure everything arrived.",
		"steps off the mount and stands a moment, unruffled, the wind still tugging at the cloak and at nothing else.",
	},
	["race.scourge.journey.w09.007"] = {
		"Thank you for the ride. You were very calm about the passenger.",
		"Good flight. Nobody screamed, not even me.",
	},
	["race.scourge.journey.w09.008"] = {
		"Back on the ground, among the living and their noise. The sky was quieter. The sky doesn't stare.",
		"On the ground. Now begins the part where people step aside without quite knowing why.",
	},
	["race.scourge.journey.w09.009"] = {
		"Flying, I remember that the living used to feel joy at this. I look for it in myself and find something smaller: a kind of quiet.",
		"The wind rushes past and I feel nothing of its cold. A pity. I'd like to have felt this once with a living face.",
	},
	["race.scourge.journey.w09.010"] = {
		"Down, and the earth under me again. I spent long enough under it; on top suits me better.",
		"Ground. Good. I've known the earth from below and from above, and walking on it is still my favorite.",
	},
	["race.scourge.journey.w09.011"] = {
		"Up, beast. And no sudden drops; some of my parts are only tied on.",
		"Smooth flying, please. I'm held together with thread and good intentions.",
	},
	["race.scourge.quest_complete.w09.001"] = {
		"Here it is, finished. You may count your fingers after we part, if it makes you feel better.",
		"All done. Go on, check that nothing of mine dropped in there. A finger, an ear. It happens.",
		"Finished, and nothing of me fell off on the job. I call that a good day.",
	},
	["race.scourge.quest_complete.w09.002"] = {
		"I gave my word and kept it. A small thing for the living. For one of us, a word kept is proof there is still someone inside to keep it.",
		"Promised, and delivered. Whatever else the grave took, it left me able to keep a promise.",
		"My word, freely given and freely kept. The dead are supposed to be faithless. I enjoy disappointing people.",
	},
	["race.scourge.quest_complete.w09.003"] = {
		"closes the matter with a short nod, the dry joints of {g:his|her} neck giving a faint creak.",
		"works stiff fingers open and shut once, as if to make sure the hands that did the work are still attached, and lets them fall.",
	},
	["race.scourge.quest_complete.w09.004"] = {
		"Pay me in coin, not in that look. I've had plenty of the look.",
		"Coin, please. The face you're making doesn't spend anywhere I've been.",
		"Your gold, if you don't mind. Keep the shudder; I already have a collection.",
	},
	["race.scourge.quest_complete.w09.005"] = {
		"Finished. For a moment I almost felt the old satisfaction, the warm kind. Then it passed, and the plain kind stayed. I'll take the plain kind.",
		"The living celebrate this sort of thing with supper and company. I stand here a while, and that is my celebration.",
	},
	["race.scourge.quest_complete.w09.006"] = {
		"Another task for Undercity. The Forsaken are few, so each of us has to count for ten.",
		"That's one more thing the Forsaken did for themselves. Nobody else was going to.",
		"Mark it down for the Forsaken. We're used to nobody else keeping score.",
	},
	["race.scourge.quest_complete.w09.007"] = {
		"Nobody fainted when I handed it over. Either I'm getting better at standing politely, or they're getting used to us.",
		"Not one scream at the hand-over. Progress, for the Forsaken, is measured in screams not screamed.",
		"They thanked me from ten paces off. A Forsaken learns to hear gratitude at a distance.",
	},
	["race.scourge.quest_complete.w09.008"] = {
		"says nothing for a moment, then gives a dry rasp of a laugh that seems to surprise even {g:him|her}.",
		"lets out a hoarse sound of approval, the closest thing to a sigh that a body without breath can manage.",
	},
	["race.scourge.quest_complete.w09.009"] = {
		"The apothecaries would want a full report: what I saw, what I touched, what it smelled like. Let them wait. I'm enjoying the finishing.",
		"Undercity always has an apothecary ready to make me write all this down in a ledger, with measurements. I'll give them a shrug.",
	},
	["race.scourge.quest_complete.w09.010"] = {
		"There. Done by someone with no pulse and all the patience in the world. You got a bargain.",
		"Finished. No meals, no sleep, no complaints. The dead make excellent hired help.",
		"All taken care of. I didn't even stop to eat. Then again, I rarely do.",
	},
	["race.scourge.quest_complete.w09.011"] = {
		"The Lich King had me fetch and carry without end, and none of it was mine. This errand was no grander, but I chose it. That is the whole difference, and it's enormous.",
		"Under the Scourge, every task finished only led to the next order. Now a task ends, and the next one waits until I decide.",
	},
	["race.scourge.quest_complete.w09.012"] = {
		"Tell the orcs a Forsaken did this. They won't believe it, and then they'll have to.",
		"If anyone in the Horde asks, say it was one of Sylvanas's people. Let them chew on that.",
	},
	["race.scourge.quest_complete.w09.013"] = {
		"I used to finish things because life was short. Now there's no hurry at all, and I finish them anyway. Habit, or something better than habit.",
		"When I was alive, a task like this was a race against the years. The years have stopped counting me. I did it anyway.",
	},
	["race.scourge.quest_complete.w09.014"] = {
		"sets the last of it aside and pushes a loose jaw back into place with the heel of a hand, plainly satisfied.",
		"gives a satisfied nod, then has to steady {g:his|her} jaw, which nodded a little more than the rest of {g:him|her}.",
	},
	["race.scourge.quest_complete.w09.015"] = {
		"The Scarlet Crusade calls us abominations. Abominations, it turns out, keep their word.",
		"Let the Crusade preach about the walking dead. This walking dead finished the job.",
	},
	["race.scourge.quest_complete.w09.016"] = {
		"No one waits to hear how it went. I tell myself anyway, briefly, and the telling is enough.",
		"Finished, and nobody to tell. I'll tell the stones of Undercity later; they've heard worse.",
	},
	["race.scourge.quest_complete.w09.017"] = {
		"Sorry about the smell. The work's good, at least, and the work's what you asked for.",
		"It's done. Yes, that smell is me. No, it doesn't come off.",
		"Finished. I'd stand closer to hand it over, but I'm told embalming oils are an acquired taste.",
	},
	["race.scourge.quest_complete.w09.018"] = {
		"Lordaeron's throne room sits in ruins above Undercity. Every small task like this one is a way of saying the dead still live there, and still mean to.",
		"Above the city, the old capital crumbles. Below it, we get things done. One more done.",
	},
	["race.scourge.quest_complete.w09.019"] = {
		"You can breathe now. I won't take offense; I've given it up myself.",
		"Finished. You can unclench now. I don't bite. Rarely.",
	},
	["race.scourge.quest_complete.w09.020"] = {
		"Whoever I was before would have been proud of this, I think. I can't ask them. I'll be proud on their behalf.",
		"The person I was in Lordaeron might have done this better or worse. I'll never know. This version did it.",
	},
	["race.scourge.quest_complete.w09.021"] = {
		"That's done. Tell whoever's next on the list that the dead are in a working mood.",
		"Bring me the next one. The dead don't tire, and I'd hate to waste that.",
	},
	["race.scourge.quest_complete.w09.022"] = {
		"stands still a while after the hand-over, unblinking, as though listening for a feeling that is slow to arrive.",
		"lingers a moment with a faintly puzzled look, the look of someone checking a pocket for something that used to be there.",
	},
	["race.scourge.quest_complete.w09.023"] = {
		"The coin will buy food I can barely taste. I'll buy it anyway; chewing passes the time, and it reminds the jaw what it's for.",
		"A reward for the living is a hot meal. Mine is a cold one, eaten for the habit. It still feels like a reward.",
	},
	["race.scourge.quest_complete.w09.024"] = {
		"Finished. Don't make a fuss; I wouldn't know what to do with it.",
		"There. No speeches, please. The dead are poor at accepting compliments.",
		"Done and delivered. Whatever thanks you had planned, consider it received.",
	},
	["race.scourge.quest_complete.w09.025"] = {
		"Tirisfal taught us one thing early: the Forsaken get what they work for, and little else. Here's a little more, worked for.",
		"Brill, Deathknell, the Sepulcher: our people built every outpost out of errands like this one. I've laid my brick.",
	},
	["race.scourge.quest_complete.w09.026"] = {
		"I'll admit it: I thought about quitting halfway. Then I remembered nobody can make me quit either.",
		"Finished. My own will got me through, the same stubborn thing that told the Lich King no.",
	},
	["race.scourge.quest_complete.w09.027"] = {
		"Done, and I didn't even die doing it. Again.",
		"Another job survived. I use the word loosely.",
		"Over, and in one piece. Most of one piece.",
	},
	["race.scourge.quest_complete.w09.028"] = {
		"wipes a smear of something dark from {g:his|her} sleeve, inspects the stitching beneath it, and moves on to whatever comes next.",
		"tugs a frayed stitch at {g:his|her} wrist tight again, the way the living might straighten a collar after a job well done.",
	},
	["race.scourge.quest_progress.w09.001"] = {
		"Some of it done. The rest will keep; most things keep better than I did.",
		"Partway. Slow and steady, like the rot, only in a useful direction.",
		"Halfway. I'm in no hurry; the grave cured me of hurry.",
	},
	["race.scourge.quest_progress.w09.002"] = {
		"counts the remainder on stiff fingers, loses a knuckle's worth of patience, and carries on.",
		"ticks something off on stiff gray fingers and walks on without hurry.",
	},
	["race.scourge.quest_progress.w09.003"] = {
		"All of it. Back to whoever asked, and I'll try not to make them flinch.",
		"Everything's gathered. Time to collect and watch someone pretend not to stare.",
		"Finished here. Now the walk back, which for once I don't mind; my legs never tire.",
	},
	["race.scourge.quest_progress.w09.004"] = {
		"Ready to hand over. I don't feel eager, exactly, but I remember eager, and this is close.",
		"All of it gathered. Some pale cousin of pride stirs. I'll let it come along.",
	},
	["race.scourge.reputation_change.w09.001"] = {
		"They think a little better of one of the Forsaken. I didn't expect it to matter. It does, a bit.",
		"A sliver more trust, given to the dead. I'll carry it carefully; it's fragile, and so are they.",
		"Someone has decided I'm less of a monster than they thought. Small victory. I'll keep it.",
	},
	["race.scourge.rest_enter.w09.001"] = {
		"A place to rest. I don't need the bed the way the living do, but I'll take the quiet, and the right to sit without being stared at.",
		"Safe walls. I don't tire, exactly, but something in me unclenches, a fist I didn't know I was making.",
		"At last somewhere I can stop being watched. The dead don't need sleep; what we need, now and then, is to be ignored.",
	},
	["race.scourge.rest_enter.w09.002"] = {
		"A chair, no bed. The dead make cheap guests: we don't sleep, we barely eat, and we never complain about the draft.",
		"No room for me, thanks. A corner will do, and I'll try not to frighten the other guests.",
	},
	["race.scourge.rest_enter.w09.003"] = {
		"sits down with the stiff care of old joints, and goes so still that the room soon forgets {g:he|she} is there.",
		"finds a corner out of the way, draws up {g:his|her} hood and settles into a patient, unbreathing stillness.",
		"lowers {g:himself|herself} onto a bench and lays both hands flat on the table, as if to anchor a body that has forgotten how to tire.",
	},
]==])

NS:RegisterContextTexts("race:scourge", "enUS", "base_dialogues", [==[
	["race.scourge.npcd_flightmaster_bye.w09.001"] = {
		"Hold tight. At least the cold up there won't bother you; the living land with their teeth chattering.",
		"Off you go. And keep that jaw well fastened; it's breezy at the top.",
	},
	["race.scourge.npcd_flightmaster_open.w09.001"] = {
		"Climb up. The beasts didn't care for the smell of the Forsaken at first. They've learned. So have I.",
		"Up you go. No need to calm the beast for you; you don't tremble, and it can tell.",
	},
	["race.scourge.npcd_flightmaster_route.w09.001"] = {
		"Long and cold. Not that cold means much to you. Enjoy the quiet.",
		"Quiet up there. Most riders talk to keep their nerve; your people just sit and watch the ground slide by.",
	},
	["race.scourge.npcd_guard_bye.w09.001"] = {
		"On your way. And if a Scarlet asks who you are, don't stop to answer.",
		"Move along. Try to come back in one piece out there; I'm told stitches are a nuisance to redo.",
	},
	["race.scourge.npcd_guard_danger.w09.001"] = {
		"Some priests of the Light don't ask whose side you're on before they burn you. Keep clear of the zealous ones.",
		"Out there, plenty of folk see a Forsaken and think Scourge. Give them a moment to think again before you reach for steel.",
	},
	["race.scourge.npcd_guard_directions.w09.001"] = {
		"You can walk as long as you like without tiring, so take the long way round. It's the one with fewer questions.",
		"Main road, and ask again further on. Pay the stares no mind; few folk have met a Forsaken who asks the way politely.",
		"You'll find it. The dead have patience for walking in circles, I'm told; the rest of us only get sore feet.",
	},
	["race.scourge.npcd_guard_open.w09.001"] = {
		"Forsaken. State your business, and don't take the spear personally; I hold it like this for everyone.",
		"You lot keep strange hours and stranger company. Still, you've never given me trouble. What is it?",
		"Easy. I've seen the Scourge, and you're not it; I can tell by the way you stand there waiting for me to speak.",
	},
	["race.scourge.npcd_innkeeper_bye.w09.001"] = {
		"Off with you. I'll air the room after; nothing personal.",
		"Take care of yourself. Whatever's holding you together, keep it dry.",
		"Farewell. Quietest guest I've had in a month; not one snore out of you.",
	},
	["race.scourge.npcd_innkeeper_news.w09.001"] = {
		"Folk on the road say the Scarlet Crusade is growing bolder in Tirisfal. I'd keep off their roads, in your place; they don't ask questions first.",
		"Travelers out of the Plaguelands say the Scourge hasn't given an inch. I suppose that's no surprise to you.",
		"There's talk the Royal Apothecary Society is buying odd things again: bones, roots, whole crates of both. Nobody asks what for.",
	},
	["race.scourge.npcd_innkeeper_open.w09.001"] = {
		"Come in. You won't need the fire, I suppose, but sit near it anyway; it makes the others less nervous.",
		"Ah, the Forsaken. Fine by me: your people never send the stew back, and never ask for seconds.",
	},
	["race.scourge.npcd_innkeeper_open.w09.002"] = {
		"Don't mind the looks from the corner. They'll get used to you. I did, and it only took me a week.",
		"In you come. There's a table by the window, where the air moves. Not for your sake; my other guests prefer it.",
	},
	["race.scourge.npcd_innkeeper_rest.w09.001"] = {
		"A room? It's yours, though I hear your people sit up more than they sleep. The chair by the bed is a good one.",
		"The bed's yours, for lying still in, if nothing else. Nobody will knock; I'll see to that.",
	},
	["race.scourge.npcd_innkeeper_sit.w09.001"] = {
		"Sit, then. I won't bring you a drink you'll only stare at; just say if you want one.",
		"Make yourself at ease. I know you can sit there for hours without moving; the others find it unsettling, I find it restful.",
	},
	["race.scourge.npcd_innkeeper_thanks.w09.001"] = {
		"You're welcome. It isn't often a thank-you comes out sounding like gravel; it sticks with a person.",
		"No trouble at all. You've better manners than half my living guests, and you smell only a little worse.",
	},
	["race.scourge.npcd_merchant_bye.w09.001"] = {
		"Farewell. Come back before your next patch job; I've thread that holds.",
		"Good trading. No fuss, no small talk, no fingers on the bread. You Forsaken are my favorite kind of customer.",
		"Go well. And if anyone at the door flinches as you pass, they flinched at me too, once.",
	},
	["race.scourge.npcd_merchant_news.w09.001"] = {
		"Embalming salts are scarce, I hear; somebody's buying them by the cartload. Might be worth stocking up while you can.",
		"Trade along Lordaeron's old roads is thin. The Scarlets block one end, the Scourge the other, and your people walk in between.",
	},
	["race.scourge.npcd_merchant_open.w09.001"] = {
		"Coin is coin, and yours doesn't smell. Much. What are you after?",
		"Selling to the Forsaken is simple: you don't argue over the bread, and you know exactly what you came for.",
	},
	["race.scourge.npcd_merchant_open.w09.002"] = {
		"Mind the stitches on that hand when you pick things up; I'd hate for any part of you to stay behind on my shelf.",
		"Take your time. Your people look at goods the way an apothecary looks at a sample: slowly, and without blinking.",
	},
	["race.scourge.npcd_merchant_thanks.w09.001"] = {
		"Thanks yourself. Coming from someone who's already been through the worst of it, a thank-you carries weight.",
		"You're welcome. That rasp of yours makes a thank-you sound like a secret. I'll keep it.",
	},
	["race.scourge.npcd_merchant_wares.w09.001"] = {
		"Thread, needles, thick wraps, and a few tonics that work whether or not you can taste them. Your people buy the lot.",
		"Sturdy bandages and salves that keep the rot at bay. I stock them for the Forsaken; nobody else buys those salves.",
	},
	["race.scourge.npcd_trainer_open.w09.001"] = {
		"Good: you don't tire, and you don't flinch at a bruise. We can go longer than I'd dare with the living.",
		"Your people's will is your own again, they say. Good; that's the first thing any teacher needs.",
	},
]==])
