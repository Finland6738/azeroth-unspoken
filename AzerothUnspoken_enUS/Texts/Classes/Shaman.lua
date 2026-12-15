-- Base texts in English, ADR 0063: the lines of the shaman only (a rule that asks exactly this class). One source per
-- pack, context "class:shaman": built at login only for a character of this class, let go otherwise (LANG-2). The rules
-- are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("class:shaman", "enUS", "base_combat", [==[
	["battle.elemental.02"] = {
		"The spirits have spoken of you. They did not call you friend.",
		"Lost spirit, someone tore you out of balance. I will set you back where you belong.",
	},
	["battle.shaman.01"] = {
		"Earth, fire, water and wind: hear me now!",
		"Spirits, I am here. Lend me the thunder's voice.",
	},
]==])

NS:RegisterContextTexts("class:shaman", "enUS", "base_spells", [==[
	["atk.nature.03"] = {
		"Lightning, fall! The spirits are hungry!",
		"Thunder, answer! The spirits want their share!",
	},
	["heal.nature.02"] = {
		"Running water, carry the pain away and give it back to the sea.",
		"Water, wash the sting away. Give back the calm.",
	},
	["travel.astral.01"] = {
		"Spirits, carry me back to where the fire awaits.",
		"Wind, carry me home to the hearth.",
	},
	["rezo.shaman.01"] = {
		"Ancestors, give me back this spirit. It still has battles to fight.",
		"Ancestors, open your hand. This spirit comes back with me.",
	},
]==])

NS:RegisterContextTexts("class:shaman", "enUS", "base_life", [==[
	["lvl.10"] = {
		"The elements speak louder now. Or I am finally listening.",
		"The wind has changed its voice. Now it calls me by name.",
	},
]==])

NS:RegisterContextTexts("class:shaman", "enUS", "base_social", [==[
	["pray.shaman.01"] = {
		"Spirits of earth, fire, water and wind: be in balance, and I will be with you.",
		"Earth below, sky above, fire within, water around. Stay with me.",
	},
]==])

