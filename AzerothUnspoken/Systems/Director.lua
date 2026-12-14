-- Azeroth Unspoken: il Narrative Director degli eventi spontanei (GDD §4.2, §6, §10).
-- Le decisioni (gate, priorità, sospensione, pacing) sono in Engine/NarrativeDirector.lua ed Engine/Pacing.lua;
-- qui si raccolgono i candidati di un momento, si sceglie al massimo un intervento e lo si passa al Chat Gateway.
--
--   Triggers: Fire(evento) -> Director:Offer -> (ARBITRATION s) -> Director:Resolve
--     candidati in ordine di priorità -> contesto -> Evaluate (gate) -> dado -> Gateway:Narrate
--     il primo che produce una frase vince, gli altri tacciono; nessuno = silenzio
--   #118 (ADR 0042): a category declared with its own pacing (the literary forms, `lore`) is paced on its phrases: the
--     categories that cannot speak now go in ctx.closed and their phrases are left out of the pick
--   #100 (ADR 0032): before the winner speaks, Compose looks for a composite situation (Data/Themes.lua) whose lead is
--     the winner and whose other events were offered in this moment or in the last seconds; its ids go in
--     ctx.situation and the lines written for it are tried first. Still one line: the merged candidates stay silent.
--
-- Director:Evaluate resta il punto di aggancio di S2: le fonti future di eventi spontanei chiedono a lui.
-- Le richieste esplicite (comandi, tasto, NS:Trigger) non passano di qui: ignorano pausa e intensità (GDD §4.2).
local ADDON, NS = ...
local Director = NS:RegisterModule("director")
NS.Director = Director
local ND, Pacing = NS.NarrativeDirector, NS.Pacing

NS.paused = false     -- pausa immediata: vale solo per la sessione, non si salva

Director.EVENT_MODULE = ND.EVENT_MODULE

-- secondi in cui i candidati nati dallo stesso momento si contendono l'unico intervento
Director.ARBITRATION = 0.1
Director.LOG_SIZE = 12

Director.queue = {}
Director.log = {}       -- ultime decisioni, per /au debug: { time, event, result }
local seq = 0

-- #100: the events offered in the last RECENT_SPAN seconds (at most RECENT_MAX), oldest first, for the composite
-- situations. Only names and times, in memory for the session: never saved.
Director.RECENT_MAX = 24
Director.RECENT_SPAN = 300
Director.recent = {}

-- #122 (ADR 0044): [event] = { { event, when } }: offering the event offers its companions too, once each (never their
-- own companions), when their `when` says so (a quick check with no context, so that the log stays quiet when there is
-- nothing to say). Systems/Songbook.lua puts lore_recall next to the quiet moments of Data/Themes.lua (`literary.recall`)
Director.companions = {}

---Offers `companion` whenever `event` is offered and `when()` (if given) is true. Adding it again replaces `when`.
---@param event string
---@param companion string
---@param when? fun(): boolean
function Director:AddCompanion(event, companion, when)
	if type(event) ~= "string" or type(companion) ~= "string" or event == companion then return end
	local list = self.companions[event] or {}
	for _, c in ipairs(list) do
		if c.event == companion then
			c.when = when
			return
		end
	end
	table.insert(list, { event = companion, when = when })
	self.companions[event] = list
end

---@param intensity number 0-100
---@return number chanceMul
---@return number cooldownMul
function Director:Scale(intensity)
	return ND:Scale(intensity)
end

---Il gate di un evento spontaneo (punto di aggancio di S2): addon acceso, pausa, moduli, intensità,
---schermate invasive, combattimento impegnativo, pause, budget. Non tira il dado.
---@param event string evento narrativo spontaneo
---@param ctx? table contesto, se già costruito
---@return AUVerdict
function Director:Evaluate(event, ctx)
	return ND:Gate(event, ctx, GetTime())
end

local function Log(event, result, candidate, category)
	table.insert(Director.log, { time = GetTime(), event = event, result = result })
	while #Director.log > Director.LOG_SIZE do table.remove(Director.log, 1) end
	-- the log keeps only the last entries: the counters of the whole session are in Core/Profiler.lua (/au prof)
	if NS.Profiler then
		NS.Diagnostics:Guard("profiler", NS.Profiler.Outcome, NS.Profiler, event, result, category or NS.Engine.EventCategory(event))
	end
	-- chi ha proposto l'evento (un sistema che deve sapere com'è andata, come gli archi) riceve l'esito
	local fn = candidate and candidate.onResult
	if fn then
		local ok, err = pcall(fn, result)
		if not ok then NS.Diagnostics:Error("director:onResult:" .. event, err) end
	end
end

