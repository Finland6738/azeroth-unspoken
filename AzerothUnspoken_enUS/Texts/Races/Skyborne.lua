-- Base texts in enUS, ADR 0063: Races/Skyborne. One source per pack, context "race:skyborne": built at login only for a character of this race (LANG-2); the rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("race:skyborne", "enUS", "base_combat", [==[
	["race.skyborne.battle.sky1.001"] = {
		"Wind at my back, and you in front of me. Good enough!",
		"I learned to fight a step from the edge of the sky. You don't worry me!",
	},
	["race.skyborne.lowhp.sky1.001"] = {
		"Not here. Who down here would know to give me to the wind?",
		"Breathe. There's more air than this. There's always been more air than this.",
	},
	["race.skyborne.victory.sky1.001"] = {
		"Go light. The wind takes everyone, in the end.",
		"It's over. Let the wind have the rest.",
	},
	["race.skyborne.battle.w38.blade.001"] = {
		"Hello. That's the courtesy done!",
		"I was raised to greet before I strike. Consider yourself greeted.",
		"After you. No? Me, then!",
	},
	["race.skyborne.battle.w38.blade.002"] = {
		"We are few. I have no right to be careless with one of us, even when it's me.",
		"There aren't so many Skyborne that one can simply be mislaid. Careful.",
	},
	["race.skyborne.battle.w38.blade.003"] = {
		"Everyone down here holds doors for me. You needn't.",
		"I keep being called delicate. Very politely. Shall we look into it?",
		"Go on, take me for a lost guest!",
	},
	["race.skyborne.battle.w38.blade.004"] = {
		"I'm slow to anger. Ask how long it lasts.",
		"It takes a great deal to make me lose my temper. You've managed it, and now we both have to live with it.",
	},
	["race.skyborne.battle.w38.blade.005"] = {
		"tucks {g:his|her} elbows in, at ease in no more room than a cupboard would give.",
		"takes one short step, and no more.",
		"draws in tight and stays there.",
	},
	["race.skyborne.battle.w38.blade.006"] = {
		"My old instructor only ever shouted one word: feet! All right. Feet!",
		"Elbows! Knees! Chin! There, now you've met my instructor.",
	},
	["race.skyborne.battle.w38.blade.007"] = {
		"sighs like a pupil called to the front, and sets to work.",
		"mutters an old drill, and {g:his|her} feet obey before the mutter is over.",
		"takes up a well-worn stance with every sign of boredom.",
	},
	["race.skyborne.battle.w38.blade.008"] = {
		"I hated practice. I'd like to apologize to practice.",
		"All those dull hours of drill, and I sulked through every one. Now, which foot was it?",
	},
	["race.skyborne.battle.w38.blade.009"] = {
		"I hate waste. Quickly, then.",
		"There were a hundred better things to do with our strength, yours and mine.",
	},
	["race.skyborne.battle.w38.blade.010"] = {
		"If that was a speech, shorten it!",
		"I've slept through gales louder than you!",
		"Anything to say? I'm about to be busy.",
	},
	["race.skyborne.battle.w38.blade.011"] = {
		"says one short word in Darnassian. It does not sound like a greeting.",
		"offers a small, correct bow, the last polite thing for a while.",
		"lays {g:his|her} long ears back and leans in.",
	},
	["race.skyborne.battle.w38.blade.012"] = {
		"In the letter home I'll call this a disagreement. A brief one, please.",
		"How does one put this to an aunt? Dear aunt, I'm eating well, and as for the rest, never mind.",
	},
	["race.skyborne.battle.w38.blade.013"] = {
		"Look first. Then move.",
		"It has gone quiet inside. Good. Everything else is welcome to shout.",
		"Find the gap and leave the fear for later. It'll keep.",
	},
	["race.skyborne.battle.w38.blade.014"] = {
		"I had a calm sentence ready. Forget it!",
		"Oh, I've been saving this temper up!",
		"So much for keeping calm. Look out!",
	},
	["race.skyborne.battle.w38.blade.015"] = {
		"There's that grin. Not now, it's unseemly.",
		"I'm looking forward to this. My grandmother must never hear of it.",
	},
	["race.skyborne.battle.w38.blade.016"] = {
		"looks down at {g:his|her} own hands, finds them ready, and lifts them.",
		"shuts {g:his|her} eyes for an instant. When they open, they have no questions left.",
	},
	["race.skyborne.battle.w38.high.001"] = {
		"You are out of order!",
		"My report on you will be brief.",
		"The High Order keeps a list of bad decisions. You've just been added to it!",
	},
	["race.skyborne.battle.w38.high.002"] = {
		"Observe first. Then be quick.",
		"Three instructors, three rules for this moment, and no two alike. Pick one. Go.",
	},
	["race.skyborne.battle.w38.high.003"] = {
		"takes the measure of the distance once, and once is enough.",
		"stands exactly as the diagrams teach, then shifts one foot, because the diagrams never had to fight.",
	},
	["race.skyborne.battle.w38.wind.001"] = {
		"For the Horde! Did I say it right?",
		"Late for the Horde, on time for you!",
		"My elders would wait. I'm no elder!",
	},
	["race.skyborne.battle.w38.wind.002"] = {
		"No sign, no warning. My order is used to that.",
		"I was taught to listen until I was sure. I'm sure.",
	},
	["race.skyborne.battle.w38.wind.003"] = {
		"rattles off a Windshaper blessing, skipping all the pauses.",
		"listens for one long moment, as Windshapers will, then has heard enough.",
	},
	["race.skyborne.lowhp.w38.blade.001"] = {
		"Two breaths, one step. Let that sum come out right.",
		"In for two, out for three. Whatever is left over goes to my legs.",
		"Breath for one good idea. Let it come.",
	},
	["race.skyborne.lowhp.w38.blade.002"] = {
		"Who here would even know whom to write to?",
		"We're few. Somebody would have to lay one place less. Hold on.",
		"They'd wait for my letters a good while before they understood. Don't do that to them.",
	},
	["race.skyborne.lowhp.w38.blade.003"] = {
		"No, thank you!",
		"I'm afraid I must decline!",
		"A generous offer, dying. I refuse it, with my compliments!",
	},
	["race.skyborne.lowhp.w38.blade.004"] = {
		"I'll be ashes when I'm good and ready!",
		"You won't make ashes of me. I have things half finished!",
	},
	["race.skyborne.lowhp.w38.blade.005"] = {
		"Cold head. Cold, I said.",
		"Never mind the wound. Where is the next one coming from?",
		"I grew up beside a long drop. I know how to keep my feet.",
	},
	["race.skyborne.lowhp.w38.blade.006"] = {
		"makes {g:himself|herself} as narrow as a door left ajar.",
		"sways, finds {g:his|her} feet, and keeps them.",
		"presses {g:his|her} lips thin and gives up no more ground.",
	},
	["race.skyborne.lowhp.w38.blade.007"] = {
		"I can't. I still owe a cousin money.",
		"There's a letter home half written in my head, and this is a terrible way to finish it.",
	},
	["race.skyborne.threat.w38.blade.001"] = {
		"This is my polite voice. There's another.",
		"I'm told I have lovely manners. I'd hate to lose them over you.",
		"Do think it over. I'll wait. Briefly.",
	},
	["race.skyborne.threat.w38.blade.002"] = {
		"One step closer, and I stop being a guest.",
		"I've been a good guest in every land I've walked. I can make an exception.",
	},
	["race.skyborne.threat.w38.blade.003"] = {
		"says one word, leave, and says it very quietly.",
		"stares straight ahead, unblinking, until the silence has said the rest.",
	},
	["race.skyborne.victory.w38.blade.001"] = {
		"holds both hands out flat and waits for them to stop trembling.",
		"crouches down, arms around {g:his|her} knees, and says nothing at all.",
		"works {g:his|her} fingers loose, the little one last and most unwilling.",
	},
	["race.skyborne.victory.w38.blade.002"] = {
		"The quiet comes back all at once, like a guest who doesn't know where to sit.",
		"How loud I was. I only hear it now.",
		"First the noise stops. Then my knees find out.",
	},
	["race.skyborne.victory.w38.blade.003"] = {
		"I'm a guest in these parts, and look at the state I've left things in.",
		"My apologies to the place. I'd tidy up, if I knew where anything went.",
	},
	["race.skyborne.victory.w38.blade.004"] = {
		"It must be improper to be this hungry right after. Who has bread?",
		"I could eat a whole loaf now, with both hands, and speak to no one until it's gone.",
	},
	["race.skyborne.victory.w38.blade.005"] = {
		"I won't step over. I'll walk around. It costs me four paces.",
		"Look properly before leaving. My mother used to say you owe that much even to a broken cup.",
	},
	["race.skyborne.victory.w38.blade.006"] = {
		"First telling, an hour. Tenth telling: we fought, I won, pass the salt.",
		"Whenever I tell a fight I cut something. Usually the part where I ran in a circle.",
		"By next month this will be one sentence, and a better one than it deserves.",
	},
	["race.skyborne.victory.w38.blade.007"] = {
		"Please excuse my language just now. All of it.",
		"That took far too long. Partly my fault.",
		"There. Now, where did I leave my manners?",
	},
	["race.skyborne.victory.w38.blade.008"] = {
		"I enjoyed that. I'll be ashamed as soon as I've finished being pleased.",
		"In the middle of it I was having a lovely time. That's the part I'll leave out.",
	},
	["race.skyborne.victory.w38.blade.009"] = {
		"Nobody back home has to be told anything. That's the whole prize.",
		"We're so few that a single name missing would have silenced every table. Let them eat in peace.",
	},
	["race.skyborne.victory.w38.blade.010"] = {
		"puts {g:his|her} hair back in order with great care, and only then looks around.",
		"finds a tear in one sleeve, and looks more upset about it than about the whole fight.",
		"bows to the fallen, a little too low, and has to put a hand down for balance.",
	},
	["race.skyborne.victory.w38.blade.011"] = {
		"Rest. Nothing more will be asked of you.",
		"The quarrel stops here. I won't carry it any farther.",
		"I'm sorry it had to be settled this way. There, it's said.",
	},
	["race.skyborne.victory.w38.blade.012"] = {
		"My old instructor would have found nine faults. I found ten. I must be improving.",
		"Too wide on the left, too proud throughout. Otherwise sound.",
		"I know exactly which shout I'd be getting now, and I'd deserve it.",
	},
	["race.skyborne.victory.w38.blade.013"] = {
		"All that strength, and we spent it on each other.",
		"Was there truly no better use for either of us?",
		"What a waste. I'd say so even if I'd lost.",
	},
	["race.skyborne.victory.w38.blade.014"] = {
		"murmurs a few words in Darnassian over the fallen, too low to make out.",
		"moves aside and lowers {g:his|her} gaze, in no hurry to be elsewhere.",
	},
	["race.skyborne.victory.w38.high.001"] = {
		"Write it plainly: there was a fight, and it ended. Everything past that is ornament.",
		"In the archives of the order a thing like this takes one line, and the line never says how loud it was.",
		"Our older reports had a word for this: resolved. I copied it a hundred times without hearing how cold it is.",
	},
	["race.skyborne.victory.w38.high.002"] = {
		"That looked nothing like the diagram.",
		"For the record, I had a plan. For the record, it lasted until somebody moved.",
	},
	["race.skyborne.victory.w38.wind.001"] = {
		"Now we laugh, yes? Orcs always laugh at this point. I'm getting the hang of it.",
		"So the drums come before and the drinks come after. I think I've understood the Horde.",
		"Very loud, all that. I'm starting to see why the Horde is so fond of it.",
	},
	["race.skyborne.victory.w38.wind.002"] = {
		"Goodbye, then. My order taught me to say it to strangers too. I only wish I could promise that something is still there to hear it.",
		"My grandmother used to ask the spirits to walk a little way with anyone who died, enemies included. I ask it too. I can't say who comes.",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "enUS", "base_exploration", [==[
	["race.skyborne.muse.sky1.001"] = {
		"Where I grew up the ground had an edge, and you learned early how close was too close. Down here it just goes on.",
		"Nobody down here looks for the edge before sitting down. There isn't one. I still look.",
	},
	["race.skyborne.muse.sky1.002"] = {
		"What I'd give for a stormapple. A proper one, straight off the branch.",
		"People here ask where I'm from and I point up. It saves time, and it never helps.",
	},
	["race.skyborne.muse.sky1.003"] = {
		"At home nobody owns the old things. You look after one for a while, then you hand it on. Here they put locks on them.",
		"I was taught that an heirloom belongs to everyone who'll come after. I try to treat borrowed roads the same way.",
	},
	["race.skyborne.muse.sky1.004"] = {
		"My elders taught me to ask the wind first. It stopped answering a few years ago. I still ask.",
		"The wind spirits went quiet, and we never learned why. We still leave a pause for them when we talk.",
	},
	["race.skyborne.muse.sky1.005"] = {
		"The magisters we come from read ley lines the way sailors read stars. I'd be glad of anything I could read down here.",
		"Ten thousand years of careful notes in the High Order, and not one page on how to cross a muddy field.",
	},
	["race.skyborne.landmark.w38.ground.001"] = {
		"{landmark}. It was bigger in the telling. Most things are, when the teller wants another beer.",
		"I had {landmark} from a peddler, who had it from a cook. Between them they got one thing right, and that was the name.",
		"{landmark}. People give directions by it. 'You can't miss it,' they told me, and I'll admit to no one how close I came.",
	},
	["race.skyborne.landmark.w38.ground.002"] = {
		"takes in {landmark} without hurry, hands behind {g:his|her} back, like a visitor in somebody's best parlor.",
		"looks from one end of {landmark} to the other and back, as carefully as if there would be questions later.",
		"grows quieter on reaching {landmark}, though {g:he|she} hadn't been saying anything.",
	},
	["race.skyborne.landmark.w38.ground.003"] = {
		"{landmark}. Somebody went to a lot of trouble here. I'd like them to know it was noticed.",
		"Give me a moment with {landmark}. I'm always in a hurry, and then I'm sorry.",
	},
	["race.skyborne.muse.w38.ground.001"] = {
		"Their coins have faces on them. I asked whose. The baker looked at hers for the first time in her life and said: somebody's uncle, probably.",
		"I keep back the coins with the kindest faces. As a way of managing money it's hopeless. There are eleven coppers I can't bring myself to spend.",
		"I was once given a copper worn so smooth that you couldn't tell the chin from the crown. How many pockets does that take? Enough to make you wash your hands.",
	},
	["race.skyborne.muse.w38.ground.002"] = {
		"He overcharged me by four silver and wrapped it beautifully. I went back the next day. Where else would I get service like that?",
		"You can tell you've paid too much when they carry it out to the road for you.",
	},
	["race.skyborne.muse.w38.ground.003"] = {
		"My first try at haggling: she said nine, I said that seemed fair, and she looked so let down that I offered ten.",
		"I practice bargaining in my head, playing both parts. The seller keeps winning.",
		"The trick, I was told, is to turn and leave. So I turned and left. Not a soul called after me, and I'm still without a frying pan.",
	},
	["race.skyborne.muse.w38.ground.004"] = {
		"Just past the mill, they say. These days I ask which mill, and whether it burned down when his grandfather was a boy.",
		"There's near, there's quite near, and there's 'oh, it's near enough'. For the third you want to pack a lunch.",
		"Round the corner, the farmer told me. Two blisters later I'd have liked a word with him about corners.",
	},
	["race.skyborne.muse.w38.ground.005"] = {
		"Whoever puts up the signposts has never been lost. You can tell by where they leave them out.",
		"Four miles, said the sign. So did the next one, and the one after. You have to respect a sign that sticks to its story.",
	},
	["race.skyborne.muse.w38.ground.006"] = {
		"Two farmers showed me the line between their fields. I looked hard and saw barley on both sides. One of them limps because of it.",
		"They share a well, a baker and a way of swearing at oxen. They haven't spoken in years, over a ditch their grandfathers dug together.",
	},
	["race.skyborne.muse.w38.ground.007"] = {
		"How long does one hold on, in a handshake? I let go of the miller too early, and of the miller's wife a good deal too late.",
		"Shouting, it turns out, can be friendly. I sat through a whole supper sure I was watching a marriage end. They were discussing turnips.",
		"I paid for my own drink and the table went quiet. You pay for someone else's, it seems, and wait, until everyone is even and no one can walk.",
	},
	["race.skyborne.muse.w38.ground.008"] = {
		"scrapes the mud off one heel with the toe of the other boot, and succeeds in making both of them worse.",
		"looks down at {g:his|her} boots, which by now wear earth of four different colors, and seems not at all sorry.",
		"knocks {g:his|her} heels together, and a good piece of some road or other comes off in flakes.",
	},
	["race.skyborne.muse.w38.ground.009"] = {
		"For a week I told everyone I was delicious, when I meant delighted. They never corrected me. They just smiled and passed the salt.",
		"I said the word my way, the innkeeper said it his, and round we went until a third fellow said it so badly that we both felt much better.",
		"You can know every word of a language and still have nothing to say to a man whose cow has died.",
	},
	["race.skyborne.muse.w38.ground.010"] = {
		"I laughed. I hadn't followed a word of it, but he'd put in such a lot of work.",
		"The one about the miller's three daughters? I've heard it in five villages. They all roar at the third one, and nobody will tell me why.",
	},
	["race.skyborne.muse.w38.ground.011"] = {
		"I once ate a thing with legs, out of politeness. I'd like that to count for something.",
		"Pickled cabbage. Vile the first time, the second and the third. The fourth time I was the one who ordered it.",
		"They told me what was in the sausage after my second helping. That's the wrong order to do things in.",
	},
	["race.skyborne.muse.w38.ground.012"] = {
		"Yes, up there. No, nobody rolls off. Yes, we have kitchens.",
		"It's the same six questions in every tavern, so I've set a rate: one answer, one drink.",
		"Ask me about bread, or shoes, or how badly my cousin sings. Anything but what keeps us up there.",
	},
	["race.skyborne.muse.w38.ground.013"] = {
		"Taken for a night elf twice before lunch. I've given up correcting people. They apologize, and then they ask something worse.",
		"He gave me what he believed was a proper kaldorei greeting, with a bow and a speech. It was so nicely done that I bowed back and kept quiet.",
	},
	["race.skyborne.muse.w38.ground.014"] = {
		"A little girl stared at my ears all through supper. On her way out she gave her own a pull, to see if they'd grow.",
		"Let the children stare. They come right up and look. It's their parents who study my shoes.",
	},
	["race.skyborne.muse.w38.ground.015"] = {
		"So many graves, and so few words on each. I've taken to reading the whole row. It's slow work, and it seems the least a passerby can do.",
		"Between two large graves I saw a small one, with a toy cart on it. The paint was fresh. Someone goes back there with a brush.",
		"They bury their dead beside the road, where any stranger may stop. I thought it careless, at first. Now I'm one of the strangers who stop.",
	},
	["race.skyborne.muse.w38.ground.016"] = {
		"They say 'the war' and expect me to know which. I keep quiet and look around: he's short two fingers, and she's set out one plate too many.",
		"The ferryman asked where I'd been during the war. Far away, I said. He rowed for a while. 'Good,' he said. 'I'm glad somebody was.'",
	},
	["race.skyborne.muse.w38.ground.017"] = {
		"repeats a word under {g:his|her} breath, leaning on a different part of it each time, and settles on none.",
		"mutters a short phrase, frowns at the last word, and says it over with the corners taken off.",
	},
	["race.skyborne.muse.w38.ground.018"] = {
		"picks a burr off {g:his|her} sleeve, turns it about with some respect, and puts it in a pocket.",
		"keeps quite still while something small with a great many legs crosses {g:his|her} sleeve from one side to the other.",
		"slaps at {g:his|her} own neck, misses, and looks after the culprit with a certain admiration.",
	},
	["race.skyborne.muse.w38.ground.019"] = {
		"begins a bow, changes it halfway through into a raised hand, and ends by tugging {g:his|her} clothes straight.",
		"grips the empty air as one grips a hand: firmly, then less firmly, then about right.",
		"tries out a very deep bow, borrowed from some other people's manners, and comes up from it in stages.",
	},
	["race.skyborne.muse.w38.ground.020"] = {
		"On market day I was shoved, shouted at and leaned on, and not one of them knew my family. I stayed until they folded up the tables.",
		"I was raised where an errand takes half a day, since you must ask after everybody's knees. Here I buy thread and it's over. I can't tell if I've gained anything.",
		"Nobody here can tell me I have my uncle's temper. I was curious who I'd be without it. Much the same, it turns out, only quieter.",
	},
	["race.skyborne.muse.w38.ground.021"] = {
		"The bed had a hollow in it, the shape of somebody else. We did not get along.",
		"Fresh straw, they said, just changed. Changed for what?",
		"Two silver for a blanket. Three for a blanket without a past.",
	},
	["race.skyborne.muse.w38.ground.022"] = {
		"goes still with one hand on {g:his|her} belt, a long way off behind the eyes, and comes back without a word.",
		"stops in the middle of some small task, the way one does when a smell brings back a whole kitchen.",
	},
	["race.skyborne.muse.w38.ground.023"] = {
		"Is it a friendship, if all he's ever done is complain to me about his back? He keeps me the heel of the loaf, though. He noticed I like the heel.",
		"She introduced me as her friend, the elf. I missed whatever came after. I was still busy with the word friend.",
		"I have a friend here. I found out by accident, when I caught myself saving up a story for him.",
	},
	["race.skyborne.muse.w38.ground.024"] = {
		"I sent mustard seed to my family, with a page of instructions. By the time it gets there I'll have thought of everything I left off the page.",
		"What do you send to the ones who stayed? I chose a ribbon, a thimble and a bad drawing of a cow. It'll be months before I know if they laughed.",
	},
	["race.skyborne.muse.w38.ground.025"] = {
		"finds an old mend in {g:his|her} clothes, done in thread that doesn't quite match, and smooths it flat with care.",
		"begins to pull at a loose thread, stops, and tucks it in where whoever did the sewing meant it to stay.",
		"puts {g:his|her} clothes in order slowly, piece by piece, as one does before calling on people whose good opinion matters.",
	},
	["race.skyborne.muse.w38.ground.026"] = {
		"When I tell it all at home, I'll put in the markets and the bread and the inn with the crooked stairs. I'll leave out how long I went without writing.",
		"I complain of the noise, the mud, the prices. Then a fellow from the next valley agrees with me, and I hear myself defending all three. That part I won't tell at home.",
	},
	["race.skyborne.muse.w38.ground.027"] = {
		"works out some sum with moving lips, arrives at a total, and looks faintly robbed.",
		"pats a pocket, finds it lighter than expected, and goes back over the last few bargains with a darkening brow.",
	},
	["race.skyborne.muse.w38.high.001"] = {
		"An old clerk taught me to copy, and he had one rule: the dead are never abbreviated. Full name, clean hand, no hurry.",
		"I once misspelled the name of someone who had died. The clerk had me write the whole page over, and sat beside me until I finished.",
		"An error about the living can be put right by asking them. With the dead you have to be right the first time.",
	},
	["race.skyborne.muse.w38.high.002"] = {
		"There's a shelf of notes in the High Order written in a hand nobody can read. We dust it, we list it, and we're extremely proud of it.",
		"I watched three scholars argue a whole afternoon over one word in a margin. It was a stain. They went on to argue about the stain.",
	},
	["race.skyborne.muse.w38.high.003"] = {
		"My order in one sentence? We study how the world holds together, and we quarrel over the spelling.",
		"What we do is simple. Imagine a library with opinions. No, wait, let me start over.",
		"We read ley lines. No, not aloud. And no, there are no pictures.",
	},
	["race.skyborne.muse.w38.high.004"] = {
		"I failed the magisters' examination twice. The second time they told me that my errors had improved.",
		"They asked me what a ley line does when it meets a second one. I said it apologizes. The panel wrote that down, unsmiling.",
		"Everyone remembers who came first in the examination. They remember who came last, too. I can vouch for that.",
	},
	["race.skyborne.muse.w38.high.005"] = {
		"spreads one hand, thumb to little finger, measures {g:his|her} own forearm with it, and does it a second time, as the High Order likes things done.",
		"follows the stitches of a hem with a fingertip, lips moving, loses the count near the end and goes back to the first one without complaint.",
	},
	["race.skyborne.muse.w38.high.006"] = {
		"The Alliance has monuments to wars we never heard of. I read the names slowly, all of them. It's the least a latecomer can do.",
		"They were burying friends together long before we signed anything. I try to remember it before I offer an opinion.",
		"We joined last, and they've already made room for us. I'd like us to have earned it by the time somebody asks.",
	},
	["race.skyborne.muse.w38.high.007"] = {
		"A banner for the king, a banner for the city, a banner for the regiment. Who does all the washing?",
		"I tried marching in step. It went well until I started counting and corrected the drummer.",
		"The Alliance salutes anything that stands still long enough. I've begun saluting back, to be safe.",
	},
	["race.skyborne.muse.w38.high.008"] = {
		"A human clerk turned my form around and tapped the line I'd missed. No word, no smile. I could have hugged him.",
		"I'm told there are clerks in Stormwind who sharpen three quills before they write a date. I'd trust such people with my house.",
	},
	["race.skyborne.muse.w38.high.009"] = {
		"traces a word on {g:his|her} own palm with a fingertip, stops halfway through, and strikes it out with one neat line.",
		"draws a careful line under nothing, considers it, and adds a second line for emphasis.",
	},
	["race.skyborne.muse.w38.high.010"] = {
		"I argued with a Windshaper about a bridge for two hours. We agreed on everything. That was the annoying part.",
		"The Windshapers say we'd ask a door for its papers before opening it. And whose door is it, may I ask?",
		"Ask a Windshaper how far it is and you get a feeling. Ask us and you get a number. You're late either way.",
	},
	["race.skyborne.muse.w38.high.011"] = {
		"Somebody once wrote a seven that looked like a one, and the High Order built on the one for generations. I think of it whenever a thing seems obvious.",
		"A wrong figure in a beautiful hand travels further than a right one in a scrawl. We have proof. We have shelves of it.",
		"The error was found by a girl who was only there to sweep. They thanked her, and then they asked who else she had told.",
	},
	["race.skyborne.muse.w38.high.012"] = {
		"The order measured everything it could think of, and what went wrong was the thing nobody had thought of. I've yet to see that sentence in a report.",
		"Some of our oldest pages say only this: observed, not understood. I used to skip them. Now they're the ones I trust.",
		"We have whole volumes on the silence of the wind spirits: dates, places, who noticed first. Under the heading for causes, somebody left the page white. I respect that.",
	},
	["race.skyborne.muse.w38.high.013"] = {
		"begins a sentence, goes back to add a condition, then a condition on the condition, and finally abandons the lot.",
		"murmurs two versions of the same report, the honest one and the one for the committee, and frowns at how little they share.",
	},
	["race.skyborne.muse.w38.home.001"] = {
		"My aunt and my grandmother make the same stew, and each calls the other one's an accident. I've praised both. I value my skin.",
		"There's a quarrel in my family about when the onions go in. It was running before I was born. I've eaten on both sides and never testified.",
		"I knew my grandmother's flatbread by heart. Then my aunt corrected it, and a cousin corrected my aunt. Now I know three ways to burn it.",
	},
	["race.skyborne.muse.w38.home.002"] = {
		"My uncle kept a place for me in his workshop long after I'd said no. He never mentioned it. I only noticed that one peg on the wall stayed empty.",
		"I could have learned joinery from my uncle. I think of it whenever a drawer shuts well: there goes a quiet life, and it runs smoothly.",
	},
	["race.skyborne.muse.w38.home.003"] = {
		"I learned to walk in a cousin's boots, two sizes too big. The long stride stayed.",
		"Nothing I wore as a child was new. I was the fourth owner of everything, the jokes included.",
		"When a sleeve covers my whole hand I feel looked after. Blame the cousins who wore it first.",
	},
	["race.skyborne.muse.w38.home.004"] = {
		"Mine was the bed by the stairs. I knew everyone in the house by the way they climbed, and I knew who went softly so as not to wake me.",
		"The bed by the stairs was the worst in the house: every late foot went past my head. I've had better ones since, and slept worse in them.",
	},
	["race.skyborne.muse.w38.home.005"] = {
		"Whoever cooks doesn't wash. It's the only law I've ever seen obeyed at table.",
		"I'll do the washing up. I do it badly, I warn you, so I'm only ever asked once.",
		"Whoever dirtied eleven pots to boil two onions can go and find the rag.",
	},
	["race.skyborne.muse.w38.home.006"] = {
		"starts on a piece of family gossip, bites it off with visible effort, and looks proud of the restraint.",
		"leans in as though to confide something, then straightens up. The secret, it seems, is safe for now.",
	},
	["race.skyborne.muse.w38.home.007"] = {
		"The man who mended pots lent his tools to anybody, once. If they came back clean, he lent them twice. I've met few judges as fair.",
		"Give it back cleaner than you got it. I keep to that with hammers, with combs and, when I can manage it, with trust.",
		"There's a neighbor whose awl I never returned. I've put it off so long that now I'd have to bring a story along with it.",
	},
	["race.skyborne.muse.w38.home.008"] = {
		"A cousin owes me nine silver. I'd pay ten to stop hearing why.",
		"I lent money to family once. It's being repaid in advice, with interest.",
	},
	["race.skyborne.muse.w38.home.009"] = {
		"My cousin was better than me at everything, and kind about it, which left me nothing to hold against her. I did look. I looked for a long time.",
		"I envied a cousin her handwriting, her patience and her blue cloak. I only confessed to the cloak. It was the one thing of the three she could lend me.",
	},
	["race.skyborne.muse.w38.home.010"] = {
		"The first coin I was handed down here had such a stern face on it that I turned it over, hoping for a better mood on the back.",
		"My first copper down here went on a bun. I stared so long at the little picture that the baker asked if I meant to pay or to marry it.",
		"Little metal disks with a picture on, and folk here lose sleep over them. I studied my first handful for the secret. It was mostly thumbprints.",
	},
	["race.skyborne.muse.w38.home.011"] = {
		"inspects a seam in {g:his|her} own sleeve, finds the stitches wandering, and turns the arm so that side won't show.",
		"tugs at a mended place near the elbow. It holds, and the astonishment is sincere.",
		"bites through a loose thread at the cuff, then keeps watch on the rest of the hem, which seems inclined to follow.",
	},
	["race.skyborne.muse.w38.home.012"] = {
		"marks out a dance with two fingers along one forearm: heel, toe, turn. Not one toe out of place.",
		"keeps time with one foot to a dance nobody is playing, and on the last beat adds the small flourish that only comes with practice.",
	},
	["race.skyborne.muse.w38.home.013"] = {
		"I dance very well. Nobody down here has asked, so I'm forced to mention it.",
		"Find me some music and I'll show you. It's the one thing from home that needs no explaining.",
	},
	["race.skyborne.muse.w38.home.014"] = {
		"Bread down here is soft and forgets itself in two days. The kind from home could chip a stair. I'd give a week's pay for one stale crust.",
		"I've praised three bakers down here for a hard crust, and all three apologized. I'll have to learn to admire the soft kind.",
		"They eat bread here too. What a relief that was. I might have every other manner wrong, but I'd know what to do with my hands at supper.",
	},
	["race.skyborne.muse.w38.home.015"] = {
		"In my family, I was the quiet one. Imagine the noise.",
		"I'm not shouting. We were seven at table, and this is how you got the salt.",
		"If I go silent, don't worry. If my aunt goes silent, leave the house.",
	},
	["race.skyborne.muse.w38.home.016"] = {
		"A letter home takes so long that I write about troubles already mended. When they worry, I'm well. When they're glad, something else has broken.",
		"I wrote home that I was eating properly. It wasn't true that day. I've eaten properly ever since, so it will be true by the time they read it.",
		"An answer from home, weeks late: my aunt, furious with a neighbor. They must have made peace long before I'd finished being angry for her.",
	},
	["race.skyborne.muse.w38.home.017"] = {
		"My family has a nickname for me. No, I won't tell you. It's a vegetable.",
		"Folk here shorten my name, and I let them. I only come running for the one they shout at home.",
	},
	["race.skyborne.muse.w38.home.018"] = {
		"runs under {g:his|her} breath through the names of a large family, stops at one, and winces at a birthday gone by.",
		"goes quite still, works out a date, and mutters good wishes to somebody absent, very much too late.",
	},
	["race.skyborne.muse.w38.home.019"] = {
		"Some people keep a portrait. I have the smell of lamp oil: my grandmother trimming the wick, saying it was late, and not sending me to bed.",
		"It doesn't take much. A little lamp oil on somebody's fingers, and I'm on the kitchen floor with everyone's legs going past.",
		"My grandmother's hands smell of lamp oil. I spilled some on mine once, and went the whole day without washing them.",
	},
	["race.skyborne.muse.w38.home.020"] = {
		"goes on scrubbing at a spot on one sleeve long after the spot is gone, thinking something through.",
		"works the knots out of {g:his|her} hair with patient fingers, as though each were a question and the trick was not to pull.",
	},
	["race.skyborne.muse.w38.home.021"] = {
		"I promised to write. Everyone who leaves does. But it was my aunt who packed the ink, so I'd have no excuse, and it weighs more than ink should.",
		"I'm behind on a promise to write home. It was no great oath. Only, far from here, someone asks every day whether anything has come.",
	},
	["race.skyborne.muse.w38.home.022"] = {
		"I was thoroughly spoiled as a child. It was lovely. I recommend it.",
		"My grandmother always saved me the crisp corner of the pie. I've been unbearable at table ever since.",
	},
	["race.skyborne.muse.w38.home.023"] = {
		"presses {g:his|her} lips together, to no avail, and laughs at something that could never be explained to anyone.",
		"holds a laugh in until {g:his|her} shoulders give it away, then studies {g:his|her} boots with great gravity.",
		"snorts with laughter and looks round at once for somebody else to blame.",
	},
	["race.skyborne.muse.w38.home.024"] = {
		"It took me half my childhood to learn to say sorry without explaining. The explaining is where the quarrel climbs back in.",
		"I owe somebody an apology. The words have been ready for a good while. It's crossing the room that I keep putting off.",
		"My mother used to say an apology should be short enough to get through while looking at the person. Mine still run a little long.",
	},
	["race.skyborne.muse.w38.home.025"] = {
		"Snore all you like. It's the silence that wakes me.",
		"If I talk in my sleep, don't answer. My cousins answered, and I've promised all sorts of things.",
		"We slept four to a bed. Give me a whole mattress and I'll keep to one corner, out of manners.",
	},
	["race.skyborne.muse.w38.home.026"] = {
		"I had one of the old things in my care once: a small clasp, worn smooth. I passed it on when I was asked. My thumb went looking for it for weeks.",
		"Handing on the old thing I'd looked after, I told its faults too: the hinge that sticks, the crack that's only a scratch. It sounded like a farewell.",
		"That heirloom was never mine. I kept it dry, and I passed it on. They praised the care. Nobody mentioned how slow I was to open my hand.",
	},
	["race.skyborne.muse.w38.home.027"] = {
		"We're a small people. Quarrel with one person and by supper you've quarreled with a great-aunt, two cousins and the woman who sells thread.",
		"So few of us, and nobody's a stranger. I used to find that comforting. It also means every fool I've offended knows where my grandmother lives.",
		"I've worked it out: there's no one on Zephras I could insult without having to apologize to a relative of theirs.",
	},
	["race.skyborne.muse.w38.wind.001"] = {
		"My neighbor at the rites always heard something. Always. Usually that the rest of us should sit further back.",
		"You can tell the ones who only pretend to have heard an answer. It comes in full sentences, and it agrees with them.",
		"I said I'd heard nothing, and the whole circle looked at me as though I'd spilled the milk. Two of them told me afterwards, in private, that neither had they.",
	},
	["race.skyborne.muse.w38.wind.002"] = {
		"Patience is a trade like any other. You're bad at it for ages, your back hurts, and nobody notices the day you get good.",
		"I was taught to sit and listen with no promise of anything. I complained every time. It may be the most useful thing anyone ever gave me.",
		"Some Windshapers wait the way other people knit: the hands stay calm, and something gets longer. Mine are still learning.",
	},
	["race.skyborne.muse.w38.wind.003"] = {
		"I'm angry with the wind spirits. There, I've thought it. My elders talk of sorrow and of trials. I'm angry, the way you are with a friend who left without a word.",
		"They carried our people out of the ruin of everything, and then one day, nothing. Who saves somebody and then stops speaking to them?",
		"No farewell, no reason given. I could forgive the spirits their silence, I think. What I can't forgive is how ordinary that day was until we noticed.",
	},
	["race.skyborne.muse.w38.wind.004"] = {
		"An old orc told me his people lost their spirits once, through their own fault, and found them afterwards. I asked how long it took. He poured me a drink instead.",
		"Orcs know what it is to call and get nothing back. Not one of them has told me to have faith. They shifted along and made room by the fire.",
		"I keep asking orcs how the spirits came back to them. The stories never match. The look on their faces when they get to that part always does.",
	},
	["race.skyborne.muse.w38.wind.005"] = {
		"A tauren once took so long to answer me that I finished my bread. It was a good answer. My elders would have adopted him.",
		"Give a Windshaper and a tauren two days and they'll agree on when to set out. Both of us thought we'd been rather hasty.",
	},
	["race.skyborne.muse.w38.wind.006"] = {
		"Trolls talk to their dead as if through a door: a little loud, and sure of being heard. I listened to one for a good while. I was envious, and ashamed of it.",
		"I told a troll that our spirits had stopped answering. He asked, quite kindly, what we'd done to them. I've been going over the list ever since.",
	},
	["race.skyborne.muse.w38.wind.007"] = {
		"We joined the Horde late, I know. Save me a seat by the fire and tell me which jokes I've missed.",
		"In the Horde, people say what they think. In my order that takes a pot of tea and two silences.",
		"An orc called me a stubborn fool and passed me the bread. I believe that makes us friends.",
	},
	["race.skyborne.muse.w38.wind.008"] = {
		"My cousins in the High Order write everything down. Just don't ask them where they put it.",
		"I have an uncle in the High Order. He and I have been discussing the same fence since I learned to talk.",
	},
	["race.skyborne.muse.w38.wind.009"] = {
		"I knew a man who swore the skysight showed him everything. It never did show him the low beam.",
		"When someone shouts about having the skysight, I hold on to my purse.",
		"The seers of my order that I trust mostly say maybe. If one of them gives you a date, walk away.",
	},
	["race.skyborne.muse.w38.wind.010"] = {
		"Can I tell you something? I never heard the wind spirits. Not even before they went quiet.",
		"I've sat through every rite they called me to, and I couldn't swear to you that anyone was there.",
		"Please don't repeat this to my elders. Some days I only listen for the spirits out of good manners.",
	},
	["race.skyborne.muse.w38.wind.011"] = {
		"starts on the opening words of a Windshaper rite under {g:his|her} breath, loses the third line, and goes back to the first in no hurry at all.",
		"goes quiet and listens hard, then carries on, unruffled, like a person with long practice at hearing nothing.",
		"holds both palms open the way {g:his|her} elders taught, waits, frowns at the left one, and gives the whole business another honest try.",
	},
	["race.skyborne.muse.w38.wind.012"] = {
		"tries out an orcish oath in a low voice, finds it short of gravel, and tries it once more from the belly.",
		"goes over a few words of Orcish, polite ones first, then the ones the orcs taught {g:him|her} with a suspicious amount of laughter.",
	},
	["race.skyborne.muse.w38.wind.013"] = {
		"gives the wind spirits their thanks in a murmur, every word of it, though for years there has been no sign that it arrives.",
		"says a few quiet words in Darnassian to the spirits who once carried {g:his|her} people, and looks no sadder than usual afterwards.",
	},
	["race.skyborne.subzone_enter.w38.ground.001"] = {
		"{subzone}. My grandmother had a rule for other people's places: touch nothing, praise one thing, and mean it.",
		"Go in slowly, with your hands in plain view. It works on strangers. It may work on {subzone}.",
		"{subzone}. Before I'm anybody's trouble, I can at least be somebody's guest.",
	},
	["race.skyborne.subzone_enter.w38.ground.002"] = {
		"{subzone}. Who names these places, and what sort of day was he having? Usually you can guess.",
		"I asked two people how to pronounce {subzone}, and came away with three answers.",
		"Half the names on the ground are complaints and the rest are boasts. {subzone}: I'm still making up my mind.",
	},
	["race.skyborne.subzone_enter.w38.ground.003"] = {
		"So this is {subzone}. I'd pictured it quite differently, and I was rather pleased with my version.",
		"{subzone}? Then I've been saying it wrong to everyone I asked. That explains the long way round.",
	},
	["race.skyborne.subzone_enter.w38.ground.004"] = {
		"{subzone}. Nobody get up on my account. I've come for a look round.",
		"Anybody in? No? Then it doesn't matter that I came in by the wrong side.",
	},
	["race.skyborne.subzone_enter.w38.ground.005"] = {
		"The first thing I learn about a place is its smell, and it's the first thing I stop noticing. One good sniff for {subzone}, then, while it lasts.",
		"{subzone}. In a minute my nose will have got used to it. Best pay attention now.",
	},
	["race.skyborne.subzone_enter.w38.ground.006"] = {
		"{subzone}. Most of the people I grew up with will never stand here. I look a little longer, on their behalf.",
		"Whoever was born around {subzone} may have gone a whole life without hearing of us. I'd have liked to be introduced.",
		"{subzone}. One more name for my uncle, who always wants the names and never the stories.",
	},
	["race.skyborne.subzone_enter.w38.ground.007"] = {
		"{subzone}. Which side is the front? I'd hate to arrive by the back.",
		"Let me guess: {subzone} is at its best in some other season. I'm always told that.",
		"I said I'd find it with no help at all. My thanks to the four people who pointed.",
	},
	["race.skyborne.subzone_enter.w38.ground.008"] = {
		"slows on reaching {subzone}, tugs {g:his|her} clothes straight, and goes in like a guest who has come a little early.",
		"comes into {subzone} by the side rather than straight down the middle, looking at everything and touching nothing.",
	},
	["race.skyborne.subzone_enter.w38.ground.009"] = {
		"says the name of {subzone} under {g:his|her} breath in two different ways, and goes in without choosing.",
		"looks {subzone} over twice: once for {g:himself|herself}, and once for some cousin who will want to hear everything.",
	},
	["race.skyborne.subzone_enter.w38.ground.010"] = {
		"{subzone}. I'd wager there's somebody who loves this spot, or curses it daily. I'd be glad to hear either one.",
		"Quietly, now. I'd like to hear {subzone} before it hears me.",
	},
	["race.skyborne.subzone_enter.w38.ground.011"] = {
		"{subzone}. Good. I was starting to think I'd made it up.",
		"Here, then. Has it always been this size?",
		"{subzone}, and I've come with empty hands. My mother would be mortified.",
	},
	["race.skyborne.subzone_enter.w38.high.001"] = {
		"{subzone}. On the order's maps there's a blank here. A courteous blank, with a thin frame around it.",
		"The High Order has no page on {subzone}. I'd better pay attention; one day I may be the source.",
	},
	["race.skyborne.subzone_enter.w38.high.002"] = {
		"says the name slowly, {subzone}, then spells it out under {g:his|her} breath, for the sake of some future copyist.",
		"slows down on entering {subzone}, looking about like a witness who'll be asked for details.",
	},
	["race.skyborne.subzone_enter.w38.wind.001"] = {
		"{subzone}. I listen first and look second, as the Windshapers taught me. It does make people think I'm lost.",
		"Ears before eyes, my elders always told me. So, {subzone}: let me hear what you sound like.",
	},
	["race.skyborne.subzone_enter.w38.wind.002"] = {
		"The Grand Skyseer would find something wise to say about {subzone}. All I've got is: well, look at that.",
		"So this is {subzone}. No vision led me here. I followed my feet, like everybody else.",
	},
	["race.skyborne.muse.w39.city.001"] = {
		"I still talk to the wind out of courtesy. Some replies take longer than others, I tell myself.",
		"Where I come from you learn early which way the air is leaning. I do it in my head while other people are talking to me.",
	},
	["race.skyborne.subzone_enter.w39.city.001"] = {
		"{subzone}. I'd have drawn it on the map from above, and left out everything that matters.",
		"On a map {subzone} is one word and a dot. I was raised to distrust dots. They're always bigger when you get down to them.",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "enUS", "base_social", [==[
	["race.skyborne.farewell.sky1.001"] = {
		"May the winds guide your path.",
		"Go well. And if the wind turns, turn with it.",
	},
	["race.skyborne.greet.sky1.001"] = {
		"Winds be with you.",
		"Gale's greetings, friend. That's how we say it where I'm from.",
	},
	["race.skyborne.farewell.w38.talk.001"] = {
		"Go safely. I'll think of you at odd moments, and always kindly.",
		"Farewell for now. Leave something unfinished here, so that you'll have to come back.",
	},
	["race.skyborne.farewell.w38.talk.002"] = {
		"Off you go, then. I'm no good at this part, so be quick about it.",
		"Until next time. I'll have a better coat and you'll have a longer story.",
	},
	["race.skyborne.greet.w38.talk.001"] = {
		"Good day to you. Sit, stand, complain, as you like.",
		"Hello there. You look like someone with a better story than mine.",
		"Be welcome, wherever it is we are.",
	},
	["race.skyborne.greet.w38.talk.002"] = {
		"Well met. My name's a difficult one; say it however you can, and I'll turn around.",
		"Greetings. I was taught a longer one, but down here everyone leaves before the end.",
		"Good day to you, and to whoever is keeping your supper warm.",
	},
	["race.skyborne.jest.w38.talk.001"] = {
		"I asked a tailor for something timeless. He made me a coat and wouldn't say when it would be ready.",
		"My cousin is so polite that he knocks before going out. Some days he waits for an answer.",
	},
	["race.skyborne.jest.w38.talk.002"] = {
		"I have a gift with money. I've never once been caught with any.",
		"Two cooks tasted my bread. One asked for the recipe. The other asked for a witness.",
	},
	["race.skyborne.pray.w38.talk.001"] = {
		"To the ones who went silent: I'm not asking for an answer. Only know that somebody still speaks to you.",
		"Winds, if you can't speak, then only stay. We'll do the talking for a while.",
		"To nobody in particular: look after the ones I can't reach. I'll see to those I can.",
	},
	["race.skyborne.thanks.w38.talk.001"] = {
		"Thank you. I'll remember it longer than you will.",
		"That was kind. I don't say so lightly, and I won't say it loudly.",
		"You have my thanks, the whole of it. I've kept none back for later.",
	},
	["race.skyborne.thanks.w38.talk.002"] = {
		"Thanks. I keep careful accounts of favors, and you've just spoiled my neatest page.",
		"Much obliged. My grandmother would bake you something for this. You're safer with my thanks.",
	},
	["race.skyborne.thanks.w38.talk.003"] = {
		"Thank you. Down here it's the word I've worn out fastest, and I'm glad of it.",
		"My thanks. I've met more kindness on these roads than I was told to expect.",
	},
	["race.skyborne.toast.w38.talk.001"] = {
		"To those who kept a place for us, and to those who'll find we've kept one for them!",
		"To bad suppers in good company! May nobody remember the supper!",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "enUS", "base_world", [==[
	["race.skyborne.quest_complete.sky1.001"] = {
		"Done. At home the elders would have put it to a vote first.",
		"There, finished. Tell them it was the elf who points at the sky when people ask for home.",
	},
	["race.skyborne.journey.w38.care.001"] = {
		"The air I trust completely. It's the buckle I have questions about.",
		"Height, fine. Speed, fine. Sitting on someone I haven't been introduced to: that's the part that worries me.",
		"I grew up over a longer drop than this. We had the decency not to strap a chair to it.",
	},
	["race.skyborne.journey.w38.care.002"] = {
		"We haven't met. I'm the one who'll be apologizing at every turn.",
		"You know the way, I know how to keep quiet. We'll get along.",
	},
	["race.skyborne.journey.w38.care.003"] = {
		"For a little while nothing around me needs translating. I'd forgotten how tired the rest of it makes me.",
		"My shoulders come down by themselves in the air. I never notice I've been holding them up until the ground is gone.",
		"Up here is the nearest thing I have to a kitchen where I know every drawer in the dark.",
	},
	["race.skyborne.journey.w38.care.004"] = {
		"sits quite at ease in the rushing air, and grips the saddle with both hands all the same.",
		"looks down with plain pleasure, then at the stirrup with plain suspicion.",
	},
	["race.skyborne.journey.w38.care.005"] = {
		"Born in the sky, and my stomach is still somewhere behind me. This stays between me and the beast.",
		"It mustn't get out that one of us gets sick in the air. I'll look thoughtful until it passes.",
		"I was prepared for everything except the turns. My uncle gets dizzy on a ladder; I owe him an apology.",
	},
	["race.skyborne.journey.w38.care.006"] = {
		"They charge for the air here. I've paid, I'm only mentioning it.",
		"Good flight, beast. Whatever they ask for you, I hope you see some of it.",
	},
	["race.skyborne.journey.w38.care.007"] = {
		"lands lightly enough, then gets a boot caught in the stirrup and has to reason with it.",
		"holds out a flat palm to the beast, unsure of the custom, and gets it back with all its fingers.",
		"smooths {g:his|her} tangled hair with both hands before facing whoever might be looking.",
	},
	["race.skyborne.journey.w38.care.008"] = {
		"The flight I understood. Now come the faces, and the small wait while they work out what I am.",
		"Landing is the lonely part. In the saddle I only had to hold on. Here I'll have to be somebody, and I'm never sure who they're expecting.",
	},
	["race.skyborne.journey.w38.high.001"] = {
		"No form, no witness, no signature. I was simply put on a beast and sent off. The High Order would need a week to approve this.",
		"The saddle creaks, the beast knows the route, and nobody has told me the margin of error.",
	},
	["race.skyborne.journey.w38.high.002"] = {
		"climbs down, checks that everything which set off has also arrived, and only then lets go of the saddle.",
		"informs the beast, quite gravely, that the flight will be described in the records as satisfactory.",
	},
	["race.skyborne.journey.w38.wind.001"] = {
		"My order is named after the wind, and here I am, holding on with both knees.",
		"A Windshaper ought to look serene up here. I suspect it's mostly a matter of keeping your mouth shut.",
	},
	["race.skyborne.journey.w38.wind.002"] = {
		"I listened the whole way, as we Windshapers do. There was only the beast's breathing, and it was better company than I expected.",
		"Landed. Part of me still thinks the spirits might speak to a Windshaper up there, where there's less noise. They didn't. My legs need a moment.",
	},
	["race.skyborne.quest_complete.w38.high.001"] = {
		"Done. Is there a form to sign? There's usually a form to sign.",
		"Finished, and with the steps in the right order. I'd like that on record, please.",
		"That's settled. If the Alliance wants it in three copies, the Alliance can bring the ink.",
	},
	["race.skyborne.quest_complete.w38.high.002"] = {
		"The High Order has no procedure for any of that. I did what seemed right, in the order it seemed right, and it came out whole.",
		"My instructors would ask which method I followed. The one where you begin, and then go on until it's done.",
		"I kept wishing for the page that explains how. Then I got too busy to wish for it, and the thing got done.",
	},
	["race.skyborne.quest_complete.w38.high.003"] = {
		"ponders where the finished job ought to be filed, and settles on two places, with a reference from one to the other.",
		"ticks off something only {g:he|she} can see and waits a moment, as one waits for ink to dry.",
	},
	["race.skyborne.quest_complete.w38.home.001"] = {
		"I did part of it twice. The first go would have passed, and that was just what was wrong with it.",
		"My first try was good enough for anybody but me. That's where the time went.",
		"No one will know I did the middle over from scratch. I know, though, and I'm a terrible gossip.",
	},
	["race.skyborne.quest_complete.w38.home.002"] = {
		"They don't know my family here, or my street, or whether I was a good child. They know I said I would, and I did. It's a start.",
		"A stranger has no family name to vouch for anything, only a word kept. It costs a little sweat, and nothing else I own would buy as much.",
	},
	["race.skyborne.quest_complete.w38.home.003"] = {
		"Done, and for people I'd never have met if I'd stayed at home.",
		"Finished. My cousins, who've seen me hide from chores, wouldn't believe a word.",
		"That's settled. I'm nobody's relation down here, so they'll have to judge me by the work.",
	},
	["race.skyborne.quest_complete.w38.home.004"] = {
		"When you work for relatives you never finish; at best you're excused. This job had an end. I could get used to that.",
		"In my family nobody says a job is done. They say: while you're up. This one simply stopped, and I was still waiting for the rest.",
	},
	["race.skyborne.quest_complete.w38.home.005"] = {
		"If there's pay, it's spent: a third on boots, a third on supper, a third to the cousin I owe. And I've put nothing by.",
		"Half for what I need, half to save, half for something silly. For some reason I was never given the household accounts.",
		"Whatever it pays, I've already divided it four ways in my head, and the boots keep winning.",
	},
	["race.skyborne.quest_complete.w38.home.006"] = {
		"It does me good to be useful. I don't say so; it sounds like something embroidered on a cushion. It's true all the same.",
		"While the job lasted, I knew what my hands were for. I'd like to remember it a little longer than that.",
		"Something needed doing, and I was a person who could do it. There are greater kinds of happiness. I haven't missed them much.",
	},
	["race.skyborne.quest_complete.w38.home.007"] = {
		"There. I can't leave things half done: breakfast, arguments, this.",
		"Finished. A job left in the middle follows me about and stares.",
	},
	["race.skyborne.quest_complete.w38.home.008"] = {
		"A trifle, really. Feel free to contradict me.",
		"Oh, anyone could have done it. Perhaps not quite so well, that's all.",
		"No compliments, please. One at most, in good taste.",
	},
	["race.skyborne.quest_complete.w38.home.009"] = {
		"unknots slowly, from the neck down to the hands, and seems only now to notice how tightly wound {g:he|she} was.",
		"unclenches {g:his|her} jaw, stretches ten stiff fingers and, for once, is in no hurry.",
		"shuts {g:his|her} eyes a moment, the way one sets down something heavy.",
	},
	["race.skyborne.quest_complete.w38.home.010"] = {
		"Finished. Quick, somebody look, before it comes undone.",
		"Done. I'm available, but don't spread it around.",
	},
	["race.skyborne.quest_complete.w38.home.011"] = {
		"The job's done and my feet would like a word with me. It's one I learned from an uncle, and it isn't repeatable.",
		"My head is proud of me. My feet have asked not to be included.",
		"Wanted: a chair, a basin, and nobody asking how it went until I've had both.",
	},
	["race.skyborne.quest_complete.w38.home.012"] = {
		"No song will mention this one. Just as well. Songs get the details wrong, and I took trouble over the details.",
		"The things that keep a house standing go untold: who filled the lamps, who shut the door properly. This job belongs with those, and I'm glad of it.",
		"It'll be forgotten by the next meal. It needed doing, though, and it was done with care. I'd be content to have that said of a whole life.",
	},
	["race.skyborne.quest_complete.w38.home.013"] = {
		"smooths down both sleeves, sets {g:his|her} collar straight, and waits to be praised or, failing that, fed.",
		"dusts off {g:his|her} palms, inspects them, and dusts them a second time for the look of it.",
	},
	["race.skyborne.quest_complete.w38.home.014"] = {
		"This goes in the letter home, a little bigger than it was. If I wrote only that I work and get tired, they'd worry.",
		"I wish my aunt could have seen it. She'd have found the one corner I rushed, and then told the whole street.",
		"Whom do I tell? I had half turned to say it to someone who is a very long way from here.",
	},
	["race.skyborne.quest_complete.w38.home.015"] = {
		"says something short and satisfied in the language of {g:his|her} childhood, then checks whether anyone needs it translated.",
		"murmurs a word from home over the finished job, low and fond, the sort that loses its salt in any other tongue.",
	},
	["race.skyborne.quest_complete.w38.home.016"] = {
		"Slow to start, quick to finish: that's my uncle's rule for shelves. It seems to hold for most things that aren't shelves.",
		"I begin badly, grumble through the middle and finish well. Anybody who wants to watch should come late.",
	},
	["race.skyborne.quest_complete.w38.home.017"] = {
		"Done, as promised. Spell my name however it comes easiest.",
		"Finished. If anyone else is needed, I'm usually about, getting lost on purpose.",
		"There. One more door down here I can knock at without saying where I'm from.",
	},
	["race.skyborne.quest_complete.w38.home.018"] = {
		"It's done. I gave my word here, and here I want it to be worth something.",
		"Finished. Everyone who'd have scolded me for doing it badly is far away. I did it well all the same.",
	},
	["race.skyborne.quest_complete.w38.home.019"] = {
		"has the look of a guest who has washed a plate in someone else's house and hopes it went back on the right shelf.",
		"straightens up, a little less of a stranger than before.",
		"permits {g:himself|herself} a small smile, the kind meant for people who aren't here to see it.",
	},
	["race.skyborne.quest_complete.w38.home.020"] = {
		"Done, and I only had to be told once. My reputation may never recover.",
		"Finished! And nobody even had to bribe me with pie.",
		"All in order. Let it be known that I complained only on the inside.",
	},
	["race.skyborne.quest_complete.w38.wind.001"] = {
		"Done by feel, the way I was taught. My High Order cousins would have wanted a diagram, and then a better diagram.",
		"No plan, no notes, no measurements, and it's finished all the same. I'd pay for a certain High Order cousin to hear about it.",
		"I guessed twice and asked once. Among the Windshapers I know, that counts as a method.",
	},
	["race.skyborne.quest_complete.w38.wind.002"] = {
		"Finished! Among orcs, this is where somebody bangs a mug and sings badly. I'm ready.",
		"Put it on the Horde's account. And spell Windshaper however you like, everyone does.",
		"One more job done by the latecomers. We'll catch up with the rest of the Horde yet.",
	},
	["race.skyborne.quest_complete.w38.wind.003"] = {
		"No spirit told me whether it was the right thing to do. I used to believe one would. I did it with care, and care will have to serve.",
		"My elders used to wait for a sign before they called a thing finished. No signs come now, so I say it myself: it's finished.",
	},
	["race.skyborne.quest_progress.w38.care.001"] = {
		"One part done. The rest is looking at me like a pile of dirty dishes.",
		"Some of it finished. I'd celebrate, but I know myself: I'd celebrate until the rest was late.",
		"That's a piece of it. My habit is to do the easy piece first and call it strategy.",
	},
	["race.skyborne.quest_progress.w38.care.002"] = {
		"Part of it's done, and done properly. The rest deserves the same.",
		"I gave my word to strangers, so it has to be a whole one. On with the rest.",
	},
	["race.skyborne.quest_progress.w38.care.003"] = {
		"All done. Now to get back to whoever asked, by roads named by people who clearly never walked them.",
		"That's everything. Back I go, to explain it in my best accent, twice.",
		"Finished. The work I can do. It's the reporting that wears me out, with strangers waiting while I look for the word.",
	},
	["race.skyborne.quest_progress.w38.care.004"] = {
		"goes through the whole job under {g:his|her} breath, finds nothing missing, and looks faintly suspicious.",
		"straightens {g:his|her} clothes before turning back, because finished work ought to arrive looking finished.",
		"allows {g:himself|herself} one small, private grin, then puts it away for the walk back.",
	},
	["race.skyborne.reputation_change.w38.ground.001"] = {
		"Somebody has put in a good word for me. I'd love to know which word, so I can go on deserving it.",
		"Liked a little better than before. I'm vainer about it than I'd care to admit.",
		"Somewhere my name came up and nobody made a face. That's how it begins.",
	},
	["race.skyborne.rest_enter.w38.ground.001"] = {
		"Everyone in these places seems to know where to stand. I'll pick whoever looks least annoyed and copy them.",
		"A rule I learned the costly way: find out what has to be paid for before you sit on it.",
		"I can stop keeping watch for a while. Or I can keep watch sitting down, which is a start.",
	},
	["race.skyborne.rest_enter.w38.ground.002"] = {
		"I'm stopping. If there's a rule against it, tell me once I've sat down.",
		"Is there a wrong place to sit? There's always a wrong place to sit.",
	},
	["race.skyborne.rest_enter.w38.ground.003"] = {
		"lets {g:his|her} belt out by one notch, and a good many miles seem to go with it.",
		"stops walking like someone who is expected elsewhere. It takes a few paces to wear off.",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "enUS", "base_spells", [==[
	["race.skyborne.attack.w38.blade.001"] = {
		"Excuse me!",
		"Pardon the haste!",
		"Do mind yourself!",
	},
	["race.skyborne.attack.w38.blade.002"] = {
		"Your turn. Be quick!",
		"That was practice. Here's the lesson!",
		"Too slow? Try this one!",
	},
	["race.skyborne.attack.w38.blade.003"] = {
		"Elbow in. Better.",
		"Strike, step, breathe. Don't stop to admire it.",
	},
	["race.skyborne.attack.w38.blade.004"] = {
		"keeps count in Darnassian, one number to each move.",
		"moves, and has already changed feet.",
		"hisses through {g:his|her} teeth with the effort.",
	},
	["race.skyborne.attack.w38.blade.005"] = {
		"I can keep this up!",
		"There's plenty more where I learned that one!",
	},
	["race.skyborne.buff.w38.care.001"] = {
		"Buckle, strap, knot, pocket. The pocket has nothing to do with safety. I just like to know it's shut.",
		"I check everything twice, except the thing that comes loose. I'd love to know how it chooses.",
		"All in order. I said the same the time I set out with my belt on inside out.",
	},
	["race.skyborne.buff.w38.care.002"] = {
		"stands a moment with both hands at rest, until every fold of cloth has found its place.",
		"tugs at each knot, leaves the one at the collar for last, and lowers {g:his|her} hands only then.",
	},
	["race.skyborne.buff.w38.care.003"] = {
		"A rope maker I knew tested every knot with his eyes closed. Eyes, he said, are too easily pleased. I close mine.",
		"I get ready slowly when I'm afraid and quickly when I'm not. Slowly, this time.",
		"There's a quiet in getting ready that I've grown fond of. Nothing has gone wrong yet.",
	},
	["race.skyborne.buff.w38.care.004"] = {
		"Ready. If I look nervous, that's just my face getting into position.",
		"That should do. The roads down here eat bootlaces, so mine have a double knot.",
	},
	["race.skyborne.buff.w38.care.005"] = {
		"It's nobody's blessing but mine, {target}. It's small, and it's well meant.",
		"May your knots hold, and your temper, and the friends beside you.",
		"Others would tell you to go carefully, {target}. I'm telling you to come back.",
	},
	["race.skyborne.buff.w38.care.006"] = {
		"Don't thank me, stand up straight. It sits better that way.",
		"You'll feel a bit taller, {target}. You aren't. Mind the doorways all the same.",
	},
	["race.skyborne.heal.w38.care.001"] = {
		"I'm a terrible patient. I ask how long it'll take, then I get up halfway through.",
		"I give other people such sensible advice about resting. Listen to me now, already planning where to walk.",
		"One half of me is mending. The other half wants to know what's keeping it.",
	},
	["race.skyborne.heal.w38.care.002"] = {
		"My aunt had a cure for everything: hot vinegar and her opinion. The vinegar was optional.",
		"At this point my aunt would bring vinegar, onions and a full account of what I did wrong.",
	},
	["race.skyborne.heal.w38.care.003"] = {
		"presses a palm flat over the sore place and waits, the way one waits beside a child who won't say what's wrong.",
		"bends each finger in turn, slowly, and stays longest on the one that was late to answer.",
		"goes very quiet while the pain makes up its mind, eyes on nothing in particular.",
	},
	["race.skyborne.heal.w38.care.004"] = {
		"Nobody down here knows which stories to tell me while it hurts. I tell them to myself, and I skip the sad ones.",
		"Back home someone would be holding my elbow and talking about the price of flour. I never guessed that was half the cure.",
	},
	["race.skyborne.heal.w38.care.005"] = {
		"If it must leave a mark, let it be a handsome one. Somewhere I can show it without taking off a boot.",
		"First thought: will I be all right? Second thought, a little too close behind: will it show?",
		"Should this turn into a scar, I'd like a say in the shape.",
	},
	["race.skyborne.heal.w38.care.006"] = {
		"People drink this down here without pulling a face. I still pull the face.",
		"Bitter, then sweet, then a third thing I refuse to discuss.",
	},
	["race.skyborne.heal.w38.care.007"] = {
		"drinks it in one go and only then sniffs the bottle, which is the wrong order.",
		"holds the bottle upside down until the last drop gives in, purely on principle.",
		"swallows, shuts both eyes tight, and puts the cork back in the empty bottle out of sheer good manners.",
	},
	["race.skyborne.heal.w38.care.008"] = {
		"Whoever stands over a pot to brew these never learns who'll need the last drop. A strange trade. A kind one, I think.",
		"All those hours of picking, drying and stirring, and it's gone in two swallows. I try at least to notice the second.",
	},
	["race.skyborne.heal.w38.care.009"] = {
		"Not too tight, not too loose. That's everything I know, and I'm already nervous about the knot.",
		"I learned this on my cousins' knees and elbows. They complained less than I do.",
	},
	["race.skyborne.heal.w38.care.010"] = {
		"Round, and under, and round. I was taught to start below the hurt and come up to it gently, the way you'd bring bad news.",
		"Clean side in. Hands slower than the fear. The rest is just cloth.",
		"There's always a moment, with the first turn of linen, when I have to look properly. So I look.",
	},
	["race.skyborne.heal.w38.care.011"] = {
		"Warmth first, then the ache, then the tiredness I'd been keeping outside. All right. Let them in, and no pushing.",
		"It eases from the outside in. The deepest part lets go last, like a fist somebody forgot to open.",
	},
	["race.skyborne.heal.w38.care.012"] = {
		"Quit fidgeting, {target}. You can be brave when I'm finished.",
		"No, don't tell me it's nothing. I can see it from here, and I'm not even trying.",
		"Look at me, {target}, not at it. There. And grumble all you like, I find it reassuring.",
	},
	["race.skyborne.heal.w38.care.013"] = {
		"The bill for this will be enormous. I'll never send it, but I want you to know the sum.",
		"That's one you owe me, {target}. I'm told that down here it means a drink.",
	},
	["race.skyborne.heal.w38.care.014"] = {
		"I'm going to keep talking, {target}. You don't have to listen. Just stay where my voice is.",
		"You're doing well. I say that to everyone, and this time I mean it.",
		"Lean on me if you need to. I'm stronger than I look, and I won't let go.",
	},
	["race.skyborne.heal.w38.care.015"] = {
		"These hands learned on scraped cousins, with dirty water and a lot of shouting. They remember what matters: be gentle, and don't stop halfway.",
		"My own troubles go quiet when I'm busy with someone else's pain. It can't be a virtue. It's too much of a relief.",
		"I never learned to look at a hurt without looking at the face above it. It makes me slower, and I've stopped being sorry for that.",
	},
	["race.skyborne.heal.w38.care.016"] = {
		"talks the whole way through in a low, even voice, mostly about a leaking roof, so that the hurt has something else to listen to.",
		"warms both hands against each other before reaching out, and asks permission with a look.",
	},
	["race.skyborne.heal.w38.care.017"] = {
		"Nobody down here asks where I learned this. Just as well: the honest answer involves a cousin, a ladder and a great deal of guessing.",
		"They let me do this without knowing my family, my teachers or my handwriting. I find that very brave of them.",
	},
	["race.skyborne.heal.w38.care.018"] = {
		"Walk a little, {target}, so I can admire my work.",
		"If it still hurts, tell me. If it itches, tell somebody else.",
		"You'd do the same for me. Don't answer too quickly, I'm fond of believing it.",
	},
	["race.skyborne.rezother.w38.care.001"] = {
		"Slowly. You've been a long way off. Nobody expects you to talk.",
		"There you are. Stay down as long as you need to; I'm here.",
		"That's my hand. Take it, and take your time.",
	},
	["race.skyborne.rezother.w38.care.002"] = {
		"My hands were steady until it worked. Look at them now.",
		"First the fingers move, then comes the frown. I've never been so pleased to see anyone annoyed.",
		"I was sure I'd get a word wrong. Perhaps I did. It was enough anyway.",
	},
	["race.skyborne.travel.w38.ground.001"] = {
		"The stone takes me to an inn, and not to my family. I've had to explain that to my family.",
		"All that walking, undone by a pebble. My feet would like a word with my pocket.",
		"Somebody behind a counter is about to say 'you again'. I find I'm looking forward to it.",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "enUS", "base_life", [==[
	["race.skyborne.levelup.w38.blade.001"] = {
		"The thing I always got wrong just came out right, while I was thinking about lunch.",
		"My feet have started doing it without consulting me. So those dull hours went somewhere after all.",
	},
	["race.skyborne.levelup.w38.blade.002"] = {
		"Stronger! I have a cousin who won't believe a word of it.",
		"My clothes fit differently. So does my opinion of myself.",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "enUS", "base_context", [==[
	["race.skyborne.npc_meet.w38.high.001"] = {
		"May I look at the entry? I trust you completely. I just enjoy a well kept column.",
		"Sign here, here, and here as well? Gladly. The High Order would adore you.",
		"I've listed everything twice, by size and by date. Use whichever you prefer.",
	},
	["race.skyborne.npc_meet.w38.high.002"] = {
		"{other} tells things out of order: the point, then the reasons, then a name I needed at the start. I do the sorting as I listen. Habit of the order.",
		"I'd have put half of this in footnotes. Probably the half that matters.",
		"In the High Order, this conversation would have needed a chairman. Here one simply talks. I'm less sure than I was that we're the clever ones.",
	},
	["race.skyborne.npc_meet.w38.high.003"] = {
		"A magister once corrected me before a full hall, and for a year I asked no questions. I lost a great deal that year. I'm going to ask.",
		"They taught us to say: I'm reviewing the matter. The harder sentence is: I've forgotten, show me. I'll try it now.",
	},
	["race.skyborne.npc_meet.w38.talk.001"] = {
		"My name has eight ways of being said at an inn, and none of them is mine. I answer to all eight. It gets me fed just as well.",
		"I say my name once, clearly, and wait. Innkeepers always write down something shorter. By now I'm fond of the short one.",
		"If I'm asked how it's spelled, somebody's supper is going to get cold.",
	},
	["race.skyborne.npc_meet.w38.talk.002"] = {
		"A corner bed, if there is one. I like a wall on two sides and nobody to apologize to.",
		"Whatever room is furthest from the singing. I'm poor company until I've slept.",
	},
	["race.skyborne.npc_meet.w38.talk.003"] = {
		"I can count this money. What I can't do is feel it leave. It might as well be buttons.",
		"Is nine silver a lot for a belt? I've decided to look slightly insulted, whatever the number is.",
		"Everyone but me seems to know what a loaf ought to cost. I usually watch the other customers' faces and pay accordingly.",
	},
	["race.skyborne.npc_meet.w38.talk.004"] = {
		"picks up the cheapest thing on display, praises it warmly, and puts it back exactly as it was.",
		"starts with the smallest price and reads upward, with growing respect.",
	},
	["race.skyborne.npc_meet.w38.talk.005"] = {
		"I'm only looking. I should warn you that it's the thing I do worst.",
		"Before I buy something out of pure politeness: what do you sell that I'd actually need?",
		"A cousin of mine can leave a shop in one sentence. I can't, so be kind.",
	},
	["race.skyborne.npc_meet.w38.talk.006"] = {
		"The best teacher I've had down here stood on a crate to scold me. Please, scold away.",
		"I learn best from people who aren't impressed by how far I've come. Start wherever I'm worst.",
	},
	["race.skyborne.npc_meet.w38.talk.007"] = {
		"Go slowly with me. I learn one thing properly, and then the next.",
		"If I say yes too quickly, make me say it back. Sometimes it's only good manners.",
		"Stop me early. An error I've practiced is very hard to talk out of me.",
	},
	["race.skyborne.npc_meet.w38.talk.008"] = {
		"My hands have habits I'm not proud of. A good teacher sees them before I've said a word.",
		"Somebody taught this teacher, and somebody taught that one. I'd like to be worth the end of such a long line.",
		"Being corrected by a stranger costs something. So does correcting one. We'll both pay, then.",
	},
	["race.skyborne.npc_meet.w38.talk.009"] = {
		"Tell me the part you'd rather leave out, too. It's usually the useful one.",
		"I'm listening. Take it from the beginning, or from wherever it hurts.",
		"Here I am. Say it plainly; I've no gift for hints.",
	},
	["race.skyborne.npc_meet.w38.talk.010"] = {
		"Strangers get told the troubles a neighbor never hears about. I try to deserve it, and I never repeat the names.",
		"Where I grew up, everyone's troubles were known before breakfast. Here somebody has to trust me enough to say them aloud.",
		"{other} and I have a matter between us now. Down here that seems to be how acquaintance begins.",
	},
	["race.skyborne.npc_meet.w38.talk.011"] = {
		"I once looked after a thing that belonged to everyone, and gave it back on the day I'd promised. Here I pay a stranger to do the same with my socks.",
		"A locked drawer with my things in it. To convince myself it's real, I ask to see it far too often.",
		"What's worth a vault? In my case, some letters I never sent and one good shirt.",
	},
	["race.skyborne.npc_meet.w38.talk.012"] = {
		"signs with great care, adds a flourish under the name, and blows gently on the ink.",
		"sorts the coins into equal stacks, straightens the stacks, and only then pushes them across.",
	},
	["race.skyborne.npc_meet.w38.talk.013"] = {
		"Flight masters all have the same joke about where I'm from, and I laugh at it every time. It's cheaper than the fare.",
		"Paying to leave the ground! My neighbors would ask for the story twice, and for the price three times.",
		"I look at the beast, then at the buckles, then at {other}. I'm friendlier once I've seen the buckles.",
	},
	["race.skyborne.npc_meet.w38.talk.014"] = {
		"I'll be quiet and sit where I'm told. Which is the calmest one you have?",
		"Let the beast smell my hand first. I'd want the same, if someone meant to sit on me.",
	},
	["race.skyborne.npc_meet.w38.talk.015"] = {
		"Hands in plain sight, a good clear greeting. I've found that most guards are like doors: they dislike sudden pushing.",
		"Somebody told this guard what to think of strangers. I'd like to be the reason it gets a little more complicated.",
		"I'd sooner have an honest stare than a smile from someone counting my pockets.",
	},
	["race.skyborne.npc_meet.w38.talk.016"] = {
		"stops at the distance where a guard needn't step forward, and offers a courteous greeting from there.",
		"waits to be looked over from boots to ears, without hurrying the guard.",
	},
	["race.skyborne.npc_meet.w38.wind.001"] = {
		"A teacher who teaches with words. My elders would call it rushing.",
		"Whoever taught me to listen spent most of the lesson saying nothing. {other} may have another method.",
		"I hope there's a part where I ask questions and somebody answers. My order's lessons have been short of that lately.",
	},
	["race.skyborne.npc_meet.w38.wind.002"] = {
		"Take your time. I was raised by Windshapers: I could outwait a staircase.",
		"Is there any bread? My order can listen for days, but somebody has to think of the bread.",
		"If an uncle of mine from the High Order asks for me, I'm out. And the fence stays where it is.",
	},
	["race.skyborne.npc_meet.w38.wind.003"] = {
		"hears {other} out to the last word and a little beyond it, with a Windshaper's habit of making sure nobody meant to add something.",
		"listens first to the voice and only afterwards to the words, as {g:his|her} elders taught {g:him|her} to do with voices that had no words at all.",
	},
	["race.skyborne.other_action.w38.talk.001"] = {
		"Together, then. You'll have to tell me your jokes twice; I laugh at the second telling.",
		"Gladly. Does somebody lead, or do we argue about it first? I can do either.",
		"With pleasure. I walk at anyone's pace and I never whistle.",
	},
	["race.skyborne.other_action.w38.talk.002"] = {
		"returns the courtesy in full, the long version, and skips nothing.",
		"touches two fingers to {g:his|her} collar in reply, and holds {g:his|her} back a little straighter afterward.",
	},
	["race.skyborne.other_action.w38.talk.003"] = {
		"Agreed. Whoever loses has to tell the story, and is allowed to improve it.",
		"Very well. I'll be courteous before and courteous after. In between, I promise nothing.",
		"A duel? And I'd only just got these sleeves to sit properly.",
	},
	["race.skyborne.other_action.w38.talk.004"] = {
		"sets out what {g:he|she} has to offer in a neat row, turns each thing to its better side, and waits.",
		"studies the other's hands first and the goods second, in that order, and takes half a polite step back.",
	},
	["race.skyborne.other_action.w38.talk.005"] = {
		"I said yes before I'd finished understanding the question. The yes still counts.",
		"Yes is a short word in every language I speak. The work is always longer.",
		"A promise to someone I hardly know. I'd be ashamed to keep it worse than one made to a friend.",
	},
	["race.skyborne.other_action.w38.talk.006"] = {
		"mutters the instructions through, skips one, and has to go back for it.",
		"goes over what has to be done, word by word, the way one checks a knot.",
	},
	["race.skyborne.other_action.w38.talk.007"] = {
		"You, of course. I'd have been hurt if you'd asked anybody else.",
		"Good. I've been saving up a blunder you haven't seen.",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "enUS", "base_dialogues", [==[
	["race.skyborne.npcd_flightmaster_bye.w38.top.001"] = {
		"Straps tight? Then go. And look at everything on the way. It's your country too now, if you want it.",
		"Up with you. When you land, say something to the beast in your own tongue. I'd love to know what it does.",
	},
	["race.skyborne.npcd_flightmaster_open.w38.top.001"] = {
		"You're used to ships that fly, I hear. This one eats more, has a temper, and doesn't come with a railing.",
		"Oh, good. Somebody who won't ask me if it goes very high.",
	},
	["race.skyborne.npcd_flightmaster_route.w38.top.001"] = {
		"Long enough to get stiff. Riders ask me about the height and never about the saddle. The saddle's the trouble.",
		"It goes its own way, which isn't the short one. Don't correct the beast, even if you know better. Above all if you know better.",
	},
	["race.skyborne.npcd_guard_bye.w38.top.001"] = {
		"Off you go. And if people gape at you, gape back. They'll tire of it before you do.",
		"Go carefully. If there's someone up there waiting for you, I'd like them to get you back whole.",
	},
	["race.skyborne.npcd_guard_danger.w38.top.001"] = {
		"Some of the beasts out there look half asleep. They aren't. I doubt anyone's told you, so I'm telling you: go around.",
		"If a smiling stranger offers to guide you because you're new here, say you already have a guide. Say it's me, and point.",
	},
	["race.skyborne.npcd_guard_directions.w38.top.001"] = {
		"Ask for a street around here and you'll hear about the bakery that burned down on it. Let them finish; the way comes at the end.",
		"Ask the children first. They know every shortcut, they like being asked, and nobody's told them any nonsense about your people.",
		"I'm told you steer by the wind where you come from. We have signposts, and some idiot who turns them round. If two out of three agree, trust them.",
	},
	["race.skyborne.npcd_guard_open.w38.top.001"] = {
		"You're one of those new elves. They sent us a whole page about your people, and most of it was about not staring. So. How can I help?",
		"Folk far from home think they need a reason to talk to a guard. You don't. Go on.",
		"No need to salute. Your people have been told we like it. We don't; we have to do it back.",
	},
	["race.skyborne.npcd_innkeeper_bye.w38.top.001"] = {
		"Mind the road. If anyone there asks you too many questions, ask about their knees. Past forty, it works on everybody.",
		"Go safely. Next time you pass I'll have learned to say good day in your tongue. The cook has a cousin who claims to know it.",
		"Off with you, then. You left the table cleaner than you found it. Tell your people that such things are noticed here.",
	},
	["race.skyborne.npcd_innkeeper_news.w38.top.001"] = {
		"A peddler swore to me your language has no word for mud. I said nonsense. There's half a mug riding on it, so don't tell me yet.",
		"Carters tell me a lot of doors have opened to your people, and a few have shut. Folk talk more about the shut ones. It was ever so.",
		"The talk on the road is all about your island. In one telling it's made of glass; in the next it's the size of a hayfield. I pour the drinks and listen.",
	},
	["race.skyborne.npcd_innkeeper_open.w38.top.001"] = {
		"We've had a few of yours through here lately. Quiet, polite, and they all asked what was in the stew. It's potatoes.",
		"One of the new elves! Good. I've a bet on with the cook about whether you lot eat onions. Take your time answering.",
	},
	["race.skyborne.npcd_innkeeper_open.w38.top.002"] = {
		"Come in. You don't have to explain where you're from; half my guests come from somewhere they'd rather not explain.",
		"Your people are new in these parts, I know. The custom here is simple: you sit, I ask what you need, and nobody stares. That last part I see to myself.",
	},
	["race.skyborne.npcd_innkeeper_rest.w38.top.001"] = {
		"One of your people asked me whether the floor upstairs ever moved. It doesn't. It creaks, that's all. Sleep easy.",
		"Take the end room. The blanket's my grandmother's work: ugly, and the warmest in the house. This far from home, you want the warm one.",
	},
	["race.skyborne.npcd_innkeeper_sit.w38.top.001"] = {
		"Sit wherever you like. No, truly, anywhere; there's no order to it. The regulars only pretend there is.",
		"That's the good chair. The others will start with their questions the moment you're settled. Answer only the ones you like.",
	},
	["race.skyborne.npcd_innkeeper_thanks.w38.top.001"] = {
		"It was nothing. Though you say it so carefully that I feel I ought to go and dust something.",
		"You're welcome. And I mean it as an invitation: welcome, any time you pass this way.",
	},
	["race.skyborne.npcd_merchant_bye.w38.top.001"] = {
		"Good trading. If it lets you down, bring it back here, and not to the fellow who laughs at your accent.",
		"Farewell. Tuck your purse in deep before you reach a crowd. I say that to everyone; to you I'm saying it twice.",
		"Go well. A neighbor of mine collects foreign words, so next time bring one along. A small one will do.",
	},
	["race.skyborne.npcd_merchant_news.w38.top.001"] = {
		"Collectors are asking after anything from your island, door handles included. If a stranger offers you gold for a button, ask him why.",
		"Trade's been odd since your people came. Everyone wants to sell you something, and few have thought to ask what you need. So I'm asking.",
	},
	["race.skyborne.npcd_merchant_open.w38.top.001"] = {
		"You're free to pick things up. Your people always ask leave first, and I always say the same: it's for sale, that's why it's out.",
		"Nobody explains this to newcomers, so I will. What has a price on it is for sale. What hasn't is my lunch.",
	},
	["race.skyborne.npcd_merchant_open.w38.top.002"] = {
		"One thing before we start. You pay what my neighbors pay. Somebody has been charging your people double, and it wasn't me.",
		"Do they use coin where you're from, or is it all shared out? No matter. I'll count the change slowly, and you stop me if it looks wrong.",
	},
	["race.skyborne.npcd_merchant_thanks.w38.top.001"] = {
		"And my thanks to you. I'll tell the neighbors I served one of the sky elves, and by supper the story will have you nine feet tall.",
		"No, thank you. Anyone can get a new customer once. I'd like to see you back.",
	},
	["race.skyborne.npcd_merchant_wares.w38.top.001"] = {
		"Socks. I know it isn't grand, but every one of yours who takes to the road comes back for socks. After that, we'll see about the rest.",
		"It's all made within a few days' walk of here, and none of it by anyone famous. It'll serve. Turn it over and look at the work, I don't mind.",
	},
	["race.skyborne.npcd_trainer_open.w38.top.001"] = {
		"If they taught you another way at home, keep whatever works. I'll only argue with the rest.",
		"I haven't taught many of your people. So tell me when I'm being unclear, and I'll tell you when you're only being polite.",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "enUS", "base_memory", [==[
	["mem.ret.skyborne.w38.001"] = {
		"I've come back to {zone}. It's an odd thing to be able to say of a place I wasn't born in, and I rather like saying it.",
		"The first time in {zone} I was mostly busy with myself. Now I can look at the place.",
		"{zone}. I know a few of the names by now. I say them over as I go, a little proudly.",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "enUS", "base_relations", [==[
	["race.skyborne.relation_npc.w38.talk.001"] = {
		"This face I know. I learned faces before I learned letters, and I'm still better at them.",
		"{other}. The name came to me before the greeting did. A small victory, and I'm keeping it.",
		"We've spoken before, {other} and I. A good day sounds much warmer once it's been used.",
	},
	["race.skyborne.relation_player.w38.talk.001"] = {
		"{other}. I've caught myself saving things up to tell: a bad joke, a worse lunch, the price of rope.",
		"Where I grew up, friends were whoever lived next door. With {other} it's different: I did the choosing.",
		"Is it foolish to be this pleased about {other}? Probably. I'll be foolish quietly.",
	},
	["race.skyborne.relation_player.w38.talk.002"] = {
		"{other} knows which of my stories are true. That's a great deal to leave in someone else's keeping.",
		"With {other} I lock very little. It took me a while to notice that I'd stopped.",
	},
	["race.skyborne.relation_player.w38.talk.003"] = {
		"{other}. Some kindnesses can't be paid back, only carried carefully. I know which side of the account I'm on.",
		"I owe {other}, and I've never heard a word about it. That makes the debt heavier, and better.",
		"How do other people settle what I owe {other}? With a gift, a song, a few words? I should have asked beforehand.",
	},
	["race.skyborne.relation_player.w38.talk.004"] = {
		"{other}. The perfect reply came to me days too late. I've kept it in good condition.",
		"I'd decided to be above it. Then {other} crosses my path, and I remember every word in order.",
	},
	["race.skyborne.relation_player.w38.talk.005"] = {
		"{other}. Time for my best manners. They've stopped worse things than this.",
		"With {other} I speak in whole sentences and finish every one. It leaves fewer openings.",
		"There's nothing exact I could accuse {other} of. That's the part that keeps me thinking.",
	},
	["race.skyborne.relation_player.w38.talk.006"] = {
		"{other}. My knees know it already. The rest of me is trying to look busy.",
		"I've practiced being brave in front of {other} many times, always where there was nobody.",
	},
	["race.skyborne.relation_player.w38.talk.007"] = {
		"Some will say friend after a single supper. I took longer over {other}, and I've never had to take it back.",
		"{other}. Between us, by now, a silence is only a silence.",
		"If {other} asked me for something large, I'd grumble first. By the end of the grumbling I'd be halfway there.",
	},
	["race.skyborne.relation_player.w38.talk.008"] = {
		"{other}. If that one ever gave up, I'd be offended on behalf of all my effort.",
		"I practice things I don't even like, in case {other} turns out to be good at them.",
		"Half of what I can do, I learned to annoy {other}. It seems rude never to have mentioned it.",
	},
	["race.skyborne.relation_player.w38.talk.009"] = {
		"{other}. I know that name the way a hand knows a burn.",
		"There was a time I'd have explained my side of it to {other}. I've stopped preparing the speech.",
	},
	["race.skyborne.relation_player.w38.talk.010"] = {
		"{other} and I were once in the same fight. It's a strange way to be introduced, and a thorough one.",
		"I couldn't say what {other} likes for breakfast. I do know how that voice sounds in the middle of trouble.",
	},
	["race.skyborne.relation_player.w38.talk.011"] = {
		"{other}. First the courtesies, then some truly dreadful behavior on both sides. I remember all of it.",
		"A duel teaches you how somebody stands, waits and loses patience. I know {other} better than some of my cousins.",
	},
	["race.skyborne.relation_player.w38.talk.012"] = {
		"{other}. How long has it been? Long enough that I have to tidy up what I remember.",
		"I've learned a month's worth of things since I last met {other}. Most of them are about boots.",
		"Do I ask {other} for the news, or pretend I've kept up? I'd only just finished thinking about our last conversation.",
	},
]==])
