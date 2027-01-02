-- The client side of the comparison of two versions (CODE-1, Tests/compare_versions.py): everything here depends on the
-- simulated client of Tests/MockWoWAPI.lua, and nothing of the sessions (Tests/compare_sessions.lua) does. When the mock
-- client changes, or the kit brings its own, this file is the only one of the comparison to change.
--   1. what makes a session repeatable (CONTROL), run before the files of the addon;
--   2. the recorder (REC): what the addon said, printed, saved and loaded, as lines of text in the order it happened;
--   3. the moves of a player (C): talk, trade, take a quest, fight, join a group, wait, click, type a command.
-- It runs twice in each runtime: CONTROL before the addon, INSTALL after it.

---------------------------------------------------------------------------
-- 1. What makes a session repeatable
---------------------------------------------------------------------------
local REAL = { pairs = pairs, next = next, type = type, sort = table.sort, tostring = tostring, random = math.random, date = os.date }

-- The order of `pairs`. In Lua 5.1 it follows the addresses of the keys that are tables or functions, which change at
-- every run, and the history of the table for the others. Here it is the order of the keys: numbers, strings, booleans;
-- keys that are tables or functions come after them in the order of the real `next`, and are counted (ODD_KEYS).
local RANK = { number = 1, string = 2, boolean = 3 }
local function KeyOrder(a, b)
	local ra, rb = RANK[REAL.type(a)], RANK[REAL.type(b)]
	if ra ~= rb then return ra < rb end
	if ra == 3 then return not a and b end
	return a < b
