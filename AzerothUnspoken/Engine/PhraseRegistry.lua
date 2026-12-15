-- Azeroth Unspoken: registro delle regole, dei testi, delle cornici e del vocabolario (schema v2).
-- Il motore non contiene testi: legge solo ciò che i pacchetti registrano con RegisterPack.
-- Le regole (evento, voce, registro, profondità, peso, condizioni) sono separate dai testi per lingua;
-- ogni id può avere più varianti in ogni lingua. Il formato vecchio (phrases = { { it=, en= } }) si converte qui.
local ADDON, NS = ...
local Engine = {}
NS.Engine = Engine

-- In-memory format (#84, ADR 0024): a variant is a plain string in the common case (valid text, no depth of its own,
-- written by the pack that owns the rule, frame or vocabulary entry). Only the rare variants that need more (an empty
-- or non-string text kept for the validator, a depth of their own, a text added by another pack) are AUVariant tables.
-- Read variants only through Engine.VariantText, VariantOk, VariantDepth and VariantPack.

---@class AUVariant una variante che non si può tenere come semplice stringa
---@field t string testo, con i segnaposto
---@field ok boolean false se vuota o non è una stringa (resta nel registro per il validatore)
---@field depth? table<string, boolean> profondità per cui la variante è scritta; assente = tutte
---@field pack string pacchetto che l'ha registrata
---@field raw? string tipo del valore quando non è una stringa (per il validatore)

---@alias AUVariantValue string|AUVariant

