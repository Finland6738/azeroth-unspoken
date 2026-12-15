-- Regional pack Deadwind Pass (PLACES-1, ADR 0067): a first voice only; the content waves write the rest. What a line may say of this
-- place, and how sure each fact is: CONTRIBUTING.md, "The new places of Forever". Written through the authoring archive
-- (tools/archive); the texts are in AzerothUnspoken_enUS/Texts/Regions/EasternKingdoms/DeadwindPass.lua and the same file of itIT. Built while the
-- character is in the area "deadwindpass" and dropped when it leaves it (ADR 0048). The place is contested: both factions may be
-- here. Subzone names are those of the client's table and are not checked in game: a wrong name only keeps a line silent.
local AU = AzerothUnspoken

AU:RegisterRegionalPack("deadwindpass", {
	id = "eastern_deadwindpass",
	name = "Deadwind Pass",
	languages = { "itIT", "enUS" },
}, [==[
	["dwd.muse.pl1.001"] = { event = "muse", speaker = "inner", styles = { "tragic", "intimate" },
		tags = { "curiosity:mid" }, depth = { "natural", "literary" },
		theme = "mystery", motifs = {},
		conditions = { zone = "Deadwind Pass" } },
	["dwd.muse.pl1.002"] = { event = "muse", speaker = "narrator", styles = { "everyday" },
		tags = {}, depth = { "natural", "literary" },
		theme = "mystery", motifs = { "road" },
		conditions = { zone = "Deadwind Pass" } },
	["dwd.zone.pl1.001"] = { event = "zone", speaker = "inner", styles = { "ironic" },
		tags = { "irony:high" }, depth = { "natural", "literary" },
		theme = "landscape", motifs = { "road" },
		conditions = { zone = "Deadwind Pass" } },
]==])
