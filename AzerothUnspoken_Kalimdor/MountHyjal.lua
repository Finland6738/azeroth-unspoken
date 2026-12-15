-- Regional pack Mount Hyjal (PLACES-1, ADR 0067): a first voice only; the content waves write the rest. What a line may say of this
-- place, and how sure each fact is: CONTRIBUTING.md, "The new places of Forever". Written through the authoring archive
-- (tools/archive); the texts are in AzerothUnspoken_enUS/Texts/Regions/Kalimdor/MountHyjal.lua and the same file of itIT. Built while the
-- character is in the area "mounthyjal" and dropped when it leaves it (ADR 0048). The place is contested: both factions may be
-- here. Subzone names are those of the client's table and are not checked in game: a wrong name only keeps a line silent.
local AU = AzerothUnspoken

AU:RegisterRegionalPack("mounthyjal", {
	id = "kalimdor_mounthyjal",
	name = "Mount Hyjal",
	languages = { "itIT", "enUS" },
}, [==[
	["hyj.battle.pl1.001"] = { event = "battle", speaker = "character", styles = { "epic" },
		tags = { "temperament:fierce" }, depth = { "natural" },
		theme = "courage", motifs = { "mountain" },
		conditions = { zone = "Mount Hyjal" } },
	["hyj.landmark.pl1.001"] = { event = "landmark", speaker = "inner", styles = { "intimate" },
		tags = {}, depth = { "natural", "literary" },
		theme = "faith", motifs = {},
		conditions = { zone = "Mount Hyjal", landmark = "hyjal.shrine_of_aviana" } },
	["hyj.muse.pl1.001"] = { event = "muse", speaker = "inner", styles = { "tragic", "ironic" },
		tags = {}, depth = { "natural", "literary" },
		theme = "memory", motifs = { "mountain" },
		conditions = { zone = "Mount Hyjal" } },
	["hyj.muse.pl1.002"] = { event = "muse", speaker = "inner", styles = { "intimate" },
		tags = { "morality:hopeful" }, depth = { "natural", "literary" },
		theme = "hope", motifs = {},
		conditions = { zone = "Mount Hyjal" } },
	["hyj.muse.pl1.003"] = { event = "muse", speaker = "character", styles = { "ironic", "everyday" },
		tags = { "irony:high" }, depth = { "natural", "literary" },
		theme = "humour", motifs = {},
		conditions = { zone = "Mount Hyjal" } },
	["hyj.zone.pl1.001"] = { event = "zone", speaker = "inner", styles = { "everyday", "ironic" },
		tags = {}, depth = { "natural", "literary" },
		theme = "landscape", motifs = { "mountain" },
		conditions = { zone = "Mount Hyjal" } },
	["hyj.zone.pl1.002"] = { event = "zone", speaker = "inner", styles = { "tragic", "intimate" },
		tags = { "temperament:melancholic" }, depth = { "natural", "literary" },
		theme = "memory", motifs = {},
		conditions = { zone = "Mount Hyjal", race = "NightElf" } },
	["hyj.zone.pl1.003"] = { event = "zone", speaker = "narrator", styles = { "intimate" },
		tags = {}, depth = { "natural", "literary" },
		theme = "landscape", motifs = { "mountain" },
		conditions = { zone = "Mount Hyjal" } },
]==])
