-- Azeroth Unspoken: compatibilità con il client (WoW Forever, Interface 16001).
-- Ogni API passa da qui: se manca o è limitata, si spegne una funzione, non l'addon.
local ADDON, NS = ...
local Compat = {}
NS.Compat = Compat

local AVAILABLE, MISSING, RESTRICTED = "AVAILABLE", "MISSING", "RESTRICTED"
Compat.AVAILABLE, Compat.MISSING, Compat.RESTRICTED = AVAILABLE, MISSING, RESTRICTED

---------------------------------------------------------------------------
-- Matrice delle capacità: [id] = { id, group, state, detail }
---------------------------------------------------------------------------
Compat.caps = {}
Compat.capOrder = {}

function Compat:SetCap(id, group, state, detail)
	local c = self.caps[id]
	if not c then
		c = { id = id, group = group }
		self.caps[id] = c
		table.insert(self.capOrder, id)
	end
	c.state, c.detail = state, detail
	return state
end

function Compat:State(id)
	local c = self.caps[id]
	return c and c.state
end

function Compat:IsAvailable(id)
	return self:State(id) == AVAILABLE
end

-- "C_Spell.GetSpellName" -> valore globale, oppure nil
local function Resolve(path)
	local v = _G
	for part in path:gmatch("[^.]+") do
		if type(v) ~= "table" then return nil end
		v = v[part]
	end
	return v
end
Compat.Resolve = Resolve

---------------------------------------------------------------------------
-- Valori segreti: non si leggono, non si confrontano, non decidono nulla
---------------------------------------------------------------------------
function Compat.IsSecret(v)
	if v == nil then return false end
	local isSecret = issecretvalue
	if isSecret and isSecret(v) then return true end
	local canAccess = canaccessvalue
	if canAccess and not canAccess(v) then return true end
	if type(v) == "table" and issecrettable and issecrettable(v) then return true end
	return false
end
local IsSecret = Compat.IsSecret

-- il valore, oppure nil se il client lo nasconde
function Compat.Readable(v)
	if IsSecret(v) then return nil end
	return v
end

-- Chiama un'API in modo protetto. Restituisce lo stato e fino a quattro valori:
-- MISSING se la funzione non c'è, RESTRICTED se fallisce o se un risultato è segreto
-- (il risultato segreto diventa nil).
function Compat.Query(fn, ...)
	if type(fn) == "string" then fn = Resolve(fn) end
	if type(fn) ~= "function" then return MISSING end
	local ok, a, b, c, d = pcall(fn, ...)
	if not ok then return RESTRICTED, nil, nil, nil, nil, a end
	local state = AVAILABLE
	if IsSecret(a) then a = nil; state = RESTRICTED end
	if IsSecret(b) then b = nil; state = RESTRICTED end
	if IsSecret(c) then c = nil; state = RESTRICTED end
	if IsSecret(d) then d = nil; state = RESTRICTED end
	return state, a, b, c, d
end

-- come Query, senza lo stato
function Compat.SafeCall(fn, ...)
	local _, a, b, c, d = Compat.Query(fn, ...)
	return a, b, c, d
end

---Whether the character's cast in progress is a profession craft (the isTradeskill value of UnitCastingInfo, its
---sixth). nil = unknown: no UnitCastingInfo, an error, a secret value, or the cast in progress is another one.
---@param castGUID string
---@return boolean|nil
function Compat:IsCraftCast(castGUID)
	local info = Resolve("UnitCastingInfo")
	if type(info) ~= "function" then return nil end
	-- Query keeps four values only, and these are the sixth and the seventh
	local ok, _, _, _, _, _, craft, castID = pcall(info, "player")
	if not ok then return nil end
	craft, castID = Compat.Readable(craft), Compat.Readable(castID)
	if type(craft) ~= "boolean" or (castID ~= nil and castID ~= castGUID) then return nil end
	return craft
end

