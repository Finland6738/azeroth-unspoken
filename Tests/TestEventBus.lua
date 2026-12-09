-- Test di Core/EventBus.lua: envelope del GDD §11.3, deduplicazione, coda, sorgenti WoW
local NS = ...
local Bus, Compat, Diagnostics = NS.EventBus, NS.Compat, NS.Diagnostics
local A, M, R = Compat.AVAILABLE, Compat.MISSING, Compat.RESTRICTED

local function Last() return Bus.recent[#Bus.recent] end
-- l'ultimo evento di un tipo (una morte può aprire un arco, che pubblica ARC_STATE subito dopo)
local function LastOf(kind)
	for i = #Bus.recent, 1, -1 do
		if Bus.recent[i].type == kind then return Bus.recent[i] end
	end
end

T.run("envelope", function()
	local got
	Bus:Subscribe("TEST_ENV", "test", function(env) got = env end)
	local env = Bus:Publish("TEST_ENV", { a = 1, hp = MakeSecret() }, { expect = { "a", "b" } })
	T.ok(got == env, "consegnato")
	T.eq(env.type, "TEST_ENV", "type")
	T.eq(env.timestamp, GetTime(), "timestamp")
	T.eq(env.source, "ADDON", "source predefinita")
	T.eq(env.context.a, 1, "contesto")
	T.eq(env.fields.a, A, "campo presente")
	T.eq(env.fields.b, M, "campo atteso assente")
	T.eq(env.context.hp, nil, "valore segreto escluso")
	T.eq(env.fields.hp, R, "campo segreto")
	env = Bus:Publish("TEST_ENV", nil, { source = Bus.SOURCE.USER, fields = { x = R } })
	T.eq(env.source, "USER", "source esplicita")
	T.eq(env.fields.x, R, "stato noto passato dalla sorgente")
end)

T.run("deduplicazione", function()
	local n = 0
	Bus:Subscribe("TEST_DUP", "test", function() n = n + 1 end)
	local before = Bus.stats.deduplicated
	T.ok(Bus:Publish("TEST_DUP", nil, { key = "k" }), "primo")
	T.eq(Bus:Publish("TEST_DUP", nil, { key = "k" }), nil, "doppione scartato")
	T.ok(Bus:Publish("TEST_DUP", nil, { key = "altra" }), "chiave diversa")
	ADVANCE(2)
	T.ok(Bus:Publish("TEST_DUP", nil, { key = "k" }), "dopo la finestra")
	T.ok(Bus:Publish("TEST_DUP") and Bus:Publish("TEST_DUP"), "senza chiave nessuna deduplicazione")
	T.eq(n, 5, "consegne")
	T.eq(Bus.stats.deduplicated, before + 1, "contatore")
	Bus.dedupWindow.TEST_WIN = 10
	T.ok(Bus:Publish("TEST_WIN"), "finestra per tipo")
	T.eq(Bus:Publish("TEST_WIN"), nil, "finestra per tipo: doppione")
end)

T.run("errori isolati", function()
	local reached = false
	Bus:Subscribe("TEST_ERR", "rotto", function() error("gestore rotto") end)
	Bus:Subscribe("TEST_ERR", "sano", function() reached = true end)
	local errors = #Diagnostics.errors
	Bus:Publish("TEST_ERR")
	T.ok(reached, "l'altro gestore riceve l'evento")
	T.eq(#Diagnostics.errors, errors + 1, "errore annotato")
	T.eq(Diagnostics.errors[#Diagnostics.errors].module, "event:TEST_ERR:rotto", "modulo dell'errore")
	Bus:Unsubscribe("TEST_ERR", "rotto")
	Bus:Publish("TEST_ERR")
	T.eq(#Diagnostics.errors, errors + 1, "Unsubscribe")
end)

T.run("coda senza ricorsione", function()
	local order = {}
	Bus:Subscribe("TEST_A", "test", function()
		table.insert(order, "A-inizio")
		Bus:Publish("TEST_B")
		table.insert(order, "A-fine")
	end)
	Bus:Subscribe("TEST_B", "test", function() table.insert(order, "B") end)
	Bus:Publish("TEST_A")
	T.eq(table.concat(order, ","), "A-inizio,A-fine,B", "B dopo A")

	local count, dropped = 0, Bus.stats.dropped
	Bus:Subscribe("TEST_FLOOD", "test", function()
		for i = 1, 40 do Bus:Publish("TEST_ITEM", { i = i }) end
	end)
	Bus:Subscribe("TEST_ITEM", "test", function() count = count + 1 end)
	Bus:Publish("TEST_FLOOD")
	T.eq(count, 32, "coda limitata")
	T.eq(Bus.stats.dropped, dropped + 8, "eventi in eccesso scartati")
end)

T.run("abbonamento a tutti gli eventi", function()
	local seen = {}
	Bus:Subscribe("*", "test", function(env) seen[env.type] = true end)
	Bus:Publish("TEST_STAR1"); Bus:Publish("TEST_STAR2")
	T.ok(seen.TEST_STAR1 and seen.TEST_STAR2, "ricevuti")
	Bus:Unsubscribe("*", "test")
	T.eq(#Bus:Recent(5), 5, "Recent")
	T.eq(Bus:Recent(1)[1].type, "TEST_STAR2", "Recent dal più recente")
end)

T.run("sorgenti WoW", function()
	ADVANCE(10)
	P.zone = "Duskwood"
	FIRE("ZONE_CHANGED_NEW_AREA")
	local env = Last()
	T.eq(env.type, "ZONE_ENTER", "zona normalizzata")
	T.eq(env.source, "WOW_API", "source WoW")
	T.eq(env.context.zone, "Duskwood", "nome della zona")
	T.eq(env.fields.zone, A, "zona disponibile")
	local published = Bus.stats.published
	FIRE("ZONE_CHANGED_NEW_AREA")
	T.eq(Bus.stats.published, published, "stessa zona subito dopo: doppione")
	T.eq(Bus.rawSeen.ZONE_CHANGED_NEW_AREA, 2, "conteggio eventi WoW")

	P.zone = MakeSecret()
	ADVANCE(10)
	FIRE("ZONE_CHANGED_NEW_AREA")
	T.eq(Last().fields.zone, R, "zona nascosta")
	P.zone = "Duskwood"

	ADVANCE(10)
	P.hp = MakeSecret()
	FIRE("UNIT_HEALTH", "player")
	T.eq(Last().type, "HEALTH_CHANGED", "salute")
	T.eq(Last().fields.hp, R, "salute segreta")
	T.eq(Last().context.hp, nil, "nessun valore segreto nel contesto")
	P.hp = 20
	FIRE("UNIT_HEALTH", "player")
	T.eq(Last().context.hp, 0.2, "salute leggibile")
	FIRE("UNIT_HEALTH", "target")
	T.eq(Last().context.hp, 0.2, "altre unità ignorate")
	P.hp = 100

	SPELLS[133] = "Fireball"
	FIRE("UNIT_SPELLCAST_SENT", "player", "Gnoll", "cast-1", 133)
	T.eq(Last().type, "SPELL_SENT", "incantesimo inviato")
	T.eq(Last().context.target, "Gnoll", "bersaglio dell'incantesimo")
	FIRE("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-1", 133)
	T.eq(Last().type, "SPELL_CAST", "incantesimo")
	T.eq(Last().context.spell, "Fireball", "nome dell'incantesimo")
	published = Bus.stats.published
	FIRE("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-1", 133)
	T.eq(Bus.stats.published, published, "stesso castGUID: doppione")

	FIRE("PLAYER_LEVEL_UP", 31)
	T.eq(Last().type, "LEVEL_UP", "livello")
	T.eq(Last().context.level, 31, "nuovo livello")
	FIRE("PLAYER_DEAD")
	T.eq(LastOf("PLAYER_DEATH").type, "PLAYER_DEATH", "morte")
	FIRE("PLAYER_ALIVE")
	T.eq(Last().type, "PLAYER_REVIVE", "ritorno in vita")
	FIRE("ADDON_RESTRICTION_STATE_CHANGED", 0, 1)
	T.eq(Last().type, "RESTRICTION_CHANGED", "restrizione")
end)

T.run("sorgente inesistente nel client", function()
	local errors = #Diagnostics.errors
	Bus:AddSource("EVENTO_CHE_NON_ESISTE", { normalize = function() return "MAI" end })
	T.eq(Compat:State("event:EVENTO_CHE_NON_ESISTE"), M, "segnato MISSING")
	T.eq(#Diagnostics.errors, errors, "nessun errore")

	Bus:AddSource("PLAYER_LOGIN", { normalize = function() error("normalizzatore rotto") end })
	FIRE("PLAYER_LOGIN")
	T.eq(#Diagnostics.errors, errors + 1, "errore del normalizzatore isolato")
end)

T.run("tabelle limitate e salute segreta (issue #9)", function()
	ADVANCE(100)
	-- lanci: nessuna chiave per castGUID, quindi nessuna crescita
	local before = Bus.lastKeyCount
	for i = 1, 500 do FIRE("UNIT_SPELLCAST_SENT", "player", "Gnoll", "cast-x" .. i, 133) end
	T.eq(Bus.lastKeyCount, before, "SPELL_SENT: nessuna chiave di deduplicazione")
	local n = 0
	for _ in pairs(Bus.lastKey) do n = n + 1 end
	T.eq(n, Bus.lastKeyCount, "contatore coerente con la tabella")
	T.ok(NS.Triggers:PendingCasts() <= 16, "lanci in attesa limitati (nessuna chiusura dei falliti)")

	-- un lancio riuscito libera la voce e il bersaglio resta noto al narratore
	FIRE("UNIT_SPELLCAST_SENT", "player", "Gnoll", "cast-ok", 133)
	local pending = NS.Triggers:PendingCasts()
	FIRE("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-ok", 133)
	T.eq(NS.Triggers:PendingCasts(), pending - 1, "SPELL_CAST libera la voce")

	-- chiavi sempre nuove con una finestra: la tabella resta sotto il tetto
	Bus.dedupWindow.TEST_KEYS = 1
	for i = 1, 2000 do
		ADVANCE(0.1)
		Bus:Publish("TEST_KEYS", nil, { key = "k" .. i })
	end
	T.ok(Bus.lastKeyCount <= 512, "chiavi limitate: " .. Bus.lastKeyCount)
	n = 0
	for _ in pairs(Bus.lastKey) do n = n + 1 end
	T.eq(n, Bus.lastKeyCount, "contatore coerente dopo la pulizia")
	-- la pulizia non rompe la deduplicazione in corso
	Bus:Publish("TEST_KEYS", nil, { key = "ultima" })
	T.eq(Bus:Publish("TEST_KEYS", nil, { key = "ultima" }), nil, "doppione ancora scartato")

	-- salute segreta: una sola pubblicazione nella finestra lunga
	ADVANCE(100)
	P.hp = MakeSecret()
	local published = Bus.stats.published
	for _ = 1, 50 do FIRE("UNIT_HEALTH", "player") end
	T.eq(Bus.stats.published, published + 1, "50 variazioni con salute segreta: un solo evento")
	ADVANCE(31)
	FIRE("UNIT_HEALTH", "player")
	T.eq(Bus.stats.published, published + 2, "dopo la finestra torna un segnale")
	P.hp = 100
end)

---------------------------------------------------------------------------
-- FX-2 (#339, #444): duplicates on identity, one source per event
---------------------------------------------------------------------------
T.run("FX-2 #339: a duplicate does not move the window", function()
	ADVANCE(100)
	local n = 0
	Bus:Subscribe("TEST_SLIDE", "test", function() n = n + 1 end)
	T.ok(Bus:Publish("TEST_SLIDE", nil, { key = "k" }), "first")
	ADVANCE(0.5); T.eq(Bus:Publish("TEST_SLIDE", nil, { key = "k" }), nil, "a repeat 0.5 s later: duplicate")
	ADVANCE(0.4); T.eq(Bus:Publish("TEST_SLIDE", nil, { key = "k" }), nil, "a repeat 0.9 s later: duplicate")
	ADVANCE(0.2); T.ok(Bus:Publish("TEST_SLIDE", nil, { key = "k" }), "1.1 s after the first: a new event")
	T.eq(n, 2, "two delivered")
end)

T.run("FX-2 #339: two fights within a second are two starts and two ends", function()
	ADVANCE(100)
	P.combat = false
	local starts, ends = Bus.seen.COMBAT_START or 0, Bus.seen.COMBAT_END or 0
	FIRE("PLAYER_REGEN_DISABLED"); ADVANCE(0.2)
	FIRE("PLAYER_REGEN_ENABLED"); ADVANCE(0.2)
	FIRE("PLAYER_REGEN_DISABLED"); ADVANCE(0.2)
	FIRE("PLAYER_REGEN_ENABLED")
	T.eq((Bus.seen.COMBAT_START or 0) - starts, 2, "two starts")
	T.eq((Bus.seen.COMBAT_END or 0) - ends, 2, "two ends")
	-- a repeat of the same state is still a duplicate
	FIRE("PLAYER_REGEN_ENABLED")
	T.eq((Bus.seen.COMBAT_END or 0) - ends, 2, "the same end again: duplicate")
end)

T.run("FX-2 #339: the target dropped and taken again at the same instant: the last state wins", function()
	ADVANCE(100)
	P.target = { name = "Hogger", guid = "Creature-0-3134-0-6-448-0000A2E9A1", reaction = 2 }
	FIRE("PLAYER_TARGET_CHANGED")
	ADVANCE(1)
	P.target = nil
	FIRE("PLAYER_TARGET_CHANGED")
	P.target = { name = "Hogger", guid = "Creature-0-3134-0-6-448-0000A2E9A1", reaction = 2 }
	FIRE("PLAYER_TARGET_CHANGED")
	T.eq(LastOf("TARGET_CHANGED").context.hasTarget, true, "the target taken again is delivered")
	-- tabbing from one target to another at once: both are delivered
	local seen = Bus.seen.TARGET_CHANGED
	P.target = { name = "Riverpaw", guid = "Creature-0-3134-0-6-97-0000A2E9A2", reaction = 2 }
	FIRE("PLAYER_TARGET_CHANGED")
	T.eq(Bus.seen.TARGET_CHANGED, seen + 1, "another target at the same instant: a new state")
	FIRE("PLAYER_TARGET_CHANGED")
	T.eq(Bus.seen.TARGET_CHANGED, seen + 1, "the same target again: duplicate")
	T.eq(LastOf("TARGET_CHANGED").context.guid, nil, "the GUID is a key only, never in the context")
	P.target = nil
end)

T.run("FX-2 #339: three zone changes within 3 s: the current zone is the last one", function()
	ADVANCE(100)
	for _, zone in ipairs({ "Elwynn Forest", "Westfall", "Elwynn Forest" }) do
		P.zone = zone
		FIRE("ZONE_CHANGED_NEW_AREA")
		ADVANCE(1)
	end
	T.eq(LastOf("ZONE_ENTER").context.zone, "Elwynn Forest", "back in the first zone")
	local seen = Bus.seen.ZONE_ENTER
	FIRE("ZONE_CHANGED_NEW_AREA")
	T.eq(Bus.seen.ZONE_ENTER, seen, "the same zone again within the window: duplicate")
	P.zone = "Durotar"
end)

T.run("FX-2 #444: a second source for an event is refused with a diagnostic", function()
	local core = Bus.sources.PLAYER_DEAD
	local errors = #Diagnostics.errors
	local ok = Bus:AddSource("PLAYER_DEAD", { normalize = function() return nil end })
	T.eq(ok, false, "refused")
	T.ok(Bus.sources.PLAYER_DEAD == core, "the core source stays")
	T.eq(#Diagnostics.errors, errors + 1, "a diagnostic")
	T.eq(Diagnostics.errors[#Diagnostics.errors].module, "source:PLAYER_DEAD", "naming the event")
	table.remove(Diagnostics.errors)
	T.eq(Bus:AddSource("PLAYER_DEAD", core), true, "the same source again: nothing to refuse")
	T.eq(#Diagnostics.errors, errors, "and no diagnostic")
	local n = 0
	for _, e in ipairs(Bus.sourceOrder) do if e == "PLAYER_DEAD" then n = n + 1 end end
	T.eq(n, 1, "listed once")
	-- removed and added again (the proximity sources do this when the option changes)
	local def = { normalize = function() return nil end }
	T.eq(Bus:AddSource("TEST_EVENT_FX2", def), true, "a new source")
	Bus:RemoveSource("TEST_EVENT_FX2")
	T.eq(Bus:AddSource("TEST_EVENT_FX2", { normalize = def.normalize }), true, "added again after RemoveSource")
	Bus:RemoveSource("TEST_EVENT_FX2")
end)

-- FX-7 (#395): a raw argument or a key that is a secret value is never compared or used as a key
T.run("FX-7 #395: secret cast target and cast id", function()
	SPELLS[133] = "Fireball"
	local s1, s2 = MakeSecret(), MakeSecret()
	local published = Bus.stats.published
	FIRE("UNIT_SPELLCAST_SENT", "player", s1, s2, 133)
	T.eq(Bus.stats.published, published + 1, "the cast is published")
	T.eq(Last().type, "SPELL_SENT", "as SPELL_SENT")
	T.eq(Last().context.target, nil, "no secret target in the context")
	T.eq(Last().context.castGUID, nil, "no secret cast id in the context")
	FIRE("UNIT_SPELLCAST_SUCCEEDED", "player", MakeSecret(), 133)
	T.eq(Last().type, "SPELL_CAST", "the cast with a secret id is published")
	T.eq(Last().context.spell, "Fireball", "with its spell")
	-- two different secret keys are not one key: no false duplicate
	published = Bus.stats.published
	Bus:Publish("TEST_FX7_KEY", nil, { key = MakeSecret() })
	Bus:Publish("TEST_FX7_KEY", nil, { key = MakeSecret() })
	T.eq(Bus.stats.published, published + 2, "secret keys are dropped, not compared")
	-- an error while delivering never leaves the bus stuck
	local id = "t_fx7_bad"
	local saved = NS.Diagnostics.Guard
	NS.Diagnostics.Guard = function(self, module, fn, ...)
		if module:find("TEST_FX7_BOOM", 1, true) then error("t_fx7 delivery failed") end
		return saved(self, module, fn, ...)
	end
	Bus:Subscribe("TEST_FX7_BOOM", id, function() end)
	local ok = pcall(Bus.Publish, Bus, "TEST_FX7_BOOM", nil)
	NS.Diagnostics.Guard = saved
	T.ok(ok, "the error is caught inside Publish")
	local got = false
	Bus:Subscribe("TEST_FX7_AFTER", id, function() got = true end)
	Bus:Publish("TEST_FX7_AFTER", nil)
	T.ok(got, "the next event is delivered at once (not queued forever)")
end)
