-- finta API di WoW per provare l'addon fuori dal gioco (WoW Forever, Interface 16001)
SENT = {}
-- C0f (ADR 0053): a development install reads the whole database (the lines of every class and race). A test of what
-- the client loads for one character sets it to nil before the addon's files run (run_tests.load_addon(own=True)).
AZEROTHUNSPOKEN_ALL_LINES = true
P = {   -- stato del giocatore, modificabile dai test
	name = "Garrosh", class = "WARRIOR", race = "Orc", faction = "Horde", sex = 2, level = 30,
	hp = 100, hpMax = 100, combat = false, zone = "Durotar", subzone = "", hour = 14,
	instance = false, target = nil, dead = false,
}
local now = 1000
function GetTime() return now end
FAKE_EPOCH = 1700000000
time = function() return FAKE_EPOCH end

-- Timer veri: C_Timer.After e NewTicker mettono la funzione in coda con la scadenza; ADVANCE(s) fa
-- passare il tempo ed esegue quelli scaduti nell'ordine, con GetTime() alla loro scadenza.
local timers, timerSeq = {}, 0
local function AddTimer(delay, fn, interval)
	timerSeq = timerSeq + 1
	local t = { at = now + math.max(0, delay), fn = fn, interval = interval, seq = timerSeq }
	table.insert(timers, t)
	return t
end
local function Step(to)
	local best, bi
	for i, t in ipairs(timers) do
		if t.at <= to and (not best or t.at < best.at or (t.at == best.at and t.seq < best.seq)) then best, bi = t, i end
	end
	if not best then return false end
	FAKE_EPOCH = FAKE_EPOCH + (best.at - now)
	now = best.at
	if best.interval and not best.cancelled then
		best.at = best.at + best.interval
	else
		table.remove(timers, bi)
	end
	if not best.cancelled then best.fn() end
	return true
end
function ADVANCE(s)
	local to = now + s
	local guard = 0
	while Step(to) do
		guard = guard + 1
		if guard > 10000 then error("ADVANCE: troppi timer") end
	end
	FAKE_EPOCH = FAKE_EPOCH + (to - now)
	now = to
end
function PENDING_TIMERS() return #timers end
-- Salta un lungo intervallo (ore, giorni) senza eseguire i timer periodici uno a uno: gli intervalli si rimettono in
-- fase. I timer semplici ancora in attesa scadono al prossimo ADVANCE.
function LEAP(s)
	now = now + s
	FAKE_EPOCH = FAKE_EPOCH + s
	for _, t in ipairs(timers) do
		if t.interval then t.at = now + t.interval end
	end
end

-- versione del client
WOW_PROJECT_MAINLINE, WOW_PROJECT_CLASSIC, WOW_PROJECT_CAMELOT = 1, 2, 14
WOW_PROJECT_ID = WOW_PROJECT_CAMELOT
function GetBuildInfo() return "1.60.1", "70658", "Oct 1 2026", 16001 end
-- the client's language (#484, M-14): English unless a test sets CLIENT_LOCALE before the addon loads (load_addon(client_locale=...))
function GetLocale() return CLIENT_LOCALE or "enUS" end

