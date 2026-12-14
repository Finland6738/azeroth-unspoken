-- Azeroth Unspoken: Living Memory, la memoria selettiva del personaggio (GDD §7.4, §11.5, ADR 0017).
-- Tre livelli:
--   - episodico della sessione: i momenti significativi di questa sessione di gioco (solo in memoria);
--   - personale persistente: ricordi, luoghi visitati e conteggi, salvati per personaggio in
--     AzerothUnspokenCharacterDB.memories (compattati oltre 500 ricordi ordinari, con ricordi permanenti);
--   - flag narrativi: segni con nome ("first_death") che scene, archi (S9) e frasi possono leggere.
-- Si ricordano solo momenti significativi: prima visita a una zona, ritorno dopo un po', visita finita male (morte,
-- fuga), morti, livelli e capitali. Mai ogni clic, mai testo di chat o di whisper, mai dati di altri giocatori.
-- Il richiamo è onesto: le condizioni delle frasi (firstVisit, repeatVisit, lastVisitBad, visitsMin,
-- daysSinceLastVisit, remembered) leggono ctx.memory, costruito solo da dati veri, e gli eventi di richiamo hanno una
-- guardia nel motore (Engine:SetEventGuard): senza un ricordo corrispondente non producono alcuna frase.
local ADDON, NS = ...
local Engine = NS.Engine

