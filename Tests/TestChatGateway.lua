-- Test di Integration/ChatGateway.lua: modalità, modifica, canali, flood e "nessun invio senza azione del giocatore"
local NS = ...
local Gateway, Narrator = NS.Gateway, NS.Narrator

local function Reset()
	SENT = {}
	HW = false
	CHAT_LOCKDOWN = false
	P.instance, P.group, P.guild, P.raid = false, false, false, false
	NS.db.modules.publicChat = true
	NS.db.chat.mode, NS.db.chat.channel = "PRIVATE", "auto"
	NS.db.chat.floodSeconds, NS.db.chat.maxPerMinute, NS.db.chat.autoMaxPerMinute = 4, 6, 2
	NS.db.chat.pendingSeconds = 25
	NS.db.output.autoPublicSay = false
	Gateway.sendLog = {}
	Gateway.inPlayerAction = false
	-- #185: out of combat, the default "In combat" setting, nothing held, no fallback from a blocked automatic send
	P.combat = false
	NS.db.pacing.inCombat = "hold"
	Gateway.combatHeld = { lines = {} }
	Gateway.autoFallback = nil
	NS.Consent:Reset()
	Gateway:Discard()
	ADVANCE(100)
end

-- AUTO con il secondo consenso già dato (come dopo la conferma esplicita)
local function Auto()
	Gateway:SetMode("AUTO_ONLY_IF_ALLOWED", { confirmAuto = true })
end

local function Rec(form, speaker, text)
	return {
		text = text or "Per l'onore dei miei avi.", form = form, event = "battle",
		speaker = speaker or (form == "emote" and "narrator" or "character"),
	}
end
local CTX = { player = "Garrosh" }

local function Public()
	local out = {}
	for _, s in ipairs(SENT) do
		if not s:find("^PRINT:") then table.insert(out, s) end
	end
	return out
end

local function Press()   -- il tasto o il pulsante "pronuncia": un gesto del giocatore
	HW = true
	AzerothUnspoken_Speak()
	HW = false
end