-- Un timer del client (C_Timer.After): true se è stato programmato, false se il client non ce l'ha o ha sollevato un
-- errore (#166). Chi non può fare a meno dell'azione la esegue subito quando riceve false; chi può farne a meno la lascia.
---@param delay number secondi (un valore non valido vale 0)
---@param fn function
---@return boolean scheduled
function Compat.After(delay, fn)
	if type(fn) ~= "function" then return false end
	if type(delay) ~= "number" or delay ~= delay or delay < 0 or delay == math.huge then delay = 0 end
	local after = Resolve("C_Timer.After")
	if type(after) ~= "function" then return false end
	return pcall(after, delay, fn) and true or false
end

-- Un timer periodico (C_Timer.NewTicker): il suo oggetto, oppure nil se il client non ce l'ha o ha sollevato un errore.
---@param interval number secondi (almeno 0.1)
---@param fn function
---@return table? ticker
function Compat.Ticker(interval, fn)
	if type(fn) ~= "function" then return nil end
	if type(interval) ~= "number" or interval ~= interval or interval < 0.1 or interval == math.huge then interval = 0.1 end
	local new = Resolve("C_Timer.NewTicker")
	if type(new) ~= "function" then return nil end
	local ok, ticker = pcall(new, interval, fn)
	if not ok then return nil end
	return ticker or nil
end

---------------------------------------------------------------------------
-- Versione del client
---------------------------------------------------------------------------
function Compat:GetBuildInfo()
	local version, build, date, interface = Compat.SafeCall("GetBuildInfo")
	local info = {
		version = version or "?", build = build or "?", date = date or "?",
		interface = tonumber(interface) or 0,
		projectID = WOW_PROJECT_ID,
		locale = Compat.SafeCall("GetLocale"),
	}
	info.isCamelot = WOW_PROJECT_CAMELOT ~= nil and WOW_PROJECT_ID == WOW_PROJECT_CAMELOT
	-- stesso criterio di DetailsFramework.IsForeverWow: Interface 16001-19999
	info.isForever = info.isCamelot or (info.interface >= 16001 and info.interface < 20000)
	self.build = info
	return info
end

---------------------------------------------------------------------------
-- Eventi: in alcuni client registrare un evento inesistente solleva un errore
---------------------------------------------------------------------------
-- true/false se il client sa rispondere, nil se non c'è modo di saperlo
function Compat:IsEventValid(event)
	local check = C_EventUtils and C_EventUtils.IsEventValid
	if not check then return nil end
	local ok, valid = pcall(check, event)
	if not ok then return nil end
	return valid and true or false
end

-- unit facoltativo: usa RegisterUnitEvent (es. "player")
function Compat:RegisterEvent(frame, event, unit)
	local id = "event:" .. event
	local valid = self:IsEventValid(event)
	if valid == false then
		self:SetCap(id, "event", MISSING, "IsEventValid = false")
		return false
	end
	local ok, res
	if unit and frame.RegisterUnitEvent then
		-- M-11 (#481): a list of units ({ "player", "target" }) is passed as RegisterUnitEvent's two unit arguments
		if type(unit) == "table" then
			ok, res = pcall(frame.RegisterUnitEvent, frame, event, unit[1], unit[2])
		else
			ok, res = pcall(frame.RegisterUnitEvent, frame, event, unit)
		end
	else
		ok, res = pcall(frame.RegisterEvent, frame, event)
	end
	if not ok or res == false then
		self:SetCap(id, "event", MISSING, ok and "RegisterEvent = false" or tostring(res))
		return false
	end
	self:SetCap(id, "event", AVAILABLE, valid and "IsEventValid" or "registered")
	return true
end

---------------------------------------------------------------------------
-- Restrizioni del client (combattimento, incontri, PvP...)
---------------------------------------------------------------------------
Compat.RESTRICTION_TYPES = { "Combat", "Encounter", "ChallengeMode", "PvPMatch", "Map" }

-- numero di stato (0 = libero), oppure nil se il client non lo dice
function Compat:RestrictionState(kind)
	local get = C_RestrictedActions and C_RestrictedActions.GetAddOnRestrictionState
	local types = Enum and Enum.AddOnRestrictionType
	local value = types and types[kind]
	if not get or value == nil then return nil end
	local ok, state = pcall(get, value)
	if ok and type(state) == "number" and not IsSecret(state) then return state end
	return nil
end

function Compat:IsRestricted(kind)
	local state = self:RestrictionState(kind)
	return state ~= nil and state > 0
end

-- la prima restrizione attiva, o nil
function Compat:ActiveRestriction()
	for _, kind in ipairs(self.RESTRICTION_TYPES) do
		if self:IsRestricted(kind) then return kind end
	end
	return nil
end

-- l'identità di un'unità (nome, GUID...) è nascosta agli addon?
function Compat:IsUnitIdentitySecret(unit)
	local check = C_Secrets and C_Secrets.ShouldUnitIdentityBeSecret
	if not check then return false end
	local ok, secret = pcall(check, unit)
	return ok and secret == true
end

---------------------------------------------------------------------------
-- Chat
---------------------------------------------------------------------------
function Compat:GetChatSender()
	return (C_ChatInfo and C_ChatInfo.SendChatMessage) or SendChatMessage
end

function Compat:InChatLockdown()
	local check = C_ChatInfo and C_ChatInfo.InChatMessagingLockdown
	if not check then return false end
	local ok, locked = pcall(check)
	return ok and locked == true
end

-- Il mouse è sopra il frame? Metodo del frame (Details lo usa nel client Forever; è nel dump come
-- IsMouseOver), con ripiego sulla funzione globale MouseIsOver, che nel dump manca. Senza nessuno dei due: falso.
---@param frame table
---@return boolean
function Compat:IsMouseOver(frame)
	if type(frame) ~= "table" then return false end
	local method = frame.IsMouseOver
	if type(method) == "function" then
		local ok, over = pcall(method, frame)
		if ok then return over == true end
	end
	local legacy = Resolve("MouseIsOver")
	if type(legacy) == "function" then
		local ok, over = pcall(legacy, frame)
		if ok then return over and true or false end
	end
	return false
end

-- Prefisso con cui la casella della chat riconosce il canale
Compat.CHAT_PREFIX = {
	SAY = "/s ", EMOTE = "/e ", YELL = "/y ", PARTY = "/p ", RAID = "/raid ", GUILD = "/g ", INSTANCE_CHAT = "/i ",
}

-- Il client offre una casella della chat da riempire? ChatFrame_OpenChat è nel dump di Forever (globali);
-- il ripiego usa le funzioni della finestra di modifica (FrameXML).
---@return boolean
function Compat:CanOpenChat()
	if type(Resolve("ChatFrame_OpenChat")) == "function" then return true end
	return type(Resolve("ChatEdit_ChooseBoxForSend")) == "function" and type(Resolve("ChatEdit_ActivateChat")) == "function"
end

-- Apre la casella della chat standard già sul canale giusto, con il testo dentro ("/s testo"): il giocatore
-- lo invia con il suo Invio, come un messaggio scritto a mano. Non invia nulla.
---@param text string testo senza prefisso
---@param channel string SAY | EMOTE | YELL | PARTY | RAID | GUILD | INSTANCE_CHAT
---@return boolean ok
---@return string? reason bad_args | no_chat_box | copy_failed
function Compat:OpenChatWith(text, channel)
	local prefix = self.CHAT_PREFIX[channel]
	if not prefix or type(text) ~= "string" or text == "" then return false, "bad_args" end
	local line = prefix .. text
	local open = Resolve("ChatFrame_OpenChat")
	if type(open) == "function" then
		return pcall(open, line) and true or false, nil
	end
	local choose, activate = Resolve("ChatEdit_ChooseBoxForSend"), Resolve("ChatEdit_ActivateChat")
	if type(choose) == "function" and type(activate) == "function" then
		local ok = pcall(function()
			local box = choose()
			activate(box)
			box:SetText(line)
		end)
		if ok then return true end
		return false, "copy_failed"
	end
	return false, "no_chat_box"
end

-- Schermate invasive (GDD §4.2): il narratore tace durante filmati e cinematiche. InCinematic e
-- IsInCinematicScene sono nel dump di Forever; i frame sono di FrameXML e si controllano solo se esistono.
Compat.INVASIVE_FRAMES = { "CinematicFrame", "MovieFrame" }

---Nome della schermata invasiva aperta, oppure nil.
---@return string?
function Compat:InvasiveScreen()
	if Compat.SafeCall("InCinematic") == true then return "cinematic" end
	if Compat.SafeCall("IsInCinematicScene") == true then return "cinematicScene" end
	for _, name in ipairs(self.INVASIVE_FRAMES) do
		local f = _G[name]
		if type(f) == "table" and type(f.IsShown) == "function" then
			local ok, shown = pcall(f.IsShown, f)
			if ok and shown == true then return name end
		end
	end
	return nil
end

function Compat:GetSpellName(spellID)
	if spellID == nil or IsSecret(spellID) then return nil end
	local name = Compat.SafeCall(C_Spell and C_Spell.GetSpellName, spellID)
	if not name then name = Compat.SafeCall(GetSpellInfo, spellID) end
	return name
end

---------------------------------------------------------------------------
-- Aspetto: colori di classe, schermo, font (UI-ECO UI-2, UI/Theme.lua)
---------------------------------------------------------------------------
-- Nessuna di queste API è stata provata nel client: ognuna risponde "non lo so" (nil) se manca o fallisce.

---Il colore della classe del giocatore (r, g, b in 0-1) dal client: C_ClassColor.GetClassColor, poi RAID_CLASS_COLORS.
---Non si scrive mai a mano (docs/specs/ui-style.md §2.1). Un nome di classe sconosciuto, un valore segreto o un'API
---assente danno nil: chi chiama usa allora il colore del testo.
---@param classFile string WARRIOR | PALADIN | HUNTER | ROGUE | PRIEST | SHAMAN | MAGE | WARLOCK | DRUID
---@return number? r
---@return number? g
---@return number? b
function Compat:ClassColor(classFile)
	if type(classFile) ~= "string" or IsSecret(classFile) then return nil end
	local state, color = Compat.Query("C_ClassColor.GetClassColor", classFile)
	if state ~= AVAILABLE then color = nil end
	if color == nil then
		local table_ = Resolve("RAID_CLASS_COLORS")
		color = type(table_) == "table" and table_[classFile] or nil
	end
	if type(color) ~= "table" then return nil end
	local r, g, b = color.r, color.g, color.b
	if IsSecret(r) or IsSecret(g) or IsSecret(b) then return nil end
	if type(r) ~= "number" or type(g) ~= "number" or type(b) ~= "number" then return nil end
	return r, g, b
end

---L'altezza dello schermo in pixel fisici (GetPhysicalScreenSize), oppure nil se il client non la dà.
---@return number? height
function Compat:PhysicalScreenHeight()
	local state, _, h = Compat.Query("GetPhysicalScreenSize")
	if state == AVAILABLE and type(h) == "number" and h > 0 and h == h and h < math.huge then return h end
	return nil
end

---Un oggetto font del client (CreateFont): nil se la funzione manca o fallisce.
---@param name string nome globale dell'oggetto
---@return table? font
function Compat:CreateFont(name)
	local state, font = Compat.Query("CreateFont", name)
	if state ~= AVAILABLE or type(font) ~= "table" then return nil end
	return font
end

-- Il percorso di un carattere del gioco (ripiego quando un file dell'addon non si carica o il giocatore sceglie i font
-- del gioco): "FRIZQT" è il carattere dei titoli del gioco, "STANDARD" quello del testo
Compat.GAME_FONT_FALLBACK = "Fonts\\FRIZQT__.TTF"

---@param kind string "FRIZQT" | "STANDARD"
---@return string path un percorso, mai nil
function Compat:GameFontPath(kind)
	local path = Resolve(kind == "FRIZQT" and "UNIT_NAME_FONT" or "STANDARD_TEXT_FONT")
	if type(path) == "string" and path ~= "" and not IsSecret(path) then return path end
	return Compat.GAME_FONT_FALLBACK
end

---Il file di carattere `path` si carica? Lo prova su un FontString nascosto, il cui SetFont dice se è riuscito (il SetFont di un
---oggetto font, nel dump, non restituisce nulla). true/false se il client risponde, nil se non c'è modo di saperlo.
---@param path string
---@param size number
---@return boolean? loads
function Compat:FontLoads(path, size)
	local parent = UIParent
	if type(parent) ~= "table" or type(parent.CreateFontString) ~= "function" then return nil end
	if not Compat.fontProbe then
		local ok, fs = pcall(parent.CreateFontString, parent, nil, "OVERLAY")
		if not ok or type(fs) ~= "table" or type(fs.SetFont) ~= "function" then return nil end
		Compat.fontProbe = fs
	end
	local ok, loaded = pcall(Compat.fontProbe.SetFont, Compat.fontProbe, path, size, "")
	if not ok then return false end
	if loaded == nil then return nil end
	return loaded and true or false
end

---------------------------------------------------------------------------
-- Liste lunghe: ScrollBox con DataProvider, poi FauxScrollFrame (UI-ECO UI-3, UI/Widgets/DataTable.lua)
---------------------------------------------------------------------------
-- CreateScrollBoxListLinearView, CreateDataProvider e FauxScrollFrame_* sono nel dump di Forever (globali di FrameXML); i
-- modelli WowScrollBoxList e FauxScrollFrameTemplate e i metodi del ScrollBox (Init, SetDataProvider, ForEachFrame...) sono
-- XML e mixin di FrameXML, non nel dump. Ogni passo è dentro pcall: chi chiama passa al ripiego successivo se ottiene nil
-- o false. Nulla di questo è stato provato nel client.

---@return boolean
function Compat:HasScrollBox()
	return type(Resolve("CreateScrollBoxListLinearView")) == "function" and type(Resolve("CreateDataProvider")) == "function"
end

---@return boolean
function Compat:HasFauxScroll()
	return type(Resolve("FauxScrollFrame_Update")) == "function" and type(Resolve("FauxScrollFrame_OnVerticalScroll")) == "function"
		and type(Resolve("FauxScrollFrame_GetOffset")) == "function"
end

---Un ScrollBox con una vista lineare a righe di `rowHeight`: `initializer(row, data)` riempie una riga (un Button del
---client). nil se il client non lo offre o un passo fallisce.
---@param parent table
---@param rowHeight number
---@param initializer fun(row: table, data: any)
---@return table? box
function Compat:ScrollBoxList(parent, rowHeight, initializer)
	if not self:HasScrollBox() then return nil end
	local newView = Resolve("CreateScrollBoxListLinearView")
	local ok, box = pcall(function()
		local b = CreateFrame("Frame", nil, parent, "WowScrollBoxList")
		local view = newView()
		view:SetElementExtent(rowHeight)
		view:SetElementInitializer("Button", initializer)
		local init = Resolve("ScrollUtil.InitScrollBoxList")
		if type(init) == "function" then init(b, view) else b:Init(view) end
		return b
	end)
	if not ok or type(box) ~= "table" then return nil end
	return box
end

---Gives a list to a ScrollBox (a new DataProvider), keeping the scroll position when the client has the constant.
---@param box table
---@param list table
---@return boolean ok
---@return any? err
function Compat:SetTableData(box, list)
	local new = Resolve("CreateDataProvider")
	if type(box) ~= "table" or type(new) ~= "function" then return false, "no ScrollBox" end
	return pcall(function()
		local provider = new(list)
		box:SetDataProvider(provider, Resolve("ScrollBoxConstants.RetainScrollPosition"))
	end)
end

---Un FauxScrollFrame (con la sua barra) dentro `parent`; il nome globale serve al modello per le parti. nil se manca.
---@param parent table
---@param name string
---@return table? scroll
function Compat:FauxScrollFrame(parent, name)
	if not self:HasFauxScroll() then return nil end
	local ok, scroll = pcall(CreateFrame, "ScrollFrame", name, parent, "FauxScrollFrameTemplate")
	if not ok or type(scroll) ~= "table" then return nil end
	return scroll
end

---FauxScrollFrame_Update dentro pcall.
function Compat:FauxUpdate(scroll, total, shown, rowHeight)
	local fn = Resolve("FauxScrollFrame_Update")
	if type(fn) == "function" and scroll then pcall(fn, scroll, total, shown, rowHeight) end
end

---FauxScrollFrame_OnVerticalScroll dentro pcall: `update` ridisegna le righe.
function Compat:FauxScrolled(scroll, value, rowHeight, update)
	local fn = Resolve("FauxScrollFrame_OnVerticalScroll")
	if type(fn) ~= "function" or not pcall(fn, scroll, value, rowHeight, update) then update() end
end

---La prima riga mostrata da un FauxScrollFrame (0 se il client non risponde).
---@return number
function Compat:FauxOffset(scroll)
	local state, offset = Compat.Query("FauxScrollFrame_GetOffset", scroll)
	if state ~= AVAILABLE or type(offset) ~= "number" or offset ~= offset or offset < 0 then return 0 end
	return math.floor(offset)
end

---------------------------------------------------------------------------
-- Il mondo: meteo, giorno e notte, volo (R3, #92 #93 #121)
---------------------------------------------------------------------------
-- Nessuna di queste API è stata provata nel client (si prova con /au probe, #82): ogni lettura restituisce "non lo so"
-- (nil, o "unknown" per il meteo) quando l'API manca, fallisce o dà un valore segreto o incoerente.
Compat.WEATHER_KINDS = { "clear", "rain", "snow", "storm", "sand", "fog" }

-- parole del nome di Enum.WeatherType (i valori non sono nel dump) -> tipo neutro; l'ordine conta ("sandstorm" è sabbia,
-- "snowstorm" è neve, "thunderstorm" è temporale)
local WEATHER_WORDS = {
	{ "sand", "sand" }, { "dust", "sand" }, { "snow", "snow" }, { "blizzard", "snow" }, { "hail", "snow" },
	{ "storm", "storm" }, { "thunder", "storm" }, { "lightning", "storm" }, { "rain", "rain" }, { "drizzle", "rain" },
	{ "shower", "rain" }, { "fog", "fog" }, { "mist", "fog" }, { "haze", "fog" }, { "clear", "clear" },
	{ "none", "clear" }, { "sun", "clear" }, { "fair", "clear" },
}

-- il nome del valore di Enum.WeatherType (o la stringa stessa, se il client dà il nome)
local function WeatherName(value)
	if type(value) == "string" then return value end
	local enum = Enum and Enum.WeatherType
	if type(value) ~= "number" or type(enum) ~= "table" then return nil end
	for name, v in pairs(enum) do
		if v == value then return tostring(name) end
	end
	return nil
end

---Tipo di meteo di un valore di WeatherInfo.type: clear, rain, snow, storm, sand, fog, oppure nil se non si riconosce.
---@param value any
---@return string?
function Compat.WeatherKindOf(value)
	local name = WeatherName(value)
	if not name then return nil end
	name = name:lower()
	for _, def in ipairs(WEATHER_WORDS) do
		if name:find(def[1], 1, true) then return def[2] end
	end
	return nil
end

---Il meteo adesso (C_Weather.GetCurrentWeather): "clear", "rain", "snow", "storm", "sand", "fog" o "unknown". Un tipo
---non riconosciuto, un valore segreto o un tipo che dice pioggia con intensità zero valgono "unknown", mai "sereno".
---@return string kind
---@return number? intensity
function Compat:Weather()
	local state, info = Compat.Query("C_Weather.GetCurrentWeather")
	if state ~= AVAILABLE or type(info) ~= "table" then return "unknown" end
	local ok, kind, intensity = pcall(function()
		return Compat.WeatherKindOf(Compat.Readable(info.type)), Compat.Readable(info.intensity)
	end)
	if not ok or not kind then return "unknown" end
	if type(intensity) ~= "number" then intensity = nil end
	if intensity ~= nil and intensity <= 0 and kind ~= "clear" then return "unknown" end
	return kind, intensity
end

---C_DateAndTime.IsDayTime: true di giorno, false di notte, nil se il client non lo dice.
---@return boolean?
function Compat:IsDayTime()
	local state, day = Compat.Query("C_DateAndTime.IsDayTime")
	if state == AVAILABLE and type(day) == "boolean" then return day end
	return nil
end

---UnitOnTaxi("player"): true in volo, false a terra, nil se il client non lo dice.
---@return boolean?
function Compat:OnTaxi()
	local state, onTaxi = Compat.Query("UnitOnTaxi", "player")
	if state == AVAILABLE and type(onTaxi) == "boolean" then return onTaxi end
	return nil
end

---Posizione del giocatore sulla mappa (frazioni 0-1), solo dove il client la dà (non nelle istanze: nil).
---@param mapID? number
---@return number? x
---@return number? y
function Compat:PlayerPosition(mapID)
	if type(mapID) ~= "number" then return nil end
	local state, pos = Compat.Query("C_Map.GetPlayerMapPosition", mapID, "player")
	if state ~= AVAILABLE or type(pos) ~= "table" then return nil end
	local ok, x, y = pcall(function() return Compat.Readable(pos.x), Compat.Readable(pos.y) end)
	if ok and type(x) == "number" and type(y) == "number" then return x, y end
	return nil
end

---------------------------------------------------------------------------
-- Controllo delle capacità (SP-01/SP-02): si ripete con /au debug
---------------------------------------------------------------------------
-- { id, percorso principale, alternativa }
local APIS = {
	{ "GetBuildInfo" }, { "C_EventUtils.IsEventValid" },
	{ "issecretvalue" }, { "canaccessvalue" }, { "issecrettable" },
	{ "C_Secrets.ShouldUnitIdentityBeSecret" }, { "C_RestrictedActions.GetAddOnRestrictionState" },
	{ "SendChatMessage", "C_ChatInfo.SendChatMessage", "SendChatMessage" },
	{ "C_ChatInfo.InChatMessagingLockdown" },
	{ "OpenChat", "ChatFrame_OpenChat", "ChatEdit_ActivateChat" },
	{ "GetSpellName", "C_Spell.GetSpellName", "GetSpellInfo" },
	{ "C_Timer.After" }, { "C_Timer.NewTicker" },
	{ "SettingsPanel", "Settings.RegisterCanvasLayoutCategory", "InterfaceOptions_AddCategory" },
	{ "UnitGUID" }, { "UnitHealth" }, { "UnitCreatureType" }, { "UnitClassification" },
	{ "GetRealZoneText" }, { "GetSubZoneText" }, { "C_Map.GetBestMapForUnit" },
	{ "GetGameTime" }, { "IsInInstance" }, { "C_GossipInfo.GetText" },
	{ "InCinematic" }, { "IsInCinematicScene" },
	{ "UnitFullName" }, { "GetNormalizedRealmName" }, { "hooksecurefunc" },
	{ "BuyMerchantItem" }, { "RepairAllItems" }, { "C_Container.UseContainerItem" },
	-- interlocutore e luogo (S6c)
	{ "C_Map.GetMapInfo" }, { "GetInstanceInfo" }, { "C_PvP.GetZonePVPInfo" }, { "C_PvP.IsBattleground" },
	{ "C_PvP.IsArena" }, { "GetBattlefieldStatus" }, { "UnitGroupRolesAssigned" }, { "UnitReaction" },
	{ "UnitCreatureFamily" }, { "UnitIsUnit" },
	-- il mondo (R3, #92 #93 #94 #95 #121)
	{ "C_Weather.GetCurrentWeather" }, { "C_DateAndTime.IsDayTime" }, { "UnitOnTaxi" }, { "IsResting" },
	{ "C_Map.GetPlayerMapPosition" }, { "C_QuestLog.GetNumQuestLogEntries" }, { "C_QuestLog.GetInfo" },
	{ "C_QuestLog.IsComplete" }, { "C_QuestLog.GetQuestObjectives" },
	{ "C_Reputation.GetNumFactions" }, { "C_Reputation.GetFactionDataByIndex" },
	-- aspetto (UI-ECO UI-2)
	{ "C_ClassColor.GetClassColor" }, { "GetPhysicalScreenSize" }, { "CreateFont" },
	-- liste e colori dei widget (UI-ECO UI-3)
	{ "CreateScrollBoxListLinearView" }, { "CreateDataProvider" }, { "FauxScrollFrame_Update" }, { "CreateColor" },
}

function Compat:Probe()
	local b = self:GetBuildInfo()
	self:SetCap("client:forever", "client", b.isForever and AVAILABLE or MISSING,
		("Interface %d, WOW_PROJECT_ID %s"):format(b.interface, tostring(b.projectID)))

	for _, def in ipairs(APIS) do
		local id, main, alt = def[1], def[2] or def[1], def[3]
		if type(Resolve(main)) == "function" then
			self:SetCap("api:" .. id, "api", AVAILABLE, main)
		elseif alt and type(Resolve(alt)) == "function" then
			self:SetCap("api:" .. id, "api", AVAILABLE, alt)
		else
			self:SetCap("api:" .. id, "api", MISSING, main)
		end
	end

	-- valori letti adesso: RESTRICTED se il client li nasconde
	local function Value(id, fn, ...)
		local state, _, _, _, _, err = Compat.Query(fn, ...)
		self:SetCap("value:" .. id, "value", state, err and tostring(err) or nil)
	end
	Value("player.health", "UnitHealth", "player")
	Value("player.healthMax", "UnitHealthMax", "player")
	Value("player.level", "UnitLevel", "player")
	Value("zone", "GetRealZoneText")
	Value("subzone", "GetSubZoneText")
	Value("mapID", C_Map and C_Map.GetBestMapForUnit, "player")
	if self.SafeCall("UnitExists", "target") == true then
		if self:IsUnitIdentitySecret("target") then
			self:SetCap("value:target.identity", "value", RESTRICTED, "C_Secrets")
		else
			Value("target.identity", "UnitName", "target")
		end
	else
		self:SetCap("value:target.identity", "value", MISSING, "no target now")
	end

	for _, kind in ipairs(self.RESTRICTION_TYPES) do
		local state = self:RestrictionState(kind)
		if state == nil then
			self:SetCap("restriction:" .. kind, "restriction", MISSING, nil)
		else
			self:SetCap("restriction:" .. kind, "restriction", state > 0 and RESTRICTED or AVAILABLE, "state " .. state)
		end
	end

	-- /say e /yell fuori dalle istanze richiedono un'azione del giocatore: limitati per definizione
	local sender = self:GetChatSender()
	self:SetCap("chat:send", "chat", sender and AVAILABLE or MISSING, nil)
	self:SetCap("chat:say.openWorld", "chat", RESTRICTED, "needs a key press or click")
	self:SetCap("chat:lockdown", "chat", self:InChatLockdown() and RESTRICTED or AVAILABLE, nil)

	if NS.TotalRP3 then NS.TotalRP3:Probe() end
	return self.caps
end
