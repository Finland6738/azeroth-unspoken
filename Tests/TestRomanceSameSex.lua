-- Tests of same-sex flirts (ADR 0062, docs/specs/romance.md point 25): Systems/Romance.lua (Gate with sameSex, Flirts,
-- Answer, AnswerSameSex, Cool, Reply), Systems/Relationships.lua (R:SameSexFlirtEligible, version 11), Data/Romance.lua
-- (samesex, romance_insist) and the content of base_romance (rom.samesex.*).
--   - the gate: a humanoid NPC of the character's own sex passes only when the caller asks for it; every other gate holds;
--     the fixed rule of ADR 0037 is unchanged; a non-humanoid or an unknown sex gets nothing;
--   - the flirt answer appears and is always refused: no attraction, no stage, no beloved, no moment, no jealousy;
--   - the third attempt: the firmer pool, a little trust lost, never below Acquaintance unless the data says so;
--   - the saved data (version 11, the stage samesex, the counter ss); nothing with other players;
--   - the content: the pools by sex and level, children only with a living race, never for the Forsaken, no modern
--     labels, and in play.
local NS = ...
local Engine, Config, R, I, N, LM = NS.Engine, NS.Config, NS.Relationships, NS.Interlocutor, NS.NPCAlive, NS.LivingMemory
local Ro, Narrator, Director = NS.Romance, NS.Narrator, NS.Director

-- the first part draws from its own test packs; the content part (at the end) turns base_romance back on
NS.db.disabledPacks.base_romance = true

local MALE, FEMALE = 2, 3
local DAY = 86400
local BRAN, GARR, VEX, ORLA, SELA = 71001, 71002, 71003, 71004, 71005

local function Guid(id) return ("Creature-0-3134-0-6-%d-0000A2E9A1"):format(id) end
local function Near(a, b, eps) return type(a) == "number" and type(b) == "number" and math.abs(a - b) <= (eps or 0.01) end

NS:RegisterNPCs({ pack = "sstest",
	[BRAN] = { name = "Bran", role = "innkeeper", race = "Human" },
	[GARR] = { name = "Garr", role = "guard", race = "Orc" },
	[VEX] = { name = "Vex", role = "merchant", race = "Scourge" },
	[ORLA] = { name = "Orla", role = "innkeeper", race = "Dwarf" },
	[SELA] = { name = "Sela", role = "trainer", race = "NightElf", temperament = "stoic" },
})

NS:RegisterDialogues({ pack = "sstest", flirts = {
	{ id = "glance", kind = "glance", stage = { "none", "vowed" }, tier = 1,
		label = { en = "Hold their gaze a moment longer.", it = "Reggi il suo sguardo un attimo di più." } },
	{ id = "word_alone", kind = "moment", moment = "declaration", stage = { "courtship", "courtship" }, tier = 1,
		label = { en = "Ask for a word alone.", it = "Chiedi una parola in disparte." } },
} })

local function Rule(event, when) return { event = event, speaker = "npc", styles = { "everyday" }, conditions = when } end
NS:RegisterPack({ id = "sstest_lines", languages = { "enUS", "itIT" },
	events = {
		npcd_romance_welcome = { category = "social", chance = 0, cooldown = 0 },
		npcd_romance_refuse = { category = "social", chance = 0, cooldown = 0 },
		npcd_romance_samesex = { category = "social", chance = 0, cooldown = 0 },
	},
	registry = {
		["st.welcome"] = Rule("npcd_romance_welcome", { romanceTier = 1 }),
		["st.refuse"] = Rule("npcd_romance_refuse", { romanceTier = 1 }),
		["st.samesex"] = Rule("npcd_romance_samesex", { romanceTier = 1 }),
	},
	texts = {
		enUS = { ["st.welcome"] = "A warm smile.", ["st.refuse"] = "A gentle no.", ["st.samesex"] = "My heart turns elsewhere." },
		itIT = { ["st.welcome"] = "Un sorriso caldo.", ["st.refuse"] = "Un no gentile.", ["st.samesex"] = "Il mio cuore guarda altrove." },
	} })
NS:RegisterPack({ id = "sstest_insist", languages = { "enUS", "itIT" },
	events = { npcd_romance_samesex_insist = { category = "social", chance = 0, cooldown = 0 } },
	registry = { ["st.insist"] = Rule("npcd_romance_samesex_insist", { romanceTier = 1 }) },
	texts = { enUS = { ["st.insist"] = "We have spoken of this." }, itIT = { ["st.insist"] = "Ne abbiamo già parlato." } } })