NS:RegisterContextTexts("class:shaman", "enUS", "base_classes", [==[
	["cls.sha.battle.01"] = {
		"The spirits are restless. You offended them, and now they answer.",
		"The ground beneath your feet doesn't want you. Feel it shudder.",
	},
	["cls.sha.victory.01"] = {
		"Balance has returned. For now.",
		"The wind has stopped howling. I thank it, quietly.",
	},
	["cls.sha.lowhp.01"] = {
		"Ancestors, lend me your bones. Mine are failing.",
		"Earth, hold me up. Not under you yet. Still upon you.",
	},
	["cls.sha.muse.01"] = {
		"Fire burns, water cleanses, earth endures, wind carries. And we learn from them all.",
		"Every stone has a voice. Most of them only ever say: wait.",
	},
	["cls.sha.zone.01"] = {
		"The elements here are sick. I hear them screaming beneath the skin of the earth.",
		"Fire gives no warmth here, and water quenches nothing. The spirits have forgotten their own names.",
	},
	["cls.sha.atk.01"] = {
		"Fire, ancient spirit, feed!",
		"Burn, spirit! This one is yours!",
	},
	["cls.shaman.attack.001"] = {
		"Cold water, bite deep.",
		"Frost, hold it where it stands.",
		"Ice from the deep springs. Feel it.",
	},
	["cls.shaman.battle.001"] = {
		"The earth is with me. Try standing on it now.",
		"Plant your feet if you like. The ground answers to older friends.",
		"This ground knows me. It has never heard of you.",
	},
	["cls.shaman.battle.002"] = {
		"Spirits of the earth, stand here with me.",
		"Totem down. Spirits, this patch of ground is ours now.",
	},
	["cls.shaman.battle.003"] = {
		"Breathe. Set the totems. Then the rest.",
		"First the totems, then the lightning. Never the other way round.",
		"Ground first. Let the earth settle under me before I ask anything of the sky.",
	},
	["cls.shaman.battle.004"] = {
		"I'd apologize in advance, but the lightning doesn't.",
		"Fair warning: the spirits are in a mood today.",
		"The spirits are not angry with you. I am, a little.",
	},
	["cls.shaman.battle.005"] = {
		"sets {g:his|her} feet wide, and the dust around them begins to stir with no breeze to move it.",
		"draws a slow breath; the ground underfoot seems to settle, ready.",
	},
	["cls.shaman.battle.006"] = {
		"Earth to stand on, fire to strike with, water to mend, air for quickness. Come on, then.",
		"I have the spirits at my back. Who stands behind you?",
	},
	["cls.shaman.battle.007"] = {
		"If I fall here, the earth will take me kindly. That does not mean I intend to let it.",
		"The ground is patient. It will have me one day. Not this one.",
	},
	["cls.shaman.battle.008"] = {
		"Flame in my hand, stone at my back. Ancestors, watch this.",
		"Ancestors, turn your eyes this way. I would have you see this.",
	},
	["cls.shaman.battle.009"] = {
		"Hear that crackle? That's the air getting ready to hurt you.",
		"The air is charged. You'll feel it in a moment.",
	},
	["cls.shaman.buff.001"] = {
		"Breathe easy down there. The water spirits have agreed to look the other way.",
		"There. Go under as long as you like; the water will treat you as one of its own.",
	},
	["cls.shaman.buff.002"] = {
		"There. The spirits lend you something. Try to give it back unbroken.",
		"Carry a little of the elements with you for a while.",
	},
	["cls.shaman.buff.003"] = {
		"traces a quick sign in the air, and for a moment there is a smell of wet stone.",
		"murmurs a few low words, and a faint coolness passes, like the breath off a spring of water.",
	},
	["cls.shaman.heal.001"] = {
		"Let the water do its work. Hold still.",
		"Easy. The water knows where it hurts.",
	},
	["cls.shaman.heal.002"] = {
		"Healing always takes a little from the healer. The water flows out of me and leaves me drier.",
		"Every wound I close costs me a sip of something. I don't begrudge it.",
	},
	["cls.shaman.heal.003"] = {
		"{target}, the spirits want you on your feet. So do I.",
		"Stay with us, {target}. The water's got you.",
		"Breathe, {target}. Let it wash through.",
	},
	["cls.shaman.lowhp.001"] = {
		"Water, close this. Quickly, before there is nothing left of me to close.",
		"Healing water, now. I am leaking faster than I can think.",
	},
	["cls.shaman.lowhp.002"] = {
		"The earth has held me up all my life. It won't drop me now.",
		"Not yet! The ground still wants me standing!",
	},
	["cls.shaman.lowhp.003"] = {
		"The ancestors are this close, then. Closer than I thought. Not today, old ones.",
		"I can almost hear the ancestors from here. I would rather not get any nearer.",
	},
	["cls.shaman.lowhp.004"] = {
		"staggers, catching {g:himself|herself} with a hand on the ground, and the soil seems to push back against the palm.",
		"sways, one knee striking the earth, and stays there a heartbeat too long.",
		"presses a hand to the wound, lips moving around words meant for no living ear.",
	},
	["cls.shaman.muse.001"] = {
		"I set the earth totem down and wait. Half of this craft is planting a thing and having the patience to let it work.",
		"The totem goes into the ground first. Then I go quiet. The earth does not answer anyone who is still talking.",
		"Set the totem, step back, breathe. The earth takes its time, and so must I.",
	},
	["cls.shaman.muse.002"] = {
		"Water never argues with the stone. It goes around, and in a thousand years the stone is gone. I try to remember that when I lose my temper.",
		"The water spirits are the gentlest and the most stubborn. They never push. They simply never stop.",
	},
	["cls.shaman.muse.003"] = {
		"The ancestors speak less than people think. Mostly they listen. Some days I wish they would simply tell me what to do.",
		"I ask the ancestors for counsel and get silence. Silence is an answer too, the old shamans say. Some days it sounds like an excuse.",
	},
	["cls.shaman.muse.004"] = {
		"Yes, all of these totems go everywhere with me. No, you may not hold the fire one.",
		"A pack heavy with totems, and people still wonder why I walk the way I do.",
	},
	["cls.shaman.muse.005"] = {
		"kneels and lays a palm flat on the ground, as if listening for a heartbeat beneath it.",
		"crouches, rests one hand on the bare earth and keeps it there a long moment, head tilted.",
	},
	["cls.shaman.muse.006"] = {
		"Fire is the hardest spirit to keep. It gives everything at once and asks for more. A shaman who forgets that gets burned, and not only the hands.",
		"Of the four, fire is the one I trust least and need most. It never lies about what it wants.",
		"Fire makes a fine servant and a worse guest. I keep it close and never leave it unwatched.",
	},
	["cls.shaman.muse.007"] = {
		"The air spirits are restless gossips. They have been everywhere and stay nowhere, and they never bring the same story twice.",
		"Air is the last spirit a shaman learns to hear. It talks the fastest and forgets the quickest.",
	},
	["cls.shaman.muse.008"] = {
		"We do not command the elements. We ask, and they agree, and one day they may not. I would rather never find out which day.",
		"People think a shaman gives orders to the lightning. I only ask politely and stand where it can see me.",
	},
	["cls.shaman.muse.009"] = {
		"Smell that? The wind has turned. Something is coming, or something has left.",
		"The air just changed its mind. Pay attention, it rarely does that for nothing.",
	},
	["cls.shaman.muse.010"] = {
		"When I take the wolf's shape the road gets shorter and my thoughts get simpler. I am not sure which I like more.",
		"In the wolf's shape I think only in smells and distances. Standing up on two legs again, I always miss it a little.",
	},
	["cls.shaman.muse.011"] = {
		"Every hill is someone's grave if you go back far enough. The ancestors are not above us. They are underfoot, holding the ground together.",
		"The old dead are not in the sky. They are in the soil, in the roots, in the stone I stand on. That is why I walk carefully.",
	},
	["cls.shaman.muse.012"] = {
		"gives the earth totem in {g:his|her} pack two quick taps, the way some people knock on wood.",
		"checks {g:his|her} totems one by one, out of a habit older than any reason for it.",
	},
	["cls.shaman.muse.013"] = {
		"Some days the elements are louder than people. Those are the days I walk alone and call it practice.",
		"When the spirits are restless I hear them in everything: the creak of a branch, the hiss of a fire. Quiet company is hard to find.",
	},
	["cls.shaman.muse.014"] = {
		"Balance is not stillness. It is four things pulling, and none of them winning.",
		"Balance is no quiet thing. Four spirits tug at once, and not one of them may be allowed the upper hand.",
	},
	["cls.shaman.quest_complete.001"] = {
		"Done, and without troubling the spirits. Some things a shaman does with plain hands.",
		"Finished. Not every task needs the elements. Most need boots and stubbornness.",
	},
	["cls.shaman.quest_complete.002"] = {
		"It's done. Tell your people the earth is quieter for it.",
		"Finished. If the spirits had an opinion, I think they'd approve.",
	},
	["cls.shaman.quest_complete.003"] = {
		"sets down the proof of the task and murmurs a word of thanks, though not to anyone present.",
		"hands over what was asked for, then lowers {g:his|her} head briefly, settling an account of another kind.",
	},
	["cls.shaman.quest_complete.004"] = {
		"Another task set against the wrongs of the world. The scale barely moved, but it moved.",
		"One small thing put right. The elements keep count of those, I think, even when people forget.",
		"A wrong set straight, a debt paid. The world sits a hair closer to balance.",
	},
	["cls.shaman.quest_progress.001"] = {
		"That's the last of it. The spirits can wait; the one who asked cannot.",
		"All of it gathered. Time to carry it to whoever asked.",
	},
	["cls.shaman.rezother.001"] = {
		"Spirit, the body is mended. Step into it again.",
		"Your ancestors can spare you a while longer. Wake.",
	},
	["cls.shaman.threat.001"] = {
		"I could ask the fire to be gentle. I'm choosing not to.",
		"Keep talking. The lightning is choosing where to land.",
		"One more step and you'll learn what the earth does to those it dislikes.",
	},
	["cls.shaman.threat.002"] = {
		"The spirits have no quarrel with you. Give me a minute and they will.",
		"Go away. The elements are very touchy today, and so am I.",
	},
	["cls.shaman.victory.001"] = {
		"The elements go quiet when the fight ends. My hands take a little longer.",
		"The spirits settle like dust after a stampede. I wait for my own breath to do the same.",
		"Silence after lightning is the loudest kind.",
	},
	["cls.shaman.victory.002"] = {
		"Your spirit is loose now. Let the wind carry it where it belongs.",
		"Rest. The earth will take you in without asking what you were.",
	},
	["cls.shaman.victory.003"] = {
		"The spirits thank you for your contribution.",
		"Well, the fire spirit enjoyed that more than you did.",
		"Thank the fire. It did most of the work.",
	},
	["cls.shaman.victory.004"] = {
		"brushes the dust from {g:his|her} totems one by one, a small thanks to each.",
		"touches each totem in turn, the way one nods to companions after hard work.",
	},
	["cls.shaman.victory.005"] = {
		"I asked the lightning for help and it gave more than I needed. Next time I should ask more carefully.",
		"Too much fire again. The spirit was eager, and I let it be. A good shaman holds the reins.",
	},
	["cls.shaman.victory.006"] = {
		"Earth held, fire struck. That is how it is done.",
		"Stone under me, thunder in my hands. You never stood a chance.",
		"The earth stood with me. It always does, when I ask right.",
	},
	["cls.shaman.victory.007"] = {
		"A little water on the brow, a word to the spirits, and the fight is put away.",
		"I wash my hands and say thanks under my breath. The spirits like to be remembered when it is over, not only when it starts.",
	},
	["cls.shaman.victory.008"] = {
		"Balance restored. Mostly. Someone should check the grass, it may still be smoking.",
		"Done. The spirits are pleased, and I am hungry. Both good signs.",
	},
	["cls.shaman.victory.009"] = {
		"It fought for its life as hard as I fought for mine. The spirits take no sides in that, and I have no right to gloat.",
		"Another life given back to the earth. I take no joy in it. Only in the fact that I am still standing.",
	},
	["cls.shaman.victory.010"] = {
		"lets out a long breath, and the air around {g:him|her} stills, as if the wind too had been holding it.",
		"straightens; for a moment the air goes still around {g:him|her}, then the ordinary breeze resumes.",
	},
	["cls.shaman.buff.w02.01"] = {
		"I ask, and the elements lend. A loan, not a gift. I'll remember whose it is.",
		"Earth under the feet, wind at the back. The spirits have opened their hands a little; I won't waste it.",
	},
	["cls.shaman.heal.w02.01"] = {
		"lays a hand on the hurt and waits, patient as a stream wearing down a stone, until it eases.",
		"breathes out slowly as the healing takes, and for a moment the air smells of wet earth.",
	},
	["cls.shaman.heal.w06.001"] = {
		"The totem will keep at it. Stand near and let the stream find you.",
		"Stay close to the totem. It mends slower than my hands, but it doesn't tire.",
	},
	["cls.shaman.heal.w06.002"] = {
		"The water spirits don't heal out of kindness. They heal because I asked properly, and they'd want me to remember the difference.",
		"I ask the water, and it comes. One day it won't. Until then, I keep asking politely.",
	},
	["cls.shaman.heal.w06.003"] = {
		"cups {g:his|her} hands as if holding water from a spring, and lets the healing spill out of them over the hurt.",
		"bows {g:his|her} head to the spirits for the length of a heartbeat, and the wound closes as if washed shut.",
	},
	["cls.shaman.heal.w06.004"] = {
		"Hold still. The water has to find its way in before it can carry the hurt out.",
		"Let it wash over you. Fighting it only makes it slower.",
	},
	["cls.shaman.heal.w06.005"] = {
		"Even a shaman drinks from a bottle now and then. The spirits don't need to hear about every scratch.",
		"Not worth troubling the spirits over. The flask will do.",
	},
	["cls.shaman.heal.w06.006"] = {
		"Earth, fire, air, water, and in the middle of them a body that keeps getting cut. Balance never sits still for long.",
		"Hurt, then mended, then hurt again. The elements have this rhythm too, and they don't complain about it.",
	},
	["cls.shaman.heal.w06.007"] = {
		"Quick water, no ceremony. We'll thank the spirits when this one's down.",
		"No time for the long words. Water, now!",
	},
	["cls.shaman.rezother.w06.001"] = {
		"The ancestors have looked you over and sent you back. Don't give them cause to regret it.",
		"Your spirit wandered off. I've called it home; it knows the way.",
	},
	["cls.shaman.attack.w07.001"] = {
		"Sky to ground, and you in between.",
		"There's a straight line from the sky to the ground. You're standing on it.",
		"From up there to down here, by way of you.",
	},
	["cls.shaman.attack.w07.002"] = {
		"Short and sharp, like a slap from the elements.",
		"A jolt to rattle your teeth.",
		"Quick and nasty, the way the spirits like to begin.",
	},
	["cls.shaman.attack.w07.003"] = {
		"Wake the weapon. Let a spirit ride along on every swing.",
		"The weapon hums now. Every blow carries a little of the elements with it.",
		"Let the weapon carry a spirit for a while. It swings truer.",
	},
	["cls.shaman.attack.w07.004"] = {
		"jams a totem into the ground mid-fight without breaking stride.",
		"drops a totem at {g:his|her} feet, almost carelessly, and keeps moving.",
	},
	["cls.shaman.attack.w07.005"] = {
		"Here. Something to warm you.",
		"Feeling cold? Let me help with that.",
		"A little heat for you, no charge.",
	},
	["cls.shaman.attack.w07.006"] = {
		"And another. The spirits are feeling generous.",
		"Again. I've plenty of asking left in me.",
		"Still asking, still being answered. Lucky me.",
	},
	["cls.shaman.attack.w07.007"] = {
		"Each spell is a favor asked. Keep track of how many.",
		"Ask, spend, ask again. Count the favors.",
	},
	["cls.shaman.attack.w07.008"] = {
		"Leap, lightning. Find whoever else wants some.",
		"Let it jump. One is never enough for it.",
	},
	["cls.shaman.attack.w07.009"] = {
		"flings a hand forward, and the air splits with a white crack.",
		"snaps an arm out, and a jagged line of light leaps from {g:his|her} fingers.",
	},
	["cls.shaman.attack.w07.010"] = {
		"Another favor from the elements, delivered by hand.",
		"Compliments of the spirits.",
		"With the spirits' regards.",
	},
	["cls.shaman.battle.w07.001"] = {
		"The sky owes me a favor. I'm calling it in on you.",
		"There's a storm folded up in my hands. Let's see how far it opens.",
		"Stay where you are and you'll meet the sky. Run and you'll meet it anyway.",
	},
	["cls.shaman.battle.w07.002"] = {
		"Ask, don't command. Even now, with it coming straight at me. Ask.",
		"Steady. The spirits help the shaman who asks in a level voice, not the one who shrieks.",
		"Keep the voice low and even. Panic is a poor way to speak to the elements.",
	},
	["cls.shaman.battle.w07.003"] = {
		"tilts {g:his|her} head as if catching a far-off voice, then turns to face the foe.",
		"rolls {g:his|her} shoulders once and murmurs a few words to the ground, the way one greets an old ally before a day's work.",
	},
	["cls.shaman.battle.w07.004"] = {
		"Water says I should forgive you. Fire disagrees. Fire is louder today.",
		"The water spirits suggested we talk this through. The fire spirits did not.",
		"Four elements, four opinions on what to do with you. Only one of them is gentle.",
	},
	["cls.shaman.battle.w07.005"] = {
		"This totem stays planted. So do I.",
		"Where the totem stands, I stand. Come and move us both.",
		"One totem in the ground, one shaman beside it. Neither of us is going anywhere.",
	},
	["cls.shaman.battle.w07.006"] = {
		"Whatever this is, it has a spirit as well. I'll kill it if I must, and remember that I did.",
		"Every foe carries a spark the elements gave it. Taking it back is never a small thing.",
	},
	["cls.shaman.battle.w07.007"] = {
		"The fire's been pacing in me all day. You'll do nicely.",
		"I've had a spark itching under my skin since I woke. Thanks for the excuse.",
		"Fire's been asking for something to do. Here you are.",
	},
	["cls.shaman.battle.w07.008"] = {
		"touches the totems at {g:his|her} belt one after another, quick as counting coins, and steps forward.",
		"runs a thumb over the totems at {g:his|her} belt, then sets {g:his|her} feet.",
	},
	["cls.shaman.battle.w07.009"] = {
		"Spirit of the earth, if it suits you, make the ground uncertain under this one.",
		"Air, if you're listening, lend me a little of your quickness.",
		"Water, stay near. I may need you before this is done.",
	},
	["cls.shaman.battle.w07.010"] = {
		"Keep enough back for one good heal. Everything else goes into the fight.",
		"The rule of a shaman's purse: one heal always in reserve, the rest spent freely.",
	},
	["cls.shaman.battle.w07.011"] = {
		"If it's any comfort, the lightning stings me too. A little. Less than you.",
		"Hold still. Lightning likes a patient target, and so do I.",
	},
	["cls.shaman.battle.w07.012"] = {
		"The Warchief speaks to the same spirits I do. Let's not embarrass either of us.",
		"Thrall walks this path too. I'd rather not shame it here.",
	},
	["cls.shaman.battle.w07.013"] = {
		"My hands won't stay steady. Fine. The spirits listen to the words, not the hands.",
		"Heart going too fast. Slow the breath, and the elements will follow the breath.",
	},
	["cls.shaman.battle.w07.014"] = {
		"Good. I was hoping to plant something today.",
		"In a moment the totems will be up and I'll be in a cheerful mood. Worst possible combination for you.",
		"Give me one breath to set the totems. Then you'll wish you'd picked someone else.",
	},
	["cls.shaman.battle.w07.015"] = {
		"opens one hand, and a thread of blue light skitters between the fingers.",
		"flexes {g:his|her} fingers; a faint blue spark jumps from knuckle to knuckle.",
		"shakes out {g:his|her} wrists, and a thin, cold glow crawls up to the elbows.",
	},
	["cls.shaman.battle.w07.016"] = {
		"Your spirit should have gone to the ancestors long ago. I'll show it the way.",
		"Something keeps your spirit nailed to that body. I mean to pull the nail.",
		"The dead belong under the ground, not walking on it. Let me set that right.",
	},
	["cls.shaman.battle.w07.017"] = {
		"I'll ask you once, spirit: go home. Then I stop asking.",
		"You're far from your element, and someone bent you to this. Leave, or be sent.",
	},
	["cls.shaman.battle.w07.018"] = {
		"Nothing of the elements made you. The elements have no reason to spare you.",
		"You don't belong to this world, and the earth knows it.",
	},
	["cls.shaman.battle.w07.019"] = {
		"Feel for it through the ground. The feet understand before the eyes.",
		"Listen with the soles. The ground carries the weight of every step toward me.",
	},
	["cls.shaman.battle.w07.020"] = {
		"Mind the ground. It's on my side, and it holds grudges.",
		"Careful where you step. I've already had a word with the dirt around here.",
	},
	["cls.shaman.battle.w07.021"] = {
		"goes very still, eyes half closed, as though asking leave of something underfoot before the first blow.",
		"lowers {g:his|her} gaze for a breath, lips moving, before lifting it to the foe.",
	},
	["cls.shaman.battle.w07.022"] = {
		"Of everyone you could have bothered, you picked the one who talks to lightning.",
		"Bad choice. The thunder and I are on speaking terms.",
	},
	["cls.shaman.battle.w07.023"] = {
		"Fire is pushing to go first. Not yet. Let the others take their places.",
		"Fire wants the first word, as always. Hold it back one breath, and it bites harder.",
	},
	["cls.shaman.battle.w07.024"] = {
		"Spirits, wake! We have a guest, and it isn't polite.",
		"Up, spirits! Company, and the rude kind.",
		"On your feet, spirits! Someone's come knocking without manners.",
	},
	["cls.shaman.battle.w07.025"] = {
		"I'll fight, and later I'll ask the spirits whether I had to. They rarely answer that one.",
		"Fight first, question after. The spirits will have an opinion either way.",
	},
	["cls.shaman.battle.w07.026"] = {
		"Fire totem first. Let it have the first bite.",
		"The fire totem goes in close. Heat never bothered it.",
		"A little fire at my feet before we start. You'll walk right into it.",
	},
	["cls.shaman.battle.w07.027"] = {
		"drives a totem into the ground with the heel of {g:his|her} hand, and the earth seems to take hold of it.",
		"sets a totem down with one quick twist, the way one plants a tent stake.",
	},
	["cls.shaman.battle.w07.028"] = {
		"Let me wrap myself in a little lightning first. Then you're welcome to try.",
		"One moment while I put on something with sparks. There. Go ahead.",
	},
	["cls.shaman.battle.w07.029"] = {
		"Slow it with the earth, then decide. Thinking is easier when the other side is wading.",
		"Bind the ground around it and let it wade. Then the lightning and I can talk it over.",
	},
	["cls.shaman.battle.w07.030"] = {
		"Feel that? Every spirit within a stone's throw just turned to look at you.",
		"The air, the ground, every drop of water nearby: all of it is listening to me now.",
	},
	["cls.shaman.battle.w07.031"] = {
		"Balance doesn't mean never striking. Sometimes the scale needs a push.",
		"The elders speak of balance in calm voices. In the middle of a fight it never sounds calm.",
	},
	["cls.shaman.battle.w07.032"] = {
		"Let's be quick about it. Every bolt comes out of my own reserves.",
		"Make this brief, would you? Lightning costs me more than it costs you. Well. Almost.",
	},
	["cls.shaman.battle.w07.033"] = {
		"breathes in, and for a moment the air nearby smells of rain on hot stone.",
		"draws a breath, and the air close around takes on the sharp smell that comes before lightning.",
	},
	["cls.shaman.battle.w07.034"] = {
		"Your spirit will run free after this. I'm sorry it has to be me.",
		"I'll speak for you to the spirits afterward. Now, come.",
		"No quarrel with you, creature. Only with where you're standing.",
	},
	["cls.shaman.battle.w07.035"] = {
		"My old teachers would fault my footing. They aren't here, and this thing is.",
		"Every elder I ever learned from would frown at this stance. Luckily, none of them are watching.",
	},
	["cls.shaman.battle.w07.036"] = {
		"Fight close to the totems! They're for all of us.",
		"Everyone near the totems! I'm not planting them for my own sake.",
	},
	["cls.shaman.battle.w07.037"] = {
		"moves forward with {g:his|her} weight low, one hand already curling around a spell.",
		"advances without hurry, a word for the elements already on {g:his|her} lips.",
	},
	["cls.shaman.battle.w07.038"] = {
		"The spirits keep telling me to be patient with fools. I've been very patient.",
		"The elders say a shaman should be slow to anger. I'm being as slow as I can manage.",
	},
	["cls.shaman.battle.w07.039"] = {
		"Wolf's shape if it turns bad. Not before.",
		"There's always the wolf if this sours. Keep it in mind, keep it in reserve.",
	},
	["cls.shaman.battle.w07.040"] = {
		"Air totem in the ground. Let's see you keep up now.",
		"The air spirit's planted beside me. Keep pace, if you can.",
	},
	["cls.shaman.battle.w07.041"] = {
		"Mail on my back, the elements at my side. Come on, then.",
		"Mail and storm, I'm wearing both today. Pick where to start.",
	},
	["cls.shaman.battle.w07.042"] = {
		"glances down, as though the ground had said something worth hearing, and nods once.",
		"tips {g:his|her} head toward the earth, listens, and nods like someone agreeing to terms.",
	},
	["cls.shaman.battle.w07.043"] = {
		"The ancestors were living, breathing folk once, shamans and warriors and nobodies alike. I'm in no hurry to join their ranks.",
		"Every spirit I call on was someone once, the old shamans say. I'd like to stay on this side of the asking a while yet.",
	},
	["cls.shaman.battle.w07.044"] = {
		"Earth beneath, fire within reach, water close behind. I ask, and I'll owe you after.",
		"Spirits, I'm asking, not ordering. Lend what you will, and I'll pay it back in thanks.",
	},
	["cls.shaman.battle.w07.045"] = {
		"You've picked a fight with someone who has the sky on retainer.",
		"I should mention the sky and I have an arrangement. You're about to see the terms.",
	},
	["cls.shaman.battle.w07.046"] = {
		"One breath for the earth, one for the fire. Then no more breaths to spare.",
		"In through the nose, out slow. The spirits come faster to a calm voice.",
	},
	["cls.shaman.battle.w07.047"] = {
		"raises a hand, and a short gust that comes from nowhere tugs at the dust between {g:him|her} and the foe.",
		"lifts {g:his|her} chin, and a small whirl of grit spins up at {g:his|her} feet, then scatters.",
	},
	["cls.shaman.battle.w07.048"] = {
		"Big, are you? So is the sky, and it's on my side.",
		"You outweigh me. The earth outweighs you. Let's see who it backs.",
	},
	["cls.shaman.battle.w07.049"] = {
		"Really? I'll barely have to ask the spirits for this one.",
		"The spirits won't even get out of bed for you. I'll manage.",
	},
	["cls.shaman.battle.w07.050"] = {
		"Spirits of this place, I didn't start this. I'd still like your help finishing it.",
		"Whatever spirits live here: sorry for the noise. It won't last long.",
		"Spirits of this ground, forgive the trouble. I'll be as quick as I can.",
	},
	["cls.shaman.battle.w07.051"] = {
		"Lightning or the weapon? Both. The spirits like a shaman who doesn't dither.",
		"Strike close or strike far: the spirits don't mind which, so long as I ask properly.",
	},
	["cls.shaman.battle.w07.052"] = {
		"stamps once on the ground, hard, like someone knocking on a door far below.",
		"brings {g:his|her} heel down with a thud and waits, a heartbeat only, for something underneath to answer.",
	},
	["cls.shaman.battle.w07.053"] = {
		"I'd hoped for a quiet road. The spirits had other plans, and so, it seems, do you.",
		"So much for a peaceful walk. Fine. Spirits, we're working.",
	},
	["cls.shaman.battle.w07.054"] = {
		"There it is, that hum under the skin. The elements are awake, and so am I.",
		"The prickle in the fingertips again. Good. The spirits have turned up for work.",
	},
	["cls.shaman.buff.w07.001"] = {
		"A mouthful of the water spirits' patience. Down I go; they'll let me breathe as long as I don't overstay.",
		"Lungs that think they're gills for a while. The spirits have a sense of humor.",
	},
	["cls.shaman.buff.w07.002"] = {
		"Go on, dive. The water spirits have promised not to drown you, for a while at least.",
		"You can breathe below the surface now. Don't push your luck past the spirits' patience.",
	},
	["cls.shaman.farewell.w07.001"] = {
		"Go well. Watch where the ground is soft and where the fire is hungry.",
		"Farewell. May the spirits be in a good mood wherever you're headed.",
		"Safe roads. And if you hear thunder with no cloud above you, that'll be me, busy.",
	},
	["cls.shaman.greet.w07.001"] = {
		"Well met. The spirits seem easy around you. That's a good sign.",
		"Greetings. Forgive me if I glance at the ground; I like to know who else is listening.",
	},
	["cls.shaman.greet.w07.002"] = {
		"Hello, traveler. Steady ground to you, and a fair wind, as we say.",
		"Greetings. May your road be firm and your water clean.",
	},
	["cls.shaman.heal.w07.001"] = {
		"Water for my own cut this time. It feels colder when the wound is mine.",
		"Strange, asking the water for myself. It comes just the same, only it seems to sigh about it.",
		"When I heal myself the spring runs a little stiffer, as if it disapproves of the patient.",
	},
	["cls.shaman.heal.w07.002"] = {
		"Healed by my own hand again. The spirits must be tired of my face by now.",
		"Another patch on the same old skin. If the water kept accounts, I'd be deep in debt.",
		"I mend others all day and then walk into the one blow I should have seen. The spirits are too polite to laugh. Mostly.",
	},
	["cls.shaman.heal.w07.003"] = {
		"presses a wet palm to {g:his|her} own wound, and the water beads there a moment before it sinks in and the skin draws closed.",
		"runs two fingers along the cut as if smoothing the bank of a stream, and the flesh knits closed behind them.",
	},
	["cls.shaman.heal.w07.004"] = {
		"Closed. The skin forgets fast; the rest of me takes longer.",
		"The cut is gone. Where it went in, I can still feel it, like a word I can't quite recall.",
		"The hurt leaves, and leaves a little stiffness behind as a receipt.",
	},
	["cls.shaman.heal.w07.005"] = {
		"Water, this one's for me. I'll owe you.",
		"Spirits of the water, one more for the one who keeps asking.",
		"My turn for once, water. Be quick about it.",
	},
	["cls.shaman.heal.w07.006"] = {
		"Most of a body is water anyway, the old shamans say. Healing is only reminding it what shape to hold.",
		"The old shamans taught that flesh is water that has learned to stand. I ask it, gently, to remember the shape.",
	},
	["cls.shaman.heal.w07.007"] = {
		"drops to one knee and rests a hand flat on the ground; a coolness climbs from below into the wound, and the bleeding slows.",
		"steadies {g:himself|herself} with a palm on the ground while the healing rises through {g:him|her} like water through roots.",
	},
	["cls.shaman.heal.w07.008"] = {
		"A healer flat on the ground mends nobody. So: me first, and no guilt about it.",
		"First rule of mending, as far as I'm concerned: keep the mender standing.",
	},
	["cls.shaman.heal.w07.009"] = {
		"In with the breath, out with the hurt. The water does the rest, as long as I don't rush it.",
		"Breathe slow. The water moves at the pace of whoever calls it, and a panicked shaman gets a panicked spring.",
		"Slow breath, slow water. The two have always kept step.",
	},
	["cls.shaman.heal.w07.010"] = {
		"The fire spirit thinks wounds are a fine thing. The water spirit disagrees. Today, for once, I side with the water.",
		"Fire would have sealed it shut, and enjoyed doing it. I asked the water. Gentler, and nobody smells burnt.",
		"Ask fire to close a wound and it will, with a flourish and a scar. Water is the better guest at a sickbed.",
	},
	["cls.shaman.heal.w07.011"] = {
		"Nothing serious. Just asking the spirits to put me back the way they found me.",
		"One moment. The water's sewing me up, and it hates being rushed.",
	},
	["cls.shaman.heal.w07.012"] = {
		"All water finds the sea sooner or later. The water in me has been told to take the long way round.",
		"Rivers end, bodies end. Until then, the water keeps closing what the road cuts open.",
		"Every stream runs downhill in the end. Mine, today, has been asked to linger in the high pools.",
	},
	["cls.shaman.heal.w07.013"] = {
		"lets out a breath through the teeth as the pain drains away, and shakes out {g:his|her} hands.",
		"straightens slowly, one hand pressed where the hurt was, waiting to be sure it has really gone.",
		"blows out {g:his|her} cheeks as the sting fades, then flexes {g:his|her} fingers one by one.",
	},
	["cls.shaman.heal.w07.014"] = {
		"Even for my own cuts I ask properly. The spirits notice when a shaman starts taking them for granted, and they're slow to forget it.",
		"No shortcuts with the spirits, not even when the wound is mine. Ask, wait, thank. Then bleed less.",
	},
	["cls.shaman.heal.w07.015"] = {
		"Close, water! I'm not done here!",
		"Mend it fast. This one still owes me a fall.",
		"Water, seal it. I've got lightning left to spend.",
	},
	["cls.shaman.heal.w07.016"] = {
		"One wave on myself, then back to it. Don't let the healing turn into hiding.",
		"Patch, then strike. A shaman who only heals in a fight is just a slower way to lose.",
		"Water first, while there's still enough of me to hold it. Then the lightning again.",
	},
	["cls.shaman.heal.w07.017"] = {
		"steps back half a pace, mutters a quick word to the water between two breaths, and the worst of the wound closes even as the fight presses in.",
		"keeps one eye on the foe and spares the other for {g:his|her} own hurt, calling the water in a voice too low to carry.",
	},
	["cls.shaman.heal.w07.018"] = {
		"No hurry now. I can let the water work slowly, the way it likes to, instead of the way a fight demands.",
		"Nothing pressing. The water can take its time on me; unhurried, it always does better work.",
		"Away from any fight, I let the healing come at its own pace. Rushed water leaves marks; slow water leaves almost nothing.",
	},
	["cls.shaman.heal.w07.019"] = {
		"No one here to ask but the water. Luckily the water has never once said no to me.",
		"Alone on the road, a shaman is healer and patient both. The patient complains a great deal.",
	},
	["cls.shaman.heal.w07.020"] = {
		"touches two fingers to {g:his|her} brow, then to the wound, a small sign of asking, and the hurt begins to fade.",
		"speaks the same quiet words over {g:his|her} own wound that {g:he|she} would speak over anyone's, no fewer and no faster.",
	},
	["cls.shaman.heal.w07.021"] = {
		"Others carry bandages. I carry a promise from the water, renewed every time I ask nicely.",
		"A strip of linen would do the job, slower and uglier. The water owes me nothing, and still it comes.",
		"No needle, no thread, no stink of salve. Just water that agrees to remember where my skin used to meet.",
	},
	["cls.shaman.heal.w07.022"] = {
		"Mended enough to carry the totems another mile. That's the only measure I use.",
		"Good. The totems weren't going to carry themselves, and they were starting to feel heavy.",
	},
	["cls.shaman.heal.w07.023"] = {
		"The ancestors are watching me mend the same careless wound again, I suppose. I like to think they shake their heads and smile.",
		"If the ancestors keep a tally of how often I heal myself, I'd rather not see it.",
	},
	["cls.shaman.heal.w07.024"] = {
		"Pain is a small fire. Water answers it, and for a moment the two of them argue inside me. Water usually wins, if I let it.",
		"A wound runs hot; healing runs cool. Somewhere between the two is where I mean to stand.",
	},
	["cls.shaman.heal.w07.025"] = {
		"draws a glimmer of water out of the air and lets it run down over the hurt, cold and quick as a mountain spring.",
		"murmurs, and a thin thread of water seems to wind out of nowhere and wrap the wound like a bandage that sinks into the skin.",
	},
	["cls.shaman.heal.w07.026"] = {
		"Best way to heal a wound of your own: don't look at it until it's already gone.",
		"I never watch my own cuts close. It's like watching porridge thicken, and somehow more embarrassing.",
		"Watching yourself mend is like waiting for a pot to boil. I look at the horizon instead.",
	},
	["cls.shaman.heal.w07.027"] = {
		"Asking for help is hard even when the one I'm asking is a spring. Pride is the last thing the water washes out.",
		"The water closes the cut quickly. The pride takes longer. I walked into that one with my eyes open.",
	},
	["cls.shaman.heal.w07.028"] = {
		"Spring of the deep earth, rise for me.",
		"Water that runs beneath the stones, find me.",
		"Cool water, from below. Here.",
	},
	["cls.shaman.heal.w07.029"] = {
		"The heart stops racing a beat or two after the pain stops. I wait for it. No point standing up before it's ready.",
		"Pulse coming down, breath coming back. The body always arrives last at good news.",
		"The hurt is gone well before my hands stop shaking. I let them take their time.",
	},
	["cls.shaman.heal.w07.030"] = {
		"inspects the place where the wound was with a frown, as if it might reopen out of spite.",
		"prods the newly healed skin with a suspicious finger.",
	},
	["cls.shaman.heal.w07.031"] = {
		"There's the slow water, deep and thorough, and the quick water for when there's no time. Today I needed the quick one.",
		"Long wave or short, it's the same water. The short one just skips the courtesies.",
	},
	["cls.shaman.heal.w07.032"] = {
		"The water takes the blood with it when it goes. I'm grateful not to have to look at that part.",
		"Wound shut, and the water even rinsed the blood away. Thorough spirits.",
	},
	["cls.shaman.heal.w07.033"] = {
		"Wait. Let me get some water on this before it gets ideas.",
		"One breath. I need to talk the water into shutting this.",
	},
	["cls.shaman.heal.w07.034"] = {
		"The wound's gone. The tiredness under it isn't. No spell has ever reached that far down.",
		"Closed, and still weary. Water mends flesh; nobody ever asked it to mend a long day.",
	},
	["cls.shaman.heal.w07.035"] = {
		"This body is on loan from the ancestors, the elders say, and they expect it back in decent shape. I'm doing my best.",
		"The elders say we borrow our bodies from those who came before. I keep patching mine. One day I'll hand it back, dented.",
	},
	["cls.shaman.heal.w07.036"] = {
		"closes {g:his|her} eyes while the healing takes, lips moving silently, like someone counting under {g:his|her} breath.",
		"goes very still while the water works, as if listening for something underneath the noise.",
	},
	["cls.shaman.heal.w07.037"] = {
		"The water spirits are kind to me, but I suspect they talk about me behind my back.",
		"Healed again. I imagine the water spirits sighing the way one sighs at muddy boots left by the door.",
		"The spirits mend me without complaint. The complaints, I'm sure, come later, among themselves.",
	},
	["cls.shaman.heal.w07.038"] = {
		"Closed. Now whatever opened it gets to meet the lightning.",
		"Healed and angrier for it. The spirits gave me back the strength; the temper is my own.",
	},
	["cls.shaman.heal.w07.039"] = {
		"Healing water always leaves a taste behind, like a stone sucked clean. I've come to find it comforting.",
		"After the wave passes there's a cold spot in my chest for a moment, as if I'd swallowed a mountain stream.",
		"The mending always leaves a faint chill along the bone, the way a cellar holds the cold long after the day has warmed.",
	},
	["cls.shaman.heal.w07.040"] = {
		"mutters to the water in the tone one uses with a neighbor who has already lent too many favors.",
		"asks the spirits for healing with the slightly sheepish air of a regular customer.",
	},
	["cls.shaman.heal.w07.041"] = {
		"The armor took most of it. The water can have the rest.",
		"What gets through the armor is the water's job. Lately it's been working hard.",
	},
	["cls.shaman.heal.w07.042"] = {
		"I give the earth my weight every day, walking on it. Now and then it gives me something back.",
		"The ground under me hums when I heal. Not loud. Just enough to let me know I'm not the only one holding me up.",
		"Healing myself, I feel the earth lean in, the way a friend leans a shoulder against yours without a word.",
	},
	["cls.shaman.heal.w07.043"] = {
		"I'm fine. Mostly water now, and the water is in a good mood.",
		"Don't fuss. The spirits already did.",
		"Stop staring. I've had worse, and the water's had worse to work with.",
	},
	["cls.shaman.heal.w07.051"] = {
		"The totem hums at my feet and mends me in small sips. Small sips add up.",
		"Plant it, stay near, get on with things. The stream catches up with the hurt in its own time.",
	},
	["cls.shaman.heal.w07.052"] = {
		"sets the water totem into the ground and stays within its reach, letting its slow pulse wash over the hurt.",
		"plants a totem at {g:his|her} feet; a faint ripple spreads from it, and the worst of the bruises begin to fade.",
	},
	["cls.shaman.heal.w07.053"] = {
		"Don't trip on the totem. It's the only thing keeping me upright.",
		"That totem's for me, but I'll share if you stay close.",
	},
	["cls.shaman.heal.w07.054"] = {
		"A totem is a promise planted in the ground. This one promises water, a little and often, for as long as I stay near.",
		"Of all the totems, the water one is the most patient. It doesn't heal fast. It heals the whole time.",
	},
	["cls.shaman.heal.w07.061"] = {
		"Tastes like a swamp boiled in a copper pot. The water spirits would never serve me something this foul.",
		"An alchemist's red mess, and it works. I'll apologize to the water later for going behind its back.",
		"Saving the water for later. The bottle can have this one.",
	},
	["cls.shaman.heal.w07.062"] = {
		"Quicker than asking. Down it goes.",
		"Out of breath for the long words. Bottle it is.",
		"The water can rest this time. Cheers.",
	},
	["cls.shaman.heal.w07.063"] = {
		"uncorks a potion with {g:his|her} teeth, drinks, and mutters something that sounds like an apology to the water.",
		"drains a small red vial and then, out of habit, thanks the spirits for it anyway.",
	},
	["cls.shaman.heal.w07.064"] = {
		"A warlock's stone, warm in the hand. The spirits keep their distance from whatever made it, and so would I, if it didn't work.",
		"Healthstone. I try not to think about how it was made. It mends, and the spirits can frown at me later.",
	},
	["cls.shaman.heal.w07.065"] = {
		"Nothing the earth made, this stone. Still, it does the job.",
		"Strange stone. The earth wouldn't claim it, but my wounds aren't fussy.",
	},
	["cls.shaman.heal.w07.066"] = {
		"Every shaman I know swears by the water and carries three potions. I'm no different.",
		"The water is for when I have time to ask. This is for when I don't.",
	},
	["cls.shaman.heal.w07.201"] = {
		"Easy now. Cold first, then better.",
		"This'll feel like a mountain spring down your collar. Then it won't hurt.",
		"Brace for the chill. The good part comes right after.",
	},
	["cls.shaman.heal.w07.202"] = {
		"{target}, you're leaking. Allow me.",
		"Easy, {target}. The spirits have seen worse than this.",
		"Stay put, {target}. Half a breath and it's closed.",
	},
	["cls.shaman.heal.w07.203"] = {
		"Funny how the water feels warmer when it goes to someone else.",
		"I'd rather heal ten others than myself once. Asking for them is easy.",
		"The water leaves my hands more willingly when the wound isn't mine. So do I.",
	},
	["cls.shaman.heal.w07.204"] = {
		"turns a palm toward the wounded one and speaks a low word, and a ripple of clear water passes from {g:his|her} hand to the hurt.",
		"flicks {g:his|her} fingers as if shaking off droplets, and the water lands where it is needed, a few steps away.",
	},
	["cls.shaman.heal.w07.205"] = {
		"The water's starting to recognize you. That's not a compliment.",
		"Closed. The spirits ask that you stop collecting these.",
		"There. Try to get hit somewhere new next time; the water's bored of that spot.",
	},
	["cls.shaman.heal.w07.206"] = {
		"Keep at it. The water's on you.",
		"Don't stop! The water will follow you in.",
		"Fight on, I'm right behind you with the spring.",
	},
	["cls.shaman.heal.w07.207"] = {
		"Watch the one in front, not the foe. My fight is keeping them standing.",
		"Their blood, my water. The trade is always the same, and I make it gladly.",
		"Let the others count the enemy. I count the wounds on my side.",
	},
	["cls.shaman.heal.w07.208"] = {
		"Sit down a moment. Let me look at that properly.",
		"No rush now. Let the water work on you slowly; it does a better job.",
		"Nothing's chasing us. Hold still and let me close it right.",
	},
	["cls.shaman.heal.w07.209"] = {
		"Water of the deep places, this one is worth your trouble.",
		"Spirits, look kindly on this one. I'll vouch for them.",
		"Spring beneath us, rise for the one beside me.",
	},
	["cls.shaman.heal.w07.210"] = {
		"I can close the wound. I can't close the moment they understood they could die. That stays.",
		"The water mends the cut. The fright in their eyes I have to leave where it is.",
		"Flesh I can mend in a breath. The look of someone who just saw the end coming takes far longer.",
	},
	["cls.shaman.heal.w07.211"] = {
		"sends a thread of cool water curling toward {target}, quick and sure as a fish through a current.",
		"glances at {target}, judges the wound with a healer's eye, and calls the water across the gap.",
	},
	["cls.shaman.heal.w07.212"] = {
		"You're welcome. Now get back out there before I change my mind.",
		"There. Thank the water, not me; I only asked.",
		"Up. Mended, not excused.",
	},
	["cls.shaman.heal.w07.213"] = {
		"Some serve the Horde with an axe. I serve it by sending the axe-bearers back in whole.",
		"My share of the war is small and wet: closing what the fighting opens.",
		"The Horde wins its battles on its feet. Somebody has to keep putting it back on them.",
	},
	["cls.shaman.heal.w07.214"] = {
		"Hold still, unless you'd like an extra ear. The water isn't fussy about shapes.",
		"Don't wriggle. The water's good, but it's no tailor.",
	},
	["cls.shaman.heal.w07.215"] = {
		"Healing someone else, I feel the water leave me and go to them, like a river finding a lower field. Downhill is the only way it knows.",
		"The water always runs toward whoever needs it most. I only open the sluice.",
		"Water seeks the low place. A wound is a low place. I just stand at the top and let go.",
	},
	["cls.shaman.heal.w07.216"] = {
		"Tell me where it hurts. Actually, don't bother: it's written all over you.",
		"Show me. No, never mind, I can see it from here.",
	},
	["cls.shaman.heal.w07.217"] = {
		"In a group the water has to be shared out like rations. Whoever bleeds the most eats first.",
		"Keeping a whole party upright is like tending several small fires that all want feeding at once. This one, then the next.",
	},
	["cls.shaman.heal.w07.218"] = {
		"One wave, and it leaps from one wound to the next like a stone skipping across a pond.",
		"The chained water jumps from one of them to another. It always seems to know who is worst off.",
	},
	["cls.shaman.heal.w07.219"] = {
		"It's all right. The spirits have you; you can let go of that breath.",
		"Let your shoulders down. The water can't get in past all that tension.",
		"Unclench. The hurt leaves faster through an open hand.",
	},
	["cls.shaman.heal.w07.220"] = {
		"watches the wound close from a few paces off, with the critical squint of a potter judging a fired bowl.",
		"nods once, satisfied, as the other's wound seals over.",
	},
	["cls.shaman.heal.w07.221"] = {
		"On your feet. The Horde needs you more than the ground does.",
		"Up. The ground can wait for you; the Horde can't.",
	},
	["cls.shaman.heal.w07.222"] = {
		"They never thank the water. They thank me. I pass it along when no one's listening.",
		"People thank the shaman. The shaman thanks the water. The water, as far as I know, thanks nobody.",
		"Gratitude goes to the hands it can see. I make sure the spring gets its share in private.",
	},
	["cls.shaman.heal.w07.223"] = {
		"Don't thank me yet. Thank me when we're both walking out of here.",
		"Save the thanks. The day isn't over.",
	},
	["cls.shaman.heal.w07.224"] = {
		"The spirits lend me their water for others more readily than for myself. I've never asked them why. I think I know.",
		"When I ask for someone else, the spirits answer before I've finished the words.",
		"Ask for yourself and the spirits weigh you. Ask for another and they simply come.",
	},
	["cls.shaman.heal.w07.225"] = {
		"Next time, step out of the way. The water's free, but my patience isn't.",
		"Mended. And we won't speak of this one again.",
	},
	["cls.shaman.heal.w07.226"] = {
		"spares a glance from the fight and a quick murmur, and the water leaps to the one who needs it.",
		"keeps the lightning in one hand and the healing in the other, and right now the healing goes out first.",
	},
	["cls.shaman.heal.w07.227"] = {
		"Stay near me. The water reaches farther than you'd think, but not forever.",
		"Don't wander off while I'm mending you. The water doesn't chase.",
	},
	["cls.shaman.heal.w07.228"] = {
		"If they fall, it will be on me. So they don't fall.",
		"Everyone I mend is a promise I made without saying it out loud.",
		"I don't keep many vows. Keeping the people near me breathing is the one I keep without being asked.",
	},
	["cls.shaman.heal.w07.229"] = {
		"Not yet. The ancestors have a full table today.",
		"Your place among the ancestors will keep. Stay here a while.",
	},
	["cls.shaman.heal.w07.230"] = {
		"The cut I can mend. Whatever drives someone to throw themselves at danger like that, I can't.",
		"Healing is the easy half. The hard half is watching the one I just mended run straight back into it.",
		"I close the wound, and the wound's owner goes looking for the next one. That is the whole shape of my days.",
	},
	["cls.shaman.heal.w07.231"] = {
		"One more mended. The water never tires of this; I envy it.",
		"Done. If the spirits charged by the wound, I'd be broke.",
		"There. A neat darn, if I say so myself.",
	},
	["cls.shaman.jest.w07.001"] = {
		"How many shamans does it take to light a campfire? One, and four spirits who all want the credit.",
		"People ask why shamans are so calm. Try arguing with four elements every day; you stop wasting energy on people.",
	},
	["cls.shaman.levelup.w07.001"] = {
		"The spirits answer a breath sooner than they did. Either they trust me more, or I finally know where to stand.",
		"Something has settled between me and the elements. A little more ease, a little less asking twice.",
	},
	["cls.shaman.levelup.w07.002"] = {
		"flexes {g:his|her} fingers, and a faint crackle runs between them, gone before anyone could be sure of it.",
		"plants both feet and breathes in slowly; for an instant the ground seems to lean in to meet {g:him|her}.",
	},
	["cls.shaman.levelup.w07.003"] = {
		"A little more thunder in the hands. Try not to stand too close while I get used to it.",
		"The spirits have decided I'm worth a bit more effort. I won't argue with them.",
	},
	["cls.shaman.lowhp.w07.001"] = {
		"Spirits, I'm not finished! One more push!",
		"Not yet! Earth, fire, anyone: one more push!",
		"Spirits, lean in with me! This isn't over!",
	},
	["cls.shaman.lowhp.w07.002"] = {
		"Drop the attack. A healing wave, now, or the rest is pointless.",
		"Forget the bolt. Water first, or there won't be anyone left to throw it.",
		"Lightning later. Water now. Sequence counts when you're bleeding.",
	},
	["cls.shaman.lowhp.w07.003"] = {
		"reels back, and for a heartbeat the faint glow around {g:his|her} hands gutters like a candle in a draft.",
		"stumbles; the crackle around {g:him|her} sputters and nearly dies.",
	},
	["cls.shaman.lowhp.w07.004"] = {
		"If it ends here, I hope I remembered to pack an ankh.",
		"Reincarnation is a fine trick. I'd rather not need it today.",
	},
	["cls.shaman.lowhp.w07.005"] = {
		"That hurt. Now I'm cross, and the spirits are worse.",
		"Ow. You've managed to annoy me and the elements in one go. Impressive.",
		"Lovely. Now the fire's in a temper, and frankly, so am I.",
	},
	["cls.shaman.lowhp.w07.006"] = {
		"Spirits, keep me upright a little longer. I'll owe you.",
		"Water, earth, whoever is listening: I could use the help now, not later.",
		"Hear me, spirits. Not a grand request. Just the next few breaths.",
	},
	["cls.shaman.lowhp.w07.007"] = {
		"drags the back of a hand across {g:his|her} mouth, glances at the red left on it, and turns to the foe again.",
		"sways, catches {g:his|her} balance, and lets out a short, hard laugh with no humor in it.",
		"doubles over for a breath, then straightens with a growl that seems to come up through {g:his|her} boots.",
	},
	["cls.shaman.lowhp.w07.008"] = {
		"The elements sound muffled, as if heard through deep water. That's not a good sign.",
		"The spirits are getting quieter. Or my ears are. Either way, move.",
	},
	["cls.shaman.lowhp.w07.009"] = {
		"The elders taught me a great many things. 'Avoid this' must have been one of them.",
		"One of my old teachers, wherever they are, is sighing very loudly.",
	},
	["cls.shaman.lowhp.w07.010"] = {
		"One more hit and I take the wolf's shape and run. Pride mends faster than bone.",
		"Wolf's shape, ready. If this turns, four legs beat two.",
		"No shame in the wolf. A live shaman on four legs beats a dead one on two.",
	},
	["cls.shaman.lowhp.w07.011"] = {
		"Water totem, now. Let it keep up where my hands can't.",
		"Plant the healing stream and stand in it. No pride about it.",
	},
	["cls.shaman.lowhp.w07.012"] = {
		"The Horde doesn't break this easily, and neither do I.",
		"I've the Horde's stubbornness and the earth's patience. You'll tire first.",
		"Bleeding, yes. Broken, no. Ask any orc how much that matters.",
	},
	["cls.shaman.lowhp.w07.013"] = {
		"My own blood on the hands. That's the wrong way round. Fix it.",
		"Bleeding too fast to think. Don't think, then. Mend.",
		"This is more of my blood than I like to see outside me.",
	},
	["cls.shaman.lowhp.w07.014"] = {
		"whispers something sharp to the ground beneath, almost a reproach, and sets {g:his|her} feet again.",
		"mutters a curt word to the elements, in the tone of someone calling in an old debt.",
		"snarls a single word at the earth, and the earth, it seems, hears it.",
	},
	["cls.shaman.lowhp.w07.015"] = {
		"Get it off me! The water won't come fast enough on its own!",
		"My totems can't hold this alone! Someone pull it away from me!",
	},
	["cls.shaman.lowhp.w07.016"] = {
		"Lightning wrapped close first, then the mending. Don't scramble the order.",
		"Get the lightning shield up, then heal. Panic skips steps; I won't.",
	},
	["cls.shaman.lowhp.w07.017"] = {
		"Roots go deep for a reason. Dig in, and don't let go of the ground.",
		"Hold on to the ground like an old root holds a hillside. Let the rest of me shake.",
	},
	["cls.shaman.muse.w07.001"] = {
		"The earth is the slowest of the four to anger and the slowest to forgive. I try to stay on its good side; I sleep on it, after all.",
		"Fire forgets a slight as soon as it has burned something. Earth remembers it for a hundred years. I am careful where I dig.",
		"Earth is slow to wake and slower to calm. When I ask it for anything, I ask for exactly that and not a pebble more.",
	},
	["cls.shaman.muse.w07.002"] = {
		"Water heals because it remembers the shape a thing had before it broke. All I do is remind it.",
		"A wound is a river that has forgotten its banks. The water spirits know where the banks were.",
		"I don't make the water heal. I show it the place where it's needed and step aside.",
	},
	["cls.shaman.muse.w07.003"] = {
		"Everyone wants a shaman to tell them what the sky will do tomorrow. I'm a shaman, not a fortune-teller with a wet finger.",
		"People ask me what the sky has planned. I tell them the sky doesn't plan; it changes its mind, loudly.",
	},
	["cls.shaman.muse.w07.004"] = {
		"picks up a small stone from the path, weighs it in {g:his|her} palm, and sets it back exactly where it lay.",
		"stoops for a pebble, turns it over twice as if reading something on its underside, then returns it to its place.",
	},
	["cls.shaman.muse.w07.005"] = {
		"A demand wants an answer now. A request can wait. The spirits can always tell which one I brought.",
		"I have tried, once or twice, to hurry the elements. They heard the hurry and nothing else.",
		"Asking well means being ready to hear no. The spirits can smell it on me when I'm not.",
	},
	["cls.shaman.muse.w07.006"] = {
		"Our Warchief is a shaman. I think of that when the Horde asks hard things of me: he asks hard things of the spirits, and waits for the answer like the rest of us.",
		"Thrall listens to the elements before he speaks for the Horde. Not every leader would bother. It is one reason I follow him gladly.",
		"A shaman leads the Horde. Whenever I'm tempted to give the spirits orders, I remember that even he asks.",
	},
	["cls.shaman.muse.w07.007"] = {
		"The orc elders tell how their shamans once traded the spirits for a darker power, and woke to find the elements had stopped listening. I keep that story close.",
		"There was a time, the orcs say, when the elements turned their backs on a whole people. They came back slowly, and only because they were asked humbly. I never forget it.",
	},
	["cls.shaman.muse.w07.008"] = {
		"Four totems in the pack now: earth, fire, water, air. Each one was a trial to earn, and each one weighs about what the trial did.",
		"I carry all four elements on my back these days, carved and bound. My shoulders know it better than my pride does.",
	},
	["cls.shaman.muse.w07.009"] = {
		"The fire totem is the only one I plant with a little fear. Earth stays put. Fire wants to know how far it is allowed to go.",
		"Planting fire is not like planting earth. Earth settles in. Fire looks around for what it might reach.",
	},
	["cls.shaman.muse.w07.010"] = {
		"The water totem asks for nothing but a patch of ground and a little patience. Of the four, it's the one I'd keep if I could keep only one.",
		"Healing that goes on flowing after my hands are busy elsewhere: that is what the water totem gives. I still thank it as if it were a person.",
	},
	["cls.shaman.muse.w07.011"] = {
		"Air was the last to trust me. It took a long climb and a longer wait before the wind agreed to stand in a totem for me.",
		"The air totem hardly seems to be there at all, even planted. That's the wind for you: present, useful, and never quite caught.",
	},
	["cls.shaman.muse.w07.012"] = {
		"If you trip over the totem, apologize to it. I'm serious. It holds grudges.",
		"Mind the totem. Step around it, not over it. The spirits notice manners.",
	},
	["cls.shaman.muse.w07.013"] = {
		"The wolf I become is not mine. It is a spirit that lets me wear its running for a while. I try to leave it as I found it.",
		"Every time I let go of the wolf's shape, I give a small nod to whatever lent it. The road went faster on four legs that were never mine.",
	},
	["cls.shaman.muse.w07.014"] = {
		"turns {g:his|her} face slightly, as if to let one ear catch something the air is saying.",
		"stops walking all at once, head cocked, all ears for something that escapes everyone else.",
	},
	["cls.shaman.muse.w07.015"] = {
		"An ankh in the pack, just in case. It's a strange comfort, knowing the ancestors might send me back once more if I ask nicely at the worst possible moment.",
		"I buy ankhs the way others buy rope: never hoping to need one, never willing to go without.",
	},
	["cls.shaman.muse.w07.016"] = {
		"When the spirits lend me their eyes, I can see past the next hill. The trouble comes after: back in my own skull, everything feels close and small.",
		"I can send my sight ahead along the road and look at what waits there. Coming back to my own eyes is like stepping into cold boots.",
	},
	["cls.shaman.muse.w07.017"] = {
		"Walking on water still makes me laugh a little, every time. The water spirits must think I look ridiculous, and they hold me up anyway.",
		"A lake that carries my weight like a road: I will never get used to it. I hope I never do.",
	},
	["cls.shaman.muse.w07.018"] = {
		"Every bolt I call down was somewhere up there first, waiting. I only show it the way. It is humbling, how little of it is me.",
		"People see the lightning leave my hands and think it's mine. It isn't. I'm the gap it chooses to jump across.",
		"I don't make lightning. I make a path, and the sky decides whether it likes the look of it.",
	},
	["cls.shaman.muse.w07.019"] = {
		"My clothes smell of scorched air most days. Nobody sits next to me at the inn, and I've stopped wondering why.",
		"The hair on my arms stands up for an hour after a fight with lightning. It is hard to look dignified while slightly fizzing.",
		"Lightning leaves a smell on everything I own: burnt air and wet stone. I've grown fond of it. No one else has.",
	},
	["cls.shaman.muse.w07.020"] = {
		"Too much of any one spirit is a sickness. A shaman's work is to notice it early.",
		"Where one element grows too strong, the land falls ill. That is what we are for: to see it, and to ask the others to push back.",
		"Sickness in the land is nearly always one spirit taking more than its share. We are taught to look for that first.",
	},
	["cls.shaman.muse.w07.021"] = {
		"Travelers say the land up north is sick with plague, down to the roots. I dread the day I kneel there and listen.",
		"They talk of lands where the dead walk and the soil itself has gone rotten. A shaman hears that and feels it in the stomach. The earth can suffer like anyone.",
	},
	["cls.shaman.muse.w07.022"] = {
		"When I fight an elemental, I am fighting a piece of the world that has been bent wrong. I don't hate it. I would like to put it back.",
		"Rogue elementals are not monsters. They are spirits nobody asks anything of anymore. Some days I think that's what makes them rage.",
		"An angry elemental is a spirit somebody tore loose and abandoned. I end the fight because I must, and I'm never proud of it.",
	},
	["cls.shaman.muse.w07.023"] = {
		"When I need courage I imagine the ancestors standing behind me in rows, too many to count. Most of them look patient. One or two look impatient with me.",
		"Behind every shaman stands a long line of the dead who did this before. I can't see them. I try to walk as if they could see me.",
	},
	["cls.shaman.muse.w07.024"] = {
		"Leave the stream as clean as you found it. The water remembers who passed.",
		"Don't throw stones in the river for fun. Someone lives in there, in a manner of speaking.",
		"Ask before you drink from a spring. Out loud is fine. Nobody's laughing but you.",
	},
	["cls.shaman.muse.w07.025"] = {
		"When my strength runs dry I drink water and sit still. There is something right in that: the spirits refill me the plain way first.",
		"No spell for getting my reserves back. Water, a seat, and silence. The oldest remedy works for shamans too.",
		"Empty again. A shaman runs on what the spirits lend and on plain water, and today I'll need a lot of water.",
	},
	["cls.shaman.muse.w07.026"] = {
		"uncorks a waterskin and, before drinking, lets a few drops fall to the ground, as if paying a small toll.",
		"tips a splash of water onto the earth before taking a long drink, a habit done without a glance.",
	},
	["cls.shaman.muse.w07.027"] = {
		"People expect a shaman to kneel and chant. Some of us chant with a shield on one arm and a mace in the other hand.",
		"Staff, axe or mace, it hardly matters. The spirits ride along the weapon either way. The arm still has to do its share.",
	},
	["cls.shaman.muse.w07.028"] = {
		"When I wake the earth in my weapon, it grows heavy in a good way, like a handshake from someone strong.",
		"With the earth awake inside my weapon, every swing lands as if the ground itself had thrown it.",
	},
	["cls.shaman.muse.w07.029"] = {
		"Fire on the weapon one day, frost the next, wind when I need speed. The weapon must think it has four masters. In a way it does.",
		"I change what sleeps in my weapon the way others change their boots. Fire, frost, wind: each one asks to be used a different way.",
	},
	["cls.shaman.muse.w07.030"] = {
		"With lightning circling me like a ring of angry bees, I feel safer and look a good deal stranger.",
		"The little spheres of lightning around my shoulders hum when I walk. When they fade, I've started to miss the sound.",
	},
	["cls.shaman.muse.w07.031"] = {
		"To purge an enemy's magic is to ask the elements to sweep it clean. They're thorough about it. Some days I wish they'd sweep my head too.",
		"There's a satisfying honesty in tearing a borrowed shield off a foe. The elements dislike things that pretend to be what they aren't.",
	},
	["cls.shaman.muse.w07.032"] = {
		"The spirits can carry me home on the wind if I ask. Some days I ask. Some days I want to feel every mile of the way.",
		"Home is one request away, when I have the strength to make it. It's good to have a door like that, even one I leave shut.",
	},
	["cls.shaman.muse.w07.033"] = {
		"Of all my totems, the one that binds feet to the earth is the politest. It doesn't hurt anyone. It just asks the ground to hold their ankles a while.",
		"I love that binding totem for its manners. No fire, no thunder. Only the ground reaching up and saying: not so fast.",
	},
	["cls.shaman.muse.w07.034"] = {
		"The little fire totem spits at anything that comes close, like a kettle with a temper. I plant it and let it do its grumbling.",
		"A fire totem is the closest thing I have to a guard dog: small, hot-headed, loyal until it burns out.",
	},
	["cls.shaman.muse.w07.035"] = {
		"There is a totem that takes the spell meant for me and swallows it whole. I always feel I ought to thank it properly afterward, and there's never time.",
		"My air totem stands there and eats a curse aimed at my head, without a word of complaint. I've known people with less courage.",
	},
	["cls.shaman.muse.w07.036"] = {
		"The stone totem draws the blows onto itself and cracks so that I don't have to. In my mind I pick up the pieces, every time.",
		"I plant stone and let the beast chew on that instead of me. It isn't brave. It isn't cowardly either. It is simply the craft.",
	},
	["cls.shaman.muse.w07.037"] = {
		"If you hear me muttering, I'm not talking to you. Or to myself, for that matter.",
		"Don't mind me. I'm just keeping up a conversation you can't hear.",
		"When I go quiet and stare at a rock, I'm working. Truly.",
	},
	["cls.shaman.muse.w07.038"] = {
		"The elements care nothing for the Horde or the Alliance. Fire burns both alike. I serve the Horde, and I try not to pretend the spirits do.",
		"I fight for the Horde, but the earth under an Alliance soldier is the same earth. It took me a long time to sit easy with that.",
		"Fire swears no oath to any banner. I've sworn mine to the Horde, and I try not to mistake the one for the other.",
	},
	["cls.shaman.muse.w07.039"] = {
		"Orgrimmar rose out of rock and dust in a handful of years. Whoever thinks the earth can't be generous has never walked its streets.",
		"A city of the Horde built of red stone, with a shaman at its head. The elements must have watched that with some interest.",
	},
	["cls.shaman.muse.w07.040"] = {
		"sits with legs crossed and both palms open on {g:his|her} knees, breathing slowly, as if waiting for someone to fill them.",
		"settles down, closes {g:his|her} eyes and stays very still, the way one waits outside a door after knocking.",
	},
	["cls.shaman.muse.w07.041"] = {
		"One sharp word from the earth and a caster's spell dies in the throat. It's a rude thing to do. I do it often.",
		"I ask the ground to jolt once, hard, and someone's chant stops halfway. The spirits seem to enjoy interrupting.",
	},
	["cls.shaman.muse.w07.042"] = {
		"Water heals and water freezes. It is the same spirit in two moods, and I've learned to ask for the right one.",
		"The gentlest element has a cold edge. I used to forget that. Now I keep it close for anything that runs.",
	},
	["cls.shaman.muse.w07.043"] = {
		"Lightning that jumps from one foe to the next, choosing as it goes. I set it loose and then it makes its own decisions. That should worry me more than it does.",
		"Chain lightning never goes quite where I expect. It hops, it chooses, it finds the third one I hadn't seen. The air is cleverer than I am.",
	},
	["cls.shaman.muse.w07.044"] = {
		"Mail at last. It's heavy and it rings, and the spirits don't seem to mind the noise. My knees mind it a little.",
		"The trainers said I'd earn the right to wear mail. Now I wear rings of iron and still ask the earth to make me harder to break.",
	},
	["cls.shaman.muse.w07.045"] = {
		"Orcs, trolls and tauren each came to the spirits by their own road. In the Horde we compare notes. The elements seem to approve.",
		"Every people of the Horde that speaks with the elements has its own accent. When we meet there's always someone who does it differently, and it's always worth watching.",
	},
	["cls.shaman.muse.w07.046"] = {
		"People bring me their troubles as if I could ask the sky to fix them. Mostly I listen. That seems to help them more than the sky would.",
		"Folk imagine the elements on a leash at my side. What I really keep at my side is patience, and they borrow that as well.",
	},
	["cls.shaman.muse.w07.047"] = {
		"The elements keep their own calendar. Fire is never quite asleep and water is never quite awake. I just try to learn their hours.",
		"Each spirit has its own pace. Fire runs, earth crawls, water wanders, air never stops. I spend my days trying to walk beside all four.",
		"Earth thinks in centuries, fire in heartbeats. Somewhere between the two, I'm trying to think at all.",
	},
	["cls.shaman.muse.w07.048"] = {
		"On a long empty road the elements are the only company that never tires of me. I talk to them more than I'd admit.",
		"When I walk alone, I'm never quite alone. The stones underfoot, the air, the stream I cross: I greet them all, and it keeps me sane.",
	},
	["cls.shaman.muse.w07.049"] = {
		"The mountains were here before the first shaman and will be here after the last. It does me good to remember how small my part is.",
		"Whatever I ask of the earth, it was already old when my people learned to ask. I try to speak to it like the newcomer I am.",
		"The stone I'm sitting on has outlived kings and will outlive me. Around it, I keep my voice low.",
	},
	["cls.shaman.muse.w07.050"] = {
		"No, the totems don't have names. All right, they do. No, I'm not telling you.",
		"I don't name my totems. I just know which one sulks.",
	},
	["cls.shaman.muse.w07.051"] = {
		"Sometimes the ancestors pass through my sleep without a word, only looking. I wake feeling inspected, and resolved to do better.",
		"The old ones visit my dreams now and then. They never explain anything. They just stand there until I understand I've been careless.",
	},
	["cls.shaman.muse.w07.052"] = {
		"draws a slow circle in the dust with one finger, divides it into four, and studies it as though it were a map.",
		"scratches four short marks into the ground around {g:him|her}, one for each direction, and seems to relax once they are done.",
	},
	["cls.shaman.muse.w07.053"] = {
		"A totem never keeps its gift for me alone. Whoever walks with me gets the same share. I like that about them.",
		"The earth totem shares itself out among my companions, equal portions, no favorites. A fine lesson for most people I know.",
	},
	["cls.shaman.muse.w07.054"] = {
		"High places make the air talkative. I climb for the view and stay because something up there keeps asking me questions.",
		"Up on a ridge the air spirits crowd close, curious about whoever made the climb. I always feel a little interviewed.",
	},
	["cls.shaman.muse.w07.055"] = {
		"A campfire is the friendliest face fire ever shows. I sit by one and remember that the same spirit has burned a forest down somewhere today.",
		"Every cooking fire is a small spirit agreeing to be useful. I feed it, it feeds me. A fair arrangement, while it lasts.",
	},
	["cls.shaman.muse.w07.056"] = {
		"The trainers make it sound simple: ask, listen, give thanks. They leave out the part where the spirit says no in front of everyone.",
		"Every new lesson at the trainer's sounds easy and then takes a month of embarrassment to get right.",
	},
	["cls.shaman.muse.w07.057"] = {
		"Breath is air, blood is water, bone is earth, and the heat in the chest is fire. A shaman is only a small walking balance of the four.",
		"I carry the elements inside me: air in the lungs, water in the veins, earth in the bones, fire in the belly. Keeping those in balance is the first lesson, and the hardest.",
	},
	["cls.shaman.muse.w07.058"] = {
		"The veterans of the Third War tell how the Horde stood beside old enemies to hold back the demons. I think of that whenever someone says an enemy is forever.",
		"Even the Horde fought shoulder to shoulder with the Alliance once, the old soldiers say, when the demons came. Balance sometimes keeps strange company.",
	},
	["cls.shaman.muse.w07.059"] = {
		"Still water listens better than running water. When I have something hard to ask, I look for a lake.",
		"A fast river hears nothing over its own voice. A pond hears everything. I bring my questions to the quiet ones.",
	},
	["cls.shaman.muse.w07.060"] = {
		"Some days I call and nothing comes but the echo of my own voice. I don't take it personally anymore. The spirits have other business.",
		"The silence of the elements is the worst sound I know. It always passes. It never passes quickly.",
		"When the spirits won't come, I don't shout louder. I sit down and wait for them to remember me.",
	},
	["cls.shaman.muse.w07.061"] = {
		"Walk a little softer. The ground can hear you coming from a long way off.",
		"You stamp as if you were angry with the earth. It hasn't done anything to you.",
	},
	["cls.shaman.muse.w07.062"] = {
		"When I die, I'd like to go into the ground slowly and without fuss, the way leaves do. Until then I mean to give the earth as little reason to hurry as possible.",
		"Sooner or later I'll be soil. It's no threat; it's an old agreement between me and the ground. I'm simply in no hurry to honor it.",
		"One day I'll lie down in the earth for good. I've made my peace with that, provided the day is a long way off.",
	},
	["cls.shaman.muse.w07.063"] = {
		"runs a thumb along the carved grain of a totem, smoothing a nick in the wood with slow, patient strokes.",
		"takes out a totem and polishes it on a sleeve, the way a smith wipes down a favorite hammer.",
	},
	["cls.shaman.muse.w07.064"] = {
		"Warriors want a fight over quickly. Mages want it clever. A shaman wants it balanced, which means nobody ever thanks me for the part they didn't notice.",
		"In any fight I'm doing three things at once: hitting, mending, and keeping the totems where they belong. Nobody sees the third.",
	},
	["cls.shaman.muse.w07.065"] = {
		"The first thing a shaman learns is to keep quiet. Everything else comes after, and comes slowly.",
		"Before the lightning, before the healing, there was the listening. It's still the hardest part of the craft, and the one I fail most often.",
		"My teachers spoke very little and listened a great deal. I thought it was their age. It was the craft.",
	},
	["cls.shaman.muse.w07.066"] = {
		"For the Horde, and for the balance. The two don't always agree. I try to keep faith with both.",
		"My arm for the Horde, my patience for the spirits. Some days that's an easy split. Some days it isn't.",
	},
	["cls.shaman.muse.w07.067"] = {
		"A stone in my boot again. The earth has a sense of humor, and it is not a subtle one.",
		"Every pebble that finds its way into my boot feels like a small reminder from below: don't get above yourself.",
		"I shake out my boot and a little stone drops back to the ground, satisfied. Message delivered, I suppose.",
	},
	["cls.shaman.muse.w07.068"] = {
		"When I'm angry, fire comes far too easily. That's exactly when I should ask for it least.",
		"My temper and the fire spirits get along much too well. I've learned to cool the one before I call the other.",
		"Fire answers faster when I'm furious. A shaman who notices that should be worried, not pleased.",
	},
	["cls.shaman.muse.w07.069"] = {
		"I say thank you after every spell, under my breath. Nobody hears it. That isn't who it's for.",
		"A word of thanks for every bolt, every healing, every totem. It costs nothing, and it keeps the spirits willing.",
		"Some shamans think gratitude is a formality. I suspect the spirits grow slow for those who forget it.",
	},
	["cls.shaman.muse.w07.070"] = {
		"If the ground starts humming, take a step back. It's either me, or something you'd like even less.",
		"Odd crackle in the air? Probably me. If it isn't me, run.",
		"When my hair stands on end, yours ought to as well. Consider yourself warned.",
	},
	["cls.shaman.muse.w07.071"] = {
		"Every creature I kill has a spirit that goes somewhere. I don't know where. I hope it's a kinder place than the end of my weapon.",
		"I kill, because the road demands it. Then I spare a thought for whatever spirit just left. It's the least a shaman owes.",
		"Hunters thank the beast. Shamans thank the spirit that leaves it. I'm not sure which of us has it right, so I do both.",
	},
	["cls.shaman.muse.w07.072"] = {
		"counts quietly on {g:his|her} fingers, one, two, three, four, then starts again, as if checking that nothing has gone missing.",
		"touches each fingertip to the thumb in turn, lips moving, a small private reckoning that always stops at four.",
		"murmurs four short words under {g:his|her} breath, one for each element, and goes on as if nothing had happened.",
	},
	["cls.shaman.muse.w07.073"] = {
		"The day I start thinking of the elements as tools, I'll deserve to lose them. I say that to myself more often than I'd like.",
		"A sword is a tool. A spirit is not. The difference is that a sword never decides to stop working for you.",
		"Treat a spirit like a hammer and one day it will answer like one: hard, and at the wrong moment.",
	},
	["cls.shaman.muse.w07.074"] = {
		"Boots muffle the ground. If my feet were tougher I'd walk barefoot and hear all of it.",
		"Every pair of boots is a wall between me and the earth. A thin wall, but I can feel the difference.",
		"At the end of a long walk I pull my boots off and stand on the bare ground a moment. The earth has things to say that leather keeps out.",
	},
	["cls.shaman.muse.w07.075"] = {
		"Eat, sleep, fight, laugh. Skip one and the rest go crooked. Balance isn't only for the spirits.",
		"Fight all day and eat nothing, and even the elements will call you lopsided.",
		"Rest a little. A body pulled too hard one way snaps like anything else.",
	},
	["cls.shaman.muse.w07.076"] = {
		"There's always a moment, calling lightning, when I wonder whether it will remember which end of me to leave from.",
		"The power passes through me on its way out. One day I'll ask for too much and it will take a piece of me along. I try to ask sensibly.",
		"I respect lightning the way one respects a cliff edge: closely, and never with my back to it.",
	},
	["cls.shaman.muse.w07.077"] = {
		"The Horde was made of peoples the world had pushed to its edges. A shaman knows about edges: that's where the elements meet.",
		"Nobody built the Horde to be comfortable. It was built to survive, out of whoever was left. A shaman understands that kind of balance.",
		"The Horde holds together the way the elements do: by pulling against each other just enough, and no further.",
	},
	["cls.shaman.muse.w07.078"] = {
		"Water that can't move goes sour. People are the same. When I stay too long in one place, I can feel myself starting to smell of the swamp.",
		"Still water is wise, running water is healthy, and trapped water rots. I try to be the second kind, mostly.",
	},
	["cls.shaman.quest_complete.w07.001"] = {
		"Coin in the purse. Most of it will go on water and a better shield strap. The spirits don't take payment, but the vendors do.",
		"A fair reward. The elements work for thanks; my armor doesn't, and it needs mending again.",
		"Paid. I'll put some aside for the trainer. New lessons never come cheap, even when the spirits teach them for free.",
	},
	["cls.shaman.quest_complete.w07.002"] = {
		"That's settled. If anything else is troubling this place, I'd rather hear it now than later.",
		"Done. And while I'm here: has the ground felt strange to anyone lately? I'm asking for the spirits.",
		"Finished. Call on me again if things go crooked. Putting them straight is more or less my trade.",
	},
	["cls.shaman.quest_complete.w07.003"] = {
		"accepts the reward with a nod, then crouches briefly to touch the ground, as if letting someone else know the work is done.",
		"pockets the payment and spares a brief glance for the ground underfoot, like a worker checking in with the foreman.",
		"takes what is offered and, before turning away, murmurs a single word toward the earth.",
	},
	["cls.shaman.quest_complete.w07.004"] = {
		"Somebody's trouble is a little lighter now. The elements wouldn't notice. I do, and that will have to be enough.",
		"Small work, honestly done. The world is too big to mend all at once, but patch by patch it holds together.",
		"It doesn't change much. It changes something. That's the only kind of difference a single shaman can make.",
	},
	["cls.shaman.quest_complete.w07.005"] = {
		"They looked a little disappointed that I didn't chant over it. Next time I'll hum something, for their sake.",
		"Folk expect a shaman to finish a job with smoke and drums. I finished it with a sack and a long walk.",
		"No ritual, no lightning, just a task done. I think whoever asked was hoping for more of a show.",
	},
	["cls.shaman.quest_complete.w07.006"] = {
		"The task's done and I'm running on dregs. Water first, then a quiet hour, then I'll ask the spirits for anything else.",
		"My feet ache and my spirit's worn thin. The elements lent me a great deal today; time to give my body its turn.",
		"All that walking and calling, and only now the work's done do I notice how tired I am. The spirits rest when they please. I have to make the time.",
	},
	["cls.shaman.quest_complete.w07.007"] = {
		"The spirits did half of it, so by rights they get half the reward. I'll hold their share for them.",
		"I'd split this with the elements, but they never come round to collect.",
		"Thank you. The earth says you're welcome. Roughly.",
	},
	["cls.shaman.quest_complete.w07.008"] = {
		"Tasks like this are what hold the Horde together: done properly, by someone who could have walked past. Nobody sings about them.",
		"The Horde is built out of errands like this one, carried out by tired people who could have said no. I'm glad I didn't.",
		"The Warchief will never hear of a task like this. He'd approve anyway, I think: he's a shaman too, and knows how small things add up.",
	},
	["cls.shaman.quest_complete.w07.009"] = {
		"shoulders {g:his|her} pack again, the totems inside knocking together with a hollow, wooden sound.",
		"settles the pack more comfortably on {g:his|her} back and listens a moment to the totems shifting inside it.",
		"hitches up the heavy pack, and something carved and wooden inside it clacks in reply.",
	},
	["cls.shaman.quest_complete.w07.010"] = {
		"Half the troubles I'm paid to fix, the land tried to warn people about first. Nobody listens to the land. That's why there are shamans.",
		"If folk paid more heed to the ground and the water, I'd have far fewer errands. I'd also be poorer. The spirits find that funny, I think.",
		"Most people only call for help when the trouble is already loud. The earth had been whispering about it for weeks.",
	},
	["cls.shaman.quest_complete.w07.011"] = {
		"May the ground stay firm under your feet. That's the best thing I know how to wish anyone.",
		"Go well. Water when you're thirsty, fire when you're cold, and steady earth all the way.",
		"The task is done. May the elements be kind to this place for a good while.",
	},
	["cls.shaman.quest_complete.w07.012"] = {
		"When a task asks for killing, I do it, and I say a word for every spirit I send off. It doesn't balance the account, but it keeps it honest.",
		"Some rewards are paid for in blood, more or less. The spirits don't hold it against me. I'm less sure about the ancestors.",
		"Not every task leaves the world in better balance. This one might have. I'll ask the earth later, when things are quiet.",
	},
	["cls.shaman.quest_complete.w07.013"] = {
		"inclines {g:his|her} head to the one who asked, then, more briefly, to the ground at their feet.",
		"gives a short, respectful nod, the kind traded between people who both know what a hard road costs.",
		"touches two fingers to {g:his|her} brow in thanks, and lets the gesture finish pointing at the earth.",
	},
	["cls.shaman.quest_complete.w07.014"] = {
		"With each task I see through, the spirits seem to come a little quicker when I call. Maybe they keep count. Maybe I just walk taller.",
		"Work done well earns trust: from the people who asked and, I think, from the elements watching.",
		"Strange, how finishing an errand makes the earth under me feel steadier. Or perhaps it's my legs that have steadied.",
	},
	["cls.shaman.quest_complete.w07.015"] = {
		"Next time, send for a shaman while the trouble is still small. We come cheaper that way.",
		"If it starts to go wrong again, send word early. The spirits prefer prevention. So do my feet.",
		"Done. Do me a favor and don't let it get this crooked again.",
	},
	["cls.shaman.quest_complete.w07.016"] = {
		"Done here. The road is waiting, and the road has never once been patient with me.",
		"One task off my back. There'll be another before the next campfire, and I wouldn't really want it otherwise.",
		"Finished. Pack, boots, weapon, and on. A shaman who sits still too long starts to put down roots.",
	},
	["cls.shaman.quest_complete.w07.017"] = {
		"The elements have no use for coin. That's one of the reasons I trust them more than the people who pay me.",
		"Money is a thing of people. The spirits have never once asked me for any, and I find that restful.",
		"Gold changes hands, and the earth underneath doesn't notice. Some days I wish I were more like the earth.",
	},
	["cls.shaman.quest_complete.w07.018"] = {
		"Thank the spirits, not me. I only carried the message.",
		"Don't thank me too hard. The elements did the heavy lifting; I just pointed them the right way.",
		"Gratitude's welcome. Send some of it to the earth as well. It held the whole time.",
	},
	["cls.shaman.quest_complete.w07.019"] = {
		"I like to think the ancestors watched that one and nodded. They rarely say anything. A nod would do.",
		"Behind me somewhere, an old shaman long dead is either approving or sighing. I'll take either; both mean they're paying attention.",
		"The ancestors don't care about rewards. They care whether it was done well. This one, I think, was.",
	},
	["cls.shaman.quest_complete.w07.020"] = {
		"brushes the road's dust from {g:his|her} hands and lets it fall back to the ground where it belongs.",
		"claps the dirt from {g:his|her} palms, then pauses, as if apologizing to it for the rough treatment.",
	},
	["cls.shaman.quest_complete.w07.021"] = {
		"Done, and the spirits kept calm the whole way. A good day's work.",
		"That's finished. Nothing broke that shouldn't have. I'll call that a success.",
	},
	["cls.shaman.quest_progress.w07.001"] = {
		"Part of the way there. The earth is patient; I can manage to be, a little longer.",
		"Not finished, but closer. Rushing a task is like rushing a totem: it only works once it's settled.",
		"Some of it done. The rest is out there, and the spirits aren't going to fetch it for me.",
	},
	["cls.shaman.quest_progress.w07.002"] = {
		"pauses to take stock of the work so far, nods once, and looks toward what remains.",
		"checks the tally on {g:his|her} fingers, finds it short, and walks on without complaint.",
		"presses a foot to the ground for a moment, as if asking it which way the rest of the work lies.",
	},
	["cls.shaman.quest_progress.w07.003"] = {
		"That's all of it. Time to carry the news to whoever asked, and let the spirits know they can stop holding their breath.",
		"Everything that needed doing is done. Now the long walk to say so.",
		"The work is complete. Only the telling remains, and I'd like to manage it before my feet change their minds.",
	},
	["cls.shaman.reputation_change.w07.001"] = {
		"Trust from people, trust from the spirits: the same slow currency, earned the same way.",
		"They think a little better of me now. The spirits taught me that goodwill is built like a riverbank: stone by stone, and never in a hurry.",
		"A name spoken a little more kindly. I'll try to keep it that way; good standing, like balance, is easy to tip.",
	},
	["cls.shaman.rez.w07.001"] = {
		"The spirits let me go a little way down the far road, then called me back by the elbow. I'm not sure I was ready to turn round.",
		"Death was quiet and full of voices I almost knew. The earth under my feet again: louder, rougher, mine.",
	},
	["cls.shaman.rezother.w07.001"] = {
		"Come back. The road isn't finished with you.",
		"Your spirit is still close; I can feel it lingering. This way.",
		"Back you come. It's too early to go wandering with the dead.",
	},
	["cls.shaman.rezother.w07.002"] = {
		"Calling a spirit back is like calling to someone on the far side of a wide river. You call, you wait, you hope the voice that answers is the right one.",
		"There's always a moment, after I call, when nothing answers. It lasts a breath. It feels like a season.",
		"I call into the quiet and listen. The answer, when it comes, is never louder than a sigh.",
	},
	["cls.shaman.rezother.w07.003"] = {
		"lowers {g:his|her} voice and calls toward the still form, the way one coaxes a wary animal back to the hand.",
		"raises both hands over the still body and holds them there, palms down, until a breath answers from below.",
	},
	["cls.shaman.rezother.w07.004"] = {
		"Up you get. You'd have had a long walk otherwise.",
		"Saved you the long walk back. You can carry my pack for a while to say thanks.",
		"Welcome back. You missed nothing, except dying.",
	},
	["cls.shaman.rezother.w07.005"] = {
		"Every spirit I call back comes back a little colder. It takes a while to forget where it has been.",
		"The dead don't come back the same right away. Give them a moment; the warmth catches up.",
	},
	["cls.shaman.rezother.w07.006"] = {
		"Spirits of those who came before, send back the one who fell here.",
		"Ancestral spirits, open the way. There's a body here still waiting for its owner.",
	},
	["cls.shaman.rezother.w07.007"] = {
		"It's done. Weak legs for a while, and a foul temper, and a heartbeat. All three are fine by me.",
		"Back among the living. Sore, I expect, and in no mood for jokes. I'll save mine for later.",
	},
	["cls.shaman.rezother.w07.008"] = {
		"presses a palm to the earth and murmurs; close by, a breath catches and begins again.",
		"speaks to the empty air above the body as if someone were standing there, and waits.",
	},
	["cls.shaman.rezother.w07.009"] = {
		"Breathe. Good. Now never do that again.",
		"There you are. Don't make me come fetching you twice in one day.",
		"Easy, easy. Dying is tiring; coming back more so.",
	},
	["cls.shaman.rezother.w07.010"] = {
		"The spirit had already turned toward the ancestors. I asked it to turn around. It didn't have to listen to me. It did.",
		"I don't drag the dead back. I ask. If they come, it's their choice, and I'm grateful every time.",
	},
	["cls.shaman.thanks.w07.001"] = {
		"Thank you. I'll mention you to the spirits; they like to know who's been kind.",
		"My thanks. The ancestors keep a long memory for good turns, and so do I.",
	},
	["cls.shaman.thanks.w07.002"] = {
		"Thank you. If the earth ever shakes under you, it won't be on my account.",
		"Much obliged. I'd offer you a spark of lightning in return, but I'm told it's an awkward gift.",
	},
	["cls.shaman.threat.w07.001"] = {
		"Walk away, and the earth forgets your footprints. Stay, and it remembers you for a long time.",
		"Go now, and I'll ask the spirits to let it pass. I won't ask twice.",
		"Leave while the ground still likes you. That can change quickly.",
	},
	["cls.shaman.threat.w07.002"] = {
		"I speak to lightning most days. Don't give me something new to tell it.",
		"The thunder and I talk often. Shall I bring you up?",
		"The spirits ask me about the people I meet. So far I've been kind about you.",
	},
	["cls.shaman.threat.w07.003"] = {
		"lets a thin crackle of light run along {g:his|her} knuckles, saying nothing at all.",
		"glances at the ground under the other's feet, then back up, unhurried.",
	},
	["cls.shaman.threat.w07.004"] = {
		"The ancestors are patient with fools. I'm a little less patient than the ancestors.",
		"The spirits ask me for calm. I'm asking you to leave before I stop listening to them.",
		"I was taught to ask before I strike. Consider this the asking.",
	},
	["cls.shaman.threat.w07.005"] = {
		"There's a fire totem in my pack itching to come out. Don't give it a reason.",
		"I've a fire totem that hasn't touched the ground all day. Don't volunteer.",
	},
	["cls.shaman.victory.w07.001"] = {
		"The well's run dry for now. The spirits refill it at their own pace, never mine.",
		"Not a spark left in me. Sit, drink, wait for the elements to fill me up again.",
		"Bottom of the barrel. The spirits will fill me again, but slowly.",
	},
	["cls.shaman.victory.w07.002"] = {
		"Thank you, spirits. Same time tomorrow?",
		"Good work, everyone. And by everyone I mean the elements.",
		"Lovely work, earth. You too, fire. Water, you can put your feet up.",
	},
	["cls.shaman.victory.w07.003"] = {
		"watches the totems fade one by one, and dips {g:his|her} head to each as it goes.",
		"waits until the last totem has faded, and only then lets {g:his|her} shoulders drop.",
	},
	["cls.shaman.victory.w07.004"] = {
		"The spirits gave; I say thank you. A shaman who skips that step soon finds them deaf.",
		"Thanks first, quickly and plainly, before anything else. The elements keep a ledger, the old shamans say.",
	},
	["cls.shaman.victory.w07.005"] = {
		"That's what happens when the sky takes an interest in you.",
		"You stood against the elements. Most of them never even noticed.",
		"The sky doesn't often take sides. Today it took mine.",
	},
	["cls.shaman.victory.w07.006"] = {
		"Over. The elders say every spirit finds its element in the end. I hope this one finds a kind one.",
		"Whatever spark it had is loose now. I hope it settles somewhere gentler than this.",
		"The spirit has gone on. I'll say a word for it, though it would never have said one for me.",
	},
	["cls.shaman.victory.w07.007"] = {
		"I did warn you. Well, the lightning did. Loudly.",
		"In my defense, there was a great deal of crackling first. That counts as a warning.",
		"You can't say the sky didn't give you notice.",
	},
	["cls.shaman.victory.w07.008"] = {
		"Count what's left: mana, health, totems. Then move.",
		"Less mana, a few new bruises, every totem accounted for. A fair trade.",
	},
	["cls.shaman.victory.w07.009"] = {
		"crouches beside the fallen and lays two fingers on the ground next to it, a brief courtesy to the earth that will take it in.",
		"brushes the earth beside the fallen, only for a moment, as if introducing it to its new keeper.",
	},
	["cls.shaman.victory.w07.010"] = {
		"Next time, pick a quarrel with someone who doesn't have the sky on their side.",
		"Lesson for the next one: never argue with a shaman standing on good ground.",
		"Note for anyone watching: the shaman always gets the last word. Usually it's thunder.",
	},
	["cls.shaman.victory.w07.011"] = {
		"Four elements and I used two. The elders would call that lazy, and they'd be right.",
		"Remembered the water only at the end. A shaman with four spirits who calls on two is wasting the gift.",
	},
	["cls.shaman.victory.w07.012"] = {
		"There. The spirits can go about their business, and I about mine.",
		"Finished. Spirits, you're free to go. Thank you, truly.",
		"That's all, spirits. Off you go, with my thanks.",
	},
	["cls.shaman.victory.w07.013"] = {
		"Under my feet the ground has stopped trembling. It never enjoys these any more than I do.",
		"The ground settles. It feels the weight of every fight fought on it, and of every fall.",
		"The earth lies easy under me again, like a dog curling back up to sleep.",
	},
	["cls.shaman.victory.w07.014"] = {
		"flicks a few stray sparks from {g:his|her} fingertips, the way one shakes off water.",
		"shakes out {g:his|her} hands; a last few sparks drop to the ground and wink out.",
	},
	["cls.shaman.victory.w07.015"] = {
		"Earth on the holding, fire on the hitting, me on the shouting. Teamwork.",
		"A fine group effort. Mostly the elements' effort, but I was there.",
	},
	["cls.shaman.victory.w07.016"] = {
		"Fingers still tingling. The elements always leave a little of themselves behind.",
		"Pins and needles up to the elbow. Calling the spirits never comes free.",
	},
	["cls.shaman.victory.w07.017"] = {
		"Rest, spirits. You've earned it, and I'll need you again soon.",
		"Easy now, spirits. I'll be asking again before long.",
		"Go gently, spirits. That was good work, and I won't forget it.",
	},
	["cls.shaman.victory.w07.018"] = {
		"Someone, somewhere, will set out one bowl too many. The spirits don't explain that part.",
		"It had people, maybe. Most do. The elements take back the body and leave the rest to the living.",
	},
	["cls.shaman.victory.w07.019"] = {
		"There. Lie down in the earth and stay there. You were owed that long ago.",
		"Into the ground, and this time stay put. The ancestors will see to the rest.",
	},
	["cls.shaman.victory.w07.020"] = {
		"Go home, spirit. Whoever twisted you can't reach you there.",
		"Loose at last. Find your element and forget this place.",
	},
	["cls.shaman.victory.w07.021"] = {
		"The totems came through without a mark. I'm a little jealous.",
		"Every totem fine. Me, slightly less fine. They never take the hits; that's their secret.",
	},
	["cls.shaman.victory.w07.022"] = {
		"straightens slowly, working the stiffness out of {g:his|her} shoulders, and the faint charge in the air bleeds away.",
		"lowers {g:his|her} hands, and the sharp smell of lightning fades from around {g:him|her}.",
	},
	["cls.shaman.victory.w07.023"] = {
		"Anyone hurt? Speak up. I've water left for whoever needs it.",
		"Show me the cuts. The water spirits owe me a favor or two.",
	},
	["cls.shaman.victory.w07.024"] = {
		"Only the spirits saw. They don't applaud, but they don't forget either.",
		"No one watched but the spirits. As audiences go, that's enough.",
	},
	["cls.shaman.victory.w07.025"] = {
		"One more for the Horde. The spirits can have their share of the credit.",
		"The Horde stands a little stronger. I'll tell the spirits they helped.",
	},
	["cls.shaman.victory.w07.026"] = {
		"Like a storm that's had its say, it passes. What's left is clean air and a sore arm.",
		"It ends the way a squall ends: all at once, leaving everything rinsed.",
	},
	["cls.shaman.victory.w07.027"] = {
		"Stay down. The earth seems to like you better that way.",
		"Rest there. The ground's been wanting you since this started.",
		"Lie there. The earth has been patient; let it have you.",
	},
	["cls.shaman.victory.w07.028"] = {
		"picks up a pinch of dust, lets it run through {g:his|her} fingers and mutters a word of thanks.",
		"presses a palm briefly to the ground, the way one pats a horse that has carried well.",
	},
	["cls.shaman.victory.w07.029"] = {
		"Wolf's shape and off, before something else comes to see what the noise was.",
		"No lingering. Four legs, quick road, gone.",
	},
	["cls.shaman.victory.w07.030"] = {
		"Go on, then. Run with the spirits of your kind. No grudge from me.",
		"Your spirit's free to roam again. I hope the hunting's good where it goes.",
	},
	["cls.shaman.victory.w07.031"] = {
		"No ankh spent today. My purse thanks the spirits.",
		"The ankh stays in the pack another day. Thrifty and alive: a fine pairing.",
	},
	["cls.shaman.victory.w07.032"] = {
		"Balance holds, for the moment. Let's not waste it standing about.",
		"The scale sits level again. Where to next?",
		"Balance kept. Now, before anything else wanders by, onward.",
	},
	["cls.shaman.victory.w07.033"] = {
		"stands a moment over the fallen, lips moving, sending something after the departing spirit.",
		"lingers by the fallen, murmuring a few words meant for whatever spirit just left it.",
	},
	["cls.shaman.victory.w07.034"] = {
		"Hah! The spirits saw that. I'll be insufferable about it for days.",
		"That one I'll brag about to the spirits for a week. They'll pretend to listen.",
	},
	["cls.shaman.victory.w07.035"] = {
		"The ancestors approve, I think. With them it's hard to tell approval from sleep.",
		"If the old ones watched that, they're nodding. Or dozing. With the ancestors there's little difference.",
	},
	["cls.shaman.victory.w07.036"] = {
		"The mail took what the spirits didn't turn aside. Between them, not a scratch worth mentioning.",
		"Mail and spirits, both held. I'll take that.",
	},
	["cls.shaman.victory.w07.037"] = {
		"Answered again. I try never to take that for granted; the spirits notice when you do.",
		"They came when I asked. Every time they do, I make a point of being surprised.",
	},
	["cls.shaman.victory.w07.038"] = {
		"Done. Now, where did that spark go? I think I've singed my own sleeve.",
		"Finished, and I've scorched my sleeve again. The fire spirit thinks that's funny.",
		"Won, and only one hole burned in my cloak. A good day, by a shaman's reckoning.",
	},
	["cls.shaman.victory.w07.039"] = {
		"I listen for the spirits afterward. Not to be thanked; to hear whether they're content.",
		"A moment of listening, after. If the spirits are uneasy, the fight isn't really over.",
	},
	["cls.shaman.victory.w07.040"] = {
		"pushes a little earth with {g:his|her} boot over a scorched patch left by the fight.",
		"scuffs at a blackened mark on the ground until it's hardly there, tidying up after the elements.",
	},
	["cls.shaman.victory.w07.041"] = {
		"The old ways still work. Ask, listen, strike. Then give thanks.",
		"Asked, answered, and done. The oldest way there is, and it still holds.",
	},
	["cls.shaman.victory.w07.042"] = {
		"The quiet afterward is when the spirits come closest. I never know what to say to them.",
		"In the stillness after, I can almost hear them breathing. Then it passes.",
	},
	["cls.shaman.victory.w07.043"] = {
		"The lightning made its case. You held out to the very end. Admirable, in its way.",
		"The spirits made a strong argument. You lost it.",
	},
	["cls.shaman.muse.w39.city.001"] = {
		"I ask the elements small things first. It's only manners. Nobody likes a stranger who begins with the great favor.",
		"The fire I call on is generous and the water is patient. Neither of them has ever pretended to be mine.",
	},
]==])
