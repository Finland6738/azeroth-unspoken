-- Azeroth Unspoken: raccolta del contesto di gioco su cui si valutano le condizioni.
local ADDON, NS = ...

-- valori che il client può nascondere agli addon: vedi Core/Compat.lua
local Compat = NS.Compat
local SafeCall = Compat.SafeCall

---------------------------------------------------------------------------
-- Dati di classificazione registrabili dai pacchetti
---------------------------------------------------------------------------
NS.zoneMoods = {}           -- [nome zona minuscolo] = "forest" | "desert" | ...
NS.spellKeywords = { kind = {}, element = {} }
NS.classElement = {}        -- elemento di ripiego per classe

function NS:RegisterZoneMoods(map)
	for zone, mood in pairs(map) do self.zoneMoods[NS.Lower(zone)] = mood end
end

-- { kind = { heal = {"heal", "cura"} }, element = { fire = {...} }, classElement = { MAGE = "arcane" } }
function NS:RegisterSpellKeywords(def)
	for group, entries in pairs(def) do
		if group == "classElement" then
			for k, v in pairs(entries) do self.classElement[k] = v end
		else
			self.spellKeywords[group] = self.spellKeywords[group] or {}
			for key, words in pairs(entries) do
				local list = self.spellKeywords[group][key] or {}
				for _, w in ipairs(words) do table.insert(list, NS.Lower(w)) end
				self.spellKeywords[group][key] = list
			end
		end
	end
end

-- prima parola chiave trovata nel nome dell'incantesimo; l'ordine conta
-- ("moonfire" è natura prima che fuoco, "holy fire" è sacro)
local ORDER = {
	kind = { "rez", "travel", "summon", "heal", "buff", "stealth", "taunt", "shout", "bandage", "weapon", "aspect" },
	element = { "nature", "holy", "frost", "shadow", "arcane", "fire", "physical" },
}
local function Classify(group, name)
	if not name then return nil end
	name = NS.Lower(name)
	local defs = NS.spellKeywords[group] or {}
	local keys, seen = {}, {}
	for _, k in ipairs(ORDER[group] or {}) do table.insert(keys, k); seen[k] = true end
	-- chiavi aggiunte dai pacchetti, dopo quelle di base
	for k in pairs(defs) do if not seen[k] then table.insert(keys, k) end end
	for _, key in ipairs(keys) do
		for _, w in ipairs(defs[key] or {}) do
			if name:find(w, 1, true) then return key end
		end
	end
	return nil
end

function NS:ClassifySpell(name)
	return Classify("kind", name), Classify("element", name)
end

-- i tipi di gesto senza magia: il loro elemento non è quello della classe (un paladino che si benda non usa la Luce)
local MUNDANE = { bandage = true, weapon = true }

-- tipo di creatura in forma neutra, dal nome nella lingua del client
local CREATURE = {
	{ "undead", "non morto", "non-morto" }, { "demon", "demone" }, { "dragonkin", "draconide", "drago" },
	{ "elemental", "elementale" }, { "beast", "bestia" }, { "giant", "gigante" },
	{ "mechanical", "meccanic" }, { "critter", "animale" }, { "aberration", "aberrazione" },
	{ "humanoid", "umanoide" },
}
local CREATURE_KEY = { "undead", "demon", "dragon", "elemental", "beast", "giant", "mechanical", "critter", "aberration", "humanoid" }

