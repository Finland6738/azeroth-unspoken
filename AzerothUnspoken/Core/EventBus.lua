-- Azeroth Unspoken: bus degli eventi normalizzati (GDD §11.3)
-- Envelope: { type, timestamp, source, context = { ... }, fields = { [campo] = AVAILABLE|MISSING|RESTRICTED } }
local ADDON, NS = ...
local Compat, Diagnostics = NS.Compat, NS.Diagnostics
local EventBus = {}
NS.EventBus = EventBus

local MAX_RECENT = 25     -- eventi tenuti per la diagnostica
local MAX_QUEUE = 32      -- eventi pubblicati durante la consegna di un altro
local STALE = 5           -- secondi oltre i quali un evento in coda non serve più
local MAX_KEYS = 256      -- chiavi di deduplicazione tenute prima di una pulizia (issue #9)
local MAX_WINDOW = 60     -- finestre di deduplicazione più lunghe di così non sono supportate: serve alla pulizia

EventBus.SOURCE = { WOW = "WOW_API", USER = "USER", ADDON = "ADDON", SIMULATED = "SIMULATED" }
EventBus.subscribers = {}   -- [tipo o "*"] = { { owner, fn }, ... }
EventBus.recent = {}
EventBus.rawSeen = {}       -- [evento WoW] = quante volte è arrivato
EventBus.seen = {}          -- [tipo] = quante volte è stato pubblicato
EventBus.lastKey = {}       -- [tipo:chiave] = momento dell'ultima pubblicazione
EventBus.lastKeyCount = 0
-- FX-2 (#339): state streams. The types of one stream describe one state of the world (in combat or not, the zone, the
-- target): only a repeat of the state it is already in is a duplicate, and any change of state is published, so the
-- last state always wins. [type] = stream name.
EventBus.dedupState = {}
EventBus.lastState = {}     -- [stream] = { id = "type:key", t = time of its publication }
EventBus.stats = { published = 0, delivered = 0, deduplicated = 0, dropped = 0 }
-- secondi entro cui lo stesso tipo con la stessa chiave è un doppione (al massimo MAX_WINDOW)
EventBus.dedupWindow = { default = 1 }

local queue, dispatching = {}, false

function EventBus:Subscribe(eventType, owner, fn)
	self.subscribers[eventType] = self.subscribers[eventType] or {}
	table.insert(self.subscribers[eventType], { owner = owner, fn = fn })
end

function EventBus:Unsubscribe(eventType, owner)
	local list = self.subscribers[eventType]
	if not list then return end
	for i = #list, 1, -1 do
		if list[i].owner == owner then table.remove(list, i) end
	end
end

-- opts: source, key (deduplicazione), expect (campi attesi), fields (stati già noti)
function EventBus:NewEnvelope(eventType, context, opts)
	opts = opts or {}
	local env = {
		type = eventType,
		timestamp = GetTime(),
		source = opts.source or self.SOURCE.ADDON,
		context = {},
		fields = {},
	}
	for k, state in pairs(opts.fields or {}) do env.fields[k] = state end
	for k, v in pairs(context or {}) do
		if Compat.IsSecret(v) then
			env.fields[k] = Compat.RESTRICTED     -- il valore non entra nel contesto
		else
			env.context[k] = v
			env.fields[k] = env.fields[k] or Compat.AVAILABLE
		end
	end
	for _, k in ipairs(opts.expect or {}) do
		if env.context[k] == nil and not env.fields[k] then env.fields[k] = Compat.MISSING end
	end
	return env
end

-- Toglie le chiavi più vecchie della finestra più lunga: la tabella resta limitata in una sessione lunga (issue #9).
function EventBus:PruneKeys(now)
	local kept = 0
	for id, t in pairs(self.lastKey) do
		if now - t >= MAX_WINDOW then self.lastKey[id] = nil else kept = kept + 1 end
	end
	-- una raffica di chiavi tutte recenti: meglio perdere la deduplicazione che la memoria
	if kept > MAX_KEYS * 2 then
		self.lastKey, kept = {}, 0
	end
	self.lastKeyCount = kept
end

-- window: finestra di questa pubblicazione (prevale su quella del tipo)
-- FX-2 (#339): a duplicate is the same event (type and key: its identity) again within the window of its first
-- publication. A duplicate does not move the window, so a stream of repeats cannot swallow a later distinct event; in a
-- state stream (dedupState) any other state in between makes the next one new.
function EventBus:IsDuplicate(env, key, window)
	window = window or self.dedupWindow[env.type]
	if window == nil then window = key ~= nil and self.dedupWindow.default or 0 end
	local id = env.type .. ":" .. tostring(key or "")
	local stream = self.dedupState[env.type]
	if stream then
		local last = self.lastState[stream]
		if window > 0 and last and last.id == id and env.timestamp - last.t < window then return true end
		self.lastState[stream] = { id = id, t = env.timestamp }
		return false
	end
	if window <= 0 then return false end
	local last = self.lastKey[id]
	if last ~= nil and env.timestamp - last < window then return true end
	if last == nil then
		if self.lastKeyCount >= MAX_KEYS then self:PruneKeys(env.timestamp) end
		self.lastKeyCount = self.lastKeyCount + 1
	end
	self.lastKey[id] = env.timestamp
	return false
end

local function Deliver(self, env)
	local delivered = false
	for _, eventType in ipairs({ env.type, "*" }) do
		local list = self.subscribers[eventType]
		if list then
			local copy = {}
			for i, s in ipairs(list) do copy[i] = s end
			for _, s in ipairs(copy) do
				Diagnostics:Guard("event:" .. env.type .. ":" .. tostring(s.owner), s.fn, env)
				delivered = true
			end
		end
	end
	if delivered then self.stats.delivered = self.stats.delivered + 1 end
end

-- Pubblica un evento. Restituisce l'envelope, oppure nil se era un doppione.
-- opts: vedi NewEnvelope; window = finestra di deduplicazione di questa sola pubblicazione.
-- #395: a key that is a secret value (a cast id the client hides) is not used: no comparison or concatenation with it.
local function Drain(self, env)
	Deliver(self, env)
	while #queue > 0 do
		local nextEnv = table.remove(queue, 1)
		if GetTime() - nextEnv.timestamp <= STALE then
			Deliver(self, nextEnv)
		else
			self.stats.dropped = self.stats.dropped + 1
		end
	end
end

function EventBus:Publish(eventType, context, opts)
	local env = self:NewEnvelope(eventType, context, opts)
	local key = opts and opts.key
	if Compat.IsSecret(key) then key = nil end
	if self:IsDuplicate(env, key, opts and opts.window) then
		self.stats.deduplicated = self.stats.deduplicated + 1
		return nil
	end
	self.stats.published = self.stats.published + 1
	self.seen[eventType] = (self.seen[eventType] or 0) + 1
	table.insert(self.recent, env)
	while #self.recent > MAX_RECENT do table.remove(self.recent, 1) end

	-- un gestore che pubblica a sua volta mette in coda: niente ricorsioni a cascata
	if dispatching then
		if #queue >= MAX_QUEUE then
			table.remove(queue, 1)
			self.stats.dropped = self.stats.dropped + 1
		end
		table.insert(queue, env)
		return env
	end
	-- #395: an error while delivering never leaves the bus "dispatching" (every later event would only be queued)
	dispatching = true
	local ok, err = pcall(Drain, self, env)
	dispatching = false
	if not ok then
		for i = #queue, 1, -1 do queue[i] = nil end
		Diagnostics:Error("eventbus", err)
	end
	return env
end

-- gli ultimi n eventi, dal più recente
function EventBus:Recent(n)
	local out = {}
	for i = #self.recent, math.max(1, #self.recent - n + 1), -1 do table.insert(out, self.recent[i]) end
	return out
end

---------------------------------------------------------------------------
-- Sorgenti WoW: evento del client -> evento normalizzato
-- normalize(...) restituisce tipo, contesto, opzioni; oppure nil per ignorarlo
---------------------------------------------------------------------------
EventBus.sources = {}
EventBus.sourceOrder = {}

-- FX-2 (#444): one source per client event. A second one for an event that already has a source is refused with a
-- diagnostic (a pack cannot switch off a core source by replacing it); the same definition again is a no-op. A source
-- that is wanted again after RemoveSource is added anew. Returns true when the source is in place.
function EventBus:AddSource(wowEvent, def)
	local old = self.sources[wowEvent]
	if old == def then return true end
	if old then
		Diagnostics:Error("source:" .. tostring(wowEvent), "AddSource: the event already has a source; the second one is refused")
		return false
	end
	table.insert(self.sourceOrder, wowEvent)
	self.sources[wowEvent] = def
	-- sorgente aggiunta dopo l'avvio
	if self.frame then Compat:RegisterEvent(self.frame, wowEvent, def.unit) end
	return true
end

-- A source that is only wanted while an option is on (nameplates and mouseover for proximity, #113): it stops being
-- registered, so the client does not even call the addon.
function EventBus:RemoveSource(wowEvent)
	if not self.sources[wowEvent] then return end
	self.sources[wowEvent] = nil
	for i, e in ipairs(self.sourceOrder) do
		if e == wowEvent then table.remove(self.sourceOrder, i) break end
	end
	if self.frame and self.frame.UnregisterEvent then pcall(self.frame.UnregisterEvent, self.frame, wowEvent) end
	-- an event that is off on purpose is not a missing one: drop its capability line from the diagnostics
	local id = "event:" .. wowEvent
	Compat.caps[id] = nil
	for i, c in ipairs(Compat.capOrder) do
		if c == id then table.remove(Compat.capOrder, i) break end
	end
end

function EventBus:OnGameEvent(wowEvent, ...)
	local def = self.sources[wowEvent]
	if not def then return end
	self.rawSeen[wowEvent] = (self.rawSeen[wowEvent] or 0) + 1
	local ok, eventType, context, opts = Diagnostics:Guard("source:" .. wowEvent, def.normalize, ...)
	if not ok or not eventType then return end
	opts = opts or {}
	opts.source = self.SOURCE.WOW
	-- #395: the publication is protected too (a value the client hides must not cost the next events)
	Diagnostics:Guard("publish:" .. wowEvent, self.Publish, self, eventType, context, opts)
end

function EventBus:Start()
	if self.frame then return end
	self.frame = CreateFrame("Frame")
	self.frame:SetScript("OnEvent", function(_, wowEvent, ...) EventBus:OnGameEvent(wowEvent, ...) end)
	for _, wowEvent in ipairs(self.sourceOrder) do
		Compat:RegisterEvent(self.frame, wowEvent, self.sources[wowEvent].unit)
	end
end

local function Zone()
	local state, zone = Compat.Query("GetRealZoneText")
	if zone == "" then zone = nil end
	local _, subzone = Compat.Query("GetSubZoneText")
	if subzone == "" then subzone = nil end
	-- uiMapID: la chiave stabile del luogo per la memoria (S6c, issue #31); nil se il client non lo dà
	local _, mapID = Compat.Query("C_Map.GetBestMapForUnit", "player")
	if type(mapID) ~= "number" then mapID = nil end
	return zone, subzone, state, mapID
end

local function DeadOrGhost()
	return Compat.SafeCall("UnitIsDeadOrGhost", "player") and true or false
end

EventBus.dedupWindow.ZONE_ENTER = 3
-- FX-2 (#339): the state streams of the core (see dedupState)
EventBus.dedupState.COMBAT_START, EventBus.dedupState.COMBAT_END = "combat", "combat"
EventBus.dedupState.PLAYER_DEATH, EventBus.dedupState.PLAYER_REVIVE = "life", "life"
EventBus.dedupState.ZONE_ENTER = "zone"
EventBus.dedupState.TARGET_CHANGED = "target"
EventBus.dedupState.HEALTH_CHANGED = "health"
EventBus.dedupWindow.PLAYER_REVIVE = 2
EventBus.dedupWindow.TARGET_CHANGED = 0.2
-- il castGUID è diverso a ogni lancio: per SPELL_SENT una chiave unica non deduplicherebbe nulla (issue #9).
-- SPELL_CAST la tiene, per i doppioni dello stesso lancio: la pulizia di PruneKeys ne limita il numero
EventBus.dedupWindow.SPELL_SENT = 0

EventBus:AddSource("PLAYER_ENTERING_WORLD", { normalize = function(isLogin, isReload)
	local zone, subzone, state, mapID = Zone()
	return "WORLD_ENTER", { zone = zone, subzone = subzone, mapID = mapID, isLogin = isLogin, isReload = isReload,
		deadOrGhost = DeadOrGhost() }, { expect = { "zone" }, fields = { zone = state ~= "AVAILABLE" and state or nil } }
end })

EventBus:AddSource("ZONE_CHANGED_NEW_AREA", { normalize = function()
	local zone, subzone, state, mapID = Zone()
	return "ZONE_ENTER", { zone = zone, subzone = subzone, mapID = mapID },
		{ key = zone, expect = { "zone" }, fields = { zone = state ~= "AVAILABLE" and state or nil } }
end })

EventBus:AddSource("PLAYER_REGEN_DISABLED", { normalize = function()
	return "COMBAT_START", nil, { key = "start" }
end })

EventBus:AddSource("PLAYER_REGEN_ENABLED", { normalize = function()
	return "COMBAT_END", { deadOrGhost = DeadOrGhost() }, { key = "end" }
end })

EventBus:AddSource("UNIT_HEALTH", { unit = "player", normalize = function(unit)
	if unit ~= "player" then return nil end
	local s1, hp = Compat.Query("UnitHealth", "player")
	local s2, hpMax = Compat.Query("UnitHealthMax", "player")
	if s1 ~= "AVAILABLE" or s2 ~= "AVAILABLE" or not hp or not hpMax or hpMax <= 0 then
		-- salute segreta: nessuno la usa, basta un segnale ogni tanto (resta visibile in /au debug), non uno per ogni variazione
		return "HEALTH_CHANGED", { unit = unit }, { key = "secret", window = 30, fields = { hp = Compat.RESTRICTED } }
	end
	local ratio = hp / hpMax
	-- a scatti del 5%: le variazioni minime non generano eventi nuovi
	return "HEALTH_CHANGED", { unit = unit, hp = ratio, deadOrGhost = DeadOrGhost() }, { key = math.floor(ratio * 20) }
end })

EventBus:AddSource("PLAYER_DEAD", { normalize = function()
	return "PLAYER_DEATH", nil, { key = "dead" }
end })

local function Revive()
	local dead = DeadOrGhost()
	return "PLAYER_REVIVE", { deadOrGhost = dead }, { key = tostring(dead) }
end
EventBus:AddSource("PLAYER_ALIVE", { normalize = Revive })
EventBus:AddSource("PLAYER_UNGHOST", { normalize = Revive })

EventBus:AddSource("PLAYER_LEVEL_UP", { normalize = function(level)
	return "LEVEL_UP", { level = level }, { key = level, expect = { "level" } }
end })

EventBus:AddSource("PLAYER_TARGET_CHANGED", { normalize = function()
	local exists = Compat.SafeCall("UnitExists", "target") and true or false
	local fields = {}
	-- FX-2 (#339): the key is who the target is (its GUID, only in memory, never in the context): dropping a target and
	-- taking it again, or tabbing from one to another, are new states, not duplicates
	local key = "none"
	if exists and Compat:IsUnitIdentitySecret("target") then
		fields.identity, key = Compat.RESTRICTED, "secret"
	elseif exists then
		local guid = Compat.SafeCall("UnitGUID", "target")
		key = type(guid) == "string" and not Compat.IsSecret(guid) and guid or "target"
	end
	return "TARGET_CHANGED", { hasTarget = exists }, { key = key, fields = fields }
end })

EventBus:AddSource("UNIT_SPELLCAST_SENT", { unit = "player", normalize = function(unit, target, castGUID, spellID)
	if unit ~= "player" then return nil end
	-- #395: every raw argument is read through Compat.Readable before a comparison (a secret becomes nil)
	target, castGUID, spellID = Compat.Readable(target), Compat.Readable(castGUID), Compat.Readable(spellID)
	if target == "" then target = nil end
	return "SPELL_SENT", { castGUID = castGUID, target = target, spellID = spellID }, { key = castGUID }
end })

-- only a profession craft is published: the client says it while the cast runs, not when it ends. A client that does
-- not say (no event, no UnitCastingInfo, a secret value) publishes nothing, and the cast is read by its name as before
EventBus:AddSource("UNIT_SPELLCAST_START", { unit = "player", normalize = function(unit, castGUID)
	if unit ~= "player" then return nil end
	castGUID = Compat.Readable(castGUID)
	if not castGUID or Compat:IsCraftCast(castGUID) ~= true then return nil end
	return "CRAFT_START", { castGUID = castGUID }, { key = castGUID }
end })

EventBus:AddSource("UNIT_SPELLCAST_SUCCEEDED", { unit = "player", normalize = function(unit, castGUID, spellID)
	if unit ~= "player" then return nil end
	castGUID, spellID = Compat.Readable(castGUID), Compat.Readable(spellID)
	return "SPELL_CAST", { castGUID = castGUID, spellID = spellID, spell = Compat:GetSpellName(spellID) },
		{ key = castGUID, expect = { "spell" } }
end })

-- Un'azione protetta chiamata senza il gesto del giocatore non solleva un errore Lua: nel client non ha effetto e arrivano
-- questi eventi (isTainted, function: nel dump, e nel client di solito il nome dell'addon). Il Chat Gateway li usa per
-- accorgersi di un invio bloccato in silenzio (#55). Il contesto ha solo il nome della funzione e se è la nostra.
local function ActionBlocked(who, func)
	who, func = Compat.Readable(who), Compat.Readable(func)
	func = type(func) == "string" and func:sub(1, 64) or nil
	local ours = type(who) == "string" and who:find(ADDON, 1, true) ~= nil
	return "ACTION_BLOCKED", { func = func, ours = ours }, { window = 0 }
end
EventBus:AddSource("ADDON_ACTION_FORBIDDEN", { normalize = ActionBlocked })
EventBus:AddSource("ADDON_ACTION_BLOCKED", { normalize = ActionBlocked })

EventBus:AddSource("ADDON_RESTRICTION_STATE_CHANGED", { normalize = function(restrictionType, state)
	return "RESTRICTION_CHANGED", { restrictionType = restrictionType, state = state }
end })