local BASE = Ro.config.affinity.base
local function Fresh()
	NS.cdb.relationships = nil
	NS.cdb.memories = nil
	Config.Merge(Config.characterDefaults, NS.cdb)
	LM.readOnly = false
	LM:StartSession()
	LM:Sanitize()
	R.readOnly = false
	NS.Diagnostics.errors = {}
	R:Sanitize()
	R.candidates, R.dismissed, R.session = {}, {}, { seen = {}, offered = {} }
	R.interaction, R.questGiver, R.questTaker, R.group, R.groupDirty = nil, nil, nil, nil, true
	I:OnInit()
	for k, v in pairs(Config.defaults.relations) do NS.db.relations[k] = v end
	NS.db.relations.favours, NS.db.relations.nicknames, NS.db.relations.localNotices = false, false, false
	NS.db.relations.levelNotices = false
	NS.db.relations.attraction = true
	for k in pairs(NS.db.modules) do NS.db.modules[k] = (k ~= "audio") end
	NS.db.npcAlive.autoOffer = true
	NS.db.output.npcDialogues = true
	NS.db.output.privateNarrator = true
	P.target, P.npc, P.party, P.group, P.raid, P.cinematic = nil, nil, nil, false, false, false
	P.zone, P.subzone, P.combat, P.dead, P.hp, P.hpMax, P.resting = "Durotar", "", false, false, 100, 100, false
	P.level, P.hour, P.isDay, P.sex, P.race, P.class = 30, 14, nil, MALE, "Orc", "WARRIOR"
	SECRET_UNITS = {}
	NS.db.locale, NS.db.enabled, NS.paused, NS.db.chance = "it", true, false, {}
	NS.db.intensity, NS.db.proseDepth = 50, "literary"
	NS.db.pacing.globalCooldownSeconds = 0
	NS.Gateway:Discard()
	Narrator:Clear()
	Narrator:ClearHistory()
	Director.queue, Director.log = {}, {}
	NS.Pacing:Reset()
	if NS.Personality then NS.Personality:SetArchetype("neutral") end
	NS.Consent:Reset()
	N:OnInit()
	Ro:OnInit()
	Ro.random = function() return 0.5 end
	Ro.config.affinity.base = BASE
	Ro.config.samesex.insist, Ro.config.samesex.floor = 3, "acquaintance"
	NS.DialogueFrame.ROMANCE = true
	NS.RomanceFrame = nil
	SENT = {}
	ADVANCE(20)
end

-- an interaction with an NPC: a man, humanoid, unless the test says otherwise
local function Talk(id, name, npc)
	npc = npc or {}
	local sex = npc.sex
	if sex == nil then sex = MALE elseif sex == false then sex = nil end
	P.npc = { name = name, guid = Guid(id), sex = sex, reaction = 5,
		ctype = npc.ctype == nil and "Humanoid" or (npc.ctype or nil), ctypeID = npc.ctypeID == nil and 7 or (npc.ctypeID or nil) }
	ADVANCE(16)
	FIRE("GOSSIP_SHOW")
end

local function Npc(id) return R:Get("npc", id) end
local function Later(seconds) FAKE_EPOCH = FAKE_EPOCH + seconds end

local AXES = {
	acquaintance = { affection = 20, trust = 20, familiarity = 40 },
	friend = { affection = 60, trust = 40, familiarity = 50 },
	close = { affection = 80, trust = 70, familiarity = 80 },
}
local function Meet(id, name, band, attraction, npc)
	Talk(id, name, npc)
	N:End("closed")
	local rec = Npc(id)
	for k, v in pairs(AXES[band or "friend"]) do rec[k] = v end
	rec.attraction, rec.today = attraction, nil
	T.eq(select(2, R:Disposition(R:Axes(rec))), band or "friend", ("set up as %s"):format(band or "friend"))
	return rec
end

local function Band(rec) return select(2, R:Disposition(R:Axes(rec))) end

local function Entries(kind)
	local out = {}
	for _, e in ipairs(LM.session.entries) do if e.kind == kind then table.insert(out, e) end end
	return out
end

local function ChatSent()
	for _, s in ipairs(SENT) do
		if type(s) == "string" and s:sub(1, 6) ~= "PRINT:" then return s end
	end
	return nil
end

local function Open(id, name, npc)
	Talk(id, name, npc)
	local ok, why
	if N.state == "offered" then ok, why = N:Open() else ok, why = N:Start((N:Identify())) end
	T.ok(ok, "the dialogue opens: " .. tostring(why))
	return N.session
end

local function FlirtChoices()
	local out = {}
	for i, c in ipairs(N.session and N.session.choices or {}) do
		if c.romance then table.insert(out, { index = i, flirt = c.flirt, moment = c.moment }) end
	end
	return out
end

