-- Azeroth Unspoken: eventi normalizzati -> eventi narrativi (battle, victory, zone...)
-- Ogni evento narrativo diventa un candidato del Narrative Director (Systems/Director.lua), che decide se e
-- quale parla. Qui restano le probabilità e le pause proprie di ogni evento, lette dal Director.
local ADDON, NS = ...
local Triggers = NS:RegisterModule("triggers")
NS.Triggers = Triggers

-- probabilità in percentuale che un evento automatico produca una frase
NS.DEFAULT_CHANCE = {
	battle = 35, victory = 30, lowhp = 60, death = 85, rez = 70, levelup = 100,
	zone = 40, attack = 8, heal = 15, buff = 25, travel = 60, rezother = 80,
}

-- secondi minimi tra due frasi dello stesso evento (oltre al cooldown globale)
NS.EVENT_COOLDOWN = {
	battle = 20, victory = 30, lowhp = 60, zone = 90, attack = 30, heal = 30,
	buff = 60, travel = 60,
}

-- eventi importanti (priorità "evento eccezionale" del Narrative Director): saltano pausa globale e budget
NS.BYPASS_GLOBAL = { death = true, rez = true, levelup = true, rezother = true }

-- Probabilità e pausa predefinite per un evento nuovo, definito da un pacchetto.
-- Da chiamare al caricamento; le scelte dell'utente (/au chance) restano prioritarie.
function NS:SetEventDefaults(event, chance, cooldown)
	if chance and not self.DEFAULT_CHANCE[event] then self.DEFAULT_CHANCE[event] = chance end
	if cooldown and not self.EVENT_COOLDOWN[event] then self.EVENT_COOLDOWN[event] = cooldown end
end

function NS:GetChance(event)
	return self.db.chance[event] or self.DEFAULT_CHANCE[event] or 30
end

