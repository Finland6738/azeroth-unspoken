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
	-- the interface strings of both languages stay in the base addon (small)
	T.ok(NS.languages.it and NS.languages.it.ui.opt_language ~= nil, "Italian interface strings in the base")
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

T.run("changing language explains the reload and offers it", function()
	SENT = {}
	local shown, reloaded
	StaticPopupDialogs = {}
	StaticPopup_Show = function(name) shown = name end
	ReloadUI = function() reloaded = true end
	SlashCmdList.AZEROTHUNSPOKEN("language it")
	T.eq(NS:Lang(), "it", "the interface follows at once")
	T.eq(NS:TextLang(), "en", "the phrases stay in English until the reload")
	T.ok(Packs:NeedsReload(), "a reload is needed")
	T.ok(not Loaded("AzerothUnspoken_itIT"), "the Italian folder is not loaded during the session")
	T.ok(Printed("/reload"), "the message explains the reload")
	T.eq(shown, "AZEROTHUNSPOKEN_RELOAD", "the dialog is offered")
	T.ok(not reloaded, "nothing reloads without a click")
	StaticPopupDialogs.AZEROTHUNSPOKEN_RELOAD.OnAccept()
	T.ok(reloaded, "the button reloads")
	-- without StaticPopup: only the message (and the button of the settings)
	StaticPopupDialogs, StaticPopup_Show = nil, nil
	T.eq(Packs:OfferReload(), false, "no dialog without StaticPopup, no error")
	-- a phrase still comes, in English
	NS.db.pacing.globalCooldownSeconds = 0
	local rec = Engine:PickEntry("battle", NS:BuildContext(), "say")
	T.ok(rec ~= nil, "a line is still chosen")
	-- back to English: nothing to reload
	SlashCmdList.AZEROTHUNSPOKEN("language en")
	T.ok(not Packs:NeedsReload(), "English again: no reload")
	ReloadUI = nil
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
	T.eq(sources, 98, "the forty-nine rules files and the forty-nine English regional texts files are sources")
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
	Packs.BUDGET_MS = 0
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
	-- the settings show it as long as the folders are there (the help text under the sections)
	local panel = NS.SettingsFrame and NS.SettingsFrame.panel
	if panel and panel.help then
		panel:Refresh()
		T.ok((panel.help:GetText() or ""):find(NS:L("packs_retired", list), 1, true) ~= nil, "the settings say it too")
	else
		T.ok(false, "the settings panel was not found")
	end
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