-- valori segreti: MakeSecret() crea un valore che l'addon non deve leggere
SECRET_SET = setmetatable({}, { __mode = "k" })
-- Nel client vero usare un valore segreto in un confronto, un calcolo o una concatenazione solleva un errore:
-- il mock lo imita dove Lua 5.1 lo permette (<, <=, .., aritmetica, #, campi). Con == contro un valore di tipo
-- diverso Lua non chiama nulla: il confronto "riesce" e dà falso, ed è proprio il caso da non lasciar passare.
local function SecretError() error("attempt to use a secret value", 2) end
function MakeSecret()
	local v = setmetatable({}, { __tostring = function() return "<secret>" end,
		__lt = SecretError, __le = SecretError, __concat = SecretError, __len = SecretError,
		__add = SecretError, __sub = SecretError, __mul = SecretError, __div = SecretError,
		__unm = SecretError, __index = SecretError, __call = SecretError })
	SECRET_SET[v] = true
	return v
end
function issecretvalue(v) return SECRET_SET[v] == true end
function canaccessvalue(v) return SECRET_SET[v] ~= true end
function issecrettable(v) return SECRET_SET[v] == true end
SECRET_UNITS = {}
C_Secrets = { ShouldUnitIdentityBeSecret = function(unit) return SECRET_UNITS[unit] == true end }

-- restrizioni del client: RESTRICTIONS.Combat = 1 attiva quella del combattimento
Enum = { AddOnRestrictionType = { Combat = 0, Encounter = 1, ChallengeMode = 2, PvPMatch = 3, Map = 4 },
	UIMapType = { Cosmic = 0, World = 1, Continent = 2, Zone = 3, Dungeon = 4 } }
RESTRICTIONS = {}
C_RestrictedActions = { GetAddOnRestrictionState = function(t)
	for name, v in pairs(Enum.AddOnRestrictionType) do
		if v == t then return RESTRICTIONS[name] or 0 end
	end
	error("bad restriction type")
end }

-- eventi esistenti: registrarne uno sconosciuto solleva un errore, come in alcuni client
VALID_EVENTS = {}
for _, e in ipairs({ "UI_SCALE_CHANGED", "DISPLAY_SIZE_CHANGED", "ADDON_LOADED", "PLAYER_LOGIN", "PLAYER_ENTERING_WORLD", "ZONE_CHANGED_NEW_AREA",
	"PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED", "UNIT_HEALTH", "PLAYER_DEAD", "PLAYER_ALIVE",
	"PLAYER_UNGHOST", "PLAYER_LEVEL_UP", "PLAYER_TARGET_CHANGED", "UNIT_SPELLCAST_SENT",
	"UNIT_SPELLCAST_START", "UNIT_SPELLCAST_SUCCEEDED", "ADDON_RESTRICTION_STATE_CHANGED",
	-- relazioni (S6b)
	"GOSSIP_SHOW", "GOSSIP_CLOSED", "QUEST_GREETING", "QUEST_DETAIL", "QUEST_PROGRESS", "QUEST_COMPLETE", "QUEST_FINISHED",
	"QUEST_ACCEPTED", "QUEST_TURNED_IN", "MERCHANT_SHOW", "MERCHANT_CLOSED", "TAXIMAP_OPENED", "TRAINER_SHOW",
	"CONFIRM_BINDER", "GROUP_ROSTER_UPDATE", "TRADE_SHOW", "CHAT_MSG_WHISPER_INFORM",
	-- interlocutore e luogo (S6c)
	"ENCOUNTER_START", "ENCOUNTER_END", "UPDATE_BATTLEFIELD_STATUS", "BANKFRAME_OPENED", "DUEL_REQUESTED",
	"PARTY_INVITE_REQUEST", "CHAT_MSG_TEXT_EMOTE",
	-- azioni protette bloccate (#55)
	"ADDON_ACTION_FORBIDDEN", "ADDON_ACTION_BLOCKED",
	-- sonda delle API (R0, #82)
	"WEATHER_CHANGED", "DIEL_CYCLE_CHANGED", "PLAYER_UPDATE_RESTING", "ZONE_CHANGED", "ZONE_CHANGED_INDOORS",
	"MAP_EXPLORATION_UPDATED", "AREA_POIS_UPDATED", "QUEST_LOG_UPDATE", "UPDATE_FACTION", "FACTION_STANDING_CHANGED",
	-- il mondo (R3)
	"PLAYER_CONTROL_LOST", "PLAYER_CONTROL_GAINED", "QUEST_REMOVED",
	-- proximity (#113)
	"NAME_PLATE_UNIT_ADDED", "UPDATE_MOUSEOVER_UNIT",
	-- attacks, kills and deaths without the combat log (N0, #212)
	"PLAYER_ENTER_COMBAT", "UNIT_COMBAT", "UNIT_THREAT_LIST_UPDATE", "UNIT_THREAT_SITUATION_UPDATE", "UNIT_DIED",
	"PARTY_KILL", "NAME_PLATE_UNIT_REMOVED",
	-- the companion pet (N8, #220)
	"UNIT_PET", "UNIT_HAPPINESS", "UNIT_NAME_UPDATE",
	-- the windows of an NPC that close (FX-2, #345)
	"TAXIMAP_CLOSED", "TRAINER_CLOSED", "BANKFRAME_CLOSED", "HEARTHSTONE_BOUND" }) do
	VALID_EVENTS[e] = true
end
C_EventUtils = { IsEventValid = function(e) return VALID_EVENTS[e] == true end }

-- Le funzioni delle unità leggono P per "player" e P.target per "target"; un'unità inesistente dà nil.
-- Con SECRET_UNITS[unit] i dati di identità sono segreti, come nel client con le restrizioni.
-- "npc" è l'unità con cui si interagisce (P.npc); party1..4 e raid1..40 vengono da P.party e P.raidMembers
local function Subject(u)
	if u == "player" then return P end
	if u == "target" then return P.target end
	if u == "npc" then return P.npc end
	if u == "mouseover" then return P.mouseover end
	if u == "pet" then return P.pet end
	local kind, n = u:match("^(%a+)(%d+)$")
	if kind == "nameplate" and P.nameplates then return P.nameplates[tonumber(n)] end
	if kind == "party" and P.party then return P.party[tonumber(n)] end
	if kind == "raid" and P.raidMembers then return P.raidMembers[tonumber(n)] end
	return nil
end
local function Identity(u, value)
	if value ~= nil and SECRET_UNITS[u] then return MakeSecret() end
	return value
end
-- WoW Forever (ADR 0070): P.forever = no realm, and a unit's `surname` is the second result of UnitName and UnitFullName
function UnitName(u)
	local t = Subject(u)
	if not t then return nil end
	return Identity(u, t.name), P.forever and Identity(u, t.surname) or nil
end
function UnitFullName(u)
	local t = Subject(u)
	if not t then return nil end
	return Identity(u, t.name), Identity(u, P.forever and t.surname or t.realm)
end
function GetNormalizedRealmName() return P.forever and "" or P.realm or "TestRealm" end
function UnitClass(u)
	local t = Subject(u)
	if not t then return nil end
	local c = t.class
	if u == "player" then return Identity(u, c:lower()), Identity(u, c) end
	return Identity(u, c), Identity(u, c)
end
function UnitRace(u) local t = Subject(u); local r = t and t.race; return Identity(u, r), Identity(u, r) end
function UnitFactionGroup(u) local t = Subject(u); return t and Identity(u, t.faction) end
function UnitSex(u) local t = Subject(u or "player"); return t and t.sex end
function UnitLevel(u) local t = Subject(u); return t and t.level end
function UnitHealth(u) local t = Subject(u); return t and t.hp end
function UnitHealthMax(u) local t = Subject(u); return t and t.hpMax end
-- P.casting: the cast in progress, { name, castID, craft } (nil = none); craft is isTradeskill
function UnitCastingInfo(u)
	local t = Subject(u)
	local c = t and t.casting
	if not c then return nil end
	return c.name, c.name, 0, 0, 0, c.craft, c.castID, false, 0
end
function UnitAffectingCombat(u) if u == "player" then return P.combat end local t = Subject(u); return t and t.combat or false end
function InCombatLockdown() return P.combat end
-- P.dead: morto, col corpo a terra; P.ghost: spirito rilasciato (fantasma). Un fantasma non è "dead" per UnitIsDead,
-- ma UnitIsDeadOrGhost lo conta: è il caso di PLAYER_UNGHOST (#56)
function UnitIsDeadOrGhost(u) local t = Subject(u); return t and (t.dead or t.ghost) or false end
function UnitIsGhost(u) local t = Subject(u or "player"); return t and t.ghost == true or false end
function UnitIsDead(u) local t = Subject(u); return t and Identity(u, t.dead or false) end
function IsResting() return P.resting or false end
function IsIndoors() return false end
function IsMounted() return false end
function IsSwimming() return false end
function IsStealthed() return false end
function InCinematic() return P.cinematic == true end
function IsInInstance() return P.instance, P.instance and (P.instanceType or "party") or "none" end
-- S6c: istanza, mappa, territorio, ruolo nel gruppo, campi di battaglia. P.mapID, P.instanceType, P.instanceName,
-- P.instanceID, P.difficulty, P.pvpType, P.role, P.bgQueue = { "queued" }; MAPS[id] = { name, mapType, parentMapID }
MAPS = {
	[947] = { name = "Azeroth", mapType = 1 },
	[1414] = { name = "Kalimdor", mapType = 2, parentMapID = 947 },
	[1415] = { name = "Eastern Kingdoms", mapType = 2, parentMapID = 947 },
}
function GetInstanceInfo()
	if not P.instance then return P.zone, "none", 0, "", 0, 0, false, P.mapInstance or 0, 0, 0, false end
	return P.instanceName or P.zone, P.instanceType or "party", P.difficulty or 1, P.difficultyName or "Normal", 5, 0,
		false, P.instanceID or 0, 5, 0, false
end
C_Map = {
	GetBestMapForUnit = function(u) if u == "player" then return P.mapID end return nil end,
	GetMapInfo = function(id)
		if MAPS[id] then
			local m = MAPS[id]
			return { mapID = id, name = m.name, mapType = m.mapType, parentMapID = m.parentMapID or 0 }
		end
		if id == P.mapID then return { mapID = id, name = P.mapName or P.zone, mapType = 3, parentMapID = P.continentMap or 0 } end
		return nil
	end,
}
C_PvP = {
	GetZonePVPInfo = function() return P.pvpType, false, nil end,
	IsBattleground = function() return P.instance == true and P.instanceType == "pvp" end,
	IsArena = function() return P.instance == true and P.instanceType == "arena" end,
}
function UnitGroupRolesAssigned(u) local t = Subject(u); return t and t.role or "NONE" end
function UnitReaction(u) local t = Subject(u); return t and t.reaction end
function UnitCreatureFamily(u) local t = Subject(u); return t and Identity(u, t.family) end
function UnitIsUnit(a, b)
	if a == "targettarget" and b == "player" then return P.target ~= nil and P.target.targetsPlayer == true end
	return a == b
end
function GetMaxBattlefieldID() return P.bgQueue and #P.bgQueue or 0 end
function GetBattlefieldStatus(i) return P.bgQueue and P.bgQueue[i] or "none" end
function IsInRaid() return P.raid or false end
function IsInGroup() return P.group or false end
function GetRealZoneText() return P.zone end
function GetZoneText() return P.zone end
function GetSubZoneText() return P.subzone end
-- (N1, #213) P.bind: the hearth's place as GetBindLocation names it (nil: the client does not say)
function GetBindLocation() return P.bind end
function GetGameTime() return P.hour, 0 end
function UnitExists(u) return Subject(u) ~= nil end
function UnitIsPlayer(u)
	if u == "player" then return true end
	local t = Subject(u)
	return Identity(u, t and t.player or false)
end
function UnitCanAttack(a, b) local t = Subject(b); if a ~= "player" or not t or b == "player" then return false end return t.hostile or false end
function UnitCreatureType(u) local t = Subject(u); return t and Identity(u, t.ctype), t and t.ctypeID end
function UnitClassification(u) local t = Subject(u); return t and Identity(u, t.cls or "normal") or nil end
-- (N0, #212) t.threat: the player's threat situation on the unit (0..3, nil off its threat list); t.tapDenied,
-- t.questBoss, t.pet (controlled by a player), t.near (CheckInteractDistance); P.combatLogRestricted
function UnitThreatSituation(u, mob)
	if u ~= "player" then return nil end
	local t = Subject(mob)
	return t and t.threat
end
-- (N8, #220) P.pet = { name, guid, family, dead }; P.petHappiness: C_PetInfo.GetPetHappiness's first value (nil: none, a demon);
-- t.feign: a feigned death (UnitIsFeignDeath)
C_PetInfo = { GetPetHappiness = function() if not P.pet then return nil end return P.petHappiness, 0, 0 end }
function UnitIsFeignDeath(u) local t = Subject(u); return t and t.feign == true or false end
function UnitIsTapDenied(u) local t = Subject(u); return t and t.tapDenied == true or false end
function UnitIsQuestBoss(u) local t = Subject(u); return t and t.questBoss == true or false end
function UnitPlayerControlled(u) local t = Subject(u); return t and (t.player or t.pet) == true or false end
function CheckInteractDistance(u, index) local t = Subject(u); return t and t.near == true or false end
C_CombatLog = { IsCombatLogRestricted = function() return P.combatLogRestricted == true end }
function UnitGUID(u)
	if u == "player" then return "Player-1-00000001" end
	local t = Subject(u)
	return t and Identity(u, t.guid)
end
C_Spell = { GetSpellName = function(id) return SPELLS[id] end }
-- hooksecurefunc come nel client: la funzione originale resta com'è, la nostra parte dopo di lei
function hooksecurefunc(a, b, c)
	local target, name, hook = _G, a, b
	if type(a) == "table" then target, name, hook = a, b, c end
	local orig = target[name]
	if type(orig) ~= "function" then error("hooksecurefunc: " .. tostring(name) .. " non è una funzione") end
	target[name] = function(...)
		local r = { orig(...) }
		hook(...)
		return unpack(r)
	end
end
-- funzioni del mercante, chiamate dai test (gli acquisti, le riparazioni e l'uso degli oggetti delle borse)
function BuyMerchantItem() end
function RepairAllItems() end
C_Container = { UseContainerItem = function() end }
SPELLS = {}
C_Timer = {
	After = function(seconds, f) AddTimer(seconds, f) end,
	NewTicker = function(seconds, f)
		local t = AddTimer(seconds, f, seconds)
		return { Cancel = function() t.cancelled = true; for i, x in ipairs(timers) do if x == t then table.remove(timers, i) break end end end }
	end,
}
CHAT_LOCKDOWN = false
-- Un'azione protetta chiamata senza il gesto del giocatore non solleva un errore Lua nel client (#55): la chiamata non
-- ha effetto, compare il popup e parte ADDON_ACTION_FORBIDDEN o ADDON_ACTION_BLOCKED (isTainted, function).
-- BLOCKED_SENDS conta gli invii bloccati; SEND_RAISES = true imita invece un errore Lua vero del client;
-- BLOCK_EVENT_LATE = true consegna l'evento dopo il ritorno della chiamata (al prossimo giro del timer).
BLOCKED_SENDS = 0
SEND_RAISES = false
BLOCK_EVENT_LATE = false
BLOCK_EVENT = "ADDON_ACTION_FORBIDDEN"   -- o ADDON_ACTION_BLOCKED: il client ne manda uno (non si sa quale, da G1)
local function BlockSend(funcName)
	BLOCKED_SENDS = BLOCKED_SENDS + 1
	local function Notify()
		FIRE(BLOCK_EVENT, "AzerothUnspoken", funcName)
	end
	if BLOCK_EVENT_LATE then C_Timer.After(0, Notify) else Notify() end
end
C_ChatInfo = {
	SendChatMessage = function(text, kind)
		if SEND_RAISES then error("errore Lua del client") end
		-- ipotesi prudente (da confermare in G1): senza un gesto del giocatore passano solo le emote
		-- e, nelle istanze, /say e /yell; i canali di gruppo, di gilda e /say nel mondo aperto no
		if kind ~= "EMOTE" and not HW then
			local openWorldSpeech = (kind == "SAY" or kind == "YELL") and P.instance
			if not openWorldSpeech then
				BlockSend("SendChatMessage")
				return
			end
		end
		table.insert(SENT, kind .. ": " .. text)
	end,
	InChatMessagingLockdown = function() return CHAT_LOCKDOWN end,
}
DEFAULT_CHAT_FRAME = { AddMessage = function(_, m) table.insert(SENT, "PRINT: " .. m) end }
local frames = {}
-- oggetto che accetta qualunque metodo (texture, font, pulsanti...)
local Any
local anyMeta = { __index = function() return function() return Any() end end }
Any = function() return setmetatable({}, anyMeta) end
GameTooltip = Any()
-- FrameXML: the frames Esc hides (#174)
UISpecialFrames = {}

-- Widget con stato minimo: mostra/nasconde, testo, trasparenza, dimensioni, script, figli.
-- I metodi non definiti qui restituiscono un oggetto "qualunque" e non fanno nulla.
local Widget = {}
local widgetMeta = { __index = function(t, k)
	local m = rawget(Widget, k)
	if m then return m end
	-- i metodi di WoW iniziano con la maiuscola; i campi dell'addon (frame.text, frame.bar) no: nil
	if type(k) == "string" and k:match("^[A-Z]") then return function() return Any() end end
	return nil
end }
function Widget:Show() self.shown = true; if self.scripts.OnShow then self.scripts.OnShow(self) end end
-- as in the client, a frame that hides takes with it the ones on it: each one that could be seen hears its OnHide (UI-AC2)
local function Hidden(w)
	for _, c in ipairs(w.children) do
		if c.shown then
			if c.scripts.OnHide then c.scripts.OnHide(c) end
			Hidden(c)
		end
	end
end
function Widget:Hide()
	local seen = self:IsVisible()
	self.shown = false
	if self.scripts.OnHide then self.scripts.OnHide(self) end
	if seen then Hidden(self) end
end
function Widget:IsShown() return self.shown == true end
-- il mouse è sopra il widget? Lo decide il test con widget._s.mouseOver = true
function Widget:IsMouseOver() return self._s.mouseOver == true end
function Widget:IsVisible()
	local w = self
	while w do
		if not w.shown then return false end
		w = w.parent
	end
	return true
end
function Widget:SetShown(v) if v then self:Show() else self:Hide() end end
function Widget:SetText(t)
	self._s.text = t
	if self.kind == "EditBox" and self.scripts.OnTextChanged then self.scripts.OnTextChanged(self, false) end
end
function Widget:GetText() return self._s.text or "" end
function Widget:SetAlpha(a) self._s.alpha = a end
function Widget:GetAlpha() return self._s.alpha or 1 end
function Widget:SetSize(w, h) self._s.w, self._s.h = w, h end
function Widget:SetWidth(w) self._s.w = w end
function Widget:SetHeight(h) self._s.h = h end
-- UI-AC2: as in the client, two opposite anchors give a region its size; without them the size set, or 100 by 20
function Widget:GetWidth() return ANCHORED_SIZE(self, "w") or self._s.w or 100 end
function Widget:GetHeight() return ANCHORED_SIZE(self, "h") or self._s.h or 20 end
-- 60 bytes a line, and (#117) every line break starts a new line
function Widget:GetStringHeight()
	if REALISTIC_TEXT then return self:RealisticHeight() end
	local h = 0
	for line in ((self._s.text or "") .. "\n"):gmatch("([^\n]*)\n") do h = h + 14 * (1 + math.floor(#line / 60)) end
	return h
end
-- #179 #182: an opt-in measure that follows the width and the font, as the client does: 6.3 units a character in the
-- 12-unit font (the estimate of the UI review), in proportion to the font size, and a line height of size + 2. The
-- layout tests turn it on (REALISTIC_TEXT = true); every other test keeps the 60-byte estimate above.
FONT_SIZES = { GameFontNormalSmall = 10, GameFontHighlightSmall = 10, GameFontNormal = 12, GameFontHighlight = 12,
	GameFontNormalLarge = 16, GameFontHighlightLarge = 16, GameFontNormalHuge = 20 }
function Widget:FontSize()
	local f = self._s.font
	if f and tonumber(f[2]) then return f[2] end
	-- UI-ECO UI-3: a font object of the theme (CreateFont) carries its own size
	local o = self._s.fontObj
	if o and o._s and o._s.font and tonumber(o._s.font[2]) then return o._s.font[2] end
	return FONT_SIZES[self._s.fontObject or ""] or 12
end
function Widget:CharUnits() return 6.3 * self:FontSize() / 12 end
local function Plain(text) return (text or ""):gsub("|T.-|t", "xx"):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "") end
local function Utf8Length(text)
	local _, n = text:gsub("[^\128-\191]", "")
	return n
end
function Widget:RealisticWidth()
	local w = 0
	for line in (Plain(self._s.text) .. "\n"):gmatch("([^\n]*)\n") do w = math.max(w, Utf8Length(line) * self:CharUnits()) end
	return w
end
function Widget:RealisticHeight()
	local text = Plain(self._s.text)
	if text == "" then return 0 end
	local unit, width, lines = self:CharUnits(), self._s.w, 0
	for line in (text .. "\n"):gmatch("([^\n]*)\n") do
		local need = Utf8Length(line) * unit
		lines = lines + ((width and self._s.wrap ~= false) and math.max(1, math.ceil(need / width)) or 1)
	end
	return lines * (self:FontSize() + 2)
end
function Widget:SetFontObject(f)
	self._s.fontObject = type(f) == "string" and f or nil
	self._s.fontObj = type(f) == "table" and f or nil   -- UI-ECO UI-2: a font object made by CreateFont
end
function Widget:SetWordWrap(v) self._s.wrap = v and true or false end
-- #126: scroll frames and the history's message frame keep what the addon gave them
function Widget:SetVerticalScroll(v) self._s.scroll = v end
function Widget:GetVerticalScroll() return self._s.scroll or 0 end
function Widget:SetScrollChild(c) self._s.scrollChild = c; c._s.scrollParent = self end
function Widget:EnableMouseWheel(v) self._s.wheel = v and true or false end
function Widget:IsMouseWheelEnabled() return self._s.wheel == true end
function Widget:EnableMouse(v) self._s.mouse = v and true or false end
function Widget:IsMouseEnabled() return self._s.mouse == true end
function Widget:AddMessage(m) self._s.messages = self._s.messages or {}; table.insert(self._s.messages, m) end
function Widget:Clear() self._s.messages = {} end
function Widget:GetStringWidth()
	if REALISTIC_TEXT then return math.ceil(self:RealisticWidth()) end
	return math.min(#(self._s.text or "") * 6, 400)
end
function Widget:SetPoint(...) self._s.points = self._s.points or {}; table.insert(self._s.points, { ... }) end
function Widget:ClearAllPoints() self._s.points = nil end
-- the region covers another one (its parent without an argument)
function Widget:SetAllPoints(rel)
	self._s.points = nil
	rel = type(rel) == "table" and rel or nil
	self:SetPoint("TOPLEFT", rel or self.parent, "TOPLEFT", 0, 0)
	self:SetPoint("BOTTOMRIGHT", rel or self.parent, "BOTTOMRIGHT", 0, 0)
end
function Widget:GetUnboundedStringWidth() return self:GetStringWidth() end
-- a text of one line that is wider than its region ends with dots
function Widget:IsTruncated()
	local room = ANCHORED_SIZE(self, "w") or self._s.w or 0   -- a width of 0 is "as wide as the words"
	return self._s.wrap == false and room > 0 and room < self:GetStringWidth()
end
function Widget:SetJustifyH(v) self._s.justifyH = v end
function Widget:SetJustifyV(v) self._s.justifyV = v end
function Widget:SetTextInsets(l, r) self._s.insets = { l, r } end
function Widget:SetMultiLine(v) self._s.multi = v end
function Widget:SetTexCoord(...) self._s.texCoord = { ... } end
function Widget:SetDrawLayer(layer, sub) self._s.layer, self._s.sub = layer, sub end
-- come il client: sempre (punto, frame relativo, punto relativo, x, y), qualunque forma abbia avuto SetPoint
function Widget:GetPoint()
	local p = self._s.points and self._s.points[#self._s.points]
	if not p then return "CENTER", UIParent, "CENTER", 0, 0 end
	if type(p[2]) == "table" then return p[1], p[2], p[3] or p[1], p[4] or 0, p[5] or 0 end
	return p[1], self.parent or UIParent, p[1], p[2] or 0, p[3] or 0
end
-- UI-5: a frame that takes the keyboard and lets a key go on or not (a Dialog's Esc): the tests read _s.propagate.
-- #379: the client protects SetPropagateKeyboardInput in combat: a call made then changes nothing and is counted
PROPAGATE_CALLS, PROPAGATE_BLOCKED = 0, 0
KEYBOARD_CALLS = 0   -- EnableKeyboard may be protected too: the tests count every call
function Widget:EnableKeyboard(v) KEYBOARD_CALLS = KEYBOARD_CALLS + 1; self._s.keyboard = v end
function Widget:SetPropagateKeyboardInput(v)
	PROPAGATE_CALLS = PROPAGATE_CALLS + 1
	if P.combat then PROPAGATE_BLOCKED = PROPAGATE_BLOCKED + 1 return end
	self._s.propagate = v
end
function Widget:SetScript(k, fn) self.scripts[k] = fn end
function Widget:GetScript(k) return self.scripts[k] end
function Widget:HookScript(k, fn) local old = self.scripts[k]; self.scripts[k] = function(...) if old then old(...) end fn(...) end end
-- UI-ECO UI-2: SetFont on a FontString answers true or false like the client (the dump documents a result there); a path in
-- FONT_FAIL does not load: the font stays as it was and a FontString answers false. A font object ("Font", from CreateFont)
-- answers nothing (the dump documents no result) unless a test sets FONT_OBJECT_ANSWERS.
FONT_FAIL = {}
FONT_OBJECT_ANSWERS = false
function Widget:SetFont(path, size, flags)
	local loads = not FONT_FAIL[path]
	if loads then self._s.font = { path, size, flags } end
	if self.kind == "Font" and not FONT_OBJECT_ANSWERS then return nil end
	return loads
end
function Widget:GetFont() local f = self._s.font or { "Fonts/FRIZQT__.TTF", 12, "" }; return f[1], f[2], f[3] end
function Widget:SetEnabled(v) self._s.enabled = v end
function Widget:IsEnabled() return self._s.enabled ~= false end
function Widget:Enable() self._s.enabled = true end
function Widget:Disable() self._s.enabled = false end
function Widget:SetChecked(v) self._s.checked = v end
function Widget:GetChecked() return self._s.checked end
function Widget:SetValue(v) self._s.value = v end
function Widget:GetValue() return self._s.value end
-- one edit box has the keyboard at a time, and each one hears when it takes it and when it loses it
local focus
function Widget:SetFocus()
	if focus == self and self._s.focused then return end
	if focus and focus ~= self then focus:ClearFocus() end
	focus, self._s.focused = self, true
	if self.scripts.OnEditFocusGained then self.scripts.OnEditFocusGained(self) end
end
function Widget:ClearFocus()
	if not self._s.focused then return end
	self._s.focused = false
	if focus == self then focus = nil end
	if self.scripts.OnEditFocusLost then self.scripts.OnEditFocusLost(self) end
end
function Widget:HasFocus() return self._s.focused == true end
function Widget:GetParent() return self.parent end
function Widget:CreateFontString(_, _, template)
	local f = CreateWidget("FontString", self)
	f._s.fontObject = template
	return f
end
function Widget:CreateTexture(_, layer, _, sub)
	local t = CreateWidget("Texture", self)
	t._s.layer, t._s.sub = layer, sub
	return t
end
-- UI-ECO UI-2: what the theme sets on a region is kept, so a test can read the colour a theme gave it
function Widget:SetVertexColor(r, g, b, a) self._s.vertex = { r, g, b, a or 1 } end
function Widget:SetDesaturated(d) self._s.desaturated = d and true or nil end
function Widget:IsDesaturated() return self._s.desaturated == true end
function Widget:GetVertexColor() local c = self._s.vertex or { 1, 1, 1, 1 }; return c[1], c[2], c[3], c[4] end
function Widget:SetColorTexture(r, g, b, a) self._s.colorTex = { r, g, b, a or 1 } end
function Widget:SetTextColor(r, g, b, a) self._s.textColor = { r, g, b, a or 1 } end
function Widget:GetTextColor() local c = self._s.textColor or { 1, 1, 1, 1 }; return c[1], c[2], c[3], c[4] end
function Widget:SetShadowColor(r, g, b, a) self._s.shadowColor = { r, g, b, a or 1 } end
function Widget:SetShadowOffset(x, y) self._s.shadowOffset = { x, y } end
function Widget:SetGradient(orientation, from, to) self._s.gradient = { orientation, from, to } end
function Widget:SetBlendMode(m) self._s.blend = m end
function Widget:GetBlendMode() return self._s.blend or "BLEND" end
function Widget:SetTexture(path) self._s.texture = path end
function Widget:SetTextureSliceMargins(l, t, r, b) self._s.slice = { l, t, r, b } end
function Widget:SetTextureSliceMode(m) self._s.sliceMode = m end
function Widget:SetSnapToPixelGrid(v) self._s.snap = v end
function Widget:SetTexelSnappingBias(v) self._s.bias = v end
function Widget:SetRotation(r) self._s.rotation = r end
function Widget:GetRotation() return self._s.rotation or 0 end
function Widget:GetFontObject() return self._s.fontObj or self._s.fontObject end
-- UI-ECO UI-3: the regions (textures, texts) and the child frames of a frame, and its type, as the client gives them
local REGION_KINDS = { FontString = true, Texture = true, MaskTexture = true, Line = true }
function Widget:GetObjectType() return self.kind end
function Widget:GetRegions()
	local out = {}
	for _, c in ipairs(self.children or {}) do if REGION_KINDS[c.kind] then table.insert(out, c) end end
	return unpack(out)
end
function Widget:GetChildren()
	local out = {}
	for _, c in ipairs(self.children or {}) do if not REGION_KINDS[c.kind] then table.insert(out, c) end end
	return unpack(out)
end
-- Animations (UI-ECO UI-2): a group and its animations record what Motion sets; PLAYING_GROUPS lists the running groups and
-- FINISH_ANIMATIONS() ends them like the client does (OnFinished), so a test sees the end state.
PLAYING_GROUPS = {}
local function NewAnimation(kind)
	local a = CreateWidget("Animation", nil)
	a._s.animKind = kind
	function a:SetDuration(d) self._s.duration = d end
	function a:GetDuration() return self._s.duration end
	function a:SetSmoothing(m) self._s.smoothing = m end
	function a:GetSmoothing() return self._s.smoothing end
	function a:SetFromAlpha(v) self._s.fromAlpha = v end
	function a:SetToAlpha(v) self._s.toAlpha = v end
	function a:SetOffset(x, y) self._s.offset = { x, y } end
	function a:SetRadians(v) self._s.radians = v end
	function a:SetScaleFrom(x, y) self._s.scaleFrom = { x, y } end
	function a:SetScaleTo(x, y) self._s.scaleTo = { x, y } end
	function a:SetOrigin(...) self._s.origin = { ... } end
	function a:SetOrder(v) self._s.order = v end
	return a
end
function Widget:CreateAnimationGroup()
	local g = CreateWidget("AnimationGroup", nil)
	g.owner = self
	g.animations = {}
	function g:CreateAnimation(kind)
		local a = NewAnimation(kind)
		table.insert(self.animations, a)
		return a
	end
	function g:SetLooping(v) self._s.looping = v end
	function g:Play() self._s.playing = true; PLAYING_GROUPS[self] = true end
	function g:Stop() self._s.playing = false; PLAYING_GROUPS[self] = nil end
	function g:IsPlaying() return self._s.playing == true end
	return g
end
function FINISH_ANIMATIONS()
	local running = {}
	for g in pairs(PLAYING_GROUPS) do table.insert(running, g) end
	for _, g in ipairs(running) do
		g._s.playing = false
		PLAYING_GROUPS[g] = nil
		if g.scripts.OnFinished then g.scripts.OnFinished(g) end
	end
	return #running
end
function Widget:StartMoving() self._s.moving = true end
function Widget:StopMovingOrSizing() self._s.moving = false end
function Widget:RegisterEvent(e)
	if not VALID_EVENTS[e] then error("Attempt to register unknown event \"" .. tostring(e) .. "\"") end
	self.events[e] = true
	return true
end
function Widget:RegisterUnitEvent(e) return self:RegisterEvent(e) end
function Widget:UnregisterEvent(e) self.events[e] = nil end
function Widget:UnregisterAllEvents() self.events = {} end
-- simula il clic del giocatore su un pulsante
function Widget:Click() if self.scripts.OnClick then self.scripts.OnClick(self, "LeftButton") end end
-- digita e conferma in una casella di testo
-- the player clicks the box, types and presses Enter
function Widget:TypeEnter(text) if self.kind == "EditBox" then self:SetFocus() end self._s.text = text; if self.scripts.OnEnterPressed then self.scripts.OnEnterPressed(self) end end

-- Livelli e strati (#181): Raise() porta il widget sopra gli altri; RAISES conta i rialzi in ordine
RAISES = 0
function Widget:SetFrameStrata(v) self._s.strata = v end
function Widget:GetFrameStrata() return self._s.strata or "MEDIUM" end
function Widget:SetFrameLevel(v) self._s.level = v end
-- as in the client: a level over its parent, unless one was set
function Widget:GetFrameLevel() return self._s.level or (self.parent and self.parent:GetFrameLevel() + 1 or 0) end
function Widget:SetToplevel(v) self._s.toplevel = v end
function Widget:IsToplevel() return self._s.toplevel == true end
function Widget:Raise() RAISES = RAISES + 1; self._s.raised = RAISES end
-- the scale of the widget and of the frames around it, as in the client
function Widget:GetEffectiveScale()
	local k, w = 1, self
	while w do k = k * ((w._s and w._s.scale) or 1); w = w.parent end
	return k
end
-- #182: the window scale is recorded, not applied to the geometry
function Widget:SetScale(v) self._s.scale = v end
function Widget:GetScale() return self._s.scale or 1 end
-- The geometry of the client (UI-AC2): every anchor of a region fixes one of its edges or its centre; two opposite ones give
-- the size, one alone the place, with the size set (a text without one has the size of its words). A region that nothing
-- places answers nil, like a frame not laid out yet. UIParent is 1024x768.
SCREEN_W, SCREEN_H = 1024, 768
local function PointXY(l, b, r, t, point)
	local x = (point:find("LEFT") and l) or (point:find("RIGHT") and r) or (l + r) / 2
	local y = (point:find("BOTTOM") and b) or (point:find("TOP") and t) or (b + t) / 2
	return x, y
end
RectOf = nil
-- the edges the anchors of `w` fix: left, right, centre x, bottom, top, centre y (nil: not fixed)
local function Edges(w, memo)
	local e = {}
	for _, p in ipairs(w._s.points or {}) do
		local point, rel, relPoint, x, y = p[1], nil, nil, 0, 0
		if type(p[2]) == "table" then rel, relPoint, x, y = p[2], p[3] or point, p[4] or 0, p[5] or 0
		else x, y = p[2] or 0, p[3] or 0 end
		local rl, rb, rr, rt = RectOf(rel or w.parent or UIParent, memo)
		if rl then
			local ax, ay = PointXY(rl, rb, rr, rt, relPoint or point)
			ax, ay = ax + x, ay + y
			if point:find("LEFT") then e.l = ax elseif point:find("RIGHT") then e.r = ax else e.cx = ax end
			if point:find("BOTTOM") then e.b = ay elseif point:find("TOP") then e.t = ay else e.cy = ay end
		end
	end
	return e
end
RectOf = function(w, memo)
	if w == UIParent then return 0, 0, SCREEN_W, SCREEN_H end
	memo = memo or {}
	local known = memo[w]
	if known then return known[1], known[2], known[3], known[4] end
	memo[w] = {}   -- a region anchored to itself through others has no place
	local s = w._s
	if s.scrollParent then
		local l, _, _, t = RectOf(s.scrollParent, memo)
		if not l then return nil end
		t = t + (s.scrollParent._s.scroll or 0)
		memo[w] = { l, t - (s.h or 20), l + (s.w or 100), t }
		return l, t - (s.h or 20), l + (s.w or 100), t
	end
	if not s.points then return nil end
	local e = Edges(w, memo)
	local text = w.kind == "FontString"
	local width = (e.l and e.r and e.r - e.l) or (s.w and s.w > 0 and s.w) or (text and w:GetStringWidth())
	local height = (e.b and e.t and e.t - e.b) or s.h or (text and w:GetStringHeight())
	if not width or not height then return nil end
	local l = e.l or (e.r and e.r - width) or (e.cx and e.cx - width / 2)
	local b = e.b or (e.t and e.t - height) or (e.cy and e.cy - height / 2)
	if not l or not b then return nil end
	memo[w] = { l, b, l + width, b + height }
	return l, b, l + width, b + height
end
function ANCHORED_SIZE(w, which)
	local points = w._s.points
	if not points or #points < 2 then return nil end
	local e = Edges(w, { [w] = {} })
	if which == "w" then return e.l and e.r and e.r - e.l or nil end
	return e.b and e.t and e.t - e.b or nil
end
function Widget:GetRect() local l, b, r, t = RectOf(self); if l then return l, b, r - l, t - b end end
function Widget:GetLeft() local l = RectOf(self); return l end
function Widget:GetBottom() local _, b = RectOf(self); return b end
function Widget:GetRight() local _, _, r = RectOf(self); return r end
function Widget:GetTop() local _, _, _, t = RectOf(self); return t end

function CreateWidget(kind, parent)
	local f = setmetatable({ _s = {}, kind = kind, parent = parent, scripts = {}, events = {}, shown = true, children = {} }, widgetMeta)
	if parent and rawget(parent, "children") then table.insert(parent.children, f) end
	return f
end
function CreateFrame(kind, name, parent)
	local f = CreateWidget(kind or "Frame", parent)
	f.name = name
	if name then _G[name] = f end
	table.insert(frames, f)
	return f
end
UIParent = CreateWidget("Frame")
UIParent._s.w, UIParent._s.h = 1024, 768
-- UI-ECO UI-2: font objects, the physical screen, the class colours and the game's fonts
function CreateFont(name)
	local f = CreateWidget("Font", nil)
	f.name = name
	if name then _G[name] = f end
	return f
end
PHYSICAL_SCREEN = { 1024, 768 }
function GetPhysicalScreenSize() return PHYSICAL_SCREEN[1], PHYSICAL_SCREEN[2] end
-- the colours of the nine classes of the game (test data; the addon never writes them: it asks the client)
RAID_CLASS_COLORS = {
	WARRIOR = { r = 0.78, g = 0.61, b = 0.43 }, PALADIN = { r = 0.96, g = 0.55, b = 0.73 },
	HUNTER = { r = 0.67, g = 0.83, b = 0.45 }, ROGUE = { r = 1, g = 0.96, b = 0.41 },
	PRIEST = { r = 1, g = 1, b = 1 }, SHAMAN = { r = 0, g = 0.44, b = 0.87 },
	MAGE = { r = 0.25, g = 0.78, b = 0.92 }, WARLOCK = { r = 0.53, g = 0.53, b = 0.93 },
	DRUID = { r = 1, g = 0.49, b = 0.04 },
}
C_ClassColor = { GetClassColor = function(class) return RAID_CLASS_COLORS[class] end }
UNIT_NAME_FONT = "Fonts\\FRIZQT__.TTF"
-- tutti i widget creati, per i test (cerca per tipo e testo)
function FindWidgets(pred)
	local out = {}
	local function walk(w)
		for _, c in ipairs(w.children or {}) do
			if pred(c) then table.insert(out, c) end
			walk(c)
		end
	end
	for _, f in ipairs(frames) do if pred(f) then table.insert(out, f) end walk(f) end
	return out
end
-- UI-5: what a player sees under a window. The mock's IsShown is the frame's own flag, so a hidden row, dialog or toast still
-- has "shown" texts inside it: these walk only the frames that are shown, from the root down.
--   VISIBLE(root, pred) -> the visible descendants (a Texture, a FontString, a Button...) for which pred(widget) is true
--   VISIBLE_TEXTS(root) -> every non-empty text of a visible FontString, in creation order
--   VISIBLE_BUTTONS(root, label) -> the visible Buttons whose text is `label` (all of them without a label)
function VISIBLE(root, pred)
	local out = {}
	local function walk(w)
		for _, c in ipairs(w.children or {}) do
			if c:IsShown() then
				if pred(c) then table.insert(out, c) end
				walk(c)
			end
		end
	end
	if type(root) == "string" then root = _G[root] end
	if root then walk(root) end
	return out
end
function VISIBLE_TEXTS(root)
	local out = {}
	for _, w in ipairs(VISIBLE(root, function(x) return x.kind == "FontString" end)) do
		local t = w:GetText()
		if type(t) == "string" and t ~= "" then table.insert(out, t) end
	end
	return out
end
function VISIBLE_BUTTONS(root, label)
	return VISIBLE(root, function(x) return x.kind == "Button" and (label == nil or x:GetText() == label) end)
end
-- UI-AC2: what is wrong with the layout of what is on screen under `root`, as a list of words: a text or a control that goes out of the
-- root (or of the scroll frame it is in, sideways), two texts or two controls over each other, a text cut with dots that no
-- tooltip says whole (a button's words are never cut; the row of a table and a menu say theirs). `allow(w)` leaves out one that is so
-- on purpose. Needs REALISTIC_TEXT for widths that follow the words.
function LAYOUT(root, allow)
	if type(root) == "string" then root = _G[root] end
	local bad, texts, controls = {}, {}, {}
	local rl, rb, rr, rt = RectOf(root)
	rt = rt + (root.auTopExtra or 0)
	local CONTROL = { Button = true, CheckButton = true, EditBox = true }
	local function Name(w) return ("%s '%s'"):format(w.kind, tostring(w.kind == "FontString" and w:GetText() or (w.label and w.label:GetText()) or ""):sub(1, 40)) end
	local function walk(w, clip, tipped, control)
		for _, c in ipairs(w.children) do
			if c.shown and not (allow and allow(c)) then
				local inner, says, owner = clip, tipped or c.auTip ~= nil, control
				if c.kind == "FontString" or CONTROL[c.kind] then
					local l, b, r, t = RectOf(c)
					if c.kind == "FontString" and l then
						-- the words themselves, not the room they were given
						local wide = math.min(c:GetStringWidth(), r - l)
						if c._s.justifyH == "RIGHT" then l = r - wide elseif c._s.justifyH == "LEFT" then r = l + wide
						else local m = (l + r) / 2 l, r = m - wide / 2, m + wide / 2 end
						local tall = c:GetStringHeight()
						if not (c._s.points and #c._s.points > 2) and t - b > tall then
							if c._s.justifyV == "TOP" then b = t - tall end
						end
					end
					if l and (c.kind ~= "FontString" or (c:GetText() ~= "" and (c._s.alpha or 1) > 0)) then
						local x1, x2 = clip and clip[1] or rl, clip and clip[3] or rr
						if l < x1 - 0.5 or r > x2 + 0.5 then table.insert(bad, ("out of its side: %s [%d..%d] in [%d..%d]"):format(Name(c), l, r, x1, x2)) end
						if not clip and (b < rb - 0.5 or t > rt + 0.5) then table.insert(bad, ("out of its window: %s"):format(Name(c))) end
						if c.kind == "FontString" and c:IsTruncated() and not says then table.insert(bad, ("cut: %s (%d in %d)"):format(Name(c), c:GetStringWidth(), c:GetWidth())) end
						local e = { l = l, b = b, r = r, t = t, w = c, clip = clip, control = control }
						if c.kind == "FontString" then table.insert(texts, e)
						elseif not (control and c.kind == "Button" and control.auNests) then table.insert(controls, e) end
					end
					if CONTROL[c.kind] then owner = c end
				elseif c.kind == "ScrollFrame" then
					inner = { RectOf(c) }
				end
				walk(c, inner, says, owner)
			end
		end
	end
	walk(root, nil, false, nil)
	local function Inside(a, b)   -- one is on the other: a cell of a row, a button of a row, the cross of a field
		local w = a.w
		while w do
			if w == b.w then return true end
			w = w.parent
		end
		return false
	end
	local function Compare(list)
		for i, a in ipairs(list) do
			for j = i + 1, #list do
				local b = list[j]
				if a.clip == b.clip and a.l + 0.5 < b.r and b.l + 0.5 < a.r and a.b + 0.5 < b.t and b.b + 0.5 < a.t and not Inside(a, b) and not Inside(b, a) then
					table.insert(bad, ("%s over %s"):format(Name(a.w), Name(b.w)))
				end
			end
		end
	end
	Compare(texts)
	Compare(controls)
	return bad
end
-- avanza gli OnUpdate dei widget visibili di dt secondi
function UPDATE(dt)
	for _, f in ipairs(frames) do
		if f.shown and f.scripts.OnUpdate then f.scripts.OnUpdate(f, dt) end
	end
end
function FIRE(event, ...)
	for _, f in ipairs(frames) do
		if f.events and f.events[event] and f.scripts.OnEvent then f.scripts.OnEvent(f, event, ...) end
	end
end
-- Schermata di caricamento (portale, nave, zeppelin, pietra del ritorno, uscita da un'istanza): la zona cambia e il
-- client manda PLAYER_ENTERING_WORLD e, di solito, ZONE_CHANGED_NEW_AREA. L'ordine reale in Forever non è provato
-- (#47, da G1): order = "world_first" (PEW poi ZONE), "zone_first" (ZONE poi PEW) o "world_only" (solo PEW).
function LOADING_SCREEN(zone, order, mapID)
	P.zone = zone
	if mapID ~= nil then P.mapID = mapID end
	order = order or "world_first"
	if order == "zone_first" then FIRE("ZONE_CHANGED_NEW_AREA") end
	FIRE("PLAYER_ENTERING_WORLD", false, false)
	if order == "world_first" then FIRE("ZONE_CHANGED_NEW_AREA") end
end
-- L'ordine degli eventi all'avvio del client: ADDON_LOADED di ogni addon, poi PLAYER_LOGIN, poi
-- PLAYER_ENTERING_WORLD (isLogin, isReload); /reload manda gli stessi, con isReload.
function ENTER_GAME(isLogin, isReload)
	FIRE("PLAYER_LOGIN")
	FIRE("PLAYER_ENTERING_WORLD", isLogin ~= false, isReload == true)
end
date = os.date
STANDARD_TEXT_FONT = "Fonts/FRIZQT__.TTF"
function IsInGuild() return P.guild or false end
SlashCmdList = {}
-- #174: the frames Esc closes (FrameXML's CloseSpecialWindows hides every one that is shown)
UISpecialFrames = {}
function PRESS_ESCAPE()
	local closed = false
	for _, name in ipairs(UISpecialFrames) do
		local f = _G[name]
		if f and f:IsShown() then f:Hide(); closed = true end
	end
	return closed
end
-- #379: a key press with `frame` on screen, as the client gives it: a shown frame with the keyboard hears it and keeps it
-- unless it was told to pass it on (the client's default keeps it). An Esc that reaches the game closes the frames of
-- UISpecialFrames. True: the key reached the game.
function PRESS_KEY(frame, key)
	if frame:IsShown() and frame._s.keyboard then
		if frame.scripts.OnKeyDown then frame.scripts.OnKeyDown(frame, key) end
		if frame._s.propagate ~= true then return false end
	end
	if key == "ESCAPE" then PRESS_ESCAPE() end
	return true
end

-- Profilo e sonda delle API (R0, #81 e #82). Ogni valore si cambia da un test; per provare un'API assente il test la
-- mette a nil. Titoli, nomi e coordinate sono "dati personali" finti: il test controlla che non escano mai.
MEMORY_KB = 6400
-- the client's clock counts microseconds; os.clock moves once in a millisecond on Windows, and AzerothLib-Jobs takes a
-- clock that says the same twice for one that stands: every reading is a little above the one before
local clockReads = 0
function debugprofilestop()
	clockReads = clockReads + 1
	return os.clock() * 1000 + clockReads * 1e-6
end
-- one frame of AzerothLib-Jobs alone, for the benches: its own OnUpdate, without the addon's other frames and without the
-- timers. Then the time moves on: what comes next is in another frame
function JOBS_FRAME()
	local f = LibStub("AzerothLib-Jobs-1.0").frame
	if f and f.shown then f.scripts.OnUpdate(f, 0.016) end
	now = now + 0.016
end
function UpdateAddOnMemoryUsage() end
function GetAddOnMemoryUsage(name) if name == "AzerothUnspoken" then return MEMORY_KB end return 0 end
Enum.WeatherType = { Clear = 0, Rain = 1, Snow = 2, Storm = 3 }
P.weather = { type = 0, intensity = 0 }
-- P.isDay = nil: il client dice giorno tra le 5 e le 21, come le soglie fisse dell'addon; un test lo fissa con true/false
P.isDay = nil
C_Weather = { GetCurrentWeather = function() return P.weather end }
C_DateAndTime = { IsDayTime = function()
	if P.isDay ~= nil then return P.isDay end
	return P.hour >= 5 and P.hour < 21
end }
-- Installed addons (#85, #101): ADDONS[name] = { meta = { [field] = value }, loaded, fail = reason, raise = message,
-- load = function, disabled = true: unticked in the AddOns list (ADR 0063) }. LoadAddOn runs load() and then ADDON_LOADED, like the client; LOAD_CALLS records every call
-- with the combat state. The base addon is installed and loaded.
ADDONS = { AzerothUnspoken = { meta = {}, loaded = true } }
ADDON_LIST = { "AzerothUnspoken" }
LOAD_CALLS = {}
function ADD_ADDON(name, def)
	def.meta = def.meta or {}
	if not ADDONS[name] then table.insert(ADDON_LIST, name) end
	ADDONS[name] = def
end
local function AddonName(i) if type(i) == "number" then return ADDON_LIST[i] end return i end
C_AddOns = {
	LoadAddOn = function(name)
		table.insert(LOAD_CALLS, { name = name, combat = P.combat == true })
		local a = ADDONS[AddonName(name)]
		if not a then return false, "MISSING" end
		if a.raise then error(a.raise) end
		if a.disabled then return false, "DISABLED" end
		if a.fail then return false, a.fail end
		if a.loaded then return true, nil end
		a.loaded = true
		if a.load then a.load() end
		FIRE("ADDON_LOADED", AddonName(name))
		return true, nil
	end,
	IsAddOnLoaded = function(name)
		local a = ADDONS[AddonName(name)]
		local loaded = a ~= nil and a.loaded == true
		return loaded, loaded
	end,
	DoesAddOnExist = function(name) return ADDONS[AddonName(name)] ~= nil end,
	-- ADR 0063 §7: the ticked state, as the dump gives it (character, demandLoaded); a test removes them to try without
	IsAddOnLoadable = function(name, character, demandLoaded)
		local a = ADDONS[AddonName(name)]
		if not a then return false, "MISSING" end
		if a.disabled or a.fail == "DISABLED" then return false, "DISABLED" end
		return true, nil
	end,
	GetAddOnEnableState = function(name, character)
		local a = ADDONS[AddonName(name)]
		if not a or a.disabled or a.fail == "DISABLED" then return 0 end
		return 2
	end,
	GetNumAddOns = function() return #ADDON_LIST end,
	GetAddOnInfo = function(i)
		local name = AddonName(i)
		if not ADDONS[name] then return nil end
		return name, ADDONS[name].meta.Title or name, "", true, nil, "INSECURE"
	end,
	GetAddOnMetadata = function(name, field)
		local a = ADDONS[AddonName(name)]
		return a and a.meta[field] or nil
	end,
}

-- The folders of the download, read from disk (Lua io): the .toc (metadata and files) and the files in order, with
-- (name, private table) as `...` like the client.
local function ReadFile(path)
	local f = assert(io.open(path, "rb"))
	local s = f:read("*a")
	f:close()
	return s
end
function READ_TOC(dir, name)
	local files, meta = {}, {}
	for line in (ReadFile(dir .. "/" .. name .. ".toc") .. "\n"):gmatch("([^\n]*)\n") do
		line = line:gsub("^[ \t]+", ""):gsub("[ \t\r]+$", "")
		local k, v = line:match("^## ([^:]+):[ \t]*(.-)$")
		if k then
			meta[k] = v
		elseif line ~= "" and line:sub(1, 1) ~= "#" then
			table.insert(files, (line:gsub("\\", "/")))
		end
	end
	return files, meta
end
function RUN_FOLDER(dir, name)
	local files = READ_TOC(dir, name)
	local ns = {}
	for _, f in ipairs(files) do
		local chunk = assert(loadstring(ReadFile(dir .. "/" .. f), "@" .. name .. "/" .. f))
		chunk(name, ns)
	end
end
-- installs the folders `names` (a list) found in `root`, LoadOnDemand as in their .toc; loaded = true runs them now
-- (a test that wants everything in memory, like a development install)
function INSTALL_PACKS(root, names, loaded)
	for _, name in ipairs(names) do
		local dir = root .. "/" .. name
		local _, meta = READ_TOC(dir, name)
		ADD_ADDON(name, { meta = meta, load = function() RUN_FOLDER(dir, name) end })
		if loaded then
			ADDONS[name].loaded = true
			RUN_FOLDER(dir, name)
		end
	end
end
function UnitPosition(u)
	if P.instance or u ~= "player" then return nil end
	return 1234.5, 987.25, 12, 1
end
function UnitOnTaxi() return P.onTaxi or false end
P.pois = { 5001, 5002, 5003 }
C_AreaPoiInfo = { GetAreaPOIForMap = function(map) return P.pois end }
QUESTS = {
	{ title = "Zone header", isHeader = true },
	{ title = "The Secret Of Mirabel", questID = 4711, isHeader = false, level = 12 },
}
-- QUEST_READY[id] = true: la missione è completa; QUEST_OBJECTIVES[id] = elenco di obiettivi (R3, #95)
QUEST_READY, QUEST_OBJECTIVES = {}, {}
C_QuestLog = {
	GetNumQuestLogEntries = function() return #QUESTS, 1 end,
	GetInfo = function(i) return QUESTS[i] end,
	GetQuestObjectives = function(id)
		return QUEST_OBJECTIVES[id] or { { text = "Find Mirabel", type = "object", finished = false, numFulfilled = 0, numRequired = 1 } }
	end,
	IsComplete = function(id) return QUEST_READY[id] == true end,
	-- N4 (#216): QUEST_GONE[id] = true: no longer in the log; QUEST_DONE[id] = true: flagged completed. The abandon
	-- dialog: SetAbandonQuest(id) picks the quest, AbandonQuest() confirms it (the client then fires QUEST_REMOVED)
	IsOnQuest = function(id) return QUEST_GONE[id] ~= true end,
	IsQuestFlaggedCompleted = function(id) return QUEST_DONE[id] == true end,
	SetAbandonQuest = function(id) ABANDON_QUEST = id end,
	GetAbandonQuest = function() return ABANDON_QUEST or 0 end,
	AbandonQuest = function() end,
}
QUEST_GONE, QUEST_DONE, ABANDON_QUEST = {}, {}, nil
-- FX-2 (#331): the quest the open quest dialogue shows (P.questShown); 0 when none, as in the client
function GetQuestID() return P.questShown or 0 end
-- posizione sulla mappa: P.pos = { x, y }; nelle istanze il client non la dà
C_Map.GetPlayerMapPosition = function(mapID, unit)
	if P.instance or not P.pos or unit ~= "player" then return nil end
	return { x = P.pos[1], y = P.pos[2] }
end
FACTIONS = { { factionID = 72, name = "Stormwind", reaction = 5, currentStanding = 1200 } }
C_Reputation = {
	GetNumFactions = function() return #FACTIONS end,
	GetFactionDataByIndex = function(i) return FACTIONS[i] end,
}
C_Secrets.HasSecretRestrictions = function() return false end
C_Secrets.ShouldAurasBeSecret = function() return false end
C_Secrets.ShouldCooldownsBeSecret = function() return false end
C_Secrets.ShouldUnitStatsBeSecret = function() return false end

-- Serializza una tabella in testo Lua, come il client fa con le SavedVariables alla chiusura o a /reload:
-- loadstring("return " .. SERIALIZE(t))() la riporta in vita in un runtime nuovo. Chiavi in ordine, cicli non ammessi.
function SERIALIZE(v)
	local t = type(v)
	if t == "string" then return string.format("%q", v) end
	if t == "number" or t == "boolean" or t == "nil" then return tostring(v) end
	if t ~= "table" then error("SERIALIZE: tipo non ammesso " .. t) end
	local keys = {}
	for k in pairs(v) do table.insert(keys, k) end
	table.sort(keys, function(a, b)
		if type(a) == type(b) and (type(a) == "number" or type(a) == "string") then return a < b end
		return type(a) < type(b)
	end)
	local out = {}
	for _, k in ipairs(keys) do
		table.insert(out, "[" .. SERIALIZE(k) .. "]=" .. SERIALIZE(v[k]))
	end
	return "{" .. table.concat(out, ",") .. "}"
end

-- (#191) A fake Total RP 3 with its public player model (Total RP 3 3.5.3, Core/Player.lua and Core/Enums.lua):
-- AddOn_TotalRP3.Player.GetCurrentUser and CreateFromUnit (also under `static`, as middleclass serves them), player
-- objects with the methods the adapter calls. It sets AddOn_TotalRP3 and clears the internal TRP3_API.
--   spec.status    the player's own roleplay status: 1 in character, 2 out of character, nil none
--   spec.first     the first name of the player's own profile
--   spec.last      #281: the last name of that profile (spec.noLastName: no GetLastName; spec.lastBroken: it raises)
--   spec.profiles  [characterID] = characteristics ({ RA, CL, PS, ... }) of the profiles Total RP 3 knows
--   spec.unitID    function(unit) -> characterID (default: name-realm of the mock unit)
--   spec.broken    CreateFromUnit raises, like an API that changed
--   spec.noStatus  the player object has neither GetRoleplayStatus nor IsInCharacter
-- Returns the fake's counters: reads (reads of profile data), created (player objects made).
function FAKE_TRP3(spec)
	spec = spec or {}
	local state = { reads = 0, created = 0 }
	local selfID = P.name .. "-" .. (P.realm or "TestRealm")
	local profiles = spec.profiles or {}
	local Player = {}
	Player.__index = Player
	local function Data(obj)
		if obj.own then return { FN = spec.first, LN = spec.last } end
		state.reads = state.reads + 1
		return profiles[obj.id]
	end
	function Player:GetCharacterID() return self.id end
	function Player:IsCurrentUser() return self.id == selfID end
	function Player:GetProfile() if self.own or profiles[self.id] then return {} end end
	function Player:GetCharacteristics() return Data(self) end
	function Player:GetCustomRace() local c = Data(self); return c and c.RA end
	function Player:GetCustomClass() local c = Data(self); return c and c.CL end
	function Player:GetFirstName() return spec.first end
	-- #281: the last name; `noLastName` = an older Total RP 3 without the method, `lastBroken` = a method that raises
	if not spec.noLastName then
		function Player:GetLastName()
			if spec.lastBroken then error("API changed") end
			return spec.last
		end
	end
	function Player:GetInfo(path)
		local c = Data(self)
		if path == "characteristics/PS" then return c and c.PS end
		if path == "character/RP" then return self.own and spec.status or nil end
		return "PRIVATE-DATA-" .. path
	end
	if not spec.noStatus then
		function Player:GetRoleplayStatus() return self:GetInfo("character/RP") end
		function Player:IsInCharacter() return self:GetInfo("character/RP") ~= 2 end
	end
	local user = setmetatable({ id = selfID, own = true }, Player)
	local function ID(unit)
		if spec.unitID then return spec.unitID(unit) end
		local name, realm = UnitFullName(unit)
		assert(type(name) == "string", "attempted to construct a Player object from an invalid unit")
		return name .. "-" .. (realm or GetNormalizedRealmName())
	end
	local static = {
		GetCurrentUser = function() return user end,
		CreateFromUnit = function(unit)
			if spec.broken then error("API changed") end
			local id = ID(unit)
			if id == selfID then return user end
			state.created = state.created + 1
			return setmetatable({ id = id }, Player)
		end,
	}
	AddOn_TotalRP3 = setmetatable({ Player = setmetatable({ static = static }, { __index = static }),
		Enums = { ROLEPLAY_STATUS = { IN_CHARACTER = 1, OUT_OF_CHARACTER = 2 } } }, {})
	TRP3_API = nil
	return state
end

-- piccolo framework per i test in Lua (Tests/Test*.lua)
T = { passed = 0, failed = 0, failures = {} }
function T.ok(cond, msg)
	if cond then
		T.passed = T.passed + 1
	else
		T.failed = T.failed + 1
		table.insert(T.failures, (T.current or "?") .. ": " .. tostring(msg or "condizione falsa"))
	end
end
function T.eq(actual, expected, msg)
	T.ok(actual == expected, (msg or "") .. " (atteso " .. tostring(expected) .. ", ottenuto " .. tostring(actual) .. ")")
end
function T.run(name, fn)
	T.current = name
	local ok, err = pcall(fn)
	if not ok then
		T.failed = T.failed + 1
		table.insert(T.failures, name .. ": errore " .. tostring(err))
	end
	T.current = nil
end
-- CODE-1: does what the player reads name its subject? The line is picked at random, and a line (or one of its variants) may
-- leave the name out: to look for the name in the one line that came out is a matter of luck. T.names plays the scene, checks the
-- line that came out against the variant picked, and then every other variant that could have come out there, said or as an emote, in both languages: the
-- ones with the placeholder must say the name, and there must be some.
--   T.names(NS, event, "{other}", "Grimtusk", function() ... end, what) -> the record of the line picked
function T.names(NS, event, token, name, scene, what)
	local E = NS.Engine
	local pick, rec, ctx = E.PickEntry, nil, nil
	E.PickEntry = function(self, ev, c, f, composite)
		local r = pick(self, ev, c, f, composite)
		if r and ev == event then rec, ctx = r, c end
		return r
	end
	local ok, err = pcall(scene)
	E.PickEntry = pick
	if not ok then error(err, 0) end
	T.ok(rec ~= nil, what .. ": a line of " .. event .. " was picked")
	if not rec then return nil end
	local shown
	for _, h in ipairs(NS.Narrator.history) do shown = shown or h.text:find(rec.text, 1, true) ~= nil end
	T.ok(shown, what .. ": the line picked is the one shown: " .. rec.text)
	local variants = E.byId[rec.id].text[NS:TextLang()]
	local picked = variants and variants[rec.variant]
	T.ok(picked == nil or not E.VariantText(picked):find(token, 1, true) or rec.text:find(name, 1, true) ~= nil, what .. ": the line picked says the name: " .. rec.text)
	for _, lang in ipairs({ "en", "it" }) do
		local n, wrong = 0, {}
		for _, r in ipairs(E:Eligible(E.byEvent[event], lang, ctx, nil, time())) do
			local p = E.Rule(r)
			for i, v in ipairs(p.text[lang] or {}) do
				local text = E.VariantText(v)
				if text:find(token, 1, true) then
					n = n + 1
					local out = E:Render(text, lang, ctx)
					if not (out and out:find(name, 1, true)) then table.insert(wrong, p.id .. "#" .. i .. ": " .. tostring(out)) end
				end
			end
		end
		T.ok(n > 0, ("%s: lines with %s could come out (%s)"):format(what, token, lang))
		T.ok(#wrong == 0, ("%s: %d of %d lines do not say the name (%s): %s"):format(what, #wrong, n, lang, tostring(wrong[1])))
	end
	return rec
end
function T.sentContains(text)
	for _, s in ipairs(SENT) do
		if s:find(text, 1, true) then return true end
	end
	return false
end

-- ADR 0059, the emote wheel: the cursor (screen pixels), the keys held, the emotes played, the sounds, the key bindings and a
-- few of the client's emote strings (ChatFrame: EMOTE<n>_TOKEN and its commands), numbered with a gap like the client's.
CURSOR = { 512, 384 }
function GetCursorPosition() return CURSOR[1], CURSOR[2] end
HELD = {}   -- [mouse button ("MiddleButton") or key ("F")] = true
function IsMouseButtonDown(button) return HELD[button] == true end
function IsKeyDown(key) return HELD[key] == true end
EMOTES_DONE = {}
C_ChatInfo.PerformEmote = function(token) table.insert(EMOTES_DONE, token); return true end
function DoEmote(token) table.insert(EMOTES_DONE, "DoEmote:" .. tostring(token)) end
SOUNDS_PLAYED = {}
SOUNDKIT = { U_CHAT_SCROLL_BUTTON = 1115, IG_MAINMENU_OPTION_CHECKBOX_ON = 856 }
function PlaySound(id, channel) table.insert(SOUNDS_PLAYED, id); return true end
BINDINGS = {}   -- [key] = action
BINDINGS_SAVED = 0
function GetBindingKey(action)
	local out = {}
	for k, a in pairs(BINDINGS) do if a == action then out[#out + 1] = k end end
	table.sort(out)
	return out[1], out[2]
end
function GetBindingAction(key) return BINDINGS[key] or "" end
function SetBinding(key, action)
	if P.combat then error("SetBinding in combat") end
	BINDINGS[key] = action
	return true
end
function GetCurrentBindingSet() return 2 end
function SaveBindings(set) BINDINGS_SAVED = BINDINGS_SAVED + 1; BINDINGS_SET = set end
for i, e in ipairs({ { "AGREE", "/agree" }, { "BOW", "/bow" }, { "BYE", "/bye", "/goodbye", "/farewell" }, { "CHEER", "/cheer" },
	{ "DANCE", "/dance" }, { "KISS", "/kiss" }, { "LAUGH", "/laugh", "/lol" }, { "MOO", "/moo" }, { "POINT", "/point" },
	{ "ROAR", "/roar" }, { "SALUTE", "/salute" }, { "THANK", "/thank", "/thanks", "/ty" }, { "TRAIN", "/train" },
	{ "WAVE", "/wave" }, { "FORTHEALLIANCE", "/forthealliance" } }) do
	local n = i < 10 and i or i + 30   -- a gap, as in the client's list
	_G["EMOTE" .. n .. "_TOKEN"] = e[1]
	for k = 2, #e do _G["EMOTE" .. n .. "_CMD" .. (k - 1)] = e[k] end
end
for _, e in ipairs({ "PLAYER_LEAVING_WORLD", "CINEMATIC_START", "LOADING_SCREEN_ENABLED", "PLAY_MOVIE" }) do VALID_EVENTS[e] = true end
