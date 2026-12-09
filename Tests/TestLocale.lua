-- FX-3 (#335, #405, #258): places, spells and creature types on a client that is not English. The client of this file
-- is Italian (GetLocale "itIT"): it names zones and subzones in Italian, while the rules, the places and the landmarks
-- are written with the English names of the client. Zones are recognised by their uiMapID, subzones by the table of
-- localised names (NS:RegisterPlaceNames), auto attacks by their spellID, creature types by their id.
local NS = ...
local Engine, Director, Place, World = NS.Engine, NS.Director, NS.Place, NS.World

local englishLocale = GetLocale
GetLocale = function() return "itIT" end

-- a table of names of the Italian client, as Data/Places.lua would hold it once read in game (these test names stand
-- for the real ones: what is tested is the mechanism, not the translation)
NS:RegisterPlaceNames({ locale = "itIT", subzones = { ["Crocevia di Prova"] = "The Crossroads" },
	zones = { ["Savane di Prova"] = "The Barrens" } })
-- the table of another client is ignored
NS:RegisterPlaceNames({ locale = "deDE", subzones = { ["Wegkreuz"] = "The Crossroads" } })

local function Fresh()
	P.zone, P.subzone, P.mapID, P.combat, P.target = "Durotar", "", nil, false, nil
	P.instance, P.instanceType = false, nil
	Director.queue, Director.log = {}, {}
end

local function Ctx() return NS:BuildContext() end
local function Match(when, ctx) return Engine.Match(when, ctx) end

---------------------------------------------------------------------------
-- Zones by uiMapID, subzones by the table of names
---------------------------------------------------------------------------
T.run("#335: an Italian zone name with its uiMapID matches the English zone of the rules", function()
	Fresh()
	P.zone, P.mapID, P.subzone = "Una Zona Italiana", 1411, ""
	local ctx = Ctx()
	T.eq(ctx.zone, "Una Zona Italiana", "the client's name stays the one shown")
	T.eq(ctx.zoneName, "Durotar", "the English name by uiMapID")
	T.ok(Match({ zone = "Durotar" }, ctx), "a zone rule written in English matches")
	T.ok(Match({ place = { zone = "Durotar" } }, ctx), "and the place scope too")
	T.ok(not Match({ zone = "Mulgore" }, ctx), "another zone does not")
	-- the selection index opens the group of the zone: regional lines of Durotar are eligible
	local n = 0
	for _, p in ipairs(Engine:Eligible(Engine:EventRules("zone"), "it", ctx, nil, time())) do
		local w = Engine.byId[p.id] and Engine.byId[p.id].when
		if w and w.zone == "Durotar" then n = n + 1 end
	end
	T.ok(n > 0, "Durotar's zone lines are eligible on an Italian client: " .. n)
	-- without uiMapID and without the name in the table: unknown, as before
	P.mapID = nil
	T.eq(Ctx().zoneName, nil, "no uiMapID, no table name: no English name")
	-- a zone of the table of names, without uiMapID
	P.zone = "Savane di Prova"
	ctx = Ctx()
	T.eq(ctx.zoneName, "The Barrens", "a zone named by the table")
	T.ok(Match({ zone = "The Barrens" }, ctx) and ctx.place.area == "thebarrens", "its rules and its area")
end)

T.run("#335: an Italian subzone name matches the English subzone of rules, places and landmarks", function()
	Fresh()
	P.zone, P.mapID, P.subzone = "Savane di Prova", 1413, "Crocevia di Prova"
	local ctx = Ctx()
	T.eq(ctx.subzoneName, "The Crossroads", "the English name from the table")
	T.ok(Match({ subzone = "The Crossroads" }, ctx), "a subzone rule matches")
	T.ok(Match({ zone = "The Crossroads" }, ctx), "a zone rule naming the subzone matches")
	T.ok(ctx.place.tags.town, "the subzone's tags of Data/Places.lua")
	T.eq(ctx.landmark, "barrens.the_crossroads", "the landmark")
	-- a name only another client's table knows is not used
	P.subzone = "Wegkreuz"
	T.eq(Ctx().subzoneName, nil, "the German table is not loaded on an Italian client")
end)

T.run("#335: /au debug says what follows the client's language", function()
	local note = Place:LocaleNote()
	T.ok(note ~= nil and note:find("itIT", 1, true) ~= nil and note:find("uiMapID", 1, true) ~= nil, tostring(note))
	GetLocale = englishLocale
	T.eq(Place:LocaleNote(), nil, "nothing to say on an English client")
	GetLocale = function() return "itIT" end
end)

---------------------------------------------------------------------------
-- #405: a leading article does not split a place
---------------------------------------------------------------------------
T.run("FX-6 (#540): the Italian place names of Data/Places.lua: subzone rules fire on an Italian client", function()
	Fresh()
	local def = NS.PLACE_NAMES and NS.PLACE_NAMES.itIT
	T.ok(def and next(def.subzones) ~= nil, "the itIT table is filled")
	NS:RegisterPlaceNames(def)
	P.zone, P.mapID, P.subzone = "Foresta di Elwynn", 1429, "Borgodoro"
	local ctx = Ctx()
	T.eq(ctx.subzoneName, "Goldshire", "Borgodoro is Goldshire")
	T.ok(Match({ subzone = "Goldshire" }, ctx), "a Goldshire rule fires")
	T.ok(ctx.place.tags.town, "the subzone's tags of Data/Places.lua")
	P.zone, P.mapID, P.subzone = "Savane", 1413, "Crocevia"
	ctx = Ctx()
	T.ok(Match({ subzone = "Crossroads" }, ctx) and Match({ subzone = "The Crossroads" }, ctx), "Crocevia: both forms")
	P.subzone = "Città Vecchia"
	T.eq(Ctx().subzoneName, "Old Town", "a name with an accent")
	-- every line maps a name to a place the content names: English values are unique and non-empty
	local seen = {}
	for it, en in pairs(def.subzones) do
		T.ok(type(it) == "string" and it ~= "" and type(en) == "string" and en ~= "", "a pair: " .. tostring(it))
		T.ok(not seen[en], "one Italian name per English name: " .. en)
		seen[en] = true
		T.ok(it ~= en, "a name the client keeps in English needs no line: " .. en)
	end
end)

T.run("#405: Crossroads and The Crossroads are one subzone", function()
	GetLocale = englishLocale
	Fresh()
	for _, name in ipairs({ "The Crossroads", "Crossroads", "the crossroads" }) do
		P.zone, P.mapID, P.subzone = "The Barrens", 1413, name
		local ctx = Ctx()
		T.ok(ctx.place.tags.town, name .. ": the town tag of the subzone")
		T.eq(ctx.landmark, "barrens.the_crossroads", name .. ": the landmark")
		T.ok(Match({ subzone = "Crossroads" }, ctx) and Match({ subzone = "The Crossroads" }, ctx), name .. ": both rules")
		T.ok(Match({ zone = { "Ratchet", "Crossroads" } }, ctx), name .. ": in a list")
	end
	T.eq(NS.PlaceName("The Temple of the Moon"), "temple of the moon", "only the leading article goes")
	T.eq(NS.PlaceName("Theramore Isle"), "theramore isle", "a name that starts with 'The' letters stays")
	-- the index keys of the rules and of the context are the same form
	local keys = Engine.IndexKeys({ subzone = "Crossroads" })
	P.subzone = "The Crossroads"
	local ctxKeys = Engine.ContextKeys(Ctx())
	local found = false
	for _, k in ipairs(ctxKeys) do if k == keys[1] then found = true end end
	T.ok(found, "the rule's group is opened: " .. keys[1])
	GetLocale = function() return "itIT" end
end)

---------------------------------------------------------------------------
-- Spells and creature types
---------------------------------------------------------------------------
local castN = 0
local function CastEvent(id, name)
	castN = castN + 1
	local guid = "fx3-" .. castN
	SPELLS[id] = name
	Director.queue, Director.log = {}, {}
	FIRE("UNIT_SPELLCAST_SENT", "player", "", guid, id)
	FIRE("UNIT_SPELLCAST_SUCCEEDED", "player", guid, id)
	local q = Director.queue[#Director.queue]
	return q and q.event or "none"
end

T.run("#335: auto attacks never speak, whatever the client calls them", function()
	Fresh()
	P.combat = true
	FIRE("PLAYER_REGEN_DISABLED")
	ADVANCE(1)
	NS.db.chance.attack = 100
	for id in pairs(NS.Triggers.SKIP_IDS) do
		T.eq(CastEvent(id, "Fernkampf " .. id), "none", "spellID " .. id .. " is skipped")
	end
	-- the same name with another id is an ordinary cast
	local control = CastEvent(99001, "Fernkampf 75")
	T.ok(control ~= "none", "control: an unknown cast goes on (" .. control .. ")")
	P.combat = false
	FIRE("PLAYER_REGEN_ENABLED")
end)

T.run("#335: the creature type by its id", function()
	Fresh()
	P.target = { name = "Bestiola", hostile = true, level = 5, ctype = "Wildtier", ctypeID = 1 }
	T.eq(Ctx().ctype, "beast", "id 1 is a beast in any language")
	P.target.ctype, P.target.ctypeID = "Untoter", 6
	T.eq(Ctx().ctype, "undead", "id 6 is undead")
	P.target.ctype, P.target.ctypeID = "Non morto", nil
	T.eq(Ctx().ctype, "undead", "without an id the Italian name still works")
	P.target = nil
end)

T.run("#258: the Italian 'scudo' is Power Word: Shield only", function()
	T.eq(NS:ClassifySpell("Parola del Potere: Scudo"), "buff", "Power Word: Shield is a buff")
	for _, name in ipairs({ "Scudo Divino", "Scudo di Fulmini", "Scudo di Mana", "Blocco con lo Scudo", "Colpo di Scudo" }) do
		T.ok(NS:ClassifySpell(name) ~= "buff", name .. " is not a buff")
	end
	T.eq(NS:ClassifySpell("Power Word: Shield"), "buff", "the English name as before")
end)

GetLocale = englishLocale
