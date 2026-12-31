-- Tests of the language packs (#85) and of the regional packs (#101), ADR 0025 and 0063. run_tests.py loads this file with the
-- folders of the download installed as LoadOnDemand (packs = "lazy"): Core/Packs.lua loads them like in the client.
-- The character starts in Durotar (Kalimdor), with a new installation (English).
local NS = ...
local Engine = NS.Engine
local Packs = NS.Packs

local function Loaded(name)
	return ADDONS[name] ~= nil and ADDONS[name].loaded == true
end

local function Calls(name)
	local n = 0
	for _, c in ipairs(LOAD_CALLS) do if c.name == name then n = n + 1 end end
	return n
end

-- phrases of the base packs with a text in the language
local function WithText(lang)
	local n = 0
	for _, p in Engine:Rules() do
		if p.pack:sub(1, 5) == "base_" and p.text[lang] and #p.text[lang] > 0 then n = n + 1 end
	end
	return n
end

local function Travel(zone)
	ADVANCE(5)
	P.zone = zone
	FIRE("ZONE_CHANGED_NEW_AREA")
	ADVANCE(5)
end

local function Printed(text)
	for _, s in ipairs(SENT) do
		if type(s) == "string" and s:find(text, 1, true) then return true end
	end
	return false
end

-- every list of the selection index: no rule of a dropped pack is left behind (#138: the lists hold ords; a dropped
-- rule's ord has no columns any more)
local function InIndex(packId)
	local SHAPE = Engine.R.shape
	local function Left(r) return not SHAPE[r] or SHAPE[r].pack == packId end
	for _, byForm in pairs(Engine.index) do
		for _, byKey in pairs(byForm) do
			for _, list in pairs(byKey) do
				for _, r in ipairs(list) do if Left(r) then return true end end
			end
		end
	end
	for _, list in pairs(Engine.byEvent) do
		for _, r in ipairs(list) do if Left(r) then return true end end
	end
	return false
end

T.run("only the chosen language is loaded", function()
	T.eq(NS:Lang(), "en", "a new installation starts in English")
	T.ok(Loaded("AzerothUnspoken_enUS"), "the English folder is loaded")
	T.ok(not Loaded("AzerothUnspoken_itIT"), "the Italian folder is not")
	T.eq(Calls("AzerothUnspoken_itIT"), 0, "LoadAddOn was never asked for Italian")
	T.ok(WithText("en") > 900, "the English texts are in memory: " .. WithText("en"))
	T.eq(WithText("it"), 0, "no Italian phrase text is in memory")
	T.eq(Packs.textLang, "en", "phrase language at start-up")
	T.eq(NS:TextLang(), "en", "phrases in English")
	-- ADR 0063 (LANG-3): the Italian interface is in its folder, so it is not registered; the list and the name are read
	-- from the folders without loading them
	T.eq(NS.languages.it, nil, "the Italian interface is not in the core")
	T.eq(table.concat(Packs:Languages(), ","), "en,it", "the language list: the folders ticked, English first")
	T.eq(Packs:LanguageName("it"), "Italiano", "the name from X-AzerothUnspoken-Language-Name, without loading the folder")
	T.eq(Calls("AzerothUnspoken_itIT"), 0, "still never asked for Italian")
	-- the validator checks only the language in memory: no missing Italian text is reported
	local r = NS.Validator:Run()
	local missing = 0
	for _, pr in ipairs(r.errors) do if pr.code == "missingLang" then missing = missing + 1 end end
	T.eq(missing, 0, "no missingLang for the language not loaded")
	for _, c in ipairs(LOAD_CALLS) do T.ok(not c.combat, "loaded outside combat: " .. c.name) end
end)

T.run("the region of the character is built at login", function()
	T.eq(Packs.region, "kalimdor", "Durotar is in Kalimdor")
	T.ok(Loaded("AzerothUnspoken_Kalimdor"), "Kalimdor rules; its English texts came with the language folder")
	T.ok(Packs.builders.durotar.texts.en ~= nil and Packs.builders.durotar.texts.it == nil, "English sources only")
	T.ok(not Loaded("AzerothUnspoken_EasternKingdoms"), "not the other continent")
	T.ok(Engine.byId["zone.durotar.01"] ~= nil, "a Durotar phrase is registered")
	T.ok(#Engine.byId["zone.durotar.01"].text.en >= 1 and Engine.byId["zone.durotar.01"].text.it == nil, "in English only")
	T.eq(Engine.byId["zone.elwynn.01"], nil, "an Elwynn phrase is not")
	T.eq(Engine.packs.kalimdor_exploration.region, "kalimdor", "the pack knows its region")
end)

T.run("regional content appears and disappears with the zone", function()
	local loads = #LOAD_CALLS
	Travel("Elwynn Forest")
	T.eq(Packs.region, "eastern", "Eastern Kingdoms")
	T.ok(Engine.byId["zone.elwynn.01"] ~= nil, "Elwynn phrase registered")
	T.eq(Engine.byId["zone.durotar.01"], nil, "Durotar phrase dropped")
	T.eq(Engine.packs.kalimdor_exploration, nil, "Kalimdor pack dropped")
	T.ok(not InIndex("kalimdor_exploration"), "no Kalimdor rule left in byEvent or in the index")
	T.ok(Loaded("AzerothUnspoken_Kalimdor"), "the folder itself stays loaded (WoW cannot unload an addon)")
	T.eq(#LOAD_CALLS, loads + 1, "one LoadAddOn: the rules of the Eastern Kingdoms (ADR 0063: no regional texts folder)")
	-- the selection sees Elwynn and not Durotar
	P.zone, P.race = "Elwynn Forest", "Human"
	local seen = false
	for _, r in ipairs(Engine:Candidates("zone", NS:BuildContext(), "say")) do
		local p = Engine.Rule(r)
		if p.id == "zone.elwynn.01" then seen = true end
		T.ok(p.pack ~= "kalimdor_exploration", "no Kalimdor candidate in Elwynn")
	end
	T.ok(seen, "zone.elwynn.01 is a candidate in Elwynn")
	P.race = "Orc"
	-- back to Kalimdor: rebuilt from the builders, without a new LoadAddOn
	loads = #LOAD_CALLS
	local builds = Packs.stats.builds
	Travel("Durotar")
	T.eq(Packs.region, "kalimdor", "back in Kalimdor")
	T.ok(Engine.byId["zone.durotar.01"] ~= nil and #Engine.byId["zone.durotar.01"].text.en >= 1, "Durotar rebuilt with its texts")
	T.eq(Engine.byId["zone.elwynn.01"], nil, "Elwynn dropped")
	T.eq(#LOAD_CALLS, loads, "no new LoadAddOn: the folders are already loaded")
	T.eq(Packs.stats.builds, builds + 2, "two builds: the continent and the area (C0)")
	-- a place the addon does not know (no data, no map): what is built stays
	P.mapID = nil
	Travel("Nowhere Special")
	T.eq(Packs.region, "kalimdor", "unknown place: the region stays")
	T.ok(Engine.byId["zone.durotar.01"] ~= nil, "and its phrases")
	Travel("Durotar")
end)

T.run("nothing loads in combat: the step waits", function()
	local loads = #LOAD_CALLS
	P.combat = true
	Travel("Duskwood")
	T.eq(#LOAD_CALLS, loads, "no LoadAddOn in combat")
	T.ok(Engine.byId["zone.durotar.01"] ~= nil, "nothing dropped in combat")
	T.eq(Engine.byId["zone.duskwood.01"], nil, "nothing built in combat")
	T.eq(Packs.waiting, "region", "the region waits for the end of combat")
	P.combat = false
	FIRE("PLAYER_REGEN_ENABLED")
	T.eq(Packs.waiting, nil, "done after combat")
	T.ok(Engine.byId["zone.duskwood.01"] ~= nil, "Duskwood built after combat")
	T.eq(Engine.byId["zone.durotar.01"], nil, "Kalimdor dropped after combat")
	for _, c in ipairs(LOAD_CALLS) do T.ok(not c.combat, "every LoadAddOn outside combat: " .. c.name) end
	Travel("Durotar")
end)

T.run("the language step waits for the end of combat too", function()
	local textLang, langs = Packs.textLang, Packs.textLangs
	Packs.textLang, Packs.textLangs = nil, {}
	P.combat = true
	Packs:StartLanguage()
	T.eq(Packs.waiting, "language", "waiting")
	T.eq(Packs.textLang, nil, "no language step in combat")
	P.combat = false
	FIRE("PLAYER_REGEN_ENABLED")
	T.eq(Packs.textLang, "en", "done after combat")
	Packs.textLang, Packs.textLangs = textLang, langs
end)

T.run("/au packs shows the folders", function()
	SENT = {}
	SlashCmdList.AZEROTHUNSPOKEN("packs")
	T.ok(Printed("AzerothUnspoken_enUS"), "the English folder is listed")
	T.ok(Printed("AzerothUnspoken_itIT"), "and the Italian one")
	T.ok(Printed("kalimdor/durotar"), "the region and the area are shown")
end)

T.run("a missing language folder: English instead, a clear message, no error", function()
	SENT = {}
	local itIT = ADDONS.AzerothUnspoken_itIT
	ADDONS.AzerothUnspoken_itIT = nil
	local textLang, langs = Packs.textLang, Packs.textLangs
	Packs.textLang, Packs.textLangs, Packs.reported = nil, {}, {}
	NS.db.locale = "it"
	local ok, err = pcall(function() Packs:StartLanguage() end)
	T.ok(ok, "no Lua error: " .. tostring(err))
	T.eq(Packs.status.AzerothUnspoken_itIT, "failed", "the folder failed")
	T.eq(Packs.reason.AzerothUnspoken_itIT, "MISSING", "the client's reason")
	T.eq(Packs.textLang, "en", "English as the fallback")
	T.eq(NS:TextLang(), "en", "phrases in English")
	T.ok(Printed("AzerothUnspoken_itIT") and Printed("MISSING"), "the message names the folder and the reason")
	T.ok(NS.Engine:PickEntry("battle", NS:BuildContext(), "say") ~= nil, "lines still come")
	-- a second start does not repeat the message
	SENT = {}
	Packs.textLang = nil
	Packs:StartLanguage()
	T.ok(not Printed("AzerothUnspoken_itIT"), "the problem is printed once per session")
	ADDONS.AzerothUnspoken_itIT = itIT
	Packs.textLang, Packs.textLangs, Packs.reported = textLang, langs, {}
	Packs.status.AzerothUnspoken_itIT, Packs.reason.AzerothUnspoken_itIT = nil, nil
	NS.db.locale = "en"
end)

T.run("a failed load: disabled, corrupt, raising, no API", function()
	local itIT = ADDONS.AzerothUnspoken_itIT
	for _, case in ipairs({ { fail = "DISABLED", reason = "DISABLED" }, { fail = "CORRUPT", reason = "CORRUPT" },
		{ raise = "boom", reason = "ERROR" } }) do
		ADDONS.AzerothUnspoken_itIT = { meta = itIT.meta, fail = case.fail, raise = case.raise }
		Packs.status.AzerothUnspoken_itIT = nil
		local ok, loaded, reason = pcall(Packs.Load, Packs, "AzerothUnspoken_itIT")
		T.ok(ok, "no Lua error for " .. case.reason)
		T.eq(loaded, false, case.reason .. ": not loaded")
		T.eq(reason, case.reason, case.reason .. ": reason")
	end
	ADDONS.AzerothUnspoken_itIT = itIT
	Packs.status.AzerothUnspoken_itIT = nil
	local load = C_AddOns.LoadAddOn
	C_AddOns.LoadAddOn = nil
	local loaded, reason = Packs:Load("AzerothUnspoken_itIT")
	T.ok(not loaded and reason == "NO_API", "without C_AddOns.LoadAddOn: NO_API")
	C_AddOns.LoadAddOn = load
	Packs.status.AzerothUnspoken_itIT, Packs.reason.AzerothUnspoken_itIT = nil, nil
	-- neither language can be loaded: the narrator is silent, the addon works
	local enUS = ADDONS.AzerothUnspoken_enUS
	ADDONS.AzerothUnspoken_itIT, ADDONS.AzerothUnspoken_enUS = nil, nil
	local textLang, langs, status = Packs.textLang, Packs.textLangs, Packs.status
	Packs.textLang, Packs.textLangs, Packs.status, Packs.reported = nil, {}, {}, {}
	NS.db.locale = "it"
	SENT = {}
	local ok = pcall(function() Packs:StartLanguage() end)
	T.ok(ok, "no Lua error with no language folder")
	T.ok(Printed(NS:L("packs_none")), "the message says the narrator is silent")
	ADDONS.AzerothUnspoken_itIT, ADDONS.AzerothUnspoken_enUS = itIT, enUS
	Packs.textLang, Packs.textLangs, Packs.status, Packs.reported = textLang, langs, status, {}
	NS.db.locale = "en"
end)

T.run("a missing regional folder degrades to the base content", function()
	local folders = {}
	for _, name in ipairs({ "AzerothUnspoken_EasternKingdoms" }) do
		folders[name] = ADDONS[name]
		ADDONS[name] = nil
		Packs.status[name] = nil
	end
	-- the builders of the region were registered when the folder was loaded earlier: forget them, as on a fresh start
	local builders = Packs.builders.eastern
	Packs.builders.eastern = nil
	SENT = {}
	local ok, err = pcall(Travel, "Westfall")
	T.ok(ok, "no Lua error: " .. tostring(err))
	T.eq(Packs.region, "eastern", "the region is known")
	T.ok(Packs.active.eastern ~= nil and #Packs.active.eastern.ids == 0, "built with no regional pack")
	T.ok(not Printed("AzerothUnspoken_EasternKingdoms"), "a folder the client does not know is not an error")
	P.zone = "Westfall"
	T.ok(Engine:PickEntry("battle", NS:BuildContext(), "say") ~= nil, "the base content still speaks")
	for name, a in pairs(folders) do ADDONS[name] = a end
	Packs.builders.eastern = builders
	Travel("Durotar")
end)

T.run("DropPack frees rules, frames and vocabulary of a pack", function()
	NS:RegisterPack({ id = "t_drop", languages = { "enUS" },
		registry = { ["t.drop.1"] = { event = "battle", speaker = "character", styles = { "epic" }, conditions = { zone = "Durotar" } },
			["t.drop.2"] = { event = { "battle", "victory" }, speaker = "inner", styles = { "epic" } } },
		texts = { enUS = { ["t.drop.1"] = "one", ["t.drop.2"] = "two" } },
		frames = { { event = "battle", en = "{line}" } },
		vocab = { t_drop_words = { { en = "word" } } } })
	T.ok(InIndex("t_drop"), "registered")
	local n = Engine:DropPack("t_drop")
	T.eq(n, 2, "two rules dropped")
	T.eq(Engine.byId["t.drop.1"], nil, "byId")
	T.ok(not InIndex("t_drop"), "byEvent and index")
	for _, list in pairs(Engine.frames) do for _, f in ipairs(list) do T.ok(f.pack ~= "t_drop", "frames") end end
	T.eq(#Engine.vocab.t_drop_words, 0, "vocabulary")
	T.eq(Engine.packs.t_drop, nil, "the pack")
	for _, id in ipairs(Engine.packOrder) do T.ok(id ~= "t_drop", "packOrder") end
	T.eq(Engine:DropPack("t_drop"), nil, "dropping twice does nothing")
	-- the same pack can be registered again (a regional pack on the way back)
	NS:RegisterPack({ id = "t_drop", registry = { ["t.drop.1"] = { event = "battle", speaker = "character", styles = { "epic" } } },
		texts = { enUS = { ["t.drop.1"] = "one" } } })
	T.ok(Engine.byId["t.drop.1"] ~= nil, "registered again")
	Engine:DropPack("t_drop")
end)

T.run("an external regional pack declared in its .toc", function()
	-- a pack of a third party: the .toc declares the region and the language, the catalog finds it
	ADD_ADDON("MyRegionPack", { meta = { ["X-AzerothUnspoken-Region"] = "Kalimdor" }, load = function()
		AzerothUnspoken:RegisterRegionalPack("kalimdor", function()
			return { id = "my_kalimdor", registry = { ["my.k.1"] = { event = "zone", speaker = "inner", styles = { "ancient" },
				conditions = { zone = "Durotar" } } } }
		end)
	end })
	ADD_ADDON("MyRegionPack_enUS", { meta = { ["X-AzerothUnspoken-Region"] = "kalimdor", ["X-AzerothUnspoken-Language"] = "enUS" },
		load = function()
			AzerothUnspoken:RegisterRegionalTexts("kalimdor", "enUS", "my_kalimdor", function() return { ["my.k.1"] = "Red earth." } end)
		end })
	Packs:Discover()
	T.eq(Packs.catalog.MyRegionPack.region, "kalimdor", "region from the metadata (lower case)")
	T.eq(Packs.catalog.MyRegionPack_enUS.lang, "en", "language from the metadata")
	Travel("Elwynn Forest")
	Travel("Durotar")
	T.ok(Loaded("MyRegionPack") and Loaded("MyRegionPack_enUS"), "loaded with the region")
	T.ok(Engine.byId["my.k.1"] ~= nil and Engine.VariantText(Engine.byId["my.k.1"].text.en[1]) == "Red earth.", "rule and text")
	T.eq(type(Engine.byId["my.k.1"].text.en[1]), "string", "the text is compact (attributed to its rule's pack)")
end)

---------------------------------------------------------------------------
-- C0 (ADR 0048): the area is the unit that is built and dropped
---------------------------------------------------------------------------
T.run("C0: only the area of the character is built; the continent pack stays on the continent", function()
	Travel("Durotar")
	T.eq(Packs.area, "durotar", "the area of Durotar")
	T.ok(Engine.packs.kalimdor_durotar ~= nil and Engine.packs.kalimdor_orgrimmar ~= nil,
		"Durotar and Orgrimmar are one area: both packs are built")
	T.ok(Engine.packs.kalimdor_exploration ~= nil, "the pack of the whole continent is built too")
	local loads = #LOAD_CALLS
	Travel("The Barrens")
	T.eq(Packs.region, "kalimdor", "still Kalimdor")
	T.eq(Packs.area, "thebarrens", "another area")
	T.eq(Engine.packs.kalimdor_durotar, nil, "the area left is dropped")
	T.ok(not InIndex("kalimdor_durotar") and not InIndex("kalimdor_orgrimmar"), "nothing of it in the index")
	T.ok(Engine.packs.kalimdor_exploration ~= nil, "the continent pack stays")
	T.eq(#LOAD_CALLS, loads, "no LoadAddOn: the folders of the continent are already loaded")
	T.ok(Packs.lastChange ~= nil and Packs.lastChange.key == "thebarrens" and Packs.lastChange.dropped == 1,
		"the change is recorded for /au packs")
	Travel("Orgrimmar")
	T.eq(Packs.area, "durotar", "a capital is in the area of the zone around it")
	T.ok(Engine.packs.kalimdor_orgrimmar ~= nil, "Orgrimmar is built again")
	-- an instance or a zone outside the data keeps the area that is built
	P.zone = nil
	FIRE("ZONE_CHANGED_NEW_AREA")
	T.eq(Packs.area, "durotar", "an unknown zone keeps the area")
	Travel("Durotar")
end)

T.run("SKY-1: Zephras Isle is on no continent, its pack is in the Kalimdor folder (ADR 0066)", function()
	Travel("Zephras Isle")
	T.eq(NS.Place:Read().continent, "zephras", "a continent of its own for the lines")
	T.eq(Packs.region, "kalimdor", "the folder of Kalimdor holds its pack")
	T.eq(Packs.area, "zephrasisle", "its own area")
	T.ok(Engine.packs.kalimdor_zephras ~= nil, "the pack of the isle is built")
	T.eq(Engine.packs.kalimdor_durotar, nil, "and not the others")
	Travel("Durotar")
	T.eq(Engine.packs.kalimdor_zephras, nil, "dropped on leaving")
	T.eq(Packs.area, "durotar", "Durotar again")
end)

T.run("PLACES-1: the new zones of Forever have their own area and pack; Dalaran is in Alterac's (ADR 0067)", function()
	for _, z in ipairs({ { "Riverglades", "riverglades", "eastern_riverglades" },
		{ "Deadwind Pass", "deadwindpass", "eastern_deadwindpass" }, { "Dalaran", "alteracmountains", "eastern_alterac" },
		{ "Shen'dralas", "shendralas", "kalimdor_shendralas" }, { "Mount Hyjal", "mounthyjal", "kalimdor_mounthyjal" } }) do
		Travel(z[1])
		T.eq(Packs.area, z[2], z[1] .. ": its area")
		T.ok(Engine.packs[z[3]] ~= nil, z[1] .. ": its pack is built")
	end
	Travel("Durotar")
	T.eq(Engine.packs.kalimdor_mounthyjal, nil, "dropped on leaving")
end)

T.run("C0: a folder that holds only some areas is loaded only there", function()
	ADD_ADDON("MyAreaPack", { meta = { ["X-AzerothUnspoken-Region"] = "kalimdor",
		["X-AzerothUnspoken-Areas"] = "Mulgore, the barrens" }, load = function()
		AzerothUnspoken:RegisterRegionalPack("thebarrens", function()
			return { id = "my_barrens", registry = { ["my.b.1"] = { event = "zone", speaker = "inner", styles = { "ancient" },
				conditions = { zone = "The Barrens" } } }, texts = { enUS = { ["my.b.1"] = "Dry grass." } } }
		end)
	end })
	Packs:Discover()
	T.ok(Packs.catalog.MyAreaPack.areas.mulgore and Packs.catalog.MyAreaPack.areas.thebarrens, "the areas of the metadata")
	Travel("Durotar")
	T.ok(not Loaded("MyAreaPack"), "not loaded in another area of the region")
	Travel("The Barrens")
	T.ok(Loaded("MyAreaPack"), "loaded in its area")
	T.ok(Engine.byId["my.b.1"] ~= nil, "and built")
	Travel("Durotar")
	T.eq(Engine.byId["my.b.1"], nil, "dropped when the character leaves the area")
end)

T.run("subzone and world events never load a pack (R3, #94)", function()
	local before = #LOAD_CALLS
	local dur = P.zone
	for i = 1, 20 do
		ADVANCE(700)
		P.subzone = "Test Hollow " .. i
		FIRE(i % 2 == 0 and "ZONE_CHANGED" or "ZONE_CHANGED_INDOORS")
		ADVANCE(4)
		P.resting = i % 2 == 0
		FIRE("PLAYER_UPDATE_RESTING")
		FIRE("WEATHER_CHANGED")
		FIRE("DIEL_CYCLE_CHANGED", i % 2 == 0)
		FIRE("QUEST_LOG_UPDATE")
		FIRE("UPDATE_FACTION")
		ADVANCE(4)
	end
	T.eq(#LOAD_CALLS, before, "LoadAddOn was not called by subzone, weather, day, rest, quest or reputation events")
	T.eq(P.zone, dur, "the continent did not change")
	P.subzone = ""
end)

---------------------------------------------------------------------------
-- #166: bounded retries, and a folder that loads but gives nothing is reported
---------------------------------------------------------------------------
local function Cleanup(...)
	for _, name in ipairs({ ... }) do
		ADDONS[name] = nil
		for i = #ADDON_LIST, 1, -1 do if ADDON_LIST[i] == name then table.remove(ADDON_LIST, i) end end
		Packs.status[name], Packs.reason[name], Packs.attempts[name], Packs.empty[name] = nil, nil, nil, nil
	end
	Packs:Discover()
end

T.run("a folder that cannot load is not tried again on every region change (#166)", function()
	ADD_ADDON("TestDisabledRegion", { meta = { ["X-AzerothUnspoken-Region"] = "eastern" }, fail = "DISABLED" })
	ADD_ADDON("TestMissingFlagRegion", { meta = { ["X-AzerothUnspoken-Region"] = "eastern" }, fail = "MISSING" })
	Packs:Discover()
	SENT = {}
	for _ = 1, 5 do Travel("Elwynn Forest"); Travel("Durotar") end
	T.eq(Calls("TestDisabledRegion"), 1, "DISABLED: one LoadAddOn call over ten region changes")
	T.eq(Calls("TestMissingFlagRegion"), 1, "MISSING: one call")
	T.eq(Packs.status.TestDisabledRegion, "failed", "the state is failed")
	T.eq(Packs.reason.TestDisabledRegion, "DISABLED", "with the client's reason")
	local printed = 0
	for _, s in ipairs(SENT) do
		if type(s) == "string" and s:find("TestDisabledRegion", 1, true) then printed = printed + 1 end
	end
	T.eq(printed, 1, "reported once")
	T.ok(Packs.active.eastern ~= nil or Packs.region == "kalimdor", "the rest of the region still works")
	-- the folders that did work were not retried either
	Cleanup("TestDisabledRegion", "TestMissingFlagRegion")

	-- a failure that may be passing (an error raised by the call): a few tries, then it stops
	ADD_ADDON("TestRaisingRegion", { meta = { ["X-AzerothUnspoken-Region"] = "eastern" }, raise = "boom" })
	Packs:Discover()
	for _ = 1, 6 do Travel("Elwynn Forest"); Travel("Durotar") end
	T.eq(Calls("TestRaisingRegion"), Packs.MAX_ATTEMPTS, "an error is tried MAX_ATTEMPTS times in all")
	T.eq(Packs.reason.TestRaisingRegion, "ERROR", "reason ERROR")
	Cleanup("TestRaisingRegion")

	-- without the API at all: one try in the session, whatever the number of region changes
	local load = C_AddOns.LoadAddOn
	ADD_ADDON("TestNoApiRegion", { meta = { ["X-AzerothUnspoken-Region"] = "eastern" } })
	Packs:Discover()
	local calls = 0
	C_AddOns.LoadAddOn = nil
	local ok1, why1 = Packs:Load("TestNoApiRegion")
	local ok2, why2 = Packs:Load("TestNoApiRegion")
	C_AddOns.LoadAddOn = function(...) calls = calls + 1; return load(...) end
	local ok3 = Packs:Load("TestNoApiRegion")
	T.ok(not ok1 and not ok2 and why1 == "NO_API" and why2 == "NO_API", "NO_API is remembered")
	T.ok(not ok3 and calls == 0, "and the API coming back later in the session is not retried")
	C_AddOns.LoadAddOn = load
	Cleanup("TestNoApiRegion")
	Travel("Durotar")
end)

T.run("a folder that loads but registers nothing is reported once (#166)", function()
	T.eq(next(Packs.empty), nil, "no folder of the download is empty")
	ADD_ADDON("TestEmptyRegion", { meta = { ["X-AzerothUnspoken-Region"] = "eastern" }, load = function() end })
	ADD_ADDON("TestEmptyLang", { meta = { ["X-AzerothUnspoken-Language"] = "deDE" }, load = function() end })
	ADD_ADDON("TestFullRegion", { meta = { ["X-AzerothUnspoken-Region"] = "eastern" }, load = function()
		AzerothUnspoken:RegisterRegionalPack("eastern", function() return { id = "test_full_eastern" } end)
	end })
	Packs:Discover()
	SENT = {}
	Travel("Elwynn Forest")
	T.eq(Packs.status.TestEmptyRegion, "loaded", "the client loaded it")
	T.eq(Packs.empty.TestEmptyRegion, true, "but it gave nothing")
	T.eq(Packs.empty.TestFullRegion, nil, "a folder that registers a regional pack is not empty")
	T.ok(Printed(NS:L("packs_empty", "TestEmptyRegion")), "the user is told")
	T.ok(not Printed("TestFullRegion"), "nothing is said about the one that works")
	local says = 0
	for _, s in ipairs(SENT) do
		if type(s) == "string" and s:find("TestEmptyRegion", 1, true) then says = says + 1 end
	end
	T.eq(says, 1, "once")
	Travel("Durotar")
	Travel("Elwynn Forest")
	says = 0
	for _, s in ipairs(SENT) do
		if type(s) == "string" and s:find("TestEmptyRegion", 1, true) then says = says + 1 end
	end
	T.eq(says, 1, "still once after another visit")
	T.ok(Printed("TestEmptyRegion"), "it was printed")
	-- /au packs shows it
	SENT = {}
	SlashCmdList.AZEROTHUNSPOKEN("packs")
	T.ok(Printed(NS:L("packs_loaded_empty")), "/au packs says the folder gave no content")
	-- a language folder that registers nothing
	SENT = {}
	local ok, failed = Packs:LoadLanguage("de")
	T.ok(Packs.empty.TestEmptyLang, "an empty language folder is empty too")
	T.ok(Printed(NS:L("packs_empty", "TestEmptyLang")), "and reported")
	-- the English texts of the download register content: never reported
	T.eq(Packs.empty.AzerothUnspoken_enUS, nil, "the real language folder is not empty")
	Engine:DropPack("test_full_eastern")
	Cleanup("TestEmptyRegion", "TestEmptyLang", "TestFullRegion")
	Packs.reported = {}
	Travel("Durotar")
end)

---------------------------------------------------------------------------
-- C0b (ADR 0049): sources kept compact, a change spread over frames, the bound on what visited areas keep
---------------------------------------------------------------------------
-- the state the selection reads: every rule (ord, id, pack, texts) and every list of byEvent and of the index
local function Dump()
	local out = {}
	for id, p in Engine:Rules() do
		local t = {}
		for _, lang in ipairs(Engine.TextLangs(p.ord)) do
			for _, v in ipairs(Engine.TextList(p.ord, lang) or {}) do table.insert(t, lang .. ":" .. Engine.VariantText(v)) end
		end
		table.insert(out, p.ord .. " " .. id .. " " .. p.pack .. " " .. table.concat(t, "|"))
	end
	local lists = {}
	for ev, byForm in pairs(Engine.index) do
		for form, byKey in pairs(byForm) do
			for k, list in pairs(byKey) do table.insert(lists, ev .. "/" .. form .. "/" .. k .. ":" .. table.concat(list, ",")) end
		end
	end
	for ev, list in pairs(Engine.byEvent) do table.insert(lists, "byEvent " .. ev .. ":" .. table.concat(list, ",")) end
	table.sort(lists)
	return table.concat(out, "\n") .. "\n" .. table.concat(lists, "\n")
end

local function Frames(limit)
	local n = 0
	while Packs.job and n < (limit or 100000) do
		UPDATE(0.016)
		n = n + 1
	end
	return n
end

local function ReadRepo(path)
	local f = io.open(REPO_ROOT .. "/" .. path, "rb")
	if not f then return "" end
	local s = f:read("*a")
	f:close()
	return s
end

T.run("C0b: the regional sources are kept as compact pieces that decode exactly", function()
	-- every area with lines of its own: the trial slice, the starting areas of W01, the zones of W02, W03 and W04 (the
	-- dungeon packs of W03, which hold the raids and battlegrounds of W04 too, belong to the continents, built with them)
	for _, z in ipairs({ "Elwynn Forest", "Dun Morogh", "Tirisfal Glades", "Mulgore", "Teldrassil", "Loch Modan", "Westfall",
		"Redridge Mountains", "Duskwood", "Silverpine Forest", "Wetlands", "Hillsbrad Foothills", "Stranglethorn Vale",
		"Arathi Highlands", "Alterac Mountains", "Badlands", "Searing Gorge", "The Hinterlands", "Swamp of Sorrows",
		"Blasted Lands", "Burning Steppes", "Eastern Plaguelands", "The Barrens", "Darkshore", "Ashenvale",
		"Stonetalon Mountains", "Thousand Needles", "Desolace", "Dustwallow Marsh", "Moonglade", "Azshara", "Tanaris",
		"Feralas", "Western Plaguelands", "Felwood", "Un'Goro Crater", "Silithus", "Winterspring", "Durotar" }) do Travel(z) end
	-- the files of the rules folders, and the regional texts of the English folder (ADR 0063), as their .toc lists them
	local files = {}
	for _, d in ipairs({ "AzerothUnspoken_Kalimdor", "AzerothUnspoken_EasternKingdoms", "AzerothUnspoken_enUS" }) do
		for _, f in ipairs(READ_TOC(REPO_ROOT .. "/" .. d, d)) do
			table.insert(files, ReadRepo(d .. "/" .. f))
		end
	end
	local all = table.concat(files, "\n")
	local sources, kept, whole, found = 0, 0, 0, 0
	for _, b in pairs(Packs.builders) do
		local list = {}
		for _, e in ipairs(b.rules) do if type(e) == "table" then table.insert(list, e.src) end end
		for _, ts in pairs(b.texts) do
			for _, t in ipairs(ts) do if t.src then table.insert(list, t.src) end end
		end
		for _, S in ipairs(list) do
			sources = sources + 1
			T.eq(S.raw, nil, "every piece is cut once the area was built: " .. S.name)
			local parts = {}
			for i, piece in ipairs(S.pieces) do
				parts[i] = S.plain[i] and piece or NS.Codec.Decode(S.kind, piece)
				if not S.plain[i] then
					T.eq(NS.Codec.Encode(S.kind, parts[i]), piece, "the code of a piece is its encoding: " .. S.name)
				end
				kept = kept + #piece
			end
			local text = table.concat(parts)
			whole = whole + #text
			if all:find("[==[\n" .. text .. "]==]", 1, true) then found = found + 1 end
		end
	end
	T.eq(sources, 108, "the fifty-four rules files and the fifty-four English regional texts files are sources")
	T.eq(found, sources, "each source decodes to the exact text of its file")
	T.ok(kept < whole * 0.6, ("the pieces are far smaller than the source (%d of %d bytes)"):format(kept, whole))
	-- a source with no dictionary, or holding a code byte, is kept as written
	T.eq(NS.Codec.Encode("rules", "a\1b"), nil, "a code byte: not encoded")
	T.eq(NS.Codec.Encode("xx", "abc"), nil, "no dictionary: not encoded")
	SENT = {}
	SlashCmdList.AZEROTHUNSPOKEN("packs")
	T.ok(Printed(NS:L("packs_sources", ("%.0f"):format(Packs:SourceBytes() / 1024), "-")), "/au packs shows what is kept")
end)

T.run("C0b: a source cut inside an entry is read with the next piece", function()
	local piece = Packs.PIECE
	Packs.PIECE = 1
	ADD_ADDON("MySourcePack", { meta = { ["X-AzerothUnspoken-Region"] = "kalimdor",
		["X-AzerothUnspoken-Areas"] = "mulgore" }, load = function()
		AzerothUnspoken:RegisterRegionalPack("mulgore", { id = "my_mulgore", languages = { "enUS" } }, [==[
	["my.m.1"] = { event = "zone", speaker = "inner", styles = { "ancient" },
		conditions = {
			["zone"] = "Mulgore" } },
	-- a comment between two entries
	["my.m.2"] = { event = "zone", speaker = "inner", styles = { "ancient" }, conditions = { zone = "Mulgore" } },
]==])
		AzerothUnspoken:RegisterRegionalTexts("mulgore", "enUS", "my_mulgore", [==[
	["my.m.1"] = { "Wind on the long grass." },
	["my.m.2"] = { "The bluffs, red at dusk." },
]==])
	end })
	Packs:Discover()
	Travel("Mulgore")
	T.ok(Engine.byId["my.m.1"] ~= nil and Engine.byId["my.m.1"].when.zone == "Mulgore", "the entry cut in two is whole")
	T.eq(Engine.byId["my.m.2"] and Engine.byId["my.m.2"].text.en[1], "The bluffs, red at dusk.", "and the next one too")
	Travel("Durotar")
	T.eq(Engine.byId["my.m.1"], nil, "dropped on leaving")
	Travel("Mulgore")
	T.eq(Engine.byId["my.m.1"] and Engine.byId["my.m.1"].text.en[1], "Wind on the long grass.", "built again from the pieces")
	Packs.PIECE = piece
	Travel("Durotar")
	Cleanup("MySourcePack")
end)

T.run("C0b: a change of area is spread over frames and no pick sees a half-built area", function()
	Travel("Durotar")
	local full = Dump()
	-- another area of Kalimdor (every zone of Kalimdor has an area pack of its own since W04)
	Travel("Silithus")
	Packs.BUDGET_MS = 0.001   -- one unit of work in a frame
	Travel("Durotar")
	T.ok(Packs.job ~= nil, "the change goes on in the next frames")
	-- first the area left behind is dropped, over frames of its own; then Durotar is built in the staging
	local function UntilStaging()
		local n = 0
		while Packs.job and not Engine.staging and n < 100000 do UPDATE(0.016); n = n + 1 end
		return n
	end
	local frames = UntilStaging() + Frames(3)
	T.ok(Packs.job ~= nil and Engine.staging ~= nil, "the area is being built, out of the selection")
	T.ok(not InIndex("kalimdor_durotar") and not InIndex("kalimdor_orgrimmar"), "no pick sees a rule of it yet")
	-- in combat the change waits
	P.combat = true
	local steps = #Packs.job.steps
	Frames(5)
	T.eq(#Packs.job.steps, steps, "no step in combat")
	P.combat = false
	frames = frames + Frames()
	T.eq(Packs.job, nil, "the change ended")
	T.ok(frames > 10, ("over many frames (%d)"):format(frames))
	T.eq(Engine.staging, nil, "nothing waits any more")
	T.eq(Dump(), full, "the same rules, ords, texts and index as a change in one go")
	local c = Packs.lastChange
	T.ok(c.key == "durotar" and c.frames > 10 and c.max >= 0 and c.ready ~= nil, "the frames of the change are recorded")
	-- a change towards another place stops the one in progress; what it built half-way is dropped
	Travel("Silithus")
	Frames()
	Travel("Durotar")
	UntilStaging()
	Frames(20)
	T.ok(Engine.staging ~= nil, "Durotar half-built")
	Travel("Elwynn Forest")
	Frames()
	T.eq(Engine.packs.kalimdor_durotar, nil, "the half-built area is gone")
	T.ok(not InIndex("kalimdor_durotar") and not InIndex("kalimdor_exploration"), "and nothing of Kalimdor is left")
	T.ok(Engine.packs.eastern_elwynn ~= nil, "Elwynn built")
	local async = Dump()
	Packs.BUDGET_MS = math.huge
	Travel("Durotar")
	Travel("Elwynn Forest")
	T.eq(async, Dump(), "the same as Elwynn built in one go")
	Travel("Durotar")
end)

---------------------------------------------------------------------------
-- ADR 0069 (U2): the change of area and the background encoding are jobs of AzerothLib-Jobs
---------------------------------------------------------------------------
local JobsLib = LibStub("AzerothLib-Jobs-1.0")

-- two small areas of Kalimdor, "tja" and "tjb", built from builders; At(area) is the character crossing the border
local function WithAreas(fn)
	Travel("Durotar")
	Packs:Complete()
	local place, budget, clock = Packs.CurrentPlace, Packs.BUDGET_MS, debugprofilestop
	for _, key in ipairs({ "tja", "tjb" }) do
		AzerothUnspoken:RegisterRegionalPack(key, function()
			local registry = {}
			for i = 1, 30 do registry[("%s.%02d"):format(key, i)] = { event = "zone", speaker = "inner", styles = { "ancient" } } end
			return { id = "pack_" .. key, languages = { "enUS" }, registry = registry }
		end)
		local lines = {}
		for i = 1, 30 do lines[i] = ('\t["%s.%02d"] = { "Line %d of %s." },\n'):format(key, i, i, key) end
		AzerothUnspoken:RegisterRegionalTexts(key, "enUS", "pack_" .. key, table.concat(lines))
	end
	local function At(area)
		ADVANCE(0.01)   -- another frame: Jobs asks GetTime
		Packs.CurrentPlace = function() return "kalimdor", area end
		Packs:Update()
	end
	Packs.BUDGET_MS = 0.001
	local ok, err = pcall(fn, At)
	P.combat, debugprofilestop = false, clock
	Packs.CurrentPlace, Packs.BUDGET_MS = place, budget
	Travel("Durotar")
	Packs:Complete()
	for _, key in ipairs({ "tja", "tjb" }) do
		Packs.builders[key], Packs.used[key] = nil, nil
		T.eq(Engine.packs["pack_" .. key], nil, key .. " is gone")
	end
	T.ok(ok, tostring(err))
end

T.run("ADR 0069: Engine.Pause is set only while a slice of ours runs, also when the job raises or is cancelled", function()
	WithAreas(function(At)
		T.eq(Engine.Pause, nil, "nothing runs")
		local real, inside, unset = Engine.AddEntry, 0, 0
		Engine.AddEntry = function(...)
			if Engine.Pause then inside = inside + 1 else unset = unset + 1 end
			return real(...)
		end
		At("tja")
		T.eq(Engine.Pause, nil, "nil after the first slice")
		while Packs.job do
			UPDATE(0.016)
			T.eq(Engine.Pause, nil, "nil between two slices")
		end
		T.ok(inside == 30 and unset == 0, "set in every slice of the build")
		Engine.AddEntry = real
		-- cancelled half-way: what waits never runs again
		At("tjb")
		for _ = 1, 20 do UPDATE(0.016) end
		local old = Packs.job
		At("tja")
		T.ok(old ~= Packs.job and Packs.job ~= nil, "a newer change in place of the one in progress")
		T.eq(Engine.Pause, nil, "nil after the cancel")
		local steps = #old.steps
		Frames()
		T.eq(#old.steps, steps, "the change left never goes on")
		T.eq(Engine.packs.pack_tjb, nil, "and leaves nothing built")
		T.ok(Engine.byId["tja.30"] ~= nil and Engine.staging == nil, "the newer one ends")
	end)
end)

T.run("ADR 0069: a change or an encoding that raises is reported, and the next one works", function()
	WithAreas(function(At)
		local errors, real, n = NS.Diagnostics.errors, Engine.AddEntry, 0
		local before = #errors
		Engine.AddEntry = function(...)
			n = n + 1
			if n == 10 then error("broken on purpose") end
			return real(...)
		end
		At("tja")
		Frames()
		Engine.AddEntry = real
		T.eq(#errors, before + 1, "one error in /au debug")
		T.ok(errors[#errors].message:find("change of area tja failed: ", 1, true) ~= nil
			and errors[#errors].message:find("broken on purpose", 1, true) ~= nil, "with the area and the reason")
		T.eq(Engine.Pause, nil, "Engine.Pause restored")
		T.ok(Packs.job == nil and Engine.staging == nil and not Packs.active.tja.building, "no change is stuck")
		T.eq(Packs.lastChange.key, "tja", "the numbers of the change that failed")
		At("tjb")
		Frames()
		T.ok(Engine.byId["tjb.30"] ~= nil and Engine.byId["tja.01"] == nil, "the next change works")
		-- the encoding
		local encode, runs = NS.Codec.Encode, Packs.encodeStats.runs
		NS.Codec.Encode = function() error("no code") end
		Packs:QueueEncode()
		for _ = 1, 3 do UPDATE(0.016) end
		NS.Codec.Encode = encode
		T.ok(#errors == before + 2 and errors[#errors].message:find("encoding the idle sources failed: ", 1, true) ~= nil,
			"one error for the encoding")
		T.ok(Packs.encode == nil and Engine.Pause == nil and Packs.encodeStats.runs == runs + 1, "nothing is stuck")
		Packs:QueueEncode()
		T.ok(Packs.encode ~= nil, "asked again")
		local limit = 0
		while Packs.encode and limit < 100000 do UPDATE(0.016); limit = limit + 1 end
		T.eq(Packs.builders.tja.texts.en[1].src.raw, nil, "and done")
	end)
end)

T.run("ADR 0069: no pause while a folder loads or a builder runs; after a folder the frame is given back", function()
	WithAreas(function(At)
		local loads, inOne = 0, nil
		ADD_ADDON("TestJobsFolder", { meta = { ["X-AzerothUnspoken-Region"] = "kalimdor", ["X-AzerothUnspoken-Areas"] = "tja" },
			load = function()
				loads = loads + 1
				local texts = {}
				for i = 1, 30 do texts[("tja.%02d"):format(i)] = { "From the folder." } end
				AzerothUnspoken:AddTexts("enUS", texts, "pack_tja")
				-- a builder that registers by itself, as an external pack may do
				AzerothUnspoken:RegisterRegionalTexts("tja", "enUS", "pack_tja", function()
					AzerothUnspoken:AddTexts("enUS", { ["tja.01"] = { "One." }, ["tja.02"] = { "Two." }, ["tja.03"] = { "Three." } }, "pack_tja")
					return { ["tja.04"] = { "Four." } }
				end)
				inOne = true
			end })
		Packs:Discover()
		local errors, jobErrors = #NS.Diagnostics.errors, 0
		At("tja")
		local n = 0
		while loads == 0 and n < 100000 do UPDATE(0.016); n = n + 1 end
		T.ok(loads == 1 and inOne, "the folder's files ran whole, in one call of the client")
		T.eq(Packs.hold, 0, "and the guard is down again")
		T.ok(Packs.job ~= nil and Engine.packs.pack_tja == nil, "the frame that loads a folder builds nothing")
		Frames()
		T.eq(#NS.Diagnostics.errors, errors, "no error: " .. tostring((NS.Diagnostics.errors[errors + 1] or {}).message))
		local texts = table.concat(Engine.byId["tja.03"].text.en, "|") .. "|" .. table.concat(Engine.byId["tja.04"].text.en, "|")
		T.ok(texts:find("Three.", 1, true) and texts:find("Four.", 1, true), "the builder ran whole: " .. texts)
		Packs.catalog.TestJobsFolder, ADDONS.TestJobsFolder = nil, nil
		for i, name in ipairs(ADDON_LIST) do if name == "TestJobsFolder" then table.remove(ADDON_LIST, i) break end end
	end)
end)

T.run("ADR 0069: never in combat, also when only UnitAffectingCombat says so; the work goes on after it", function()
	WithAreas(function(At)
		local lockdown, affecting = InCombatLockdown, UnitAffectingCombat
		for _, which in ipairs({ "InCombatLockdown", "UnitAffectingCombat" }) do
			At("tjb")
			Frames()
			At("tja")
			for _ = 1, 5 do UPDATE(0.016) end
			local job = Packs.job
			local steps = #job.steps
			InCombatLockdown = function() return which == "InCombatLockdown" end
			UnitAffectingCombat = function() return which == "UnitAffectingCombat" end
			for _ = 1, 100 do UPDATE(0.016) end
			T.eq(#job.steps, steps, which .. ": no slice in the fight")
			-- another place in the fight: the change waits for its end
			local deferred = Packs.stats.deferred
			At("tjb")
			T.ok(Packs.job == job and Packs.waiting == "region" and Packs.stats.deferred == deferred + 1, "it is put off")
			Packs.waiting = nil
			InCombatLockdown, UnitAffectingCombat = lockdown, affecting
			local n = 0
			while #job.steps == steps and n < 1000 do UPDATE(0.016); n = n + 1 end
			T.ok(n <= 33, which .. (": it goes on within half a second (%d frames)"):format(n))
			Frames()
			T.ok(Engine.byId["tja.30"] ~= nil, "and ends")
		end
	end)
end)

T.run("ADR 0069: at the login the first area goes before the encoding; asked again while it runs, a new pass follows", function()
	WithAreas(function(At)
		At("tjb")
		Frames()
		local stats, S = Packs.encodeStats, Packs.builders.tja.texts.en[1].src
		local function Encoded()
			local n = 0
			while Packs.encode and n < 100000 do UPDATE(0.016); n = n + 1 end
			return n
		end
		Packs.settled = false
		Packs:QueueEncode()
		for _ = 1, 5 do UPDATE(0.016) end
		T.ok(S.raw ~= nil and Packs.encode ~= nil, "no encoding before the end of the login")
		-- WORLD_ENTER: Settle, then Update, in a frame with all its time
		local pieces = stats.pieces
		Packs.BUDGET_MS = 4
		ADVANCE(0.01)
		Packs:Settle()
		T.eq(stats.pieces, pieces, "Settle leaves the frame to the change")
		Packs.BUDGET_MS = 0.001
		At("tja")
		T.ok(Packs.job ~= nil, "the change runs")
		while Packs.job do
			T.eq(stats.pieces, pieces, "nothing is encoded before its end")
			UPDATE(0.016)
		end
		Encoded()
		T.eq(Packs.encode, nil, "then the encoding ends")
		-- asked for while a change runs (a rules folder loaded)
		At("tjb")
		Packs:QueueEncode()
		T.ok(Packs.job ~= nil and Packs.encode ~= nil, "both wait")
		Frames()
		Encoded()
		T.eq(Packs.encode, nil, "it starts by itself after the change")
		-- a source of a key the pass has left behind
		local piece = Packs.PIECE
		Packs.PIECE = 64
		local line = '\t["t.pass.%d"] = { "A line of a place not visited yet, long enough for a piece." },\n'
		local lines = {}
		for i = 1, 20 do lines[i] = line:format(i) end
		AzerothUnspoken:RegisterRegionalTexts("tzz", "enUS", "pack_tzz", table.concat(lines))
		local runs = stats.runs
		Packs:QueueEncode()
		for _ = 1, 8 do UPDATE(0.016) end
		T.ok(#Packs.builders.tzz.texts.en[1].src.pieces > 0 and Packs.encode ~= nil, "the pass is at the last key")
		AzerothUnspoken:RegisterRegionalTexts("aaa", "enUS", "pack_aaa", line:format(1))
		Packs:QueueEncode()
		Encoded()
		T.ok(Packs.builders.aaa.texts.en[1].src.raw == nil and stats.runs == runs + 1, "encoded by the same job, in a new pass")
		Packs.PIECE, Packs.builders.aaa, Packs.builders.tzz = piece, nil, nil
	end)
end)

T.run("ADR 0069: the numbers of a change are its slices, one in a frame, at most BUDGET_MS and one unit each", function()
	WithAreas(function(At)
		-- each look at the clock is 0.25 ms after the one before
		local now = 0
		debugprofilestop = function() now = now + 0.25; return now end
		Packs.BUDGET_MS = 4
		At("tja")
		local frames = 0   -- the slice inside the event and the first OnUpdate are one frame
		while Packs.job do UPDATE(0.016); frames = frames + 1 end
		local c, sum, max = Packs.lastChange, 0, 0
		for _, ms in ipairs(c.steps) do sum, max = sum + ms, math.max(max, ms) end
		T.ok(frames > 5 and c.frames == frames and #c.steps == frames, ("frames: %d, counted %d"):format(frames, c.frames))
		T.ok(math.abs(c.ms - sum) < 0.001 and c.max == max, "ms in all and the longest slice")
		T.ok(c.max >= 3 and c.max <= 5, ("about 4 ms in a frame (%.2f)"):format(c.max))
		T.ok(c.key == "tja" and c.ready <= frames and c.dropped >= 1 and c.built == 1 and c.rules > 0, "the other numbers")
	end)
end)

T.run("ADR 0069: another addon that uses Jobs shares the frame: the change ends later, whole", function()
	WithAreas(function(At)
		local now = 0
		debugprofilestop = function() now = now + 0.25; return now end
		Packs.BUDGET_MS = 4
		local function Count(area)
			At(area)
			local n = 0
			while Packs.job do UPDATE(0.016); n = n + 1 end
			return n
		end
		At("tjb")
		Frames()
		local alone = Count("tja")
		At("tjb")
		Frames()
		local other = JobsLib:New("AnotherAddon"):Run(function(yield) while true do yield() end end)
		local shared = Count("tja")
		other:Cancel()
		T.ok(shared > alone and shared <= alone * 3, ("%d frames alone, %d with another addon"):format(alone, shared))
		T.ok(Engine.byId["tja.30"] ~= nil and #Engine.byId["tja.30"].text.en == 1, "the area is whole")
	end)
end)

T.run("ADR 0069: a client without frames does the work whole, at once", function()
	WithAreas(function(At)
		local frame = JobsLib.frame
		JobsLib.frame = nil
		At("tja")
		T.ok(Packs.job == nil and Engine.byId["tja.30"] ~= nil and #Engine.byId["tja.30"].text.en == 1, "the change ended in the call")
		T.eq(Packs.lastChange.frames, 1, "one frame")
		Packs:QueueEncode()
		T.ok(Packs.encode == nil and Packs.builders.tjb.texts.en[1].src.raw == nil, "the encoding too")
		T.eq(Engine.Pause, nil, "without Engine.Pause")
		JobsLib.frame = frame
	end)
end)

T.run("ADR 0069: Packs:Complete ends whatever is left, from every point of a change", function()
	WithAreas(function(At)
		local piece, S = Packs.PIECE, Packs.builders.tja.texts.en[1].src
		local text = S.raw
		Packs.PIECE = 64
		-- a first visit from tjb: the source is as written, so its pieces are encoded at the end of the change
		local function FirstVisit()
			At("tjb")
			Packs:Complete()
			S.raw, S.pos, S.pieces, S.plain, S.bytes = text, 1, {}, {}, #text
			At("tja")
		end
		FirstVisit()
		local all = Frames()
		local whole, ready = Dump(), Packs.lastChange.ready
		T.ok(ready < all - 10, "the encoding of the pieces takes many frames")
		for _, stop in ipairs({ 0, math.floor(ready / 3), math.floor(ready * 2 / 3), ready - 1, ready + 5 }) do
			FirstVisit()
			for _ = 1, stop do UPDATE(0.016) end
			T.ok(Packs.job ~= nil, "still in progress")
			Packs:Complete()
			T.ok(Packs.job == nil and Packs.encode == nil and Engine.staging == nil, "nothing left after " .. stop .. " frames")
			T.ok(Dump() == whole, "the same rules, texts and index after " .. stop .. " frames")
			local left = 0
			for i = 1, #S.pieces do if S.plain[i] == true then left = left + 1 end end
			T.ok(S.raw == nil and left == 0, ("every piece is encoded (%d left)"):format(left))
			T.eq(Packs.lastChange.key, "tja", "and the change is recorded")
		end
		Packs.PIECE = piece
	end)
end)

---------------------------------------------------------------------------
-- ADR 0063 (LANG-1): one folder per language, folders of earlier versions, guard 1 of Packs:Trim
---------------------------------------------------------------------------
-- how many lines of the chat hold `text`
local function Said(text)
	local n = 0
	for _, s in ipairs(SENT) do
		if type(s) == "string" and s:find(text, 1, true) then n = n + 1 end
	end
	return n
end

-- the folders of an earlier version, as they sit on disk: they declare a language and a region, and their texts are
-- those the language folder holds now
local function InstallRetired(calls)
	for _, name in ipairs(Packs.RETIRED) do
		local region = name:find("Kalimdor", 1, true) and "kalimdor" or "eastern"
		local lang = name:sub(-4)
		ADD_ADDON(name, { meta = { ["X-AzerothUnspoken-Region"] = region, ["X-AzerothUnspoken-Language"] = lang },
			load = function()
				calls.n = calls.n + 1
				AzerothUnspoken:RegisterRegionalTexts(region == "kalimdor" and "durotar" or "elwynnforest", lang,
					"kalimdor_durotar", [==[
	["dur.battle.blade.01"] = { "A line of the old folder." },
]==])
			end })
	end
end

T.run("ADR 0063: the retired folders on disk are never loaded, so no text registers twice", function()
	Travel("Durotar")
	T.eq(#Packs.RETIRED, 4, "four retired folders")
	for _, b in ipairs(Packs.BUILTIN) do
		for _, name in ipairs(Packs.RETIRED) do T.ok(b.name ~= name, name .. " is not built in") end
	end
	local function Sources()
		local out = {}
		for key, b in pairs(Packs.builders) do
			for lang, list in pairs(b.texts) do table.insert(out, key .. " " .. lang .. " " .. #list) end
		end
		table.sort(out)
		return table.concat(out, ",")
	end
	local before, texts = Sources(), #Engine.byId["dur.battle.blade.01"].text.en
	local calls = { n = 0 }
	InstallRetired(calls)
	Packs:Discover()
	for _, name in ipairs(Packs.RETIRED) do T.eq(Packs.catalog[name], nil, name .. " is not in the catalog") end
	Travel("Elwynn Forest")
	Travel("Durotar")
	for _, name in ipairs(Packs.RETIRED) do T.eq(Calls(name), 0, "LoadAddOn never asked for " .. name) end
	T.eq(calls.n, 0, "none of their files ran")
	T.eq(Sources(), before, "the same text sources as before")
	T.eq(#Engine.byId["dur.battle.blade.01"].text.en, texts, "the same variants")
end)

T.run("ADR 0063: the notice of the retired folders, once per version", function()
	local version = NS.version
	NS.db.retiredNotice = ""
	SENT = {}
	T.ok(Packs:NoticeRetired(), "said")
	local list = table.concat(Packs.RETIRED, ", ")
	T.ok(Printed(NS:L("packs_retired", list)), "the folders that can be deleted are named")
	T.eq(NS.db.retiredNotice, version, "the version is remembered")
	SENT = {}
	T.eq(Packs:NoticeRetired(), false, "not again for this version")
	FIRE("PLAYER_ENTERING_WORLD", false, true)
	T.eq(Said(Packs.RETIRED[1]), 0, "nor at the next world enter")
	NS.version = "9.9.9"
	T.ok(Packs:NoticeRetired(), "again for another version")
	NS.version = version
	SlashCmdList.AZEROTHUNSPOKEN("packs")
	T.ok(Printed(Packs.RETIRED[2] .. ": " .. NS:L("packs_retired_short")), "/au packs lists them")
	-- the settings show it as long as the folders are there (Settings > General)
	T.ok(NS.SettingsFrame:Row("opt_folders").text:GetText():find(NS:L("packs_retired", list), 1, true) ~= nil, "the settings say it too")
	-- a client without DoesAddOnExist: no notice, no error, the folders still skipped
	local exists, disable = C_AddOns.DoesAddOnExist, C_AddOns.DisableAddOn
	local disabled = 0
	C_AddOns.DoesAddOnExist, C_AddOns.DisableAddOn = nil, function() disabled = disabled + 1 end
	NS.db.retiredNotice = ""
	SENT = {}
	local ok, said = pcall(Packs.NoticeRetired, Packs)
	T.ok(ok and said == false, "no notice and no error without the API")
	Packs:Discover()
	T.eq(Packs.catalog[Packs.RETIRED[1]], nil, "still skipped")
	C_AddOns.DoesAddOnExist = exists
	Packs:NoticeRetired()
	T.eq(disabled, 0, "DisableAddOn is never called")
	C_AddOns.DisableAddOn = disable
	for _, name in ipairs(Packs.RETIRED) do Cleanup(name) end
	T.eq(#Packs:RetiredPresent(), 0, "gone once deleted")
end)

T.run("ADR 0063: a language folder of an earlier version: a clear notice, never a Lua error", function()
	local name = "AzerothUnspoken_itIT"
	local real = ADDONS[name]
	local textLang, langs, status = Packs.textLang, Packs.textLangs, Packs.status
	local locale = NS.db.locale
	local meta = {}
	for k, v in pairs(real.meta) do meta[k] = v end
	meta[Packs.META_LANGUAGE_NAME] = nil
	ADDONS[name] = { meta = meta, load = function()
		AzerothUnspoken:AddTexts("itIT", { ["battle.gen.01"] = { "Una riga di una vecchia cartella." } }, "base_combat")
	end }
	Packs.textLang, Packs.textLangs, Packs.status, Packs.reported = nil, {}, {}, {}
	NS.db.locale = "it"
	SENT = {}
	local ok, err = pcall(function() Packs:StartLanguage() end)
	T.ok(ok, "no Lua error: " .. tostring(err))
	T.ok(Printed(NS:L("packs_old_layout", name)), "update every folder together")
	T.eq(Packs.textLang, "it", "its lines still speak")
	T.eq(#Packs:OldFolders(), 1, "the settings know it too")
	SENT = {}
	Packs.textLang = nil
	Packs:StartLanguage()
	T.eq(Said(name), 0, "said once per session")
	-- without metadata the client cannot tell: nothing is said
	local get = C_AddOns.GetAddOnMetadata
	C_AddOns.GetAddOnMetadata = nil
	T.ok(not Packs:OldLayout(name), "no verdict without GetAddOnMetadata")
	C_AddOns.GetAddOnMetadata = get
	ADDONS[name] = real
	Packs.textLang, Packs.textLangs, Packs.status, Packs.reported = textLang, langs, status, {}
	NS.db.locale = locale
	T.eq(#Packs:OldFolders(), 0, "the folders of today are not old")
end)

---------------------------------------------------------------------------
-- ADR 0063 (LANG-2): class and race sources built on demand, guard 2 (the idle sources encoded in the background)
---------------------------------------------------------------------------
local CLASSES = { "druid", "hunter", "mage", "paladin", "priest", "rogue", "shaman", "warlock", "warrior" }
local RACES = { "dwarf", "gnome", "human", "nightelf", "orc", "scourge", "skyborne", "tauren", "troll" }

T.run("LANG-2: without a character (a development install) every class and race is built, then its source let go", function()
	T.eq(Engine.own, nil, "every line of every class and race in this runtime")
	local keys = {}
	for _, c in ipairs(CLASSES) do table.insert(keys, "class:" .. c) end
	for _, r in ipairs(RACES) do table.insert(keys, "race:" .. r) end
	table.sort(keys)
	T.eq(table.concat(Packs:BuiltContexts("en"), ","), table.concat(keys, ","), "the nine classes and nine races, in English")
	T.eq(#Packs:BuiltContexts("it"), 0, "nothing in Italian: its folder is not loaded")
	for _, key in ipairs(keys) do
		local c = Packs.contexts[key]
		local n, gone = 0, 0
		for _, t in ipairs(c.texts.en) do
			n = n + 1
			if t.built and t.src.released and t.src.bytes == 0 then gone = gone + 1 end
		end
		T.ok(n > 0 and gone == n and c.built.en == n, key .. ": every source built once and let go")
	end
	-- the lines of a class are in the engine, with their texts
	T.ok(Engine.byId["battle.warrior.01"] and #Engine.byId["battle.warrior.01"].text.en >= 1, "a warrior line has its texts")
	T.ok(Engine.byId["battle.nelf.01"] and #Engine.byId["battle.nelf.01"].text.en >= 1, "a night elf line has its texts")
	T.eq(#Packs:CheckContexts(), 0, "the validator finds nothing wrong with the contexts")
	T.eq(next(Engine.pendingTexts), nil, "no text waits for a rule")
end)

T.run("LANG-2: only the character's class and race are built; the others are let go at the end of the login", function()
	Travel("Durotar")
	local contexts, settled, own, ownRead = Packs.contexts, Packs.settled, Engine.own, Engine.ownRead
	local skipped, stats = Engine.skipped, { rules = Engine.ownStats.rules, texts = Engine.ownStats.texts }
	-- an orc warrior, as the client reads it before its rules are registered (ADR 0053): the mage line is not registered
	Engine.own, Engine.ownRead, Engine.skipped = { class = "warrior", race = "orc" }, true, {}
	Engine.ownStats.rules, Engine.ownStats.texts = 0, 0
	NS:RegisterPack({ id = "t_ctx", languages = { "enUS" }, registry = {
		["t.ctx.war"] = { event = "muse", speaker = "inner", styles = { "intimate" }, conditions = { class = "WARRIOR" } },
		["t.ctx.mage"] = { event = "muse", speaker = "inner", styles = { "intimate" }, conditions = { class = "MAGE" } },
		["t.ctx.orc"] = { event = "muse", speaker = "inner", styles = { "intimate" }, conditions = { race = "Orc" } },
		["t.ctx.human"] = { event = "muse", speaker = "inner", styles = { "intimate" }, conditions = { race = "Human" } },
	} })
	T.ok(Engine.byId["t.ctx.war"] ~= nil and Engine.byId["t.ctx.mage"] == nil, "the warrior line is registered, the mage's is not")
	Packs.contexts, Packs.settled = {}, false
	local pendings = 0
	for _ in pairs(Engine.pendingTexts) do pendings = pendings + 1 end
	NS:RegisterContextTexts("class:warrior", "enUS", "t_ctx", '\t["t.ctx.war"] = { "Steel first." },\n')
	NS:RegisterContextTexts("class:mage", "enUS", "t_ctx", '\t["t.ctx.mage"] = { "Words first." },\n')
	NS:RegisterContextTexts("RACE:Orc", "enUS", "t_ctx", '\t["t.ctx.orc"] = { "Blood and thunder." },\n')
	T.eq(Engine.byId["t.ctx.war"].text.en[1], "Steel first.", "the character's class is built where its file runs")
	T.eq(Engine.byId["t.ctx.orc"].text.en[1], "Blood and thunder.", "and its race (the key is read in any case)")
	local mage = Packs.contexts["class:mage"].texts.en[1]
	T.ok(not mage.built and mage.src.released and mage.src.bytes == 0, "another class is let go as its file runs, never built")
	T.eq(Engine.pendingTexts["t.ctx.mage"], nil, "its texts never became tables")
	local now = 0
	for _ in pairs(Engine.pendingTexts) do now = now + 1 end
	T.eq(now, pendings, "nothing waits for a rule")
	T.eq(Engine.ownStats.texts, 0, "and nothing was read only to be dropped")
	T.eq(table.concat(Packs:BuiltContexts("en"), ","), "class:warrior,race:orc", "built: the class and the race of the character")
	T.ok(Packs.contexts["class:warrior"].texts.en[1].src.released, "a built source is let go: a class never changes")
	local n, bytes = Packs:ReleasedContexts()
	T.ok(n == 1 and bytes > 0, ("one source let go, %d bytes"):format(bytes))
	-- a source still kept at the end of the login (a safety net: none is, in the client) is let go by Packs:Settle
	local kept = { src = { raw = "x", pos = 1, pieces = {}, plain = {}, bytes = 1 }, pack = "t_ctx" }
	table.insert(Packs.contexts["class:mage"].texts.en, kept)
	Packs:Settle()
	T.ok(Packs.settled, "the login is over")
	T.ok(kept.src.released and (Packs:ReleasedContexts()) == 2, "what was left is let go at the end of the login")
	Packs:Settle()
	T.eq((Packs:ReleasedContexts()), 2, "a second world enter changes nothing")
	table.remove(Packs.contexts["class:mage"].texts.en)
	Packs.contexts["class:mage"].released = 1
	-- a folder loaded after the login (LANG-3: another language): another race goes the same way
	NS:RegisterContextTexts("race:human", "enUS", "t_ctx", '\t["t.ctx.human"] = { "For the king." },\n')
	local human = Packs.contexts["race:human"].texts.en[1]
	T.ok(not human.built and human.src.released, "after the login another race is let go at once, never built")
	T.eq(Engine.pendingTexts["t.ctx.human"], nil, "and its texts never became tables")
	T.eq(#Packs:CheckContexts(), 0, "the validator finds nothing wrong")
	-- /au packs shows what is built, by context
	SENT = {}
	SlashCmdList.AZEROTHUNSPOKEN("packs")
	local _, gone = Packs:ReleasedContexts()
	T.ok(Printed(NS:L("packs_contexts", "class warrior, race orc, region kalimdor, area durotar", 2,
		("%.0f"):format(gone / 1024))), "/au packs lists the class, the race, the region and the area built")
	-- the validator: a source of the character's own class that was not built
	Packs.contexts["class:warrior"].texts.en[1].built = nil
	local codes = {}
	for _, p in ipairs(NS.Validator:Run().errors) do codes[p.code] = true end
	T.ok(codes.contextNotBuilt, "a context of the character's not built is an error of the validator")
	Packs.contexts["class:warrior"].texts.en[1].built = true
	-- a wrong registration: a clear error, nothing registered
	local errors = #NS.Diagnostics.errors
	NS:RegisterContextTexts("faction:horde", "enUS", "t_ctx", '\t["t.ctx.war"] = { "No." },\n')
	NS:RegisterContextTexts("class:warrior", "enUS", "t_ctx", nil)
	T.eq(#NS.Diagnostics.errors, errors + 2, "two errors in /au debug")
	T.eq(Packs.contexts["faction:horde"], nil, "no faction context")
	T.eq(#Packs.contexts["class:warrior"].texts.en, 1, "nothing added")
	Engine:DropPack("t_ctx")
	Packs.contexts, Packs.settled, Engine.own, Engine.ownRead = contexts, settled, own, ownRead
	Engine.skipped, Engine.ownStats.rules, Engine.ownStats.texts = skipped, stats.rules, stats.texts
end)

-- runs frames while the background encoding has work, at most `limit`
local function Encode(limit)
	local n = 0
	while Packs.encode and n < (limit or 100000) do
		UPDATE(0.016)
		n = n + 1
	end
	return n
end

-- is every source of the keys not built cut and encoded (or kept as written when it cannot be)?
local function IdleEncoded()
	for key, b in pairs(Packs.builders) do
		if not Packs.active[key] then
			local list = {}
			for _, e in ipairs(b.rules) do if type(e) == "table" then table.insert(list, e.src) end end
			for _, ts in pairs(b.texts) do for _, t in ipairs(ts) do if t.src then table.insert(list, t.src) end end end
			for _, S in ipairs(list) do
				if not S.released then
					if S.raw then return false, S.name .. " not cut" end
					for i = 1, #S.pieces do
						if S.plain[i] == true then return false, S.name .. " piece " .. i .. " as written" end
					end
				end
			end
		end
	end
	return true
end

T.run("LANG-2, guard 2: the idle sources are encoded in the background, over frames, outside combat, after a change", function()
	Travel("Durotar")
	Encode()
	T.eq(Packs.encode, nil, "the encoding asked at login and after the rules folders loaded is done")
	local ok, why = IdleEncoded()
	T.ok(ok, "every source of an area not built is cut and encoded: " .. tostring(why))
	T.ok(Packs.encodeStats.runs >= 1, "the job ran (the areas visited above were encoded by their changes)")
	-- a new idle source, encoded a piece per frame
	local piece, budget = Packs.PIECE, Packs.BUDGET_MS
	Packs.PIECE = 64
	local lines = {}
	for i = 1, 40 do
		table.insert(lines, ('\t["t.idle.%02d"] = { "Line %d of a place not visited yet, long enough for a piece." },\n'):format(i, i))
	end
	local text = table.concat(lines)
	AzerothUnspoken:RegisterRegionalPack("t_idle", function()
		local registry = {}
		for i = 1, 40 do
			registry[("t.idle.%02d"):format(i)] = { event = "zone", speaker = "inner", styles = { "ancient" }, conditions = { zone = "Nowhere" } }
		end
		return { id = "t_idle_pack", languages = { "enUS" }, registry = registry }
	end)
	AzerothUnspoken:RegisterRegionalTexts("t_idle", "enUS", "t_idle_pack", text)
	local S = Packs.builders.t_idle.texts.en[1].src
	Packs.BUDGET_MS = 0.001   -- one unit of work in a frame
	local frames0, pieces0 = Packs.encodeStats.frames, Packs.encodeStats.pieces
	Packs:QueueEncode()
	-- in combat it waits
	P.combat = true
	for _ = 1, 5 do UPDATE(0.016) end
	T.ok(S.raw == text and #S.pieces == 0, "nothing is cut in combat")
	T.eq(Packs.encodeStats.frames, frames0, "no frame of the encoding in combat")
	P.combat = false
	-- a change of area goes first: the encoding waits for its end
	Travel("Silithus")
	T.ok(Packs.job ~= nil, "a change over frames")
	while Packs.job do
		UPDATE(0.016)
		T.eq(Packs.encodeStats.pieces, pieces0, "no piece encoded while the change runs")
	end
	T.ok(S.raw ~= nil, "the idle source is still as written after the change")
	local frames = Encode()
	T.ok(frames > 10, ("then over many frames, a piece in each (%d)"):format(frames))
	T.eq(Packs.encode, nil, "done")
	T.ok(S.raw == nil and #S.pieces > 10, ("cut in %d pieces"):format(#S.pieces))
	local parts = {}
	for i, p in ipairs(S.pieces) do
		T.ok(S.plain[i] ~= true, "piece " .. i .. " encoded (or kept when it cannot be)")
		parts[i] = S.plain[i] and p or NS.Codec.Decode(S.kind, p)
	end
	T.eq(table.concat(parts), text, "the pieces decode to the exact source")
	T.ok(S.bytes < #text, ("smaller than written (%d of %d bytes)"):format(S.bytes, #text))
	T.ok(Packs.encodeStats.frames > frames0 and Packs.encodeStats.max >= 0, "the frames are counted for /au packs")
	SENT = {}
	SlashCmdList.AZEROTHUNSPOKEN("packs")
	T.ok(Printed(NS:L("packs_encode_done")), "/au packs shows the background encoding")
	-- nothing never visited is released, encoded or not
	-- (as if no area had been built yet: the visited ones stay for the tests of the bound below)
	local keep, used = Packs.KEEP_KB, Packs.used
	Packs.KEEP_KB, Packs.used = 0, {}
	Packs:Trim()
	T.ok(not S.released and next(Packs.released) == nil, "an area never built keeps its source whatever the bound")
	Packs.KEEP_KB, Packs.used = keep, used
	-- the encoded source builds the same texts
	Packs.BUDGET_MS = math.huge
	Packs:Build("t_idle", { en = true })
	T.eq(Engine.byId["t.idle.07"] and Engine.byId["t.idle.07"].text.en[1], "Line 7 of a place not visited yet, long enough for a piece.",
		"built from the encoded pieces")
	Packs:Drop("t_idle")
	T.eq(Engine.byId["t.idle.07"], nil, "dropped")
	Packs.builders.t_idle, Packs.used.t_idle, Packs.PIECE, Packs.BUDGET_MS = nil, nil, piece, budget
	Travel("Durotar")
end)

T.run("LANG-2: switching continents and areas keeps working once the idle sources are encoded", function()
	Travel("Durotar")
	Encode()
	local errors = #NS.Diagnostics.errors
	local full = Dump()
	Travel("Elwynn Forest")
	Encode()
	T.ok(Engine.byId["zone.elwynn.01"] and #Engine.byId["zone.elwynn.01"].text.en >= 1, "Elwynn built from its encoded source")
	T.eq(Engine.byId["zone.durotar.01"], nil, "Durotar dropped")
	Travel("Dun Morogh")
	Encode()
	T.ok(Packs.area == "dunmorogh" and Engine.packs.eastern_dunmorogh ~= nil, "another area of the same continent")
	Travel("Durotar")
	Encode()
	T.eq(Dump(), full, "back in Durotar: the same rules, ords, texts and index")
	local ok, why = IdleEncoded()
	T.ok(ok, "and every idle source is encoded: " .. tostring(why))
	T.eq(next(Packs.released), nil, "nothing was released under the bound")
	T.eq(#NS.Diagnostics.errors, errors, "no error in /au debug")
end)

T.run("C0b: beyond the bound the areas built least recently are released", function()
	local keep = Packs.KEEP_KB
	Travel("Elwynn Forest")
	Travel("Durotar")
	T.eq(next(Packs.released), nil, "under the bound nothing is released")
	Packs.KEEP_KB = 0
	Travel("Elwynn Forest")
	T.ok(Packs.released.durotar and Packs.released.kalimdor, "the sources of Kalimdor are released")
	T.ok(not Packs.released.elwynnforest, "not those of the area built now")
	local _, idle = Packs:SourceBytes()
	T.eq(idle, 0, "nothing is kept for the areas not built")
	SENT = {}
	SlashCmdList.AZEROTHUNSPOKEN("packs")
	-- the released areas are listed in order: since W02 other areas of Kalimdor come between these two
	local named = false
	for _, s in ipairs(SENT) do
		if type(s) == "string" and s:find("durotar", 1, true) and s:find("kalimdor", 1, true) then named = true end
	end
	T.ok(named, "/au packs names them")
	Travel("Durotar")
	T.eq(Engine.packs.kalimdor_durotar, nil, "Durotar has no regional lines until /reload")
	T.ok(Engine.byId["dur.battle.blade.01"] == nil, "none of its rules")
	Packs.KEEP_KB = keep
end)
T.run("ADR 0063: guard 1, an area never built keeps its source whatever the bound", function()
	Travel("Durotar")
	AzerothUnspoken:RegisterRegionalTexts("t_never", "enUS", "t_never_pack", [==[
	["t.never.1"] = { "Not visited yet." },
]==])
	local S = Packs.builders.t_never.texts.en[1].src
	local keep = Packs.KEEP_KB
	Packs.KEEP_KB = 0
	Travel("Elwynn Forest")
	T.ok(not Packs.released.t_never and not S.released and S.bytes > 0, "never built: kept")
	for key in pairs(Packs.released) do T.ok(Packs.used[key] ~= nil, "released only after a build: " .. key) end
	Packs:Trim()
	T.ok(not S.released, "still kept")
	Packs.KEEP_KB = keep
	Packs.builders.t_never = nil
	Travel("Durotar")
end)

T.run("ADR 0063: the texts of a region whose rules folder is missing are not built", function()
	Travel("Durotar")
	local builders = Packs.builders.t_norules
	T.eq(builders, nil, "a new key")
	AzerothUnspoken:RegisterRegionalTexts("t_norules", "enUS", "t_norules_pack", [==[
	["t.norules.1"] = { "No rule for me." },
]==])
	Packs:Build("t_norules", { en = true })
	T.eq(Engine.pendingTexts["t.norules.1"], nil, "nothing waits for a rule that never comes")
	Packs:Drop("t_norules")
	Packs.builders.t_norules, Packs.used.t_norules = nil, nil
end)

---------------------------------------------------------------------------
-- ADR 0063 (LANG-3): the language list follows the folders ticked in the AddOns list, and a change of language takes
-- effect without /reload. These run last: a folder cannot be unloaded, so every test above runs with English only.
---------------------------------------------------------------------------
local function Restart(locale)
	Packs.textLang, Packs.reported = nil, {}
	NS.db.locale = locale
	SENT = {}
	local ok, err = pcall(function() Packs:StartLanguage() end)
	T.ok(ok, "no Lua error: " .. tostring(err))
end

local function Count(text)
	local n = 0
	for _, s in ipairs(SENT) do
		if type(s) == "string" and s:find(text, 1, true) then n = n + 1 end
	end
	return n
end

T.run("LANG-3: a folder unticked leaves the language list; the saved choice is kept, with one notice", function()
	local itIT = ADDONS.AzerothUnspoken_itIT
	local textLang, langs = Packs.textLang, Packs.textLangs
	itIT.disabled = true
	T.eq(Packs:Enabled("AzerothUnspoken_itIT"), false, "unticked: read through C_AddOns.IsAddOnLoadable")
	T.eq(Packs:Enabled("AzerothUnspoken_enUS"), true, "English is ticked")
	T.ok(Packs:LanguageOff("it"), "Italian is off")
	T.eq(table.concat(Packs:Languages(), ","), "en", "only English can be chosen")
	local calls = Calls("AzerothUnspoken_itIT")
	Restart("it")
	T.eq(Calls("AzerothUnspoken_itIT"), calls, "LoadAddOn is not asked for a folder that is off")
	T.eq(Packs.textLang, "en", "the first language ticked, English first")
	T.eq(NS:Lang(), "en", "the interface in English")
	T.eq(NS.db.locale, "it", "the saved choice is not rewritten: ticking the folder brings it back")
	local notice = NS:L("packs_lang_off", "Italiano", "English")
	T.eq(Count(notice), 1, "one notice, with both names")
	T.eq(Count("could not be loaded"), 0, "and no other")
	-- /au language cannot choose it
	SENT = {}
	SlashCmdList.AZEROTHUNSPOKEN("language it")
	T.ok(not Loaded("AzerothUnspoken_itIT"), "/au language does not load a folder that is off")
	T.ok(Printed(NS:L("lang_list", "en = English")), "it lists the languages that can be chosen")
	-- the settings cycle only through the languages ticked
	T.eq(table.concat(Packs:Languages(), ","), "en", "the settings and the wizard see English only")
	-- without IsAddOnLoadable, GetAddOnEnableState tells; without both, the folder counts as ticked and LoadAddOn's
	-- reason DISABLED gives the same single notice
	local loadable, enable = C_AddOns.IsAddOnLoadable, C_AddOns.GetAddOnEnableState
	C_AddOns.IsAddOnLoadable = nil
	T.eq(Packs:Enabled("AzerothUnspoken_itIT"), false, "GetAddOnEnableState alone")
	C_AddOns.GetAddOnEnableState = nil
	T.eq(Packs:Enabled("AzerothUnspoken_itIT"), nil, "neither: the client cannot tell")
	T.eq(table.concat(Packs:Languages(), ","), "en,it", "then the folder counts as ticked")
	Restart("it")
	T.eq(Packs.reason.AzerothUnspoken_itIT, "DISABLED", "LoadAddOn says DISABLED")
	T.eq(Packs.textLang, "en", "English instead")
	T.eq(Count(notice), 1, "the same single notice")
	T.eq(NS.db.locale, "it", "the choice still kept")
	C_AddOns.IsAddOnLoadable, C_AddOns.GetAddOnEnableState = loadable, enable
	itIT.disabled = nil
	Packs.status.AzerothUnspoken_itIT, Packs.reason.AzerothUnspoken_itIT, Packs.attempts.AzerothUnspoken_itIT = nil, nil, nil
	Packs.textLang, Packs.textLangs, Packs.reported, Packs.offNotice = textLang, langs, {}, nil
	NS.db.locale = "en"
	T.eq(table.concat(Packs:Languages(), ","), "en,it", "ticked again: back in the list")
end)

T.run("LANG-3: choosing Italiano in the wizard loads its folder at once, and the next step is in Italian", function()
	Travel("Darkshore")
	T.eq(Packs.area, "darkshore", "in Darkshore")
	T.ok(not Loaded("AzerothUnspoken_itIT") and NS.languages.it == nil, "Italian not loaded yet")
	-- a regional pack of the area with its texts in both languages, as sources (the earlier tests built and let go the
	-- real areas: their sources are gone in this runtime)
	AzerothUnspoken:RegisterRegionalPack("darkshore", function()
		return { id = "t_lang3", registry = { ["t.lang3.1"] = { event = "zone", speaker = "inner", styles = { "ancient" } } } }
	end)
	AzerothUnspoken:RegisterRegionalTexts("darkshore", "enUS", "t_lang3", [==[
	["t.lang3.1"] = { "Dark shore." },
]==])
	local list0 = Packs.builders.darkshore.texts
	local enSource = list0.en[#list0.en].src
	T.ok(Engine.byId["t.lang3.1"] and Engine.byId["t.lang3.1"].text.en ~= nil, "built at once in English")
	T.ok(not enSource.released, "the English regional source is kept")
	local shown, reloaded
	-- the Italian text, as the folder would register it (the real folder's Darkshore sources come with it too)
	local register = ADDONS.AzerothUnspoken_itIT.load
	ADDONS.AzerothUnspoken_itIT.load = function()
		register()
		AzerothUnspoken:RegisterRegionalTexts("darkshore", "itIT", "t_lang3", [==[
	["t.lang3.1"] = { "Costa oscura." },
]==])
	end
	StaticPopupDialogs = {}
	StaticPopup_Show = function(name) shown = name end
	ReloadUI = function() reloaded = true end
	local encodes = Packs.encodeStats.runs
	NS.db.ui.wizardDone = false
	NS.Wizard:Open()
	local w = NS.Wizard:GetFrame()
	local list = w.content.children[1].languages
	local row
	for _, r in ipairs(list.rows) do if r:IsShown() and r:GetText() == "Italiano" then row = r end end
	T.ok(row ~= nil, "a row for Italiano, named from the .toc")
	local before = Calls("AzerothUnspoken_itIT")
	row:Click()
	T.ok(Loaded("AzerothUnspoken_itIT"), "its folder is loaded at once")
	T.eq(Calls("AzerothUnspoken_itIT"), before + 1, "in one LoadAddOn call")
	for _, c in ipairs(LOAD_CALLS) do T.ok(not c.combat, "outside combat: " .. c.name) end
	T.eq(NS:Lang(), "it", "the interface is Italian")
	T.ok(NS.languages.it and NS.languages.it.ui.wiz_step_preset ~= nil, "registered by the folder's Interface/")
	w.next:Click()
	local title = NS.languages.it.ui.wiz_step_preset
	local found = false
	local function Walk(f)
		for _, c in ipairs(f.children or {}) do
			if c.kind == "FontString" and c:IsShown() and (c:GetText() or ""):find(title, 1, true) then found = true end
			Walk(c)
		end
	end
	Walk(w)
	T.ok(found, "the next step is in Italian: " .. title)
	T.eq(NS:TextLang(), "it", "the lines too, without /reload")
	T.eq(BINDING_NAME_AZEROTHUNSPOKEN_SPEAK, NS.languages.it.bindings.SPEAK, "the key binding names follow the addon's language")
	-- the area the character is in, built again in Italian by an ordinary change
	Packs:Complete()
	T.ok(Packs.active.darkshore and Packs.active.darkshore.langs.it, "Darkshore built again in Italian")
	local p = Engine.byId["t.lang3.1"]
	T.ok(p and p.text.it and p.text.it[1] ~= nil and p.text.en == nil, "the area's line is rebuilt with its Italian text")
	ADDONS.AzerothUnspoken_itIT.load = register
	T.ok(enSource.released, "the English regional sources are let go")
	T.ok(Packs.encodeStats.runs > encodes, "guard 2 encoded the new language's regional sources")
	T.ok(Packs:NeedsReload(), "English stays in memory: a reload is offered to free it")
	T.eq(Packs.switch.from, "en", "the change is recorded for /au packs and /au prof")
	T.ok(not reloaded, "nothing reloads by itself")
	NS.Wizard:Finish()
	T.eq(shown, "AZEROTHUNSPOKEN_RELOAD", "the end of the wizard offers Reload now")
	T.ok(not reloaded, "still nothing without a click")
	StaticPopupDialogs.AZEROTHUNSPOKEN_RELOAD.OnAccept()
	T.ok(reloaded, "the click reloads")
	SENT = {}
	SlashCmdList.AZEROTHUNSPOKEN("packs")
	T.ok(Printed(NS:L("packs_switch_state", "English", "Italiano", ("%.0f"):format(Packs.switch.ms),
		("%.0f"):format(Packs.switch.freed / 1024))), "/au packs shows the change")
	NS.db.ui.wizardDone = true
	StaticPopupDialogs, StaticPopup_Show, ReloadUI = nil, nil, nil
end)

T.run("LANG-3: a new language is a folder: in combat it waits; English is its fallback", function()
	-- a third language, as a translator would add it: a folder with its .toc metadata, its interface and a text
	local ran = 0
	ADD_ADDON("AzerothUnspoken_deDE", { meta = { ["X-AzerothUnspoken-Language"] = "deDE",
		["X-AzerothUnspoken-Language-Name"] = "Deutsch", LoadOnDemand = "1" }, load = function()
		ran = ran + 1
		AzerothUnspoken:RegisterLanguage("de", { name = "Deutsch", ui = { opt_language = "Sprache",
			classNames = { WARRIOR = { "Krieger", "Kriegerin" } } }, bindings = { SPEAK = "Sprechen" } })
		AzerothUnspoken:AddTexts("deDE", { ["battle.gen.12"] = { "Keinen Schritt zurück." } }, "base_combat")
	end })
	Packs:Discover()
	T.ok(Packs.catalog.AzerothUnspoken_deDE and Packs.catalog.AzerothUnspoken_deDE.builtin, "found by its name and metadata")
	T.eq(table.concat(Packs:Languages(), ","), "en,de,it", "in the list without touching the core")
	T.eq(table.concat(Packs:ContentLanguages(), ","), "en,de,it", "and among the languages the validator checks")
	P.combat = true
	SENT = {}
	SlashCmdList.AZEROTHUNSPOKEN("language de")
	T.eq(ran, 0, "nothing loads in combat")
	T.eq(Packs.waiting, "switch", "the change waits for the end of the fight")
	T.ok(Printed(NS:L("packs_switch_combat", "Deutsch")), "and says so")
	T.eq(NS.db.locale, "de", "the choice is saved")
	T.eq(NS:Lang(), "it", "meanwhile the interface stays in the language in use")
	P.combat = false
	FIRE("PLAYER_REGEN_ENABLED")
	T.eq(ran, 1, "loaded after the fight")
	T.eq(Packs.waiting, nil, "nothing waits")
	T.eq(NS:Lang(), "de", "the interface is German")
	T.eq(NS:L("opt_language"), "Sprache", "its own strings")
	T.eq(NS:L("opt_enabled"), NS.languages.en.ui.opt_enabled, "English for the strings it does not have")
	T.eq(NS:Grammar("classNames", "WARRIOR")[1], "Krieger", "its grammar")
	T.eq(NS:Grammar("classNames", "MAGE")[1], NS.languages.en.ui.classNames.MAGE[1], "English grammar where it has none")
	T.eq(BINDING_NAME_AZEROTHUNSPOKEN_SPEAK, "Sprechen", "its key binding name")
	T.eq(BINDING_NAME_AZEROTHUNSPOKEN_PAUSE, NS.BINDING_NAMES.PAUSE, "English for a name it does not have")
	T.eq(NS:TextLang(), "de", "the lines in German")
	-- back to English: the core's names again
	SlashCmdList.AZEROTHUNSPOKEN("language en")
	T.eq(NS:Lang(), "en", "English again")
	T.eq(BINDING_NAME_AZEROTHUNSPOKEN_SPEAK, NS.BINDING_NAMES.SPEAK, "the core's English key binding names")
	T.ok(Packs:NeedsReload(), "three languages in memory until /reload")
	T.eq(table.concat(Packs:LoadedLanguages(), ","), "de,en,it", "listed")
	-- the regional sources of a language left cannot be built until /reload: they were let go
	T.ok(Packs.builders.darkshore.texts.it[1].src.released, "the Italian regional sources are let go")
	Cleanup("AzerothUnspoken_deDE")
	Packs:Discover()
end)