---@class AUPhrase una frase registrata: la regola e i suoi testi
---@field id string
---@field pack string pacchetto proprietario della regola
---@field events string[] eventi in cui può comparire
---@field category string
---@field speaker "narrator"|"inner"|"character"|"npc"
---@field form "say"|"emote" say = parlata, emote = narrativa in terza persona (senza il nome)
---@field styles string[] registri (GDD §5.1); il primo è quello principale
---@field depth? table<string, boolean> profondità per cui la frase è scritta; assente = tutte
---@field depthList? any[] profondità come le ha scritte il pacchetto, solo se l'insieme depth non le dice tutte (validatore)
---@field tags table<string, boolean> tag descrittivi e di affinità ("temperament:stoic", "req:", "not:", "topic:"): vedi Engine/Traits.lua
---@field weight number
---@field cooldown? number secondi prima che la frase possa tornare
---@field when? table condizioni (alias: conditions)
---@field spec integer numero di condizioni: le frasi più specifiche pesano di più
---@field text table<string, AUVariantValue[]> [codice lingua breve] = varianti
---@field legacy? boolean convertita dal formato vecchio
---@field ord integer ordine di registrazione: l'indice di selezione unisce i suoi gruppi in quest'ordine (#83)
---@field tier? integer explicit specificity tier (#89); read the tier with Engine.Tier(p)
---@field theme? string theme of the phrase (#90), from Engine.THEMES
---@field motifs? string[] concrete images of the phrase (#90, at most three), from Engine.MOTIFS
---@field kind? "monologue"|"stanzas" a monologue (#99): no texts of its own, it chains the whole phrases in `parts`;
---or a song of interchangeable stanzas (#127, ADR 0043): in each language its first variant is the frame (the
---attribution and the refrain, with {stanzas} where the stanzas go), the others are the stanzas in their declared order
---@field parts? string[] ids of the two or three whole phrases of a monologue, in the order they are said
---@field order? "fixed"|"free" free: the parts after the first may come in any order (monologue only)
---@field chainable? true|"only" the phrase may be a part of a monologue; "only" = never said on its own
---@field situational? true the conditions ask a composite situation (#100): a line written for that situation
---@field genre? string #119: the literary form (Engine.GENRES): verse, song, formula, epigraph, prose, tale
---@field purpose? string #119: what the piece is for (Engine.PURPOSES): remember, mourn, amuse, accompany...
---@field origin? string #119: common | personal | culture:<people> (D17: the culture the user chooses, never the race)
---@field show? integer #127: how many stanzas of a song with `kind = "stanzas"` are said (1 or 2)
-- events, styles, tags, motifs e depth sono condivisi tra le frasi con gli stessi valori (#84): sola lettura.

---@class AURegistryEntry la regola di una frase nel formato v2
---@field event string|string[]
---@field category? string se manca si usa quella dell'evento
---@field speaker? string narrator | inner | character | npc
---@field form? string say | emote (predefinito: emote per il narratore, say per le altre voci)
---@field styles? string[]
---@field depth? string|string[] natural | literary | elevated
---@field tags? string[] descrittivi ("wry") o di affinità con i tratti del Character Soul (vedi PACK_FORMAT.md)
---@field weight? number
---@field cooldown? number
---@field conditions? table
---@field tier? integer|string explicit specificity tier (#89); absent = deduced from the conditions
---@field theme? string one theme (#90)
---@field motifs? string[] zero to three motifs (#90)
---@field kind? "monologue"|"stanzas" #99: a monologue made of the whole phrases in `parts`; #127: a song of stanzas
---@field parts? string[] #99: two or three ids of chainable phrases
---@field order? "fixed"|"free" #99: the order of the parts after the first (default fixed)
---@field chainable? boolean|"only" #99: the phrase may be a part of a monologue; "only" = only as a part
---@field genre? string #119: verse | song | formula | epigraph | prose | tale (a literary form)
---@field purpose? string #119: remember | mourn | amuse | accompany | bless | warn | advise | celebrate
---@field origin? string #119: common | personal | culture:<people>
---@field show? integer #127: with kind = "stanzas", the stanzas said each time (1 or 2, default 1)

Engine.packs = {}       -- [id] = pacchetto
Engine.packOrder = {}
-- #138 (column store, ADR 0024): a rule is a number, its ord; byEvent and the index hold ords, byId gives views
Engine.byEvent = {}     -- [evento] = { ord, ... }, tutte le regole dell'evento in ordine di registrazione
Engine.index = {}       -- [evento][forma][chiave] = { ord, ... }: indice di selezione per luogo (#83, vedi Candidates)
Engine.nextOrd = 0      -- ordine di registrazione dell'ultima frase
Engine.frames = {}      -- [evento o "*"] = { cornice, ... }
-- #123 (ADR 0044): the recall and reading frames, apart from the emote frames: { recall = { frame, ... }, reading = { ... } }
Engine.loreFrames = { recall = {}, reading = {} }
Engine.vocab = {}       -- [nome] = { voce, ... }
Engine.events = {}      -- [evento] = { category, pack }
Engine.loadIssues = {}  -- problemi emersi in caricamento, per il validatore
Engine.pendingTexts = {} -- testi arrivati prima della loro regola: [id][lingua] = { varianti }
-- C0b (ADR 0049): an area built over several frames. While `staging` is set (Engine:BeginStaging) a new rule goes to
-- its own byEvent and index instead of the shared ones, so no pick sees a half-built area; Engine:EndStaging adds them
-- all at once. `Pause` is set by Core/Packs.lua only while it runs a build: the long loops (the rules of a pack, the
-- texts of a map, the rules of a dropped pack) call it between two entries, and it gives the frame back when the
-- frame's time is spent. Elsewhere both are nil and nothing changes.
Engine.staging = nil
Engine.Pause = nil

---------------------------------------------------------------------------
-- Vocabolari chiusi dello schema
---------------------------------------------------------------------------
-- Le quattro voci del GDD §5.3.
Engine.SPEAKERS = { narrator = true, inner = true, character = true, npc = true }

---D16 (#130, #163): a literary form (a verse, a song, an inscription) carries the tag `lore` or a `genre_*` tag and
---stays in the private narrator. The Chat Gateway and the validator both read this one definition.
---@param tag any
---@return boolean
function Engine.IsLiteraryTag(tag)
	return tag == "lore" or (type(tag) == "string" and tag:sub(1, 6) == "genre_")
end

---Whether a rule marks itself as a literary form: `tags` is a set (a registered rule) or a list (a record).
---@param tags? table
---@return boolean
function Engine.HasLiteraryTag(tags)
	if type(tags) ~= "table" then return false end
	for k, v in pairs(tags) do
		if Engine.IsLiteraryTag(type(k) == "string" and k or v) then return true end
	end
	return false
end

---Whether a registered rule is a literary form: a literary tag, the literary category, a genre (#119) or stanzas (#127).
---@param p? table
---@return boolean
function Engine.IsLiteraryRule(p)
	if type(p) ~= "table" then return false end
	return Engine.HasLiteraryTag(p.tags) or p.category == Engine.LITERARY_CATEGORY or p.genre ~= nil
		or p.kind == "stanzas"
end

-- Profondità stilistica (GDD §4.3), dalla più semplice alla più elevata.
Engine.DEPTH_ORDER = { "natural", "literary", "elevated" }
Engine.DEPTHS = { natural = true, literary = true, elevated = true }

-- Registri del GDD §5.1. Un pacchetto ne può aggiungere con NS:RegisterStyle.
Engine.STYLES = {
	ancient = true,     -- antico e contemplativo
	epic = true,        -- epico ed eroico
	tragic = true,      -- tragico e oscuro
	intimate = true,    -- intimo e riflessivo
	everyday = true,    -- quotidiano
	ironic = true,      -- ironico
	ceremonial = true,  -- cerimoniale
}

-- Il vecchio campo "tone" dei pacchetti, in italiano, diventa un registro.
Engine.TONE_STYLE = {
	epico = "epic", eroico = "epic", feroce = "epic", solenne = "ceremonial", oscuro = "tragic",
	malinconico = "intimate", ironico = "ironic", mistico = "ancient",
}

Engine.CATEGORIES = { combat = true, spellcraft = true, life = true, exploration = true, reflection = true, social = true,
	general = true }

-- Categories with their own pacing (#118, ADR 0042), filled by NS:RegisterCategory(id, def), Data/Themes.lua and the
-- packs (`categories = { id = def }`): CATEGORY_DEFS[id] = { budget = interventions per `window` seconds at intensity 50,
-- window = seconds, cooldown = seconds between two at intensity 50, minCooldown = seconds never shortened }. Such a
-- category paces its own phrases whatever the event they speak on (Pacing:Closed); the categories of Pacing.BUDGET
-- pace their events, as before.
Engine.CATEGORY_DEFS = {}
-- the category of the literary forms (#118, D15): rare, never in combat, never in public chat (D16), and the user's
-- setting "literary forms: never / rare / normal" (literary.frequency)
Engine.LITERARY_CATEGORY = "lore"

-- Literary metadata (#119, #120, ADR 0043): closed vocabularies of `genre` and `purpose`, filled by Data/Themes.lua and
-- by the packs (`literary = { genres = {}, purposes = {} }`), and the warnings of the validator: the genre x situation
-- matrix and the words that ask a condition (`matrix`, `words`). `origin` is `common`, `personal` or
-- `culture:<people>`; CULTURES is the list of peoples the user can choose (#124, ADR 0044, `literary.cultures`, in the
-- order of CULTURE_ORDER): while it is empty any lower-case name is accepted. CULTURE_FACTORS weighs a `culture:` piece
-- against the chosen culture (Systems/Personality.lua) and RECALL tunes the recall of a piece (Systems/Songbook.lua).
Engine.GENRES = {}
Engine.PURPOSES = {}
Engine.ORIGINS = { common = true, personal = true }
Engine.CULTURES = {}
Engine.CULTURE_ORDER = {}
Engine.CULTURE_FACTORS = { own = 1, heard = 1, other = 1 }
Engine.RECALL = { moments = {}, minAge = 0, learned = 1, favourite = 1 }
Engine.LITERARY_MATRIX = {}
Engine.LITERARY_WORDS = {}
-- genres whose words are fixed: no placeholder may change them (a song keeps its metre, a formula its words)
Engine.FIXED_GENRES = { song = true, formula = true }

-- Interchangeable stanzas (#127, ADR 0043, the one exception to ADR 0001): a song with `kind = "stanzas"` has, in each
-- language, a frame (its first variant: the attribution and the refrain, with STANZA_MARK where the stanzas go) and
-- STANZAS_MIN to STANZAS_MAX stanzas written together; `show` of them (1 or 2) are said, in their declared order.
Engine.STANZA_MARK = "{stanzas}"
Engine.STANZAS_MIN, Engine.STANZAS_MAX = 3, 6
Engine.STANZAS_SHOW_MAX = 2

-- Themes and motifs (#90, ADR 0029): closed vocabularies, filled by Data/Themes.lua and by the packs that declare
-- `themes = {}` or `motifs = {}`. The validator rejects a rule or a frame that names one not declared.
Engine.THEMES = {}
Engine.MOTIFS = {}
Engine.MAX_MOTIFS = 3

-- Specificity tiers (#89, ADR 0029), from the most generic to the most specific. A rule gets the tier of the most
-- specific condition it asks at the top level (or in `place`), unless it writes `tier` itself. A situation (a class, a
-- target, a memory, a relation) and a region or an atmosphere share tier 1: a line about the death of last visit must
-- not lose to a line about the forest. The condition `landmark` (R3b, #94) gives the landmark tier.
Engine.TIERS = { generic = 0, situation = 1, region = 1, zone = 2, subzone = 3, landmark = 4 }
Engine.TIER_NAMES = { [0] = "generic", "situation", "zone", "subzone", "landmark" }
Engine.MAX_TIER = 4
-- conditions that say where (`top` = top level of the conditions, `place` = inside `place`) and the tier they give
Engine.TIER_CONDITIONS = {
	top = { landmark = 4, subzone = 3, zone = 2, mood = 1, instance = 1, instanceType = 1 },
	place = { subzone = 3, zone = 2, mapID = 2, continent = 1, tags = 1, mood = 1, territory = 1, capital = 1,
		friendlyCapital = 1, hostileCapital = 1, instanceType = 1 },
}
-- conditions that do not make a rule more specific: chance, the user's settings and exclusions; and the character's
-- mood and personality (R4): a line for a worried or a stoic character competes by weight with the others of its place
Engine.TIER_NEUTRAL = { chance = true, depth = true, intensityMin = true, intensityMax = true, ["not"] = true,
	emotion = true, emotionMin = true, emotionMax = true, traitMin = true, traitMax = true }

-- Data of the direction (#91), filled by Data/Themes.lua and by the packs (`quotas = {}`, `hunger = {}`):
-- QUOTAS[category] = { share = 0..1, window = interventions, span = seconds }, HUNGER[category] = { factor, after }
Engine.QUOTAS = {}
Engine.HUNGER = {}

-- Composite situations (#100, ADR 0032), filled by Data/Themes.lua and by the packs (`situations = {}`). When the
-- candidates of a moment, together with the events offered in the last seconds, match a situation, the Director puts
-- its id in ctx.situation and the lines written for it (condition `situation`) are tried first. Each definition:
-- { lead = event that speaks, with = { events all required }, withAny = { events, one required }, within = seconds,
--   when = { conditions on the context of the lead } }. SITUATION_ORDER keeps the declaration ids sorted.
Engine.SITUATIONS = {}
Engine.SITUATION_ORDER = {}
Engine.SITUATION_WITHIN = 30   -- seconds, when a situation does not say

-- Monologues (#99, ADR 0032): two or three whole phrases said as one intervention
Engine.MONOLOGUE_MIN_PARTS = 2
Engine.MONOLOGUE_MAX_PARTS = 3

-- Eventi di base e la loro categoria. Un pacchetto ne aggiunge con NS:RegisterEvent o con `events = {}`.
local BASE_EVENTS = {
	battle = "combat", threat = "combat", victory = "combat", lowhp = "combat", attack = "combat",
	heal = "spellcraft", buff = "spellcraft", rezother = "spellcraft",
	death = "life", rez = "life", levelup = "life",
	zone = "exploration", travel = "exploration",
	muse = "reflection", pray = "reflection",
	greet = "social", farewell = "social", toast = "social", thanks = "social", jest = "social",
}
for ev, cat in pairs(BASE_EVENTS) do Engine.events[ev] = { category = cat, pack = "core" } end

---------------------------------------------------------------------------
-- Utilità
---------------------------------------------------------------------------
local function AsList(v)
	if type(v) == "table" then return v end
	return { v }
end
Engine.AsList = AsList

local function ToSet(v)
	if v == nil then return nil end
	local set = {}
	for _, x in ipairs(AsList(v)) do
		if type(x) == "string" then set[x] = true end
	end
	return set
end

local function SortedKeys(t)
	local keys = {}
	for k in pairs(t) do table.insert(keys, k) end
	table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
	return keys
end
Engine.SortedKeys = SortedKeys

-- codice breve di una lingua: "it" e "itIT" -> "it"; nil se non è un codice lingua
-- (classi esplicite: %a e %u dipendono dalle impostazioni locali)
local function LangCode(k)
	if type(k) ~= "string" then return nil end
	if k:match("^[a-z][a-z]$") then return k end
	if k:match("^[a-z][a-z][A-Z][A-Z]$") then return k:sub(1, 2) end
	return nil
end
Engine.LangCode = LangCode

local function Issue(pack, code, id, msg)
	table.insert(Engine.loadIssues, { pack = pack and pack.id or pack, code = code, id = id, msg = msg })
end

-- #436: a finite number (not NaN, not infinity)
local function Finite(v)
	return type(v) == "number" and v == v and v ~= math.huge and v ~= -math.huge
end
Engine.Finite = Finite

-- #357, #436: the weight and the cooldown of a rule, a frame or a vocabulary entry, checked the same way. A weight is a
-- finite number above 0 (default 1); a cooldown a finite number from 0 (default none). A bad value is reported to the
-- validator and replaced by the default, so the selection never meets a string, NaN or infinity.
local function CheckWeight(pack, id, weight)
	if weight ~= nil and not (Finite(weight) and weight > 0) then
		Issue(pack, "badWeight", id, ("invalid weight '%s'"):format(tostring(weight)))
		weight = nil
	end
	return weight or 1
end

local function CheckCooldown(pack, id, cooldown)
	if cooldown ~= nil and not (Finite(cooldown) and cooldown >= 0) then
		Issue(pack, "badCooldown", id, ("invalid cooldown '%s'"):format(tostring(cooldown)))
		cooldown = nil
	end
	return cooldown
end

-- numero di condizioni: le frasi più specifiche pesano di più
local function Specificity(when)
	if type(when) ~= "table" then return 0 end
	local n = 0
	for k, v in pairs(when) do
		if (k == "other" or k == "place") and type(v) == "table" then
			-- sotto-tabelle dell'interlocutore e del luogo (S6c): conta ogni campo
			for _ in pairs(v) do n = n + 1 end
		elseif k ~= "chance" and not (k == "lastVisitBad" and v == false) then
			-- #98: lastVisitBad = false only keeps a light return line away from a bad visit; it does not make it
			-- more specific (nor heavier) than it was
			n = n + 1
		end
	end
	return n
end

---The specificity tier the conditions give a rule (#89): the most specific place condition at the top level or in
---`place` (subzone 3, zone or map 2), else 1 if a region, an atmosphere or any other condition narrows the moment,
---else 0.
---Conditions under `not` say where a rule does not go, so they never make it more specific.
---@param when? table
---@return integer
function Engine.TierOf(when)
	if type(when) ~= "table" then return 0 end
	local tier = 0
	for k, v in pairs(when) do
		local t = Engine.TIER_CONDITIONS.top[k]
		if t then
			if t > tier then tier = t end
		elseif k == "place" and type(v) == "table" then
			for pk in pairs(v) do
				local pt = Engine.TIER_CONDITIONS.place[pk] or (Engine.TIER_NEUTRAL[pk] and 0 or 1)
				if pt > tier then tier = pt end
			end
		elseif not Engine.TIER_NEUTRAL[k] and tier < 1 then
			tier = 1
		end
	end
	return tier
end

---The main register of a rule (its first one), used by the differentiation of registers. It is not stored: a rule
---table with one field less keeps its size now that rules have a theme and motifs (#90, ADR 0029).
---@param p table rule, frame or vocabulary entry
---@return string?
function Engine.Tone(p)
	local s = p.styles
	return s and s[1]
end

-- deduced tiers, by conditions table (each rule has its own): computed once, freed with the rule
local tierCache = setmetatable({}, { __mode = "k" })

---The specificity tier of a rule (#89): 0 generic, 1 situation or region, 2 zone, 3 subzone, 4 landmark. The
---explicit `tier` of the rule, or the one its conditions give.
---@param p table|integer rule: a view, a frame or an ord (#138)
---@return integer
function Engine.Tier(p)
	local when
	if type(p) == "number" then
		local t = Engine.R.shape[p].tier
		if t then return t end
		when = Engine.R.when[p]
	else
		if p.tier then return p.tier end
		when = p.when
	end
	if type(when) ~= "table" then return 0 end
	local t = tierCache[when]
	if not t then
		t = Engine.TierOf(when)
		tierCache[when] = t
	end
	return t
end

-- an explicit tier: a number 0-4 or a name of Engine.TIERS; nil if it is not one
local function ExplicitTier(v)
	if type(v) == "string" then return Engine.TIERS[v] end
	if type(v) == "number" and v == math.floor(v) and v >= 0 and v <= Engine.MAX_TIER then return v end
	return nil
end

local function Blank(s)
	return type(s) ~= "string" or not s:find("[^ \t\r\n]")
end

-- Tabelle condivise (#84): molte regole hanno gli stessi eventi, registri, tag e profondità; se ne tiene una sola copia
-- per valore. Nessuno le modifica dopo la registrazione.
local EMPTY_SET = {}
local sharedLists, sharedSets = {}, {}

local function SharedList(list)
	if list == nil then return nil end
	for _, x in ipairs(list) do
		if type(x) ~= "string" then return list end   -- valori strani (per il validatore): copia propria
	end
	local key = table.concat(list, "\31") .. "\31" .. #list
	local found = sharedLists[key]
	if found then return found end
	sharedLists[key] = list
	return list
end

local function SharedSet(set)
	if set == nil then return nil end
	if next(set) == nil then return EMPTY_SET end
	local key = table.concat(SortedKeys(set), "\31")
	local found = sharedSets[key]
	if found then return found end
	sharedSets[key] = set
	return set
end

-- a short number for each table used in a key (never reused), so a key names the shared lists and sets above by
-- identity without their long addresses
local tableIds, lastTableId = setmetatable({}, { __mode = "k" }), 0

-- A value as a key part: its type and an exact text (numbers with 17 digits, so two different weights never meet;
-- tables by identity, which is enough for the shared lists and sets above)
local function KeyPart(v)
	local t = type(v)
	if t == "number" then
		-- whole numbers (the usual weights, cooldowns and specificity) are exact in the short form
		if v == math.floor(v) and v > -1e14 and v < 1e14 then return "n" .. v end
		return "n" .. ("%.17g"):format(v)
	end
	-- #438: a string with its length, so a value with "," or "=" never reads as two parts of another key
	if t == "string" then return "s" .. #v .. ":" .. v end
	if v == nil then return "-" end
	if t == "table" then
		local id = tableIds[v]
		if not id then
			lastTableId = lastTableId + 1
			id = lastTableId
			tableIds[v] = id
		end
		return "t" .. id
	end
	return t:sub(1, 1) .. tostring(v)
end

-- Interned conditions (#138, ADR 0024): rules with the same conditions share one table (a large archive repeats
-- `{ combat = true }` or `{ zone = "Duskwood" }` thousands of times). Only plain data is interned: a table with a
-- function, or keys that are not strings or numbers, stays the rule's own. Nobody changes conditions after the
-- registration. The tables count their rules, so the conditions of a dropped pack go with it (DropPack): not weak
-- tables, which the collector would walk whole at every cycle while 50,000 rules register.
local sharedWhens, whenRules = {}, {}

-- numbers before strings, each in its natural order
local function KeyOrder(a, b)
	if type(a) ~= type(b) then return type(a) == "number" end
	return a < b
end

local function WhenKey(v, depth)
	local t = type(v)
	if t ~= "table" then
		if t == "string" or t == "number" or t == "boolean" then return KeyPart(v) end
		return nil
	end
	if depth > 8 then return nil end
	-- the common case, one condition with a plain value ({ zone = "Duskwood" }, { combat = true }): no lists to sort
	local k1, v1 = next(v)
	if k1 ~= nil and next(v, k1) == nil and type(v1) ~= "table" then
		local kt, sub = type(k1), WhenKey(v1, depth + 1)
		if (kt == "string" or kt == "number") and sub then return "{" .. KeyPart(k1) .. "=" .. sub .. "}" end
		return nil
	end
	local keys = {}
	for k in pairs(v) do
		local kt = type(k)
		if kt ~= "string" and kt ~= "number" then return nil end
		table.insert(keys, k)
	end
	if #keys > 1 then table.sort(keys, KeyOrder) end
	local parts = {}
	for i, k in ipairs(keys) do
		local sub = WhenKey(v[k], depth + 1)
		if not sub then return nil end
		parts[i] = KeyPart(k) .. "=" .. sub
	end
	return "{" .. table.concat(parts, ",") .. "}"
end

local function SharedWhen(when)
	if type(when) ~= "table" then return when end
	local key = WhenKey(when, 1)
	if not key then return when end
	local found = sharedWhens[key]
	if found then
		whenRules[key] = whenRules[key] + 1
		return found
	end
	sharedWhens[key], whenRules[key] = when, 1
	return when
end

-- a rule leaves its conditions (DropPack)
local function ReleaseWhen(when)
	local key = type(when) == "table" and WhenKey(when, 1)
	if not key or sharedWhens[key] ~= when then return end
	whenRules[key] = whenRules[key] - 1
	if whenRules[key] <= 0 then sharedWhens[key], whenRules[key] = nil, nil end
end

-- Shared rule shapes (#138, ADR 0024): the fields that repeat across rules (pack, events, voice, form, category, depth,
-- weight, cooldown, specificity, tier, the monologue fields, the literary metadata of #119 and #127) live in one shape
-- per distinct combination, which is the
-- rule's metatable (__index = shape). The rule table keeps what is its own or nearly so: id, text, when (shared, see
-- above), ord, and its registers, tags, theme and motifs, whose combinations are almost unique in written content (the
-- base packs: 1,169 rules would make 1,104 shapes with them), so a rule fills the eight slots of its hash part instead
-- of sixteen. Reading p.speaker is unchanged for every caller; pairs(p) shows only the rule's own fields. A write to a
-- shape field gives the rule a private copy of its shape first (copy on write), so it never changes the other rules of
-- the shape. The shape is also part of the key the selection memoizes by (WeightedSelector, per pick).
Engine.SHAPE_FIELDS = { "pack", "events", "speaker", "form", "category", "depth", "depthList", "weight", "cooldown", "spec",
	"tier", "kind", "parts", "order", "chainable", "situational", "legacy", "genre", "purpose", "origin", "show",
	"twinOf" }   -- twinOf (#122): the piece a `lore_test` twin of the Versi pack stands for, written on its view
local SHAPE_FIELD = {}
for _, k in ipairs(Engine.SHAPE_FIELDS) do SHAPE_FIELD[k] = true end
local shapes, shapeRules = {}, {}   -- [key] = shape, [key] = rules that use it (released by DropPack)

local ShapeWrite
-- a new shape table (not interned) with the fields of `from`
local function NewShape(from)
	local s = { __newindex = ShapeWrite }
	for _, k in ipairs(Engine.SHAPE_FIELDS) do s[k] = from[k] end
	s.__index = s
	return s
end

-- C0e (ADR 0052): the tiers of a group of the index, made when a pick first needs them (Engine.Split). A group only
-- grows at its end (AddToIndex, EndStaging), so a split extends itself with the new rules; a pack hidden (HidePack)
-- takes rules out of a group, and its split is made again; a view that changes the tier or `situational` of a rule
-- (tests, tools) makes every split again. Weak keys: a group no longer in the index takes its tiers with it.
local splits = setmetatable({}, { __mode = "k" })
local SPLIT_FIELDS = { tier = true, situational = true }
-- C0j (ADR 0057): a group of at least SPLIT_EAGER rules keeps its split as rules join it (AddToIndex, EndStaging) and
-- leave it (HidePack), so no pick splits a large group: the first pick of an event no longer walks its pools, and a
-- dropped area no longer makes the next pick split the generic group again. A smaller group is split when a pick
-- first reads it, as before: at most SPLIT_EAGER rules.
Engine.SPLIT_EAGER = 64

-- __newindex of every shape: the key is not in the rule table. A view of a rule (#138) writes the new shape to the
-- column too, so the selection sees it
ShapeWrite = function(p, k, v)
	if SHAPE_FIELD[k] then
		local old = getmetatable(p)
		local own = NewShape(old)
		own[k] = v
		setmetatable(p, own)
		local r = rawget(p, "ord")
		if r and Engine.R.shape[r] == old then Engine.R.shape[r] = own end
		if r and SPLIT_FIELDS[k] then splits = setmetatable({}, { __mode = "k" }) end
	else
		rawset(p, k, v)
	end
end

local keyParts = {}
local function ShapeKey(fields)
	for i, k in ipairs(Engine.SHAPE_FIELDS) do
		-- a table counts by identity: depthList, the rule's own list (validator only), gives it a shape of its own
		local v = fields[k]
		if v == nil then
			keyParts[i] = "-"
		elseif type(v) == "string" then
			keyParts[i] = "s" .. v
		else
			keyParts[i] = KeyPart(v)
		end
	end
	return table.concat(keyParts, "\31")
end

local function Shape(fields)
	local key = ShapeKey(fields)
	local s = shapes[key]
	if s then
		shapeRules[key] = shapeRules[key] + 1
	else
		s = NewShape(fields)
		shapes[key], shapeRules[key] = s, 1
	end
	return s
end

-- a rule leaves its shape (DropPack); a private copy (copy on write) is not interned
local function ReleaseShape(s)
	if not s then return end
	local key = ShapeKey(s)
	if shapes[key] ~= s then return end
	shapeRules[key] = shapeRules[key] - 1
	if shapeRules[key] <= 0 then shapes[key], shapeRules[key] = nil, nil end
end

---The shape of a rule (#138): the table of the fields it shares with other rules, or nil for a table that was not
---registered with AddEntry (frames, vocabulary, test fixtures).
---@param p table
---@return table?
function Engine.ShapeOf(p)
	local s = getmetatable(p)
	return (type(s) == "table" and s.__newindex == ShapeWrite) and s or nil
end

---How many shapes and shared conditions tables are interned now (tests, /au prof).
---@return integer shapes
---@return integer conditions
function Engine.InternCounts()
	local a, b = 0, 0
	for _ in pairs(shapes) do a = a + 1 end
	for _ in pairs(sharedWhens) do b = b + 1 end
	return a, b
end

---------------------------------------------------------------------------
-- Column store (#138, ADR 0024): no table per rule
---------------------------------------------------------------------------
-- A rule is a number, its ord (order of registration). Its fields are columns indexed by ord, in Engine.R: id, shape
-- (the shared fields above: the voice of rule r is R.shape[r].speaker), when, styles, tags, theme, motifs and impure.
-- Its texts are in one flat array per language, Engine.TX[lang].v: the variants of a rule in one language are
-- contiguous, and TX[lang].at[r] = count * TEXT_SPAN + first slot (Engine.TextRange). At 50,000 rules this saves the
-- rule table, its text table and one list of variants per language: about 600 bytes a rule.
-- The selection (WeightedSelector) reads the columns. Everything else reads a rule through a view, Engine.Rule(r) or
-- Engine.byId[id]: a table like the rule tables before #138 (own fields id, ord, when, styles, tags, theme, motifs,
-- impure and text = { [lang] = variants }, the shape as metatable), made on demand and kept while something holds it
-- (a weak cache), so one rule gives one view. A view is read-only except for the shape fields (a test that changes a
-- cooldown): they write the column too (copy on write, as before). Its text lists are copies: texts are added with
-- AddTexts. Engine:Rules(), Engine:EventRules(ev) and Engine:PackIds(packId) list rules for tools and tests; pairs()
-- over byId shows nothing.
local ID, SHAPE, WHEN, STYLES, TAGS, THEME, MOTIFS, IMPURE = {}, {}, {}, {}, {}, {}, {}, {}
Engine.R = { id = ID, shape = SHAPE, when = WHEN, styles = STYLES, tags = TAGS, theme = THEME, motifs = MOTIFS,
	impure = IMPURE }
local ordOf = {}        -- [id] = ord
Engine.ordOf = ordOf
-- [short language code] = { v = { variant, ... }, at = { [ord] = count * TEXT_SPAN + first }, top = last slot used,
-- dead = slots freed (false) below top }
Engine.TX = {}
local TEXT_SPAN = 4294967296   -- 2^32: first < 2^32, count * 2^32 + first stays exact in a double
Engine.TEXT_SPAN = TEXT_SPAN
Engine.TEXT_COMPACT = 4096     -- freed slots of a language beyond which, when they are half of it, the array is rebuilt

local views = setmetatable({}, { __mode = "v" })

---The ord of the rule with this id, or nil.
---@param id string
---@return integer?
function Engine.OrdOf(id)
	return ordOf[id]
end

---The id of a rule (an ord), or of a view, frame or vocabulary entry.
---@param e integer|table
---@return string?
function Engine.IdOf(e)
	if type(e) == "number" then return ID[e] end
	return e and e.id
end

---Where the variants of rule r in a language are: the flat array, the first slot and how many (0 when there is none).
---@param r integer
---@param lang string short code
---@return table? v
---@return integer first
---@return integer count
function Engine.TextRange(r, lang)
	local s = Engine.TX[lang]
	local at = s and s.at[r]
	if not at then return s and s.v, 0, 0 end
	local first = at % TEXT_SPAN
	return s.v, first, (at - first) / TEXT_SPAN
end

---How many variants rule r has in a language.
---@param r integer
---@param lang string
---@return integer
function Engine.TextCount(r, lang)
	local _, _, n = Engine.TextRange(r, lang)
	return n
end

---The variants of rule r in a language, as a new list (nil when there is none): for tools, tests and the composing of
---the chosen phrase, not for the check of every candidate.
---@param r integer
---@param lang string
---@return AUVariantValue[]?
function Engine.TextList(r, lang)
	local v, first, n = Engine.TextRange(r, lang)
	if n == 0 then return nil end
	local out = {}
	for i = 1, n do out[i] = v[first + i - 1] end
	return out
end

---The languages rule r has texts in (sorted), even an empty list kept for the validator.
---@param r integer
---@return string[]
function Engine.TextLangs(r)
	local out = {}
	for lang, s in pairs(Engine.TX) do
		if s.at[r] then table.insert(out, lang) end
	end
	table.sort(out)
	return out
end

-- the text table of a view: { [lang] = copy of the variants }
local function TextTable(r)
	local out = {}
	for lang, s in pairs(Engine.TX) do
		if s.at[r] then out[lang] = Engine.TextList(r, lang) or {} end
	end
	return out
end

---The view of rule r (see above), or nil if no rule has that ord. A table (a view, a frame) comes back as it is.
---@param r integer|table
---@return AUPhrase?
function Engine.Rule(r)
	if type(r) ~= "number" then return r end
	local p = views[r]
	if p then return p end
	local shape = SHAPE[r]
	if not shape then return nil end
	p = setmetatable({ id = ID[r], ord = r, when = WHEN[r], styles = STYLES[r], tags = TAGS[r], theme = THEME[r],
		motifs = MOTIFS[r], impure = IMPURE[r], text = TextTable(r) }, shape)
	views[r] = p
	return p
end

-- byId: the view of the rule with that id (read-only; pairs shows nothing, use Engine:Rules)
Engine.byId = setmetatable({}, {
	__index = function(_, id)
		local r = ordOf[id]
		return r and Engine.Rule(r)
	end,
	__newindex = function() error("Engine.byId is read-only: rules are registered with AddEntry (#138)", 2) end,
})

---Every registered rule in order of registration: for id, p in Engine:Rules() do ... end (p is a view).
---@return fun(): string?, AUPhrase?
function Engine:Rules()
	local r, top = 0, self.nextOrd
	return function()
		repeat r = r + 1 until r > top or SHAPE[r]
		if r > top then return nil end
		return ID[r], Engine.Rule(r)
	end
end

---The rules of an event as views, in order of registration (a new list; empty when the event has none).
---@param event string
---@return AUPhrase[]
function Engine:EventRules(event)
	local out = {}
	for i, r in ipairs(self.byEvent[event] or EMPTY_SET) do out[i] = Engine.Rule(r) end
	return out
end

---The ids of the rules a pack registered, in order of registration (a new list).
---@param packId string
---@return string[]
function Engine:PackIds(packId)
	local out, pack = {}, self.packs[packId]
	if not (pack and pack.first) then return out end
	for r = pack.first, pack.last do
		local s = SHAPE[r]
		if s and s.pack == packId then table.insert(out, ID[r]) end
	end
	return out
end

-- the store of a language, made when missing
local function TextStore(lang)
	local s = Engine.TX[lang]
	if not s then
		s = { v = {}, at = {}, top = 0, dead = 0 }
		Engine.TX[lang] = s
	end
	return s
end

-- rebuilds the flat array of a language without its freed slots, the variants of each rule in their order
local function CompactTexts(s)
	local v, at, nv, nat, k = s.v, s.at, {}, {}, 0
	for r = 1, Engine.nextOrd do
		local a = at[r]
		if a then
			local first = a % TEXT_SPAN
			local n = (a - first) / TEXT_SPAN
			nat[r] = n * TEXT_SPAN + k + 1
			for i = 0, n - 1 do nv[k + 1 + i] = v[first + i] end
			k = k + n
		end
	end
	s.v, s.at, s.top, s.dead = nv, nat, k, 0
end

-- frees the variants of rule r in a language (DropPack)
local function FreeTexts(s, r)
	local a = s.at[r]
	if not a then return end
	local first = a % TEXT_SPAN
	local n = (a - first) / TEXT_SPAN
	for i = first, first + n - 1 do s.v[i] = false end
	s.at[r], s.dead = nil, s.dead + n
end

-- the slots freed at the top of the array go back to it; the array is rebuilt when they are many. C0b: a pause every
-- 1,024 slots (Engine.Pause, a change of area spread over frames)
local function TrimTexts(s)
	local pause, n = Engine.Pause, 0
	while s.top > 0 and s.v[s.top] == false do
		s.v[s.top], s.top, s.dead = nil, s.top - 1, s.dead - 1
		n = n + 1
		if pause and n % 1024 == 0 then pause() end
	end
	if s.dead > Engine.TEXT_COMPACT and s.dead * 2 > s.top then CompactTexts(s) end
end

-- the variants of rule r in a language as a list, the empty list when there are none (AppendVariant compares with them)
local function TextsOrEmpty(r, lang)
	return Engine.TextList(r, lang) or {}
end

-- adds variants to rule r in a language: the rule's variants stay contiguous, at the top of the array (a block that is
-- not at the top moves there first; its old slots are freed)
local function AppendRuleVariants(r, lang, vars)
	local s = TextStore(lang)
	local a = s.at[r]
	local first, n = s.top + 1, 0
	if a then
		first = a % TEXT_SPAN
		n = (a - first) / TEXT_SPAN
	end
	if n == 0 then
		first = s.top + 1
	elseif #vars > 0 and first + n - 1 ~= s.top then
		local new = s.top + 1
		for i = 0, n - 1 do
			s.v[new + i], s.v[first + i] = s.v[first + i], false
		end
		s.top, s.dead, first = s.top + n, s.dead + n, new
	end
	for _, var in ipairs(vars) do
		s.v[first + n] = var
		n = n + 1
	end
	if n > 0 then s.top = math.max(s.top, first + n - 1) end
	-- an empty list is kept too: the validator sees that the language was given
	s.at[r] = n * TEXT_SPAN + first
	-- a view held somewhere sees the new texts
	local p = views[r]
	if p then p.text[lang] = Engine.TextList(r, lang) or {} end
end

---------------------------------------------------------------------------
-- Testi e varianti
---------------------------------------------------------------------------
-- Una variante è una stringa oppure { "testo", depth = "elevated" } / { text = "testo", depth = {...} }.
-- Un elenco di varianti è una stringa, un elenco di varianti, o una sola variante in forma di tabella.
local function IsSingleVariant(v)
	return type(v) == "table" and (v.text ~= nil or v.depth ~= nil)
end

---Testo di una variante ("" se il pacchetto non ha scritto una stringa).
---@param v AUVariantValue
---@return string
function Engine.VariantText(v)
	if type(v) == "string" then return v end
	return v.t
end

---La variante ha un testo utilizzabile (una stringa non vuota)?
---@param v AUVariantValue
---@return boolean
function Engine.VariantOk(v)
	if type(v) == "string" then return true end
	return v.ok
end

---Profondità per cui la variante è scritta (nil = tutte).
---@param v AUVariantValue
---@return table<string, boolean>?
function Engine.VariantDepth(v)
	if type(v) == "string" then return nil end
	return v.depth
end

---Pacchetto che ha scritto la variante: una stringa è del pacchetto proprietario della voce.
---@param v AUVariantValue
---@param owner? string pacchetto della frase, della cornice o della voce di vocabolario
---@return string?
function Engine.VariantPack(v, owner)
	if type(v) == "string" then return owner end
	return v.pack
end

---Una variante sempre come tabella { t, ok, depth, pack, raw } (validatore, test, strumenti; non nella selezione):
---una stringa diventa una tabella nuova, una tabella resta quella del registro.
---@param v AUVariantValue
---@param owner? string pacchetto della voce
---@return AUVariant
function Engine.VariantView(v, owner)
	if type(v) == "string" then return { t = v, ok = true, pack = owner } end
	return v
end

-- la forma compatta di una variante quando basta: la stringa, se il testo è valido, senza profondità propria e del
-- pacchetto proprietario (owner nil = ancora sconosciuto, per i testi che aspettano la loro regola)
local function Compact(var, owner)
	if type(var) == "table" and var.ok and var.depth == nil and owner ~= nil and var.pack == owner then return var.t end
	return var
end

---@return AUVariantValue
local function MakeVariant(v, packId, owner)
	local text, depth
	if type(v) == "table" then
		text, depth = v.text or v[1], v.depth
	else
		text = v
	end
	return Compact({ t = type(text) == "string" and text or "", ok = not Blank(text), depth = ToSet(depth),
		pack = packId, raw = (type(text) ~= "string") and type(text) or nil }, owner)
end

local function VariantList(list)
	if list == nil then return {} end
	if type(list) == "string" or IsSingleVariant(list) then return { list } end
	return list
end

-- aggiunge una variante, se non c'è già lo stesso testo valido
local function AppendVariant(target, var)
	local text = Engine.VariantText(var)
	if Engine.VariantOk(var) then
		for _, old in ipairs(target) do
			if Engine.VariantText(old) == text then return end
		end
	end
	table.insert(target, var)
end

-- aggiunge varianti a una lista di testi, senza duplicati identici; owner = pacchetto proprietario della voce
local function AppendVariants(target, list, packId, owner)
	for _, v in ipairs(VariantList(list)) do AppendVariant(target, MakeVariant(v, packId, owner)) end
end

-- testi di una voce di cornice o di vocabolario: text = { it = ..., itIT = ... } oppure it = ..., en = ...
-- (le chiavi di lingua possono contenere una stringa o un elenco di varianti)
local function NormalizeText(entry, packId)
	local text = {}
	local given = entry.text
	if type(given) == "string" then given = { it = given } end
	local sources = { given or {}, entry }
	for _, src in ipairs(sources) do
		for k, v in pairs(src) do
			-- "id" è il campo dell'identificatore, non il codice di una lingua: per quella si scrive "idID"
			local lang = (k ~= "id") and LangCode(k) or nil
			if lang and (type(v) == "string" or type(v) == "table") then
				text[lang] = text[lang] or {}
				AppendVariants(text[lang], v, packId, packId)
			end
		end
	end
	entry.text = text
end

local function LegacyTones(tone)
	if tone == nil then return {} end
	local style = Engine.TONE_STYLE[tone] or tone
	return { style }
end

---------------------------------------------------------------------------
-- Indice di selezione (#83, ADR 0024)
---------------------------------------------------------------------------
-- Le regole di ogni evento stanno in gruppi per forma (say, emote) e per chiave: "*" per le regole generiche, e per
-- quelle che chiedono al livello superiore delle condizioni un luogo, un personaggio o un momento, la chiave di quel
-- valore ("z:durotar" per when.zone, vedi INDEX_DIMENSIONS). Una regola va nei gruppi di una sola dimensione, la
-- prima che le sue condizioni chiedono (una chiave per valore elencato). Le regole con condizioni che possono
-- usare numeri casuali o codice (chance, func, condizioni dei pacchetti) restano generiche: saltare una regola esclusa
-- non deve cambiare la sequenza casuale. Candidates unisce in ordine di registrazione il gruppo generico e i gruppi
-- del contesto, così la scelta vede le stesse regole, nello stesso ordine, di una scansione di tutto byEvent.
-- L'indice non dipende dalla lingua né dal pacchetto: i pacchetti per lingua e per regione (#85, #101) lo estendono
-- registrando le loro regole.
local GENERIC = { "*" }
local EMPTY_LIST = {}

-- condizioni senza effetti collaterali: valutarle o saltarle non cambia nulla (RuleEngine le elenca)
local function Pure(when, scope)
	for k, v in pairs(when) do
		if k == "chance" or k == "func" then return false end
		if k == "not" then
			if type(v) ~= "table" or not Pure(v, scope) then return false end
		elseif k == "any" then
			if type(v) ~= "table" then return false end
			for _, sub in ipairs(v) do
				if type(sub) ~= "table" or not Pure(sub, scope) then return false end
			end
		elseif scope == nil then
			if k == "other" or k == "place" or k == "arc" then
				if type(v) == "table" and not Pure(v, k) then return false end
			elseif not (Engine.PURE_CONDITIONS and Engine.PURE_CONDITIONS[k]) then
				return false
			end
		end
	end
	return true
end

-- i valori che una condizione accetta, se sono solo stringhe (o solo numeri); nil se accetta anche altro
local function Only(v, kind)
	if type(v) == kind then return { v } end
	if type(v) ~= "table" or v[1] == nil then return nil end
	for _, x in ipairs(v) do
		if type(x) ~= kind then return nil end
	end
	return v
end

local function Keys(prefix, values, lower)
	local out, seen = {}, {}
	for _, x in ipairs(values) do
		local key = prefix .. (lower == "place" and NS.PlaceName(x) or lower and NS.Lower(x) or tostring(x))
		if not seen[key] then
			seen[key] = true
			table.insert(out, key)
		end
	end
	return out
end

-- Dimensioni dell'indice, in ordine di preferenza: [1] ambito (nil = livello superiore, "place" = when.place), [2]
-- condizione, [3] prefisso della chiave, [4] tipo dei valori, [5] campi del contesto (o di ctx.place) che la
-- condizione confronta. Tutte sono confronti di uguaglianza di RuleEngine (MatchValue o la regola della zona): le
-- stringhe senza maiuscole, i numeri così come sono. [6] "place": the names of places, compared by NS.PlaceName (no
-- leading article, FX-3 #405) and also by their English names (zoneName, subzoneName: FX-3 #335, any client language).
Engine.INDEX_DIMENSIONS = {
	{ nil, "zone", "z:", "string", { "zone", "subzone", "zoneName", "subzoneName" }, "place" },
	{ nil, "subzone", "s:", "string", { "subzone", "subzoneName" }, "place" },
	{ "place", "mapID", "pm:", "number", { "mapID" } },
	{ "place", "zone", "pz:", "string", { "zone", "subzone", "zoneName", "subzoneName" }, "place" },
	{ nil, "class", "c:", "string", { "class" } },
	{ nil, "race", "r:", "string", { "race" } },
	{ nil, "mood", "m:", "string", { "mood" } },
	{ nil, "ctype", "t:", "string", { "ctype" } },
	{ nil, "time", "h:", "string", { "time" } },
}

---Chiavi dell'indice di una regola (nil = generica): la prima dimensione che le sue condizioni chiedono.
---@param when? table
---@return string[]?
function Engine.IndexKeys(when)
	if type(when) ~= "table" or not Pure(when) then return nil end
	for _, d in ipairs(Engine.INDEX_DIMENSIONS) do
		local scope = d[1] and when[d[1]] or when
		local v = type(scope) == "table" and Only(scope[d[2]], d[4])
		if v then return Keys(d[3], v, d[6] or d[4] == "string") end
	end
	return nil
end

---Chiavi dell'indice che il contesto apre (oltre al gruppo generico).
---@param ctx table
---@return string[]
function Engine.ContextKeys(ctx)
	local keys, seen = {}, {}
	for _, d in ipairs(Engine.INDEX_DIMENSIONS) do
		local scope = d[1] and ctx[d[1]] or ctx
		if type(scope) == "table" then
			for _, field in ipairs(d[5]) do
				local v = scope[field]
				if type(v) == d[4] then
					local k = d[3] .. (d[6] == "place" and NS.PlaceName(v) or d[4] == "string" and NS.Lower(v) or tostring(v))
					if not seen[k] then
						seen[k] = true
						table.insert(keys, k)
					end
				end
			end
		end
	end
	return keys
end

local function AddToIndex(index, ev, r, keys)
	local form = SHAPE[r].form
	local byForm = index[ev]
	if not byForm then byForm = {}; index[ev] = byForm end
	local byKey = byForm[form]
	if not byKey then byKey = {}; byForm[form] = byKey end
	local eager = Engine.SPLIT_EAGER
	for _, k in ipairs(keys) do
		local list = byKey[k]
		if not list then list = {}; byKey[k] = list end
		local n = #list + 1
		list[n] = r
		-- C0j: a large group keeps its split (Engine.Split extends it by this rule)
		if n >= eager then Engine.Split(list) end
	end
end

-- The groups of a rule. #138: a keyed group holds only rules whose check draws no random numbers, so a pick can check
-- each group apart (Engine:EligibleFor): impure conditions already make a rule generic (IndexKeys), and so does a
-- monologue, whose check reads the conditions of its parts.
local function RuleKeys(r)
	return SHAPE[r].kind ~= "monologue" and Engine.IndexKeys(WHEN[r]) or GENERIC
end

---Ricostruisce l'indice da byEvent (quando cambia ciò che una condizione può fare, vedi NS:RegisterCondition).
function Engine:RebuildIndex()
	local index = {}
	for ev, list in pairs(self.byEvent) do
		for _, r in ipairs(list) do AddToIndex(index, ev, r, RuleKeys(r)) end
	end
	-- C0b: the rules of an area being built have their own index, rebuilt the same way
	local s = self.staging
	if s then
		s.index = {}
		for ev, list in pairs(s.byEvent) do
			for _, r in ipairs(list) do AddToIndex(s.index, ev, r, RuleKeys(r)) end
		end
	end
	for _, r in pairs(ordOf) do
		IMPURE[r] = (WHEN[r] ~= nil and not Pure(WHEN[r])) or nil
		if views[r] then views[r].impure = IMPURE[r] end
	end
	self.index = index
end

-- the union of two lists of ords in order of registration; a rule in both appears once
local function Merge2(a, b)
	local out, i, j, na, nb, k = {}, 1, 1, #a, #b, 0
	while i <= na and j <= nb do
		local x, y = a[i], b[j]
		k = k + 1
		if x == y then
			out[k], i, j = x, i + 1, j + 1
		elseif x < y then
			out[k], i = x, i + 1
		else
			out[k], j = y, j + 1
		end
	end
	for r = i, na do k = k + 1; out[k] = a[r] end
	for r = j, nb do k = k + 1; out[k] = b[r] end
	return out
end

local function Shorter(a, b) return #a < #b end

---The union of lists of rules, each in order of registration: one list in that order, a rule in several lists once.
---Two lists at a time, the shortest first, so a long list is walked once (#138). One list comes back as it is.
---@param lists integer[][] lists of ords
---@return integer[]
function Engine.MergeByOrd(lists)
	local n = #lists
	if n == 0 then return EMPTY_LIST end
	if n == 1 then return lists[1] end
	table.sort(lists, Shorter)
	local out = lists[1]
	for i = 2, n do out = Merge2(out, lists[i]) end
	return out
end

---The groups of the index that the context opens for one form (#138): the generic group of the event and the groups
---of the keys of the context, each in order of registration. Read-only, like the index.
---@param event string
---@param ctx table
---@param form "say"|"emote"
---@return integer[][] lists of ords
function Engine:CandidateGroups(event, ctx, form)
	local byKey = self.index[event] and self.index[event][form]
	if not byKey then return {} end
	local lists = { byKey["*"] }
	for _, k in ipairs(Engine.ContextKeys(ctx)) do
		if byKey[k] then table.insert(lists, byKey[k]) end
	end
	return lists
end

---The rules of a group of the index split by specificity tier (C0e, ADR 0052): [t] the ords of tier t (0 to MAX_TIER)
---and `sit` those written for a composite situation (#100), each in the order of the group; `n` the rules of the group
---it holds. Made once and kept: rules appended to the group since are added to it, so a pick reads a tier of a group
---without walking the group, also after a change of area.
---@param list integer[] a group of the index (Engine:CandidateGroups)
---@return { [integer]: integer[], sit: integer[], n: integer }
function Engine.Split(list)
	local s, n = splits[list], #list
	if s and s.n == n then return s end
	if not s or s.n > n then
		s = { sit = {}, n = 0 }
		for t = 0, Engine.MAX_TIER do s[t] = {} end
		splits[list] = s
	end
	local sit, Tier = s.sit, Engine.Tier
	for i = s.n + 1, n do
		local r = list[i]
		local into = s[Tier(r)]
		into[#into + 1] = r
		if SHAPE[r].situational then sit[#sit + 1] = r end
	end
	s.n = n
	return s
end

-- C0j: a share split brought up to date with the tiers of its split: the rules added since are tested
local function ExtendShare(ss, s)
	local test, lang = ss.test, ss.lang
	for t = 0, Engine.MAX_TIER do
		local base, done = s[t], ss.done[t]
		local n = #base
		if done < n then
			local pref, rest = ss.pref[t], ss.rest[t]
			for i = done + 1, n do
				local r = base[i]
				if test(r, lang) then pref[#pref + 1] = r else rest[#rest + 1] = r end
			end
			ss.done[t] = n
		end
	end
end

-- every share split of a split brought up to date (before HidePack cuts them)
local function ExtendShares(s)
	for _, ss in pairs(s.shares or EMPTY_LIST) do ExtendShare(ss, s) end
end

---The rules of a group of the index that a pool share prefers, and the others, by tier (C0i, ADR 0056): pref[t] and
---rest[t], each in the order of the group. Made when a pick first needs them and kept with the split of the group
---(Engine.Split): C0j (ADR 0057) extends them with the rules added to it since, and HidePack cuts them in place, so a
---pick tests only the rules it has not seen. Made again for another language of the texts.
---@param list integer[] a group of the index
---@param def table a pool share (Engine.poolShares)
---@param lang string
---@return { pref: integer[][], rest: integer[][] }
function Engine.SplitShare(list, def, lang)
	local s = Engine.Split(list)
	local shares = s.shares
	if not shares then
		-- weak keys: a share replaced (SetPoolShare) takes its splits with it
		shares = setmetatable({}, { __mode = "k" })
		s.shares = shares
	end
	local ss = shares[def]
	if not ss or ss.lang ~= lang or ss.test ~= def.test then
		ss = { lang = lang, test = def.test, pref = {}, rest = {}, done = {} }
		for t = 0, Engine.MAX_TIER do ss.pref[t], ss.rest[t], ss.done[t] = {}, {}, 0 end
		shares[def] = ss
	end
	ExtendShare(ss, s)
	return ss
end

---The rules of the event written for a composite situation (#100) that can hold in the context, in order of
---registration: the same list as the rules of Engine:Candidates with `situational`, from the split groups (C0e), so
---a composite pick no longer merges and walks every candidate of the event.
---@param event string
---@param ctx table
---@param form? "say"|"emote" nil = every form
---@return integer[] ords
function Engine:SituationalCandidates(event, ctx, form)
	local byForm = self.index[event]
	if not byForm then return EMPTY_LIST end
	local lists = {}
	for f in pairs(byForm) do
		if form == nil or f == form then
			for _, list in ipairs(self:CandidateGroups(event, ctx, f)) do
				local sit = Engine.Split(list).sit
				if #sit > 0 then table.insert(lists, sit) end
			end
		end
	end
	return Engine.MergeByOrd(lists)
end

---Le regole dell'evento che possono valere nel contesto, in ordine di registrazione: una parte di byEvent[event] che
---contiene ogni regola le cui condizioni possono essere vere (le altre condizioni le controlla Eligible).
---A pick does not merge the groups any more (Engine:EligibleFor checks them apart, #138): this is for tests and tools.
---@param event string
---@param ctx table
---@param form? "say"|"emote" nil = tutte le forme
---@return integer[] ords
function Engine:Candidates(event, ctx, form)
	local byForm = self.index[event]
	if not byForm then return EMPTY_LIST end
	local lists = {}
	for f in pairs(byForm) do
		if form == nil or f == form then
			for _, list in ipairs(self:CandidateGroups(event, ctx, f)) do table.insert(lists, list) end
		end
	end
	-- unione in ordine di registrazione; una regola in più gruppi (zona e sottozona) compare una volta
	return Engine.MergeByOrd(lists)
end

---------------------------------------------------------------------------
-- Regole
---------------------------------------------------------------------------
function Engine.EventCategory(event)
	local e = Engine.events[event]
	return e and e.category
end

-- Voce di ripiego quando la regola non la indica.
function Engine.DefaultSpeaker(form)
	return form == "emote" and "narrator" or "character"
end

local function DefaultForm(speaker)
	return speaker == "narrator" and "emote" or "say"
end

---------------------------------------------------------------------------
-- C0f (ADR 0053): the lines of the character only
---------------------------------------------------------------------------
-- A rule whose conditions ask, at their top level, for the class or the race of the character (`class`, `race`: the
-- player, ctx.class and ctx.race, read from UnitClass and UnitRace "player") with values that exclude the character's
-- can never be said in this session: a character never changes class or race, and another character is another session
-- (logging in again reloads the interface). Such a rule is not registered, and its texts are dropped when they come.
-- Only plain values are read (a string or a list of strings, as the index reads them): a class or race inside `not`,
-- `any`, `other` (the interlocutor), or the target's (`targetClass`, `targetRace`) keeps the rule, as does any rule when
-- the class or the race cannot be read. A development install (the tests and the tools, which read the whole database)
-- sets the global AZEROTHUNSPOKEN_ALL_LINES before the addon loads, and every rule is registered.
Engine.OWN_ONLY = not rawget(_G, "AZEROTHUNSPOKEN_ALL_LINES")
Engine.own = nil       -- { class = "warrior", race = "orc" } (lower case): read at the first rule, see Engine:ReadOwn
Engine.ownRead = false
-- [packId] = { [id] = true }: the rules not registered for the character, until their texts have come (see
-- Engine:ForgetSkipped). Only the ids, for the base content a few seconds at login.
Engine.skipped = {}
Engine.ownStats = { rules = 0, texts = 0 }   -- rules and variants not loaded this session (/au packs)
-- ADR 0063 §7 (LANG-3): true once the login is over with the filter on (Engine:ForgetSkipped with no pack). A base pack
-- (registered, not regional) has all its rules by then: a text of such a pack for an id with no rule is of a rule that
-- was not registered for the character, and is dropped like one of Engine.skipped. Without it, a language loaded after
-- the login (a change of language) would keep the texts of the rules of other classes or races as pending tables.
Engine.baseClosed = false

local function Token(v)
	if type(v) ~= "string" or v == "" or (NS.Compat and NS.Compat.IsSecret(v)) then return nil end
	return NS.Lower(v)
end

---Reads the class and the race of the character (the tokens of UnitClass and UnitRace, lower case) once; nil when the
---filter is off or neither can be read (then every rule is registered).
---@param force? boolean read again (the tests: another character in the same runtime)
---@return { class: string?, race: string? }?
function Engine:ReadOwn(force)
	if self.ownRead and not force then return self.own end
	self.ownRead, self.own = true, nil
	if not self.OWN_ONLY then return nil end
	local function Second(fn, read)
		if type(fn) ~= "function" then return nil end
		local ok, name, token, id = pcall(fn, "player")
		if ok and read then token = read(name, token, id) end
		return ok and Token(token) or nil
	end
	local class, race = Second(rawget(_G, "UnitClass")), Second(rawget(_G, "UnitRace"), NS.Compat and NS.Compat.RaceToken)
	if class or race then self.own = { class = class, race = race } end
	return self.own
end

-- true when the plain values of a condition leave out the character's value
local function Excludes(v, mine)
	if not mine then return false end
	local list = Only(v, "string")
	if not list then return false end
	for _, x in ipairs(list) do
		if NS.Lower(x) == mine then return false end
	end
	return true
end

---Can a rule with these conditions never be said by this character? (C0f: its class or race is another one.)
---@param when? table
---@return boolean
function Engine:NotOwn(when)
	local own = self.own
	if not own or type(when) ~= "table" then return false end
	return Excludes(when.class, own.class) or Excludes(when.race, own.race)
end

-- a text of a rule that was not registered for the character: dropped (and counted)
local function SkippedText(id, packId)
	local skipped = Engine.skipped
	local set = packId and skipped[packId]
	if set and set[id] then return true end
	for _, s in pairs(skipped) do
		if s[id] then return true end
	end
	return false
end

---Forgets the ids of the rules not registered (their texts have come): of one pack, or with no pack of every pack that
---is not regional (the base content and the packs always loaded, once the language step ran; Core/Packs.lua).
---@param packId? string
function Engine:ForgetSkipped(packId)
	if packId then
		self.skipped[packId] = nil
		return
	end
	for id in pairs(self.skipped) do
		local pack = self.packs[id]
		if not (pack and pack.region) then self.skipped[id] = nil end
	end
	self.baseClosed = self.own ~= nil
end

-- a text that can never find its rule once the login is over: its pack is a base pack (registered, not regional), whose
-- rules are all registered, and the rule is not among them (it was of another class or race: Engine:NotOwn)
local function ClosedText(packId)
	if not Engine.baseClosed or type(packId) ~= "string" then return false end
	local pack = Engine.packs[packId]
	return pack ~= nil and not pack.region
end

---Aggiunge una regola al registro.
---@param pack table
---@param id string
---@param e AURegistryEntry
---@param legacy? boolean
function Engine:AddEntry(pack, id, e, legacy)
	if type(id) ~= "string" or id == "" then
		Issue(pack, "badId", tostring(id), "id missing or not a string")
		return
	end
	if ordOf[id] then
		Issue(pack, "dupId", id, ("duplicate id (already in the pack '%s')"):format(SHAPE[ordOf[id]].pack))
		NS:Print(("duplicate id '%s' in the pack '%s'"):format(id, pack.id))
		return
	end
	-- C0f (ADR 0053): a line of another class or race is not registered
	if not self.ownRead then self:ReadOwn() end
	if self.own and type(e) == "table" and self:NotOwn(e.conditions or e.when) then
		local set = self.skipped[pack.id]
		if not set then set = {}; self.skipped[pack.id] = set end
		set[id] = true
		self.ownStats.rules = self.ownStats.rules + 1
		return nil
	end

	-- the fields shared with other rules go to the shape (#138); the rule table is made at the end
	local p = { pack = pack.id, legacy = legacy or nil }
	local events = {}
	for _, ev in ipairs(AsList(e.event)) do
		if type(ev) == "string" and ev ~= "" then table.insert(events, ev) end
	end
	p.events = SharedList(events)
	if #p.events == 0 then Issue(pack, "noEvent", id, "no event") end

	-- voce e forma: il formato vecchio parte dalla forma, il nuovo dalla voce
	local speaker, form = e.speaker, e.form
	if form ~= nil and form ~= "say" and form ~= "emote" then
		Issue(pack, "badForm", id, ("invalid form '%s'"):format(tostring(form)))
		form = nil
	end
	if speaker ~= nil and not Engine.SPEAKERS[speaker] then
		Issue(pack, "badSpeaker", id, ("speaker '%s' not allowed"):format(tostring(speaker)))
		speaker = nil
	end
	if legacy then
		form = form or "say"
		speaker = speaker or Engine.DefaultSpeaker(form)
	else
		if not speaker then
			Issue(pack, "noSpeaker", id, "no speaker: deduced from the form")
			speaker = Engine.DefaultSpeaker(form)
		end
		form = form or DefaultForm(speaker)
	end
	p.speaker, p.form = speaker, form

	-- #118: a literary form (tags lore, genre_*; a genre, #119; stanzas, #127) is in the literary category unless it
	-- says otherwise (the validator refuses another one), so its rarity and the user's setting hold even for a pack
	-- that forgot the field
	local literary = Engine.HasLiteraryTag(ToSet(e.tags)) or e.genre ~= nil or e.kind == "stanzas"
	p.category = e.category or (literary and Engine.LITERARY_CATEGORY)
		or Engine.EventCategory(p.events[1]) or "general"
	local styles = {}
	for _, s in ipairs(e.styles and AsList(e.styles) or LegacyTones(e.tone)) do table.insert(styles, s) end
	p.styles = SharedList(styles)
	p.depth = SharedSet(ToSet(e.depth))
	-- l'elenco scritto dal pacchetto serve al validatore solo se dice più dell'insieme (valori non stringa, ripetuti)
	if e.depth then
		local depthList, n = {}, 0
		for _, d in ipairs(AsList(e.depth)) do table.insert(depthList, d) end
		for _ in pairs(p.depth) do n = n + 1 end
		if n ~= #depthList then p.depthList = depthList end
	end
	p.tags = SharedSet(ToSet(e.tags)) or EMPTY_SET

	p.weight = CheckWeight(pack, id, e.weight)
	local cooldown = e.cooldown
	if cooldown == nil then cooldown = e.cooldownSeconds end
	p.cooldown = CheckCooldown(pack, id, cooldown)

	local when = e.conditions or e.when
	if when ~= nil and type(when) ~= "table" then
		Issue(pack, "badConditions", id, "the conditions must be a table")
		when = nil
	end
	p.spec = Specificity(when)
	-- only an explicit tier is stored: the deduced one is computed when a pick needs it (Engine.Tier) from the
	-- conditions, which many rules share (ADR 0024)
	if e.tier ~= nil then
		p.tier = ExplicitTier(e.tier)
		if not p.tier then Issue(pack, "badTier", id, ("invalid tier '%s'"):format(tostring(e.tier))) end
	end
	-- theme and motifs (#90): kept as written, the validator checks them against the vocabularies
	if e.theme ~= nil then p.theme = e.theme end
	if e.motifs ~= nil then p.motifs = SharedList(AsList(e.motifs)) end
	-- monologues and their parts (#99): only the fields a rule writes are stored (ADR 0024); the validator checks that
	-- the parts exist, are chainable, share the voice and go together
	if e.kind ~= nil then
		if e.kind == "monologue" then
			p.kind = "monologue"
			p.parts = SharedList(AsList(e.parts))
			if e.order ~= nil then p.order = e.order end
		elseif e.kind == "stanzas" then
			-- #127: a song of interchangeable stanzas; the validator checks the frame, the stanzas and `show`
			p.kind = "stanzas"
			if e.parts ~= nil or e.order ~= nil then
				Issue(pack, "badKind", id, "parts and order belong to a rule with kind = \"monologue\"")
			end
		else
			Issue(pack, "badKind", id, ("kind '%s' unknown (\"monologue\" or \"stanzas\")"):format(tostring(e.kind)))
		end
	elseif e.parts ~= nil or e.order ~= nil then
		Issue(pack, "badKind", id, "parts and order belong to a rule with kind = \"monologue\"")
	end
	if e.show ~= nil then
		if e.kind == "stanzas" then
			p.show = e.show
		else
			Issue(pack, "badKind", id, "show belongs to a rule with kind = \"stanzas\"")
		end
	end
	-- literary metadata (#119): kept as written, the validator checks them against the vocabularies
	if e.genre ~= nil then p.genre = e.genre end
	if e.purpose ~= nil then p.purpose = e.purpose end
	if e.origin ~= nil then p.origin = e.origin end
	if e.chainable == true or e.chainable == "only" then
		p.chainable = e.chainable
	elseif e.chainable ~= nil and e.chainable ~= false then
		Issue(pack, "badChainable", id, ("chainable '%s' not valid (true or \"only\")"):format(tostring(e.chainable)))
	end
	if type(when) == "table" and when.situation ~= nil then p.situational = true end

	-- the rule: a new ord and its columns (#138), with its shape
	self.nextOrd = self.nextOrd + 1
	local r = self.nextOrd
	ID[r], SHAPE[r], WHEN[r], STYLES[r], TAGS[r] = id, Shape(p), SharedWhen(when), p.styles, p.tags
	THEME[r], MOTIFS[r] = p.theme, p.motifs
	ordOf[id] = r
	-- condizioni che possono usare numeri casuali o codice: Eligible le valuta per ultime, come sempre
	IMPURE[r] = (when ~= nil and not Pure(when)) or nil
	local keys = RuleKeys(r)
	-- C0b: during a build over several frames the rule waits in the staging lists (Engine:EndStaging)
	local s = self.staging
	local byEvent, index = s and s.byEvent or self.byEvent, s and s.index or self.index
	for _, ev in ipairs(p.events) do
		local list = byEvent[ev]
		if not list then list = {}; byEvent[ev] = list end
		list[#list + 1] = r
		AddToIndex(index, ev, r, keys)
	end
	-- the rules of a pack are the ords from first to last whose shape names it (Engine:PackIds)
	pack.first = pack.first or r
	pack.last = r
	return r
end

---Gives rule `toId` the variants of rule `fromId` in every language, as they are (the same values, in their order,
---no check): the `lore_test` twins of the Versi pack say the texts of their piece (#115).
---@param fromId string
---@param toId string
function Engine:CopyTexts(fromId, toId)
	local from, to = ordOf[fromId], ordOf[toId]
	if not (from and to) then return end
	for _, lang in ipairs(Engine.TextLangs(from)) do AppendRuleVariants(to, lang, Engine.TextList(from, lang) or {}) end
end

-- converte una frase del formato vecchio nella regola v2 e nei suoi testi
function Engine:AddLegacyPhrase(pack, ph)
	if not ph.id then
		pack._auto = (pack._auto or 0) + 1
		ph.id = pack.id .. "#" .. pack._auto
	end
	local r = self:AddEntry(pack, ph.id, ph, true)
	if not r then return end
	NormalizeText(ph, pack.id)
	for _, lang in ipairs(SortedKeys(ph.text)) do AppendRuleVariants(r, lang, ph.text[lang]) end
end

---------------------------------------------------------------------------
-- Testi aggiunti (anche da altri pacchetti)
---------------------------------------------------------------------------
-- Aggiunge varianti alla frase `id` nella lingua. Se la frase non esiste ancora i testi aspettano.
function Engine:AddTexts(lang, id, list, packId)
	lang = LangCode(lang)
	if not lang or type(id) ~= "string" then return end
	packId = packId or "texts"
	local r = ordOf[id]
	if r then
		-- the new variants, without those the rule has (AppendVariant skips a text it already has)
		local target = TextsOrEmpty(r, lang)
		local n0 = #target
		AppendVariants(target, list, packId, SHAPE[r].pack)
		-- the common case, a rule with no text yet in the language: the list is the new variants, no copy
		AppendRuleVariants(r, lang, n0 == 0 and target or { unpack(target, n0 + 1) })
	elseif (next(self.skipped) and SkippedText(id, packId)) or ClosedText(packId) then
		-- C0f: the rule is of another class or race (Engine:NotOwn): its texts are not kept (after the login, ADR 0063 §7:
		-- the ids are forgotten, a base pack's text with no rule is one of them)
		self.ownStats.texts = self.ownStats.texts + (type(list) == "table" and #list or 1)
	else
		-- in attesa della regola: il proprietario non si conosce ancora, le varianti restano tabelle fino a FlushPending
		local byLang = self.pendingTexts[id] or {}
		self.pendingTexts[id] = byLang
		byLang[lang] = byLang[lang] or {}
		AppendVariants(byLang[lang], list, packId, nil)
	end
end

function Engine:FlushPending()
	for id, byLang in pairs(self.pendingTexts) do
		local r = ordOf[id]
		if r then
			local owner = SHAPE[r].pack
			for lang, variants in pairs(byLang) do
				local target = TextsOrEmpty(r, lang)
				local n0 = #target
				for _, var in ipairs(variants) do AppendVariant(target, Compact(var, owner)) end
				AppendRuleVariants(r, lang, { unpack(target, n0 + 1) })
			end
			self.pendingTexts[id] = nil
		end
	end
end

-- Traduzioni e testi aggiuntivi: { [id frase] = "testo" | { "variante", ... } }
function Engine:AddTranslations(lang, map, packId)
	local pause = Engine.Pause
	for id, list in pairs(map) do
		self:AddTexts(lang, id, list, packId)
		if pause then pause() end
	end
	self:FlushPending()
end

---------------------------------------------------------------------------
-- C0b: building over several frames (ADR 0049)
---------------------------------------------------------------------------
---From now on new rules wait in the staging lists, out of the selection, until Engine:EndStaging.
function Engine:BeginStaging()
	self.staging = self.staging or { byEvent = {}, index = {} }
end

-- appends the ords of `from` to `into[key]` (the list itself when there is none yet)
local function AppendOrds(into, key, from)
	local list = into[key]
	if not list then
		into[key] = from
		return
	end
	local n = #list
	for i = 1, #from do list[n + i] = from[i] end
end

---The rules that waited go into byEvent and the index at once. Every one of them was registered after every rule
---already there (a dropped area gives its ords back before the next is built), so each list stays in order of
---registration.
function Engine:EndStaging()
	local s = self.staging
	if not s then return end
	self.staging = nil
	for ev, list in pairs(s.byEvent) do AppendOrds(self.byEvent, ev, list) end
	for ev, byForm in pairs(s.index) do
		local main = self.index[ev]
		if not main then
			self.index[ev] = byForm
		else
			for form, byKey in pairs(byForm) do
				if not main[form] then
					main[form] = byKey
				else
					local into = main[form]
					for k, list in pairs(byKey) do
						AppendOrds(into, k, list)
						-- C0j: a large group keeps its split (extended by the rules of the area)
						if #into[k] >= Engine.SPLIT_EAGER then Engine.Split(into[k]) end
					end
				end
			end
		end
	end
end

---------------------------------------------------------------------------
-- Cornici e vocabolario
---------------------------------------------------------------------------
function Engine:AddFrame(pack, f)
	NormalizeText(f, pack.id)
	f.pack = pack.id
	f.when = f.conditions or f.when
	f.spec = Specificity(f.when)
	-- registri della cornice (facoltativi): il StyleResolver non la unisce a una frase di registro lontano
	f.styles = f.styles and AsList(f.styles) or nil
	-- themes of the frame (#90, optional): it tells only phrases of one of them; without, every theme
	f.themes = f.themes and AsList(f.themes) or nil
	f.themeSet = ToSet(f.themes)
	pack._autoFrame = (pack._autoFrame or 0) + 1
	f.id = f.id or (pack.id .. "#frame" .. pack._autoFrame)
	-- #357: the same checks as a rule (a string or NaN here broke every pick of the event)
	f.weight = CheckWeight(pack, f.id, f.weight)
	f.cooldown = CheckCooldown(pack, f.id, f.cooldown)
	pack.frameList = pack.frameList or {}
	table.insert(pack.frameList, f)
	pack.langsUsed = pack.langsUsed or {}
	for lang in pairs(f.text) do pack.langsUsed[lang] = true end
	-- #123: a recall or reading frame (`mode`) never frames an emote: it brings back a literary piece in the inner voice
	if f.mode ~= nil then
		f.genres = f.genres and AsList(f.genres) or nil
		f.genreSet = ToSet(f.genres)
		local list = self.loreFrames[f.mode]
		if list then table.insert(list, f) end
		return
	end
	for _, ev in ipairs(AsList(f.event or "*")) do
		self.frames[ev] = self.frames[ev] or {}
		table.insert(self.frames[ev], f)
	end
end

function Engine:AddVocab(pack, name, entries)
	self.vocab[name] = self.vocab[name] or {}
	pack.vocabList = pack.vocabList or {}
	for i, v in ipairs(entries) do
		NormalizeText(v, pack.id)
		v.pack = pack.id
		v.name = name
		v.id = v.id or (pack.id .. "#" .. name .. i)
		-- #357: the same checks as a rule; the vocabulary has no cooldown of its own
		v.weight = CheckWeight(pack, v.id, v.weight)
		v.when = v.conditions or v.when
		v.spec = Specificity(v.when)
		-- tag di affinità e di argomento (#42): `topic:blood` esclude la voce a chi evita quell'argomento
		v.tags = ToSet(v.tags) or {}
		table.insert(self.vocab[name], v)
		table.insert(pack.vocabList, v)
		pack.langsUsed = pack.langsUsed or {}
		for lang in pairs(v.text) do pack.langsUsed[lang] = true end
	end
end

---------------------------------------------------------------------------
-- Dichiarazioni dei pacchetti: eventi, registri, categorie
---------------------------------------------------------------------------
---Dichiara un evento nuovo. def = { category =, chance = (%), cooldown = (secondi), fallback = (evento) }.
---`fallback` (#89) is the related event the selection tries when this one has no eligible phrase; a base event can
---get one too (Data/Themes.lua declares `rezother` -> `heal`).
---@param name string
---@param def? { category?: string, chance?: number, cooldown?: number, fallback?: string }
function NS:RegisterEvent(name, def)
	def = def or {}
	local Engine = self.Engine
	if not Engine.events[name] then
		Engine.events[name] = { category = def.category, pack = def.pack }
	elseif def.category and not Engine.events[name].category then
		Engine.events[name].category = def.category
	end
	if def.fallback ~= nil then Engine.events[name].fallback = def.fallback end
	if def.category then Engine.CATEGORIES[def.category] = true end
	if (def.chance or def.cooldown) and self.SetEventDefaults then
		self:SetEventDefaults(name, def.chance, def.cooldown)
	end
end

function NS:RegisterStyle(id)
	if type(id) == "string" and id ~= "" then self.Engine.STYLES[id] = true end
end

---Declares a category. With `def` (#118, ADR 0042) the category has its own pacing, data-driven: `budget`
---interventions in `window` seconds (default Pacing.WINDOW) and `cooldown` seconds between two, both at intensity 50
---and scaled like the others, never under `minCooldown`. Its phrases are paced wherever they speak (Pacing:Closed).
---Declaring a category again with a def replaces the def. The validator checks the values.
---@param id string
---@param def? { budget?: number, window?: number, cooldown?: number, minCooldown?: number }
function NS:RegisterCategory(id, def)
	if type(id) ~= "string" or id == "" then return end
	self.Engine.CATEGORIES[id] = true
	if def ~= nil then self.Engine.CATEGORY_DEFS[id] = def end
end

---Adds a theme to the closed vocabulary (#90).
---@param id string
function NS:RegisterTheme(id)
	if type(id) == "string" and id ~= "" then self.Engine.THEMES[id] = true end
end

---Adds a motif to the closed vocabulary (#90).
---@param id string
function NS:RegisterMotif(id)
	if type(id) == "string" and id ~= "" then self.Engine.MOTIFS[id] = true end
end

---Literary vocabularies and warnings (#119, #120, ADR 0043): `genres` and `purposes` join the closed vocabularies,
---the `matrix` rows and the `words` join the warnings of the validator (each keeps the id of the pack that declared it).
---@param def { genres?: string[], purposes?: string[], matrix?: table[], words?: table[] }
---@param packId? string
function NS:RegisterLiterary(def, packId)
	local Engine = self.Engine
	if type(def) ~= "table" then return end
	for _, g in ipairs(def.genres or {}) do
		if type(g) == "string" and g ~= "" then Engine.GENRES[g] = true end
	end
	for _, u in ipairs(def.purposes or {}) do
		if type(u) == "string" and u ~= "" then Engine.PURPOSES[u] = true end
	end
	for key, list in pairs({ matrix = Engine.LITERARY_MATRIX, words = Engine.LITERARY_WORDS }) do
		for _, row in ipairs(def[key] or {}) do
			if type(row) == "table" then
				row.pack = row.pack or packId
				table.insert(list, row)
			end
		end
	end
	-- #124: the cultures the user may choose, in their order, and the factor of a `culture:` piece
	local added = false
	for _, c in ipairs(def.cultures or {}) do
		if type(c) == "string" and c:find("^[a-z][a-z0-9_]*$") and not Engine.CULTURES[c] then
			Engine.CULTURES[c] = true
			table.insert(Engine.CULTURE_ORDER, c)
			added = true
		end
	end
	if added and NS.Personality and NS.Personality.CulturesChanged then NS.Personality:CulturesChanged() end
	for _, key in ipairs({ "own", "heard", "other" }) do
		local v = type(def.culture) == "table" and def.culture[key]
		if type(v) == "number" and v >= 0 and v < math.huge then Engine.CULTURE_FACTORS[key] = v end
	end
	-- #122, #123: the recall of a piece the songbook confirms
	if type(def.recall) == "table" then
		local r = def.recall
		for _, ev in ipairs(type(r.moments) == "table" and r.moments or {}) do
			if type(ev) == "string" then table.insert(Engine.RECALL.moments, ev) end
		end
		for _, key in ipairs({ "minAge", "learned", "favourite" }) do
			local v = r[key]
			if type(v) == "number" and v >= 0 and v < math.huge then Engine.RECALL[key] = v end
		end
	end
end

---Per-session quota of a category (#91): at most `share` (0-1) of the last `window` spontaneous interventions, counting
---only those of the last `span` seconds. nil removes it. The validator checks the values.
---@param category string
---@param def? { share: number, window?: integer, span?: number }
function NS:SetCategoryQuota(category, def)
	if type(category) == "string" then self.Engine.QUOTAS[category] = def end
end

---Hunger of a category (#91): after `after` seconds without a spontaneous intervention of the category its chance is
---multiplied by up to `factor` (growing with the silence), and it goes first among candidates of the same priority.
---@param category string
---@param def? { factor: number, after?: number }
function NS:SetCategoryHunger(category, def)
	if type(category) == "string" then self.Engine.HUNGER[category] = def end
end

---A composite situation (#100, ADR 0032): when the Director's candidates match it, the lines written for it speak
---first (condition `situation`). Registering an id again replaces it. The validator checks the definition.
---@param id string
---@param def { lead: string, with?: string[], withAny?: string[], within?: number, when?: table }
---@param packId? string
function NS:RegisterSituation(id, def, packId)
	local Engine = self.Engine
	if type(id) ~= "string" or id == "" or type(def) ~= "table" then return end
	if not Engine.SITUATIONS[id] then
		table.insert(Engine.SITUATION_ORDER, id)
		table.sort(Engine.SITUATION_ORDER)
	end
	def.pack = def.pack or packId
	Engine.SITUATIONS[id] = def
	Engine.CONDITION_VALUES.situation[id] = true
end

---------------------------------------------------------------------------
-- API pubblica
---------------------------------------------------------------------------
--[[ Formato v2 del pacchetto (vedi PACK_FORMAT.md):
	AzerothUnspoken:RegisterPack({
		id = "mio_pacchetto", name = "Nome leggibile",
		languages = { "itIT", "enUS" },        -- lingue che ogni frase del pacchetto deve avere (facoltativo)
		events = { fishing = { category = "exploration", chance = 20, cooldown = 300 } },
		registry = { ["id"] = { event=, speaker=, styles=, depth=, tags=, weight=, cooldown=, conditions= } },
		texts = { itIT = { ["id"] = { "variante", ... } }, enUS = { ... } },
		frames = { ... }, vocab = { ... },
	})
   Il formato vecchio resta valido: phrases = { { id=, event=, form=, tone=, when=, it=, en= } }. ]]
---@param pack table
---@param order? string[] C0b: the ids of the registry already in the order of SortedKeys (Core/Packs.lua sorts a large
---regional pack over several frames)
function NS:RegisterPack(pack, order)
	assert(type(pack) == "table" and pack.id, "RegisterPack: an id is needed")
	if Engine.packs[pack.id] then
		NS:Print(("pack '%s' already registered"):format(pack.id))
		return
	end
	Engine.packs[pack.id] = pack
	table.insert(Engine.packOrder, pack.id)

	-- dichiarazioni: prima di tutto, così le frasi del pacchetto le possono usare
	for _, name in ipairs(SortedKeys(pack.events or {})) do
		local def = pack.events[name]
		self:RegisterEvent(name, { category = def.category, chance = def.chance, cooldown = def.cooldown, pack = pack.id,
			fallback = def.fallback })
	end
	for _, s in ipairs(pack.styles or {}) do self:RegisterStyle(s) end
	-- `categories`: a list of ids, and/or (#118) ids with their pacing, { lore = { budget =, window =, cooldown = } }
	for _, c in ipairs(pack.categories or {}) do self:RegisterCategory(c) end
	for _, c in ipairs(SortedKeys(pack.categories or {})) do
		if type(c) == "string" then self:RegisterCategory(c, pack.categories[c]) end
	end
	for _, t in ipairs(pack.themes or {}) do self:RegisterTheme(t) end
	for _, m in ipairs(pack.motifs or {}) do self:RegisterMotif(m) end
	if type(pack.literary) == "table" then self:RegisterLiterary(pack.literary, pack.id) end
	for _, c in ipairs(SortedKeys(pack.quotas or {})) do self:SetCategoryQuota(c, pack.quotas[c]) end
	for _, c in ipairs(SortedKeys(pack.hunger or {})) do self:SetCategoryHunger(c, pack.hunger[c]) end
	for _, name in ipairs(SortedKeys(pack.situations or {})) do self:RegisterSituation(name, pack.situations[name], pack.id) end
	for _, name in ipairs(SortedKeys(pack.conditions or {})) do
		-- una funzione (condizione calcolata), un tipo di valore ("bool", "str"...) o { fn =, kind = }
		local def = pack.conditions[name]
		if type(def) == "function" then
			self:RegisterCondition(name, def)
		elseif type(def) == "string" then
			self:RegisterCondition(name, nil, def)
		elseif type(def) == "table" then
			self:RegisterCondition(name, def.fn, def.kind)
		end
	end

	-- regole v2 (in ordine di id: la selezione con un seme fisso resta ripetibile)
	local pause = Engine.Pause
	for _, id in ipairs(order or SortedKeys(pack.registry or {})) do
		Engine:AddEntry(pack, id, pack.registry[id], false)
		if pause then pause() end
	end
	-- formato vecchio, convertito
	for _, ph in ipairs(pack.phrases or {}) do Engine:AddLegacyPhrase(pack, ph) end
	for _, f in ipairs(pack.frames or {}) do Engine:AddFrame(pack, f) end
	for _, name in ipairs(SortedKeys(pack.vocab or {})) do Engine:AddVocab(pack, name, pack.vocab[name]) end

	-- testi per lingua: texts = { itIT = { [id] = ... } }; translations è il vecchio nome
	for _, key in ipairs({ "texts", "translations" }) do
		local byLang = pack[key]
		for _, lang in ipairs(SortedKeys(byLang or {})) do
			if LangCode(lang) then
				for id, list in pairs(byLang[lang]) do Engine:AddTexts(lang, id, list, pack.id) end
			end
		end
	end
	Engine:FlushPending()
	-- C0f: texts that came before their rule, for a rule not registered for the character, wait no more
	local skipped = Engine.skipped[pack.id]
	if skipped and next(Engine.pendingTexts) then
		for id in pairs(skipped) do Engine.pendingTexts[id] = nil end
	end

	-- #84: le tabelle sorgente non servono più (regole, testi, cornici e vocabolario sono nel registro). Il pacchetto
	-- resta registrato con id, nome, lingue, dichiarazioni e gli elenchi che legge il validatore.
	pack.registry, pack.texts, pack.translations, pack.phrases, pack.frames, pack.vocab = nil, nil, nil, nil, nil, nil
end

-- removes from a list (in place) the entries whose `pack` field is packId, or (#138) the ords in the set `gone`; true
-- if something was removed. C0b: with `from`, the lowest ord of `gone`, the list is a list of ords in order of
-- registration, so only its tail (the ords from `from` on) is walked: a dropped area costs its own rules, not the length
-- of the lists it shares with the base content.
local function Without(list, packId, gone, from)
	local j, removed, start = 0, false, 1
	if from then
		start = #list + 1
		while start > 1 and list[start - 1] >= from do start = start - 1 end
		j = start - 1
	end
	for i = start, #list do
		local x = list[i]
		list[i] = nil
		if gone and gone[x] or not gone and x.pack == packId then
			removed = true
		else
			j = j + 1
			list[j] = x
		end
	end
	return removed
end

-- C0j (ADR 0057): the rules of `gone` out of the split of a group and of its share splits, in place (each list is in
-- order of registration, so Without walks only its tail from `from`); `s` was up to date before the group lost them
local function CutSplit(s, list, gone, from)
	for t = 0, Engine.MAX_TIER do Without(s[t], nil, gone, from) end
	Without(s.sit, nil, gone, from)
	s.n = #list
	for _, ss in pairs(s.shares or EMPTY_LIST) do
		for t = 0, Engine.MAX_TIER do
			Without(ss.pref[t], nil, gone, from)
			Without(ss.rest[t], nil, gone, from)
			ss.done[t] = #s[t]
		end
	end
end

---Drops a pack from the registry: its rules (with their texts, in every language), frames and vocabulary entries
---leave byId, byEvent, the selection index, frames and vocab, so the garbage collector can free them. Used by the
---regional packs when the character leaves the region (#101, ADR 0025): WoW cannot unload an addon, only its data.
---Event, style, category and condition declarations stay (they are small and other packs may use them). Texts that
---other packs added to the dropped rules go with them.
---@param packId string
---@return integer dropped number of rules removed (nil if the pack is not registered)
function Engine:DropPack(packId)
	if not self.packs[packId] then return nil end
	self:HidePack(packId)
	return self:FreePack(packId)
end

-- the ords of a pack out of byEvent and the index (and out of the staging lists, C0b)
local function HideOrds(byEvent, index, events, packId, gone, from)
	for ev in pairs(events) do
		if byEvent[ev] then
			Without(byEvent[ev], packId, gone, from)
			if #byEvent[ev] == 0 then byEvent[ev] = nil end
		end
		for _, byKey in pairs(index[ev] or EMPTY_LIST) do
			for k, list in pairs(byKey) do
				-- C0j: the split of the group (and its share splits) loses the same rules, in place: it is brought up
				-- to date first, so what is left of it is up to date after the cut
				local s = splits[list]
				if s then Engine.Split(list); ExtendShares(s) end
				if Without(list, packId, gone, from) and s then CutSplit(s, list, gone, from) end
				if #list == 0 then byKey[k] = nil end
			end
		end
	end
end

---C0b, the first half of DropPack: the rules of the pack leave byEvent, the index and the staging lists at once, so no
---pick sees them any more; their columns and texts stay until Engine:FreePack.
---@param packId string
function Engine:HidePack(packId)
	local pack = self.packs[packId]
	if not pack or pack.gone then return end
	local events, gone = {}, {}
	for r = pack.first or 1, pack.last or 0 do
		local shape = SHAPE[r]
		if shape and shape.pack == packId then
			gone[r] = true
			for _, ev in ipairs(shape.events) do events[ev] = true end
		end
	end
	pack.gone = gone
	HideOrds(self.byEvent, self.index, events, packId, gone, pack.first)
	if self.staging then HideOrds(self.staging.byEvent, self.staging.index, events, packId, gone, pack.first) end
end

---C0b, the second half of DropPack: frees the columns and the texts of the rules of a hidden pack (Engine.Pause
---between two rules), then its frames and vocabulary, and forgets the pack.
---@param packId string
---@return integer? dropped number of rules removed (nil if the pack is not registered)
function Engine:FreePack(packId)
	local pack = self.packs[packId]
	if not pack then return nil end
	if not pack.gone then self:HidePack(packId) end
	local pause, n = Engine.Pause, 0
	-- the columns and the texts of the rules (#138); a rule freed by a run that stopped half-way is skipped
	for r = pack.first or 1, pack.last or 0 do
		if pack.gone[r] then
			if SHAPE[r] then
				local id = ID[r]
				ReleaseShape(SHAPE[r])
				ReleaseWhen(WHEN[r])
				for _, store in pairs(self.TX) do FreeTexts(store, r) end
				ordOf[id], self.pendingTexts[id], views[r] = nil, nil, nil
				ID[r], SHAPE[r], WHEN[r], STYLES[r], TAGS[r], THEME[r], MOTIFS[r], IMPURE[r] = nil, nil, nil, nil, nil,
					nil, nil, nil
				if pause then pause() end
			end
			n = n + 1
		end
	end
	-- a pack dropped from the top gives its ords back, so a region left and the next one entered reuse them and the
	-- columns do not grow with every change; only the order of the rules counts, never the number
	while self.nextOrd > 0 and SHAPE[self.nextOrd] == nil do self.nextOrd = self.nextOrd - 1 end
	for _, store in pairs(self.TX) do TrimTexts(store) end
	for _, list in pairs(self.frames) do Without(list, packId) end
	for _, list in pairs(self.loreFrames) do Without(list, packId) end
	for _, list in pairs(self.vocab) do Without(list, packId) end
	for i = #self.loadIssues, 1, -1 do
		if self.loadIssues[i].pack == packId then table.remove(self.loadIssues, i) end
	end
	self.packs[packId], pack.gone = nil, nil
	self.skipped[packId] = nil
	for i, id in ipairs(self.packOrder) do
		if id == packId then table.remove(self.packOrder, i); break end
	end
	return n
end

---Aggiunge testi o traduzioni a frasi già registrate (anche di altri pacchetti): { [id] = "testo" | { varianti } }.
---@param lang string codice lingua ("it", "itIT", "de"...)
---@param map table<string, string|table>
---@param packId? string pacchetto che li fornisce: se è spento, i suoi testi non si usano
function NS:AddTexts(lang, map, packId)
	Engine:AddTranslations(lang, map, packId)
end
NS.AddTranslations = NS.AddTexts

-- statistiche per /au stats: frasi con almeno una variante nella lingua
function Engine:Stats(lang)
	local byEvent, total = {}, 0
	for ev, list in pairs(self.byEvent) do
		local n = 0
		for _, r in ipairs(list) do
			if Engine.TextCount(r, lang) > 0 then n = n + 1 end
		end
		byEvent[ev] = n
	end
	for _, r in pairs(ordOf) do
		if Engine.TextCount(r, lang) > 0 then total = total + 1 end
	end
	return total, byEvent
end
