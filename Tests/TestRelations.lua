-- Test dello step S6b: relazioni e affinità (Systems/Relationships.lua, Data/Relationships.lua), condizioni e
-- segnaposto nel RuleEngine, fattore R, registro per familiarità, NPC automatici, lista dei giocatori gestita
-- dall'utente, privacy, schema 5, finestra e comandi.
-- La persistenza tra sessioni (/reload) si prova in Tests/run_tests.py con due runtime consecutivi.
local NS = ...
local Engine, Config, R, Traits, LM = NS.Engine, NS.Config, NS.Relationships, NS.Traits, NS.LivingMemory
local Director, Narrator, JournalFrame, RelationsFrame = NS.Director, NS.Narrator, NS.JournalFrame, NS.RelationsFrame

local DAY = 86400

---------------------------------------------------------------------------
-- Aiuti
---------------------------------------------------------------------------
local function Guid(id) return ("Creature-0-3134-0-6-%d-0000A2E9A1"):format(id) end
local function Near(a, b, eps) return type(a) == "number" and math.abs(a - b) <= (eps or 0.01) end
local function Count(t) local n = 0; for _ in pairs(t) do n = n + 1 end; return n end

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
	for k, v in pairs(Config.defaults.relations) do NS.db.relations[k] = v end
	-- N5 (#217): favours and nicknames have their own tests (TestFavours.lua); here they would add notices
	NS.db.relations.favours, NS.db.relations.nicknames = false, false
	for k in pairs(NS.db.modules) do NS.db.modules[k] = (k ~= "audio") end
	P.target, P.npc, P.party, P.group, P.raid = nil, nil, nil, false, false
	P.zone, P.combat, P.dead, P.hp, P.hpMax = "Durotar", false, false, 100, 100
	SECRET_UNITS = {}
	NS.db.locale, NS.db.enabled, NS.paused, NS.db.chance = "it", true, false, {}
	NS.db.intensity, NS.db.proseDepth = 0, "literary"
	NS.db.pacing.globalCooldownSeconds = 0
	NS.Gateway:Discard()
	Narrator:Clear()
	Narrator:ClearHistory()
	Director.queue, Director.log = {}, {}
	NS.cdb.memory = { uses = {}, last = {}, recent = {}, lastTone = {}, variant = {} }
	if NS.Personality then NS.Personality:SetArchetype("neutral") end
	if RelationsFrame then RelationsFrame:Close() end
	SENT = {}
	ADVANCE(20)
end

-- un'interazione con un NPC: il client lo mette nell'unità "npc" e lancia l'evento
-- M-13 (#483): `gap` = seconds since the event before (16 by default, past every deduplication window; 0 or 1 for
-- windows opened back to back, as the client does)
local function Talk(id, name, wowEvent, gap)
	P.npc = { name = name or "Pip", guid = Guid(id) }
	ADVANCE(gap or 16)
	FIRE(wowEvent or "GOSSIP_SHOW")
end

local function Npc(id) return R:Get("npc", id) end

-- una persona della lista, con gli assi dati (azione dell'utente)
local function Person(name, axes)
	local rec = R:AddPlayer(name, "user")
	local key = R.PlayerKey(name)
	for axis, v in pairs(axes or {}) do R:SetAxis("player", key, axis, v) end
	return key, rec
end

local function Printed()
	local out = {}
	for _, s in ipairs(SENT) do
		if type(s) == "string" and s:sub(1, 6) == "PRINT:" then table.insert(out, s) end
	end
	return table.concat(out, "\n")
end

local function Cmd(text)
	SENT = {}
	SlashCmdList.AZEROTHUNSPOKEN(text)
	return Printed()
end

-- i widget di una finestra (un suo discendente), nell'ordine di creazione, senza doppioni
local ROOT = "AzerothUnspokenRelations"
local function Under(rootName, pred)
	local out = {}
	local function Walk(w)
		for _, c in ipairs(w.children or {}) do
			if pred(c) then table.insert(out, c) end
			Walk(c)
		end
	end
	local root = _G[rootName]
	if root then Walk(root) end
	return out
end

-- UI-5: what is seen (a hidden row, dialog or toast hides what is inside it: Tests/MockWoWAPI.lua)
local function Texts(pred, rootName)
	local out = {}
	for _, t in ipairs(VISIBLE_TEXTS(rootName or ROOT)) do
		if not pred or pred(t) then table.insert(out, t) end
	end
	return out
end

local function Buttons(rootName)
	return VISIBLE_BUTTONS(rootName or ROOT)
end

local function ButtonWithText(text, plain, rootName)
	for _, b in ipairs(Buttons(rootName)) do
		local t = b:GetText()
		if t == text or (not plain and t:find(text, 1, true) == 1) then return b end
	end
	return nil
end

local function Boxes()
	return Under(ROOT, function(x) return x.kind == "EditBox" end)
end

---------------------------------------------------------------------------
-- Dati: assi, etichette, disposizione
---------------------------------------------------------------------------
T.run("assi indipendenti, con l'attrazione facoltativa", function()
	Fresh()
	local ids = {}
	for _, a in ipairs(R.axes) do ids[a.id] = a end
	for _, id in ipairs({ "familiarity", "trust", "respect", "affection", "fear", "loyalty", "attraction" }) do
		T.ok(ids[id] ~= nil, "asse " .. id)
		T.ok(ids[id].name.it and ids[id].name.en, "nome IT ed EN di " .. id)
	end
	T.eq(ids.familiarity.min, 0, "familiarità da 0")
	T.eq(ids.trust.min, -100, "fiducia da -100")
	T.eq(ids.affection.min, -100, "affetto da -100: i negativi sono astio")
	T.eq(ids.fear.max, 100, "timore fino a 100")
	T.ok(ids.attraction.optional == true, "l'attrazione è facoltativa")
	T.ok(not NS.db.relations.attraction, "attrazione spenta di base")
	T.eq(#R:ActiveAxes(), 6, "sei assi attivi con l'attrazione spenta")
	R:SetSetting("attraction", true)
	T.eq(#R:ActiveAxes(), 7, "sette con l'attrazione accesa")
	-- gli assi sono scale del modello dei tratti di S5, con fasce per i tag
	T.eq(Traits.defs.trust.kind, "scale", "la fiducia è una scala di Traits")
	T.eq(Traits.Band(Traits.defs.trust, 80), "high", "fiducia alta")
	T.eq(Traits.Band(Traits.defs.trust, -80), "low", "fiducia bassa")
	T.eq(Traits.defs.trust.scope, "rel", "ambito rel")
	T.ok(Traits.defs.relation and Traits.defs.relation.valid.friend, "relation è un tratto con i valori delle etichette")
end)

T.run("etichette derivate: il motore non ne contiene di fisse", function()
	Fresh()
	local function L(axes, attr)
		R:SetSetting("attraction", attr == true)
		local a = { familiarity = 0, trust = 0, respect = 0, affection = 0, fear = 0, loyalty = 0, attraction = attr and 0 or nil }
		for k, v in pairs(axes) do a[k] = v end
		return R:Derive(a)
	end
	T.eq(L({}), "stranger", "familiarità bassa: sconosciuto")
	T.eq(L({ familiarity = 25, trust = 20 }), "acquaintance", "un po' di familiarità: conoscente")
	T.eq(L({ familiarity = 25 }), "indifferent", "valori vicini a zero: indifferente")
	T.eq(L({ familiarity = 40, trust = 40, affection = 40 }), "friend", "fiducia e affetto alti: amico")
	T.eq(L({ familiarity = 60, trust = 70, loyalty = 70, affection = 40 }), "comrade", "fiducia e lealtà alte: compagno d'armi")
	T.eq(L({ familiarity = 40, trust = -20, respect = 70 }), "rival", "fiducia bassa e rispetto alto: rivale rispettato")
	T.eq(L({ familiarity = 40, affection = -80 }), "enemy", "affetto molto negativo: nemico")
	T.eq(L({ familiarity = 40, affection = -80, respect = 90, trust = -50 }), "enemy", "il nemico prevale sul rivale")
	T.eq(L({ fear = 80 }), "feared", "timore alto: temuto")
	T.eq(L({ familiarity = 40, trust = -50 }), "wary", "fiducia molto bassa: diffidente")
	T.eq(L({ familiarity = 40, affection = -40, trust = 10 }), "disliked", "affetto negativo: inviso")
	T.eq(L({ familiarity = 40, trust = 40, affection = 60 }, true), "friend", "senza attrazione alta non c'è innamorato")
	T.eq(L({ familiarity = 40, trust = 40, affection = 60, attraction = 70 }, true), "lover", "affetto e attrazione alti: innamorato")
	-- con l'asse spento la regola dell'innamorato non scatta mai, qualunque valore sia salvato
	R:SetSetting("attraction", false)
	T.eq(R:Resolve("player", { familiarity = 40, trust = 40, affection = 60, attraction = 99 }).label, "friend", "attrazione spenta: l'asse salvato non conta")
	-- ogni etichetta ha nomi IT ed EN e ogni regola cita assi che esistono
	for _, l in ipairs(R.labels) do
		T.ok(l.name.it and l.name.en, "nomi IT ed EN di " .. l.id)
		for axis in pairs(l.when) do T.ok(R.axisById[axis] ~= nil, l.id .. ": asse " .. axis .. " esiste") end
	end
	-- un pacchetto aggiunge un'etichetta senza toccare il codice
	NS:RegisterRelationData({ labels = { { id = "mentor", priority = 85, name = { it = "maestro", en = "mentor" },
		when = { respect = { min = 80 }, trust = { min = 60 } } } } })
	T.eq(R:Derive({ familiarity = 50, trust = 70, respect = 90, affection = 0, loyalty = 0, fear = 0 }), "mentor", "etichetta da pacchetto")
	R.labelById.mentor = nil
	for i, l in ipairs(R.labels) do if l.id == "mentor" then table.remove(R.labels, i); break end end
	T.ok(Engine.CONDITION_VALUES.relation.friend, "il validatore conosce le etichette")
end)

T.run("disposizione complessiva", function()
	Fresh()
	local function D(axes)
		local a = { familiarity = 0, trust = 0, respect = 0, affection = 0, fear = 0, loyalty = 0 }
		for k, v in pairs(axes) do a[k] = v end
		return R:Disposition(a)
	end
	local v, id = D({})
	T.eq(id, "neutral", "tutto a zero: neutrale"); T.ok(Near(v, 0), "valore 0")
	T.eq(select(2, D({ affection = -100, trust = -100, respect = -100, loyalty = -100 })), "hated", "odiato")
	T.eq(select(2, D({ affection = -70, trust = -50, respect = -30, loyalty = -30 })), "enemy", "nemico")
	T.eq(select(2, D({ affection = -50, trust = -30, respect = -10, loyalty = 0 })), "unfriendly", "antipatico")
	T.eq(select(2, D({ trust = -30, affection = -10 })), "suspicious", "sospettoso")
	T.eq(select(2, D({ familiarity = 40, trust = 30, affection = 25, respect = 20, loyalty = 20 })), "acquaintance", "conoscente")
	T.eq(select(2, D({ trust = 60, affection = 60, respect = 40, loyalty = 40 })), "friend", "amico")
	T.eq(select(2, D({ trust = 80, affection = 80, respect = 70, loyalty = 70 })), "close", "grande amico")
	T.eq(select(2, D({ familiarity = 100, trust = 100, affection = 100, respect = 100, loyalty = 100 })), "bond", "legame profondo")
	v = D({ familiarity = 100, trust = 100, affection = 100, respect = 100, loyalty = 100 })
	T.ok(v <= 100 and v > 90, "il valore resta nell'intervallo")
	T.ok(R:DispositionName("bond") == "Legame profondo", "nome IT")
	NS.db.locale = "en"
	T.ok(R:DispositionName("bond") == "Deep bond" and R:LabelName("friend") == "friend", "nomi EN")
	NS.db.locale = "it"
	T.ok(select(1, D({ fear = 100 })) == 0, "il timore non è una valenza")
end)

T.run("l'etichetta scelta a mano ha la precedenza", function()
	Fresh()
	local key = Person("Aldric-Stormrage", { familiarity = 40, trust = 40, affection = 40 })
	local rec = R:Get("player", key)
	T.eq(R:Resolve("player", rec).label, "friend", "derivata: amico")
	T.ok(R:SetLabel("player", key, "nemico"), "scelta a mano con il nome localizzato")
	local info = R:Resolve("player", rec)
	T.eq(info.label, "enemy", "la scelta prevale (id)"); T.ok(info.manual, "segnata come manuale"); T.eq(info.derived, "friend", "la derivata resta")
	T.ok(R:SetLabel("player", key, "Il mio vecchio compagno di taverna"), "testo libero")
	info = R:Resolve("player", rec)
	T.eq(info.label, "friend", "un testo libero non cambia l'etichetta delle regole")
	T.ok(#info.text <= R.LABEL_LEN and info.text:find("^Il mio vecchio"), "ma si mostra al suo posto, accorciato")
	R:SetLabel("player", key, nil)
	T.eq(R:Resolve("player", rec).manual, false, "tolta: di nuovo automatica")
end)

---------------------------------------------------------------------------
-- NPC: calcolo automatico
---------------------------------------------------------------------------
T.run("l'identità è l'npcID del GUID", function()
	T.eq(R.NpcID("Creature-0-3134-0-6-1234-0000A2E9A1"), 1234, "creatura")
	T.eq(R.NpcID("Player-1-0000ABCD"), nil, "giocatore")
	T.eq(R.NpcID("Pet-0-3134-0-6-1234-0000A2E9A1"), nil, "famiglio")
	T.eq(R.NpcID("GameObject-0-3134-0-6-1234-0000A2E9A1"), nil, "oggetto")
	T.eq(R.NpcID(nil), nil, "senza GUID")
	T.eq(R.NpcID("Creature-0-3134-0-6-0-0000A2E9A1"), nil, "npcID zero")
	T.eq(R.NpcID(MakeSecret()), nil, "GUID segreto")
	T.eq(R.NpcID(42), nil, "non una stringa")
end)

T.run("nessun dato da valori segreti", function()
	Fresh()
	P.npc = { name = "Pip", guid = MakeSecret() }
	ADVANCE(16); FIRE("GOSSIP_SHOW")
	T.eq(Count(NS.cdb.relationships.npcs), 0, "GUID segreto: nulla")
	P.npc = { name = "Pip", guid = Guid(1234) }
	SECRET_UNITS.npc = true
	ADVANCE(16); FIRE("GOSSIP_SHOW")
	T.eq(Count(NS.cdb.relationships.npcs), 0, "identità segreta (C_Secrets): nulla")
	SECRET_UNITS.npc = nil
	P.npc = { name = MakeSecret(), guid = Guid(1234) }
	ADVANCE(16); FIRE("GOSSIP_SHOW")
	T.ok(Npc(1234) ~= nil and Npc(1234).name == nil, "nome segreto: la relazione c'è ma senza nome")
	-- il contesto non legge un bersaglio segreto
	R:SetAxis("npc", 1234, "trust", 50)
	P.target = { name = "Pip", guid = Guid(1234), ctype = "Humanoid" }
	FIRE("GOSSIP_CLOSED")
	SECRET_UNITS.target = true
	local ctx = NS:BuildContext()
	T.eq(ctx.relation, nil, "bersaglio con identità segreta: nessuna relazione")
	T.eq(ctx.isKnown, false, "e non è 'conosciuto'")
	SECRET_UNITS.target = nil
	ctx = NS:BuildContext()
	T.ok(ctx.relation ~= nil, "bersaglio leggibile: la relazione c'è")
	-- una persona del gruppo con identità segreta non entra nemmeno tra le proposte
	P.party = { { name = "Aldric", realm = "Stormrage", guid = "Player-1-0000AAAA" } }
	P.group = true
	SECRET_UNITS.party1 = true
	R.groupDirty = true
	NS:BuildContext()
	T.eq(Count(R.candidates), 0, "gruppo con identità segreta: nessuna proposta")
	-- un asse segreto non esiste: le funzioni di lettura passano da SafeCall
	P.target = nil
end)

T.run("dialogo: familiarità con rendimenti decrescenti e tetto giornaliero", function()
	Fresh()
	Talk(1234, "Pip")
	local rec = Npc(1234)
	T.ok(rec ~= nil, "la relazione nasce dal dialogo")
	T.eq(rec.name, "Pip", "con il nome")
	T.ok(Near(rec.familiarity, 3), "primo dialogo: +3 di familiarità (" .. tostring(rec.familiarity) .. ")")
	T.eq(rec.count, 1, "una interazione")
	Talk(1234)
	local second = rec.familiarity - 3
	T.ok(second > 0 and second < 3 * 0.65, "il secondo vale meno del primo (" .. second .. ")")
	for _ = 1, 12 do Talk(1234) end
	T.ok(rec.familiarity <= 6.0001, "tetto giornaliero della fonte: 6 (" .. rec.familiarity .. ")")
	T.ok(rec.familiarity > 5.5, "e lo raggiunge quasi")
	T.eq(rec.trust, nil, "il dialogo non cambia la fiducia")
	LEAP(DAY + 10)
	local before = rec.familiarity
	Talk(1234)
	T.ok(rec.familiarity > before + 1, "il giorno dopo il tetto riparte (" .. before .. " -> " .. rec.familiarity .. ")")
	-- un doppione entro la finestra di deduplicazione non conta
	local c = rec.count
	FIRE("GOSSIP_SHOW")
	T.eq(rec.count, c, "lo stesso evento entro 4 secondi è un doppione")
	-- un dialogo richiuso e riaperto subito è di nuovo aperto
	FIRE("GOSSIP_CLOSED")
	ADVANCE(5)
	FIRE("GOSSIP_SHOW")
	T.eq(R.interaction and R.interaction.npcID, 1234, "riaprire il dialogo dopo pochi secondi lo riapre")
	-- un'identità illeggibile chiude il dialogo di prima: nessuna relazione sbagliata
	P.npc = { name = "Altro", guid = MakeSecret() }
	ADVANCE(5)
	FIRE("GOSSIP_SHOW")
	T.eq(R.interaction, nil, "NPC illeggibile: nessun dialogo aperto")
end)

T.run("quest: fiducia e rispetto", function()
	Fresh()
	Talk(500, "Capitano Rhea", "QUEST_DETAIL")
	T.eq(Npc(500), nil, "aprire una quest non basta")
	FIRE("QUEST_ACCEPTED", 12345)
	local rec = Npc(500)
	T.ok(rec ~= nil and Near(rec.familiarity, 4) and Near(rec.trust, 3) and Near(rec.respect, 1), "quest accettata: familiarità, fiducia e rispetto")
	FIRE("QUEST_FINISHED")
	Talk(500, "Capitano Rhea", "QUEST_COMPLETE")
	FIRE("QUEST_TURNED_IN", 12345)
	T.ok(rec.trust > 8 and rec.respect > 3.5 and rec.affection and rec.affection > 1.5, "quest consegnata: fiducia, rispetto e un po' d'affetto")
	-- una quest accettata senza un dialogo recente (condivisa, automatica) non va a nessuno
	R.questGiver = nil
	local n = Count(NS.cdb.relationships.npcs)
	FIRE("QUEST_ACCEPTED", 999)
	T.eq(Count(NS.cdb.relationships.npcs), n, "senza un NPC noto, nulla")
	-- l'accettazione usa l'ultimo NPC una volta sola
	Talk(501, "Altro", "QUEST_DETAIL")
	FIRE("QUEST_ACCEPTED", 1); ADVANCE(1); FIRE("QUEST_ACCEPTED", 2)
	T.eq(Npc(501).count, 1, "una quest sola, un solo incremento")
end)

T.run("mercante: acquisti, vendite e riparazioni (hook protetti)", function()
	Fresh()
	for _, id in ipairs({ "hook:BuyMerchantItem", "hook:RepairAllItems", "hook:C_Container.UseContainerItem" }) do
		T.eq(NS.Compat:State(id), "AVAILABLE", "capacità " .. id)
	end
	BuyMerchantItem()
	T.eq(Count(NS.cdb.relationships.npcs), 0, "un acquisto senza mercante aperto non conta")
	Talk(700, "Mercante Dolan", "MERCHANT_SHOW")
	local rec = Npc(700)
	T.ok(rec and Near(rec.familiarity, 2), "apre il mercante: +2 di familiarità")
	local f, t = rec.familiarity, rec.trust or 0
	BuyMerchantItem()
	T.ok(rec.familiarity > f and rec.trust > t, "acquisto: familiarità e fiducia")
	f, t = rec.familiarity, rec.trust
	C_Container.UseContainerItem(0, 1)
	T.ok(rec.familiarity > f and rec.trust > t, "vendita: familiarità e fiducia")
	t = rec.trust
	RepairAllItems()
	T.ok(rec.trust > t + 1, "riparazione: fiducia")
	local c, f2 = rec.count, rec.familiarity
	for _ = 1, 30 do BuyMerchantItem() end
	T.ok(rec.trust <= 1 + 3 + 2 + 0.5 + 3 + 0.001 + 5, "i tetti giornalieri tengono a freno gli acquisti ripetuti")
	-- FX-2 (#413): purchases, sales and repairs are part of the visit the merchant window counted, not new encounters
	T.eq(rec.count, c, "30 purchases: no new encounter")
	T.eq(rec.count, 1, "the visit is one encounter")
	T.ok(rec.familiarity >= f2, "the purchases still count as familiarity")
	for _ = 1, 30 do C_Container.UseContainerItem(0, 1) end
	T.eq(rec.count, 1, "30 grey items sold: still one encounter")
	FIRE("MERCHANT_CLOSED")
	local before, t2 = rec.count, rec.trust
	BuyMerchantItem()
	T.eq(rec.count, before, "a mercante chiuso non conta più")
	T.eq(rec.trust, t2, "a mercante chiuso nessuna fiducia")
end)

T.run("FX-2 #343: the gossip closing does not wipe the merchant that follows it", function()
	-- an innkeeper: gossip, then the merchant window, then the gossip close arrives
	for _, continuing in ipairs({ true, false }) do
		Fresh()
		Talk(900, "Locandiera Allison", "GOSSIP_SHOW")
		Talk(900, "Locandiera Allison", "MERCHANT_SHOW", 1)
		if continuing then FIRE("GOSSIP_CLOSED", true) else FIRE("GOSSIP_CLOSED") end
		local label = continuing and " (interactionIsContinuing)" or " (no payload)"
		T.eq(R.interaction and R.interaction.kind, "merchant", "the merchant is still open" .. label)
		T.eq(NS.Interlocutor.interaction and NS.Interlocutor.interaction.kind, "merchant", "for the Interlocutor too" .. label)
		local t = Npc(900).trust or 0
		BuyMerchantItem()
		T.ok(Npc(900).trust > t, "a purchase counts" .. label)
		FIRE("MERCHANT_CLOSED")
		T.eq(R.interaction, nil, "the merchant closes" .. label)
		T.eq(NS.Interlocutor.interaction, nil, "for the Interlocutor too: closed" .. label)
	end
	-- a gossip that closes because another window follows does not end the interaction either
	Fresh()
	Talk(900, "Locandiera Allison", "GOSSIP_SHOW")
	FIRE("GOSSIP_CLOSED", true)
	T.eq(R.interaction and R.interaction.npcID, 900, "continuing: the interaction stays")
	FIRE("GOSSIP_CLOSED", false)
	T.eq(R.interaction, nil, "a plain close ends it")
end)

T.run("FX-2 #345: taxi, trainer, binder and bank interactions are closed by their windows", function()
	local cases = { { "TAXIMAP_OPENED", "TAXIMAP_CLOSED" }, { "TRAINER_SHOW", "TRAINER_CLOSED" },
		{ "CONFIRM_BINDER", "HEARTHSTONE_BOUND" }, { "BANKFRAME_OPENED", "BANKFRAME_CLOSED" } }
	for i, c in ipairs(cases) do
		Fresh()
		Talk(810 + i, "Pip", c[1])
		T.eq(R.interaction and R.interaction.npcID, 810 + i, c[1] .. ": open")
		T.eq(NS.Interlocutor.interaction and NS.Interlocutor.interaction.npcID, 810 + i, c[1] .. ": open for the Interlocutor")
		ADVANCE(1)
		FIRE(c[2])
		T.eq(R.interaction, nil, c[2] .. ": closed")
		T.eq(NS.Interlocutor.interaction, nil, c[2] .. ": closed for the Interlocutor")
		T.eq(NS:BuildContext().relation, nil, c[2] .. ": the context no longer carries the NPC")
	end
	-- a close of another window does not end the open one
	Fresh()
	Talk(820, "Maestro di volo", "TAXIMAP_OPENED")
	FIRE("TRAINER_CLOSED")
	T.eq(R.interaction and R.interaction.npcID, 820, "a trainer close leaves the flight master open")
end)

T.run("locandiere, maestro di volo, addestratore", function()
	Fresh()
	Talk(800, "Locandiere", "CONFIRM_BINDER")
	T.ok(Npc(800) and Npc(800).affection and Npc(800).affection > 0, "locandiere: familiarità, fiducia e un po' d'affetto")
	Talk(801, "Maestro di volo", "TAXIMAP_OPENED")
	T.ok(Npc(801) and Near(Npc(801).familiarity, 1), "maestro di volo")
	Talk(802, "Addestratore", "TRAINER_SHOW")
	T.ok(Npc(802) and Npc(802).respect and Npc(802).respect > 1, "addestratore: rispetto")
end)

T.run("impostazione: NPC automatici spenti, modulo spento", function()
	Fresh()
	NS.db.relations.npcAuto = false
	Talk(1234)
	T.eq(Count(NS.cdb.relationships.npcs), 0, "npcAuto spento: nulla")
	NS.db.relations.npcAuto = true
	NS.db.modules.relations = false
	Talk(1234)
	T.eq(Count(NS.cdb.relationships.npcs), 0, "modulo spento: nulla")
	local ctx = NS:BuildContext()
	T.eq(ctx.relation, nil, "modulo spento: nessun contesto")
	T.ok(not R:AddPlayer("Aldric", "user"), "modulo spento: nemmeno la lista")
	NS.db.modules.relations = true
end)

T.run("decadimento lento della familiarità", function()
	Fresh()
	Talk(1234)
	local rec = Npc(1234)
	rec.familiarity, rec.trust, rec.affection = 50, 40, 30
	rec.last = time()
	LEAP(10 * DAY)
	R:Decay(rec, time())
	T.eq(rec.familiarity, 50, "entro 14 giorni non cala")
	LEAP(20 * DAY)   -- 30 giorni dall'ultimo incontro: 16 oltre i 14 di tolleranza
	T.ok(R:Decay(rec, time()), "cala")
	T.ok(Near(rec.familiarity, 50 - 16 * 0.5, 0.6), "mezzo punto al giorno (" .. rec.familiarity .. ")")
	T.eq(rec.trust, 40, "gli altri assi non decadono"); T.eq(rec.affection, 30, "né l'affetto")
	R:Decay(rec, time())
	T.ok(Near(rec.familiarity, 42, 0.6), "ripetere lo stesso giorno non cala due volte")
	rec.familiarity = 4
	LEAP(400 * DAY)
	R:Decay(rec, time())
	T.eq(rec.familiarity, 3, "mai sotto il minimo")
	-- i giocatori non decadono: li decide l'utente
	local key = Person("Aldric-Stormrage", { familiarity = 50 })
	LEAP(400 * DAY)
	R:MaintainAll()
	T.eq(R:Get("player", key).user.axes.familiarity, 50, "la familiarità di un giocatore non decade")
	-- all'avvio si applica a tutti gli NPC
	rec.familiarity, rec.last, rec.decayDay = 60, time() - 100 * DAY, nil
	R:MaintainAll()
	T.ok(rec.familiarity < 60, "MaintainAll applica il decadimento")
end)

T.run("incrementi: tabelle di dati", function()
	Fresh()
	local inc = R.config.increments
	for _, src in ipairs({ "gossip", "quest_accept", "quest_turnin", "merchant", "merchant_buy", "merchant_sell",
		"merchant_repair", "taxi", "trainer", "binder" }) do
		T.ok(inc[src] and inc[src].gain and inc[src].cap and inc[src].decay, "fonte " .. src)
		for axis in pairs(inc[src].gain) do T.ok(R.axisById[axis] ~= nil, src .. ": asse " .. axis) end
	end
	-- cambiare un numero nei dati cambia il risultato, senza toccare il codice
	local old = inc.gossip.gain.familiarity
	inc.gossip.gain.familiarity = 10
	inc.gossip.cap.familiarity = 100
	Talk(1234)
	T.ok(Near(Npc(1234).familiarity, 10), "incremento regolabile dai dati")
	inc.gossip.gain.familiarity, inc.gossip.cap.familiarity = old, 6
	-- più alto è l'asse, meno cresce
	Fresh()
	local rec = { familiarity = 90, first = 1, last = 1, count = 0 }
	local g = R:Increment(rec, "gossip", time())
	T.ok(g.familiarity < 2, "vicino al massimo si cresce meno (" .. g.familiarity .. ")")
	rec = { familiarity = 100, first = 1, last = 1, count = 0 }
	R:Increment(rec, "gossip", time())
	T.ok(rec.familiarity <= 100, "mai oltre il massimo")
end)

T.run("compattazione degli NPC: si perdono i meno importanti, mai quelli scelti", function()
	Fresh()
	local d = NS.cdb.relationships
	for i = 1, R.MAX_NPCS + 20 do d.npcs[i] = { first = 1, last = i, count = 1, familiarity = (i % 50) + 1 } end
	d.npcs[1] = { first = 1, last = 1, count = 1, familiarity = 1, note = "il mio mentore" }
	R:CompactNPCs()
	T.ok(Count(d.npcs) <= R.COMPACT_NPCS, "al massimo " .. R.COMPACT_NPCS)
	T.ok(d.npcs[1] ~= nil, "un NPC con una nota non si perde")
	T.ok(d.npcs[R.MAX_NPCS + 20] ~= nil, "restano i più recenti e familiari")
end)

---------------------------------------------------------------------------
-- Giocatori: gestiti dall'utente
---------------------------------------------------------------------------
T.run("nessun giocatore entra in lista senza un'azione dell'utente", function()
	Fresh()
	P.party = { { name = "Aldric", realm = "Stormrage", guid = "Player-1-0000AAAA" }, { name = "Brenna", guid = "Player-1-0000BBBB" } }
	P.group = true
	FIRE("GROUP_ROSTER_UPDATE")
	NS:BuildContext()
	T.ok(R.candidates["Aldric-Stormrage"] and R.candidates["Brenna-TestRealm"], "il gruppo diventa una proposta (il reame del personaggio se manca)")
	T.eq(R.candidates["Aldric-Stormrage"].source, "group", "con la fonte")
	T.eq(Count(NS.cdb.relationships.players), 0, "ma nessuno è in lista")
	-- scambio
	P.npc = { name = "Dara", realm = "Stormrage", player = true, guid = "Player-1-0000CCCC" }
	FIRE("TRADE_SHOW")
	T.ok(R.candidates["Dara-Stormrage"] and R.candidates["Dara-Stormrage"].source == "trade", "uno scambio: proposta")
	-- una risposta in privato: solo il nome
	FIRE("CHAT_MSG_WHISPER_INFORM", "ti racconto il piano segreto di stanotte", "Cora-Stormrage", "", "", "Cora", "", 0, 0, "", 0, 99)
	T.ok(R.candidates["Cora-Stormrage"] and R.candidates["Cora-Stormrage"].source == "whisper", "risposta in privato: proposta")
	-- Total RP 3: solo la presenza nel registro
	FAKE_TRP3({ unitID = function() return "Eve-Stormrage" end, profiles = { ["Eve-Stormrage"] = {} } })
	P.target = { name = "Eve", realm = "Stormrage", player = true, guid = "Player-1-0000DDDD" }
	ADVANCE(1); FIRE("PLAYER_TARGET_CHANGED")
	T.ok(R.candidates["Eve-Stormrage"] and R.candidates["Eve-Stormrage"].source == "trp3", "bersaglio con profilo TRP3: proposta")
	TRP3_API, AddOn_TotalRP3 = nil, nil
	T.eq(Count(NS.cdb.relationships.players), 0, "nessuno in lista, dopo tutte le fonti")
	-- il sistema non può aggiungere da solo: serve source = "user"
	local rec, why = R:AddPlayer("Aldric-Stormrage", "auto")
	T.ok(rec == nil and why == "refused", "AddPlayer con 'auto' è rifiutato se l'opzione è spenta")
	rec, why = R:AddPlayer("Aldric-Stormrage")
	T.ok(rec == nil and why == "refused", "senza fonte è rifiutato")
	rec, why = R:AddPlayer("Aldric-Stormrage", "sistema")
	T.ok(rec == nil and why == "refused", "una fonte inventata è rifiutata")
	T.eq(Count(NS.cdb.relationships.players), 0, "ancora nessuno")
	-- l'azione dell'utente
	rec = R:AddPlayer("Aldric-Stormrage", "user")
	T.ok(rec ~= nil and rec.source == "user", "con un'azione dell'utente entra")
	T.eq(R.candidates["Aldric-Stormrage"], nil, "e non è più una proposta")
	-- scartare
	T.ok(R:Dismiss("Brenna-TestRealm"), "scartata")
	P.party = { { name = "Brenna", guid = "Player-1-0000BBBB" } }
	R.groupDirty = true
	NS:BuildContext()
	T.eq(R.candidates["Brenna-TestRealm"], nil, "una proposta scartata non torna in questa sessione")
end)

T.run("registra automaticamente: opzione spenta di base", function()
	Fresh()
	T.eq(NS.db.relations.autoRegisterPlayers, false, "spenta di base")
	T.eq(NS.db.relations.proposePlayers, true, "le proposte sì")
	NS.db.relations.autoRegisterPlayers = true
	P.party = { { name = "Aldric", realm = "Stormrage" } }
	P.group = true
	R.groupDirty = true
	NS:BuildContext()
	local rec = R:Get("player", "Aldric-Stormrage")
	T.ok(rec ~= nil and rec.source == "auto", "con l'opzione accesa entra, segnato 'auto'")
	NS.db.relations.autoRegisterPlayers = false
	NS.db.relations.proposePlayers = false
	P.party = { { name = "Brenna", realm = "Stormrage" } }
	R.groupDirty = true
	NS:BuildContext()
	T.eq(Count(R.candidates), 0, "senza proposte non c'è nemmeno la proposta")
end)

T.run("nessun testo di chat o di whisper in memoria o sul disco", function()
	Fresh()
	local secret = "ti racconto il piano segreto di stanotte"
	FIRE("CHAT_MSG_WHISPER_INFORM", secret, "Cora-Stormrage", "", "", "Cora", "", 0, 0, "", 0, 99)
	Person("Cora-Stormrage", {})
	R:SetNote("player", "Cora-Stormrage", "conosciuta alla fiera")
	local env
	for _, e in ipairs(NS.EventBus.recent) do if e.type == "WHISPER_SENT" then env = e end end
	T.ok(env ~= nil, "l'evento normalizzato esiste")
	local keys = {}
	for k in pairs(env.context) do table.insert(keys, k) end
	T.ok(#keys == 1 and keys[1] == "name", "l'envelope contiene solo il nome")
	local saved = SERIALIZE(NS.cdb)
	T.ok(not saved:find(secret, 1, true) and not saved:find("segreto", 1, true), "il testo non è nei dati salvati")
	T.ok(not SERIALIZE(NS.EventBus.recent):find("segreto", 1, true), "né negli eventi recenti")
	-- le fonti del bus: solo quelle che servono, nessuna chat pubblica o whisper in entrata
	for event in pairs(NS.EventBus.sources) do
		-- S6c: le emote standard del client (CHAT_MSG_TEXT_EMOTE), solo per sapere chi ci ha rivolto un gesto
		T.ok(not event:find("^CHAT_MSG") or event == "CHAT_MSG_WHISPER_INFORM" or event == "CHAT_MSG_TEXT_EMOTE",
			"nessuna sorgente di chat oltre al destinatario: " .. event)
	end
	-- l'esportazione contiene solo ciò che l'utente ha scritto
	T.ok(R:ExportText():find("conosciuta alla fiera", 1, true) and not R:ExportText():find("segreto", 1, true), "esportazione senza testi di chat")
	-- nessun codice di rete: l'addon non usa SendAddonMessage per le relazioni
	T.eq(SendAddonMessage, nil, "nessun canale di rete nel client finto")
end)

T.run("modifiche dell'utente: assi, nota, tag, etichetta, eliminazione", function()
	Fresh()
	local key = Person("Aldric-Stormrage")
	T.ok(R:SetAxis("player", key, "trust", 55), "cursore fiducia")
	T.eq(R:Get("player", key).user.axes.trust, 55, "salvato")
	T.ok(R:SetAxis("player", key, "trust", 500), "oltre il limite")
	T.eq(R:Get("player", key).user.axes.trust, 100, "limitato a 100")
	T.ok(R:SetAxis("player", key, "familiarity", -50) and (R:Get("player", key).user.axes.familiarity or 0) == 0, "la familiarità non va sotto zero")
	T.ok(not R:SetAxis("player", key, "inesistente", 5), "asse sconosciuto rifiutato")
	T.ok(not R:SetAxis("player", key, "trust", 0 / 0), "NaN rifiutato")
	R:SetAxis("player", key, "trust", 0)
	T.eq((R:Get("player", key).user.axes or {}).trust, nil, "il valore zero non si salva")
	R:AdjustAxis("player", key, "affection", -30)
	T.eq(R:Get("player", key).user.axes.affection, -30, "pulsante meno")
	T.ok(R:SetNote("player", key, "Mi ha salvato\nla vita a  Tirisfal"), "nota")
	T.eq(R:Get("player", key).user.note, "Mi ha salvato la vita a Tirisfal", "controllo e spazi ripuliti")
	R:SetNote("player", key, string.rep("à", 400))
	T.ok(#R:Get("player", key).user.note <= R.NOTE_LEN and R:Get("player", key).user.note:sub(-2) == "à", "nota accorciata senza spezzare le lettere")
	R:SetTags("player", key, "gilda, amico di Karl, gilda,uno,due,tre,quattro,cinque")
	local tags = R:Get("player", key).user.tags
	T.ok(#tags == R.MAX_TAGS and tags[1] == "gilda" and tags[2] == "amico di Karl", "tag: separati, senza doppioni, al massimo sei")
	T.ok(R:Remove("player", key), "eliminazione")
	T.eq(R:Get("player", key), nil, "eliminata")
	T.ok(not R:Remove("player", key), "eliminare di nuovo: no")
	local long = R:AddPlayer(string.rep("x", 200), "user")
	T.ok(long ~= nil and (function() for k in pairs(R:Data().players) do if #k > R.NAME_LEN then return false end end return true end)(), "nome lungo accorciato")
	local rec2, why2 = R:AddPlayer("Garrosh-TestRealm", "user")
	T.ok(rec2 == nil and why2 == "self", "non ci si aggiunge da soli")
	for i = 1, R.MAX_PLAYERS + 5 do R.candidates = {}; R:AddPlayer("P" .. i .. "-Stormrage", "user") end
	T.ok(R:CountPlayers() <= R.MAX_PLAYERS, "limite della lista")
end)

T.run("elenco ordinabile e filtrabile", function()
	Fresh()
	Person("Zeno-Stormrage", { familiarity = 30, trust = 40, affection = 40 })
	Person("Aldo-Stormrage", { familiarity = 10 })
	Talk(1234, "Pip")
	LEAP(10); Talk(1235, "Bruna")
	local function Names(f)
		local out = {}
		for _, row in ipairs(R:Rows(f)) do table.insert(out, row.name) end
		return table.concat(out, ",")
	end
	T.eq(Names({ sort = "name" }), "Aldo-Stormrage,Bruna,Pip,Zeno-Stormrage", "per nome, dalla A alla Z")
	T.eq(Names({ sort = "name", desc = true }), "Zeno-Stormrage,Pip,Bruna,Aldo-Stormrage", "per nome, al contrario")
	T.eq(Names({ kind = "npc", sort = "name" }), "Bruna,Pip", "solo gli NPC")
	T.eq(Names({ kind = "player", sort = "name" }), "Aldo-Stormrage,Zeno-Stormrage", "solo i giocatori")
	T.eq(Names({ label = "friend" }), "Zeno-Stormrage", "per etichetta")
	T.eq(Names({ text = "ald" }), "Aldo-Stormrage", "per parte del nome, senza maiuscole")
	T.eq(Names({ text = "ZENO" }), "Zeno-Stormrage", "anche con le maiuscole")
	T.ok(Names({ sort = "last" }):find("^Bruna"), "per ultima interazione: dalla più recente")
	T.ok(Names({ sort = "familiarity" }):find("^Zeno"), "per familiarità: dalla più alta")
	T.ok(Names({ sort = "disposition" }):find("^Zeno"), "per disposizione: dalla più alta")
	T.eq(#R:Rows(), 4, "senza filtri: tutte")
end)

---------------------------------------------------------------------------
-- Integrazione con il narratore: contesto, condizioni, segnaposto, fattore R, registro
---------------------------------------------------------------------------
T.run("contesto: relation, disposition e assi del bersaglio", function()
	Fresh()
	local ctx = NS:BuildContext()
	T.eq(ctx.isKnown, false, "senza nessuno: sconosciuto"); T.eq(ctx.relation, nil, "nessuna relazione")
	Person("Aldric-Stormrage", { familiarity = 40, trust = 60, affection = 50 })
	P.target = { name = "Aldric", realm = "Stormrage", player = true, guid = "Player-1-0000AAAA" }
	ctx = NS:BuildContext()
	T.eq(ctx.relation, "friend", "etichetta del bersaglio"); T.eq(ctx.relationKind, "player", "giocatore")
	T.eq(ctx.relationLabel, "amico", "etichetta localizzata")
	T.eq(ctx.disposition, "friend", "disposizione"); T.ok(ctx.dispositionValue > 30 and ctx.dispositionValue <= 55, "valore")
	T.eq(ctx.rel.trust, 60, "assi: fiducia"); T.eq(ctx.rel.attraction, nil, "attrazione spenta: non c'è")
	T.eq(ctx.isKnown, true, "conosciuto")
	NS.db.locale = "en"
	T.eq(NS:BuildContext().relationLabel, "friend", "etichetta in inglese")
	NS.db.locale = "it"
	-- un NPC: il bersaglio, poi il dialogo aperto
	Talk(1234, "Pip")
	R:SetAxis("npc", 1234, "trust", 80); R:SetAxis("npc", 1234, "affection", 70); R:SetAxis("npc", 1234, "familiarity", 50)
	P.target = { name = "Pip", guid = Guid(1234), ctype = "Humanoid" }
	FIRE("GOSSIP_CLOSED")
	ctx = NS:BuildContext()
	T.eq(ctx.relationKind, "npc", "NPC dal bersaglio"); T.ok(ctx.relation ~= nil, "con la sua relazione")
	P.target = nil
	T.eq(NS:BuildContext().relation, nil, "senza bersaglio né dialogo: nessuna")
	ADVANCE(16); FIRE("GOSSIP_SHOW")
	ctx = NS:BuildContext()
	T.eq(ctx.relationKind, "npc", "NPC dal dialogo aperto")
	FIRE("GOSSIP_CLOSED")
	T.eq(NS:BuildContext().relation, nil, "dialogo chiuso: nessuna")
	-- un soggetto dato (per S8 e per le prove)
	ctx = NS:BuildContext({ relationSubject = { kind = "npc", id = 1234 } })
	T.eq(ctx.relationKind, "npc", "soggetto dato")
	T.eq(NS:BuildContext({ relationSubject = { kind = "npc", id = 99999 } }).relation, nil, "soggetto sconosciuto: nulla")
	-- un bersaglio che non conosciamo
	P.target = { name = "Sconosciuto", guid = Guid(777), ctype = "Humanoid" }
	ctx = NS:BuildContext()
	T.ok(ctx.relation == nil and ctx.isKnown == false, "NPC non in lista: nessuna relazione")
	-- un NPC con un GUID che non è una creatura
	P.target = { name = "Pip", guid = "Vehicle-0-3134-0-6-1234-0000A2E9A1", ctype = "Humanoid" }
	T.eq(NS:BuildContext().relation, nil, "non è una creatura")
	-- con l'attrazione accesa compare l'asse
	P.target = { name = "Aldric", realm = "Stormrage", player = true, guid = "Player-1-0000AAAA" }
	R:SetSetting("attraction", true)
	T.eq(NS:BuildContext().rel.attraction, 0, "asse attrazione presente quando è acceso")
	R:SetSetting("attraction", false)
end)

T.run("condizioni delle regole", function()
	Fresh()
	Person("Aldric-Stormrage", { familiarity = 40, trust = 60, affection = 50, respect = 20, fear = 10, loyalty = 30 })
	P.target = { name = "Aldric", realm = "Stormrage", player = true, guid = "Player-1-0000AAAA" }
	local ctx = NS:BuildContext()
	local function M(when) return Engine.Match(when, ctx) end
	T.ok(M({ relation = "friend" }), "relation")
	T.ok(M({ relation = { "rival", "friend" } }), "relation: elenco")
	T.ok(not M({ relation = "rival" }), "relation: altra")
	T.ok(M({ disposition = { "friend", "close" } }), "disposition")
	T.ok(M({ trustMin = 50 }) and not M({ trustMin = 61 }), "trustMin")
	T.ok(M({ trustMax = 60 }) and not M({ trustMax = 59 }), "trustMax")
	T.ok(M({ affectionMin = 50, affectionMax = 50 }), "affectionMin/Max")
	T.ok(M({ familiarityMin = 40 }) and not M({ familiarityMin = 41 }), "familiarityMin")
	T.ok(M({ respectMin = 20 }) and M({ fearMax = 10 }) and M({ loyaltyMin = 30 }), "rispetto, timore, lealtà")
	T.ok(not M({ attractionMin = 0 }), "attrazione spenta: nessun valore, la condizione è falsa")
	T.ok(M({ isKnown = true }) and not M({ isKnown = false }), "isKnown")
	T.ok(M({ relationKind = "player" }) and not M({ relationKind = "npc" }), "relationKind")
	T.ok(M({ ["not"] = { relation = "enemy" } }), "operatore not")
	T.ok(M({ any = { { relation = "enemy" }, { trustMin = 10 } } }), "operatore any")
	P.target = nil
	ctx = NS:BuildContext()
	T.ok(not M({ relation = "friend" }) and not M({ trustMin = -100 }) and not M({ familiarityMin = 0 }), "senza persona ogni condizione di relazione è falsa")
	T.ok(M({ isKnown = false }), "isKnown = false vale per chi non si conosce")
	-- gruppo
	R:AddPlayer("Brenna-Stormrage", "user"); R:SetAxis("player", "Brenna-Stormrage", "trust", 60); R:SetAxis("player", "Brenna-Stormrage", "affection", 50)
	R:SetAxis("player", "Brenna-Stormrage", "familiarity", 50)
	P.party = { { name = "Brenna", realm = "Stormrage" } }; P.group = true
	FIRE("GROUP_ROSTER_UPDATE")
	ctx = NS:BuildContext()
	T.ok(M({ withRelation = "friend" }) and not M({ withRelation = "rival" }), "withRelation: un compagno di gruppo")
	P.party, P.group = nil, false
	FIRE("GROUP_ROSTER_UPDATE")
	ctx = NS:BuildContext()
	T.ok(not M({ withRelation = "friend" }), "senza il gruppo, nessun compagno")
	-- il validatore le conosce, e segnala quelle sbagliate
	T.eq(#Engine.CheckConditions({ relation = "friend", trustMin = 5, familiarityMin = 10, isKnown = true, withRelation = "comrade" }), 0, "valide")
	T.ok(#Engine.CheckConditions({ relation = "amicone" }) > 0, "etichetta sconosciuta")
	T.ok(#Engine.CheckConditions({ trustMin = "alto" }) > 0, "tipo sbagliato")
	T.ok(#Engine.CheckConditions({ isKnown = "sì" }) > 0, "isKnown non booleano")
	T.ok(#Engine.CheckConditions({ disposition = "sconosciuta" }) > 0, "disposizione sconosciuta")
	T.ok(Engine.UsesRelation({ relation = "friend" }) and not Engine.UsesRelation({ isKnown = false }) and not Engine.UsesRelation({ mood = "forest" }), "UsesRelation")
end)

T.run("segnaposto {relation}", function()
	Fresh()
	Person("Aldric-Stormrage", { familiarity = 40, trust = 60, affection = 50 })
	P.target = { name = "Aldric", realm = "Stormrage", player = true, guid = "Player-1-0000AAAA" }
	local ctx = NS:BuildContext()
	T.eq(Engine:Render("Un {relation} vero.", "it", ctx), "Un amico vero.", "etichetta nel testo")
	R:SetLabel("player", "Aldric-Stormrage", "fratello di spada")
	T.eq(Engine:Render("Un {relation} vero.", "it", NS:BuildContext()), "Un fratello di spada vero.", "anche il testo scelto dall'utente")
	P.target = nil
	T.eq(Engine:Render("Un {relation} vero.", "it", NS:BuildContext()), nil, "senza persona la frase non si compone")
	T.ok(Engine.PLACEHOLDERS.relation == "relationLabel", "il validatore lo conosce")
end)

T.run("fattore R del peso", function()
	Fresh()
	local friend = { tags = { ["rel.req:relation:friend"] = true } }
	local soft = { tags = { ["rel.trust:high"] = true } }
	local plain = { tags = { mystic = true } }
	local ctx = NS:BuildContext()
	T.eq(R.Factor(plain, ctx), 1, "senza persona, una frase senza tag di relazione è neutra")
	T.eq(R.Factor(friend, ctx), 0, "una frase che afferma un'amicizia che non c'è: esclusa")
	T.eq(R.Factor(soft, ctx), 1, "un tag morbido senza persona: neutro")
	Person("Aldric-Stormrage", { familiarity = 40, trust = 60, affection = 50 })
	P.target = { name = "Aldric", realm = "Stormrage", player = true, guid = "Player-1-0000AAAA" }
	ctx = NS:BuildContext()
	T.eq(R.Factor(friend, ctx), 1, "con un amico, la frase che lo afferma passa")
	T.eq(R.Factor(soft, ctx), Traits.MATCH, "fiducia alta: la frase sale di peso")
	R:SetAxis("player", "Aldric-Stormrage", "trust", -80)
	ctx = NS:BuildContext()
	T.eq(R.Factor(soft, ctx), Traits.MISMATCH, "fiducia bassa: pesa meno, non è esclusa")
	T.eq(R.Factor({ tags = { ["rel.not:relation:enemy"] = true } }, ctx), 1, "not: non è nemico")
	R:SetAxis("player", "Aldric-Stormrage", "affection", -90)
	ctx = NS:BuildContext()
	T.eq(R.Factor({ tags = { ["rel.not:relation:enemy"] = true } }, ctx), 0, "not: è un nemico, esclusa")
	-- un tag di relazione non tocca il fattore P (ambito diverso) e un tag di personalità non tocca R
	T.eq(Traits.Evaluate({ ["rel.relation:friend"] = true }, { relation = "enemy" }), 1, "senza ambito rel il tag è ignorato")
	T.eq(R.Factor({ tags = { ["temperament:stoic"] = true, ["req:faith:devout"] = true } }, ctx), 1, "tag del Soul: neutri per R")
	-- è agganciato davvero nel peso W di una frase
	local p = Engine.byId["rel.greet.friend"]
	R:SetAxis("player", "Aldric-Stormrage", "trust", 60); R:SetAxis("player", "Aldric-Stormrage", "affection", 50)
	ctx = NS:BuildContext()
	local w = Engine:Weight(p, "greet", ctx)
	T.eq(w.R, Traits.MATCH, "R nel peso di una frase di amicizia"); T.ok(Near(w.W, w.B * w.C * w.P * w.N * w.S * w.R, 1e-9), "W = B x C x P x N x S x R")
	P.target = nil
	ctx = NS:BuildContext()
	T.eq(Engine:Weight(Engine.byId["greet.01"], "greet", ctx).R, 1, "una frase di base resta neutra")
end)

T.run("il registro cambia con la familiarità: dal formale all'intimo", function()
	Fresh()
	local key = Person("Aldric-Stormrage", {})
	P.target = { name = "Aldric", realm = "Stormrage", player = true, guid = "Player-1-0000AAAA" }
	local function Prefers(style, familiarity)
		R:SetAxis("player", key, "familiarity", familiarity)
		local profile = Engine.StyleResolver:Resolve("greet", NS:BuildContext())
		return (profile.preferred[style] or 0) > 0
	end
	T.ok(Prefers("ceremonial", 5), "sconosciuto: formale")
	T.ok(not Prefers("intimate", 5), "sconosciuto: non intimo")
	T.ok(Prefers("everyday", 25), "poco noto: quotidiano")
	T.ok(Prefers("ironic", 55), "conosciuto bene: anche ironico")
	T.ok(Prefers("intimate", 85), "intimo con chi si conosce a fondo")
	T.ok(not Prefers("ceremonial", 85), "e non più formale")
	P.target = nil
	local profile = Engine.StyleResolver:Resolve("greet", NS:BuildContext())
	T.ok((profile.preferred.ceremonial or 0) == 0, "senza persona il registro non cambia")
end)

T.run("le frasi del narratore seguono il rapporto", function()
	Fresh()
	math.randomseed(11)
	local function Seen(event, extra, n)
		local ids = {}
		for _ = 1, n or 120 do
			NS.cdb.memory = { uses = {}, last = {}, recent = {}, lastTone = {}, variant = {} }
			local rec = Engine:PickEntry(event, NS:BuildContext(extra), "say") or Engine:PickEntry(event, NS:BuildContext(extra), "emote")
			if rec then ids[rec.id] = true end
		end
		return ids
	end
	-- uno sconosciuto: formale
	P.target = { name = "Straniero", guid = "Player-1-0000EEEE", player = true, realm = "Stormrage" }
	local ids = Seen("greet")
	T.ok(ids["rel.greet.unknown"], "uno sconosciuto riceve un saluto formale")
	for id in pairs(ids) do T.ok(not id:find("^rel%.greet%.friend") and not id:find("^rel%.greet%.rival"), "mai un saluto da amico a uno sconosciuto: " .. id) end
	-- un amico
	Person("Aldric-Stormrage", { familiarity = 80, trust = 60, affection = 50 })
	P.target = { name = "Aldric", realm = "Stormrage", player = true, guid = "Player-1-0000AAAA" }
	ids = Seen("greet")
	T.ok(ids["rel.greet.friend"] and ids["rel.greet.friend.old"], "un amico: saluti calorosi (anche quello di chi si conosce da tempo)")
	T.ok(not ids["rel.greet.unknown"] and not ids["rel.greet.rival"] and not ids["rel.greet.enemy"], "e nessun saluto formale o ostile")
	ids = Seen("farewell"); T.ok(ids["rel.bye.friend"] and not ids["rel.bye.unknown"], "congedo di un amico")
	ids = Seen("thanks"); T.ok(ids["rel.thanks.friend"] and not ids["rel.thanks.unknown"], "ringraziamento a un amico")
	ids = Seen("heal", { castOnSelf = false }, 2000); T.ok(ids["rel.heal.friend"] and not ids["rel.heal.enemy"], "una cura a un amico")
	-- un rivale rispettato e un nemico
	R:SetAxis("player", "Aldric-Stormrage", "trust", -20); R:SetAxis("player", "Aldric-Stormrage", "affection", 0)
	R:SetAxis("player", "Aldric-Stormrage", "respect", 70)
	T.eq(NS:BuildContext().relation, "rival", "ora è un rivale rispettato")
	ids = Seen("greet"); T.ok(ids["rel.greet.rival"] and not ids["rel.greet.friend"], "saluto al rivale")
	R:SetAxis("player", "Aldric-Stormrage", "affection", -90)
	ids = Seen("greet"); T.ok(ids["rel.greet.enemy"] and not ids["rel.greet.rival"], "saluto al nemico")
	-- accanto a un compagno di gruppo
	P.target = nil
	R:SetAxis("player", "Aldric-Stormrage", "affection", 50); R:SetAxis("player", "Aldric-Stormrage", "trust", 60)
	P.party = { { name = "Aldric", realm = "Stormrage" } }; P.group = true
	FIRE("GROUP_ROSTER_UPDATE")
	-- the character of the mock is a warrior: since W05 its own battle and victory pools are large (W28: +727 battle), so many draws
	ids = Seen("battle", nil, 4000); T.ok(ids["rel.battle.friend"] or ids["rel.battle.known"], "in battaglia accanto a un amico")
	ids = Seen("victory", nil, 4000); T.ok(ids["rel.victory.friend"], "vittoria accanto a un amico")
	P.party, P.group = nil, false
	FIRE("GROUP_ROSTER_UPDATE")
	ids = Seen("battle")
	for id in pairs(ids) do T.ok(not id:find("^rel%."), "da soli nessuna frase di compagni: " .. id) end
end)

T.run("NPC conosciuti: un richiamo solo con una relazione vera", function()
	Fresh()
	NS.db.intensity = 50
	NS.db.chance.relation_npc = 100
	T.eq(Engine:PickEntry("relation_npc", NS:BuildContext(), "say"), nil, "senza nessuno: silenzio")
	Talk(1234, "Pip")
	T.eq(Engine:PickEntry("relation_npc", NS:BuildContext(), "say"), nil, "un NPC appena incontrato non è ancora 'conosciuto'")
	R:SetAxis("npc", 1234, "familiarity", 45); R:SetAxis("npc", 1234, "trust", 50); R:SetAxis("npc", 1234, "affection", 50)
	local rec = Engine:PickEntry("relation_npc", NS:BuildContext(), "say") or Engine:PickEntry("relation_npc", NS:BuildContext(), "emote")
	-- un richiamo generico, o uno della razza del personaggio (il personaggio delle prove è un orco, W09)
	T.ok(rec ~= nil and (rec.id:find("^rel%.npc%.") or rec.id:find("^race%.orc%.relation_npc%.")),
		"con l'NPC aperto parla (" .. tostring(rec and rec.id) .. ")")
	-- il richiamo parte da solo all'apertura del dialogo, una volta
	FIRE("GOSSIP_CLOSED")
	NS.cdb.memory = { uses = {}, last = {}, recent = {}, lastTone = {}, variant = {} }
	Talk(1234, "Pip")
	ADVANCE(1)
	local spoken
	for _, e in ipairs(Director.log) do if e.result == "spoken" then spoken = e.event end end
	T.eq(spoken, "relation_npc", "aprendo il dialogo con un NPC conosciuto il narratore parla")
	T.eq(#Narrator.history, 1, "una sola frase")
	local n = #Director.queue
	FIRE("GOSSIP_CLOSED")
	ADVANCE(16); FIRE("GOSSIP_SHOW")
	ADVANCE(1)
	T.eq(#Narrator.history, 1, "non ripete subito per lo stesso NPC")
	-- il modulo spento tace
	NS.db.modules.relations = false
	R.session.offered = {}
	FIRE("GOSSIP_CLOSED"); Talk(1234, "Pip"); ADVANCE(1)
	T.eq(#Narrator.history, 1, "modulo spento: silenzio")
	NS.db.modules.relations = true
	T.eq(NS.NarrativeDirector:Priority("relation_npc"), NS.NarrativeDirector.PRIORITY.memory, "priorità del richiamo di memoria")
	-- il validatore esige la condizione di relazione per questo evento
	NS:RegisterPack({ id = "t_rel", languages = { "itIT" }, registry = {
		["t.rel.bad"] = { event = "relation_npc", speaker = "inner", styles = { "everyday" } },
		["t.rel.ok"] = { event = "relation_npc", speaker = "inner", styles = { "everyday" }, conditions = { isKnown = true } } },
		texts = { itIT = { ["t.rel.bad"] = { "Ci conosciamo." }, ["t.rel.ok"] = { "Ci conosciamo davvero." } } } })
	local r = NS.Validator:Run({ packs = { "t_rel" } })
	local flagged = {}
	for _, p in ipairs(r.errors) do if p.code == "relationWithoutRelation" then flagged[p.id] = true end end
	T.ok(flagged["t.rel.bad"] and not flagged["t.rel.ok"], "il validatore chiede la condizione di relazione")
end)

T.run("legami importanti nel diario (nessun nome, nessun testo)", function()
	Fresh()
	local key = Person("Aldric-Stormrage", {})
	R:SetAxis("player", key, "familiarity", 40); R:SetAxis("player", key, "trust", 40)
	T.eq(#LM:List(), 0, "ancora conoscente: nessun ricordo")
	R:SetAxis("player", key, "affection", 40)
	local list = LM:List()
	T.eq(#list, 1, "diventa amico: un ricordo")
	T.eq(list[1].kind, "relation", "di tipo relation")
	T.ok(list[1].tags[1] == "player" and list[1].tags[2] == "friend", "con i soli token del tipo e dell'etichetta")
	T.ok(not SERIALIZE(list[1]):find("Aldric", 1, true), "senza il nome")
	R:SetAxis("player", key, "affection", 10); R:SetAxis("player", key, "affection", 45)
	T.eq(#LM:List(), 1, "tornare amico non ripete il ricordo")
	T.eq(NS:L("mem_kind_relation"), "Un legame cambia", "etichetta del diario")
	-- un NPC che diventa compagno d'armi
	Talk(1234, "Pip")
	R:SetAxis("npc", 1234, "familiarity", 60); R:SetAxis("npc", 1234, "trust", 80); R:SetAxis("npc", 1234, "loyalty", 80)
	T.eq(#LM:List(), 2, "un NPC compagno d'armi: un altro ricordo")
	LM:Reset("all")
	T.ok(R:Get("player", key) ~= nil, "azzerare il diario non cancella le relazioni")
end)

---------------------------------------------------------------------------
-- Frasi di base
---------------------------------------------------------------------------
T.run("almeno 40 frasi bilingui legate alle relazioni", function()
	local n, events, speakers = 0, {}, {}
	for id, p in Engine:Rules() do
		if p.pack == "base_relations" then
			n = n + 1
			events[p.events[1]] = (events[p.events[1]] or 0) + 1
			speakers[p.speaker] = true
			T.ok(#(p.text.it or {}) >= 1 and #(p.text.en or {}) >= 1, id .. ": IT ed EN")
			T.ok(p.when and next(p.when) ~= nil, id .. ": dichiara una condizione di relazione")
			for _, lang in ipairs({ "it", "en" }) do
				for _, v in ipairs(p.text[lang]) do
					v = Engine.VariantView(v)
					T.ok(v.ok, id .. " " .. lang .. ": variante valida")
					local text = Engine:Render(v.t, lang, { target = "Pip", relationLabel = "amico", relation = "friend", otherSex = "female", otherName = "Pip", relNick = "Anvil",
						townTitleName = "Friend of Goldshire", petName = "Fang" }, nil)
					T.ok(text ~= nil and not text:find("[{}]"), id .. " " .. lang .. ": si compone")
					T.ok(#v.t < 200, id .. " " .. lang .. ": breve")
				end
			end
		end
	end
	T.ok(n >= 40, "frasi di base per le relazioni: " .. n)
	for _, ev in ipairs({ "greet", "farewell", "thanks", "heal", "battle", "victory", "relation_npc" }) do
		T.ok((events[ev] or 0) >= 4, "abbastanza frasi per " .. ev .. ": " .. (events[ev] or 0))
	end
	T.ok(speakers.character and speakers.inner and speakers.narrator, "tutte le voci")
	local r = NS.Validator:Run({ packs = { "base_relations" } })
	T.eq(#r.errors, 0, "il validatore non trova errori"); T.eq(#r.warnings, 0, "né avvisi")
	-- nessuna frase si ripete identica in italiano
	local seen = {}
	for id, p in Engine:Rules() do
		if p.pack == "base_relations" then
			for _, v in ipairs(p.text.it) do v = Engine.VariantText(v); T.ok(not seen[v], "testo IT duplicato: " .. v); seen[v] = true end
		end
	end
end)

---------------------------------------------------------------------------
-- Schema 5, dati rovinati, versioni più nuove
---------------------------------------------------------------------------
T.run("migrazione dello schema 5", function()
	local m = Config.migrations.character[5]
	local db = {}
	m(db); T.eq(db.relationships, nil, "assente: lo crea Merge")
	db = { relationships = "rotto" }; m(db); T.eq(db.relationships, nil, "una stringa riparte da zero")
	db = { relationships = { npcs = "x", players = 5, version = "uno" } }; m(db)
	T.ok(db.relationships.npcs == nil and db.relationships.players == nil and db.relationships.version == 1, "campi rovinati ripuliti")
	-- caricamento completo da uno schema 4
	AzerothUnspokenDB = { schemaVersion = 4, settings = { intensity = 33 } }
	AzerothUnspokenCharacterDB = { schemaVersion = 4, memory = { uses = {}, last = {}, recent = {}, lastTone = {}, variant = {} },
		personality = { version = 1, archetype = "veteran", traits = {}, trp3 = false } }
	Config:Load()
	T.eq(AzerothUnspokenCharacterDB.schemaVersion, 7, "personaggio a 5")
	T.eq(AzerothUnspokenDB.schemaVersion, 7, "account a 5")
	local d = AzerothUnspokenCharacterDB.relationships
	T.ok(d and d.version == R.VERSION and next(d.npcs) == nil and next(d.players) == nil, "relazioni vuote create")
	T.eq(NS.db.relations.autoRegisterPlayers, false, "registrazione automatica spenta nelle impostazioni nuove")
	T.eq(NS.db.relations.attraction, false, "attrazione spenta"); T.eq(NS.db.modules.relations, true, "modulo acceso")
	T.eq(NS.db.intensity, 33, "impostazioni precedenti conservate")
	T.eq(AzerothUnspokenCharacterDB.personality.archetype, "veteran", "personalità conservata")
	NS.cdb = NS.cdb   -- (Config:Load ha sostituito NS.db e NS.cdb)
	R:OnInit()
	Fresh()
end)

T.run("dati rovinati: si scartano le voci, non si ferma l'avvio", function()
	Fresh()
	local d = NS.cdb.relationships
	d.npcs = { [-5] = { familiarity = 10 }, ["x"] = {}, [1.5] = {}, [100] = { familiarity = -5, trust = 999, respect = "alto", note = string.rep("x", 900),
		name = 42, tags = { "a", 5, string.rep("t", 99) }, today = { day = "ieri" }, noted = { friend = true, ["Brutto!"] = true } }, [200] = "no" }
	d.players = { ["Aldric-Stormrage"] = { user = { axes = { affection = 200 }, label = string.rep("l", 90) } }, [5] = {}, ["x\1y"] = { user = { axes = { trust = 1 } } }, ["Bad"] = 7 }
	local dropped = R:Sanitize()
	T.ok(dropped >= 5, "voci scartate: " .. dropped)
	T.eq(Count(d.npcs), 1, "un solo NPC valido (" .. Count(d.npcs) .. ")")
	local rec = d.npcs[100]
	T.ok(rec.familiarity == nil and rec.trust == 100 and rec.respect == nil, "assi riportati nei limiti o scartati")
	T.ok(#rec.note <= R.NOTE_LEN and rec.name == nil and rec.today == nil, "nota accorciata, nome e contatori non validi scartati")
	T.ok(rec.tags and #rec.tags == 2 and #rec.tags[2] <= R.TAG_LEN, "tag ripuliti")
	T.ok(rec.noted and rec.noted.friend and not rec.noted["Brutto!"], "ricordi già fatti: solo token validi")
	T.ok(d.players["Aldric-Stormrage"].user.axes.affection == 100 and #d.players["Aldric-Stormrage"].user.label <= R.LABEL_LEN, "giocatore valido, limitato")
	-- il contesto regge anche a dati strani
	P.target = { name = "Aldric", realm = "Stormrage", player = true, guid = "Player-1-0000AAAA" }
	T.ok(pcall(NS.BuildContext, NS), "il contesto non si rompe")
	NS.cdb.relationships = "rotto"
	T.ok(R:Data() and R:Data().npcs, "una tabella rovinata si ricrea")
end)

T.run("dati di una versione più nuova: si leggono, non si cambiano", function()
	Fresh()
	local key = Person("Aldric-Stormrage", { familiarity = 40, trust = 50, affection = 50 })
	R.readOnly = true
	T.ok(not R:Enabled(), "sola lettura")
	local rec, why = R:AddPlayer("Brenna-Stormrage", "user")
	T.ok(rec == nil and why == "off", "non si aggiunge")
	T.ok(not R:SetAxis("player", key, "trust", 0) and not R:Remove("player", key) and not R:SetNote("player", key, "x"), "non si modifica")
	Talk(1234)
	T.eq(Npc(1234), nil, "gli NPC non si registrano")
	local ctx = NS:BuildContext()
	T.ok(ctx.relation == nil and ctx.isKnown == nil, "il contesto non si arricchisce")
	T.ok(Cmd("relationships list"):find("più nuova", 1, true), "il comando lo dice")
	R.readOnly = false
	-- da Config: schema futuro
	AzerothUnspokenCharacterDB = { schemaVersion = 99, relationships = { version = 14, npcs = { [5] = { trust = 10 } }, players = {} } }
	Config:Load()
	T.ok(Config.readOnly.character, "Config lo riconosce")
	R:OnInit()
	T.ok(R.readOnly, "il modulo va in sola lettura")
	T.eq(AzerothUnspokenCharacterDB.relationships.npcs[5].trust, 10, "i dati salvati non sono stati toccati")
	AzerothUnspokenCharacterDB = nil
	Config:Load()
	R:OnInit()
	Fresh()
	NS.Diagnostics.errors = {}
end)

---------------------------------------------------------------------------
-- Finestra e comandi
---------------------------------------------------------------------------
-- the row of an option of the window: { label, switch }
local function Option(key)
	for _, o in ipairs(_G[ROOT].options) do if o.key == key then return o end end
end

T.run("finestra Relazioni: elenco, dettaglio, cursori, note", function()
	Fresh()
	local zeno = Person("Zeno-Stormrage", { familiarity = 30, trust = 40, affection = 40 })
	Person("Aldo-Stormrage", { familiarity = 10 })
	Talk(1234, "Pip")
	T.ok(RelationsFrame:Open(), "si apre")
	T.ok(RelationsFrame:IsOpen() and RelationsFrame:CurrentView() == "list", "vista elenco")
	local names = Texts(function(t) return t == "Aldo-Stormrage" or t == "Zeno-Stormrage" or t == "Pip" end)
	T.eq(#names, 3, "tre righe nell'elenco")
	T.ok(#Texts(function(t) return t:find("amico", 1, true) end) >= 1, "l'etichetta è nella tabella")
	-- UI-5: the table starts with the newest seen first (its "Vista" column marked), and sorts from its header
	local tbl = _G[ROOT].listTable
	T.eq(tbl:GetSort(), "last", "all'inizio: per ultimo incontro")
	T.eq(#tbl.heads, 6, "sei colonne")
	T.eq(tbl.heads[1].label:GetText(), "NOME", "intestazione Nome (in maiuscolo)")
	tbl.heads[1]:Click()
	names = Texts(function(t) return t == "Aldo-Stormrage" or t == "Zeno-Stormrage" or t == "Pip" end)
	T.eq(table.concat(names, ","), "Aldo-Stormrage,Pip,Zeno-Stormrage", "ordinata per nome")
	tbl.heads[1]:Click()
	names = Texts(function(t) return t == "Aldo-Stormrage" or t == "Zeno-Stormrage" or t == "Pip" end)
	T.eq(table.concat(names, ","), "Zeno-Stormrage,Pip,Aldo-Stormrage", "un secondo clic inverte")
	-- filtro per tipo: una riga di chip, quello scelto ha il segno di spunta (non solo il colore)
	local kind = _G[ROOT].kindRow
	T.eq(kind:Active(), "all", "all'inizio: tutti")
	kind.chips.npc:Click()
	names = Texts(function(t) return t == "Aldo-Stormrage" or t == "Zeno-Stormrage" or t == "Pip" end)
	T.eq(table.concat(names, ","), "Pip", "solo NPC")
	T.ok(kind.chips.npc.check:IsShown() and not kind.chips.all.check:IsShown() and kind:Active() == "npc", "il chip scelto ha il segno")
	kind.chips.player:Click()
	T.eq(table.concat(Texts(function(t) return t == "Aldo-Stormrage" or t == "Zeno-Stormrage" or t == "Pip" end), ","),
		"Zeno-Stormrage,Aldo-Stormrage", "solo giocatori (l'ordine scelto resta)")
	kind.chips.all:Click()   -- torna a tutti
	-- il filtro per etichetta: un menu, avanti e indietro (#491)
	local label = _G[ROOT].labelSelect
	T.ok(label:Choose("friend") or label:Choose(R:LabelIds()[1]), "una etichetta")
	T.ok(#tbl:GetData() < 3, "restano solo quelli con l'etichetta")
	T.ok(label:Choose("any"), "e di nuovo tutte")
	T.eq(#tbl:GetData(), 3, "tutti e tre")
	-- ricerca nel nome
	local boxes = Boxes()
	boxes[1]:SetText("zen"); boxes[1].scripts.OnTextChanged(boxes[1], true)
	names = Texts(function(t) return t == "Aldo-Stormrage" or t == "Zeno-Stormrage" or t == "Pip" end)
	T.eq(table.concat(names, ","), "Zeno-Stormrage", "ricerca per nome")
	boxes[1]:SetText(""); boxes[1].scripts.OnTextChanged(boxes[1], true)
	-- dettaglio
	T.ok(RelationsFrame:SelectSubject("player", zeno), "dettaglio")
	T.eq(RelationsFrame:CurrentView(), "detail", "vista dettaglio")
	local sliders = Under(ROOT, function(w) return rawget(w, "fillBar") ~= nil and w:IsShown() end)
	T.eq(#sliders, 6, "sei cursori con l'attrazione spenta")
	sliders[2]:Set(75, false)
	T.eq(R:Get("player", zeno).user.axes.trust, 40, "durante il trascinamento non si salva")
	sliders[2]:Set(75, true)
	T.eq(R:Get("player", zeno).user.axes.trust, 75, "al rilascio sì: fiducia")
	sliders[5]:Set(-60, true)
	T.eq(R:Get("player", zeno).user.axes.fear, nil, "il timore non va sotto lo zero")
	sliders[4]:Set(-100, true)
	T.eq(R:Get("player", zeno).user.axes.affection, -100, "affetto fino a -100")
	T.ok(#Texts(function(t) return t:find("nemico", 1, true) end) >= 1, "l'etichetta si aggiorna")
	sliders[4]:Set(40, true)
	-- pulsanti - e +
	sliders[2].minus:Click()
	T.eq(R:Get("player", zeno).user.axes.trust, 65, "pulsante meno: fiducia -10")
	-- nota, tag, etichetta personalizzata
	local rf = _G[ROOT]
	rf.dNote:TypeEnter("Mi deve un favore")
	T.eq(R:Get("player", zeno).user.note, "Mi deve un favore", "nota")
	rf.dTags:TypeEnter("gilda, fiera")
	T.eq(table.concat(R:Get("player", zeno).user.tags, "|"), "gilda|fiera", "tag")
	rf.dCustom:TypeEnter("fratello di spada")
	T.eq(R:Get("player", zeno).user.label, "fratello di spada", "etichetta personalizzata")
	T.eq(R:Resolve("player", R:Get("player", zeno)).text, "fratello di spada", "mostrata")
	T.ok(rf.dLabel:GetText() == "fratello di spada" and rf.dLabel:Selected() == nil, "il menu mostra l'etichetta con parole proprie")
	local ids = R:LabelIds()
	T.ok(rf.dLabel:Choose(ids[3]) and rf.dLabel:Choose(ids[1]), "un'etichetta dell'elenco, avanti e indietro (#491)")
	T.eq(R:Get("player", zeno).user.label, ids[1], "scelta")
	T.eq(rf.dCustom:GetText(), "", "e la casella è vuota")
	T.ok(rf.dLabel:Choose("auto"), "Automatica")
	T.eq(R:Get("player", zeno).user.label, nil, "e torna all'automatica")
	T.ok(rf.dLabel:GetText():find("Automatica: ", 1, true) == 1, "che dice quale è")
	-- i sentimenti: il secondo aspetta il primo, e il campo lo dice (#458)
	T.ok(not rf.dFeelings[2]:IsEnabled() and rf.dFeelings[2]:GetText() == NS:L("rel_feeling_first") and not rf.dPreset:IsEnabled(), "senza il primo")
	rf.dFeelings[1]:Choose("trust")
	T.ok(rf.dFeelings[2]:IsEnabled() and rf.dPreset:IsEnabled(), "con il primo")
	rf.dFeelings[2]:Choose("gratitude")
	T.eq(table.concat(R:Get("player", zeno).user.feeling, ","), "trust,gratitude", "due sentimenti")
	T.ok(not rf.dFeelings[2]:Choose("trust"), "mai due volte lo stesso")
	rf.dFeelings[1]:Choose("none")
	T.eq(R:Get("player", zeno).user.feeling, nil, "senza il primo non c'è nemmeno il secondo")
	-- UI-5: the removal asks through the Dialog, and a Toast says it was done
	ButtonWithText("Rimuovi la persona"):Click()
	T.ok(R:Get("player", zeno) ~= nil, "il pulsante chiede soltanto")
	T.ok(rf.dialog:IsShown() and rf.dialog.title:GetText() == "Rimuovere questa persona?", "la domanda")
	T.ok(rf.dialog.confirm.variant == "danger" and rf.dialog.confirm:GetText() == "Rimuovi la persona", "il bottone ha la parola dell'azione, in stile pericolo")
	rf.dialog.cancel:Click()
	T.ok(R:Get("player", zeno) ~= nil and not rf.dialog:IsShown(), "Annulla non toglie nessuno")
	ButtonWithText("Rimuovi la persona"):Click()
	rf.dialog.scripts.OnKeyDown(rf.dialog, "ESCAPE")
	T.ok(R:Get("player", zeno) ~= nil and not rf.dialog:IsShown(), "Esc annulla (e non toglie nessuno)")
	T.ok(rf:IsShown() and rf.dialog._s.propagate == false, "e la finestra resta aperta: il tasto non va oltre")
	rf.dialog.scripts.OnKeyDown(rf.dialog, "A")
	T.eq(rf.dialog._s.propagate, true, "un altro tasto va avanti")
	ButtonWithText("Rimuovi la persona"):Click()
	rf.dialog.confirm:Click()
	T.eq(R:Get("player", zeno), nil, "Conferma elimina")
	T.eq(RelationsFrame:CurrentView(), "list", "si torna all'elenco")
	T.eq(rf.snackbar:Message(), "Persona rimossa.", "e un avviso lo dice")
	-- l'attrazione, quando è accesa, ha il suo cursore
	R:SetSetting("attraction", true)
	local aldo = "Aldo-Stormrage"
	RelationsFrame:SelectSubject("player", aldo)
	T.eq(#Under(ROOT, function(w) return rawget(w, "fillBar") ~= nil and w:IsShown() end), 7, "sette cursori con l'attrazione accesa")
	R:SetSetting("attraction", false)
	RelationsFrame:Close()
	T.ok(not RelationsFrame:IsOpen(), "si chiude")
	T.ok(NS.cdb.relationships ~= nil and R:Get("player", aldo) ~= nil, "chiudere non cancella nulla")
end)

T.run("finestra: persone incontrate e opzioni", function()
	Fresh()
	P.party = { { name = "Aldric", realm = "Stormrage" }, { name = "Brenna", realm = "Stormrage" } }; P.group = true
	R.groupDirty = true; NS:BuildContext()
	RelationsFrame:Open("people")
	T.eq(RelationsFrame:CurrentView(), "people", "vista persone")
	T.eq(#Texts(function(t) return t:find("Aldric-Stormrage", 1, true) end), 1, "il candidato è elencato")
	T.eq(Count(NS.cdb.relationships.players), 0, "ma non è in lista")
	local rf = _G[ROOT]
	T.ok(rf.tabBar.buttons.people.badge:IsShown() and rf.tabBar.buttons.people.badge:GetText() == "2", "la scheda dice quante ne aspettano")
	T.eq(#rf.peopleTable:VisibleRows(), 2, "una riga per candidato")
	rf.peopleTable:VisibleRows()[1].add:Click()
	T.eq(Count(NS.cdb.relationships.players), 1, "il clic dell'utente lo aggiunge")
	T.ok(R:Get("player", "Aldric-Stormrage") or R:Get("player", "Brenna-Stormrage"), "è proprio uno dei due")
	rf.peopleTable:VisibleRows()[1].dismiss:Click()
	T.eq(Count(R.candidates), 0, "x scarta la proposta")
	T.ok(rf.peopleTable.empty:IsShown(), "nessuna proposta: la tabella lo dice")
	-- aggiunta di un nome scritto
	rf.addBox:TypeEnter("Dara-Stormrage")
	T.ok(R:Get("player", "Dara-Stormrage") ~= nil, "un nome scritto dall'utente")
	T.ok(rf.addBox:GetText() == "" and rf.addSaid:GetText() == "", "e il campo si svuota")
	-- #507: un nome che non si può aggiungere: il motivo resta sulla pagina, non solo in chat
	rf.addBox:TypeEnter("Dara-Stormrage")
	T.ok(rf.addSaid:GetText():find(NS:L("rel_exists", "Dara-Stormrage"), 1, true) ~= nil, "già in lista: " .. rf.addSaid:GetText())
	local me = UnitName("player")
	rf.addBox:TypeEnter(me)
	T.ok(rf.addSaid:GetText():find(NS:L("rel_why_self"), 1, true) ~= nil and rf.addBox:GetText() == me, "il proprio nome: il motivo, e il nome resta da correggere")
	rf.addBox.scripts.OnTextChanged(rf.addBox, true)
	T.eq(rf.addSaid:GetText(), "", "mentre lo si corregge il motivo se ne va")
	-- opzioni
	RelationsFrame:ShowView("options")   -- U1 (#172): le opzioni hanno una scheda loro
	T.eq(RelationsFrame:CurrentView(), "options", "vista opzioni")
	local auto = Option("autoRegisterPlayers")
	T.ok(auto.label:GetText() == "Registra da solo" and auto.switch.word:GetText() == NS:L("off") and not auto.switch:IsOn(), "opzione spenta di base")
	auto.switch:Click()
	T.ok(NS.db.relations.autoRegisterPlayers == true and auto.switch:IsOn() and auto.switch.word:GetText() == NS:L("on"), "l'interruttore la accende, e lo dice a parole (#493)")
	auto.switch:Click()
	T.eq(NS.db.relations.autoRegisterPlayers, false, "e la spegne")
	Option("attraction").switch:Click()
	T.eq(NS.db.relations.attraction, true, "asse attrazione")
	Option("attraction").switch:Click()
	-- privacy dichiarata
	T.ok(#Texts(function(t) return t:find("whisper", 1, true) end) >= 1, "la finestra dichiara che non legge chat né whisper")
	RelationsFrame:Close()
end)

T.run("#371: the list stays where it was through a refresh and after a person's page, and goes to its top for another filter", function()
	Fresh()
	for i = 1, 40 do Person(("Amico%02d-Stormrage"):format(i), { familiarity = i }) end
	RelationsFrame:Open("list")
	local f = _G[ROOT]
	local tbl = f.listTable
	local function Top() return tbl:VisibleRows()[1].data.key end
	T.ok(#tbl:VisibleRows() < 40 and tbl.bar:IsShown(), "more rows than it shows: a bar says so (#498)")
	tbl:SetOffset(7)
	local top = Top()
	R:SetNote("player", "Amico01-Stormrage", "una nota")
	R:Changed()
	RelationsFrame:Refresh()
	T.eq(Top(), top, "a change leaves the list where it is")
	tbl:VisibleRows()[3]:Click()
	T.eq(RelationsFrame:CurrentView(), "detail", "a person's page")
	f.dBack:Click()
	T.ok(RelationsFrame:CurrentView() == "list" and Top() == top, "and back: the same rows")
	f.kindRow.chips.player:Click()
	T.eq(tbl.offset, 0, "another filter: from the top")
	f.kindRow.chips.all:Click()
	RelationsFrame:Close()
end)

T.run("UI-AC2: the wheel scrolls a person's page, a refused choice is drawn back, a question and a menu take the keyboard", function()
	Fresh()
	local key = Person("Zeno-Stormrage", { trust = 20 })
	RelationsFrame:Open({ kind = "player", key = key })
	local f = _G[ROOT]
	for _, s in ipairs(Under(ROOT, function(w) return rawget(w, "fillBar") ~= nil end)) do
		T.ok(s._s.wheel == false, "a slider lets the wheel go on to the page")
	end
	-- a choice that cannot be saved does not stay on screen
	NS.db.modules.relations = false
	f.dLabel:Choose(R:LabelIds()[1])
	T.eq(f.dLabel:Selected(), "auto", "the label refused: the saved one again")
	f.dFeelings[1]:Choose("trust")
	T.eq(f.dFeelings[1]:Selected(), "none", "and the feeling")
	NS.db.modules.relations = true
	-- a draft in the note is saved when the question opens, and the keys are the question's
	RelationsFrame:Refresh()
	f.dNote:SetFocus()
	f.dNote:SetText("una bozza")
	ButtonWithText("Rimuovi la persona"):Click()
	T.ok(not f.dNote:HasFocus() and R:Get("player", key).user.note == "una bozza", "the question takes the keyboard, the draft is saved")
	f.dialog.cancel:Click()
	f.dTags:SetFocus()
	f.dTags:SetText("gilda")
	f.dTraits.role:Click()
	T.ok(not f.dTags:HasFocus() and R:Get("player", key).user.tags[1] == "gilda" and f.dTraits.role:IsOpen(), "so does a menu")
	RelationsFrame:Close()
	T.ok(not f.dTraits.role:IsOpen(), "and it closes with its window")
end)

T.run("accesso dal diario", function()
	Fresh()
	local ids = {}
	for _, t in ipairs(JournalFrame.tabs) do ids[t.id] = true end
	T.ok(ids.relations and ids.people, "schede Relazioni e Persone incontrate nel diario")
	local key = Person("Aldric-Stormrage", { familiarity = 40, trust = 40, affection = 40 })
	R:Propose("Brenna-Stormrage", "group")
	JournalFrame:Open("relations")
	T.ok(#Texts(function(t) return t:find("Aldric-Stormrage", 1, true) end, "AzerothUnspokenJournal") >= 1, "la relazione è nella scheda")
	local tab
	for _, t in ipairs(JournalFrame.tabs) do if t.id == "relations" then tab = t end end
	local rows = tab.rows()
	T.eq(#rows, 1, "una riga")
	rows[1].actions[1].fn()
	T.ok(RelationsFrame:IsOpen() and RelationsFrame:CurrentView() == "detail", "il pulsante apre il dettaglio")
	RelationsFrame:Close()
	for _, t in ipairs(JournalFrame.tabs) do if t.id == "people" then tab = t end end
	rows = tab.rows()
	T.eq(#rows, 1, "una proposta")
	rows[1].actions[1].fn()
	T.ok(R:Get("player", "Brenna-Stormrage") ~= nil, "aggiungere dal diario è un'azione dell'utente")
	T.eq(#tab.rows(), 0, "la proposta sparisce")
	JournalFrame:Close()
	-- tutte le schede hanno un pulsante dentro la finestra
	JournalFrame:Open("memories")
	local tabsShown = 0
	for _, t in ipairs(JournalFrame.tabs) do
		local b = _G.AzerothUnspokenJournal.tabBar.buttons[t.id]
		if b and b:IsShown() and b.label:GetText() == NS:L(t.label) then tabsShown = tabsShown + 1 end
	end
	T.ok(tabsShown == #JournalFrame.tabs, "ogni scheda ha il suo pulsante")
	JournalFrame:Close()
end)

T.run("comandi /au relationships", function()
	Fresh()
	for _, name in ipairs({ "relationships", "rel" }) do
		RelationsFrame:Close()
		Cmd(name)
		T.ok(RelationsFrame:IsOpen(), "/au " .. name .. " apre la finestra")
	end
	for _, word in ipairs({ "relazioni", "relazione", "relations" }) do
		RelationsFrame:Close()
		T.ok(Cmd(word):find("/au relationships", 1, true) and not RelationsFrame:IsOpen(), "/au " .. word .. ": suggerisce relationships")
	end
	RelationsFrame:Close()
	T.ok(Cmd("relationships add Aldric-Stormrage"):find("aggiunto", 1, true) and R:Get("player", "Aldric-Stormrage"), "aggiungi")
	T.ok(Cmd("relationships add Aldric-Stormrage"):find("già in lista", 1, true), "già in lista")
	T.ok(Cmd("relationships set Aldric-Stormrage trust 55"):find("Aldric", 1, true), "imposta")
	T.eq(R:Get("player", "Aldric-Stormrage").user.axes.trust, 55, "fiducia 55")
	Cmd("relationships set Aldric-Stormrage affection 60")
	Cmd("relationships set Aldric loyalty 20")
	T.ok(R:Get("player", "Aldric-Stormrage").user.axes.affection == 60 and R:Get("player", "Aldric-Stormrage").user.axes.loyalty == 20, "alias EN e nome senza reame")
	T.ok(Cmd("relationships set Aldric boh 3"):find("uso:", 1, true), "asse sconosciuto: l'uso")
	T.ok(Cmd("relationships set Nessuno trust 3"):find("non trovato", 1, true), "persona sconosciuta")
	Cmd("relationships note Aldric Amico di vecchia data")
	T.eq(R:Get("player", "Aldric-Stormrage").user.note, "Amico di vecchia data", "nota")
	Cmd("relationships tags Aldric gilda, fiera")
	T.eq(#R:Get("player", "Aldric-Stormrage").user.tags, 2, "tag")
	Cmd("relationships label Aldric rivale rispettato")
	T.eq(R:Get("player", "Aldric-Stormrage").user.label, "rival", "etichetta per nome")
	T.ok(Cmd("relationships detail Aldric"):find("rivale rispettato", 1, true), "dettaglio con l'etichetta scelta")
	T.ok(Cmd("relationships list"):find("Aldric", 1, true), "lista")
	-- proposte
	R:Propose("Brenna-Stormrage", "group")
	T.ok(Cmd("relationships people"):find("Brenna-Stormrage", 1, true), "persone")
	T.ok(Cmd("relationships dismiss Brenna-Stormrage"):find("scartata", 1, true) and not R.candidates["Brenna-Stormrage"], "scarta")
	-- NPC per ID
	Talk(1234, "Pip")
	T.ok(Cmd("relationships detail npc:1234"):find("Pip", 1, true), "NPC per npcID")
	T.ok(Cmd("relationships detail Pip"):find("Pip", 1, true), "NPC per nome")
	T.ok(Cmd("relationships remove npc:1234"):find("ripeti", 1, true) and Npc(1234), "rimuovi chiede conferma (#369)")
	T.ok(Cmd("relationships remove npc:1234"):find("eliminata", 1, true) and not Npc(1234), "rimuovi")
	-- opzioni
	T.ok(Cmd("relationships auto on") ~= "" and NS.db.relations.autoRegisterPlayers, "auto on")
	Cmd("relationships auto off")
	T.eq(NS.db.relations.autoRegisterPlayers, false, "auto off")
	Cmd("relationships attraction on")
	T.eq(NS.db.relations.attraction, true, "attrazione on")
	Cmd("relationships attraction off")
	T.eq(NS.db.relations.attraction, false, "attraction off")
	-- esportazione: la finestra di esportazione del diario, con ripiego
	local text = R:ExportText()
	T.ok(text:find("Aldric-Stormrage", 1, true) and text:find("Amico di vecchia data", 1, true), "il testo contiene le note dell'utente")
	Cmd("relationships export")
	T.ok(JournalFrame:IsExportOpen(), "esporta: finestra copiabile")
	-- azzeramento con conferma
	T.ok(Cmd("relationships reset"):find("ripeti", 1, true) and R:Get("player", "Aldric-Stormrage"), "il primo reset chiede conferma")
	T.ok(Cmd("relationships reset"):find("azzerate", 1, true) and not R:Get("player", "Aldric-Stormrage"), "il secondo azzera")
	T.ok(Cmd("relationships boh"):find("uso:", 1, true), "comando sconosciuto: l'aiuto")
	T.ok(Cmd("help all"):find("/au relationships", 1, true), "l'aiuto generale cita /au relationships")
	NS.db.locale = "en"
	T.ok(Cmd("relationships boh"):find("usage:", 1, true), "aiuto in inglese")
	NS.db.locale = "it"
	T.ok(Cmd("debug"):find("Relationships:", 1, true), "/au debug stampa lo stato delle relazioni")
	T.ok(NS.Diagnostics.errors[1] == nil, "nessun errore dai comandi")
end)

T.run("testi dell'interfaccia: IT ed EN", function()
	local it, en = NS.languages.it.ui, NS.languages.en.ui
	local n = 0
	for k in pairs(it) do
		if k:find("^rel_") or k == "module_relations" or k == "opt_relations" or k == "mem_kind_relation" then
			n = n + 1
			T.ok(en[k] ~= nil, "EN ha " .. k)
		end
	end
	for k in pairs(en) do
		if k:find("^rel_") then T.ok(it[k] ~= nil, "IT ha " .. k) end
	end
	T.ok(n >= 60, "chiavi delle relazioni: " .. n)
end)

---------------------------------------------------------------------------
-- U1: layout of the window (#171, #172, #179, #180) and the edit boxes (#184)
---------------------------------------------------------------------------
-- the layout tests measure text as the client does (width and font aware, 6.3 units a character: see the mock), so the
-- intro that takes two lines in game takes two lines here; the tests after them go back to the 60-byte estimate
REALISTIC_TEXT = true

-- the width of a label in units, as the review estimates it: 6.3 per character, colour escapes left out
local function LabelUnits(text)
	local plain = tostring(text or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
	local _, chars = plain:gsub("[^\128-\191]", "")
	return chars * 6.3
end

-- where a widget anchored to the window sits, in window units (top = 0, down is negative); nil when it is anchored to
-- another region (laid out top-down after it) or has no text
local function Rect(w, frame)
	local p = w._s.points and w._s.points[#w._s.points]
	if not p or type(p[2]) ~= "number" then return nil end
	local point, x, y = p[1], p[2], p[3]
	local width, height = w:GetWidth(), w:GetHeight()
	if w.kind == "FontString" then
		local text = w:GetText()
		if text == "" then return nil end
		width = w._s.w or LabelUnits(text)
		local lines = 0
		for part in (text .. "\n"):gmatch("([^\n]*)\n") do lines = lines + math.max(1, math.ceil(LabelUnits(part) / width)) end
		height = lines * 14
	end
	local left = point:find("RIGHT") and (frame:GetWidth() + x - width) or x
	local top = point:find("BOTTOM") and (-frame:GetHeight() + y + height) or y
	return { l = left, r = left + width, t = top, b = top - height, w = w }
end

local function Describe(r)
	return ("%s '%s' [%d,%d %d,%d]"):format(r.w.kind, tostring(r.w:GetText()), r.l, r.t, r.r, r.b)
end

local function CheckLayout(where)
	local frame = _G[ROOT]
	T.eq(table.concat(LAYOUT(frame), "; "), "", where .. ": nothing outside, nothing over another, no words cut")
	T.ok(frame:GetHeight() <= 680, where .. ": at most 680 units tall")
end

T.run("U1 #171, UI-5: the list rows are the table's rows, which own their cells", function()
	Fresh()
	local zeno = Person("Zeno-Stormrage", { familiarity = 30, trust = 40, affection = 40 })
	Person("Aldo-Stormrage", { familiarity = 10 })
	RelationsFrame:Open("list")
	local cells = VISIBLE(ROOT, function(w) return w.kind == "FontString" and w:GetText() == zeno end)
	T.eq(#cells, 1, "the name is in one cell")
	local row = cells[1]:GetParent()
	T.ok(row.kind == "Button" and row:IsShown(), "the cell belongs to its row button, drawn with it and not under it")
	T.ok(row:GetParent() == _G[ROOT].listTable.list, "and the row belongs to the table's list, under the window's header")
	T.eq(#row.cells, 6, "the six cells of the row")
	local n = 0
	for _, c in ipairs(row.children) do if c.kind == "FontString" and c:GetText() ~= "" then n = n + 1 end end
	T.eq(n, 6, "all six have their text")
	T.eq(row:GetText(), "", "the row has no label of its own")
	T.ok(row.scripts.OnEnter ~= nil, "a tooltip shows the whole row")
	row.scripts.OnEnter(row)
	T.ok(NS.Widgets.TipText():find(zeno, 1, true) ~= nil, "the tooltip has the name")
	row.scripts.OnLeave(row)
	-- the numbers are in the mono font, in accent-text (UI-5)
	local last, count = row.cells[5], row.cells[6]
	T.ok(last._s.fontObj == NS.Theme.Font("Mono") and count._s.fontObj == NS.Theme.Font("Mono"), "dates and counts are mono")
	row:Click()
	T.eq(RelationsFrame:CurrentView(), "detail", "a click opens the person")
	T.eq(#Texts(function(t) return t:find(zeno, 1, true) == 1 end), 1, "the right one")
	-- the empty state still shows its message
	R:Reset("all")
	RelationsFrame:Open("list")
	T.eq(#Texts(function(t) return t:find(NS:L("rel_empty"), 1, true) ~= nil end), 1, "the empty list says so")
	RelationsFrame:Close()
end)

T.run("U1 #172 #179 #180: every view fits 680 units, nothing overlaps, labels fit, in Italian and English", function()
	for _, lang in ipairs({ "it", "en" }) do
		Fresh()
		NS.db.locale = lang
		R:SetSetting("attraction", true)   -- seven axes: the tallest detail
		local key = Person("Aldric-Stormrage", { trust = 55, affection = 45, familiarity = 50 })
		P.zone = "Stranglethorn Vale"
		for _, kind in ipairs({ "group", "trade", "duel", "invite", "emote", "group_combat" }) do
			R:Observe(key, kind)
			ADVANCE(120)
		end
		R:SetFeelings("player", key, { "resentment", "gratitude" })
		Talk(1234, "Pip")
		for i = 1, 14 do Person(("Person%02d-Stormrage"):format(i), { trust = i }) end
		R:Propose("Brenna-Stormrage", "group"); R:Propose("Kesh-Stormrage", "trp3")
		RelationsFrame:Open("list")
		CheckLayout(lang .. " list")
		RelationsFrame:Open("people")
		CheckLayout(lang .. " people")
		RelationsFrame:Open("options")
		CheckLayout(lang .. " options")
		-- the shared list waiting for its confirmation: the warning is under its switch, over the notes
		local share = Option("sharePlayers").switch
		share:Click()
		T.ok(R:ShareArmed() and not share:IsOn(), lang .. ": the shared list waits for a second click, the switch is off")
		T.eq(share.word:GetText(), NS:L("consent_off_reading"), lang .. ": and its words say what it waits for")
		local frame = _G[ROOT]
		T.ok(frame.warning:IsShown() and frame.warning:GetText():find(NS:L("consent_share_text"):sub(1, 30), 1, true) ~= nil, lang .. ": the warning is on screen")
		CheckLayout(lang .. " options, share armed")
		share:Click()
		T.ok(not R:Sharing(), lang .. ": a second click right away does not pass")
		ADVANCE(NS.Consent.MIN_DELAY + 0.5)
		T.eq(share.word:GetText(), NS:L("consent_off_ready"), lang .. ": then they ask for the second click")
		CheckLayout(lang .. " options, share to confirm")
		share:Click()
		T.ok(R:Sharing() and share:IsOn(), lang .. ": on")
		T.ok(not frame.warning:IsShown(), lang .. ": the warning goes away")
		RelationsFrame:Open({ kind = "player", key = key })
		T.ok(frame.dScope:IsShown() and frame.dScope:GetText() == NS:L("rel_scope_btn_character"), lang .. ": whose choices count is there")
		CheckLayout(lang .. " player detail")
		frame.page:SetOffset(9999)
		CheckLayout(lang .. " player detail, its end")
		RelationsFrame:Open({ kind = "npc", key = 1234 })
		CheckLayout(lang .. " NPC detail")
		R:StopSharing()
		RelationsFrame:Close()
	end
	NS.db.locale = "it"
end)

-- #182: the views lie under the tabs and the tabs under the intro, measured with GetStringHeight(): an intro of more
-- lines pushes everything down, instead of running into the tabs; a list is shorter, a page scrolls
T.run("U1 #182: a longer intro pushes the tabs and the views down", function()
	Fresh()
	NS.db.locale = "en"
	local key = Person("Aldric-Stormrage", { trust = 55, affection = 45, familiarity = 50 })
	Person("Zeno-Stormrage", { familiarity = 30 })
	RelationsFrame:Open("list")
	local frame = _G[ROOT]
	local function Order(view)
		T.ok(frame.tabBar:GetTop() <= frame.intro:GetBottom(), view .. ": the tabs are under the intro")
		T.ok(frame.views[view]:GetTop() <= frame.tabBar:GetBottom(), view .. ": the view is under the tabs")
		CheckLayout(view)
	end
	Order("list")
	local top = frame.views.list:GetTop()
	local saved = NS.languages.en.ui.rel_intro
	NS.languages.en.ui.rel_intro = saved .. " " .. saved
	for _, view in ipairs({ "list", "people", "options" }) do
		RelationsFrame:Open(view)
		Order(view)
	end
	T.ok(frame.views.list:GetTop() < top, "a longer intro moved them down")
	RelationsFrame:Open({ kind = "player", key = key })
	Order("detail")
	NS.languages.en.ui.rel_intro = saved
	RelationsFrame:Open("list")
	T.eq(frame.views.list:GetTop(), top, "and back")
	RelationsFrame:Close()
	NS.db.locale = "it"
end)

T.run("U1 #180: the longest values fit the menus of the detail, in Italian and English", function()
	Fresh()
	local key = Person("Zeno-Stormrage", { familiarity = 30 })
	for _, lang in ipairs({ "it", "en" }) do
		NS.db.locale = lang
		RelationsFrame:Open({ kind = "player", key = key })
		local frame = _G[ROOT]
		local bad = {}
		local menus = { frame.dLabel, frame.dFeelings[1], frame.dFeelings[2] }
		for _, sel in pairs(frame.dTraits) do table.insert(menus, sel) end
		for _, sel in ipairs(menus) do
			for _, c in ipairs(sel.choices) do
				if LabelUnits(c.text) + 12 + 32 > sel:GetWidth() then table.insert(bad, ("'%s' in %d"):format(c.text, sel:GetWidth())) end
			end
		end
		T.eq(table.concat(bad, "; "), "", lang .. ": every value fits its field")
	end
	NS.db.locale = "it"
	RelationsFrame:Close()
end)

REALISTIC_TEXT = false

T.run("U1 #184: the boxes save when they lose focus, to the person they were opened for", function()
	Fresh()
	local zeno = Person("Zeno-Stormrage", { familiarity = 30 })
	local aldo = Person("Aldo-Stormrage", { familiarity = 10 })
	local function Focus(box, text)
		box:SetFocus()
		box:SetText(text)
	end
	local function Lose(box) box:ClearFocus() end
	RelationsFrame:Open({ kind = "player", key = zeno })
	local rf = _G[ROOT]
	local search, custom, note, tags = rf.search, rf.dCustom, rf.dNote, rf.dTags
	-- a draft survives a redraw and goes to its person when another one is opened (the journal's "...")
	Focus(note, "Draft for Zeno")
	R:SetAxis("player", zeno, "trust", 20)
	T.eq(note:GetText(), "Draft for Zeno", "a redraw keeps the draft")
	RelationsFrame:Open({ kind = "player", key = aldo })
	T.eq(R:Get("player", zeno).user.note, "Draft for Zeno", "the draft is saved to Zeno")
	T.eq(R:Get("player", aldo).user.note, nil, "never to Aldo")
	T.ok(not note:HasFocus(), "the box lets go of the keyboard")
	T.eq(note:GetText(), "", "and shows Aldo's note")
	-- a click on another box (focus lost)
	Focus(tags, "guild, fair")
	Lose(tags)
	T.eq(table.concat(R:Get("player", aldo).user.tags or {}, "|"), "guild|fair", "focus lost: the tags are saved")
	-- Enter saves and lets go
	Focus(custom, "brother in arms")
	custom.scripts.OnEnterPressed(custom)
	T.eq(R:Get("player", aldo).user.label, "brother in arms", "Enter saves the label")
	T.ok(not custom:HasFocus(), "and lets go")
	-- Esc puts the saved text back
	Focus(custom, "something else")
	custom.scripts.OnEscapePressed(custom)
	T.eq(R:Get("player", aldo).user.label, "brother in arms", "Esc saves nothing")
	T.eq(custom:GetText(), "brother in arms", "and shows the saved text")
	-- an untouched box writes nothing: leaving the empty label box does not clear a label chosen from the list
	R:SetLabel("player", aldo, R:LabelIds()[1])
	local chosen = R:Get("player", aldo).user.label
	T.ok(chosen ~= nil and R.labelById[chosen] ~= nil, "a label from the list")
	T.eq(custom:GetText(), "", "the box is empty")
	Focus(custom, "")
	Lose(custom)
	T.eq(R:Get("player", aldo).user.label, chosen, "leaving the empty box keeps the chosen label")
	-- Back and Close keep the draft
	Focus(note, "Back draft")
	ButtonWithText(NS:L("rel_back")):Click()
	T.eq(RelationsFrame:CurrentView(), "list", "back to the list")
	T.eq(R:Get("player", aldo).user.note, "Back draft", "Back saves the note")
	RelationsFrame:Open({ kind = "player", key = aldo })
	Focus(note, "Close draft")
	RelationsFrame:Close()
	T.eq(R:Get("player", aldo).user.note, "Close draft", "Close saves the note")
	-- a draft for a person removed meanwhile goes nowhere
	RelationsFrame:Open({ kind = "player", key = zeno })
	Focus(note, "Lost draft")
	R:Remove("player", zeno)
	RelationsFrame:Open({ kind = "player", key = aldo })
	T.eq(R:Get("player", aldo).user.note, "Close draft", "the other person is untouched")
	-- the search box lets go of the keyboard on Enter and on a change of view
	RelationsFrame:Open("list")
	search:SetFocus()
	search.scripts.OnEnterPressed(search)
	T.ok(not search:HasFocus(), "Enter in the search box gives the keyboard back to the game")
	search:SetFocus()
	RelationsFrame:Open("people")
	T.ok(not search:HasFocus(), "and so does a change of view")
	RelationsFrame:Close()
end)

T.run("#37: tratti e ruolo dell'interlocutore dal dettaglio, consenso TRP3 nelle impostazioni", function()
	Fresh()
	local I = NS.Interlocutor
	local zeno = Person("Zeno-Stormrage", { familiarity = 30 })
	RelationsFrame:Open()
	T.ok(RelationsFrame:SelectSubject("player", zeno), "dettaglio")
	T.eq(#Texts(function(t) return t:find("Come lo vedi", 1, true) end), 1, "titolo della sezione")
	local sees = _G[ROOT].dTraits
	for _, trait in ipairs({ "role", "temperament", "morality", "goals", "speech" }) do
		T.ok(sees[trait] ~= nil and _G[ROOT].dTraitTitles[trait]:GetText() == NS.Traits.Name(trait), "un menu per " .. trait)
	end
	T.eq(sees.role:GetText(), "non so", "all'inizio: non so")
	T.ok(sees.role:Choose("innkeeper"), "un ruolo")
	T.eq(R:Get("player", zeno).user.role, "innkeeper", "scritto")
	T.eq(R:Get("player", zeno).user.roleSource, "user", "scelto dall'utente")
	T.eq(sees.role:GetText(), "Locandiere", "il campo mostra il valore")
	for _, role in ipairs(I.ROLES) do T.ok(sees.role:Choose(role), "il ruolo " .. role .. " è nel menu") end
	sees.role:Choose("unknown")
	T.eq(R:Get("player", zeno).user.role, nil, "poi torna a non so")
	local first = NS.Traits.defs.temperament.values[1]
	sees.temperament:Choose(first)
	T.eq(R:Get("player", zeno).user.traits.temperament, first, "temperamento")
	T.eq(NS.Interlocutor:GetUserTrait("player", zeno, "temperament"), first, "GetUserTrait")
	-- il valore scelto arriva nel profilo dell'interlocutore (fonte 1)
	P.target = nil
	sees.temperament:Choose("unknown")
	T.eq(R:Get("player", zeno).user.traits, nil, "tornato a non so: nessun tratto salvato")
	-- dato scritto da una versione più nuova: non si cambia
	R.readOnly = true
	T.eq(I:SetTrait("player", zeno, "speech", NS.Traits.defs.speech.values[1]), false, "in sola lettura non si scrive")
	R.readOnly = false
	T.eq(I:SetTrait("player", "Nessuno-Stormrage", "speech", NS.Traits.defs.speech.values[1]), false, "persona non in lista")
	T.eq(I:SetTrait("player", zeno, "inesistente", "x"), false, "tratto sconosciuto")
	RelationsFrame:Close()

	-- consenso a leggere il Total RP 3 degli altri: spento di base, nelle impostazioni e con il comando
	T.eq(NS.db.interlocutor.trp3Others, false, "spento di base")
	for _, w in ipairs(FindWidgets(function(w) return w.name == NS.name and w.scripts.OnShow end)) do w.scripts.OnShow() end
	-- #187: the control next to its label, under Privacy
	T.eq(NS.SettingsFrame:Row("opt_trp3_others").label:GetText(), "Total RP 3 degli altri", "the label of the row")
	local row = NS.SettingsFrame:Row("opt_trp3_others").switch
	T.ok(row ~= nil, "la riga è nel pannello delle impostazioni")
	T.ok(row.word:GetText():find(NS:L("off"), 1, true), "mostra lo stato: spento")
	SENT = {}
	row:Click()
	T.eq(NS.db.interlocutor.trp3Others, false, "il primo clic chiede soltanto (#178)")
	T.ok(T.sentContains("Total RP 3"), "e mostra l'avviso")
	row:Click()
	T.eq(NS.db.interlocutor.trp3Others, false, "un doppio clic non lo accende")
	ADVANCE(NS.Consent.MIN_DELAY + 0.5)
	row:Click()
	T.eq(NS.db.interlocutor.trp3Others, true, "il secondo clic, dopo una pausa, accende il consenso")
	T.ok(T.sentContains("letti"), "e lo dice")
	row:Click()
	T.eq(NS.db.interlocutor.trp3Others, false, "spegnerlo è un clic solo")
	SlashCmdList.AZEROTHUNSPOKEN("who trp3 on")
	T.eq(NS.db.interlocutor.trp3Others, false, "il comando chiede soltanto")
	ADVANCE(NS.Consent.MIN_DELAY + 0.5)
	SlashCmdList.AZEROTHUNSPOKEN("who trp3 on")
	T.eq(NS.db.interlocutor.trp3Others, true, "il comando resta valido e coerente")
	T.eq(I:SetTRP3Consent(false), false, "SetTRP3Consent")
	T.eq(NS.db.interlocutor.trp3Others, false, "spento")
end)

-- #52: contatori del giorno passati e tetto degli NPC applicati ai dati caricati
T.run("dati caricati: i contatori dei giorni passati non restano, il tetto degli NPC vale", function()
	Fresh()
	local d = R:Data()
	local today = R.Day(time())   -- M-17 (#487): the character's local day
	d.npcs[1] = { first = 1, last = 2, count = 1, familiarity = 10, today = { day = today - 3, n = { talk = 2 }, gain = { talk = { trust = 1 } } } }
	d.npcs[2] = { first = 1, last = 2, count = 1, familiarity = 10, today = { day = today, n = { talk = 2 }, gain = { talk = { trust = 1 } } } }
	R:Sanitize()
	T.eq(R:Get("npc", 1).today, nil, "il giorno passato non resta")
	T.ok(R:Get("npc", 2).today ~= nil and R:Get("npc", 2).today.n.talk == 2, "quello di oggi sì")
	Fresh()
	d = R:Data()
	for i = 1, R.MAX_NPCS + 300 do
		d.npcs[i] = { first = 1, last = 2 + i, count = 1, familiarity = i % 50 }
	end
	d.npcs[1] = { first = 1, last = 2, count = 1, familiarity = 0, note = "da non perdere" }
	R:Sanitize()
	d = R:Data()
	T.ok(Count(d.npcs) <= R.COMPACT_NPCS, "NPC caricati al tetto: " .. Count(d.npcs))
	T.ok(d.npcs[1] and d.npcs[1].note, "gli NPC con una nota dell'utente restano")
	Fresh()
end)

-- #50: i dati di una versione interna più nuova non si portano alla versione 1 e non si perdono campi
T.run("relazioni di una versione più nuova: sola lettura, dati intatti", function()
	Fresh()
	NS.cdb.relationships = { version = 14, npcs = { [1234] = { first = 1, last = 2, count = 3, name = "Grik", mood = "futuro" } },
		players = { ["Ale-Reame"] = { seen = { first = 1, last = 2, count = 1 }, nickname = "futuro" } } }
	NS.Diagnostics.errors = {}
	R.readOnly = false
	local dropped = R:Sanitize()
	T.eq(dropped, 0, "niente scartato")
	T.eq(R.readOnly, true, "sola lettura")
	T.eq(NS.cdb.relationships.version, 14, "la versione resta la 14")
	T.eq(NS.cdb.relationships.npcs[1234].mood, "futuro", "campo sconosciuto di un NPC conservato")
	T.eq(NS.cdb.relationships.players["Ale-Reame"].nickname, "futuro", "campo sconosciuto di un giocatore conservato")
	local logged = false
	for _, e in pairs(NS.Diagnostics.errors) do if e.module == "relations" and e.message:find("sola lettura", 1, true) then logged = true end end
	T.ok(logged, "l'errore è in diagnostica")
	T.ok(not R:Enabled() and not R:Writable(), "il modulo è spento")
	T.eq(R:RecordNPC(1234, "Grik", "ambient"), nil, "RecordNPC non scrive")
	T.eq(NS.cdb.relationships.npcs[1234].count, 3, "il record non è cambiato")
	-- una versione uguale o più vecchia si ripulisce come prima
	NS.cdb.relationships = { version = 2, npcs = { [5] = { first = 1, last = 2, count = 1, mood = "x" } }, players = {} }
	R.readOnly = false
	R:Sanitize()
	T.eq(R.readOnly, false, "versione 2: scrivibile")
	T.eq(NS.cdb.relationships.npcs[5].mood, nil, "e ripulita")
	Fresh()
end)

-- #45: il testo libero dell'utente (etichette del diario) non arriva mai a una voce pubblica
T.run("etichetta personale: mai in chat pubblica", function()
	Fresh()
	-- nessuna frase di base con {relation} è di una voce pubblica, in nessuna lingua
	local nInner = 0
	for id, p in Engine:Rules() do
		for _, list in pairs(p.text) do
			for _, v in ipairs(list) do
				v = Engine.VariantView(v)
				if v.t and v.t:find("{relation}", 1, true) then
					if p.speaker == "inner" then nInner = nInner + 1 end
					T.ok(not Engine.PUBLIC_SPEAKERS[p.speaker], id .. ": {relation} in una voce pubblica (" .. tostring(p.speaker) .. ")")
				end
			end
		end
	end
	T.ok(nInner > 0, "le frasi con {relation} sono nelle voci private")
	T.eq(Engine.byId["rel.npc.rival"].speaker, "inner", "rel.npc.rival è un pensiero sul diario")
	-- un NPC rivale per gli assi, con l'etichetta personale dell'utente
	local rec = { first = time(), last = time(), count = 5, name = "Grik", familiarity = 30, trust = 0, respect = 60 }
	R:Data().npcs[4242] = rec
	R:SetLabel("npc", 4242, "quel ladro di Grik")
	local info = R:Resolve("npc", rec)
	T.eq(info.label, "rival", "per gli assi è un rivale"); T.ok(info.text:find("ladro", 1, true), "ma il nome è quello scritto a mano")
	local ctx = NS:BuildContext({ relationSubject = { kind = "npc", id = 4242 } })
	T.eq(ctx.relationCustom, true, "il contesto sa che il nome è un testo dell'utente")
	-- una frase pubblica con {relation} (di un pacchetto esterno, non validato) non si compone con un testo dell'utente
	local pub = { id = "t45.say", speaker = "character", form = "say", pack = "t45",
		text = { it = { { t = "Sul diario: «{relation}».", ok = true, pack = "t45" } } } }
	T.eq(Engine:RenderPhrase(pub, "it", ctx), nil, "voce pubblica: non si compone")
	T.eq(#Engine.UsableVariants(pub.text.it, ctx, "narrator"), 0, "nemmeno nelle emote narrative")
	local priv = { id = "t45.in", speaker = "inner", form = "say", pack = "t45",
		text = { it = { { t = "Sul diario: «{relation}».", ok = true, pack = "t45" } } } }
	T.ok(Engine:RenderPhrase(priv, "it", ctx):find("ladro", 1, true), "voce privata: si compone")
	-- con un'etichetta degli assi (non personale) la frase pubblica resta componibile
	R:SetLabel("npc", 4242, nil)
	local ctx2 = NS:BuildContext({ relationSubject = { kind = "npc", id = 4242 } })
	T.ok(not ctx2.relationCustom and #Engine.UsableVariants(pub.text.it, ctx2, "character") == 1, "un nome degli assi non è un testo dell'utente")
	-- modalità automatica in istanza: né /say né /e né proposte pubbliche con il testo dell'utente
	R:SetLabel("npc", 4242, "quel ladro di Grik")
	NS.db.modules.publicChat = true
	NS.Gateway:SetMode("AUTO_ONLY_IF_ALLOWED", { confirmAuto = true })
	NS.db.chat.channel = "auto"
	P.instance, P.instanceType = true, "party"
	local leaks = 0
	for _ = 1, 50 do
		SENT = {}
		ADVANCE(30)
		NS.cdb.memory = { uses = {}, last = {}, recent = {}, lastTone = {}, variant = {} }
		NS.Gateway:Discard()
		NS.Gateway:Narrate("relation_npc", NS:BuildContext({ relationSubject = { kind = "npc", id = 4242 } }), { auto = true })
		for _, s in ipairs(SENT) do
			if type(s) == "string" and s:sub(1, 6) ~= "PRINT:" and s:find("ladro", 1, true) then leaks = leaks + 1 end
		end
		local pend = NS.Gateway.pending
		if pend and (pend.text or ""):find("ladro", 1, true) and pend.channel ~= "PRIVATE" then leaks = leaks + 1 end
	end
	T.eq(leaks, 0, "nessuna uscita pubblica contiene l'etichetta dell'utente")
	P.instance, P.instanceType = false, nil
	NS.Gateway:SetMode("PREVIEW")
	NS.Gateway:Discard()
end)

T.run("saluti, congedi e duelli rispettano il rapporto (#105)", function()
	Fresh()
	math.randomseed(105)
	local function Warm(p) return p.tags and p.tags.warm and not p.tags.ironic end
	local function Pool(event, ctx)
		local out = {}
		for _, lang in ipairs({ "it", "en" }) do
			for _, p in ipairs(Engine:Eligible(Engine:EventRules(event), lang, ctx, nil, time())) do out[p.id] = p end
		end
		return out
	end
	local function Seen(event, extra, n)
		local ids = {}
		for _ = 1, n or 150 do
			NS.cdb.memory = { uses = {}, last = {}, recent = {}, lastTone = {}, variant = {} }
			local rec = Engine:PickEntry(event, NS:BuildContext(extra), "say") or Engine:PickEntry(event, NS:BuildContext(extra), "emote")
			if rec then ids[rec.id] = true end
		end
		return ids
	end
	local cases = {
		{ "enemy", { familiarity = 60, trust = -20, affection = -90 } },
		{ "wary", { familiarity = 60, trust = -50, affection = 0 } },
		{ "disliked", { familiarity = 60, trust = 0, affection = -40 } },
		{ "feared", { familiarity = 60, trust = 0, affection = 0, fear = 80 } },
	}
	for _, c in ipairs(cases) do
		local key = Person("Kaelen-Stormrage", c[2])
		P.target = { name = "Kaelen", realm = "Stormrage", player = true, guid = "Player-1-0000BBBB" }
		T.eq(NS:BuildContext().relation, c[1], "la relazione è " .. c[1])
		for _, ev in ipairs({ "greet", "farewell" }) do
			for id, p in pairs(Pool(ev, NS:BuildContext())) do
				T.ok(not Warm(p), ("%s: nessuna frase calda per %s (%s)"):format(ev, c[1], id))
			end
			for id in pairs(Seen(ev)) do
				T.ok(not Warm(Engine.byId[id]), ("%s: mai %s per %s"):format(ev, id, c[1]))
			end
		end
		Fresh()
	end
	-- un fidato: i saluti caldi restano possibili
	Person("Kaelen-Stormrage", { familiarity = 80, trust = 60, affection = 50 })
	P.target = { name = "Kaelen", realm = "Stormrage", player = true, guid = "Player-1-0000BBBB" }
	T.eq(NS:BuildContext().relation, "friend", "un amico fidato")
	local pool = Pool("greet", NS:BuildContext())
	T.ok(pool["greet.03"] and pool["greet.08"] and pool["rel.greet.player"], "a un amico le frasi calde restano")
	T.ok(Seen("greet")["rel.greet.friend"], "e il saluto dell'amico esce")
	Fresh()
	-- duello: dipende dal rapporto
	local function Duel(axes)
		Fresh()
		if axes then Person("Brenna-TestRealm", axes) end
		FIRE("DUEL_REQUESTED", "Brenna-TestRealm")
		local q
		for _, c in ipairs(Director.queue) do if c.event == "other_action" then q = c end end
		T.ok(q ~= nil, "il duello è un candidato")
		local ids = {}
		for id in pairs(Pool("other_action", NS:BuildContext(q.extra))) do ids[id] = true end
		return ids
	end
	local d = Duel({ familiarity = 60, trust = -20, affection = -90 })
	T.ok(d["ctx.act.duel.enemy"] and not d["ctx.act.duel"] and not d["ctx.act.duel.friend"] and not d["ctx.act.duel.inner"], "duello con un nemico")
	d = Duel({ familiarity = 60, trust = -50 })
	T.ok(d["ctx.act.duel.wary"] and not d["ctx.act.duel"] and not d["ctx.act.duel.enemy"], "duello con un diffidente")
	d = Duel({ familiarity = 40, trust = 0, respect = 70 })
	T.ok(d["ctx.act.duel.rival"] and not d["ctx.act.duel"] and not d["ctx.act.duel.friend"], "duello con un rivale")
	d = Duel({ familiarity = 80, trust = 60, affection = 50 })
	T.ok(d["ctx.act.duel.friend"] and not d["ctx.act.duel"] and not d["ctx.act.duel.enemy"] and not d["ctx.act.invite"], "duello con un amico")
	d = Duel(nil)
	T.ok(d["ctx.act.duel"] and not d["ctx.act.duel.enemy"] and not d["ctx.act.duel.friend"], "duello con uno sconosciuto")
end)

T.run("validatore: una frase calda deve escludere i rapporti negativi (#105)", function()
	NS:RegisterPack({ id = "t_warm", languages = { "itIT" }, registry = {
		["t.warm.bad"] = { event = "greet", speaker = "character", styles = { "everyday" }, tags = { "warm" } },
		["t.warm.bad.bye"] = { event = "farewell", speaker = "character", styles = { "everyday" }, tags = { "warm" }, conditions = { hasTarget = true } },
		["t.warm.bad.act"] = { event = "other_action", speaker = "character", styles = { "everyday" }, tags = { "warm" }, conditions = { other = { actions = "invite" } } },
		["t.warm.partial"] = { event = "greet", speaker = "character", styles = { "everyday" }, tags = { "warm" }, conditions = { ["not"] = { relation = { "enemy", "wary" } } } },
		["t.warm.ok.not"] = { event = "greet", speaker = "character", styles = { "everyday" }, tags = { "warm" }, conditions = { ["not"] = { relation = { "enemy", "wary", "disliked", "feared" } } } },
		["t.warm.ok.rel"] = { event = "greet", speaker = "character", styles = { "everyday" }, tags = { "warm" }, conditions = { relation = { "friend", "comrade" } } },
		["t.warm.ok.tags"] = { event = "greet", speaker = "character", styles = { "everyday" }, tags = { "warm", "rel.not:relation:enemy", "rel.not:relation:wary", "rel.not:relation:disliked", "rel.not:relation:feared" } },
		["t.warm.ok.ironic"] = { event = "greet", speaker = "character", styles = { "ironic" }, tags = { "warm", "ironic" } },
		["t.warm.ok.event"] = { event = "battle", speaker = "character", styles = { "everyday" }, tags = { "warm" } } },
		texts = { itIT = { ["t.warm.bad"] = { "Vecchi amici!" }, ["t.warm.bad.bye"] = { "Torna presto." }, ["t.warm.bad.act"] = { "Volentieri." },
			["t.warm.partial"] = { "Che gioia." }, ["t.warm.ok.not"] = { "Che gioia rivederti." }, ["t.warm.ok.rel"] = { "Amico mio." },
			["t.warm.ok.tags"] = { "Bentornato." }, ["t.warm.ok.ironic"] = { "Oh, che gioia." }, ["t.warm.ok.event"] = { "Forza!" } } } })
	local r = NS.Validator:Run({ packs = { "t_warm" } })
	local flagged = {}
	for _, p in ipairs(r.errors) do if p.code == "warmWithoutRelation" then flagged[p.id] = true end end
	T.ok(flagged["t.warm.bad"] and flagged["t.warm.bad.bye"] and flagged["t.warm.bad.act"] and flagged["t.warm.partial"], "le frasi calde senza esclusione sono segnalate")
	T.ok(not flagged["t.warm.ok.not"] and not flagged["t.warm.ok.rel"] and not flagged["t.warm.ok.tags"]
		and not flagged["t.warm.ok.ironic"] and not flagged["t.warm.ok.event"], "le altre no")
	-- i dati distribuiti rispettano la regola
	local all = NS.Validator:Run()
	for _, p in ipairs(all.errors) do T.ok(p.code ~= "warmWithoutRelation" or tostring(p.id):find("^t%.warm%."), "dati distribuiti: " .. tostring(p.id)) end
end)

T.run("nessun errore intercettato", function()
	local errs = {}
	for _, e in pairs(NS.Diagnostics.errors) do table.insert(errs, tostring(e.id) .. ": " .. tostring(e.message)) end
	T.ok(#errs == 0, "errori: " .. table.concat(errs, "; "))
end)

---------------------------------------------------------------------------
-- FX-6: relationships, NPCs and companion
---------------------------------------------------------------------------
T.run("FX-6 B-14 (#347): pruning never removes an NPC whose traits or role the user chose", function()
	Fresh()
	local d = R:Data()
	for i = 1, R.MAX_NPCS + 50 do d.npcs[i] = { first = 1, last = 2 + i, count = 1, familiarity = 1 } end
	d.npcs[1] = { first = 1, last = 1, count = 1, familiarity = 0, traits = { temperament = "gruff" } }
	d.npcs[2] = { first = 1, last = 1, count = 1, familiarity = 0, role = "innkeeper", roleSource = "user" }
	d.npcs[3] = { first = 1, last = 1, count = 1, familiarity = 0, role = "merchant", roleSource = "auto" }
	T.ok(R:CompactNPCs() > 0, "pruned")
	T.ok(d.npcs[1] ~= nil, "chosen traits: kept")
	T.ok(d.npcs[2] ~= nil, "a role the user chose: kept")
	T.eq(d.npcs[3], nil, "a role an interaction showed: not protected")
	Fresh()
end)

T.run("FX-6 M-12 (#482): the NPCs are counted and listed by town for the session, not counted at every meeting", function()
	Fresh()
	local d = R:Data()
	for i = 1, R.MAX_NPCS do d.npcs[i] = { first = 1, last = 2 + i, count = 1, familiarity = 1 } end
	T.eq(R:CompactNPCs(), 0, "at the cap: nothing to prune (and the count is taken)")
	-- a new record goes through R:NewNpc: counted without a new count, pruned once over the cap
	R:NewNpc(R.MAX_NPCS + 1, { first = 1, last = 1, count = 1, familiarity = 0, town = "Goldshire" })
	T.ok(R:CompactNPCs(true) > 0, "over the cap with the session's count: pruned")
	T.ok(Count(d.npcs) <= R.COMPACT_NPCS, "back under the cap: " .. Count(d.npcs))
	-- the town index: only the town's NPCs; one moved or removed is dropped from it
	Fresh()
	d = R:Data()
	d.npcs[10] = { first = 1, last = 1, count = 1, town = "Goldshire" }
	d.npcs[11] = { first = 1, last = 1, count = 1, town = "Goldshire" }
	d.npcs[12] = { first = 1, last = 1, count = 1, town = "Razor Hill" }
	R:Sanitize()
	local function Of(name)
		local ids = {}
		for id in R:NpcsOfTown(name) do table.insert(ids, id) end
		table.sort(ids)
		return table.concat(ids, ",")
	end
	T.eq(Of("Goldshire"), "10,11", "the town's NPCs")
	T.eq(select(2, R:Esteem("Goldshire")), 2, "the esteem counts them")
	R:Data().npcs[11].town = "Razor Hill"
	R:IndexTown(11, R:Data().npcs[11])
	T.eq(Of("Goldshire"), "10", "moved away: dropped")
	T.eq(Of("Razor Hill"), "11,12", "and listed in the new town")
	T.ok(R:Remove("npc", 10), "removed")
	T.eq(Of("Goldshire"), "", "removed: dropped")
	-- when the kept records alone pass the cap, the next attempts wait for COMPACT_SLACK more
	Fresh()
	d = R:Data()
	for i = 1, R.MAX_NPCS + 5 do d.npcs[i] = { first = 1, last = 2, count = 1, note = "kept" } end
	T.eq(R:CompactNPCs(), 0, "all kept: nothing pruned")
	R:NewNpc(R.MAX_NPCS + 6, { first = 1, last = 1, count = 1 })
	T.eq(R:CompactNPCs(true), 0, "within the slack: no new attempt")
	Fresh()
end)

T.run("FX-6 B-51 (#421): a clock far ahead cannot wipe familiarity in one step", function()
	Fresh()
	Talk(1235)
	local rec = Npc(1235)
	rec.familiarity, rec.last, rec.decayDay = 60, time(), nil
	LEAP(365 * DAY)
	R:Decay(rec, time())
	local cfg = R.config.decay
	T.ok(Near(rec.familiarity, 60 - cfg.maxStepDays * cfg.perDay, 0.6), "at most maxStepDays applied (" .. rec.familiarity .. ")")
	T.ok(rec.familiarity > cfg.floor, "not at the floor")
	T.eq(cfg.maxStepDays, 30, "the limit is data")
end)

T.run("FX-6 B-52 (#422): a failed read of the own realm is not kept", function()
	Fresh()
	R.ForgetOwnRealm()
	P.realm = ""
	T.eq(R.PlayerKey("Bob"), "Bob", "no realm yet: the name alone")
	P.realm = nil
	T.eq(R.PlayerKey("Bob"), "Bob-TestRealm", "the next key asks again and gets it")
	P.realm = "Other"
	T.eq(R.PlayerKey("Bob"), "Bob-TestRealm", "a good read is kept for the session")
	P.realm = nil
	R.ForgetOwnRealm()
end)

T.run("FX-6 M-17 (#487): the day of the daily caps is the local day", function()
	local now = time()
	local t = os.date("*t", now)
	t.hour, t.min, t.sec = 0, 0, 0
	local midnight = os.time(t)
	T.eq(R.Day(midnight) - R.Day(midnight - 1), 1, "a new day at local midnight")
	T.eq(R.Day(midnight + 3600), R.Day(midnight + 23 * 3600), "the same local day from 1 to 23")
end)

T.run("FX-6 B-18 (#355): an interaction never downgrades an NPC's role", function()
	Fresh()
	local I = NS.Interlocutor
	T.eq(I.StrongerRole("innkeeper", "merchant"), "innkeeper", "innkeeper over merchant")
	T.eq(I.StrongerRole("merchant", "trainer"), "trainer", "trainer over merchant")
	T.eq(I.StrongerRole(nil, "questgiver"), "questgiver", "a first role")
	I.roles[5001] = nil
	Talk(5001, "Hostess", "CONFIRM_BINDER")
	ADVANCE(2)
	local rec = Npc(5001)
	T.ok(rec ~= nil, "met")
	Talk(5001, "Hostess", "MERCHANT_SHOW")
	ADVANCE(2)
	T.eq(I.roles[5001], "innkeeper", "still an innkeeper this session")
	T.eq(rec.role, "innkeeper", "and saved so")
	T.eq(R:Temper(5001, rec).role, "innkeeper", "the temperament reads the innkeeper")
	rec.role, rec.roleSource = "guard", "user"
	Talk(5001, "Hostess", "TRAINER_SHOW")
	ADVANCE(2)
	T.eq(rec.role, "guard", "a role the user chose stays")
end)

T.run("FX-8 (#417): namesakes from different realms are never picked at random", function()
	Fresh()
	NS.db.locale = "en"
	local a = Person("Mira-Draenor")
	local b = Person("Mira-Azshara")
	local own = Person("Tamsin-Stormrage")
	-- the short name matches both: the command asks for the full name and changes nothing
	local out = Cmd("relationships note Mira hello")
	T.ok(out:find("Mira-Azshara", 1, true) and out:find("Mira-Draenor", 1, true), "it lists both: " .. out)
	T.ok(out:find("Name-Realm", 1, true), "and asks for the full name")
	T.eq(R:Get("player", a).user.note, nil, "no note on the first")
	T.eq(R:Get("player", b).user.note, nil, "none on the second")
	out = Cmd("relationships remove Mira")
	T.ok(out:find("Name-Realm", 1, true), "remove asks too")
	T.ok(R:IsListed(a) and R:IsListed(b), "nobody removed")
	for _ = 1, 3 do
		Cmd("relationships tags Mira x")
		Cmd("relationships detail Mira")
	end
	T.eq(R:Get("player", a).user.tags, nil, "tags the same")
	-- the full name works, and a unique short name still does
	Cmd("relationships note Mira-Draenor hello")
	T.eq(R:Get("player", a).user.note, "hello", "the full name reaches the right one")
	T.eq(R:Get("player", b).user.note, nil, "and not the other")
	Cmd("relationships note Tamsin a note")
	T.eq(R:Get("player", own).user.note, "a note", "a unique name still resolves")
	-- one namesake on a foreign realm, found by the short name
	NS.cdb.relationships.players["Rook-Draenor"] = { source = "user", user = {}, seen = { first = 1, last = 0, count = 0, kinds = {}, facts = {} } }
	Cmd("relationships note Rook fine")
	T.eq(R:Get("player", "Rook-Draenor").user.note, "fine", "a single foreign match is accepted")
	T.eq(#NS.Diagnostics.errors, 0, "no Lua error")
end)
