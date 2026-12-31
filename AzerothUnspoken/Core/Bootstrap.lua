-- Azeroth Unspoken: avvio, spazio dei nomi, lingue dell'interfaccia, moduli
---@class AUNamespace
---@field name string
---@field version string
---@field db AUSettings impostazioni dell'account (AzerothUnspokenDB.settings)
---@field cdb table dati del personaggio (AzerothUnspokenCharacterDB)
---@field gdb? table account-level data (AzerothUnspokenDB: settings and sharedPlayers); nil when it is read-only (a newer schema, or a failed migration)
---@field paused boolean pausa immediata del narratore, solo di sessione
---@field Config AUConfig
---@field Gateway AUChatGateway
---@field Narrator AUNarrator
---@field Director table
---@field Engine table
---@field Compat table
---@field Diagnostics table
---@field EventBus table
---@field Widgets table
---@field Wizard table
local ADDON, NS = ...
NS.name = "Azeroth Unspoken"
NS.version = "0.3.9"
AzerothUnspoken = NS     -- API pubblica per i pacchetti di frasi, le macro e il debug

BINDING_HEADER_AZEROTHUNSPOKEN = "Azeroth Unspoken"
-- Key binding names (ADR 0063 §7): they follow the language chosen in the addon, not the client's. The core sets the
-- English names here; a language folder registers its own (Interface/Bindings.lua, `bindings` of NS:RegisterLanguage)
-- and NS:ApplyBindingNames sets them when that language is in use. A change back to English sets these again.
NS.BINDING_NAMES = {
	SPEAK = "Confirm and speak the proposed line (or improvise)",
	PAUSE = "Pause the narrator immediately (toggle)",
	REROLL = "Swap the proposed line for another one",
	NPC = "NPC dialogue (open/close)",
	-- #183: every action of the proposal bar, the history, the journal and the NPC answers have a key
	DISCARD = "Discard the proposed line",
	EDIT = "Edit the proposed line (never in combat)",
	CHANNEL = "Next channel for the proposed line",
	HISTORY = "Narrator history (open/close)",
	JOURNAL = "Journal (open/close)",
	RELATIONS = "Relationships (open/close)",   -- UI-AC3: the other destinations of the main window
	SOUL = "Soul (open/close)",
	SETTINGS = "Settings (open/close)",
	ANSWER1 = "NPC dialogue: answer 1",
	ANSWER2 = "NPC dialogue: answer 2",
	ANSWER3 = "NPC dialogue: answer 3",
	-- ADR 0061: the flirt answers come after the neutral ones, as 4 and 5
	ANSWER4 = "NPC dialogue: answer 4",
	ANSWER5 = "NPC dialogue: answer 5",
	-- ADR 0059: held, it opens the emote wheel; released, it plays the emote under the cursor (the key ships unbound)
	WHEEL = "Emote wheel (hold, release to choose)",
	WHEEL_NEXT = "Emote wheel: next preset",
}
for key, text in pairs(NS.BINDING_NAMES) do _G["BINDING_NAME_AZEROTHUNSPOKEN_" .. key] = text end

---------------------------------------------------------------------------
-- Minuscole e maiuscole sicure per il testo UTF-8
---------------------------------------------------------------------------
-- string.lower/upper usano le impostazioni locali del processo: con alcune di esse alterano i byte delle lettere
-- accentate (UTF-8). Queste versioni trattano solo le lettere ASCII e le lettere accentate del blocco Latin-1
-- (À-Þ, à-þ), che in UTF-8 sono il byte 195 seguito da un secondo byte: niente dipende dalle impostazioni locali.
local LOWER, UPPER = {}, {}
for i = 0, 25 do
	LOWER[string.char(65 + i)] = string.char(97 + i)
	UPPER[string.char(97 + i)] = string.char(65 + i)
end

local function LowerText(s)
	s = tostring(s):gsub("[A-Z]", LOWER)
	-- À-Þ (195 128-158) -> à-þ (195 160-190), tranne × (195 151)
	return (s:gsub("\195([\128-\158])", function(c)
		if c == "\151" then return nil end
		return "\195" .. string.char(c:byte() + 32)
	end))
end

