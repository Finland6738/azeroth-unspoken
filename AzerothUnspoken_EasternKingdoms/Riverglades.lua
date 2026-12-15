-- Regional pack Riverglades (PLACES-1, ADR 0067): a first voice only; the content waves write the rest. What a line may say of this
-- place, and how sure each fact is: CONTRIBUTING.md, "The new places of Forever". Written through the authoring archive
-- (tools/archive); the texts are in AzerothUnspoken_enUS/Texts/Regions/EasternKingdoms/Riverglades.lua and the same file of itIT. Built while the
-- character is in the area "riverglades" and dropped when it leaves it (ADR 0048). The place is contested: both factions may be
-- here. Subzone names are those of the client's table and are not checked in game: a wrong name only keeps a line silent.
local AU = AzerothUnspoken

AU:RegisterRegionalPack("riverglades", {
	id = "eastern_riverglades",
	name = "Riverglades",
	languages = { "itIT", "enUS" },
}, [==[
	["rvg.battle.pl1.001"] = { event = "battle", speaker = "character", styles = { "ironic", "epic" },
		tags = { "temperament:fierce" }, depth = { "natural" },
		theme = "courage", motifs = {},
		conditions = { zone = "Riverglades" } },
	["rvg.landmark.pl1.001"] = { event = "landmark", speaker = "inner", styles = { "tragic" },
		tags = { "temperament:melancholic" }, depth = { "natural", "literary" },
		theme = "loss", motifs = {},
		conditions = { zone = "Riverglades", landmark = "riverglades.sunnyglade" } },
	["rvg.landmark.pl1.002"] = { event = "landmark", speaker = "narrator", styles = { "ironic", "everyday" },
		tags = {}, depth = { "natural", "literary" },
		theme = "humour", motifs = {},
		conditions = { zone = "Riverglades", landmark = "riverglades.powderfuse_port" } },
	["rvg.muse.pl1.001"] = { event = "muse", speaker = "inner", styles = { "ironic" },
		tags = { "irony:high" }, depth = { "natural", "literary" },
		theme = "humour", motifs = {},
		conditions = { zone = "Riverglades" } },
	["rvg.muse.pl1.002"] = { event = "muse", speaker = "inner", styles = { "ironic" },
		tags = { "curiosity:high" }, depth = { "natural", "literary" },
		theme = "mystery", motifs = {},
		conditions = { zone = "Riverglades" } },
	["rvg.muse.pl1.003"] = { event = "muse", speaker = "character", styles = { "everyday" },
		tags = {}, depth = { "natural", "literary" },
		theme = "nature", motifs = {},
		conditions = { zone = "Riverglades" } },
	["rvg.zone.pl1.001"] = { event = "zone", speaker = "inner", styles = { "everyday" },
		tags = {}, depth = { "natural", "literary" },
		theme = "landscape", motifs = {},
		conditions = { zone = "Riverglades" } },
	["rvg.zone.pl1.002"] = { event = "zone", speaker = "narrator", styles = { "everyday" },
		tags = {}, depth = { "natural", "literary" },
		theme = "landscape", motifs = {},
		conditions = { zone = "Riverglades" } },
]==])
