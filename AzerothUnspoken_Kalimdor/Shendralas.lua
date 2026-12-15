-- Regional pack Shen'dralas (PLACES-1, ADR 0067): a first voice only; the content waves write the rest. What a line may say of this
-- place, and how sure each fact is: CONTRIBUTING.md, "The new places of Forever". Written through the authoring archive
-- (tools/archive); the texts are in AzerothUnspoken_enUS/Texts/Regions/Kalimdor/Shendralas.lua and the same file of itIT. Built while the
-- character is in the area "shendralas" and dropped when it leaves it (ADR 0048). The place is contested: both factions may be
-- here. Subzone names are those of the client's table and are not checked in game: a wrong name only keeps a line silent.
local AU = AzerothUnspoken

AU:RegisterRegionalPack("shendralas", {
	id = "kalimdor_shendralas",
	name = "Shen'dralas",
	languages = { "itIT", "enUS" },
}, [==[
	["shd.battle.pl1.001"] = { event = "battle", speaker = "character", styles = { "ironic" },
		tags = { "temperament:fierce" }, depth = { "natural" },
		theme = "courage", motifs = {},
		conditions = { zone = "Shen'dralas" } },
	["shd.landmark.pl1.001"] = { event = "landmark", speaker = "inner", styles = { "ironic" },
		tags = { "topic:death" }, depth = { "natural", "literary" },
		theme = "mortality", motifs = { "bone" },
		conditions = { zone = "Shen'dralas", landmark = "shendralas.valley_of_bones" } },
	["shd.landmark.pl1.002"] = { event = "landmark", speaker = "narrator", styles = { "intimate" },
		tags = {}, depth = { "natural", "literary" },
		theme = "loss", motifs = { "stone" },
		conditions = { zone = "Shen'dralas", landmark = "shendralas.evenshades_overlook" } },
	["shd.muse.pl1.001"] = { event = "muse", speaker = "inner", styles = { "ironic" },
		tags = { "irony:high" }, depth = { "natural", "literary" },
		theme = "humour", motifs = {},
		conditions = { zone = "Shen'dralas" } },
	["shd.muse.pl1.002"] = { event = "muse", speaker = "inner", styles = { "ancient", "intimate" },
		tags = { "curiosity:high" }, depth = { "natural", "literary" },
		theme = "magic", motifs = {},
		conditions = { zone = "Shen'dralas" } },
	["shd.muse.pl1.003"] = { event = "muse", speaker = "character", styles = { "ironic", "everyday" },
		tags = { "irony:high" }, depth = { "natural", "literary" },
		theme = "humour", motifs = {},
		conditions = { zone = "Shen'dralas" } },
	["shd.zone.pl1.001"] = { event = "zone", speaker = "inner", styles = { "ancient", "ironic" },
		tags = {}, depth = { "natural", "literary" },
		theme = "landscape", motifs = {},
		conditions = { zone = "Shen'dralas" } },
	["shd.zone.pl1.002"] = { event = "zone", speaker = "narrator", styles = { "intimate" },
		tags = {}, depth = { "natural", "literary" },
		theme = "landscape", motifs = { "stone" },
		conditions = { zone = "Shen'dralas", ["not"] = { race = { "NightElf", "Skyborne" } } } },
]==])