T.run("predefiniti e modalità", function()
	Reset()
	T.eq(Gateway:GetMode(), "PRIVATE", "predefinita")
	T.eq(Gateway:EffectiveMode(), "PRIVATE", "effettiva")
	T.eq(#Gateway.MODES, 4, "quattro modalità")
	T.eq(Gateway:ParseMode("confirm"), "CONFIRM_TO_SEND", "parola inglese")
	T.eq(Gateway:ParseMode("conferma"), nil, "una parola italiana non è un comando")
	T.eq(Gateway:ParseMode("Preview"), "PREVIEW", "alias inglese")
	T.eq(Gateway:ParseMode("AUTO_ONLY_IF_ALLOWED"), "AUTO_ONLY_IF_ALLOWED", "nome completo")
	T.eq(Gateway:ParseMode("boh"), nil, "sconosciuta")
	T.ok(not Gateway:SetMode("boh") and Gateway:GetMode() == "PRIVATE", "modalità sconosciuta ignorata")
	-- #8: scegliere AUTO non accende da solo il secondo consenso
	T.ok(Gateway:SetMode("auto") and Gateway:GetMode() == "AUTO_ONLY_IF_ALLOWED", "AUTO si imposta")
	T.ok(not NS.db.output.autoPublicSay, "ma senza consenso: autoPublicSay resta spento")
	T.ok(Gateway:SetMode("auto", { confirmAuto = true }) and NS.db.output.autoPublicSay, "con confirmAuto lo accende")
	T.ok(Gateway:SetMode("preview", { confirmAuto = true }) and not NS.db.output.autoPublicSay,
		"confirmAuto vale solo per AUTO: le altre modalità lo spengono")
	Gateway:SetMode("PRIVATE")
	Gateway:SetMode("auto", { confirmAuto = true })
	T.ok(Gateway:SetMode("PRIVATE") and Gateway:GetMode() == "PRIVATE", "da AUTO si torna a PRIVATE")
	T.ok(not NS.db.output.autoPublicSay, "e il consenso si spegne")
	NS.db.modules.publicChat = false
	NS.db.chat.mode = "CONFIRM_TO_SEND"
	T.eq(Gateway:EffectiveMode(), "PRIVATE", "modulo publicChat spento = privato")
	NS.db.modules.publicChat = true
end)

T.run("PRIVATE: solo narratore, nessuna proposta, nessun invio", function()
	Reset()
	local n = #Narrator.history
	T.ok(Gateway:Propose(Rec("say"), CTX, { auto = true }), "frase presentata")
	T.ok(Gateway:Propose(Rec("emote"), CTX, { auto = true }), "emote presentata")
	T.eq(#Narrator.history, math.min(n + 2, NS.db.ui.narrator.historySize), "nella cronologia del narratore")
	T.eq(Gateway:GetPending(), nil, "nessuna proposta")
	T.eq(#Public(), 0, "nulla in chat")
	T.eq(#SENT, 0, "nemmeno in locale: sta nel narratore")
	T.ok(Narrator:GetFrame():IsShown(), "il riquadro è visibile")
	Press()   -- senza proposte: improvvisa, resta privato
	T.eq(#Public(), 0, "il tasto in modalità privata non invia")
	T.eq(Gateway:GetPending(), nil, "nemmeno una proposta")
end)

T.run("PREVIEW: il tasto apre l'editor, si invia da lì", function()
	Reset()
	Gateway:SetMode("PREVIEW")
	Gateway:Propose(Rec("say"), CTX, { auto = true })
	local p = Gateway:GetPending()
	T.ok(p ~= nil, "la frase del personaggio diventa una proposta")
	T.eq(p.channel, "SAY", "canale predefinito del parlato")
	T.eq(p.display, "«Per l'onore dei miei avi.»", "testo mostrato")
	T.eq(#Public(), 0, "ancora nulla in chat")
	Press()
	T.eq(#Public(), 0, "il primo gesto apre l'editor, non invia")
	T.ok(Narrator:GetFrame().editor:IsShown(), "editor aperto")
	T.eq(Narrator:GetFrame().editor:GetText(), "Per l'onore dei miei avi.", "con il testo proposto")
	-- il giocatore modifica e preme Invio
	HW = true
	Narrator:GetFrame().editor:TypeEnter("Che il vento ci sia amico.")
	HW = false
	T.eq(SENT[#SENT], "SAY: Che il vento ci sia amico.", "inviato il testo modificato")
	T.eq(Gateway:GetPending(), nil, "proposta chiusa")
	T.ok(not Narrator:GetFrame().editor:IsShown(), "editor chiuso")
end)

T.run("CONFIRM_TO_SEND: un gesto invia la proposta", function()
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("say"), CTX, { auto = true })
	T.ok(Gateway:GetPending() ~= nil, "proposta pronta")
	T.eq(#Public(), 0, "senza gesto non parte")
	Press()
	T.eq(SENT[#SENT], "SAY: Per l'onore dei miei avi.", "inviata col tasto")
	T.eq(Gateway:GetPending(), nil, "non resta in attesa")
	-- l'emote parte come emote e senza il nome (lo aggiunge il gioco)
	ADVANCE(10)
	Gateway:Propose(Rec("emote", nil, "alza lo sguardo verso le nuvole"), CTX, { auto = true })
	T.eq(Gateway:GetPending().channel, "EMOTE", "il narratore usa /e")
	T.eq(Gateway:GetPending().display, "Garrosh alza lo sguardo verso le nuvole", "nel narratore compare il nome")
	Press()
	T.eq(SENT[#SENT], "EMOTE: alza lo sguardo verso le nuvole", "emote inviata senza nome")
end)

T.run("il pulsante del narratore invia, scarta e cambia canale", function()
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("say"), CTX, { auto = true })
	local f = Narrator:GetFrame()
	T.ok(f.bar:IsShown(), "barra della proposta visibile")
	f.discardBtn:Click()
	T.eq(Gateway:GetPending(), nil, "Scarta")
	T.ok(not f.bar:IsShown(), "barra nascosta")
	Gateway:Propose(Rec("say"), CTX, { auto = true })
	f.channelBtn:Click()
	T.eq(#f.channelBtn.choices, 2, "gruppo e gilda non disponibili")
	T.ok(f.channelBtn:Choose("EMOTE"), "dal menu")
	T.eq(Gateway:GetPending().channel, "EMOTE", "il canale cambia")
	P.group = true
	f.channelBtn:Click()   -- il menu chiede di nuovo, quando si apre, quali canali ci sono
	T.ok(f.channelBtn:Choose("PARTY"), "anche /p")
	T.eq(Gateway:GetPending().channel, "PARTY", "con un gruppo compare /p")
	HW = true
	f.sendBtn:Click()
	HW = false
	T.eq(SENT[#SENT], "PARTY: Per l'onore dei miei avi.", "inviata nel canale scelto")
end)

T.run("nessun invio senza azione del giocatore", function()
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("say"), CTX, { auto = true })
	-- un timer o un altro addon chiama l'invio fuori da una azione: rifiutato, il client non viene nemmeno interpellato
	local ok, why = Gateway:SendPending()
	T.ok(not ok and why == "needs_action", "SendPending fuori da PlayerAction")
	T.eq(#Public(), 0, "nulla inviato")
	T.ok(Gateway:GetPending() ~= nil, "la proposta resta in attesa")
	ok, why = Gateway:Send("ciao", "SAY")
	T.ok(not ok and why == "needs_action", "Send(SAY) rifiutato")
	ok, why = Gateway:Send("ciao", "PARTY")
	T.ok(not ok and why == "needs_action", "Send(PARTY) rifiutato")
	ok, why = Gateway:Send("ciao", "YELL")
	T.ok(not ok and why == "needs_action", "Send(YELL) rifiutato")
	T.eq(#Public(), 0, "ancora nulla in chat")
	T.eq(#NS.Diagnostics.errors, 0, "il client non ha mai rifiutato nulla: non abbiamo provato")

	-- in istanza il client permette /say e /yell, ma non i canali di gruppo
	P.instance = true
	ok = Gateway:Send("in istanza", "SAY")
	T.ok(ok and SENT[#SENT] == "SAY: in istanza", "istanza: /say senza gesto")
	ok, why = Gateway:Send("gruppo", "PARTY")
	T.ok(not ok and why == "needs_action", "istanza: il gruppo resta protetto")

	-- il giocatore preme: il gesto è una azione e il canale parte
	P.instance = false
	ADVANCE(10)
	Press()
	T.eq(SENT[#SENT], "SAY: Per l'onore dei miei avi.", "col gesto parte")
	T.ok(not Gateway.inPlayerAction, "l'ambito dell'azione si chiude")
end)

T.run("nessun aggiramento: tutte le modalità, forme e voci, senza gesto", function()
	for _, mode in ipairs(Gateway.MODES) do
		for _, form in ipairs({ "say", "emote" }) do
			for _, speaker in ipairs({ "narrator", "inner", "character", "npc" }) do
				for _, auto in ipairs({ true, false }) do
					Reset()
					Auto()
					Gateway:SetMode(mode, { confirmAuto = true })
					Gateway:Propose(Rec(form, speaker), CTX, { auto = auto })
					for _, s in ipairs(Public()) do
						T.ok(s:find("^EMOTE:"), mode .. "/" .. form .. "/" .. speaker .. ": fuori istanza solo emote, trovato " .. s)
					end
					-- l'emote automatica esiste soltanto in AUTO_ONLY_IF_ALLOWED
					if mode ~= "AUTO_ONLY_IF_ALLOWED" then
						T.eq(#Public(), 0, mode .. ": nulla senza gesto")
					end
				end
			end
		end
	end
	T.eq(#NS.Diagnostics.errors, 0, "il client non ha mai dovuto rifiutare un invio")
end)

T.run("AUTO_ONLY_IF_ALLOWED: automatico solo dove il client lo permette", function()
	Reset()
	Auto()
	-- emote: parte da sola, anche fuori dalle istanze
	Gateway:Propose(Rec("emote", nil, "stringe l'elsa"), CTX, { auto = true })
	T.eq(SENT[#SENT], "EMOTE: stringe l'elsa", "emote automatica")
	T.eq(Gateway:GetPending(), nil, "nessuna proposta residua")
	T.ok(Narrator.current.sentTo == "EMOTE", "il narratore indica dove è stata inviata")
	-- parlato nel mondo aperto: resta una proposta
	ADVANCE(10)
	Gateway:Propose(Rec("say"), CTX, { auto = true })
	T.eq(#Public(), 1, "il /say nel mondo aperto non parte")
	T.eq(Gateway:GetPending().channel, "SAY", "è una proposta")
	-- nelle istanze parte
	ADVANCE(10)
	P.instance = true
	Gateway:Propose(Rec("say", nil, "avanti!"), CTX, { auto = true })
	T.eq(SENT[#SENT], "SAY: avanti!", "/say automatico in istanza")
	-- senza il secondo consenso, anche l'emote diventa una proposta
	ADVANCE(10)
	NS.db.output.autoPublicSay = false
	local before = #Public()
	Gateway:Propose(Rec("say", nil, "ancora"), CTX, { auto = true })
	T.eq(#Public(), before, "senza autoPublicSay nulla parte da solo")
	T.ok(Gateway:GetPending() ~= nil, "resta una proposta")
	-- una richiesta del giocatore (non automatica) è sempre una proposta
	NS.db.output.autoPublicSay = true
	ADVANCE(10)
	Gateway:Discard()
	before = #Public()
	Gateway:Propose(Rec("emote", nil, "sorride"), CTX, { auto = false })
	T.eq(#Public(), before, "frase richiesta a mano: proposta, non invio")
	T.ok(Gateway:GetPending() ~= nil, "in attesa")
end)

T.run("voci interiore e NPC: mai in chat", function()
	for _, mode in ipairs({ "PREVIEW", "CONFIRM_TO_SEND", "AUTO_ONLY_IF_ALLOWED" }) do
		for _, speaker in ipairs({ "inner", "npc" }) do
			Reset()
			Gateway:SetMode(mode)
			P.instance = true
			Gateway:Propose(Rec("say", speaker), CTX, { auto = true })
			T.eq(Gateway:GetPending(), nil, mode .. "/" .. speaker .. ": nessuna proposta")
			T.eq(#Public(), 0, mode .. "/" .. speaker .. ": nulla in chat")
		end
	end
	Reset()
	local before = #Narrator.history
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("say", "inner"), CTX, {})
	T.ok(Narrator.current.speaker == "inner", "la voce interiore compare nel narratore")
end)

T.run("privateOnly: il test del wizard non propone nulla", function()
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("say"), CTX, { privateOnly = true })
	T.eq(Gateway:GetPending(), nil, "nessuna proposta")
	Gateway:Narrate("muse", NS:BuildContext(), { privateOnly = true })
	T.eq(Gateway:GetPending(), nil, "Narrate privato")
end)

T.run("canali: disponibilità e scelta predefinita", function()
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	NS.db.chat.channel = "PARTY"
	-- #478: a default channel that is not available (no group) does not make every proposal fail: it is automatic
	Gateway:Propose(Rec("say"), CTX, {})
	T.eq(Gateway:GetPending().channel, "SAY", "gruppo assente: la proposta nasce sul canale automatico (#478)")
	Gateway:Discard()
	Gateway:Propose(Rec("emote", "narrator"), CTX, {})
	T.eq(Gateway:GetPending().channel, "EMOTE", "e un'emote su /e")
	Gateway:Discard()
	NS.db.chat.channel = "GUILD"
	Gateway:Propose(Rec("say"), CTX, {})
	T.eq(Gateway:GetPending().channel, "SAY", "gilda assente: lo stesso")
	Gateway:Discard()
	NS.db.chat.channel = "PARTY"
	P.group = true
	Gateway:Propose(Rec("say"), CTX, {})
	T.eq(Gateway:GetPending().channel, "PARTY", "con il gruppo il canale scelto vale per le nuove proposte")
	-- the group goes away after the proposal was born: it does not leave, and the proposal stays
	P.group = false
	ADVANCE(10)
	Press()
	T.eq(#Public(), 0, "gruppo scomparso: non parte")
	T.eq(Gateway.lastRefusal, "channel_unavailable", "motivo")
	T.ok(Gateway:GetPending() ~= nil, "la proposta resta")
	P.group = true
	ADVANCE(10)
	Press()
	T.eq(SENT[#SENT], "PARTY: Per l'onore dei miei avi.", "con il gruppo parte")

	Reset()
	NS.db.chat.channel = "GUILD"
	T.ok(not Gateway:ChannelAvailable("GUILD"), "gilda assente")
	P.guild = true
	T.ok(Gateway:ChannelAvailable("GUILD"), "gilda presente")
	T.ok(not Gateway:ChannelAvailable("RAID"), "incursione assente")
	T.ok(not Gateway:ChannelAvailable("INSTANCE_CHAT"), "chat istanza assente")
	T.ok(not Gateway:ChannelAvailable("WHISPER"), "canale sconosciuto")
	T.ok(not Gateway:CycleChannel(), "senza proposta non cambia nulla")
end)

T.run("protezione dal flood", function()
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("say", nil, "uno"), CTX, {})
	Press()
	T.eq(SENT[#SENT], "SAY: uno", "primo invio")
	Gateway:Propose(Rec("say", nil, "due"), CTX, {})
	Press()
	T.eq(Gateway.lastRefusal, "flood", "troppo vicino al primo")
	T.eq(#Public(), 1, "il secondo non parte")
	T.ok(Gateway:GetPending() ~= nil, "resta in attesa")
	ADVANCE(5)
	Press()
	T.eq(SENT[#SENT], "SAY: due", "dopo la pausa parte")

	-- limite al minuto
	Reset()
	NS.db.chat.floodSeconds, NS.db.chat.maxPerMinute = 1, 3
	Gateway:SetMode("CONFIRM_TO_SEND")
	for i = 1, 4 do
		Gateway:Propose(Rec("say", nil, "n" .. i), CTX, {})
		Press()
		ADVANCE(2)
	end
	T.eq(#Public(), 3, "al massimo tre invii al minuto")
	ADVANCE(60)
	Gateway:Propose(Rec("say", nil, "n5"), CTX, {})
	Press()
	T.eq(#Public(), 4, "passato il minuto si riparte")

	-- limite degli invii automatici: il terzo diventa una proposta
	Reset()
	NS.db.chat.autoMaxPerMinute = 2
	Auto()
	for i = 1, 3 do
		Gateway:Propose(Rec("emote", nil, "gesto" .. i), CTX, { auto = true })
		ADVANCE(5)
	end
	T.eq(#Public(), 2, "solo due emote automatiche al minuto")
	T.ok(Gateway:GetPending() ~= nil and Gateway:GetPending().channel == "EMOTE", "la terza è una proposta")
end)

-- #55: il client non solleva un errore per un invio protetto senza gesto: lo blocca in silenzio e manda
-- ADDON_ACTION_FORBIDDEN. L'addon deve accorgersene: niente "inviato", proposta in attesa, rifiuto in diagnostica.
T.run("invio bloccato in silenzio dal client (ADDON_ACTION_FORBIDDEN)", function()
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway.blockedTotal = 0
	local total = Gateway.sentTotal or 0
	local before = #NS.Diagnostics.errors
	-- 1) l'evento arriva dentro la chiamata
	Gateway:Propose(Rec("say"), CTX, {})
	HW = false   -- il Gateway crede a un'azione del giocatore, il client no
	local ok, why
	Gateway:PlayerAction(function() ok, why = Gateway:SendPending() end)
	T.ok(not ok and why == "blocked", "SendPending: bloccato")
	T.eq(Gateway.lastRefusal, "blocked", "last refusal = blocked")
	T.eq(#Public(), 0, "nulla è uscito in chat")
	T.ok(Gateway:GetPending() ~= nil, "la proposta resta in attesa")
	T.eq(Gateway.sentTotal or 0, total, "non conta come inviata")
	T.eq(Gateway.blockedTotal, 1, "un blocco contato")
	T.eq(#NS.Diagnostics.errors, before, "e non è un errore Lua")
	T.ok(T.sentContains("bloccato"), "il giocatore lo vede")
	T.eq(Gateway:Status().blocked, 1, "in /au debug")
	-- 2) l'evento arriva dopo il ritorno della chiamata: sembrava un invio riuscito
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway.blockedTotal = 0
	total = Gateway.sentTotal or 0
	BLOCK_EVENT_LATE = true
	Gateway:Propose(Rec("say"), CTX, {})
	Gateway:PlayerAction(function() ok, why = Gateway:SendPending() end)
	T.ok(ok, "SendPending sembra riuscito")
	T.ok(Gateway:GetPending() == nil and (Gateway.sentTotal or 0) == total + 1, "per un attimo: scartata e contata")
	ADVANCE(1)
	BLOCK_EVENT_LATE = false
	T.eq(Gateway.lastRefusal, "blocked", "poi l'evento: last refusal = blocked")
	T.ok(Gateway:GetPending() ~= nil and Gateway:GetPending().channel == "SAY", "la proposta torna in attesa")
	T.eq(Gateway.sentTotal or 0, total, "il conteggio torna com'era")
	T.eq(#Gateway.sendLog, 0, "e il registro del flood")
	T.eq(#Public(), 0, "nulla è uscito")
	-- si può riprovare, con un gesto vero
	HW = true
	local sent
	Gateway:PlayerAction(function() sent = Gateway:SendPending() end)
	HW = false
	T.ok(sent and #Public() == 1, "con un gesto vero parte")
	-- 3) invio automatico bloccato (guasto simulato del controllo del Gateway): diventa una proposta
	Reset()
	Auto()
	NS.db.output.autoPublicSay = true
	local saved = Gateway.CanSendWithoutAction
	Gateway.CanSendWithoutAction = function() return true end
	Gateway.blockedTotal = 0
	total = Gateway.sentTotal or 0
	Gateway:Propose(Rec("say"), CTX, { auto = true })
	Gateway.CanSendWithoutAction = saved
	T.eq(#Public(), 0, "automatico: nulla in chat")
	T.ok(Gateway:GetPending() ~= nil, "automatico: resta una proposta")
	T.eq(Gateway.sentTotal or 0, total, "automatico: non contato")
	T.eq(Gateway.blockedTotal, 1, "automatico: blocco contato")
	-- 4) eventi che non ci riguardano
	Reset()
	Gateway.blockedTotal = 0
	Gateway.lastRefusal = nil
	FIRE("ADDON_ACTION_FORBIDDEN", "AltroAddon", "SendChatMessage")
	FIRE("ADDON_ACTION_FORBIDDEN", "AzerothUnspoken", "CastSpellByName")
	FIRE("ADDON_ACTION_BLOCKED", "AltroAddon", "UseAction")
	T.eq(Gateway.blockedTotal, 0, "un altro addon, o un'altra funzione: ignorati")
	T.eq(Gateway.lastRefusal, nil, "nessun rifiuto")
	-- un nostro blocco senza un invio recente (arrivato tardi) si segnala comunque
	FIRE("ADDON_ACTION_FORBIDDEN", "AzerothUnspoken", "SendChatMessage")
	T.eq(Gateway.blockedTotal, 1, "un nostro blocco isolato si conta")
	T.eq(Gateway.lastRefusal, "blocked", "e si segnala")
	-- se il client manda entrambi gli eventi per lo stesso invio, si conta una volta sola
	ADVANCE(5)
	FIRE("ADDON_ACTION_FORBIDDEN", "AzerothUnspoken", "SendChatMessage")
	FIRE("ADDON_ACTION_BLOCKED", "AzerothUnspoken", "SendChatMessage")
	T.eq(Gateway.blockedTotal, 2, "due eventi dello stesso invio: un solo blocco")
	Reset()
end)

T.run("blocco della chat, errori del client, testo vuoto e lunghezza", function()
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("say"), CTX, {})
	CHAT_LOCKDOWN = true
	Press()
	T.eq(Gateway.lastRefusal, "lockdown", "blocco della chat")
	T.eq(#Public(), 0, "non parte")
	T.ok(Gateway:GetPending() ~= nil, "resta in attesa")
	CHAT_LOCKDOWN = false

	-- il client dà un errore Lua vero: intercettato, proposta conservata
	local before = #NS.Diagnostics.errors
	SEND_RAISES = true
	Gateway:PlayerAction(function() Gateway:SendPending() end)
	SEND_RAISES = false
	T.eq(Gateway.lastRefusal, "error", "errore del client")
	T.eq(#NS.Diagnostics.errors, before + 1, "registrato in diagnostica")
	T.ok(Gateway:GetPending() ~= nil, "la proposta si può riprovare")

	T.ok(not Gateway:SetPendingText("   "), "testo vuoto rifiutato")
	local ok, why = Gateway:Send("   ", "EMOTE")
	T.ok(not ok and why == "empty", "invio vuoto")

	-- 255 byte, senza spezzare i caratteri UTF-8
	Reset()
	P.instance = true
	local long = string.rep("è", 200)
	T.ok(Gateway:Send(long, "SAY"), "testo lungo")
	local sent = SENT[#SENT]:gsub("^SAY: ", "")
	T.ok(#sent <= 255, "al massimo 255 byte: " .. #sent)
	local cut = sent:gsub("%.%.%.$", "")
	T.ok(not cut:find("[\128-\191]$") or cut:find("\195[\128-\191]$"), "nessun carattere spezzato")
	T.ok(#cut % 2 == 0, "numero pari di byte: ogni 'è' è intera")
end)

T.run("scadenza e sostituzione della proposta", function()
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("say", nil, "prima"), CTX, {})
	Gateway:Propose(Rec("say", nil, "seconda"), CTX, {})
	T.eq(Gateway:GetPending().text, "seconda", "la nuova sostituisce la vecchia")
	ADVANCE(26)
	T.eq(Gateway:GetPending(), nil, "scade dopo pendingSeconds")
	-- senza proposte il tasto improvvisa: una proposta nuova (se la frase è pubblica) e mai un invio
	local improvised
	for _ = 1, 30 do
		Press()
		improvised = Gateway:GetPending()
		if improvised then break end
		ADVANCE(5)
	end
	T.eq(#Public(), 0, "il tasto senza proposte non invia")
	T.ok(improvised ~= nil, "improvvisa una proposta nuova")
end)

T.run("Narrate, Trigger e modifica del testo", function()
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	P.combat = false
	local shown = false
	for _ = 1, 8 do
		if NS:Trigger("greet") then shown = true end
		if Gateway:GetPending() then break end
	end
	T.ok(shown, "Trigger produce una frase")
	T.eq(#Public(), 0, "e non scrive in chat")
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	local p
	for _ = 1, 30 do
		Gateway:Narrate("greet", NS:BuildContext(), { form = "say" })
		p = Gateway:GetPending()
		if p then break end
	end
	T.ok(p and p.speaker == "character", "form say -> voce del personaggio")
	T.ok(Gateway:SetPendingText("Salute a te, viandante."), "modifica del testo")
	T.eq(Gateway:GetPending().display, "«Salute a te, viandante.»", "il testo mostrato segue la modifica")
	Press()
	T.eq(SENT[#SENT], "SAY: Salute a te, viandante.", "si invia il testo modificato")
end)

T.run("voce delle frasi: regola dello schema v2 e ripiego del formato vecchio", function()
	-- schema v2: la voce è nella regola. Le emote sono del narratore, il pensiero (inner) non è mai un'emote,
	-- il resto è la voce pubblica del personaggio
	local counts = { say = 0, emote = 0, inner = 0 }
	for _, p in NS.Engine:Rules() do
		T.ok(NS.Engine.SPEAKERS[p.speaker], p.id .. ": speaker valido")
		if p.form == "emote" then
			T.eq(p.speaker, "narrator", p.id .. ": emote = narratore")
			counts.emote = counts.emote + 1
		elseif p.speaker == "inner" then
			counts.inner = counts.inner + 1
		elseif p.speaker == "npc" then
			T.eq(p.form, "say", p.id .. ": la voce NPC è parlata (resta privata)")
		elseif p.speaker == "narrator" and p.chainable then
			-- #99: the parts of a narrator monologue after the first are whole sentences (say), never said alone in chat
			T.eq(p.form, "say", p.id .. ": parte di un monologo del narratore")
		elseif p.speaker == "narrator" and NS.Validator.READ_ONLY_EVENTS[p.events[1]] then
			-- ADR 0061 (R3): a scene of the romance popup is prose read in its window, never offered to chat
			T.eq(p.form, "say", p.id .. ": scena del popup del romanticismo")
		else
			T.eq(p.speaker, "character", p.id .. ": say = voce del personaggio")
			counts.say = counts.say + 1
		end
	end
	T.ok(counts.say > 100 and counts.emote > 10 and counts.inner > 50,
		("tutte le voci presenti: %d parlate, %d narrative, %d pensieri"):format(counts.say, counts.emote, counts.inner))
	-- formato vecchio: uno speaker esplicito del pacchetto si rispetta, uno sbagliato torna al provvisorio
	NS:RegisterPack({ id = "t_speaker", phrases = {
		{ id = "t.inner", event = "t_ev", speaker = "inner", it = "Chissà." },
		{ id = "t.bad", event = "t_ev", speaker = "dio", it = "Boh." },
		{ id = "t.emote", event = "t_ev", form = "emote", it = "sospira" },
	} })
	T.eq(NS.Engine.byId["t.inner"].speaker, "inner", "speaker esplicito")
	T.eq(NS.Engine.byId["t.bad"].speaker, "character", "speaker sconosciuto -> provvisorio")
	T.eq(NS.Engine.byId["t.emote"].speaker, "narrator", "emote -> narratore")
	NS.db.locale = "it"
	local rec = NS.Engine:PickEntry("t_ev", NS:BuildContext(), "emote")
	T.ok(rec and rec.speaker == "narrator", "PickEntry in forma emote: narratore, anche per il parlato incorniciato")
end)

---------------------------------------------------------------------------
-- Regressioni di Q2 (issue #5, #8, #14, #19)
---------------------------------------------------------------------------
T.run("#5: il testo parte corretto per il canale (forma × canale)", function()
	-- (forma, canale) -> testo che parte; il nome ce l'ha già il gioco solo per /e
	local EMOTE_TEXT, SAY_TEXT = "lancia la lenza e resta immobile.", "Per l'onore dei miei avi."
	local expected = {
		{ "emote", "EMOTE", "lancia la lenza e resta immobile." },
		{ "emote", "SAY", "Garrosh lancia la lenza e resta immobile." },
		{ "emote", "YELL", "Garrosh lancia la lenza e resta immobile." },
		{ "emote", "PARTY", "Garrosh lancia la lenza e resta immobile." },
		{ "emote", "RAID", "Garrosh lancia la lenza e resta immobile." },
		{ "emote", "GUILD", "Garrosh lancia la lenza e resta immobile." },
		{ "emote", "INSTANCE_CHAT", "Garrosh lancia la lenza e resta immobile." },
		{ "say", "SAY", "Per l'onore dei miei avi." },
		{ "say", "YELL", "Per l'onore dei miei avi." },
		{ "say", "PARTY", "Per l'onore dei miei avi." },
		{ "say", "RAID", "Per l'onore dei miei avi." },
		{ "say", "GUILD", "Per l'onore dei miei avi." },
		{ "say", "INSTANCE_CHAT", "Per l'onore dei miei avi." },
		{ "say", "EMOTE", "dice: «Per l'onore dei miei avi.»" },
	}
	NS.db.locale = "it"
	for _, e in ipairs(expected) do
		local form, channel, want = e[1], e[2], e[3]
		T.eq(Gateway:TextFor(form, form == "emote" and EMOTE_TEXT or SAY_TEXT, channel, "Garrosh"), want,
			form .. " in " .. channel)
	end
	-- in inglese il verbo è localizzato
	NS.db.locale = "en"
	T.eq(Gateway:TextFor("say", "For honor.", "EMOTE", "Garrosh"), 'says, "For honor."', "verbo in inglese")
	NS.db.locale = "it"
	-- senza il nome nel contesto si ripiega su quello del personaggio
	T.eq(Gateway:TextFor("emote", "sospira.", "SAY"), "Garrosh sospira.", "nome dal personaggio")

	-- end to end con il canale fisso: ciò che parte è ciò che il giocatore vede nel narratore
	for _, mode in ipairs({ "CONFIRM_TO_SEND", "PREVIEW" }) do
		for _, fixed in ipairs({ "SAY", "EMOTE", "YELL" }) do
			for _, form in ipairs({ "say", "emote" }) do
				Reset()
				P.group = true
				Gateway:SetMode(mode)
				NS.db.chat.channel = fixed
				local text = form == "emote" and EMOTE_TEXT or SAY_TEXT
				Gateway:Propose(Rec(form, nil, text), CTX, {})
				local p = Gateway:GetPending()
				T.ok(p ~= nil and p.channel == fixed, mode .. "/" .. fixed .. "/" .. form .. ": proposta nel canale fisso")
				local want = Gateway:TextFor(form, text, fixed, "Garrosh")
				local shown = p.display
				if fixed == "EMOTE" then T.eq(shown, "Garrosh " .. want, "anteprima come in chat") end
				if mode == "PREVIEW" then Press() end
				if mode == "PREVIEW" and Narrator:GetFrame().editor:IsShown() then
					HW = true
					Narrator:GetFrame().editor:TypeEnter(text)
					HW = false
				else
					Press()
				end
				local sent = SENT[#SENT]
				T.eq(sent, fixed .. ": " .. want, mode .. "/" .. fixed .. "/" .. form .. ": testo inviato")
				if form == "emote" and fixed ~= "EMOTE" then
					T.ok(sent:find("^" .. fixed .. ": Garrosh "), "l'emote fuori da /e ha il soggetto")
				end
				if form == "say" and fixed == "EMOTE" then
					T.ok(sent:find("«", 1, true) ~= nil, "il parlato in /e è racchiuso tra virgolette")
				end
			end
		end
	end
	P.group = false

	-- cambiando canale dal pulsante il narratore mostra ciò che partirà
	Reset()
	P.group = true
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("say", nil, SAY_TEXT), CTX, {})
	T.eq(Gateway:GetPending().display, "«" .. SAY_TEXT .. "»", "in /s: tra virgolette, come prima")
	Gateway:CycleChannel()   -- /e
	T.eq(Gateway:GetPending().channel, "EMOTE", "canale")
	T.eq(Gateway:GetPending().display, "Garrosh dice: «" .. SAY_TEXT .. "»", "in /e: come apparirà in chat")
	Gateway:CycleChannel()   -- /p
	T.eq(Gateway:GetPending().display, "«" .. SAY_TEXT .. "»", "di nuovo in un canale parlato")
	P.group = false

	-- l'emote automatica con canale fisso /e e frase parlata: un'emote "dice: ..." e non "Nome Frase"
	Reset()
	NS.db.chat.channel = "EMOTE"
	Auto()
	Gateway:Propose(Rec("say", nil, SAY_TEXT), CTX, { auto = true })
	T.eq(SENT[#SENT], "EMOTE: dice: «" .. SAY_TEXT .. "»", "automatica: testo adatto a /e")
	-- il parlato in /e supera i 255 byte con il verbo: si taglia comunque a 255
	Reset()
	P.instance = true
	local long = string.rep("a", 250)
	NS.db.chat.channel = "EMOTE"
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("say", nil, long), CTX, {})
	Press()
	T.ok(#SENT[#SENT] - #"EMOTE: " <= 255, "tagliato a 255 byte anche dopo l'aggiunta")
end)

T.run("#19: il limite dei byte è uno solo, per canale (Config.CHAT_LIMITS)", function()
	local Config, Validator = NS.Config, NS.Validator
	T.ok(Validator.LIMITS == Config.CHAT_LIMITS, "il validatore legge la stessa tabella del Gateway")
	for _, ch in ipairs({ "SAY", "YELL", "EMOTE", "PARTY", "RAID", "GUILD", "INSTANCE_CHAT" }) do
		T.eq(Config.CHAT_LIMITS[ch], 255, "limite di " .. ch)
	end
	T.ok(Config.CHAT_LIMITS.PRIVATE > 255, "i pensieri hanno un limite di leggibilità")

	-- cambiare il limite di un canale cambia il taglio del Gateway
	Reset()
	P.instance = true
	local saved = Config.CHAT_LIMITS.SAY
	Config.CHAT_LIMITS.SAY = 20
	T.ok(Gateway:Send(string.rep("x", 50), "SAY"), "invio lungo")
	T.eq(#SENT[#SENT] - #"SAY: ", 20, "tagliato a 20 byte (17 + '...')")
	T.ok(SENT[#SENT]:find("%.%.%.$"), "con i puntini")
	ADVANCE(10)
	T.ok(Gateway:Send(string.rep("x", 50), "EMOTE"), "un altro canale")
	T.eq(#SENT[#SENT] - #"EMOTE: ", 50, "non è toccato dal limite di /say")

	Config.CHAT_LIMITS.SAY = saved
end)

T.run("#8: SelectAuto è l'unico accesso al secondo consenso", function()
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	SENT = {}
	T.eq(Gateway:SelectAuto(), "warned", "primo gesto: avviso")
	T.ok(Gateway:IsAutoArmed() and not Gateway:IsAutoActive(), "in attesa di conferma")
	T.ok(NS.Consent:Dialog().text:GetText():find("NOME DEL TUO PERSONAGGIO", 1, true), "con il testo intero dell'avviso")
	T.eq(Gateway:GetMode(), "CONFIRM_TO_SEND", "nulla è cambiato")
	-- #178: un doppio clic non supera la conferma
	T.eq(Gateway:SelectAuto(), "wait", "secondo gesto subito dopo: ignorato")
	T.ok(Gateway:IsAutoArmed() and not Gateway:IsAutoActive(), "resta in attesa, nulla è cambiato")
	ADVANCE(NS.Consent.MIN_DELAY + 0.5)
	T.eq(Gateway:SelectAuto(), "enabled", "secondo gesto dopo la pausa: attivo")
	T.ok(Gateway:IsAutoActive() and NS.db.output.autoPublicSay, "modalità e consenso")
	T.eq(Gateway:SelectAuto(), "enabled", "già attivo: nessun nuovo avviso")
	-- scaduta l'attesa
	Gateway:SetMode("PRIVATE")
	Gateway:SelectAuto()
	ADVANCE(NS.Consent.WINDOW + 1)
	T.ok(not Gateway:IsAutoArmed(), "dopo la finestra l'attesa decade")
	T.eq(Gateway:SelectAuto(), "warned", "serve un nuovo avviso")
	-- un cambio di modalità disarma
	Gateway:SetMode("PREVIEW")
	T.ok(not Gateway:IsAutoArmed(), "un altro cambio di modalità disarma")
	-- il consenso non sopravvive a un cambio di modalità
	Gateway:SelectAuto(); ADVANCE(NS.Consent.MIN_DELAY + 0.5); Gateway:SelectAuto()
	T.ok(NS.db.output.autoPublicSay, "attivo")
	Gateway:SetMode("CONFIRM_TO_SEND")
	T.ok(not NS.db.output.autoPublicSay, "uscendo da AUTO il consenso si spegne")
	-- tornare in AUTO a mano (API) non lo riaccende
	Gateway:SetMode("AUTO_ONLY_IF_ALLOWED")
	T.ok(not NS.db.output.autoPublicSay, "rientrare in AUTO senza conferma: consenso spento")
end)

T.run("#14: Compat.OpenChatWith e CopyToChat", function()
	local Compat = NS.Compat
	local opened = {}
	local saved = { ChatFrame_OpenChat, ChatEdit_ChooseBoxForSend, ChatEdit_ActivateChat }

	-- percorso normale
	ChatFrame_OpenChat = function(text) table.insert(opened, text) end
	T.ok(Compat:CanOpenChat(), "ChatFrame_OpenChat disponibile")
	T.ok(Compat:OpenChatWith("ciao", "EMOTE"), "apre /e")
	T.eq(opened[#opened], "/e ciao", "prefisso del canale")
	for ch, prefix in pairs({ SAY = "/s ", YELL = "/y ", PARTY = "/p ", RAID = "/raid ", GUILD = "/g ", INSTANCE_CHAT = "/i " }) do
		Compat:OpenChatWith("x", ch)
		T.eq(opened[#opened], prefix .. "x", "prefisso di " .. ch)
	end
	local ok, why = Compat:OpenChatWith("x", "WHISPER")
	T.ok(not ok and why == "bad_args", "canale sconosciuto")
	ok, why = Compat:OpenChatWith("", "SAY")
	T.ok(not ok and why == "bad_args", "testo vuoto")
	ChatFrame_OpenChat = function() error("boom") end
	ok = Compat:OpenChatWith("x", "SAY")
	T.ok(not ok, "un errore del client non esce dalla funzione")

	-- ripiego sulla finestra di modifica
	ChatFrame_OpenChat = nil
	local box = { text = "", SetText = function(self, t) self.text = t end }
	local active
	ChatEdit_ChooseBoxForSend = function() return box end
	ChatEdit_ActivateChat = function(b) active = b end
	T.ok(Compat:CanOpenChat(), "ripiego disponibile")
	T.ok(Compat:OpenChatWith("ciao", "SAY"), "apre con il ripiego")
	T.ok(active == box and box.text == "/s ciao", "casella attivata e riempita")

	-- niente di niente
	ChatEdit_ChooseBoxForSend, ChatEdit_ActivateChat = nil, nil
	T.ok(not Compat:CanOpenChat(), "nessuna casella")
	ok, why = Compat:OpenChatWith("ciao", "SAY")
	T.ok(not ok and why == "no_chat_box", "dichiarata mancante")

	-- il Gateway: stesso testo e stesso taglio dell'invio, e nessun invio
	ChatFrame_OpenChat = function(text) table.insert(opened, text) end
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("emote", nil, "alza lo sguardo."), CTX, {})
	NS.db.chat.channel = "SAY"
	Gateway.pending.channel = "SAY"
	T.ok(Gateway:CopyToChat(), "copia")
	T.eq(opened[#opened], "/s Garrosh alza lo sguardo.", "stessa trasformazione dell'invio diretto")
	T.eq(#Public(), 0, "nulla inviato dall'addon")
	T.eq(Gateway:GetPending(), nil, "proposta scartata")
	-- il testo modificato dal giocatore
	Gateway:Propose(Rec("say", nil, "Prima."), CTX, {})
	Gateway:SetPendingText("Dopo.")
	Gateway:CopyToChat()
	T.eq(opened[#opened], "/s Dopo.", "si copia il testo modificato")
	-- canale non disponibile: nessuna copia e la proposta resta
	Gateway:Propose(Rec("say", nil, "Gruppo."), CTX, {})
	Gateway.pending.channel = "PARTY"
	local n = #opened
	ok, why = Gateway:CopyToChat()
	T.ok(not ok and why == "channel_unavailable" and #opened == n, "gruppo assente: non si copia")
	T.ok(Gateway:GetPending() ~= nil, "la proposta resta")
	-- taglio a 255 byte
	Gateway:Discard()
	Gateway:Propose(Rec("say", nil, string.rep("è", 200)), CTX, {})
	Gateway:CopyToChat()
	T.ok(#opened[#opened] <= 255, "copia tagliata a 255 byte, il prefisso del canale compreso (#434)")
	-- senza proposta
	ok, why = Gateway:CopyToChat()
	T.ok(not ok and why == "empty", "senza proposta")

	ChatFrame_OpenChat, ChatEdit_ChooseBoxForSend, ChatEdit_ActivateChat = saved[1], saved[2], saved[3]
end)

---------------------------------------------------------------------------
-- #13: "Un'altra" cambia la proposta in attesa
---------------------------------------------------------------------------
T.run("#13: Reroll sostituisce la proposta senza inviare, tiene canale ed evento", function()
	Reset()
	NS:RegisterPack({ id = "t_reroll", phrases = {
		{ id = "rr.1", event = "t_rr", speaker = "character", it = "Prima frase." },
		{ id = "rr.2", event = "t_rr", speaker = "character", it = "Seconda frase." },
		{ id = "rr.3", event = "t_rr", speaker = "character", it = "Terza frase." },
	} })
	NS.db.locale = "it"
	Gateway:SetMode("CONFIRM_TO_SEND")
	local f = Narrator:GetFrame()

	-- senza proposta
	local ok, why = Gateway:Reroll()
	T.ok(not ok and why == "reroll_empty", "senza proposta: niente da cambiare")
	T.ok(T.sentContains("nessuna proposta da cambiare"), "e lo dice")

	T.ok(Gateway:Narrate("t_rr", NS:BuildContext(), { form = "say" }), "proposta iniziale")
	local first = Gateway:GetPending()
	T.eq(first.event, "t_rr", "la proposta conserva l'evento")
	T.ok(first.id and first.ctx, "e la frase scelta e il contesto")
	Gateway:CycleChannel()
	T.eq(Gateway:GetPending().channel, "EMOTE", "canale scelto dal giocatore")
	local historyBefore = #Narrator.history
	local budget = NS.Pacing:Status(GetTime(), 50)
	SENT = {}
	ok = Gateway:Reroll()
	local second = Gateway:GetPending()
	T.ok(ok and second and second ~= first, "Reroll riesce e crea una nuova proposta")
	T.ok(second.id ~= first.id, "un'altra frase (id diverso)")
	T.eq(second.event, "t_rr", "stesso evento")
	T.eq(second.form, "say", "stessa forma")
	T.eq(second.channel, "EMOTE", "il canale resta")
	T.eq(#Public(), 0, "nulla in chat")
	T.eq(#Narrator.history, historyBefore, "la proposta sostituita esce dalla cronologia")
	T.eq(Narrator.history[#Narrator.history].text, second.display, "e quella nuova la sostituisce")
	T.ok(f.text:GetText():find(second.text, 1, true), "il riquadro mostra la nuova frase")
	local after = NS.Pacing:Status(GetTime(), 50)
	local same = true
	for k, v in pairs(budget) do if after[k] ~= v then same = false end end
	T.ok(same, "il budget del Director non cambia")

	-- il pulsante e il comando
	local before = Gateway:GetPending()
	f.anotherBtn:Click()
	T.ok(Gateway:GetPending() ~= before and #Public() == 0, "il pulsante Un'altra cambia la proposta")
	before = Gateway:GetPending()
	SlashCmdList.AZEROTHUNSPOKEN("another")
	T.ok(Gateway:GetPending() ~= before or T.sentContains("nessuna frase adatta"), "/au another")
	AzerothUnspoken_Reroll()
	T.eq(#Public(), 0, "il tasto non invia nulla")

	-- con tre frasi c'è sempre un'alternativa alla frase mostrata (l'anti-ripetizione la esclude)
	local shownId = Gateway:GetPending().id
	for _ = 1, 10 do
		Gateway:Reroll()
		T.ok(Gateway:GetPending().id ~= shownId, "ogni Reroll cambia davvero la frase")
		shownId = Gateway:GetPending().id
	end
end)

T.run("#13: con una sola frase la proposta resta invariata e un avviso lo dice", function()
	Reset()
	NS:RegisterPack({ id = "t_reroll1", phrases = {
		{ id = "rr1.1", event = "t_rr1", speaker = "character", it = "Unica frase." },
	} })
	NS.db.locale = "it"
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Narrate("t_rr1", NS:BuildContext(), { form = "say" })
	local cur = Gateway:GetPending()
	T.ok(cur ~= nil, "proposta")
	SENT = {}
	local ok, why = Gateway:Reroll()
	T.ok(not ok and why == "no_phrase", "nessuna alternativa: no_phrase")
	T.eq(Gateway:GetPending(), cur, "proposta invariata")
	T.ok(T.sentContains("nessuna frase adatta per 't_rr1'"), "avviso")
	T.eq(#Public(), 0, "nulla in chat")
end)

T.run("#13: Reroll con l'editor aperto non perde il testo; il testo modificato viene stampato", function()
	Reset()
	NS.db.locale = "it"
	Gateway:SetMode("CONFIRM_TO_SEND")
	-- l'anti-ripetizione ricorda le frasi del test precedente: si riparte da una memoria vuota
	NS.cdb.memory.recent = {}
	Gateway:Narrate("t_rr", NS:BuildContext(), { form = "say" })
	local p = Gateway:GetPending()
	T.ok(p ~= nil, "proposta")
	Narrator:OpenEditor()
	local ok, why = Gateway:Reroll()
	T.ok(not ok and why == "reroll_editing" and Gateway:GetPending() == p, "con l'editor aperto non cambia")
	T.ok(T.sentContains("chiudi l'editor"), "e dice perché")
	Narrator:CloseEditor()
	Gateway:SetPendingText("Parole mie.")
	SENT = {}
	ok = Gateway:Reroll()
	T.ok(ok and Gateway:GetPending().edited == nil, "dopo la chiusura cambia, senza il testo modificato")
	T.ok(T.sentContains("Parole mie."), "il testo modificato a mano viene stampato in chat locale")
end)

T.run("#13: una proposta non pubblica o inviata non si può cambiare", function()
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("say"), CTX, { auto = true })
	Press()
	local ok, why = Gateway:Reroll()
	T.ok(not ok and why == "reroll_empty", "dopo l'invio non c'è più nulla da cambiare")
end)

---------------------------------------------------------------------------
-- #152, #163 (D16, ADR 0032): monologues and literary lines are private in every mode
---------------------------------------------------------------------------
NS:RegisterPack({
	id = "t_literary", languages = { "itIT" },
	registry = {
		["lit.hymn"] = { event = "t_lit", speaker = "narrator", form = "emote", styles = { "ancient" },
			tags = { "lore", "genre_hymn" } },
		["lit.song"] = { event = "t_lit", speaker = "character", form = "say", styles = { "ancient" },
			tags = { "genre_song" } },
		["lit.plain"] = { event = "t_lit", speaker = "character", form = "say", styles = { "everyday" } },
		["lit.only"] = { event = "t_litonly", speaker = "character", form = "say", styles = { "ancient" },
			tags = { "lore" } },
	},
	texts = { itIT = {
		["lit.hymn"] = "canta un inno sulle strade che nessuno conosce.", ["lit.song"] = "Veglia su chi cammina stanotte.",
		["lit.plain"] = "Una frase come le altre.", ["lit.only"] = "Parole incise sulla pietra.",
	} },
})

-- a monologue as the Director passes it, one as a pack with wrong data would (no kind on the record), a verses line
-- (narrator emote and character say)
local function PrivateRecs()
	return {
		monologue = { id = "mono.zone.crest", kind = "monologue", form = "emote", speaker = "narrator", event = "zone",
			text = "pauses where the road crests, and the land opens below." },
		monologueNoKind = { id = "mono.zone.dusk", form = "emote", speaker = "narrator", event = "zone",
			text = "stops as the light goes." },
		verses = { id = "lit.hymn", form = "emote", speaker = "narrator", event = "t_lit", text = "canta un inno." },
		song = { id = "lit.song", form = "say", speaker = "character", event = "t_lit", text = "Veglia su chi cammina." },
	}
end

T.run("#152, #163: a monologue or a literary line never reaches chat, in any mode", function()
	T.ok(NS.Engine.byId["mono.zone.crest"] and NS.Engine.byId["mono.zone.dusk"], "the base monologues exist")
	for name in pairs(PrivateRecs()) do
		for _, mode in ipairs({ "PRIVATE", "PREVIEW", "CONFIRM_TO_SEND", "AUTO_ONLY_IF_ALLOWED" }) do
			local tag = name .. "/" .. mode
			Reset()
			if mode == "AUTO_ONLY_IF_ALLOWED" then Auto() else Gateway:SetMode(mode) end
			P.instance = true   -- /say would also go out without a gesture
			local rec = PrivateRecs()[name]
			T.ok(Gateway:Propose(rec, CTX, { auto = true }), tag .. ": shown in the narrator")
			T.ok(Gateway:GetPending() == nil, tag .. ": no proposal")
			T.eq(#Public(), 0, tag .. ": nothing sent")
			T.ok(rec.sentTo == nil, tag .. ": not marked as sent")
			local ok, why = Gateway:CopyToChat()
			T.ok(not ok and why == "empty", tag .. ": nothing to copy to the chat box")
			Press()   -- with no proposal the key improvises an ordinary line (a proposal at most): never this one
			T.eq(#Public(), 0, tag .. ": the key sends nothing")
			Gateway:Discard()
			-- the same when the player asked for the line (not auto)
			Gateway:Propose(PrivateRecs()[name], CTX, {})
			T.ok(Gateway:GetPending() == nil and #Public() == 0, tag .. ": private when asked too")
		end
	end
	Reset()
end)

T.run("#152, #163: a composite-situation line is an ordinary line and stays public-capable", function()
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	local rec = { id = "sit.closecall.say", form = "say", speaker = "character", event = "victory",
		situation = "close_call", text = "Per un soffio." }
	T.ok(NS.Engine.byId["sit.closecall.say"] ~= nil, "the base composite line exists")
	T.ok(Gateway:PrivateReason(rec) == nil, "no private reason")
	Gateway:Propose(rec, CTX, { auto = true })
	T.ok(Gateway:GetPending() ~= nil, "a proposal, as any line")
	Press()
	T.eq(#Public(), 1, "and the gesture sends it")
	-- the same line in the automatic mode with the second consent goes out as an ordinary line would
	Reset()
	Auto()
	Gateway:Propose({ id = "sit.closecall.say", form = "emote", speaker = "narrator", event = "victory",
		situation = "close_call", text = "tira il fiato." }, CTX, { auto = true })
	T.eq(#Public(), 1, "AUTO: an emote composite line is sent like any emote")
	Reset()
end)

T.run("#152, #163: the guard holds when a private line is already pending", function()
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	for name, rec in pairs(PrivateRecs()) do
		local function Plant()
			Gateway.pending = { text = rec.text, display = rec.text, speaker = "character", event = rec.event,
				id = rec.id, form = "say", channel = "SAY", time = GetTime() }
		end
		Plant()
		HW = true
		local ok, why = Gateway:SendPending()
		HW = false
		T.ok(not ok and why == "private_only", name .. ": SendPending refuses")
		T.ok(Gateway:GetPending() == nil, name .. ": and drops it")
		Plant()
		ok, why = Gateway:CopyToChat()
		T.ok(not ok and why == "private_only", name .. ": CopyToChat refuses")
		T.ok(Gateway:GetPending() == nil, name .. ": and drops it")
		HW = true
		ok, why = Gateway:Send("testo", "SAY", { proposal = { id = rec.id, kind = rec.kind, speaker = "character" } })
		HW = false
		T.ok(not ok and why == "private_only", name .. ": Send refuses the proposal")
	end
	T.eq(#Public(), 0, "nothing reached the chat")
	Reset()
end)

T.run("#152, #163: Reroll never turns into a private line", function()
	Reset()
	NS.db.locale = "it"
	Gateway:SetMode("CONFIRM_TO_SEND")
	-- t_lit has one plain line and two literary ones: a reroll never lands on a literary line
	NS.cdb.memory.recent = {}
	Gateway:Propose({ id = "lit.plain", form = "say", speaker = "character", event = "t_lit", text = "x" },
		NS:BuildContext(), {})
	for _ = 1, 30 do
		Gateway:Reroll()
		local p = Gateway:GetPending()
		T.ok(p and p.id == "lit.plain", "the plain line stays (got " .. tostring(p and p.id) .. ")")
		NS.cdb.memory.recent = {}
	end
	T.eq(#Public(), 0, "nothing sent")
	-- an event with literary lines only: the narrator shows the line, no proposal
	Gateway:Discard()
	NS.cdb.memory.recent = {}
	T.ok(Gateway:Narrate("t_litonly", NS:BuildContext(), { form = "say" }), "shown")
	T.ok(Gateway:GetPending() == nil, "literary line only: no proposal")
	-- and a reroll with only literary alternatives keeps the proposal
	Gateway:Propose({ id = "lit.plain", form = "say", speaker = "character", event = "t_litonly", text = "x" },
		NS:BuildContext(), {})
	local ok, why = Gateway:Reroll()
	T.ok(not ok and why == "no_phrase", "the only alternatives are literary: no reroll")
	T.eq(Gateway:GetPending() and Gateway:GetPending().id, "lit.plain", "the proposal stays")
	Reset()
end)

T.run("#152, #163: PrivateReason reads voice, tags (list or set), parts and the rule", function()
	T.eq(Gateway:PrivateReason({ speaker = "inner" }), "voice", "inner")
	T.eq(Gateway:PrivateReason({ speaker = "character", tags = { "genre_song" } }), "literary", "list")
	T.eq(Gateway:PrivateReason({ speaker = "character", tags = { lore = true } }), "literary", "set")
	T.eq(Gateway:PrivateReason({ speaker = "character", tags = { "wry" } }), nil, "an ordinary tag")
	T.eq(Gateway:PrivateReason({ speaker = "narrator", parts = { "a", "b" } }), "monologue", "parts")
	T.eq(Gateway:PrivateReason({ speaker = "character", id = "lit.song" }), "literary", "from the rule")
	T.eq(Gateway:PrivateReason({ speaker = "narrator", id = "mono.zone.crest" }), "monologue", "from the rule")
end)

T.run("#177: the waiting time pauses while hovered, can be unlimited, and has one source of truth (#176)", function()
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("say", nil, "Avanti."), CTX, {})
	local p = Gateway:GetPending()
	T.eq(Gateway:PendingLeft(p), 25, "25 s at the start")
	ADVANCE(10)
	T.eq(Gateway:PendingLeft(p), 15, "15 s left after 10")
	Gateway:SetHovered(true)
	ADVANCE(100)
	T.eq(Gateway:GetPending(), p, "hovered: it does not expire")
	T.eq(Gateway:PendingLeft(p), 15, "and the time left stands still")
	Gateway:SetHovered(true)   -- called every frame: the pause starts once
	Gateway:SetHovered(false)
	T.eq(Gateway:PendingLeft(p), 15, "released: it resumes where it was")
	Gateway:SetHovered(false)
	ADVANCE(14)
	T.eq(Gateway:GetPending(), p, "still there one second before the end")
	ADVANCE(2)
	T.eq(Gateway:GetPending(), nil, "then it expires")
	-- the editor keeps the old rule: no expiry while typing, a fresh wait after closing
	Gateway:Propose(Rec("say", nil, "Avanti."), CTX, {})
	p = Gateway:GetPending()
	Gateway:SetEditing(true)
	T.eq(Gateway:PendingLeft(p), nil, "no countdown while editing")
	ADVANCE(300)
	Gateway:SetEditing(false)
	T.eq(Gateway:PendingLeft(p), 25, "the wait starts again after the editor")
	-- "until dismissed": no expiry and no countdown
	NS.db.chat.pendingSeconds = 0
	ADVANCE(3600)
	T.eq(Gateway:GetPending(), p, "with 0 it waits until the player closes it")
	T.eq(Gateway:PendingLeft(p), nil, "no countdown")
	-- the speak key, the button and the narrator read the same pending proposal
	T.eq(NS.Narrator.proposal, p, "the narrator shows the pending proposal")
	Gateway:Propose(Rec("say", "inner", "Un pensiero."), CTX, {})
	T.eq(NS.Narrator.proposal, Gateway:GetPending(), "a private line does not change what the narrator shows")
	Press()
	T.eq(Public()[1], "SAY: Avanti.", "the key sends the line on screen")
	Reset()
end)

T.run("#191: Total RP 3 out of character keeps the narrator private, in every mode", function()
	Reset()
	local lang = NS.db.locale
	NS.db.locale = "en"
	NS.Diagnostics.errors = {}
	T.eq(NS.Config.defaults.chat.respectOOC, true, "the hold is on by default")
	T.eq(NS.db.chat.respectOOC, true, "and in the settings")
	local spec = { status = 2 }
	FAKE_TRP3(spec)
	T.ok(Gateway:HeldOOC(), "OOC: the chat is held")
	for _, mode in ipairs({ "PREVIEW", "CONFIRM_TO_SEND" }) do
		Gateway:SetMode(mode)
		T.eq(Gateway:EffectiveMode(), "PRIVATE", mode .. ": effective PRIVATE while OOC")
		Gateway:Propose(Rec("say"), CTX, { auto = true })
		T.eq(Gateway:GetPending(), nil, mode .. ": nothing proposed")
		T.ok(Narrator.current ~= nil and Narrator.current.text == Rec("say").text, mode .. ": the narrator still shows it")
		Press()
		T.eq(#Public(), 0, mode .. ": the speak key sends nothing")
	end
	-- the hold is said once, not at every line
	local prints = 0
	for _, s in ipairs(SENT) do if s:find("out of character", 1, true) then prints = prints + 1 end end
	T.eq(prints, 1, "the hold is announced once")
	-- automatic sending: not even an emote goes out
	Auto()
	Gateway:Propose(Rec("emote", nil, "stringe l'elsa"), CTX, { auto = true })
	T.eq(#Public(), 0, "AUTO: nothing sent by itself while OOC")
	T.eq(Gateway:GetPending(), nil, "and nothing waits")
	T.eq(Gateway:Status().oocHeld, true, "/au debug says so")
	-- in character again: proposals come back
	spec.status = 1
	Gateway:SetMode("CONFIRM_TO_SEND")
	T.ok(not Gateway:HeldOOC(), "IC: not held")
	Gateway:Propose(Rec("say"), CTX, { auto = true })
	T.ok(Gateway:GetPending() ~= nil, "IC: a proposal")
	-- the player goes OOC while a proposal waits: it is dropped, never sent or copied
	spec.status = 2
	Press()
	T.eq(#Public(), 0, "the waiting line is not sent")
	T.eq(Gateway:GetPending(), nil, "it is dropped")
	T.eq(Gateway.lastRefusal, "ooc", "and the reason is said")
	spec.status = 1
	ADVANCE(10)
	Gateway:Propose(Rec("say"), CTX, { auto = true })
	spec.status = 2
	local opened = {}
	local saved = ChatFrame_OpenChat
	ChatFrame_OpenChat = function(text) table.insert(opened, text) end
	local ok, why = Gateway:CopyToChat()
	ChatFrame_OpenChat = saved
	T.ok(not ok and why == "ooc" and #opened == 0, "copying to the chat box is refused too")
	-- Send itself refuses an in-character proposal while OOC (defence in depth)
	ok, why = Gateway:PlayerAction(function()
		return Gateway:Send("ciao", "SAY", { proposal = { speaker = "character", form = "say", text = "ciao" } })
	end)
	T.ok(not ok and why == "ooc", "Send refuses an OOC proposal")
	-- the setting off: Total RP 3's status is ignored
	NS.db.chat.respectOOC = false
	T.ok(not Gateway:HeldOOC(), "setting off: never held")
	ADVANCE(10)
	Gateway:Propose(Rec("say"), CTX, { auto = true })
	T.ok(Gateway:GetPending() ~= nil, "setting off: proposals while OOC")
	Press()
	T.eq(Public()[1], "SAY: Per l'onore dei miei avi.", "and they are sent")
	NS.db.chat.respectOOC = true
	-- no Total RP 3, no status, an API that changed: nothing is held
	spec.status = nil
	T.ok(not Gateway:HeldOOC(), "no status: not held")
	FAKE_TRP3({ status = 2, noStatus = true })
	T.ok(not Gateway:HeldOOC(), "no status methods: not held")
	AddOn_TotalRP3 = { Player = { GetCurrentUser = function() error("API changed") end } }
	T.ok(not Gateway:HeldOOC(), "a broken API: not held")
	AddOn_TotalRP3 = nil
	T.ok(not Gateway:HeldOOC(), "without Total RP 3: not held")
	T.eq(#NS.Diagnostics.errors, 0, "no error caught")
	NS.db.locale = lang
	Reset()
end)

T.run("#191: emote markup outside /e is optional, off by default", function()
	Reset()
	T.eq(NS.Config.defaults.chat.emoteMarkup, false, "off by default")
	T.eq(Gateway:TextFor("emote", "sospira.", "SAY", "Garrosh"), "Garrosh sospira.", "off: the name, as before")
	NS.db.chat.emoteMarkup = true
	T.eq(Gateway:TextFor("emote", "sospira.", "SAY", "Garrosh"), "*sospira.*", "on: *action* in /say")
	T.eq(Gateway:TextFor("emote", "sospira.", "PARTY", "Garrosh"), "*sospira.*", "and in group chat")
	T.eq(Gateway:TextFor("emote", "sospira.", "EMOTE", "Garrosh"), "sospira.", "/e is untouched")
	T.eq(Gateway:TextFor("say", "Avanti.", "SAY", "Garrosh"), "Avanti.", "spoken lines are untouched")
	T.eq(Gateway:TextFor("emote", "*saluta*", "SAY", "Garrosh"), "*saluta*", "already marked: not doubled")
	local long = Gateway:TextFor("emote", ("à"):rep(200), "SAY", "Garrosh")
	T.ok(#long <= NS.Config.CHAT_LIMITS.SAY and long:sub(1, 1) == "*" and long:sub(-1) == "*",
		"a long emote keeps both asterisks within the limit")
	-- the narrator shows what will be sent, and the send follows it
	Gateway:SetMode("CONFIRM_TO_SEND")
	NS.db.chat.channel = "SAY"
	Gateway:Propose(Rec("emote", nil, "alza lo sguardo"), CTX, { auto = true })
	T.eq(Gateway:GetPending().display, "*alza lo sguardo*", "the proposal shows the markup")
	Press()
	T.eq(SENT[#SENT], "SAY: *alza lo sguardo*", "and it is sent so")
	NS.db.chat.emoteMarkup = false
	Reset()
end)

T.run("#191: /au trp3 sets the hold and the markup and explains them", function()
	Reset()
	local lang = NS.db.locale
	NS.db.locale = "en"
	SlashCmdList.AZEROTHUNSPOKEN("trp3")
	T.ok(T.sentContains("Silent while out of character: on"), "without arguments: the hold")
	T.ok(T.sentContains("Emotes between asterisks: off"), "and the markup")
	SlashCmdList.AZEROTHUNSPOKEN("trp3 markup on")
	T.eq(NS.db.chat.emoteMarkup, true, "markup on")
	SlashCmdList.AZEROTHUNSPOKEN("trp3 markup")
	T.eq(NS.db.chat.emoteMarkup, false, "a bare word toggles")
	SlashCmdList.AZEROTHUNSPOKEN("trp3 ooc off")
	T.eq(NS.db.chat.respectOOC, false, "hold off")
	T.ok(T.sentContains("whatever your Total RP 3 status says"), "explained")
	SENT = {}
	SlashCmdList.AZEROTHUNSPOKEN("trp3 ooc maybe")
	T.eq(NS.db.chat.respectOOC, false, "an unknown value changes nothing")
	T.ok(T.sentContains("invalid value"), "and says so")
	SlashCmdList.AZEROTHUNSPOKEN("trp3 ooc on")
	T.eq(NS.db.chat.respectOOC, true, "hold on again")
	FAKE_TRP3({ status = 2 })
	SENT = {}
	SlashCmdList.AZEROTHUNSPOKEN("trp3")
	T.ok(T.sentContains("says right now: out of character"), "with Total RP 3: its current status")
	AddOn_TotalRP3 = nil
	NS.db.locale = lang
	Reset()
end)

---------------------------------------------------------------------------
-- #185: combat and the fallback after a blocked automatic send
---------------------------------------------------------------------------
local function Fight(on)
	P.combat = on
	FIRE(on and "PLAYER_REGEN_DISABLED" or "PLAYER_REGEN_ENABLED")
	ADVANCE(1)   -- the release waits half a second (Gateway.RELEASE_DELAY)
end

local function Quiet()   -- no spontaneous line from the fights' own triggers (battle, victory)
	NS.db.chance.battle, NS.db.chance.victory = 0, 0
	Narrator:Clear()
	Narrator:ClearHistory()
end

T.run("#185: a blocked automatic send turns the session to confirm to send, and says so", function()
	Reset()
	Auto()
	local saved = Gateway.CanSendWithoutAction
	-- a fault of the Gateway's own check: the client blocks what it thought allowed
	Gateway.CanSendWithoutAction = function() return true end
	local blocks = BLOCKED_SENDS
	Gateway:Propose(Rec("say"), CTX, { auto = true })
	Gateway.CanSendWithoutAction = saved
	T.eq(BLOCKED_SENDS, blocks + 1, "the client blocked one send")
	T.eq(Gateway.autoFallback, true, "fallback on")
	T.eq(Gateway:EffectiveMode(), "CONFIRM_TO_SEND", "works as confirm to send")
	T.eq(Gateway:GetMode(), "AUTO_ONLY_IF_ALLOWED", "the saved choice is kept")
	T.eq(NS.db.output.autoPublicSay, true, "and its consent")
	T.ok(T.sentContains("il client ha bloccato un invio automatico"), "the player is told")
	T.ok(Gateway:GetPending() ~= nil, "the line waits as a proposal")
	T.eq(Gateway:Status().autoFallback, true, "in /au debug")
	-- an emote, which automatic mode sends by itself, now waits too: no retry, no second dialog
	Gateway:Discard()
	SENT = {}
	Gateway:Propose(Rec("emote"), CTX, { auto = true })
	T.eq(#Public(), 0, "nothing goes out by itself")
	T.eq(BLOCKED_SENDS, blocks + 1, "and nothing is tried again")
	T.ok(Gateway:GetPending() ~= nil, "a proposal")
	T.ok(not T.sentContains("il client ha bloccato un invio automatico"), "told once")
	Press()
	T.eq(#Public(), 1, "the speak key sends it")
	-- the settings row says it
	NS.SettingsFrame:View()
	T.eq(NS.SettingsFrame:Row("opt_auto").text:GetText(), NS:L("consent_auto_fallback"), "the settings row")
	-- choosing automatic sending again ends the fallback
	ADVANCE(10)
	Auto()
	T.eq(Gateway.autoFallback, nil, "chosen again: fallback off")
	SENT = {}
	Gateway:Propose(Rec("emote"), CTX, { auto = true })
	T.eq(#Public(), 1, "an emote goes out by itself again")
	-- the block that arrives after the call returned (BLOCK_EVENT_LATE) does the same
	Reset()
	Auto()
	Gateway.CanSendWithoutAction = function() return true end
	BLOCK_EVENT_LATE = true
	Gateway:Propose(Rec("say"), CTX, { auto = true })
	Gateway.CanSendWithoutAction = saved
	ADVANCE(1)
	BLOCK_EVENT_LATE = false
	T.eq(Gateway.autoFallback, true, "late event: fallback on")
	T.eq(Gateway:EffectiveMode(), "CONFIRM_TO_SEND", "late event: confirm to send")
	-- a block of a send made by the player does not change the mode
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("say"), CTX, {})
	Gateway:PlayerAction(function() Gateway:SendPending() end)
	T.eq(Gateway.autoFallback, nil, "not an automatic send: no fallback")
	Reset()
end)

T.run("#185: a proposal waits for the end of the fight; the speak key adds no battle line", function()
	Reset()
	Quiet()
	Gateway:SetMode("CONFIRM_TO_SEND")
	T.eq(NS.Config.defaults.pacing.inCombat, "hold", "the default setting: hold")
	P.combat = true
	T.ok(Gateway:Propose(Rec("say"), CTX, { auto = true }), "a spontaneous line in combat counts as said")
	T.eq(Gateway:GetPending(), nil, "but it is no proposal yet")
	T.eq(Gateway:HeldForCombat(), 1, "it is held")
	T.ok(not Narrator:GetFrame():IsShown(), "the box stays away from the fight")
	local lines = #Narrator.history
	SENT = {}
	Press()
	T.eq(Gateway:GetPending(), nil, "the speak key with nothing waiting: still nothing")
	T.eq(#Narrator.history, lines, "no battle line made up")
	T.ok(T.sentContains("1 frase aspetta la fine dello scontro"), "it says a line waits, in the singular (#505)")
	local held = Gateway.combatHeld
	Gateway.combatHeld = { lines = {} }
	SENT = {}
	Press()
	T.ok(T.sentContains("/au battlecry"), "with nothing held: how to ask for one")
	T.eq(#Narrator.history, lines, "still no line")
	SlashCmdList.AZEROTHUNSPOKEN("battlecry")
	-- a spoken line waits as a proposal; a thought (inner voice, about a third of the battle lines) is shown in the
	-- narrator at once (C0e: the test no longer depends on which of the two the dice give)
	T.ok(Gateway:GetPending() ~= nil or #Narrator.history > lines, "asked for: a battle line")
	Gateway:Discard()
	-- the fight ends: the held proposal comes back
	Gateway.combatHeld = held
	Fight(false)
	local p = Gateway:GetPending()
	T.ok(p ~= nil and p.text == Rec("say").text, "after the fight the proposal waits")
	T.ok(Narrator:GetFrame():IsShown() and Narrator.proposal == p, "on screen, with its bar")
	T.eq(Gateway:HeldForCombat(), 0, "nothing held any more")
	Reset()
end)

T.run("#185: a fight takes a waiting proposal off the screen and closes the editor; never the editor in combat", function()
	Reset()
	Quiet()
	Gateway:SetMode("PREVIEW")
	Gateway:Propose(Rec("say", nil, "Prima dello scontro."), CTX, {})
	T.ok(Narrator:OpenEditor(), "out of combat the editor opens")
	local f = Narrator:GetFrame()
	f.editor:SetText("Testo mio.")
	Fight(true)
	T.ok(not Narrator:IsEditing(), "the fight closes the editor: the keys are the player's")
	T.eq(Gateway:GetPending(), nil, "the proposal leaves the screen")
	T.ok(not f:IsShown(), "the box hides")
	T.eq(Gateway:HeldForCombat(), 1, "held")
	ADVANCE(60)
	Fight(false)
	local p = Gateway:GetPending()
	T.ok(p ~= nil and p.edited == "Testo mio.", "after the fight it waits again, with the typed text")
	T.ok(p ~= nil and Gateway:PendingLeft(p) > 20, "its time starts again")
	Gateway:Discard()
	-- an explicit line in combat is not held: the player asked for it. The editor still never opens
	P.combat = true
	Gateway:Propose(Rec("say", nil, "Chiesta in combattimento."), CTX, {})
	T.ok(Gateway:GetPending() ~= nil, "an explicit request waits at once")
	T.ok(not Narrator:OpenEditor(), "the editor does not open in combat")
	SENT = {}
	Press()
	T.ok(not Narrator:IsEditing(), "the speak key in preview: no editor")
	T.ok(T.sentContains("l'editor non si apre mai") and T.sentContains("Chiesta in combattimento."), "the line is read in chat")
	SENT = {}
	Press()
	T.eq(#Public(), 1, "the next press sends it as it is")
	Gateway:Propose(Rec("say"), CTX, {})
	SENT = {}
	AzerothUnspoken_Edit()
	T.ok(not Narrator:IsEditing() and T.sentContains("si apre dopo lo scontro"), "the Edit key says why")
	P.combat = false
	AzerothUnspoken_Edit()
	T.ok(Narrator:IsEditing(), "out of combat the Edit key opens it")
	Narrator:CloseEditor()
	Reset()
end)

T.run("#185: the In combat setting: show, chat frame only, hold, silent", function()
	Reset()
	Quiet()
	local f = Narrator:GetFrame()
	local function Line(text) return Rec("emote", "narrator", text) end
	-- show: as before
	NS.db.pacing.inCombat = "show"
	P.combat = true
	Gateway:Propose(Line("Uno."), CTX, { auto = true })
	T.ok(f:IsShown() and Narrator.current.display:find("Uno.", 1, true), "show: in the box at once")
	-- chat frame only: in the history and the chat frame, not in the box
	Narrator:Clear()
	NS.db.pacing.inCombat = "chatframe"
	SENT = {}
	local h = #Narrator.history
	T.ok(Gateway:Propose(Line("Due."), CTX, { auto = true }), "chatframe: said")
	T.ok(not f:IsShown(), "chatframe: not in the box")
	T.ok(T.sentContains("Due."), "chatframe: in the chat frame")
	T.eq(#Narrator.history, h + 1, "chatframe: in the history")
	-- hold: the last three, shown after the fight one after the other
	NS.db.pacing.inCombat = "hold"
	for _, t in ipairs({ "Tre.", "Quattro.", "Cinque.", "Sei." }) do Gateway:Propose(Line(t), CTX, { auto = true }) end
	T.ok(not f:IsShown(), "hold: nothing in the box during the fight")
	T.eq(Gateway:HeldForCombat(), 3, "hold: the last three")
	Fight(false)
	T.ok(f:IsShown() and Narrator.current.display:find("Quattro.", 1, true), "after the fight: the oldest of them first")
	T.eq(#Narrator.held, 2, "the others wait their turn")
	-- an explicit request in combat is never held
	Narrator:Clear()
	P.combat = true
	Gateway:Propose(Line("Sette."), CTX, {})
	T.ok(f:IsShown() and Narrator.current.display:find("Sette.", 1, true), "explicit: shown at once")
	-- held lines wait under a pause at the end of the fight, and come on Resume (#536)
	Narrator:Clear()
	Gateway:Propose(Line("Otto."), CTX, { auto = true })
	NS.Director:SetPaused(true)
	Fight(false)
	T.ok(not f:IsShown() and Gateway:HeldForCombat() == 1, "paused: nothing comes back, the line stays held (#536)")
	NS.Director:SetPaused(false)
	T.ok(f:IsShown() and Gateway:HeldForCombat() == 0, "Resume: the held line comes back after the fight")
	-- silent: the Narrative Director stays silent in every fight, and the Gateway drops what slips through
	NS.db.pacing.inCombat = "silent"
	local v = NS.NarrativeDirector:Gate("battle", { combat = true }, GetTime() + 1000)
	T.ok(not v.allow and v.reason == "combat", "silent: the gate says combat (" .. tostring(v.reason) .. ")")
	T.ok(NS.NarrativeDirector:Gate("battle", { combat = false }, GetTime() + 2000).reason ~= "combat", "out of combat: no")
	P.combat = true
	T.eq(Gateway:Propose(Line("Nove."), CTX, { auto = true }), false, "silent: dropped")
	T.eq(Gateway:HeldForCombat(), 0, "nothing held")
	-- the value is checked
	NS.db.pacing.inCombat = "hold"
	NS.Config:Set("pacing.inCombat", "loud")
	T.eq(NS.db.pacing.inCombat, "hold", "an unknown value is refused")
	NS.db.pacing.inCombat = "loud"
	T.eq(Gateway:CombatSetting(), "hold", "a broken value reads as hold")
	-- with show, a line the client sends by itself goes out in combat; any other proposal waits
	Reset()
	Quiet()
	Auto()
	NS.db.pacing.inCombat = "show"
	P.combat = true
	Gateway:Propose(Rec("emote"), CTX, { auto = true })
	T.eq(#Public(), 1, "show + automatic: an emote goes out")
	Gateway:Propose(Rec("say"), CTX, { auto = true })
	T.eq(Gateway:GetPending(), nil, "a /say that needs the key waits for the end")
	T.eq(Gateway:HeldForCombat(), 1, "held")
	Reset()
end)

---------------------------------------------------------------------------
-- FX-5: #430 hand-written text of a held proposal, #434 the prefix of the copy, #536 nothing is sent while paused
---------------------------------------------------------------------------
T.run("#430: the hand-written text of a proposal held at the start of a fight is never lost silently", function()
	Reset()
	Quiet()
	Gateway:SetMode("CONFIRM_TO_SEND")
	-- (a) it comes back after the fight when nothing else waits: no word needed
	Gateway:Propose(Rec("say"), CTX, {})
	Gateway:SetPendingText("Parole mie.")
	Fight(true)
	SENT = {}
	Fight(false)
	T.ok(Gateway:GetPending() ~= nil and not T.sentContains("Parole mie."), "it comes back and nothing is said")
	Gateway:Discard()
	-- (b) another proposal waits when the fight ends: the held text is said instead of dropped
	Gateway:Propose(Rec("say"), CTX, {})
	Gateway:SetPendingText("Parole mie.")
	Fight(true)
	Gateway:Propose(Rec("say", nil, "Un'altra."), CTX, {})   -- an explicit request in the fight
	T.ok(Gateway:GetPending() ~= nil, "another proposal waits")
	SENT = {}
	Fight(false)
	T.ok(T.sentContains("Parole mie."), "the text that could not come back is said in the chat frame")
	Gateway:Discard()
	-- (c) a newer held proposal takes the place of the older one: its text is said too
	Reset()
	Quiet()
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("say"), CTX, {})
	Gateway:SetPendingText("Scritto a mano.")
	Fight(true)
	SENT = {}
	Gateway:Propose(Rec("say", nil, "Nuova."), CTX, { auto = true })
	T.ok(T.sentContains("Scritto a mano."), "replaced in the hold: its text is said")
	Fight(false)
	Gateway:Discard()
	-- (d) the mode went private during the fight: it cannot come back, and says its text
	Reset()
	Quiet()
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("say"), CTX, {})
	Gateway:SetPendingText("Parole private.")
	Fight(true)
	NS.db.chat.mode = "PRIVATE"
	SENT = {}
	Fight(false)
	T.ok(T.sentContains("Parole private."), "no longer possible: the text is said")
	-- (e) held too long
	Reset()
	Quiet()
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("say"), CTX, {})
	Gateway:SetPendingText("Troppo tardi.")
	Fight(true)
	SENT = {}
	P.combat = false
	ADVANCE(Gateway.HOLD_MAX_AGE + 10)
	FIRE("PLAYER_REGEN_ENABLED")
	ADVANCE(1)
	T.ok(T.sentContains("Troppo tardi."), "held past its age: the text is said")
	-- a proposal the player did not write says nothing
	Reset()
	Quiet()
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("say"), CTX, {})
	Fight(true)
	NS.db.chat.mode = "PRIVATE"
	SENT = {}
	Fight(false)
	T.eq(#SENT, 0, "a proposed line nobody edited is just gone, as before")
	Reset()
end)

T.run("#434: the copy to the chat box keeps the whole line, the channel prefix included, within the limit", function()
	local opened = {}
	local saved = ChatFrame_OpenChat
	ChatFrame_OpenChat = function(text) table.insert(opened, text) end
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	for _, ch in ipairs({ "SAY", "EMOTE", "YELL", "PARTY", "RAID", "GUILD", "INSTANCE_CHAT" }) do
		P.group, P.raid, P.guild, P.instance = true, true, true, true
		Gateway:Propose(Rec("say", nil, string.rep("è", 200)), CTX, {})
		Gateway.pending.channel = ch
		Gateway.pending.form = "say"
		T.ok(Gateway:CopyToChat(), ch .. ": copied")
		T.ok(#opened[#opened] <= 255, ch .. ": the line is within 255 bytes (" .. #opened[#opened] .. ")")
		T.ok(opened[#opened]:find("...", 1, true), ch .. ": cut with the dots")
		-- a valid UTF-8 text: nothing cut in the middle of a letter
		local body = opened[#opened]:gsub("^/%a+ ", ""):gsub("%.%.%.$", "")
		T.ok(not body:find("[\128-\191]$") or #body % 2 == 0, ch .. ": no letter cut in half")
		Gateway:Discard()
	end
	-- a short line is not touched
	Gateway:Propose(Rec("say", nil, "Breve."), CTX, {})
	Gateway:CopyToChat()
	T.eq(opened[#opened], "/s Breve.", "a short line is copied as it is")
	ChatFrame_OpenChat = saved
	Reset()
end)

T.run("#536: nothing is sent while paused, whoever asks; a proposal keeps its waiting time frozen", function()
	Reset()
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("say"), CTX, {})
	local p = Gateway:GetPending()
	ADVANCE(10)
	local left = Gateway:PendingLeft(p)
	NS.Director:SetPaused(true)
	-- the Gateway refuses at its door: the proposal, the Bard, anyone
	local ok, why = Gateway:Send("hello", "EMOTE")
	T.ok(not ok and why == "paused", "Send refuses while paused (" .. tostring(why) .. ")")
	Press()
	T.eq(#Public(), 0, "the speak key sends nothing")
	T.ok(T.sentContains("pausa"), "and says the narrator is paused")
	T.eq(Gateway.lastRefusal, "paused", "the refusal is recorded")
	ADVANCE(300)
	T.ok(Gateway:GetPending() == p, "the proposal is still waiting")
	T.ok(math.abs(Gateway:PendingLeft(p) - left) < 0.01, "with the waiting time it had")
	-- the mouse over the narrator goes on working under the pause and after it
	Gateway:SetHovered(true)
	Gateway:SetHovered(false)
	T.ok(p.pausedAt ~= nil, "a hover that ends does not restart the clock under a pause")
	NS.Director:SetPaused(false)
	T.ok(p.pausedAt == nil and math.abs(Gateway:PendingLeft(p) - left) < 0.01, "Resume: the same waiting time")
	Press()
	T.eq(#Public(), 1, "after Resume it is sent")
	-- a combat-held proposal waits for Resume
	Reset()
	Quiet()
	Gateway:SetMode("CONFIRM_TO_SEND")
	Gateway:Propose(Rec("say"), CTX, {})
	Fight(true)
	NS.Director:SetPaused(true)
	Fight(false)
	T.eq(Gateway:GetPending(), nil, "the held proposal does not come back under a pause")
	T.eq(Gateway:HeldForCombat(), 1, "it stays held")
	NS.Director:SetPaused(false)
	T.ok(Gateway:GetPending() ~= nil, "Resume brings it back")
	Reset()
end)