end
ODD_KEYS = {}   -- [file] = times a table had two or more keys that cannot be put in order
local function SortedPairs(t)
	-- no key, one key, or a list 1..n: the real order is already the right one (most of the tables of the content)
	local k, count = REAL.next(t), 1
	while k == count do
		k = REAL.next(t, k)
		count = count + 1
	end
	if k == nil or count == 1 and REAL.next(t, k) == nil then return REAL.next, t, nil end
	local keys, n, kind, odd = {}, 0, nil, false
	for k in REAL.next, t do
		n = n + 1
		keys[n] = k
		local ty = REAL.type(k)
		if not RANK[ty] then odd = true end
		if kind == nil then kind = ty elseif kind ~= ty then kind = false end
	end
	if n > 1 then
		if kind == "string" or kind == "number" then
			REAL.sort(keys)
		elseif not odd then
			REAL.sort(keys, KeyOrder)
		else
			local plain, rest = {}, {}
			for _, k in ipairs(keys) do table.insert(RANK[REAL.type(k)] and plain or rest, k) end
			REAL.sort(plain, KeyOrder)
			for _, k in ipairs(rest) do plain[#plain + 1] = k end
			keys = plain
			if #rest > 1 then
				local where = (debug.getinfo(3, "S") or {}).short_src or "?"
				ODD_KEYS[where] = (ODD_KEYS[where] or 0) + 1
			end
		end
	end
	local i = 0
	return function()
		while true do
			i = i + 1
			local k = keys[i]
			if k == nil then return nil end
			local v = t[k]
			if v ~= nil then return k, v end   -- a key removed by the loop is not visited, as with the real one
		end
	end, t, nil
end

-- who plays: the fields of the character and of where it stands
function CHARACTER(fields) for k, v in REAL.pairs(fields) do P[k] = v end end

-- the language the account was left in, for a login that starts in it (the other language is then never loaded)
function LANGUAGE(code) AzerothUnspokenDB.settings.locale = code end

-- CONTROL(opts): seed; player = fields of P; cache = a folder for the compiled files (nil: none); worker = its own name
function CONTROL(opts)
	pairs = function(t)
		if REAL.type(t) ~= "table" then return REAL.pairs(t) end   -- the same error as the real one
		return SortedPairs(t)
	end
	-- the dates written in the texts come from the client's clock, in UTC, never from this computer's
	date = function(fmt, t)
		fmt = fmt or "%c"
		if fmt:sub(1, 1) ~= "!" then fmt = "!" .. fmt end
		return REAL.date(fmt, t or time())
	end
	-- the clock of the timings moves a little at every reading, and only then
	local reads = 0
	function debugprofilestop() reads = reads + 1; return reads * 1e-6 end
	-- the random state of the C library is the process's, not the runtime's: each session starts from its own seed
	DRAWS = 0
	math.randomseed(opts.seed)
	for _ = 1, 3 do REAL.random() end   -- the first draws after near seeds are alike
	math.random = function(...) DRAWS = DRAWS + 1; return REAL.random(...) end
	AZEROTHUNSPOKEN_ALL_LINES = nil      -- a player's client: only the lines of the character's class and race
	CHARACTER(opts.player or {})

	-- The same files are read many times: their compiled form is kept for the run. Same code, same line numbers.
	if opts.cache then
		local compile = loadstring
		function loadstring(src, name)
			if REAL.type(name) ~= "string" or name:sub(1, 1) ~= "@" then return compile(src, name) end
			local path = opts.cache .. "/" .. name:gsub("[^A-Za-z0-9_.]", "+") .. "." .. #src
			local f = io.open(path, "rb")
			if f then
				local code = f:read("*a")
				f:close()
				local fn = compile(code, name)
				if fn then return fn end
			end
			local fn, err = compile(src, name)
			if not fn then return fn, err end
			local tmp = path .. "." .. opts.worker
			f = io.open(tmp, "wb")
			if f then
				f:write(string.dump(fn))
				f:close()
				if not os.rename(tmp, path) then os.remove(tmp) end
			end
			return fn
		end
	end
	collectgarbage("setpause", 400)

	-- what the addon prints, sends, plays and loads, in the order it does it
	REC = { lines = {} }
	-- one line for each thing; the address of a table in a text changes at every run and says nothing
	local function Line(text) REC.lines[#REC.lines + 1] = text:gsub("\n", "\\n"):gsub("table: 0?x?%x%x%x%x%x%x+", "table") end
	REC.Line = Line
	DEFAULT_CHAT_FRAME.AddMessage = function(_, m) Line("print    " .. REAL.tostring(m)) end
	local send = C_ChatInfo.SendChatMessage
	C_ChatInfo.SendChatMessage = function(text, kind, ...)
		Line(("chat     %s: %s"):format(REAL.tostring(kind), REAL.tostring(text)))
		return send(text, kind, ...)
	end
	local load = C_AddOns.LoadAddOn
	C_AddOns.LoadAddOn = function(name)
		local ok, why = load(name)
		Line(("folder   %s %s%s"):format(REAL.tostring(name), ok and "loaded" or "refused", why and " " .. REAL.tostring(why) or ""))
		return ok, why
	end
	local done = C_ChatInfo.PerformEmote
	C_ChatInfo.PerformEmote = function(token) Line("emote    " .. REAL.tostring(token)); return done(token) end
end

---------------------------------------------------------------------------
-- 2. The recorder
---------------------------------------------------------------------------
-- a path and a line number in a message say where the code is, not what it does: a file that moves changes them
local function Plain(text)
	return (REAL.tostring(text):gsub("[A-Za-z0-9_\\/%.]+%.lua:%d+", "<code>"):gsub("table: %x+", "table"):gsub("function: %x+", "function"))
end

local function Value(v)
	local ty = REAL.type(v)
	if ty == "number" then
		if v == math.floor(v) and math.abs(v) < 1e15 then return ("%d"):format(v) end
		return ("%.17g"):format(v)
	elseif ty == "string" then
		return (("%q"):format(v):gsub("\\\n", "\\n"))
	end
	return REAL.tostring(v)
end

-- the name of a field in a path
local function Key(k) return REAL.type(k) == "number" and "[" .. Value(k) .. "]" or Plain(k) end

-- { [path] = value } of a table, flat; an empty table is a value too
local function Flat(t, path, out)
	local any = false
	for k, v in REAL.next, t do
		any = true
		local p = path .. "." .. Key(k)
		if REAL.type(v) == "table" then Flat(v, p, out) else out[p] = Plain(Value(v)) end
	end
	if not any then out[path] = "{}" end
	return out
end

local function Sorted(t)
	local keys = {}
	for k in REAL.next, t do keys[#keys + 1] = k end
	REAL.sort(keys)
	return keys
end

function INSTALL(NS)
	local Line = REC.Line
	local seen = { saved = {}, windows = {}, icons = {} }

	-- every line picked: its rule, variant, voice, frame and words, or that none was found
	local pick = NS.Engine.PickEntry
	NS.Engine.PickEntry = function(self, event, ctx, form, composite)
		local rec = pick(self, event, ctx, form, composite)
		local what = ("pick     %s %s%s -> "):format(REAL.tostring(event), form or "-", composite and " composite" or "")
		if rec then
			Line(what .. ("%s #%s %s%s: %s"):format(REAL.tostring(rec.id), REAL.tostring(rec.variant), REAL.tostring(rec.speaker),
				rec.frame and " in " .. REAL.tostring(rec.frame) or "", REAL.tostring(rec.text)))
		else
			Line(what .. "none")
		end
		return rec
	end

	-- the history of the narrator: the lines said and the notices
	local function History()
		local list, from = NS.Narrator.history, 1
		for i = #list, 1, -1 do
			if list[i] == seen.history then from = i + 1 break end
		end
		for i = from, #list do
			local h = list[i]
			Line(("%s %s%s [%s] %s"):format(h.notice and "notice  " or "said    ", REAL.tostring(h.speaker),
				h.sentTo and " to " .. REAL.tostring(h.sentTo) or "", REAL.tostring(h.time), REAL.tostring(h.text)))
		end
		seen.history = list[#list]
	end

	-- the proposal waiting for the player
	local function Proposal()
		local p = NS.Gateway.pending
		local text = p and ("%s %s: %s"):format(REAL.tostring(p.id or p.event), REAL.tostring(p.channel), REAL.tostring(p.display or p.text)) or "none"
		if text ~= (seen.proposal or "none") then Line("proposal " .. text) end
		seen.proposal = text
	end

	-- what the Director decided for each event
	local function Decisions()
		local log, from = NS.Director.log, 1
		for i = #log, 1, -1 do
			if log[i] == seen.decision then from = i + 1 break end
		end
		for i = from, #log do Line(("director %s %s"):format(REAL.tostring(log[i].event), REAL.tostring(log[i].result))) end
		seen.decision = log[#log]
	end

	local function Errors()
		local now = {}
		for _, e in ipairs(NS.Diagnostics.errors) do
			local key = REAL.tostring(e.module) .. ": " .. Plain(e.message)
			now[key] = (now[key] or 0) + e.count
		end
		local was = seen.errors or {}
		for _, key in ipairs(Sorted(now)) do
			if now[key] ~= was[key] then Line(("error    %s (%d)"):format(key, now[key])) end
		end
		seen.errors = now
	end

	-- the words on the windows that are open, and the names of their icons (a pause changes only the icon of a button)
	local function Windows()
		local open, icons = {}, {}
		for _, name in ipairs(REC.windows) do
			local f = _G[name]
			if f and f:IsShown() then
				local texts = VISIBLE_TEXTS(f)
				if texts[1] then open[name] = table.concat(texts, " | ") end
				local drawn = {}
				for _, w in ipairs(VISIBLE(f, function(x) return REAL.type(x.iconName) == "string" end)) do
					drawn[#drawn + 1] = w.iconName .. (w.iconFilled and "*" or "")
				end
				if drawn[1] then icons[name] = table.concat(drawn, " ") end
			end
		end
		for _, name in ipairs(REC.windows) do
			if open[name] ~= seen.windows[name] then Line(("window   %s: %s"):format(name, Plain(open[name] or "closed"))) end
			if open[name] and icons[name] ~= seen.icons[name] then Line(("icons    %s: %s"):format(name, icons[name] or "none")) end
		end
		seen.windows, seen.icons = open, icons
	end

	-- what changed in the two saved files: each is walked beside a copy of how it was after the move before
	local function Gone(was, path, out)
		if REAL.type(was) ~= "table" or REAL.next(was) == nil then out[path] = "nothing" return end
		for k, v in REAL.next, was do Gone(v, path .. "." .. Key(k), out) end
	end
	local function Changed(now, was, path, out, new)
		local empty, before = REAL.next(now) == nil, REAL.next(was) == nil
		if before and not empty and not new then out[path] = "nothing" end
		for k, v in REAL.next, was do
			if now[k] == nil then
				Gone(v, path .. "." .. Key(k), out)
				was[k] = nil
			end
		end
		if empty and (new or not before) then out[path] = "{}" end
		for k, v in REAL.next, now do
			local w = was[k]
			if REAL.type(v) == "table" then
				if REAL.type(w) == "table" then
					Changed(v, w, path .. "." .. Key(k), out)
				else
					local p = path .. "." .. Key(k)
					if w ~= nil then out[p] = "nothing" end
					was[k] = {}
					Changed(v, was[k], p, out, true)
				end
			elseif w ~= v then
				local p, value = path .. "." .. Key(k), Plain(Value(v))
				if REAL.type(w) == "table" then Gone(w, p, out) end
				if w == nil or REAL.type(w) == "table" or Plain(Value(w)) ~= value then out[p] = value end
				was[k] = v
			end
		end
	end
	local function Saved()
		for _, file in ipairs({ { "account", AzerothUnspokenDB }, { "character", AzerothUnspokenCharacterDB } }) do
			local name, out, new = file[1], {}, seen.saved[file[1]] == nil
			seen.saved[name] = seen.saved[name] or {}
			Changed(file[2] or {}, seen.saved[name], name, out, new)
			for _, k in ipairs(Sorted(out)) do Line(("saved    %s = %s"):format(k, out[k])) end
		end
	end

	-- after every move of the player: what the move changed
	function REC.Drain()
		History()
		Proposal()
		Decisions()
		Errors()
		Windows()
		Saved()
		if DRAWS ~= seen.draws then
			Line(("random   %d draws"):format(DRAWS))
			seen.draws = DRAWS
		end
	end
	-- every window of the addon has a name that starts with the addon's
	REC.windows = {}
	function REC.FindWindows()
		local known = {}
		for _, n in ipairs(REC.windows) do known[n] = true end
		for name, v in REAL.next, _G do
			if not known[name] and REAL.type(name) == "string" and name:find("^AzerothUnspoken") and REAL.type(v) == "table" and REAL.type(v.children) == "table" and v.kind ~= "Font" then
				REC.windows[#REC.windows + 1] = name
			end
		end
		REAL.sort(REC.windows)
	end
	local drain = REC.Drain
	function REC.Drain() REC.FindWindows() drain() end
end

---------------------------------------------------------------------------
-- 3. The moves of a player
---------------------------------------------------------------------------
-- Every move writes its name, does its part through the simulated client and then lets the recorder say what came of it.
C = {}

function C.Do(label, fn, ...)
	REC.Line("== " .. label)
	local ok, err = pcall(fn, ...)
	if not ok then REC.Line("raised   " .. Plain(err)) end
	REC.Drain()
end

-- a value the session reads from the addon (a function another module or a pack calls), written as text
function C.Ask(label, fn, ...)
	local n, args = select("#", ...), { ... }
	C.Do("ask " .. label, function()
		local out = { fn(unpack(args, 1, n)) }
		local last = 0
		for k in REAL.next, out do if k > last then last = k end end
		for i = 1, last do
			if REAL.type(out[i]) == "table" then
				local flat = Flat(out[i], REAL.tostring(i), {})
				for _, k in ipairs(Sorted(flat)) do REC.Line(("answer   %s = %s"):format(k, flat[k])) end
			else
				REC.Line(("answer   %d = %s"):format(i, Plain(Value(out[i]))))
			end
		end
	end)
end

local function Pass(s) ADVANCE(s); UPDATE(0.1) end
C.Pass = Pass

-- seconds go by; over ten minutes the clock leaps, and every repeating timer runs once at the end
function C.Wait(s) C.Do("wait " .. s, function() if s > 600 then LEAP(s - 5) Pass(5) else Pass(s) end end) end
-- days go by with the character at rest (the clock of the world moves, no timer runs)
function C.Days(n) C.Do("days " .. n, function() FAKE_EPOCH = FAKE_EPOCH + math.floor(n * 86400) end) end
function C.Cmd(text) C.Do("/au " .. text, function() SlashCmdList.AZEROTHUNSPOKEN(text) Pass(0.5) end) end
-- an optional folder of the addon, installed like a player who downloads it (before the addon loads)
function C.Install(folder) INSTALL_PACKS(VERSION_ROOT, { folder }, false) end
-- the verses (songs, laments, tales): a folder of the download the client loads at the login, right after the addon
function C.Verses()
	local fire = FIRE
	function FIRE(event, ...)
		fire(event, ...)
		if event == "ADDON_LOADED" and ... == "AzerothUnspoken" then
			FIRE = fire
			INSTALL_PACKS(VERSION_ROOT, { "AzerothUnspoken_Versi" }, true)
			FIRE("ADDON_LOADED", "AzerothUnspoken_Versi")
		end
	end
end
-- a command that asks to be repeated: the warning, the time to read it, the confirmation
function C.Confirm(text) C.Cmd(text) C.Wait(4) C.Cmd(text) end

function C.Npc(id, name, o)
	o = o or {}
	return { name = name, guid = ("Creature-0-3134-0-6-%d-%s"):format(id, o.spawn or "0000A2E9A1"), sex = o.sex, reaction = o.reaction or 5,
		ctype = o.ctype or "Humanoid", ctypeID = o.ctypeID or 7, race = o.race, cls = o.cls, faction = o.faction, near = o.near,
		level = o.level, hp = 100, hpMax = 100, hostile = o.hostile, questBoss = o.boss, family = o.family, tapDenied = o.tapDenied }
end
function C.Player(name, guid, o)
	o = o or {}
	return { name = name, realm = o.realm or "Stormrage", surname = o.surname, player = true, guid = "Player-1-" .. guid, sex = o.sex or 2,
		race = o.race or "Human", class = o.class or "MAGE", faction = o.faction or P.faction, level = o.level or 30, hp = 100, hpMax = 100, near = o.near }
end
-- the player's own pet
function C.PetUnit(name, guid, family) return { name = name, guid = guid, family = family, pet = true } end

local CLOSES = { GOSSIP_SHOW = "GOSSIP_CLOSED", MERCHANT_SHOW = "MERCHANT_CLOSED", TAXIMAP_OPENED = "TAXIMAP_CLOSED",
	TRAINER_SHOW = "TRAINER_CLOSED", BANKFRAME_OPENED = "BANKFRAME_CLOSED", QUEST_DETAIL = "QUEST_FINISHED", QUEST_COMPLETE = "QUEST_FINISHED" }
-- the window of an NPC opens, `during` happens in it, and it closes ("stay": it does not)
function C.Talk(npc, event, during, stay)
	event = event or "GOSSIP_SHOW"
	C.Do(("talk %s %s"):format(npc.name or "?", event), function()
		P.npc = npc
		Pass(16)
		FIRE(event)
		Pass(1)
		if during then during() end
		if CLOSES[event] and not stay then FIRE(CLOSES[event]) end
		Pass(3)
	end)
end
function C.Buy(npc)
	C.Talk(npc, "MERCHANT_SHOW", function()
		BuyMerchantItem(1) Pass(1) BuyMerchantItem(2) Pass(1)
		RepairAllItems() Pass(1)
		C_Container.UseContainerItem(0, 1) Pass(1)
	end)
end
function C.Accept(npc, quest, hidden)
	P.questShown = not hidden and quest or nil
	C.Talk(npc, "QUEST_DETAIL", function() FIRE("QUEST_ACCEPTED", quest) end)
	P.questShown = nil
end
function C.TurnIn(npc, quest, hidden)
	P.questShown = not hidden and quest or nil
	C.Talk(npc, "QUEST_COMPLETE", function()
		FIRE("QUEST_TURNED_IN", quest, 100, 0)
		FIRE("QUEST_REMOVED", quest, false)
	end)
	P.questShown = nil
end
-- "dialog": through the client's abandon dialog; otherwise the quest only leaves the log
function C.Abandon(quest, how)
	C.Do("abandon " .. quest, function()
		if how == "dialog" then
			C_QuestLog.SetAbandonQuest(quest)
			C_QuestLog.AbandonQuest()
		end
		QUEST_GONE[quest] = true
		FIRE("QUEST_REMOVED", quest, false)
		Pass(5)
	end)
end

-- what the quest log says of a quest: "ready" to hand in, "gone" from it, "done" (flagged completed)
function C.Quest(quest, state)
	C.Do(("quest %s %s"):format(quest, state), function()
		QUEST_READY[quest], QUEST_GONE[quest], QUEST_DONE[quest] = state == "ready" or nil, state == "gone" or nil, state == "done" or nil
	end)
end

function C.Target(unit)
	C.Do("target " .. (unit and unit.name or "nothing"), function() P.target = unit FIRE("PLAYER_TARGET_CHANGED") Pass(2) end)
end
-- a fight with the target. o: first "swing", "spell", "them"; kill "me", "pet", "other", "died"; die; plates; busy seconds; low
function C.Fight(t, o)
	o = o or {}
	C.Do(("fight %s%s%s"):format(t.name or "?", o.kill and " kill " .. o.kill or "", o.die and " die" or ""), function()
		P.target = t
		Pass(1)
		FIRE("PLAYER_TARGET_CHANGED")
		for i, plate in ipairs(o.plates or {}) do         -- who stands around is there before the first blow
			P.nameplates = P.nameplates or {}
			P.nameplates[i] = plate
			FIRE("NAME_PLATE_UNIT_ADDED", "nameplate" .. i)
		end
		Pass(2)
		local first = o.first or "swing"
		if first == "swing" then FIRE("PLAYER_ENTER_COMBAT")
		elseif first == "spell" then FIRE("UNIT_SPELLCAST_SENT", "player", "", "cast-1", 133)
		elseif first == "them" then FIRE("UNIT_COMBAT", "player", "WOUND", "", 20, 1) end
		Pass(0.2)
		t.reaction, t.threat = 2, 3
		P.combat = true
		FIRE("PLAYER_REGEN_DISABLED")
		FIRE("UNIT_THREAT_LIST_UPDATE", "target")
		for i, plate in ipairs(o.plates or {}) do
			if plate.threat then FIRE("UNIT_THREAT_LIST_UPDATE", "nameplate" .. i) end
		end
		FIRE("UNIT_COMBAT", "target", "WOUND", "", 12, 1)
		Pass(o.busy or 6)
		if o.low then P.hp = 12 FIRE("UNIT_HEALTH", "player") Pass(3) P.hp = 100 FIRE("UNIT_HEALTH", "player") end
		if o.during then o.during() end
		if o.kill then
			t.dead = true
			FIRE("UNIT_DIED", t.guid)
			if o.kill ~= "died" then
				FIRE("PARTY_KILL", o.kill == "pet" and P.pet.guid or o.kill == "other" and "Player-1-00000002" or "Player-1-00000001", t.guid)
			end
		end
		if o.die then P.dead = true FIRE("PLAYER_DEAD") end
		P.combat = false
		FIRE("PLAYER_REGEN_ENABLED")
		Pass(8)
		P.nameplates = nil
	end)
end
function C.Revive() C.Do("revive", function() P.dead = false FIRE("PLAYER_ALIVE") Pass(30) end) end
function C.Level(n) C.Do("level " .. n, function() P.level = n FIRE("PLAYER_LEVEL_UP", n) Pass(5) end) end

-- a place: the zone, the subzone, the map; "screen" goes through a loading screen
function C.Go(zone, subzone, map, how)
	C.Do(("go %s / %s"):format(zone, subzone or ""), function()
		local moved = zone ~= P.zone
		P.subzone = subzone or ""
		if how == "screen" then
			LOADING_SCREEN(zone, "world_first", map)
		else
			P.zone = zone
			if map then P.mapID = map end
			FIRE(moved and "ZONE_CHANGED_NEW_AREA" or "ZONE_CHANGED")
		end
		Pass(12)
	end)
end
function C.Instance(kind, name, id)
	C.Do("instance " .. tostring(kind), function()
		P.instance, P.instanceType, P.instanceName, P.instanceID = kind ~= nil, kind, name, id
		LOADING_SCREEN(name or P.zone, "world_first")
		Pass(12)
	end)
end
function C.Rest(on) C.Do("rest " .. tostring(on), function() P.resting = on FIRE("PLAYER_UPDATE_RESTING") Pass(4) end) end
function C.Group(...)
	local who, names = { ... }, {}
	for _, w in ipairs(who) do names[#names + 1] = w.name end
	C.Do("group " .. table.concat(names, ","), function()
		P.party, P.group = #who > 0 and who or nil, #who > 0
		P.raid, P.raidMembers = #who > 4, #who > 4 and who or nil
		FIRE("GROUP_ROSTER_UPDATE")
		Pass(3)
	end)
end
function C.Plate(slot, who)
	C.Do("nameplate " .. (who.name or "?"), function()
		P.nameplates = P.nameplates or {}
		P.nameplates[slot] = who
		FIRE("NAME_PLATE_UNIT_ADDED", "nameplate" .. slot)
		Pass(2)
	end)
end
function C.Over(who) C.Do("mouseover " .. (who.name or "?"), function() P.mouseover = who FIRE("UPDATE_MOUSEOVER_UNIT") Pass(2) end) end
-- the pet comes, goes, changes its mood
function C.Pet(pet, happiness)
	C.Do("pet " .. (pet and pet.name or "away"), function()
		P.pet, P.petHappiness = pet, happiness
		FIRE("UNIT_PET", "player")
		Pass(5)
	end)
end
function C.PetMood(n) C.Do("pet mood " .. n, function() P.petHappiness = n FIRE("UNIT_HAPPINESS", "pet") Pass(3) end) end
function C.Event(event, ...)
	local n, args = select("#", ...), { ... }
	C.Do("event " .. event, function() FIRE(event, unpack(args, 1, n)) Pass(3) end)
end
function C.Dies(unit) C.Do("dies " .. (unit.name or "?"), function() unit.dead = true FIRE("UNIT_DIED", unit.guid) Pass(4) end) end
-- a field of the character or of the world as the client tells it
function C.Set(field, value) C.Do(("set %s"):format(field), function() P[field] = value end) end
function C.Secret(unit, on) C.Do(("secret %s %s"):format(unit, tostring(on)), function() SECRET_UNITS[unit] = on or nil end) end

-- What a gate of the private narrator may ask about: the same thing falls due in each of these, and the record says whether it
-- was shown, held until later, or lost. C.In(NS, state, fn) plays `fn` in it and comes out again; C.Everywhere(NS, fn, first) in all of
-- them, after `first` has made ready what the state would not allow; the free one is the last, so a quota of the session is used up
-- only by what the gate let through.
local SCREENS = {}
CinematicFrame = { IsShown = function() return SCREENS.CinematicFrame == true end }
MovieFrame = { IsShown = function() return SCREENS.MovieFrame == true end }
function IsInCinematicScene() return P.cinematicScene == true end
local function Combat(on)
	P.combat = on
	FIRE(on and "PLAYER_REGEN_DISABLED" or "PLAYER_REGEN_ENABLED")
	Pass(on and 1 or 8)
end
local function Say(word) return function() SlashCmdList.AZEROTHUNSPOKEN(word) Pass(0.5) end end
local function Option(NS, value) return function() NS.Config:Set("output.privateNarrator", value) Pass(0.5) end end
local STATES = {
	{ "in a cinematic", function() P.cinematic = true end, function() P.cinematic = false end },
	{ "in a cinematic scene", function() P.cinematicScene = true end, function() P.cinematicScene = false end },
	{ "under CinematicFrame", function() SCREENS.CinematicFrame = true end, function() SCREENS.CinematicFrame = nil end },
	{ "under MovieFrame", function() SCREENS.MovieFrame = true end, function() SCREENS.MovieFrame = nil end },
	{ "paused", Say("pause"), Say("pause") },
	{ "at intensity 0", Say("intensity 0"), Say("intensity 100") },
	{ "with the narrator off", function(NS) Option(NS, false)() end, function(NS) Option(NS, true)() end },
	{ "in a fight", function() Combat(true) end, function() Combat(false) end },
	{ "free", function() end, function() end },
}
C.STATES = {}
for i, s in ipairs(STATES) do C.STATES[i] = s[1] end
function C.In(NS, state, fn)
	for i, s in ipairs(STATES) do
		if s[1] == state then
			C.Do("now " .. state, s[2], NS)
			fn(i, state)
			if state ~= "free" then C.Do("no longer " .. state, function() s[3](NS) Pass(3) end) end
		end
	end
end
function C.Everywhere(NS, fn, first)
	for i, state in ipairs(C.STATES) do
		if first then first(i, state) end
		C.In(NS, state, fn)
	end
end

-- a button of an open window, by its label (the first one shown, or the last one); the record says when there is none
function C.Click(root, label, last)
	C.Do(("click %s"):format(label), function()
		local list = VISIBLE_BUTTONS(root, label)
		local button = list[last and #list or 1]
		if not button then REC.Line("click    no such button") return end
		button:Click()
		Pass(1)
	end)
end
-- the mouse wheel over what scrolls in an open window, `n` notches down
function C.Wheel(root, n)
	C.Do("wheel", function()
		local over = VISIBLE(root, function(x) return x:GetScript("OnMouseWheel") ~= nil end)
		if _G[root] and _G[root]:GetScript("OnMouseWheel") then over[#over + 1] = _G[root] end
		for _, w in ipairs(over) do
			for _ = 1, n do w:GetScript("OnMouseWheel")(w, -1) end
		end
		Pass(0.5)
	end)
end
function C.Escape() C.Do("escape", function() PRESS_ESCAPE() Pass(0.5) end) end
-- the saved files as the client writes them, for the next stage
function C.Logout() C.Do("logout", function() FIRE("PLAYER_LEAVING_WORLD") end) end
