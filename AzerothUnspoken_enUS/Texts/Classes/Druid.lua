-- Base texts in English, ADR 0063: the lines of the druid only (a rule that asks exactly this class). One source per
-- pack, context "class:druid": built at login only for a character of this class, let go otherwise (LANG-2). The rules
-- are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("class:druid", "enUS", "base_combat", [==[
	["battle.druid.01"] = {
		"The forest has a thousand eyes, and all of them are on you.",
		"The roots know where you step. So do I.",
	},
]==])

NS:RegisterContextTexts("class:druid", "enUS", "base_spells", [==[
	["atk.nature.04"] = {
		"Moon, look down. Show me the way.",
		"Silver light, be my blade.",
	},
	["heal.nature.01"] = {
		"The forest is reborn every spring. So can you.",
		"Like grass after the rain. Just let it happen.",
	},
	["buff.druid.01"] = {
		"Nature knows you. Let it in.",
		"Feel the forest under your skin? It's on your side.",
	},
	["rezo.druid.01"] = {
		"As the seed after winter: be reborn.",
		"Sprout again. Spring asks no one's leave.",
	},
]==])

NS:RegisterContextTexts("class:druid", "enUS", "base_classes", [==[
	["cls.dru.battle.01"] = {
		"You threatened the forest. The forest has claws.",
		"You trampled the seedlings. Now take a good look at who tends them.",
	},
	["cls.dru.victory.01"] = {
		"What falls feeds what is born. It is not cruelty: it is the cycle.",
		"Go back to the soil. It will care for you better than I did.",
	},
	["cls.dru.lowhp.01"] = {
		"Bear's hide, oaken heart. You will not break me.",
		"Oaks bend in a gale. They don't snap for so little.",
	},
	["cls.dru.muse.01"] = {
		"Once you have glimpsed the Dream, the waking world always seems a little too loud.",
		"In the Dream even silence has a color. Out here it's only silence.",
	},
	["cls.dru.zone.01"] = {
		"The land suffers here. The roots call to me, and I do not know how to help them.",
		"Not even the mushrooms grow willingly here. It will take years, and someone who stays.",
	},
	["cls.dru.buff.01"] = {
		"May your skin turn to bark and your heart stay green.",
		"May the roots hold you when the ground gives way.",
	},
	["cls.druid.attack.001"] = {
		"Silver fire, strike true.",
		"Starlight, fall here.",
	},
	["cls.druid.attack.002"] = {
		"The wild bites back!",
		"Thorn and sap, strike!",
	},
	["cls.druid.attack.003"] = {
		"Teeth and claws, and no apologies.",
		"Here's the bear you were warned about.",
	},
	["cls.druid.battle.001"] = {
		"Roots, take hold!",
		"The ground has hands. Let me show you.",
		"Stay right there. The roots insist.",
	},
	["cls.druid.battle.002"] = {
		"Wherever you stand, something living stands with me.",
		"Grass, bark, beast: all of it on my side today.",
	},
	["cls.druid.battle.003"] = {
		"Bear or cat? Decide now. Hesitation is the only wrong shape.",
		"Teeth, claws or thorns. Pick one and commit.",
	},
	["cls.druid.battle.004"] = {
		"drops low, and for a breath {g:his|her} outline blurs, as if the body were remembering another shape.",
		"rolls {g:his|her} shoulders in a slow animal motion, and the eyes take on a watchful, unblinking calm.",
		"goes very still in the way of a hunting creature, all of {g:his|her} weight gathered and waiting.",
	},
	["cls.druid.battle.005"] = {
		"Technically, I mend people. Don't let that comfort you.",
		"Some days I tend the wild. Today I'm the part of it that bites.",
		"Healers fight too. We just know exactly where it hurts.",
	},
	["cls.druid.battle.006"] = {
		"Cenarius, keep my sight clear and my claws clean.",
		"By leaf and claw, I stand.",
		"Wild, lend me your teeth.",
	},
	["cls.druid.battle.007"] = {
		"I would rather have let this one pass. It won't let me.",
		"Every creature defends what it has. So do I.",
	},
	["cls.druid.battle.008"] = {
		"Thorns out. Bark on. Come and find out.",
		"I've got bark for skin and thorns on top. Your move.",
	},
	["cls.druid.battle.009"] = {
		"Sharp teeth and a long memory. The wild has both.",
		"The wild has watched you a long while. Now it moves.",
		"Everything wild knows when to flee. You've left it late.",
	},
	["cls.druid.buff.001"] = {
		"There. The wild has wrapped you up; it keeps out more than the cold.",
		"Go on. You carry a little of the wild now, thorns and all.",
	},
	["cls.druid.heal.001"] = {
		"Grow back, skin. You know how.",
		"Close, as bark closes over a cut branch.",
	},
	["cls.druid.heal.002"] = {
		"Healing is just reminding the body of what it already knows.",
		"I make nothing new. I remind the flesh of its own green patience.",
	},
	["cls.druid.heal.003"] = {
		"{target}, breathe slow. Let it knit.",
		"Easy, {target}. Mending takes a moment.",
		"Hold on, {target}. Roots go deep, and so does this.",
	},
	["cls.druid.levelup.001"] = {
		"Another season's growth in me. The rings get wider.",
		"I feel the wild open another door. Older shapes are waiting further in.",
	},
	["cls.druid.lowhp.001"] = {
		"Not yet. Even a burnt stump puts out green.",
		"Cut me down and I'll sprout again. Try harder.",
	},
	["cls.druid.lowhp.002"] = {
		"Mend first, pride later. Shed the shape and heal.",
		"Drop the claws. Hands now, for healing. Quickly.",
	},
	["cls.druid.lowhp.003"] = {
		"falters, breathing hard through the teeth like a cornered animal.",
		"sinks to one knee, chest heaving, eyes still fixed on the threat.",
	},
	["cls.druid.lowhp.004"] = {
		"If I go down here, at least the soil will make good use of me.",
		"The wild keeps a place ready for everyone. Mine can stay empty a while longer.",
		"Not like this. Not as a meal for crows.",
	},
	["cls.druid.muse.001"] = {
		"In the bear's shape the world shrinks to smell and weight. It is restful, in its way. No one expects a bear to make speeches.",
		"As a bear I stop worrying about words. Everything worth knowing comes in through the nose.",
		"A bear never wonders whether it is welcome. I could learn from that, in either shape.",
	},
	["cls.druid.muse.002"] = {
		"The cat in me is patient and a little cruel. I let it out, and I always make sure to call it back.",
		"Every time I take the cat's shape, I come out of it hungrier and quieter.",
	},
	["cls.druid.muse.003"] = {
		"The Emerald Dream is the world as it was first imagined. Out here, we tend the rough copy.",
		"Beneath all this, the Dream keeps the first shape of every hill. I like to think we are mending our way toward it.",
	},
	["cls.druid.muse.004"] = {
		"Druids learn early that dignity is optional. The wild has never once been impressed by it.",
		"No, I can't talk to every bear. Most of them are terrible conversationalists.",
	},
	["cls.druid.muse.005"] = {
		"pauses beside a sapling and straightens it with two fingers, as one would fix a child's collar.",
		"stoops to pick a burr from a young plant's stem, then moves on without comment.",
	},
	["cls.druid.muse.006"] = {
		"The wild is not kind. It is fair, in its own hard way. People confuse the two and then feel betrayed.",
		"Nature loves no one. It feeds whoever is ready. Knowing that made me gentler, oddly.",
		"A wolf is not wicked and a deer is not good. They are hungry and afraid, like the rest of us.",
	},
	["cls.druid.muse.007"] = {
		"I think of Moonglade often. Not the paths or the lodges, just the stillness, like a breath held for a thousand years.",
		"Moonglade is the one place where the wild and the druids agree on everything. Out here, we argue.",
	},
	["cls.druid.muse.008"] = {
		"The Cenarion Circle asks one thing of us above all: to stay. To keep coming to the same grove for years and see what changes.",
		"Being of the Circle means watching one hillside for twenty years and still finding something new on it.",
	},
	["cls.druid.muse.009"] = {
		"Druids count time in seasons, not hours. It makes us terrible at keeping appointments.",
		"Ask a druid when something will happen and you'll hear 'after the thaw'. It is meant to be helpful.",
		"'In spring.' Not a date, a feeling. Among druids it is perfectly clear.",
	},
	["cls.druid.muse.010"] = {
		"On four fast legs the land unrolls like a cloth. I see less of it and feel more.",
		"In travel form I stop thinking in miles. There is only the next rise, and the next.",
	},
	["cls.druid.muse.011"] = {
		"Under every forest there is a second forest of roots, older and darker and far more talkative. I hear it best when I keep still.",
		"The roots remember droughts no one alive recalls. If I listen long enough, they tell me which ones.",
		"A tree does its real work where no one looks. I try to remember that about people too.",
	},
	["cls.druid.muse.012"] = {
		"breathes in deeply through the nose, reading the air the way others read a page.",
		"tilts {g:his|her} head toward a sound no one else seems to notice, then relaxes.",
		"stops mid-step, nostrils flaring, as if the air had just said something worth hearing.",
	},
	["cls.druid.muse.013"] = {
		"Sometimes, after a long time in another shape, my own hands look strange to me. Too many fingers, too few claws.",
		"There is always a moment, changing back, when I am neither one thing nor the other. I have learned to love that moment.",
	},
	["cls.druid.quest_complete.001"] = {
		"Done. The land won't thank me, but it will grow a little better for it.",
		"Finished. No one will write a song, and the hillside won't notice. That's how it should be.",
		"One more small knot untied. The wild is full of them, and it never stops tying more.",
	},
	["cls.druid.quest_complete.002"] = {
		"It's done. Whatever was out of balance, it is a little less so.",
		"Done. The wild breathes easier, and so do I.",
	},
	["cls.druid.quest_complete.003"] = {
		"hands over what was asked and lingers a moment, as though listening for whether the land approves.",
		"turns the reward over in {g:his|her} hand, weighing it against something that cannot be paid in coin.",
	},
	["cls.druid.quest_complete.004"] = {
		"If they pay me, fine. The forest would have paid in acorns, and I'd have been just as content.",
		"Whatever the reward is, I'd have done it for a quiet hillside and a long sleep.",
	},
	["cls.druid.quest_progress.001"] = {
		"One part done. The rest will come, like a slow spring.",
		"Halfway, more or less. Growth rarely runs in a straight line.",
	},
	["cls.druid.rezother.001"] = {
		"Wake. The wild isn't done with you.",
		"Breathe again. The green has not let go of you.",
	},
	["cls.druid.threat.001"] = {
		"Leave, while the brambles are still only brambles.",
		"Turn around. The wild has been patient with you long enough.",
		"Walk away. Even the thistles here are on my side.",
	},
	["cls.druid.threat.002"] = {
		"I can be a bear in a heartbeat. You'd prefer I stayed like this.",
		"One more word and you'll be arguing with a bear.",
	},
	["cls.druid.victory.001"] = {
		"Back into my own shape, slowly. The beast lets go of me muscle by muscle.",
		"The bear leaves my shoulders last. They will ache for an hour.",
	},
	["cls.druid.victory.002"] = {
		"Something will grow where you lie. It's the best I can offer.",
		"Lie still now. The grass will cover this soon enough.",
	},
	["cls.druid.victory.003"] = {
		"kneels by the fallen a moment, then rises and brushes the dirt from {g:his|her} knees.",
		"shakes {g:himself|herself} like an animal coming out of water, and the tension of the fight falls away.",
	},
	["cls.druid.victory.004"] = {
		"Well. That's one less thing eating the saplings.",
		"Nature is balance. I just tipped it a little.",
		"One fewer mouth in the meadow. The rabbits send their regards.",
	},
	["cls.druid.victory.005"] = {
		"A life for a life, the wild says. I never like being the one who collects.",
		"The forest wastes nothing. I'll try to make this mean something too.",
	},
	["cls.druid.victory.006"] = {
		"The wild defends itself. Today it used me.",
		"Claws away. The wild has had its say.",
		"The wild spoke through me, and now it goes quiet again.",
	},
	["cls.druid.victory.007"] = {
		"Check the wounds, eat something green, keep moving. The wild rewards whoever recovers fastest.",
		"A quick mending, a drink of water, and on. Bears don't sit and brood.",
	},
	["cls.druid.victory.008"] = {
		"Ha! The beast in me enjoyed that more than I'll admit.",
		"Good fight. Something wild in me wants to howl. I'll hold it in.",
	},
	["cls.druid.victory.009"] = {
		"I thank the shape that carried me through. Odd, perhaps, but the bear never complains when I do.",
		"A word of thanks to the claws. They did the work; I only steered.",
	},
	["cls.druid.victory.010"] = {
		"plucks a burr from {g:his|her} sleeve and flicks it away, the fight already fading from {g:his|her} face.",
		"draws a long breath and lets it out slowly; calm closes over {g:him|her} like a pond after a stone.",
	},
	["cls.druid.buff.w02.01"] = {
		"A little of the wild's own stubbornness, passed along. Bark doesn't argue with a blade; it just outlasts it.",
		"Thorns, bark and a slow green patience. The wild lends them freely; it has plenty.",
	},
	["cls.druid.heal.w02.01"] = {
		"murmurs to the wound as one might to a frightened animal, and the flesh settles and knits.",
		"closes {g:his|her} eyes for a breath, and the healing spreads slow and green, like moss across a stone.",
	},
	["cls.druid.heal.w06.001"] = {
		"spreads {g:his|her} fingers over the hurt, and something like new leaves unfolding passes through the flesh.",
		"hums a low, wordless note, and the wound draws closed the way a flower shuts at evening.",
	},
	["cls.druid.heal.w06.002"] = {
		"That will keep working after I've stopped. Give it a little while.",
		"It's in you now, mending slowly. Like a spring under the moss.",
	},
	["cls.druid.heal.w06.003"] = {
		"The wild lends its strength to mending, but it keeps accounts. Spring is generous only because winter was strict.",
		"I borrow from the green each time. It's never refused me, which is exactly why I'm careful how often I ask.",
	},
	["cls.druid.heal.w06.004"] = {
		"Be still. Roots take hold faster in quiet ground.",
		"Don't fight it. Things heal best when they stop thrashing about.",
	},
	["cls.druid.heal.w06.005"] = {
		"Herbs, boiled down and bottled. Nature's work, if by someone else's hands.",
		"An alchemist's tea. The Circle would call it lazy; my wounds call it welcome.",
	},
	["cls.druid.heal.w06.006"] = {
		"For a few breaths everything around me goes quiet and green. I hold still, and everyone near is held with me.",
		"Tranquility. The name always seemed a joke to me, cast in the middle of the worst of it.",
	},
	["cls.druid.heal.w06.007"] = {
		"watches the hurt close with a gardener's patience, neither hurrying it nor looking away.",
		"waits, still as a heron, until the pain has drained away entirely.",
	},
	["cls.druid.attack.w07.001"] = {
		"Again. Like the woodpecker: the tree gives in eventually.",
		"One more. Patience gets through anything, given enough tries.",
		"And again. The slow way always gets there.",
	},
	["cls.druid.attack.w07.002"] = {
		"Spend only what the fight asks. The wild never pays more than the price.",
		"Easy. Don't waste strength showing off.",
		"Measured. Nothing in nature strikes harder than it has to.",
	},
	["cls.druid.attack.w07.003"] = {
		"presses the attack without hurry, each move growing out of the last like rings in a trunk.",
		"keeps at the foe with a wild creature's tireless thrift, nothing wasted between one move and the next.",
	},
	["cls.druid.attack.w07.004"] = {
		"Wear this a while. Moonlight that burns, and keeps on burning.",
		"A mark of silver. It won't wash off soon.",
	},
	["cls.druid.attack.w07.005"] = {
		"Going somewhere? The ground says otherwise.",
		"Roots round your feet. Now we can discuss this calmly.",
		"Don't move. The ground has you by the ankles now.",
	},
	["cls.druid.attack.w07.006"] = {
		"No spells in this shape. Only weight and edge.",
		"This shape doesn't bargain. It bites.",
		"Heavier than I look. Much heavier.",
	},
	["cls.druid.attack.w07.007"] = {
		"Slow to call down, hard to forget. Worth the wait.",
		"All that gathering, for one bright fall. Make it count.",
	},
	["cls.druid.attack.w07.008"] = {
		"That was nature's way of saying no.",
		"Sorry. Well. Mostly sorry.",
		"Consider that a polite request to leave.",
	},
	["cls.druid.attack.w07.009"] = {
		"Let the wind sort you out. It's had practice.",
		"Here comes the gale. Hold on to something.",
	},
	["cls.druid.attack.w07.010"] = {
		"There. Now you glow. Try hiding from that.",
		"Lit up like a lantern. Nowhere to hide now.",
	},
	["cls.druid.battle.w07.001"] = {
		"An oak needs a hundred winters to grow. I can spare you a minute.",
		"Trees outlast storms for a living. You're a very small storm.",
		"I learned patience from things that stand in one place for centuries. Rush me if you like.",
	},
	["cls.druid.battle.w07.002"] = {
		"Nothing personal. The cycle has simply decided one of us goes back to the soil.",
		"Neither of us is wicked. One of us is about to become food for the grass, that's all.",
		"No malice in this. Just the old sum: one stays standing, one goes to feed the soil.",
	},
	["cls.druid.battle.w07.003"] = {
		"Breathe. Feel for the ground. Then answer.",
		"Slow the heart first. Nothing in the wild hurries the strike that matters.",
		"Roots first. Everything else grows out of where I stand.",
	},
	["cls.druid.battle.w07.004"] = {
		"goes quiet in a way that has nothing to do with fear: the stillness of something that has already decided.",
		"lowers {g:his|her} weight and lets the noise of the world drain away until only the foe is left in it.",
		"watches the foe come on with an unhurried gaze, the calm of a thing that has outlived a good many storms.",
	},
	["cls.druid.battle.w07.005"] = {
		"I was counting mushrooms. You've ruined a perfectly quiet walk.",
		"I was listening to a beetle. It was more interesting than you, and better mannered.",
		"Must we? The moss and I were enjoying a lovely silence.",
	},
	["cls.druid.battle.w07.006"] = {
		"You've tipped the scale too far. I'm here to tip it back.",
		"Something has to restore the balance here. It seems to be me.",
		"Balance doesn't keep itself. Someone has to lean on the other side.",
	},
	["cls.druid.battle.w07.007"] = {
		"Every season ends. Yours is ending now.",
		"Winter comes for all things. I'm only a little early for you.",
		"Spring, summer, the long fall. You've reached the last of them.",
	},
	["cls.druid.battle.w07.008"] = {
		"A gardener cuts back without anger. Don't take it personally, this is pruning.",
		"Some branches have to go so the rest can breathe. Today the branch is you.",
		"The gardener doesn't hate the bramble. Out it comes all the same.",
	},
	["cls.druid.battle.w07.009"] = {
		"There's no hate in me. Hate fumbles.",
		"Rage burns out. What I have is patience, and that doesn't.",
	},
	["cls.druid.battle.w07.010"] = {
		"Remember: the mending is for after. And during. Mostly during, knowing me.",
		"Fight first, heal later. Or the other way round. Probably both at once.",
		"Try not to need healing this time. Ha. As if that has ever worked.",
	},
	["cls.druid.battle.w07.011"] = {
		"The elders say Cenarius taught the first druids to guard the green. The lesson reached me whole.",
		"Cenarius gave our order its first lessons, so the elders tell it. This is one of them.",
	},
	["cls.druid.battle.w07.012"] = {
		"I keep the promise every druid keeps: guard what grows. You're standing in the way of it.",
		"Guard what grows. Every druid swears it, one way or another. You've put your feet right on it.",
		"Each of us carries the same old promise: keep the green. You're trampling it.",
	},
	["cls.druid.battle.w07.013"] = {
		"Moss beats stone. It takes a while, but it always wins.",
		"Water wears through rock without ever raising its voice. I can be that patient.",
		"Roots split boulders one slow inch after another. I have inches to spare.",
	},
	["cls.druid.battle.w07.014"] = {
		"Under everything, the Dream holds the world the way it should be. I'd wager there's nothing like you in it.",
		"The Dream keeps a truer shape of every living thing, the old druids teach. I doubt you'd recognize yours.",
	},
	["cls.druid.battle.w07.015"] = {
		"Every creature knows the moment it's been cornered. Look around. This is that moment.",
		"Wild things know when they've run out of places to run. Have you noticed yet?",
		"Look around you. Nowhere left to run that I can't follow.",
	},
	["cls.druid.battle.w07.016"] = {
		"A forest fire clears the old wood so the new can grow. Think of me as a small, polite fire.",
		"Wildfire's cruel, but the meadow comes back greener. I'll try to be the meadow's sort of cruel.",
	},
	["cls.druid.battle.w07.017"] = {
		"The heron stands for an hour and strikes once. I've been standing a while.",
		"An owl doesn't chase. It waits, and then it doesn't miss.",
		"The snake lies under its stone for hours. Then it is very, very fast.",
	},
	["cls.druid.battle.w07.018"] = {
		"Go on, take its attention. I'll keep the rest of you breathing.",
		"Hit it hard. Whatever it hits back with, I can mend.",
		"Get stuck in. If anyone starts bleeding, shout, and the green will answer.",
	},
	["cls.druid.battle.w07.019"] = {
		"Tell me what this fight needs, mending or muscle. I can be either.",
		"Healing or hitting, you call it. I'll wear whichever shape the fight wants.",
	},
	["cls.druid.battle.w07.020"] = {
		"Whatever shape I'm wearing, it's the same will inside it. Keep hold of that.",
		"Fur or skin, the one steering doesn't change. Remember who's steering.",
	},
	["cls.druid.battle.w07.021"] = {
		"Easy. You're only doing what your kind does. So am I.",
		"I know what's making you so angry. This ground is yours too. I'm sorry, but I can't step back.",
		"There's no wickedness in you, only hunger. I wish that changed anything.",
	},
	["cls.druid.battle.w07.022"] = {
		"You were meant to go back to the soil. Something stopped you. I'll finish the job.",
		"A cycle broken halfway. Let me close it.",
		"Dead things belong in the earth, feeding what comes next. You've wandered off.",
	},
	["cls.druid.battle.w07.023"] = {
		"Nothing grows where your kind has walked. I'll see to it you walk no further.",
		"You poison the soil just by standing on it. Let's be quick.",
	},
	["cls.druid.battle.w07.024"] = {
		"Fire, stone or wind, it hardly matters: a piece of the world walking about on its own. Time to settle.",
		"You're a piece of the world out of place. Let me put you back.",
	},
	["cls.druid.battle.w07.025"] = {
		"Gears and smoke. Give the forest a few years and it'll have you rusted shut. I'll save it the wait.",
		"You don't breathe, you don't grow, and you leak oil on the moss. We're done talking.",
		"Iron and steam. The moss will come for you anyway; I'm only quicker.",
	},
	["cls.druid.battle.w07.026"] = {
		"Stronger than me. So is every oak, and ivy still brings them down.",
		"Too much strength to meet head on. Be the vine, then: slow, and everywhere.",
	},
	["cls.druid.battle.w07.027"] = {
		"You've had time to grow strong. The wild respects that. It'll still bring you down.",
		"All that bulk and all that pride. The tallest trees make the loudest fall.",
		"Old strength is still only strength. Patience is older.",
	},
	["cls.druid.battle.w07.028"] = {
		"draws the air in slowly, as if tasting the foe on it, and lets it out as a low sound.",
		"breathes in the foe's scent once, deep, and something wild settles behind {g:his|her} eyes.",
	},
	["cls.druid.battle.w07.029"] = {
		"shifts {g:his|her} footing once and goes perfectly still, as patient and as sure as a root in rock.",
		"squares up to the foe without a word and without hurry, like a tide coming in.",
	},
	["cls.druid.battle.w07.030"] = {
		"Every fight costs the wild something, whoever wins. Let's keep the bill small.",
		"Whoever falls here, the land loses a little. Let's be quick and not make it more.",
	},
	["cls.druid.battle.w07.031"] = {
		"Let's not drag this out. The wild hates waste, and so do I.",
		"Quick and clean. Nobody gains anything from a long fight.",
		"In and out, nothing wasted. That's how the wild does it.",
	},
	["cls.druid.battle.w07.032"] = {
		"I took up this path to tend living things. Some days tending means this.",
		"Druids heal. Druids defend. I'd like more days of the first kind.",
	},
	["cls.druid.battle.w07.033"] = {
		"Root and branch, beast and bloom: whatever lives here, I answer for it.",
		"Leaf, hide and stone stand with me. Come and test the whole of them.",
	},
	["cls.druid.battle.w07.034"] = {
		"Pace yourself. A fight is a season, not a single gust.",
		"Don't spend everything in the first breath. The wild never does.",
		"Hold something back. Strength spent early is strength I'll miss later.",
	},
	["cls.druid.battle.w07.035"] = {
		"You've been taking from this land without asking. Today the land asks for it back.",
		"Everything you've taken from the wild, it wants repaid. I'm here to collect.",
	},
	["cls.druid.battle.w07.036"] = {
		"I'd offer you peace, but you've already got that look.",
		"I considered reasoning with you. Briefly. Very briefly.",
		"We could each go our own way. No? Then let's get on with it.",
	},
	["cls.druid.battle.w07.037"] = {
		"gives the ground underfoot a brief glance, almost an apology, then turns to the fight.",
		"seems, for a heartbeat, to listen to the ground before the fight begins.",
	},
	["cls.druid.battle.w07.038"] = {
		"I've walked in Moonglade's quiet. Your noise doesn't frighten me.",
		"After the stillness of Moonglade, all this fuss sounds very small.",
	},
	["cls.druid.battle.w07.039"] = {
		"The elders made all of this look graceful. I'll settle for effective.",
		"Grace is for the old druids. Messy and alive will do for me.",
		"I'd love to have the serene poise of the old druids. Not today, apparently.",
	},
	["cls.druid.battle.w07.040"] = {
		"You're barely grown. Turn around and live a few more seasons.",
		"Still a sapling. There's time yet to run and grow old.",
	},
	["cls.druid.battle.w07.041"] = {
		"Whatever banner you fight under, the soil takes us all the same. Let's not hurry my turn.",
		"Your side, my side. The roots under us keep count of neither.",
	},
	["cls.druid.battle.w07.042"] = {
		"Hunger, fear, territory. Every fight in the wild comes down to one of those. Which one is this?",
		"What does it want? Food, ground or simply to live. Knowing which tells me how it fights.",
	},
	["cls.druid.battle.w07.043"] = {
		"Have it your way. The wild gave you every chance to leave.",
		"You had all the warning the wild gives: the hush, the scent, me. Too late now.",
	},
	["cls.druid.battle.w07.044"] = {
		"lets out a sound low in the chest, more warning than war cry.",
		"bares {g:his|her} teeth, briefly and without humor.",
	},
	["cls.druid.battle.w07.045"] = {
		"Fear is only the wild telling me to pay attention. I'm paying attention.",
		"A little afraid. Good. Every creature that lives long is.",
	},
	["cls.druid.buff.w07.001"] = {
		"The Mark on my own skin. A little thicker, a little steadier, a little more of everything.",
		"The Mark settles in like an extra layer of bark, invisible and stubborn.",
	},
	["cls.druid.buff.w07.002"] = {
		"Thorns on my own hide. Whatever wants a bite of me can pay for it.",
		"Prickly by choice. Let them learn the lesson the bramble teaches.",
		"There. Now I'm the hedge nobody should try to push through.",
	},
	["cls.druid.buff.w07.003"] = {
		"touches {g:his|her} own chest with two fingers, and for a heartbeat {g:his|her} skin takes on the faint sheen of new bark.",
		"murmurs a short phrase and draws a hand down one arm; a green shimmer follows the palm and fades.",
		"speaks a word to no one in particular, and something green and quiet settles over {g:his|her} shoulders like a cloak.",
	},
	["cls.druid.buff.w07.004"] = {
		"Before the road, the wild's own coat. I go nowhere without it, any more than a bear goes without fur.",
		"A druid dresses twice: once in leather, once in the green.",
		"Boots laced, the wild's gift laid on. Now the road can do its worst.",
	},
	["cls.druid.buff.w07.005"] = {
		"Blessed at home, so to speak. Not glamorous, but the wild doesn't care about glamour.",
		"Marked by my own hand. The wild doesn't mind who does the paperwork.",
	},
	["cls.druid.buff.w07.006"] = {
		"A rose doesn't apologize for its thorns. Neither will I.",
		"Thorns are just a plant saying no in a language everyone understands.",
		"The thistle has never once been eaten by surprise. I take its advice.",
	},
	["cls.druid.buff.w07.007"] = {
		"Something steady settles under my skin, like roots finding water.",
		"I feel it take: a slow, green firmness, the patience of old trees lent for a while.",
		"It sinks in and holds, quiet as a seed deciding to stay.",
	},
	["cls.druid.buff.w07.008"] = {
		"Wild, wrap me.",
		"Bark and briar, keep me.",
		"Green, stand around me.",
	},
	["cls.druid.buff.w07.009"] = {
		"Laid on again. I've done it so often my hands move before I think.",
		"Worn off again. These gifts never last as long as I'd like, but they cost little and they're mine.",
	},
	["cls.druid.buff.w07.010"] = {
		"Thorns up in the middle of it. Every blow they land on me now costs them something.",
		"Let it keep hitting me. Each strike comes back to it with a few thorns attached.",
		"Go on, swing. The brambles keep the tally.",
	},
	["cls.druid.buff.w07.011"] = {
		"traces a quick sign over {g:his|her} own heart, and for a moment the faint shape of a paw print glows on the skin and fades.",
		"lays a palm on {g:his|her} own brow, and a shimmer like light through leaves runs over {g:him|her}.",
	},
	["cls.druid.buff.w07.012"] = {
		"In the old tellings, the Mark was Cenarius's first gift to those who kept his groves. I wear it like a promise I haven't finished keeping.",
		"A gift from the Forest Lord to his keepers, the story goes. I try to deserve it on the days I renew it.",
	},
	["cls.druid.buff.w07.013"] = {
		"There's the Mark. A little more of everything: strength, wind, tough skin.",
		"The Mark of the Wild. You won't feel much, but you'll last longer.",
		"Marked. You'll shrug off a few things you'd otherwise have felt.",
	},
	["cls.druid.buff.w07.014"] = {
		"Thorns on you. Anything that hits you will regret the choice.",
		"Now you're a bramble. Let them try to grab you.",
		"Prickly, but on our side. Off you go.",
	},
	["cls.druid.buff.w07.015"] = {
		"A little of the wild goes with them now. I like knowing that, wherever they wander.",
		"Marked and sent off. A piece of the green walks beside them, even where I can't.",
	},
	["cls.druid.buff.w07.016"] = {
		"reaches out and brushes {target}'s shoulder, leaving a faint green shimmer that sinks into the skin.",
		"raises a hand toward {target} and speaks a single soft word; a shimmer like light through leaves settles and fades.",
	},
	["cls.druid.buff.w07.017"] = {
		"Don't scratch it. It's not that kind of mark.",
		"It won't show, I promise. The wild is discreet.",
		"No, it won't sprout leaves on you. Probably.",
	},
	["cls.druid.buff.w07.018"] = {
		"For the road ahead. The wild keeps an eye on its own.",
		"Take this along. Roads are long and the green is good company.",
		"Something for the journey. It weighs nothing and keeps a long while.",
	},
	["cls.druid.buff.w07.019"] = {
		"Thorns on someone else's skin. Whatever bites them will remember me, or at least my brambles.",
		"I give thorns away more gladly than I wear them. Watching them work on someone else is a quiet pleasure.",
	},
	["cls.druid.buff.w07.020"] = {
		"Carry the wild with you.",
		"The wild walks with you now.",
		"Go with the green at your side.",
	},
	["cls.druid.farewell.w07.001"] = {
		"Go well. Keep to the shade when you can, and leave the young trees be.",
		"Farewell. May whatever path you take be one the land is glad to carry.",
		"Safe roads. And if a forest ever feels watchful, be polite; it probably is.",
	},
	["cls.druid.greet.w07.001"] = {
		"Greetings. May the ground be kind under your feet.",
		"Well met. Walk softly, and you'll always find a welcome where I am.",
	},
	["cls.druid.greet.w07.002"] = {
		"Hello there. Forgive the leaves in my hair; I've been in conversation with a hedge.",
		"Greetings. Yes, that's moss on my boots. No, I won't apologize for it.",
	},
	["cls.druid.heal.w07.001"] = {
		"Mending my own hurt is odd work: I am both the hands and the wound, and the wound has the worse temper.",
		"Healing myself is the strangest kind of healing. I'm the one giving and the one complaining about it.",
		"Half of me does the mending, half of me does the wincing. They have never once agreed on the pace.",
	},
	["cls.druid.heal.w07.002"] = {
		"Nobody else was going to do it. Close up, you.",
		"No healer on hand but me. Lucky me, then.",
		"Self-service, as usual. Close up.",
	},
	["cls.druid.heal.w07.003"] = {
		"presses a palm flat against {g:his|her} own ribs, and the bruise beneath fades from purple to green to nothing, like a season passing in a breath.",
		"rests a hand over {g:his|her} own wound and waits; the torn edges creep together slowly, the way roots close around a stone.",
	},
	["cls.druid.heal.w07.004"] = {
		"Careless. I walked straight into that one. The body forgives faster than I do.",
		"My own fault, that cut. The flesh will forget it soon; I'll remember it longer, which is the point.",
	},
	["cls.druid.heal.w07.005"] = {
		"The old druids say a body is only borrowed soil. Mending it is asking the lender for a little more time.",
		"Flesh is soil on loan, the elders of the Circle teach. I'm only asking for the loan to run a while longer.",
		"Earth lent, earth owed, as the old druids put it. Today I ask for an extension, politely.",
	},
	["cls.druid.heal.w07.006"] = {
		"Patched like an old oak. It'll hold.",
		"Bark over the cut. That'll do for now.",
		"Sap seals the trunk; I seal the cut. Onward.",
	},
	["cls.druid.heal.w07.007"] = {
		"Every blow knocks the casting back a step. Patience. The spell is slower than whatever is hitting me, but it gets there.",
		"Hard to finish a long spell with something hammering at me. I start the words again, and again, like a seed pushing up through trodden earth.",
	},
	["cls.druid.heal.w07.008"] = {
		"Rejuvenation on my own skin feels like sap rising in spring, from the inside out. I keep walking and let it work.",
		"I set it going and forget it. By the time I think to check, the cut has already half closed.",
	},
	["cls.druid.heal.w07.009"] = {
		"Regrowth does it twice: a quick knit now, then a slower one underneath. The first for the fight, the second for afterward.",
		"The fast mend and the slow one in a single spell. Even the wild hedges its bets.",
	},
	["cls.druid.heal.w07.010"] = {
		"murmurs a long string of soft, unhurried words over {g:his|her} own wound, and green light gathers in the cupped palm before sinking in.",
		"draws a slow breath and lets the words of mending come at their own pace, a faint green glow settling over the hurt.",
	},
	["cls.druid.heal.w07.011"] = {
		"Mana's low, the bottle's full. Easy choice.",
		"I could spend my mana on this, or let the bottle do it. The bottle doesn't mind.",
		"One swallow, and the mana stays put for when it's really needed.",
	},
	["cls.druid.heal.w07.012"] = {
		"Bitter, thick, tastes of root and iron. Someone knew their herbs. The warmth goes straight to the wound.",
		"Whoever brewed this picked the leaves young; I can taste it. The ache is already loosening.",
	},
	["cls.druid.heal.w07.013"] = {
		"uncorks a small flask with {g:his|her} teeth, sniffs it with a herbalist's frown, and drinks it down anyway.",
		"knocks back a red potion in one swallow and wipes {g:his|her} mouth, already looking for the next thing to do.",
	},
	["cls.druid.heal.w07.014"] = {
		"A warlock's stone, warm in the hand. I don't ask what went into it. It works, and the wound closes.",
		"I'd rather not know how a healthstone is made. I'm grateful for it all the same.",
	},
	["cls.druid.heal.w07.015"] = {
		"A stone that heals. The forest never thought of that one. I'll take it.",
		"Not grown, not brewed. Made, by someone with stranger habits than mine. I'll keep it.",
	},
	["cls.druid.heal.w07.016"] = {
		"No time for words and green light. Uncork, drink, keep fighting.",
		"The spell would take too long with this thing on me. The flask is quicker.",
		"Mana for later, potion for now. Drink and get back to it.",
	},
	["cls.druid.heal.w07.017"] = {
		"Mana poured into my own hide now is mana I won't have for the next fight. Worth it. Probably.",
		"I measure what's left in me against what's still ahead. Today the wound wins the argument.",
		"A druid's mana is a single well, and I'm drawing from it for my own scrapes. Sparingly, then.",
	},
	["cls.druid.heal.w07.018"] = {
		"I let the bear go to mend. It always leaves reluctantly, and the hurt it was hiding arrives all at once.",
		"Out of the fur, into the hands. The pain the bear shrugged off is mine now, and so is the healing.",
	},
	["cls.druid.heal.w07.019"] = {
		"Green, come back to me.",
		"Root and leaf, close this.",
		"Grow over, wound. Like moss on a fallen log.",
	},
	["cls.druid.heal.w07.020"] = {
		"I kill and I mend with the same hands, sometimes in the same hour. The Circle calls it balance. Some days it just feels like work.",
		"Tooth and herb, wound and mending. A druid keeps both in the same pocket, and learns not to mix them up.",
	},
	["cls.druid.heal.w07.021"] = {
		"flexes the mended arm slowly, testing it the way one tests a branch before putting any weight on it.",
		"rolls {g:his|her} shoulder twice, listening to it the way a woodsman listens to a creaking bough.",
	},
	["cls.druid.heal.w07.022"] = {
		"If the Dream truly holds the first shape of every living thing, as the Circle teaches, then somewhere there's a version of me without this cut. I'm only borrowing its outline.",
		"The Circle teaches that the Dream remembers every creature whole. When I mend myself, I like to think I'm copying from that memory.",
	},
	["cls.druid.heal.w07.023"] = {
		"Thorns have done worse to me. Not many, but some.",
		"I've had worse from a bramble patch. Well. Nearly.",
		"A briar would be ashamed of a scratch this shallow. Almost.",
	},
	["cls.druid.heal.w07.024"] = {
		"Tranquility, cast for no one but me. It feels like setting a feast for one, but the wound doesn't complain.",
		"All that quiet green, poured out over me and my one sorry wound. Wasteful, perhaps. It works.",
	},
	["cls.druid.heal.w07.025"] = {
		"Tranquility asks me to stand still and keep the words going, whatever comes. The hardest part is not flinching.",
		"Breath after breath with my feet rooted, while the green pours out of me. A tree doesn't run either.",
	},
	["cls.druid.heal.w07.026"] = {
		"stands rooted and chanting, and a soft green stillness spreads outward over everyone close by.",
		"plants {g:his|her} feet and lifts {g:his|her} hands, and for a few breaths the air around the whole group seems to put out leaves.",
	},
	["cls.druid.heal.w07.027"] = {
		"Fight's over. Now the slow part: sit, breathe, let the green do its patient work.",
		"Nothing chasing me now. I can take the long spell, the thorough one, and do this properly.",
	},
	["cls.druid.heal.w07.028"] = {
		"A wolf licks its wounds and moves on. I have better tools, and I still envy how little fuss it makes.",
		"Wounded animals hide, heal and say nothing about it. I'm trying to learn the saying-nothing part.",
		"No beast in the wild ever made a speech about a cut. I keep that in mind, and keep quiet.",
	},
	["cls.druid.heal.w07.029"] = {
		"Even a gardener gets pricked. The trick is tending yourself before you wilt.",
		"Every gardener gets scratched eventually. First tend the hands, then the hedge.",
	},
	["cls.druid.heal.w07.030"] = {
		"A healer who bleeds out is just a well-informed corpse. Not today.",
		"Dying with a heal unspent would be embarrassing. Spending it now.",
	},
	["cls.druid.heal.w07.031"] = {
		"The first mending every druid learns is also the slowest. I've grown fond of the slowness; it makes me hold still and pay attention.",
		"The oldest spell I know, and still the one I trust most. Long words, a big mend, no shortcuts.",
	},
	["cls.druid.heal.w07.032"] = {
		"Small mercies, one after another. Rejuvenation never hurries, and neither does a forest.",
		"Not one great mend but a handful of little ones, each arriving on time. I like spells with manners.",
	},
	["cls.druid.heal.w07.033"] = {
		"steps back just long enough to murmur a few words over {g:his|her} own wound, then steps in again.",
		"breaks off for a heartbeat, a hand pressed to {g:his|her} side and green light leaking between the fingers, before turning back to the fight.",
	},
	["cls.druid.heal.w07.034"] = {
		"Too close. The roots were already reaching up for me.",
		"Closer than I like. I could feel the soil getting ready.",
	},
	["cls.druid.heal.w07.035"] = {
		"The first thing an old druid ever told me about healing: the hands that mend others are no use if they're shaking. Mend your own first.",
		"Mend the healer first, say the old druids, or soon there's no one left to mend anyone.",
	},
	["cls.druid.heal.w07.036"] = {
		"The skin closes the way grass closes over a trodden path: not all at once, but without ever doubting it will.",
		"Grass forgets a footprint in a few days. My skin is faster, with a little help.",
		"A trampled meadow stands up blade by blade. So does this, only quicker.",
	},
	["cls.druid.heal.w07.037"] = {
		"Mana well spent, mostly on my own clumsiness.",
		"And that's what my pride costs, in healing.",
		"There goes a mend I'd hoped to save for someone else.",
	},
	["cls.druid.heal.w07.038"] = {
		"Closed. Something wild in me is already pulling at the leash, eager to get back in.",
		"The wound's shut, and the restless part of me wants back into the fray before I've finished the thought.",
	},
	["cls.druid.heal.w07.039"] = {
		"It was Cenarius who first taught mending to the druids, or so the Circle tells it. I wonder if he ever had to do it in such a hurry.",
		"The Circle says the first druids learned this from Cenarius himself. I hope he was more patient with his pupils than I am with my own wounds.",
	},
	["cls.druid.heal.w07.040"] = {
		"wipes the blood away with a sleeve and looks over the fresh, pink skin beneath, satisfied.",
		"scrubs the dried blood off with the heel of {g:his|her} hand and nods at the clean skin underneath.",
	},
	["cls.druid.heal.w07.041"] = {
		"An oak takes years to grow bark over a lightning scar. I get a few breaths. I try not to take it for granted.",
		"Trees heal so slowly that people think they don't. I get to do it in moments, and it still feels like a borrowed gift.",
	},
	["cls.druid.heal.w07.042"] = {
		"Knit, like a nest woven twig by twig.",
		"Back together, like a nest after the wind.",
	},
	["cls.druid.heal.w07.043"] = {
		"I don't make the healing. I just hold the door open and let it through, and try not to stand in its way.",
		"The green does the work. My part is to ask nicely and keep my hands steady.",
		"Whatever mends me isn't mine. I only know the way to ask for it.",
	},
	["cls.druid.heal.w07.044"] = {
		"Pain is the body speaking plainly. I listened. Now it can stop shouting.",
		"The hurt had made its point. I took the lesson and sent the pain away.",
		"Message received, wound. You can go now.",
	},
	["cls.druid.heal.w07.045"] = {
		"heals {g:himself|herself} with a few soft words, and for a moment the air around {g:him|her} smells of turned earth and new leaves.",
		"closes the wound with a murmur, leaving behind a brief scent of crushed grass and damp bark.",
	},
	["cls.druid.heal.w07.046"] = {
		"Regrowth costs more than it seems worth, until the slow part keeps knitting long after I've stopped thinking about it.",
		"Pricey, Regrowth. But it keeps paying out after I've forgotten I cast it.",
	},
	["cls.druid.heal.w07.047"] = {
		"A cat would hide under a bush and lick this for a day. I have a spell and no bush. Fair trade.",
		"Any beast of the field would just limp off and hope. I get to fix it. The small advantage of having hands.",
	},
	["cls.druid.heal.w07.048"] = {
		"Healing myself first isn't selfishness. If I fall, nobody here gets mended at all.",
		"The others need me upright more than they need me brave. So: me first, this once.",
	},
	["cls.druid.heal.w07.049"] = {
		"New skin. Well, as new as last spring.",
		"Back to green. Mostly.",
		"Fresh as a new leaf, and about as tough. It'll do.",
	},
	["cls.druid.heal.w07.050"] = {
		"The old druids say Malfurion taught that a healer should feel a wound fully before closing it. I felt this one. That's enough.",
		"Feel the wound before you close it, the old teaching goes, so it isn't wasted. I've felt it. Plenty.",
	},
	["cls.druid.heal.w07.051"] = {
		"inspects the newly closed cut, frowns at the faint scar left behind, and decides to call it character.",
		"eyes the thin new scar and shrugs, apparently filing it under lessons learned.",
	},
	["cls.druid.heal.w07.052"] = {
		"Life wants to go on. It always has. All a druid really does is clear the path for it.",
		"Underneath everything, the living thing wants to live. I just stop arguing with it.",
		"Nothing alive needs to be taught to mend. It needs to be allowed. That's the whole secret, and it isn't one.",
	},
	["cls.druid.heal.w07.053"] = {
		"The part of me that runs on four legs says ignore it and keep going. The part with hands knows better.",
		"Instinct says bite through the pain. Sense says stop and mend. Sense wins, barely.",
	},
	["cls.druid.heal.w07.054"] = {
		"Spring, here. Just a little of you.",
		"Come, green. Only as much as I need.",
	},
	["cls.druid.heal.w07.055"] = {
		"Quick, before anything else finds me like this.",
		"Mend fast. Wounded creatures draw attention, and I'd rather not be the slowest deer in the meadow.",
	},
	["cls.druid.heal.w07.056"] = {
		"Breathe with me. Slow. The green follows the breath.",
		"In, and out. Let it settle where it's needed.",
		"Easy breaths. The mending rides on them.",
	},
	["cls.druid.heal.w07.057"] = {
		"There you are, {target}. Patched and green.",
		"{target}, that should hold. Don't test it too hard.",
		"Mended, {target}. Try to keep it that way for an hour.",
	},
	["cls.druid.heal.w07.058"] = {
		"You bleed like a felled birch. Stop that.",
		"That's a lot of red for one person. Let's keep the rest inside.",
		"Sap belongs in trees and blood belongs in you. Hold still.",
	},
	["cls.druid.heal.w07.059"] = {
		"Watching someone else's wound close is better than watching my own. I get to see the surprise on their face.",
		"I never tire of the moment the pain leaves someone's eyes. It's the closest thing to spring I can carry in my hands.",
	},
	["cls.druid.heal.w07.060"] = {
		"stretches a hand toward {target}, and a soft green glow drifts across the gap like pollen on a breeze.",
		"turns toward {target} and speaks a few low words, and the hurt there begins to close like a leaf curling shut.",
		"sends a thread of green light toward {target}, steady and unhurried, the way a stream finds its bed.",
	},
	["cls.druid.heal.w07.061"] = {
		"Rejuvenation's on you. Little mends, one after another, for a while yet.",
		"That's a slow mend, {target}. You'll feel it come in waves.",
	},
	["cls.druid.heal.w07.062"] = {
		"Regrowth. The quick part's done; the rest grows in on its own.",
		"Some now, more later. That's how Regrowth works, {target}.",
	},
	["cls.druid.heal.w07.063"] = {
		"Keep at it. I've got your back, and your wounds.",
		"Don't look back, just fight. I'm mending as fast as you're bleeding.",
		"Eyes front. Leave the hurting part to me.",
	},
	["cls.druid.heal.w07.064"] = {
		"Watch them, not the enemy. The enemy is someone else's problem until somebody drops.",
		"My eyes stay on the others. The wild part of me can sulk about missing the fight.",
	},
	["cls.druid.heal.w07.065"] = {
		"Easy now. Pain is loud, but it doesn't get the last word.",
		"Shh. Let it go quiet. That's all mending is.",
		"Let the hurt talk itself out. Then it leaves.",
	},
	["cls.druid.heal.w07.066"] = {
		"Root to branch, mend this one.",
		"Earth beneath, leaf above, close this wound.",
		"From the deep roots up: heal.",
	},
	["cls.druid.heal.w07.067"] = {
		"Next time, try ducking. Trees can't, and look what happens to them.",
		"Duck next time. Even saplings bend when the wind comes.",
		"A willow bends and keeps its branches. Worth considering, next time.",
	},
	["cls.druid.heal.w07.068"] = {
		"I don't know this one's name, and the green doesn't ask. It never does.",
		"Known or unknown, the mending is the same. The wild never learned to play favorites.",
	},
	["cls.druid.heal.w07.069"] = {
		"keeps one eye on the fight and one on {target}, and the healing arrives just before the next blow does.",
		"turns from the foe long enough to send a quick mend toward {target}, then back again.",
	},
	["cls.druid.heal.w07.070"] = {
		"Stop wriggling. You're not a fish and I'm not done.",
		"Would you mind not moving? Mending a moving target is twice the work.",
		"Squirm all you like, but the spell lands where it lands.",
	},
	["cls.druid.heal.w07.071"] = {
		"Sit a moment. Rested flesh takes mending better.",
		"Take a breath before we move on. I want this one to set properly.",
		"No hurry now. Let it close slowly and it'll close for good.",
	},
	["cls.druid.heal.w07.072"] = {
		"Mana poured into someone else's wound never feels wasted, even when it's the last of it.",
		"I could keep this for myself. I won't. That's the whole bargain of being the one who mends.",
	},
	["cls.druid.heal.w07.073"] = {
		"Cenarius taught the first druids to mend what the wild had torn, or so the Circle says. Today that's you.",
		"The oldest gift of the Circle, they say. Lucky you, getting it for free.",
	},
	["cls.druid.heal.w07.074"] = {
		"watches {target} closely as the green light sinks in, the way one watches a seedling just planted out.",
		"studies {target} with a healer's narrowed eyes until the hurt has plainly eased.",
	},
	["cls.druid.heal.w07.075"] = {
		"Better? Good. The forest sends its regards.",
		"There. Compliments of every oak I've ever sat under.",
		"All better. Thank a tree when you pass one.",
	},
	["cls.druid.heal.w07.076"] = {
		"Hold on. The big mend takes a few breaths to gather.",
		"Give me a moment. The slow spell is the strong one.",
	},
	["cls.druid.heal.w07.077"] = {
		"I'll close this, and back they'll go into the next fight. That's the job. I've made peace with it, mostly.",
		"Mend, watch them charge off, mend again. A druid learns patience from trees and from people like this one.",
	},
	["cls.druid.heal.w07.078"] = {
		"Easy. The worst of it is leaving.",
		"Feel that? The pain packing its bags.",
		"There it goes. The hurt's on its way out.",
	},
	["cls.druid.heal.w07.079"] = {
		"lifts both hands toward {target} as if offering water, and the green light spills over.",
		"cups {g:his|her} hands and opens them toward {target}, and something like warm spring air passes between them.",
	},
	["cls.druid.heal.w07.080"] = {
		"No need to thank me. Plant something sometime.",
		"Thank the wild, not me. Better yet, don't tread on any mushrooms along the way.",
		"If you want to pay me back, leave a sapling standing somewhere.",
	},
	["cls.druid.heal.w07.081"] = {
		"Yes, I was a bear a moment ago. Hands are better for this. Hold still.",
		"Fur off, hands out. Let me see that wound.",
	},
	["cls.druid.heal.w07.082"] = {
		"Go. Your back is covered, and the whole forest is behind me.",
		"Back in there. Every root in the land is on your side now.",
	},
	["cls.druid.heal.w07.083"] = {
		"murmurs the old words of mending, eyes never leaving the wounded one, voice as steady as falling water.",
		"speaks quietly and without pause until the wound across from {g:him|her} has closed.",
	},
	["cls.druid.heal.w07.084"] = {
		"You'll have a scar. Wear it like bark: proof you outlasted something.",
		"That'll leave a mark. Trees carry theirs for centuries and nobody calls them ugly.",
	},
	["cls.druid.heal.w07.085"] = {
		"One Rejuvenation laid on and left to tick. Now I can look elsewhere for a few breaths.",
		"Set it going on them and turn away. The slow mends are the ones that let a healer think.",
	},
	["cls.druid.heal.w07.086"] = {
		"Rest your weight on the earth a moment, {target}. It has carried heavier things than you.",
		"Lean on the ground, {target}. It has never once dropped anything.",
	},
	["cls.druid.heal.w07.087"] = {
		"Let me see. Hm. I've seen worse on a badger, and the badger complained less.",
		"Boars take worse than this and don't make half the noise.",
	},
	["cls.druid.heal.w07.088"] = {
		"kneels beside {target} and works without hurry, the way one tends a bed of seedlings.",
		"settles beside {target} and takes {g:his|her} time, unhurried as moss.",
	},
	["cls.druid.jest.w07.001"] = {
		"How many druids does it take to plant a tree? One, and three seasons of patience to see whether it worked.",
		"Why don't druids play hide and seek? The trees always tell.",
	},
	["cls.druid.levelup.w07.001"] = {
		"The green in me runs a little deeper now. Spells that used to take my whole breath now ask for half of it.",
		"My roots have reached a little further down. I can feel it in how steadily I stand.",
	},
	["cls.druid.levelup.w07.002"] = {
		"draws a deep breath, and for a moment the air around {g:him|her} seems to smell faintly of new leaves.",
		"stands very still, fingers spread, as if feeling sap rise along {g:his|her} arms.",
	},
	["cls.druid.levelup.w07.003"] = {
		"Stronger. The wild has been patient with me; it seems to be paying off.",
		"A little more of the wild answers when I call now. Good. It's been a long apprenticeship.",
	},
	["cls.druid.lowhp.w07.001"] = {
		"The trunk's split. The roots haven't noticed. Neither will I.",
		"Split down the middle and the roots still hold. That's how the old trees do it.",
	},
	["cls.druid.lowhp.w07.002"] = {
		"If I'm in a shape, shed it. If I'm not, start mending. Now.",
		"Bear, cat or bare skin: whichever it is, it's time to mend.",
	},
	["cls.druid.lowhp.w07.003"] = {
		"I always meant to return to the soil eventually. I meant much, much later.",
		"The worms can wait. They're famously patient.",
		"If this is my last fight, the soil is getting a very cross gift.",
	},
	["cls.druid.lowhp.w07.004"] = {
		"sways, steadies, and plants {g:himself|herself} again with a ragged breath, like a tree refusing the wind.",
		"staggers half a step, catches {g:himself|herself}, and the breath comes hard and harsh.",
	},
	["cls.druid.lowhp.w07.005"] = {
		"So this is how the deer feels near the end. I don't need to learn the rest.",
		"Cornered and bleeding. I know this from the other side. I don't like this side.",
		"Wolves pick off the ones that stumble. Stop stumbling.",
	},
	["cls.druid.lowhp.w07.006"] = {
		"A wounded animal is the most dangerous kind. You'd better hope you knew that.",
		"Hurt me, have you? Now you'll see why hunters fear the wounded ones.",
		"Cornered, bleeding and still here. That's the worst version of me to fight.",
	},
	["cls.druid.lowhp.w07.007"] = {
		"I'm the one who's meant to do the mending. Somebody mend me.",
		"I patch up the rest of you. Who patches me? Anyone? Quickly?",
	},
	["cls.druid.lowhp.w07.008"] = {
		"Pain is only the body talking. Let it talk. I'm listening to the fight.",
		"It hurts. Noted. Now back to the part that matters.",
		"Later I'll feel all of this. Not now.",
	},
	["cls.druid.lowhp.w07.009"] = {
		"Green beneath me, hold me up a little longer.",
		"Breathe in the green, breathe out the hurt. Again.",
		"Sap and root, lend me one more breath.",
	},
	["cls.druid.lowhp.w07.010"] = {
		"Moonglade can do without one more name to mourn. Not today.",
		"The Circle loses enough of us. It won't be losing me here.",
	},
	["cls.druid.lowhp.w07.011"] = {
		"The soil's been patient with me all my life. It can be patient a little longer.",
		"Not yet. I'm not done being a living thing.",
		"One more season. I'm only asking for one more season.",
	},
	["cls.druid.lowhp.w07.012"] = {
		"bleeds and does not give ground, eyes gone flat and bright as a cornered creature's.",
		"draws in on {g:himself|herself}, hurt and all the more dangerous for it, as wild things are.",
	},
	["cls.druid.lowhp.w07.013"] = {
		"Bit of a scratch. Well, several. All right, rather a lot.",
		"Brambles have done worse to me. They haven't, actually, but it sounded brave.",
		"Nothing serious. Most of me is still attached.",
	},
	["cls.druid.lowhp.w07.014"] = {
		"You're stronger. I'm more stubborn. We'll see which runs out first.",
		"Strong, aren't you. Patience doesn't care.",
		"More strength than me, granted. You'll still have to finish it, and I won't make that easy.",
	},
	["cls.druid.lowhp.w07.015"] = {
		"No one's coming. Whatever mending happens, I do it.",
		"Alone with this. Fine. The wild raises its young to cope.",
	},
	["cls.druid.lowhp.w07.016"] = {
		"Winter takes the leaves, never the root. Try again.",
		"You've stripped the leaves. The rest of me is wintering, not dying.",
		"Bare branches. Not dead wood. There's a difference.",
	},
	["cls.druid.lowhp.w07.017"] = {
		"Stay up. Too many things still growing that need tending.",
		"Not here. There's still too much left to look after.",
	},
	["cls.druid.muse.w07.001"] = {
		"An oak spends a hundred years becoming what the acorn already meant. I try not to hurry anything that hasn't asked me to.",
		"Trees never rush the part that matters. Whatever I'm growing into, I suspect it works the same way.",
		"The slowest things in the forest are the ones still standing after everything fast has gone.",
	},
	["cls.druid.muse.w07.002"] = {
		"A fallen trunk feeds more life lying down than it ever did standing. I find that a comfort, on the days I think about my own end.",
		"Moss, beetles, mushrooms: a dead tree goes on feeding the wood for years. Ending is not the same as stopping.",
	},
	["cls.druid.muse.w07.003"] = {
		"People ask where my boots go when I become a bear. I've stopped answering, mostly because I don't know either.",
		"Every shape gives me back with my pack still on and my boots still laced. I've decided not to ask how. The wild dislikes questions about its tailoring.",
	},
	["cls.druid.muse.w07.004"] = {
		"Balance isn't standing still. It's a wading bird on one leg in a current: a hundred small corrections no one sees.",
		"People picture balance as calm. It's more like crossing fast water on a fallen log: you're never done adjusting.",
		"Nothing in the wild is ever balanced for long. It tips, and catches itself, and tips the other way. That catching is the whole art.",
	},
	["cls.druid.muse.w07.005"] = {
		"Wherever I stand, Moonglade is one spell away. No road is quite so long with a door like that in my pocket.",
		"I could be in Moonglade before this thought finishes. Most days it's enough to know it, and I stay where I'm needed.",
		"Every druid carries the same way out, folded small. I rarely use it. Knowing it's there makes the long roads lighter.",
	},
	["cls.druid.muse.w07.006"] = {
		"In Moonglade nobody asks where you've come from. They ask what you've been listening to.",
		"The first question in Moonglade is never your name. It's what the land has been telling you lately, and they wait for a real answer.",
	},
	["cls.druid.muse.w07.007"] = {
		"The Cenarion Circle has no walls and no throne. It's a promise made by a great many stubborn people to keep showing up.",
		"What holds the Cenarion Circle together isn't rank. It's the shared habit of kneeling down to look at things closely.",
		"No banner, no capital, no king. The Cenarion Circle is held together by druids who simply refuse to stop caring.",
	},
	["cls.druid.muse.w07.008"] = {
		"The old druids say some of our eldest sleep for years at a stretch, walking the Dream. I can't decide whether that's the greatest devotion or the longest nap.",
		"Some druids, the elders say, lie asleep for whole years while they wander the Dream. I hope someone opens a window for them now and then.",
	},
	["cls.druid.muse.w07.009"] = {
		"Lately the elders speak of the Dream in lower voices. Something has crept into it, they say, and they won't name it aloud.",
		"There's talk in the Cenarion Circle that the Dream is not as green as it was. Nobody says more, which is how I know it's true.",
	},
	["cls.druid.muse.w07.010"] = {
		"The old druids say the one who founded us is still out there, asleep and listening. I try to do the work as if he might check it.",
		"Malfurion founded us, the elders say, and then went where we can't follow. Teachers who vanish leave the most careful students.",
	},
	["cls.druid.muse.w07.011"] = {
		"The first of us learned from Cenarius himself, so the stories go. Every druid since has been learning from someone who learned from him.",
		"Teacher to teacher to teacher, back to the forest lord. The lesson has passed through so many hands, and it still fits in one breath: listen first.",
	},
	["cls.druid.muse.w07.012"] = {
		"The bear's hunger stays with me a while after I shed it. I've learned not to go to market straight after a fight.",
		"Coming out of the bear, I always want honey and a long sleep. I allow myself one of the two.",
		"The bear leaves, but its appetite lingers like a guest who missed the hint. Whole loaves have vanished that way.",
	},
	["cls.druid.muse.w07.013"] = {
		"Under water, in the seal's shape, sound comes from everywhere at once. On land afterward, the world feels oddly lopsided.",
		"The seal never worries about breath. Every time I let it go, my lungs remember all at once that they have a job.",
	},
	["cls.druid.muse.w07.014"] = {
		"The cat notices everything and cares about almost none of it. A useful teacher, if a rude one.",
		"In the cat's shape I see three things at once: what moves, what hides, and what's about to make a mistake.",
		"The cat taught me to sit through a whole commotion without blinking, then act on the one detail that mattered.",
	},
	["cls.druid.muse.w07.015"] = {
		"Prowling teaches me how much noise I make the rest of the time. Two legs are clumsy things.",
		"On soft pads, the forest floor turns into a map of what not to step on. In boots, I trample the whole page.",
	},
	["cls.druid.muse.w07.016"] = {
		"At full speed, on four legs, I stop being a visitor in the land and become something it's used to seeing.",
		"Running in the swift shape, I don't cross the land so much as join it for a while.",
	},
	["cls.druid.muse.w07.017"] = {
		"Some seeds only open after a fire. I remind myself of that when a season goes badly.",
		"The cones that need flames before they'll open have it right: sometimes the worst heat is the only key.",
		"A burned slope is green again before anyone expects it. The wild never once asked permission to begin over.",
	},
	["cls.druid.muse.w07.018"] = {
		"Rot is the forest's generosity. Everything it ever had, given to the soil, nothing held back.",
		"People wrinkle their noses at a heap of dead leaves. I see a feast laid out for next spring.",
	},
	["cls.druid.muse.w07.019"] = {
		"When my time comes, I'd like to be laid somewhere a tree can find me. It seems the least I can do, after all the leaning on them.",
		"Bury me without a box. I've borrowed from the soil all my life; it should get the chance to collect.",
	},
	["cls.druid.muse.w07.020"] = {
		"The forest would carry on perfectly well without me. Tending it isn't a favor I do it; it's a privilege it allows.",
		"I'm not the forest's guardian. I'm one of its guests, who happens to sweep the floor.",
		"The wild doesn't need me. It lets me help, which is a different thing, and a kinder one.",
	},
	["cls.druid.muse.w07.021"] = {
		"Every herb I know, I learned twice: once for what it heals, once for what it does if you get the dose wrong.",
		"The humblest weeds by a road have kept more people alive than any blade. Nobody sings about them.",
	},
	["cls.druid.muse.w07.022"] = {
		"Half a druid's work is deciding not to act. The other half is living with the times that was the wrong choice.",
		"Sometimes the balance asks me to let the wolf eat. I do. I don't have to like it.",
		"The hardest thing I've learned is to stand back while something suffers, because stepping in would cost the wild more.",
	},
	["cls.druid.muse.w07.023"] = {
		"I feel the turn of a season in my joints before I see it in the leaves. The wild has written itself into me.",
		"Long before the first leaf yellows, something in me starts slowing down, getting ready. I've stopped arguing with it.",
	},
	["cls.druid.muse.w07.024"] = {
		"An owl can sit an hour on one branch and miss nothing. I've tried. I miss a great deal, and my leg falls asleep.",
		"Hawks hang on the air for as long as it takes. I last until my stomach starts negotiating.",
	},
	["cls.druid.muse.w07.025"] = {
		"Leather and wood, nothing that clanks. The wild hears metal coming a mile off and decides it has somewhere else to be.",
		"Soft leather, a plain staff. Everything I carry could rot into the ground one day, and that pleases me.",
	},
	["cls.druid.muse.w07.026"] = {
		"Cities are forests of a kind, only everything in them is in a hurry, and nothing is allowed to rot in peace.",
		"In a city I count the trees the way a sailor counts stars: to know I haven't drifted too far.",
	},
	["cls.druid.muse.w07.027"] = {
		"Calling roots out of the ground is borrowing. They go back down tired, and I owe them a quiet season.",
		"Roots will grip whatever I ask them to. That's exactly why I'm careful what I ask.",
	},
	["cls.druid.muse.w07.028"] = {
		"Putting a beast to sleep is a mercy and a trick at once. I'm never sure which one it remembers when it wakes.",
		"A beast lulled to sleep dreams of something. I hope it's grass, and not me.",
	},
	["cls.druid.muse.w07.029"] = {
		"Calming a frightened animal takes the same voice as calming a frightened person. People just take longer to admit it worked.",
		"Soothing a beast is mostly being less frightening than whatever frightened it. Most days I manage.",
	},
	["cls.druid.muse.w07.030"] = {
		"Strength hoarded goes stale like still water. Passing mine to someone who has run dry is the most natural thing I know.",
		"The wild never meant its strength to pool in one place. When I pass mine to someone else, it's only water finding its way downhill.",
	},
	["cls.druid.muse.w07.031"] = {
		"Under the Barrens, the elders say, druids once tried to dream a dry land green and woke as something else. I measure every ambition of mine against them.",
		"The elders tell of druids who wanted to mend too much at once, and were swallowed by their own dreaming. I keep my hopes the size of a garden.",
	},
	["cls.druid.muse.w07.032"] = {
		"The elders speak of Felwood the way healers speak of plague: quietly, and with their hands busy.",
		"Felwood, they say, was green once, all the way down to the roots. I think of it whenever I'm tempted to call a wound too deep to tend.",
	},
	["cls.druid.muse.w07.033"] = {
		"The green dragons guard the Dream, the stories say. I like to think they'd know a druid in a crowd. More likely we all just smell of moss to them.",
		"Somewhere above all of us, the stories say, green dragons keep watch over the Dream. I hope they're kinder to sleepers than the stories make them sound.",
	},
	["cls.druid.muse.w07.034"] = {
		"Since I took this path, my dreams have grown greener and quieter. I can't tell whether that's the Dream or just honest tiredness.",
		"Some mornings I wake with the smell of a forest I've never walked in. The elders only smile when I mention it.",
	},
	["cls.druid.muse.w07.035"] = {
		"Each shape I learn takes a small piece of my old certainty about where I end. I miss it less than I expected.",
		"With every new shape, the line between me and the beast gets a little blurrier. Somehow I feel more like myself, not less.",
	},
	["cls.druid.muse.w07.036"] = {
		"The bear isn't angry, whatever people think. It has simply run out of patience.",
		"People think the bear is rage. It isn't. It's weight, put exactly where it's needed.",
		"There's no fury in the bear, only certainty. It decided long ago what it would and wouldn't put up with.",
	},
	["cls.druid.muse.w07.037"] = {
		"Mushrooms are the forest's quiet bargain: they eat what died, feed what lives, and ask for nothing but shade.",
		"In every wood, mushrooms are quietly taking apart last year's leaves and expecting no thanks. The best workers in the wild have no faces.",
	},
	["cls.druid.muse.w07.038"] = {
		"The Cenarion Circle keeps a hold at the edge of Silithus, the elders say, where the sand is trying to eat everything green. Someone has to sit at that edge and say no.",
		"Out in Silithus, I'm told, druids of the Cenarion Circle hold a line against the desert itself. It sounds hopeless. It's also exactly what we're for.",
	},
	["cls.druid.muse.w07.039"] = {
		"I'm rarely lonely out here. Being among things that don't talk is a different matter entirely.",
		"People call it solitude when I go a week without speaking. The forest was chattering the whole time; I simply had nothing to add.",
	},
	["cls.druid.muse.w07.040"] = {
		"When I find a grove cut for no reason, the bear in me wakes before I've decided anything. I let it pace. I don't always let it out.",
		"Careless axes make my hands itch for claws. Most days I've learned to breathe until the itch passes.",
	},
	["cls.druid.muse.w07.041"] = {
		"Water never fights a stone. It just keeps going, and in a few thousand years the stone has changed its mind.",
		"A stream wins every argument with a rock eventually. It simply never stops making its point.",
	},
	["cls.druid.muse.w07.042"] = {
		"Different peoples learned this craft from the same teacher, the stories say, and none of them got the lesson wrong. That ought to mean more than it does.",
		"Hoof or bare foot, the same teacher showed us the way, so the elders say. The forest never cared which of us was listening.",
	},
	["cls.druid.muse.w07.043"] = {
		"They say Remulos has never once hurried. Nothing in Moonglade seems to wilt, either. I doubt that's a coincidence.",
		"Remulos tends Moonglade without haste, the druids say, and it flourishes. I keep trying to learn that trick in places that aren't Moonglade.",
	},
	["cls.druid.muse.w07.044"] = {
		"Since the bear, I trust my nose more than my eyes. Eyes can be fooled by a shadow; a smell is a confession.",
		"My eyes see what's there. My nose tells me what happened. The shapes taught me to ask the nose first.",
	},
	["cls.druid.muse.w07.045"] = {
		"Winter isn't death. It's the land holding its breath and counting what it still has.",
		"Bare branches only look dead to people in a hurry. Look closer, and every one of them is keeping a promise to spring.",
	},
	["cls.druid.muse.w07.046"] = {
		"The power I use isn't mine. It passes through me the way water passes through a root, and I try not to clog it with pride.",
		"I don't make anything grow. I only get out of the way of what wanted to.",
		"Whatever answers when I call, I'm only its channel. A blocked channel helps no one, so I keep mine clear.",
	},
	["cls.druid.muse.w07.047"] = {
		"Some days the beast sits closer to the surface than I'd like. I wear my own face carefully on those days.",
		"There are mornings I wake wanting to growl at the light. I wash my face, wait, and find my manners again.",
	},
	["cls.druid.muse.w07.048"] = {
		"Grief, the wild teaches, is short and practical. A doe mourns, and then she eats.",
		"Animals grieve, whatever people think. They just don't stop living to do it.",
	},
	["cls.druid.muse.w07.049"] = {
		"I've never understood people who fear the dark of a forest. It's the most crowded place in the world, if you count everything awake in it.",
		"A dark wood is full, not empty. Fear comes from thinking you're the only one there.",
	},
	["cls.druid.muse.w07.050"] = {
		"Every time I call on the wild, I feel the land lean in a little, curious. I try to be worth its attention.",
		"The wild's power doesn't come when I order it. It comes when I've been honest about what I need.",
	},
	["cls.druid.muse.w07.051"] = {
		"Roads are the shortest way between two towns and the longest way to understand the land between them.",
		"I leave the road whenever I can. The land between the milestones is where everything actually lives.",
	},
	["cls.druid.muse.w07.052"] = {
		"A druid who can't bear to see anything die should find another calling. The wild is a long, patient argument between eating and being eaten.",
		"Tending the wild means tending its deaths too. Nobody warns you about that part at the start.",
	},
	["cls.druid.muse.w07.053"] = {
		"When I harden my skin to bark, something of the tree's temper comes with it: slow, unbothered, very hard to hurry.",
		"With bark for skin, even a blow feels like bad weather: something to stand through.",
	},
	["cls.druid.muse.w07.054"] = {
		"The great bear's shape fits me better each year. I'm not sure whether I'm growing into it or it into me.",
		"The bigger the bear I become, the gentler I have to be with doorframes, and with everyone.",
	},
	["cls.druid.muse.w07.055"] = {
		"Calling a storm down on my enemies is the least gentle thing I do, and the most honest. The wild has tempers too.",
		"When I pull the wind into a gale, I always feel it pulling back, testing whether I deserve to hold it.",
	},
	["cls.druid.muse.w07.056"] = {
		"Drawing poison out of a wound is like pulling a weed: get the whole root, or it grows back meaner.",
		"A curse clings like bindweed. I unwind it slowly, from the end where it started, or it only tightens.",
	},
	["cls.druid.muse.w07.057"] = {
		"Druids don't own land. We're more like the land's old friends who keep turning up with soup.",
		"Nobody owns a forest. At best you're the neighbor it tolerates, the one who mends the fences and asks for little.",
	},
	["cls.druid.muse.w07.058"] = {
		"I've stopped thinking of years as a line. They're a wheel, and every time it comes round I know the spokes a little better.",
		"Spring, harvest, the cold, spring again. Every turn of the wheel I meet the same seasons as a slightly different person.",
	},
	["cls.druid.muse.w07.059"] = {
		"Hunger I can forgive in anyone. A kill taken for a trophy and left to spoil is something else, and the wild remembers it longer than I do.",
		"Kill to eat, and the wild shrugs. Kill to boast and leave the rest to rot, and something in the land goes cold toward you.",
	},
	["cls.druid.muse.w07.060"] = {
		"I trust anyone a dog trusts, and doubt anyone a horse shies from. Beasts have been reading people far longer than I have.",
		"When the animals around someone go quiet and watchful, I go quiet and watchful too. They've rarely been wrong.",
	},
	["cls.druid.muse.w07.061"] = {
		"A shape isn't a costume. Each one has its own opinions, and I have to listen to them for as long as I wear it.",
		"People think I put the bear on like a coat. It's more like inviting a guest with strong views on how to sit.",
	},
	["cls.druid.muse.w07.062"] = {
		"I'd rather tend than fight. But a gardener who never pulls a weed doesn't keep a garden for long.",
		"Mending and fighting are the same work from opposite ends. Both decide what gets to keep growing.",
	},
	["cls.druid.muse.w07.063"] = {
		"Every spring of water I find, I clear a little. A handful of leaves, a fallen stick. It's the smallest kind of devotion I know.",
		"I can't pass a choked stream without freeing it a little. It isn't duty. It's like brushing a leaf from a friend's hair.",
	},
	["cls.druid.muse.w07.064"] = {
		"No, I won't turn you into a squirrel. Not even for a minute. Ask someone with fewer principles.",
		"I can't make you a bear. Some mornings I can barely manage it myself before breakfast.",
	},
	["cls.druid.muse.w07.065"] = {
		"Yes, I talk to plants. No, they don't answer. They do listen better than most people, though.",
		"Talking to trees isn't madness. Expecting them to hurry, that's madness.",
	},
	["cls.druid.muse.w07.066"] = {
		"Take only what you'll use. The wild keeps count, even if it never sends the bill.",
		"Kill what you'll eat, pick what you'll need. Take more, and the land starts quietly keeping a list.",
	},
	["cls.druid.muse.w07.067"] = {
		"My staff is only a branch that agreed to come along.",
		"This staff was a branch once. It still sulks a little when I lean on it too hard.",
	},
	["cls.druid.muse.w07.068"] = {
		"Every creature you meet out here is somebody's dinner or somebody's mother. Usually both.",
		"Nothing in the wild is only a monster. It's a mouth to feed and a den to guard, same as anything.",
	},
	["cls.druid.muse.w07.069"] = {
		"Want to know if a place is healthy? Listen. A sick wood is a quiet wood.",
		"Count the birdsong before you count the trees. Where the singing stops, something's wrong.",
	},
	["cls.druid.muse.w07.070"] = {
		"Patience isn't waiting. It's working at the speed of whatever you're working with.",
		"You can't hurry a tree, a wound or a druid. All three are listening to something slower than you.",
	},
	["cls.druid.muse.w07.071"] = {
		"The worst part of bear shape? Every hunter for a mile wondering what I'd fetch at market.",
		"Take a bear's shape near a hunting camp just once, and you'll learn to wave before you change.",
	},
	["cls.druid.muse.w07.072"] = {
		"Take something from the land, give something back: a seed, a cleared spring, a stone moved off a sprout. The old druids called it keeping the accounts.",
		"Whatever you take from the wild, pay a little back before you sleep. The old druids called that keeping the accounts, and they never ran short.",
	},
	["cls.druid.muse.w07.073"] = {
		"People expect druids to smell of flowers. Mostly we smell of wet dog and pine sap.",
		"I'm told I smell of moss. I've decided to take it as a compliment.",
	},
	["cls.druid.muse.w07.074"] = {
		"Step around the moss when you can. It grows a finger's width in a year and never complains.",
		"Mind the moss. It took years to get that far, and you'll cross it in two steps.",
	},
	["cls.druid.muse.w07.075"] = {
		"crouches, takes a pinch of earth between two fingers and smells it, the way a merchant tests a coin.",
		"rubs a little soil between {g:his|her} fingertips and studies it thoughtfully, as though it had answered a question.",
	},
	["cls.druid.muse.w07.076"] = {
		"picks a leaf out of {g:his|her} hair, studies it, and tucks it into a pouch instead of throwing it away.",
		"finds a twig caught in {g:his|her} collar and, rather than flick it off, plants it upright in the nearest patch of soil.",
	},
	["cls.druid.muse.w07.077"] = {
		"hums low in the throat, a sound closer to a drowsing animal than to a tune.",
		"lets a slow breath out through the nose that ends, faintly, in something like a growl, and then looks mildly embarrassed.",
	},
	["cls.druid.muse.w07.078"] = {
		"turns a seed over in {g:his|her} palm for a long moment before putting it carefully away.",
		"presses a seed into the earth with one thumb, covers it, and walks on without looking back.",
	},
	["cls.druid.muse.w07.079"] = {
		"shakes out {g:his|her} arms and neck, like someone shrugging off a heavier coat than the one {g:he|she} is wearing.",
		"rolls {g:his|her} shoulders and stretches {g:his|her} back in a long, almost animal arch.",
	},
	["cls.druid.muse.w07.080"] = {
		"watches a beetle cross the path and steps carefully over it, without breaking stride.",
		"pauses to let a column of ants go by, with the patience of someone waiting on a royal procession.",
	},
	["cls.druid.muse.w07.081"] = {
		"leans on {g:his|her} staff and closes {g:his|her} eyes for a few breaths, as though listening to the ground through the wood.",
		"plants the foot of {g:his|her} staff in the ground and rests both hands on it, waiting for nothing in particular.",
	},
	["cls.druid.muse.w07.082"] = {
		"brushes a hand along whatever grows beside the path while walking, the way one might trail fingers in water.",
		"walks a while with one hand open at {g:his|her} side, fingertips grazing leaf and stem as if greeting them in passing.",
	},
	["cls.druid.muse.w07.083"] = {
		"absently scratches behind one ear with a crooked finger, then catches {g:himself|herself} at it.",
		"yawns hugely, showing rather more teeth than seems polite, then glances around to see if anyone noticed.",
	},
	["cls.druid.muse.w07.084"] = {
		"sits cross-legged for a while, palms resting on the ground, breathing slowly until breath and land seem to find the same pace.",
		"kneels and lays both palms on the earth, eyes closed, as though listening for a heartbeat far below.",
	},
	["cls.druid.muse.w07.085"] = {
		"The spell to Moonglade always leaves me a little dizzy, as if the world had been folded and I'd been caught in the crease.",
		"Arriving in Moonglade by spell, I always take one step to check the ground is real. It always is, and it always feels like a gift.",
	},
	["cls.druid.muse.w07.086"] = {
		"Druids make terrible gardeners. We keep letting things grow wherever they like.",
		"Ask a druid to tidy a garden and you'll get it back wilder, healthier, and much harder to walk through.",
	},
	["cls.druid.muse.w07.087"] = {
		"Under a roof I sleep lightly and wake stiff. With soil under my back I sleep like a root.",
		"Give me a soft bed and I'll lie awake counting the walls. Give me moss and I'm gone before I finish the thought.",
	},
	["cls.druid.pray.w07.001"] = {
		"Cenarius, Lord of the Forest: give me the patience of the oak, and the sense to know when to be the wolf instead.",
		"Forest Lord, if you hear the small voices: keep the balance in me, and let me tend more than I tear.",
	},
	["cls.druid.quest_complete.w07.001"] = {
		"That's settled. The reward is fine, but the real pay is a corner of the world sitting a little straighter.",
		"Paid, and fairly. Still, the part I'll keep is the feeling of one thing put right.",
		"The purse is welcome. The quiet afterward, when something's been set right, is worth more.",
	},
	["cls.druid.quest_complete.w07.002"] = {
		"There. If anything else in these parts needs tending, send word.",
		"All done. Call on me again, if the wild around here needs a hand.",
		"Finished. There's always a tree near me, if you need me again.",
	},
	["cls.druid.quest_complete.w07.003"] = {
		"accepts the reward with a short nod and puts it away uncounted, eyes already on the horizon.",
		"pockets the payment without a glance and spends longer brushing the dust of the road from {g:his|her} sleeves.",
	},
	["cls.druid.quest_complete.w07.004"] = {
		"Whatever they gave me, I'd have traded it for a promise to leave one old tree standing.",
		"Coin is useful. A promise that someone will leave the hedgerows alone would be more useful, but it's never on offer.",
	},
	["cls.druid.quest_complete.w07.005"] = {
		"Another task off my shoulders. I'll walk a while off the road before taking on the next, and let the ground settle me.",
		"Finished, and lighter for it. Before anything else, a quiet hour somewhere green.",
		"That's off my back. I'll sit a while away from the road and let my breathing slow to the land's pace.",
	},
	["cls.druid.quest_complete.w07.006"] = {
		"I did what was asked. Whether the land needed it done is a question I'll keep turning over for a while.",
		"It's finished, and they're pleased. The wild may have its own opinion; it usually takes a season to give it.",
		"They thanked me warmly. I'll wait for the land's thanks, which come slower and never in words.",
	},
	["cls.druid.quest_complete.w07.007"] = {
		"My pleasure. Keep an eye on the land around you; it'll tell you something's wrong before anyone else does.",
		"Glad to. Next time, watch the animals: they'll warn you before trouble arrives.",
	},
	["cls.druid.quest_complete.w07.008"] = {
		"lingers after the exchange, crouching to pull a stray weed from the edge of the path before moving on.",
		"finishes the business in few words and wipes {g:his|her} hands on a tuft of grass, as though the task had left something on them.",
	},
	["cls.druid.quest_complete.w07.009"] = {
		"Plenty of these tasks are paid in lives, one way or another. I hope this one bought more than it cost.",
		"If blood went into finishing it, I want it to have been worth it. That's the only kind of accounting I trust.",
	},
	["cls.druid.quest_complete.w07.010"] = {
		"Finished, and nobody got turned into anything. I call that a good day's work.",
		"All squared away, and I never once had to sprout claws. Remarkable.",
		"Wrapped up, and not one shape changed in anger. The bear will be disappointed.",
	},
	["cls.druid.quest_complete.w07.011"] = {
		"A small task for a small trouble. The wild is made almost entirely of small things, and they add up.",
		"Nothing grand. But a forest is only ten thousand small things standing together.",
	},
	["cls.druid.quest_complete.w07.012"] = {
		"However long that took, it took the time it needed. Ask any oak what it thinks of deadlines.",
		"Finished at its own pace, the only pace anything worth doing has ever kept.",
		"Quick or slow, it's finished properly. That's the only speed that counts.",
	},
	["cls.druid.quest_complete.w07.013"] = {
		"Want to thank me? Plant something, anything, and let it grow. That's payment enough.",
		"No need for speeches. Put a seed in the ground before the season turns, and we're even.",
	},
	["cls.druid.quest_complete.w07.014"] = {
		"sniffs the payment curiously before putting it away, an old habit that earns {g:him|her} a puzzled look.",
		"accepts the reward, then absent-mindedly tests it with {g:his|her} teeth, the way a creature tests anything new.",
	},
	["cls.druid.quest_complete.w07.015"] = {
		"The deer don't know any of this happened. That's the best measure I have: the wild carrying on, undisturbed.",
		"Out there a fox is going about its day, never knowing what was settled here. And so it should be.",
	},
	["cls.druid.quest_complete.w07.016"] = {
		"Another promise kept. A druid's word should be as slow to break as a root.",
		"Said I'd see it through, and I did. Roots don't let go halfway either.",
		"I gave my word, and now it's kept. That matters more to me than whatever was in the purse.",
	},
	["cls.druid.quest_complete.w07.017"] = {
		"Good! One less worry for these folk, and one more reason to walk on smiling.",
		"There we are. Everyone's a little happier, even the crows, probably.",
		"Wonderful. I do love an ending where nothing needs burying.",
	},
	["cls.druid.quest_complete.w07.018"] = {
		"If they paid me to thin the beasts, I'll have to check later that I didn't thin them too far. The balance doesn't grade on intention.",
		"Paid to cull, perhaps, or to fetch, or to fight. Whatever it was, I'll keep an eye on what grows back in its place.",
	},
	["cls.druid.quest_complete.w07.019"] = {
		"inclines {g:his|her} head to the one who asked, with the slow courtesy of someone used to the pace of trees.",
		"gives a grave little bow, better suited to a glade than a counter, and takes {g:his|her} leave.",
	},
	["cls.druid.quest_complete.w07.020"] = {
		"People ask for help with the troubles they can see. For the quieter sickness in the land, nobody ever posts a notice.",
		"Done, and gladly. But the troubles that most need a druid never come with a reward attached.",
	},
	["cls.druid.quest_complete.w07.021"] = {
		"Settled. Give the land around here a few quiet days, and it'll mend the rest itself.",
		"That's my part. The rest belongs to time and the soil, and they're better at it than I am.",
		"Done on my side. Roots and patience will handle the rest.",
	},
	["cls.druid.quest_complete.w07.022"] = {
		"Somehow a task never feels finished until I've stood among living things for a while afterward.",
		"The thanks of whoever asked close the bargain. A few minutes with my palms on the earth close the task.",
	},
	["cls.druid.quest_complete.w07.023"] = {
		"lets a long breath out through the nose, and the strain of the task drains away like water into sand.",
		"stretches slowly, from fingertips to heels, the way an animal stretches after a long wait.",
		"rolls {g:his|her} neck slowly until something gives with a soft crack, and some of the stiffness of the task goes with it.",
	},
	["cls.druid.quest_complete.w07.024"] = {
		"Another reward I'll probably spend on seeds. The merchants must think I farm in very strange clothes.",
		"I'll spend this on something sensible, like seeds, and something foolish, like a hot meal I could have foraged.",
	},
	["cls.druid.quest_complete.w07.025"] = {
		"The Cenarion Circle would call this a small kindness and expect a dozen more by the season's end. They'd be right to.",
		"One more thing I could tell the elders in Moonglade, if they ever asked. They won't. They'd only nod, and expect the next.",
	},
	["cls.druid.quest_complete.w07.026"] = {
		"They call it a fair price. The soil will decide that, a few seasons from now.",
		"Fair pay, they say. I'll judge by how the hillside looks next spring.",
	},
	["cls.druid.quest_complete.w07.027"] = {
		"It's done. Go easy on the land here, and it'll go easy on you.",
		"Finished. Be gentle with what grows around you; it remembers.",
	},
	["cls.druid.quest_progress.w07.001"] = {
		"Not finished, but moving. Like sap early in spring: you can't see it, but it's climbing.",
		"Some of the way there. I'll take the rest at the land's pace, not the giver's.",
		"A little further along. Trees grow by inches, and nobody calls them slow.",
	},
	["cls.druid.quest_progress.w07.002"] = {
		"pauses, takes stock of what remains, and sets off again at the unhurried, steady pace of a traveling animal.",
		"tucks away what has been gathered so far, sniffs the air as if for direction, and moves on.",
		"glances back over the ground already covered, then turns to the rest of it without a word.",
	},
	["cls.druid.quest_progress.w07.003"] = {
		"That's all of it. Ready to hand over, like a basket full at the end of foraging.",
		"Everything they wanted, gathered. I'll go to them by way of the trees, if there are any.",
		"Full harvest. Time to set it down at the right door.",
	},
	["cls.druid.reputation_change.w07.001"] = {
		"They're warming to me, slowly, the way a tree warms in spring. Good things grow at that pace or not at all.",
		"A little more trust from them. I'll tend it the way I'd tend a seedling: carefully, and without staring at it.",
		"My name is taking root here. Roots make no noise, but they hold.",
	},
	["cls.druid.rez.w07.001"] = {
		"The cycle had me for a moment and handed me back. Apparently I'm not ready to feed the meadow yet.",
		"Dead, and then not. Every druid preaches the cycle; few get to complain about it from both sides.",
	},
	["cls.druid.rezother.w07.001"] = {
		"Up! The fight's not finished, and neither are you.",
		"Breathe. Get up. We're not done here.",
	},
	["cls.druid.rezother.w07.002"] = {
		"In the middle of all this, a life pulled back from the soil. The wild will want something for that, someday.",
		"Death had already started its work. I asked it to give this one back, and for once it did.",
	},
	["cls.druid.thanks.w07.001"] = {
		"Thank you. Kindness sinks in like water into dry soil; I won't forget it soon.",
		"My thanks. I'll pass it on to something that grows, as the wild would.",
	},
	["cls.druid.thanks.w07.002"] = {
		"Thanks. If you ever need a bear, you know where to find one.",
		"Much obliged. Should anything ever need mending, or mauling, call on me.",
	},
	["cls.druid.threat.w07.001"] = {
		"Back away slowly. That's what the wise animals do.",
		"The deer know when to leave. Be as wise as a deer.",
		"Every creature here knows when to turn around. Join them.",
	},
	["cls.druid.threat.w07.002"] = {
		"I make thornbushes thrive in sand. You'd be a much easier project.",
		"I spend my days persuading plants to grow. Imagine what I could persuade you to do.",
		"Making things grow is my trade. Making them stop is the other half of it.",
	},
	["cls.druid.threat.w07.003"] = {
		"I'd return you to the soil without a grudge. That should frighten you more than anger.",
		"I won't hate you for it. I'll simply let the soil have you. Think about that.",
		"No anger, no grudge. Just the soil, waiting. Walk away.",
	},
	["cls.druid.threat.w07.004"] = {
		"goes still and holds the other's gaze without blinking, the way a wild thing does before it decides.",
		"lets the silence stretch until it has said everything that needs saying.",
		"watches the other without a word, patient as a stone, and just as hard to move.",
	},
	["cls.druid.threat.w07.005"] = {
		"I can wait here until moss grows over us both. Can you?",
		"Trees taught me how to wait. Shall I show you how long?",
	},
	["cls.druid.victory.w07.001"] = {
		"The beetles and the worms will see to the rest. Nothing goes to waste.",
		"Back to the soil with you. Something small and green will thank you for it.",
		"Lie there. By next spring you'll be part of something better.",
	},
	["cls.druid.victory.w07.002"] = {
		"Let the heart slow down. It doesn't have to hunt anymore.",
		"Breathe it out. The fight is over; the body hasn't heard yet.",
		"Easy now. Tell the blood it can stop racing.",
	},
	["cls.druid.victory.w07.003"] = {
		"You fought for your life. There's no shame in that, and no shame in losing it.",
		"You held your ground as long as you could. The wild asks nothing more of anyone.",
		"You fought hard for every breath. That's all any living thing can do.",
	},
	["cls.druid.victory.w07.004"] = {
		"I'll apologize to the shrubbery later. It saw everything.",
		"Sorry about the flowers. They were in the way, mostly of me.",
		"A few ferns got trampled in that. I'll hear about it from someone.",
	},
	["cls.druid.victory.w07.005"] = {
		"lets out a long breath, and the wildness ebbs from {g:his|her} stance like water leaving sand.",
		"stands a moment in the sudden quiet, until {g:his|her} breathing matches the slower pace of the world.",
		"rolls {g:his|her} shoulders once, and the last of the fight drains away.",
	},
	["cls.druid.victory.w07.006"] = {
		"Cuts, scrapes, one bruise worth mentioning. Brambles have done worse.",
		"Nothing a little mending won't fix. Let's look at the damage.",
	},
	["cls.druid.victory.w07.007"] = {
		"The balance tips back, a hair's breadth. That's all a single fight can do.",
		"A little more even than before. The scale never sits perfectly still; it only sways less.",
		"Even again, or near enough. The wild never asks for perfect.",
	},
	["cls.druid.victory.w07.008"] = {
		"Rest now. You were only defending your ground, same as I'd have done.",
		"Sleep. That was hunger, not cruelty. I know the difference.",
		"Go easy into the dark. You did nothing your kind doesn't do.",
	},
	["cls.druid.victory.w07.009"] = {
		"Back in the ground with you, and stay this time. The roots will see to it.",
		"There. Rest the way you should have the first time.",
		"The earth took you once. Let it keep you this time.",
	},
	["cls.druid.victory.w07.010"] = {
		"Even the worms will think twice about you. The soil will manage, given time.",
		"Done. It'll take a while to get that stink out of the air.",
	},
	["cls.druid.victory.w07.011"] = {
		"Back to stone and water and wind. Quiet now. You're where you belong.",
		"The world you were torn from takes you back. There's no kinder end for you.",
	},
	["cls.druid.victory.w07.012"] = {
		"Moss will have you inside a year. Rust in two. The forest doesn't hurry, but it finishes.",
		"Lie there and reconsider. The ivy will be along shortly.",
	},
	["cls.druid.victory.w07.013"] = {
		"You chose this. The boar never gets to choose, at least.",
		"A beast fights because it must. You had a choice. I'll mourn you less for it.",
		"The wolf has no choice in it. You did, and you chose badly.",
	},
	["cls.druid.victory.w07.014"] = {
		"Everyone in one piece? Show me the cuts, I'll see to them.",
		"Line up, wounded first. Nobody walks off bleeding.",
		"Good work. Now let me look at whoever's limping.",
	},
	["cls.druid.victory.w07.015"] = {
		"Not bad at all. The wild would have been proud of a pack like this.",
		"We hunted like a pack. I could get used to this.",
	},
	["cls.druid.victory.w07.016"] = {
		"No one saw that but the ground, and the ground keeps no gossip.",
		"Alone, and on my feet. The wild likes it that way, mostly.",
		"Just me and the quiet again. Suits me.",
	},
	["cls.druid.victory.w07.017"] = {
		"I should stop making that low rumbling noise after fights. People stare.",
		"After a fight I keep forgetting which shape I'm in. Innkeepers are always happy to remind me.",
	},
	["cls.druid.victory.w07.018"] = {
		"Whatever grows near here is a little safer now. That's enough for one fight.",
		"One less danger for the young and green. That's reward enough.",
	},
	["cls.druid.victory.w07.019"] = {
		"stays beside the defeated foe a little longer than needed, head bowed, before moving on.",
		"looks down at the fallen for a long breath, without triumph, and then away.",
	},
	["cls.druid.victory.w07.020"] = {
		"Something in the wild noticed that. I hope its judgment was fair.",
		"The forest keeps its own ledger. I wonder which column that one went in.",
		"Did I tip the balance or set it right? I'll never know for certain.",
	},
	["cls.druid.victory.w07.021"] = {
		"Ha! The old oaks would have nodded at that one.",
		"That's how the wild settles an argument. Short, and nobody appeals.",
	},
	["cls.druid.victory.w07.022"] = {
		"First move too slow. Next time, less waiting and more deciding.",
		"There was a lesson in that. The wild teaches cheaply, if you pay attention.",
		"Note for next time: let the foe come to me. The ground favors the patient.",
	},
	["cls.druid.victory.w07.023"] = {
		"Return to the cycle. You owed it nothing more than this, and neither do I.",
		"Into the long cycle with you. It turns slowly, but it turns for everyone.",
	},
	["cls.druid.victory.w07.024"] = {
		"The wild was on my side today. I'll try to deserve it tomorrow.",
		"Today the green fought with me. I won't take that for granted.",
		"The green lent me its strength again. I owe it a quiet day.",
	},
	["cls.druid.victory.w07.025"] = {
		"takes stock of the trampled ground, as if counting what the fight cost the land.",
		"glances over the torn earth around the fight and frowns, as at a garden after a stampede.",
	},
	["cls.druid.victory.w07.026"] = {
		"One day it'll be me lying still, and something will feed on it. Fair enough. Just not yet.",
		"The same cycle will come for me in the end. I don't resent it. I'd only like a few more seasons first.",
		"I'll be fodder for the grass too, one day. I'd just rather it were a long way off.",
	},
	["cls.druid.victory.w07.027"] = {
		"The squirrels will be talking about this for weeks.",
		"There's a crow up there already telling its friends.",
	},
	["cls.druid.victory.w07.028"] = {
		"Right. Anyone else? No? Good. I'd like to sit down.",
		"Done. A patch of moss and a minute's sit, that's all I ask.",
		"Over. Somebody find me a stump to sit on.",
	},
	["cls.druid.victory.w07.029"] = {
		"The old druids say every death sends a ripple through the Dream. I wonder how far that one went.",
		"A ripple in the Dream, the elders would say. Small, and gone already.",
	},
	["cls.druid.victory.w07.030"] = {
		"That was close. The soil very nearly had both of us.",
		"Too near the roots for comfort. Next time, mend sooner.",
	},
	["cls.druid.victory.w07.031"] = {
		"Done. I didn't enjoy it, and I'd do it again.",
		"Necessary, not pleasant. Most of what a druid does is like that.",
		"No pride in it. No regret, either. The wild never apologizes, and I've stopped asking it to.",
	},
	["cls.druid.victory.w07.032"] = {
		"Listen. The birds are starting up again. That's how you know it's truly over.",
		"The small sounds are coming back: insects, a bird, the leaves. The wild has decided it's safe.",
	},
	["cls.druid.victory.w07.033"] = {
		"There's a seed that won't get trampled now. Small victories are still victories.",
		"One acorn saved, perhaps. I'll take it.",
	},
	["cls.druid.victory.w07.034"] = {
		"Whatever shape that fight took, it's me coming out the other side. Good.",
		"Hide or bare skin, it's still me who walks away. Check the wounds and go.",
	},
	["cls.druid.victory.w07.035"] = {
		"That one was far above me, and it's down. Patience beats strength more often than strength would like.",
		"Stronger than me, and lying there anyway. The slow way works.",
	},
	["cls.druid.victory.w07.036"] = {
		"The wild saw it all and said nothing. It never does. It only grows over.",
		"Trees don't cheer and they don't mourn. They just keep growing. I'll try that.",
		"The roots will take this up and make something of it, without comment.",
	},
	["cls.druid.victory.w07.037"] = {
		"Nature is cruel, they say. Nature just watched me do all the work.",
		"The wild takes the credit, of course. It always does.",
	},
	["cls.druid.victory.w07.038"] = {
		"turns {g:his|her} face to the open air and simply breathes for a while, letting the world come back.",
		"stands listening to the quiet that comes after, as one listens to a river settling after a flood.",
	},
	["cls.druid.victory.w07.039"] = {
		"One more thing returned to the green. I keep a count no one else keeps.",
		"This one goes back to the green too. I try to remember each of them, for a little while.",
	},
	["cls.druid.victory.w07.040"] = {
		"Up, dust off, keep walking. That's the whole of a druid's victory dance.",
		"No cheering. Just a nod to the land, and on.",
	},
]==])