-- Le condizioni confrontano in minuscolo a ogni scelta le stesse poche stringhe (zone, classi, nomi): i risultati si
-- ricordano (#83). Il ricordo ha un tetto e si svuota quando lo raggiunge; un valore segreto non entra mai.
local lowerCache, lowerCount, LOWER_CACHE_MAX = {}, 0, 4096

---Minuscole indipendenti dalle impostazioni locali (ASCII e Latin-1 accentato); il resto resta com'è.
---@param s any
---@return string
function NS.Lower(s)
	if type(s) ~= "string" or (issecretvalue and issecretvalue(s)) then return LowerText(s) end
	local low = lowerCache[s]
	if low then return low end
	low = LowerText(s)
	if lowerCount >= LOWER_CACHE_MAX then lowerCache, lowerCount = {}, 0 end
	lowerCache[s], lowerCount = low, lowerCount + 1
	return low
end

---FX-3 (#405): the form in which the names of places are compared: lower-case, without a leading English article
---("The Crossroads" and "Crossroads" are one place). Rules, places, landmarks and the selection index all use it.
---@param s any
---@return any
local placeCache, placeCount = {}, 0
function NS.PlaceName(s)
	if type(s) ~= "string" or (issecretvalue and issecretvalue(s)) then return s end
	local name = placeCache[s]
	if name then return name end
	name = NS.Lower(s):gsub("^the +", "")
	if placeCount >= LOWER_CACHE_MAX then placeCache, placeCount = {}, 0 end
	placeCache[s], placeCount = name, placeCount + 1
	return name
end

---Maiuscole indipendenti dalle impostazioni locali (ASCII e Latin-1 accentato); il resto resta com'è.
---@param s any
---@return string
function NS.Upper(s)
	s = tostring(s):gsub("[a-z]", UPPER)
	-- à-þ (195 160-190) -> À-Þ, tranne ÷ (195 183)
	return (s:gsub("\195([\160-\190])", function(c)
		if c == "\183" then return nil end
		return "\195" .. string.char(c:byte() - 32)
	end))
end

---------------------------------------------------------------------------
-- Lingue
---------------------------------------------------------------------------
NS.languages = {}      -- [code] = { name = "Italiano", ui = { ... }, bindings = { [key] = name } }
NS.languageOrder = {}

-- Registers a language (or adds interface texts to one that exists). The code is the two-letter one of the packs: "it",
-- "en", "de"... English is registered by the core (Data/enUS); every other language by its own folder
-- (AzerothUnspoken_<lang>/Interface, ADR 0063), when that folder loads.
function NS:RegisterLanguage(code, info)
	local lang = self.languages[code]
	if not lang then
		lang = { name = code, ui = {} }
		self.languages[code] = lang
		-- English always comes first; the others in the order they register
		table.insert(self.languageOrder, code == "en" and 1 or (#self.languageOrder + 1), code)
	end
	if info.name then lang.name = info.name end
	for k, v in pairs(info.ui or {}) do lang.ui[k] = v end
	if info.bindings then
		lang.bindings = lang.bindings or {}
		for k, v in pairs(info.bindings) do lang.bindings[k] = v end
	end
	-- the language chosen in an earlier session, registered only now by its folder or an external pack
	local Config = self.Config
	if Config and Config.pendingLocale == code and self.db then
		self.db.locale = code
		Config.pendingLocale = nil
	end
	if info.bindings and code == self:Lang() then self:ApplyBindingNames() end
end

---The language in use: the chosen one when it is registered (its folder is loaded); otherwise the language of the
---phrase texts loaded instead (ADR 0063 §7: the chosen folder is unticked, the first enabled one is used and the choice
---stays saved), else English, whose interface is in the core.
---@return string
function NS:Lang()
	local code = (self.db and self.db.locale) or "en"
	if self.languages[code] then return code end
	local packs = self.Packs
	local fallback = packs and packs.textLang
	if fallback and self.languages[fallback] then return fallback end
	return "en"
end

-- Language of the phrase texts (#85): the chosen one when its texts are in memory (Core/Packs.lua).
function NS:TextLang()
	if self.Packs then return self.Packs:TextLang() end
	return self:Lang()
end

-- A text that counts `n` (#505): the key with "_one" when the count is one and there is such a text, else the key. `n` is the
-- first argument of the text's format.
function NS:N(key, n, ...)
	if n == 1 then
		local one = key .. "_one"
		if self:L(one) ~= one then key = one end
	end
	return self:L(key, n, ...)
end

-- interface texts in the language in use, with English (the core's) as the fallback
function NS:L(key, ...)
	local lang = self.languages[self:Lang()]
	local s = (lang and lang.ui[key]) or (self.languages.en and self.languages.en.ui[key]) or key
	if select("#", ...) > 0 then return s:format(...) end
	return s
end

---A word of the grammar of the language in use (ADR 0063): `classNames`, `raceNames`, `factionNames`... of the `ui` of
---a language, by game token; the English of the core when the language in use has none. The value may be a pair
---{ masculine, feminine } or a string.
---@param group string
---@param token any
---@return any
function NS:Grammar(group, token)
	if token == nil then return nil end
	local lang = self.languages[self:Lang()]
	local t = lang and lang.ui[group]
	local v = type(t) == "table" and t[token] or nil
	if v == nil then
		local en = self.languages.en
		t = en and en.ui[group]
		v = type(t) == "table" and t[token] or nil
	end
	return v
end

---A text of a table by language ({ en = ..., it = ... }, inline in the core's data): the language asked, else English,
---else the first language in code order (ADR 0063: no language is named here but English, the core's).
---@param map any
---@param lang? string default: the language in use
---@return any
function NS:Localized(map, lang)
	if type(map) ~= "table" then return nil end
	local v = map[lang or self:Lang()]
	if v == nil then v = map.en end
	if v == nil then
		local first
		for code in pairs(map) do
			if type(code) == "string" and (first == nil or code < first) then first = code end
		end
		v = first and map[first]
	end
	return v
end

---Sets the key binding names of the language in use (ADR 0063 §7): its folder's names, else the core's English ones.
function NS:ApplyBindingNames()
	local lang = self.languages[self:Lang()]
	local names = lang and lang.bindings
	for key, text in pairs(self.BINDING_NAMES) do
		_G["BINDING_NAME_AZEROTHUNSPOKEN_" .. key] = (names and names[key]) or text
	end
end

function NS:Print(msg)
	DEFAULT_CHAT_FRAME:AddMessage("|cffb48cffAzeroth Unspoken|r: " .. tostring(msg))
end

---------------------------------------------------------------------------
-- Moduli: ognuno si inizializza in modo isolato, un errore non ferma gli altri
---------------------------------------------------------------------------
NS.modules = {}
NS.moduleOrder = {}

function NS:RegisterModule(name, module)
	module = module or {}
	module.moduleName = name
	self.modules[name] = module
	table.insert(self.moduleOrder, name)
	return module
end

---A startup step in isolation: an error goes to the diagnostics and one chat line says so (#474), because an addon that
---stops here without a word looks as if it were not installed.
---@param step string
---@param fn function
---@param owner table
---@return boolean ok
function NS:StartStep(step, fn, owner)
	if self.Diagnostics:Guard("init:" .. step, fn, owner) then return true end
	self:Print(self:L("init_failed", step))
	return false
end

function NS:Initialize()
	if self.initialized then return end
	self.initialized = true
	self:StartStep("config", self.Config.Load, self.Config)
	-- without the settings nothing else can work: the commands stay on the diagnostics only (UI/Commands.lua)
	if not self.db then return end
	self:StartStep("compat", self.Compat.Probe, self.Compat)
	self:StartStep("events", self.EventBus.Start, self.EventBus)
	for _, name in ipairs(self.moduleOrder) do
		local m = self.modules[name]
		if m.OnInit then
			self.Diagnostics:Guard("init:" .. name, m.OnInit, m)
		end
	end
	-- #389: data from a newer version, or whose migration failed, is not saved; say it once the chat frame is there
	self.EventBus:Subscribe("WORLD_ENTER", "readonly", function() NS.Config:NoticeReadOnly() end)
end

local loader = CreateFrame("Frame")
loader:RegisterEvent("ADDON_LOADED")
loader:SetScript("OnEvent", function(self, _, name)
	if name ~= ADDON then return end
	self:UnregisterEvent("ADDON_LOADED")
	NS:Initialize()
end)