-- FX-3 (#335): the creature type by the id UnitCreatureType gives as its second value, the same in every client
-- language (1 Beast, 2 Dragonkin, 3 Demon, 4 Elemental, 5 Giant, 6 Undead, 7 Humanoid, 8 Critter, 9 Mechanical,
-- 15 Aberration). Without an id, or for another id, the name decides as before.
local CREATURE_BY_ID = { "beast", "dragon", "demon", "elemental", "giant", "undead", "humanoid", "critter", "mechanical",
	[15] = "aberration" }
NS.CREATURE_BY_ID = CREATURE_BY_ID

local function CreatureKey(localized, id)
	if type(id) == "number" and CREATURE_BY_ID[id] then return CREATURE_BY_ID[id] end
	if not localized then return nil end
	localized = NS.Lower(localized)
	for i, words in ipairs(CREATURE) do
		for _, w in ipairs(words) do
			if localized:find(w, 1, true) then return CREATURE_KEY[i] end
		end
	end
	return "other"
end

local function TimeOfDay(h)
	if h >= 5 and h < 8 then return "dawn" end
	if h >= 8 and h < 18 then return "day" end
	if h >= 18 and h < 21 then return "dusk" end
	return "night"
end

---------------------------------------------------------------------------
-- #281: the character's own name, as the setting `names.player` asks (first | last | both)
---------------------------------------------------------------------------
-- Only ASCII spaces and tabs in the patterns: %s and %S could split an accented letter (see UI/Commands.lua).
---A name with its spaces trimmed and repeated spaces collapsed into one; nil for a value that is not a string or is
---blank.
---@param name any
---@return string?
function NS.CleanName(name)
	if type(name) ~= "string" then return nil end
	name = name:gsub("[ \t]+", " "):gsub("^ ", ""):gsub(" $", "")
	if name == "" then return nil end
	return name
end

---A WoW name split into the first name and the surname. On WoW Forever a character's name may be one or two strings
---("Arthas" or "Arthas Menethil"): the first word is the first name, the rest the surname (nil when there is none).
---@param name any
---@return string? first
---@return string? last
function NS.SplitName(name)
	name = NS.CleanName(name)
	if not name then return nil, nil end
	local first, last = name:match("^([^ ]+) (.+)$")
	if first then return first, last end
	return name, nil
end

-- ADR 0070: the first name and the surname the client gives. WoW Forever gives the surname as the second result of UnitName;
-- a name that holds both is split
local function GameNameParts()
	local name, second = SafeCall(UnitName, "player")
	local first, last = NS.SplitName(name)
	return first, last or (first and NS.CleanName(second))
end

---The character's name in the game, whole ("Tarin Vale"), never the Total RP 3 one: the titles of the exports.
---@return string? nil when it cannot be read
function NS:CharacterName()
	local first, last = GameNameParts()
	return last and (first .. " " .. last) or first
end

---The first name and the surname of the character: from the Total RP 3 profile when the module is on and the profile
---has a first name (its first name is never split: it is what the user wrote in that field), else from the WoW name.
---@return string? first nil only when the WoW name cannot be read
---@return string? last
function NS:PlayerNameParts()
	local T = NS.TotalRP3
	local rpFirst = T and NS.CleanName(T:GetFirstName())
	if rpFirst then return rpFirst, NS.CleanName(T:GetLastName()) end
	return GameNameParts()
end

---How the addon names the character before an emote (narrator, emote proposals outside /e, the /au test preview):
---the first name, the last name or both, as `names.player` says (or as `style` asks). Without a surname every choice
---gives the first name; never an empty string (nil only when the WoW name cannot be read).
---@param style? string first | last | both
---@return string?
function NS:PlayerName(style)
	local first, last = self:PlayerNameParts()
	if not first then return nil end
	if not last then return first end
	style = style or (NS.db and type(NS.db.names) == "table" and NS.db.names.player) or "both"
	if style == "first" then return first end
	if style == "last" then return last end
	return first .. " " .. last
end

local function PlayerName()
	return NS:PlayerName()
end

-- localized names in the language the user chose (not the client's); English when that language has none (ADR 0063)
local function LocalName(group, token, fallback)
	local v = NS:Grammar(group, token)
	if type(v) == "table" then v = (SafeCall(UnitSex, "player") == 3) and v[2] or v[1] end
	return v or fallback
end

---------------------------------------------------------------------------
-- Costruzione del contesto
---------------------------------------------------------------------------
-- Ogni valore letto da un'API passa da SafeCall: un valore segreto diventa nil e non entra mai in un
-- confronto o in un calcolo (GDD §15.1, ADR 0005). Un valore illeggibile vale "non lo so", mai "falso".
local function Flag(fn, ...)
	return SafeCall(fn, ...) == true
end

---Dati del bersaglio. Con l'identità segreta (C_Secrets) non si legge né si confronta nulla: il contesto
---resta con hasTarget e targetSecret, e le frasi che chiedono il bersaglio non si compongono.
---@param ctx table
local function ReadTarget(ctx)
	ctx.hasTarget = true
	if Compat:IsUnitIdentitySecret("target") then
		ctx.targetSecret = true
		return
	end
	ctx.target = SafeCall(UnitName, "target")
	ctx.targetPlayer = Flag(UnitIsPlayer, "target")
	ctx.hostile = Flag(UnitCanAttack, "player", "target")
	ctx.friendly = not ctx.hostile
	ctx.targetDead = Flag(UnitIsDead, "target")
	local ctype, ctypeID = SafeCall(UnitCreatureType, "target")
	ctx.ctype = CreatureKey(ctype, ctypeID)
	ctx.ctypeLocal = LocalName("creatureNames", ctx.ctype, ctype)
	local cls = SafeCall(UnitClassification, "target")
	local tl = SafeCall(UnitLevel, "target")
	ctx.elite = cls == "elite" or cls == "rareelite" or cls == "worldboss"
	ctx.boss = cls == "worldboss" or tl == -1
	ctx.rare = cls == "rare" or cls == "rareelite"
	if ctx.targetPlayer then
		ctx.targetClass = select(2, SafeCall(UnitClass, "target"))
		ctx.targetRace = select(2, Compat:UnitRace("target"))
		ctx.targetFaction = SafeCall(UnitFactionGroup, "target")
		ctx.enemyFaction = ctx.targetFaction ~= nil and ctx.faction ~= nil and ctx.targetFaction ~= ctx.faction
	end
	if tl and ctx.level then
		ctx.targetStronger = tl == -1 or tl >= ctx.level + 3
		ctx.targetWeaker = tl > 0 and tl <= ctx.level - 5
	end
end

---@param extra? table valori in più (target, spell...), che prevalgono su quelli letti
---@return table ctx
function NS:BuildContext(extra)
	local ctx = {}
	ctx.player = PlayerName()
	local classLoc, class = SafeCall(UnitClass, "player")
	local raceLoc, race = Compat:UnitRace("player")
	ctx.class, ctx.race = class, race
	ctx.faction = SafeCall(UnitFactionGroup, "player")
	ctx.sex = (SafeCall(UnitSex, "player") == 3) and "female" or "male"
	ctx.classLocal = LocalName("classNames", class, classLoc)
	ctx.raceLocal = LocalName("raceNames", race, raceLoc)
	ctx.factionLocal = LocalName("factionNames", ctx.faction, ctx.faction)
	ctx.level = SafeCall(UnitLevel, "player")
	-- scelte dell'utente: la profondità stilistica pesa le frasi, l'intensità si può usare nelle condizioni
	if self.db then ctx.depth, ctx.intensity = self.db.proseDepth, self.db.intensity end
	-- il carattere: solo i tratti impostati (scelta > Total RP 3 > dati di gioco); vuoto = profilo neutro. Una
	-- tabella condivisa e in sola lettura: la leggono le condizioni, il fattore P e il StyleResolver (Systems/Personality.lua)
	if self.Personality then
		ctx.soul = self.Personality:Effective()
		-- #124 (D17): the culture of origin the user chose by hand, never deduced from race or class; nil when not chosen
		ctx.culture = self.Personality:Culture()
	end
	-- lo stato emotivo (R4, Systems/Emotion.lua): emozioni sopra la soglia e la dominante; nil se il modulo è spento
	if self.Emotion then ctx.emotion = self.Emotion:Context() end

	local hp, hpMax = SafeCall(UnitHealth, "player"), SafeCall(UnitHealthMax, "player")
	if hp and hpMax and hpMax > 0 then ctx.hp = hp / hpMax end

	ctx.combat = Flag(UnitAffectingCombat, "player") or Flag(InCombatLockdown)
	ctx.dead = Flag(UnitIsDeadOrGhost, "player")
	ctx.ghost = Flag(UnitIsGhost, "player")
	ctx.resting = Flag(IsResting)
	ctx.indoors = Flag(IsIndoors)
	ctx.mounted = Flag(IsMounted)
	ctx.swimming = Flag(IsSwimming)
	ctx.stealth = Flag(IsStealthed)

	local inInstance, instanceType = SafeCall(IsInInstance)
	ctx.instance = inInstance == true and instanceType ~= "none"
	ctx.instanceType = instanceType or "none"
	ctx.group = Flag(IsInRaid) and "raid" or (Flag(IsInGroup) and "party" or "solo")

	ctx.zone = SafeCall(GetRealZoneText) or SafeCall(GetZoneText)
	ctx.subzone = SafeCall(GetSubZoneText)
	if ctx.subzone == "" then ctx.subzone = nil end
	ctx.mood = ctx.zone and self.zoneMoods[NS.Lower(ctx.zone)]
	if ctx.resting and not ctx.mood then ctx.mood = "town" end
	-- il luogo (S6c, Systems/Place.lua): uiMapID, tag e temi, territorio, istanza, scontro con un boss, ruolo nel gruppo.
	-- Va letto prima della memoria, che riconosce il luogo dalla sua chiave stabile (issue #31).
	if self.Place then
		ctx.place = self.Place:Read(ctx)
		ctx.placeTraits = self.Place.Traits(ctx.place)
		-- FX-3 (#335): the English names of the place, for the rules written with them on a client in another language
		ctx.zoneName, ctx.subzoneName = ctx.place.zoneName, ctx.place.subzoneName
		ctx.mood = ctx.mood or ctx.place.mood
	end
	-- la memoria: solo ricordi veri (prima visita, ritorno, esito dell'ultima visita, flag). nil se il modulo è spento
	-- (Systems/LivingMemory.lua); le condizioni di memoria sono allora sempre false.
	if self.LivingMemory then ctx.memory = self.LivingMemory:Context(ctx) end
	-- gli archi (S9, Systems/StoryArcs.lua): quali sono chiusi (condizione arcDone); la vista `ctx.arc` di un arco
	-- la danno i suoi passi e le sue battute (extra.arc)
	if self.StoryArcs then ctx.arcs = self.StoryArcs:Context() end

	local h = SafeCall(GetGameTime)
	ctx.hour = h
	-- giorno e notte dal client (C_DateAndTime.IsDayTime, #93): nil se il client non lo dice; allora l'ora del giorno
	-- ricade sulle soglie fisse di prima. L'alba e il tramonto sono le ore di transizione (Systems/World.lua).
	ctx.isDay = Compat:IsDayTime()
	-- #403: with the hour and the day flag both unknown the time of day is unknown (nil), never "day"
	if self.World then
		ctx.time = self.World:TimeOfDay(type(h) == "number" and h or nil, ctx.isDay)
	else
		ctx.time = type(h) == "number" and TimeOfDay(h) or nil
	end

	-- il mondo (R3, Systems/World.lua): meteo, punto di riferimento, missioni, reputazione, volo
	if self.World then self.World:Context(ctx) end

	if Flag(UnitExists, "target") then ReadTarget(ctx) end

	-- le relazioni: il rapporto con la persona dell'interazione (NPC aperto o bersaglio), se l'addon la conosce
	-- (Systems/Relationships.lua). Il soggetto si può dare con extra.relationSubject = { kind, id }.
	if self.Relationships then self.Relationships:Context(ctx, extra) end
	-- l'interlocutore (S6c, Systems/Interlocutor.lua): chi incontriamo, con ruolo, personalità e azioni recenti
	if self.Interlocutor then self.Interlocutor:Context(ctx, extra) end

	for k, v in pairs(extra or {}) do ctx[k] = v end
	-- segnaposto {other} {otherrole} {otherrace} {otherclass} {instance} {encounter}, anche con ctx.other/place dati
	if self.Interlocutor then self.Interlocutor.Flatten(ctx) end
	if self.Place then self.Place.Flatten(ctx) end

	if ctx.spell then
		local kind, element = self:ClassifySpell(ctx.spell)
		ctx.spellKind = ctx.spellKind or kind
		-- una benda o un veleno non sono magia: l'elemento è fisico, non quello della classe (C0g, ADR 0054)
		ctx.element = ctx.element or element or (MUNDANE[ctx.spellKind] and "physical") or self.classElement[class]
			or "physical"
	end
	return ctx
end