local combatStart, lowHpDone, wasDead, lastZone
-- FX-7 (#472): a kill in the fight that is going on (the character's or the pet's, or the target dead and ours)
local killed = false
-- FX-7 (#401): the character died and released the spirit (a ghost): the only way to run back into an instance
local released = false
local sentTargets = {}   -- [castGUID] = nome del bersaglio
local sentCount = 0
local MAX_SENT = 16      -- lanci in attesa di esito: i falliti o interrotti non devono accumularsi (issue #9)
-- profession crafts being cast ([castGUID] = true): their spell has the name of what they make ("Healing Potion",
-- "Instant Poison"), so the name alone would read the craft as drinking or applying it
local crafts = {}
local craftCount = 0

-- incantesimi che non meritano mai una frase
local SKIP = {
	["auto shot"] = true, ["attack"] = true, ["shoot"] = true, ["tiro automatico"] = true,
	["attacco"] = true, ["tiro"] = true,
}
-- FX-3 (#335): the same by spellID, for every client language (Classic Era numbers: Attack, Auto Shot, Shoot with a
-- wand, Shoot with a bow, a gun or a crossbow, Throw). The names above stay for a client that gives no spellID.
local SKIP_IDS = { [6603] = true, [75] = true, [5019] = true, [3018] = true, [2764] = true }
Triggers.SKIP_IDS = SKIP_IDS

-- C0g (ADR 0054): i gesti con cui una classe si cura o si prepara da sé senza un incantesimo delle liste (tipi di
-- Data/Vocabulary.lua). Diventano l'evento indicato solo per le classi le cui frasi li dicono bene (classes, nil =
-- tutte), solo fuori combattimento se outOfCombat, solo su di sé se self. In combattimento un tipo outOfCombat resta
-- quello di prima (un attacco): il grido di battaglia tiene le sue frasi di attacco (spellKind = "shout").
-- - bandage (Primo Soccorso): le classi senza un incantesimo di cura proprio; le frasi delle altre parlano della
--   Luce, della natura o del patto;
-- - shout (Grido di Battaglia, l'unico grido che si lancia fuori combattimento): solo il guerriero grida;
-- - weapon (veleni, pietre per affilare e appesantire): il ladro; le frasi di "buff" del guerriero parlano del corpo
--   che si rafforza, non dell'arma;
-- - aspect (gli aspetti): solo il cacciatore.
NS.SELF_CASTS = {
	bandage = { event = "heal", self = true, classes = { WARRIOR = true, ROGUE = true, HUNTER = true, MAGE = true } },
	shout = { event = "buff", outOfCombat = true },
	weapon = { event = "buff", outOfCombat = true, classes = { ROGUE = true } },
	aspect = { event = "buff", outOfCombat = true },
}

-- il nome del personaggio come lo scrive UNIT_SPELLCAST_SENT (non quello di Total RP 3)
local function OwnName()
	return NS.Compat.SafeCall(UnitName, "player")
end

---C0h (ADR 0055): whether a cast of the character went to the character itself, from the target UNIT_SPELLCAST_SENT
---gave. No target (nil or "": a potion, a healthstone, a spell with no target) is a cast on oneself; the character's
---own name too (a self-cast heal or buff, with or without a friend targeted), with the surname or without (ADR 0070).
---nil = unknown (own name unreadable).
---@param target string|nil
---@return boolean|nil
function Triggers.CastOnSelf(target)
	if target == nil or target == "" then return true end
	local own = OwnName()
	if own == nil then return nil end
	local R = NS.Relationships
	return target == own or (R ~= nil and R.IsOwnKey(R.PlayerKey(target)))
end

---L'evento di un gesto di NS.SELF_CASTS, o nil se per questa classe, in questo momento o su questo bersaglio non ne ha.
---@param kind string|nil il tipo dell'incantesimo
---@param inCombat boolean
---@param target string|nil il bersaglio dato da UNIT_SPELLCAST_SENT (nil = nessuno: su di sé)
---@return string|nil
function Triggers:SelfCastEvent(kind, inCombat, target)
	local def = kind and NS.SELF_CASTS[kind]
	if not def then return nil end
	if def.outOfCombat and inCombat then return nil end
	if def.classes and not def.classes[select(2, NS.Compat.SafeCall(UnitClass, "player")) or ""] then return nil end
	if def.self and not Triggers.CastOnSelf(target) then return nil end
	return def.event
end

-- Ogni evento narrativo spontaneo è un candidato del Narrative Director: gate, priorità, pacing e dado sono suoi.
local function Fire(event, extra)
	NS.Director:Offer(event, extra)
end
NS.Fire = Fire

local function InCombat()
	return NS.Compat.SafeCall("UnitAffectingCombat", "player") and true or false
end

local SafeCall = NS.Compat.SafeCall

---FX-7 (#472): the target is dead and the kill is the character's (or their group's): a dead hostile unit that is not
---tapped by someone else. A player, a friend or an unreadable answer is never a kill.
---@return boolean
function Triggers.TargetKilled()
	return SafeCall("UnitIsDead", "target") == true and SafeCall("UnitIsTapDenied", "target") == false
		and SafeCall("UnitIsPlayer", "target") ~= true and SafeCall("UnitIsFriend", "player", "target") ~= true
end

---FX-7 (#472): PARTY_KILL (its source is Systems/Hostility.lua) tells who struck the last blow: "me" or "pet" is a kill.
---@param by string "me", "pet", "other" or "hidden"
function Triggers:NoteKill(by)
	if combatStart and (by == "me" or by == "pet") then killed = true end
end

---FX-7 (#472): UNIT_DIED (its source is Systems/Hostility.lua) of a readable GUID: the target of the fight that died
---ours is a kill. UNIT_DIED says nothing of the killer, so the tap decides.
---@param guid string
function Triggers:NoteDeath(guid)
	if not combatStart or type(guid) ~= "string" then return end
	if NS.Compat.Readable(SafeCall("UnitGUID", "target")) == guid and Triggers.TargetKilled() then killed = true end
end

local handlers = {}

function handlers.WORLD_ENTER(env)
	local c = env.context
	local changed = c.zone ~= nil and c.zone ~= lastZone and not (c.isLogin or c.isReload)
	lastZone = c.zone
	-- #401: a ghost that runs into an instance is brought back during the loading screen: the world opens on a
	-- living character, and the resurrection line is offered now (PLAYER_UNGHOST may have come before the screen, or
	-- not at all). Only after a release as a ghost; otherwise a world entered alive clears the flags, as before.
	if c.deadOrGhost then
		wasDead, released = true, true
	elseif wasDead and released and not (c.isLogin or c.isReload) then
		wasDead, released = false, false
		NS.Compat.After(1.5, function() Fire("rez") end)
	else
		wasDead, released = false, false
	end
	-- dopo una schermata di caricamento la zona nuova va offerta anche se ZONE_CHANGED_NEW_AREA arriva prima o non
	-- arriva (#47): lastZone evita il doppione quando arriva dopo. All'accesso e dopo una ricarica no.
	if changed then
		NS.Compat.After(3, function()
			if not InCombat() then Fire("zone") end
		end)
	end
end

-- lanci in attesa di esito (per i test e la diagnostica)
---@return integer
function Triggers:PendingCasts() return sentCount end

local function ForgetSent(castGUID)
	if castGUID and sentTargets[castGUID] ~= nil then
		sentTargets[castGUID] = nil
		sentCount = sentCount - 1
	end
end

function handlers.SPELL_SENT(env)
	local c = env.context
	if not (c.castGUID and c.target) then return end
	-- se troppi lanci non hanno mai avuto un esito (falliti, interrotti), si riparte da zero: contano solo gli ultimi
	if sentTargets[c.castGUID] == nil then
		if sentCount >= MAX_SENT then sentTargets, sentCount = {}, 0 end
		sentCount = sentCount + 1
	end
	sentTargets[c.castGUID] = c.target
end

function handlers.CRAFT_START(env)
	local guid = env.context.castGUID
	if not guid or crafts[guid] then return end
	-- failed or interrupted crafts never end: as for SPELL_SENT, only the last ones count
	if craftCount >= MAX_SENT then crafts, craftCount = {}, 0 end
	crafts[guid] = true
	craftCount = craftCount + 1
end

function handlers.SPELL_CAST(env)
	local c = env.context
	local craft = c.castGUID and crafts[c.castGUID]
	if craft then
		crafts[c.castGUID] = nil
		craftCount = craftCount - 1
	end
	local target = c.castGUID and sentTargets[c.castGUID]
	ForgetSent(c.castGUID)
	local name = c.spell
	if type(name) ~= "string" then return end
	local lower = NS.Lower(name)
	if SKIP_IDS[c.spellID] or SKIP[lower] or NS.db.ignored[lower] then return end

	local kind = NS:ClassifySpell(name)
	local inCombat = InCombat()
	local extra = { spell = name, castOnSelf = Triggers.CastOnSelf(target) }
	if target and target ~= "" then extra.target = target end
	local event
	if kind == "rez" then
		event = "rezother"
	elseif kind == "travel" then
		event = "travel"
	elseif kind == "heal" then
		event = "heal"
	elseif kind == "buff" and not inCombat then
		event = "buff"
	elseif Triggers:SelfCastEvent(kind, inCombat, target) then
		-- un gesto per sé (C0g); quando non vale (un'altra classe, in combattimento, una benda su un altro) tutto
		-- resta come prima: un attacco in combattimento, il silenzio fuori
		event = Triggers:SelfCastEvent(kind, inCombat, target)
	elseif kind and NS.Engine.byEvent[kind] then
		-- tipo di incantesimo definito da un pacchetto, con frasi proprie (es. "fishing")
		event = kind
	elseif inCombat then
		event = "attack"
	end
	-- a craft is neither a heal nor a preparation, whatever the name of the thing made
	if craft and (event == "heal" or event == "buff") then return end
	-- incantesimi generici fuori combattimento (mestieri, oggetti...) restano muti
	if event then Fire(event, extra) end
end

function handlers.COMBAT_START()
	combatStart = GetTime()
	lowHpDone = false
	killed = false
	-- un attimo di attesa perché il bersaglio sia aggiornato
	NS.Compat.After(0.3, function()
		if InCombat() then Fire("battle") end
	end)
end

function handlers.COMBAT_END(env)
	local duration = combatStart and (GetTime() - combatStart) or 0
	combatStart = nil
	-- #472: a victory needs a kill. A flight, an enemy that resets or a Feign Death end the fight without one.
	local won = killed or Triggers.TargetKilled()
	killed = false
	if duration >= 6 and won and not env.context.deadOrGhost then
		Fire("victory", { duration = duration })
	end
end

function handlers.HEALTH_CHANGED(env)
	local c = env.context
	-- salute nascosta dal client: nessuna decisione
	if lowHpDone or c.deadOrGhost or c.hp == nil then return end
	-- only in a fight: after a fall, or with a poison that outlasts it, there is no foe to shout at. Outside combat
	-- the flag stays unset, so a fight that starts under 30% still speaks at its first health change
	if c.hp < 0.3 and InCombat() then
		lowHpDone = true
		Fire("lowhp")
	end
end

function handlers.PLAYER_DEATH()
	wasDead, released = true, false
	Fire("death")
end

function handlers.PLAYER_REVIVE(env)
	-- PLAYER_ALIVE while still dead or a ghost: the spirit was released (#401)
	if wasDead and env.context.deadOrGhost then released = true end
	if wasDead and not env.context.deadOrGhost then
		wasDead, released = false, false
		NS.Compat.After(1.5, function() Fire("rez") end)
	end
end

function handlers.LEVEL_UP(env)
	NS.Compat.After(1, function() Fire("levelup", { level = env.context.level }) end)
end

-- FX-3 (#333): a zone flown over on a taxi gets no zone line; the zone of arrival speaks when the flight ends
local function ZoneLine(zone)
	if not zone or zone == lastZone or NS.Compat:OnTaxi() == true then return end
	lastZone = zone
	NS.Compat.After(3, function()
		-- still there, and still on the ground: a zone crossed in a few seconds says nothing
		local now = NS.Compat.SafeCall("GetRealZoneText") or NS.Compat.SafeCall("GetZoneText")
		if now ~= nil and now ~= zone or NS.Compat:OnTaxi() == true then
			-- not spoken: the next entry into this zone may speak (unless another zone was entered since)
			if lastZone == zone then lastZone = nil end
			return
		end
		if not InCombat() then Fire("zone") end
	end)
end

function handlers.ZONE_ENTER(env)
	ZoneLine(env.context.zone)
end

function handlers.CONTROL_GAINED()
	NS.Compat.After(1, function()
		if NS.Compat:OnTaxi() ~= true then
			ZoneLine(NS.Compat.SafeCall("GetRealZoneText") or NS.Compat.SafeCall("GetZoneText"))
		end
	end)
end

for eventType, fn in pairs(handlers) do
	NS.EventBus:Subscribe(eventType, "triggers", fn)
end

function Triggers:OnInit()
	NS.Engine:DecayMemory()
end
