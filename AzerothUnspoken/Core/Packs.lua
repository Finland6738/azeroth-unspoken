-- Azeroth Unspoken: language packs and regional packs (#85, #101, ADR 0025).
-- One download, several folders, fully automatic (decision D4 in #130):
--   - the base addon holds the engine, the rules, frames, vocabulary and the English interface;
--   - everything of a language lives in its LoadOnDemand folder (AzerothUnspoken_enUS, AzerothUnspoken_itIT; ADR 0063):
--     its interface and grammar (Interface/, every language but English), its base and regional texts, split by context
--     under Texts/. At start-up only the folder of the chosen language is loaded, never the others. The core knows no
--     language by name: the language folders are the addons named AzerothUnspoken_<xxYY> that declare that language
--     (`## X-AzerothUnspoken-Language`), and the list the player chooses from is the folders ticked in the AddOns list;
--   - a region (a continent) has a folder of rules (AzerothUnspoken_Kalimdor), loaded when the character enters the
--     region. Its texts are registered by the language folder as sources (strings) that are built with its rules. WoW
--     cannot unload an addon: a source or a builder (a function that returns tables) runs when it is needed and again
--     on the way back. What stays in memory after leaving is the source or the code, not the tables built from it;
--   - C0 (ADR 0048): a builder belongs to an AREA (a zone, or a capital with the zone around it: Durotar and
--     Orgrimmar are the area "durotar", Systems/Place.lua) or to a whole continent. The area the character is in is
--     built and every other area is dropped when the character changes zone, so only one area's tables are in memory.
--     A folder may also hold only some areas (`## X-AzerothUnspoken-Areas: durotar, mulgore` in its .toc): it is then
--     loaded only in those areas.
-- Every load waits for the end of combat. Nothing here asks the user to choose a pack: races, classes, weather and
-- situations are conditions inside the loaded content. Every client call goes through Compat (#82: not yet tested
-- in the client) and a missing or broken folder is reported once, with a fallback, never as a Lua error.
local ADDON, NS = ...
local Compat = NS.Compat
local Packs = NS:RegisterModule("packs")
NS.Packs = Packs

-- metadata of the .toc that declare what a folder holds (also for external packs, see PACK_FORMAT.md)
Packs.META_LANGUAGE = "X-AzerothUnspoken-Language"
Packs.META_REGION = "X-AzerothUnspoken-Region"
Packs.META_AREAS = "X-AzerothUnspoken-Areas"   -- C0: a regional folder that holds only these areas (comma-separated)
-- ADR 0063: the name of a language folder's language; the download's language folders of today's layout all have it
Packs.META_LANGUAGE_NAME = "X-AzerothUnspoken-Language-Name"
Packs.MAX_ADDONS = 1000   -- addons listed at most when looking for packs

-- The regional rules folders of the download. They are known even when the client cannot list addons or read their
-- metadata. The language folders are not listed here (ADR 0063: adding a language touches no file of the core): they are
-- found by their name and metadata (Packs:Discover), and without the listing APIs by the client's locale.
Packs.BUILTIN = {
	{ name = ADDON .. "_Kalimdor", region = "kalimdor" },
	{ name = ADDON .. "_EasternKingdoms", region = "eastern" },
}

-- Folders of earlier versions (ADR 0063): their texts are now in the language folders. One left on disk is never put in
-- the catalog nor loaded, even though its .toc declares a language and a region: its texts would register twice.
Packs.RETIRED = {
	ADDON .. "_Kalimdor_enUS",
	ADDON .. "_Kalimdor_itIT",
	ADDON .. "_EasternKingdoms_enUS",
	ADDON .. "_EasternKingdoms_itIT",
}
local retired = {}
for _, name in ipairs(Packs.RETIRED) do retired[name] = true end

---@class AUPackFolder a folder of the download (or of an external pack) that the base addon loads on demand
---@field name string folder (addon) name
---@field lang? string short language code of its phrase texts
---@field region? string region key (the continent token of ctx.place.continent)
---@field areas? table<string, boolean> C0: the areas a regional folder holds (nil = every area of its region)
---@field builtin? boolean

Packs.catalog = {}      -- [name] = AUPackFolder
Packs.status = {}       -- [name] = "loaded" | "failed"
Packs.reason = {}       -- [name] = reason of the failure (the client's, or NO_API / ERROR)
Packs.textLangs = {}    -- [lang] = true: the phrase texts of that language are in memory
Packs.textLang = nil    -- language of the phrase texts loaded at start-up (nil until the language step ran)
-- [key] = { rules = { fn, ... }, texts = { [lang] = { { fn =, pack = }, ... } } }: the key is a region (a continent)
-- or, C0, an area
Packs.builders = {}
Packs.active = {}       -- [key] = { ids = { pack id, ... }, langs = { [lang] = true } }: built regions and areas
Packs.region = nil      -- region the character is in (nil = not known yet)
Packs.area = nil        -- C0: area the character is in (nil = not known: what is built stays)
Packs.waiting = nil     -- a step that waits for the end of combat: "language" | "region"
Packs.pinned = false    -- ActivateAll: every region stays built (tests and tools)
Packs.stats = { loads = 0, builds = 0, drops = 0, deferred = 0 }
-- C0: the last change of area, for /au packs and /au prof: { key, ms (build), dropped, built, rules }
Packs.lastChange = nil
Packs.reported = {}     -- [message key .. name] = true: each problem is printed once per session
Packs.attempts = {}     -- [name] = failed LoadAddOn calls this session (#166)
Packs.empty = {}        -- [name] = true: the folder loaded but registered no content (#166)
Packs.registrations = 0 -- calls to the NS:Add* / NS:Register* functions so far (see WatchRegistrations)

-- A load that failed for one of these reasons cannot succeed later in the session (the folder is not there, is
-- disabled, damaged or for another version): it is not tried again. Any other failure (an error raised by the call, a
-- reason the client gave that is not in the list) gets MAX_ATTEMPTS tries in all.
Packs.PERMANENT = { MISSING = true, DISABLED = true, NO_API = true, CORRUPT = true, INTERFACE_VERSION = true,
	DEP_MISSING = true, DEP_DISABLED = true, DEP_CORRUPT = true, DEP_INTERFACE_VERSION = true }
Packs.MAX_ATTEMPTS = 3

local function InCombat()
	return Compat.SafeCall("InCombatLockdown") == true or Compat.SafeCall("UnitAffectingCombat", "player") == true
end
Packs.InCombat = InCombat

-- Clock in milliseconds (the client's debugprofilestop through Compat, else os.clock): the timing of a language load and
-- of a change of area, for /au packs and /au prof
local function Clock()
	local ms = Compat.SafeCall("debugprofilestop")
	if type(ms) == "number" then return ms end
	return os and os.clock and os.clock() * 1000 or 0
end
Packs.Clock = Clock

local function RegionKey(v)
	if type(v) ~= "string" then return nil end
	v = NS.Lower(v):gsub("[^a-z_]", "")
	if v == "" then return nil end
	return v
end

local function LangName(code)
	return Packs:LanguageName(code)
end

-- the folder of the download for a language: AzerothUnspoken_<xxYY> (ADR 0063). The short code of its name, or nil
local function FolderLang(name)
	local code = type(name) == "string" and name:match("^" .. ADDON .. "_(%a%a%u%u)$")
	return code and NS.Engine.LangCode(code:sub(1, 2):lower() .. code:sub(3)) or nil
end
Packs.FolderLang = FolderLang

---------------------------------------------------------------------------
-- Catalog
---------------------------------------------------------------------------
---Builds the catalog: the built-in regional folders, plus every installed addon that declares a language or a region in
---its .toc (X-AzerothUnspoken-Language, X-AzerothUnspoken-Region). A language folder of the download is one named
---AzerothUnspoken_<xxYY> that declares that language (`builtin`). Without the listing APIs (ADR 0063 §7): the English
---folder and the folder of the client's locale, if they exist. The retired folders (Packs.RETIRED) are always skipped.
function Packs:Discover()
	local catalog = {}
	for _, b in ipairs(self.BUILTIN) do
		catalog[b.name] = { name = b.name, lang = b.lang, region = b.region, builtin = true }
	end
	local state, n = Compat.Query("C_AddOns.GetNumAddOns")
	if state == Compat.AVAILABLE and type(n) == "number" then
		for i = 1, math.min(n, self.MAX_ADDONS) do
			local _, name = Compat.Query("C_AddOns.GetAddOnInfo", i)
			if type(name) == "string" and name ~= ADDON and not catalog[name] and not retired[name] then
				local _, lang = Compat.Query("C_AddOns.GetAddOnMetadata", name, self.META_LANGUAGE)
				local _, region = Compat.Query("C_AddOns.GetAddOnMetadata", name, self.META_REGION)
				local _, areas = Compat.Query("C_AddOns.GetAddOnMetadata", name, self.META_AREAS)
				lang, region = NS.Engine.LangCode(lang), RegionKey(region)
				if lang or region then
					catalog[name] = { name = name, lang = lang, region = region, areas = region and Packs.AreaSet(areas),
						builtin = (lang and not region and FolderLang(name) == lang) or nil }
				end
			end
		end
	else
		-- the client cannot list its addons: the folders of English and of the client's language, by name
		local locale = Compat.SafeCall("GetLocale")
		for _, code in ipairs({ "enUS", type(locale) == "string" and locale or false }) do
			local name = code and (ADDON .. "_" .. code)
			local lang = name and FolderLang(name)
			if lang and not catalog[name] and self:Exists(name) ~= false then
				catalog[name] = { name = name, lang = lang, builtin = true }
			end
		end
	end
	self.catalog = catalog
	return catalog
end

---The areas of a `## X-AzerothUnspoken-Areas` line as a set (nil when there is none: every area of the region).
---@param v any "durotar, mulgore"
---@return table<string, boolean>?
function Packs.AreaSet(v)
	if type(v) ~= "string" then return nil end
	local set
	for part in v:gmatch("[^,]+") do
		local key = RegionKey(part)
		if key then
			set = set or {}
			set[key] = true
		end
	end
	return set
end

-- folders of the catalog that match, in name order (deterministic): region nil = not regional. C0: with `area`, a
-- folder that holds only some areas matches only one of them; without, only the folders of the whole region
local function Folders(region, lang, area)
	local out = {}
	for name, f in pairs(Packs.catalog) do
		if f.region == region and f.lang == lang and (f.areas == nil or (area ~= nil and f.areas[area])) then
			table.insert(out, name)
		end
	end
	table.sort(out)
	return out
end
Packs.Folders = Folders

---Is the folder loaded (by us, by the client because it is not LoadOnDemand, or by a test)?
---@param name string
---@return boolean
function Packs:IsLoaded(name)
	if self.status[name] == "loaded" then return true end
	local state, loadedOrLoading, loaded = Compat.Query("C_AddOns.IsAddOnLoaded", name)
	if state ~= Compat.AVAILABLE then return false end
	if loaded ~= nil then return loaded == true end
	return loadedOrLoading == true
end

---Does the client know the folder? nil if it cannot tell.
---@param name string
---@return boolean?
function Packs:Exists(name)
	local state, exists = Compat.Query("C_AddOns.DoesAddOnExist", name)
	if state ~= Compat.AVAILABLE or type(exists) ~= "boolean" then return nil end
	return exists
end

---Counts the calls to the registration functions of the addon (NS:AddTexts, NS:RegisterPack, NS:RegisterRegionalPack,
---NS:RegisterNPCs...): a folder that registered nothing when it loaded is empty (#166). Wraps the functions that exist
---now, once; the folders load later.
function Packs:WatchRegistrations()
	if self.watching then return end
	self.watching = true
	for key, fn in pairs(NS) do
		if type(key) == "string" and type(fn) == "function" and (key:sub(1, 3) == "Add" or key:sub(1, 8) == "Register") then
			NS[key] = function(...)
				Packs.registrations = Packs.registrations + 1
				return fn(...)
			end
		end
	end
end

-- a folder that failed and cannot succeed now: permanent reason, or too many tries
local function GivenUp(self, name)
	if self.status[name] ~= "failed" then return false end
	return self.PERMANENT[self.reason[name]] == true or (self.attempts[name] or 0) >= self.MAX_ATTEMPTS
end

---Loads a folder with C_AddOns.LoadAddOn. Never in combat (the caller defers). Never raises. A failure that cannot
---change during the session is remembered (no new call on the next region change); a load that works but registers
---nothing is reported once as empty.
---@param name string
---@return boolean ok
---@return string? reason the client's reason (MISSING, DISABLED, DEP_MISSING, CORRUPT, INTERFACE_VERSION...), or
---NO_API when the client has no LoadAddOn, ERROR when the call raised
function Packs:Load(name)
	if self:IsLoaded(name) then
		self.status[name] = "loaded"
		return true
	end
	if GivenUp(self, name) then return false, self.reason[name] end
	local before = self.registrations
	local t0 = Clock()
	local state, loaded, reason = Compat.Query("C_AddOns.LoadAddOn", name)
	self.loadMs[name] = Clock() - t0
	if state == Compat.MISSING then
		reason = "NO_API"
	elseif state ~= Compat.AVAILABLE then
		reason = "ERROR"
	elseif loaded ~= true then
		reason = type(reason) == "string" and reason ~= "" and reason or "UNKNOWN"
	else
		self.status[name], self.reason[name] = "loaded", nil
		self.stats.loads = self.stats.loads + 1
		if self.registrations == before then
			self.empty[name] = true
			self:Report("packs_empty", name, name)
		end
		return true
	end
	self.status[name], self.reason[name] = "failed", reason
	self.attempts[name] = (self.attempts[name] or 0) + 1
	return false, reason
end

-- prints a problem once per session and keeps it in the diagnostics (/au debug)
function Packs:Report(key, name, ...)
	local id = key .. ":" .. tostring(name)
	if self.reported[id] then return end
	self.reported[id] = true
	local msg = NS:L(key, ...)
	NS:Print(msg)
	if NS.Diagnostics then NS.Diagnostics:Error("packs", msg) end
end

---------------------------------------------------------------------------
-- Folders of earlier versions (ADR 0063)
---------------------------------------------------------------------------
---The retired folders that are on disk, in the order of Packs.RETIRED. Empty when the client cannot tell
---(no C_AddOns.DoesAddOnExist): they are skipped anyway.
---@return string[]
function Packs:RetiredPresent()
	local out = {}
	for _, name in ipairs(self.RETIRED) do
		if self:Exists(name) == true then table.insert(out, name) end
	end
	return out
end

---Says once per version which retired folders can be deleted (the settings show it too, as long as they are there).
---The addon never disables or deletes them: the AddOns list and the disk are the player's.
---@return boolean said
function Packs:NoticeRetired()
	if not NS.db or NS.db.retiredNotice == NS.version then return false end
	local names = self:RetiredPresent()
	if #names == 0 then return false end
	NS.db.retiredNotice = NS.version
	NS:Print(NS:L("packs_retired", table.concat(names, ", ")))
	return true
end

---Is a loaded language folder of the download from before ADR 0063 (its .toc has no language name)? Its regional
---texts were in the retired folders, so the regional lines are missing until every folder is updated. False when the
---client cannot read metadata.
---@param name string
---@return boolean
function Packs:OldLayout(name)
	local f = self.catalog[name]
	if not (f and f.builtin and f.lang and not f.region) or self.status[name] ~= "loaded" then return false end
	local state, value = Compat.Query("C_AddOns.GetAddOnMetadata", name, self.META_LANGUAGE_NAME)
	return state == Compat.AVAILABLE and (type(value) ~= "string" or value == "")
end

---The loaded language folders of the old layout, in name order.
---@return string[]
function Packs:OldFolders()
	local out = {}
	for _, name in ipairs(NS.Engine.SortedKeys(self.catalog)) do
		if self:OldLayout(name) then table.insert(out, name) end
	end
	return out
end

---------------------------------------------------------------------------
-- Language (#85, ADR 0063 §7)
---------------------------------------------------------------------------
Packs.loadMs = {}       -- [name] = milliseconds of its LoadAddOn call (the language folders: the cost of ADR 0063 §3)
Packs.switch = nil      -- the last change of language: { from, to, ms, loaded = the folder was read for it, freed }
Packs.offNotice = nil   -- the language whose folder was found off at start-up (one notice, the choice stays saved)

---Is the folder ticked in the AddOns list for this character? Read through Compat with C_AddOns.IsAddOnLoadable (the
---reason tells a folder off, or one whose dependency is off) or C_AddOns.GetAddOnEnableState; nil when the client can
---tell neither (then it counts as enabled and LoadAddOn's reason DISABLED catches it). Never in the dump's tests: #82.
---@param name string
---@return boolean?
function Packs:Enabled(name)
	if self.status[name] == "loaded" then return true end
	local who = Compat.SafeCall("UnitName", "player")
	who = type(who) == "string" and who ~= "" and who or nil
	local state, loadable, reason
	if who then
		state, loadable, reason = Compat.Query("C_AddOns.IsAddOnLoadable", name, who, true)
	else
		state, loadable, reason = Compat.Query("C_AddOns.IsAddOnLoadable", name)
	end
	if state == Compat.AVAILABLE and type(loadable) == "boolean" then
		-- a folder loaded on demand may be reported as such: it is not off; a folder not installed is not "off" either
		-- (LoadAddOn says MISSING)
		if reason == "MISSING" then return nil end
		return loadable or reason == "DEMAND_LOADED"
	end
	if who then
		state, loadable = Compat.Query("C_AddOns.GetAddOnEnableState", name, who)
	else
		state, loadable = Compat.Query("C_AddOns.GetAddOnEnableState", name)
	end
	if state == Compat.AVAILABLE and type(loadable) == "number" then return loadable > 0 end
	return nil
end

---Is every folder of the language off in the AddOns list? False when it has none, or when the client cannot tell.
---@param lang string
---@return boolean
function Packs:LanguageOff(lang)
	local names = Folders(nil, lang)
	if #names == 0 then return false end
	for _, name in ipairs(names) do
		if self:Enabled(name) ~= false then return false end
	end
	return true
end

---The languages the player can choose (the wizard, the settings, /au language): those whose folder is installed and
---ticked, and those registered with no folder (an external pack always loaded; English, when its folder is not
---installed at all). English first, then the others by code. With none, English: the core's interface (ADR 0063 §7).
---@return string[]
function Packs:Languages()
	local out, seen, withFolder = {}, {}, {}
	for _, f in pairs(self.catalog) do
		if f.lang and not f.region then withFolder[f.lang] = true end
	end
	for _, lang in ipairs(NS.Engine.SortedKeys(withFolder)) do
		if not self:LanguageOff(lang) then
			table.insert(out, lang)
			seen[lang] = true
		end
	end
	for _, code in ipairs(NS.languageOrder) do
		if not withFolder[code] and not seen[code] then
			table.insert(out, code)
			seen[code] = true
		end
	end
	table.sort(out, function(x, y)
		if (x == "en") ~= (y == "en") then return x == "en" end
		return x < y
	end)
	if #out == 0 then out[1] = "en" end
	return out
end

---The languages the addon's own content must cover (the validator's checks of the dialogue answers, the arcs, the
---monologues): English and the language of every language folder of the download in the catalog, English first. A
---language added by an external pack is not one of them.
---@return string[]
function Packs:ContentLanguages()
	local set = { en = true }
	for _, f in pairs(self.catalog) do
		if f.builtin and f.lang and not f.region then set[f.lang] = true end
	end
	set.en = nil
	local out = NS.Engine.SortedKeys(set)
	table.insert(out, 1, "en")
	return out
end

---Can the player choose the language now? (A folder installed and ticked, or a language registered with no folder.)
---@param lang string
---@return boolean
function Packs:IsAvailable(lang)
	for _, code in ipairs(self:Languages()) do
		if code == lang then return true end
	end
	return false
end

---The name of a language, read without loading its folder (ADR 0063): `## X-AzerothUnspoken-Language-Name` of its
---folder, else the name it registered, else its code.
---@param code string
---@return string
function Packs:LanguageName(code)
	local l = code and NS.languages[code]
	if l and l.name and l.name ~= code then return l.name end
	for _, name in ipairs(code and Folders(nil, code) or {}) do
		local state, value = Compat.Query("C_AddOns.GetAddOnMetadata", name, self.META_LANGUAGE_NAME)
		if state == Compat.AVAILABLE and type(value) == "string" and value ~= "" then return value end
	end
	return tostring(code)
end

---Is there a folder for the phrase texts of the language? A language added by an external pack that is always
---loaded has none: its texts are already in memory.
---@param lang string
---@return boolean
function Packs:HasLanguagePack(lang)
	return #Folders(nil, lang) > 0
end

---Loads the folders of a language: its interface, its key binding names and its texts register in that call. True if
---its texts are now in memory. A language with no folder counts only when it is registered (an external pack always
---loaded, or the core's English).
---@param lang string
---@return boolean ok
---@return string? failed folder that could not be loaded
---@return string? reason
function Packs:LoadLanguage(lang)
	local names = Folders(nil, lang)
	if #names == 0 then
		if NS.languages[lang] then
			self.textLangs[lang] = true
			return true
		end
		return false, nil, "MISSING"
	end
	local ok, failed, why = true, nil, nil
	for _, name in ipairs(names) do
		local loaded, reason = self:Load(name)
		if not loaded then ok, failed, why = false, name, reason end
	end
	-- a folder that did load still gave its texts: the language counts if at least one did
	for _, name in ipairs(names) do
		if self.status[name] == "loaded" then self.textLangs[lang] = true end
	end
	return ok, failed, why
end

---The language step of the start-up: only the chosen language, or the first one ticked. A language folder of an
---earlier version is reported ("update every folder together").
function Packs:StartLanguage()
	if InCombat() then return self:Defer("language") end
	self:PickLanguage()
	for _, name in ipairs(self:OldFolders()) do self:Report("packs_old_layout", name, name) end
	-- guard 2 (ADR 0063): the regional sources the language folder registered are encoded once the login is over
	self:QueueEncode()
end

---The language saved by the player. Config:Load cannot keep a language that is not registered yet (its folder loads
---after it): the choice waits in Config.pendingLocale. When that language has a folder in the catalog, ticked or not,
---the choice is put back at once, so that a folder unticked for a while never rewrites it (ADR 0063 §7).
---@return string
function Packs:SavedLang()
	local Config = NS.Config
	local pending = Config and Config.pendingLocale
	if pending and NS.db and #Folders(nil, pending) > 0 then
		NS.db.locale = pending
		Config.pendingLocale = nil
	end
	return (NS.db and NS.db.locale) or "en"
end

---Loads the texts of the chosen language. Its folder off (ADR 0063 §7): the first language ticked, English first, with
---one notice, and the saved choice is not rewritten: ticking the folder again brings the language back. No language
---folder at all: the English interface of the core and a narrator with no lines, with one notice.
function Packs:PickLanguage()
	-- texts already in memory (folders that are not LoadOnDemand, or loaded by a test) count as loaded
	for name, f in pairs(self.catalog) do
		if f.lang and not f.region and self:IsLoaded(name) then
			self.status[name] = "loaded"
			self.textLangs[f.lang] = true
		end
	end
	local lang = self:SavedLang()
	local off = self:LanguageOff(lang)
	local ok, failed, reason = false, nil, nil
	if not off then ok, failed, reason = self:LoadLanguage(lang) end
	if self.textLangs[lang] then
		self.textLang = lang
		if not ok then self:Report("packs_failed", failed, failed, reason) end
		NS:ApplyBindingNames()
		return
	end
	off = off or reason == "DISABLED"
	for _, code in ipairs(self:Languages()) do
		if code ~= lang and not self:LanguageOff(code) and (self:LoadLanguage(code) and self.textLangs[code]) then
			self.textLang = code
			if off then
				self.offNotice = lang
				self:Report("packs_lang_off", lang, LangName(lang), LangName(code))
			else
				self:Report("packs_failed", failed, failed or "?", reason or "?")
				self:Report("packs_fallback", code, LangName(code))
			end
			NS:ApplyBindingNames()
			return
		end
	end
	-- nothing to fall back on: the narrator stays silent for the phrases, the rest of the addon works in English
	self.textLang = lang
	self:Report("packs_none", lang)
	NS:ApplyBindingNames()
end

---Language of the phrase texts: the chosen one when its texts are in memory, otherwise the one loaded instead (its
---folder off or missing, or a change of language waiting for the end of combat).
---@return string
function Packs:TextLang()
	local lang = NS:Lang()
	if self.textLang == nil or self.textLangs[lang] or not self:HasLanguagePack(lang) then return lang end
	return self.textLang
end

---Are the phrase texts of the language in memory? (The validator checks only these.)
---@param lang string
---@return boolean
function Packs:TextsLoaded(lang)
	if self.textLang == nil then return true end
	return self.textLangs[lang] == true or not self:HasLanguagePack(lang)
end

---The languages whose phrase texts are in memory, in code order.
---@return string[]
function Packs:LoadedLanguages()
	local out = {}
	for lang in pairs(self.textLangs) do
		if self:HasLanguagePack(lang) then table.insert(out, lang) end
	end
	table.sort(out)
	return out
end

---Would a reload free memory? After a change of language the previous language stays in memory until /reload (WoW
---cannot unload an addon): the settings offer "Reload now" while it does (ADR 0063 §7).
---@return boolean
function Packs:NeedsReload()
	return #self:LoadedLanguages() > 1
end

---Called when the user changes the language (settings, /au language, wizard). The new folder is loaded at once, outside
---combat (in combat after it, PLAYER_REGEN_ENABLED): its interface, key binding names and texts register, and the area
---the character is in is built again in the new language by an ordinary change (ADR 0063 §7). Reloading only frees the
---memory of the previous language: it is offered with a button, never done without a click.
---@return boolean changed the language of the lines changes (now or after the fight)
function Packs:OnLanguageChanged()
	if self.textLang == nil or self.waiting == "language" then
		-- the language step has not run yet: it will pick the language just chosen
		return false
	end
	if InCombat() then
		self:Defer("switch")
		NS:Print(NS:L("packs_switch_combat", LangName(NS.db and NS.db.locale)))
		return true
	end
	return self:SwitchLanguage()
end

---The change of language itself (outside combat): loads the chosen language's folder in one call, lets go the regional
---sources of every other language (they cannot be built while another language is chosen), queues guard 2 for the new
---regional sources and builds the current area again in the new language.
---@return boolean changed
function Packs:SwitchLanguage()
	local lang = (NS.db and NS.db.locale) or "en"
	local from = self.textLang
	if lang == from and self.textLangs[lang] then
		NS:ApplyBindingNames()
		return false
	end
	local had = self.textLangs[lang] == true
	local t0 = Clock()
	local ok, failed, reason = self:LoadLanguage(lang)
	local ms = Clock() - t0
	if not self.textLangs[lang] then
		-- the folder could not be loaded: the interface stays in the language in use
		NS:Print(NS:L("packs_failed", tostring(failed or lang), tostring(reason or "?")))
		NS:ApplyBindingNames()
		return false
	end
	if not ok then self:Report("packs_failed", failed, failed, reason) end
	self.textLang = lang
	if self.offNotice == lang then self.offNotice = nil end
	local freed = 0
	for _, other in ipairs(self:LoadedLanguages()) do
		if other ~= lang then freed = freed + self:ReleaseLanguage(other) end
	end
	self.switch = { from = from, to = lang, ms = ms, loaded = not had, freed = freed }
	-- guard 2 (ADR 0063): the regional sources the folder just registered are encoded in the background
	if not had then self:QueueEncode() end
	NS:ApplyBindingNames()
	NS:Print(NS:L(self:NeedsReload() and "packs_switched_reload" or "packs_switched", LangName(lang)))
	-- the area the character is in, in the new language: an ordinary change, over frames
	self:Update()
	return true
end

---Lets go the regional sources of a language that is no longer chosen (ADR 0063 §7): they cannot be built while another
---language is chosen, and its lines come back after /reload. The texts already in the engine stay until /reload.
---@param lang string
---@return integer bytes let go
function Packs:ReleaseLanguage(lang)
	local bytes = 0
	for _, key in ipairs(NS.Engine.SortedKeys(self.builders)) do
		for _, t in ipairs(self.builders[key].texts[lang] or {}) do
			if t.src then bytes = bytes + Packs.Release(t.src) end
		end
	end
	return bytes
end

---Shows the reload dialog, if the client has StaticPopup. False if it could not.
---@return boolean
function Packs:OfferReload()
	local dialogs = Compat.Resolve("StaticPopupDialogs")
	local show = Compat.Resolve("StaticPopup_Show")
	if type(dialogs) ~= "table" or type(show) ~= "function" then return false end
	dialogs.AZEROTHUNSPOKEN_RELOAD = {
		text = NS:L("packs_reload_popup", LangName(NS:Lang())),
		button1 = NS:L("packs_reload_btn"), button2 = NS:L("packs_later"),
		OnAccept = function() Packs:Reload() end,
		timeout = 0, whileDead = true, hideOnEscape = true, preferredIndex = 3,
	}
	return pcall(show, "AZEROTHUNSPOKEN_RELOAD") and true or false
end

---Reloads the interface: only from a click (dialog or settings button).
---@return boolean
function Packs:Reload()
	local reload = Compat.Resolve("C_UI.Reload") or Compat.Resolve("ReloadUI")
	if type(reload) ~= "function" then
		NS:Print(NS:L("packs_reload_manual"))
		return false
	end
	return pcall(reload) and true or false
end

---------------------------------------------------------------------------
-- Keys shared between packs (#69)
---------------------------------------------------------------------------
-- Scripts (RegisterDialogues), NPCs (RegisterNPCs), places (RegisterPlaces) and arcs (RegisterArcs) are registered
-- by key. A pack that registers a key another pack already holds is REFUSED (the entry is not registered, a
-- `keyCollision` error goes to /au debug and to the validator) unless it says `override = true`, on the entry or on
-- the whole call: then it replaces the entry, and a `keyOverride` warning records who replaced what. The same pack
-- registering its own key again (a regional pack built again after a return) replaces it silently: it is the owner.
-- A pack with no `pack` id is never recognised as the owner: it can claim a free key but not register it twice.
Packs.KEY_KINDS = { script = "script", npc = "NPC", place = "place", arc = "arc" }
Packs.claims = {}       -- [kind .. ":" .. key] = pack id that holds the key ("" = a pack with no id)
Packs.collisions = {}   -- { code = "keyCollision" | "keyOverride", kind, key, pack, owner } in order, no repeats

---Asks to register `key`. Returns true if the caller may write the entry.
---@param kind string script | npc | place | arc
---@param key string|number
---@param pack? string id of the pack that registers (nil: unnamed)
---@param override? boolean the entry (or the call) asked to replace
---@return boolean allowed
function Packs:Claim(kind, key, pack, override)
	local id = kind .. ":" .. tostring(key)
	local owner = self.claims[id]
	pack = type(pack) == "string" and pack ~= "" and pack or ""
	if owner == nil or (owner == pack and pack ~= "") then
		self.claims[id] = pack
		return true
	end
	local code = override == true and "keyOverride" or "keyCollision"
	local who, other = pack ~= "" and pack or "(a pack with no id)", owner ~= "" and owner or "(a pack with no id)"
	local msg = ("%s '%s': %s %s %s"):format(Packs.KEY_KINDS[kind] or kind, tostring(key), who,
		override == true and "replaces the entry of" or "was refused: already registered by", other)
	local seen = false
	for _, c in ipairs(self.collisions) do
		if c.code == code and c.kind == kind and tostring(c.key) == tostring(key) and c.pack == pack then seen = true end
	end
	if not seen then
		table.insert(self.collisions, { code = code, kind = kind, key = key, pack = pack, owner = owner, msg = msg })
	end
	NS.Diagnostics:Error("packs", msg)
	if override == true then
		self.claims[id] = pack
		return true
	end
	return false
end

---Problems of the shared keys for the validator: { level, code, key, msg }.
---@return { level: string, code: string, key: string, msg: string }[]
function Packs:CheckKeys()
	local out = {}
	for _, c in ipairs(self.collisions) do
		table.insert(out, { level = c.code == "keyCollision" and "error" or "warning", code = c.code,
			key = c.kind .. ":" .. tostring(c.key), msg = c.msg })
	end
	return out
end

---------------------------------------------------------------------------
-- Regions (#101)
---------------------------------------------------------------------------
-- C0b (ADR 0049): a builder is a function that returns the tables, or a SOURCE: the entries written as Lua source in a
-- string (`["id"] = { ... },` one after the other), which costs far less to keep than compiled code. A source is cut into
-- pieces when it is first read; each piece is kept encoded (Core/SourceCodec.lua) and decoded and compiled again on the
-- next build. A source: { raw = what is not cut yet (nil once all is cut), pos = where the next piece starts,
-- pieces = { piece, ... }, plain = { [i] = true: piece i kept as written }, kind = its dictionary ("rules" or the
-- language), name = chunk name, bytes = bytes it keeps, released = true once the bound let it go }.
Packs.PIECE = 4096        -- bytes of source in a piece, at least: a piece ends where an entry begins
Packs.BUDGET_MS = 4       -- milliseconds of a frame this addon takes at most, outside combat, of the 4 that all the addons
                          -- with Jobs share (math.huge: a change of area in one go)
Packs.KEEP_KB = 32768     -- the bound: kilobytes of sources kept for the areas not built now (see Trim)
Packs.released = {}       -- [key] = true: its sources were let go to keep the bound (its lines are back after /reload)
Packs.used = {}           -- [key] = order of its last build: the least recently built are released first
Packs.useSeq = 0
Packs.job = nil           -- the change of area in progress (see Update)
Packs.hold = 0            -- > 0 while a folder loads or a builder runs: no pause inside a call of the client or a pcall

local function Builders(region)
	local b = Packs.builders[region]
	if not b then
		b = { rules = {}, texts = {} }
		Packs.builders[region] = b
	end
	return b
end

local function NewSource(src, kind, name)
	return { raw = src, pos = 1, pieces = {}, plain = {}, kind = kind, name = name, bytes = #src }
end

---Registers the rules of a regional pack (called by the regional folder when it is loaded). The builder returns a
---v2 pack table (as for RegisterPack); it runs when the area (or the region) is entered, and again after a return.
---C0b: or the pack without its registry (`id`, `name`, `languages`, declarations) and the registry entries as a source.
---@param region string C0: an area key ("durotar", "elwynnforest": built only in that area) or a continent token
---("kalimdor", "eastern": built anywhere on the continent, for the few lines that name places all over it)
---@param builder (fun(): table)|table the builder, or the pack without its registry
---@param source? string with a pack table: the entries of its registry, `["id"] = { ... },` (Lua source)
function NS:RegisterRegionalPack(region, builder, source)
	region = RegionKey(region)
	local entry = builder
	if type(builder) == "table" and type(source) == "string" then
		entry = { header = builder, src = NewSource(source, "rules", "=" .. tostring(region) .. " rules") }
	elseif type(builder) ~= "function" then
		entry = nil
	end
	if not region or not entry then
		NS.Diagnostics:Error("packs", "RegisterRegionalPack: region and builder (or pack and source) required")
		return
	end
	table.insert(Builders(region).rules, entry)
	-- a folder loaded while its region is already built (an external pack loaded late): build it now
	local a = Packs.active[region]
	if a and not a.building then Packs:BuildRules(region, entry, a) end
end

---Registers the texts of a regional pack in one language. The builder returns { [id] = variants } like AddTexts;
---packId is the pack of the rules (its texts stay compact strings, ADR 0024). C0b: or the entries as a source.
---@param region string
---@param lang string "enUS", "itIT" or the short code
---@param packId string
---@param builder (fun(): table)|string the builder, or the entries `["id"] = { variants },` (Lua source)
function NS:RegisterRegionalTexts(region, lang, packId, builder)
	region, lang = RegionKey(region), NS.Engine.LangCode(lang)
	local t
	if type(builder) == "function" then
		t = { fn = builder, pack = packId }
	elseif type(builder) == "string" and lang then
		t = { src = NewSource(builder, lang, "=" .. tostring(region) .. " " .. lang), pack = packId }
	end
	if not region or not lang or not t then
		NS.Diagnostics:Error("packs", "RegisterRegionalTexts: region, language and builder (or source) required")
		return
	end
	local b = Builders(region)
	b.texts[lang] = b.texts[lang] or {}
	table.insert(b.texts[lang], t)
	local a = Packs.active[region]
	if a and a.langs[lang] and not a.building then Packs:BuildTexts(region, lang, t) end
end

local function Pause()
	local pause = NS.Engine.Pause
	if pause then pause() end
end

-- runs a builder: whole, since Lua 5.1 cannot pause inside a pcall
local function CallBuilder(fn)
	Packs.hold = Packs.hold + 1
	local ok, result = pcall(fn)
	Packs.hold = Packs.hold - 1
	return ok, result
end

-- cuts the next piece of a source: it ends where the first entry that begins PIECE bytes on begins. The piece is kept
-- as written until Packs:Compact encodes it (after the build: the lines of a first visit are not delayed by it).
local function Cut(S)
	local raw, pos = S.raw, S.pos
	local stop = raw:find("\n[ \t]*%[", pos + Packs.PIECE)
	local i = #S.pieces + 1
	S.pieces[i], S.plain[i] = raw:sub(pos, stop or -1), true
	if stop then
		S.pos = stop + 1
	else
		S.raw, S.pos = nil, nil
	end
end
Packs.Cut = Cut

-- every source of the builders, in a fixed order
local function EachSource(fn)
	for _, key in ipairs(NS.Engine.SortedKeys(Packs.builders)) do
		local b = Packs.builders[key]
		for _, e in ipairs(b.rules) do
			if type(e) == "table" then fn(e.src, key) end
		end
		for _, lang in ipairs(NS.Engine.SortedKeys(b.texts)) do
			for _, t in ipairs(b.texts[lang]) do
				if t.src then fn(t.src, key) end
			end
		end
	end
end

-- encodes piece i of a source, kept as written until now; a piece that cannot be encoded stays as written ("kept")
local function EncodePiece(S, i)
	local text = S.pieces[i]
	local enc = NS.Codec.Encode(S.kind, text)
	if enc then
		S.pieces[i], S.plain[i] = enc, nil
		S.bytes = S.bytes - #text + #enc
	else
		S.plain[i] = "kept"
	end
end

---Encodes the pieces kept as written (Core/SourceCodec.lua), one at a time with a pause after each: the end of a change,
---once the new area speaks. A piece that cannot be encoded stays as written.
function Packs:Compact()
	EachSource(function(S)
		for i = 1, #S.pieces do
			if S.plain[i] == true then
				EncodePiece(S, i)
				Pause()
			end
		end
	end)
end

---------------------------------------------------------------------------
-- Guard 2 of ADR 0063 (LANG-2): the idle sources encoded in the background
---------------------------------------------------------------------------
-- The language folder registers the regional texts of every area at login, as written; a rules folder registers the
-- rules of its continent the same way. The sources of the keys not built (the areas not visited yet, the areas left)
-- are cut and encoded by a job of their own, a piece per pause: after the language loads and after a rules folder
-- loads (Packs:QueueEncode), and it runs only once the login is over (Packs:Settle), outside combat, at most BUDGET_MS of
-- a frame, and never while a change of area runs (the change goes first; the job resumes after it). It halves what the
-- areas not visited keep. A key being built is left to its change, which encodes its pieces at its end (Packs:Compact).
Packs.encode = nil   -- the encoding asked for: { again = true: asked again while it runs, a new pass follows }
Packs.encodeStats = { runs = 0, pieces = 0, ms = 0, frames = 0, max = 0 }

---Asks for the background encoding of the idle sources (a pass, or one more pass after the one running).
function Packs:QueueEncode()
	if self.encode then
		self.encode.again = true
		return
	end
	self.encode = {}
	self:StartEncode()
end

---The work of the background encoding: every source of a key not built, cut and encoded.
---@param e table the job
function Packs:EncodeIdle(e)
	repeat
		e.again = nil
		EachSource(function(S, key)
			if S.released or self.active[key] then return end
			while S.raw and not S.released do
				Cut(S)
				EncodePiece(S, #S.pieces)
				self.encodeStats.pieces = self.encodeStats.pieces + 1
				Pause()
			end
			for i = 1, #S.pieces do
				if S.plain[i] == true then
					EncodePiece(S, i)
					self.encodeStats.pieces = self.encodeStats.pieces + 1
					Pause()
				end
			end
		end)
	until not e.again
end

---Reads the entries of a source piece by piece, cutting what is not cut yet: fn(entries) for each piece, a table
---{ [id] = value }, in the order of the source. A piece that is not valid alone (cut inside an entry) is read with the
---next one. A piece that cannot be read is reported and skipped. False when the bound released the source.
---@param S table a source
---@param fn fun(entries: table)
---@return boolean
function Packs:ReadSource(S, fn)
	if S.released then return false end
	local i, carry = 1, nil
	while S.pieces[i] or S.raw do
		if not S.pieces[i] then Cut(S) end
		local text = S.plain[i] and S.pieces[i] or NS.Codec.Decode(S.kind, S.pieces[i])
		if carry then text = carry .. text end
		local f = loadstring("return {\n" .. text .. "\n}", S.name)
		if f then
			carry = nil
			local ok, t = pcall(f)
			if ok and type(t) == "table" then
				fn(t)
			else
				NS.Diagnostics:Error("packs", ("%s: a piece of the source failed: %s"):format(S.name:sub(2), tostring(t)))
			end
		else
			carry = text
		end
		i = i + 1
		Pause()
	end
	if carry then
		local _, err = loadstring("return {\n" .. carry .. "\n}", S.name)
		NS.Diagnostics:Error("packs", ("%s: the source is not valid Lua: %s"):format(S.name:sub(2), tostring(err)))
	end
	return true
end

-- lets a source go: its pieces are freed and it can no longer be built (until /reload). The bytes it kept, 0 if it was
-- already let go
local function Release(S)
	if not S or S.released then return 0 end
	local bytes = S.bytes
	S.released, S.raw, S.pieces, S.plain, S.bytes = true, nil, {}, {}, 0
	return bytes
end
Packs.Release = Release

---------------------------------------------------------------------------
-- Contexts of a language folder: class and race (ADR 0063, LANG-2)
---------------------------------------------------------------------------
-- The texts of the lines of exactly one class of the character (Texts/Classes/<Class>.lua) and of exactly one race and
-- no class (Texts/Races/<Race>.lua) are registered as sources under a context key, "class:warrior" or "race:nightelf"
-- (the tokens of UnitClass and UnitRace in lower case, as Engine:ReadOwn reads them), one source per pack. Reading is
-- not building: the character's own class and race are built at once, where the file runs (the place NS:AddTexts had,
-- so every rule gets its texts in the same order as before); the others are let go at once, never compiled, since no
-- line of another class or race can be said in this session (ADR 0053; the character is read with the first base rule,
-- before any language folder runs). Packs:Settle, at the end of the login, lets go whatever is left. When the character
-- cannot be read (a development install sets AZEROTHUNSPOKEN_ALL_LINES; a client that cannot tell) every rule is
-- registered, so every context is built. A language folder loaded after the login (the change of language of LANG-3)
-- goes the same way: the other classes' and races' texts of the new language never become tables.
Packs.CONTEXT_KINDS = { class = true, race = true }
-- [key] = { kind = "class" | "race", value = token, texts = { [lang] = { { src =, pack =, built = true? }, ... } },
-- built = { [lang] = sources built }, released = sources let go, releasedBytes = their bytes }
Packs.contexts = {}
Packs.settled = false   -- Packs:Settle ran: the login is over (the other contexts are let go, guard 2 may run)

---The context key of "class:<token>" or "race:<token>" (lower case), its kind and its value; nil when it is not one.
---@param v any
---@return string? key
---@return string? kind
---@return string? value
function Packs.ContextKey(v)
	if type(v) ~= "string" then return nil end
	local kind, value = NS.Lower(v):match("^([a-z]+):([a-z]+)$")
	if not (kind and Packs.CONTEXT_KINDS[kind]) then return nil end
	return kind .. ":" .. value, kind, value
end

---Can the lines of the context be the character's? True when the character's class (or race) is not known: then
---every rule of that kind is registered (Engine:NotOwn) and its texts are needed.
---@param kind string "class" | "race"
---@param value string the token in lower case
---@return boolean
function Packs:OwnContext(kind, value)
	local own = NS.Engine:ReadOwn()
	local mine = own and own[kind]
	return mine == nil or mine == value
end

---Registers the texts of a context of a language folder, as a source (Texts/Classes and Texts/Races, ADR 0063): built at
---once for the character's own class and race, let go at once for the others.
---@param context string "class:warrior", "race:orc"
---@param lang string "enUS", "itIT" or the short code
---@param packId string the base pack of the rules
---@param source string the entries `["id"] = { variants },` (Lua source)
function NS:RegisterContextTexts(context, lang, packId, source)
	local key, kind, value = Packs.ContextKey(context)
	lang = NS.Engine.LangCode(lang)
	if not key or not lang or type(source) ~= "string" then
		NS.Diagnostics:Error("packs", ("RegisterContextTexts(%s, %s, %s): a context (class:<token> or race:<token>), a language and a source required")
			:format(tostring(context), tostring(lang), tostring(packId)))
		return
	end
	local c = Packs.contexts[key]
	if not c then
		c = { kind = kind, value = value, texts = {}, built = {}, released = 0, releasedBytes = 0 }
		Packs.contexts[key] = c
	end
	local t = { src = NewSource(source, lang, "=" .. key .. " " .. lang), pack = packId }
	c.texts[lang] = c.texts[lang] or {}
	table.insert(c.texts[lang], t)
	if Packs:OwnContext(kind, value) then
		Packs:BuildContext(key, lang, t)
	else
		-- the character is known and is of another class (race): these lines can never be said in this session. The source
		-- goes at once, as the file runs: kept until Settle it would only raise the highest memory of the login (ADR 0063,
		-- "measured after LANG-2")
		c.releasedBytes = c.releasedBytes + Release(t.src)
		c.released = c.released + 1
	end
end

---Builds a source of a context: its texts go to the engine like NS:AddTexts, piece by piece. A class or a race never
---changes in a session, so the source is let go once built.
---@param key string
---@param lang string
---@param t table { src =, pack = }
function Packs:BuildContext(key, lang, t)
	self:ReadSource(t.src, function(map) NS:AddTexts(lang, map, t.pack) end)
	t.built = true
	local c = self.contexts[key]
	c.built[lang] = (c.built[lang] or 0) + 1
	Release(t.src)
end

---Lets go the sources of the contexts that were not built and are still kept, at the end of the login (Packs:Settle). A
---safety net: NS:RegisterContextTexts already lets them go as their file runs.
---@return integer bytes the bytes let go
function Packs:ReleaseContexts()
	local bytes = 0
	for _, key in ipairs(NS.Engine.SortedKeys(self.contexts)) do
		local c = self.contexts[key]
		for _, lang in ipairs(NS.Engine.SortedKeys(c.texts)) do
			for _, t in ipairs(c.texts[lang]) do
				if not t.built and not t.src.released then
					local n = Release(t.src)
					c.released, c.releasedBytes, bytes = c.released + 1, c.releasedBytes + n, bytes + n
				end
			end
		end
	end
	return bytes
end

---The keys of the contexts built in a language, "class:warrior", "race:orc", in key order (/au packs, the tests).
---@param lang? string default: every language
---@return string[]
function Packs:BuiltContexts(lang)
	local out = {}
	for _, key in ipairs(NS.Engine.SortedKeys(self.contexts)) do
		local c = self.contexts[key]
		local built = false
		for l, n in pairs(c.built) do
			if n > 0 and (lang == nil or l == lang) then built = true end
		end
		if built then table.insert(out, key) end
	end
	return out
end

---Sources of contexts that were let go, and their bytes.
---@return integer sources
---@return integer bytes
function Packs:ReleasedContexts()
	local n, bytes = 0, 0
	for _, c in pairs(self.contexts) do n, bytes = n + c.released, bytes + c.releasedBytes end
	return n, bytes
end

---Problems of the contexts for the validator: a source of the character's class or race that was registered but not
---built (its lines would have no text), a source that failed to read. { level, code, key, msg }.
---@return { level: string, code: string, key: string, msg: string }[]
function Packs:CheckContexts()
	local out = {}
	for _, key in ipairs(NS.Engine.SortedKeys(self.contexts)) do
		local c = self.contexts[key]
		for _, lang in ipairs(NS.Engine.SortedKeys(c.texts)) do
			for i, t in ipairs(c.texts[lang]) do
				local mine = self:OwnContext(c.kind, c.value)
				if mine and not t.built then
					table.insert(out, { level = "error", code = "contextNotBuilt", key = key .. " " .. lang,
						msg = ("%s %s: source %d (%s) is the character's but was not built"):format(key, lang, i, tostring(t.pack)) })
				elseif not mine and t.built then
					table.insert(out, { level = "warning", code = "contextNotOwn", key = key .. " " .. lang,
						msg = ("%s %s: source %d (%s) was built for a character of another %s"):format(key, lang, i,
							tostring(t.pack), c.kind) })
				end
			end
		end
	end
	return out
end

-- the union of sorted lists of ids, sorted, a pause every 256 ids: the order of SortedKeys (string <), whose one sort of
-- a large registry would take a whole frame (a string comparison is strcoll)
local function MergeRuns(runs)
	while #runs > 1 do
		local out = {}
		for i = 1, #runs, 2 do
			local a, b = runs[i], runs[i + 1]
			if not b then
				out[#out + 1] = a
			else
				local m, x, y, n, na, nb = {}, 1, 1, 0, #a, #b
				while x <= na and y <= nb do
					local p, q = a[x], b[y]
					n = n + 1
					if p < q then
						m[n], x = p, x + 1
					elseif q < p then
						m[n], y = q, y + 1
					else
						m[n], x, y = p, x + 1, y + 1
					end
					if n % 256 == 0 then Pause() end
				end
				for k = x, na do n = n + 1; m[n] = a[k] end
				for k = y, nb do n = n + 1; m[n] = b[k] end
				out[#out + 1] = m
			end
		end
		runs = out
	end
	return runs[1] or {}
end

function Packs:BuildRules(region, builder, a)
	-- C0: the key is an area or a continent; the pack keeps it as its `region` (the validator and the tests read it)
	local ok, pack, order = true, nil, nil
	if type(builder) == "function" then
		ok, pack = CallBuilder(builder)
	else
		-- C0b: a new pack each time from the fields written outside the source, with the registry read from it; the ids of
		-- each piece are sorted, and the pieces merged a little at a time (RegisterPack would sort them all at once)
		pack = {}
		for k, v in pairs(builder.header) do pack[k] = v end
		local registry, runs, sortable = {}, {}, true
		pack.registry = registry
		local read = self:ReadSource(builder.src, function(t)
			local ids = {}
			for id, e in pairs(t) do
				registry[id] = e
				ids[#ids + 1] = id
				if type(id) ~= "string" then sortable = false end
			end
			if sortable then
				table.sort(ids)
				runs[#runs + 1] = ids
			end
		end)
		if not read then return end
		order = sortable and MergeRuns(runs) or nil
	end
	if not ok or type(pack) ~= "table" or type(pack.id) ~= "string" then
		NS.Diagnostics:Error("packs", ("region %s: a rules builder failed: %s"):format(region, tostring(ok and "no pack id" or pack)))
		return
	end
	pack.region = region
	-- the id is kept before the rules are added: a build stopped half-way (Update) is dropped with what it registered
	if NS.Engine.packs[pack.id] == nil then table.insert(a.ids, pack.id) end
	NS:RegisterPack(pack, order)
end

function Packs:BuildTexts(region, lang, t)
	if t.src then
		self:ReadSource(t.src, function(map) NS:AddTexts(lang, map, t.pack) end)
		return
	end
	local ok, map = CallBuilder(t.fn)
	if not ok or type(map) ~= "table" then
		NS.Diagnostics:Error("packs", ("region %s: a %s texts builder failed: %s"):format(region, lang, tostring(ok and "not a table" or map)))
		return
	end
	NS:AddTexts(lang, map, t.pack)
end

---Builds a region: its rules, then its texts in the given languages.
---@param region string
---@param langs table<string, boolean>
function Packs:Build(region, langs)
	local a = { ids = {}, langs = langs, building = true }
	self.active[region] = a
	local b = self.builders[region]
	if b then
		-- by index: a builder registered while this one runs is built too
		local i = 1
		while b.rules[i] do
			self:BuildRules(region, b.rules[i], a)
			i = i + 1
		end
		for _, lang in ipairs(NS.Engine.SortedKeys(langs)) do
			-- ADR 0063: the language folder holds the regional texts even when the rules folder of the continent is missing
			-- or off. Texts of a pack that has no rules here are not built: they would wait for a rule that never comes
			for _, t in ipairs(b.texts[lang] or {}) do
				if t.pack == nil or NS.Engine.packs[t.pack] then self:BuildTexts(region, lang, t) end
			end
		end
		self.stats.builds = self.stats.builds + 1
	end
	a.building = nil
	self.useSeq = self.useSeq + 1
	self.used[region] = self.useSeq
	return a
end

---Drops a built region from the engine's tables (the folders stay loaded: WoW cannot unload an addon). C0b: all its
---rules leave the selection at once, then their columns and texts are freed (over several frames in a change).
---@param region string
function Packs:Drop(region)
	local a = self.active[region]
	if not a then return end
	a.dropping = true
	for _, id in ipairs(a.ids) do NS.Engine:HidePack(id) end
	for _, id in ipairs(a.ids) do NS.Engine:FreePack(id) end
	self.active[region] = nil
	self.stats.drops = self.stats.drops + 1
end

---Loads the folders of a region (rules, then texts of the phrase language): those of the whole region and, C0, those
---that hold only the area. Once per session each: a folder loaded stays loaded.
---@param region string
---@param area? string
function Packs:LoadFolders(region, area)
	local lang = self:TextLang()
	for _, l in ipairs({ false, lang }) do
		for _, name in ipairs(Folders(region, l or nil, area)) do
			-- C0b: never a pause inside the client's call (the folder's files run in it); one folder per frame at most
			local loaded = self.status[name] == "loaded"
			self.hold = self.hold + 1
			local ok, reason = self:Load(name)
			self.hold = self.hold - 1
			-- a missing regional folder is not an error: the base content covers every place
			if not ok and self:Exists(name) ~= false then self:Report("packs_region_failed", name, name, reason) end
			-- guard 2 (ADR 0063): the sources of a folder just loaded are encoded after this change
			if ok and not loaded then self:QueueEncode() end
			if not loaded then Pause() end
		end
	end
end

---Enters a region or an area: loads the folders and builds it (only what its builders hold).
---@param key string a region or an area
---@param region? string the region of the area (default: key itself is the region)
---@param area? string
function Packs:Enter(key, region, area)
	self:LoadFolders(region or key, area)
	return self:Build(key, { [self:TextLang()] = true })
end

---Region and area of the character now: the continent of ctx.place (map first, then the places data) and the area of
---its zone (C0, Data/Places.lua); a zone of no continent names the region whose folder holds its packs (`region`,
---ADR 0066: Zephras Isle, in the Kalimdor folder). nil if unknown (an instance outside the data, a client without map APIs).
---@return string? region
---@return string? area
function Packs:CurrentPlace()
	if not NS.Place then return nil end
	local ok, p = pcall(NS.Place.Read, NS.Place)
	if not ok or type(p) ~= "table" then return nil end
	return RegionKey(p.region or p.continent), RegionKey(p.area)
end

---Region of the character now (see CurrentPlace).
---@return string?
function Packs:CurrentRegion()
	return (self:CurrentPlace())
end

---Follows the character: the region it is in and, C0, the area of its zone are built; every other region and area is
---dropped first, so a change never holds two areas at once. An unknown area (an instance, a zone outside the data)
---keeps the area that is built, until the character leaves the region. In combat it waits.
---C0b (ADR 0049): a change is a job spread over frames (Packs:Change, at most BUDGET_MS of a frame, never in combat):
---the areas left leave the selection at once and are freed, the folders are loaded, the new area is built out of the
---selection (Engine staging) and enters it whole at the end. Meanwhile the base lines speak as always. A change towards
---another place stops the one in progress at its last pause; what it built half-way is dropped by the new one.
function Packs:Update()
	if self.pinned or self.textLang == nil then return end
	local region, area = self:CurrentPlace()
	if region then
		if region ~= self.region then self.area = nil end
		self.region = region
	end
	if area and region then self.area = area end
	if not self.region then return end
	if InCombat() then return self:Defer("region") end
	local job, lang = self.job, self:TextLang()
	if job and job.region == self.region and job.area == self.area and job.lang == lang then return end
	self:CancelChange()
	job = self:Plan()
	if job then self:Change(job, self.BUDGET_MS == math.huge) end
end

---What a change towards the region and the area of now must drop and build. nil when all is as it must be.
---@return table? job
function Packs:Plan()
	local lang = self:TextLang()
	local want = { [self.region] = true }
	if self.area then want[self.area] = true end
	-- ADR 0063 §7: a key built in another language (a change of language) is dropped and built again in this one
	local function Stale(a) return a.building or a.dropping or not a.langs[lang] end
	local drops, builds = {}, {}
	for _, key in ipairs(NS.Engine.SortedKeys(self.active)) do
		local a = self.active[key]
		if not want[key] or Stale(a) then table.insert(drops, key) end
	end
	for _, key in ipairs({ self.region, self.area or false }) do
		local a = key and self.active[key]
		if key and (not a or Stale(a)) then table.insert(builds, key) end
	end
	if #drops == 0 and #builds == 0 then return end
	local key, steps = self.area or self.region, {}
	return { region = self.region, area = self.area, key = key, drops = drops, builds = builds, lang = lang, steps = steps,
		change = { key = key, ms = 0, frames = 0, max = 0, steps = steps } }
end

---The work of a change: drops, then the folders and the builds.
---@param job table
function Packs:Run(job)
	-- Packs:Complete, when only the encoding at its end was left
	if job.ready then return self:Compact() end
	for _, key in ipairs(job.drops) do self:Drop(key) end
	-- rules an abandoned change left waiting were dropped with their area just above: nothing is left to add
	NS.Engine:EndStaging()
	if #job.builds == 0 then return end
	NS.Engine:BeginStaging()
	for _, key in ipairs(job.builds) do self:Enter(key, job.region, job.area) end
	NS.Engine:EndStaging()
	job.ready = #job.steps + 1
	-- the new area speaks: now the pieces cut on a first visit are encoded
	self:Compact()
end

---------------------------------------------------------------------------
-- The work spread over frames: AzerothLib-Jobs-1.0 (ADR 0069)
---------------------------------------------------------------------------
-- Two works, each a job of its own: the change of area, which goes first, and the background encoding. Jobs gives them
-- time in each frame out of the 4 ms that all the addons with Jobs share. Our own part here is Engine.Pause, set only
-- while a slice of ours runs, the question about combat and the numbers of /au packs.
local CHANGE, ENCODE = "change", "encode"
-- the slice that runs: { co = its coroutine, yield = the pause of Jobs, stats = its numbers }
local slice = nil

-- one more slice in the numbers of a change (lastChange) or of the encoding (encodeStats)
local function Measure(stats, ms)
	stats.ms, stats.frames = stats.ms + ms, stats.frames + 1
	if ms > stats.max then stats.max = ms end
	if stats.steps then table.insert(stats.steps, ms) end
end

-- Engine.Pause during a slice: gives the frame back when its time is over. Never while a folder loads or a builder runs
-- (Packs.hold), nor from a coroutine that is not the job's. It is nil again while the job waits.
local function GiveWay()
	local s = slice
	if Packs.hold > 0 or coroutine.running() ~= s.co then return end
	NS.Engine.Pause = nil
	s.yield()
	slice, NS.Engine.Pause = s, GiveWay
end

-- a work that raised: reported, and the next one can start
local function Failed(err, key)
	NS.Engine.Pause = nil
	if key == CHANGE then
		local job = Packs.job
		NS.Diagnostics:Error("packs", ("change of area %s failed: %s"):format(tostring(job and job.key), tostring(err)))
		if job then Packs:Finish(job, false) end
	else
		NS.Diagnostics:Error("packs", ("encoding the idle sources failed: %s"):format(tostring(err)))
		Packs:EndEncode()
	end
end

-- hold: Jobs alone asks only InCombatLockdown
local jobs = LibStub("AzerothLib-Jobs-1.0"):New(ADDON, { hold = InCombat, onError = Failed, quietErrors = true,
	onMeasure = function(ms)
		if slice then Measure(slice.stats, ms) end
		slice = nil
	end })

-- a work whole, now, whatever it takes and also in combat: the client has no frames, or Packs:Complete
local function Whole(key, stats, work)
	local t0 = Clock()
	local ok, err = pcall(work)
	Measure(stats, Clock() - t0)
	if not ok then Failed(err, key) end
end

-- gives a work to Jobs. A change starts at once when the frame has room; the encoding in the next frame, so that a change
-- asked for in this one goes first
local function Spread(key, stats, work)
	jobs:SetMaxMs(Packs.BUDGET_MS)
	local handle = jobs:Run(function(yield)
		if key == ENCODE then yield(0) end
		slice = { co = coroutine.running(), yield = yield, stats = stats }
		NS.Engine.Pause = GiveWay
		work()
		NS.Engine.Pause = nil
	end, key, { priority = key == CHANGE and 1 or 0 })
	if not handle then Whole(key, stats, work) end
end

---Starts a change, spread over frames or `whole`.
---@param job table from Packs:Plan
---@param whole? boolean
function Packs:Change(job, whole)
	self.job = job
	local function Work()
		Packs:Run(job)
		Packs:Finish(job, true)
	end
	if whole then Whole(CHANGE, job.change, Work) else Spread(CHANGE, job.change, Work) end
end

---Stops the change in progress at its last pause.
function Packs:CancelChange()
	jobs:Cancel(CHANGE)
	self.job = nil
end

local function EncodeWork()
	Packs:EncodeIdle(Packs.encode)
	Packs:EndEncode()
end

---Starts the background encoding asked for, once the login is over and no change of area runs.
function Packs:StartEncode()
	if self.encode and self.settled and not self.job and not jobs:Waiting(ENCODE) then
		Spread(ENCODE, self.encodeStats, EncodeWork)
	end
end

function Packs:EndEncode()
	self.encode = nil
	self.encodeStats.runs = self.encodeStats.runs + 1
end

---Ends the change in progress at once and, once the login is over, the background encoding (tests, tools). Jobs cannot
---end a job before its time: it is cancelled, and what is left of its work is planned again and done whole.
function Packs:Complete()
	local job = self.job
	if job then
		self:CancelChange()
		self:Change(self:Plan() or job, true)
	end
	if self.encode and self.settled then
		jobs:Cancel(ENCODE)
		Whole(ENCODE, self.encodeStats, EncodeWork)
	end
end

-- the rules a pack registered
local function RuleCount(id)
	local pack, shape, n = NS.Engine.packs[id], NS.Engine.R.shape, 0
	if not (pack and pack.first) then return 0 end
	for r = pack.first, pack.last do
		if shape[r] and shape[r].pack == id then n = n + 1 end
	end
	return n
end

---The end of a change: its numbers for /au packs, the bound, then the encoding that waited for it.
---@param job table
---@param ok boolean false when it raised
function Packs:Finish(job, ok)
	if self.job ~= job then return end
	self.job = nil
	if not ok then
		-- a change that failed half-way: what it built stays, as built
		NS.Engine:EndStaging()
		for _, a in pairs(self.active) do a.building, a.dropping = nil, nil end
	end
	local rules = 0
	for _, a in pairs(self.active) do
		for _, id in ipairs(a.ids) do rules = rules + RuleCount(id) end
	end
	-- the slice that ends the change is added to these numbers when it is over (Measure)
	local c = job.change
	c.ready, c.dropped, c.built, c.rules = job.ready, #job.drops, #job.builds, rules
	self.lastChange = c
	self:Trim()
	self:StartEncode()
end

---The bound on what visited areas keep (C0b, ADR 0049): when the sources of the keys built and then left pass KEEP_KB,
---those built least recently are released: their pieces are let go and, until /reload, the key builds without them. A
---key never built is never released and not counted (ADR 0063, guard 1): the language folder registers the sources of
---every area at login, and an area not visited yet must keep its lines. Builder functions are not counted (they are
---the small and the external packs).
function Packs:Trim()
	local keys, total = {}, 0
	for key, b in pairs(self.builders) do
		if not self.active[key] and self.used[key] then
			local bytes = 0
			for _, e in ipairs(b.rules) do
				if type(e) == "table" and not e.src.released then bytes = bytes + e.src.bytes end
			end
			for _, list in pairs(b.texts) do
				for _, t in ipairs(list) do
					if t.src and not t.src.released then bytes = bytes + t.src.bytes end
				end
			end
			if bytes > 0 then
				table.insert(keys, key)
				total = total + bytes
			end
		end
	end
	if total <= self.KEEP_KB * 1024 then return end
	table.sort(keys, function(x, y)
		local ux, uy = self.used[x], self.used[y]
		if ux ~= uy then return ux < uy end
		return x < y
	end)
	for _, key in ipairs(keys) do
		if total <= self.KEEP_KB * 1024 then break end
		local b = self.builders[key]
		for _, e in ipairs(b.rules) do total = total - Release(type(e) == "table" and e.src) end
		for _, list in pairs(b.texts) do
			for _, t in ipairs(list) do total = total - Release(t.src) end
		end
		self.released[key] = true
	end
end

---Bytes of regional source kept: (all, of the keys not built now). For /au packs and the measures of ADR 0049.
---@return integer kept
---@return integer idle
function Packs:SourceBytes()
	local kept, idle = 0, 0
	for key, b in pairs(self.builders) do
		local bytes = 0
		for _, e in ipairs(b.rules) do
			if type(e) == "table" then bytes = bytes + e.src.bytes end
		end
		for _, list in pairs(b.texts) do
			for _, t in ipairs(list) do bytes = bytes + (t.src and t.src.bytes or 0) end
		end
		kept = kept + bytes
		if not self.active[key] then idle = idle + bytes end
	end
	return kept, idle
end

---Builds every region in every language whose texts were registered (tests, tools such as the validator run offline):
---nothing is dropped afterwards.
function Packs:ActivateAll()
	self:Complete()
	self.pinned = true
	for _, region in ipairs(NS.Engine.SortedKeys(self.builders)) do
		self:Drop(region)
		local langs = {}
		for lang in pairs(self.builders[region].texts) do langs[lang] = true end
		self:Build(region, langs)
	end
end

---------------------------------------------------------------------------
-- Combat and events
---------------------------------------------------------------------------
-- the steps that wait for the end of combat, the first in this list first: the language step of the start-up, a change
-- of language, a change of area (Packs:Update runs after any of them)
local WAIT_ORDER = { language = 1, switch = 2, region = 3 }

---A step waits for the end of combat (PLAYER_REGEN_ENABLED).
---@param step "language"|"switch"|"region"
function Packs:Defer(step)
	if not self.waiting or WAIT_ORDER[step] < WAIT_ORDER[self.waiting] then self.waiting = step end
	self.stats.deferred = self.stats.deferred + 1
end

function Packs:Resume()
	local step = self.waiting
	if not step or InCombat() then return end
	self.waiting = nil
	if step == "language" then self:StartLanguage() end
	if step == "switch" then self:SwitchLanguage() end
	self:Settle()
	self:Update()
end

---C0f (ADR 0053): once the texts of the chosen language are in and every addon has loaded (an external pack that adds
---texts to the base lines loads after this addon), the ids of the base rules not registered for the character are let
---go: no text for them can come any more. Those of the regional packs go with their pack (Engine:FreePack).
---ADR 0063 (LANG-2): any class or race source still kept is let go (they go as their file runs), and the background
---encoding of the idle sources (guard 2) may start: the login is over.
function Packs:Settle()
	if self.textLang == nil or self.waiting == "language" then return end
	NS.Engine:ForgetSkipped()
	self:ReleaseContexts()
	self.settled = true
	self:StartEncode()
end

---Names of the folders loaded so far (for the memory of /au prof).
---@return string[]
function Packs:LoadedFolders()
	local out = {}
	for name, s in pairs(self.status) do
		if s == "loaded" then table.insert(out, name) end
	end
	table.sort(out)
	return out
end

---Lines for /au packs: phrase language, region and the state of every folder of the catalog.
---@return string[]
function Packs:StatusLines()
	local lines = {}
	table.insert(lines, NS:L("packs_state", LangName(self:TextLang()), (self.region or "-") .. (self.area and
		("/" .. self.area) or ""), self.stats.loads, self.stats.builds, self.stats.drops, self.stats.deferred))
	local c = self.lastChange
	if c then
		table.insert(lines, NS:L("packs_change", c.key, c.rules, ("%.0f"):format(c.ms), c.frames or 1,
			("%.1f"):format(c.max or c.ms)))
	end
	-- ADR 0063 §7: the last change of language, and the languages whose texts stay in memory until /reload
	local sw = self.switch
	if sw then
		table.insert(lines, NS:L("packs_switch_state", LangName(sw.from), LangName(sw.to), ("%.0f"):format(sw.ms),
			("%.0f"):format(sw.freed / 1024)))
	end
	if self:NeedsReload() then
		local names = {}
		for _, l in ipairs(self:LoadedLanguages()) do table.insert(names, LangName(l)) end
		table.insert(lines, NS:L("packs_languages_kept", table.concat(names, ", ")))
	end
	if self.job then table.insert(lines, NS:L("packs_building", self.job.key, #self.job.steps)) end
	-- C0f (ADR 0053): the lines of other classes and races, never loaded for this character
	local own, skip = NS.Engine.own, NS.Engine.ownStats
	if own then
		table.insert(lines, NS:L("packs_own", tostring(own.class or "-"), tostring(own.race or "-"), skip.rules, skip.texts))
	end
	-- ADR 0063 (LANG-2): what is built now, by context: the general lines, the class and race, the region and the area
	local built = {}
	for _, key in ipairs(self:BuiltContexts(self:TextLang())) do
		local c = self.contexts[key]
		table.insert(built, NS:L("packs_ctx_" .. c.kind, c.value))
	end
	if self.region and self.active[self.region] then table.insert(built, NS:L("packs_ctx_region", self.region)) end
	for _, key in ipairs(NS.Engine.SortedKeys(self.active)) do
		if key ~= self.region then table.insert(built, NS:L("packs_ctx_area", key)) end
	end
	local gone, goneBytes = self:ReleasedContexts()
	table.insert(lines, NS:L("packs_contexts", #built > 0 and table.concat(built, ", ") or "-", gone,
		("%.0f"):format(goneBytes / 1024)))
	local st = self.encodeStats
	if self.encode or st.frames > 0 then
		table.insert(lines, NS:L("packs_encode", st.pieces, ("%.0f"):format(st.ms), st.frames, ("%.1f"):format(st.max),
			NS:L(self.encode and "packs_encode_running" or "packs_encode_done")))
	end
	-- C0b: the regional sources kept, and the areas released to keep the bound
	local kept = self:SourceBytes()
	local released = NS.Engine.SortedKeys(self.released)
	if kept > 0 or #released > 0 then
		table.insert(lines, NS:L("packs_sources", ("%.0f"):format(kept / 1024),
			#released > 0 and table.concat(released, ", ") or "-"))
	end
	for _, name in ipairs(NS.Engine.SortedKeys(self.catalog)) do
		local f = self.catalog[name]
		local state = self.status[name]
		local text
		if state == "loaded" then
			text = NS:L(self.empty[name] and "packs_loaded_empty" or "packs_loaded")
			if f.lang and not f.region and self.loadMs[name] then text = text .. (" (%.0f ms)"):format(self.loadMs[name]) end
		elseif state == "failed" then
			text = NS:L("packs_failed_short", tostring(self.reason[name]))
		elseif self:Exists(name) == false then
			text = NS:L("packs_absent")
		elseif self:Enabled(name) == false then
			text = NS:L("packs_off")
		else
			text = NS:L("packs_not_loaded")
		end
		local what = f.region and (f.region .. (f.areas and (" " .. table.concat(NS.Engine.SortedKeys(f.areas), ","))
			or "") .. (f.lang and (" " .. f.lang) or "")) or (f.lang or "")
		table.insert(lines, ("%s [%s]: %s"):format(name, what, text))
	end
	for _, name in ipairs(self:RetiredPresent()) do
		table.insert(lines, ("%s: %s"):format(name, NS:L("packs_retired_short")))
	end
	return lines
end

function Packs:OnInit()
	self:WatchRegistrations()
	self:Discover()
	self:StartLanguage()
	NS.EventBus:Subscribe("WORLD_ENTER", "packs", function()
		Packs:NoticeRetired()
		Packs:Settle()
		Packs:Update()
	end)
	NS.EventBus:Subscribe("ZONE_ENTER", "packs", function() Packs:Update() end)
	NS.EventBus:Subscribe("COMBAT_END", "packs", function() Packs:Resume() end)
end