-- opens a dialogue, chooses its flirt and returns the NPC's line (nil without a flirt) and the NPC's trust just before
-- the choice (the meeting itself may raise it)
local function Flirt(id, name, npc)
	Open(id, name, npc)
	local f = FlirtChoices()[1]
	if not f then N:End("closed") return nil end
	local trust = Npc(id).trust
	T.ok(N:Choose(f.index), "the flirt is chosen")
	local line = N.session and N.session.line
	N:End("closed")
	return line, trust
end

local WHO = function(id, name) return { kind = "npc", npcID = id, name = name, role = "innkeeper" } end

---------------------------------------------------------------------------
-- The data
---------------------------------------------------------------------------
T.run("same sex: the data, the events and the version", function()
	local c = Ro.config.samesex
	T.ok(c.insist == 3 and c.floor == "acquaintance", "insisting from the third attempt, never below Acquaintance")
	local row = R.config.increments.romance_insist
	T.ok(row and row.gain.trust == -2, "the row romance_insist: trust -2")
	local axes = 0
	for _ in pairs(row.gain) do axes = axes + 1 end
	T.eq(axes, 1, "romance_insist touches trust only (never attraction)")
	T.ok(Ro.EVENTS.npcd_romance_samesex and Ro.EVENTS.npcd_romance_samesex_insist, "two romance events (they carry romanceTier)")
	T.eq(R.VERSION, 13, "relationships version 13 (FX-6 13; ADR 0062 made it 11: the stage samesex and ss; FX-1 12)")
	T.eq(Config.characterDefaults.relationships.version, 13, "the defaults follow")
	T.ok(Ro.STAGES_SAVED.samesex and Ro.STAGE_INDEX.samesex == 0, "the stage samesex is saved and counts as none")
	T.ok(Engine.CONDITION_VALUES.romanceStage.samesex, "and is a value of the condition romanceStage")
end)

---------------------------------------------------------------------------
-- The gate
---------------------------------------------------------------------------
T.run("same sex: the gate opens only when asked, and every other gate holds", function()
	Fresh()
	Meet(BRAN, "Bran")
	T.eq(select(2, Ro:Gate(BRAN)), "sex", "two men: the fixed rule of ADR 0037 for romance itself")
	T.ok(not R:RomanceEligible(BRAN), "RomanceEligible unchanged")
	T.ok(R:SameSexFlirtEligible(BRAN), "SameSexFlirtEligible: a humanoid of the same sex")
	local ok, why, rec, same = Ro:Gate(BRAN, { sameSex = true })
	T.ok(ok and why == nil and rec ~= nil and same == true, "the flirts' gate opens, and says it is the same sex")
	local function Why() return select(2, Ro:Gate(BRAN, { sameSex = true })) end
	NS.db.relations.attraction = false
	T.eq(Why(), "attraction", "the attraction axis off")
	NS.db.relations.attraction = true
	NS.db.relations.romanceActive = false
	T.eq(Why(), "off", "Active romance off")
	NS.db.relations.romanceActive = true
	NS.Personality:ToggleTopic("romance")
	T.eq(Why(), "avoid", "the soul avoids romance")
	NS.Personality:ToggleTopic("romance")
	Ro.config.exclude[BRAN] = true
	T.eq(Why(), "excluded", "excluded by the data")
	Ro.config.exclude[BRAN] = nil
	P.combat = true
	T.eq(Why(), "combat", "in combat")
	P.combat = false
	Npc(BRAN).foe = { t = time(), n = 1 }
	T.eq(Why(), "foe", "a grudge")
	Npc(BRAN).foe = nil
	-- opposite sex: the fourth value stays empty
	Meet(ORLA, "Orla", "friend", nil, { sex = FEMALE })
	local ok2, _, _, same2 = Ro:Gate(ORLA, { sameSex = true })
	T.ok(ok2 and same2 == nil, "opposite sex: the ordinary gate")
	-- a stranger: under Acquaintance
	Fresh()
	Talk(BRAN, "Bran")
	N:End("closed")
	T.eq(select(2, Ro:Gate(BRAN, { sameSex = true })), "level", "a stranger: no flirt")
	-- a creature of the same sex
	Fresh()
	Meet(BRAN, "Bran", "friend", nil, { ctype = "Beast", ctypeID = 1 })
	T.eq(select(2, Ro:Gate(BRAN, { sameSex = true })), "creature", "a beast: never")
	T.ok(not R:SameSexFlirtEligible(BRAN), "not eligible")
	-- an unknown sex
	Fresh()
	Meet(BRAN, "Bran", "friend", nil, { sex = false })
	T.eq(select(2, Ro:Gate(BRAN, { sameSex = true })), "unknown", "no sex given: nothing")
	T.ok(not R:SameSexFlirtEligible(BRAN), "not eligible")
end)