---@class AUMemoryEntry un ricordo persistente (GDD §7.4)
---@field id integer identificativo, unico per personaggio
---@field t number momento (epoch, secondi)
---@field zone? string zona, nel nome del client
---@field kind string first_visit | return | death | flight | level | story | ...
---@field importance integer 1-5; sotto PERSIST_MIN resta solo nella sessione
---@field tags string[] etichette brevi (minuscole ASCII)
---@field source "auto"|"user"|"addon" chi l'ha creato
---@field level? integer livello del personaggio in quel momento
---@field perm? boolean permanente: non si compatta mai
---@field pin? boolean the player made it permanent (/au journal pin, the journal): a system never takes the mark back (FX-3 #476)

---@class AUMemoryPlace un luogo visitato
---@field key string chiave stabile: "map:<uiMapID>" se il client lo dà, altrimenti il nome della zona (issue #31)
---@field name string nome della zona nel client, da mostrare (si aggiorna a ogni visita)
---@field mapID? integer uiMapID
---@field first number
---@field last number fine dell'ultima visita (aggiornata durante la visita)
---@field arrived number inizio della visita attuale o più recente
---@field visits integer
---@field deaths integer
---@field capital? boolean
---@field lastOutcome? "bad" esito della visita attuale
---@field badKind? string death | flight
---@field badId? integer id del ricordo che ha segnato la visita come finita male
---@field prev? { last?: number, bad?: boolean, badKind?: string } com'era finita la visita precedente

---@class AUMemoryFlag
---@field t number
---@field source string

---@class AUMemoryData dati salvati: AzerothUnspokenCharacterDB.memories
---@field version integer
---@field nextId integer
---@field entries AUMemoryEntry[]
---@field places table<string, AUMemoryPlace> per chiave stabile (AUMemoryPlace.key)
---@field flags table<string, AUMemoryFlag>
---@field stats { compacted?: integer }

---@class AUMemoryContext ctx.memory: solo ricordi veri
---@field zone? string nome della zona
---@field key? string chiave stabile del luogo
---@field firstVisit? boolean è la prima visita (registrata) a questa zona
---@field repeatVisit? boolean la zona era già stata visitata
---@field visits? integer visite alla zona, questa compresa
---@field lastVisitBad? boolean la visita precedente è finita male
---@field lastBadKind? string death | flight
---@field daysSinceLastVisit? number giorni dalla fine della visita precedente
---@field flags table<string, AUMemoryFlag> flag narrativi (sola lettura)
---@field session { deaths: integer, levels: integer, zones: integer } la sessione di gioco

---@class AULivingMemory
local LM = NS:RegisterModule("memory")
NS.LivingMemory = LM

LM.VERSION = 3                 -- forma dei dati in AzerothUnspokenCharacterDB.memories (2: luoghi per uiMapID, #31; 3: pin, #476)
LM.MAX_ORDINARY = 500          -- ricordi ordinari per personaggio (GDD §7.4)
LM.COMPACT_TO = 450            -- dopo una compattazione se ne tengono 450, così non si ripete a ogni ricordo
LM.MAX_PERMANENT = 200         -- limite ai permanenti, che non si compattano
LM.MAX_FLAGS = 1000            -- flag narrativi; oltre si dimenticano i più vecchi non scritti dall'utente
LM.MAX_PLACES = 300            -- luoghi tenuti; oltre si dimenticano i meno recenti
LM.MAX_SESSION = 60            -- momenti dell'episodico di sessione
LM.PERSIST_MIN = 2             -- importanza minima per salvare un ricordo
LM.VISIT_GAP = 600             -- secondi fuori da una zona oltre i quali un nuovo ingresso è una nuova visita
LM.RETURN_GAP = 86400          -- ritorno dopo almeno un giorno: ricordo salvato; prima resta nella sessione
LM.TICK = 300                  -- ogni quanti secondi si aggiorna la fine della visita in corso
LM.FLIGHT_HP = 0.35            -- uscire da una zona sotto questa salute (o in combattimento) è una fuga
LM.DEATH_GAP = 60              -- due morti nella stessa zona più vicine di così sono un solo ricordo
LM.RETURN_DELAY = 3            -- secondi dall'ingresso in zona al richiamo (come l'atmosfera di zona)
LM.PASS_MIN = 30               -- FX-3 (#333): a zone left sooner than this was only crossed, not visited
LM.LAND_SETTLE = 1             -- seconds between regaining control and reading UnitOnTaxi at the end of a flight
LM.MAX_TAGS, LM.TAG_LEN, LM.ZONE_LEN, LM.FLAG_LEN = 6, 24, 64, 32

---@type table<string, integer> tipo -> importanza predefinita (1-5)
LM.KINDS = { first_visit = 3, ["return"] = 2, death = 3, flight = 3, level = 2, story = 3 }
LM.SOURCES = { auto = true, user = true, addon = true }

---@type { [integer]: string }
LM.KIND_ORDER = { "first_visit", "return", "death", "flight", "level", "story" }

LM.readOnly = false            -- dati scritti da una versione più nuova: si leggono, non si cambiano
LM.session = nil
LM.current = nil               -- { zone, key, since }: la zona in cui si trova il personaggio
LM.visit = nil                 -- com'è la visita in corso (AUMemoryContext senza flag e sessione)
LM.recalls = {}                -- [evento] = fn(memory, ctx) -> boolean: il ricordo che lo giustifica
LM.flying = false              -- FX-3 (#333): on a taxi flight; the zones flown over are not visits

---------------------------------------------------------------------------
-- Utilità
---------------------------------------------------------------------------
local function Now()
	return (time and time()) or 0
end
LM.Now = Now

local function Clamp(v, lo, hi)
	return math.max(lo, math.min(hi, v))
end

-- taglia a n byte senza spezzare un carattere UTF-8
local function Clip(s, n)
	if type(s) ~= "string" then return nil end
	if #s <= n then return s end
	local cut = n
	while cut > 0 do
		local b = s:byte(cut + 1)
		if b and b >= 0x80 and b < 0xC0 then cut = cut - 1 else break end
	end
	return s:sub(1, cut)
end

local function CleanTags(list)
	local out, seen = {}, {}
	if type(list) ~= "table" then return out end
	for _, t in ipairs(list) do
		if type(t) == "string" and #t <= LM.TAG_LEN and t:match("^[a-z0-9_]+$") and not seen[t] and #out < LM.MAX_TAGS then
			seen[t] = true
			table.insert(out, t)
		end
	end
	return out
end

local function IsNumber(v)
	return type(v) == "number" and v == v and v ~= math.huge and v ~= -math.huge
end

local function PlayerLevel()
	local lvl = NS.Compat.SafeCall("UnitLevel", "player")
	return IsNumber(lvl) and math.floor(lvl) or nil
end

local function InCombat()
	return NS.Compat.SafeCall("UnitAffectingCombat", "player") == true
end

---@return number? ratio salute 0-1, nil se il client non la dà
local function HealthRatio()
	local hp, hpMax = NS.Compat.SafeCall("UnitHealth", "player"), NS.Compat.SafeCall("UnitHealthMax", "player")
	if IsNumber(hp) and IsNumber(hpMax) and hpMax > 0 then return hp / hpMax end
	return nil
end

local function IsCapital(zone, mapID)
	local entry = NS.Place and NS.Place:Lookup(mapID, zone)
	if entry and entry.capital then return true end
	return type(zone) == "string" and NS.zoneMoods ~= nil and NS.zoneMoods[NS.Lower(zone)] == "city"
end

---------------------------------------------------------------------------
-- Dati salvati: forma, pulizia, migrazioni
---------------------------------------------------------------------------
---@return AUMemoryData?
function LM:Data()
	local c = NS.cdb
	if not c then return nil end
	local m = c.memories
	if type(m) ~= "table" then
		m = {}
		c.memories = m
	end
	-- FX-3 (#411, ADR 0006): data written by a newer version is only read, never reshaped or normalised
	-- (a view for the readers: the missing parts are empty tables of the view, not of the saved data)
	if IsNumber(m.version) and m.version > self.VERSION then
		self.readOnly = true
		local function Part(k) return type(m[k]) == "table" and m[k] or {} end
		return { version = m.version, nextId = m.nextId, entries = Part("entries"), places = Part("places"),
			flags = Part("flags"), stats = Part("stats"), readOnlyView = true }
	end
	if type(m.entries) ~= "table" then m.entries = {} end
	if type(m.places) ~= "table" then m.places = {} end
	if type(m.flags) ~= "table" then m.flags = {} end
	if type(m.stats) ~= "table" then m.stats = {} end
	if not IsNumber(m.nextId) or m.nextId < 1 then m.nextId = 1 end
	if not IsNumber(m.version) then m.version = self.VERSION end
	return m
end

-- Migrazioni interne della forma dei dati: migrations[n] porta da n-1 a n. La 0 (assente) è il segnaposto vuoto che
-- lo schema 3 lasciava in `memories`; la 1 indicizzava i luoghi per nome della zona; la 2 (attuale) per chiave stabile.
---@type table<integer, fun(m: table)>
LM.migrations = {
	[1] = function(m)
		for _, k in ipairs({ "entries", "places", "flags", "stats" }) do
			if type(m[k]) ~= "table" then m[k] = {} end
		end
		if not IsNumber(m.nextId) then m.nextId = 1 end
	end,
	-- 2 (issue #31): i luoghi passano dal nome della zona a una chiave stabile. Un nome che i dati dei luoghi
	-- (Data/Places.lua) conoscono con un uiMapID VERIFICATO diventa subito "map:<id>"; gli altri restano col nome come
	-- chiave e passano all'uiMapID alla prossima visita, quando il client lo dà (EnterZone, adozione per nome).
	-- Due nomi che portano allo stesso numero si uniscono (visite e morti sommate, date estreme).
	[2] = function(m)
		local places = {}
		for name, p in pairs(type(m.places) == "table" and m.places or {}) do
			if type(name) == "string" and type(p) == "table" then
				local entry, how
				if NS.Place then entry, how = NS.Place:Lookup(nil, name) end
				local mapID = how == "name" and entry and entry.verified and entry.map or nil
				local key = mapID and ("map:" .. mapID) or name
				p.name, p.key, p.mapID = name, key, mapID
				local old = places[key]
				if old then
					old.visits = (tonumber(old.visits) or 1) + (tonumber(p.visits) or 1)
					old.deaths = (tonumber(old.deaths) or 0) + (tonumber(p.deaths) or 0)
					if (tonumber(p.first) or 0) < (tonumber(old.first) or 0) then old.first = p.first end
					if (tonumber(p.last) or 0) > (tonumber(old.last) or 0) then old.last, old.name = p.last, name end
				else
					places[key] = p
				end
			end
		end
		m.places = places
	end,
	-- 3 (FX-3, #476): `pin` tells the player's own permanent memories from those a system recorded as permanent
	-- (every system records them with source "addon"). A permanent memory of another source was pinned by the player.
	[3] = function(m)
		for _, e in pairs(type(m.entries) == "table" and m.entries or {}) do
			if type(e) == "table" and e.perm == true and e.source ~= "addon" then e.pin = true end
		end
	end,
}

local function CleanEntry(e)
	if type(e) ~= "table" or not IsNumber(e.id) or e.id < 1 or not IsNumber(e.t) then return nil end
	if type(e.kind) ~= "string" or e.kind == "" or #e.kind > 24 then return nil end
	-- si copiano solo i campi previsti: qualsiasi altro contenuto (testo di chat compreso) non resta
	return {
		id = math.floor(e.id), t = e.t, zone = Clip(e.zone, LM.ZONE_LEN), kind = e.kind,
		importance = IsNumber(e.importance) and Clamp(math.floor(e.importance), 1, 5) or 1,
		tags = CleanTags(e.tags), source = LM.SOURCES[e.source] and e.source or "auto",
		level = IsNumber(e.level) and math.floor(e.level) or nil, perm = e.perm == true or nil,
		pin = e.perm == true and e.pin == true or nil,
	}
end

local function CleanPlace(key, p)
	if type(key) ~= "string" or key == "" or type(p) ~= "table" then return nil end
	if not IsNumber(p.first) or not IsNumber(p.last) then return nil end
	local mapID = key:match("^map:(%d+)$")
	mapID = mapID and tonumber(mapID)
	-- con una chiave per nome il nome è la chiave; con un uiMapID il nome è l'ultima etichetta vista
	local name = key
	if mapID then name = type(p.name) == "string" and p.name ~= "" and p.name or nil end
	if not name then return nil end
	local out = {
		key = mapID and key or Clip(key, LM.ZONE_LEN), mapID = mapID,
		name = Clip(name, LM.ZONE_LEN), first = p.first, last = p.last,
		arrived = IsNumber(p.arrived) and p.arrived or p.first,
		visits = IsNumber(p.visits) and math.max(1, math.floor(p.visits)) or 1,
		deaths = IsNumber(p.deaths) and math.max(0, math.floor(p.deaths)) or 0,
		capital = p.capital == true or nil,
	}
	if p.lastOutcome == "bad" then
		out.lastOutcome = "bad"
		out.badKind = type(p.badKind) == "string" and Clip(p.badKind, 12) or "death"
		out.badId = IsNumber(p.badId) and math.floor(p.badId) or nil
	end
	if type(p.prev) == "table" then
		out.prev = { last = IsNumber(p.prev.last) and p.prev.last or nil, bad = p.prev.bad == true or nil,
			badKind = p.prev.bad == true and type(p.prev.badKind) == "string" and Clip(p.prev.badKind, 12) or nil }
	end
	return out
end

local function ValidFlagName(name)
	return type(name) == "string" and #name <= LM.FLAG_LEN and name:match("^[A-Za-z0-9_]+$") ~= nil
end

---Porta i dati alla versione corrente e scarta ciò che è malformato: la memoria non rompe mai l'addon.
---Dati scritti da una versione più nuova non si toccano (la memoria resta in sola lettura).
---@return integer dropped voci scartate
function LM:Sanitize()
	self.readOnly = false
	local m = self:Data()
	if not m then return 0 end
	local v = tonumber(m.version) or 0
	if m.readOnlyView or v > self.VERSION then
		self.readOnly = true
		NS.Diagnostics:Error("memory", ("memories.version %d > %d: sola lettura"):format(v, self.VERSION))
		return 0
	end
	for n = v + 1, self.VERSION do
		local step = self.migrations[n]
		if step and not NS.Diagnostics:Guard("memory:migrate:" .. n, step, m) then
			self.readOnly = true
			return 0
		end
		m.version = n
	end

	local dropped, entries, seen, maxId = 0, {}, {}, 0
	for _, e in pairs(m.entries) do
		local clean = CleanEntry(e)
		if clean and not seen[clean.id] then
			seen[clean.id] = true
			maxId = math.max(maxId, clean.id)
			table.insert(entries, clean)
		else
			dropped = dropped + 1
		end
	end
	table.sort(entries, function(a, b)
		if a.t ~= b.t then return a.t < b.t end
		return a.id < b.id
	end)
	m.entries = entries
	if m.nextId <= maxId then m.nextId = maxId + 1 end
	self:CapPermanent()

	local places = {}
	for key, p in pairs(m.places) do
		local clean = CleanPlace(key, p)
		if clean then places[clean.key] = clean else dropped = dropped + 1 end
	end
	-- FX-3 (#334): a place saved under its name while the same place is saved under its uiMapID (a visit during a
	-- loading screen, before this fix) is one place: the two records become the one with the uiMapID
	local byName = {}
	for key, p in pairs(places) do
		if p.mapID then
			local low = NS.Lower(p.name)
			if not byName[low] or key < byName[low] then byName[low] = key end
		end
	end
	local merged = {}
	for key, p in pairs(places) do
		local into = not p.mapID and byName[NS.Lower(key)]
		if into then table.insert(merged, key) end
	end
	table.sort(merged)
	for _, key in ipairs(merged) do
		local p, into = places[key], places[byName[NS.Lower(key)]]
		into.visits = into.visits + p.visits
		into.deaths = into.deaths + p.deaths
		if p.first < into.first then into.first = p.first end
		if p.last > into.last then
			into.last, into.arrived, into.lastOutcome, into.badKind, into.badId, into.prev =
				p.last, p.arrived, p.lastOutcome, p.badKind, p.badId, p.prev
		end
		into.capital = into.capital or p.capital
		places[key] = nil
	end
	m.places = places

	-- i nomi dei flag sono sempre in minuscolo (HasFlag e ClearFlag li abbassano): un nome con le maiuscole,
	-- scritto a mano nel file, si riporta al minuscolo, altrimenti non si raggiungerebbe mai
	local flags = {}
	for name, f in pairs(m.flags) do
		local low = ValidFlagName(name) and NS.Lower(name)
		local clean
		if low then
			if type(f) == "table" then
				clean = { t = IsNumber(f.t) and f.t or 0, source = self.SOURCES[f.source] and f.source or "auto" }
			elseif f == true then
				clean = { t = 0, source = "auto" }
			end
		end
		if clean and not (flags[low] and flags[low].t <= clean.t) then
			flags[low] = clean
		elseif not clean then
			dropped = dropped + 1
		end
	end
	m.flags = flags
	self:CapFlags()
	m.stats = { compacted = IsNumber(m.stats.compacted) and math.max(0, math.floor(m.stats.compacted)) or nil }
	self:CapPlaces()
	self:Compact()
	return dropped
end

---------------------------------------------------------------------------
-- Stato della sessione (l'episodico)
---------------------------------------------------------------------------
function LM:StartSession()
	self.session = { startedAt = Now(), entries = {}, deaths = 0, levels = 0, zones = 0, zoneSet = {}, seq = 0 }
	self.current, self.visit, self.flying = nil, nil, false
end

---@return boolean
function LM:Enabled()
	return NS.db ~= nil and NS.cdb ~= nil and self.session ~= nil and NS.db.modules.memory ~= false and not self.readOnly
end

---------------------------------------------------------------------------
-- Registrare un ricordo
---------------------------------------------------------------------------
---Aggiunge un tipo di ricordo (un pacchetto o un sistema, ad esempio gli archi di S9).
---@param kind string
---@param importance? integer importanza predefinita 1-5 (predefinita 2)
function LM:RegisterKind(kind, importance)
	if type(kind) ~= "string" or not kind:match("^[a-z0-9_]+$") or #kind > 24 then return false end
	if not self.KINDS[kind] then table.insert(self.KIND_ORDER, kind) end
	self.KINDS[kind] = IsNumber(importance) and Clamp(math.floor(importance), 1, 5) or 2
	return true
end

LM.describers = {}

---How the journal writes a kind of memory, from its tokens (the tags, the zone): `fn(entry, label)` returns the line,
---or nil for the usual "label: zone". Never a name or a text: the memory holds none.
---@param kind string
---@param fn fun(e: AUMemoryEntry, label: string): string?
function LM:RegisterDescriber(kind, fn)
	if type(kind) == "string" and type(fn) == "function" then self.describers[kind] = fn end
end

---@class AUMemorySpec
---@field kind string tipo registrato
---@field zone? string
---@field importance? integer
---@field tags? string[]
---@field source? "auto"|"user"|"addon"
---@field perm? boolean
---@field level? integer
---@field t? number

---Registra un momento. Sotto PERSIST_MIN resta solo nell'episodico di sessione; altrimenti viene salvato.
---Solo i campi di AUMemorySpec entrano nel ricordo: nessun testo libero, nessuna chat.
---@param spec AUMemorySpec
---@return AUMemoryEntry? entry nil se la memoria è spenta o il tipo non esiste
---@return boolean? persisted
function LM:Record(spec)
	if not self:Enabled() or type(spec) ~= "table" then return nil end
	local kind = spec.kind
	if type(kind) ~= "string" or not self.KINDS[kind] then return nil end
	local m = self:Data()
	local e = {
		id = 0, t = IsNumber(spec.t) and spec.t or Now(), zone = Clip(spec.zone, self.ZONE_LEN), kind = kind,
		importance = Clamp(IsNumber(spec.importance) and math.floor(spec.importance) or self.KINDS[kind], 1, 5),
		tags = CleanTags(spec.tags), source = self.SOURCES[spec.source] and spec.source or "auto",
		level = IsNumber(spec.level) and math.floor(spec.level) or PlayerLevel(),
	}
	if e.zone == "" then e.zone = nil end

	local persisted = e.importance >= self.PERSIST_MIN
	if persisted then
		e.id = m.nextId
		m.nextId = m.nextId + 1
		if spec.perm == true then e.perm = self:MakeRoomForPermanent() or nil end
		table.insert(m.entries, e)
		self:Compact()
	else
		local s = self.session
		s.seq = s.seq + 1
		e.id = -s.seq     -- id negativo: solo della sessione
	end
	local s = self.session
	table.insert(s.entries, e)
	while #s.entries > self.MAX_SESSION do table.remove(s.entries, 1) end
	if NS.JournalFrame then NS.JournalFrame:Refresh() end
	return e, persisted
end

---@return integer
function LM:CountPermanent()
	local n = 0
	local m = self:Data()
	for _, e in ipairs(m and m.entries or {}) do
		if e.perm then n = n + 1 end
	end
	return n
end

---FX-3 (#476): room for one more permanent memory that a system records (`Record` with `perm = true`). Under
---MAX_PERMANENT there is room. At the limit the oldest of the least important permanent memories that a system made
---(not `pin`) goes back to ordinary: it is not deleted, but compaction may later remove it. The player's own pins
---(`pin`, SetPermanent) never lose their mark; when every permanent memory is a pin, the new memory stays ordinary. Either way the limit is reported once per session in the diagnostics (/au debug).
---@return boolean room the new memory can be permanent
function LM:MakeRoomForPermanent()
	local m = self:Data()
	local count, victim = 0, nil
	for _, e in ipairs(m and m.entries or {}) do
		if e.perm then
			count = count + 1
			if not e.pin and (not victim or e.importance < victim.importance
				or (e.importance == victim.importance and (e.t < victim.t or (e.t == victim.t and e.id < victim.id)))) then
				victim = e
			end
		end
	end
	if count < self.MAX_PERMANENT then return true end
	if self.session and not self.session.permLimitReported then
		self.session.permLimitReported = true
		NS.Diagnostics:Error("memory", ("%d permanent memories: limit reached, %s"):format(count,
			victim and "the oldest system one becomes ordinary" or "the new one stays ordinary"))
	end
	if not victim then return false end
	victim.perm = nil
	return true
end

---Compattazione: oltre MAX_ORDINARY ricordi ordinari si tolgono i meno significativi (importanza più bassa e,
---a parità, i più vecchi) fino a COMPACT_TO. I permanenti non si toccano; luoghi e flag non dipendono dai ricordi.
---@return integer removed
function LM:Compact()
	local m = self:Data()
	if not m then return 0 end
	local ordinary = {}
	for _, e in ipairs(m.entries) do
		if not e.perm then table.insert(ordinary, e) end
	end
	if #ordinary <= self.MAX_ORDINARY then return 0 end
	table.sort(ordinary, function(a, b)
		if a.importance ~= b.importance then return a.importance < b.importance end
		if a.t ~= b.t then return a.t < b.t end
		return a.id < b.id
	end)
	local drop, gone = #ordinary - self.COMPACT_TO, {}
	for i = 1, drop do gone[ordinary[i].id] = true end
	local kept = {}
	for _, e in ipairs(m.entries) do
		if not gone[e.id] then table.insert(kept, e) end
	end
	m.entries = kept
	m.stats.compacted = (m.stats.compacted or 0) + drop
	return drop
end

---I permanenti oltre MAX_PERMANENT (un file modificato a mano) tornano ordinari, i meno importanti e i più
---vecchi per primi: nessun ricordo si cancella, ma la compattazione può poi toglierli.
function LM:CapPermanent()
	local m = self:Data()
	if not m then return end
	local perms = {}
	for _, e in ipairs(m.entries) do
		if e.perm then table.insert(perms, e) end
	end
	local extra = #perms - self.MAX_PERMANENT
	if extra <= 0 then return end
	table.sort(perms, function(a, b)
		-- the player's pins last (FX-3 #476)
		if (a.pin or false) ~= (b.pin or false) then return not a.pin end
		if a.importance ~= b.importance then return a.importance < b.importance end
		if a.t ~= b.t then return a.t < b.t end
		return a.id < b.id
	end)
	for i = 1, extra do perms[i].perm, perms[i].pin = nil, nil end
end

---I flag oltre MAX_FLAGS: si dimenticano i più vecchi, quelli dell'utente per ultimi.
function LM:CapFlags()
	local m = self:Data()
	if not m then return end
	local list = {}
	for name, f in pairs(m.flags) do table.insert(list, { name = name, user = f.source == "user" and 1 or 0, t = f.t }) end
	local drop = #list - self.MAX_FLAGS
	if drop <= 0 then return end
	table.sort(list, function(a, b)
		if a.user ~= b.user then return a.user < b.user end
		if a.t ~= b.t then return a.t < b.t end
		return a.name < b.name
	end)
	for i = 1, drop do m.flags[list[i].name] = nil end
end

-- i luoghi più antichi si dimenticano oltre MAX_PLACES (non quello in cui si è ora)
function LM:CapPlaces()
	local m = self:Data()
	if not m then return end
	local list = {}
	for key, p in pairs(m.places) do table.insert(list, { name = key, last = p.last }) end
	if #list <= self.MAX_PLACES then return end
	table.sort(list, function(a, b)
		if a.last ~= b.last then return a.last < b.last end
		return a.name < b.name
	end)
	local drop = #list - self.MAX_PLACES
	for i = 1, #list do
		if drop <= 0 then break end
		if not (self.current and self.current.key == list[i].name) then
			m.places[list[i].name] = nil
			drop = drop - 1
		end
	end
end

---------------------------------------------------------------------------
-- Cancellare, rendere permanente, dimenticare
---------------------------------------------------------------------------
---@param id integer
---@return AUMemoryEntry? entry
---@return integer? index
function LM:Find(id)
	local m = self:Data()
	for i, e in ipairs(m and m.entries or {}) do
		if e.id == id then return e, i end
	end
	return nil
end

---Cancella un ricordo. Se era ciò che segnava una visita come finita male, il richiamo "finì male" sparisce con lui.
---@param id integer
---@return boolean removed
function LM:Delete(id)
	if self.readOnly then return false end
	local m = self:Data()
	local e, i = self:Find(id)
	if not e then
		-- un momento della sessione che non è stato salvato
		for k, x in ipairs(self.session and self.session.entries or {}) do
			if x.id == id then table.remove(self.session.entries, k); return true end
		end
		return false
	end
	table.remove(m.entries, i)
	for k, x in ipairs(self.session and self.session.entries or {}) do
		if x.id == id then table.remove(self.session.entries, k); break end
	end
	for _, p in pairs(m.places) do
		if p.badId == id then
			p.lastOutcome, p.badKind, p.badId = nil, nil, nil
		end
	end
	if NS.JournalFrame then NS.JournalFrame:Refresh() end
	return true
end

---How many ordinary memories releasing one permanent memory would delete now: the released one joins the ordinary ones
---and may push them over MAX_ORDINARY, which compacts them (#361).
---@return integer
function LM:CompactionOnRelease()
	local m = self:Data()
	if not m then return 0 end
	local ordinary = 1
	for _, e in ipairs(m.entries) do
		if not e.perm then ordinary = ordinary + 1 end
	end
	return ordinary > self.MAX_ORDINARY and ordinary - self.COMPACT_TO or 0
end

---Keeps a memory for good or releases it. Keeping it pins it: the player's permanent memories are never compacted and
---never make room for others (`pin`, #476). Releasing makes it ordinary, which may compact (CompactionOnRelease).
---@param id integer
---@param on? boolean default: keep, unless the player already keeps it (a permanent memory the addon recorded has no
---pin: asking to keep it pins it, it is not released, #361)
---@return boolean ok
---@return string? reason "limit" | "missing" | "readonly"
function LM:SetPermanent(id, on)
	if self.readOnly then return false, "readonly" end
	local e = self:Find(id)
	if not e then return false, "missing" end
	if on == nil then on = not e.pin end
	if on and not e.perm and self:CountPermanent() >= self.MAX_PERMANENT then return false, "limit" end
	e.perm = on or nil
	e.pin = on or nil
	if not on then self:Compact() end
	if NS.JournalFrame then NS.JournalFrame:Refresh() end
	return true
end

---Il luogo salvato per una chiave o, in mancanza, per nome della zona.
---@param keyOrName string
---@return AUMemoryPlace? place
---@return string? key
function LM:FindPlace(keyOrName)
	local m = self:Data()
	if not m or type(keyOrName) ~= "string" then return nil end
	if m.places[keyOrName] then return m.places[keyOrName], keyOrName end
	local low = NS.Lower(keyOrName)
	for key, p in pairs(m.places) do
		if p.name == keyOrName or NS.Lower(p.name or "") == low then return p, key end
	end
	return nil
end

---Dimentica un luogo (per chiave o per nome): la prossima volta sarà di nuovo la prima visita.
---@param zone string chiave del luogo o nome della zona
---@return boolean
function LM:ForgetPlace(zone)
	if self.readOnly then return false end
	local m = self:Data()
	local p, key = self:FindPlace(zone)
	if not m or not p then return false end
	m.places[key] = nil
	if self.current and self.current.key == key then self.current, self.visit = nil, nil end
	if NS.JournalFrame then NS.JournalFrame:Refresh() end
	return true
end

---Azzera la memoria. what: "all" (ricordi, luoghi, flag), "memories" (tutti i ricordi, permanenti compresi),
---"ordinary" (solo i non permanenti), "places", "flags".
---@param what string
---@return boolean ok
---@return integer? removed
function LM:Reset(what)
	if self.readOnly then return false end
	local m = self:Data()
	if not m or not (what == "all" or what == "memories" or what == "ordinary" or what == "places" or what == "flags") then
		return false
	end
	local removed = 0
	if what == "all" or what == "memories" then
		removed = #m.entries
		m.entries, m.stats = {}, {}
		if what == "all" then m.nextId = 1 end
	elseif what == "ordinary" then
		local kept = {}
		for _, e in ipairs(m.entries) do
			if e.perm then table.insert(kept, e) else removed = removed + 1 end
		end
		m.entries = kept
	end
	if what == "all" or what == "places" then
		for _ in pairs(m.places) do removed = removed + 1 end
		m.places = {}
		self.current, self.visit = nil, nil
	end
	if what == "all" or what == "flags" then
		for _ in pairs(m.flags) do removed = removed + 1 end
		m.flags = {}
	end
	if what == "all" or what == "memories" or what == "ordinary" then
		if self.session then self.session.entries = {} end
		-- le visite finite male si sapevano da ricordi che non ci sono più
		for _, p in pairs(m.places) do p.lastOutcome, p.badKind, p.badId = nil, nil, nil end
	end
	if NS.JournalFrame then NS.JournalFrame:Refresh() end
	return true, removed
end

---------------------------------------------------------------------------
-- Flag narrativi
---------------------------------------------------------------------------
---Imposta un flag (idempotente: il primo momento resta).
---@param name string lettere ASCII, cifre e _, al massimo 32 caratteri
---@param source? "auto"|"user"|"addon"
---@return boolean ok
function LM:SetFlag(name, source)
	if self.readOnly or not ValidFlagName(name) then return false end
	-- con la memoria spenta nessun sistema scrive flag nuovi (#46); il comando dell'utente resta possibile
	if source ~= "user" and NS.db and NS.db.modules.memory == false then return false end
	local m = self:Data()
	if not m then return false end
	name = NS.Lower(name)
	if not m.flags[name] then
		m.flags[name] = { t = Now(), source = self.SOURCES[source] and source or "addon" }
		self:CapFlags()
		if NS.JournalFrame then NS.JournalFrame:Refresh() end
		-- un flag nuovo è un fatto per chi lo aspetta (gli archi di S9): sul bus passano solo il nome e chi l'ha messo, mai altro
		if NS.EventBus and NS.EventBus.Publish then
			NS.EventBus:Publish("MEMORY_FLAG", { name = name, source = m.flags[name].source },
				{ key = name, source = NS.EventBus.SOURCE.ADDON, window = 0 })
		end
	end
	return true
end

---@param name string
---@return boolean removed
function LM:ClearFlag(name)
	if self.readOnly or not ValidFlagName(name) then return false end
	local m = self:Data()
	name = NS.Lower(name)
	if not m or not m.flags[name] then return false end
	m.flags[name] = nil
	if NS.JournalFrame then NS.JournalFrame:Refresh() end
	return true
end

---@param name string
---@return boolean
function LM:HasFlag(name)
	local m = self:Data()
	return m ~= nil and ValidFlagName(name) and m.flags[NS.Lower(name)] ~= nil
end

---@return string[] names in ordine alfabetico
function LM:FlagNames()
	local out = {}
	local m = self:Data()
	for name in pairs(m and m.flags or {}) do table.insert(out, name) end
	table.sort(out)
	return out
end

---------------------------------------------------------------------------
-- Luoghi e visite
---------------------------------------------------------------------------
-- Com'è la visita (AUMemoryContext senza flag e sessione), dai dati del luogo.
local function SnapshotFor(p)
	local prev = p.prev
	local days
	if prev and prev.last and IsNumber(p.arrived) then days = math.max(0, p.arrived - prev.last) / 86400 end
	return {
		zone = p.name, key = p.key, visits = p.visits, firstVisit = p.visits == 1, repeatVisit = p.visits >= 2,
		lastVisitBad = prev ~= nil and prev.bad == true, lastBadKind = prev and prev.bad and prev.badKind or nil,
		daysSinceLastVisit = days,
	}
end

---Il personaggio entra in una zona. Una nuova visita (prima volta, o ritorno dopo VISIT_GAP) aggiorna il luogo e
---registra il ricordo; un ingresso ripetuto subito dopo (ricarica, bordo di zona) continua la visita.
---Il luogo si riconosce dall'uiMapID quando il client lo dà (opts.mapID), dal nome altrimenti (issue #31). Un luogo
---salvato solo per nome (versione 1, o una visita senza uiMapID) passa all'uiMapID alla prima visita che lo porta.
---@param zone? string
---@param opts? { fled?: boolean, mapID?: integer }
---@return table? snapshot com'è la visita
---@return boolean? newVisit
function LM:EnterZone(zone, opts)
	opts = opts or {}
	if not self:Enabled() or type(zone) ~= "string" or zone == "" then return nil end
	zone = Clip(zone, self.ZONE_LEN)
	local mapID = IsNumber(opts.mapID) and opts.mapID > 0 and math.floor(opts.mapID) or nil
	local key = NS.Place and NS.Place.Key(mapID, zone) or zone
	local m, now = self:Data(), Now()
	if not mapID and not m.places[key] then
		-- FX-3 (#334): the client gave no uiMapID (a loading screen): a place already saved under its uiMapID with this
		-- name is the same place, not a new one with a false "first visit"
		local _, known = self:FindPlace(zone)
		if known then key = known end
	end
	if mapID and not m.places[key] and m.places[zone] and not m.places[zone].mapID then
		-- adozione: il luogo salvato per nome diventa il luogo con questo uiMapID
		local old = m.places[zone]
		m.places[zone] = nil
		old.key, old.mapID = key, mapID
		m.places[key] = old
		if self.current and self.current.key == zone then self.current.key = key end
	end
	if self.current and self.current.key == key and m.places[key] then
		m.places[key].name = zone
		return self.visit, false
	end
	if self.current then self:LeaveZone(opts.fled) end

	local p, newVisit = m.places[key], false
	if p then p.name = zone end
	-- what this entry changes, so that a brief passage can be taken back (FX-3 #333, LeaveZone)
	local undo = { key = key, created = not p, sessionNew = not self.session.zoneSet[key] }
	if p and opts.login and key == self:LastPlaceKey() then
		-- FX-3 (#407): logging in where the character logged out continues that visit, however long ago
		p.last = math.max(p.last or now, now)
		undo = nil
	elseif not p then
		p = { key = key, mapID = mapID, name = zone, first = now, last = now, arrived = now, visits = 1, deaths = 0,
			capital = IsCapital(zone, mapID) or nil }
		m.places[key] = p
		newVisit = true
		self:CapPlaces()
		local tags = { "visit" }
		if p.capital then table.insert(tags, "capital") end
		undo.entry = self:Record({ kind = "first_visit", zone = zone, tags = tags, t = now,
			importance = p.capital and 4 or nil })
		if p.capital and not self:HasFlag("first_capital") then
			undo.flag = self:SetFlag("first_capital", "auto") and "first_capital" or nil
		end
	elseif now - (p.last or 0) >= self.VISIT_GAP then
		newVisit = true
		undo.before = { prev = p.prev, lastOutcome = p.lastOutcome, badKind = p.badKind, badId = p.badId,
			visits = p.visits, arrived = p.arrived, last = p.last }
		p.prev = { last = p.last, bad = p.lastOutcome == "bad" or nil,
			badKind = p.lastOutcome == "bad" and p.badKind or nil }
		p.lastOutcome, p.badKind, p.badId = nil, nil, nil
		local away = now - (p.last or now)
		p.visits = p.visits + 1
		p.arrived, p.last = now, now
		-- un ritorno dopo poco è solo un momento della sessione; dopo un giorno merita un ricordo
		undo.entry = self:Record({ kind = "return", zone = zone, tags = { "visit" }, t = now,
			importance = away >= self.RETURN_GAP and 2 or 1 })
	else
		p.last = math.max(p.last or now, now)
		undo = nil
	end
	self.current = { zone = zone, key = key, since = now, undo = undo }
	self.visit = SnapshotFor(p)
	local s = self.session
	if not s.zoneSet[key] then
		s.zoneSet[key] = true
		s.zones = s.zones + 1
	end
	return self.visit, newVisit
end

---The place the character was in most recently (the one with the latest end of visit): where it logged out.
---@return string? key
function LM:LastPlaceKey()
	local m = self:Data()
	local best, bestKey
	for key, p in pairs(m and m.places or {}) do
		if IsNumber(p.last) and (not best or p.last > best or (p.last == best and key < bestKey)) then
			best, bestKey = p.last, key
		end
	end
	return bestKey
end

-- FX-3 (#333): a visit left within PASS_MIN seconds, that ended neither in death nor in flight, was only a passage
-- (the corner of a zone crossed on the road): what its entry wrote is taken back. A new place is forgotten with its
-- "first visit" memory, a return is undone, and the session does not count the zone.
function LM:TakeBack(cur, p)
	local undo = cur.undo
	local m = self:Data()
	if undo.entry then
		local id = undo.entry.id
		for i, e in ipairs(m.entries) do
			if e.id == id then table.remove(m.entries, i); break end
		end
		for i, e in ipairs(self.session.entries) do
			if e == undo.entry then table.remove(self.session.entries, i); break end
		end
	end
	if undo.flag then m.flags[undo.flag] = nil end
	if undo.created then
		m.places[undo.key] = nil
	elseif undo.before then
		for _, k in ipairs({ "prev", "lastOutcome", "badKind", "badId", "visits", "arrived", "last" }) do
			p[k] = undo.before[k]
		end
	end
	if undo.sessionNew and self.session.zoneSet[undo.key] then
		self.session.zoneSet[undo.key] = nil
		self.session.zones = math.max(0, self.session.zones - 1)
	end
	if NS.JournalFrame then NS.JournalFrame:Refresh() end
end

---Il personaggio lascia la zona attuale. Uscire in combattimento o quasi morti è una fuga: la visita finisce male.
---Una visita lasciata entro PASS_MIN secondi senza morte né fuga era solo un passaggio: non resta (FX-3 #333).
---@param fled? boolean
function LM:LeaveZone(fled)
	local cur = self.current
	if not cur then return end
	local m = self:Data()
	local p = m and m.places[cur.key]
	if p then
		if not fled and cur.undo and p.lastOutcome ~= "bad" and Now() - cur.since < self.PASS_MIN then
			self:TakeBack(cur, p)
		else
			p.last = Now()
			if fled and p.lastOutcome ~= "bad" then
				local e = self:Record({ kind = "flight", zone = cur.zone, tags = { "bad", "flight" } })
				self:MarkBad(cur.key, "flight", e)
			end
		end
	end
	self.current = nil
end

---La visita attuale a una zona è finita male (morte o fuga).
---@param key string chiave del luogo
---@param kind string death | flight
---@param entry? AUMemoryEntry il ricordo che lo documenta
function LM:MarkBad(key, kind, entry)
	local m = self:Data()
	local p = m and m.places[key]
	if not p then return end
	p.lastOutcome, p.badKind = "bad", kind
	p.badId = entry and entry.id > 0 and entry.id or nil
end

---Aggiorna la fine della visita in corso (così una ricarica o una disconnessione non la perdono).
function LM:Touch()
	-- a landing whose CONTROL_GAINED came while UnitOnTaxi still said "flying" is caught here (FX-3 #333)
	if self.flying and NS.Compat:OnTaxi() == false then self:Land() end
	if not self:Enabled() or not self.current then return end
	local m = self:Data()
	local p = m.places[self.current.key]
	if p then p.last = math.max(p.last or 0, Now()) end
end

---------------------------------------------------------------------------
-- Eventi del gioco
---------------------------------------------------------------------------
---Il personaggio muore. Il primo decesso è un flag e un ricordo più importante.
---@return AUMemoryEntry?
function LM:OnDeath()
	if not self:Enabled() then return nil end
	local m, now = self:Data(), Now()
	local zone = self.current and self.current.zone
	local key = self.current and self.current.key
	local s = self.session
	s.deaths = s.deaths + 1
	-- due morti ravvicinate nella stessa zona sono un solo ricordo
	for i = #s.entries, 1, -1 do
		local e = s.entries[i]
		if e.kind == "death" and e.zone == zone and now - e.t < self.DEATH_GAP then
			if key and m.places[key] then m.places[key].deaths = m.places[key].deaths + 1 end
			return nil
		end
	end
	local first = not self:HasFlag("first_death")
	local entry = self:Record({ kind = "death", zone = zone, tags = first and { "bad", "death", "first" } or { "bad", "death" },
		importance = first and 4 or nil, t = now })
	if first then self:SetFlag("first_death", "auto") end
	if key and m.places[key] then
		m.places[key].deaths = m.places[key].deaths + 1
		self:MarkBad(key, "death", entry)
	end
	return entry
end

---Il personaggio sale di livello. Ogni dieci livelli è un traguardo.
---@param level integer
---@return AUMemoryEntry?
function LM:OnLevel(level)
	if not self:Enabled() or not IsNumber(level) then return nil end
	level = math.floor(level)
	local milestone = level % 10 == 0
	self.session.levels = self.session.levels + 1
	if milestone then self:SetFlag("level_" .. level, "auto") end
	return self:Record({ kind = "level", zone = self.current and self.current.zone, level = level,
		tags = milestone and { "level", "milestone" } or { "level" }, importance = milestone and 4 or 2 })
end

-- il ritorno in una zona nota: un candidato per il Narrative Director, a richiamo di memoria
function LM:OfferReturn(key)
	NS.Compat.After(self.RETURN_DELAY, function()
		if self.current and self.current.key == key and not InCombat() and NS.Director then
			NS.Director:Offer("memory_return")
		end
	end)
end

local handlers = {}

function handlers.WORLD_ENTER(env)
	local c = env.context
	-- a loading screen ends any flight (World:CheckFlightEnd does the same)
	LM.flying = false
	local snap, newVisit = LM:EnterZone(c.zone, { mapID = c.mapID, login = c.isLogin == true })
	-- una schermata di caricamento (portale, nave, zeppelin, pietra del ritorno, uscita da un'istanza) manda
	-- PLAYER_ENTERING_WORLD, non sempre seguito da ZONE_ENTER: in quel caso il ritorno in una zona nota si offre da
	-- qui (#47). All'accesso e dopo una ricarica no: non è un ritorno, è il primo momento della sessione.
	if newVisit and snap and snap.repeatVisit and not (c.isLogin or c.isReload) then LM:OfferReturn(snap.key) end
end

function handlers.ZONE_ENTER(env)
	if not LM:Enabled() then return end
	-- FX-3 (#333): a zone flown over on a taxi is not a visit. The zone of departure ends here (not as a flight: the
	-- character is safe on its mount); the zone of arrival is entered when the flight ends (CONTROL_GAINED).
	if NS.Compat:OnTaxi() == true then
		LM.flying = true
		LM:LeaveZone(false)
		return
	end
	-- fuga: si esce da una zona in combattimento o con poca salute (non da morti: la morte è già un esito)
	local ratio = HealthRatio()
	local dead = NS.Compat.SafeCall("UnitIsDeadOrGhost", "player") == true
	local fled = not dead and (InCombat() or (ratio ~= nil and ratio < LM.FLIGHT_HP))
	local snap, newVisit = LM:EnterZone(env.context.zone, { fled = fled, mapID = env.context.mapID })
	if newVisit and snap and snap.repeatVisit then LM:OfferReturn(snap.key) end
end

---The end of a taxi flight (FX-3 #333): once UnitOnTaxi says the character is down, the zone it is in is entered.
---A flight that stays inside one zone keeps that visit going: the zone was never left.
function LM:Land()
	if not self.flying or NS.Compat:OnTaxi() == true then return end
	self.flying = false
	if not self:Enabled() then return end
	local zone = NS.Compat.SafeCall("GetRealZoneText") or NS.Compat.SafeCall("GetZoneText")
	local mapID = NS.Place and NS.Place:ReadMap() or nil
	local snap, newVisit = self:EnterZone(type(zone) == "string" and zone or nil, { mapID = mapID })
	if newVisit and snap and snap.repeatVisit then self:OfferReturn(snap.key) end
end

function handlers.CONTROL_GAINED()
	if LM.flying then NS.Compat.After(LM.LAND_SETTLE, function() LM:Land() end) end
end

function handlers.PLAYER_DEATH()
	LM:OnDeath()
end

function handlers.LEVEL_UP(env)
	LM:OnLevel(env.context.level)
end

for eventType, fn in pairs(handlers) do
	NS.EventBus:Subscribe(eventType, "memory", fn)
end

---------------------------------------------------------------------------
-- Richiamo: contesto, condizioni e guardie
---------------------------------------------------------------------------
---Il contesto di memoria per le condizioni (ctx.memory). nil se la memoria è spenta.
---@param ctx table
---@return AUMemoryContext?
function LM:Context(ctx)
	if not self:Enabled() then return nil end
	local m = self:Data()
	local s = self.session
	local out = { flags = m.flags, session = { deaths = s.deaths, levels = s.levels, zones = s.zones } }
	local zone = ctx and ctx.zone
	-- il luogo del contesto per chiave stabile (uiMapID, issue #31), con il nome come ripiego
	local key = ctx and type(ctx.place) == "table" and ctx.place.key or zone
	local v = self.visit
	if key and v and (v.key == key or (zone and v.zone == zone and not (v.key and v.key:find("^map:")))) then
		out.zone, out.key = v.zone, v.key
		out.visits, out.firstVisit, out.repeatVisit = v.visits, v.firstVisit, v.repeatVisit
		out.lastVisitBad, out.lastBadKind, out.daysSinceLastVisit = v.lastVisitBad, v.lastBadKind, v.daysSinceLastVisit
	elseif key then
		-- un luogo noto in cui non ci si trova (prova a mano): si sa quante volte, non com'è andata
		local p = m.places[key] or (zone and self:FindPlace(zone))
		if p then out.zone, out.key, out.visits = p.name, p.key, p.visits end
	end
	return out
end

---Dichiara un evento di richiamo: ha la priorità "richiamo di memoria" (GDD §10), segue il modulo memoria e il
---motore lo fa parlare solo se `verify(memory, ctx)` conferma che il ricordo esiste.
---@param event string
---@param verify fun(memory: AUMemoryContext, ctx: table): boolean
function LM:RegisterRecall(event, verify)
	self.recalls[event] = verify
	NS:SetEventPriority(event, "memory")
	NS.NarrativeDirector.EVENT_MODULE[event] = "memory"
	Engine:SetEventGuard(event, "memory", function(ctx)
		local mem = ctx and ctx.memory
		return type(mem) == "table" and verify(mem, ctx) == true
	end)
end

-- Ritorno in un luogo già visitato (vertical slice C)
LM:RegisterRecall("memory_return", function(mem)
	return mem.repeatVisit == true and (mem.visits or 0) >= 2
end)

---------------------------------------------------------------------------
-- Testo: descrizioni ed esportazione
---------------------------------------------------------------------------
local function Stamp(t)
	if date and IsNumber(t) and t > 0 then return date("%Y-%m-%d %H:%M", t) end
	return "-"
end
LM.Stamp = Stamp

---Una riga per un ricordo, nella lingua scelta.
---@param e AUMemoryEntry
---@return string
function LM:Describe(e)
	local key = "mem_kind_" .. tostring(e.kind)
	local label = NS:L(key)
	if label == key then label = tostring(e.kind) end
	if e.kind == "level" and e.level then return label .. " " .. e.level end
	-- a system may describe its own kind from the tokens it recorded (N2 #214: the level a bond reached)
	local describe = self.describers[e.kind]
	if describe then
		local ok, text = pcall(describe, e, label)
		if ok and type(text) == "string" and text ~= "" then return text end
	end
	-- il ricordo di una storia conclusa (S9) dice quale: il titolo dell'arco, se si riconosce dai tag
	local arc = e.kind == "story" and NS.StoryArcs and NS.StoryArcs:TitleFromTags(e.tags)
	if arc then return label .. ": " .. arc end
	if e.zone then return label .. ": " .. e.zone end
	return label
end

---@param p AUMemoryPlace
---@return string
function LM:DescribePlace(p)
	local state = ""
	if p.lastOutcome == "bad" then state = " - " .. NS:L("mem_place_bad") end
	return ("%s%s - %s"):format(p.name, p.capital and " *" or "", NS:L("mem_place_visits", p.visits)) .. state
end

---I ricordi persistenti, dal più recente.
---@return AUMemoryEntry[]
function LM:List()
	local out = {}
	local m = self:Data()
	for _, e in ipairs(m and m.entries or {}) do table.insert(out, e) end
	table.sort(out, function(a, b)
		if a.t ~= b.t then return a.t > b.t end
		return a.id > b.id
	end)
	return out
end

---I luoghi visitati, dal più recente.
---@return AUMemoryPlace[]
function LM:Places()
	local out = {}
	local m = self:Data()
	for _, p in pairs(m and m.places or {}) do table.insert(out, p) end
	table.sort(out, function(a, b)
		if a.last ~= b.last then return a.last > b.last end
		return a.name < b.name
	end)
	return out
end

---I momenti della sessione, dal più recente.
---@return AUMemoryEntry[]
function LM:SessionList()
	local out = {}
	local s = self.session
	for i = #(s and s.entries or {}), 1, -1 do table.insert(out, s.entries[i]) end
	return out
end

---Conteggi per il diario e /au debug.
---@return { memories: integer, permanent: integer, ordinary: integer, places: integer, flags: integer, session: integer, compacted: integer }
function LM:Stats()
	local m = self:Data()
	local perm, places, flags = 0, 0, 0
	if m then
		for _, e in ipairs(m.entries) do
			if e.perm then perm = perm + 1 end
		end
		for _ in pairs(m.places) do places = places + 1 end
		for _ in pairs(m.flags) do flags = flags + 1 end
	end
	local total = m and #m.entries or 0
	return { memories = total, permanent = perm, ordinary = total - perm, places = places, flags = flags,
		session = self.session and #self.session.entries or 0, compacted = m and m.stats.compacted or 0 }
end

---Il testo che il giocatore può copiare (l'addon non scrive file). Contiene solo ciò che è nel diario.
---@return string
function LM:ExportText()
	local lines = {}
	local function Add(s) table.insert(lines, s) end
	local who = (NS.cdb and NS.Compat.SafeCall("UnitName", "player")) or "?"
	Add(NS:L("mem_export_title", who, Stamp(Now())))
	local st = self:Stats()
	Add("")
	Add(("== %s (%d) =="):format(NS:L("mem_tab_memories"), st.memories))
	for _, e in ipairs(self:List()) do
		local extra = {}
		table.insert(extra, NS:L("mem_importance", e.importance))
		if e.level and e.kind ~= "level" then table.insert(extra, NS:L("mem_level_short", e.level)) end
		if #e.tags > 0 then table.insert(extra, table.concat(e.tags, ",")) end
		Add(("[%s] %s%s | %s"):format(Stamp(e.t), e.perm and "* " or "", self:Describe(e), table.concat(extra, " | ")))
	end
	Add("")
	Add(("== %s (%d) =="):format(NS:L("mem_tab_places"), st.places))
	for _, p in ipairs(self:Places()) do
		Add(("%s | %s %s | %s %s"):format(self:DescribePlace(p), NS:L("mem_first"), Stamp(p.first), NS:L("mem_last"), Stamp(p.last)))
	end
	Add("")
	Add(("== %s (%d) =="):format(NS:L("mem_tab_flags"), st.flags))
	local m = self:Data()
	for _, name in ipairs(self:FlagNames()) do
		Add(("%s | %s"):format(name, Stamp(m.flags[name].t)))
	end
	return table.concat(lines, "\n")
end

---Riga per /au debug.
---@return string
function LM:Status()
	if not self:Enabled() then
		return self.readOnly and "read-only (newer data)" or "off"
	end
	local st = self:Stats()
	local zone = self.current and self.current.zone or "-"
	return ("%d memories (%d permanent), %d places, %d flags; session %d; in %s"):format(
		st.memories, st.permanent, st.places, st.flags, st.session, zone)
end

---------------------------------------------------------------------------
-- Comandi: /au journal ...
---------------------------------------------------------------------------
local function Say(key, ...) NS:Print(NS:L(key, ...)) end

local RESET_WORDS = NS.Keywords.Register("journal.reset", {
	all = "all", memories = "memories", ordinary = "ordinary", places = "places", flags = "flags",
})
local WORDS = NS.Keywords.Register("journal", {
	list = "list", places = "places", flag = "flag", export = "export", pin = "pin", delete = "delete",
	forget = "forget", reset = "reset",
})

---@param rest string
function LM:Command(rest)
	rest = rest or ""
	local word, arg = rest:match("^([^ ]*) *(.-) *$")
	word = NS.Lower(word or "")
	-- #460: the journal opens with the memory off too: it can be read, and the stories and the songbook are there
	if word == "" and NS.JournalFrame and NS.JournalFrame:Toggle() then return end
	if not self:Enabled() then
		Say(self.readOnly and "mem_readonly" or "mem_off")
		return
	end
	if word == "" then word = "list" end
	word = WORDS[word]
	if word == "list" then
		local st = self:Stats()
		Say("mem_summary", st.memories, st.permanent, st.places, st.flags)
		for i, e in ipairs(self:List()) do
			if i > 8 then break end
			NS:Print(("  #%d %s%s (%s)"):format(e.id, e.perm and "* " or "", self:Describe(e), Stamp(e.t)))
		end
	elseif word == "places" then
		for _, p in ipairs(self:Places()) do NS:Print("  " .. self:DescribePlace(p)) end
	elseif word == "flag" then
		local name = arg:match("^([^ ]*)") or ""
		if name == "" then
			local names = self:FlagNames()
			Say("mem_flags", #names > 0 and table.concat(names, ", ") or NS:L("mem_none"))
		elseif not ValidFlagName(name) then
			Say("mem_flag_invalid", name)
		elseif self:HasFlag(name) then
			self:ClearFlag(name)
			Say("mem_flag_off", NS.Lower(name))
		else
			self:SetFlag(name, "user")
			Say("mem_flag_on", NS.Lower(name))
		end
	elseif word == "export" then
		if not (NS.JournalFrame and NS.JournalFrame:ShowExport()) then
			local n = 0
			for line in (self:ExportText() .. "\n"):gmatch("([^\n]*)\n") do
				n = n + 1
				if n > 40 then break end
				NS:Print(line)
			end
		end
	elseif word == "pin" then
		local id = tonumber(arg:match("^#?(%d+)"))
		local e = id and self:Find(id)
		if not e then Say("mem_missing", arg) return end
		local keep = not e.pin
		-- releasing may compact: then it asks like every destructive command (#361, #369)
		local drops = keep and 0 or self:CompactionOnRelease()
		if drops > 0 and not NS.Consent:Repeated("journal release " .. id) then
			Say("mem_release_confirm", id, drops, NS.Consent.REPEAT_SECONDS)
			return
		end
		local ok, why = self:SetPermanent(id, keep)
		if ok then
			Say(keep and "mem_perm_on" or "mem_perm_off", id)
		else
			Say(why == "limit" and "mem_perm_limit" or "mem_missing", arg)
		end
	elseif word == "delete" then
		local id = tonumber(arg:match("^#?(%d+)"))
		local found = id and self:Find(id)
		-- a moment of the session that was not saved is not in the journal: it goes at once, it would not outlive the session
		if found and not NS.Consent:Repeated("journal delete " .. id) then
			Say("mem_delete_confirm", id, self:Describe(found), NS.Consent.REPEAT_SECONDS)
		elseif id and self:Delete(id) then
			Say("mem_deleted", id)
		else
			Say("mem_missing", arg)
		end
	elseif word == "forget" then
		local place, key = self:FindPlace(arg)
		if arg == "" or not place then
			Say("mem_missing", arg)
		elseif not NS.Consent:Repeated("journal forget " .. key) then
			Say("mem_forget_confirm", place.name or arg, NS.Consent.REPEAT_SECONDS)
		elseif self:ForgetPlace(key) then
			Say("mem_place_forgotten", arg)
		end
	elseif word == "reset" then
		-- #359: no word means everything; a word that is not one of them resets nothing and arms nothing
		local what = "all"
		if arg ~= "" then what = RESET_WORDS[NS.Lower(arg)] end
		if not what then
			NS.Consent:Disarm()
			Say("invalid_value", arg, NS:L("values_journal_reset"))
		elseif NS.Consent:Repeated("journal reset " .. what) then
			local _, removed = self:Reset(what)
			Say("mem_reset_done", removed or 0)
		else
			Say("mem_reset_confirm", what, NS.Consent.REPEAT_SECONDS)
		end
	else
		Say("mem_help")
	end
end

---------------------------------------------------------------------------
-- Avvio
---------------------------------------------------------------------------
function LM:OnInit()
	self:StartSession()
	local dropped = self:Sanitize()
	if dropped > 0 then NS.Diagnostics:Error("memory", ("%d voci malformate scartate"):format(dropped)) end
	-- la fine della visita in corso si aggiorna ogni TICK secondi: il file salvato non ha mai una visita "vecchia"
	NS.Compat.Ticker(self.TICK, function() LM:Touch() end)
end
