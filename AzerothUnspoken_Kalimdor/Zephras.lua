-- Regional pack Zephras Isle (SKY-1, ADR 0066): the floating island of the Skyborne and Valanaar, its capital. The isle is
-- on neither continent; its rules live in this folder because the zone names `region = "kalimdor"` (Data/Places.lua).
-- Written through the authoring archive (tools/archive, CONTRIBUTING.md); the texts are in
-- AzerothUnspoken_enUS/Texts/Regions/Kalimdor/Zephras.lua and AzerothUnspoken_itIT/Texts/Regions/Kalimdor/Zephras.lua.
-- Built while the character is in the area "zephrasisle" and dropped when it leaves it (ADR 0048). Both factions and every
-- people may be here. Subzone names are those of the Forever client and are not yet confirmed in game: a wrong name only
-- keeps a line silent.
local AU = AzerothUnspoken

AU:RegisterRegionalPack("zephrasisle", {
	id = "kalimdor_zephras",
	name = "Zephras Isle",
	languages = { "itIT", "enUS" },
}, [==[
	["zep.muse.sky1.001"] = { event = "muse", speaker = "narrator", styles = { "everyday" },
		tags = {}, depth = { "natural", "literary" },
		theme = "landscape",
		conditions = { zone = "Zephras Isle" } },
	["zep.muse.sky1.002"] = { event = "muse", speaker = "inner", styles = { "ironic", "everyday" },
		tags = { "wry" }, depth = { "natural", "literary" },
		theme = "humour",
		conditions = { zone = "Zephras Isle", ["not"] = { race = "Skyborne" } } },
	["zep.muse.sky1.003"] = { event = "muse", speaker = "inner", styles = { "intimate", "tragic" },
		tags = { "temperament:melancholic" }, depth = { "natural", "literary" },
		theme = "home",
		conditions = { zone = "Zephras Isle", race = "Skyborne" } },
	["zep.subzone_enter.sky1.001"] = { event = "subzone_enter", speaker = "inner", styles = { "everyday" },
		tags = {}, depth = { "natural", "literary" },
		theme = "landscape",
		conditions = { zone = "Zephras Isle", subzone = "Valanaar" } },
	["zep.zone.sky1.001"] = { event = "zone", speaker = "inner", styles = { "everyday", "intimate" },
		tags = {}, depth = { "natural", "literary" },
		theme = "landscape",
		conditions = { zone = "Zephras Isle" } },
	["zep.zone.sky1.002"] = { event = "zone", speaker = "inner", styles = { "intimate" },
		tags = {}, depth = { "natural", "literary" },
		theme = "home",
		conditions = { zone = "Zephras Isle", race = "Skyborne" } },
]==])