---------------------------------------------------------------------------
-- Always refused
---------------------------------------------------------------------------
T.run("same sex: the flirt appears, early and courteous, and is always refused", function()
	Fresh()
	local rec = Meet(BRAN, "Bran", "close", 60)
	Ro.config.affinity.base = 999   -- an opposite-sex NPC would welcome anything
	local s = Open(BRAN, "Bran")
	local flirts = FlirtChoices()
	T.eq(#flirts, 1, "one flirt answer (maxEarly), even at attraction 60 with a close friend")
	T.eq(flirts[1] and flirts[1].flirt, "sstest:glance", "the first-stage flirt, never a moment answer")
	local neutral = #s.choices - #flirts
	T.ok(neutral >= 1, "the neutral answers are there")
	T.ok(N:Choose(flirts[1].index), "chosen")
	T.eq(N.session.line.text, "Il mio cuore guarda altrove.", "the NPC answers from npcd_romance_samesex")
	T.eq(#FlirtChoices(), 0, "no flirt for the rest of the talk")
	T.eq(#N.session.choices, neutral, "the neutral answers stay")
	N:End("closed")
	T.eq(rec.attraction, 60, "attraction unchanged (not even the -1 of an ordinary refusal)")
	T.eq(rec.romance.st, "samesex", "the stage samesex")
	T.eq(rec.romance.ss, 1, "one attempt")
	T.ok(Near(rec.romance.ssc - time(), 20 * 3600), "20 hours of quiet (#353: its own wait, ssc)")
	T.eq(rec.romance.cd, nil, "#353: the shared wait of the record untouched")
	T.eq(select(2, Ro:Gate(BRAN, { sameSex = true })), "resting", "no flirt meanwhile")
	T.eq(Ro:Beloved(), nil, "no beloved")
	T.eq(#Entries("relation_refused"), 1, "the journal keeps a refusal, once")
	local last = Ro.session.last
	T.ok(last.sameSex and last.outcome == "refuse" and last.attempts == 1, "the last answer: a same-sex refusal")
	-- many more attempts, a day apart: always refused, attraction never moves, the stage never moves
	for i = 2, 8 do
		Later(DAY)
		rec.trust = AXES.close.trust   -- the cooling is tested apart
		local line = Flirt(BRAN, "Bran")
		T.ok(line ~= nil, "attempt " .. i .. ": a flirt is offered and answered")
		T.eq(Ro.session.last.outcome, "refuse", "attempt " .. i .. ": refused")
	end
	T.eq(rec.attraction, 60, "attraction still 60")
	T.eq(rec.romance.st, "samesex", "still samesex")
	T.eq(Ro.Stage(rec), "samesex", "Stage")
	T.eq(Ro:Advance(BRAN, rec), "samesex", "a meeting never advances it")
	T.eq(Ro:DueMoment(BRAN, rec), nil, "no moment is ever due")
	T.eq(rec.romance.ss, 8, "eight attempts counted")
	T.eq(#Entries("relation_refused"), 1, "still one journal line")
	T.eq(Ro:Text(BRAN, rec), "", "the Relationships window shows no romance")
	T.eq(ChatSent(), nil, "nothing in chat")
	-- direct calls: Answer never welcomes, whatever the score
	Later(DAY)
	local outcome = Ro:Answer(WHO(BRAN, "Bran"), Ro.flirtByKey["sstest:glance"], NS:BuildContext())
	T.eq(outcome, "refuse", "Answer: refuse")
	T.eq(rec.attraction, 60, "attraction 60")
	-- a moment can never be opened with them
	rec.romance.cd = nil
	T.ok(not Ro:CanOpen(BRAN, "declaration") and not Ro:CanOpen(BRAN, "date"), "no moment opens")
end)

T.run("same sex: a woman and a woman, the same", function()
	Fresh()
	P.sex = FEMALE
	local rec = Meet(ORLA, "Orla", "friend", nil, { sex = FEMALE })
	Ro.config.affinity.base = 999
	local line = Flirt(ORLA, "Orla", { sex = FEMALE })
	T.eq(line and line.text, "Il mio cuore guarda altrove.", "refused from npcd_romance_samesex")
	T.eq(rec.attraction, nil, "no attraction")
	T.eq(rec.romance.st, "samesex", "the stage samesex")
end)

T.run("same sex: the opposite sex is unchanged", function()
	Fresh()
	local rec = Meet(ORLA, "Orla", "friend", 3, { sex = FEMALE })
	Ro.config.affinity.base = 90
	local line = Flirt(ORLA, "Orla", { sex = FEMALE })
	T.eq(line and line.text, "Un sorriso caldo.", "a man and a woman: welcomed")
	T.ok(rec.attraction > 3, "attraction grew")
	T.eq(rec.romance.ss, nil, "no same-sex attempt counted")
	T.ok(rec.romance.st ~= "samesex", "an ordinary stage: " .. tostring(rec.romance.st))
end)

---------------------------------------------------------------------------
-- Insisting
---------------------------------------------------------------------------
T.run("same sex: from the third attempt, the firmer line and a little trust lost", function()
	Fresh()
	local rec = Meet(BRAN, "Bran", "close", nil)
	local line, trust = Flirt(BRAN, "Bran")
	T.eq(line.text, "Il mio cuore guarda altrove.", "first: the ordinary refusal")
	T.eq(rec.trust, trust, "first: no trust lost")
	Later(DAY)
	line, trust = Flirt(BRAN, "Bran")
	T.eq(line.text, "Il mio cuore guarda altrove.", "second: the ordinary refusal")
	T.eq(rec.trust, trust, "second: no trust lost")
	Later(DAY)
	line, trust = Flirt(BRAN, "Bran")
	T.eq(line.text, "Ne abbiamo già parlato.", "third: the firmer one")
	local t = R:Temper(BRAN, rec, "romance_insist").gain
	T.ok(Near(rec.trust, trust - 2 * t), ("third: trust -2 (times the temperament %.2f): %s"):format(t, tostring(rec.trust)))
	T.eq(rec.attraction, nil, "never attraction")
	T.ok(Ro.session.last.insist and Ro.session.last.cooled, "the last answer insisted and cooled")
	T.eq(rec.foe, nil, "no grudge")
	Later(DAY)
	line, trust = Flirt(BRAN, "Bran")
	T.eq(line.text, "Ne abbiamo già parlato.", "fourth: firmer again")
	T.ok(rec.trust < trust, "fourth: trust lost again")
	-- without lines of the firmer pool, the ordinary one answers
	NS.db.disabledPacks.sstest_insist = true
	Later(DAY)
	T.eq(Flirt(BRAN, "Bran").text, "Il mio cuore guarda altrove.", "no firmer line: the ordinary refusal")
	NS.db.disabledPacks.sstest_insist = nil
	T.eq(ChatSent(), nil, "nothing in chat")
end)

T.run("same sex: insisting never brings the NPC below Acquaintance unless the data says so", function()
	Fresh()
	local rec = Meet(BRAN, "Bran", "acquaintance", nil)
	-- just above the floor: a trust loss would take the NPC down (no meeting here: the answer is asked directly)
	local lo, hi = -100, rec.trust
	T.ok(Band(rec) == "acquaintance", "acquaintance at the start")
	rec.trust = lo
	T.ok(Band(rec) ~= "acquaintance", "and below it with no trust")
	for _ = 1, 30 do
		local mid = (lo + hi) / 2
		rec.trust = mid
		if Band(rec) == "acquaintance" then hi = mid else lo = mid end
	end
	rec.trust = hi + 0.5
	T.eq(Band(rec), "acquaintance", "acquaintance, at the edge")
	rec.romance = { st = "samesex", ss = 2 }
	local trust = rec.trust
	local who, glance = WHO(BRAN, "Bran"), Ro.flirtByKey["sstest:glance"]
	T.eq(Ro:Answer(who, glance, NS:BuildContext()), "refuse", "refused")
	T.eq(rec.romance.ss, 3, "the third attempt")
	T.eq(rec.trust, trust, "the loss is undone: still acquaintance")
	T.eq(Band(rec), "acquaintance", "the level stays")
	T.eq(Ro.session.last.cooled, false, "not cooled")
	-- with no floor in the data the loss goes through
	Ro.config.samesex.floor = false
	rec.romance.ssc = nil
	Ro:Answer(who, glance, NS:BuildContext())
	T.ok(rec.trust < trust, "floor = false: the trust goes down")
	T.ok(Band(rec) ~= "acquaintance", "and the level with it")
	-- a pack can move the threshold
	Fresh()
	Ro.config.samesex.insist = 1
	local r2 = Meet(GARR, "Garr", "friend", nil)
	local _, t0 = Flirt(GARR, "Garr")
	T.ok(r2.trust < t0, "insist = 1: the first attempt already cools")
end)

---------------------------------------------------------------------------
-- Saved data, commands, players
---------------------------------------------------------------------------
T.run("same sex: the saved data keep the stage and the attempts", function()
	Fresh()
	NS.cdb.relationships = { version = 10, players = {}, npcs = {
		[1] = { first = 1, last = 2, count = 1, romance = { st = "samesex", ss = 4, t = 1, cd = time() + 3600 } },
		[2] = { first = 1, last = 2, count = 1, romance = { st = "samesex", ss = 1e9 } },
	} }
	R:Sanitize()
	local d = R:Data()
	T.eq(d.version, 13, "version 10 moves to 13")
	T.eq(d.npcs[1].romance.st, "samesex", "the stage kept")
	T.eq(d.npcs[1].romance.ss, 4, "the attempts kept")
	T.ok(d.npcs[1].romance.ssc ~= nil and d.npcs[1].romance.cd == nil, "the quiet kept, moved to ssc (version 12, #353)")
	T.ok(d.npcs[1].romance.sst == 1 and d.npcs[1].romance.t == nil, "the last flirt moved to sst")
	T.eq(d.npcs[2].romance.ss, Ro.COUNTER_MAX, "the attempts within bounds")
	T.eq(d.beloved, nil, "never a beloved")
	-- data of a newer version stay read-only (ADR 0006)
	NS.cdb.relationships = { version = 14, players = {}, npcs = {} }
	R:Sanitize()
	T.ok(R.readOnly, "version 13: read-only")
	R.readOnly = false
end)

T.run("FX-1 #353: a same-sex unit of the beloved's npcID never touches the beloved's record", function()
	Fresh()
	-- flirts of later stages and of tier 2, which a same-sex unit must never be offered
	NS:RegisterDialogues({ pack = "ss353", flirts = {
		{ id = "late", kind = "compliment", stage = { "declared", "vowed" }, tier = 1,
			label = { en = "Say you missed them.", it = "Dille che ti è mancata." } },
		{ id = "warm", kind = "invite", stage = { "none", "vowed" }, tier = 2,
			label = { en = "Ask them to stay a while longer.", it = "Chiedile di restare ancora un po'." } },
	} })
	-- the beloved: a woman with Bran's npcID (a generic NPC can be both), declared, at an inn at night, tone Intimate
	local rec = Meet(BRAN, "Bran", "close", 60, { sex = FEMALE })
	local t0 = time() - 7 * 3600
	rec.romance = { st = "declared", t = t0 }
	R:Data().beloved = BRAN
	NS.db.relations.romanceTone = 2
	P.resting, P.hour = true, 23
	T.eq(Ro:TierCap(rec, NS:BuildContext()), 2, "the record allows tier 2 with the beloved")
	-- a man with the same npcID
	Open(BRAN, "Bran", { sex = MALE })
	local flirts = FlirtChoices()
	T.eq(#flirts, 1, "one flirt (the first stage's maxEarly)")
	T.eq(flirts[1] and flirts[1].flirt, "sstest:glance", "the first stage, tier 1: never 'late' nor 'warm'")
	T.ok(N:Choose(flirts[1].index), "chosen")
	T.eq(N.session.line.text, "Il mio cuore guarda altrove.", "a same-sex refusal")
	N:End("closed")
	local r = rec.romance
	T.eq(r.st, "declared", "the beloved's stage unchanged")
	T.eq(r.cd, nil, "no wait on the beloved's record")
	T.eq(r.t, t0, "the beloved's last flirt unchanged")
	T.ok(r.ssc and r.ssc > time() and r.sst and r.sst > t0, "the same-sex wait kept apart (sst, ssc)")
	T.eq(r.ss, 1, "the attempts counted")
	T.eq(Ro:Beloved(), BRAN, "still the beloved")
	-- the man is resting; the woman is not
	T.eq(select(2, Ro:Gate(BRAN, { sameSex = true })), "resting", "the same-sex unit waits")
	Talk(BRAN, "Bran", { sex = FEMALE })
	N:End("closed")
	T.ok(Ro:Gate(BRAN), "the beloved's own gate stays open")
	NS.db.relations.romanceTone = 1
	P.resting, P.hour = false, 14
	Ro:DropFlirts("ss353")
end)

T.run("same sex: /au romance why says so; no flirt with a player", function()
	Fresh()
	Meet(BRAN, "Bran", "friend", nil)
	Flirt(BRAN, "Bran")
	SENT = {}
	NS.db.locale = "en"
	Ro:Command("why")
	local said = table.concat(SENT, "\n")
	T.ok(said:find("never returns a flirt", 1, true) and said:find("attempt 1", 1, true), "why: a same-sex refusal: " .. said)
	NS.db.locale = "it"
	-- a real person's character: the addon never speaks for them, and offers nothing
	T.eq(#Ro:Flirts({ kind = "player", name = "Someone" }, NS:BuildContext(), {}), 0, "no flirt with a player")
	-- the interface texts
	for _, lang in ipairs({ "it", "en" }) do
		local ui = NS.languages[lang].ui
		T.ok(type(ui.rom_why_samesex) == "string" and select(2, ui.rom_why_samesex:gsub("%%[sd]", "")) == 2, lang .. ": rom_why_samesex, two values")
	end
end)

---------------------------------------------------------------------------
-- The content (base_romance)
---------------------------------------------------------------------------
NS.db.disabledPacks.base_romance = nil
NS.db.disabledPacks.sstest_lines = true
NS.db.disabledPacks.sstest_insist = true

local PACK = "base_romance"
local SS, INSIST = "npcd_romance_samesex", "npcd_romance_samesex_insist"
local LIVING = { Human = true, Dwarf = true, NightElf = true, Gnome = true, Orc = true, Troll = true, Tauren = true }
local LEVELS = { stranger = "neutral", acq = "acquaintance", friend = "friend", close = "close" }

local RULES = {}
for _, id in ipairs(Engine:PackIds(PACK) or {}) do
	local p = Engine.byId[id]
	local ev = p and (p.event or (p.events and p.events[1]))
	if ev == SS or ev == INSIST then RULES[id] = p end
end

local function Texts(p, lang)
	local out = {}
	for _, v in ipairs(p.text[lang] or {}) do if Engine.VariantOk(v) then table.insert(out, Engine.VariantView(v).text or "") end end
	return out
end
local function AllTexts(p)
	local out = {}
	for _, lang in ipairs({ "it", "en" }) do
		for _, x in ipairs(Texts(p, lang)) do if type(x) == "string" then table.insert(out, x) end end
	end
	return out
end
local function Has(list, x)
	if type(list) ~= "table" then return list == x end
	for _, v in ipairs(list) do if v == x then return true end end
	return false
end

-- words of children and parents, in both languages (a Forsaken, or a line with no race, never says them)
local CHILD = { "child", "son", "sons", "daughter", "daughters", "babe", "babes", "baby", "babies", "cub", "cubs", "heir",
	"heirs", "offspring", "whelp", "whelps", "brood", "kid", "kids", "bloodline", "lineage", "cradle", "born", "birth",
	"figli", "figlio", "figlia", "figlie", "bambino", "bambina", "bambini", "bambine", "cucciolo", "cuccioli", "erede",
	"eredi", "prole", "pargoli", "culla", "progenie", "stirpe", "nascere", "nascita", "nascite" }
local CHILDSET = {}
for _, w in ipairs(CHILD) do CHILDSET[w] = true end
local function SaysChildren(text)
	for w in NS.Lower(text):gmatch("[%a\128-\255]+") do
		if CHILDSET[w] then return w end
	end
	return nil
end
local LABELS = { "gay", "gays", "lesbian", "lesbians", "lesbica", "lesbiche", "homosexual", "omosessuale", "omosessuali",
	"queer", "straight", "etero", "sex", "sesso", "orientation", "orientamento" }
local LABELSET = {}
for _, w in ipairs(LABELS) do LABELSET[w] = true end

T.run("same sex content: the pools, by sex and level, both languages", function()
	local by, n = {}, 0
	for _, p in pairs(RULES) do
		n = n + 1
		local ev = p.event or p.events[1]
		by[ev] = (by[ev] or 0) + 1
	end
	T.eq(by[SS], 86, "86 refusals")
	T.eq(by[INSIST], 8, "8 firmer refusals")
	for id, p in pairs(RULES) do
		local w = p.when or {}
		T.eq(w.romanceTier, 1, id .. ": tier 1")
		T.ok(w.sex == "male" or w.sex == "female", id .. ": the sex of the character (and of the NPC)")
		T.eq(p.speaker, "npc", id .. ": the NPC's voice")
		local it, en = #Texts(p, "it"), #Texts(p, "en")
		T.ok(it >= 2 and it == en, ("%s: %d Italian and %d English variants"):format(id, it, en))
	end
	-- at least four lines for each sex and level from the rules that ask nothing else of the NPC
	for _, sex in ipairs({ "male", "female" }) do
		for name, band in pairs(LEVELS) do
			local count = { it = 0, en = 0 }
			for _, p in pairs(RULES) do
				local w = p.when or {}
				if (p.event or p.events[1]) == SS and w.sex == sex and w.other == nil and Has(w.disposition, band) then
					for lang in pairs(count) do count[lang] = count[lang] + #Texts(p, lang) end
				end
			end
			T.ok(count.it >= 4 and count.en >= 4, ("%s, %s: %d Italian and %d English lines"):format(sex, name, count.it, count.en))
		end
		local insist = 0
		for _, p in pairs(RULES) do
			if (p.event or p.events[1]) == INSIST and p.when.sex == sex then insist = insist + #Texts(p, "en") end
		end
		T.ok(insist >= 6, sex .. ": the firmer lines: " .. insist)
	end
end)

T.run("same sex content: children only with a living people, never for the Forsaken, never a modern label", function()
	local child, duty, forsaken = {}, {}, {}
	for id, p in pairs(RULES) do
		local w = p.when or {}
		local race = type(w.other) == "table" and w.other.race or nil
		for _, text in ipairs(AllTexts(p)) do
			local word = SaysChildren(text)
			if word then
				T.ok(race ~= nil and LIVING[race] == true, ("%s speaks of children ('%s') but its people is %s"):format(id, word, tostring(race)))
			end
			for x in NS.Lower(text):gmatch("[%a\128-\255]+") do
				T.ok(not LABELSET[x], ("%s: no modern label ('%s')"):format(id, x))
			end
		end
		if race then
			T.ok(LIVING[race] or race == "Scourge", id .. ": a Classic playable people: " .. race)
			T.eq(p.event or p.events[1], SS, id .. ": the people's lines are ordinary refusals")
			local key = race .. ":" .. w.sex
			if race == "Scourge" then forsaken[w.sex] = (forsaken[w.sex] or 0) + 1
			elseif id:find("%.child%.") then child[key] = true
			elseif id:find("%.duty%.") then duty[key] = true end
		end
		if (p.event or p.events[1]) == INSIST then T.ok(race == nil, id .. ": the firmer lines fit anyone") end
	end
	for race in pairs(LIVING) do
		for _, sex in ipairs({ "male", "female" }) do
			T.ok(child[race .. ":" .. sex], ("%s %s: a wish for children"):format(race, sex))
			T.ok(duty[race .. ":" .. sex], ("%s %s: the people's duty"):format(race, sex))
		end
	end
	T.ok((forsaken.male or 0) >= 2 and (forsaken.female or 0) >= 2, "the Forsaken have lines of their own, both sexes")
end)

T.run("same sex content: in play, by people and attempt", function()
	-- a Forsaken man: many refusals, never a word of children
	Fresh()
	local rec = Meet(VEX, "Vex", "friend", nil)
	local ids, kids = {}, 0
	for _ = 1, 40 do
		Later(DAY)
		rec.romance, rec.trust = nil, AXES.friend.trust
		local line = Flirt(VEX, "Vex")
		T.ok(line and line.id:find("^rom%.samesex%."), "a line of base_romance: " .. tostring(line and line.id))
		if line then
			ids[line.id] = true
			T.eq(SaysChildren(line.text), nil, "a Forsaken never speaks of children: " .. line.text)
			if line.id:find("%.child%.") or line.id:find("%.duty%.") then kids = kids + 1 end
		end
	end
	T.eq(kids, 0, "no line of the living peoples")
	local own = false
	for id in pairs(ids) do if id:find("%.forsaken%.m%.") then own = true end end
	T.ok(own, "the Forsaken's own lines come up")
	-- an orc man: the children and the duty come up, a minority of the time
	Fresh()
	rec = Meet(GARR, "Garr", "friend", nil)
	kids = 0
	for _ = 1, 60 do
		Later(DAY)
		rec.romance, rec.trust = nil, AXES.friend.trust
		local line = Flirt(GARR, "Garr")
		if line and (line.id:find("%.child%.orc%.m") or line.id:find("%.duty%.orc%.m")) then kids = kids + 1 end
		T.ok(line == nil or not line.id:find("%.forsaken%."), "never a Forsaken line for an orc")
	end
	T.ok(kids >= 3 and kids <= 42, ("an orc: children or duty in %d of 60 refusals (some, a minority)"):format(kids))
	-- a woman's refusal is a woman's: a dwarf woman and a woman character
	Fresh()
	P.sex = FEMALE
	rec = Meet(ORLA, "Orla", "close", nil, { sex = FEMALE })
	for _ = 1, 10 do
		Later(DAY)
		rec.romance, rec.trust = nil, AXES.close.trust
		local line = Flirt(ORLA, "Orla", { sex = FEMALE })
		local p = line and Engine.byId[line.id]
		T.ok(p and p.when.sex == "female", "a woman's line: " .. tostring(line and line.id))
	end
	-- the third attempt: the firmer pool
	rec.romance.ss = 2
	Later(DAY)
	local line = Flirt(ORLA, "Orla", { sex = FEMALE })
	T.ok(line and line.id:find("^rom%.samesex%.insist%.f%."), "the third attempt: a firmer line: " .. tostring(line and line.id))
	T.eq(ChatSent(), nil, "nothing in chat")
end)

T.run("same sex: no error intercepted", function()
	Ro.config.affinity.base = BASE
	local list = {}
	for _, e in pairs(NS.Diagnostics.errors) do table.insert(list, e.module .. ": " .. tostring(e.message)) end
	T.eq(table.concat(list, "; "), "", "no errors")
end)
