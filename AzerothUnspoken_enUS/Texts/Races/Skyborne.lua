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
]==])

NS:RegisterContextTexts("race:skyborne", "enUS", "base_world", [==[
	["race.skyborne.quest_complete.sky1.001"] = {
		"Done. At home the elders would have put it to a vote first.",
		"There, finished. Tell them it was the elf who points at the sky when people ask for home.",
	},
]==])