---Propone un evento spontaneo. I candidati arrivati nello stesso momento si risolvono insieme.
---@param event string
---@param extra? table valori in più per il contesto
---@param onResult? fun(result: string) chiamata a risoluzione avvenuta: "spoken", "no_phrase", "chance", "outranked",
---  "merged" (#100: the line of a composite situation that includes it spoke), "error" (#440: its turn failed) o il
---  motivo del gate (paused, silent, module:<nome>, screen:<nome>, busy, moment, cooldown:<tipo>, budget:<categoria>)
function Director:Offer(event, extra, onResult)
	seq = seq + 1
	local now = GetTime()
	table.insert(self.recent, { event = event, seq = seq, at = now })
	while #self.recent > self.RECENT_MAX or (self.recent[1] and now - self.recent[1].at > self.RECENT_SPAN) do
		table.remove(self.recent, 1)
	end
	-- the event touches the character's emotions (R4) before its line is chosen, whether or not anything is said
	if NS.Emotion then NS.Diagnostics:Guard("emotion", NS.Emotion.Appraise, NS.Emotion, event, extra) end
	-- hunger of its category (#91): among candidates of the same priority, the most neglected category goes first
	local hunger = Pacing:Hunger(NS.Engine.EventCategory(event) or "general", GetTime())
	table.insert(self.queue, { event = event, extra = extra, seq = seq, priority = ND:Priority(event), hunger = hunger,
		onResult = onResult })
	-- #122: events offered together with this one (the songbook's recall comes with the quiet moments): candidates of
	-- the same moment, with their own gate, chance and priority; still at most one intervention
	for _, c in ipairs(self.companions[event] or {}) do
		local ok, yes = true, true
		if c.when then ok, yes = pcall(c.when) end
		if ok and yes then
			seq = seq + 1
			table.insert(self.queue, { event = c.event, extra = extra, seq = seq, priority = ND:Priority(c.event),
				hunger = Pacing:Hunger(NS.Engine.EventCategory(c.event) or "general", GetTime()) })
		elseif not ok then
			NS.Diagnostics:Error("director:companion:" .. c.event, yes)
		end
	end
	if self.pendingResolve then return end
	self.pendingResolve = true
	if not NS.Compat.After(self.ARBITRATION, function() Director:Resolve() end) then
		self:Resolve()
	end
end

---The composite situations (#100, ADR 0032) a candidate leads now: each declared situation whose `lead` is the
---candidate's event, whose `with` events (all) and `withAny` events (one) were offered in the last `within` seconds
---(this moment included, the candidate itself excluded, never an offer already merged into the same situation) and
---whose `when` conditions match the candidate's context. nil when there is none (and always with Engine.R1_COMPAT).
---@param c { event: string, seq: integer }
---@param ctx table
---@param now number
---@return table<string, boolean>? situations
---@return table<string, table[]>? matched the offers each situation used
function Director:Compose(c, ctx, now)
	local Engine = NS.Engine
	if Engine.R1_COMPAT then return nil end
	local recent = self.recent
	local found, matched
	for _, id in ipairs(Engine.SITUATION_ORDER) do
		local def = Engine.SITUATIONS[id]
		if def.lead == c.event then
			local within = tonumber(def.within) or Engine.SITUATION_WITHIN
			local function Find(ev)
				for i = #recent, 1, -1 do
					local r = recent[i]
					if now - r.at > within then return nil end
					if r.event == ev and r.seq ~= c.seq and not (r.merged and r.merged[id]) then return r end
				end
				return nil
			end
			local used, ok = {}, true
			for _, ev in ipairs(def.with or {}) do
				local r = Find(ev)
				if not r then ok = false; break end
				table.insert(used, r)
			end
			if ok and def.withAny then
				local r
				for _, ev in ipairs(def.withAny) do
					r = Find(ev)
					if r then break end
				end
				if r then table.insert(used, r) else ok = false end
			end
			if ok and def.when and not Engine.SafeMatch(def.when, ctx) then ok = false end
			if ok then
				found, matched = found or {}, matched or {}
				found[id], matched[id] = true, used
			end
		end
	end
	return found, matched
end

-- One candidate of Resolve: nil when it did not speak, its event when it did. `c.spoke` is set as soon as its line
-- is shown, so an error after that point still ends the moment (never two lines).
local function ResolveOne(self, c, list)
	-- #393: the checks that need no context come first; the context (map, weather, memory, relationships) is built
	-- only for a candidate that may speak
	local verdict = ND:PreGate(c.event)
	local ctx
	if not verdict then
		ctx = NS:BuildContext(c.extra)
		verdict = self:Evaluate(c.event, ctx)
	end
	if not verdict.allow then
		Log(c.event, verdict.reason, c, verdict.category)
	elseif not ND:Roll(c.event, verdict) then
		Log(c.event, "chance", c, verdict.category)
	else
		local situations, matched = self:Compose(c, ctx, GetTime())
		ctx.situation = situations
		-- #118: the categories with their own pacing (the literary forms) that cannot speak now, on any event
		ctx.closed = Pacing:Closed(GetTime(), verdict.cooldownMul or 1, NS.db.intensity, ctx)
		local shown, rec = NS.Gateway:Narrate(c.event, ctx, { auto = true })
		if shown then
			c.spoke = true
			Pacing:Record(c.event, verdict.category, GetTime())
			if rec and rec.category ~= verdict.category then Pacing:RecordPhrase(rec.category, GetTime(), true) end
			-- #100: the offers the composite line was written for are merged into it, once
			local merged = {}
			local used = rec and rec.situation and matched and matched[rec.situation]
			for _, r in ipairs(used or {}) do
				r.merged = r.merged or {}
				r.merged[rec.situation] = true
				merged[r.seq] = true
			end
			if NS.Profiler then NS.Diagnostics:Guard("profiler", NS.Profiler.Shape, NS.Profiler, rec) end
			Log(c.event, "spoken", c, verdict.category)
			for _, other in ipairs(list) do
				if other ~= c and other.done == nil then Log(other.event, merged[other.seq] and "merged" or "outranked", other) end
			end
			return c.event
		else
			Log(c.event, "no_phrase", c, verdict.category)
		end
	end
	return nil
end

---Risolve i candidati in attesa: al massimo un intervento, il più importante che passa il gate e il dado.
---#440: each candidate is protected on its own: an error on one is logged ("error", and in the diagnostics) and the
---next candidates still get their turn.
---@return string? event l'evento che ha parlato, oppure nil (silenzio)
function Director:Resolve()
	local list = self.queue
	self.queue, self.pendingResolve = {}, false
	ND:Order(list)
	for _, c in ipairs(list) do
		local ok, spoken = NS.Diagnostics:Guard("director:" .. c.event, ResolveOne, self, c, list)
		if ok and spoken then return spoken end
		if not ok then
			if c.spoke then return c.event end
			Log(c.event, "error", c)
		end
		c.done = true
	end
	return nil
end

---Riepilogo per /au debug.
---@return string
function Director:Status()
	local db = NS.db
	local parts = {}
	local budget = Pacing:Status(GetTime(), db and db.intensity or 50)
	for _, cat in ipairs(NS.Engine.SortedKeys(budget)) do table.insert(parts, cat .. " " .. budget[cat]) end
	local last = {}
	for i = #self.log, math.max(1, #self.log - 4), -1 do
		local e = self.log[i]
		table.insert(last, e.event .. "=" .. e.result)
	end
	return ("budget %s; last %s"):format(table.concat(parts, ", "), #last > 0 and table.concat(last, ", ") or "-")
end

---------------------------------------------------------------------------
-- Pausa immediata (tasto, pulsante del narratore, /au pause)
---------------------------------------------------------------------------
-- FX-5 (#536): pause freezes, it does not throw away. The line on screen, its time, its verses and a waiting proposal stay
-- where they are (the narrator's OnUpdate and the Gateway's wait clock read NS.paused), nothing is sent to chat (Gateway:Send
-- refuses "paused"), and a Bard share in progress stops (#341). Resume goes on with the same line and the time it had left.
-- A pause that lasted longer than PAUSE_STALE is a different moment: Resume then clears the frozen line instead.
Director.PAUSE_STALE = 600   -- seconds of pause after which Resume drops the frozen line and proposal instead of continuing them
Director.pausedAt = nil      -- GetTime() of the pause in force

---@param on boolean
---@return boolean
function Director:SetPaused(on)
	on = on and true or false
	local was = NS.paused == true
	NS.paused = on
	if on and not was then
		self.pausedAt = GetTime()
		-- #341: a share of a piece in chat does not go on under a pause, and does not start again by itself on Resume
		if NS.Bard then NS.Bard:Stop("paused") end
	elseif was and not on then
		local stale = self.pausedAt ~= nil and GetTime() - self.pausedAt > self.PAUSE_STALE
		local length = self.pausedAt and GetTime() - self.pausedAt or 0
		self.pausedAt = nil
		if stale then
			if NS.Gateway then NS.Gateway:DiscardKeeping() end
			if NS.Narrator then NS.Narrator:Clear() end
		elseif NS.Narrator and NS.Narrator.NotePause then
			NS.Narrator:NotePause(length)
		end
	end
	-- the Gateway's wait clock of a proposal stops with the pause and goes on with it
	if NS.Gateway then NS.Gateway:SyncWait() end
	if was and not on and NS.Gateway and not NS.Gateway:InCombat() then NS.Gateway:ReleaseCombat() end
	if NS.Narrator then NS.Narrator:Refresh() end
	if NS.UpdateButton then NS.UpdateButton() end
	if NS.MainWindow then NS.MainWindow:PaintPause() end   -- #490: the button and the badge of its title bar
	-- #363: the settings panel's Pause button says what a click does now
	if NS.Config and NS.db then NS.Config:Changed("paused") end
	return on
end

---@return boolean paused
function Director:TogglePause()
	local on = self:SetPaused(not NS.paused)
	NS:Print(NS:L(on and "paused_on" or "paused_off"))
	return on
end

-- tasto assegnato in Opzioni > Comandi > AddOn
function AzerothUnspoken_TogglePause()
	if NS.db then Director:TogglePause() end
end
